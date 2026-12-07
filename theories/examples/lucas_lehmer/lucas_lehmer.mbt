// Translated from upstream Examples/lucas_lehmer.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/lucas_lehmer")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// REAL_POW_ITER
fn step_1() -> Unit raise {
  let t1 = @simp.asm_rewrite_tac(@list.List([@iter.thm("ITER"), @realax.thm("real_pow")]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t1)
  thm_store.set("REAL_POW_ITER", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, pow(x, n) == ITER(n, (y : Real) => x * y, real_of_num(1))"), t2))
}

///|
/// llseq
fn step_2() -> Unit raise {
  thm_store.set("llseq", @define.define_(@term_syntax.parse_term("(llseq : (Num, Num) -> Num)((p : Num), 0) == MOD(4, p) && llseq(p, SUC((n : Num))) == MOD(EXP(llseq(p, n), 2) + (p - 2), p)")))
}

///|
/// LLSEQ_CLOSEDFORM
fn step_3() -> Unit raise {
  let t41 = @tactics.conv_tac(@calc_rat.real_ring)
  let t40 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ONE")]))
  let t39 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t38 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t37 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SQRT_POW_2"), @calc_int.thm("REAL_ABS_NUM"), @equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t36 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) + (s : Real)) * (real_of_num(2) - s) == real_of_num(4) - pow(s, 2)"))]))
  let t34 = @calc_rat.real_arith(@term_syntax.parse_term("pow((x : Real) + (y : Real), 2) == pow(x, 2) + (pow(y, 2) + real_of_num(2) * (x * y))"))
  let t35 = @simp.rewrite_tac(@list.List([@arith.thm("ADD1"), @arith.thm("EXP_ADD"), @equal.gsym(@real.thm("REAL_POW_MUL")), t34]))
  let t33 = @equal.gsym(@calc_int.thm("REAL_OF_NUM_POW"))
  let t42 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUB")), t33])), t35), t36), t37), t38), t39), t40), t41)
  let t31 = @simp.asm_simp_tac(@list.List([@arith.thm("MOD_REFL"), @arith.thm("ADD_CLAUSES"), @arith.thm("MOD_MOD_REFL")]))
  let t32 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("MOD_EXP_MOD")])), t31])
  let t30 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.thm("MOD_ADD_MOD"))]))
  let t29 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (x : Num) && !((p : Num) == 0) && !(p == 1) → x + (p - 2) == x - 2 + p"))]))])
  let t27 = @term_syntax.parse_term("MOD(EXP((x : Num), 2) + ((p : Num) - 2), p)")
  let t28 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t27)
  let t26 = @list.List([@simp.asm_rewrite_tac(@list.List([@arith.thm("MOD_1")])), @tactics.all_tac])
  let t43 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 1")), t26), t28), @tactics.conj_tac), t29), t30), t32), t42])
  let t21 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t20 = @tactics.match_mp_tac(@real.thm("REAL_LE_LSQRT"))
  let t19 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LE")]))
  let t22 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), t19), t20), t21)
  let t18 = @simp.simp_tac(@list.List([@real.thm("SQRT_POS_LE"), @realarith.thm("REAL_POS")]))
  let t17 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(1) <= real_of_num(2) + x")))
  let t16 = @simp.simp_tac(@list.List([@arith.thm("LE_1"), @arith.thm("EXP_EQ_0"), @calc_num.thm("ARITH_EQ")]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_MONO")), t16), t17), t18)
  let t24 = @list.List([@simp.simp_tac(@list.List([@real.thm("REAL_LE_ADDR"), @real.thm("SQRT_POS_LE"), @realarith.thm("REAL_POS")])), t23, t22])
  let t15 = @tactics.repeat_tac(@tactics.conj_tac)
  let t14 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (y : Real) && pow(y, 1) <= pow(y, (n : Num)) && real_of_num(0) <= pow((z : Real), n) → x <= pow(y, n) + pow(z, n)")))
  let t13 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_LE"))]))
  let t12 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_MONO_LE"), @calc_num.thm("ARITH_EQ")]))
  let t25 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("EXP(2, 2) <= (x : Num) → 2 <= x"))), t12), t13), t14), t15), t24), @tactics.all_tac])
  let t11 = @tactics.subgoal_then(@term_syntax.parse_term("2 <= EXP((x : Num), 2)"), fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s9 = @tactics.assume_tac(x8)
    fn(x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s9(x10)
    }
  })
  let t7 = @simp.asm_rewrite_tac(@list.List([thm_store.get("llseq")]))
  let t6 = @tactics.exists_tac(@term_syntax.parse_term("EXP((x : Num), 2) - 2"))
  let t5 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(x : Num)"))(@tactics.strip_assume_tac))
  let t3 = @simp.rewrite_tac(@list.List([thm_store.get("llseq"), @arith.thm("EXP")]))
  let t4 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("4")), t3), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t44 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")])), @tactics.gen_tac), @tactics.disch_tac), @nums.induct_tac), t4), t5), t6), t7), t11), t25), @tactics.conj_tac), t43)
  thm_store.set("LLSEQ_CLOSEDFORM", @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ n : Num, !(p == 0) → (∃ x : Num, llseq(p, n) == MOD(x, p) && real_of_num(x) == pow(real_of_num(2) + sqrt(real_of_num(3)), EXP(2, n)) + pow(real_of_num(2) - sqrt(real_of_num(3)), EXP(2, n)))"), t44))
}

///|
/// LUCAS_LEHMER
fn step_4() -> Unit raise {
  let t382 = @meson.asm_meson_tac(@list.List([@floor.thm("RATIONAL_CLOSED"), @floor.thm("INTEGER_CLOSED")]))
  let t381 = @simp.simp_tac(@list.List([@sqrt.thm("IRRATIONAL_SQRT_PRIME"), @pocklington.prime_conv(@term_syntax.parse_term("prime(3)"))]))
  let t377 = @term_syntax.parse_term("rational")
  let t380 = @tactics.disch_then(fn(x379 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s375 = @tactics.mp_tac(x374)
      fn(x376 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s375(x376)
      }
    })(((x378 : @kernel.Thm) => @equal.ap_term(t377, x378))(x379))
  })
  let t373 = @simp.asm_rewrite_tac(@list.List([]))
  let t371 = @drule.match_mp(@calc_rat.real_field(@term_syntax.parse_term("real_of_num(2) == ((a : Real) + (b : Real) * (x : Real)) * (q : Real) → !(b == real_of_num(0)) → x == (real_of_num(2) - a * q) / (b * q)")))
  let t383 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s369 = @tactics.mp_tac(x368)
      fn(x370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s369(x370)
      }
    })(t371(x372))
  }), t373), t380), t381), t382)
  let t367 = @tactics.undisch_tac(@term_syntax.parse_term("2 <= (p : Num)"))
  let t366 = @simp.rewrite_tac(@list.List([@prime.thm("DIVIDES_2"), @arith.thm("EVEN_ADD"), @arith.thm("EVEN_EXP"), @calc_num.thm("ARITH")]))
  let t364 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) - 1 == 0) → n - 1 + 2 == n + 1"))]))
  let t363 = @simp.asm_rewrite_tac(@list.List([@prime.thm("DIVIDES_REFL")]))
  let t365 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@prime.thm("DIVIDES_ADD")), t363), t364])
  let t362 = @tactics.subgoal_then(@term_syntax.parse_term("divides(2, EXP(2, (p : Num)) - 1 + 2)"), fn(x359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s360 = @tactics.mp_tac(x359)
    fn(x361 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s360(x361)
    }
  })
  let t358 = @list.List([@meson.asm_meson_tac(@list.List([@calc_num.num_reduce_conv(@term_syntax.parse_term("2 <= 1"))])), @tactics.all_tac])
  let t357 = @tactics.disch_then(@tactics.disj_cases_then(fn(x354 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s355 = @tactics.subst_all_tac(x354)
    fn(x356 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s355(x356)
    }
  }))
  let t352 = @meson.asm_meson_tac(@list.List([@arith.thm("MULT_SYM")]))
  let t353 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("divides")])), t352), @tactics.all_tac])
  let t348 = @term_syntax.parse_term("(q : Num)")
  let t351 = @tactics.disch_then(fn(x350 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s346 = @tactics.mp_tac(x345)
      fn(x347 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s346(x347)
      }
    })(((x349 : @kernel.Thm) => @bool.spec(t348, x349))(x350))
  })
  let t344 = @simp.rewrite_tac(@list.List([@int.thm("prime"), @calc_num.thm("ARITH_EQ")]))
  let t343 = @tactics.mp_tac(@prime.thm("PRIME_2"))
  let t342 = @tactics.disch_then(fn(x341 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s339 = @tactics.assume_tac(x338)
      fn(x340 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s339(x340)
      }
    })(@equal.sym(x341))
  })
  let t337 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_MUL"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t335 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM")]))
  let t336 = @list.List([@meson.asm_meson_tac(@list.List([@int.thm("integer")])), t335])
  let t333 = @tactics.choose_then(fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s331 = @tactics.subst1_tac(x330)
    fn(x332 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s331(x332)
    }
  })
  let t334 = @tactics.subgoal_then(@term_syntax.parse_term("∃ q : Num, abs((a : Real)) == real_of_num(q)"), t333)
  let t329 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t325 = @term_syntax.parse_term("real_abs")
  let t328 = @tactics.disch_then(fn(x327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s323 = @tactics.mp_tac(x322)
      fn(x324 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s323(x324)
      }
    })(((x326 : @kernel.Thm) => @equal.ap_term(t325, x326))(x327))
  })
  let t384 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID")])), t328), t329), t334), t336), t337), t342), t343), t344), t351), @tactics.ants_tac), t353), t357), t358), t362), t365), t366), t367), @int.arith_tac), t383])
  let t321 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) == real_of_num(0)"))
  let t320 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) - -real_of_num(1) == real_of_num(2)"))]))
  let t319 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s314 = @tactics.assume_tac(x313)
    fn(x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s314(x315)
    }
  }, fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s317 = @tactics.mp_tac(x316)
    fn(x318 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s317(x318)
    }
  })))
  let t311 = @term_syntax.parse_term("(b : Real)")
  let t312 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Real)"), t311]))
  let t310 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t309 = @simp.expand_tac("equiv")
  let t308 = @simp.rewrite_tac(@list.List([@int.thm("cong")]))
  let t307 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t306 = @tactics.subgoal_then(@term_syntax.parse_term("op_eq_eq(real_of_num(1), -real_of_num(1), (equiv : (Real, Real) -> Bool))"), fn(x303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s304 = @tactics.mp_tac(x303)
    fn(x305 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s304(x305)
    }
  })
  let t301 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) < (p : Num) → i <= p - 1"))]))
  let t300 = @simp.simp_tac(@list.List([@prime.thm("DIVIDES_EXP_LE"), @arith.thm("LE_REFL")]))
  let t302 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t300), t301), @tactics.all_tac])
  let t299 = @tactics.subgoal_then(@term_syntax.parse_term("op_eq_eq(pow(real_of_num(2) + sqrt(real_of_num(3)), EXP(2, (p : Num) - 1)), real_of_num(1), (equiv : (Real, Real) -> Bool))"), fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s297 = @tactics.assume_tac(x296)
    fn(x298 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s297(x298)
    }
  })
  let t295 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(@tactics.strip_assume_tac))
  let t294 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0"), @calc_num.thm("ARITH_EQ")]))
  let t293 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(k : Num) <= (p : Num) - 1 → (k == p) == (p == 0)"))]))
  let t292 = @simp.rewrite_tac(@list.List([@arith.thm("LE_LT"), @theorems.thm("RIGHT_OR_DISTRIB"), @theorems.thm("EXISTS_OR_THM"), @theorems.thm("UNWIND_THM2")]))
  let t290 = @simp.simp_tac(@list.List([@prime.thm("DIVIDES_PRIMEPOW"), @prime.thm("PRIME_2")]))
  let t291 = @list.List([@meson.asm_meson_tac(@list.List([])), t290])
  let t385 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("divides((k : Num), EXP(2, (p : Num)))"), fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s288 = @tactics.mp_tac(x287)
    fn(x289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s288(x289)
    }
  }), t291), t292), t293), t294), t295), t299), t302), t306), t307), t308), t309), t310), t312), t319), t320), t321), t384)
  let t286 = @simp.asm_simp_tac(@list.List([@equal.gsym(@arith.thm("DIVISION"))]))
  let t285 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @realax.thm("REAL_OF_NUM_MUL")]))
  let t284 = @simp.rewrite_tac(@list.List([@floor.thm("INTEGER_CLOSED"), @calc_rat.real_ring(@term_syntax.parse_term("((a : Real) + (b : Real) * (s : Real) - ((a' : Real) + (b' : Real) * s) == ((a'' : Real) + (b'' : Real) * s) * (q : Real)) == (a + b * s == a'' * q + a' + (b'' * q + b') * s)"))]))
  let t282 = @term_syntax.parse_term("real_of_num(DIV((b : Num), (q : Num)))")
  let t283 = @tactics.map_every(fn(x279 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s280 = @tactics.exists_tac(x279)
    fn(x281 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s280(x281)
    }
  }, @list.List([@term_syntax.parse_term("real_of_num(DIV((a : Num), (q : Num)))"), t282]))
  let t278 = @simp.expand_tac("equiv")
  let t277 = @simp.rewrite_tac(@list.List([@int.thm("cong")]))
  let t276 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t275 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("op_eq_eq((a : _), (b : _), (equiv : (_, _) -> Bool)) && (op_eq_eq(a, b, equiv) → (∀ x : _, op_eq_eq(x, a, equiv) == op_eq_eq(x, b, equiv))) → (∀ x : _, op_eq_eq(x, a, equiv) == op_eq_eq(x, b, equiv))")))
  let t274 = @simp.asm_simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), @arith.thm("DIVISION"), @class.thm("FUN_EQ_THM"), @int.arith_rule(@term_syntax.parse_term("((a : Num) <= (q : Num) - 1) == (a == 0 || a < q)"))]))
  let t272 = @term_syntax.parse_term("MOD((b : Num), (q : Num))")
  let t273 = @tactics.map_every(fn(x269 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s270 = @tactics.exists_tac(x269)
    fn(x271 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s270(x271)
    }
  }, @list.List([@term_syntax.parse_term("MOD((a : Num), (q : Num))"), t272]))
  let t266 = @term_syntax.parse_term("(b : Num)")
  let t268 = @tactics.disch_then((x267 : @kernel.Thm) => @tactics.x_choose_tac(t266, x267))
  let t261 = @term_syntax.parse_term("(n : Num)")
  let t263 = @tactics.x_choose_then(@term_syntax.parse_term("(a : Num)"))(fn(x258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s259 = @tactics.mp_tac(x258)
    fn(x260 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s259(x260)
    }
  })
  let t265 = @tactics.first_x_assum(fn(x264 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t263(((x262 : @kernel.Thm) => @bool.spec(t261, x262))(x264))
  })
  let t257 = @simp.rewrite_tac(@list.List([@sets.thm("IN_CROSS"), @equal.gsym(thm_store.get("REAL_POW_ITER"))]))
  let t256 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t255 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_UNIV"), @sets.thm("IN_IMAGE"), @pair.thm("EXISTS_PAIR_THM")]))
  let t254 = @simp.asm_simp_tac(@list.List([@arith.thm("SUB_ADD"), @arith.thm("SUB_0"), @arith.thm("LE_1"), @equal.gsym(@arith.thm("EXP_2")), @sets.thm("SUBSET")]))
  let t253 = @simp.simp_tac(@list.List([@sets.thm("CARD_CROSS"), @sets.thm("FINITE_CROSS"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("CARD_NUMSEG")]))
  let t252 = @tactics.exists_tac(@term_syntax.parse_term("CROSS(op_dot_dot(0, (q : Num) - 1), op_dot_dot(0, q - 1))"))
  let t251 = @tactics.exists_tac(@term_syntax.parse_term("GABS((f : ((Num, Num), Real) -> Bool) => ∀ a : Num, ∀ b : Num, GEQ(f((a, b)), (y : Real) => op_eq_eq(y, real_of_num(a) + real_of_num(b) * sqrt(real_of_num(3)), (equiv : (Real, Real) -> Bool))))"))
  let t250 = @tactics.match_mp_tac(@meson.meson(@list.List([@sets.thm("CARD_SUBSET"), @sets.thm("FINITE_SUBSET"), @arith.thm("LE_TRANS"), @sets.thm("CARD_IMAGE_LE"), @sets.thm("FINITE_IMAGE")]), @term_syntax.parse_term("∀ f : ((Num, Num)) -> A, ∀ t : ((Num, Num)) -> Bool, SUBSET((s : (A) -> Bool), IMAGE(f, t)) && FINITE(t) && CARD(t) <= (n : Num) → FINITE(s) && CARD(s) <= n")))
  let t249 = @simp.asm_rewrite_tac(@list.List([]))
  let t248 = @tactics.disch_then(@tactics.match_mp_tac)
  let t247 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_POW_ITER")]))
  let t386 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(x : Real) => (y : Real) => op_eq_eq(x, y, (equiv : (Real, Real) -> Bool))"), @iter.thm("ORDER_EXISTENCE_CARD"))), t247), t248), t249), t250), t251), t252), t253), t254), t255), t256), t257), t265), t268), t273), t274), t275), @tactics.conj_tac), t276), t277), t278), t283), t284), t285), t286), t385])
  let t246 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, 0 < k && k <= EXP(2, (p : Num)) - 1 && (∀ n : Num, op_eq_eq(pow(real_of_num(2) + sqrt(real_of_num(3)), n), real_of_num(1), (equiv : (Real, Real) -> Bool)) == divides(k, n))"), @tactics.strip_assume_tac)
  let t244 = @tactics.conv_tac(@calc_rat.real_ring)
  let t243 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t242 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(3)"), @real.thm("SQRT_POW_2")))
  let t241 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t240 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([@floor.thm("INTEGER_CLOSED")])), @tactics.all_tac])))
  let t239 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * ((a : Real) * ((b : Real) * real_of_num((q : Num)))) - real_of_num(2) * b"))
  let t238 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((q : Num)) * (pow((a : Real), 2) + real_of_num(3) * pow((b : Real), 2)) - real_of_num(2) * a"))
  let t237 = @simp.asm_rewrite_tac(@list.List([@arith.thm("EXP_ADD"), @equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t236 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("2 <= (p : Num)")), @int.arith_tac), @tactics.all_tac])
  let t235 = @tactics.subgoal_then(@term_syntax.parse_term("(p : Num) == p - 1 + 1"), fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s233 = @tactics.subst1_tac(x232)
    fn(x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s233(x234)
    }
  })
  let t230 = @term_syntax.parse_term("(b : Real)")
  let t231 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Real)"), t230]))
  let t229 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - -real_of_num(1) == (b : Real)) == (a == b - real_of_num(1))"))]))
  let t228 = @simp.expand_tac("equiv")
  let t227 = @simp.rewrite_tac(@list.List([@int.thm("cong")]))
  let t225 = @simp.gen_rewrite_rule(fn(x224 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x224
  }, @list.List([@int.thm("cong")]))
  let t245 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s222 = @tactics.mp_tac(x221)
      fn(x223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s222(x223)
      }
    })(t225(x226))
  }), t227), t228), t229), t231), @tactics.strip_tac), t235), t236), t237), t238), t239), t240), t241), t242), t243), t244), @tactics.all_tac])
  let t220 = @tactics.subgoal_then(@term_syntax.parse_term("op_eq_eq(pow(real_of_num(2) + sqrt(real_of_num(3)), EXP(2, (p : Num))), real_of_num(1), (equiv : (Real, Real) -> Bool))"), fn(x217 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s218 = @tactics.assume_tac(x217)
    fn(x219 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s218(x219)
    }
  })
  let t215 = @simp.simp_tac(@list.List([@floor.thm("INTEGER_CLOSED"), @equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t213 = @term_syntax.parse_term("real_of_num((b : Num)) * (real_of_num((r : Num)) * real_of_num((s : Num)))")
  let t214 = @tactics.map_every(fn(x210 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s211 = @tactics.exists_tac(x210)
    fn(x212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s211(x212)
    }
  }, @list.List([@term_syntax.parse_term("real_of_num((a : Num)) * (real_of_num((r : Num)) * real_of_num((s : Num)))"), t213]))
  let t206 = @simp.rewrite_rule(@list.List([@int.thm("divides")]))
  let t207 = @tactics.x_choose_then(@term_syntax.parse_term("(s : Num)"))(fn(x203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s204 = @tactics.subst1_tac(x203)
    fn(x205 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s204(x205)
    }
  })
  let t209 = @tactics.first_x_assum(fn(x208 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t207(t206(x208))
  })
  let t202 = @simp.asm_rewrite_tac(@list.List([]))
  let t201 = @tactics.disch_then(fn(x198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s199 = @tactics.subst1_tac(x198)
    fn(x200 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s199(x200)
    }
  })
  let t197 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RNEG")]))
  let t196 = @simp.expand_tac("equiv")
  let t195 = @simp.rewrite_tac(@list.List([@int.thm("cong")]))
  let t194 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t193 = @tactics.subgoal_then(@term_syntax.parse_term("∃ a : Num, ∃ b : Num, pow(real_of_num(2) + sqrt(real_of_num(3)), EXP(2, (p : Num) - 2)) == real_of_num(a) + real_of_num(b) * sqrt(real_of_num(3))"), @tactics.strip_assume_tac)
  let t192 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (p : Num) → SUC(p - 2) == p - 1"))]))
  let t191 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.thm("EXP")))]))
  let t190 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ONE")]))
  let t189 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t188 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SQRT_POW_2"), @calc_int.thm("REAL_ABS_NUM")]))
  let t187 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) + (s : Real)) * (real_of_num(2) - s) == real_of_num(4) - pow(s, 2)"))]))
  let t185 = @equal.gsym(@realarith.thm("REAL_POW_2"))
  let t186 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_MUL")), t185, @real.thm("REAL_POW_POW")]))
  let t184 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_ADD_LDISTRIB")]))
  let t183 = @simp.rewrite_tac(@list.List([]))
  let t179 = @term_syntax.parse_term("op_star(pow(real_of_num(2) + sqrt(real_of_num(3)), EXP(2, (p : Num) - 2)))")
  let t182 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Num)"))(fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x176 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s177 = @tactics.mp_tac(x176)
      fn(x178 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s177(x178)
      }
    })(((x180 : @kernel.Thm) => @equal.ap_term(t179, x180))(x181))
  }))
  let t175 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t174 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t173 = @simp.asm_simp_tac(@list.List([@arith.thm("MOD_EQ_0"), @theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t172 = @simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))
  let t171 = @simp.asm_rewrite_tac(@list.List([]))
  let t169 = @term_syntax.parse_term("(p : Num) - 2")
  let t170 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("EXP(2, (p : Num)) - 1"), t169]), thm_store.get("LLSEQ_CLOSEDFORM")))
  let t216 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, op_eq_eq(x, y, (equiv : (Real, Real) -> Bool)) == op_eq_eq(y, x, equiv)"), fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  }), t170), t171), t172), t173), t174), t175), t182), t183), t184), t186), t187), t188), t189), t190), t191), t192), t193), t194), t195), t196), t197), t201), t202), t209), t214), t215), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t167 = @tactics.subgoal_then(@term_syntax.parse_term("op_eq_eq(pow(real_of_num(2) + sqrt(real_of_num(3)), EXP(2, (p : Num) - 1)), -real_of_num(1), (equiv : (Real, Real) -> Bool))"), fn(x164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s165 = @tactics.assume_tac(x164)
    fn(x166 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s165(x166)
    }
  })
  let t162 = @tactics.conv_tac(@calc_rat.real_ring)
  let t161 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t160 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(3)"), @real.thm("SQRT_POW_2")))
  let t159 = @tactics.first_x_assum(fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s156 = @tactics.mp_tac(x155)
      fn(x157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s156(x157)
      }
    })(@equal.sym(x158))
  })
  let t154 = @simp.asm_simp_tac(@list.List([@floor.thm("INTEGER_CLOSED")]))
  let t151 = @term_syntax.parse_term("real_of_num(2) * (v : Real) + (u : Real)")
  let t152 = @tactics.map_every(fn(x148 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s149 = @tactics.exists_tac(x148)
    fn(x150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s149(x150)
    }
  }, @list.List([@term_syntax.parse_term("real_of_num(2) * (u : Real) + real_of_num(3) * (v : Real)"), t151]))
  let t147 = @term_syntax.parse_term("real_of_num(2) * (v : Real) - (u : Real)")
  let t153 = @list.List([@tactics.map_every(fn(x144 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s145 = @tactics.exists_tac(x144)
    fn(x146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s145(x146)
    }
  }, @list.List([@term_syntax.parse_term("real_of_num(2) * (u : Real) - real_of_num(3) * (v : Real)"), t147])), t152])
  let t143 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t142 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s137 = @tactics.assume_tac(x136)
    fn(x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s137(x138)
    }
  }, fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s140 = @tactics.mp_tac(x139)
    fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s140(x141)
    }
  })))
  let t134 = @term_syntax.parse_term("(v : Real)")
  let t135 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Real)"), t134]))
  let t133 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t132 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t131 = @simp.expand_tac("equiv")
  let t130 = @simp.rewrite_tac(@list.List([@int.thm("cong")]))
  let t129 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t127 = @term_syntax.parse_term("(x : Real)")
  let t128 = @tactics.spec_tac(@term_syntax.parse_term("(x : Real) - (y : Real)"), t127)
  let t126 = @tactics.repeat_tac(@tactics.gen_tac)
  let t124 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_SUB_LDISTRIB"))]))
  let t123 = @simp.simp_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t122 = @simp.expand_tac("equiv")
  let t125 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("cong")])), t122), t123), t124])
  let t163 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, op_eq_eq(x, y, (equiv : (Real, Real) -> Bool)) == op_eq_eq(x - y, real_of_num(0), equiv)"), fn(x120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x120
    @simp.once_rewrite_tac(@list.List([th]))
  }), t125), t126), t128), t129), t130), t131), t132), @tactics.eq_tac), t133), t135), t142), t143), @tactics.disch_tac), t153), t154), t159), t160), t161), t162), @tactics.all_tac])
  let t119 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, op_eq_eq((real_of_num(2) + sqrt(real_of_num(3))) * x, (real_of_num(2) + sqrt(real_of_num(3))) * y, (equiv : (Real, Real) -> Bool)) == op_eq_eq(x, y, equiv)"), fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s117 = @tactics.assume_tac(x116)
    fn(x118 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s117(x118)
    }
  })
  let t113 = @tactics.conv_tac(@calc_rat.real_ring)
  let t112 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t111 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(3)"), @real.thm("SQRT_POW_2")))
  let t109 = @equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))
  let t110 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), t109]))
  let t107 = @term_syntax.parse_term("2 * (b : Num) + (a : Num)")
  let t108 = @tactics.map_every(fn(x104 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s105 = @tactics.exists_tac(x104)
    fn(x106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s105(x106)
    }
  }, @list.List([@term_syntax.parse_term("2 * (a : Num) + 3 * (b : Num)"), t107]))
  let t103 = @tactics.disch_then(fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s101 = @tactics.subst1_tac(x100)
    fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s101(x102)
    }
  })
  let t99 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Num)"))
  let t98 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t114 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(a : Num)"))(fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s96 = @tactics.mp_tac(x95)
    fn(x97 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s96(x97)
    }
  })), t98), t99), t103), t108), t110), t111), t112), t113)
  let t94 = @term_syntax.parse_term("0")
  let t115 = @list.List([@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.map_every(fn(x91 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s92 = @tactics.exists_tac(x91)
    fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s92(x93)
    }
  }, @list.List([@term_syntax.parse_term("1"), t94])), @calc_rat.real_arith_tac), t114])), @tactics.all_tac])
  let t90 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, ∃ a : Num, ∃ b : Num, pow(real_of_num(2) + sqrt(real_of_num(3)), k) == real_of_num(a) + real_of_num(b) * sqrt(real_of_num(3))"), @tactics.strip_assume_tac)
  let t88 = @meson.meson_tac(@list.List([@floor.thm("INTEGER_CLOSED"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - (y : Real) == ((a : Real) + (b : Real) * (s : Real)) * (q : Real) && y - (z : Real) == ((a' : Real) + (b' : Real) * s) * q → x - z == (a + a' + (b + b') * s) * q"))]))
  let t87 = @simp.expand_tac("equiv")
  let t89 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("cong")])), t87), t88), @tactics.all_tac])
  let t86 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, op_eq_eq(x, y, (equiv : (Real, Real) -> Bool)) && op_eq_eq(y, z, equiv) → op_eq_eq(x, z, equiv)"), fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s84 = @tactics.assume_tac(x83)
    fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s84(x85)
    }
  })
  let t81 = @meson.meson_tac(@list.List([@floor.thm("INTEGER_CLOSED"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - (y : Real) == ((a : Real) + (b : Real) * (s : Real)) * (q : Real) → y - x == (-a + -b * s) * q"))]))
  let t80 = @simp.expand_tac("equiv")
  let t79 = @simp.rewrite_tac(@list.List([@int.thm("cong")]))
  let t82 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : _, ∀ y : _, (P : (_, _) -> Bool)(x, y) → P(y, x)) → (∀ x : _, ∀ y : _, P(x, y) == P(y, x))"))), t79), t80), t81), @tactics.all_tac])
  let t78 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, op_eq_eq(x, y, (equiv : (Real, Real) -> Bool)) == op_eq_eq(y, x, equiv)"), fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s76 = @tactics.assume_tac(x75)
    fn(x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s76(x77)
    }
  })
  let t73 = @simp.rewrite_tac(@list.List([@floor.thm("INTEGER_CLOSED")]))
  let t72 = @tactics.repeat_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)")))
  let t71 = @simp.expand_tac("equiv")
  let t74 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("cong")])), t71), @tactics.gen_tac), t72), t73), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t70 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, op_eq_eq(x, x, (equiv : (Real, Real) -> Bool))"), fn(x67 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s68 = @tactics.assume_tac(x67)
    fn(x69 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s68(x69)
    }
  })
  let t66 = @simp.abbrev_tac(@term_syntax.parse_term("(equiv : (Real, Real) -> Bool) == ((x : Real) => (y : Real) => ∃ a : Real, ∃ b : Real, integer(a) && integer(b) && x - y == (a + b * sqrt(real_of_num(3))) * real_of_num((q : Num)))"))
  let t63 = @drule.match_mp(@prime.thm("PRIME_IMP_NZ"))
  let t65 = @tactics.first_assum(fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x60 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s61 = @tactics.assume_tac(x60)
      fn(x62 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s61(x62)
      }
    })(t63(x64))
  })
  let t57 = @drule.match_mp(@prime.thm("PRIME_GE_2"))
  let t59 = @tactics.first_assum(fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s55 = @tactics.assume_tac(x54)
      fn(x56 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s55(x56)
      }
    })(t57(x58))
  })
  let t53 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Num)"))(@tactics.strip_assume_tac))
  let t52 = @tactics.repeat_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q"))), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.disch_tac])))
  let t50 = @simp.rewrite_tac(@list.List([@arith.thm("LE_EXP")]))
  let t51 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("EXP(2, 2) <= (x : Num) → 2 <= x - 1"))), t50), @int.asm_arith_tac), @tactics.all_tac])
  let t49 = @tactics.subgoal_then(@term_syntax.parse_term("2 <= EXP(2, (p : Num)) - 1"), fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s47 = @tactics.assume_tac(x46)
    fn(x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s47(x48)
    }
  })
  let t45 = @simp.once_rewrite_tac(@list.List([@pocklington.thm("PRIME_PRIME_FACTOR_SQRT")]))
  let t387 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t45), t49), t51), t52), t53), t59), t65), t66), t70), t74), t78), t82), t86), t89), t90), t115), t119), t163), t167), t216), t220), t245), t246), t386)
  thm_store.set("LUCAS_LEHMER", @tactics.prove(@term_syntax.parse_term("∀ p : Num, 2 <= p && llseq(EXP(2, p) - 1, p - 2) == 0 → prime(EXP(2, p) - 1)"), t387))
}

///|
/// ll_verbose
fn step_5() -> Unit {
  ll_verbose_c.set(Ref::{ val: false })
}

///|
let ll_verbose_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("ll_verbose")

///|
/// `ll_verbose`
pub fn ll_verbose() -> Ref[Bool] {
  ll_verbose_c.get()
}

///|
/// LUCAS_LEHMER_RULE
fn step_6() -> Unit raise {
  let t388 = @simp.rewrite_tac(@list.List([thm_store.get("llseq")]))
  let pth_base = @tactics.prove(@term_syntax.parse_term("llseq(EXP(2, (p : Num)) - 1, 0) == MOD(4, EXP(2, p) - 1)"), t388)
  let t406 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t405 = @simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_LCANCEL"), @arith.thm("LE_EXP"), @arith.thm("EXP_EQ_0"), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t404 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) + ((y : Num) - 1 + (w : Num)) == (u : Num) + ((v : Num) + ((z : Num) + ((r : Num) + 2))) && EXP(2, 2) <= y && w * 1 <= v → x + (y - 1 - 2) == u + (v - w + z + r)")))
  let t403 = @simp.asm_rewrite_tac(@list.List([@arith.thm("RIGHT_ADD_DISTRIB"), @arith.thm("LEFT_SUB_DISTRIB"), @arith.thm("MULT_CLAUSES")]))
  let t402 = @tactics.exists_tac(@term_syntax.parse_term("(q : Num)"))
  let t401 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ p : Num, (x : Num) + p + (y : Num) == p + (z : Num) → x + y == z")))
  let t400 = @simp.asm_rewrite_tac(@list.List([@arith.thm("EXP_2")]))
  let t399 = @tactics.exists_tac(@term_syntax.parse_term("(q : Num) + 1"))
  let t398 = @tactics.match_mp_tac(@arith.thm("MOD_UNIQ"))
  let t397 = @tactics.repeat_tac(@tactics.strip_tac)
  let t396 = @simp.simp_tac(@list.List([@arith.thm("MOD_1"), @int.arith_rule(@term_syntax.parse_term("((r : Num) < 1) == (r == 0)"))]))
  let t395 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t394 = @simp.asm_rewrite_tac(@list.List([]))
  let t393 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 1"))
  let t392 = @simp.rewrite_tac(@list.List([@arith.thm("LT")]))
  let t391 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t390 = @simp.asm_rewrite_tac(@list.List([]))
  let t389 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t407 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("llseq")])), t389), t390), t391), t392), t393), t394), t395), t396), t397), t398), t399), t400), t401), t402), t403), t404), t405), t406), @int.asm_arith_tac)
  let pth_step = @tactics.prove(@term_syntax.parse_term("llseq(EXP(2, (p : Num)) - 1, (n : Num)) == (m : Num) → m * m + (q : Num) == EXP(2, p) * q + (2 + (r : Num)) && r < EXP(2, p) - 1 → llseq(EXP(2, p) - 1, SUC(n)) == r"), t407)
  let pconv_tt : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x408 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x408
  }, @list.List([@class.taut(@term_syntax.parse_term("(true && true) == true"))]))
  let p_tm = @term_syntax.parse_term("(p : Num)")
  let n_tm = @term_syntax.parse_term("(n : Num)")
  let m_tm = @term_syntax.parse_term("(m : Num)")
  let q_tm = @term_syntax.parse_term("(q : Num)")
  let r_tm = @term_syntax.parse_term("(r : Num)")
  let binop2_conv : ((@kernel.Term) -> @kernel.Thm raise) -> (((@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise = fn(x409 : (@kernel.Term) -> @kernel.Thm raise) -> (((@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise) {
    let conv1 = x409
    fn(x410 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let conv2 = x410
      @equal.comb2_conv(@equal.rand_conv(conv1), conv2)
    }
  }
  let t412 = @equal.thenc(binop2_conv(@calc_num.num_mult_conv)(@calc_num.num_add_conv), @calc_num.num_add_conv)
  let ariconv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(binop2_conv(@equal.thenc(binop2_conv(@equal.thenc(@equal.land_conv(@calc_num.num_mult_conv), @calc_num.num_add_conv))(t412), @calc_num.num_eq_conv))(@calc_num.num_lt_conv), pconv_tt)
  lucas_lehmer_rule_c.set(fn(x413 : Int64) -> @kernel.Thm raise {
    let p = x413
    let t414 = @kernel.inst_rule(@list.List([(@nums.mk_small_numeral(p), p_tm)]), pth_base)
    let th_base = @equal.conv_rule(@equal.rand_conv(@calc_num.num_reduce_conv), t414)
    let t415 = @kernel.inst_rule(@list.List([(@nums.mk_small_numeral(p), p_tm)]), pth_step)
    let th_step = @equal.conv_rule(@equal.rand_conv(@equal.land_conv(@calc_num.num_reduce_conv)), t415)
    let t416 = @num.num_of_int64(1L)
    let pp1 = @num.sub_num(@num.pow2(@lib.int64_to_int(p)), t416)
    fn lucas_lehmer_1(x417 : Int64) -> ((@kernel.Thm, @num.Num)) raise {
      let k = x417
      if (k == 0L) {
        (th_base, @basics.dest_numeral(@kernel.rand(@kernel.concl(th_base))))
      } else {
        let (th1, mval) = lucas_lehmer_1((k - 1L))
        let gofer : (Unit) -> (@kernel.Thm, @num.Num) raise = fn(x418 : Unit) -> (@kernel.Thm, @num.Num) raise {
          let _ = x418
          let mtm = @kernel.rand(@kernel.concl(th1))
          let yval = @num.power_num(mval, @num.num_of_int64(2L))
          let qval = @num.quo_num(yval, pp1)
          let t419 = @num.num_of_int64(2L)
          let rval = @num.sub_num(@num.mod_num(yval, pp1), t419)
          let t420 = (@nums.mk_numeral(rval), r_tm)
          let t421 = (@nums.mk_numeral(qval), q_tm)
          let th3 = @kernel.inst_rule(@list.List([(@nums.mk_small_numeral((k - 1L)), n_tm), (mtm, m_tm), t421, t420]), th_step)
          let th4 = @bool.mp(th3, th1)
          let th5 = @bool.mp(th4, @bool.eqt_elim(ariconv(@equal.lhand(@kernel.concl(th4)))))
          (@equal.conv_rule(@equal.land_conv(@equal.rand_conv(@calc_num.num_suc_conv)), th5), rval)
        }
        if ll_verbose().val {
          let t422 = (" of " + Int64::to_string((p - 2L)))
          @pp.std_formatter.print_string(("Iteration " + (Int64::to_string(k) + t422)))
          {
            @pp.std_formatter.print_newline()
          }
          @lib.time(gofer, ())
        } else {
          gofer(())
        }
      }
    }
    let (th1_1, y) = lucas_lehmer_1((p - 2L))
    if @num.neq_num(y, @num.num_of_int64(0L)) {
      raise Failure("LUCAS_LEHMER_RULE: not a prime")
    } else {
      let th2 = @bool.spec(@nums.mk_small_numeral(p), thm_store.get("LUCAS_LEHMER"))
      let th3_1 = @equal.conv_rule(@equal.land_conv(@equal.rand_conv(@equal.land_conv(@equal.thenc(@equal.rand_conv(@calc_num.num_sub_conv), fn(_ : @kernel.Term) -> @kernel.Thm {
        th1_1
      })))), th2)
      @bool.mp(th3_1, @bool.eqt_elim(@calc_num.num_reduce_conv(@equal.lhand(@kernel.concl(th3_1)))))
    }
  })
}

///|
let lucas_lehmer_rule_c : @lib.Cell[(Int64) -> @kernel.Thm raise] = @lib.Cell::new("LUCAS_LEHMER_RULE")

///|
/// `LUCAS_LEHMER_RULE`
pub fn lucas_lehmer_rule(x : Int64) -> @kernel.Thm raise {
  (lucas_lehmer_rule_c.get())(x)
}

///|
/// Examples/lucas_lehmer.ml:358
fn step_7() -> Unit {
  {
    ll_verbose().val = false
    ()
  }
}

///|
/// Examples/lucas_lehmer.ml:360
fn step_8() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 3L))
}

///|
/// Examples/lucas_lehmer.ml:361
fn step_9() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 5L))
}

///|
/// Examples/lucas_lehmer.ml:362
fn step_10() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 7L))
}

///|
/// Examples/lucas_lehmer.ml:363
fn step_11() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 13L))
}

///|
/// Examples/lucas_lehmer.ml:364
fn step_12() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 17L))
}

///|
/// Examples/lucas_lehmer.ml:365
fn step_13() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 19L))
}

///|
/// Examples/lucas_lehmer.ml:366
fn step_14() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 31L))
}

///|
/// Examples/lucas_lehmer.ml:367
fn step_15() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 61L))
}

///|
/// Examples/lucas_lehmer.ml:368
fn step_16() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 89L))
}

///|
/// Examples/lucas_lehmer.ml:369
fn step_17() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 107L))
}

///|
/// Examples/lucas_lehmer.ml:370
fn step_18() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 127L))
}

///|
/// Examples/lucas_lehmer.ml:371
fn step_19() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 521L))
}

///|
/// Examples/lucas_lehmer.ml:372
fn step_20() -> Unit raise {
  ignore(@lib.time(lucas_lehmer_rule, 607L))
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
}
