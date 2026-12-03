// Translated from upstream Tutorial/Recursive_definitions.ml; edit this file directly.

///|
/// fib
fn step_1() -> Unit raise {
  fib_c.set(@define.define_(@term_syntax.parse_term("(fib : (Num) -> Num)((n : Num)) == (if n == 0 || n == 1 { 1 } else { fib(n - 1) + fib(n - 2) })")))
}

///|
let fib_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("fib")

///|
/// `fib`
pub fn fib() -> @kernel.Thm {
  fib_c.get()
}

///|
/// fib2
fn step_2() -> Unit raise {
  fib2_c.set(@define.define_(@term_syntax.parse_term("(fib2 : (Num) -> Num)(0) == 1 && fib2(1) == 1 && fib2((n : Num) + 2) == fib2(n) + fib2(n + 1)")))
}

///|
let fib2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("fib2")

///|
/// `fib2`
pub fn fib2() -> @kernel.Thm {
  fib2_c.get()
}

///|
/// halve
fn step_3() -> Unit raise {
  halve_c.set(@define.define_(@term_syntax.parse_term("(halve : (Num) -> Num)(2 * (n : Num)) == n")))
}

///|
let halve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halve")

///|
/// `halve`
pub fn halve() -> @kernel.Thm {
  halve_c.get()
}

///|
/// unknown
fn step_4() -> Unit raise {
  unknown_c.set(@define.define_(@term_syntax.parse_term("(unknown : (Num) -> _)((n : Num)) == unknown(n + 1)")))
}

///|
let unknown_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("unknown")

///|
/// `unknown`
pub fn unknown() -> @kernel.Thm {
  unknown_c.get()
}

///|
/// Tutorial/Recursive_definitions.ml:13
fn step_5() -> Unit raise {
  ignore(@define.define_(@term_syntax.parse_term("∀ n : Num, (collatz : (Num) -> Num)(n) == (if n <= 1 { n } else { if EVEN(n) { collatz(DIV(n, 2)) } else { collatz(3 * n + 1) } })")))
}

///|
/// fusc_def
fn step_6() -> Unit raise {
  fusc_def_c.set(@define.define_(@term_syntax.parse_term("(fusc : (Num) -> Num)(2 * (n : Num)) == (if n == 0 { 0 } else { fusc(n) }) && fusc(2 * n + 1) == (if n == 0 { 1 } else { fusc(n) + fusc(n + 1) })")))
}

///|
let fusc_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("fusc_def")

///|
/// `fusc_def`
pub fn fusc_def() -> @kernel.Thm {
  fusc_def_c.get()
}

///|
/// fusc
fn step_7() -> Unit raise {
  let t2 = @term_syntax.parse_term("(n : Num)")
  let t3 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("0"), t2)]), fusc_def()))
  let t1 = @simp.asm_rewrite_tac(@list.List([]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([fusc_def()])), @class.cond_cases_tac), t1), t3), @int.arith_tac)
  fusc_c.set(@tactics.prove(@term_syntax.parse_term("fusc(0) == 0 && fusc(1) == 1 && fusc(2 * (n : Num)) == fusc(n) && fusc(2 * n + 1) == fusc(n) + fusc(n + 1)"), t4))
}

///|
let fusc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("fusc")

///|
/// `fusc`
pub fn fusc() -> @kernel.Thm {
  fusc_c.get()
}

///|
/// binom
fn step_8() -> Unit raise {
  binom_c.set(@define.define_(@term_syntax.parse_term("(∀ n : Num, (binom : ((Num, Num)) -> Num)((n, 0)) == 1) && (∀ k : Num, binom((0, SUC(k))) == 0) && (∀ n : Num, ∀ k : Num, binom((SUC(n), SUC(k))) == binom((n, SUC(k))) + binom((n, k)))")))
}

///|
let binom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("binom")

///|
/// `binom`
pub fn binom() -> @kernel.Thm {
  binom_c.get()
}

///|
/// BINOM_LT
fn step_9() -> Unit raise {
  let t6 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) < (k : Num) → n < SUC(k)")), @calc_num.arith()]))
  let t5 = @simp.rewrite_tac(@list.List([binom(), @calc_num.arith(), @arith.lt_suc(), @arith.lt()]))
  let t7 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @nums.induct_tac), t5), t6)
  binom_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ k : Num, n < k → binom((n, k)) == 0"), t7))
}

///|
let binom_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BINOM_LT")

///|
/// `BINOM_LT`
pub fn binom_lt() -> @kernel.Thm {
  binom_lt_c.get()
}

///|
/// BINOM_REFL
fn step_10() -> Unit raise {
  let t8 = @tactics.then_tac(@nums.induct_tac, @simp.asm_simp_tac(@list.List([binom(), binom_lt(), @arith.lt(), @calc_num.arith()])))
  binom_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, binom((n, n)) == 1"), t8))
}

///|
let binom_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BINOM_REFL")

///|
/// `BINOM_REFL`
pub fn binom_refl() -> @kernel.Thm {
  binom_refl_c.get()
}

///|
/// BINOM_FACT
fn step_11() -> Unit raise {
  let t22 = @tactics.conv_tac(@grobner.num_ring)
  let t21 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.fact(), binom()]))
  let t20 = @tactics.pop_assum(fn(x17 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s18 = @tactics.mp_tac(x17)
    fn(x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s18(x19)
    }
  })
  let t13 = @term_syntax.parse_term("SUC((k : Num))")
  let t16 = @tactics.first_x_assum(fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x10 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s11 = @tactics.mp_tac(x10)
      fn(x12 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s11(x12)
      }
    })(((x14 : @kernel.Thm) => @bool.spec(t13, x14))(x15))
  })
  let t9 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.fact(), @arith.mult_clauses(), binom()]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.fact(), @arith.add_clauses(), @arith.mult_clauses(), binom_refl()]))), @nums.induct_tac), t9), t16), t20), t21), t22)
  binom_fact_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ k : Num, FACT(n) * (FACT(k) * binom((n + k, k))) == FACT(n + k)"), t23))
}

///|
let binom_fact_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BINOM_FACT")

///|
/// `BINOM_FACT`
pub fn binom_fact() -> @kernel.Thm {
  binom_fact_c.get()
}

///|
/// BINOMIAL_THEOREM
fn step_12() -> Unit raise {
  let t38 = @simp.rewrite_tac(@list.List([@arith.mult_ac()]))
  let t37 = @simp.simp_tac(@list.List([@calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("(k : Num) <= (n : Num) → SUC(n) - k == SUC(n - k)")), @arith.exp()]))
  let t36 = @simp.simp_tac(@list.List([binom_lt(), @arith.lt(), @arith.mult_clauses(), @arith.add_clauses(), @arith.sub_0(), @arith.exp(), binom()]))
  let t35 = @simp.simp_tac(@list.List([@iterate.nsum_clauses_left(), @arith.le_0()]))
  let t34 = @simp.rewrite_tac(@list.List([@iterate.nsum_clauses_numseg(), @equal.gsym(@arith.add1()), @arith.le_suc(), @arith.le_0()]))
  let t32 = @term_syntax.parse_term("nsum(op_dot_dot((m : Num) + 1, (n : Num) + 1), (i : Num) => (f : (Num) -> Num)(i))")
  let t33 = @simp.simp_tac(@list.List([@arith.add1(), @equal.sym(@simp.rewrite_conv(@list.List([@iterate.nsum_offset()]))(t32))]))
  let t30 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp())]))
  let t31 = @list.List([@simp.rewrite_tac(@list.List([@arith.mult_ac(), @arith.sub_suc()])), t30])
  let t29 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) == (e : Num) && (b : Num) == (c : Num) + (d : Num) → a + b == c + (d + e)")))
  let t28 = @simp.rewrite_tac(@list.List([@arith.right_add_distrib(), @iterate.nsum_add_numseg(), @arith.mult_clauses(), @arith.sub_0()]))
  let t26 = @equal.gsym(@iterate.nsum_lmul())
  let t27 = @simp.asm_rewrite_tac(@list.List([@arith.exp(), binom(), @equal.gsym(@arith.add1()), t26]))
  let t25 = @simp.simp_tac(@list.List([@iterate.nsum_clauses_left(), @arith.add1(), @int.arith_rule(@term_syntax.parse_term("0 <= (n : Num) + 1")), @iterate.nsum_offset()]))
  let t24 = @simp.rewrite_tac(@list.List([@iterate.nsum_sing_numseg(), binom(), @arith.sub_refl(), @arith.exp(), @arith.mult_clauses()]))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@arith.exp()]))), t24), t25), t27), t28), t29), @tactics.conj_tac), t31), t33), t34), t35), t36), t37), t38)
  binomial_theorem_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, EXP((x : Num) + (y : Num), n) == nsum(op_dot_dot(0, n), (k : Num) => binom((n, k)) * (EXP(x, k) * EXP(y, n - k)))"), t39))
}

///|
let binomial_theorem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BINOMIAL_THEOREM")

///|
/// `BINOMIAL_THEOREM`
pub fn binomial_theorem() -> @kernel.Thm {
  binomial_theorem_c.get()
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
}
