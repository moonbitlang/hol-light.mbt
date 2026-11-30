// Translated from upstream 100/piseries.ml; edit this file directly.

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
/// REAL_INTEGER_CLOSURES
fn step_4() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.integer()), @floor.integer_closed()]))
  real_integer_closures_c.set(@tactics.prove(@term_syntax.parse_term("(∀ n : Num, ∃ p : Num, abs(real_of_num(n)) == real_of_num(p)) && (∀ x : Real, ∀ y : Real, (∃ m : Num, abs(x) == real_of_num(m)) && (∃ n : Num, abs(y) == real_of_num(n)) → (∃ p : Num, abs(x + y) == real_of_num(p))) && (∀ x : Real, ∀ y : Real, (∃ m : Num, abs(x) == real_of_num(m)) && (∃ n : Num, abs(y) == real_of_num(n)) → (∃ p : Num, abs(x - y) == real_of_num(p))) && (∀ x : Real, ∀ y : Real, (∃ m : Num, abs(x) == real_of_num(m)) && (∃ n : Num, abs(y) == real_of_num(n)) → (∃ p : Num, abs(x * y) == real_of_num(p))) && (∀ x : Real, ∀ r : Num, (∃ n : Num, abs(x) == real_of_num(n)) → (∃ p : Num, abs(pow(x, r)) == real_of_num(p))) && (∀ x : Real, (∃ n : Num, abs(x) == real_of_num(n)) → (∃ p : Num, abs(-x) == real_of_num(p))) && (∀ x : Real, (∃ n : Num, abs(x) == real_of_num(n)) → (∃ p : Num, abs(abs(x)) == real_of_num(p)))"), t21))
}

///|
let real_integer_closures_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_INTEGER_CLOSURES")

///|
/// `REAL_INTEGER_CLOSURES`
pub fn real_integer_closures() -> @kernel.Thm {
  real_integer_closures_c.get()
}

///|
/// PI_APPROX_25_BITS
fn step_5() -> Unit raise {
  pi_approx_25_bits_c.set(@lib.time(@machin.pi_approx_binary_rule_v1, 25L))
}

///|
let pi_approx_25_bits_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PI_APPROX_25_BITS")

///|
/// `PI_APPROX_25_BITS`
pub fn pi_approx_25_bits() -> @kernel.Thm {
  pi_approx_25_bits_c.get()
}

///|
/// POLYMERIZE_CONV
fn step_6() -> Unit raise {
  let t22 = @simp.rewrite_tac(@list.List([@poly.poly(), @analysis.real_mul_rzero(), @calc_int.real_add_rid()]))
  let pth = @tactics.prove(@term_syntax.parse_term("(a : Real) == poly([a], (x : Real))"), t22)
  let t23 = @simp.rewrite_tac(@list.List([@poly.poly(), @realax.real_add_lid()]))
  let qth = @tactics.prove(@term_syntax.parse_term("(x : Real) * poly((p : List[Real]), x) == poly(CONS(real_of_num(0), p), x)"), t23)
  let conv_base : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x24 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x24
  }, @list.List([pth]))
  let conv_zero : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x25 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x25
  }, @list.List([qth]))
  let conv_step : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x26 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x26
  }, @list.List([@equal.gsym(@bool.conjunct2(@poly.poly()))]))
  let t27 = @term_syntax.parse_term("real_add")
  let is_add : (@kernel.Term) -> Bool raise = fn(x29 : @kernel.Term) -> Bool raise {
    ((x28 : @kernel.Term) => @basics.is_binop(t27, x28))(x29)
  }
  let t30 = @term_syntax.parse_term("real_mul")
  let is_mul : (@kernel.Term) -> Bool raise = fn(x32 : @kernel.Term) -> Bool raise {
    ((x31 : @kernel.Term) => @basics.is_binop(t30, x31))(x32)
  }
  fn conv(x33 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x33
    if is_add(tm) {
      let (l, r) = @kernel.dest_comb(tm)
      let (r1, r2) = @kernel.dest_comb(r)
      let th1 = @equal.ap_term(l, @equal.ap_term(r1, conv(r2)))
      @kernel.trans(th1, conv_step(@kernel.rand(@kernel.concl(th1))))
    } else {
      if is_mul(tm) {
        let t34 = conv(@kernel.rand(tm))
        let th1_1 = @equal.ap_term(@kernel.rator(tm), t34)
        @kernel.trans(th1_1, conv_zero(@kernel.rand(@kernel.concl(th1_1))))
      } else {
        conv_base(tm)
      }
    }
  }
  polymerize_conv_c.set(conv)
}

///|
let polymerize_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("POLYMERIZE_CONV")

///|
/// `POLYMERIZE_CONV`
pub fn polymerize_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (polymerize_conv_c.get())(x)
}

///|
/// cot
fn step_7() -> Unit raise {
  cot_c.set(@pair.new_definition(@term_syntax.parse_term("(cot : (Real) -> Real)((x : Real)) == cos(x) / sin(x)")))
}

///|
let cot_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cot")

///|
/// `cot`
pub fn cot() -> @kernel.Thm {
  cot_c.get()
}

///|
/// COT_TAN
fn step_8() -> Unit raise {
  let t35 = @simp.rewrite_tac(@list.List([cot(), @transc.tan(), @real.real_inv_div()]))
  cot_tan_c.set(@tactics.prove(@term_syntax.parse_term("cot((x : Real)) == inv(tan(x))"), t35))
}

///|
let cot_tan_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_TAN")

///|
/// `COT_TAN`
pub fn cot_tan() -> @kernel.Thm {
  cot_tan_c.get()
}

///|
/// SUM_PERMUTE_0
fn step_9() -> Unit raise {
  let t303 = @simp.asm_rewrite_tac(@list.List([@arith.add1()]))
  let t302 = @analysis.expand_tac("q")
  let t301 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_lt())]))
  let t300 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t299 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t298 = @simp.rewrite_tac(@list.List([@arith.add1(), @analysis.sum_reindex()]))
  let t297 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(p : (Num) -> Num)((k : Num)) == (n : Num)")), @analysis.real_eq_ladd()]))
  let t304 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x294 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s295 = @equal.rand_conv(x294)
    fn(x296 : @kernel.Term) -> @kernel.Thm raise {
      s295(x296)
    }
  }, @list.List([@realax.real_add_sym()])), t297), t298), @tactics.beta_tac), t299), t300), @tactics.beta_tac), t301), @tactics.disch_tac), t302), @tactics.beta_tac), t303)
  let t293 = @simp.asm_rewrite_tac(@list.List([]))
  let t292 = @analysis.expand_tac("q")
  let t291 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t290 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t305 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_eq()), t290), t291), @tactics.strip_tac), @tactics.beta_tac), t292), t293), t304])
  let t289 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_add_assoc())]))
  let t288 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_two()), @analysis.sum(), @arith.add_clauses()]))
  let t286 = @equal.gsym(@arith.add_suc())
  let t287 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.add_sym()]))(t286)]))
  let t285 = @simp.gen_rewrite_tac(fn(x284 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x278 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s279 = @equal.rator_conv(x278)
      fn(x280 : @kernel.Term) -> @kernel.Thm raise {
        s279(x280)
      }
    })((fn(x281 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s282 = @equal.once_depth_conv(x281)
      fn(x283 : @kernel.Term) -> @kernel.Thm raise {
        s282(x283)
      }
    })(x284))
  }, @list.List([@kernel.assume_rule(@term_syntax.parse_term("(n : Num) == (k : Num) + (d : Num)"))]))
  let t277 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_two())]))
  let t276 = @simp.gen_rewrite_tac(fn(x275 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x271 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x265 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s266 = @equal.rand_conv(x265)
        fn(x267 : @kernel.Term) -> @kernel.Thm raise {
          s266(x267)
        }
      })((fn(x268 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s269 = @equal.rator_conv(x268)
        fn(x270 : @kernel.Term) -> @kernel.Thm raise {
          s269(x270)
        }
      })(x271))
    })((fn(x272 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s273 = @equal.once_depth_conv(x272)
      fn(x274 : @kernel.Term) -> @kernel.Thm raise {
        s273(x274)
      }
    })(x275))
  }, @list.List([@kernel.assume_rule(@term_syntax.parse_term("(n : Num) == (k : Num) + (d : Num)"))]))
  let t262 = @drule.match_mp(@analysis.less_equal_add())
  let t260 = @term_syntax.parse_term("(d : Num)")
  let t264 = @tactics.disch_then(fn(x263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x261 : @kernel.Thm) => @tactics.x_choose_tac(t260, x261))(t262(x263))
  })
  let t259 = @simp.rewrite_tac(@list.List([@arith.le_suc(), @arith.lt_suc_le(), @arith.le_add2()]))
  let t258 = @tactics.undisch_tac(@term_syntax.parse_term("(k : Num) < SUC((n : Num))"))
  let t257 = @tactics.disch_then(fn(x248 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x248
    @simp.gen_rewrite_tac(fn(x256 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x250 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s251 = @equal.rand_conv(x250)
        fn(x252 : @kernel.Term) -> @kernel.Thm raise {
          s251(x252)
        }
      })((fn(x253 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s254 = @equal.once_depth_conv(x253)
        fn(x255 : @kernel.Term) -> @kernel.Thm raise {
          s254(x255)
        }
      })(x256))
    }, @list.List([@equal.gsym(th_4)]))
  })
  let t306 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x241
    @tactics.first_assum(fn(x247 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s244 = @tactics.mp_tac(x243)
        fn(x245 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s244(x245)
        }
      })((fn(x246 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x246)(th_3)
      })(x247))
    })
  }), t257), @tactics.beta_tac), t258), t259), t264), t276), t277), t285), t287), t288), @tactics.beta_tac), t289), @tactics.binop_tac), t305)
  let t234 = @simp.asm_rewrite_tac(@list.List([@analysis.less_suc_refl()]))
  let t233 = @tactics.exists_tac(@term_syntax.parse_term("SUC((x1 : Num))"))
  let t232 = @tactics.match_mp_tac(@arith.lt_trans())
  let t231 = @simp.rewrite_tac(@list.List([]))
  let t230 = @tactics.disch_then(fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t228 = @tactics.conv_tac(@class.contrapos_conv)
  let t227 = @tactics.undisch_tac(@term_syntax.parse_term("!((x1 : Num) < (k : Num))"))
  let t235 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s224 = @tactics.subst_all_tac(x223)
      fn(x225 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s224(x225)
      }
    })(@equal.sym(x226))
  }), t227), t228), t230), t231), t232), t233), t234)
  let t222 = @simp.asm_rewrite_tac(@list.List([@analysis.less_suc_refl()]))
  let t221 = @tactics.exists_tac(@term_syntax.parse_term("SUC((x2 : Num))"))
  let t220 = @tactics.match_mp_tac(@arith.lt_trans())
  let t219 = @simp.rewrite_tac(@list.List([]))
  let t218 = @tactics.disch_then(fn(x217 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t216 = @tactics.conv_tac(@class.contrapos_conv)
  let t215 = @tactics.undisch_tac(@term_syntax.parse_term("!((x2 : Num) < (k : Num))"))
  let t236 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s213 = @tactics.subst_all_tac(x212)
    fn(x214 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s213(x214)
    }
  }), t215), t216), t218), t219), t220), t221), t222), t235])
  let t211 = @simp.rewrite_tac(@list.List([@nums.suc_inj()]))
  let t210 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t237 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x203
    @tactics.disch_then(fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s206 = @tactics.mp_tac(x205)
        fn(x207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s206(x207)
        }
      })((fn(x208 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x208)(th_2)
      })(x209))
    })
  }), t210), t211), t236)
  let t202 = @simp.asm_rewrite_tac(@list.List([]))
  let t201 = @tactics.match_mp_tac(@analysis.less_suc())
  let t200 = @simp.asm_rewrite_tac(@list.List([@arith.lt_suc()]))
  let t238 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @class.cond_cases_tac), t200), t201), t202), t237])
  let t184 = @simp.asm_rewrite_tac(@list.List([]))
  let t178 = @term_syntax.parse_term("if (x2 : Num) < (k : Num) { x2 } else { SUC(x2) }")
  let t179 = @list.List([@term_syntax.parse_term("if (x1 : Num) < (k : Num) { x1 } else { SUC(x1) }"), t178])
  let t183 = @tactics.disch_then(fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x175 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s176 = @tactics.mp_tac(x175)
        fn(x177 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s176(x177)
        }
      })(((x180 : @kernel.Thm) => @bool.specl(t179, x180))(x181))
    })(@bool.conjunct2(x182))
  })
  let t174 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.exists_unique_conv))
  let t172 = @kernel.assume_rule(@term_syntax.parse_term("(y : Num) < (n : Num)"))
  let t173 = @simp.rewrite_tac(@list.List([@drule.match_mp(@analysis.less_suc())(t172)]))
  let t168 = @term_syntax.parse_term("(y : Num)")
  let t171 = @tactics.disch_then(fn(x170 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s166 = @tactics.mp_tac(x165)
      fn(x167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s166(x167)
      }
    })(((x169 : @kernel.Thm) => @bool.spec(t168, x169))(x170))
  })
  let t164 = @tactics.undisch_tac(@term_syntax.parse_term("∀ y : Num, y < SUC((n : Num)) → existsunique((x : Num) => x < SUC(n) && (p : (Num) -> Num)(x) == y)"))
  let t162 = @term_syntax.parse_term("(x2 : Num)")
  let t163 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : Num)"), t162]))
  let t160 = @tactics.disch_then(fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x158
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t157 = @simp.rewrite_tac(@list.List([]))
  let t161 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @analysis.expand_tac("q")), @tactics.beta_tac), @class.cond_cases_tac), t157), t160])
  let t239 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ z : Num, (q : (Num) -> Num)(z) == (p : (Num) -> Num)(if z < (k : Num) { z } else { SUC(z) })"), fn(x154 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s155 = @tactics.mp_tac(x154)
    fn(x156 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s155(x156)
    }
  }), t161), t163), @tactics.strip_tac), t164), t171), t173), t174), t183), t184), fn(x199 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x198 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x196 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x192 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x185 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x186 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s187 = @tactics.subgoal_then(x185, x186)
              fn(x188 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s187(x188)
              }
            }
          })(x192)(fn(x189 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s190 = @tactics.mp_tac(x189)
            fn(x191 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s190(x191)
            }
          })
        })(((x195 : @kernel.Term) => @lib.funpow(2, fn(x194 : @kernel.Term) -> @kernel.Term raise {
          (fn(x193 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            x193.0
          })(@basics.dest_imp(x194))
        }, x195))(x196))
      })((fn(x197 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x197.1
      })(x198))
    })(x199)(x199)
  }), t238)
  let t149 = @simp.asm_rewrite_tac(@list.List([@arith.lt_refl()]))
  let t148 = @tactics.undisch_tac(@term_syntax.parse_term("(y : Num) < (n : Num)"))
  let t150 = @tactics.then_tac(@tactics.then_tac(@tactics.subst_all_tac(@kernel.assume_rule(@term_syntax.parse_term("(p : (Num) -> Num)((x : Num)) == (n : Num)"))), t148), t149)
  let t146 = @simp.rewrite_rule(@list.List([@arith.add_clauses()]))(@analysis.less_add_suc())
  let t147 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_lt()), t146]))
  let t145 = @tactics.conv_tac(@class.contrapos_conv)
  let t144 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.le_suc_lt())]))
  let t143 = @tactics.undisch_tac(@term_syntax.parse_term("(k : Num) + (d : Num) < k"))
  let t142 = @simp.rewrite_tac(@list.List([]))
  let t141 = @simp.asm_rewrite_tac(@list.List([]))
  let t140 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.lt_suc()])))
  let t139 = @simp.rewrite_tac(@list.List([@analysis.suc_sub1()]))
  let t138 = @tactics.disch_then(fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s136 = @tactics.subst_all_tac(x135)
    fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s136(x137)
    }
  })
  let t134 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.add_clauses()]))
  let t130 = @drule.match_mp(@analysis.less_add_1())
  let t131 = @tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s128 = @tactics.mp_tac(x127)
    fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s128(x129)
    }
  })
  let t133 = @tactics.disch_then(fn(x132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t131(t130(x132))
  })
  let t126 = @tactics.undisch_tac(@term_syntax.parse_term("(k : Num) < (x : Num)"))
  let t125 = @analysis.expand_tac("q")
  let t151 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : Num) - 1")), t125), @tactics.beta_tac), t126), t133), t134), t138), t139), t140), t141), @class.cond_cases_tac), t142), t143), t144), t145), t147), t150])
  let t124 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s119 = @tactics.assume_tac(x118)
    fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s119(x120)
    }
  }, fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s122 = @tactics.subst_all_tac(x121)
    fn(x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s122(x123)
    }
  }))
  let t117 = @simp.rewrite_tac(@list.List([@arith.le_lt()]))
  let t152 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("(k : Num) <= (x : Num)"))), t117), t124), t151)
  let t116 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.lt_suc_le()), @arith.le_add2()]))
  let t115 = @tactics.undisch_tac(@term_syntax.parse_term("(k : Num) < SUC((n : Num))"))
  let t114 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le(), @real.real_of_num_lt()]))
  let t113 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((k : Num))"))
  let t112 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t111 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_lt())]))
  let t110 = @simp.asm_rewrite_tac(@list.List([]))
  let t109 = @analysis.expand_tac("q")
  let t153 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : Num)")), t109), @tactics.beta_tac), t110), t111), t112), t113), t114), t115), t116), t152])
  let t108 = @term_syntax.parse_term("(k : Num)")
  let t240 = @list.List([@tactics.thenl(@tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Num)"), t108]), @arith.lte_cases())), t153), t239])
  let t105 = @tactics.x_choose_then(@term_syntax.parse_term("(x : Num)"))(@tactics.strip_assume_tac)
  let t107 = @tactics.disch_then(fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t105(@bool.conjunct1(x106))
  })
  let t104 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.exists_unique_conv))
  let t102 = @tactics.disch_then(fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x93
    @tactics.disch_then(fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s96 = @tactics.mp_tac(x95)
        fn(x97 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s96(x97)
        }
      })((fn(x100 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x98 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x99 : @kernel.Thm) -> @kernel.Thm raise {
            @bool.mp(x98, x99)
          }
        })(x100)(th)
      })(x101))
    })
  })
  let t92 = @simp.asm_rewrite_tac(@list.List([@analysis.less_suc_refl()]))
  let t91 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t103 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.lt_trans()), t91), t92), t102])
  let t72 = @term_syntax.parse_term("(y : Num)")
  let t75 = @tactics.disch_then(fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s70 = @tactics.mp_tac(x69)
      fn(x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s70(x71)
      }
    })(((x73 : @kernel.Thm) => @bool.spec(t72, x73))(x74))
  })
  let t67 = @term_syntax.parse_term("∀ y : Num, y < SUC((n : Num)) → existsunique((x : Num) => x < SUC(n) && (p : (Num) -> Num)(x) == y)")
  let t68 = (fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s65 = @tactics.mp_tac(x64)
    fn(x66 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s65(x66)
    }
  })(@kernel.assume_rule(t67))
  let t307 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)")), @tactics.disch_tac), t68), t75), fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x87 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x83 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x76 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x77 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s78 = @tactics.subgoal_then(x76, x77)
              fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s78(x79)
              }
            }
          })(x83)(fn(x80 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s81 = @tactics.mp_tac(x80)
            fn(x82 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s81(x82)
            }
          })
        })(((x86 : @kernel.Term) => @lib.funpow(2, fn(x85 : @kernel.Term) -> @kernel.Term raise {
          (fn(x84 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            x84.0
          })(@basics.dest_imp(x85))
        }, x86))(x87))
      })((fn(x88 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x88.1
      })(x89))
    })(x90)(x90)
  }), t103), t104), t107), @tactics.conj_tac), t240), t306])
  let t63 = @tactics.subgoal_then(@term_syntax.parse_term("∀ y : Num, y < (n : Num) → existsunique((x : Num) => x < n && (q : (Num) -> Num)(x) == y)"), fn(x60 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s61 = @tactics.mp_tac(x60)
    fn(x62 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s61(x62)
    }
  })
  let t59 = @simp.abbrev_tac(@term_syntax.parse_term("(q : (Num) -> Num) == ((r : Num) => if r < (k : Num) { (p : (Num) -> Num)(r) } else { p(SUC(r)) })"))
  let t58 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t57 = @simp.gen_rewrite_tac(fn(x54 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s55 = @equal.rand_conv(x54)
    fn(x56 : @kernel.Term) -> @kernel.Thm raise {
      s55(x56)
    }
  }, @list.List([@analysis.sum()]))
  let t53 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(@tactics.strip_assume_tac))
  let t52 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s47 = @tactics.mp_tac(x46)
    fn(x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s47(x48)
    }
  }, fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s50 = @tactics.assume_tac(x49)
    fn(x51 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s50(x51)
    }
  }))
  let t45 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.exists_unique_conv))
  let t44 = @simp.rewrite_tac(@list.List([@analysis.less_suc_refl()]))
  let t40 = @term_syntax.parse_term("(n : Num)")
  let t43 = @tactics.first_assum(fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s38 = @tactics.mp_tac(x37)
      fn(x39 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s38(x39)
      }
    })(((x41 : @kernel.Thm) => @bool.spec(t40, x41))(x42))
  })
  let t36 = @tactics.try_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.sum()])), @tactics.no_tac))
  let t308 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @tactics.gen_tac), t36), @tactics.disch_tac), @tactics.gen_tac), t43), t44), t45), t52), t53), t57), t58), t59), t63), t307)
  sum_permute_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ p : (Num) -> Num, (∀ y : Num, y < n → existsunique((x : Num) => x < n && p(x) == y)) → (∀ f : (Num) -> Real, sum((0, n), (n : Num) => f(p(n))) == sum((0, n), f))"), t308))
}

///|
let sum_permute_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUM_PERMUTE_0")

///|
/// `SUM_PERMUTE_0`
pub fn sum_permute_0() -> @kernel.Thm {
  sum_permute_0_c.get()
}

///|
/// SUM_REVERSE_0
fn step_10() -> Unit raise {
  let t332 = @tactics.pop_assum(fn(x329 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s330 = @tactics.mp_tac(x329)
    fn(x331 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s330(x331)
    }
  })
  let t328 = @tactics.repeat_tac(@tactics.gen_tac)
  let t327 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) - 1 - (m : Num)"))
  let t326 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t325 = @simp.rewrite_tac(@list.List([@theorems.exists_unique_thm()]))
  let t324 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t311 = @simp.rewrite_tac(@list.List([]))
  let t309 = @term_syntax.parse_term("(x : Num) => (n : Num) - 1 - x")
  let t310 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t309]), sum_permute_0()))
  let t333 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t310), t311), fn(x323 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x322 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x320 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x318 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x312 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x313 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s314 = @tactics.subgoal_then(x312, x313)
              fn(x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s314(x315)
              }
            }
          })(x318)(fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x316
            @simp.simp_tac(@list.List([th]))
          })
        })(((x319 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x319))(x320))
      })((fn(x321 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x321.1
      })(x322))
    })(x323)(x323)
  }), t324), t325), @tactics.disch_tac), t326), t327), @tactics.conj_tac), t328), t332), @int.arith_tac)
  sum_reverse_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ f : (Num) -> Real, sum((0, n), f) == sum((0, n), (k : Num) => f(n - 1 - k))"), t333))
}

///|
let sum_reverse_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUM_REVERSE_0")

///|
/// `SUM_REVERSE_0`
pub fn sum_reverse_0() -> @kernel.Thm {
  sum_reverse_0_c.get()
}

///|
/// SUM_REVERSE
fn step_11() -> Unit raise {
  let t345 = @tactics.disch_then(fn(x343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x343
    @tactics.then_tac(@tactics.ap_term_tac, @tactics.mp_tac(th))
  })
  let t342 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.le_0()]))
  let t341 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t340 = @simp.rewrite_tac(@list.List([]))
  let t339 = @simp.gen_rewrite_tac(fn(x336 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s337 = @equal.land_conv(x336)
    fn(x338 : @kernel.Term) -> @kernel.Thm raise {
      s337(x338)
    }
  }, @list.List([sum_reverse_0()]))
  let t335 = @simp.rewrite_tac(@list.List([@analysis.sum_reindex()]))
  let t334 = @tactics.subst1_tac(@int.arith_rule(@term_syntax.parse_term("(m : Num) == 0 + m")))
  let t346 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t334), t335), t339), t340), t341), @tactics.gen_tac), t342), t345), @int.arith_tac)
  sum_reverse_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ f : (Num) -> Real, sum((m, n), f) == sum((m, n), (k : Num) => f(n + 2 * m - 1 - k))"), t346))
}

///|
let sum_reverse_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUM_REVERSE")

///|
/// `SUM_REVERSE`
pub fn sum_reverse() -> @kernel.Thm {
  sum_reverse_c.get()
}

///|
/// MCLAURIN_SIN
fn step_12() -> Unit raise {
  let t461 = @simp.rewrite_tac(@list.List([@real.real_abs_pow(), @analysis.real_le_refl()]))
  let t459 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_neg(), @transc.sin_bound(), @transc.cos_bound()]))
  let t458 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t457 = @simp.simp_tac(@list.List([@real.real_le_inv_eq(), @analysis.real_pos()]))
  let t456 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t455 = @simp.rewrite_tac(@list.List([@real.real_abs_inv(), @calc_int.real_abs_num()]))
  let t454 = @simp.gen_rewrite_tac(fn(x451 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s452 = @equal.rand_conv(x451)
    fn(x453 : @kernel.Term) -> @kernel.Thm raise {
      s452(x453)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t460 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_abs_mul()])), t454), t455), t456), t457), t458), t459), @tactics.all_tac])
  let t450 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t449 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t448 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_inv_mul()]))
  let t446 = @simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @arith.even_add(), @arith.even_mult(), @calc_num.arith_even(), @real.real_pow_one()]))
  let t445 = @simp.simp_tac(@list.List([@arith.div_mult(), @calc_num.arith_eq()]))
  let t441 = @int.arith_rule(@term_syntax.parse_term("(x : Num) * 4 == 2 * (2 * x)"))
  let t442 = @int.arith_rule(@term_syntax.parse_term("(x : Num) * 4 + 2 == 2 * (2 * x + 1)"))
  let t443 = @int.arith_rule(@term_syntax.parse_term("(x : Num) + 3 - 1 == x + 2"))
  let t444 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) + 1 - 1 == x")), t443, t442, t441]))
  let t440 = @simp.rewrite_tac(@list.List([@realax.real_div(), @analysis.real_mul_lzero()]))
  let t439 = @simp.rewrite_tac(@list.List([]))
  let t438 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t437 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t435 = @term_syntax.parse_term("(d : Num)")
  let t436 = @tactics.spec_tac(@term_syntax.parse_term("MOD((r : Num), 4)"), t435)
  let t434 = @tactics.undisch_tac(@term_syntax.parse_term("MOD((r : Num), 4) < 4"))
  let t433 = @simp.rewrite_tac(@list.List([@arith.even_add(), @arith.even_mult(), @calc_num.arith_even()]))
  let t432 = @tactics.disch_then(fn(x422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x422
    let t431 = @tactics.mp_tac(@equal.sym(th_1))
    @tactics.then_tac(@simp.gen_rewrite_tac(fn(x430 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x424 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s425 = @equal.rand_conv(x424)
        fn(x426 : @kernel.Term) -> @kernel.Thm raise {
          s425(x426)
        }
      })((fn(x427 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s428 = @equal.once_depth_conv(x427)
        fn(x429 : @kernel.Term) -> @kernel.Thm raise {
          s428(x429)
        }
      })(x430))
    }, @list.List([th_1])), t431)
  })
  let t421 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x415 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s416 = @tactics.mp_tac(x415)
    fn(x417 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s416(x417)
    }
  }, fn(x418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s419 = @tactics.assume_tac(x418)
    fn(x420 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s419(x420)
    }
  }))
  let t414 = @simp.rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t412 = @term_syntax.parse_term("4")
  let t413 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(r : Num)"), t412]), @arith.division()))
  let t411 = @simp.rewrite_tac(@list.List([@transc.sin_0(), @transc.cos_0(), @analysis.real_neg_0()]))
  let t410 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t447 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_eq()), t410), @tactics.strip_tac), t411), @tactics.ap_thm_tac), @tactics.ap_term_tac), t413), t414), t421), t432), t433), t434), t436), t437), t438), t439), t440), t444), t445), t446), @tactics.all_tac])
  let t409 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == (y : Real) && abs((u : Real)) <= (v : Real) → abs(x + u - y) <= v")))
  let t407 = @tactics.conjuncts_then2(fn(x401 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s402 = @tactics.assume_tac(x401)
    fn(x403 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s402(x403)
    }
  }, fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s405 = @tactics.subst1_tac(x404)
    fn(x406 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s405(x406)
    }
  })
  let t408 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Real)"))(t407))
  let t396 = @term_syntax.parse_term("(n : Num)")
  let t397 = @list.List([@term_syntax.parse_term("(x : Real)"), t396])
  let t400 = @tactics.disch_then(fn(x399 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x393 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s394 = @tactics.mp_tac(x393)
      fn(x395 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s394(x395)
      }
    })(((x398 : @kernel.Thm) => @bool.specl(t397, x398))(x399))
  })
  let t391 = @simp.simp_tac(@list.List([@analysis.real_mul_rid(), @analysis.real_neg_neg()]))
  let t381 = @tactics.repeat_tac(@tactics.conj_tac)
  let t380 = @simp.rewrite_tac(@list.List([]))
  let t379 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t378 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t376 = @term_syntax.parse_term("(d : Num)")
  let t377 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t376)
  let t375 = @simp.rewrite_tac(@list.List([@arith.add1(), @equal.gsym(@arith.add_assoc()), @arith.mod_mult_add()]))
  let t374 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s369 = @tactics.subst1_tac(x368)
    fn(x370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s369(x370)
    }
  }, fn(x371 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s372 = @tactics.mp_tac(x371)
    fn(x373 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s372(x373)
    }
  }))
  let t367 = @simp.abbrev_tac(@term_syntax.parse_term("(d : Num) == MOD((m : Num), 4)"))
  let t366 = @simp.rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t364 = @term_syntax.parse_term("4")
  let t365 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t364]), @arith.division()))
  let t363 = @simp.rewrite_tac(@list.List([]))
  let t362 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t361 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t392 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@simp.simp_tac(@list.List([@arith.mod_0(), @calc_num.arith_eq(), @bool.eqt_intro(@bool.spec_all(@class.eta_ax()))])), @tactics.all_tac])), t361), t362), t363), t365), t366), t367), t374), t375), t377), t378), t379), t380), t381), fn(x390 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x389 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x387 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x386 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x385 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x382 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s383 = @tactics.mp_tac(x382)
              fn(x384 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s383(x384)
              }
            })(@transc.diff_conv(x385))
          })(@equal.lhand(x386))
        })(@kernel.rator(x387))
      })((fn(x388 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x388.1
      })(x389))
    })(x390)(x390)
  }), t391), @tactics.all_tac])
  let t347 = @term_syntax.parse_term("(n : Num) => (x : Real) => if MOD(n, 4) == 0 { sin(x) } else { if MOD(n, 4) == 1 { cos(x) } else { if MOD(n, 4) == 2 { -sin(x) } else { -cos(x) } } }")
  let t348 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("sin"), t347]), @transc.mclaurin_all_le()))
  let t462 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t348), fn(x360 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x359 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x357 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x355 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x349 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x350 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s351 = @tactics.subgoal_then(x349, x350)
              fn(x352 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s351(x352)
              }
            }
          })(x355)(fn(x353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x353
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x356 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x356))(x357))
      })((fn(x358 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x358.1
      })(x359))
    })(x360)(x360)
  }), t392), t400), t408), t409), @tactics.conj_tac), t447), t448), t449), t450), @tactics.conj_tac), t460), t461)
  mclaurin_sin_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, abs(sin(x) - sum((0, n), (m : Num) => (if EVEN(m) { real_of_num(0) } else { pow(-real_of_num(1), DIV(m - 1, 2)) / real_of_num(FACT(m)) }) * pow(x, m))) <= inv(real_of_num(FACT(n))) * pow(abs(x), n)"), t462))
}

///|
let mclaurin_sin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MCLAURIN_SIN")

///|
/// `MCLAURIN_SIN`
pub fn mclaurin_sin() -> @kernel.Thm {
  mclaurin_sin_c.get()
}

///|
/// COT_HALF_TAN
fn step_13() -> Unit raise {
  let t508 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid(), @realax.real_mul_lid(), @realarith.real_pow_2()]))
  let t507 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t506 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(h : Real) * ((c : Real) * (s' : Real) - (s : Real) * (c' : Real)) * ((t : Real) * (s * c)) == t * h * (c * (c * (s * s')) - s * (s * (c * c')))"))]))
  let t505 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t504 = @simp.asm_simp_tac(@list.List([@real.real_div_rmul(), @realarith.real_entire(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t503 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * (sin((y : Real)) * cos(y))"))
  let t502 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t500 = @simp.simp_tac(@list.List([@int.integer(), @calc_int.real_abs_neg(), @calc_int.real_abs_num(), @class.not_exists_thm()]))
  let t499 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t493 = @term_syntax.parse_term("real_abs")
  let t496 = @tactics.disj_cases_then(fn(x495 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x490 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s491 = @tactics.mp_tac(x490)
      fn(x492 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s491(x492)
      }
    })(((x494 : @kernel.Thm) => @equal.ap_term(t493, x494))(x495))
  })
  let t498 = @tactics.disch_then(@tactics.choose_then(fn(x497 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t496(@bool.conjunct2(x497))
  }))
  let t489 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) || a && (c : Bool)) == (a && (b || c))"))]))
  let t488 = @simp.rewrite_tac(@list.List([@theorems.or_exists_thm()]))
  let t487 = @simp.simp_tac(@list.List([@equal.gsym(@calc_int.real_mul_lneg()), @real.real_eq_mul_rcancel(), @realarith.real_entire(), @real.real_inv_eq_0(), @realax.real_of_num_eq(), @calc_num.arith_eq(), @analysis.real_lt_imp_nz(), @transc.pi_pos()]))
  let t486 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * ((b : Real) * (c : Real)) == (d : Real)) == (b * (a * c) == d)"))]))
  let t485 = @simp.rewrite_tac(@list.List([@transc.sin_zero(), @transc.cos_zero(), @realax.real_div()]))
  let t501 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@analysis.expand_tac("y"), t485), @tactics.conj_tac), t486), t487), t488), t489), t498), t499), t500), @tactics.all_tac])
  let t484 = @tactics.subgoal_then(@term_syntax.parse_term("!(sin((y : Real)) == real_of_num(0)) && !(cos(y) == real_of_num(0))"), @tactics.strip_assume_tac)
  let t483 = @simp.rewrite_tac(@list.List([@transc.cos_double(), @transc.sin_double()]))
  let t482 = @simp.abbrev_tac(@term_syntax.parse_term("(y : Real) == pi * ((x : Real) / real_of_num(2))"))
  let t480 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t479 = @simp.simp_tac(@list.List([@real.real_div_lmul(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t478 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == a * c * b")
  let t481 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t478)])), t479), t480), @tactics.all_tac])
  let t477 = @tactics.subgoal_then(@term_syntax.parse_term("pi * (x : Real) == real_of_num(2) * (pi * (x / real_of_num(2)))"), fn(x468 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x468
    @simp.gen_rewrite_tac(fn(x476 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x470 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s471 = @equal.land_conv(x470)
        fn(x472 : @kernel.Term) -> @kernel.Thm raise {
          s471(x472)
        }
      })((fn(x473 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s474 = @equal.once_depth_conv(x473)
        fn(x475 : @kernel.Term) -> @kernel.Thm raise {
          s474(x475)
        }
      })(x476))
    }, @list.List([th]))
  })
  let t467 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t466 = @simp.rewrite_tac(@list.List([cot(), @transc.tan()]))
  let t465 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t464 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t463 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_add_rdistrib(), @realax.real_add_ldistrib()]))
  let t509 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t463), t464), t465), t466), t467), t477), t481), t482), t483), t484), t501), t502), t503), t504), t505), t506), t507), t508)
  cot_half_tan_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) → cot(pi * x) == real_of_num(1) / real_of_num(2) * (cot(pi * (x / real_of_num(2))) - tan(pi * (x / real_of_num(2))))"), t509))
}

///|
let cot_half_tan_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_HALF_TAN")

///|
/// `COT_HALF_TAN`
pub fn cot_half_tan() -> @kernel.Thm {
  cot_half_tan_c.get()
}

///|
/// COT_HALF_POS
fn step_14() -> Unit raise {
  let t556 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid(), @realax.real_mul_lid(), @realarith.real_pow_2()]))
  let t555 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t554 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((h : Real) * ((c : Real) * (s' : Real)) + h * (-(s : Real) * (c' : Real))) * ((t : Real) * (s * c)) == t * h * (c * (c * (s * s')) - s * (s * (c * c')))"))]))
  let t553 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t552 = @simp.asm_simp_tac(@list.List([@real.real_div_rmul(), @realarith.real_entire(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t551 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * (sin((y : Real)) * cos(y))"))
  let t550 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t548 = @simp.simp_tac(@list.List([@int.integer(), @calc_int.real_abs_neg(), @calc_int.real_abs_num(), @class.not_exists_thm()]))
  let t547 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t541 = @term_syntax.parse_term("real_abs")
  let t544 = @tactics.disj_cases_then(fn(x543 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s539 = @tactics.mp_tac(x538)
      fn(x540 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s539(x540)
      }
    })(((x542 : @kernel.Thm) => @equal.ap_term(t541, x542))(x543))
  })
  let t546 = @tactics.disch_then(@tactics.choose_then(fn(x545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t544(@bool.conjunct2(x545))
  }))
  let t537 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) || a && (c : Bool)) == (a && (b || c))"))]))
  let t536 = @simp.rewrite_tac(@list.List([@theorems.or_exists_thm()]))
  let t535 = @simp.simp_tac(@list.List([@equal.gsym(@calc_int.real_mul_lneg()), @real.real_eq_mul_rcancel(), @realarith.real_entire(), @real.real_inv_eq_0(), @realax.real_of_num_eq(), @calc_num.arith_eq(), @analysis.real_lt_imp_nz(), @transc.pi_pos()]))
  let t534 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * ((b : Real) * (c : Real)) == (d : Real)) == (b * (a * c) == d)"))]))
  let t533 = @simp.rewrite_tac(@list.List([@transc.sin_zero(), @transc.cos_zero(), @realax.real_div()]))
  let t549 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@analysis.expand_tac("y"), t533), @tactics.conj_tac), t534), t535), t536), t537), t546), t547), t548), @tactics.all_tac])
  let t532 = @tactics.subgoal_then(@term_syntax.parse_term("!(sin((y : Real)) == real_of_num(0)) && !(cos(y) == real_of_num(0))"), @tactics.strip_assume_tac)
  let t531 = @simp.rewrite_tac(@list.List([@transc.cos_double(), @transc.sin_double()]))
  let t530 = @simp.abbrev_tac(@term_syntax.parse_term("(y : Real) == pi * ((x : Real) / real_of_num(2))"))
  let t528 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t527 = @simp.simp_tac(@list.List([@real.real_div_lmul(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t526 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == a * c * b")
  let t529 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t526)])), t527), t528), @tactics.all_tac])
  let t525 = @tactics.subgoal_then(@term_syntax.parse_term("pi * (x : Real) == real_of_num(2) * (pi * (x / real_of_num(2)))"), fn(x516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x516
    @simp.gen_rewrite_tac(fn(x524 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x518 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s519 = @equal.land_conv(x518)
        fn(x520 : @kernel.Term) -> @kernel.Thm raise {
          s519(x520)
        }
      })((fn(x521 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s522 = @equal.once_depth_conv(x521)
        fn(x523 : @kernel.Term) -> @kernel.Thm raise {
          s522(x523)
        }
      })(x524))
    }, @list.List([th]))
  })
  let t515 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t514 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rzero(), @realax.real_add_lid(), @analysis.real_sub_lzero()]))
  let t513 = @simp.rewrite_tac(@list.List([cot(), @transc.cos_add(), @transc.sin_add(), @transc.cos_pi2(), @transc.sin_pi2()]))
  let t512 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t511 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t510 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_add_rdistrib(), @realax.real_add_ldistrib()]))
  let t557 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t510), t511), t512), t513), t514), t515), t525), t529), t530), t531), t532), t549), t550), t551), t552), t553), t554), t555), t556)
  cot_half_pos_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) → cot(pi * x) == real_of_num(1) / real_of_num(2) * (cot(pi * (x / real_of_num(2))) + cot(pi * ((x + real_of_num(1)) / real_of_num(2))))"), t557))
}

///|
let cot_half_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_HALF_POS")

///|
/// `COT_HALF_POS`
pub fn cot_half_pos() -> @kernel.Thm {
  cot_half_pos_c.get()
}

///|
/// COT_HALF_NEG
fn step_15() -> Unit raise {
  let t565 = @simp.rewrite_tac(@list.List([@analysis.real_neg_neg(), @analysis.real_mul_rid()]))
  let t564 = @simp.rewrite_tac(@list.List([@realax.real_div(), @calc_int.real_mul_rneg(), @calc_int.real_mul_lneg(), @real.real_inv_neg()]))
  let t563 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rzero(), @calc_int.real_add_rid(), @analysis.real_sub_rzero()]))
  let t562 = @simp.rewrite_tac(@list.List([cot(), @transc.sin_add(), @transc.cos_add(), @transc.sin_pi(), @transc.cos_pi()]))
  let t561 = @simp.simp_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_mul_rid(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t560 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_add_rdistrib(), @realax.real_add_ldistrib()]))
  let t559 = @simp.abbrev_tac(@term_syntax.parse_term("(y : Real) == (x : Real) - real_of_num(1)"))
  let t558 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + real_of_num(1) == x - real_of_num(1) + real_of_num(2)")))
  let t566 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.asm_simp_tac(@list.List([cot_half_pos()]))), @tactics.ap_term_tac), @tactics.ap_term_tac), t558), t559), t560), t561), t562), t563), t564), t565)
  cot_half_neg_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) → cot(pi * x) == real_of_num(1) / real_of_num(2) * (cot(pi * (x / real_of_num(2))) + cot(pi * ((x - real_of_num(1)) / real_of_num(2))))"), t566))
}

///|
let cot_half_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_HALF_NEG")

///|
/// `COT_HALF_NEG`
pub fn cot_half_neg() -> @kernel.Thm {
  cot_half_neg_c.get()
}

///|
/// COT_HALF_MULTIPLE
fn step_16() -> Unit raise {
  let t654 = @simp.rewrite_tac(@list.List([@calc_int.real_add_ac(), @arith.add_ac()]))
  let t653 = @tactics.conv_tac(@equal.once_depth_conv(@equal.alpha_conv(@term_syntax.parse_term("(j : Num)"))))
  let t652 = @simp.rewrite_tac(@list.List([@analysis.sum_add()]))
  let t650 = @equal.gsym(@bool.conjunct2(@realax.real_pow()))
  let t651 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.real_mul_sym()]))(t650)]))
  let t648 = @equal.gsym(@real.real_inv_mul())
  let t649 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc()), t648]))
  let t647 = @simp.rewrite_tac(@list.List([@arith.exp(), @arith.mult_2(), @equal.gsym(@simp.once_rewrite_rule(@list.List([@real.real_eq_sub_ladd()]))(@analysis.sum_offset()))]))
  let t644 = @equal.gsym(@calc_int.real_of_num_pow())
  let t645 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid(), @equal.gsym(@realax.real_of_num_add()), t644]))
  let t643 = @simp.asm_simp_tac(@list.List([@real.real_div_lmul(), @analysis.real_lt_imp_nz(), real_pow2_clauses(), @analysis.real_sub_ldistrib()]))
  let t642 = @tactics.exists_tac(@term_syntax.parse_term("pow(real_of_num(2), (n : Num))"))
  let t646 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.real_eq_lcancel_imp())), t642), t643), t645), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t641 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, ((x : Real) - real_of_num(k)) / pow(real_of_num(2), (n : Num)) - real_of_num(1) == (x - real_of_num(EXP(2, n) + k)) / pow(real_of_num(2), n)"), fn(x639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x639
    @simp.once_rewrite_tac(@list.List([th_4]))
  })
  let t637 = @simp.rewrite_tac(@list.List([@calc_int.real_add_ac()]))
  let t635 = @equal.gsym(@calc_int.real_of_num_pow())
  let t636 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid(), @equal.gsym(@realax.real_of_num_add()), t635]))
  let t634 = @simp.asm_simp_tac(@list.List([@real.real_div_lmul(), @analysis.real_lt_imp_nz(), real_pow2_clauses(), @realax.real_add_ldistrib()]))
  let t633 = @tactics.exists_tac(@term_syntax.parse_term("pow(real_of_num(2), (n : Num))"))
  let t638 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.real_eq_lcancel_imp())), t633), t634), t636), t637), @tactics.all_tac])
  let t632 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, ((x : Real) + real_of_num(k)) / pow(real_of_num(2), (n : Num)) + real_of_num(1) == (x + real_of_num(EXP(2, n) + k)) / pow(real_of_num(2), n)"), fn(x630 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x630
    @simp.once_rewrite_tac(@list.List([th_3]))
  })
  let t628 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t629 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_pow(), @real.real_pow_add(), @real.real_inv_mul(), @equal.gsym(@realax.real_mul_assoc())])), t628)])
  let t627 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t626 = @simp.once_rewrite_tac(@list.List([@realax.real_div()]))
  let t625 = @simp.gen_rewrite_tac(fn(x624 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x618 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s619 = @equal.land_conv(x618)
      fn(x620 : @kernel.Term) -> @kernel.Thm raise {
        s619(x620)
      }
    })((fn(x621 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s622 = @equal.land_conv(x621)
      fn(x623 : @kernel.Term) -> @kernel.Thm raise {
        s622(x623)
      }
    })(x624))
  }, @list.List([@realax.real_mul_sym()]))
  let t617 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_add_ldistrib()), @analysis.sum_cmul()]))
  let t612 = @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))
  let t613 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@real.real_div_lmul(), real_pow2_clauses(), @analysis.real_lt_imp_nz()])), @calc_rat.real_arith_tac), t612])
  let t611 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == pow(real_of_num(2), (n : Num)) * ((x - real_of_num((k : Num))) / pow(real_of_num(2), n)) + real_of_num(k)"), fn(x602 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x602
    @simp.gen_rewrite_tac(fn(x610 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x604 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s605 = @equal.rand_conv(x604)
        fn(x606 : @kernel.Term) -> @kernel.Thm raise {
          s605(x606)
        }
      })((fn(x607 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s608 = @equal.rand_conv(x607)
        fn(x609 : @kernel.Term) -> @kernel.Thm raise {
          s608(x609)
        }
      })(x610))
    }, @list.List([th_2]))
  })
  let t601 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t600 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t614 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(cot_half_neg()), t600), t601), t611), t613)
  let t598 = @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))
  let t599 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@real.real_div_lmul(), real_pow2_clauses(), @analysis.real_lt_imp_nz()])), @calc_rat.real_arith_tac), t598])
  let t597 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == pow(real_of_num(2), (n : Num)) * ((x + real_of_num((k : Num))) / pow(real_of_num(2), n)) - real_of_num(k)"), fn(x588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x588
    @simp.gen_rewrite_tac(fn(x596 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x590 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s591 = @equal.rand_conv(x590)
        fn(x592 : @kernel.Term) -> @kernel.Thm raise {
          s591(x592)
        }
      })((fn(x593 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s594 = @equal.rand_conv(x593)
        fn(x595 : @kernel.Term) -> @kernel.Thm raise {
          s594(x595)
        }
      })(x596))
    }, @list.List([th_1]))
  })
  let t587 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t586 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t615 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(cot_half_pos()), t586), t587), t597), t599), t614])
  let t585 = @simp.rewrite_tac(@list.List([]))
  let t584 = @tactics.disch_then(fn(x583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t582 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t581 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t616 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac), t581), t582), t584), t585), @tactics.binop_tac), t615), @tactics.all_tac])
  let t580 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, EXP(2, (n : Num))), (k : Num) => real_of_num(1) / real_of_num(2) * (cot(pi * (((x : Real) + real_of_num(k)) / pow(real_of_num(2), n) / real_of_num(2))) + cot(pi * (((x + real_of_num(k)) / pow(real_of_num(2), n) + real_of_num(1)) / real_of_num(2)))) + real_of_num(1) / real_of_num(2) * (cot(pi * ((x - real_of_num(k)) / pow(real_of_num(2), n) / real_of_num(2))) + cot(pi * (((x - real_of_num(k)) / pow(real_of_num(2), n) - real_of_num(1)) / real_of_num(2))))) / pow(real_of_num(2), n + 1)"))
  let t579 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t578 = @tactics.first_x_assum(fn(x573 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x573
    @simp.gen_rewrite_tac(fn(x575 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s576 = @equal.land_conv(x575)
      fn(x577 : @kernel.Term) -> @kernel.Thm raise {
        s576(x577)
      }
    }, @list.List([th]))
  })
  let t571 = @simp.simp_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_mul_rid(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t569 = @term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == b * (a * c)")
  let t570 = @simp.rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t569)]))
  let t568 = @simp.rewrite_tac(@list.List([@realax.real_div(), @calc_int.real_add_rid(), @analysis.real_sub_rzero(), @equal.gsym(@real.real_mul_2())]))
  let t567 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.real_sum_conv))
  let t572 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.exp(), @realax.real_pow(), @real.real_div_1(), @arith.add_clauses(), @real.real_pow_1()])), t567), t568), t570), t571), @tactics.all_tac])
  let t655 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @nums.induct_tac), t572), t578), t579), t580), @tactics.conj_tac), t616), t617), t625), t626), t627), @tactics.binop_tac), t629), t632), t638), t641), t646), t647), t649), t651), t652), t653), t654)
  cot_half_multiple_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) → (∀ n : Num, cot(pi * x) == sum((0, EXP(2, n)), (k : Num) => cot(pi * ((x + real_of_num(k)) / pow(real_of_num(2), n))) + cot(pi * ((x - real_of_num(k)) / pow(real_of_num(2), n)))) / pow(real_of_num(2), n + 1))"), t655))
}

///|
let cot_half_multiple_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_HALF_MULTIPLE")

///|
/// `COT_HALF_MULTIPLE`
pub fn cot_half_multiple() -> @kernel.Thm {
  cot_half_multiple_c.get()
}

///|
/// COT_HALF_KNOPP
fn step_17() -> Unit raise {
  let t815 = @equal.gsym(@calc_int.real_of_num_pow())
  let t816 = @simp.asm_simp_tac(@list.List([@arith.lt_imp_le(), @equal.gsym(@real.real_of_num_sub()), t815]))
  let t814 = @list.List([@simp.rewrite_tac(@list.List([@real.real_pow_add(), @realax.real_div(), @real.real_pow_1(), @real.real_inv_mul(), @equal.gsym(@realax.real_mul_assoc())])), @tactics.all_tac])
  let t813 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, x / pow(real_of_num(2), (n : Num)) / real_of_num(2) == x / pow(real_of_num(2), n + 1)"), fn(x811 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x811
    @simp.rewrite_tac(@list.List([th_5]))
  })
  let t810 = @list.List([@simp.simp_tac(@list.List([@real.real_eq_rdiv_eq(), real_pow2_clauses(), @real.real_add_rdistrib(), @analysis.real_sub_rdistrib(), @realax.real_mul_lid(), @real.real_div_rmul(), @analysis.real_lt_imp_nz()])), @tactics.all_tac])
  let t809 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, x / pow(real_of_num(2), (n : Num)) + real_of_num(1) == (x + pow(real_of_num(2), n)) / pow(real_of_num(2), n) && x / pow(real_of_num(2), n) - real_of_num(1) == (x - pow(real_of_num(2), n)) / pow(real_of_num(2), n)"), fn(x807 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x807
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t806 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((p : Num) == 0) → ((k : Num) < p - 1 + 1) == (k < p)")), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t805 = @tactics.undisch_tac(@term_syntax.parse_term("(k : Num) < EXP(2, (n : Num)) - 1 + 1"))
  let t804 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (e : Real) && (d : Real) == e && (b : Real) == (f : Real) && (c : Real) == f → a + b + (c + d) == (e + f) * real_of_num(2)")))
  let t803 = @simp.simp_tac(@list.List([@real.real_eq_ldiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t802 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t801 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t800 = @simp.gen_rewrite_tac(fn(x799 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x793 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s794 = @equal.land_conv(x793)
      fn(x795 : @kernel.Term) -> @kernel.Thm raise {
        s794(x795)
      }
    })((fn(x796 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s797 = @equal.rand_conv(x796)
      fn(x798 : @kernel.Term) -> @kernel.Thm raise {
        s797(x798)
      }
    })(x799))
  }, @list.List([@realax.real_div()]))
  let t792 = @simp.gen_rewrite_tac(fn(x789 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s790 = @equal.land_conv(x789)
    fn(x791 : @kernel.Term) -> @kernel.Thm raise {
      s790(x791)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t788 = @simp.rewrite_tac(@list.List([@arith.le_0(), @arith.add_clauses()]))
  let t787 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t786 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t785 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul())]))
  let t783 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t782 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t781 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t780 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_pow_add(), @real.real_inv_mul(), @realax.real_mul_assoc()]))
  let t779 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t784 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x778 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x772 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s773 = @equal.land_conv(x772)
      fn(x774 : @kernel.Term) -> @kernel.Thm raise {
        s773(x774)
      }
    })((fn(x775 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s776 = @equal.land_conv(x775)
      fn(x777 : @kernel.Term) -> @kernel.Thm raise {
        s776(x777)
      }
    })(x778))
  }, @list.List([@realax.real_mul_sym()])), t779), t780), @tactics.ap_thm_tac), @tactics.ap_term_tac), t781), t782), t783), @tactics.all_tac])
  let t771 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_add())]))
  let t767 = @term_syntax.parse_term("(m : Num)")
  let t768 = @tactics.then_tac(@tactics.spec_tac(@term_syntax.parse_term("EXP(2, (n : Num))"), t767), @int.arith_tac)
  let t769 = @list.List([@simp.rewrite_tac(@list.List([@arith.exp_eq_0(), @calc_num.arith_eq()])), t768])
  let t770 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(EXP(2, (n : Num)) == 0)"), fn(x764 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s765 = @tactics.mp_tac(x764)
    fn(x766 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s765(x766)
    }
  }), t769), @tactics.all_tac])
  let t763 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(2, (n : Num)) - 1 + 2 * 1 - 1 == EXP(2, n)"), fn(x760 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s761 = @tactics.subst1_tac(x760)
    fn(x762 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s761(x762)
    }
  })
  let t759 = @simp.gen_rewrite_tac(fn(x758 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    ((x754 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x753 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x747 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s748 = @equal.land_conv(x747)
        fn(x749 : @kernel.Term) -> @kernel.Thm raise {
          s748(x749)
        }
      })((fn(x750 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s751 = @equal.rand_conv(x750)
        fn(x752 : @kernel.Term) -> @kernel.Thm raise {
          s751(x752)
        }
      })(x753))
    }, x754))((fn(x755 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s756 = @equal.rand_conv(x755)
      fn(x757 : @kernel.Term) -> @kernel.Thm raise {
        s756(x757)
      }
    })(x758))
  }, @list.List([sum_reverse()]))
  let t746 = @simp.gen_rewrite_tac(fn(x745 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x739 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s740 = @equal.land_conv(x739)
      fn(x741 : @kernel.Term) -> @kernel.Thm raise {
        s740(x741)
      }
    })((fn(x742 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s743 = @equal.once_depth_conv(x742)
      fn(x744 : @kernel.Term) -> @kernel.Thm raise {
        s743(x744)
      }
    })(x745))
  }, @list.List([@analysis.sum_add()]))
  let t737 = @term_syntax.parse_term("(a : Real) + (b : Real) + ((c : Real) + (d : Real)) == a + c + (b + d)")
  let t738 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@calc_int.real_add_ac())(t737)]))
  let t736 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_add_ldistrib()), @analysis.sum_cmul()]))
  let t731 = @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))
  let t732 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@real.real_div_lmul(), real_pow2_clauses(), @analysis.real_lt_imp_nz()])), @calc_rat.real_arith_tac), t731])
  let t730 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == pow(real_of_num(2), (n : Num)) * ((x - real_of_num((k : Num))) / pow(real_of_num(2), n)) + real_of_num(k)"), fn(x721 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x721
    @simp.gen_rewrite_tac(fn(x729 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x723 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s724 = @equal.rand_conv(x723)
        fn(x725 : @kernel.Term) -> @kernel.Thm raise {
          s724(x725)
        }
      })((fn(x726 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s727 = @equal.rand_conv(x726)
        fn(x728 : @kernel.Term) -> @kernel.Thm raise {
          s727(x728)
        }
      })(x729))
    }, @list.List([th_3]))
  })
  let t720 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t719 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t733 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(cot_half_pos()), t719), t720), t730), t732)
  let t717 = @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))
  let t718 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@real.real_div_lmul(), real_pow2_clauses(), @analysis.real_lt_imp_nz()])), @calc_rat.real_arith_tac), t717])
  let t716 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == pow(real_of_num(2), (n : Num)) * ((x + real_of_num((k : Num))) / pow(real_of_num(2), n)) - real_of_num(k)"), fn(x707 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x707
    @simp.gen_rewrite_tac(fn(x715 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x709 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s710 = @equal.rand_conv(x709)
        fn(x711 : @kernel.Term) -> @kernel.Thm raise {
          s710(x711)
        }
      })((fn(x712 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s713 = @equal.rand_conv(x712)
        fn(x714 : @kernel.Term) -> @kernel.Thm raise {
          s713(x714)
        }
      })(x715))
    }, @list.List([th_2]))
  })
  let t706 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t705 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t734 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(cot_half_neg()), t705), t706), t716), t718), t733])
  let t704 = @simp.rewrite_tac(@list.List([]))
  let t703 = @tactics.disch_then(fn(x702 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t701 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t700 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t735 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.ap_thm_tac), @tactics.ap_term_tac), t700), t701), t703), t704), @tactics.binop_tac), t734), @tactics.all_tac])
  let t699 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * cot(pi * ((x : Real) / pow(real_of_num(2), (n : Num)))) / pow(real_of_num(2), n + 1) + sum((1, EXP(2, n) - 1), (k : Num) => real_of_num(1) / real_of_num(2) * (cot(pi * ((x + real_of_num(k)) / pow(real_of_num(2), n) / real_of_num(2))) + cot(pi * (((x + real_of_num(k)) / pow(real_of_num(2), n) - real_of_num(1)) / real_of_num(2)))) + real_of_num(1) / real_of_num(2) * (cot(pi * ((x - real_of_num(k)) / pow(real_of_num(2), n) / real_of_num(2))) + cot(pi * (((x - real_of_num(k)) / pow(real_of_num(2), n) + real_of_num(1)) / real_of_num(2))))) / pow(real_of_num(2), n + 1)"))
  let t698 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t697 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t696 = @simp.gen_rewrite_tac(fn(x693 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s694 = @equal.land_conv(x693)
    fn(x695 : @kernel.Term) -> @kernel.Thm raise {
      s694(x695)
    }
  }, @list.List([@real.real_add_rdistrib()]))
  let t692 = @simp.gen_rewrite_tac(fn(x689 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s690 = @equal.land_conv(x689)
    fn(x691 : @kernel.Term) -> @kernel.Thm raise {
      s690(x691)
    }
  }, @list.List([@realax.real_div()]))
  let t688 = @simp.rewrite_tac(@list.List([@calc_int.real_add_rid(), @analysis.real_sub_rzero(), @equal.gsym(@real.real_mul_2())]))
  let t686 = @simp.rewrite_tac(@list.List([@analysis.sum_1(), @calc_int.real_add_ac()]))
  let t685 = @simp.rewrite_tac(@list.List([@equal.gsym(@simp.once_rewrite_rule(@list.List([@real.real_eq_sub_ladd()]))(@analysis.sum_diff()))]))
  let t684 = @list.List([@simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) == 0) → 1 + (x - 1) == x")), @arith.exp_eq_0(), @calc_num.arith_eq()])), @tactics.all_tac])
  let t687 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("EXP(2, (n : Num)) == 1 + (EXP(2, n) - 1)"), fn(x675 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x675
    @simp.gen_rewrite_tac(fn(x683 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x677 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s678 = @equal.land_conv(x677)
        fn(x679 : @kernel.Term) -> @kernel.Thm raise {
          s678(x679)
        }
      })((fn(x680 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s681 = @equal.once_depth_conv(x680)
        fn(x682 : @kernel.Term) -> @kernel.Thm raise {
          s681(x682)
        }
      })(x683))
    }, @list.List([th_1]))
  })), t684), t685), t686), @tactics.all_tac])
  let t674 = @tactics.subgoal_then(@term_syntax.parse_term("∀ f : (Num) -> Real, sum((0, EXP(2, (n : Num))), f) == f(0) + sum((1, EXP(2, n) - 1), f)"), fn(x665 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x665
    @simp.gen_rewrite_tac(fn(x673 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x667 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s668 = @equal.land_conv(x667)
        fn(x669 : @kernel.Term) -> @kernel.Thm raise {
          s668(x669)
        }
      })((fn(x670 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s671 = @equal.once_depth_conv(x670)
        fn(x672 : @kernel.Term) -> @kernel.Thm raise {
          s671(x672)
        }
      })(x673))
    }, @list.List([th]))
  })
  let t662 = @drule.match_mp(cot_half_multiple())
  let t659 = @term_syntax.parse_term("(n : Num)")
  let t664 = @tactics.first_assum(fn(x663 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x661 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x656 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s657 = @tactics.subst1_tac(x656)
        fn(x658 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s657(x658)
        }
      })(((x660 : @kernel.Thm) => @bool.spec(t659, x660))(x661))
    })(t662(x663))
  })
  let t817 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.gen_tac), t664), t674), t687), t688), t692), t696), t697), t698), t699), @tactics.conj_tac), t735), t736), t738), t746), t759), t763), t770), t771), @tactics.binop_tac), t784), @tactics.ap_thm_tac), @tactics.ap_term_tac), t785), t786), t787), t788), @tactics.strip_tac), t792), t800), t801), t802), t803), t804), t805), t806), @tactics.disch_tac), t809), t810), t813), t814), t816), @tactics.conj_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac)
  cot_half_knopp_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) → (∀ n : Num, cot(pi * x) == cot(pi * (x / pow(real_of_num(2), n))) / pow(real_of_num(2), n) + sum((1, EXP(2, n) - 1), (k : Num) => cot(pi * ((x + real_of_num(k)) / pow(real_of_num(2), n + 1))) + cot(pi * ((x - real_of_num(k)) / pow(real_of_num(2), n + 1)))) / pow(real_of_num(2), n + 1))"), t817))
}

///|
let cot_half_knopp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_HALF_KNOPP")

///|
/// `COT_HALF_KNOPP`
pub fn cot_half_knopp() -> @kernel.Thm {
  cot_half_knopp_c.get()
}

///|
/// SIN_SUMDIFF_LEMMA
fn step_18() -> Unit raise {
  let t827 = @simp.rewrite_tac(@list.List([@analysis.real_sub_refl()]))
  let t826 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@realarith.real_pow_2()]))(@transc.sin_circle()), @realax.real_mul_lid()]))
  let t825 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(sx : Real) * ((cy : Real) * (sx * cy)) + -((cx : Real) * ((sy : Real) * (cx * sy))) + (sy * sy + -(sx * sx)) == sy * sy + (sx * sx + cx * cx) * (cy * cy) - (sx * sx + (sy * sy + cy * cy) * (cx * cx))"))]))
  let t824 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (-((sx : Real) * ((cy : Real) * ((cx : Real) * (sy : Real)))) + (cx * (sy * (sx * cy)) + (b : Real))) == a + b"))]))
  let t823 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (sx : Real) * sx + -((sy : Real) * sy)) == (a + (sy * sy + -(sx * sx)) == real_of_num(0))"))]))
  let t821 = @equal.gsym(@realax.real_mul_assoc())
  let t822 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_add_assoc()), t821, @calc_int.real_mul_lneg(), @calc_int.real_mul_rneg(), @analysis.real_neg_neg()]))
  let t820 = @simp.rewrite_tac(@list.List([@realax.real_add_ldistrib(), @real.real_add_rdistrib()]))
  let t819 = @simp.rewrite_tac(@list.List([@transc.sin_add(), @realax.real_sub(), @transc.sin_neg(), @transc.cos_neg()]))
  let t818 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) + (y : Real)) * (x - y) == x * x - y * y"))]))
  let t828 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t818), t819), t820), t822), t823), t824), t825), t826), t827)
  sin_sumdiff_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, sin(x + y) * sin(x - y) == (sin(x) + sin(y)) * (sin(x) - sin(y))"), t828))
}

///|
let sin_sumdiff_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_SUMDIFF_LEMMA")

///|
/// `SIN_SUMDIFF_LEMMA`
pub fn sin_sumdiff_lemma() -> @kernel.Thm {
  sin_sumdiff_lemma_c.get()
}

///|
/// SIN_ZERO_LEMMA
fn step_19() -> Unit raise {
  let t844 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t843 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real)) == (a : Real)) == (real_of_num(0) <= a && (x == a || x == -a))"))]))
  let t842 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_rneg(), @theorems.or_exists_thm()]))
  let t841 = @simp.rewrite_tac(@list.List([@theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t840 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t839 = @simp.rewrite_tac(@list.List([@class.not_imp(), @class.not_forall_thm()]))
  let t837 = @equal.gsym(@analysis.real_sub_ldistrib())
  let t838 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_add_ldistrib()), t837, @real.real_eq_mul_lcancel(), @transc.pi_pos(), @analysis.real_lt_imp_nz()]))
  let t836 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_mul_rneg())]))
  let t835 = @simp.simp_tac(@list.List([@analysis.real_mul_rinv(), @realax.real_of_num_eq(), @calc_num.arith_eq(), @analysis.real_mul_rid()]))
  let t833 = @term_syntax.parse_term("(a : Real) * (b : Real) * ((c : Real) * (d : Real)) == c * (b * (a * d))")
  let t834 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t833)]))
  let t832 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t831 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t830 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t829 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(a → !b)"))]))
  let t845 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.integer(), @transc.sin_zero(), @arith.even_exists()])), t829), t830), t831), t832), t834), t835), t836), t838), t839), t840), t841), t842), t843), t844)
  sin_zero_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, (sin(pi * x) == real_of_num(0)) == integer(x)"), t845))
}

///|
let sin_zero_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_ZERO_LEMMA")

///|
/// `SIN_ZERO_LEMMA`
pub fn sin_zero_lemma() -> @kernel.Thm {
  sin_zero_lemma_c.get()
}

///|
/// NOT_INTEGER_LEMMA
fn step_20() -> Unit raise {
  let t848 = @simp.rewrite_tac(@list.List([@realax.real_of_num_eq(), @real.real_of_num_lt()]))
  let t847 = @simp.simp_tac(@list.List([@int.integer(), @theorems.left_imp_exists_thm()]))
  let t846 = @tactics.conv_tac(@class.contrapos_conv)
  let t849 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_abs_zero())])), t846), t847), @tactics.gen_tac), @tactics.disch_tac), t848), @int.arith_tac)
  not_integer_lemma_c.set(@tactics.prove(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && abs(x) < real_of_num(1) → !integer(x)"), t849))
}

///|
let not_integer_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOT_INTEGER_LEMMA")

///|
/// `NOT_INTEGER_LEMMA`
pub fn not_integer_lemma() -> @kernel.Thm {
  not_integer_lemma_c.get()
}

///|
/// NOT_INTEGER_DIV_POW2
fn step_21() -> Unit raise {
  let t860 = @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))
  let t861 = @list.List([@simp.simp_tac(@list.List([@real.real_div_lmul(), @analysis.real_lt_imp_nz(), real_pow2_clauses()])), t860])
  let t859 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == pow(real_of_num(2), (n : Num)) * (x / pow(real_of_num(2), n))"), fn(x850 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x850
    @simp.gen_rewrite_tac(fn(x858 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x852 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s853 = @equal.rand_conv(x852)
        fn(x854 : @kernel.Term) -> @kernel.Thm raise {
          s853(x854)
        }
      })((fn(x855 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s856 = @equal.rand_conv(x855)
        fn(x857 : @kernel.Term) -> @kernel.Thm raise {
          s856(x857)
        }
      })(x858))
    }, @list.List([th]))
  })
  let t862 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))])), t859), t861)
  not_integer_div_pow2_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) → !integer(x / pow(real_of_num(2), (n : Num)))"), t862))
}

///|
let not_integer_div_pow2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOT_INTEGER_DIV_POW2")

///|
/// `NOT_INTEGER_DIV_POW2`
pub fn not_integer_div_pow2() -> @kernel.Thm {
  not_integer_div_pow2_c.get()
}

///|
/// SIN_ABS_LEMMA
fn step_22() -> Unit raise {
  let t876 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && !(real_of_num(0) <= x) → real_of_num(0) < -x"))]))
  let t875 = @tactics.match_mp_tac(@transc.sin_pos_pi())
  let t874 = @simp.rewrite_tac(@list.List([@equal.gsym(@transc.sin_neg())]))
  let t877 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < -sin((x : Real))"), fn(x872 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x872
    @simp.simp_tac(@list.List([th_1, @transc.sin_neg(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < -(x : Real) → !(real_of_num(0) <= x)"))]))
  }), t874), t875), t876)
  let t871 = @simp.asm_rewrite_tac(@list.List([@analysis.real_lt_le()]))
  let t870 = @simp.asm_rewrite_tac(@list.List([@realax.real_abs()]))
  let t869 = @tactics.match_mp_tac(@transc.sin_pos_pi())
  let t878 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < sin((x : Real))"), fn(x867 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x867
    @simp.asm_simp_tac(@list.List([th, @analysis.real_lt_imp_le()]))
  }), t869), t870), t871), t877])
  let t866 = @simp.asm_rewrite_tac(@list.List([]))
  let t865 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t864 = @simp.rewrite_tac(@list.List([@realax.real_abs()]))
  let t863 = @simp.asm_rewrite_tac(@list.List([@transc.sin_0(), @calc_int.real_abs_num()]))
  let t879 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))), t863), t864), t865), t866), @tactics.strip_tac), t878)
  sin_abs_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < pi → abs(sin(x)) == sin(abs(x))"), t879))
}

///|
let sin_abs_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_ABS_LEMMA")

///|
/// `SIN_ABS_LEMMA`
pub fn sin_abs_lemma() -> @kernel.Thm {
  sin_abs_lemma_c.get()
}

///|
/// SIN_EQ_LEMMA
fn step_23() -> Unit raise {
  let t899 = @meson.asm_meson_tac(@list.List([@realarith.real_let_trans(), @realarith.real_lt_trans()]))
  let t898 = @tactics.match_mp_tac(@transc.cos_pos_pi2())
  let t897 = @simp.asm_rewrite_tac(@list.List([@analysis.real_sub_lt()]))
  let t896 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t895 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < (a : Real) + x) == (real_of_num(0) < a)"))]))
  let t894 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : Real)"))(@tactics.strip_assume_tac))
  let t893 = @simp.asm_rewrite_tac(@list.List([@transc.diff_sin(), @real.real_eq_sub_radd()]))
  let t889 = @term_syntax.parse_term("(y : Real)")
  let t890 = @term_syntax.parse_term("(x : Real)")
  let t891 = @term_syntax.parse_term("cos")
  let t892 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("sin"), t891, t890, t889]), @analysis.mvt_alt()))
  let t888 = @tactics.repeat_tac(@tactics.strip_tac)
  let t886 = @meson.asm_meson_tac(@list.List([]))
  let t885 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) == (y : Real)) == (x < y || y < x)"))]))
  let t884 = @tactics.conv_tac(@class.contrapos_conv)
  let t883 = @simp.simp_tac(@list.List([]))
  let t887 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t883), t884), t885), t886)])
  let t900 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && x < pi / real_of_num(2) && real_of_num(0) <= y && y < pi / real_of_num(2) && x < y → sin(x) < sin(y)"), fn(x880 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s881 = @tactics.assume_tac(x880)
    fn(x882 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s881(x882)
    }
  }), t887), t888), t892), t893), t894), t895), t896), t897), t898), t899)
  sin_eq_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && x < pi / real_of_num(2) && real_of_num(0) <= y && y < pi / real_of_num(2) → (sin(x) == sin(y)) == (x == y)"), t900))
}

///|
let sin_eq_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_EQ_LEMMA")

///|
/// `SIN_EQ_LEMMA`
pub fn sin_eq_lemma() -> @kernel.Thm {
  sin_eq_lemma_c.get()
}

///|
/// KNOPP_TERM_EQUIVALENT
fn step_24() -> Unit raise {
  let t903 = @simp.asm_simp_tac(@list.List([@real.real_div_lmul()]))
  let t902 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t901 = @tactics.match_mp_tac(@real.real_eq_lcancel_imp())
  let t904 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t901), t902), t903)
  let lemma = @tactics.prove(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && x * (a : Real) == (b : Real) → a == b / x"), t904)
  let t1049 = @simp.rewrite_tac(@list.List([sin_sumdiff_lemma()]))
  let t1048 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t1047 = @simp.gen_rewrite_tac(fn(x1044 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1045 = @equal.rand_conv(x1044)
    fn(x1046 : @kernel.Term) -> @kernel.Thm raise {
      s1045(x1046)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(sa : Real) * ((samb : Real) * ((sapb : Real) * (real_of_num(2) * (ca : Real)))) == real_of_num(2) * (sa * ca) * (samb * sapb)"))]))
  let t1043 = @simp.rewrite_tac(@list.List([@transc.sin_double()]))
  let t1041 = @simp.rewrite_tac(@list.List([@equal.gsym(@transc.sin_add())]))
  let t1042 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1040 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1034 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1035 = @equal.land_conv(x1034)
      fn(x1036 : @kernel.Term) -> @kernel.Thm raise {
        s1035(x1036)
      }
    })((fn(x1037 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1038 = @equal.rand_conv(x1037)
      fn(x1039 : @kernel.Term) -> @kernel.Thm raise {
        s1038(x1039)
      }
    })(x1040))
  }, @list.List([@realax.real_mul_sym()])), t1041), @tactics.ap_term_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1033 = @tactics.subgoal_then(@term_syntax.parse_term("sin((a : Real) - (b : Real)) * cos(a + b) + sin(a + b) * cos(a - b) == sin(real_of_num(2) * a)"), fn(x1030 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1031 = @tactics.subst1_tac(x1030)
    fn(x1032 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1031(x1032)
    }
  })
  let t1029 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @realax.real_mul_lid(), @analysis.real_mul_rid()]))
  let t1028 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((sa : Real) * sa * ((real_of_num(1) - (sb2 : Real) * ((sa' : Real) * sa')) * (others : Real)) == sa * sa * ((v : Real) * ((w : Real) * ((x : Real) * ((y : Real) * sa'))))) == (others * (sa * sa - sb2 * (sa * sa' * (sa * sa'))) == sa * (v * (w * (x * (y * (sa * sa'))))))"))]))
  let t1027 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul()]))
  let t1026 = @simp.asm_rewrite_tac(@list.List([@realarith.real_pow_2(), @realarith.real_entire()]))
  let t1025 = @tactics.exists_tac(@term_syntax.parse_term("pow(sin((a : Real)), 2)"))
  let t1024 = @tactics.match_mp_tac(@real.real_eq_lcancel_imp())
  let t1023 = @simp.asm_simp_tac(@list.List([@real.real_div_lmul()]))
  let t1022 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * (da : Real))) == b * (c * (a * da))"))]))
  let t1021 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) - pow(sin((b : Real)), 2) / pow(sin((a : Real)), 2)"))
  let t1020 = @tactics.match_mp_tac(@real.real_eq_lcancel_imp())
  let t1019 = @simp.asm_simp_tac(@list.List([@realax.real_add_ldistrib(), @real.real_div_lmul()]))
  let t1018 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) + (c : Real) * (d : Real)) == a * b + c * (a * d)"))]))
  let t1017 = @tactics.exists_tac(@term_syntax.parse_term("sin((a : Real) - (b : Real))"))
  let t1016 = @tactics.match_mp_tac(@real.real_eq_lcancel_imp())
  let t1015 = @simp.asm_simp_tac(@list.List([@realax.real_add_ldistrib(), @real.real_div_lmul()]))
  let t1014 = @tactics.exists_tac(@term_syntax.parse_term("sin((a : Real) + (b : Real))"))
  let t1013 = @tactics.match_mp_tac(@real.real_eq_lcancel_imp())
  let t1012 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_sub())]))
  let t1011 = @simp.rewrite_tac(@list.List([cot(), @transc.tan_add(), @realax.real_sub()]))
  let t1007 = @list.List([@calc_rat.real_arith_tac, @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))])
  let t1006 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == x - real_of_num((k : Num)) + real_of_num(k)"), fn(x997 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x997
    @simp.gen_rewrite_tac(fn(x1005 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x999 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1000 = @equal.rand_conv(x999)
        fn(x1001 : @kernel.Term) -> @kernel.Thm raise {
          s1000(x1001)
        }
      })((fn(x1002 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1003 = @equal.rand_conv(x1002)
        fn(x1004 : @kernel.Term) -> @kernel.Thm raise {
          s1003(x1004)
        }
      })(x1005))
    }, @list.List([th_3]))
  })
  let t996 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t1008 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))")), t996), t1006), t1007)
  let t995 = @list.List([@calc_rat.real_arith_tac, @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))])
  let t994 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == x + real_of_num((k : Num)) - real_of_num(k)"), fn(x985 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x985
    @simp.gen_rewrite_tac(fn(x993 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x987 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s988 = @equal.rand_conv(x987)
        fn(x989 : @kernel.Term) -> @kernel.Thm raise {
          s988(x989)
        }
      })((fn(x990 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s991 = @equal.rand_conv(x990)
        fn(x992 : @kernel.Term) -> @kernel.Thm raise {
          s991(x992)
        }
      })(x993))
    }, @list.List([th_2]))
  })
  let t984 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t1009 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))")), t984), t994), t995), t1008])
  let t983 = @tactics.match_mp_tac(not_integer_div_pow2())
  let t982 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t980 = @equal.gsym(@analysis.real_sub_rdistrib())
  let t981 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@real.real_add_rdistrib()), t980]))
  let t979 = @simp.rewrite_tac(@list.List([sin_zero_lemma()]))
  let t977 = @equal.gsym(@analysis.real_sub_ldistrib())
  let t978 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_add_ldistrib()), t977]))
  let t976 = @tactics.map_every(@analysis.expand_tac, @list.List(["a", "b"]))
  let t975 = @simp.rewrite_tac(@list.List([@realarith.real_entire(), @class.de_morgan_thm()]))
  let t974 = @simp.rewrite_tac(@list.List([@equal.gsym(sin_sumdiff_lemma())]))
  let t973 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * a == (b : Real) * b) == ((a + b) * (a - b) == real_of_num(0))"))]))
  let t972 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t971 = @simp.asm_simp_tac(@list.List([@real.real_div_lmul(), @real.real_pow_eq_0(), @analysis.real_mul_rid()]))
  let t967 = @term_syntax.parse_term("op_star(pow(sin((a : Real)), 2))")
  let t970 = @tactics.disch_then(fn(x969 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x964 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s965 = @tactics.mp_tac(x964)
      fn(x966 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s965(x966)
      }
    })(((x968 : @kernel.Thm) => @equal.ap_term(t967, x968))(x969))
  })
  let t963 = @simp.rewrite_tac(@list.List([@analysis.real_sub_0()]))
  let t959 = @list.List([@calc_rat.real_arith_tac, @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))])
  let t958 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == x - real_of_num((k : Num)) + real_of_num(k)"), fn(x949 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x949
    @simp.gen_rewrite_tac(fn(x957 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x951 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s952 = @equal.rand_conv(x951)
        fn(x953 : @kernel.Term) -> @kernel.Thm raise {
          s952(x953)
        }
      })((fn(x954 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s955 = @equal.rand_conv(x954)
        fn(x956 : @kernel.Term) -> @kernel.Thm raise {
          s955(x956)
        }
      })(x957))
    }, @list.List([th_1]))
  })
  let t948 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t960 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))")), t948), t958), t959)
  let t947 = @list.List([@calc_rat.real_arith_tac, @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))])
  let t946 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == x + real_of_num((k : Num)) - real_of_num(k)"), fn(x937 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x937
    @simp.gen_rewrite_tac(fn(x945 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x939 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s940 = @equal.rand_conv(x939)
        fn(x941 : @kernel.Term) -> @kernel.Thm raise {
          s940(x941)
        }
      })((fn(x942 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s943 = @equal.rand_conv(x942)
        fn(x944 : @kernel.Term) -> @kernel.Thm raise {
          s943(x944)
        }
      })(x945))
    }, @list.List([th]))
  })
  let t936 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t961 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))")), t936), t946), t947), t960])
  let t935 = @simp.asm_rewrite_tac(@list.List([]))
  let t934 = @tactics.match_mp_tac(not_integer_div_pow2())
  let t933 = @tactics.repeat_tac(@tactics.conj_tac)
  let t932 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t930 = @equal.gsym(@analysis.real_sub_rdistrib())
  let t931 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_add_rdistrib()), t930]))
  let t929 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t928 = @simp.rewrite_tac(@list.List([sin_zero_lemma()]))
  let t926 = @equal.gsym(@analysis.real_sub_ldistrib())
  let t927 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_add_ldistrib()), t926]))
  let t962 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@analysis.expand_tac, @list.List(["a", "b"])), t927), t928), t929), t931), t932), t933), t934), t935), t961), @tactics.all_tac])
  let t1010 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) && (b → (d : Bool)) → a && b && c && d"))), @tactics.conj_tac), t962), @tactics.disch_tac), t963), t970), t971), t972), t973), t974), t975), t976), t978), t979), t981), t982), @tactics.conj_tac), t983), t1009), @tactics.all_tac])
  let t925 = @tactics.subgoal_then(@term_syntax.parse_term("!(sin((a : Real) + (b : Real)) == real_of_num(0)) && !(sin(a) == real_of_num(0)) && !(sin(a - b) == real_of_num(0)) && !(real_of_num(1) - pow(sin(b), 2) / pow(sin(a), 2) == real_of_num(0))"), @tactics.strip_assume_tac)
  let t924 = @simp.abbrev_tac(@term_syntax.parse_term("(b : Real) == pi * (real_of_num((k : Num)) / pow(real_of_num(2), (n : Num) + 1))"))
  let t923 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == pi * ((x : Real) / pow(real_of_num(2), (n : Num) + 1))"))
  let t922 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid(), @equal.gsym(@realax.real_div())]))
  let t921 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_add_ldistrib(), @analysis.real_sub_ldistrib(), @real.real_add_rdistrib(), @analysis.real_sub_rdistrib()]))
  let t920 = @simp.simp_tac(@list.List([@analysis.real_mul_rinv(), @real.real_pow_eq_0(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t918 = @term_syntax.parse_term("(a : Real) * (b' : Real) * (c : Real) * ((b : Real) * real_of_num(2)) == real_of_num(2) * a * (c * (b * b'))")
  let t919 = @simp.gen_rewrite_tac(fn(x915 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s916 = @equal.rand_conv(x915)
    fn(x917 : @kernel.Term) -> @kernel.Thm raise {
      s916(x917)
    }
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t918)]))
  let t914 = @simp.rewrite_tac(@list.List([@real.real_pow_1(), @realax.real_div()]))
  let t913 = @simp.gen_rewrite_tac(fn(x912 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x906 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s907 = @equal.rand_conv(x906)
      fn(x908 : @kernel.Term) -> @kernel.Thm raise {
        s907(x908)
      }
    })((fn(x909 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s910 = @equal.rand_conv(x909)
      fn(x911 : @kernel.Term) -> @kernel.Thm raise {
        s910(x911)
      }
    })(x912))
  }, @list.List([@real.real_pow_add()]))
  let t905 = @simp.simp_tac(@list.List([@real.real_eq_ldiv_eq(), real_pow2_clauses()]))
  let t1050 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t905), t913), t914), t919), t920), t921), t922), t923), t924), t925), t1010), t1011), t1012), t1013), t1014), t1015), t1016), t1017), t1018), t1019), t1020), t1021), t1022), t1023), t1024), t1025), t1026), t1027), t1028), t1029), t1033), t1042), t1043), t1047), @tactics.ap_term_tac), t1048), t1049), @calc_rat.real_arith_tac)
  knopp_term_equivalent_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) && (k : Num) < EXP(2, (n : Num)) → (cot(pi * ((x + real_of_num(k)) / pow(real_of_num(2), n + 1))) + cot(pi * ((x - real_of_num(k)) / pow(real_of_num(2), n + 1)))) / pow(real_of_num(2), n + 1) == cot(pi * (x / pow(real_of_num(2), n + 1))) / pow(real_of_num(2), n) / (real_of_num(1) - pow(sin(pi * (real_of_num(k) / pow(real_of_num(2), n + 1))), 2) / pow(sin(pi * (x / pow(real_of_num(2), n + 1))), 2))"), t1050))
}

///|
let knopp_term_equivalent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("KNOPP_TERM_EQUIVALENT")

///|
/// `KNOPP_TERM_EQUIVALENT`
pub fn knopp_term_equivalent() -> @kernel.Thm {
  knopp_term_equivalent_c.get()
}

///|
/// SIN_LINEAR_ABOVE
fn step_25() -> Unit raise {
  let t1073 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1072 = @simp.asm_simp_tac(@list.List([@analysis.real_lt_imp_le()]))
  let t1071 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1070 = @list.List([@tactics.all_tac, @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)])
  let t1069 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) / real_of_num(2) * real_of_num(1)"))
  let t1068 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1067 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1066 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1065 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1064 = @simp.gen_rewrite_tac(fn(x1061 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1062 = @equal.rand_conv(x1061)
    fn(x1063 : @kernel.Term) -> @kernel.Thm raise {
      s1062(x1063)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t1060 = @simp.rewrite_tac(@list.List([@real.real_abs_abs()]))
  let t1059 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @realax.real_mul_assoc(), @real.real_abs_mul()]))
  let t1058 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((a : Real)) <= abs((x : Real)) → abs((s : Real) - x) <= a → abs(s) <= real_of_num(2) * abs(x)")))
  let t1057 = @simp.rewrite_tac(@list.List([@real.real_div_1(), @realax.real_mul_lid(), @real.real_pow_1(), @realax.real_add_lid()]))
  let t1056 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1055 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1054 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @real.real_pow_1()]))
  let t1053 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.real_sum_conv))
  let t1051 = @term_syntax.parse_term("2")
  let t1052 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t1051]), mclaurin_sin()))
  let t1074 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1052), t1053), t1054), t1055), t1056), t1057), t1058), t1059), t1060), t1064), t1065), t1066), t1067), t1068), t1069), @tactics.conj_tac), t1070), t1071), t1072), t1073)
  sin_linear_above_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → abs(sin(x)) <= real_of_num(2) * abs(x)"), t1074))
}

///|
let sin_linear_above_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_LINEAR_ABOVE")

///|
/// `SIN_LINEAR_ABOVE`
pub fn sin_linear_above() -> @kernel.Thm {
  sin_linear_above_c.get()
}

///|
/// SIN_LINEAR_BELOW
fn step_26() -> Unit raise {
  let t1097 = @simp.asm_simp_tac(@list.List([@real.real_abs_pos(), @analysis.real_lt_imp_le()]))
  let t1096 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t1095 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2())]))
  let t1094 = @simp.simp_tac(@list.List([@real.real_le_ldiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1093 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1092 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t1091 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1090 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1089 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @equal.gsym(@realax.real_mul_assoc())]))
  let t1088 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t1087 = @tactics.conv_tac(@equal.land_conv(@equal.rand_conv(@equal.rand_conv(@calc_num.num_conv))))
  let t1086 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1085 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_pow(), @real.real_abs_abs(), @realax.real_mul_assoc()]))
  let t1084 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(3) * abs((a : Real)) <= real_of_num(2) * abs((x : Real)) → abs((s : Real) - x) <= a → abs(x) <= abs(s) * real_of_num(3)")))
  let t1083 = @simp.simp_tac(@list.List([@realax.real_ge(), @real.real_le_ldiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1082 = @simp.rewrite_tac(@list.List([@analysis.real_mul_lzero(), @calc_int.real_add_rid()]))
  let t1081 = @simp.rewrite_tac(@list.List([@real.real_div_1(), @realax.real_mul_lid(), @real.real_pow_1(), @realax.real_add_lid()]))
  let t1080 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1079 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1078 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @real.real_pow_1()]))
  let t1077 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.real_sum_conv))
  let t1075 = @term_syntax.parse_term("3")
  let t1076 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t1075]), mclaurin_sin()))
  let t1098 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1076), t1077), t1078), t1079), t1080), t1081), t1082), t1083), t1084), t1085), t1086), t1087), t1088), t1089), t1090), t1091), t1092), t1093), t1094), t1095), t1096), t1097)
  sin_linear_below_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(2) → abs(sin(x)) >= abs(x) / real_of_num(3)"), t1098))
}

///|
let sin_linear_below_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_LINEAR_BELOW")

///|
/// `SIN_LINEAR_BELOW`
pub fn sin_linear_below() -> @kernel.Thm {
  sin_linear_below_c.get()
}

///|
/// KNOPP_TERM_BOUND_LEMMA
fn step_27() -> Unit raise {
  let t1206 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1204 = @calc_rat.real_arith(@term_syntax.parse_term("abs((p : Real) - (y : Real)) <= (e : Real) → abs(y) + e <= (a : Real) → abs(p) <= a"))
  let t1205 = @tactics.match_mp_tac(@drule.match_mp(t1204)(pi_approx_25_bits()))
  let t1203 = @simp.simp_tac(@list.List([@real.real_le_lmul_eq(), real_pow2_clauses()]))
  let t1202 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_abs_pow(), @calc_int.real_abs_num(), @real.real_abs_mul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t1201 = @simp.gen_rewrite_tac(fn(x1198 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1199 = @equal.rand_conv(x1198)
    fn(x1200 : @kernel.Term) -> @kernel.Thm raise {
      s1199(x1200)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t1196 = @simp.asm_simp_tac(@list.List([@arith.lt_imp_le()]))
  let t1195 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @calc_int.real_of_num_pow(), @realax.real_of_num_le()]))
  let t1194 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1193 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1197 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@real.real_abs_mul()])), t1193), t1194), t1195), t1196), @tactics.all_tac])
  let t1192 = @tactics.exists_tac(@term_syntax.parse_term("abs(pow(real_of_num(2), (n : Num)) * pi)"))
  let t1191 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1189 = @simp.simp_tac(@list.List([@transc.pi_pos(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < abs(x)"))]))
  let t1188 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_mul(), @calc_int.real_abs_num()]))
  let t1187 = @tactics.match_mp_tac(@real.real_lt_rmul())
  let t1190 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@real.real_abs_mul()])), t1187), t1188), t1189), @tactics.all_tac])
  let t1186 = @tactics.exists_tac(@term_syntax.parse_term("abs(real_of_num((k : Num)) * pi)"))
  let t1185 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1184 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul()), @realax.real_mul_assoc()]))
  let t1183 = @tactics.conv_tac(@equal.land_conv(@calc_rat.real_rat_reduce_conv))
  let t1182 = @tactics.exists_tac(@term_syntax.parse_term("abs(real_of_num(6))"))
  let t1181 = @tactics.match_mp_tac(@real.real_lt_lcancel_imp())
  let t1180 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t1179 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t1178 = @simp.simp_tac(@list.List([@real.real_abs_div(), @real.real_abs_pow(), @calc_int.real_abs_num(), @real.real_lt_ldiv_eq(), real_pow2_clauses()]))
  let t1177 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1176 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()]))
  let t1175 = @tactics.match_mp_tac(sin_linear_above())
  let t1174 = @simp.asm_simp_tac(@list.List([not_integer_div_pow2()]))
  let t1173 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_nz()), sin_zero_lemma()]))
  let t1207 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv2()), t1173), t1174), t1175), t1176), t1177), t1178), t1179), t1180), t1181), t1182), t1183), t1184), t1185), t1186), @tactics.conj_tac), t1190), t1191), t1192), @tactics.conj_tac), t1197), t1201), t1202), t1203), t1205), t1206)
  let t1172 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1170 = @calc_rat.real_arith(@term_syntax.parse_term("abs((p : Real) - (y : Real)) <= (e : Real) → y + e <= (a : Real) → p <= a"))
  let t1171 = @tactics.match_mp_tac(@drule.match_mp(t1170)(pi_approx_25_bits()))
  let t1169 = @simp.simp_tac(@list.List([@analysis.real_le_rmul_eq(), real_pow2_clauses()]))
  let t1168 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @realax.real_mul_assoc()]))
  let t1167 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t1166 = @list.List([@simp.asm_simp_tac(@list.List([@analysis.real_lt_lmul_eq(), @transc.pi_pos(), @calc_int.real_of_num_pow(), @real.real_of_num_lt()])), @tactics.all_tac])
  let t1165 = @tactics.exists_tac(@term_syntax.parse_term("pi * pow(real_of_num(2), (n : Num))"))
  let t1164 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1163 = @simp.simp_tac(@list.List([@realax.real_abs(), @analysis.real_lt_imp_le(), @transc.pi_pos()]))
  let t1162 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @calc_int.real_abs_num()]))
  let t1161 = @simp.simp_tac(@list.List([@real.real_abs_div(), @real.real_abs_pow(), @calc_int.real_abs_num(), @real.real_lt_ldiv_eq(), real_pow2_clauses()]))
  let t1160 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1159 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()]))
  let t1158 = @tactics.match_mp_tac(sin_linear_below())
  let t1208 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_ge())])), t1158), t1159), t1160), t1161), t1162), t1163), t1164), t1165), @tactics.conj_tac), t1166), t1167), t1168), t1169), t1171), t1172), t1207])
  let t1157 = @simp.simp_tac(@list.List([@real.real_le_inv_eq(), @real.real_le_div(), @analysis.real_le_mul(), @real.real_abs_pos(), @analysis.real_pos()]))
  let t1156 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1155 = @simp.gen_rewrite_tac(fn(x1152 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1153 = @equal.rand_conv(x1152)
    fn(x1154 : @kernel.Term) -> @kernel.Thm raise {
      s1153(x1154)
    }
  }, @list.List([@realax.real_div()]))
  let t1151 = @simp.gen_rewrite_tac(fn(x1148 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1149 = @equal.rand_conv(x1148)
    fn(x1150 : @kernel.Term) -> @kernel.Thm raise {
      s1149(x1150)
    }
  }, @list.List([@real.real_abs_div()]))
  let t1146 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid(), @analysis.real_le_refl()]))
  let t1145 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1144 = @simp.simp_tac(@list.List([@real.real_inv_inv(), @analysis.real_mul_rinv(), @real.real_abs_zero(), @analysis.real_lt_imp_nz(), real_pow2_clauses(), @transc.pi_pos()]))
  let t1142 = @term_syntax.parse_term("(p : Real) * ((k : Real) * ((q' : Real) * ((k1 : Real) * ((k2 : Real) * ((p' : Real) * ((x' : Real) * (q : Real))))))) == k * (k1 * k2 * (x' * (p * p' * (q * q'))))")
  let t1143 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t1142)]))
  let t1141 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc()), @real.real_inv_mul()]))
  let t1147 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_div(), @real.real_abs_mul(), @real.real_abs_pow(), @calc_int.real_abs_num()])), t1141), t1143), t1144), t1145), t1146), @tactics.all_tac])
  let t1140 = @tactics.exists_tac(@term_syntax.parse_term("abs(pi * (real_of_num((k : Num)) / pow(real_of_num(2), (n : Num) + 1))) / real_of_num(3) * inv(real_of_num(2) * abs(pi * ((x : Real) / pow(real_of_num(2), n + 1))))"))
  let t1139 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1138 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1137 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t1136 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow2_abs())]))
  let t1135 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_div())]))
  let t1134 = @list.List([@simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @analysis.real_le_square()])), @tactics.all_tac])
  let t1133 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (y : Real) → x - real_of_num(1) <= abs(real_of_num(1) - y)")))
  let t1131 = @simp.asm_simp_tac(@list.List([@real.real_lt_mul(), @real.real_of_num_lt(), @calc_num.arith(), @equal.gsym(@real.real_abs_nz())]))
  let t1130 = @tactics.match_mp_tac(@real.real_lt_rdiv_eq())
  let t1129 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(b : Bool) == (a : Bool) → a → b")))
  let t1128 = @simp.gen_rewrite_tac(fn(x1127 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1121 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1122 = @equal.land_conv(x1121)
      fn(x1123 : @kernel.Term) -> @kernel.Thm raise {
        s1122(x1123)
      }
    })((fn(x1124 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1125 = @equal.land_conv(x1124)
      fn(x1126 : @kernel.Term) -> @kernel.Thm raise {
        s1125(x1126)
      }
    })(x1127))
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t1120 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(6) * abs((x : Real)) < real_of_num((k : Num))"))
  let t1119 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @calc_num.arith()]))
  let t1118 = @tactics.match_mp_tac(@real.real_pow_lt2())
  let t1117 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2())]))
  let t1116 = @simp.gen_rewrite_tac(fn(x1113 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1114 = @equal.land_conv(x1113)
    fn(x1115 : @kernel.Term) -> @kernel.Thm raise {
      s1114(x1115)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t1112 = @simp.rewrite_tac(@list.List([@real.real_abs_div(), @real.real_abs_mul(), @calc_int.real_abs_num()]))
  let t1111 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow2_abs())]))
  let t1132 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.real_sub_lt()])), t1111), t1112), t1116), t1117), t1118), t1119), t1120), t1128), t1129), t1130), t1131), @tactics.all_tac])
  let t1110 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t1109 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1108 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1107 = @simp.once_rewrite_tac(@list.List([@realax.real_div()]))
  let t1106 = @simp.rewrite_tac(@list.List([@real.real_abs_div()]))
  let t1104 = @simp.simp_tac(@list.List([@int.integer(), @calc_int.real_abs_num(), @realax.real_of_num_eq(), @equal.gsym(@theorems.exists_refl())]))
  let t1103 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(b : Bool) → !(a : Bool)) == (a → b)"))]))
  let t1105 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))")), t1103), t1104), @tactics.all_tac])
  let t1102 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) == real_of_num(0))"), fn(x1099 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1100 = @tactics.assume_tac(x1099)
    fn(x1101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1100(x1101)
    }
  })
  let t1209 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1102), t1105), t1106), t1107), t1108), t1109), t1110), @tactics.conj_tac), t1132), t1133), @tactics.conj_tac), t1134), t1135), t1136), t1137), t1138), t1139), t1140), @tactics.conj_tac), t1147), t1151), t1155), t1156), t1157), @tactics.conj_tac), t1208)
  knopp_term_bound_lemma_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) && (k : Num) < EXP(2, (n : Num)) && real_of_num(6) * abs(x) < real_of_num(k) → abs((a : Real) / (real_of_num(1) - pow(sin(pi * (real_of_num(k) / pow(real_of_num(2), n + 1))), 2) / pow(sin(pi * (x / pow(real_of_num(2), n + 1))), 2))) <= abs(a) / (pow(real_of_num(k) / (real_of_num(6) * x), 2) - real_of_num(1))"), t1209))
}

///|
let knopp_term_bound_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("KNOPP_TERM_BOUND_LEMMA")

///|
/// `KNOPP_TERM_BOUND_LEMMA`
pub fn knopp_term_bound_lemma() -> @kernel.Thm {
  knopp_term_bound_lemma_c.get()
}

///|
/// KNOPP_TERM_BOUND
fn step_28() -> Unit raise {
  let t1236 = @simp.simp_tac(@list.List([@int.integer(), @calc_int.real_abs_num(), @realax.real_of_num_eq(), @equal.gsym(@theorems.exists_refl())]))
  let t1235 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(b : Bool) → !(a : Bool)) == (a → b)"))]))
  let t1234 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t1233 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_nz()), @realarith.real_entire(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t1232 = @tactics.match_mp_tac(@real.real_pow_lt())
  let t1231 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow2_abs())]))
  let t1230 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pow(real_of_num(6) * (x : Real), 2)"), fn(x1228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1228
    @simp.simp_tac(@list.List([th, @real.real_eq_rdiv_eq(), @analysis.real_sub_rdistrib(), @realax.real_mul_lid(), @real.real_div_rmul(), @analysis.real_lt_imp_nz()]))
  })
  let t1227 = @simp.rewrite_tac(@list.List([@real.real_pow_div()]))
  let t1226 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_mul())]))
  let t1225 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("pow(real_of_num(6), 2)"))))
  let t1224 = @simp.gen_rewrite_tac(fn(x1221 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1222 = @equal.rand_conv(x1221)
    fn(x1223 : @kernel.Term) -> @kernel.Thm raise {
      s1222(x1223)
    }
  }, @list.List([@equal.gsym(@real.real_inv_div())]))
  let t1220 = @tactics.match_mp_tac(@real.real_eq_imp_le())
  let t1219 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1218 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1217 = @simp.gen_rewrite_tac(fn(x1214 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1215 = @equal.land_conv(x1214)
    fn(x1216 : @kernel.Term) -> @kernel.Thm raise {
      s1215(x1216)
    }
  }, @list.List([@realax.real_div()]))
  let t1213 = @simp.asm_simp_tac(@list.List([knopp_term_bound_lemma()]))
  let t1212 = @tactics.exists_tac(@term_syntax.parse_term("abs(cot(pi * ((x : Real) / pow(real_of_num(2), (n : Num) + 1))) / pow(real_of_num(2), n)) / (pow(real_of_num((k : Num)) / (real_of_num(6) * x), 2) - real_of_num(1))"))
  let t1211 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1210 = @simp.asm_simp_tac(@list.List([knopp_term_equivalent()]))
  let t1237 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1210), t1211), t1212), t1213), t1217), t1218), t1219), t1220), t1224), @tactics.ap_term_tac), t1225), t1226), t1227), t1230), t1231), t1232), t1233), t1234), t1235), t1236)
  knopp_term_bound_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) && (k : Num) < EXP(2, (n : Num)) && real_of_num(6) * abs(x) < real_of_num(k) → abs((cot(pi * ((x + real_of_num(k)) / pow(real_of_num(2), n + 1))) + cot(pi * ((x - real_of_num(k)) / pow(real_of_num(2), n + 1)))) / pow(real_of_num(2), n + 1)) <= abs(cot(pi * (x / pow(real_of_num(2), n + 1))) / pow(real_of_num(2), n)) * (real_of_num(36) * pow(x, 2) / (pow(real_of_num(k), 2) - real_of_num(36) * pow(x, 2)))"), t1237))
}

///|
let knopp_term_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("KNOPP_TERM_BOUND")

///|
/// `KNOPP_TERM_BOUND`
pub fn knopp_term_bound() -> @kernel.Thm {
  knopp_term_bound_c.get()
}

///|
/// SUMMABLE_INVERSE_SQUARES_LEMMA
fn step_29() -> Unit raise {
  let t1273 = @simp.asm_simp_tac(@list.List([@real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("((a : Num) < (b : Num) + 1) == (a <= b)"))]))
  let t1272 = @simp.asm_rewrite_tac(@list.List([]))
  let t1271 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t1270 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t1269 = @simp.rewrite_tac(@list.List([@realax.real_gt(), @arith.ge()]))
  let t1268 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1267 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t1265 = @bool.spec(@term_syntax.parse_term("(x : Real)"), @analysis.real_arch_simple())
  let t1266 = @tactics.x_choose_tac(@term_syntax.parse_term("(N : Num)"), t1265)
  let t1264 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t1263 = @tactics.match_mp_tac(@analysis.seq_inv0())
  let t1262 = @simp.rewrite_tac(@list.List([@analysis.seq_const()]))
  let t1261 = @tactics.match_mp_tac(@analysis.seq_sub())
  let t1260 = @simp.gen_rewrite_tac(fn(x1257 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1258 = @equal.rand_conv(x1257)
    fn(x1259 : @kernel.Term) -> @kernel.Thm raise {
      s1258(x1259)
    }
  }, @list.List([@equal.gsym(@analysis.real_sub_rzero())]))
  let t1255 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), @realax.real_of_num_eq()]))
  let t1253 = @int.arith_rule(@term_syntax.parse_term("!((n : Num) + 2 == 0)"))
  let t1254 = @simp.simp_tac(@list.List([@real.real_add_rdistrib(), @realax.real_div(), @equal.gsym(@realax.real_mul_assoc()), @realax.real_of_num_eq(), @realax.real_mul_linv(), t1253, @realax.real_mul_lid(), @analysis.real_mul_rid()]))
  let t1252 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((n : Num) + 2)"))
  let t1251 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t1250 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @int.arith_rule(@term_syntax.parse_term("SUC((n : Num) + 1) == n + 2"))]))
  let t1249 = @simp.simp_tac(@list.List([@analysis.real_mul_rinv(), @realax.real_of_num_eq(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) + 1 == 0)"))]))
  let t1248 = @simp.rewrite_tac(@list.List([@real.real_inv_mul(), @realax.real_mul_assoc(), @realax.real_add_ldistrib()]))
  let t1247 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t1246 = @tactics.match_mp_tac(@real.real_mul_linv_uniq())
  let t1245 = @tactics.conv_tac(@equal.sym_conv)
  let t1244 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (a : Real) + (b : Real) == real_of_num(1) - (c : Real)) == (b + c == a)"))]))
  let t1243 = @simp.asm_rewrite_tac(@list.List([@arith.add_clauses()]))
  let t1242 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1241 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1256 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@analysis.sum()]))), t1241), t1242), t1243), t1244), t1245), t1246), t1247), t1248), t1249), t1250), t1251), t1252), t1254), t1255), @int.arith_tac), @tactics.all_tac])
  let t1240 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, sum((0, n), (m : Num) => inv(real_of_num(m + 1) * real_of_num(m + 2))) == real_of_num(1) - inv(real_of_num(n + 1))"), fn(x1238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1238
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1274 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.sums()])), t1240), t1256), t1260), t1261), t1262), t1263), t1264), t1266), t1267), t1268), t1269), @tactics.disch_tac), t1270), t1271), t1272), t1273)
  summable_inverse_squares_lemma_c.set(@tactics.prove(@term_syntax.parse_term("sums((n : Num) => inv(real_of_num(n + 1) * real_of_num(n + 2)), real_of_num(1))"), t1274))
}

///|
let summable_inverse_squares_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUMMABLE_INVERSE_SQUARES_LEMMA")

///|
/// `SUMMABLE_INVERSE_SQUARES_LEMMA`
pub fn summable_inverse_squares_lemma() -> @kernel.Thm {
  summable_inverse_squares_lemma_c.get()
}

///|
/// SUMMABLE_INVERSE_SQUARES
fn step_30() -> Unit raise {
  let t1291 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t1290 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t1289 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @analysis.real_pos()]))
  let t1288 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1287 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @real.real_inv_mul(), @real.real_abs_inv(), @calc_int.real_abs_num(), @real.real_abs_mul()]))
  let t1286 = @tactics.disch_then(fn(x1285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1284 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1283 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t1281 = @simp.rewrite_tac(@list.List([summable_inverse_squares_lemma()]))
  let t1280 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1282 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_summable()), t1280), t1281)])
  let t1279 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => inv(real_of_num(n + 1) * real_of_num(n + 2))"))
  let t1278 = @tactics.match_mp_tac(@analysis.ser_compara())
  let t1277 = @tactics.match_mp_tac(@analysis.ser_aconv())
  let t1276 = @tactics.match_mp_tac(@analysis.ser_offset_rev())
  let t1275 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, 2), (n : Num) => inv(pow(real_of_num(n), 2))) + suminf((n : Num) => inv(pow(real_of_num(n + 2), 2)))"))
  let t1292 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_summable()), t1275), t1276), t1277), t1278), t1279), @tactics.conj_tac), t1282), t1283), t1284), t1286), t1287), t1288), t1289), t1290), t1291), @int.arith_tac)
  summable_inverse_squares_c.set(@tactics.prove(@term_syntax.parse_term("summable((n : Num) => inv(pow(real_of_num(n), 2)))"), t1292))
}

///|
let summable_inverse_squares_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUMMABLE_INVERSE_SQUARES")

///|
/// `SUMMABLE_INVERSE_SQUARES`
pub fn summable_inverse_squares() -> @kernel.Thm {
  summable_inverse_squares_c.get()
}

///|
/// SUMMABLE_INVERSE_POWERS
fn step_31() -> Unit raise {
  let t1305 = @simp.rewrite_tac(@list.List([summable_inverse_squares()]))
  let t1304 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.right_imp_forall_thm()]))(@analysis.ser_offset()))
  let t1303 = @tactics.exists_tac(@term_syntax.parse_term("suminf((m : Num) => inv(pow(real_of_num(m), 2))) - sum((0, 1), (m : Num) => inv(pow(real_of_num(m), 2)))"))
  let t1306 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.summable()])), t1303), t1304), t1305)
  let t1302 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1301 = @tactics.match_mp_tac(@real.real_pow_mono())
  let t1300 = @simp.simp_tac(@list.List([@real.real_pow_lt(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("0 < (n : Num) + 1"))]))
  let t1299 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t1298 = @simp.rewrite_tac(@list.List([@real.real_abs_inv(), @real.real_abs_pow(), @calc_int.real_abs_num()]))
  let t1297 = @tactics.disch_then(fn(x1296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1295 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1307 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t1295), t1297), t1298), t1299), t1300), t1301), t1302), @int.arith_tac), t1306])
  let t1294 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) => inv(pow(real_of_num(m + 1), 2))"))
  let t1293 = @tactics.match_mp_tac(@analysis.ser_compar())
  let t1308 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1293), t1294), @tactics.conj_tac), t1307)
  summable_inverse_powers_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, 2 <= m → summable((n : Num) => inv(pow(real_of_num(n + 1), m)))"), t1308))
}

///|
let summable_inverse_powers_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUMMABLE_INVERSE_POWERS")

///|
/// `SUMMABLE_INVERSE_POWERS`
pub fn summable_inverse_powers() -> @kernel.Thm {
  summable_inverse_powers_c.get()
}

///|
/// COT_TYPE_SERIES_CONVERGES
fn step_32() -> Unit raise {
  let t1351 = @simp.asm_simp_tac(@list.List([@real.real_pow_le2(), @realax.real_of_num_le(), @arith.le_0()]))
  let t1352 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.real_of_num_pow(), @realax.real_of_num_le(), @arith.exp_2(), @arith.le_square_refl()])), t1351])
  let t1350 = @tactics.exists_tac(@term_syntax.parse_term("pow(real_of_num((N : Num)), 2)"))
  let t1349 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1348 = @simp.asm_rewrite_tac(@list.List([]))
  let t1347 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t1346 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1345 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * abs((x : Real)) + real_of_num(1) <= (a : Real) → a <= real_of_num(2) * abs(a - x)")))
  let t1343 = @simp.simp_tac(@list.List([@int.integer(), real_integer_closures()]))
  let t1342 = @simp.asm_rewrite_tac(@list.List([@analysis.real_sub_rzero()]))
  let t1341 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == pow(real_of_num((n : Num)), 2) - (pow(real_of_num(n), 2) - x)")))
  let t1340 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t1339 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t1344 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_nz())])), t1339), t1340), @tactics.disch_tac), t1341), t1342), t1343), @tactics.all_tac])
  let t1338 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < abs(pow(real_of_num((n : Num)), 2) - (x : Real))"), fn(x1336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1336
    @simp.simp_tac(@list.List([@real.real_le_ldiv_eq(), th_1]))
  })
  let t1335 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1334 = @simp.rewrite_tac(@list.List([@real.real_abs_inv()]))
  let t1333 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t1331 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(2) * abs((x : Real)) + real_of_num(1) <= real_of_num((N : Num))"))
  let t1330 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1329 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t1328 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1332 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_lt()), t1328), t1329), t1330), t1331), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1327 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pow(real_of_num((n : Num)), 2)"), fn(x1325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1325
    @simp.simp_tac(@list.List([th, @real.real_le_rdiv_eq()]))
  })
  let t1324 = @simp.rewrite_tac(@list.List([@arith.ge()]))
  let t1323 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1322 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t1319 = @term_syntax.parse_term("(N : Num)")
  let t1321 = @tactics.disch_then((x1320 : @kernel.Thm) => @tactics.x_choose_tac(t1319, x1320))
  let t1318 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(2) * abs((x : Real)) + real_of_num(1)"), @analysis.real_arch_simple()))
  let t1316 = @simp.rewrite_tac(@list.List([summable_inverse_squares()]))
  let t1315 = @tactics.match_mp_tac(@analysis.summable_sum())
  let t1314 = @tactics.match_mp_tac(@analysis.ser_cmul())
  let t1313 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1312 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * suminf((n : Num) => inv(pow(real_of_num(n), 2)))"))
  let t1317 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_summable()), t1312), t1313), t1314), t1315), t1316)])
  let t1311 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(2) / pow(real_of_num(n), 2)"))
  let t1310 = @tactics.match_mp_tac(@analysis.ser_compara())
  let t1309 = @tactics.match_mp_tac(@analysis.ser_aconv())
  let t1353 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1309), t1310), t1311), @tactics.conj_tac), t1317), t1318), t1321), t1322), t1323), t1324), @tactics.disch_tac), t1327), t1332), t1333), t1334), t1335), t1338), t1344), t1345), t1346), t1347), t1348), t1349), t1350), @tactics.conj_tac), t1352)
  cot_type_series_converges_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, !integer(x) → summable((n : Num) => inv(pow(real_of_num(n), 2) - x))"), t1353))
}

///|
let cot_type_series_converges_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_TYPE_SERIES_CONVERGES")

///|
/// `COT_TYPE_SERIES_CONVERGES`
pub fn cot_type_series_converges() -> @kernel.Thm {
  cot_type_series_converges_c.get()
}

///|
/// SIN_X_RANGE
fn step_33() -> Unit raise {
  let t1361 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t1360 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t1359 = @simp.rewrite_tac(@list.List([@real.real_div_1(), @real.real_pow_1(), @realax.real_mul_lid()]))
  let t1358 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1357 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1356 = @simp.rewrite_tac(@list.List([@calc_num.arith(), @analysis.real_mul_lzero(), @realax.real_add_lid(), @calc_int.real_add_rid()]))
  let t1355 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.real_sum_conv))
  let t1354 = @term_syntax.parse_term("2")
  let t1362 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t1354]), mclaurin_sin()))), t1355), t1356), t1357), t1358), t1359), t1360), t1361)
  sin_x_range_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(sin(x) - x) <= pow(abs(x), 2) / real_of_num(2)"), t1362))
}

///|
let sin_x_range_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_X_RANGE")

///|
/// `SIN_X_RANGE`
pub fn sin_x_range() -> @kernel.Thm {
  sin_x_range_c.get()
}

///|
/// SIN_X_X_RANGE
fn step_34() -> Unit raise {
  let t1369 = @equal.gsym(@realax.real_div())
  let t1370 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2()), sin_x_range(), t1369]))
  let t1368 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc(), @analysis.real_mul_rid()]))
  let t1367 = @simp.asm_simp_tac(@list.List([@analysis.real_sub_ldistrib(), @real.real_div_lmul()]))
  let t1365 = @equal.gsym(@real.real_abs_nz())
  let t1366 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul()), t1365]))
  let t1364 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t1363 = @tactics.match_mp_tac(@real.real_le_lcancel_imp())
  let t1371 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1363), t1364), t1366), t1367), t1368), t1370)
  sin_x_x_range_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, !(x == real_of_num(0)) → abs(sin(x) / x - real_of_num(1)) <= abs(x) / real_of_num(2)"), t1371))
}

///|
let sin_x_x_range_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_X_X_RANGE")

///|
/// `SIN_X_X_RANGE`
pub fn sin_x_x_range() -> @kernel.Thm {
  sin_x_x_range_c.get()
}

///|
/// SIN_X_LIMIT
fn step_35() -> Unit raise {
  let t1381 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (e : Real)"))
  let t1380 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1379 = @simp.asm_simp_tac(@list.List([sin_x_x_range(), @real.real_abs_nz()]))
  let t1378 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real)) / real_of_num(2)"))
  let t1377 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t1376 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t1375 = @simp.asm_rewrite_tac(@list.List([]))
  let t1374 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real)"))
  let t1373 = @simp.rewrite_tac(@list.List([@analysis.real_sub_rzero()]))
  let t1372 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1382 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.lim_v1()])), t1372), @tactics.disch_tac), t1373), t1374), t1375), t1376), @tactics.strip_tac), t1377), t1378), t1379), t1380), t1381), @calc_rat.real_arith_tac)
  sin_x_limit_c.set(@tactics.prove(@term_syntax.parse_term("tends_real_real((x : Real) => sin(x) / x, real_of_num(1), real_of_num(0))"), t1382))
}

///|
let sin_x_limit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_X_LIMIT")

///|
/// `SIN_X_LIMIT`
pub fn sin_x_limit() -> @kernel.Thm {
  sin_x_limit_c.get()
}

///|
/// COT_X_LIMIT
fn step_36() -> Unit raise {
  let t1421 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @real.real_mul_ac(), @real.real_inv_inv()]))
  let t1420 = @simp.rewrite_tac(@list.List([@real.real_div_1(), cot()]))
  let t1417 = @drule.match_mp(@analysis.lim_div())
  let t1419 = @tactics.disch_then(fn(x1418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1414 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1415 = @tactics.mp_tac(x1414)
      fn(x1416 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1415(x1416)
      }
    })(t1417(x1418))
  })
  let t1413 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t1409 = @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(1) == real_of_num(0))"))
  let t1412 = @tactics.disch_then(fn(x1411 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1405 = @tactics.mp_tac(x1404)
      fn(x1406 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1405(x1406)
      }
    })((fn(x1410 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1407 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x1408 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.conj(x1407, x1408)
        }
      })(x1410)(t1409)
    })(x1411))
  })
  let t1403 = @tactics.disch_then(fn(x1402 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1397 = @tactics.mp_tac(x1396)
      fn(x1398 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1397(x1398)
      }
    })((fn(x1401 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1399 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x1400 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.conj(x1399, x1400)
        }
      })(x1401)(sin_x_limit())
    })(x1402))
  })
  let t1394 = @simp.rewrite_tac(@list.List([]))
  let t1393 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t1392 = @simp.rewrite_tac(@list.List([@analysis.contl(), @realax.real_add_lid(), @transc.cos_0()]))
  let t1389 = @drule.match_mp(@analysis.diff_cont())
  let t1391 = @tactics.disch_then(fn(x1390 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1386 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1387 = @tactics.mp_tac(x1386)
      fn(x1388 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1387(x1388)
      }
    })(t1389(x1390))
  })
  let t1395 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(0)"), @transc.diff_cos())), t1391), t1392), t1393), t1394), @tactics.all_tac])
  let t1422 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("tends_real_real(cos, real_of_num(1), real_of_num(0))"), fn(x1383 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1384 = @tactics.mp_tac(x1383)
    fn(x1385 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1384(x1385)
    }
  }), t1395), t1403), t1412), t1413), t1419), t1420), t1421)
  cot_x_limit_c.set(@tactics.prove(@term_syntax.parse_term("tends_real_real((x : Real) => x * cot(x), real_of_num(1), real_of_num(0))"), t1422))
}

///|
let cot_x_limit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_X_LIMIT")

///|
/// `COT_X_LIMIT`
pub fn cot_x_limit() -> @kernel.Thm {
  cot_x_limit_c.get()
}

///|
/// COT_LIMIT_LEMMA
fn step_37() -> Unit raise {
  let t1460 = @simp.asm_rewrite_tac(@list.List([@machin.real_pow2_thm()]))
  let t1459 = @tactics.exists_tac(@term_syntax.parse_term("pow(real_of_num(2), (N : Num))"))
  let t1458 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1457 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_lt_ldiv_eq())]))
  let t1456 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t1455 = @simp.simp_tac(@list.List([@real.real_lt_ldiv_eq(), real_pow2_clauses()]))
  let t1454 = @simp.asm_simp_tac(@list.List([real_pow2_clauses(), @real.real_lt_div(), @equal.gsym(@real.real_abs_nz())]))
  let t1453 = @simp.rewrite_tac(@list.List([@real.real_abs_div(), @real.real_abs_pow(), @calc_int.real_abs_num()]))
  let t1452 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1451 = @simp.rewrite_tac(@list.List([@arith.ge()]))
  let t1450 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1449 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t1447 = @bool.spec(@term_syntax.parse_term("abs((x : Real)) / (d : Real)"), @analysis.real_arch_pow2())
  let t1448 = @tactics.x_choose_tac(@term_syntax.parse_term("(N : Num)"), t1447)
  let t1446 = @simp.rewrite_tac(@list.List([@analysis.real_sub_rzero()]))
  let t1445 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1440 = @tactics.assume_tac(x1439)
    fn(x1441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1440(x1441)
    }
  }, fn(x1442 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1443 = @tactics.mp_tac(x1442)
    fn(x1444 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1443(x1444)
    }
  }))
  let t1438 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(fn(x1435 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1436 = @tactics.mp_tac(x1435)
    fn(x1437 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1436(x1437)
    }
  }))
  let t1434 = @simp.asm_rewrite_tac(@list.List([]))
  let t1430 = @term_syntax.parse_term("(e : Real)")
  let t1433 = @tactics.disch_then(fn(x1432 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1427 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1428 = @tactics.mp_tac(x1427)
      fn(x1429 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1428(x1429)
      }
    })(((x1431 : @kernel.Thm) => @bool.spec(t1430, x1431))(x1432))
  })
  let t1426 = @simp.rewrite_tac(@list.List([@analysis.lim_v1()]))
  let t1425 = @tactics.mp_tac(cot_x_limit())
  let t1424 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1423 = @simp.rewrite_tac(@list.List([@analysis.seq()]))
  let t1461 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t1423), t1424), @tactics.disch_tac), t1425), t1426), t1433), t1434), t1438), t1445), t1446), @tactics.disch_tac), t1448), t1449), t1450), t1451), @tactics.disch_tac), t1452), t1453), t1454), t1455), t1456), t1457), t1458), t1459), t1460)
  cot_limit_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, !(x == real_of_num(0)) → tends_num_real((n : Num) => x / pow(real_of_num(2), n) * cot(x / pow(real_of_num(2), n)), real_of_num(1))"), t1461))
}

///|
let cot_limit_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_LIMIT_LEMMA")

///|
/// `COT_LIMIT_LEMMA`
pub fn cot_limit_lemma() -> @kernel.Thm {
  cot_limit_lemma_c.get()
}

///|
/// COT_LIMIT_LEMMA1
fn step_38() -> Unit raise {
  let t1494 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1492 = @term_syntax.parse_term("(x : Real) * ((p : Real) * ((q : Real) * (c : Real))) == x * (p * q * c)")
  let t1493 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t1492)]))
  let t1491 = @simp.rewrite_tac(@list.List([@analysis.seq_const()]))
  let t1490 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t1489 = @simp.gen_rewrite_tac(fn(x1486 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1487 = @equal.rand_conv(x1486)
    fn(x1488 : @kernel.Term) -> @kernel.Thm raise {
      s1487(x1488)
    }
  }, @list.List([@equal.gsym(@analysis.real_mul_rid())]))
  let t1485 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t1482 = @drule.match_mp(@realax.real_mul_linv())
  let t1484 = @tactics.first_assum(fn(x1483 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1481 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1478 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1479 = @tactics.subst1_tac(x1478)
        fn(x1480 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1479(x1480)
        }
      })(@equal.gsym(x1481))
    })(t1482(x1483))
  })
  let t1477 = @simp.gen_rewrite_tac(fn(x1476 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1470 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1471 = @equal.land_conv(x1470)
      fn(x1472 : @kernel.Term) -> @kernel.Thm raise {
        s1471(x1472)
      }
    })((fn(x1473 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1474 = @equal.binder_conv(x1473)
      fn(x1475 : @kernel.Term) -> @kernel.Thm raise {
        s1474(x1475)
      }
    })(x1476))
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t1469 = @simp.rewrite_tac(@list.List([@arith.add1(), @equal.gsym(@realax.real_div())]))
  let t1468 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.real_pow()))]))
  let t1467 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_inv_mul())]))
  let t1465 = @term_syntax.parse_term("(p : Real) * ((x : Real) * ((a : Real) * ((b : Real) * (c : Real)))) == x * (p * (a * b) * c)")
  let t1466 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t1465)]))
  let t1464 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @equal.gsym(@realax.real_mul_assoc())]))
  let t1463 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1462 = @simp.asm_simp_tac(@list.List([@realarith.real_entire(), @analysis.real_lt_imp_nz(), @transc.pi_pos()]))
  let t1495 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pi * ((x : Real) * inv(real_of_num(2)))"), cot_limit_lemma()))), t1462), t1463), t1464), t1466), t1467), t1468), t1469), @tactics.disch_tac), t1477), t1484), t1485), t1489), t1490), t1491), t1493), t1494)
  cot_limit_lemma1_c.set(@tactics.prove(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → tends_num_real((n : Num) => pi / pow(real_of_num(2), n + 1) * cot(pi * (x / pow(real_of_num(2), n + 1))), inv(x))"), t1495))
}

///|
let cot_limit_lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_LIMIT_LEMMA1")

///|
/// `COT_LIMIT_LEMMA1`
pub fn cot_limit_lemma1() -> @kernel.Thm {
  cot_limit_lemma1_c.get()
}

///|
/// COT_X_BOUND_LEMMA_POS
fn step_39() -> Unit raise {
  let t1561 = @term_syntax.parse_term("(d : Real) <= abs((x : Real))")
  let t1562 = @term_syntax.parse_term("abs((x : Real)) <= real_of_num(1)")
  let t1563 = @tactics.map_every(fn(x1558 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1559 = @tactics.undisch_tac(x1558)
    fn(x1560 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1559(x1560)
    }
  }, @list.List([@term_syntax.parse_term("real_of_num(0) < (x : Real)"), t1562, t1561]))
  let t1557 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1564 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (m : Real) → x <= abs(m) + real_of_num(2)"))), t1557), t1563), @calc_rat.real_arith_tac)
  let t1556 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < abs(x)"))]))
  let t1555 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1565 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real) - real_of_num(1)) < real_of_num(1) → abs(x) <= abs((m : Real)) + real_of_num(2)"))), t1555), t1556), t1564])
  let t1553 = @term_syntax.parse_term("(d : Real)")
  let t1554 = @tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("abs((x : Real))"), t1553]), @realarith.real_lte_total()))
  let t1552 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t1551 = @tactics.exists_tac(@term_syntax.parse_term("abs((M : Real)) + real_of_num(2)"))
  let t1548 = @term_syntax.parse_term("(M : Real)")
  let t1550 = @tactics.disch_then((x1549 : @kernel.Thm) => @tactics.x_choose_tac(t1548, x1549))
  let t1543 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1542 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + (e : Real) < (a : Real) → abs((p : Real) - a) <= e → real_of_num(1) < p")))
  let t1541 = @tactics.mp_tac(pi_approx_25_bits())
  let t1540 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) < pi"), fn(x1538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1538
    @meson.asm_meson_tac(@list.List([th_1, @realarith.real_let_trans(), @analysis.real_lte_trans()]))
  })
  let t1537 = @tactics.match_mp_tac(@transc.sin_pos_pi())
  let t1544 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_lt_imp_nz()), t1537), t1540), t1541), t1542), t1543)
  let t1536 = @simp.rewrite_tac(@list.List([@transc.diff_sin()]))
  let t1535 = @tactics.exists_tac(@term_syntax.parse_term("cos((x : Real))"))
  let t1545 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.diff_cont()), t1535), t1536)
  let t1534 = @simp.rewrite_tac(@list.List([@transc.diff_cos()]))
  let t1533 = @tactics.exists_tac(@term_syntax.parse_term("-sin((x : Real))"))
  let t1546 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.diff_cont()), t1533), t1534), t1545, t1544])
  let t1532 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1531 = @tactics.match_mp_tac(@analysis.cont_div())
  let t1530 = @simp.rewrite_tac(@list.List([cot()]))
  let t1529 = @simp.gen_rewrite_tac(fn(x1526 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1527 = @equal.land_conv(x1526)
    fn(x1528 : @kernel.Term) -> @kernel.Thm raise {
      s1527(x1528)
    }
  }, @list.List([@equal.gsym(@class.eta_ax())]))
  let t1524 = @simp.rewrite_tac(@list.List([@analysis.diff_x()]))
  let t1523 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1525 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.diff_cont()), t1523), t1524), @tactics.all_tac])
  let t1522 = @tactics.match_mp_tac(@analysis.cont_mul())
  let t1547 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), @tactics.strip_tac), t1522), @tactics.conj_tac), t1525), t1529), t1530), t1531), t1532), t1546), @tactics.all_tac])
  let t1507 = @term_syntax.parse_term("real_of_num(1)")
  let t1508 = @term_syntax.parse_term("(d : Real)")
  let t1509 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => x * cot(x)"), t1508, t1507]), @analysis.cont_bounded_abs()))
  let t1506 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t1505 = @simp.rewrite_tac(@list.List([@analysis.real_sub_rzero()]))
  let t1504 = @simp.rewrite_tac(@list.List([@analysis.real_lt_01()]))
  let t1500 = @term_syntax.parse_term("real_of_num(1)")
  let t1503 = @tactics.disch_then(fn(x1502 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1497 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1498 = @tactics.mp_tac(x1497)
      fn(x1499 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1498(x1499)
      }
    })(((x1501 : @kernel.Thm) => @bool.spec(t1500, x1501))(x1502))
  })
  let t1496 = @simp.rewrite_tac(@list.List([@analysis.lim_v1()]))
  let t1566 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(cot_x_limit()), t1496), t1503), t1504), t1505), t1506), t1509), fn(x1521 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1520 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1518 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x1516 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x1510 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x1511 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s1512 = @tactics.subgoal_then(x1510, x1511)
              fn(x1513 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s1512(x1513)
              }
            }
          })(x1516)(fn(x1514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x1514
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x1517 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x1517))(x1518))
      })((fn(x1519 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x1519.1
      })(x1520))
    })(x1521)(x1521)
  }), t1547), t1550), t1551), t1552), @tactics.strip_tac), t1554), t1565)
  cot_x_bound_lemma_pos_c.set(@tactics.prove(@term_syntax.parse_term("∃ M : Real, ∀ x : Real, real_of_num(0) < x && abs(x) <= real_of_num(1) → abs(x * cot(x)) <= M"), t1566))
}

///|
let cot_x_bound_lemma_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_X_BOUND_LEMMA_POS")

///|
/// `COT_X_BOUND_LEMMA_POS`
pub fn cot_x_bound_lemma_pos() -> @kernel.Thm {
  cot_x_bound_lemma_pos_c.get()
}

///|
/// COT_X_BOUND_LEMMA
fn step_40() -> Unit raise {
  let t1579 = @simp.rewrite_tac(@list.List([cot(), @transc.sin_neg(), @transc.cos_neg(), @realax.real_div(), @real.real_inv_neg(), @calc_int.real_mul_lneg(), @calc_int.real_mul_rneg(), @analysis.real_neg_neg()]))
  let t1578 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([@calc_int.real_abs_neg()]))])
  let t1577 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) * cot(x) == -x * cot(-x)"), fn(x1574 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1575 = @tactics.subst1_tac(x1574)
    fn(x1576 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1575(x1576)
    }
  })
  let t1573 = @simp.asm_simp_tac(@list.List([]))
  let t1570 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → real_of_num(0) < x || real_of_num(0) < -x")))
  let t1572 = @tactics.first_assum(fn(x1571 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.disj_cases_tac(t1570(x1571))
  })
  let t1569 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1568 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t1567 = @tactics.exists_tac(@term_syntax.parse_term("(M : Real)"))
  let t1580 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_choose_tac(@term_syntax.parse_term("(M : Real)"), cot_x_bound_lemma_pos()), t1567), t1568), t1569), t1572), t1573), t1577), t1578), t1579)
  cot_x_bound_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∃ M : Real, ∀ x : Real, !(x == real_of_num(0)) && abs(x) <= real_of_num(1) → abs(x * cot(x)) <= M"), t1580))
}

///|
let cot_x_bound_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_X_BOUND_LEMMA")

///|
/// `COT_X_BOUND_LEMMA`
pub fn cot_x_bound_lemma() -> @kernel.Thm {
  cot_x_bound_lemma_c.get()
}

///|
/// COT_PARTIAL_FRACTIONS
fn step_41() -> Unit raise {
  let t2060 = @simp.asm_rewrite_tac(@list.List([]))
  let t2059 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2058 = @simp.once_rewrite_tac(@list.List([@real.real_abs_sub()]))
  let t2056 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t2055 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_div_refl(), @real.real_pow_eq_0()]))
  let t2054 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t2053 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t2052 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2())]))
  let t2051 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @analysis.real_mul_lzero(), @analysis.real_sub_rzero()]))
  let t2050 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.real_sum_conv))
  let t2049 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == real_of_num(2) → (x : Real) + a - real_of_num(1) == real_of_num(1) + x")))
  let t2048 = @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@real.real_eq_sub_ladd()]))(@analysis.sum_diff()))]))
  let t2047 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(N1 : Num) + 1 <= (n : Num)")), @int.arith_tac), @tactics.all_tac])
  let t2057 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == 1 + (n - 1)"), fn(x2038 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x2038
    @simp.gen_rewrite_tac(fn(x2046 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2040 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2041 = @equal.land_conv(x2040)
        fn(x2042 : @kernel.Term) -> @kernel.Thm raise {
          s2041(x2042)
        }
      })((fn(x2043 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2044 = @equal.once_depth_conv(x2043)
        fn(x2045 : @kernel.Term) -> @kernel.Thm raise {
          s2044(x2045)
        }
      })(x2046))
    }, @list.List([th_3]))
  }), t2047), t2048), t2049), t2050), t2051), t2052), t2053), t2054), t2055), t2056), @tactics.all_tac])
  let t2037 = @tactics.subgoal_then(@term_syntax.parse_term("sum((0, (n : Num)), (r : Num) => real_of_num(2) * pow((x : Real), 2) / (pow(x, 2) - pow(real_of_num(r), 2))) - real_of_num(1) == real_of_num(1) + sum((1, n - 1), (r : Num) => real_of_num(2) * pow(x, 2) / (pow(x, 2) - pow(real_of_num(r), 2)))"), fn(x2034 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2035 = @tactics.subst1_tac(x2034)
    fn(x2036 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2035(x2036)
    }
  })
  let t2032 = @tactics.undisch_tac(@term_syntax.parse_term("(N1 : Num) + 1 <= (n : Num)"))
  let t2031 = @simp.asm_rewrite_tac(@list.List([]))
  let t2033 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t2031), t2032), @int.arith_tac), @tactics.all_tac])
  let t2030 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((b : Real)) < (e : Real) && abs((s : Real) - real_of_num(1) - (a : Real)) < e → abs(s - (a + b + real_of_num(1))) < e + e")))
  let t2029 = @tactics.disch_then(fn(x2028 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2027 = @simp.asm_simp_tac(@list.List([]))
  let t2022 = @term_syntax.parse_term("(n : Num) - 1")
  let t2023 = @list.List([@term_syntax.parse_term("(m : Num)"), t2022])
  let t2026 = @tactics.disch_then(fn(x2025 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2019 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2020 = @tactics.mp_tac(x2019)
      fn(x2021 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2020(x2021)
      }
    })(((x2024 : @kernel.Thm) => @bool.specl(t2023, x2024))(x2025))
  })
  let t2018 = @tactics.undisch_tac(@term_syntax.parse_term("∀ n : Num, ∀ k : Num, k < EXP(2, n) → pi * (x : Real) * cot(pi * x) == (A : (Num, Num) -> Real)(n, k) + (B : (Num, Num) -> Real)(n, k)"))
  let t2017 = @list.List([@tactics.all_tac, @simp.simp_tac(@list.List([@analysis.real_le_refl(), @equal.gsym(@real.real_mul_2()), @real.real_div_lmul(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))])
  let t2016 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real) / real_of_num(2) + e / real_of_num(2)"))
  let t2015 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t2014 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(@tactics.strip_assume_tac))
  let t2012 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @arith.le_suc_lt(), @arith.exp_lt_0(), @calc_num.arith_eq()]))
  let t2011 = @simp.rewrite_tac(@list.List([@arith.mult_2(), @arith.add1(), @arith.le_add_lcancel()]))
  let t2010 = @simp.asm_rewrite_tac(@list.List([@arith.lt_suc()]))
  let t2009 = @tactics.exists_tac(@term_syntax.parse_term("SUC(EXP(2, (n : Num)))"))
  let t2008 = @tactics.match_mp_tac(@arith.lte_trans())
  let t2007 = @simp.rewrite_tac(@list.List([@arith.exp(), @calc_num.arith()]))
  let t2005 = @term_syntax.parse_term("(n : Num)")
  let t2006 = @tactics.spec_tac(@term_syntax.parse_term("(m : Num)"), t2005)
  let t2004 = @tactics.pop_assum_list(fn(x2003 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2002 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @calc_int.real_of_num_pow()]))
  let t2001 = @tactics.match_mp_tac(@analysis.real_lt_imp_le())
  let t2000 = @simp.rewrite_tac(@list.List([real_pow2_clauses()]))
  let t1999 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= x * real_of_num(2)) == (real_of_num(0) <= x)"))]))
  let t1998 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1()]))
  let t1997 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(m : Real) <= (m2 : Real) && m2 <= (m22 : Real) → (x1 : Real) + real_of_num(1) <= m && (x2 : Real) <= m && (x3 : Real) <= m → x1 < m2 && x2 <= m && x3 <= m22")))
  let t1996 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_of_num_pow())]))
  let t1995 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t1994 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t1992 = @equal.gsym(@realax.real_of_num_le())
  let t1993 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_lt()), t1992]))
  let t1990 = @simp.asm_rewrite_tac(@list.List([@analysis.real_pos()]))
  let t1989 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (a : Real) && (y : Real) <= (b : Real) && (z : Real) <= (c : Real) && real_of_num(0) <= a && real_of_num(0) <= b && real_of_num(0) <= c → x <= a + (b + c) && y <= a + (b + c) && z <= a + (b + c)")))
  let t1988 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t1987 = @tactics.exists_tac(@term_syntax.parse_term("(m1 : Num) + ((m2 : Num) + (m3 : Num))"))
  let t1985 = @bool.spec(@term_syntax.parse_term("pi * abs((x : Real))"), @analysis.real_arch_simple())
  let t1986 = @tactics.x_choose_tac(@term_syntax.parse_term("(m3 : Num)"), t1985)
  let t1983 = @bool.spec(@term_syntax.parse_term("real_of_num((N2 : Num))"), @analysis.real_arch_simple())
  let t1984 = @tactics.x_choose_tac(@term_syntax.parse_term("(m2 : Num)"), t1983)
  let t1982 = @bool.spec(@term_syntax.parse_term("real_of_num((n : Num) - 1) + real_of_num(1)"), @analysis.real_arch_simple())
  let t1991 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_choose_tac(@term_syntax.parse_term("(m1 : Num)"), t1982), t1984), t1986), t1987), t1988), t1989), t1990), @tactics.all_tac])
  let t2013 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, real_of_num((n : Num) - 1) + real_of_num(1) <= real_of_num(m) && real_of_num((N2 : Num)) <= real_of_num(m) && pi * abs((x : Real)) <= real_of_num(m)"), fn(x1979 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1980 = @tactics.mp_tac(x1979)
    fn(x1981 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1980(x1981)
    }
  }), t1991), t1993), t1994), t1995), t1996), t1997), t1998), t1999), t2000), t2001), t2002), t2004), t2006), @nums.induct_tac), t2007), t2008), t2009), t2010), t2011), t2012), @tactics.all_tac])
  let t1978 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, (n : Num) - 1 < EXP(2, m) && (N2 : Num) <= m && pi * abs((x : Real)) <= pow(real_of_num(2), m + 1)"), fn(x1975 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1976 = @tactics.mp_tac(x1975)
    fn(x1977 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1976(x1977)
    }
  })
  let t1974 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N2 : Num)"))(fn(x1971 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1972 = @tactics.assume_tac(x1971)
    fn(x1973 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1972(x1973)
    }
  }))
  let t1970 = @simp.rewrite_tac(@list.List([@arith.ge()]))
  let t1969 = @simp.asm_simp_tac(@list.List([@real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1965 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t1968 = @tactics.disch_then(fn(x1967 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1962 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1963 = @tactics.mp_tac(x1962)
      fn(x1964 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1963(x1964)
      }
    })(((x1966 : @kernel.Thm) => @bool.spec(t1965, x1966))(x1967))
  })
  let t1961 = @simp.rewrite_tac(@list.List([@analysis.seq()]))
  let t1957 = @term_syntax.parse_term("(n : Num) - 1")
  let t1960 = @tactics.disch_then(fn(x1959 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1954 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1955 = @tactics.mp_tac(x1954)
      fn(x1956 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1955(x1956)
      }
    })(((x1958 : @kernel.Thm) => @bool.spec(t1957, x1958))(x1959))
  })
  let t1953 = @tactics.undisch_tac(@term_syntax.parse_term("∀ k : Num, tends_num_real((n : Num) => (A : (Num, Num) -> Real)(n, k), real_of_num(1) + sum((1, k), (n : Num) => real_of_num(2) * pow((x : Real), 2) / (pow(x, 2) - pow(real_of_num(n), 2))))"))
  let t1952 = @simp.rewrite_tac(@list.List([@arith.ge()]))
  let t1951 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1950 = @tactics.exists_tac(@term_syntax.parse_term("(N1 : Num) + 1"))
  let t1949 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N1 : Num)"))(@tactics.strip_assume_tac))
  let t1948 = @simp.asm_simp_tac(@list.List([@real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1944 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t1947 = @tactics.disch_then(fn(x1946 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1941 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1942 = @tactics.mp_tac(x1941)
      fn(x1943 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1942(x1943)
      }
    })(((x1945 : @kernel.Thm) => @bool.spec(t1944, x1945))(x1946))
  })
  let t1940 = @tactics.undisch_tac(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ k : Num, N <= k && pi * abs((x : Real)) <= pow(real_of_num(2), n + 1) → abs((B : (Num, Num) -> Real)(n, k)) < e)"))
  let t1939 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1938 = @simp.rewrite_tac(@list.List([@analysis.sums(), @analysis.seq()]))
  let t1937 = @tactics.disch_then(fn(x1935 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x1935
    @simp.once_rewrite_tac(@list.List([@equal.gsym(th_2)]))
  })
  let t1932 = @drule.match_mp(cot_half_knopp())
  let t1934 = @tactics.first_assum(fn(x1933 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1929 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1930 = @tactics.mp_tac(x1929)
      fn(x1931 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1930(x1931)
      }
    })(t1932(x1933))
  })
  let t1927 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t1925 = @equal.gsym(@realax.real_add_ldistrib())
  let t1926 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc()), t1925]))
  let t1924 = @simp.rewrite_tac(@list.List([@analysis.sum_reindex()]))
  let t1923 = @simp.gen_rewrite_tac(fn(x1922 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1917 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x1910 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1911 = @equal.land_conv(x1910)
        fn(x1912 : @kernel.Term) -> @kernel.Thm raise {
          s1911(x1912)
        }
      })(((x1916 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x1913 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1914 = @equal.rand_conv(x1913)
        fn(x1915 : @kernel.Term) -> @kernel.Thm raise {
          s1914(x1915)
        }
      }, x1916))(x1917))
    })(((x1921 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x1918 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1919 = @equal.land_conv(x1918)
      fn(x1920 : @kernel.Term) -> @kernel.Thm raise {
        s1919(x1920)
      }
    }, x1921))(x1922))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) == 0 + x"))]))
  let t1909 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) < (p : Num) → n + (p - 1 - n) == p - 1"))]))
  let t1908 = @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (b : Real) - (c : Real)) == (c + a == b)"))]))(@analysis.sum_diff())]))
  let t1907 = @simp.rewrite_tac(@list.List([@analysis.sum_reindex()]))
  let t1906 = @simp.gen_rewrite_tac(fn(x1905 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    ((x1900 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x1897 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1898 = @equal.rand_conv(x1897)
      fn(x1899 : @kernel.Term) -> @kernel.Thm raise {
        s1898(x1899)
      }
    }, x1900))(((x1904 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x1901 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1902 = @equal.land_conv(x1901)
      fn(x1903 : @kernel.Term) -> @kernel.Thm raise {
        s1902(x1903)
      }
    }, x1904))(x1905))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) == 0 + x"))]))
  let t1895 = @equal.gsym(@realax.real_add_ldistrib())
  let t1896 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_add_assoc()), t1895]))
  let t1894 = @tactics.map_every(@analysis.expand_tac, @list.List(["A", "B"]))
  let t1928 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t1894), t1896), t1906), t1907), t1908), t1909), t1923), t1924), t1926), t1927), @tactics.all_tac])
  let t1893 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ k : Num, k < EXP(2, n) → pi * (x : Real) * (cot(pi * (x / pow(real_of_num(2), n))) / pow(real_of_num(2), n) + sum((1, EXP(2, n) - 1), (k : Num) => cot(pi * ((x + real_of_num(k)) / pow(real_of_num(2), n + 1))) + cot(pi * ((x - real_of_num(k)) / pow(real_of_num(2), n + 1)))) / pow(real_of_num(2), n + 1)) == (A : (Num, Num) -> Real)(n, k) + (B : (Num, Num) -> Real)(n, k)"), fn(x1890 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1891 = @tactics.mp_tac(x1890)
    fn(x1892 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1891(x1892)
    }
  })
  let t1888 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(9) * abs((x : Real)) + real_of_num(1) <= real_of_num((N : Num))"))
  let t1887 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1886 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t1885 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1884 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1882 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.real_abs())]))
  let t1881 = @simp.simp_tac(@list.List([@realax.real_abs(), @analysis.real_lt_imp_le(), @transc.pi_pos()]))
  let t1880 = @simp.rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t1879 = @simp.simp_tac(@list.List([@real.real_le_ldiv_eq(), real_pow2_clauses(), @realax.real_mul_lid()]))
  let t1878 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_abs_div(), @real.real_abs_pow(), @calc_int.real_abs_num()]))
  let t1877 = @simp.asm_simp_tac(@list.List([@realax.real_div(), @realarith.real_entire(), @analysis.real_lt_imp_nz(), real_pow2_clauses(), @realax.real_mul_assoc(), @real.real_lt_inv_eq(), @transc.pi_pos()]))
  let t1876 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1883 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_abs()])), t1876), t1877), t1878), t1879), t1880), t1881), t1882), @tactics.all_tac])
  let t1875 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1874 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1873 = @simp.once_rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t1872 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t1870 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + real_of_num(1) <= (y : Real) → x < y"))]))
  let t1869 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc()), @realax.real_of_num_le()]))
  let t1868 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t1867 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1866 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1865 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()]))
  let t1864 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_lt_ldiv_eq())]))
  let t1863 = @simp.gen_rewrite_tac(fn(x1860 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1861 = @equal.rand_conv(x1860)
    fn(x1862 : @kernel.Term) -> @kernel.Thm raise {
      s1861(x1862)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t1858 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(9) * abs((x : Real)) + real_of_num(1) <= real_of_num((N : Num))"))
  let t1857 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1856 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t1859 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_lte_trans()), t1856), t1857), t1858), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1855 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((k : Num))"), fn(x1853 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1853
    @simp.simp_tac(@list.List([@real.real_lt_ldiv_eq(), th_1]))
  })
  let t1852 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1871 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()])), t1852), t1855), t1859), t1863), t1864), t1865), t1866), t1867), t1868), t1869), t1870)])
  let t1851 = @tactics.exists_tac(@term_syntax.parse_term("(Bd : Real) * (real_of_num(144) * (pow((x : Real), 2) / real_of_num((k : Num))))"))
  let t1850 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t1848 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(9) * abs((x : Real)) + real_of_num(1) <= real_of_num((N : Num))"))
  let t1847 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1846 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t1845 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1849 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t1845), t1846), t1847), t1848), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1844 = @tactics.exists_tac(@term_syntax.parse_term("abs(pi * ((x : Real) / pow(real_of_num(2), (n : Num) + 1)) * cot(pi * (x / pow(real_of_num(2), n + 1)))) * sum(((k : Num) + 1, EXP(2, n) - 1 - k), (m : Num) => real_of_num(72) * pow(x, 2) / (pow(real_of_num(m), 2) - real_of_num(36) * pow(x, 2)))"))
  let t1843 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t1841 = @term_syntax.parse_term("(k : Num)")
  let t1842 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(n : Num)"), t1841]))
  let t1840 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t1838 = @meson.asm_meson_tac(@list.List([@analysis.real_pos(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (m : Real) && (b : Real) <= (n : Real) && real_of_num(0) <= m && real_of_num(0) <= n → a <= m + n && b <= m + n"))]))
  let t1837 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t1836 = @tactics.exists_tac(@term_syntax.parse_term("(N1 : Num) + (N2 : Num)"))
  let t1834 = @bool.spec(@term_syntax.parse_term("(Bd : Real) * (real_of_num(144) * pow((x : Real), 2)) / (e : Real) + real_of_num(1)"), @analysis.real_arch_simple())
  let t1835 = @tactics.x_choose_tac(@term_syntax.parse_term("(N2 : Num)"), t1834)
  let t1833 = @bool.spec(@term_syntax.parse_term("real_of_num(9) * abs((x : Real)) + real_of_num(1)"), @analysis.real_arch_simple())
  let t1839 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_choose_tac(@term_syntax.parse_term("(N1 : Num)"), t1833), t1835), t1836), t1837), t1838), @tactics.all_tac])
  let t1831 = @tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(@tactics.strip_assume_tac)
  let t1832 = @tactics.subgoal_then(@term_syntax.parse_term("∃ N : Num, real_of_num(9) * abs((x : Real)) + real_of_num(1) <= real_of_num(N) && (Bd : Real) * (real_of_num(144) * pow(x, 2)) / (e : Real) + real_of_num(1) <= real_of_num(N)"), t1831)
  let t1830 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1828 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @analysis.real_pos()]))
  let t1827 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (y : Real) → (x : Real) - y <= x")))
  let t1826 = @simp.rewrite_tac(@list.List([@arith.add_ac()]))
  let t1824 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @realax.real_of_num_add(), @realax.real_of_num_eq()]))
  let t1823 = @simp.simp_tac(@list.List([@realax.real_mul_assoc(), @realax.real_mul_linv(), @realax.real_of_num_eq(), @int.arith_rule(@term_syntax.parse_term("!((d : Num) + ((n : Num) + 1) == 0)"))]))
  let t1822 = @simp.simp_tac(@list.List([@realarith.real_entire(), @analysis.real_mul_rinv(), @realax.real_of_num_eq(), @int.arith_rule(@term_syntax.parse_term("!((d : Num) + ((n : Num) + 1) == 0) && !(d + (n + 2) == 0)"))]))
  let t1821 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((dn1' : Real) * (dn2' : Real) + dn2') * ((dn1 : Real) * (dn2 : Real)) == (dn1 * dn1' + dn1) * (dn2 * dn2')"))]))
  let t1820 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((d : Num) + ((n : Num) + 1)) * real_of_num(d + (n + 2))"))
  let t1819 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t1817 = @int.arith_rule(@term_syntax.parse_term("SUC((d : Num) + ((n : Num) + 1)) == d + (n + 2)"))
  let t1818 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add_assoc()), @real.real_inv_mul(), t1817]))
  let t1816 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (x : Real) + (y : Real) == a - (z : Real)) == (y + z == x)"))]))
  let t1825 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@analysis.sum(), @arith.add_clauses(), @analysis.real_sub_refl()]))), t1816), t1818), t1819), t1820), t1821), t1822), t1823), t1824), @int.arith_tac), @tactics.all_tac])
  let t1815 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, sum(((d : Num), n), (r : Num) => inv(real_of_num(r + 1) * real_of_num(r + 2))) == inv(real_of_num(d + 1)) - inv(real_of_num(d + (n + 1)))"), fn(x1813 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1813
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1811 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t1810 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t1809 = @simp.simp_tac(@list.List([@analysis.real_le_rmul_eq(), @real.real_lt_inv_eq(), @real.real_of_num_lt(), @real.real_inv_mul(), @int.arith_rule(@term_syntax.parse_term("0 < (n : Num) + 2"))]))
  let t1808 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1812 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_le()), t1808), t1809), t1810), t1811), @int.arith_tac), @tactics.all_tac])
  let t1807 = @tactics.exists_tac(@term_syntax.parse_term("sum(((d : Num), (n : Num)), (r : Num) => inv(real_of_num(r + 1) * real_of_num(r + 2)))"))
  let t1806 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1805 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(r : Num) + 1 + 1 == r + 2"))]))
  let t1804 = @simp.rewrite_tac(@list.List([@analysis.sum_reindex()]))
  let t1803 = @simp.gen_rewrite_tac(fn(x1802 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1798 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x1792 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1793 = @equal.land_conv(x1792)
        fn(x1794 : @kernel.Term) -> @kernel.Thm raise {
          s1793(x1794)
        }
      })((fn(x1795 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1796 = @equal.land_conv(x1795)
        fn(x1797 : @kernel.Term) -> @kernel.Thm raise {
          s1796(x1797)
        }
      })(x1798))
    })((fn(x1799 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1800 = @equal.land_conv(x1799)
      fn(x1801 : @kernel.Term) -> @kernel.Thm raise {
        s1800(x1801)
      }
    })(x1802))
  }, @list.List([@arith.add_sym()]))
  let t1791 = @tactics.pop_assum_list(fn(x1790 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1788 = @term_syntax.parse_term("(n : Num)")
  let t1789 = @tactics.spec_tac(@term_syntax.parse_term("EXP(2, (n : Num)) - 1 - (1 + (d : Num))"), t1788)
  let t1786 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(9) * abs((x : Real)) < real_of_num((k : Num))"))
  let t1785 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_lt())]))
  let t1784 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (k : Num) → 1 <= k")))
  let t1787 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.le_exists())])), t1784), t1785), t1786), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1782 = @tactics.choose_then(fn(x1779 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1780 = @tactics.subst1_tac(x1779)
    fn(x1781 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1780(x1781)
    }
  })
  let t1783 = @tactics.subgoal_then(@term_syntax.parse_term("∃ d : Num, (k : Num) == 1 + d"), t1782)
  let t1778 = @simp.rewrite_tac(@list.List([@analysis.sum_reindex()]))
  let t1777 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t1776 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1774 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1773 = @tactics.undisch_tac(@term_syntax.parse_term("(k : Num) + 1 <= (r : Num)"))
  let t1772 = @simp.asm_simp_tac(@list.List([@analysis.real_lt_imp_le()]))
  let t1771 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((k : Num))"))
  let t1770 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1769 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @calc_int.real_abs_num()]))
  let t1768 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1767 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t1766 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow2_abs())]))
  let t1765 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2())]))
  let t1764 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(81) * ((x : Real) * x) == real_of_num(9) * x * (real_of_num(9) * x)"))]))
  let t1763 = @simp.rewrite_tac(@list.List([@analysis.real_le_square()]))
  let t1762 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(81) * x <= (y : Real) → real_of_num(2) * (real_of_num(36) * x) <= y")))
  let t1761 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) * (x : Real) <= real_of_num(2) * (x - (y : Real))) == (real_of_num(2) * y <= x)"))]))
  let t1760 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_lt_mul()]))
  let t1758 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t1759 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(k : Num) + 1 <= (r : Num)")), t1758), @int.arith_tac), @tactics.all_tac])
  let t1757 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((r : Num))"), fn(x1754 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1755 = @tactics.assume_tac(x1754)
    fn(x1756 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1755(x1756)
    }
  })
  let t1753 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1751 = @term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * c * b")
  let t1752 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t1751)]))
  let t1750 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1749 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_le_ldiv_eq()]))
  let t1748 = @simp.gen_rewrite_tac(fn(x1745 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1746 = @equal.land_conv(x1745)
    fn(x1747 : @kernel.Term) -> @kernel.Thm raise {
      s1746(x1747)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t1744 = @simp.asm_simp_tac(@list.List([@realax.real_abs(), @analysis.real_lt_imp_le(), @real.real_le_inv_eq()]))
  let t1742 = @tactics.undisch_tac(@term_syntax.parse_term("(k : Num) + 1 <= (r : Num)"))
  let t1741 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(9) * abs((x : Real)) < (a : Real) → real_of_num(6) * abs(x) < a"))]))
  let t1740 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1739 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_abs_num()]))
  let t1738 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((k : Num))"))
  let t1737 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t1736 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @analysis.real_pos(), @real.real_abs_pos()]))
  let t1735 = @tactics.match_mp_tac(@real.real_lt_mul2())
  let t1734 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (r : Real) * r - real_of_num(36) * ((x : Real) * x)) == (real_of_num(6) * x * (real_of_num(6) * x) < r * r)"))]))
  let t1733 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t1732 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow2_abs())]))
  let t1743 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2())])), t1732), t1733), t1734), t1735), t1736), t1737), t1738), t1739), t1740), t1741), t1742), @int.arith_tac), @tactics.all_tac])
  let t1731 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((r : Num)) * real_of_num(r) - real_of_num(36) * ((x : Real) * x)"), fn(x1728 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1729 = @tactics.assume_tac(x1728)
    fn(x1730 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1729(x1730)
    }
  })
  let t1727 = @simp.rewrite_tac(@list.List([]))
  let t1726 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t1725 = @tactics.match_mp_tac(@analysis.sum_le())
  let t1724 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t1775 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul())])), fn(x1723 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1720 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl_1, w_1) = x1720
      let t1722 = @equal.lhand(w_1)
      @tactics.mp_tac(@drule.part_match(@equal.lhand, @analysis.sum_abs_le())(t1722))
    })(x1723)(x1723)
  }), t1724), t1725), t1726), @tactics.strip_tac), t1727), t1731), t1743), t1744), t1748), t1749), t1750), t1752), t1753), t1757), t1759), t1760), t1761), t1762), t1763), t1764), t1765), t1766), t1767), t1768), t1769), t1770), t1771), t1772), t1773), t1774), @int.arith_tac), @tactics.all_tac])
  let t1719 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * sum(((k : Num) + 1, EXP(2, (n : Num)) - 1 - k), (m : Num) => inv(real_of_num(m) * real_of_num(m)))"))
  let t1718 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1717 = @simp.rewrite_tac(@list.List([@analysis.real_le_square(), @realarith.real_pow_2()]))
  let t1716 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1715 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t1714 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1713 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(144) * ((x : Real) * (y : Real)) == real_of_num(72) * (x * (real_of_num(2) * y))"))]))
  let t1712 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t1711 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @calc_int.real_abs_num(), @real.real_abs_pow(), @real.real_pow2_abs()]))
  let t1710 = @simp.rewrite_tac(@list.List([@realax.real_div(), @analysis.sum_cmul()]))
  let t1829 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1710), t1711), t1712), t1713), t1714), t1715), t1716), t1717), t1718), t1719), @tactics.conj_tac), t1775), t1776), t1777), t1778), t1783), t1787), t1789), t1791), @tactics.gen_tac), t1803), t1804), t1805), t1806), t1807), @tactics.conj_tac), t1812), t1815), t1825), t1826), t1827), t1828), @tactics.all_tac])
  let t1709 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, ∀ n : Num, real_of_num(9) * abs((x : Real)) < real_of_num(k) → abs(sum((k + 1, EXP(2, n) - 1 - k), (m : Num) => real_of_num(72) * pow(x, 2) / (pow(real_of_num(m), 2) - real_of_num(36) * pow(x, 2)))) <= real_of_num(144) * (pow(x, 2) / real_of_num(k))"), fn(x1706 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1707 = @tactics.assume_tac(x1706)
    fn(x1708 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1707(x1708)
    }
  })
  let t1889 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.x_choose_tac(@term_syntax.parse_term("(Bd : Real)"), cot_x_bound_lemma()), t1709), t1829), t1830), @tactics.disch_tac), t1832), t1839), t1840), t1842), @tactics.strip_tac), t1843), t1844), @tactics.conj_tac), t1849), t1850), t1851), @tactics.conj_tac), t1871), t1872), t1873), t1874), t1875), @tactics.conj_tac), t1883), t1884), t1885), t1886), t1887), t1888), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1705 = @tactics.subgoal_then(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ k : Num, N <= k && pi * abs((x : Real)) <= pow(real_of_num(2), n + 1) → abs((B : (Num, Num) -> Real)(n, k)) < e)"), fn(x1702 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1703 = @tactics.assume_tac(x1702)
    fn(x1704 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1703(x1704)
    }
  })
  let t1700 = @simp.rewrite_tac(@list.List([@real.real_mul_ac(), @analysis.real_le_refl()]))
  let t1699 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1697 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * ((d : Real) * (e : Real)))) == b * (c * (d * (a * e)))")
  let t1698 = @simp.gen_rewrite_tac(fn(x1694 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1695 = @equal.rand_conv(x1694)
    fn(x1696 : @kernel.Term) -> @kernel.Thm raise {
      s1695(x1696)
    }
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t1697)]))
  let t1693 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1692 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1691 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc()), @real.real_pow_add(), @real.real_abs_mul(), @real.real_inv_mul()]))
  let t1689 = @simp.asm_rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t1688 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((k : Num))"))
  let t1687 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t1686 = @simp.asm_rewrite_tac(@list.List([]))
  let t1690 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(knopp_term_bound()), t1686), t1687), t1688), t1689), @tactics.all_tac])
  let t1685 = @tactics.exists_tac(@term_syntax.parse_term("abs(cot(pi * ((x : Real) / pow(real_of_num(2), (n : Num) + 1))) / pow(real_of_num(2), n)) * (real_of_num(36) * pow(x, 2) / (pow(real_of_num((r : Num)), 2) - real_of_num(36) * pow(x, 2)))"))
  let t1684 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1683 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < abs(x)")), @real.real_lt_inv_eq(), real_pow2_clauses()]))
  let t1682 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1681 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul())]))
  let t1680 = @tactics.exists_tac(@term_syntax.parse_term("abs(inv(pow(real_of_num(2), (n : Num) + 1)))"))
  let t1679 = @tactics.match_mp_tac(@real.real_le_rcancel_imp())
  let t1678 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1677 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1676 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t1675 = @simp.once_rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t1674 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((k : Num) + 1 <= (r : Num) && r < (p : Num) - 1 - k + (k + 1)) == (k < r && r < p)"))]))
  let t1673 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t1672 = @tactics.match_mp_tac(@analysis.sum_le())
  let t1671 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t1666 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul())]))
  let t1665 = @analysis.expand_tac("B")
  let t1701 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1665), t1666), fn(x1670 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1667 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl, w) = x1667
      let t1669 = @equal.lhand(w)
      @tactics.mp_tac(@drule.part_match(@equal.lhand, @analysis.sum_abs_le())(t1669))
    })(x1670)(x1670)
  }), t1671), t1672), t1673), t1674), @tactics.strip_tac), t1675), t1676), t1677), t1678), t1679), t1680), t1681), t1682), t1683), t1684), t1685), @tactics.conj_tac), t1690), t1691), t1692), t1693), t1698), t1699), t1700), @tactics.all_tac])
  let t1664 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, ∀ n : Num, real_of_num(6) * abs((x : Real)) < real_of_num(k) → abs((B : (Num, Num) -> Real)(n, k)) <= abs(pi * (x / pow(real_of_num(2), n + 1)) * cot(pi * (x / pow(real_of_num(2), n + 1)))) * sum((k + 1, EXP(2, n) - 1 - k), (m : Num) => real_of_num(72) * pow(x, 2) / (pow(real_of_num(m), 2) - real_of_num(36) * pow(x, 2)))"), fn(x1661 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1662 = @tactics.assume_tac(x1661)
    fn(x1663 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1662(x1663)
    }
  })
  let t1659 = @simp.asm_simp_tac(@list.List([cot_limit_lemma1()]))
  let t1658 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1657 = @simp.rewrite_tac(@list.List([@analysis.seq_const()]))
  let t1656 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t1655 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(p : Real) * ((x : Real) * (d : Real)) * (cc : Real) == x * (p * d * cc)"))]))
  let t1654 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1653 = @tactics.match_mp_tac(@analysis.seq_add())
  let t1652 = @simp.rewrite_tac(@list.List([@realax.real_add_ldistrib()]))
  let t1651 = @simp.asm_rewrite_tac(@list.List([]))
  let t1649 = @equal.gsym(@realax.real_div())
  let t1650 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2()), t1649]))
  let t1648 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * ((x : Real) * x) * (d : Real) == x * (real_of_num(2) * x * d)"))]))
  let t1647 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @realax.real_div()]))
  let t1646 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t1645 = @tactics.match_mp_tac(@analysis.seq_sum())
  let t1644 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul())]))
  let t1642 = @simp.asm_simp_tac(@list.List([@realarith.real_entire(), @transc.pi_pos(), @analysis.real_lt_imp_nz()]))
  let t1641 = @tactics.match_mp_tac(cot_limit_lemma())
  let t1640 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1643 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()])), t1640), t1641), t1642), @tactics.all_tac])
  let t1639 = @tactics.match_mp_tac(@analysis.seq_add())
  let t1638 = @simp.rewrite_tac(@list.List([]))
  let t1637 = @analysis.expand_tac("A")
  let t1660 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t1637), t1638), t1639), @tactics.conj_tac), t1643), t1644), t1645), t1646), @tactics.strip_tac), t1647), t1648), t1650), t1651), t1652), t1653), t1654), t1655), @tactics.conj_tac), t1656), t1657), t1658), t1659), @tactics.all_tac])
  let t1636 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, tends_num_real((n : Num) => (A : (Num, Num) -> Real)(n, k), real_of_num(1) + sum((1, k), (n : Num) => real_of_num(2) * pow((x : Real), 2) / (pow(x, 2) - pow(real_of_num(n), 2))))"), fn(x1633 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1634 = @tactics.assume_tac(x1633)
    fn(x1635 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1634(x1635)
    }
  })
  let t1631 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_mul_rid()]))
  let t1630 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(p : Real) * (m : Real) * (p' : Real) + p * m * (m' : Real) == m * (p * p') + p * (m * m')"))]))
  let t1629 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * a - (b : Real) * b == (a + b) * (a - b)"))]))
  let t1628 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @realax.real_add_ldistrib()]))
  let t1627 = @simp.asm_simp_tac(@list.List([@real.real_div_lmul()]))
  let t1626 = @tactics.exists_tac(@term_syntax.parse_term("pow((x : Real), 2) - pow(real_of_num((n : Num)), 2)"))
  let t1625 = @tactics.match_mp_tac(@real.real_eq_lcancel_imp())
  let t1632 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t1625), t1626), t1627), t1628), t1629), t1630), t1631), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1624 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num(2) * (x : Real) / (pow(x, 2) - pow(real_of_num(n), 2)) == inv(x + real_of_num(n)) + inv(x - real_of_num(n))"), fn(x1621 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1622 = @tactics.assume_tac(x1621)
    fn(x1623 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1622(x1623)
    }
  })
  let t1619 = @simp.asm_rewrite_tac(@list.List([@realarith.real_entire(), @class.de_morgan_thm()]))
  let t1618 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * a - (b : Real) * b == (a + b) * (a - b)"))]))
  let t1620 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))), t1618), t1619), @tactics.all_tac])
  let t1617 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, !(pow((x : Real), 2) - pow(real_of_num(n), 2) == real_of_num(0))"), fn(x1614 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1615 = @tactics.assume_tac(x1614)
    fn(x1616 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1615(x1616)
    }
  })
  let t1612 = @list.List([@calc_rat.real_arith_tac, @simp.asm_simp_tac(@list.List([@int.integer(), real_integer_closures()]))])
  let t1611 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == x + real_of_num((n : Num)) - real_of_num(n)"), fn(x1608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1609 = @tactics.subst1_tac(x1608)
    fn(x1610 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1609(x1610)
    }
  })
  let t1607 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t1606 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t1613 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t1606), t1607), @tactics.disch_tac), t1611), t1612), @tactics.all_tac])
  let t1605 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, !((x : Real) + real_of_num(n) == real_of_num(0))"), fn(x1602 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1603 = @tactics.assume_tac(x1602)
    fn(x1604 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1603(x1604)
    }
  })
  let t1600 = @list.List([@calc_rat.real_arith_tac, @simp.asm_simp_tac(@list.List([@int.integer(), real_integer_closures()]))])
  let t1599 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == x - real_of_num((n : Num)) + real_of_num(n)"), fn(x1596 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1597 = @tactics.subst1_tac(x1596)
    fn(x1598 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1597(x1598)
    }
  })
  let t1595 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t1594 = @tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))"))
  let t1601 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t1594), t1595), @tactics.disch_tac), t1599), t1600), @tactics.all_tac])
  let t1593 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, !((x : Real) - real_of_num(n) == real_of_num(0))"), fn(x1590 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1591 = @tactics.assume_tac(x1590)
    fn(x1592 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1591(x1592)
    }
  })
  let t1589 = @simp.abbrev_tac(@term_syntax.parse_term("(B : (Num, Num) -> Real) == ((n : Num) => (k : Num) => pi * ((x : Real) / pow(real_of_num(2), n + 1)) * sum((k + 1, EXP(2, n) - 1 - k), (m : Num) => cot(pi * ((x + real_of_num(m)) / pow(real_of_num(2), n + 1))) + cot(pi * ((x - real_of_num(m)) / pow(real_of_num(2), n + 1)))))"))
  let t1588 = @simp.abbrev_tac(@term_syntax.parse_term("(A : (Num, Num) -> Real) == ((n : Num) => (k : Num) => pi * ((x : Real) / pow(real_of_num(2), n)) * cot(pi * (x / pow(real_of_num(2), n))) + pi * (x / pow(real_of_num(2), n + 1)) * sum((1, k), (m : Num) => cot(pi * ((x + real_of_num(m)) / pow(real_of_num(2), n + 1))) + cot(pi * ((x - real_of_num(m)) / pow(real_of_num(2), n + 1)))))"))
  let t1586 = @simp.simp_tac(@list.List([@int.integer(), @calc_int.real_abs_num(), @realax.real_of_num_eq(), @equal.gsym(@theorems.exists_refl())]))
  let t1585 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(b : Bool) → !(a : Bool)) == (a → b)"))]))
  let t1587 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))")), t1585), t1586), @tactics.all_tac])
  let t1584 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) == real_of_num(0))"), fn(x1581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1582 = @tactics.assume_tac(x1581)
    fn(x1583 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1582(x1583)
    }
  })
  let t2061 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1584), t1587), t1588), t1589), t1593), t1601), t1605), t1613), t1617), t1620), t1624), t1632), t1636), t1660), t1664), t1701), t1705), t1889), t1893), t1928), t1934), t1937), @tactics.disch_tac), t1938), t1939), @tactics.disch_tac), t1940), t1947), t1948), t1949), t1950), t1951), t1952), @tactics.disch_tac), t1953), t1960), t1961), t1968), t1969), t1970), t1974), t1978), t2013), t2014), t2015), t2016), @tactics.conj_tac), t2017), t2018), t2026), t2027), t2029), t2030), @tactics.conj_tac), t2033), t2037), t2057), t2058), t2059), t2060)
  cot_partial_fractions_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) → sums((n : Num) => real_of_num(2) * pow(x, 2) / (pow(x, 2) - pow(real_of_num(n), 2)), pi * x * cot(pi * x) + real_of_num(1))"), t2061))
}

///|
let cot_partial_fractions_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_PARTIAL_FRACTIONS")

///|
/// `COT_PARTIAL_FRACTIONS`
pub fn cot_partial_fractions() -> @kernel.Thm {
  cot_partial_fractions_c.get()
}

///|
/// COT_PARTIAL_FRACTIONS_SUBTERM
fn step_42() -> Unit raise {
  let t2094 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_div_lmul(), @real.real_pow_lt(), @analysis.real_lt_imp_nz()]))
  let t2093 = @simp.rewrite_tac(@list.List([@analysis.real_neg_sub(), @analysis.real_sub_ldistrib(), @analysis.real_mul_rid()]))
  let t2091 = @equal.gsym(@real.real_inv_neg())
  let t2092 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_mul_rneg()), t2091]))
  let t2089 = @equal.gsym(@realax.real_mul_assoc())
  let t2090 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@real.real_inv_mul()), t2089, @calc_int.real_mul_lneg()]))
  let t2087 = @simp.rewrite_tac(@list.List([@arith.add1()]))
  let t2086 = @equal.gsym(@bool.conjunct2(@realax.real_pow()))
  let t2088 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc()), t2086])), t2087), @tactics.all_tac])
  let t2085 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t2084 = @simp.rewrite_tac(@list.List([]))
  let t2081 = @drule.match_mp(@analysis.ser_cmul())
  let t2078 = @term_syntax.parse_term("-real_of_num(2) * (pow((x : Real), 2) / pow(real_of_num((n : Num)), 2))")
  let t2083 = @tactics.disch_then(fn(x2082 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2080 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2075 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s2076 = @tactics.mp_tac(x2075)
        fn(x2077 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2076(x2077)
        }
      })(((x2079 : @kernel.Thm) => @bool.spec(t2078, x2079))(x2080))
    })(t2081(x2082))
  })
  let t2073 = @simp.asm_simp_tac(@list.List([@real.real_pow_lt2(), @real.real_abs_pos(), @calc_num.arith_eq()]))
  let t2072 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq(), @real.real_pow_lt(), @realax.real_mul_lid()]))
  let t2071 = @simp.rewrite_tac(@list.List([@real.real_abs_div(), @real.real_abs_pow(), @calc_int.real_abs_num()]))
  let t2074 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.gp()), t2071), t2072), t2073), @tactics.all_tac])
  let t2070 = @tactics.subgoal_then(@term_syntax.parse_term("sums((k : Num) => pow(pow((x : Real), 2) / pow(real_of_num((n : Num)), 2), k), inv(real_of_num(1) - pow(x, 2) / pow(real_of_num(n), 2)))"), fn(x2067 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2068 = @tactics.mp_tac(x2067)
    fn(x2069 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2068(x2069)
    }
  })
  let t2066 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < real_of_num((n : Num))")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2065 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num))"), fn(x2062 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2063 = @tactics.assume_tac(x2062)
    fn(x2064 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2063(x2064)
    }
  })
  let t2095 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2065), t2066), t2070), t2074), t2083), t2084), t2085), @tactics.binop_tac), t2088), t2090), t2092), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t2093), t2094)
  cot_partial_fractions_subterm_c.set(@tactics.prove(@term_syntax.parse_term("abs((x : Real)) < real_of_num((n : Num)) → sums((k : Num) => -real_of_num(2) * pow(pow(x, 2) / pow(real_of_num(n), 2), k + 1), real_of_num(2) * pow(x, 2) / (pow(x, 2) - pow(real_of_num(n), 2)))"), t2095))
}

///|
let cot_partial_fractions_subterm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_PARTIAL_FRACTIONS_SUBTERM")

///|
/// `COT_PARTIAL_FRACTIONS_SUBTERM`
pub fn cot_partial_fractions_subterm() -> @kernel.Thm {
  cot_partial_fractions_subterm_c.get()
}

///|
/// SEQ_LE_CONST
fn step_43() -> Unit raise {
  let t2103 = @meson.asm_meson_tac(@list.List([]))
  let t2102 = @simp.asm_rewrite_tac(@list.List([@analysis.seq_const()]))
  let t2100 = @term_syntax.parse_term("(n : Num) => (a : Real)")
  let t2101 = @tactics.map_every(fn(x2097 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2098 = @tactics.exists_tac(x2097)
    fn(x2099 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2098(x2099)
    }
  }, @list.List([@term_syntax.parse_term("(x : (Num) -> Real)"), t2100]))
  let t2096 = @tactics.match_mp_tac(@analysis.seq_le())
  let t2104 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2096), t2101), t2102), t2103)
  seq_le_const_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : (Num) -> Real, ∀ l : Real, ∀ N : Num, (∀ n : Num, n >= N → x(n) <= a) && tends_num_real(x, l) → l <= a"), t2104))
}

///|
let seq_le_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEQ_LE_CONST")

///|
/// `SEQ_LE_CONST`
pub fn seq_le_const() -> @kernel.Thm {
  seq_le_const_c.get()
}

///|
/// SEQ_GE_CONST
fn step_44() -> Unit raise {
  let t2112 = @meson.asm_meson_tac(@list.List([]))
  let t2111 = @simp.asm_rewrite_tac(@list.List([@analysis.seq_const()]))
  let t2109 = @term_syntax.parse_term("(x : (Num) -> Real)")
  let t2110 = @tactics.map_every(fn(x2106 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2107 = @tactics.exists_tac(x2106)
    fn(x2108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2107(x2108)
    }
  }, @list.List([@term_syntax.parse_term("(n : Num) => (a : Real)"), t2109]))
  let t2105 = @tactics.match_mp_tac(@analysis.seq_le())
  let t2113 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2105), t2110), t2111), t2112)
  seq_ge_const_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : (Num) -> Real, ∀ l : Real, ∀ N : Num, (∀ n : Num, n >= N → a <= x(n)) && tends_num_real(x, l) → a <= l"), t2113))
}

///|
let seq_ge_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEQ_GE_CONST")

///|
/// `SEQ_GE_CONST`
pub fn seq_ge_const() -> @kernel.Thm {
  seq_ge_const_c.get()
}

///|
/// SUM_SWAP_0
fn step_45() -> Unit raise {
  let t2114 = @tactics.then_tac(@nums.induct_tac, @simp.asm_simp_tac(@list.List([@analysis.sum(), @analysis.sum_const(), @analysis.real_mul_rzero(), @analysis.sum_add()])))
  sum_swap_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, sum((0, m), (i : Num) => sum((0, n), (j : Num) => (a : (Num, Num) -> Real)(i, j))) == sum((0, n), (j : Num) => sum((0, m), (i : Num) => a(i, j)))"), t2114))
}

///|
let sum_swap_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUM_SWAP_0")

///|
/// `SUM_SWAP_0`
pub fn sum_swap_0() -> @kernel.Thm {
  sum_swap_0_c.get()
}

///|
/// SUM_SWAP
fn step_46() -> Unit raise {
  let t2180 = @simp.rewrite_tac(@list.List([@analysis.sum_reindex(), sum_swap_0()]))
  let t2179 = @simp.gen_rewrite_tac(fn(x2178 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2174 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2170 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x2166 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          (fn(x2160 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s2161 = @equal.rand_conv(x2160)
            fn(x2162 : @kernel.Term) -> @kernel.Thm raise {
              s2161(x2162)
            }
          })((fn(x2163 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s2164 = @equal.rand_conv(x2163)
            fn(x2165 : @kernel.Term) -> @kernel.Thm raise {
              s2164(x2165)
            }
          })(x2166))
        })((fn(x2167 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2168 = @equal.binder_conv(x2167)
          fn(x2169 : @kernel.Term) -> @kernel.Thm raise {
            s2168(x2169)
          }
        })(x2170))
      })((fn(x2171 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2172 = @equal.land_conv(x2171)
        fn(x2173 : @kernel.Term) -> @kernel.Thm raise {
          s2172(x2173)
        }
      })(x2174))
    })((fn(x2175 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2176 = @equal.land_conv(x2175)
      fn(x2177 : @kernel.Term) -> @kernel.Thm raise {
        s2176(x2177)
      }
    })(x2178))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) == 0 + m"))]))
  let t2159 = @simp.gen_rewrite_tac(fn(x2158 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2154 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2150 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x2146 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          (fn(x2140 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s2141 = @equal.land_conv(x2140)
            fn(x2142 : @kernel.Term) -> @kernel.Thm raise {
              s2141(x2142)
            }
          })((fn(x2143 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s2144 = @equal.rand_conv(x2143)
            fn(x2145 : @kernel.Term) -> @kernel.Thm raise {
              s2144(x2145)
            }
          })(x2146))
        })((fn(x2147 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2148 = @equal.binder_conv(x2147)
          fn(x2149 : @kernel.Term) -> @kernel.Thm raise {
            s2148(x2149)
          }
        })(x2150))
      })((fn(x2151 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2152 = @equal.land_conv(x2151)
        fn(x2153 : @kernel.Term) -> @kernel.Thm raise {
          s2152(x2153)
        }
      })(x2154))
    })((fn(x2155 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2156 = @equal.land_conv(x2155)
      fn(x2157 : @kernel.Term) -> @kernel.Thm raise {
        s2156(x2157)
      }
    })(x2158))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) == 0 + m"))]))
  let t2139 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2138 = @simp.gen_rewrite_tac(fn(x2137 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2133 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2127 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2128 = @equal.rand_conv(x2127)
        fn(x2129 : @kernel.Term) -> @kernel.Thm raise {
          s2128(x2129)
        }
      })((fn(x2130 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2131 = @equal.land_conv(x2130)
        fn(x2132 : @kernel.Term) -> @kernel.Thm raise {
          s2131(x2132)
        }
      })(x2133))
    })((fn(x2134 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2135 = @equal.land_conv(x2134)
      fn(x2136 : @kernel.Term) -> @kernel.Thm raise {
        s2135(x2136)
      }
    })(x2137))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) == 0 + m"))]))
  let t2126 = @simp.gen_rewrite_tac(fn(x2125 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2121 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2115 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2116 = @equal.land_conv(x2115)
        fn(x2117 : @kernel.Term) -> @kernel.Thm raise {
          s2116(x2117)
        }
      })((fn(x2118 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2119 = @equal.land_conv(x2118)
        fn(x2120 : @kernel.Term) -> @kernel.Thm raise {
          s2119(x2120)
        }
      })(x2121))
    })((fn(x2122 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2123 = @equal.land_conv(x2122)
      fn(x2124 : @kernel.Term) -> @kernel.Thm raise {
        s2123(x2124)
      }
    })(x2125))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) == 0 + m"))]))
  let t2181 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2126), t2138), t2139), t2159), t2179), t2180)
  sum_swap_c.set(@tactics.prove(@term_syntax.parse_term("∀ m1 : Num, ∀ m2 : Num, ∀ n1 : Num, ∀ n2 : Num, sum((m1, m2), (i : Num) => sum((n1, n2), (j : Num) => (a : (Num, Num) -> Real)(i, j))) == sum((n1, n2), (j : Num) => sum((m1, m2), (i : Num) => a(i, j)))"), t2181))
}

///|
let sum_swap_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUM_SWAP")

///|
/// `SUM_SWAP`
pub fn sum_swap() -> @kernel.Thm {
  sum_swap_c.get()
}

///|
/// SER_SWAPDOUBLE_POS
fn step_47() -> Unit raise {
  let t2480 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t2479 = @simp.simp_tac(@list.List([@real.real_lt_ldiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2478 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) < (e : Real) → (l : Real) - d <= (x : Real) && x <= l → abs(x - l) < e")))
  let t2477 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) → (a → b) → a → c")))
  let t2476 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t2475 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t2474 = @simp.rewrite_tac(@list.List([@arith.ge()]))
  let t2473 = @simp.asm_simp_tac(@list.List([@real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2469 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t2472 = @tactics.disch_then(fn(x2471 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2467 = @tactics.mp_tac(x2466)
      fn(x2468 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2467(x2468)
      }
    })(((x2470 : @kernel.Thm) => @bool.spec(t2469, x2470))(x2471))
  })
  let t2465 = @tactics.undisch_tac(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, N <= n → (l : Real) - e <= sum((0, n), (s : (Num) -> Real)) && sum((0, n), s) <= l)"))
  let t2464 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2463 = @simp.rewrite_tac(@list.List([@analysis.sums(), @analysis.seq()]))
  let t2461 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@analysis.sums())]))
  let t2460 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t2459 = @tactics.match_mp_tac(@analysis.seq_sum())
  let t2457 = @simp.asm_rewrite_tac(@list.List([]))
  let t2456 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t2455 = @simp.asm_rewrite_tac(@list.List([]))
  let t2454 = @tactics.match_mp_tac(@analysis.sum_le())
  let t2453 = @simp.asm_rewrite_tac(@list.List([]))
  let t2452 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (m : Num)), (z : (Num) -> Real))"))
  let t2451 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2450 = @simp.once_rewrite_tac(@list.List([sum_swap_0()]))
  let t2449 = @tactics.disch_then(fn(x2448 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2458 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t2449), t2450), t2451), t2452), t2453), t2454), t2455), t2456), t2457), @tactics.all_tac])
  let t2447 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t2446 = @simp.rewrite_tac(@list.List([]))
  let t2445 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) => sum((0, (n : Num)), (j : Num) => sum((0, m), (i : Num) => (a : (Num, Num) -> Real)(i, j)))"))
  let t2444 = @tactics.match_mp_tac(seq_le_const())
  let t2442 = @simp.asm_simp_tac(@list.List([@analysis.sum_pos(), @real.real_le_addl()]))
  let t2441 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.once_rewrite_rule(@list.List([@real.real_eq_sub_ladd()]))(@analysis.sum_diff()))]))
  let t2440 = @simp.simp_tac(@list.List([@arith.ge(), @theorems.left_imp_exists_thm(), @arith.le_exists()]))
  let t2439 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@analysis.sums())]))
  let t2438 = @tactics.exists_tac(@term_syntax.parse_term("(M : Num)"))
  let t2437 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) => sum((0, m), (m : Num) => (a : (Num, Num) -> Real)(m, (r : Num)))"))
  let t2436 = @tactics.match_mp_tac(seq_ge_const())
  let t2435 = @simp.rewrite_tac(@list.List([]))
  let t2434 = @tactics.disch_then(fn(x2433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2432 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2431 = @tactics.match_mp_tac(@analysis.sum_le())
  let t2430 = @simp.asm_simp_tac(@list.List([@arith.le_refl()]))
  let t2429 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (n : Num)), (j : Num) => sum((0, (M : Num)), (i : Num) => (a : (Num, Num) -> Real)(i, j)))"))
  let t2443 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ s0 : Real, (l : Real) - (e : Real) <= s0 && s0 <= (s : Real) → l - e <= s"))), t2429), t2430), t2431), t2432), t2434), t2435), t2436), t2437), t2438), t2439), t2440), t2441), t2442), @tactics.all_tac])
  let t2428 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2427 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t2426 = @simp.once_rewrite_tac(@list.List([sum_swap_0()]))
  let t2425 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x2422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2423 = @tactics.mp_tac(x2422)
    fn(x2424 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2423(x2424)
    }
  }))
  let t2421 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(M : Num)"))(fn(x2418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2419 = @tactics.mp_tac(x2418)
    fn(x2420 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2419(x2420)
    }
  }))
  let t2417 = @simp.asm_rewrite_tac(@list.List([]))
  let t2413 = @term_syntax.parse_term("(e : Real)")
  let t2416 = @tactics.first_x_assum(fn(x2415 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2410 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2411 = @tactics.mp_tac(x2410)
      fn(x2412 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2411(x2412)
      }
    })(((x2414 : @kernel.Thm) => @bool.spec(t2413, x2414))(x2415))
  })
  let t2462 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)")), @tactics.disch_tac), t2416), t2417), t2421), t2425), t2426), @tactics.disch_tac), t2427), t2428), @tactics.disch_tac), @tactics.conj_tac), t2443), t2444), t2445), t2446), t2447), @tactics.conj_tac), t2458), t2459), t2460), t2461), @tactics.all_tac])
  let t2409 = @tactics.subgoal_then(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, N <= n → (l : Real) - e <= sum((0, n), (s : (Num) -> Real)) && sum((0, n), s) <= l)"), fn(x2406 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2407 = @tactics.assume_tac(x2406)
    fn(x2408 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2407(x2408)
    }
  })
  let t2405 = @simp.asm_rewrite_tac(@list.List([]))
  let t2404 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (Num) -> Real)"))
  let t2403 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t2402 = @simp.rewrite_tac(@list.List([@class.skolem_thm()]))
  let t2398 = @simp.asm_simp_tac(@list.List([@analysis.sum_pos(), @real.real_le_addl()]))
  let t2397 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.once_rewrite_rule(@list.List([@real.real_eq_sub_ladd()]))(@analysis.sum_diff()))]))
  let t2396 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2395 = @simp.simp_tac(@list.List([@arith.le_exists(), @theorems.left_imp_exists_thm()]))
  let t2399 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.mono()])), @tactics.disj1_tac), t2395), t2396), t2397), t2398)
  let t2394 = @simp.asm_simp_tac(@list.List([@analysis.sum_pos()]))
  let t2392 = @term_syntax.parse_term("(l : Real)")
  let t2393 = @tactics.map_every(fn(x2389 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2390 = @tactics.exists_tac(x2389)
    fn(x2391 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2390(x2391)
    }
  }, @list.List([@term_syntax.parse_term("real_of_num(0)"), t2392]))
  let t2400 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.seq_bounded_2()), t2393), t2394), t2399])
  let t2388 = @tactics.match_mp_tac(@analysis.seq_bconv())
  let t2401 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@analysis.sums(), @equal.gsym(@analysis.convergent())]))), t2388), @tactics.conj_tac), t2400), @tactics.all_tac])
  let t2387 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∃ s : Real, sums((m : Num) => (a : (Num, Num) -> Real)(m, n), s)"), fn(x2384 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2385 = @tactics.mp_tac(x2384)
    fn(x2386 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2385(x2386)
    }
  })
  let t2382 = @simp.asm_simp_tac(@list.List([@analysis.sum_pos(), @real.real_le_addl()]))
  let t2381 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.once_rewrite_rule(@list.List([@real.real_eq_sub_ladd()]))(@analysis.sum_diff()))]))
  let t2380 = @simp.rewrite_tac(@list.List([@analysis.sum_reindex()]))
  let t2379 = @tactics.subst1_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) == 0 + n")))
  let t2378 = @list.List([@simp.rewrite_tac(@list.List([@analysis.sum_1(), @analysis.real_le_refl()])), @tactics.all_tac])
  let t2377 = @tactics.exists_tac(@term_syntax.parse_term("sum(((n : Num), 1), (j : Num) => (a : (Num, Num) -> Real)((r : Num), j))"))
  let t2376 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2375 = @simp.asm_simp_tac(@list.List([@analysis.sum_pos()]))
  let t2374 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (y : Real) && real_of_num(0) <= (z : Real) → x <= y + z")))
  let t2373 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.once_rewrite_rule(@list.List([@real.real_eq_sub_ladd()]))(@analysis.sum_diff()))]))
  let t2372 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add_assoc())]))
  let t2371 = @simp.rewrite_tac(@list.List([]))
  let t2370 = @tactics.disch_then(fn(x2369 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2368 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2367 = @tactics.match_mp_tac(@analysis.sum_le())
  let t2366 = @simp.asm_simp_tac(@list.List([@analysis.sum_pos()]))
  let t2365 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (y : Real) && real_of_num(0) <= (z : Real) → x <= z + y")))
  let t2364 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.once_rewrite_rule(@list.List([@real.real_eq_sub_ladd()]))(@analysis.sum_diff()))]))
  let t2363 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t2362 = @simp.asm_simp_tac(@list.List([@arith.le_add()]))
  let t2361 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (M : Num) + (m : Num)), (i : Num) => sum((0, (N : Num) + ((n : Num) + 1)), (j : Num) => (a : (Num, Num) -> Real)(i, j)))"))
  let t2360 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2359 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x2356 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2357 = @tactics.assume_tac(x2356)
    fn(x2358 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2357(x2358)
    }
  }))
  let t2355 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(M : Num)"))(fn(x2352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2353 = @tactics.mp_tac(x2352)
    fn(x2354 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2353(x2354)
    }
  }))
  let t2351 = @simp.rewrite_tac(@list.List([@analysis.real_lt_01()]))
  let t2347 = @term_syntax.parse_term("real_of_num(1)")
  let t2350 = @tactics.first_x_assum(fn(x2349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2344 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2345 = @tactics.mp_tac(x2344)
      fn(x2346 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2345(x2346)
      }
    })(((x2348 : @kernel.Thm) => @bool.spec(t2347, x2348))(x2349))
  })
  let t2383 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2350), t2351), t2355), t2359), t2360), t2361), t2362), t2363), t2364), t2365), t2366), t2367), t2368), t2370), t2371), t2372), t2373), t2374), t2375), t2376), t2377), @tactics.conj_tac), t2378), t2379), t2380), t2381), t2382), @tactics.all_tac])
  let t2343 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, sum((0, m), (i : Num) => (a : (Num, Num) -> Real)(i, n)) <= (l : Real)"), fn(x2340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2341 = @tactics.assume_tac(x2340)
    fn(x2342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2341(x2342)
    }
  })
  let t2337 = @simp.rewrite_tac(@list.List([@analysis.sum_const(), @analysis.real_le_refl()]))
  let t2336 = @simp.asm_simp_tac(@list.List([@arith.add_clauses(), @analysis.real_lt_imp_le()]))
  let t2335 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t2338 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_le()), t2335), t2336), t2337])
  let t2334 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (M : Num)), (n : Num) => (e : Real) / (real_of_num(2) * real_of_num(M + 1)))"))
  let t2333 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2332 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t2326 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @realax.real_of_num_le(), @arith.le_add()]))
  let t2324 = @int.arith_rule(@term_syntax.parse_term("0 < (n : Num) + 1"))
  let t2325 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_le_ldiv_eq(), @real.real_of_num_lt(), t2324]))
  let t2323 = @simp.asm_simp_tac(@list.List([@analysis.real_le_mul(), @analysis.real_lt_imp_le(), @real.real_le_inv_eq(), @analysis.real_pos()]))
  let t2322 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t2321 = @simp.gen_rewrite_tac(fn(x2318 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2319 = @equal.rand_conv(x2318)
    fn(x2320 : @kernel.Term) -> @kernel.Thm raise {
      s2319(x2320)
    }
  }, @list.List([@equal.gsym(@analysis.real_mul_rid())]))
  let t2316 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * (d : Real))) == b * c * (a * d)")
  let t2317 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t2316)]))
  let t2327 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul()])), t2317), t2321), t2322), t2323), t2325), t2326)])
  let t2315 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((M : Num)) * ((e : Real) / (real_of_num(2) * real_of_num(M + 1)))"))
  let t2314 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2313 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_sub())]))
  let t2312 = @simp.asm_simp_tac(@list.List([@arith.le_refl()]))
  let t2311 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (M : Num)), (z : (Num) -> Real))"))
  let t2310 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ z : Real, abs((x : Real) - z) <= (e : Real) && abs(z - (y : Real)) < e → abs(x - y) < e + e")))
  let t2309 = @list.List([@tactics.all_tac, @simp.simp_tac(@list.List([@analysis.real_le_refl(), @equal.gsym(@real.real_mul_2()), @real.real_div_lmul(), @realax.real_of_num_eq(), @calc_num.arith_eq()]))])
  let t2308 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real) / real_of_num(2) + e / real_of_num(2)"))
  let t2307 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t2305 = @simp.asm_rewrite_tac(@list.List([]))
  let t2304 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t2303 = @tactics.match_mp_tac(@analysis.sum_le())
  let t2302 = @simp.asm_rewrite_tac(@list.List([]))
  let t2301 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (m : Num)), (z : (Num) -> Real))"))
  let t2306 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t2301), t2302), t2303), t2304), t2305), @tactics.all_tac])
  let t2299 = @simp.asm_simp_tac(@list.List([@analysis.sum_pos()]))
  let t2298 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_diff())]))
  let t2297 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_le())]))
  let t2296 = @simp.simp_tac(@list.List([@arith.le_exists(), @theorems.left_imp_exists_thm()]))
  let t2300 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(M : Num) <= (m : Num)")), t2296), t2297), t2298), t2299), @tactics.all_tac])
  let t2295 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (M : Num)), (i : Num) => sum((0, (n : Num)), (j : Num) => (a : (Num, Num) -> Real)(i, j)))"))
  let t2294 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ s0 : Real, s0 <= (s : Real) && s <= (l : Real) && abs(s0 - l) < (e : Real) → l - e <= s && s <= l")))
  let t2292 = @term_syntax.parse_term("(n : Num)")
  let t2293 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(m : Num)"), t2292]))
  let t2290 = @term_syntax.parse_term("(N : Num)")
  let t2291 = @tactics.map_every(fn(x2287 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2288 = @tactics.exists_tac(x2287)
    fn(x2289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2288(x2289)
    }
  }, @list.List([@term_syntax.parse_term("(M : Num)"), t2290]))
  let t2284 = @term_syntax.parse_term("(N : Num)")
  let t2286 = @tactics.disch_then((x2285 : @kernel.Thm) => @tactics.x_choose_tac(t2284, x2285))
  let t2283 = @simp.rewrite_tac(@list.List([@arith.ge()]))
  let t2281 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) >= (m : Num) + (n : Num) → a >= m && a >= n"))]))
  let t2280 = @simp.rewrite_tac(@list.List([@arith.lt()]))
  let t2279 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t2278 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t2277 = @tactics.exists_tac(@term_syntax.parse_term("(N0 : Num) + (N1 : Num)"))
  let t2274 = @term_syntax.parse_term("(N1 : Num)")
  let t2276 = @tactics.first_x_assum((x2275 : @kernel.Thm) => @tactics.x_choose_tac(t2274, x2275))
  let t2271 = @term_syntax.parse_term("(N0 : Num)")
  let t2273 = @tactics.disch_then((x2272 : @kernel.Thm) => @tactics.x_choose_tac(t2271, x2272))
  let t2270 = @simp.asm_rewrite_tac(@list.List([]))
  let t2266 = @term_syntax.parse_term("(d : Real)")
  let t2269 = @tactics.disch_then(fn(x2268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2264 = @tactics.mp_tac(x2263)
      fn(x2265 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2264(x2265)
      }
    })(((x2267 : @kernel.Thm) => @bool.spec(t2266, x2267))(x2268))
  })
  let t2262 = @simp.rewrite_tac(@list.List([@analysis.sums(), @analysis.seq()]))
  let t2258 = @term_syntax.parse_term("(n : Num)")
  let t2261 = @tactics.disch_then(fn(x2260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2256 = @tactics.mp_tac(x2255)
      fn(x2257 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2256(x2257)
      }
    })(((x2259 : @kernel.Thm) => @bool.spec(t2258, x2259))(x2260))
  })
  let t2254 = @tactics.undisch_tac(@term_syntax.parse_term("∀ m : Num, sums((a : (Num, Num) -> Real)(m), (z : (Num) -> Real)(m))"))
  let t2253 = @simp.rewrite_tac(@list.List([@bool.conjunct1(@arith.lt())]))
  let t2252 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))
  let t2251 = @simp.gen_rewrite_tac(fn(x2250 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2250
  }, @list.List([@theorems.swap_forall_thm()]))
  let t2248 = @term_syntax.parse_term("(n : Num)")
  let t2249 = @tactics.spec_tac(@term_syntax.parse_term("(M : Num)"), t2248)
  let t2246 = @term_syntax.parse_term("(d : Real)")
  let t2247 = @tactics.spec_tac(@term_syntax.parse_term("(e : Real) / (real_of_num(2) * real_of_num((M : Num) + 1))"), t2246)
  let t2245 = @list.List([@simp.asm_simp_tac(@list.List([@real.real_lt_div(), @real.real_of_num_lt(), @real.real_lt_mul(), @calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("0 < (n : Num) + 1"))])), @tactics.all_tac])
  let t2282 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (e : Real) / (real_of_num(2) * real_of_num((M : Num) + 1))"), fn(x2242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2243 = @tactics.mp_tac(x2242)
    fn(x2244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2243(x2244)
    }
  }), t2245), t2247), t2249), t2251), t2252), @tactics.gen_tac), @tactics.disch_tac), @nums.induct_tac), t2253), t2254), t2261), t2262), t2269), t2270), t2273), t2276), t2277), t2278), t2279), t2280), t2281), @tactics.all_tac])
  let t2241 = @tactics.subgoal_then(@term_syntax.parse_term("∃ N : Num, ∀ m : Num, ∀ n : Num, m < (M : Num) && n >= N → abs(sum((0, n), (a : (Num, Num) -> Real)(m)) - (z : (Num) -> Real)(m)) < (e : Real) / (real_of_num(2) * real_of_num(M + 1))"), fn(x2238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2239 = @tactics.mp_tac(x2238)
    fn(x2240 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2239(x2240)
    }
  })
  let t2235 = @term_syntax.parse_term("(M : Num)")
  let t2237 = @tactics.disch_then((x2236 : @kernel.Thm) => @tactics.x_choose_tac(t2235, x2236))
  let t2234 = @simp.asm_simp_tac(@list.List([@real.real_lt_div(), @arith.ge(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2230 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t2233 = @tactics.disch_then(fn(x2232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2228 = @tactics.mp_tac(x2227)
      fn(x2229 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2228(x2229)
      }
    })(((x2231 : @kernel.Thm) => @bool.spec(t2230, x2231))(x2232))
  })
  let t2226 = @simp.rewrite_tac(@list.List([@analysis.sums(), @analysis.seq()]))
  let t2225 = @tactics.undisch_tac(@term_syntax.parse_term("sums((z : (Num) -> Real), (l : Real))"))
  let t2339 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)")), @tactics.disch_tac), t2225), t2226), t2233), t2234), t2237), t2241), t2282), t2283), t2286), t2291), t2293), @tactics.strip_tac), t2294), t2295), @tactics.conj_tac), t2300), @tactics.conj_tac), t2306), t2307), t2308), @tactics.conj_tac), t2309), t2310), t2311), t2312), t2313), t2314), t2315), @tactics.conj_tac), t2327), fn(x2331 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x2328 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl, w) = x2328
      let t2330 = @equal.lhand(w)
      @tactics.mp_tac(@drule.part_match(@equal.lhand, @analysis.sum_abs_le())(t2330))
    })(x2331)(x2331)
  }), t2332), t2333), t2334), @tactics.conj_tac), t2338), @tactics.all_tac])
  let t2224 = @tactics.subgoal_then(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ M : Num, ∃ N : Num, ∀ m : Num, ∀ n : Num, M <= m && N <= n → (l : Real) - e <= sum((0, m), (i : Num) => sum((0, n), (j : Num) => (a : (Num, Num) -> Real)(i, j))) && sum((0, m), (i : Num) => sum((0, n), (j : Num) => a(i, j))) <= l)"), fn(x2221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2222 = @tactics.assume_tac(x2221)
    fn(x2223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2222(x2223)
    }
  })
  let t2219 = @simp.asm_simp_tac(@list.List([@analysis.sum_pos()]))
  let t2218 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (n : Num)), (z : (Num) -> Real))"))
  let t2220 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t2218), t2219), @tactics.all_tac])
  let t2217 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (l : Real)"), fn(x2214 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2215 = @tactics.assume_tac(x2214)
    fn(x2216 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2215(x2216)
    }
  })
  let t2212 = @simp.asm_simp_tac(@list.List([@equal.gsym(@analysis.sum_diff()), @analysis.sum_pos()]))
  let t2211 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_le())]))
  let t2210 = @simp.simp_tac(@list.List([@arith.ge(), @theorems.left_imp_exists_thm(), @arith.le_exists()]))
  let t2209 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t2208 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t2207 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@analysis.sums())]))
  let t2206 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => sum((0, n), (z : (Num) -> Real))"))
  let t2213 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(seq_ge_const())), t2206), t2207), t2208), t2209), t2210), t2211), t2212), @tactics.all_tac])
  let t2205 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, sum((0, n), (z : (Num) -> Real)) <= (l : Real)"), fn(x2202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2203 = @tactics.assume_tac(x2202)
    fn(x2204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2203(x2204)
    }
  })
  let t2200 = @simp.asm_simp_tac(@list.List([@analysis.sum_pos()]))
  let t2199 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (n : Num)), (a : (Num, Num) -> Real)((m : Num)))"))
  let t2201 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@analysis.real_le_trans())), t2199), t2200), @tactics.all_tac])
  let t2198 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, real_of_num(0) <= (z : (Num) -> Real)(m)"), fn(x2195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2196 = @tactics.assume_tac(x2195)
    fn(x2197 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2196(x2197)
    }
  })
  let t2193 = @simp.asm_simp_tac(@list.List([@equal.gsym(@analysis.sum_diff()), @analysis.sum_pos()]))
  let t2192 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_le())]))
  let t2191 = @simp.simp_tac(@list.List([@arith.ge(), @theorems.left_imp_exists_thm(), @arith.le_exists()]))
  let t2190 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t2189 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t2188 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@analysis.sums())]))
  let t2187 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => sum((0, n), (a : (Num, Num) -> Real)((m : Num)))"))
  let t2186 = @tactics.match_mp_tac(seq_ge_const())
  let t2194 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2186), t2187), t2188), t2189), t2190), t2191), t2192), t2193), @tactics.all_tac])
  let t2185 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, sum((0, n), (a : (Num, Num) -> Real)(m)) <= (z : (Num) -> Real)(m)"), fn(x2182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2183 = @tactics.assume_tac(x2182)
    fn(x2184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2183(x2184)
    }
  })
  let t2481 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2185), t2194), t2198), t2201), t2205), t2213), t2217), t2220), t2224), t2339), t2343), t2383), t2387), t2401), t2402), t2403), t2404), @tactics.disch_tac), t2405), t2409), t2462), t2463), t2464), @tactics.disch_tac), t2465), t2472), t2473), t2474), t2475), @tactics.gen_tac), t2476), @tactics.gen_tac), t2477), @tactics.disch_tac), t2478), t2479), t2480), @calc_rat.real_arith_tac)
  ser_swapdouble_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : (Num) -> Real, ∀ a : (Num, Num) -> Real, ∀ l : Real, (∀ m : Num, ∀ n : Num, real_of_num(0) <= a(m, n)) && (∀ m : Num, sums(a(m), z(m))) && sums(z, l) → (∃ s : (Num) -> Real, (∀ n : Num, sums((m : Num) => a(m, n), s(n))) && sums(s, l))"), t2481))
}

///|
let ser_swapdouble_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SER_SWAPDOUBLE_POS")

///|
/// `SER_SWAPDOUBLE_POS`
pub fn ser_swapdouble_pos() -> @kernel.Thm {
  ser_swapdouble_pos_c.get()
}

///|
/// COT_PARTIAL_FRACTIONS_FROM1
fn step_48() -> Unit raise {
  let t2527 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @realarith.real_entire(), @analysis.real_mul_rid()]))
  let t2525 = @term_syntax.parse_term("(a : Real) * ((b : Real) * b) * (c : Real) == a * (b * b * c)")
  let t2526 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t2525)]))
  let t2524 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t2523 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @analysis.real_mul_lzero(), @analysis.real_sub_rzero()]))
  let t2522 = @simp.rewrite_tac(@list.List([@analysis.sum_1()]))
  let t2521 = @simp.rewrite_tac(@list.List([]))
  let t2520 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t2517 = @drule.match_mp(@analysis.sum_uniq())
  let t2519 = @tactics.first_assum(fn(x2518 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2513 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s2514 = @tactics.subst1_tac(x2513)
        fn(x2515 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2514(x2515)
        }
      })(@equal.sym(x2516))
    })(t2517(x2518))
  })
  let t2510 = @drule.match_mp(@analysis.ser_offset())
  let t2507 = @term_syntax.parse_term("1")
  let t2512 = @tactics.disch_then(fn(x2511 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2509 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2504 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s2505 = @tactics.mp_tac(x2504)
        fn(x2506 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2505(x2506)
        }
      })(((x2508 : @kernel.Thm) => @bool.spec(t2507, x2508))(x2509))
    })(t2510(x2511))
  })
  let t2501 = @drule.match_mp(@analysis.sum_summable())
  let t2503 = @tactics.disch_then(fn(x2502 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2498 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2499 = @tactics.mp_tac(x2498)
      fn(x2500 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2499(x2500)
      }
    })(t2501(x2502))
  })
  let t2497 = @tactics.disch_then(fn(x2494 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2494
    let t2496 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.assume_tac(th), t2496)
  })
  let t2491 = @drule.match_mp(cot_partial_fractions())
  let t2493 = @tactics.first_assum(fn(x2492 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2488 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2489 = @tactics.mp_tac(x2488)
      fn(x2490 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2489(x2490)
      }
    })(t2491(x2492))
  })
  let t2486 = @simp.simp_tac(@list.List([@int.integer(), @calc_int.real_abs_num(), @realax.real_of_num_eq(), @equal.gsym(@theorems.exists_refl())]))
  let t2485 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(b : Bool) → !(a : Bool)) == (a → b)"))]))
  let t2487 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!integer((x : Real))")), t2485), t2486), @tactics.all_tac])
  let t2528 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) == real_of_num(0))"), fn(x2482 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2483 = @tactics.assume_tac(x2482)
    fn(x2484 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2483(x2484)
    }
  })), t2487), t2493), t2497), t2503), t2512), t2519), t2520), t2521), @tactics.ap_term_tac), t2522), t2523), t2524), t2526), t2527), @calc_rat.real_arith_tac)
  cot_partial_fractions_from1_c.set(@tactics.prove(@term_syntax.parse_term("!integer((x : Real)) → sums((n : Num) => real_of_num(2) * pow(x, 2) / (pow(x, 2) - pow(real_of_num(n + 1), 2)), pi * x * cot(pi * x) - real_of_num(1))"), t2528))
}

///|
let cot_partial_fractions_from1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_PARTIAL_FRACTIONS_FROM1")

///|
/// `COT_PARTIAL_FRACTIONS_FROM1`
pub fn cot_partial_fractions_from1() -> @kernel.Thm {
  cot_partial_fractions_from1_c.get()
}

///|
/// COT_ALT_POWSER
fn step_49() -> Unit raise {
  let t2561 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t2560 = @simp.simp_tac(@list.List([@int.integer(), @theorems.left_imp_exists_thm()]))
  let t2559 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → !(c : Bool)) == (c → !(a && b))"))]))
  let t2558 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1)"))
  let t2557 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < abs((x : Real))"))
  let t2556 = @tactics.match_mp_tac(cot_partial_fractions_from1())
  let t2555 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t2554 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_mul_lneg())]))
  let t2553 = @tactics.match_mp_tac(@analysis.ser_neg())
  let t2562 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @calc_int.real_mul_lneg()])), t2553), t2554), t2555), t2556), t2557), t2558), t2559), t2560), @tactics.gen_tac), @tactics.disch_tac), t2561), @int.arith_tac)
  let t2552 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t2551 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2550 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t2549 = @tactics.match_mp_tac(cot_partial_fractions_subterm())
  let t2548 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t2547 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_mul_lneg())]))
  let t2546 = @tactics.match_mp_tac(@analysis.ser_neg())
  let t2545 = @simp.rewrite_tac(@list.List([@realax.real_div(), @calc_int.real_mul_lneg()]))
  let t2544 = @simp.gen_rewrite_tac(fn(x2543 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2539 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2533 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2534 = @equal.land_conv(x2533)
        fn(x2535 : @kernel.Term) -> @kernel.Thm raise {
          s2534(x2535)
        }
      })((fn(x2536 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2537 = @equal.binder_conv(x2536)
        fn(x2538 : @kernel.Term) -> @kernel.Thm raise {
          s2537(x2538)
        }
      })(x2539))
    })((fn(x2540 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2541 = @equal.land_conv(x2540)
      fn(x2542 : @kernel.Term) -> @kernel.Thm raise {
        s2541(x2542)
      }
    })(x2543))
  }, @list.List([@equal.gsym(@analysis.real_neg_neg())]))
  let t2563 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t2544), t2545), t2546), t2547), t2548), t2549), t2550), t2551), t2552), @int.arith_tac)
  let t2564 = @list.List([@simp.simp_tac(@list.List([@analysis.real_pos(), @real.real_pow_le(), @analysis.real_le_mul(), @realarith.real_pow_2(), @real.real_le_div(), @analysis.real_le_square()])), t2563, t2562])
  let t2532 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2531 = @simp.rewrite_tac(@list.List([]))
  let t2530 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => -real_of_num(2) * pow((x : Real), 2) / (pow(x, 2) - pow(real_of_num(n + 1), 2))"))
  let t2529 = @tactics.match_mp_tac(ser_swapdouble_pos())
  let t2565 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2529), t2530), t2531), t2532), t2564)
  cot_alt_powser_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < abs(x) && abs(x) < real_of_num(1) → (∃ s : (Num) -> Real, (∀ n : Num, sums((m : Num) => real_of_num(2) * pow(pow(x, 2) / pow(real_of_num(m + 1), 2), n + 1), s(n))) && sums(s, -(pi * x * cot(pi * x) - real_of_num(1))))"), t2565))
}

///|
let cot_alt_powser_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_ALT_POWSER")

///|
/// `COT_ALT_POWSER`
pub fn cot_alt_powser() -> @kernel.Thm {
  cot_alt_powser_c.get()
}

///|
/// SER_INSERTZEROS
fn step_50() -> Unit raise {
  let t2606 = @tactics.undisch_tac(@term_syntax.parse_term("2 * (N : Num) <= SUC(2 * (m : Num))"))
  let t2605 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2604 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@analysis.sum()))]))
  let t2603 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 + 2 * (m : Num) == 2 * (0 + m)"))]))
  let t2602 = @simp.rewrite_tac(@list.List([@analysis.sum_2(), @arith.odd_add(), @arith.odd_mult(), @calc_num.arith_odd(), @calc_int.real_add_rid()]))
  let t2600 = @equal.gsym(@analysis.sum_group())
  let t2601 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.mult_sym()]))(t2600)]))
  let t2599 = @simp.rewrite_tac(@list.List([@analysis.sum()]))
  let t2598 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.odd_exists())]))
  let t2597 = @tactics.disch_then(fn(x2594 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2595 = @tactics.subst_all_tac(x2594)
    fn(x2596 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2595(x2596)
    }
  })
  let t2593 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t2607 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.odd_exists(), @theorems.left_imp_exists_thm()])), t2593), t2597), t2598), t2599), t2601), t2602), t2603), t2604), t2605), t2606), @int.arith_tac)
  let t2592 = @tactics.undisch_tac(@term_syntax.parse_term("2 * (N : Num) <= 2 * (m : Num)"))
  let t2591 = @tactics.first_assum(@tactics.match_mp_tac)
  let t2590 = @simp.rewrite_tac(@list.List([@analysis.sum_2(), @arith.odd_add(), @arith.odd_mult(), @calc_num.arith_odd(), @calc_int.real_add_rid()]))
  let t2588 = @equal.gsym(@analysis.sum_group())
  let t2589 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.mult_sym()]))(t2588)]))
  let t2587 = @tactics.disch_then(fn(x2584 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2585 = @tactics.subst_all_tac(x2584)
    fn(x2586 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2585(x2586)
    }
  })
  let t2583 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t2608 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.even_exists(), @theorems.left_imp_exists_thm()])), t2583), t2587), t2589), t2590), t2591), t2592), @int.arith_tac), t2607])
  let t2581 = @bool.spec(@term_syntax.parse_term("(n : Num)"), @arith.even_or_odd())
  let t2582 = @tactics.disj_cases_then(fn(x2578 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2579 = @tactics.mp_tac(x2578)
    fn(x2580 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2579(x2580)
    }
  })(t2581)
  let t2577 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2576 = @tactics.exists_tac(@term_syntax.parse_term("2 * (N : Num)"))
  let t2575 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(@tactics.strip_assume_tac))
  let t2574 = @simp.asm_rewrite_tac(@list.List([]))
  let t2570 = @term_syntax.parse_term("(e : Real)")
  let t2573 = @tactics.first_x_assum(fn(x2572 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2567 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2568 = @tactics.mp_tac(x2567)
      fn(x2569 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2568(x2569)
      }
    })(((x2571 : @kernel.Thm) => @bool.spec(t2570, x2571))(x2572))
  })
  let t2566 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2609 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.sums(), @analysis.seq(), @arith.ge()])), @tactics.disch_tac), t2566), @tactics.disch_tac), t2573), t2574), t2575), t2576), t2577), @tactics.disch_tac), t2582), t2608)
  ser_insertzeros_c.set(@tactics.prove(@term_syntax.parse_term("sums((n : Num) => (c : (Num) -> Real)(2 * n), (l : Real)) → sums((n : Num) => if ODD(n) { real_of_num(0) } else { c(n) }, l)"), t2609))
}

///|
let ser_insertzeros_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SER_INSERTZEROS")

///|
/// `SER_INSERTZEROS`
pub fn ser_insertzeros() -> @kernel.Thm {
  ser_insertzeros_c.get()
}

///|
/// COT_POWSER_SQUARED_FORM
fn step_51() -> Unit raise {
  let t2713 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t2712 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @realax.real_mul_lid()]))
  let t2710 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == a * b * c")
  let t2711 = @simp.gen_rewrite_tac(fn(x2709 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2703 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2704 = @equal.land_conv(x2703)
      fn(x2705 : @kernel.Term) -> @kernel.Thm raise {
        s2704(x2705)
      }
    })((fn(x2706 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2707 = @equal.land_conv(x2706)
      fn(x2708 : @kernel.Term) -> @kernel.Thm raise {
        s2707(x2708)
      }
    })(x2709))
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t2710)]))
  let t2699 = @term_syntax.parse_term("op_star(real_of_num(2) * pow((x : Real) / pi, 2 * ((n : Num) + 1)))")
  let t2702 = @tactics.disch_then(fn(x2701 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2696 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2697 = @tactics.mp_tac(x2696)
      fn(x2698 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2697(x2698)
      }
    })(((x2700 : @kernel.Thm) => @equal.ap_term(t2699, x2700))(x2701))
  })
  let t2693 = @drule.match_mp(@analysis.sum_uniq())
  let t2695 = @tactics.disch_then(fn(x2694 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2690 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2691 = @tactics.mp_tac(x2690)
      fn(x2692 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2691(x2692)
      }
    })(t2693(x2694))
  })
  let t2689 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_mul_rid()]))
  let t2687 = @simp.asm_simp_tac(@list.List([@transc.pi_pos(), @analysis.real_lt_imp_nz(), @bool.eq_imp_rule(@bool.spec_all(@real.real_abs_nz())).1]))
  let t2686 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realarith.real_entire(), @real.real_inv_eq_0()]))
  let t2685 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t2688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.real_entire(), @realax.real_of_num_eq(), @calc_num.arith_eq(), @real.real_pow_eq_0()])), t2685), @tactics.disj1_tac), t2686), t2687), @tactics.all_tac])
  let t2684 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(2) * pow((x : Real) / pi, 2 * ((n : Num) + 1)) == real_of_num(0))"), fn(x2681 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2682 = @tactics.assume_tac(x2681)
    fn(x2683 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2682(x2683)
    }
  })
  let t2680 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (real_of_num(2) * ((b : Real) * (c : Real))) == c * (real_of_num(2) * b * a)"))]))
  let t2679 = @simp.gen_rewrite_tac(fn(x2678 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2674 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2670 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x2666 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          (fn(x2660 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s2661 = @equal.land_conv(x2660)
            fn(x2662 : @kernel.Term) -> @kernel.Thm raise {
              s2661(x2662)
            }
          })((fn(x2663 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s2664 = @equal.land_conv(x2663)
            fn(x2665 : @kernel.Term) -> @kernel.Thm raise {
              s2664(x2665)
            }
          })(x2666))
        })((fn(x2667 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2668 = @equal.abs_conv(x2667)
          fn(x2669 : @kernel.Term) -> @kernel.Thm raise {
            s2668(x2669)
          }
        })(x2670))
      })((fn(x2671 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2672 = @equal.rand_conv(x2671)
        fn(x2673 : @kernel.Term) -> @kernel.Thm raise {
          s2672(x2673)
        }
      })(x2674))
    })((fn(x2675 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2676 = @equal.once_depth_conv(x2675)
      fn(x2677 : @kernel.Term) -> @kernel.Thm raise {
        s2676(x2677)
      }
    })(x2678))
  }, @list.List([@realax.real_div()]))
  let t2659 = @simp.rewrite_tac(@list.List([@real.real_pow_pow()]))
  let t2658 = @simp.gen_rewrite_tac(fn(x2657 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2653 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2649 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x2645 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          (fn(x2639 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s2640 = @equal.land_conv(x2639)
            fn(x2641 : @kernel.Term) -> @kernel.Thm raise {
              s2640(x2641)
            }
          })((fn(x2642 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s2643 = @equal.land_conv(x2642)
            fn(x2644 : @kernel.Term) -> @kernel.Thm raise {
              s2643(x2644)
            }
          })(x2645))
        })((fn(x2646 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2647 = @equal.abs_conv(x2646)
          fn(x2648 : @kernel.Term) -> @kernel.Thm raise {
            s2647(x2648)
          }
        })(x2649))
      })((fn(x2650 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2651 = @equal.rand_conv(x2650)
        fn(x2652 : @kernel.Term) -> @kernel.Thm raise {
          s2651(x2652)
        }
      })(x2653))
    })((fn(x2654 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2655 = @equal.once_depth_conv(x2654)
      fn(x2656 : @kernel.Term) -> @kernel.Thm raise {
        s2655(x2656)
      }
    })(x2657))
  }, @list.List([@real.real_pow_div()]))
  let t2638 = @simp.rewrite_tac(@list.List([]))
  let t2634 = @term_syntax.parse_term("inv(real_of_num(2) * pow((x : Real) / pi, 2 * ((n : Num) + 1)))")
  let t2637 = @tactics.disch_then(fn(x2636 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2632 = @tactics.mp_tac(x2631)
      fn(x2633 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2632(x2633)
      }
    })(((x2635 : @kernel.Thm) => @bool.spec(t2634, x2635))(x2636))
  })
  let t2627 = @term_syntax.parse_term("(n : Num)")
  let t2625 = @drule.match_mp(@analysis.ser_cmul())
  let t2630 = @tactics.first_assum(fn(x2629 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2626 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2622 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s2623 = @tactics.mp_tac(x2622)
        fn(x2624 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2623(x2624)
        }
      })(t2625(x2626))
    })(((x2628 : @kernel.Thm) => @bool.spec(t2627, x2628))(x2629))
  })
  let t2621 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2620 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t2619 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t2618 = @tactics.undisch_tac(@term_syntax.parse_term("sums((s : (Num) -> Real), -((x : Real) * cot(x) - real_of_num(1)))"))
  let t2617 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : (Num) -> Real)"))(@tactics.strip_assume_tac))
  let t2616 = @simp.simp_tac(@list.List([@real.real_div_lmul(), @analysis.real_lt_imp_nz(), @transc.pi_pos()]))
  let t2615 = @simp.asm_rewrite_tac(@list.List([@analysis.real_mul_lzero(), @realax.real_mul_lid()]))
  let t2614 = @simp.simp_tac(@list.List([@real.real_lt_rdiv_eq(), @real.real_lt_ldiv_eq(), @transc.pi_pos()]))
  let t2613 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_abs())]))
  let t2612 = @simp.simp_tac(@list.List([@realax.real_abs(), @analysis.real_lt_imp_le(), @transc.pi_pos()]))
  let t2611 = @simp.rewrite_tac(@list.List([@real.real_abs_div()]))
  let t2610 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) / pi"), cot_alt_powser()))
  let t2714 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2610), t2611), t2612), t2613), t2614), t2615), t2616), t2617), t2618), t2619), @tactics.ap_thm_tac), @tactics.ap_term_tac), t2620), t2621), t2630), t2637), t2638), t2658), t2659), t2679), t2680), t2684), t2688), t2689), t2695), t2702), t2711), t2712), t2713)
  cot_powser_squared_form_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < abs(x) && abs(x) < pi → sums((n : Num) => real_of_num(2) * (pow(x / pi, 2 * (n + 1)) * suminf((m : Num) => inv(pow(real_of_num(m + 1), 2 * (n + 1))))), -(x * cot(x) - real_of_num(1)))"), t2714))
}

///|
let cot_powser_squared_form_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_POWSER_SQUARED_FORM")

///|
/// `COT_POWSER_SQUARED_FORM`
pub fn cot_powser_squared_form() -> @kernel.Thm {
  cot_powser_squared_form_c.get()
}

///|
/// COT_POWSER_SQUAREDAGAIN
fn step_52() -> Unit raise {
  let t2753 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t2752 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @real.real_inv_inv()]))
  let t2751 = @simp.rewrite_tac(@list.List([@real.real_pow_div(), @calc_int.real_mul_lneg()]))
  let t2750 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), @realax.real_pow(), @realax.real_mul_lid()]))
  let t2749 = @simp.rewrite_tac(@list.List([]))
  let t2748 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2747 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t2746 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t2745 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + ((x : Real) - real_of_num(1)) == x"))]))
  let t2742 = @drule.match_mp(@analysis.sum_uniq())
  let t2744 = @tactics.first_assum(fn(x2743 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2738 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s2739 = @tactics.subst1_tac(x2738)
        fn(x2740 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2739(x2740)
        }
      })(@equal.sym(x2741))
    })(t2742(x2743))
  })
  let t2737 = @simp.rewrite_tac(@list.List([@analysis.sum_1(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) + 1 == 0)"))]))
  let t2735 = @simp.asm_rewrite_tac(@list.List([]))
  let t2734 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) * cot(x) - real_of_num(1)"))
  let t2733 = @simp.rewrite_tac(@list.List([@analysis.summable()]))
  let t2732 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) + 1 == 0)"))]))
  let t2736 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.ser_offset_rev()), t2732), t2733), t2734), t2735), @tactics.all_tac])
  let t2731 = @tactics.subgoal_then(@term_syntax.parse_term("sums((n : Num) => if n == 0 { real_of_num(1) } else { -(real_of_num(2) * (pow((x : Real) / pi, 2 * n) * suminf((m : Num) => inv(pow(real_of_num(m + 1), 2 * n))))) }, sum((0, 1), (n : Num) => if n == 0 { real_of_num(1) } else { -(real_of_num(2) * (pow(x / pi, 2 * n) * suminf((m : Num) => inv(pow(real_of_num(m + 1), 2 * n))))) }) + suminf((n : Num) => if n + 1 == 0 { real_of_num(1) } else { -(real_of_num(2) * (pow(x / pi, 2 * (n + 1)) * suminf((m : Num) => inv(pow(real_of_num(m + 1), 2 * (n + 1)))))) }))"), fn(x2728 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2729 = @tactics.mp_tac(x2728)
    fn(x2730 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2729(x2730)
    }
  })
  let t2727 = @simp.rewrite_tac(@list.List([@analysis.real_neg_neg()]))
  let t2724 = @drule.match_mp(@analysis.ser_neg())
  let t2726 = @tactics.disch_then(fn(x2725 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2721 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2722 = @tactics.mp_tac(x2721)
      fn(x2723 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2722(x2723)
      }
    })(t2724(x2725))
  })
  let t2718 = @drule.match_mp(cot_powser_squared_form())
  let t2720 = @tactics.first_assum(fn(x2719 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2715 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2716 = @tactics.mp_tac(x2715)
      fn(x2717 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2716(x2717)
      }
    })(t2718(x2719))
  })
  let t2754 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t2720), t2726), t2727), @tactics.disch_tac), t2731), t2736), t2737), t2744), t2745), t2746), @tactics.ap_thm_tac), @tactics.ap_term_tac), t2747), t2748), t2749), @class.cond_cases_tac), t2750), t2751), @tactics.ap_term_tac), t2752), t2753)
  cot_powser_squaredagain_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < abs(x) && abs(x) < pi → sums((n : Num) => (if n == 0 { real_of_num(1) } else { -real_of_num(2) * (suminf((m : Num) => inv(pow(real_of_num(m + 1), 2 * n))) / pow(pi, 2 * n)) }) * pow(x, 2 * n), x * cot(x))"), t2754))
}

///|
let cot_powser_squaredagain_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_POWSER_SQUAREDAGAIN")

///|
/// `COT_POWSER_SQUAREDAGAIN`
pub fn cot_powser_squaredagain() -> @kernel.Thm {
  cot_powser_squaredagain_c.get()
}

///|
/// COT_X_POWSER
fn step_53() -> Unit raise {
  let t2781 = @simp.asm_rewrite_tac(@list.List([@analysis.real_mul_lzero()]))
  let t2780 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith()]))
  let t2779 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t2778 = @simp.rewrite_tac(@list.List([]))
  let t2777 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2776 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t2775 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t2772 = @drule.match_mp(ser_insertzeros())
  let t2774 = @tactics.disch_then(fn(x2773 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2769 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2770 = @tactics.mp_tac(x2769)
      fn(x2771 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2770(x2771)
      }
    })(t2772(x2773))
  })
  let t2768 = @simp.gen_rewrite_tac(fn(x2767 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2761 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2762 = @equal.land_conv(x2761)
      fn(x2763 : @kernel.Term) -> @kernel.Thm raise {
        s2762(x2763)
      }
    })((fn(x2764 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2765 = @equal.once_depth_conv(x2764)
      fn(x2766 : @kernel.Term) -> @kernel.Thm raise {
        s2765(x2766)
      }
    })(x2767))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) == 0) == (2 * n == 0)"))]))
  let t2758 = @drule.match_mp(cot_powser_squaredagain())
  let t2760 = @tactics.first_assum(fn(x2759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2755 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2756 = @tactics.mp_tac(x2755)
      fn(x2757 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2756(x2757)
      }
    })(t2758(x2759))
  })
  let t2782 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t2760), t2768), t2774), t2775), @tactics.ap_thm_tac), @tactics.ap_term_tac), t2776), t2777), t2778), t2779), t2780), @class.cond_cases_tac), t2781)
  cot_x_powser_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < abs(x) && abs(x) < pi → sums((n : Num) => (if n == 0 { real_of_num(1) } else { if ODD(n) { real_of_num(0) } else { -real_of_num(2) * (suminf((m : Num) => inv(pow(real_of_num(m + 1), n))) / pow(pi, n)) } }) * pow(x, n), x * cot(x))"), t2782))
}

///|
let cot_x_powser_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COT_X_POWSER")

///|
/// `COT_X_POWSER`
pub fn cot_x_powser() -> @kernel.Thm {
  cot_x_powser_c.get()
}

///|
/// TAN_COT_DOUBLE
fn step_54() -> Unit raise {
  let t2988 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t2987 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) * ((s : Real) * (c : Real)) * c - real_of_num(2) * ((c * c - s * s) * s)) * c == real_of_num(2) * (c * (s * (s * s)))"))]))
  let t2986 = @simp.rewrite_tac(@list.List([@transc.sin_double(), @transc.cos_double(), @realarith.real_pow_2()]))
  let t2985 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_mul_assoc()), @realax.real_mul_linv(), @analysis.real_mul_rid()]))
  let t2984 = @tactics.exists_tac(@term_syntax.parse_term("cos((x : Real))"))
  let t2983 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t2981 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * (d : Real))) == a * (c * (d * b))")
  let t2982 = @simp.gen_rewrite_tac(fn(x2978 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2979 = @equal.land_conv(x2978)
    fn(x2980 : @kernel.Term) -> @kernel.Thm raise {
      s2979(x2980)
    }
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t2981)]))
  let t2977 = @simp.asm_simp_tac(@list.List([@analysis.real_sub_rdistrib(), @equal.gsym(@realax.real_mul_assoc()), @realax.real_mul_linv(), @analysis.real_mul_rid()]))
  let t2976 = @tactics.exists_tac(@term_syntax.parse_term("sin((x : Real))"))
  let t2975 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t2974 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_mul_rid()]))
  let t2973 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((d : Real) * (e : Real) - real_of_num(2) * ((f : Real) * (g : Real))) * (h : Real) == h * (d * e) - real_of_num(2) * (f * (h * g))"))]))
  let t2972 = @simp.asm_rewrite_tac(@list.List([@realax.real_div()]))
  let t2971 = @tactics.exists_tac(@term_syntax.parse_term("sin(real_of_num(2) * (x : Real))"))
  let t2970 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t2969 = @simp.rewrite_tac(@list.List([@transc.tan(), cot()]))
  let t2967 = @tactics.undisch_tac(@term_syntax.parse_term("!((m : Num) == 0)"))
  let t2966 = @simp.simp_tac(@list.List([@analysis.real_lt_rmul_eq(), @transc.pi_pos(), @real.real_of_num_lt()]))
  let t2965 = @simp.gen_rewrite_tac(fn(x2964 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2958 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2959 = @equal.rand_conv(x2958)
      fn(x2960 : @kernel.Term) -> @kernel.Thm raise {
        s2959(x2960)
      }
    })((fn(x2961 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2962 = @equal.rand_conv(x2961)
      fn(x2963 : @kernel.Term) -> @kernel.Thm raise {
        s2962(x2963)
      }
    })(x2964))
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))]))
  let t2957 = @simp.simp_tac(@list.List([@real.real_lt_div2_eq(), @real.real_div_lmul(), @realax.real_of_num_eq(), @calc_num.arith(), @real.real_of_num_lt()]))
  let t2955 = @term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == b * (a * c)")
  let t2956 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t2955)]))
  let t2954 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t2953 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2952 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), @analysis.real_mul_lzero(), @realarith.real_lt_refl()]))
  let t2951 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t2950 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x2947 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2948 = @tactics.subst1_tac(x2947)
    fn(x2949 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2948(x2949)
    }
  }))
  let t2944 = @simp.gen_rewrite_rule(fn(x2943 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2943
  }, @list.List([@arith.even_exists()]))
  let t2946 = @tactics.first_x_assum(fn(x2945 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2941 = @tactics.mp_tac(x2940)
      fn(x2942 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2941(x2942)
      }
    })(t2944(x2945))
  })
  let t2939 = @tactics.disch_then(fn(x2938 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2937 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_eq_rdiv_eq()), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2936 = @simp.gen_rewrite_tac(fn(x2935 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2929 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2930 = @equal.land_conv(x2929)
      fn(x2931 : @kernel.Term) -> @kernel.Thm raise {
        s2930(x2931)
      }
    })((fn(x2932 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2933 = @equal.land_conv(x2932)
      fn(x2934 : @kernel.Term) -> @kernel.Thm raise {
        s2933(x2934)
      }
    })(x2935))
  }, @list.List([@realax.real_mul_sym()]))
  let t2928 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @calc_int.real_abs_num()]))
  let t2927 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @real.real_le_div(), @analysis.real_lt_imp_le(), @transc.pi_pos(), @analysis.real_pos()]))
  let t2924 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == (a : Real) || x == -a → real_of_num(0) <= a → abs(x) == a")))
  let t2926 = @tactics.disch_then(fn(x2925 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2921 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2922 = @tactics.mp_tac(x2921)
      fn(x2923 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2922(x2923)
      }
    })(t2924(x2925))
  })
  let t2920 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2914 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2915 = @tactics.assume_tac(x2914)
    fn(x2916 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2915(x2916)
    }
  }, fn(x2917 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2918 = @tactics.mp_tac(x2917)
    fn(x2919 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2918(x2919)
    }
  }))
  let t2913 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x2910 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2911 = @tactics.mp_tac(x2910)
    fn(x2912 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2911(x2912)
    }
  }))
  let t2909 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) || a && (c : Bool)) == (a && (b || c))"))]))
  let t2908 = @simp.rewrite_tac(@list.List([@theorems.or_exists_thm()]))
  let t2907 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t2906 = @tactics.conv_tac(@class.contrapos_conv)
  let t2905 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t2903 = @term_syntax.parse_term("real_of_num(0) < abs((x : Real))")
  let t2904 = @tactics.map_every(fn(x2900 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2901 = @tactics.undisch_tac(x2900)
    fn(x2902 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2901(x2902)
    }
  }, @list.List([@term_syntax.parse_term("abs((x : Real)) < pi / real_of_num(2)"), t2903]))
  let t2968 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transc.sin_zero()])), t2904), t2905), t2906), t2907), t2908), t2909), t2913), t2920), t2926), t2927), t2928), t2936), t2937), t2939), t2946), t2950), t2951), t2952), t2953), @tactics.disj2_tac), t2954), t2956), t2957), t2965), t2966), t2967), @int.arith_tac), @tactics.all_tac])
  let t2899 = @tactics.subgoal_then(@term_syntax.parse_term("!(sin(real_of_num(2) * (x : Real)) == real_of_num(0))"), fn(x2896 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2897 = @tactics.assume_tac(x2896)
    fn(x2898 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2897(x2898)
    }
  })
  let t2894 = @simp.simp_tac(@list.List([@analysis.real_lt_rmul_eq(), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith(), @transc.pi_pos()]))
  let t2893 = @simp.gen_rewrite_tac(fn(x2892 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2886 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2887 = @equal.rand_conv(x2886)
      fn(x2888 : @kernel.Term) -> @kernel.Thm raise {
        s2887(x2888)
      }
    })((fn(x2889 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2890 = @equal.rand_conv(x2889)
      fn(x2891 : @kernel.Term) -> @kernel.Thm raise {
        s2890(x2891)
      }
    })(x2892))
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))]))
  let t2885 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x2882 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2883 = @tactics.subst1_tac(x2882)
    fn(x2884 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2883(x2884)
    }
  }))
  let t2879 = @simp.gen_rewrite_rule(fn(x2878 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2878
  }, @list.List([@arith.odd_exists()]))
  let t2881 = @tactics.first_x_assum(fn(x2880 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2875 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2876 = @tactics.mp_tac(x2875)
      fn(x2877 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2876(x2877)
      }
    })(t2879(x2880))
  })
  let t2874 = @tactics.disch_then(fn(x2873 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2872 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @real.real_le_div(), @analysis.real_lt_imp_le(), @transc.pi_pos(), @analysis.real_pos()]))
  let t2869 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == (a : Real) || x == -a → real_of_num(0) <= a → abs(x) == a")))
  let t2871 = @tactics.disch_then(fn(x2870 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2866 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2867 = @tactics.mp_tac(x2866)
      fn(x2868 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2867(x2868)
      }
    })(t2869(x2870))
  })
  let t2865 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2859 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2860 = @tactics.assume_tac(x2859)
    fn(x2861 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2860(x2861)
    }
  }, fn(x2862 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2863 = @tactics.mp_tac(x2862)
    fn(x2864 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2863(x2864)
    }
  }))
  let t2858 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x2855 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2856 = @tactics.mp_tac(x2855)
    fn(x2857 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2856(x2857)
    }
  }))
  let t2854 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) || a && (c : Bool)) == (a && (b || c))"))]))
  let t2853 = @simp.rewrite_tac(@list.List([@theorems.or_exists_thm(), @arith.not_even()]))
  let t2852 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t2851 = @tactics.conv_tac(@class.contrapos_conv)
  let t2850 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t2848 = @term_syntax.parse_term("real_of_num(0) < abs((x : Real))")
  let t2849 = @tactics.map_every(fn(x2845 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2846 = @tactics.undisch_tac(x2845)
    fn(x2847 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2846(x2847)
    }
  }, @list.List([@term_syntax.parse_term("abs((x : Real)) < pi / real_of_num(2)"), t2848]))
  let t2895 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transc.cos_zero()])), t2849), t2850), t2851), t2852), t2853), t2854), t2858), t2865), t2871), t2872), t2874), t2881), t2885), @tactics.disj2_tac), t2893), t2894), @int.arith_tac), @tactics.all_tac])
  let t2844 = @tactics.subgoal_then(@term_syntax.parse_term("!(cos((x : Real)) == real_of_num(0))"), fn(x2841 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2842 = @tactics.assume_tac(x2841)
    fn(x2843 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2842(x2843)
    }
  })
  let t2839 = @tactics.undisch_tac(@term_syntax.parse_term("!((m : Num) == 0)"))
  let t2838 = @simp.simp_tac(@list.List([@analysis.real_lt_rmul_eq(), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith(), @transc.pi_pos()]))
  let t2837 = @simp.gen_rewrite_tac(fn(x2836 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2830 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2831 = @equal.rand_conv(x2830)
      fn(x2832 : @kernel.Term) -> @kernel.Thm raise {
        s2831(x2832)
      }
    })((fn(x2833 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2834 = @equal.rand_conv(x2833)
      fn(x2835 : @kernel.Term) -> @kernel.Thm raise {
        s2834(x2835)
      }
    })(x2836))
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))]))
  let t2829 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), @analysis.real_mul_lzero(), @realarith.real_lt_refl()]))
  let t2828 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t2827 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x2824 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2825 = @tactics.subst1_tac(x2824)
    fn(x2826 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2825(x2826)
    }
  }))
  let t2821 = @simp.gen_rewrite_rule(fn(x2820 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2820
  }, @list.List([@arith.even_exists()]))
  let t2823 = @tactics.first_x_assum(fn(x2822 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2817 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2818 = @tactics.mp_tac(x2817)
      fn(x2819 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2818(x2819)
      }
    })(t2821(x2822))
  })
  let t2816 = @tactics.disch_then(fn(x2815 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2814 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @real.real_le_div(), @analysis.real_lt_imp_le(), @transc.pi_pos(), @analysis.real_pos()]))
  let t2811 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == (a : Real) || x == -a → real_of_num(0) <= a → abs(x) == a")))
  let t2813 = @tactics.disch_then(fn(x2812 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2808 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2809 = @tactics.mp_tac(x2808)
      fn(x2810 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2809(x2810)
      }
    })(t2811(x2812))
  })
  let t2807 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2802 = @tactics.assume_tac(x2801)
    fn(x2803 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2802(x2803)
    }
  }, fn(x2804 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2805 = @tactics.mp_tac(x2804)
    fn(x2806 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2805(x2806)
    }
  }))
  let t2800 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x2797 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2798 = @tactics.mp_tac(x2797)
    fn(x2799 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2798(x2799)
    }
  }))
  let t2796 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) || a && (c : Bool)) == (a && (b || c))"))]))
  let t2795 = @simp.rewrite_tac(@list.List([@theorems.or_exists_thm()]))
  let t2794 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t2793 = @tactics.conv_tac(@class.contrapos_conv)
  let t2792 = @tactics.pop_assum_list(fn(x2791 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2787 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2788 = @tactics.mp_tac(x2787)
      fn(x2789 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2788(x2789)
      }
    })(((x2790 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x2790))(x2791))
  })
  let t2840 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transc.sin_zero()])), t2792), t2793), t2794), t2795), t2796), t2800), t2807), t2813), t2814), t2816), t2823), t2827), t2828), t2829), @tactics.disj1_tac), t2837), t2838), t2839), @int.arith_tac), @tactics.all_tac])
  let t2786 = @tactics.subgoal_then(@term_syntax.parse_term("!(sin((x : Real)) == real_of_num(0))"), fn(x2783 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2784 = @tactics.assume_tac(x2783)
    fn(x2785 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2784(x2785)
    }
  })
  let t2989 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2786), t2840), t2844), t2895), t2899), t2968), t2969), t2970), t2971), t2972), t2973), t2974), t2975), t2976), t2977), t2982), t2983), t2984), t2985), t2986), t2987), t2988)
  tan_cot_double_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < abs(x) && abs(x) < pi / real_of_num(2) → tan(x) == cot(x) - real_of_num(2) * cot(real_of_num(2) * x)"), t2989))
}

///|
let tan_cot_double_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAN_COT_DOUBLE")

///|
/// `TAN_COT_DOUBLE`
pub fn tan_cot_double() -> @kernel.Thm {
  tan_cot_double_c.get()
}

///|
/// TAN_POWSER_WEAK
fn step_55() -> Unit raise {
  let t3106 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t3105 = @simp.asm_simp_tac(@list.List([@analysis.real_neg_neg(), @realax.real_mul_linv(), @real.real_abs_nz(), @realax.real_mul_lid()]))
  let t3104 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x' : Real) * ((m2 : Real) * ((s : Real) * ((xp : Real) * (x : Real)))) - x' * (m2 * (s * ((pn : Real) * ((t : Real) * (xp * x))))) == x' * x * (-m2 * ((t * pn - real_of_num(1)) * (s * xp)))"))]))
  let t3103 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1(), @real.real_pow_mul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3102 = @simp.asm_rewrite_tac(@list.List([@analysis.real_mul_lzero(), @analysis.real_mul_rzero(), @analysis.real_sub_refl()]))
  let t3101 = @simp.rewrite_tac(@list.List([@arith.not_odd()]))
  let t3100 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3099 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t3098 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t3097 = @simp.rewrite_tac(@list.List([@arith.odd_add(), @calc_num.arith_odd(), @arith.add_eq_0(), @calc_num.arith_eq()]))
  let t3096 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @analysis.real_mul_rid(), @analysis.real_sub_refl(), @analysis.real_sub_rzero()]))
  let t3095 = @simp.asm_rewrite_tac(@list.List([@analysis.sum_1()]))
  let t3092 = @drule.match_mp(@analysis.ser_offset())
  let t3089 = @term_syntax.parse_term("1")
  let t3094 = @tactics.disch_then(fn(x3093 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3091 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3086 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s3087 = @tactics.mp_tac(x3086)
        fn(x3088 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3087(x3088)
        }
      })(((x3090 : @kernel.Thm) => @bool.spec(t3089, x3090))(x3091))
    })(t3092(x3093))
  })
  let t3083 = @drule.match_mp(@analysis.sum_summable())
  let t3085 = @tactics.disch_then(fn(x3084 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3080 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3081 = @tactics.mp_tac(x3080)
      fn(x3082 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3081(x3082)
      }
    })(t3083(x3084))
  })
  let t3077 = @drule.match_mp(@analysis.sum_uniq())
  let t3079 = @tactics.disch_then(fn(x3078 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3076 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3073 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s3074 = @tactics.assume_tac(x3073)
        fn(x3075 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3074(x3075)
        }
      })(@equal.sym(x3076))
    })(t3077(x3078))
  })
  let t3072 = @tactics.disch_then(fn(x3069 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x3069
    let t3071 = @tactics.mp_tac(th_2)
    @tactics.then_tac(@tactics.mp_tac(th_2), t3071)
  })
  let t3068 = @simp.asm_simp_tac(@list.List([@equal.gsym(tan_cot_double())]))
  let t3065 = @drule.match_mp(@analysis.ser_sub())
  let t3067 = @tactics.disch_then(fn(x3066 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3062 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3063 = @tactics.mp_tac(x3062)
      fn(x3064 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3063(x3064)
      }
    })(t3065(x3066))
  })
  let t3061 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b && a → c)"))]))
  let t3060 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @real.real_abs_nz(), @realax.real_mul_lid()]))
  let t3058 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real) * (d : Real)) == a * c * (b * d)")
  let t3059 = @simp.gen_rewrite_tac(fn(x3057 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x3051 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3052 = @equal.land_conv(x3051)
      fn(x3053 : @kernel.Term) -> @kernel.Thm raise {
        s3052(x3053)
      }
    })((fn(x3054 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3055 = @equal.rand_conv(x3054)
      fn(x3056 : @kernel.Term) -> @kernel.Thm raise {
        s3055(x3056)
      }
    })(x3057))
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t3058)]))
  let t3048 = @drule.match_mp(@analysis.ser_cmul())
  let t3045 = @term_syntax.parse_term("inv((x : Real))")
  let t3050 = @tactics.disch_then(fn(x3049 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3047 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3042 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s3043 = @tactics.mp_tac(x3042)
        fn(x3044 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3043(x3044)
        }
      })(((x3046 : @kernel.Thm) => @bool.spec(t3045, x3046))(x3047))
    })(t3048(x3049))
  })
  let t3040 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_lt_rdiv_eq()), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3039 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t3041 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_abs_mul(), @calc_int.real_abs_num(), @real.real_lt_mul(), @real.real_of_num_lt(), @calc_num.arith()])), t3039), t3040), @tactics.all_tac])
  let t3026 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(2) * (x : Real)"), cot_x_powser()))
  let t3025 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @real.real_abs_nz(), @realax.real_mul_lid()]))
  let t3024 = @simp.gen_rewrite_tac(fn(x3023 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x3017 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3018 = @equal.land_conv(x3017)
      fn(x3019 : @kernel.Term) -> @kernel.Thm raise {
        s3018(x3019)
      }
    })((fn(x3020 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3021 = @equal.rand_conv(x3020)
      fn(x3022 : @kernel.Term) -> @kernel.Thm raise {
        s3021(x3022)
      }
    })(x3023))
  }, @list.List([@realax.real_mul_assoc()]))
  let t3014 = @drule.match_mp(@analysis.ser_cmul())
  let t3011 = @term_syntax.parse_term("inv((x : Real))")
  let t3016 = @tactics.disch_then(fn(x3015 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3013 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3008 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s3009 = @tactics.mp_tac(x3008)
        fn(x3010 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3009(x3010)
        }
      })(((x3012 : @kernel.Thm) => @bool.spec(t3011, x3012))(x3013))
    })(t3014(x3015))
  })
  let t3006 = @tactics.mp_tac(@transc.pi_pos())
  let t3005 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3004 = @tactics.exists_tac(@term_syntax.parse_term("pi / real_of_num(2)"))
  let t3003 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t3007 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3003), t3004), t3005), t3006), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2990 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), cot_x_powser()))
  let t3107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2990), fn(x3002 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3001 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2999 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x2997 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x2991 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x2992 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s2993 = @tactics.subgoal_then(x2991, x2992)
              fn(x2994 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s2993(x2994)
              }
            }
          })(x2997)(fn(x2995 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x2995
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x2998 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x2998))(x2999))
      })((fn(x3000 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x3000.1
      })(x3001))
    })(x3002)(x3002)
  }), t3007), t3016), t3024), t3025), t3026), fn(x3038 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3037 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3035 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3033 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3027 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x3028 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s3029 = @tactics.subgoal_then(x3027, x3028)
              fn(x3030 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s3029(x3030)
              }
            }
          })(x3033)(fn(x3031 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th_1 = x3031
            @simp.rewrite_tac(@list.List([th_1]))
          })
        })(((x3034 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x3034))(x3035))
      })((fn(x3036 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x3036.1
      })(x3037))
    })(x3038)(x3038)
  }), t3041), t3050), t3059), t3060), t3061), t3067), t3068), t3072), t3079), t3085), t3094), t3095), t3096), t3097), t3098), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3099), t3100), t3101), @class.cond_cases_tac), t3102), t3103), t3104), t3105), t3106)
  tan_powser_weak_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < abs(x) && abs(x) < pi / real_of_num(2) → sums((n : Num) => (if EVEN(n) { real_of_num(0) } else { real_of_num(2) * ((pow(real_of_num(2), n + 1) - real_of_num(1)) * (suminf((m : Num) => inv(pow(real_of_num(m + 1), n + 1))) / pow(pi, n + 1))) }) * pow(x, n), tan(x))"), t3107))
}

///|
let tan_powser_weak_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAN_POWSER_WEAK")

///|
/// `TAN_POWSER_WEAK`
pub fn tan_powser_weak() -> @kernel.Thm {
  tan_powser_weak_c.get()
}

///|
/// TAN_POWSER
fn step_56() -> Unit raise {
  let t3135 = @simp.simp_tac(@list.List([@realax.real_pow(), @analysis.real_mul_lzero(), @analysis.real_mul_rzero()]))
  let t3134 = @simp.rewrite_tac(@list.List([@arith.not_even(), @arith.odd_exists(), @realax.real_pow(), @theorems.left_imp_exists_thm()]))
  let t3133 = @tactics.undisch_tac(@term_syntax.parse_term("!EVEN((n : Num))"))
  let t3132 = @simp.asm_rewrite_tac(@list.List([@analysis.real_mul_lzero()]))
  let t3131 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((n : Num))"))
  let t3130 = @tactics.disch_then(fn(x3129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t3128 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3127 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3126 = @simp.rewrite_tac(@list.List([@analysis.sum()]))
  let t3121 = @simp.rewrite_tac(@list.List([@transc.tan_0()]))
  let t3120 = @tactics.disch_then(fn(x3117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3118 = @tactics.subst1_tac(x3117)
    fn(x3119 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3118(x3119)
    }
  })
  let t3116 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_nz())]))
  let t3115 = @tactics.pop_assum(fn(x3112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3113 = @tactics.mp_tac(x3112)
    fn(x3114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3113(x3114)
    }
  })
  let t3111 = @tactics.disch_then(fn(x3110 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t3109 = @simp.asm_simp_tac(@list.List([tan_powser_weak()]))
  let t3108 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < abs((x : Real))"))
  let t3136 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3108), t3109), t3111), t3115), t3116), t3120), t3121), fn(x3125 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl, w) = x3122
      let t3124 = @term_syntax.parse_term("0")
      @tactics.mp_tac(@bool.specl(@list.List([@equal.lhand(w), t3124]), @analysis.ser_0()))
    })(x3125)(x3125)
  }), t3126), t3127), t3128), t3130), t3131), t3132), t3133), t3134), t3135)
  tan_powser_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < pi / real_of_num(2) → sums((n : Num) => (if EVEN(n) { real_of_num(0) } else { real_of_num(2) * ((pow(real_of_num(2), n + 1) - real_of_num(1)) * (suminf((m : Num) => inv(pow(real_of_num(m + 1), n + 1))) / pow(pi, n + 1))) }) * pow(x, n), tan(x))"), t3136))
}

///|
let tan_powser_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAN_POWSER")

///|
/// `TAN_POWSER`
pub fn tan_powser() -> @kernel.Thm {
  tan_powser_c.get()
}

///|
/// 100/piseries.ml:2211
fn step_57() -> Unit raise {
  let t3143 = @simp.asm_rewrite_tac(@list.List([@poly.poly_diff_v1()]))
  let t3138 = @term_syntax.parse_term("(x : Real)")
  let t3139 = @term_syntax.parse_term("(l : Real)")
  let t3140 = @term_syntax.parse_term("poly(poly_diff((p : List[Real])), (f : (Real) -> Real)((x : Real)))")
  let t3141 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t3142 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => poly((p : List[Real]), x)"), t3141, t3140, t3139, t3138]), @analysis.diff_chain()))
  let t3137 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t3144 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3137), t3142), t3143)
  let th = @tactics.prove(@term_syntax.parse_term("diffl((f : (Real) -> Real), (l : Real), (x : Real)) → diffl((x : Real) => poly((p : List[Real]), f(x)), l * poly(poly_diff(p), f(x)), x)"), t3144)
  @transc.add_to_diff_net(th)
}

///|
/// DIFF_CHAIN_TAN
fn step_58() -> Unit raise {
  let t3177 = @simp.rewrite_tac(@list.List([@transc.sin_circle()]))
  let t3176 = @simp.once_rewrite_tac(@list.List([@realax.real_add_sym()]))
  let t3175 = @simp.asm_simp_tac(@list.List([@real.real_div_rmul(), @realax.real_mul_lid()]))
  let t3174 = @simp.rewrite_tac(@list.List([@real.real_add_rdistrib(), @equal.gsym(@real.real_pow_mul())]))
  let t3173 = @simp.rewrite_tac(@list.List([@real.real_pow2_abs()]))
  let t3172 = @simp.asm_simp_tac(@list.List([@real.real_pow_lt(), @equal.gsym(@real.real_abs_nz()), @real.real_eq_ldiv_eq()]))
  let t3171 = @simp.gen_rewrite_tac(fn(x3170 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x3164 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3165 = @equal.land_conv(x3164)
      fn(x3166 : @kernel.Term) -> @kernel.Thm raise {
        s3165(x3166)
      }
    })((fn(x3167 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3168 = @equal.rand_conv(x3167)
      fn(x3169 : @kernel.Term) -> @kernel.Thm raise {
        s3168(x3169)
      }
    })(x3170))
  }, @list.List([@equal.gsym(@real.real_pow2_abs())]))
  let t3163 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2()), @transc.sin_circle()]))
  let t3162 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - -(s : Real) * s == s * s + a"))]))
  let t3161 = @simp.rewrite_tac(@list.List([@poly.poly(), @analysis.real_mul_rid(), @analysis.real_mul_rzero(), @calc_int.real_add_rid(), @realax.real_add_lid()]))
  let t3160 = @simp.rewrite_tac(@list.List([@poly.poly_mul_v1()]))
  let t3159 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t3158 = @simp.asm_rewrite_tac(@list.List([]))
  let t3149 = @term_syntax.parse_term("(x : Real)")
  let t3145 = @simp.rewrite_tac(@list.List([@transc.tan()]))
  let t3178 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3145), fn(x3157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3156 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3154 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3153 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3152 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x3151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x3146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
                let s3147 = @tactics.mp_tac(x3146)
                fn(x3148 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                  s3147(x3148)
                }
              })(((x3150 : @kernel.Thm) => @bool.spec(t3149, x3150))(x3151))
            })(@transc.diff_conv(x3152))
          })(@equal.lhand(x3153))
        })(@kernel.rator(x3154))
      })((fn(x3155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x3155.1
      })(x3156))
    })(x3157)(x3157)
  }), t3158), t3159), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3160), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3161), t3162), t3163), t3171), t3172), t3173), t3174), t3175), t3176), t3177)
  diff_chain_tan_c.set(@tactics.prove(@term_syntax.parse_term("!(cos((x : Real)) == real_of_num(0)) → diffl((x : Real) => poly((p : List[Real]), tan(x)), poly(poly_mul([real_of_num(1), real_of_num(0), real_of_num(1)], poly_diff(p)), tan(x)), x)"), t3178))
}

///|
let diff_chain_tan_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIFF_CHAIN_TAN")

///|
/// `DIFF_CHAIN_TAN`
pub fn diff_chain_tan() -> @kernel.Thm {
  diff_chain_tan_c.get()
}

///|
/// tanpoly
fn step_59() -> Unit raise {
  let t3179 = @term_syntax.parse_term("(tanpoly : (Num) -> List[Real])(0) == [real_of_num(0), real_of_num(1)] && (∀ n : Num, tanpoly(SUC(n)) == poly_mul([real_of_num(1), real_of_num(0), real_of_num(1)], poly_diff(tanpoly(n))))")
  tanpoly_c.set(@recursion.new_recursive_definition(@nums.num_recursion())(t3179))
}

///|
let tanpoly_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("tanpoly")

///|
/// `tanpoly`
pub fn tanpoly() -> @kernel.Thm {
  tanpoly_c.get()
}

///|
/// TANPOLYS_RULE
fn step_60() -> Unit raise {
  let (pth1, pth2) = @bool.conj_pair(tanpoly())
  let base = @list.List([pth1])
  let rule : (@kernel.Thm) -> @kernel.Thm raise = @simp.gen_rewrite_rule(fn(x3180 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3181 = @equal.land_conv(x3180)
    fn(x3182 : @kernel.Term) -> @kernel.Thm raise {
      s3181(x3182)
    }
  }, @list.List([@equal.gsym(pth2)]))
  let poly_diff_tm = @term_syntax.parse_term("poly_diff")
  let poly_mul_tm = @term_syntax.parse_term("poly_mul([real_of_num(1), real_of_num(0), real_of_num(1)])")
  fn tanpolys(x3183 : Int64) -> @list.List[@kernel.Thm] raise {
    let n = x3183
    if (n < 0L) {
      @list.List([])
    } else {
      if (n == 0L) {
        base
      } else {
        let thl = tanpolys((n - 1L))
        let th1 = @equal.ap_term(poly_diff_tm, @lib.hd(thl))
        let th2 = @kernel.trans(th1, @poly.poly_diff_conv(@kernel.rand(@kernel.concl(th1))))
        let th3 = @equal.ap_term(poly_mul_tm, th2)
        let th4 = @kernel.trans(th3, @poly.poly_mul_conv(@kernel.rand(@kernel.concl(th3))))
        let th5 = rule(th4)
        let th6 = @equal.conv_rule(@equal.land_conv(@equal.rand_conv(@calc_num.num_suc_conv)), th5)
        thl.prepend(th6)
      }
    }
  }
  tanpolys_rule_c.set(fn(x3185 : Int64) -> @list.List[@kernel.Thm] raise {
    (fn(x3184 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
      @lib.rev(x3184)
    })(tanpolys(x3185))
  })
}

///|
let tanpolys_rule_c : @lib.Cell[(Int64) -> @list.List[@kernel.Thm] raise] = @lib.Cell::new("TANPOLYS_RULE")

///|
/// `TANPOLYS_RULE`
pub fn tanpolys_rule(x : Int64) -> @list.List[@kernel.Thm] raise {
  (tanpolys_rule_c.get())(x)
}

///|
/// TANPOLY_CONV
fn step_61() -> Unit raise {
  let tanpoly_tm = @term_syntax.parse_term("tanpoly")
  tanpoly_conv_c.set(fn(x3186 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x3186
    let (l, r) = @kernel.dest_comb(tm)
    if (l != tanpoly_tm) {
      raise Failure("TANPOLY_CONV")
    } else {
      @lib.last(tanpolys_rule(@nums.dest_small_numeral(r)))
    }
  })
}

///|
let tanpoly_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("TANPOLY_CONV")

///|
/// `TANPOLY_CONV`
pub fn tanpoly_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (tanpoly_conv_c.get())(x)
}

///|
/// tannumber
fn step_62() -> Unit raise {
  tannumber_c.set(@pair.new_definition(@term_syntax.parse_term("(tannumber : (Num) -> Real)((n : Num)) == poly(tanpoly(n), real_of_num(0))")))
}

///|
let tannumber_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("tannumber")

///|
/// `tannumber`
pub fn tannumber() -> @kernel.Thm {
  tannumber_c.get()
}

///|
let tannumbers_rule_c : @lib.Cell[(Int64) -> @list.List[@kernel.Thm] raise] = @lib.Cell::new("TANNUMBERS_RULE")

///|
/// `TANNUMBERS_RULE`
pub fn tannumbers_rule(x : Int64) -> @list.List[@kernel.Thm] raise {
  (tannumbers_rule_c.get())(x)
}

///|
let tannumber_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("TANNUMBER_CONV")

///|
/// `TANNUMBER_CONV`
pub fn tannumber_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (tannumber_conv_c.get())(x)
}

///|
/// TANNUMBERS_RULE, TANNUMBER_CONV
fn step_63() -> Unit raise {
  let t3187 = @simp.rewrite_tac(@list.List([@poly.poly(), @analysis.real_mul_lzero(), @calc_int.real_add_rid()]))
  let poly_0_thm = @tactics.prove(@term_syntax.parse_term("poly(NIL, real_of_num(0)) == real_of_num(0) && poly(CONS((h : Real), (t : List[Real])), real_of_num(0)) == h"), t3187)
  let poly_tm = @term_syntax.parse_term("poly")
  let zero_tm = @term_syntax.parse_term("real_of_num(0)")
  let tannumber_tm = @term_syntax.parse_term("tannumber")
  let depoly_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x3188 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x3188
  }, @list.List([poly_0_thm]))
  let tannumber_rule : (@kernel.Thm) -> @kernel.Thm raise = @simp.gen_rewrite_rule(fn(x3189 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3190 = @equal.land_conv(x3189)
    fn(x3191 : @kernel.Term) -> @kernel.Thm raise {
      s3190(x3191)
    }
  }, @list.List([@equal.gsym(tannumber())]))
  let process : (@kernel.Thm) -> @kernel.Thm raise = fn(x3192 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x3192
    let th1 = @equal.ap_thm(@equal.ap_term(poly_tm, th), zero_tm)
    let th2 = @kernel.trans(th1, depoly_conv(@kernel.rand(@kernel.concl(th1))))
    let th3 = tannumber_rule(th2)
    th3
  }
  let tannumbers_rule : (Int64) -> @list.List[@kernel.Thm] raise = fn(x3194 : Int64) -> @list.List[@kernel.Thm] raise {
    ((x3193 : @list.List[@kernel.Thm]) => @lib.map(process, x3193))(tanpolys_rule(x3194))
  }
  let tannumber_conv : (@kernel.Term) -> @kernel.Thm raise = fn(x3195 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x3195
    let (l, r) = @kernel.dest_comb(tm)
    if (l != tannumber_tm) {
      raise Failure("TANNUMBER_CONV")
    } else {
      process(@lib.last(tanpolys_rule(@nums.dest_small_numeral(r))))
    }
  }
  let (tannumbers_rule_1, tannumber_conv_1) = (tannumbers_rule, tannumber_conv)
  tannumbers_rule_c.set(tannumbers_rule_1)
  tannumber_conv_c.set(tannumber_conv_1)
}

///|
/// DIFF_CHAIN_TAN_TANPOLYS
fn step_64() -> Unit raise {
  let t3196 = @simp.rewrite_tac(@list.List([tanpoly(), diff_chain_tan()]))
  diff_chain_tan_tanpolys_c.set(@tactics.prove(@term_syntax.parse_term("!(cos((x : Real)) == real_of_num(0)) → diffl((x : Real) => poly(tanpoly((n : Num)), tan(x)), poly(tanpoly(SUC(n)), tan(x)), x)"), t3196))
}

///|
let diff_chain_tan_tanpolys_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIFF_CHAIN_TAN_TANPOLYS")

///|
/// `DIFF_CHAIN_TAN_TANPOLYS`
pub fn diff_chain_tan_tanpolys() -> @kernel.Thm {
  diff_chain_tan_tanpolys_c.get()
}

///|
/// 100/piseries.ml:2315
fn step_65() -> Unit raise {
  let t3203 = @simp.asm_simp_tac(@list.List([diff_chain_tan_tanpolys()]))
  let t3198 = @term_syntax.parse_term("(x : Real)")
  let t3199 = @term_syntax.parse_term("(l : Real)")
  let t3200 = @term_syntax.parse_term("poly(tanpoly(SUC((n : Num))), tan((f : (Real) -> Real)((x : Real))))")
  let t3201 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t3202 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => poly(tanpoly((n : Num)), tan(x))"), t3201, t3200, t3199, t3198]), @analysis.diff_chain()))
  let t3197 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t3204 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3197), t3202), t3203)
  let th = @tactics.prove(@term_syntax.parse_term("diffl((f : (Real) -> Real), (l : Real), (x : Real)) && !(cos(f(x)) == real_of_num(0)) → diffl((x : Real) => poly(tanpoly((n : Num)), tan(f(x))), l * poly(tanpoly(SUC(n)), tan(f(x))), x)"), t3204)
  @transc.add_to_diff_net(th)
}

///|
/// TERMDIFF_ALT
fn step_66() -> Unit raise {
  let t3237 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real) - (y : Real)) < (k : Real) - abs(x)"))
  let t3236 = @tactics.first_assum(@tactics.match_mp_tac)
  let t3235 = @tactics.match_mp_tac(@analysis.sum_uniq())
  let t3234 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) && (c : Real) == (d : Real) → a - b == c - d")))
  let t3233 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t3232 = @simp.asm_rewrite_tac(@list.List([@analysis.real_sub_lt()]))
  let t3231 = @tactics.exists_tac(@term_syntax.parse_term("(k : Real) - abs((x : Real))"))
  let t3229 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (k : Real)"))
  let t3228 = @simp.simp_tac(@list.List([@real.real_abs_div(), @calc_int.real_abs_num(), @real.real_lt_ldiv_eq(), @real.real_lt_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3226 = @tactics.first_assum(@tactics.match_mp_tac)
  let t3225 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Real) -> Real)((abs((x : Real)) + (k : Real)) / real_of_num(2))"))
  let t3227 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.summable()])), t3225), t3226), @tactics.all_tac])
  let t3224 = @tactics.exists_tac(@term_syntax.parse_term("(abs((x : Real)) + (k : Real)) / real_of_num(2)"))
  let t3223 = @tactics.match_mp_tac(@transc.termdiff_strong())
  let t3222 = @simp.asm_simp_tac(@list.List([]))
  let t3230 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.diff_sub()), t3222), t3223), t3224), @tactics.conj_tac), t3227), t3228), t3229), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3221 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t3220 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (f : (Real) -> Real)(x) - suminf((n : Num) => (c : (Num) -> Real)(n) * pow(x, n))"))
  let t3219 = @tactics.match_mp_tac(@analysis.diff_lconst())
  let t3218 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_0())]))
  let t3216 = @simp.asm_simp_tac(@list.List([]))
  let t3215 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Real) -> Real)((x : Real))"))
  let t3214 = @simp.rewrite_tac(@list.List([@analysis.summable()]))
  let t3213 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3212 = @tactics.match_mp_tac(@transc.termdiff_converges())
  let t3210 = @term_syntax.parse_term("(x : Real)")
  let t3211 = @tactics.spec_tac(@term_syntax.parse_term("(x : Real)"), t3210)
  let t3217 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (k : Real)")), t3211), t3212), t3213), t3214), t3215), t3216), @tactics.all_tac])
  let t3209 = @list.List([@tactics.all_tac, @simp.simp_tac(@list.List([@analysis.summable_sum()]))])
  let t3208 = @tactics.subgoal_then(@term_syntax.parse_term("summable((n : Num) => diffs((c : (Num) -> Real), n) * pow((x : Real), n)) && (f' : (Real) -> Real)(x) == suminf((n : Num) => diffs(c, n) * pow(x, n))"), fn(x3205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3206 = @tactics.mp_tac(x3205)
    fn(x3207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3206(x3207)
    }
  })
  let t3238 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3208), t3209), @tactics.conj_tac), t3217), t3218), t3219), t3220), t3221), @tactics.conj_tac), t3230), t3231), t3232), t3233), @tactics.disch_tac), t3234), @tactics.conj_tac), t3235), t3236), t3237), @calc_rat.real_arith_tac)
  termdiff_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ f' : (Real) -> Real, ∀ c : (Num) -> Real, ∀ k : Real, (∀ x : Real, abs(x) < k → sums((n : Num) => c(n) * pow(x, n), f(x))) → (∀ x : Real, abs(x) < k → diffl(f, f'(x), x)) → (∀ x : Real, abs(x) < k → sums((n : Num) => diffs(c, n) * pow(x, n), f'(x)))"), t3238))
}

///|
let termdiff_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERMDIFF_ALT")

///|
/// `TERMDIFF_ALT`
pub fn termdiff_alt() -> @kernel.Thm {
  termdiff_alt_c.get()
}

///|
/// TAN_DERIV_POWSER
fn step_67() -> Unit raise {
  let t3298 = @simp.simp_tac(@list.List([@analysis.real_lt_rmul_eq(), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith(), @transc.pi_pos()]))
  let t3297 = @simp.gen_rewrite_tac(fn(x3296 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x3290 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3291 = @equal.rand_conv(x3290)
      fn(x3292 : @kernel.Term) -> @kernel.Thm raise {
        s3291(x3292)
      }
    })((fn(x3293 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3294 = @equal.rand_conv(x3293)
      fn(x3295 : @kernel.Term) -> @kernel.Thm raise {
        s3294(x3295)
      }
    })(x3296))
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))]))
  let t3289 = @tactics.disch_then(@tactics.choose_then(fn(x3286 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3287 = @tactics.subst1_tac(x3286)
    fn(x3288 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3287(x3288)
    }
  }))
  let t3283 = @simp.gen_rewrite_rule(fn(x3282 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x3282
  }, @list.List([@arith.odd_exists()]))
  let t3285 = @tactics.first_x_assum(fn(x3284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3279 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3280 = @tactics.mp_tac(x3279)
      fn(x3281 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3280(x3281)
      }
    })(t3283(x3284))
  })
  let t3278 = @tactics.disch_then(fn(x3277 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t3276 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @real.real_le_div(), @analysis.real_lt_imp_le(), @transc.pi_pos(), @analysis.real_pos()]))
  let t3273 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == (a : Real) || x == -a → real_of_num(0) <= a → abs(x) == a")))
  let t3275 = @tactics.disch_then(fn(x3274 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3270 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3271 = @tactics.mp_tac(x3270)
      fn(x3272 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3271(x3272)
      }
    })(t3273(x3274))
  })
  let t3269 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3264 = @tactics.assume_tac(x3263)
    fn(x3265 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3264(x3265)
    }
  }, fn(x3266 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3267 = @tactics.mp_tac(x3266)
    fn(x3268 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3267(x3268)
    }
  }))
  let t3262 = @tactics.disch_then(@tactics.choose_then(fn(x3259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3260 = @tactics.mp_tac(x3259)
    fn(x3261 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3260(x3261)
    }
  }))
  let t3258 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) || a && (c : Bool)) == (a && (b || c))"))]))
  let t3257 = @simp.rewrite_tac(@list.List([@theorems.or_exists_thm(), @arith.not_even()]))
  let t3256 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t3255 = @tactics.conv_tac(@class.contrapos_conv)
  let t3254 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < pi / real_of_num(2)"))
  let t3253 = @simp.rewrite_tac(@list.List([@transc.cos_zero()]))
  let t3252 = @tactics.match_mp_tac(diff_chain_tan_tanpolys())
  let t3251 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3250 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3249 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t3248 = @simp.rewrite_tac(@list.List([@iter.iter()]))
  let t3245 = @drule.match_mp(termdiff_alt())
  let t3247 = @tactics.first_assum(fn(x3246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3243 = @tactics.mp_tac(x3242)
      fn(x3244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3243(x3244)
      }
    })(t3245(x3246))
  })
  let t3241 = @simp.asm_simp_tac(@list.List([tan_powser()]))
  let t3240 = @simp.rewrite_tac(@list.List([@realax.real_add_lid(), @calc_int.real_add_rid(), @analysis.real_mul_rzero(), @analysis.real_mul_rid()]))
  let t3239 = @simp.rewrite_tac(@list.List([@iter.iter(), tanpoly(), @poly.poly()]))
  let t3299 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3239), t3240), t3241), @tactics.all_tac])), t3247), t3248), t3249), t3250), t3251), @tactics.disch_tac), t3252), t3253), t3254), t3255), t3256), t3257), t3258), t3262), t3269), t3275), t3276), t3278), t3285), t3289), t3297), t3298), @int.arith_tac)
  tan_deriv_powser_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, abs(x) < pi / real_of_num(2) → sums((m : Num) => ITER(n, diffs, (i : Num) => if EVEN(i) { real_of_num(0) } else { real_of_num(2) * ((pow(real_of_num(2), i + 1) - real_of_num(1)) * (suminf((m : Num) => inv(pow(real_of_num(m + 1), i + 1))) / pow(pi, i + 1))) }, m) * pow(x, m), poly(tanpoly(n), tan(x)))"), t3299))
}

///|
let tan_deriv_powser_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAN_DERIV_POWSER")

///|
/// `TAN_DERIV_POWSER`
pub fn tan_deriv_powser() -> @kernel.Thm {
  tan_deriv_powser_c.get()
}

///|
/// ITER_DIFFS_LEMMA
fn step_68() -> Unit raise {
  let t3300 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), @real.real_mul_ac()]))
  let t3301 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@iter.iter_alt(), @transc.diffs(), @arith.fact(), @realax.real_mul_lid()]))), t3300)
  iter_diffs_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ c : (Num) -> Real, ITER(n, diffs, c, 0) == real_of_num(FACT(n)) * c(n)"), t3301))
}

///|
let iter_diffs_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ITER_DIFFS_LEMMA")

///|
/// `ITER_DIFFS_LEMMA`
pub fn iter_diffs_lemma() -> @kernel.Thm {
  iter_diffs_lemma_c.get()
}

///|
/// TANNUMBER_HARMONICSUMS
fn step_69() -> Unit raise {
  let t3326 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t3325 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.not_odd())]))
  let t3324 = @simp.rewrite_tac(@list.List([iter_diffs_lemma(), @analysis.real_mul_rid()]))
  let t3323 = @tactics.disch_then(fn(x3322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3320 = @tactics.subst1_tac(x3319)
      fn(x3321 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3320(x3321)
      }
    })(@equal.sym(x3322))
  })
  let t3316 = @drule.match_mp(@analysis.ser_uniq())
  let t3318 = @tactics.disch_then(fn(x3317 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3314 = @tactics.mp_tac(x3313)
      fn(x3315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3314(x3315)
      }
    })(t3316(x3317))
  })
  let t3312 = @simp.once_rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t3311 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rzero(), @realax.real_pow()]))
  let t3309 = @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) → !(n == 0)"))
  let t3310 = @simp.simp_tac(@list.List([@bool.eq_imp_rule(@bool.spec_all(@real.real_pow_eq_0())).1, t3309]))
  let t3308 = @simp.rewrite_tac(@list.List([@analysis.sum_1()]))
  let t3306 = @term_syntax.parse_term("1")
  let t3307 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Num) => ITER((n : Num), diffs, (i : Num) => if EVEN(i) { real_of_num(0) } else { real_of_num(2) * ((pow(real_of_num(2), i + 1) - real_of_num(1)) * (suminf((m : Num) => inv(pow(real_of_num(m + 1), i + 1))) / pow(pi, i + 1))) }, m) * pow(real_of_num(0), m)"), t3306]), @analysis.ser_0()))
  let t3305 = @simp.rewrite_tac(@list.List([@transc.tan_0(), @equal.gsym(tannumber())]))
  let t3304 = @simp.simp_tac(@list.List([@calc_int.real_abs_num(), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith(), @transc.pi_pos()]))
  let t3302 = @term_syntax.parse_term("real_of_num(0)")
  let t3303 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t3302]), tan_deriv_powser()))
  let t3327 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3303), t3304), t3305), t3307), t3308), t3310), t3311), t3312), t3318), t3323), t3324), t3325), t3326)
  tannumber_harmonicsums_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ODD(n) → real_of_num(2) * ((pow(real_of_num(2), n + 1) - real_of_num(1)) * (real_of_num(FACT(n)) * (suminf((m : Num) => inv(pow(real_of_num(m + 1), n + 1))) / pow(pi, n + 1)))) == tannumber(n)"), t3327))
}

///|
let tannumber_harmonicsums_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TANNUMBER_HARMONICSUMS")

///|
/// `TANNUMBER_HARMONICSUMS`
pub fn tannumber_harmonicsums() -> @kernel.Thm {
  tannumber_harmonicsums_c.get()
}

///|
/// HARMONICSUMS_TANNUMBER
fn step_70() -> Unit raise {
  let t3345 = @simp.rewrite_tac(@list.List([real_pow2_clauses(), @arith.add_eq_0(), @calc_num.arith_eq()]))
  let t3344 = @simp.rewrite_tac(@list.List([@analysis.real_sub_lt()]))
  let t3343 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @arith.fact_lt()]))
  let t3342 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t3341 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @calc_num.arith()]))
  let t3340 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t3339 = @tactics.match_mp_tac(@analysis.real_lt_imp_nz())
  let t3338 = @tactics.match_mp_tac(@real.real_div_lmul())
  let t3337 = @tactics.conv_tac(@equal.sym_conv)
  let t3336 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t3334 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) * (d : Real) == a * (b * c * d)")
  let t3335 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t3334)]))
  let t3333 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t3331 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * (d : Real))) == a * (c * b) * d")
  let t3332 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t3331)]))
  let t3330 = @simp.rewrite_tac(@list.List([@arith.add1()]))
  let t3329 = @simp.simp_tac(@list.List([@equal.gsym(tannumber_harmonicsums())]))
  let t3328 = @simp.rewrite_tac(@list.List([@analysis.suc_sub1()]))
  let t3346 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@nums.not_suc(), @arith.even(), @arith.not_even()]))), t3328), t3329), t3330), t3332), t3333), @tactics.disch_tac), t3335), t3336), t3337), t3338), t3339), t3340), t3341), t3342), t3343), t3344), t3345)
  harmonicsums_tannumber_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, EVEN(n) && !(n == 0) → suminf((m : Num) => inv(pow(real_of_num(m + 1), n))) / pow(pi, n) == tannumber(n - 1) / (real_of_num(2) * (real_of_num(FACT(n - 1)) * (pow(real_of_num(2), n) - real_of_num(1))))"), t3346))
}

///|
let harmonicsums_tannumber_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HARMONICSUMS_TANNUMBER")

///|
/// `HARMONICSUMS_TANNUMBER`
pub fn harmonicsums_tannumber() -> @kernel.Thm {
  harmonicsums_tannumber_c.get()
}

///|
/// ODD_POLY_DIFF
fn step_71() -> Unit raise {
  let t3375 = @simp.rewrite_tac(@list.List([]))
  let t3366 = @term_syntax.parse_term("-(x : Real)")
  let t3362 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3361 = @simp.rewrite_tac(@list.List([@poly.poly_diff_v1(), @calc_int.real_mul_rneg(), @analysis.real_mul_rid(), @analysis.real_neg_neg()]))
  let t3357 = @term_syntax.parse_term("-(x : Real)")
  let t3358 = @term_syntax.parse_term("-real_of_num(1)")
  let t3359 = @term_syntax.parse_term("poly(poly_diff((p : List[Real])), (x : Real))")
  let t3360 = @term_syntax.parse_term("(x : Real) => -x")
  let t3376 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => poly((p : List[Real]), x)"), t3360, t3359, t3358, t3357]), @analysis.diff_chain())), t3361), t3362), fn(x3374 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3373 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3371 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3370 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3369 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x3368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x3363 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
                let s3364 = @tactics.mp_tac(x3363)
                fn(x3365 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                  s3364(x3365)
                }
              })(((x3367 : @kernel.Thm) => @bool.spec(t3366, x3367))(x3368))
            })(@transc.diff_conv(x3369))
          })(@equal.lhand(x3370))
        })(@kernel.rator(x3371))
      })((fn(x3372 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x3372.1
      })(x3373))
    })(x3374)(x3374)
  }), t3375)
  let t3356 = @simp.rewrite_tac(@list.List([@equal.conv_rule(@equal.once_depth_conv(@class.eta_conv), @poly.poly_diff_v1())]))
  let t3377 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x3355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3354 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3350 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          let s3351 = @tactics.subst1_tac(x3350)
          fn(x3352 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
            s3351(x3352)
          }
        })(@equal.sym(x3353))
      })(@analysis.half_mk_abs(x3354))
    })(@equal.gsym(x3355))
  }), t3356), t3376])
  let t3349 = @tactics.exists_tac(@term_syntax.parse_term("-(x : Real)"))
  let t3348 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => poly((p : List[Real]), -x)"))
  let t3347 = @tactics.match_mp_tac(@analysis.diff_uniq())
  let t3378 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3347), t3348), t3349), @tactics.conj_tac), t3377)
  odd_poly_diff_c.set(@tactics.prove(@term_syntax.parse_term("(∀ x : Real, poly((p : List[Real]), -x) == poly(p, x)) → (∀ x : Real, poly(poly_diff(p), -x) == -poly(poly_diff(p), x))"), t3378))
}

///|
let odd_poly_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ODD_POLY_DIFF")

///|
/// `ODD_POLY_DIFF`
pub fn odd_poly_diff() -> @kernel.Thm {
  odd_poly_diff_c.get()
}

///|
/// EVEN_POLY_DIFF
fn step_72() -> Unit raise {
  let t3420 = @simp.rewrite_tac(@list.List([]))
  let t3411 = @term_syntax.parse_term("-(x : Real)")
  let t3407 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3406 = @simp.rewrite_tac(@list.List([@poly.poly_diff_v1(), @calc_int.real_mul_rneg(), @analysis.real_mul_rid(), @analysis.real_neg_neg()]))
  let t3401 = @term_syntax.parse_term("-(x : Real)")
  let t3402 = @term_syntax.parse_term("-real_of_num(1)")
  let t3403 = @term_syntax.parse_term("poly(poly_diff((p : List[Real])), (x : Real))")
  let t3404 = @term_syntax.parse_term("(x : Real) => -x")
  let t3405 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => poly((p : List[Real]), x)"), t3404, t3403, t3402, t3401]), @analysis.diff_chain()))
  let t3400 = @tactics.match_mp_tac(@analysis.diff_neg())
  let t3399 = @simp.gen_rewrite_tac(fn(x3396 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3397 = @equal.land_conv(x3396)
    fn(x3398 : @kernel.Term) -> @kernel.Thm raise {
      s3397(x3398)
    }
  }, @list.List([@equal.gsym(@analysis.real_neg_neg())]))
  let t3395 = @simp.rewrite_tac(@list.List([]))
  let t3394 = @tactics.disch_then(fn(x3393 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3392 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3389 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s3390 = @tactics.subst1_tac(x3389)
        fn(x3391 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3390(x3391)
        }
      })(@analysis.half_mk_abs(x3392))
    })(@equal.gsym(x3393))
  })
  let t3386 = @simp.once_rewrite_rule(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == -(b : Real)) == (-a == b)"))]))
  let t3388 = @tactics.first_assum(fn(x3387 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3383 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3384 = @tactics.mp_tac(x3383)
      fn(x3385 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3384(x3385)
      }
    })(t3386(x3387))
  })
  let t3382 = @simp.rewrite_tac(@list.List([@poly.poly_diff_v1()]))
  let t3381 = @tactics.exists_tac(@term_syntax.parse_term("-(x : Real)"))
  let t3380 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => poly((p : List[Real]), x)"))
  let t3379 = @tactics.match_mp_tac(@analysis.diff_uniq())
  let t3421 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3379), t3380), t3381), t3382), t3388), t3394), t3395), t3399), t3400), t3405), t3406), t3407), fn(x3419 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3418 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3416 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3415 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3414 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x3413 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x3408 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
                let s3409 = @tactics.mp_tac(x3408)
                fn(x3410 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                  s3409(x3410)
                }
              })(((x3412 : @kernel.Thm) => @bool.spec(t3411, x3412))(x3413))
            })(@transc.diff_conv(x3414))
          })(@equal.lhand(x3415))
        })(@kernel.rator(x3416))
      })((fn(x3417 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x3417.1
      })(x3418))
    })(x3419)(x3419)
  }), t3420)
  even_poly_diff_c.set(@tactics.prove(@term_syntax.parse_term("(∀ x : Real, poly((p : List[Real]), -x) == -poly(p, x)) → (∀ x : Real, poly(poly_diff(p), -x) == poly(poly_diff(p), x))"), t3421))
}

///|
let even_poly_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EVEN_POLY_DIFF")

///|
/// `EVEN_POLY_DIFF`
pub fn even_poly_diff() -> @kernel.Thm {
  even_poly_diff_c.get()
}

///|
/// TANPOLY_ODD_EVEN
fn step_73() -> Unit raise {
  let t3435 = @simp.rewrite_tac(@list.List([@poly.poly()]))
  let t3434 = @tactics.try_tac(@tactics.ap_term_tac)
  let t3433 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_rneg()]))
  let t3432 = @simp.asm_simp_tac(@list.List([tanpoly(), @poly.poly_mul_v1(), odd_poly_diff(), even_poly_diff()]))
  let t3431 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3430 = @simp.asm_rewrite_tac(@list.List([]))
  let t3429 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((n : Num))"))
  let t3428 = @simp.rewrite_tac(@list.List([@arith.even()]))
  let t3427 = @tactics.pop_assum(fn(x3424 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3425 = @tactics.mp_tac(x3424)
    fn(x3426 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3425(x3426)
    }
  })
  let t3423 = @simp.rewrite_tac(@list.List([@poly.poly()]))
  let t3422 = @tactics.conv_tac(@equal.once_depth_conv(@poly.poly_diff_conv))
  let t3436 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.even(), tanpoly()])), t3422), t3423), @calc_rat.real_arith_tac), @tactics.all_tac])), t3427), t3428), t3429), t3430), t3431), t3432), t3433), t3434), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3435), @calc_rat.real_arith_tac)
  tanpoly_odd_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, poly(tanpoly(n), -x) == (if EVEN(n) { -poly(tanpoly(n), x) } else { poly(tanpoly(n), x) })"), t3436))
}

///|
let tanpoly_odd_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TANPOLY_ODD_EVEN")

///|
/// `TANPOLY_ODD_EVEN`
pub fn tanpoly_odd_even() -> @kernel.Thm {
  tanpoly_odd_even_c.get()
}

///|
/// TANNUMBER_EVEN
fn step_74() -> Unit raise {
  let t3447 = @simp.asm_simp_tac(@list.List([tanpoly_odd_even()]))
  let t3446 = @simp.gen_rewrite_tac(fn(x3445 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x3439 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3440 = @equal.land_conv(x3439)
      fn(x3441 : @kernel.Term) -> @kernel.Thm raise {
        s3440(x3441)
      }
    })((fn(x3442 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3443 = @equal.rand_conv(x3442)
      fn(x3444 : @kernel.Term) -> @kernel.Thm raise {
        s3443(x3444)
      }
    })(x3445))
  }, @list.List([@equal.gsym(@analysis.real_neg_0())]))
  let t3438 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == -x → x == real_of_num(0)")))
  let t3437 = @simp.rewrite_tac(@list.List([tannumber()]))
  let t3448 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3437), t3438), t3446), t3447)
  tannumber_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, EVEN(n) → tannumber(n) == real_of_num(0)"), t3448))
}

///|
let tannumber_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TANNUMBER_EVEN")

///|
/// `TANNUMBER_EVEN`
pub fn tannumber_even() -> @kernel.Thm {
  tannumber_even_c.get()
}

///|
/// TAYLOR_TAN_CONVERGES
fn step_75() -> Unit raise {
  let t3469 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) < (x : Real) → !(x - real_of_num(1) == real_of_num(0))")), real_pow2_clauses(), @arith.add_eq_0(), @calc_num.arith_eq()]))
  let t3468 = @tactics.match_mp_tac(@analysis.real_mul_rinv())
  let t3467 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t3466 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3465 = @simp.gen_rewrite_tac(fn(x3462 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3463 = @equal.rand_conv(x3462)
    fn(x3464 : @kernel.Term) -> @kernel.Thm raise {
      s3463(x3464)
    }
  }, @list.List([@equal.gsym(@analysis.real_mul_rid())]))
  let t3460 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * ((a' : Real) * ((d : Real) * ((b' : Real) * (e : Real)))))) == c * (d * e) * (a * a' * (b * b'))")
  let t3461 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t3460)]))
  let t3459 = @simp.rewrite_tac(@list.List([@arith.add_sub(), @realax.real_div(), @real.real_inv_mul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3458 = @simp.asm_simp_tac(@list.List([harmonicsums_tannumber(), @arith.even_add(), @calc_num.arith(), @arith.add_eq_0()]))
  let t3457 = @list.List([@simp.asm_simp_tac(@list.List([@realax.real_div(), tannumber_even(), @analysis.real_mul_lzero(), @analysis.real_mul_rzero()])), @tactics.all_tac])
  let t3456 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3455 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t3454 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t3452 = @drule.match_mp(tan_powser())
  let t3470 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x3453 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3449 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3450 = @tactics.mp_tac(x3449)
      fn(x3451 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3450(x3451)
      }
    })(t3452(x3453))
  })), t3454), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3455), t3456), @class.cond_cases_tac), t3457), t3458), t3459), t3461), t3465), @tactics.ap_term_tac), t3466), t3467), t3468), t3469)
  taylor_tan_converges_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < pi / real_of_num(2) → sums((n : Num) => tannumber(n) / real_of_num(FACT(n)) * pow(x, n), tan(x))"), t3470))
}

///|
let taylor_tan_converges_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_TAN_CONVERGES")

///|
/// `TAYLOR_TAN_CONVERGES`
pub fn taylor_tan_converges() -> @kernel.Thm {
  taylor_tan_converges_c.get()
}

///|
/// TAYLOR_X_COT_CONVERGES
fn step_76() -> Unit raise {
  let t3508 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_inv_neg()), @analysis.real_neg_sub(), @realax.real_mul_lid()]))
  let t3507 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3506 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(2) * ((x : Real) * ((y : Real) * ((z : Real) * (a : Real)))) == real_of_num(2) * y * (x * (-a * z))"))]))
  let t3505 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3504 = @simp.asm_simp_tac(@list.List([harmonicsums_tannumber(), @equal.gsym(@arith.not_odd())]))
  let t3502 = @simp.rewrite_tac(@list.List([@arith.odd(), @arith.not_odd()]))
  let t3501 = @tactics.disch_then(fn(x3492 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x3492
    @simp.gen_rewrite_tac(fn(x3500 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x3494 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s3495 = @equal.land_conv(x3494)
        fn(x3496 : @kernel.Term) -> @kernel.Thm raise {
          s3495(x3496)
        }
      })((fn(x3497 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s3498 = @equal.rand_conv(x3497)
        fn(x3499 : @kernel.Term) -> @kernel.Thm raise {
          s3498(x3499)
        }
      })(x3500))
    }, @list.List([th_1]))
  })
  let t3491 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) == 0)")), @int.arith_tac), @tactics.all_tac])
  let t3490 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == SUC(n - 1)"), fn(x3487 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3488 = @tactics.mp_tac(x3487)
    fn(x3489 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3488(x3489)
    }
  })
  let t3486 = @tactics.undisch_tac(@term_syntax.parse_term("ODD((n : Num))"))
  let t3485 = @tactics.match_mp_tac(tannumber_even())
  let t3503 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("tannumber((n : Num) - 1) == real_of_num(0)"), fn(x3483 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3483
    @simp.simp_tac(@list.List([th, @realax.real_div(), @analysis.real_mul_lzero(), @analysis.real_mul_rzero()]))
  }), t3485), t3486), t3490), t3491), t3501), t3502), @tactics.all_tac])
  let t3482 = @simp.asm_rewrite_tac(@list.List([]))
  let t3481 = @class.asm_cases_tac(@term_syntax.parse_term("ODD((n : Num))"))
  let t3480 = @simp.asm_rewrite_tac(@list.List([]))
  let t3479 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t3478 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3477 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t3476 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t3474 = @drule.match_mp(cot_x_powser())
  let t3509 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x3475 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3471 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3472 = @tactics.mp_tac(x3471)
      fn(x3473 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3472(x3473)
      }
    })(t3474(x3475))
  })), t3476), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3477), t3478), t3479), t3480), t3481), t3482), t3503), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3504), t3505), t3506), t3507), t3508)
  taylor_x_cot_converges_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < abs(x) && abs(x) < pi → sums((n : Num) => (if n == 0 { real_of_num(1) } else { tannumber(n - 1) / ((real_of_num(1) - pow(real_of_num(2), n)) * real_of_num(FACT(n - 1))) }) * pow(x, n), x * cot(x))"), t3509))
}

///|
let taylor_x_cot_converges_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_X_COT_CONVERGES")

///|
/// `TAYLOR_X_COT_CONVERGES`
pub fn taylor_x_cot_converges() -> @kernel.Thm {
  taylor_x_cot_converges_c.get()
}

///|
/// TANNUMBER_BOUND
fn step_77() -> Unit raise {
  let t3606 = @simp.rewrite_tac(@list.List([real_pow2_clauses()]))
  let t3605 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → abs(x - real_of_num(1)) <= x")))
  let t3604 = @simp.simp_tac(@list.List([@real.real_le_inv_eq(), @real.real_pow_lt(), @analysis.real_lt_imp_le(), @transc.pi_pos()]))
  let t3603 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t3602 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_abs())]))
  let t3601 = @simp.simp_tac(@list.List([@realax.real_abs(), @transc.pi_pos(), @analysis.real_lt_imp_le()]))
  let t3600 = @simp.rewrite_tac(@list.List([@real.real_abs_inv(), @real.real_abs_pow()]))
  let t3599 = @simp.once_rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t3598 = @simp.rewrite_tac(@list.List([@real.real_pow_mul(), @real.real_pow_inv()]))
  let t3597 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t3596 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t3595 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num()]))
  let t3594 = @simp.once_rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t3589 = @simp.rewrite_tac(@list.List([summable_inverse_squares_lemma()]))
  let t3588 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3590 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.summable()])), t3588), t3589)
  let t3587 = @simp.rewrite_tac(@list.List([@arith.le_refl()]))
  let t3586 = @tactics.match_mp_tac(summable_inverse_powers())
  let t3585 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.right_imp_forall_thm()]))(@analysis.ser_offset()))
  let t3584 = @tactics.exists_tac(@term_syntax.parse_term("suminf((n : Num) => inv(pow(real_of_num(n + 1), 2))) - sum((0, 1), (n : Num) => inv(pow(real_of_num(n + 1), 2)))"))
  let t3591 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.summable()])), t3584), t3585), t3586), t3587)
  let t3583 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t3582 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t3581 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @analysis.real_pos()]))
  let t3580 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t3579 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @real.real_inv_mul(), @real.real_abs_inv(), @calc_int.real_abs_num(), @real.real_abs_mul()]))
  let t3578 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 + 1 == n + 2"))]))
  let t3577 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t3592 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t3577), t3578), t3579), t3580), t3581), t3582), t3583), @int.arith_tac), t3591, t3590])
  let t3576 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3575 = @tactics.match_mp_tac(@analysis.ser_le())
  let t3574 = @tactics.subst1_tac(@drule.match_mp(@analysis.sum_uniq())(summable_inverse_squares_lemma()))
  let t3573 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) + (x : Real) <= real_of_num(2)) == (x <= real_of_num(1))"))]))
  let t3572 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3571 = @simp.rewrite_tac(@list.List([@analysis.sum_1(), @arith.add_clauses()]))
  let t3569 = @simp.rewrite_tac(@list.List([@arith.le_refl()]))
  let t3568 = @tactics.match_mp_tac(summable_inverse_powers())
  let t3567 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.right_imp_forall_thm()]))(@analysis.ser_offset()))
  let t3566 = @tactics.exists_tac(@term_syntax.parse_term("suminf((n : Num) => inv(pow(real_of_num(n + 1), 2))) - sum((0, 1), (n : Num) => inv(pow(real_of_num(n + 1), 2)))"))
  let t3565 = @simp.rewrite_tac(@list.List([@analysis.summable()]))
  let t3564 = @tactics.match_mp_tac(@analysis.ser_offset_rev())
  let t3563 = @tactics.match_mp_tac(@analysis.sum_uniq())
  let t3570 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(y : Real) == (x : Real) → x <= y"))), t3563), t3564), t3565), t3566), t3567), t3568), t3569), @tactics.all_tac])
  let t3562 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, 1), (n : Num) => inv(pow(real_of_num(n + 1), 2))) + suminf((n : Num) => inv(pow(real_of_num(n + 1 + 1), 2)))"))
  let t3561 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3556 = @simp.rewrite_tac(@list.List([@arith.le_refl()]))
  let t3557 = @tactics.then_tac(@tactics.match_mp_tac(summable_inverse_powers()), t3556)
  let t3555 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3554 = @simp.simp_tac(@list.List([@arith.odd_exists(), @theorems.left_imp_exists_thm()]))
  let t3553 = @tactics.undisch_tac(@term_syntax.parse_term("ODD((n : Num))"))
  let t3558 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(summable_inverse_powers()), t3553), t3554), t3555), @int.arith_tac)
  let t3552 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3551 = @simp.simp_tac(@list.List([@arith.odd_exists(), @theorems.left_imp_exists_thm()]))
  let t3550 = @tactics.undisch_tac(@term_syntax.parse_term("ODD((n : Num))"))
  let t3549 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t3548 = @tactics.match_mp_tac(@real.real_pow_mono())
  let t3547 = @simp.simp_tac(@list.List([@real.real_pow_lt(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("0 < (n : Num) + 1"))]))
  let t3546 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t3559 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([]))), t3546), t3547), t3548), t3549), t3550), t3551), t3552), @int.arith_tac), t3558, t3557])
  let t3545 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3560 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@analysis.ser_le()), t3545), t3559), @tactics.all_tac])
  let t3544 = @tactics.exists_tac(@term_syntax.parse_term("suminf((m : Num) => inv(pow(real_of_num(m + 1), 2)))"))
  let t3543 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3542 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= (c : Real) → (a : Real) <= b → a <= c")))
  let t3540 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3539 = @simp.simp_tac(@list.List([@arith.odd_exists(), @theorems.left_imp_exists_thm()]))
  let t3538 = @tactics.undisch_tac(@term_syntax.parse_term("ODD((n : Num))"))
  let t3541 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(summable_inverse_powers()), t3538), t3539), t3540), @int.arith_tac), @tactics.all_tac])
  let t3525 = @simp.rewrite_tac(@list.List([@real.real_abs_inv(), @calc_int.real_abs_num(), @real.real_abs_pow()]))
  let t3524 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num) => inv(pow(real_of_num(m + 1), (n : Num) + 1))"), @analysis.ser_abs()))
  let t3523 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) * (x : Real) <= real_of_num(4)) == (x <= real_of_num(2))"))]))
  let t3593 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul(), @calc_int.real_abs_num()])), t3523), t3524), t3525), fn(x3537 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3534 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3532 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3526 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x3527 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s3528 = @tactics.subgoal_then(x3526, x3527)
              fn(x3529 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s3528(x3529)
              }
            }
          })(x3532)(fn(x3530 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x3530
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x3533 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x3533))(x3534))
      })((fn(x3535 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x3535.1
      })(x3536))
    })(x3537)(x3537)
  }), t3541), t3542), t3543), t3544), @tactics.conj_tac), t3560), t3561), t3562), @tactics.conj_tac), t3570), t3571), t3572), t3573), t3574), t3575), t3576), t3592), @tactics.all_tac])
  let t3522 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3521 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t3520 = @simp.once_rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t3518 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * ((d : Real) * (e : Real)))) == a * d * (c * (b * e))")
  let t3519 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t3518)]))
  let t3517 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3514 = @simp.basic_ss(@list.List([]))
  let t3516 = (fn(x3511 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3512 = @tactics.conv_tac(x3511)
    fn(x3513 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3512(x3513)
    }
  })(((x3515 : @list.List[@kernel.Thm]) => @simp.gen_simplify_conv(@simp.top_depth_sqconv, t3514, 5, x3515))(@list.List([@calc_int.real_abs_num(), @analysis.real_le_mul(), @real.real_pow_le(), @analysis.real_pos(), @real.real_le_div(), @transc.pi_pos(), @analysis.real_lt_imp_le()])))
  let t3510 = @simp.asm_simp_tac(@list.List([tannumber_even(), @equal.gsym(tannumber_harmonicsums())]))
  let t3607 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disj_cases_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @arith.even_or_odd()))), t3510), t3516), t3517), t3519), t3520), t3521), t3522), @tactics.conj_tac), t3593), t3594), t3595), t3596), t3597), t3598), t3599), t3600), t3601), t3602), t3603), t3604), t3605), t3606)
  tannumber_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, abs(tannumber(n)) <= real_of_num(4) * (real_of_num(FACT(n)) * pow(real_of_num(2) / pi, n + 1))"), t3607))
}

///|
let tannumber_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TANNUMBER_BOUND")

///|
/// `TANNUMBER_BOUND`
pub fn tannumber_bound() -> @kernel.Thm {
  tannumber_bound_c.get()
}

///|
/// HARMONIC_SUMS
fn step_78() -> Unit raise {
  let t3628 = @simp.rewrite_tac(@list.List([@arith.mult_eq_0(), @arith.add_eq_0(), @calc_num.arith(), @arith.even_mult()]))
  let t3627 = @tactics.match_mp_tac(harmonicsums_tannumber())
  let t3625 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == a * (c * b)")
  let t3626 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t3625)]))
  let t3624 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + 1 == 2 * (n + 1) - 1"))]))
  let t3623 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_eq_ldiv_eq()), @real.real_pow_lt(), @transc.pi_pos()]))
  let t3622 = @simp.gen_rewrite_tac(fn(x3619 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3620 = @equal.rand_conv(x3619)
    fn(x3621 : @kernel.Term) -> @kernel.Thm raise {
      s3620(x3621)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t3618 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t3615 = @drule.match_mp(@analysis.summable_sum())
  let t3617 = @tactics.disch_then(fn(x3616 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3612 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3613 = @tactics.mp_tac(x3612)
      fn(x3614 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3613(x3614)
      }
    })(t3615(x3616))
  })
  let t3611 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(summable_inverse_powers()), @int.arith_tac), @tactics.all_tac])
  let t3629 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("summable((m : Num) => inv(pow(real_of_num(m + 1), 2 * ((n : Num) + 1))))"), fn(x3608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3609 = @tactics.mp_tac(x3608)
    fn(x3610 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3609(x3610)
    }
  })), t3611), t3617), t3618), @tactics.ap_term_tac), t3622), t3623), t3624), t3626), t3627), t3628)
  harmonic_sums_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, sums((m : Num) => inv(pow(real_of_num(m + 1), 2 * (n + 1))), pow(pi, 2 * (n + 1)) * (tannumber(2 * n + 1) / (real_of_num(2) * ((pow(real_of_num(2), 2 * (n + 1)) - real_of_num(1)) * real_of_num(FACT(2 * n + 1))))))"), t3629))
}

///|
let harmonic_sums_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HARMONIC_SUMS")

///|
/// `HARMONIC_SUMS`
pub fn harmonic_sums() -> @kernel.Thm {
  harmonic_sums_c.get()
}

///|
/// mk_harmonic
fn step_79() -> Unit raise {
  let t3630 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let pth = @tactics.prove(@term_syntax.parse_term("(x : Real) * (real_of_num(1) / (n : Real)) == x / n"), t3630)
  let t3634 = @equal.try_conv(@simp.gen_rewrite_conv(fn(x3631 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3632 = @equal.rand_conv(x3631)
    fn(x3633 : @kernel.Term) -> @kernel.Thm raise {
      s3632(x3633)
    }
  }, @list.List([pth])))
  let final_rule : (@kernel.Thm) -> @kernel.Thm raise = (x3635 : @kernel.Thm) => @equal.conv_rule(t3634, x3635)
  mk_harmonic_c.set(fn(x3636 : Int64) -> @kernel.Thm raise {
    let n = x3636
    let th1 = @bool.spec(@nums.mk_small_numeral(@lib.div_int64((n - 1L), 2L)), harmonic_sums())
    let th2 = @equal.conv_rule(@calc_num.num_reduce_conv, th1)
    let th3 = @equal.conv_rule(@equal.once_depth_conv(tannumber_conv), th2)
    let th4 = @equal.conv_rule(@calc_rat.real_rat_reduce_conv, th3)
    final_rule(th4)
  })
}

///|
let mk_harmonic_c : @lib.Cell[(Int64) -> @kernel.Thm raise] = @lib.Cell::new("mk_harmonic")

///|
/// `mk_harmonic`
pub fn mk_harmonic(x : Int64) -> @kernel.Thm raise {
  (mk_harmonic_c.get())(x)
}

///|
/// 100/piseries.ml:2693
fn step_80() -> Unit raise {
  ignore(@lib.map(fn(x3637 : Int64) -> @kernel.Thm raise {
    let n = x3637
    @lib.time(mk_harmonic, (2L * n))
  }, @lib.range(0L, 8L)))
}

///|
/// EULER_HARMONIC_SUM
fn step_81() -> Unit raise {
  euler_harmonic_sum_c.set(mk_harmonic(2L))
}

///|
let euler_harmonic_sum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULER_HARMONIC_SUM")

///|
/// `EULER_HARMONIC_SUM`
pub fn euler_harmonic_sum() -> @kernel.Thm {
  euler_harmonic_sum_c.get()
}

///|
/// TAYLOR_TAN_BOUND_GENERAL
fn step_82() -> Unit raise {
  let t3829 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3828 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) <= (a : Real) → abs((p : Real) - a) <= e → b <= p")))
  let t3827 = @tactics.mp_tac(pi_approx_25_bits())
  let t3826 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @calc_num.arith()]))
  let t3825 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t3824 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t3823 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t3822 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t3821 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3820 = @simp.simp_tac(@list.List([@real.real_le_div(), @analysis.real_pos(), @analysis.real_lt_imp_le(), @transc.pi_pos()]))
  let t3819 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3818 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t3817 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (real_of_num(1) - (a : Real)) * real_of_num(1) → a <= abs(real_of_num(1) - x)")))
  let t3816 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3815 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t3814 = @simp.gen_rewrite_tac(fn(x3811 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3812 = @equal.rand_conv(x3811)
    fn(x3813 : @kernel.Term) -> @kernel.Thm raise {
      s3812(x3813)
    }
  }, @list.List([@equal.gsym(@real.real_inv_inv())]))
  let t3810 = @simp.rewrite_tac(@list.List([@real.real_abs_inv()]))
  let t3808 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3807 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) <= (a : Real) → abs((p : Real) - a) <= e → b <= real_of_num(1) * p")))
  let t3806 = @tactics.mp_tac(pi_approx_25_bits())
  let t3805 = @simp.simp_tac(@list.List([@analysis.real_mul_rid(), @real.real_le_ldiv_eq(), @transc.pi_pos()]))
  let t3804 = @simp.asm_simp_tac(@list.List([@real.real_le_lmul(), @real.real_le_div(), @analysis.real_pos(), @analysis.real_lt_imp_le(), @transc.pi_pos()]))
  let t3803 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) / pi * real_of_num(1)"))
  let t3802 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3799 = @simp.basic_ss(@list.List([]))
  let t3801 = (fn(x3796 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3797 = @tactics.conv_tac(x3796)
    fn(x3798 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3797(x3798)
    }
  })(((x3800 : @list.List[@kernel.Thm]) => @simp.gen_simplify_conv(@simp.top_depth_sqconv, t3799, 4, x3800))(@list.List([@real.real_pow_le(), @real.real_le_div(), @analysis.real_le_mul(), @analysis.real_pos(), @real.real_abs_pos(), @transc.pi_pos(), @analysis.real_lt_imp_le()])))
  let t3795 = @tactics.match_mp_tac(@real.real_pow_1_le())
  let t3792 = @simp.basic_ss(@list.List([]))
  let t3794 = (fn(x3789 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3790 = @tactics.conv_tac(x3789)
    fn(x3791 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3790(x3791)
    }
  })(((x3793 : @list.List[@kernel.Thm]) => @simp.gen_simplify_conv(@simp.top_depth_sqconv, t3792, 4, x3793))(@list.List([@real.real_pow_le(), @real.real_le_div(), @analysis.real_le_mul(), @analysis.real_pos(), @real.real_abs_pos(), @transc.pi_pos(), @analysis.real_lt_imp_le()])))
  let t3809 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= real_of_num(1) → abs(real_of_num(1) - x) <= real_of_num(1)"))), t3794), t3795), t3801), t3802), t3803), t3804), t3805), t3806), t3807), t3808), @tactics.all_tac])
  let t3788 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t3787 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3786 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t3785 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@real.real_abs_inv())]))
  let t3784 = @simp.gen_rewrite_tac(fn(x3781 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3782 = @equal.rand_conv(x3781)
    fn(x3783 : @kernel.Term) -> @kernel.Thm raise {
      s3782(x3783)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t3780 = @simp.once_rewrite_tac(@list.List([@real.real_abs_sub()]))
  let t3779 = @simp.rewrite_tac(@list.List([@real.real_abs_div()]))
  let t3778 = @simp.asm_simp_tac(@list.List([@analysis.gp_finite()]))
  let t3776 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3775 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) <= (a : Real) → abs((p : Real) - a) <= e → b <= abs(p)")))
  let t3774 = @tactics.mp_tac(pi_approx_25_bits())
  let t3773 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @calc_num.arith()]))
  let t3772 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t3771 = @simp.rewrite_tac(@list.List([@real.real_abs_inv()]))
  let t3770 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t3769 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t3777 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul(), @realax.real_div(), @calc_int.real_abs_num()])), t3769), t3770), t3771), t3772), t3773), t3774), t3775), t3776), @tactics.all_tac])
  let t3768 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3767 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t3766 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(4) * ((x : Real) * (y : Real)) <= real_of_num(12) * (z : Real)) == (x * y <= z * real_of_num(3))"))]))
  let t3765 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @calc_int.real_abs_num(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3763 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3762 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) <= (a : Real) → abs((p : Real) - a) <= e → b <= abs(p)")))
  let t3761 = @tactics.mp_tac(pi_approx_25_bits())
  let t3760 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @calc_num.arith()]))
  let t3759 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t3758 = @simp.rewrite_tac(@list.List([@real.real_abs_inv()]))
  let t3757 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t3756 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t3755 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @realax.real_div(), @calc_int.real_abs_num()]))
  let t3754 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3753 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t3752 = @simp.rewrite_tac(@list.List([@real.real_abs_pow()]))
  let t3751 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3750 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t3764 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_pow_mul(), @equal.gsym(@real.real_abs_pow()), @real.real_abs_mul(), @real.real_abs_abs()])), t3750), t3751), t3752), t3753), t3754), t3755), t3756), t3757), t3758), t3759), t3760), t3761), t3762), t3763)])
  let t3749 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3748 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t3747 = @simp.once_rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t3746 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t3744 = @term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * c * b")
  let t3745 = @simp.gen_rewrite_tac(fn(x3741 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3742 = @equal.land_conv(x3741)
    fn(x3743 : @kernel.Term) -> @kernel.Thm raise {
      s3742(x3743)
    }
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t3744)]))
  let t3739 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3738 = @simp.simp_tac(@list.List([]))
  let t3737 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → !(b : Bool)) == (b → !a)"))]))
  let t3740 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(2) / pi * abs((x : Real)) < real_of_num(2) / real_of_num(3)")), t3737), t3738), t3739), @tactics.all_tac])
  let t3736 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(2) / pi * abs((x : Real)) == real_of_num(1))"), fn(x3733 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3734 = @tactics.assume_tac(x3733)
    fn(x3735 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3734(x3735)
    }
  })
  let t3731 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3730 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) < (a : Real) → abs((p : Real) - a) <= e → b < p")))
  let t3729 = @tactics.mp_tac(pi_approx_25_bits())
  let t3728 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_lt_ldiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3727 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t3726 = @simp.simp_tac(@list.List([@real.real_lt_ldiv_eq(), @transc.pi_pos()]))
  let t3725 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t3724 = @list.List([@simp.asm_simp_tac(@list.List([@real.real_le_lmul(), @real.real_le_div(), @analysis.real_pos(), @analysis.real_lt_imp_le(), @transc.pi_pos()])), @tactics.all_tac])
  let t3723 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) / pi * real_of_num(1)"))
  let t3732 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_let_trans()), t3723), @tactics.conj_tac), t3724), t3725), t3726), t3727), t3728), t3729), t3730), t3731), @tactics.all_tac])
  let t3722 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) / pi * abs((x : Real)) < real_of_num(2) / real_of_num(3)"), fn(x3719 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3720 = @tactics.assume_tac(x3719)
    fn(x3721 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3720(x3721)
    }
  })
  let t3718 = @simp.rewrite_tac(@list.List([@analysis.sum_cmul()]))
  let t3717 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @realax.real_mul_assoc()]))
  let t3716 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t3715 = @simp.rewrite_tac(@list.List([@real.real_abs_pow(), @equal.gsym(@real.real_pow_mul())]))
  let t3714 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3713 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.add_clauses()]))
  let t3711 = @simp.rewrite_tac(@list.List([@real.real_mul_ac(), @equal.gsym(@arith.add_assoc())]))
  let t3710 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : Num) + (n : Num)"), tannumber_bound()))
  let t3709 = @simp.simp_tac(@list.List([@real.real_abs_div(), @calc_int.real_abs_num(), @real.real_le_ldiv_eq(), @real.real_of_num_lt(), @arith.fact_lt()]))
  let t3708 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3707 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t3706 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t3705 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_div(), @calc_int.real_abs_num()]))
  let t3704 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t3703 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t3712 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_le()), t3703), t3704), @tactics.strip_tac), t3705), t3706), t3707), t3708), t3709), t3710), t3711), @tactics.all_tac])
  let t3702 = @simp.rewrite_tac(@list.List([]))
  let t3701 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (m : Num)), (r : Num) => real_of_num(4) * (pow(real_of_num(2) / pi, r + ((n : Num) + 1)) * abs(pow((x : Real), r + n))))"))
  let t3700 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3699 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t3693 = @drule.part_match(@equal.lhand, @analysis.sum_abs_le())
  let t3689 = @tactics.disch_then(fn(x3688 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t3687 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t3686 = @simp.asm_rewrite_tac(@list.List([]))
  let t3685 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t3684 = @tactics.exists_tac(@term_syntax.parse_term("(r : Num) => abs(sum((0, r), (m : Num) => tannumber(m + (n : Num)) / real_of_num(FACT(m + n)) * pow((x : Real), m + n)))"))
  let t3683 = @tactics.match_mp_tac(seq_le_const())
  let t3682 = @simp.rewrite_tac(@list.List([]))
  let t3679 = @drule.match_mp(@analysis.seq_abs_imp())
  let t3681 = @tactics.disch_then(fn(x3680 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3676 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3677 = @tactics.mp_tac(x3676)
      fn(x3678 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3677(x3678)
      }
    })(t3679(x3680))
  })
  let t3675 = @simp.rewrite_tac(@list.List([@analysis.sums()]))
  let t3672 = @drule.match_mp(@analysis.sum_uniq())
  let t3674 = @tactics.first_assum(fn(x3673 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3671 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s3669 = @tactics.subst1_tac(x3668)
        fn(x3670 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3669(x3670)
        }
      })(@equal.sym(x3671))
    })(t3672(x3673))
  })
  let t3665 = @drule.match_mp(@analysis.ser_offset())
  let t3662 = @term_syntax.parse_term("(n : Num)")
  let t3667 = @tactics.disch_then(fn(x3666 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3664 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s3660 = @tactics.mp_tac(x3659)
        fn(x3661 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3660(x3661)
        }
      })(((x3663 : @kernel.Thm) => @bool.spec(t3662, x3663))(x3664))
    })(t3665(x3666))
  })
  let t3658 = @tactics.disch_then(fn(x3655 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3655
    let t3657 = @tactics.mp_tac(@drule.match_mp(@analysis.sum_summable())(th))
    @tactics.then_tac(@tactics.assume_tac(th), t3657)
  })
  let t3652 = @drule.match_mp(taylor_tan_converges())
  let t3654 = @tactics.disch_then(fn(x3653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3649 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3650 = @tactics.mp_tac(x3649)
      fn(x3651 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3650(x3651)
      }
    })(t3652(x3653))
  })
  let t3647 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3646 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) < (a : Real) → abs((p : Real) - a) <= e → b < p")))
  let t3645 = @tactics.mp_tac(pi_approx_25_bits())
  let t3644 = @simp.simp_tac(@list.List([@real.real_lt_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3643 = @simp.asm_rewrite_tac(@list.List([]))
  let t3642 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3648 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_let_trans()), t3642), t3643), t3644), t3645), t3646), t3647), @tactics.all_tac])
  let t3641 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) < pi / real_of_num(2)"), fn(x3638 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3639 = @tactics.mp_tac(x3638)
    fn(x3640 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3639(x3640)
    }
  })
  let t3830 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3641), t3648), t3654), t3658), t3667), t3674), t3675), t3681), t3682), @tactics.disch_tac), t3683), t3684), t3685), t3686), t3687), t3689), fn(x3698 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3697 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3695 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3694 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3690 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s3691 = @tactics.mp_tac(x3690)
            fn(x3692 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s3691(x3692)
            }
          })(t3693(x3694))
        })(@equal.lhand(x3695))
      })((fn(x3696 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x3696.1
      })(x3697))
    })(x3698)(x3698)
  }), t3699), t3700), t3701), t3702), @tactics.conj_tac), t3712), t3713), t3714), t3715), t3716), t3717), t3718), t3722), t3732), t3736), t3740), t3745), t3746), t3747), t3748), t3749), @tactics.conj_tac), t3764), t3765), t3766), t3767), t3768), @tactics.conj_tac), t3777), t3778), t3779), t3780), t3784), t3785), t3786), t3787), t3788), @tactics.conj_tac), t3809), t3810), t3814), t3815), t3816), t3817), t3818), t3819), t3820), t3821), t3822), t3823), t3824), t3825), t3826), t3827), t3828), t3829)
  taylor_tan_bound_general_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, abs(x) <= real_of_num(1) → abs(tan(x) - sum((0, n), (m : Num) => tannumber(m) / real_of_num(FACT(m)) * pow(x, m))) <= real_of_num(12) * (pow(real_of_num(2) / real_of_num(3), n + 1) * pow(abs(x), n))"), t3830))
}

///|
let taylor_tan_bound_general_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_TAN_BOUND_GENERAL")

///|
/// `TAYLOR_TAN_BOUND_GENERAL`
pub fn taylor_tan_bound_general() -> @kernel.Thm {
  taylor_tan_bound_general_c.get()
}

///|
/// TAYLOR_TAN_BOUND
fn step_83() -> Unit raise {
  let t3843 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3842 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t3841 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow_inv())]))
  let t3840 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow())]))
  let t3839 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @real.real_pow_le(), @real.real_le_div(), @analysis.real_pos()]))
  let t3838 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t3844 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_mul_assoc()])), t3838), t3839), t3840), t3841), t3842), t3843)
  let t3837 = @simp.rewrite_tac(@list.List([@machin.real_pow2_thm(), @arith.le_0()]))
  let t3836 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("inv(pow(real_of_num(2), 0))"))))
  let t3835 = @simp.asm_rewrite_tac(@list.List([]))
  let t3834 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t3833 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3845 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(taylor_tan_bound_general()), t3833), t3834), t3835), t3836), t3837), t3844])
  let t3832 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(12) * (pow(real_of_num(2) / real_of_num(3), (n : Num) + 1) * pow(abs((x : Real)), n))"))
  let t3831 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3846 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3831), t3832), @tactics.conj_tac), t3845)
  taylor_tan_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ k : Num, abs(x) <= inv(pow(real_of_num(2), k)) → abs(tan(x) - sum((0, n), (m : Num) => tannumber(m) / real_of_num(FACT(m)) * pow(x, m))) <= real_of_num(12) * (pow(real_of_num(2) / real_of_num(3), n + 1) * inv(pow(real_of_num(2), k * n)))"), t3846))
}

///|
let taylor_tan_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_TAN_BOUND")

///|
/// `TAYLOR_TAN_BOUND`
pub fn taylor_tan_bound() -> @kernel.Thm {
  taylor_tan_bound_c.get()
}

///|
/// TAYLOR_TANX_BOUND
fn step_84() -> Unit raise {
  let t3906 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t3905 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t3904 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow_inv())]))
  let t3903 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow())]))
  let t3900 = @simp.basic_ss(@list.List([]))
  let t3902 = (fn(x3897 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3898 = @tactics.conv_tac(x3897)
    fn(x3899 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3898(x3899)
    }
  })(((x3901 : @list.List[@kernel.Thm]) => @simp.gen_simplify_conv(@simp.top_depth_sqconv, t3900, 4, x3901))(@list.List([@analysis.real_le_mul(), @real.real_pow_le(), @real.real_abs_pos(), @real.real_le_div(), @analysis.real_pos()])))
  let t3896 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t3895 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t3893 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) * (d : Real) == a * (b * d) * c")
  let t3894 = @simp.gen_rewrite_tac(fn(x3890 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3891 = @equal.rand_conv(x3890)
    fn(x3892 : @kernel.Term) -> @kernel.Thm raise {
      s3891(x3892)
    }
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t3893)]))
  let t3889 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @realax.real_pow()]))
  let t3888 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 + 1 == n + 2"))]))
  let t3886 = @simp.rewrite_tac(@list.List([@machin.real_pow2_thm(), @arith.le_0()]))
  let t3885 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("inv(pow(real_of_num(2), 0))"))))
  let t3884 = @simp.asm_rewrite_tac(@list.List([]))
  let t3883 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t3882 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3887 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(taylor_tan_bound_general()), t3882), t3883), t3884), t3885), t3886), @tactics.all_tac])
  let t3881 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(12) * (pow(real_of_num(2) / real_of_num(3), (n : Num) + 1 + 1) * pow(abs((x : Real)), n + 1))"))
  let t3880 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3879 = @simp.rewrite_tac(@list.List([@analysis.real_sub_rzero()]))
  let t3878 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3877 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t3876 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t3875 = @tactics.conv_tac(@equal.once_depth_conv(tannumber_conv))
  let t3874 = @simp.rewrite_tac(@list.List([@analysis.sum_1()]))
  let t3871 = @term_syntax.parse_term("1")
  let t3872 = @term_syntax.parse_term("(n : Num)")
  let t3873 = @simp.rewrite_tac(@list.List([@arith.add1(), @bool.specl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t3872, t3871]), @analysis.sum_offset())]))
  let t3870 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.real_pow()))]))
  let t3868 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == b * (a * c)")
  let t3869 = @simp.gen_rewrite_tac(fn(x3867 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x3861 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3862 = @equal.land_conv(x3861)
      fn(x3863 : @kernel.Term) -> @kernel.Thm raise {
        s3862(x3863)
      }
    })((fn(x3864 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3865 = @equal.once_depth_conv(x3864)
      fn(x3866 : @kernel.Term) -> @kernel.Thm raise {
        s3865(x3866)
      }
    })(x3867))
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t3868)]))
  let t3860 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul())]))
  let t3859 = @simp.gen_rewrite_tac(fn(x3858 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x3852 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3853 = @equal.land_conv(x3852)
      fn(x3854 : @kernel.Term) -> @kernel.Thm raise {
        s3853(x3854)
      }
    })((fn(x3855 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3856 = @equal.once_depth_conv(x3855)
      fn(x3857 : @kernel.Term) -> @kernel.Thm raise {
        s3856(x3857)
      }
    })(x3858))
  }, @list.List([@realax.real_mul_sym()]))
  let t3851 = @simp.asm_simp_tac(@list.List([@real.real_div_rmul()]))
  let t3850 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul()), @analysis.real_sub_rdistrib()]))
  let t3849 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_abs_nz())]))
  let t3848 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t3847 = @tactics.match_mp_tac(@real.real_le_rcancel_imp())
  let t3907 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3847), t3848), t3849), t3850), t3851), t3859), t3860), t3869), t3870), t3873), t3874), t3875), t3876), t3877), t3878), t3879), t3880), t3881), @tactics.conj_tac), t3887), t3888), t3889), t3894), t3895), t3896), t3902), t3903), t3904), t3905), t3906)
  taylor_tanx_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ k : Num, abs(x) <= inv(pow(real_of_num(2), k)) && !(x == real_of_num(0)) → abs(tan(x) / x - sum((0, n), (m : Num) => tannumber(m + 1) / real_of_num(FACT(m + 1)) * pow(x, m))) <= real_of_num(12) * (pow(real_of_num(2) / real_of_num(3), n + 2) * inv(pow(real_of_num(2), k * n)))"), t3907))
}

///|
let taylor_tanx_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_TANX_BOUND")

///|
/// `TAYLOR_TANX_BOUND`
pub fn taylor_tanx_bound() -> @kernel.Thm {
  taylor_tanx_bound_c.get()
}

///|
/// TAYLOR_TANX_SQRT_BOUND
fn step_85() -> Unit raise {
  let t3949 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_pow_pow()), @real.sqrt_pow_2(), @analysis.real_lt_imp_le()]))
  let t3948 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t3947 = @simp.rewrite_tac(@list.List([@realax.real_div(), @analysis.real_mul_lzero(), @calc_int.real_add_rid()]))
  let t3946 = @simp.simp_tac(@list.List([@analysis.sum_2(), tannumber_even(), @calc_num.arith_even(), @arith.even_add(), @arith.even_mult()]))
  let t3945 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_group())]))
  let t3944 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t3943 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.mult_assoc())]))
  let t3942 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t3940 = @meson.meson_tac(@list.List([@arith.le_add(), @arith.division(), @calc_num.num_eq_conv(@term_syntax.parse_term("2 == 0")), @arith.mult_sym()]))
  let t3939 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @calc_num.arith()]))
  let t3938 = @tactics.match_mp_tac(@real.real_pow_mono())
  let t3937 = @simp.simp_tac(@list.List([real_pow2_clauses()]))
  let t3936 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t3935 = @simp.asm_rewrite_tac(@list.List([]))
  let t3934 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t3933 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3932 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t3931 = @simp.asm_simp_tac(@list.List([@analysis.real_lt_imp_le()]))
  let t3930 = @tactics.match_mp_tac(@real.sqrt_mono_le())
  let t3929 = @simp.asm_simp_tac(@list.List([@realax.real_abs(), @real.sqrt_pos_lt(), @analysis.real_lt_imp_le()]))
  let t3928 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.sqrt_inv()), @analysis.real_lt_imp_le(), real_pow2_clauses()]))
  let t3927 = @list.List([@simp.simp_tac(@list.List([@transc.sqrt_even_pow2(), @arith.even_mult(), @calc_num.arith_even(), @arith.div_mult(), @calc_num.arith_eq()])), @tactics.all_tac])
  let t3926 = @tactics.subgoal_then(@term_syntax.parse_term("pow(real_of_num(2), DIV((k : Num), 2)) == sqrt(pow(real_of_num(2), 2 * DIV(k, 2)))"), fn(x3923 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3924 = @tactics.subst1_tac(x3923)
    fn(x3925 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3924(x3925)
    }
  })
  let t3941 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.sqrt_pos_lt(), @analysis.real_lt_imp_nz(), @arith.div_eq_0(), @calc_num.arith_eq(), @arith.not_lt()])), t3926), t3927), t3928), t3929), t3930), t3931), t3932), t3933), t3934), t3935), t3936), t3937), t3938), t3939), t3940), @tactics.all_tac])
  let t3908 = @term_syntax.parse_term("DIV((k : Num), 2)")
  let t3909 = @term_syntax.parse_term("2 * (n : Num)")
  let t3910 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("sqrt((x : Real))"), t3909, t3908]), taylor_tanx_bound()))
  let t3950 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3910), fn(x3922 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3921 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3919 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3917 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3911 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x3912 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s3913 = @tactics.subgoal_then(x3911, x3912)
              fn(x3914 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s3913(x3914)
              }
            }
          })(x3917)(fn(x3915 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x3915
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x3918 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x3918))(x3919))
      })((fn(x3920 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x3920.1
      })(x3921))
    })(x3922)(x3922)
  }), t3941), t3942), t3943), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t3944), t3945), t3946), t3947), t3948), t3949)
  taylor_tanx_sqrt_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ k : Num, abs(x) <= inv(pow(real_of_num(2), k)) && real_of_num(0) < x → abs(tan(sqrt(x)) / sqrt(x) - sum((0, n), (m : Num) => tannumber(2 * m + 1) / real_of_num(FACT(2 * m + 1)) * pow(x, m))) <= real_of_num(12) * (pow(real_of_num(2) / real_of_num(3), 2 * n + 2) * inv(pow(real_of_num(2), DIV(k, 2) * (2 * n))))"), t3950))
}

///|
let taylor_tanx_sqrt_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_TANX_SQRT_BOUND")

///|
/// `TAYLOR_TANX_SQRT_BOUND`
pub fn taylor_tanx_sqrt_bound() -> @kernel.Thm {
  taylor_tanx_sqrt_bound_c.get()
}

///|
/// TAYLOR_COT_BOUND_GENERAL
fn step_86() -> Unit raise {
  let t4265 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4262 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < (a : Real) → (b : Real) <= real_of_num(1) - a → b <= abs(real_of_num(1) - x)")))
  let t4264 = @tactics.first_assum(fn(x4263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t4262(x4263))
  })
  let t4261 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t4260 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4259 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t4258 = @simp.rewrite_tac(@list.List([@real.real_abs_inv()]))
  let t4257 = @simp.gen_rewrite_tac(fn(x4254 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s4255 = @equal.rand_conv(x4254)
    fn(x4256 : @kernel.Term) -> @kernel.Thm raise {
      s4255(x4256)
    }
  }, @list.List([@equal.gsym(@real.real_inv_inv())]))
  let t4252 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4251 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) <= (a : Real) → abs((p : Real) - a) <= e → b <= real_of_num(1) * p")))
  let t4250 = @tactics.mp_tac(pi_approx_25_bits())
  let t4249 = @simp.asm_rewrite_tac(@list.List([]))
  let t4248 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t4247 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t4246 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_le_ldiv_eq(), @transc.pi_pos()]))
  let t4245 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @real.real_abs_pos(), @real.real_le_inv_eq(), @analysis.real_lt_imp_le(), @transc.pi_pos()]))
  let t4244 = @tactics.match_mp_tac(@real.real_pow_1_le())
  let t4243 = @simp.simp_tac(@list.List([@real.real_pow_le(), @analysis.real_le_mul(), @real.real_le_inv_eq(), @real.real_abs_pos(), @analysis.real_lt_imp_le(), @transc.pi_pos()]))
  let t4253 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= real_of_num(1) → abs(real_of_num(1) - x) <= real_of_num(1)"))), t4243), t4244), t4245), t4246), t4247), t4248), t4249), t4250), t4251), t4252), @tactics.all_tac])
  let t4242 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t4241 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t4240 = @simp.gen_rewrite_tac(fn(x4237 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s4238 = @equal.rand_conv(x4237)
    fn(x4239 : @kernel.Term) -> @kernel.Thm raise {
      s4238(x4239)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t4236 = @simp.rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t4235 = @simp.rewrite_tac(@list.List([@analysis.real_neg_neg()]))
  let t4234 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg(), @calc_int.real_mul_lneg(), @calc_int.real_mul_rneg()]))
  let t4233 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - real_of_num(1) == -(real_of_num(1) - x)"))]))
  let t4232 = @simp.asm_simp_tac(@list.List([@analysis.gp_finite()]))
  let t4230 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4229 = @simp.simp_tac(@list.List([]))
  let t4228 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → !(b : Bool)) == (b → !a)"))]))
  let t4231 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) / pi < real_of_num(1) / real_of_num(3)")), t4228), t4229), t4230), @tactics.all_tac])
  let t4227 = @tactics.subgoal_then(@term_syntax.parse_term("!(abs((x : Real)) / pi == real_of_num(1))"), fn(x4224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4225 = @tactics.assume_tac(x4224)
    fn(x4226 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4225(x4226)
    }
  })
  let t4222 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4221 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) < (a : Real) → abs((p : Real) - a) <= e → b < p")))
  let t4220 = @tactics.mp_tac(pi_approx_25_bits())
  let t4219 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4218 = @tactics.match_mp_tac(@real.real_lt_inv2())
  let t4217 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t4216 = @simp.asm_simp_tac(@list.List([@real.real_le_div2_eq(), @transc.pi_pos()]))
  let t4215 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) / pi"))
  let t4223 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_let_trans()), t4215), t4216), t4217), t4218), t4219), t4220), t4221), t4222), @tactics.all_tac])
  let t4214 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) / pi < real_of_num(1) / real_of_num(3)"), fn(x4211 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4212 = @tactics.assume_tac(x4211)
    fn(x4213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4212(x4213)
    }
  })
  let t4209 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4208 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) <= (a : Real) → abs((p : Real) - a) <= e → b <= abs(p)")))
  let t4207 = @tactics.mp_tac(pi_approx_25_bits())
  let t4206 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4205 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t4204 = @simp.rewrite_tac(@list.List([@real.real_abs_inv()]))
  let t4203 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t4202 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t4201 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_abs_mul(), @real.real_abs_abs()]))
  let t4200 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t4199 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t4198 = @simp.rewrite_tac(@list.List([@real.real_abs_pow()]))
  let t4197 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t4196 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t4210 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul(), @calc_int.real_abs_num()])), t4196), t4197), t4198), t4199), t4200), t4201), t4202), t4203), t4204), t4205), t4206), t4207), t4208), t4209), @tactics.all_tac])
  let t4195 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t4194 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t4193 = @simp.once_rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t4192 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t4190 = @term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * c * b")
  let t4191 = @simp.gen_rewrite_tac(fn(x4187 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s4188 = @equal.rand_conv(x4187)
    fn(x4189 : @kernel.Term) -> @kernel.Thm raise {
      s4188(x4189)
    }
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t4190)]))
  let t4186 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("real_of_num(8) * (real_of_num(3) / real_of_num(2))"))))
  let t4184 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4182 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * ((d : Real) * (e : Real)))) == a * e * (d * (b * c))")
  let t4183 = @simp.gen_rewrite_tac(fn(x4179 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s4180 = @equal.rand_conv(x4179)
    fn(x4181 : @kernel.Term) -> @kernel.Thm raise {
      s4180(x4181)
    }
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t4182)]))
  let t4178 = @simp.rewrite_tac(@list.List([@real.real_pow_mul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t4177 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t4185 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1()])), t4177), t4178), t4183), t4184), @tactics.all_tac])
  let t4176 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(4) * abs((x : Real)) * pow(abs(x) * (real_of_num(1) / real_of_num(3)), (n : Num)) == real_of_num(12) * pow(abs(x) / real_of_num(3), n + 1)"), fn(x4173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4174 = @tactics.subst1_tac(x4173)
    fn(x4175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4174(x4175)
    }
  })
  let t4172 = @simp.rewrite_tac(@list.List([@analysis.sum_cmul()]))
  let t4170 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == a * c * b")
  let t4171 = @simp.gen_rewrite_tac(fn(x4169 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4163 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4164 = @equal.land_conv(x4163)
      fn(x4165 : @kernel.Term) -> @kernel.Thm raise {
        s4164(x4165)
      }
    })((fn(x4166 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4167 = @equal.once_depth_conv(x4166)
      fn(x4168 : @kernel.Term) -> @kernel.Thm raise {
        s4167(x4168)
      }
    })(x4169))
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t4170)]))
  let t4162 = @simp.gen_rewrite_tac(fn(x4161 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4155 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4156 = @equal.land_conv(x4155)
      fn(x4157 : @kernel.Term) -> @kernel.Thm raise {
        s4156(x4157)
      }
    })((fn(x4158 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4159 = @equal.once_depth_conv(x4158)
      fn(x4160 : @kernel.Term) -> @kernel.Thm raise {
        s4159(x4160)
      }
    })(x4161))
  }, @list.List([@real.real_pow_add()]))
  let t4154 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t4153 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) * (x : Real) * (y : Real) == y * x"))]))
  let t4152 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4151 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t4149 = @equal.gsym(@real.real_pow_mul())
  let t4150 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_inv()), t4149]))
  let t4147 = @simp.rewrite_tac(@list.List([real_pow2_clauses()]))
  let t4146 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) * (x : Real) <= real_of_num(2) * x - real_of_num(1)) == (real_of_num(1) <= x)"))]))
  let t4145 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4144 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t4143 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.add_clauses(), @realax.real_pow()]))
  let t4142 = @simp.simp_tac(@list.List([@real.real_lt_mul(), @real.real_lt_inv_eq(), @real.real_of_num_lt(), @calc_num.arith(), @real.real_pow_lt()]))
  let t4141 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t4140 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_inv_mul())]))
  let t4139 = @simp.gen_rewrite_tac(fn(x4138 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4132 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4133 = @equal.rand_conv(x4132)
      fn(x4134 : @kernel.Term) -> @kernel.Thm raise {
        s4133(x4134)
      }
    })((fn(x4135 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4136 = @equal.land_conv(x4135)
      fn(x4137 : @kernel.Term) -> @kernel.Thm raise {
        s4136(x4137)
      }
    })(x4138))
  }, @list.List([@equal.gsym(@real.real_inv_inv())]))
  let t4129 = @simp.basic_ss(@list.List([]))
  let t4131 = (fn(x4126 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4127 = @tactics.conv_tac(x4126)
    fn(x4128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4127(x4128)
    }
  })(((x4130 : @list.List[@kernel.Thm]) => @simp.gen_simplify_conv(@simp.top_depth_sqconv, t4129, 4, x4130))(@list.List([@real.real_pow_le(), @analysis.real_le_mul(), @real.real_abs_pos(), @analysis.real_pos(), @analysis.real_lt_imp_le(), @transc.pi_pos(), @real.real_le_inv_eq()])))
  let t4125 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t4124 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t4123 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(4) * (x : Real) <= real_of_num(8) * (y : Real)) == (x <= real_of_num(2) * y)"))]))
  let t4122 = @simp.rewrite_tac(@list.List([]))
  let t4121 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t4148 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_le()), t4121), @tactics.strip_tac), t4122), t4123), t4124), t4125), t4131), t4139), t4140), t4141), t4142), t4143), t4144), t4145), t4146), t4147), @tactics.all_tac])
  let t4120 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (m : Num)), (r : Num) => real_of_num(8) * (inv(pow(real_of_num(2), r + ((n : Num) + 1))) * pow(real_of_num(2) * inv(pi) * abs((x : Real)), r + (n + 1))))"))
  let t4119 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t4118 = @simp.rewrite_tac(@list.List([@real.real_abs_pow(), @equal.gsym(@real.real_pow_mul())]))
  let t4116 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real) * (d : Real)) == a * (c * (b * d))")
  let t4117 = @simp.gen_rewrite_tac(fn(x4115 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4109 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4110 = @equal.land_conv(x4109)
      fn(x4111 : @kernel.Term) -> @kernel.Thm raise {
        s4110(x4111)
      }
    })((fn(x4112 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4113 = @equal.once_depth_conv(x4112)
      fn(x4114 : @kernel.Term) -> @kernel.Thm raise {
        s4113(x4114)
      }
    })(x4115))
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t4116)]))
  let t4108 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t4106 = @simp.rewrite_tac(@list.List([@real.real_mul_ac(), @equal.gsym(@arith.add_assoc())]))
  let t4105 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : Num) + (n : Num)"), tannumber_bound()))
  let t4104 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_abs_div(), @calc_int.real_abs_num(), @real.real_le_ldiv_eq(), @real.real_of_num_lt(), @arith.fact_lt()]))
  let t4103 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @analysis.real_sub_le(), real_pow2_clauses()]))
  let t4102 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t4101 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_abs())]))
  let t4100 = @simp.rewrite_tac(@list.List([real_pow2_clauses()]))
  let t4099 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc(), @realax.real_abs(), @analysis.real_sub_le()]))
  let t4097 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == c * a * b")
  let t4098 = @simp.gen_rewrite_tac(fn(x4094 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s4095 = @equal.rand_conv(x4094)
    fn(x4096 : @kernel.Term) -> @kernel.Thm raise {
      s4095(x4096)
    }
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t4097)]))
  let t4093 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t4092 = @simp.rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t4091 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t4090 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t4089 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t4088 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t4087 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_div(), @calc_int.real_abs_num()]))
  let t4086 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t4085 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t4107 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_le()), t4085), t4086), @tactics.strip_tac), t4087), t4088), t4089), t4090), t4091), t4092), t4093), t4098), t4099), t4100), t4101), t4102), t4103), t4104), t4105), t4106), @tactics.all_tac])
  let t4084 = @simp.rewrite_tac(@list.List([]))
  let t4083 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (m : Num)), (r : Num) => real_of_num(4) * (pow(real_of_num(2) / pi, r + ((n : Num) + 1)) / (pow(real_of_num(2), r + (n + 1)) - real_of_num(1)) * abs(pow((x : Real), r + (n + 1)))))"))
  let t4082 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t4081 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add_assoc())]))
  let t4080 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t4074 = @drule.part_match(@equal.lhand, @analysis.sum_abs_le())
  let t4070 = @simp.rewrite_tac(@list.List([]))
  let t4069 = @tactics.disch_then(fn(x4068 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t4067 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t4066 = @tactics.first_assum(fn(x4062 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x4062
    let t4065 = @list.List([@tactics.all_tac, @tactics.accept_tac(th_2)])
    let t4064 = @tactics.exists_tac(@term_syntax.parse_term("0"))
    @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@equal.lhand(@kernel.concl(th_2))), t4064), @tactics.conj_tac), t4065)
  })
  let t4061 = @tactics.match_mp_tac(seq_le_const())
  let t4060 = @simp.rewrite_tac(@list.List([]))
  let t4057 = @drule.match_mp(@analysis.seq_abs_imp())
  let t4059 = @tactics.disch_then(fn(x4058 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4054 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s4055 = @tactics.mp_tac(x4054)
      fn(x4056 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s4055(x4056)
      }
    })(t4057(x4058))
  })
  let t4053 = @simp.rewrite_tac(@list.List([@analysis.sums()]))
  let t4050 = @drule.match_mp(@analysis.sum_uniq())
  let t4052 = @tactics.first_assum(fn(x4051 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4049 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4046 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s4047 = @tactics.subst1_tac(x4046)
        fn(x4048 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s4047(x4048)
        }
      })(@equal.sym(x4049))
    })(t4050(x4051))
  })
  let t4043 = @drule.match_mp(@analysis.ser_offset())
  let t4040 = @term_syntax.parse_term("(n : Num)")
  let t4045 = @tactics.disch_then(fn(x4044 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4042 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4037 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s4038 = @tactics.mp_tac(x4037)
        fn(x4039 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s4038(x4039)
        }
      })(((x4041 : @kernel.Thm) => @bool.spec(t4040, x4041))(x4042))
    })(t4043(x4044))
  })
  let t4036 = @tactics.disch_then(fn(x4033 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x4033
    let t4035 = @tactics.mp_tac(@drule.match_mp(@analysis.sum_summable())(th_1))
    @tactics.then_tac(@tactics.assume_tac(th_1), t4035)
  })
  let t4032 = @simp.rewrite_tac(@list.List([@arith.add_sub()]))
  let t4031 = @simp.rewrite_tac(@list.List([@analysis.real_neg_sub()]))
  let t4030 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_mul_lneg())]))
  let t4029 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t4028 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_inv_neg())]))
  let t4027 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_mul_rneg())]))
  let t4026 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t4025 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_mul_lneg())]))
  let t4024 = @simp.rewrite_tac(@list.List([@analysis.real_neg_sub()]))
  let t4021 = @drule.match_mp(@analysis.ser_neg())
  let t4023 = @tactics.disch_then(fn(x4022 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4018 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s4019 = @tactics.mp_tac(x4018)
      fn(x4020 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s4019(x4020)
      }
    })(t4021(x4022))
  })
  let t4017 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @realax.real_mul_lid()]))
  let t4016 = @simp.asm_rewrite_tac(@list.List([@analysis.sum_1(), @arith.add_eq_0(), @calc_num.arith_eq()]))
  let t4013 = @drule.match_mp(@analysis.ser_offset())
  let t4010 = @term_syntax.parse_term("1")
  let t4015 = @tactics.disch_then(fn(x4014 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4012 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4007 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s4008 = @tactics.mp_tac(x4007)
        fn(x4009 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s4008(x4009)
        }
      })(((x4011 : @kernel.Thm) => @bool.spec(t4010, x4011))(x4012))
    })(t4013(x4014))
  })
  let t4004 = @drule.match_mp(@analysis.sum_summable())
  let t4006 = @tactics.disch_then(fn(x4005 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4001 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s4002 = @tactics.mp_tac(x4001)
      fn(x4003 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s4002(x4003)
      }
    })(t4004(x4005))
  })
  let t3998 = @drule.match_mp(@analysis.sum_uniq())
  let t4000 = @tactics.disch_then(fn(x3999 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3997 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3994 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s3995 = @tactics.assume_tac(x3994)
        fn(x3996 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3995(x3996)
        }
      })(@equal.sym(x3997))
    })(t3998(x3999))
  })
  let t3993 = @tactics.disch_then(fn(x3990 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3990
    let t3992 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.mp_tac(th), t3992)
  })
  let t3987 = @drule.match_mp(taylor_x_cot_converges())
  let t3989 = @tactics.disch_then(fn(x3988 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3984 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3985 = @tactics.mp_tac(x3984)
      fn(x3986 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3985(x3986)
      }
    })(t3987(x3988))
  })
  let t3983 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t3980 = @simp.gen_rewrite_rule(fn(x3979 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x3979
  }, @list.List([@real.real_abs_nz()]))
  let t3982 = @tactics.first_assum(fn(x3981 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3976 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3977 = @tactics.mp_tac(x3976)
      fn(x3978 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3977(x3978)
      }
    })(t3980(x3981))
  })
  let t3974 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3973 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (e : Real) < (a : Real) → abs((p : Real) - a) <= e → b < p")))
  let t3972 = @tactics.mp_tac(pi_approx_25_bits())
  let t3971 = @simp.asm_rewrite_tac(@list.List([]))
  let t3970 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3975 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_let_trans()), t3970), t3971), t3972), t3973), t3974), @tactics.all_tac])
  let t3969 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) < pi"), fn(x3966 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3967 = @tactics.mp_tac(x3966)
    fn(x3968 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3967(x3968)
    }
  })
  let t3965 = @simp.rewrite_tac(@list.List([@analysis.real_sub_rzero()]))
  let t3964 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3963 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t3962 = @simp.rewrite_tac(@list.List([@analysis.sum_1(), @analysis.real_mul_lzero(), @analysis.real_sub_rzero(), @realax.real_pow()]))
  let t3961 = @simp.rewrite_tac(@list.List([@arith.add1()]))
  let t3960 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.real_pow()))]))
  let t3958 = @term_syntax.parse_term("(x : Real) * ((a : Real) * (y : Real)) == a * (x * y)")
  let t3959 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t3958)]))
  let t3957 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_ldistrib())]))
  let t3956 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul())]))
  let t3955 = @simp.asm_simp_tac(@list.List([@real.real_div_lmul()]))
  let t3954 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul()), @analysis.real_sub_ldistrib()]))
  let t3953 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_abs_nz())]))
  let t3952 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t3951 = @tactics.match_mp_tac(@real.real_le_lcancel_imp())
  let t4266 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3951), t3952), t3953), t3954), t3955), t3956), t3957), t3959), t3960), t3961), t3962), t3963), t3964), t3965), t3969), t3975), t3982), t3983), t3989), t3993), t4000), t4006), t4015), t4016), t4017), t4023), t4024), t4025), t4026), t4027), t4028), t4029), t4030), t4031), t4032), t4036), t4045), t4052), t4053), t4059), t4060), @tactics.disch_tac), t4061), t4066), t4067), t4069), t4070), fn(x4079 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x4078 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4076 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x4075 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x4071 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s4072 = @tactics.mp_tac(x4071)
            fn(x4073 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s4072(x4073)
            }
          })(t4074(x4075))
        })(@equal.lhand(x4076))
      })((fn(x4077 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x4077.1
      })(x4078))
    })(x4079)(x4079)
  }), t4080), t4081), t4082), t4083), t4084), @tactics.conj_tac), t4107), t4108), t4117), t4118), t4119), t4120), @tactics.conj_tac), t4148), t4150), t4151), t4152), t4153), t4154), t4162), t4171), t4172), t4176), t4185), t4186), t4191), t4192), t4193), t4194), t4195), @tactics.conj_tac), t4210), t4214), t4223), t4227), t4231), t4232), t4233), t4234), t4235), t4236), t4240), t4241), t4242), @tactics.conj_tac), t4253), t4257), t4258), t4259), t4260), t4261), t4264), t4265)
  taylor_cot_bound_general_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, abs(x) <= real_of_num(1) && !(x == real_of_num(0)) → abs(real_of_num(1) / x - cot(x) - sum((0, n), (m : Num) => tannumber(m) / ((pow(real_of_num(2), m + 1) - real_of_num(1)) * real_of_num(FACT(m))) * pow(x, m))) <= real_of_num(4) * pow(abs(x) / real_of_num(3), n)"), t4266))
}

///|
let taylor_cot_bound_general_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_COT_BOUND_GENERAL")

///|
/// `TAYLOR_COT_BOUND_GENERAL`
pub fn taylor_cot_bound_general() -> @kernel.Thm {
  taylor_cot_bound_general_c.get()
}

///|
/// TAYLOR_COT_BOUND
fn step_87() -> Unit raise {
  let t4301 = @simp.asm_rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @real.real_pow_inv()]))
  let t4300 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4299 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t4298 = @simp.gen_rewrite_tac(fn(x4295 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s4296 = @equal.land_conv(x4295)
    fn(x4297 : @kernel.Term) -> @kernel.Thm raise {
      s4296(x4297)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t4294 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @real.real_le_inv_eq(), @analysis.real_pos(), @real.real_abs_pos()]))
  let t4293 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t4292 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_mul())]))
  let t4290 = @equal.gsym(@real.real_pow_pow())
  let t4291 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_inv()), t4290]))
  let t4289 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t4288 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t4287 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_pow_mul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t4286 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t4283 = @drule.match_mp(taylor_cot_bound_general())
  let t4280 = @term_syntax.parse_term("(n : Num)")
  let t4285 = @tactics.disch_then(fn(x4284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4277 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s4278 = @tactics.mp_tac(x4277)
        fn(x4279 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s4278(x4279)
        }
      })(((x4281 : @kernel.Thm) => @bool.spec(t4280, x4281))(x4282))
    })(t4283(x4284))
  })
  let t4275 = @simp.rewrite_tac(@list.List([@machin.real_pow2_thm(), @arith.le_0()]))
  let t4274 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("inv(pow(real_of_num(2), 0))"))))
  let t4273 = @simp.asm_rewrite_tac(@list.List([]))
  let t4272 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t4271 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t4276 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4271), t4272), t4273), t4274), t4275), @tactics.all_tac])
  let t4270 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) <= real_of_num(1) && !(x == real_of_num(0))"), fn(x4267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4268 = @tactics.mp_tac(x4267)
    fn(x4269 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4268(x4269)
    }
  })
  let t4302 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4270), t4276), t4285), t4286), t4287), t4288), t4289), t4291), t4292), t4293), t4294), t4298), t4299), t4300), t4301)
  taylor_cot_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ k : Num, abs(x) <= inv(pow(real_of_num(2), k)) && !(x == real_of_num(0)) → abs(real_of_num(1) / x - cot(x) - sum((0, n), (m : Num) => tannumber(m) / ((pow(real_of_num(2), m + 1) - real_of_num(1)) * real_of_num(FACT(m))) * pow(x, m))) <= real_of_num(4) / pow(real_of_num(3), n) * inv(pow(real_of_num(2), k * n))"), t4302))
}

///|
let taylor_cot_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_COT_BOUND")

///|
/// `TAYLOR_COT_BOUND`
pub fn taylor_cot_bound() -> @kernel.Thm {
  taylor_cot_bound_c.get()
}

///|
/// TAYLOR_COTX_BOUND
fn step_88() -> Unit raise {
  let t4384 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4383 = @simp.asm_rewrite_tac(@list.List([]))
  let t4382 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t4381 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4380 = @simp.gen_rewrite_tac(fn(x4377 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s4378 = @equal.rand_conv(x4377)
    fn(x4379 : @kernel.Term) -> @kernel.Thm raise {
      s4378(x4379)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t4376 = @simp.rewrite_tac(@list.List([@real.real_inv_mul()]))
  let t4375 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @real.real_abs_pos(), @real.real_le_div(), @analysis.real_pos()]))
  let t4374 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t4373 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_inv())]))
  let t4372 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4371 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t4370 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4369 = @simp.rewrite_tac(@list.List([@real.real_inv_mul(), @realax.real_mul_assoc()]))
  let t4367 = @equal.gsym(@real.real_pow_mul())
  let t4368 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow()), t4367]))
  let t4364 = @equal.gsym(@real.real_inv_mul())
  let t4365 = @equal.gsym(@real.real_pow_mul())
  let t4366 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc()), t4365, t4364]))
  let t4363 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t4362 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t4360 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * (d : Real))) == a * d * b * c")
  let t4361 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t4360)]))
  let t4359 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t4358 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1()]))
  let t4357 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t4354 = @drule.match_mp(taylor_cot_bound_general())
  let t4351 = @term_syntax.parse_term("(n : Num) + 1")
  let t4356 = @tactics.disch_then(fn(x4355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s4349 = @tactics.mp_tac(x4348)
        fn(x4350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s4349(x4350)
        }
      })(((x4352 : @kernel.Thm) => @bool.spec(t4351, x4352))(x4353))
    })(t4354(x4355))
  })
  let t4346 = @simp.rewrite_tac(@list.List([@machin.real_pow2_thm(), @arith.le_0()]))
  let t4345 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("inv(pow(real_of_num(2), 0))"))))
  let t4344 = @simp.asm_rewrite_tac(@list.List([]))
  let t4343 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t4342 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t4347 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4342), t4343), t4344), t4345), t4346), @tactics.all_tac])
  let t4341 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) <= real_of_num(1) && !(x == real_of_num(0))"), fn(x4338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4339 = @tactics.mp_tac(x4338)
    fn(x4340 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4339(x4340)
    }
  })
  let t4337 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_rdistrib())]))
  let t4336 = @simp.rewrite_tac(@list.List([@analysis.real_sub_rzero()]))
  let t4335 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4334 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t4333 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t4332 = @tactics.conv_tac(@equal.once_depth_conv(tannumber_conv))
  let t4331 = @simp.rewrite_tac(@list.List([@analysis.sum_1()]))
  let t4328 = @term_syntax.parse_term("1")
  let t4329 = @term_syntax.parse_term("(n : Num)")
  let t4330 = @simp.rewrite_tac(@list.List([@arith.add1(), @bool.specl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t4329, t4328]), @analysis.sum_offset())]))
  let t4327 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 2 == n + 1 + 1"))]))
  let t4326 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.real_pow()))]))
  let t4324 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == b * (a * c)")
  let t4325 = @simp.gen_rewrite_tac(fn(x4323 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4317 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4318 = @equal.land_conv(x4317)
      fn(x4319 : @kernel.Term) -> @kernel.Thm raise {
        s4318(x4319)
      }
    })((fn(x4320 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4321 = @equal.once_depth_conv(x4320)
      fn(x4322 : @kernel.Term) -> @kernel.Thm raise {
        s4321(x4322)
      }
    })(x4323))
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t4324)]))
  let t4316 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul())]))
  let t4315 = @simp.gen_rewrite_tac(fn(x4314 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4308 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4309 = @equal.land_conv(x4308)
      fn(x4310 : @kernel.Term) -> @kernel.Thm raise {
        s4309(x4310)
      }
    })((fn(x4311 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4312 = @equal.once_depth_conv(x4311)
      fn(x4313 : @kernel.Term) -> @kernel.Thm raise {
        s4312(x4313)
      }
    })(x4314))
  }, @list.List([@realax.real_mul_sym()]))
  let t4307 = @simp.asm_simp_tac(@list.List([@real.real_div_rmul()]))
  let t4306 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul()), @analysis.real_sub_rdistrib()]))
  let t4305 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_abs_nz())]))
  let t4304 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t4303 = @tactics.match_mp_tac(@real.real_le_rcancel_imp())
  let t4385 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4303), t4304), t4305), t4306), t4307), t4315), t4316), t4325), t4326), t4327), t4330), t4331), t4332), t4333), t4334), t4335), t4336), t4337), t4341), t4347), t4356), t4357), t4358), t4359), t4361), t4362), t4363), t4366), t4368), t4369), t4370), t4371), t4372), t4373), t4374), t4375), t4376), t4380), t4381), t4382), t4383), t4384)
  taylor_cotx_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ k : Num, abs(x) <= inv(pow(real_of_num(2), k)) && !(x == real_of_num(0)) → abs((real_of_num(1) / x - cot(x)) / x - sum((0, n), (m : Num) => tannumber(m + 1) / ((pow(real_of_num(2), m + 2) - real_of_num(1)) * real_of_num(FACT(m + 1))) * pow(x, m))) <= real_of_num(4) / real_of_num(3) / pow(real_of_num(3), n) * inv(pow(real_of_num(2), k * n))"), t4385))
}

///|
let taylor_cotx_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_COTX_BOUND")

///|
/// `TAYLOR_COTX_BOUND`
pub fn taylor_cotx_bound() -> @kernel.Thm {
  taylor_cotx_bound_c.get()
}

///|
/// TAYLOR_COTXX_BOUND
fn step_89() -> Unit raise {
  let t4539 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_pos(), @real.real_pow_inv()]))
  let t4538 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t4537 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.add_sym()]))(@arith.add1())]))
  let t4536 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_inv())]))
  let t4535 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow())]))
  let t4534 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.real_pow()))]))
  let t4533 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t4532 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @equal.gsym(@real.real_abs_nz())]))
  let t4531 = @simp.rewrite_tac(@list.List([@real.real_abs_inv(), @equal.gsym(@realax.real_div())]))
  let t4530 = @simp.simp_tac(@list.List([@real.real_le_inv_eq(), @real.real_pow_le(), @analysis.real_pos()]))
  let t4529 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t4528 = @simp.rewrite_tac(@list.List([@real.real_pow_mul(), @real.real_pow_inv()]))
  let t4527 = @simp.gen_rewrite_tac(fn(x4526 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4520 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4521 = @equal.land_conv(x4520)
      fn(x4522 : @kernel.Term) -> @kernel.Thm raise {
        s4521(x4522)
      }
    })((fn(x4523 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4524 = @equal.land_conv(x4523)
      fn(x4525 : @kernel.Term) -> @kernel.Thm raise {
        s4524(x4525)
      }
    })(x4526))
  }, @list.List([@realax.real_mul_sym()]))
  let t4519 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t4518 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t4517 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t4516 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t4515 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4514 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_inv_mul(), @realax.real_mul_assoc(), @realax.real_div()]))
  let t4513 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t4511 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_mul_rid()]))
  let t4510 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t4509 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1(), @equal.gsym(@realax.real_mul_assoc())]))
  let t4508 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t4512 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @analysis.real_mul_rid()]))), @tactics.ap_term_tac), @tactics.ap_term_tac), t4508), @tactics.gen_tac), t4509), t4510), t4511), @tactics.all_tac])
  let t4507 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(s1 : Real) == (s2 : Real) && (a : Real) <= (b : Real) → s1 <= a → s2 <= b")))
  let t4506 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t4505 = @simp.gen_rewrite_tac(fn(x4504 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4500 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x4496 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x4490 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s4491 = @equal.rand_conv(x4490)
          fn(x4492 : @kernel.Term) -> @kernel.Thm raise {
            s4491(x4492)
          }
        })((fn(x4493 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s4494 = @equal.land_conv(x4493)
          fn(x4495 : @kernel.Term) -> @kernel.Thm raise {
            s4494(x4495)
          }
        })(x4496))
      })((fn(x4497 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s4498 = @equal.rand_conv(x4497)
        fn(x4499 : @kernel.Term) -> @kernel.Thm raise {
          s4498(x4499)
        }
      })(x4500))
    })((fn(x4501 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4502 = @equal.once_depth_conv(x4501)
      fn(x4503 : @kernel.Term) -> @kernel.Thm raise {
        s4502(x4503)
      }
    })(x4504))
  }, @list.List([@realax.real_mul_sym()]))
  let t4489 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul())]))
  let t4488 = @simp.gen_rewrite_tac(fn(x4487 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4483 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x4479 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x4473 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s4474 = @equal.rand_conv(x4473)
          fn(x4475 : @kernel.Term) -> @kernel.Thm raise {
            s4474(x4475)
          }
        })((fn(x4476 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s4477 = @equal.land_conv(x4476)
          fn(x4478 : @kernel.Term) -> @kernel.Thm raise {
            s4477(x4478)
          }
        })(x4479))
      })((fn(x4480 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s4481 = @equal.rand_conv(x4480)
        fn(x4482 : @kernel.Term) -> @kernel.Thm raise {
          s4481(x4482)
        }
      })(x4483))
    })((fn(x4484 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4485 = @equal.rand_conv(x4484)
      fn(x4486 : @kernel.Term) -> @kernel.Thm raise {
        s4485(x4486)
      }
    })(x4487))
  }, @list.List([@realax.real_mul_sym()]))
  let t4472 = @simp.rewrite_tac(@list.List([@realax.real_div(), @analysis.real_mul_lzero(), @calc_int.real_add_rid()]))
  let t4471 = @simp.simp_tac(@list.List([tannumber_even(), @arith.even()]))
  let t4470 = @simp.rewrite_tac(@list.List([@arith.sub_0(), @arith.add_sub(), @analysis.sum_1()]))
  let t4469 = @simp.rewrite_tac(@list.List([@equal.gsym(@simp.once_rewrite_rule(@list.List([@real.real_eq_sub_ladd()]))(@analysis.sum_offset()))]))
  let t4468 = @tactics.disch_then(fn(x4459 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x4459
    @simp.gen_rewrite_tac(fn(x4467 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x4461 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s4462 = @equal.rand_conv(x4461)
        fn(x4463 : @kernel.Term) -> @kernel.Thm raise {
          s4462(x4463)
        }
      })((fn(x4464 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s4465 = @equal.once_depth_conv(x4464)
        fn(x4466 : @kernel.Term) -> @kernel.Thm raise {
          s4465(x4466)
        }
      })(x4467))
    }, @list.List([th]))
  })
  let t4458 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) == 0)")), @int.arith_tac), @tactics.all_tac])
  let t4457 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == n - 1 + 1"), fn(x4454 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4455 = @tactics.mp_tac(x4454)
    fn(x4456 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4455(x4456)
    }
  })
  let t4452 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4451 = @simp.rewrite_tac(@list.List([@machin.real_pow2_thm(), @arith.le_0()]))
  let t4450 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), 0))"))
  let t4449 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t4448 = @simp.asm_rewrite_tac(@list.List([]))
  let t4447 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t4446 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t4445 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@real.real_abs_nz())]))
  let t4444 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t4443 = @simp.rewrite_tac(@list.List([@real.real_abs_inv()]))
  let t4442 = @simp.gen_rewrite_tac(fn(x4439 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s4440 = @equal.land_conv(x4439)
    fn(x4441 : @kernel.Term) -> @kernel.Thm raise {
      s4440(x4441)
    }
  }, @list.List([@equal.gsym(@real.real_inv_div())]))
  let t4438 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_ldiv_eq()), @real.real_of_num_lt(), @calc_num.arith()]))
  let t4437 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t4436 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4435 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc(), @arith.mult_clauses(), @real.real_inv_mul()]))
  let t4434 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t4433 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t4432 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @realax.real_div(), @analysis.real_mul_lzero(), @analysis.real_sub_rzero()]))
  let t4431 = @simp.rewrite_tac(@list.List([@analysis.sum()]))
  let t4430 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t4453 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4430), t4431), t4432), t4433), t4434), t4435), t4436), t4437), t4438), t4442), t4443), t4444), t4445), t4446), t4447), t4448), t4449), t4450), t4451), t4452), @tactics.all_tac])
  let t4429 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t4426 = @drule.match_mp(taylor_cot_bound_general())
  let t4423 = @term_syntax.parse_term("(n : Num) - 1")
  let t4428 = @tactics.disch_then(fn(x4427 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4425 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4420 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s4421 = @tactics.mp_tac(x4420)
        fn(x4422 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s4421(x4422)
        }
      })(((x4424 : @kernel.Thm) => @bool.spec(t4423, x4424))(x4425))
    })(t4426(x4427))
  })
  let t4418 = @simp.rewrite_tac(@list.List([@machin.real_pow2_thm(), @arith.le_0()]))
  let t4417 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("inv(pow(real_of_num(2), 0))"))))
  let t4416 = @simp.asm_rewrite_tac(@list.List([]))
  let t4415 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t4414 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t4419 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4414), t4415), t4416), t4417), t4418), @tactics.all_tac])
  let t4413 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) <= real_of_num(1) && !(x == real_of_num(0))"), fn(x4410 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4411 = @tactics.mp_tac(x4410)
    fn(x4412 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4411(x4412)
    }
  })
  let t4409 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_rdistrib())]))
  let t4408 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t4407 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @analysis.real_mul_rid()]))
  let t4405 = @term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == b * (a * c)")
  let t4406 = @simp.gen_rewrite_tac(fn(x4404 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x4400 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x4396 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x4390 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s4391 = @equal.land_conv(x4390)
          fn(x4392 : @kernel.Term) -> @kernel.Thm raise {
            s4391(x4392)
          }
        })((fn(x4393 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s4394 = @equal.rand_conv(x4393)
          fn(x4395 : @kernel.Term) -> @kernel.Thm raise {
            s4394(x4395)
          }
        })(x4396))
      })((fn(x4397 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s4398 = @equal.land_conv(x4397)
        fn(x4399 : @kernel.Term) -> @kernel.Thm raise {
          s4398(x4399)
        }
      })(x4400))
    })((fn(x4401 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s4402 = @equal.rand_conv(x4401)
      fn(x4403 : @kernel.Term) -> @kernel.Thm raise {
        s4402(x4403)
      }
    })(x4404))
  }, @list.List([@theorems.ac(@real.real_mul_ac())(t4405)]))
  let t4389 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul()), @analysis.real_sub_rdistrib()]))
  let t4388 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_abs_nz()), @real.real_inv_eq_0()]))
  let t4387 = @tactics.exists_tac(@term_syntax.parse_term("abs(inv((x : Real)))"))
  let t4386 = @tactics.match_mp_tac(@real.real_le_rcancel_imp())
  let t4540 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4386), t4387), t4388), t4389), t4406), t4407), t4408), t4409), t4413), t4419), t4428), t4429), t4453), t4457), t4458), t4468), t4469), t4470), t4471), t4472), t4488), t4489), t4505), t4506), t4507), @tactics.conj_tac), t4512), t4513), t4514), t4515), t4516), t4517), t4518), t4519), t4527), t4528), t4529), t4530), t4531), t4532), t4533), t4534), t4535), t4536), t4537), t4538), t4539)
  taylor_cotxx_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ k : Num, abs(x) <= inv(pow(real_of_num(2), k)) && !(x == real_of_num(0)) → abs(real_of_num(1) - x * cot(x) - sum((0, n), (m : Num) => tannumber(m - 1) / ((pow(real_of_num(2), m) - real_of_num(1)) * real_of_num(FACT(m - 1))) * pow(x, m))) <= real_of_num(12) / pow(real_of_num(3), n) * inv(pow(real_of_num(2), k * n))"), t4540))
}

///|
let taylor_cotxx_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_COTXX_BOUND")

///|
/// `TAYLOR_COTXX_BOUND`
pub fn taylor_cotxx_bound() -> @kernel.Thm {
  taylor_cotxx_bound_c.get()
}

///|
/// TAYLOR_COTXX_SQRT_BOUND
fn step_90() -> Unit raise {
  let t4588 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_pow_pow()), @real.sqrt_pow_2(), @analysis.real_lt_imp_le()]))
  let t4587 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t4586 = @simp.rewrite_tac(@list.List([@realax.real_div(), @analysis.real_mul_lzero(), @calc_int.real_add_rid()]))
  let t4585 = @simp.asm_simp_tac(@list.List([@analysis.sum_2(), tannumber_even(), @calc_num.arith_even(), @arith.even_add(), @arith.even_mult()]))
  let t4583 = @simp.rewrite_tac(@list.List([@arith.even_add(), @arith.even_mult(), @calc_num.arith()]))
  let t4584 = @list.List([@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.add_clauses(), @analysis.suc_sub1(), @arith.sub_0(), @arith.mult_clauses(), @arith.sub_refl(), @arith.add_sub()]))), t4583), @tactics.all_tac])
  let t4582 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, EVEN(n * 2 + 1 - 1)"), fn(x4579 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4580 = @tactics.assume_tac(x4579)
    fn(x4581 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4580(x4581)
    }
  })
  let t4578 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_group())]))
  let t4577 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t4576 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.mult_assoc())]))
  let t4575 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t4573 = @meson.meson_tac(@list.List([@arith.le_add(), @arith.division(), @calc_num.num_eq_conv(@term_syntax.parse_term("2 == 0")), @arith.mult_sym()]))
  let t4572 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @calc_num.arith()]))
  let t4571 = @tactics.match_mp_tac(@real.real_pow_mono())
  let t4570 = @simp.simp_tac(@list.List([real_pow2_clauses()]))
  let t4569 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t4568 = @simp.asm_rewrite_tac(@list.List([]))
  let t4567 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t4566 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t4565 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t4564 = @simp.asm_simp_tac(@list.List([@analysis.real_lt_imp_le()]))
  let t4563 = @tactics.match_mp_tac(@real.sqrt_mono_le())
  let t4562 = @simp.asm_simp_tac(@list.List([@realax.real_abs(), @real.sqrt_pos_lt(), @analysis.real_lt_imp_le()]))
  let t4561 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.sqrt_inv()), @analysis.real_lt_imp_le(), real_pow2_clauses()]))
  let t4560 = @list.List([@simp.simp_tac(@list.List([@transc.sqrt_even_pow2(), @arith.even_mult(), @calc_num.arith_even(), @arith.div_mult(), @calc_num.arith_eq()])), @tactics.all_tac])
  let t4559 = @tactics.subgoal_then(@term_syntax.parse_term("pow(real_of_num(2), DIV((k : Num), 2)) == sqrt(pow(real_of_num(2), 2 * DIV(k, 2)))"), fn(x4556 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s4557 = @tactics.subst1_tac(x4556)
    fn(x4558 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4557(x4558)
    }
  })
  let t4574 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.sqrt_pos_lt(), @analysis.real_lt_imp_nz(), @arith.div_eq_0(), @calc_num.arith_eq(), @arith.not_lt()])), t4559), t4560), t4561), t4562), t4563), t4564), t4565), t4566), t4567), t4568), t4569), t4570), t4571), t4572), t4573), @tactics.all_tac])
  let t4541 = @term_syntax.parse_term("DIV((k : Num), 2)")
  let t4542 = @term_syntax.parse_term("2 * (n : Num)")
  let t4543 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("sqrt((x : Real))"), t4542, t4541]), taylor_cotxx_bound()))
  let t4589 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4543), fn(x4555 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x4554 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4552 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x4550 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x4544 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x4545 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s4546 = @tactics.subgoal_then(x4544, x4545)
              fn(x4547 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s4546(x4547)
              }
            }
          })(x4550)(fn(x4548 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x4548
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x4551 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x4551))(x4552))
      })((fn(x4553 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x4553.1
      })(x4554))
    })(x4555)(x4555)
  }), t4574), t4575), t4576), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t4577), t4578), t4582), t4584), t4585), t4586), t4587), t4588)
  taylor_cotxx_sqrt_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ k : Num, abs(x) <= inv(pow(real_of_num(2), k)) && real_of_num(0) < x → abs(real_of_num(1) - sqrt(x) * cot(sqrt(x)) - sum((0, n), (m : Num) => tannumber(2 * m - 1) / ((pow(real_of_num(2), 2 * m) - real_of_num(1)) * real_of_num(FACT(2 * m - 1))) * pow(x, m))) <= real_of_num(12) / pow(real_of_num(3), 2 * n) * inv(pow(real_of_num(2), DIV(k, 2) * (2 * n)))"), t4589))
}

///|
let taylor_cotxx_sqrt_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAYLOR_COTXX_SQRT_BOUND")

///|
/// `TAYLOR_COTXX_SQRT_BOUND`
pub fn taylor_cotxx_sqrt_bound() -> @kernel.Thm {
  taylor_cotxx_sqrt_bound_c.get()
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
  step_88()
  step_89()
  step_90()
}
