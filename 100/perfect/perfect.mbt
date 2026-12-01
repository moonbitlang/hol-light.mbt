// Translated from upstream 100/perfect.ml; edit this file directly.

///|
/// 100/perfect.ml:7
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// sigma
fn step_2() -> Unit raise {
  sigma_c.set(@pair.new_definition(@term_syntax.parse_term("(sigma : (Num) -> Num)((n : Num)) == (if n == 0 { 0 } else { nsum({(d : Num) | divides(d, n)}, (i : Num) => i) })")))
}

///|
let sigma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sigma")

///|
/// `sigma`
pub fn sigma() -> @kernel.Thm {
  sigma_c.get()
}

///|
/// perfect
fn step_3() -> Unit raise {
  perfect_c.set(@pair.new_definition(@term_syntax.parse_term("(perfect : (Num) -> Bool)((n : Num)) == (!(n == 0) && sigma(n) == 2 * n)")))
}

///|
let perfect_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("perfect")

///|
/// `perfect`
pub fn perfect() -> @kernel.Thm {
  perfect_c.get()
}

///|
/// ODD_POW2_MINUS1
fn step_4() -> Unit raise {
  let t6 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.not_even()), @arith.even_add(), @arith.even_exp(), @calc_num.arith()]))
  let t5 = @simp.rewrite_tac(@list.List([@arith.exp_eq_0(), @calc_num.arith()]))
  let t7 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((k : Num) == k - 1 + 1) == !(k == 0)"))]))), t5), t6])
  let t4 = @tactics.subgoal_then(@term_syntax.parse_term("EVEN(EXP(2, (k : Num))) == EVEN(EXP(2, k) - 1 + 1)"), fn(x1 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2 = @tactics.mp_tac(x1)
    fn(x3 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2(x3)
    }
  })
  let t8 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4), t7)
  odd_pow2_minus1_c.set(@tactics.prove(@term_syntax.parse_term("∀ k : Num, !(k == 0) → ODD(EXP(2, k) - 1)"), t8))
}

///|
let odd_pow2_minus1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ODD_POW2_MINUS1")

///|
/// `ODD_POW2_MINUS1`
pub fn odd_pow2_minus1() -> @kernel.Thm {
  odd_pow2_minus1_c.get()
}

///|
/// EVEN_ODD_DECOMP
fn step_5() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([]))
  let t35 = @simp.rewrite_tac(@list.List([@arith.exp(), @arith.mult_clauses()]))
  let t34 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })), t34), t35), t36)
  let t32 = @simp.asm_rewrite_tac(@list.List([@arith.exp(), @equal.gsym(@arith.mult_assoc())]))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("SUC((r : Num))"))
  let t28 = @term_syntax.parse_term("(r : Num)")
  let t30 = @tactics.disch_then((x29 : @kernel.Thm) => @tactics.x_choose_tac(t28, x29))
  let t27 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)"))
  let t26 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t25 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t24 = @simp.asm_rewrite_tac(@list.List([]))
  let t23 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t22 = @simp.rewrite_tac(@list.List([@arith.mult_eq_0(), @calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("((m : Num) < 2 * m) == !(m == 0)"))]))
  let t19 = @term_syntax.parse_term("(m : Num)")
  let t38 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s17 = @tactics.mp_tac(x16)
      fn(x18 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s17(x18)
      }
    })(((x20 : @kernel.Thm) => @bool.spec(t19, x20))(x21))
  }), t22), t23), t24), t25), t26), t27), t30), t31), t32), t37])
  let t15 = @tactics.disch_then(@tactics.disj_cases_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s13 = @tactics.subst_all_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  })))
  let t11 = @simp.rewrite_tac(@list.List([@arith.even_exists(), @arith.odd_exists()]))
  let t10 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @arith.even_or_odd()))
  let t9 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t39 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.num_wf()), t9), t10), t11), t15), t38)
  even_odd_decomp_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → (∃ r : Num, ∃ s : Num, ODD(s) && n == EXP(2, r) * s)"), t39))
}

///|
let even_odd_decomp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EVEN_ODD_DECOMP")

///|
/// `EVEN_ODD_DECOMP`
pub fn even_odd_decomp() -> @kernel.Thm {
  even_odd_decomp_c.get()
}

///|
/// FINITE_DIVISORS
fn step_6() -> Unit raise {
  let t44 = @meson.asm_meson_tac(@list.List([@int.divides_le()]))
  let t43 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t42 = @simp.rewrite_tac(@list.List([@sets.finite_numseg_le()]))
  let t41 = @tactics.exists_tac(@term_syntax.parse_term("{(d : Num) | d <= (n : Num)}"))
  let t40 = @tactics.match_mp_tac(@sets.finite_subset())
  let t45 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t40), t41), t42), t43), t44)
  finite_divisors_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → FINITE({(d : Num) | divides(d, n)})"), t45))
}

///|
let finite_divisors_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_DIVISORS")

///|
/// `FINITE_DIVISORS`
pub fn finite_divisors() -> @kernel.Thm {
  finite_divisors_c.get()
}

///|
/// MULT_EQ_COPRIME
fn step_7() -> Unit raise {
  let t58 = @meson.asm_meson_tac(@list.List([]))
  let t57 = @simp.rewrite_tac(@list.List([@arith.eq_mult_lcancel(), @arith.mult_eq_0()]))
  let t56 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) * ((x : Num) * (u : Num)) == x * (a * (v : Num))) == (a * x * u == a * x * v)"))]))
  let t55 = @simp.asm_rewrite_tac(@list.List([]))
  let t54 = @tactics.undisch_tac(@term_syntax.parse_term("(a : Num) * (b : Num) == (x : Num) * (y : Num)"))
  let t52 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.divides()])), @tactics.strip_tac)
  let t53 = @tactics.repeat_tac(@tactics.thenl(@tactics.ants_tac, @list.List([@meson.asm_meson_tac(@list.List([@prime.divides_refl(), @prime.divides_rmul(), @prime.coprime_sym()])), t52])))
  let t49 = @term_syntax.parse_term("(b : Num)")
  let t50 = @term_syntax.parse_term("(a : Num)")
  let t51 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Num)"), t50, t49]), @prime.coprime_divprod()))
  let t46 = @term_syntax.parse_term("(y : Num)")
  let t47 = @term_syntax.parse_term("(x : Num)")
  let t48 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t47, t46]), @prime.coprime_divprod()))
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t48), t51), t53), t54), t55), t56), t57), t58)
  mult_eq_coprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ x : Num, ∀ y : Num, a * b == x * y && coprime((a, x)) → (∃ d : Num, y == a * d && b == x * d)"), t59))
}

///|
let mult_eq_coprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MULT_EQ_COPRIME")

///|
/// `MULT_EQ_COPRIME`
pub fn mult_eq_coprime() -> @kernel.Thm {
  mult_eq_coprime_c.get()
}

///|
/// COPRIME_ODD_POW2
fn step_8() -> Unit raise {
  let t64 = @simp.simp_tac(@list.List([@arith.odd_mult(), @arith.odd_exp(), @calc_num.arith()]))
  let t63 = @simp.asm_rewrite_tac(@list.List([]))
  let t62 = @tactics.undisch_tac(@term_syntax.parse_term("ODD((n : Num))"))
  let t61 = @tactics.repeat_tac(@tactics.strip_tac)
  let t60 = @simp.rewrite_tac(@list.List([@int.divides()]))
  let t65 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@int.coprime(), @prime.prime_2(), @prime.divides_primepow()])), t60), t61), t62), t63), t64)
  coprime_odd_pow2_c.set(@tactics.prove(@term_syntax.parse_term("∀ k : Num, ∀ n : Num, ODD(n) → coprime((EXP(2, k), n))"), t65))
}

///|
let coprime_odd_pow2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COPRIME_ODD_POW2")

///|
/// `COPRIME_ODD_POW2`
pub fn coprime_odd_pow2() -> @kernel.Thm {
  coprime_odd_pow2_c.get()
}

///|
/// MULT_NSUM
fn step_9() -> Unit raise {
  let t66 = @simp.simp_tac(@list.List([@equal.gsym(@iterate.nsum_nsum_product()), @iterate.nsum_lmul(), @iterate.nsum_rmul()]))
  mult_nsum_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) → nsum(s, (f : (A) -> Num)) * nsum(t, (g : (B) -> Num)) == nsum({((x : A), (y : B)) | IN(x, s) && IN(y, t)}, fn { (x, y) => f(x) * g(y) })"), t66))
}

///|
let mult_nsum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MULT_NSUM")

///|
/// `MULT_NSUM`
pub fn mult_nsum() -> @kernel.Thm {
  mult_nsum_c.get()
}

///|
/// SIGMA_0
fn step_10() -> Unit raise {
  let t67 = @simp.rewrite_tac(@list.List([sigma()]))
  sigma_0_c.set(@tactics.prove(@term_syntax.parse_term("sigma(0) == 0"), t67))
}

///|
let sigma_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_0")

///|
/// `SIGMA_0`
pub fn sigma_0() -> @kernel.Thm {
  sigma_0_c.get()
}

///|
/// SIGMA_1
fn step_11() -> Unit raise {
  let t68 = @simp.rewrite_tac(@list.List([@calc_num.arith(), @iterate.nsum_sing()]))
  let t69 = @tactics.then_tac(@simp.rewrite_tac(@list.List([sigma(), @int.divides_one(), @sets.set_rule(@term_syntax.parse_term("{(d : Num) | d == 1} == {1}"))])), t68)
  sigma_1_c.set(@tactics.prove(@term_syntax.parse_term("sigma(1) == 1"), t69))
}

///|
let sigma_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_1")

///|
/// `SIGMA_1`
pub fn sigma_1() -> @kernel.Thm {
  sigma_1_c.get()
}

///|
/// SIGMA_LBOUND
fn step_12() -> Unit raise {
  let t81 = @meson.meson_tac(@list.List([@prime.divides_1(), @prime.divides_refl()]))
  let t80 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.not_in_empty(), @sets.in_insert()]))
  let t79 = @simp.asm_simp_tac(@list.List([finite_divisors()]))
  let t82 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.nsum_subset_simple()), t79), t80), t81)
  let t83 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.nsum_clauses(), @sets.finite_rules(), @sets.in_sing(), @sets.not_in_empty()])), @int.asm_arith_tac), t82])
  let t78 = @tactics.exists_tac(@term_syntax.parse_term("nsum({1, (n : Num)}, (i : Num) => i)"))
  let t77 = @tactics.match_mp_tac(@arith.le_trans())
  let t76 = @simp.asm_rewrite_tac(@list.List([sigma()]))
  let t73 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 < (n : Num) → !(n == 0)")))
  let t75 = @tactics.first_assum(fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x70 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s71 = @tactics.assume_tac(x70)
      fn(x72 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s71(x72)
      }
    })(t73(x74))
  })
  let t84 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t75), t76), t77), t78), @tactics.conj_tac), t83)
  sigma_lbound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 < n → n + 1 <= sigma(n)"), t84))
}

///|
let sigma_lbound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_LBOUND")

///|
/// `SIGMA_LBOUND`
pub fn sigma_lbound() -> @kernel.Thm {
  sigma_lbound_c.get()
}

///|
/// SIGMA_MULT
fn step_13() -> Unit raise {
  let t100 = @meson.meson_tac(@list.List([@prime.divides_1(), @prime.divides_refl(), @prime.divides_lmul()]))
  let t99 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.not_in_empty(), @sets.in_insert()]))
  let t98 = @simp.asm_simp_tac(@list.List([finite_divisors(), @arith.mult_eq_0()]))
  let t97 = @tactics.match_mp_tac(@iterate.nsum_subset_simple())
  let t101 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.mult_eq_0()])), t97), t98), t99), t100)
  let t96 = @simp.rewrite_tac(@list.List([@arith.mult_clauses(), @arith.mult_eq_1()]))
  let t95 = @simp.asm_rewrite_tac(@list.List([@arith.eq_mult_rcancel()]))
  let t94 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Num) == (a : Num) * (b : Num)) == (a * b == 1 * x)"))]))
  let t102 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.nsum_clauses(), @sets.finite_rules(), @sets.in_insert(), @sets.not_in_empty()])), t94), t95), t96), @int.asm_arith_tac), t101])
  let t93 = @tactics.exists_tac(@term_syntax.parse_term("nsum({1, (b : Num), (a : Num) * b}, (i : Num) => i)"))
  let t92 = @tactics.match_mp_tac(@arith.le_trans())
  let t91 = @simp.asm_rewrite_tac(@list.List([sigma()]))
  let t88 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 < (n : Num) → !(n == 0)")))
  let t90 = @tactics.every_assum(fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s86 = @tactics.assume_tac(x85)
      fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s86(x87)
      }
    })(t88(x89))
  })
  let t103 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t90), t91), t92), t93), @tactics.conj_tac), t102)
  sigma_mult_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, 1 < a && 1 < b → 1 + (b + a * b) <= sigma(a * b)"), t103))
}

///|
let sigma_mult_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_MULT")

///|
/// `SIGMA_MULT`
pub fn sigma_mult() -> @kernel.Thm {
  sigma_mult_c.get()
}

///|
/// SIGMA_PRIME
fn step_14() -> Unit raise {
  let t112 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@iterate.nsum_clauses(), @sets.in_sing(), @sets.finite_rules(), @sets.not_in_empty()])), @int.arith_tac)
  let t111 = @meson.asm_meson_tac(@list.List([@int.prime(), @prime.divides_1(), @prime.divides_refl()]))
  let t110 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert(), @sets.not_in_empty()]))
  let t113 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac), t110), t111), t112])
  let t109 = @tactics.exists_tac(@term_syntax.parse_term("nsum({1, (p : Num)}, (i : Num) => i)"))
  let t108 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t107 = @simp.asm_rewrite_tac(@list.List([sigma()]))
  let t106 = @simp.asm_rewrite_tac(@list.List([@prime.prime_1(), sigma_1(), @calc_num.arith()]))
  let t105 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 1"))
  let t104 = @simp.asm_rewrite_tac(@list.List([@prime.prime_0(), sigma_0(), @calc_num.arith()]))
  let t114 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))), t104), t105), t106), @tactics.disch_tac), t107), t108), t109), @tactics.conj_tac), t113)
  sigma_prime_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) → sigma(p) == p + 1"), t114))
}

///|
let sigma_prime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_PRIME")

///|
/// `SIGMA_PRIME`
pub fn sigma_prime() -> @kernel.Thm {
  sigma_prime_c.get()
}

///|
/// SIGMA_PRIME_EQ
fn step_15() -> Unit raise {
  let t145 = @simp.rewrite_tac(@list.List([@arith.eq_mult_lcancel()]))
  let t144 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) == a * (b : Num)) == (a * b == a * 1)"))]))
  let t143 = @simp.rewrite_tac(@list.List([@arith.mult_eq_1()]))
  let t142 = @tactics.repeat_tac(@tactics.pop_assum(fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s140 = @tactics.mp_tac(x139)
    fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s140(x141)
    }
  }))
  let t138 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), sigma_0(), @calc_num.arith()]))
  let t137 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Num) == 0"))
  let t136 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), sigma_0(), @calc_num.arith()]))
  let t135 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Num) == 0"))
  let t133 = @term_syntax.parse_term("(b : Num)")
  let t134 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t133]), sigma_mult()))
  let t132 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : Num)"))(fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s130 = @tactics.subst_all_tac(x129)
    fn(x131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s130(x131)
    }
  }))
  let t127 = @tactics.conjuncts_then2(fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s122 = @tactics.mp_tac(x121)
    fn(x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s122(x123)
    }
  }, fn(x124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s125 = @tactics.assume_tac(x124)
    fn(x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s125(x126)
    }
  })
  let t128 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : Num)"))(t127))
  let t120 = @simp.rewrite_tac(@list.List([@class.not_forall_thm(), @class.not_imp(), @int.divides(), @class.de_morgan_thm()]))
  let t119 = @simp.asm_rewrite_tac(@list.List([sigma_1(), @calc_num.arith()]))
  let t118 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 1"))
  let t117 = @simp.rewrite_tac(@list.List([@int.prime(), @class.de_morgan_thm()]))
  let t116 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))
  let t115 = @simp.rewrite_tac(@list.List([sigma_prime()]))
  let t146 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t115), t116), t117), t118), t119), t120), t128), t132), t134), t135), t136), t137), t138), t142), t143), t144), t145), @int.arith_tac)
  sigma_prime_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) == (sigma(p) == p + 1)"), t146))
}

///|
let sigma_prime_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_PRIME_EQ")

///|
/// `SIGMA_PRIME_EQ`
pub fn sigma_prime_eq() -> @kernel.Thm {
  sigma_prime_eq_c.get()
}

///|
/// SIGMA_POW2
fn step_16() -> Unit raise {
  let t168 = @simp.rewrite_tac(@list.List([@arith.exp(), @arith.exp_add(), @calc_num.arith()]))
  let t167 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.add_assoc())]))
  let t166 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(SUC((k : Num)) <= k)"))]))
  let t165 = @simp.rewrite_tac(@list.List([@arith.le_antisym(), @sets.in_elim_thm(), @theorems.unwind_thm1()]))
  let t164 = @simp.rewrite_tac(@list.List([@sets.in_image(), @equal.gsym(@arith.le_antisym()), @arith.le_exp(), @calc_num.arith()]))
  let t163 = @simp.simp_tac(@list.List([@iterate.nsum_clauses(), @sets.finite_image(), @sets.finite_numseg_le()]))
  let t162 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{EXP(2, (i : Num)) | i <= (k : Num)} == IMAGE((i : Num) => EXP(2, i), {(i : Num) | i <= k})"))]))
  let t161 = @tactics.pop_assum(fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s159 = @tactics.mp_tac(x158)
    fn(x160 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s159(x160)
    }
  })
  let t157 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{EXP(2, (i : Num)) | i == SUC((k : Num)) || i <= k} == INSERT(EXP(2, SUC(k)), {EXP(2, (i : Num)) | i <= k})"))]))
  let t155 = @simp.rewrite_tac(@list.List([@calc_num.arith(), @iterate.nsum_sing()]))
  let t156 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{EXP(2, (i : Num)) | i == 0} == {EXP(2, 0)}"))])), t155), @tactics.all_tac])
  let t154 = @simp.rewrite_tac(@list.List([@arith.le()]))
  let t152 = @term_syntax.parse_term("(k : Num)")
  let t153 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t152)
  let t151 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) + 1 == (y : Num) → x == y - 1")))
  let t149 = @simp.simp_tac(@list.List([@prime.divides_primepow(), @prime.prime_2(), @sets.extension(), @sets.in_elim_thm()]))
  let t150 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac), t149), @tactics.all_tac])
  let t148 = @tactics.exists_tac(@term_syntax.parse_term("nsum({EXP(2, (i : Num)) | i <= (k : Num)}, (i : Num) => i)"))
  let t147 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t169 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([sigma(), @arith.exp_eq_0(), @calc_num.arith()]))), t147), t148), @tactics.conj_tac), t150), t151), t153), @nums.induct_tac), t154), t156), t157), t161), t162), t163), t164), t165), t166), @tactics.disch_tac), t167), t168), @int.arith_tac)
  sigma_pow2_c.set(@tactics.prove(@term_syntax.parse_term("∀ k : Num, sigma(EXP(2, k)) == EXP(2, k + 1) - 1"), t169))
}

///|
let sigma_pow2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_POW2")

///|
/// `SIGMA_POW2`
pub fn sigma_pow2() -> @kernel.Thm {
  sigma_pow2_c.get()
}

///|
/// SIGMA_MULTIPLICATIVE
fn step_17() -> Unit raise {
  let t215 = @meson.asm_meson_tac(@list.List([@prime.coprime_divisors(), @prime.coprime_sym(), @prime.coprime_divprod(), @prime.divides_rmul(), @prime.divides_refl(), @arith.mult_sym()]))
  let t214 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.divides_antisym())]))
  let t213 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s204 = @tactics.subst_all_tac(x203)
        fn(x205 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s204(x205)
        }
      })(@equal.sym(x206))
    })(((x211 : @kernel.Thm) => @lib.check(fn(x210 : @kernel.Thm) -> Bool raise {
      (fn(x208 : @kernel.Term) -> Bool raise {
        (fn(x207 : @kernel.Term) -> Bool raise {
          @kernel.is_var(x207)
        })(@kernel.rand(x208))
      })((fn(x209 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x209)
      })(x210))
    }, x211))(x212))
  }))
  let t202 = @simp.rewrite_tac(@list.List([@pair.pair_eq()]))
  let t198 = @term_syntax.parse_term("(z : Num)")
  let t199 = @term_syntax.parse_term("(y : Num)")
  let t200 = @term_syntax.parse_term("(x : Num)")
  let t201 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(w : Num)"), t200, t199, t198]))
  let t197 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_elim_thm()]))
  let t196 = @tactics.disch_then(@tactics.match_mp_tac)
  let t195 = @simp.rewrite_tac(@list.List([@trivia.o_def(), @class.eta_ax()]))
  let t188 = @meson.meson_tac(@list.List([@arith.mult_ac()]))
  let t187 = @simp.asm_rewrite_tac(@list.List([]))
  let t186 = @tactics.repeat_tac(@tactics.strip_tac)
  let t185 = @simp.rewrite_tac(@list.List([@int.divides()]))
  let t184 = @simp.rewrite_tac(@list.List([@prime.division_decomp()]))
  let t183 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t182 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc()), @theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t181 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool)) == (c && a && b)"))]))
  let t180 = @simp.rewrite_tac(@list.List([@pair.pair_eq()]))
  let t179 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_elim_thm(), @pair.exists_pair_thm()]))
  let t189 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac), t179), t180), t181), t182), t183), @tactics.eq_tac), t184), t185), t186), t187), t188), @tactics.all_tac])
  let t178 = @tactics.exists_tac(@term_syntax.parse_term("nsum(IMAGE(GABS((f : ((Num, Num)) -> Num) => ∀ x : Num, ∀ y : Num, GEQ(f((x, y)), x * y)), {((x : Num), (y : Num)) | divides(x, (a : Num)) && divides(y, (b : Num))}), (i : Num) => i)"))
  let t177 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t176 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t175 = @simp.asm_simp_tac(@list.List([finite_divisors(), mult_nsum()]))
  let t174 = @simp.asm_rewrite_tac(@list.List([sigma(), @arith.mult_eq_0()]))
  let t173 = @simp.asm_rewrite_tac(@list.List([sigma_0(), @arith.mult_clauses()]))
  let t172 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Num) == 0"))
  let t171 = @simp.asm_rewrite_tac(@list.List([sigma_0(), @arith.mult_clauses()]))
  let t170 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Num) == 0"))
  let t216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t170), t171), t172), t173), @tactics.disch_tac), t174), t175), t176), t177), t178), @tactics.conj_tac), t189), fn(x194 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x190
      let t193 = @equal.lhand(w)
      @tactics.mp_tac(@drule.part_match(fn(x192 : @kernel.Term) -> @kernel.Term raise {
        @equal.lhs(@kernel.rand(x192))
      }, @iterate.nsum_image())(t193))
    })(x194)(x194)
  }), t195), t196), t197), t201), t202), @tactics.strip_tac), t213), t214), t215)
  sigma_multiplicative_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, coprime((a, b)) → sigma(a * b) == sigma(a) * sigma(b)"), t216))
}

///|
let sigma_multiplicative_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_MULTIPLICATIVE")

///|
/// `SIGMA_MULTIPLICATIVE`
pub fn sigma_multiplicative() -> @kernel.Thm {
  sigma_multiplicative_c.get()
}

///|
/// PERFECT_EUCLID
fn step_18() -> Unit raise {
  let t233 = @tactics.undisch_tac(@term_syntax.parse_term("!((k : Num) == 0)"))
  let t232 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.exp()))]))
  let t231 = @simp.gen_rewrite_tac(fn(x228 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s229 = @equal.rand_conv(x228)
    fn(x230 : @kernel.Term) -> @kernel.Thm raise {
      s229(x230)
    }
  }, @list.List([@arith.mult_sym()]))
  let t227 = @simp.rewrite_tac(@list.List([@arith.mult_assoc()]))
  let t226 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_0()])), @tactics.all_tac])
  let t225 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((k : Num) == 0) → k - 1 + 1 == k")), @arith.exp_eq_0(), @arith.mult_eq_0(), @calc_num.arith()]))
  let t224 = @simp.asm_simp_tac(@list.List([perfect(), sigma_multiplicative(), sigma_prime(), sigma_pow2()]))
  let t222 = @simp.asm_simp_tac(@list.List([odd_pow2_minus1()]))
  let t223 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(coprime_odd_pow2()), t222), @tactics.all_tac])
  let t221 = @tactics.subgoal_then(@term_syntax.parse_term("coprime((EXP(2, (k : Num) - 1), EXP(2, k) - 1))"), fn(x218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s219 = @tactics.assume_tac(x218)
    fn(x220 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s219(x220)
    }
  })
  let t217 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith(), @prime.prime_0()]))
  let t234 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))), t217), @tactics.disch_tac), t221), t223), t224), t225), @tactics.conj_tac), t226), t227), t231), @tactics.ap_term_tac), t232), @tactics.ap_term_tac), t233), @int.arith_tac)
  perfect_euclid_c.set(@tactics.prove(@term_syntax.parse_term("∀ k : Num, prime(EXP(2, k) - 1) → perfect(EXP(2, k - 1) * (EXP(2, k) - 1))"), t234))
}

///|
let perfect_euclid_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERFECT_EUCLID")

///|
/// `PERFECT_EUCLID`
pub fn perfect_euclid() -> @kernel.Thm {
  perfect_euclid_c.get()
}

///|
/// PERFECT_EULER
fn step_19() -> Unit raise {
  let t326 = @tactics.undisch_tac(@term_syntax.parse_term("!((r : Num) == 0)"))
  let t325 = @simp.rewrite_tac(@list.List([@arith.lt_exp()]))
  let t324 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("EXP(2, 0) < (a : Num) → 1 < a")))
  let t323 = @simp.asm_rewrite_tac(@list.List([@arith.lt_mult_rcancel()]))
  let t322 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 * (d : Num) < (x : Num) * d → x * d < 1 + (d + (x * d - d))")))
  let t321 = @simp.rewrite_tac(@list.List([@arith.right_sub_distrib(), @arith.mult_clauses()]))
  let t320 = @simp.expand_tac("s")
  let t327 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.not_le()])), t320), t321), t322), t323), t324), t325), t326), @int.arith_tac)
  let t319 = @term_syntax.parse_term("!((d : Num) == 1)")
  let t328 = @tactics.then_tac(@tactics.map_every(fn(x316 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s317 = @tactics.undisch_tac(x316)
    fn(x318 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s317(x318)
    }
  }, @list.List([@term_syntax.parse_term("!((d : Num) == 0)"), t319])), @int.arith_tac)
  let t315 = @tactics.undisch_tac(@term_syntax.parse_term("!((r : Num) == 0)"))
  let t314 = @simp.rewrite_tac(@list.List([@arith.lt_exp(), @calc_num.arith()]))
  let t329 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("EXP(2, 1) < (a : Num) → 1 < a - 1"))), t314), t315), @int.arith_tac), t328, t327])
  let t313 = @tactics.repeat_tac(@tactics.conj_tac)
  let t312 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && !(b : Bool) → (a → b) → (c : Bool)")))
  let t311 = @simp.asm_rewrite_tac(@list.List([]))
  let t309 = @term_syntax.parse_term("(d : Num)")
  let t310 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("EXP(2, (r : Num) + 1) - 1"), t309]), sigma_mult()))
  let t308 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x301 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s302 = @tactics.assume_tac(x301)
      fn(x303 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s302(x303)
      }
    })(@equal.sym(x304))
  }, fn(x305 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s306 = @tactics.assume_tac(x305)
    fn(x307 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s306(x307)
    }
  }))
  let t299 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)")), @arith.exp_eq_0(), @calc_num.arith()]))
  let t298 = @tactics.match_mp_tac(@equal.gsym(@arith.sub_add()))
  let t297 = @simp.expand_tac("s")
  let t296 = @simp.asm_rewrite_tac(@list.List([]))
  let t295 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x288 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s289 = @tactics.assume_tac(x288)
      fn(x290 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s289(x290)
      }
    })(@equal.sym(x291))
  }, fn(x292 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s293 = @tactics.assume_tac(x292)
    fn(x294 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s293(x294)
    }
  }))
  let t300 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), sigma_prime_eq()])), t295), t296), t297), t298), t299), @tactics.all_tac])
  let t287 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 1"))
  let t286 = @list.List([@meson.asm_meson_tac(@list.List([@arith.even()])), @tactics.all_tac])
  let t285 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses()]))
  let t284 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 0"))
  let t283 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s281 = @tactics.mp_tac(x280)
    fn(x282 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s281(x282)
    }
  }))
  let t278 = @simp.simp_tac(@list.List([odd_pow2_minus1(), @arith.add_eq_0(), @calc_num.arith_eq()]))
  let t277 = @tactics.match_mp_tac(coprime_odd_pow2())
  let t279 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@prime.coprime_sym()])), t277), t278), @tactics.all_tac])
  let t274 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(mult_eq_coprime()))
  let t276 = @tactics.disch_then(fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s272 = @tactics.mp_tac(x271)
      fn(x273 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s272(x273)
      }
    })(t274(x275))
  })
  let t270 = @simp.rewrite_tac(@list.List([@arith.mult_assoc(), @equal.gsym(@bool.conjunct2(@arith.exp())), @arith.add1()]))
  let t269 = @tactics.first_x_assum(fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x261 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s262 = @tactics.mp_tac(x261)
      fn(x263 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s262(x263)
      }
    })(((x267 : @kernel.Thm) => @lib.check(fn(x266 : @kernel.Thm) -> Bool raise {
      (fn(x264 : @kernel.Term) -> Bool raise {
        @basics.is_eq(x264)
      })((fn(x265 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x265)
      })(x266))
    }, x267))(x268))
  })
  let t260 = @simp.rewrite_tac(@list.List([@arith.exp_eq_0(), @calc_num.arith()]))
  let t259 = @simp.rewrite_tac(@list.List([@arith.add_sub(), @arith.eq_mult_lcancel()]))
  let t258 = @tactics.exists_tac(@term_syntax.parse_term("(r : Num) + 1"))
  let t257 = @simp.asm_simp_tac(@list.List([sigma_multiplicative(), sigma_pow2(), coprime_odd_pow2(), @equal.gsym(@arith.not_even())]))
  let t256 = @simp.rewrite_tac(@list.List([perfect()]))
  let t255 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x249 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s250 = @tactics.assume_tac(x249)
    fn(x251 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s250(x251)
    }
  }, fn(x252 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s253 = @tactics.mp_tac(x252)
    fn(x254 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s253(x254)
    }
  }))
  let t248 = @simp.asm_rewrite_tac(@list.List([@arith.even_exp(), @arith.even_mult(), @calc_num.arith()]))
  let t247 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s242 = @tactics.assume_tac(x241)
    fn(x243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s242(x243)
    }
  }, fn(x244 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s245 = @tactics.subst_all_tac(x244)
    fn(x246 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s245(x246)
    }
  }))
  let t239 = @term_syntax.parse_term("(s : Num)")
  let t240 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r : Num)"), t239]))
  let t238 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm(), @equal.gsym(@arith.not_even())]))
  let t236 = @simp.asm_rewrite_tac(@list.List([]))
  let t237 = @list.List([@simp.asm_rewrite_tac(@list.List([perfect()])), t236])
  let t235 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t330 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), even_odd_decomp()))), t235), t237), t238), t240), t247), t248), t255), t256), t257), @tactics.disch_tac), t258), t259), t260), t269), t270), t276), @tactics.ants_tac), t279), t283), t284), t285), t286), t287), t300), t308), t310), t311), t312), t313), t329)
  perfect_euler_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, EVEN(n) && perfect(n) → (∃ k : Num, prime(EXP(2, k) - 1) && n == EXP(2, k - 1) * (EXP(2, k) - 1))"), t330))
}

///|
let perfect_euler_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERFECT_EULER")

///|
/// `PERFECT_EULER`
pub fn perfect_euler() -> @kernel.Thm {
  perfect_euler_c.get()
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
}
