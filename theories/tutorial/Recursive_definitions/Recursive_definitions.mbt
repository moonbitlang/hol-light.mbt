// Translated from upstream Tutorial/Recursive_definitions.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Tutorial/Recursive_definitions")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// fib
fn step_1() -> Unit raise {
  thm_store.set("fib", @define.define_(@term_syntax.parse_term("(fib : (Num) -> Num)((n : Num)) == (if n == 0 || n == 1 { 1 } else { fib(n - 1) + fib(n - 2) })")))
}

///|
/// fib2
fn step_2() -> Unit raise {
  thm_store.set("fib2", @define.define_(@term_syntax.parse_term("(fib2 : (Num) -> Num)(0) == 1 && fib2(1) == 1 && fib2((n : Num) + 2) == fib2(n) + fib2(n + 1)")))
}

///|
/// halve
fn step_3() -> Unit raise {
  thm_store.set("halve", @define.define_(@term_syntax.parse_term("(halve : (Num) -> Num)(2 * (n : Num)) == n")))
}

///|
/// unknown
fn step_4() -> Unit raise {
  thm_store.set("unknown", @define.define_(@term_syntax.parse_term("(unknown : (Num) -> _)((n : Num)) == unknown(n + 1)")))
}

///|
/// Tutorial/Recursive_definitions.ml:13
fn step_5() -> Unit raise {
  ignore(@define.define_(@term_syntax.parse_term("∀ n : Num, (collatz : (Num) -> Num)(n) == (if n <= 1 { n } else { if EVEN(n) { collatz(DIV(n, 2)) } else { collatz(3 * n + 1) } })")))
}

///|
/// fusc_def
fn step_6() -> Unit raise {
  thm_store.set("fusc_def", @define.define_(@term_syntax.parse_term("(fusc : (Num) -> Num)(2 * (n : Num)) == (if n == 0 { 0 } else { fusc(n) }) && fusc(2 * n + 1) == (if n == 0 { 1 } else { fusc(n) + fusc(n + 1) })")))
}

///|
/// fusc
fn step_7() -> Unit raise {
  let t2 = @term_syntax.parse_term("(n : Num)")
  let t3 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("0"), t2)]), thm_store.get("fusc_def")))
  let t1 = @simp.asm_rewrite_tac(@list.List([]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("fusc_def")])), @class.cond_cases_tac), t1), t3), @int.arith_tac)
  thm_store.set("fusc", @tactics.prove(@term_syntax.parse_term("fusc(0) == 0 && fusc(1) == 1 && fusc(2 * (n : Num)) == fusc(n) && fusc(2 * n + 1) == fusc(n) + fusc(n + 1)"), t4))
}

///|
/// binom
fn step_8() -> Unit raise {
  thm_store.set("binom", @define.define_(@term_syntax.parse_term("(∀ n : Num, (binom : ((Num, Num)) -> Num)((n, 0)) == 1) && (∀ k : Num, binom((0, SUC(k))) == 0) && (∀ n : Num, ∀ k : Num, binom((SUC(n), SUC(k))) == binom((n, SUC(k))) + binom((n, k)))")))
}

///|
/// BINOM_LT
fn step_9() -> Unit raise {
  let t6 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) < (k : Num) → n < SUC(k)")), @calc_num.thm("ARITH")]))
  let t5 = @simp.rewrite_tac(@list.List([thm_store.get("binom"), @calc_num.thm("ARITH"), @arith.thm("LT_SUC"), @arith.thm("LT")]))
  let t7 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @nums.induct_tac), t5), t6)
  thm_store.set("BINOM_LT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ k : Num, n < k → binom((n, k)) == 0"), t7))
}

///|
/// BINOM_REFL
fn step_10() -> Unit raise {
  let t8 = @tactics.then_tac(@nums.induct_tac, @simp.asm_simp_tac(@list.List([thm_store.get("binom"), thm_store.get("BINOM_LT"), @arith.thm("LT"), @calc_num.thm("ARITH")])))
  thm_store.set("BINOM_REFL", @tactics.prove(@term_syntax.parse_term("∀ n : Num, binom((n, n)) == 1"), t8))
}

///|
/// BINOM_FACT
fn step_11() -> Unit raise {
  let t22 = @tactics.conv_tac(@grobner.num_ring)
  let t21 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("FACT"), thm_store.get("binom")]))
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
  let t9 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("FACT"), @arith.thm("MULT_CLAUSES"), thm_store.get("binom")]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.thm("FACT"), @arith.thm("ADD_CLAUSES"), @arith.thm("MULT_CLAUSES"), thm_store.get("BINOM_REFL")]))), @nums.induct_tac), t9), t16), t20), t21), t22)
  thm_store.set("BINOM_FACT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ k : Num, FACT(n) * (FACT(k) * binom((n + k, k))) == FACT(n + k)"), t23))
}

///|
/// BINOMIAL_THEOREM
fn step_12() -> Unit raise {
  let t38 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_AC")]))
  let t37 = @simp.simp_tac(@list.List([@calc_num.thm("ARITH"), @int.arith_rule(@term_syntax.parse_term("(k : Num) <= (n : Num) → SUC(n) - k == SUC(n - k)")), @arith.thm("EXP")]))
  let t36 = @simp.simp_tac(@list.List([thm_store.get("BINOM_LT"), @arith.thm("LT"), @arith.thm("MULT_CLAUSES"), @arith.thm("ADD_CLAUSES"), @arith.thm("SUB_0"), @arith.thm("EXP"), thm_store.get("binom")]))
  let t35 = @simp.simp_tac(@list.List([@iterate.thm("NSUM_CLAUSES_LEFT"), @arith.thm("LE_0")]))
  let t34 = @simp.rewrite_tac(@list.List([@iterate.thm("NSUM_CLAUSES_NUMSEG"), @equal.gsym(@arith.thm("ADD1")), @arith.thm("LE_SUC"), @arith.thm("LE_0")]))
  let t32 = @term_syntax.parse_term("nsum(op_dot_dot((m : Num) + 1, (n : Num) + 1), (i : Num) => (f : (Num) -> Num)(i))")
  let t33 = @simp.simp_tac(@list.List([@arith.thm("ADD1"), @equal.sym(@simp.rewrite_conv(@list.List([@iterate.thm("NSUM_OFFSET")]))(t32))]))
  let t30 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("EXP"))]))
  let t31 = @list.List([@simp.rewrite_tac(@list.List([@arith.thm("MULT_AC"), @arith.thm("SUB_SUC")])), t30])
  let t29 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) == (e : Num) && (b : Num) == (c : Num) + (d : Num) → a + b == c + (d + e)")))
  let t28 = @simp.rewrite_tac(@list.List([@arith.thm("RIGHT_ADD_DISTRIB"), @iterate.thm("NSUM_ADD_NUMSEG"), @arith.thm("MULT_CLAUSES"), @arith.thm("SUB_0")]))
  let t26 = @equal.gsym(@iterate.thm("NSUM_LMUL"))
  let t27 = @simp.asm_rewrite_tac(@list.List([@arith.thm("EXP"), thm_store.get("binom"), @equal.gsym(@arith.thm("ADD1")), t26]))
  let t25 = @simp.simp_tac(@list.List([@iterate.thm("NSUM_CLAUSES_LEFT"), @arith.thm("ADD1"), @int.arith_rule(@term_syntax.parse_term("0 <= (n : Num) + 1")), @iterate.thm("NSUM_OFFSET")]))
  let t24 = @simp.rewrite_tac(@list.List([@iterate.thm("NSUM_SING_NUMSEG"), thm_store.get("binom"), @arith.thm("SUB_REFL"), @arith.thm("EXP"), @arith.thm("MULT_CLAUSES")]))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@arith.thm("EXP")]))), t24), t25), t27), t28), t29), @tactics.conj_tac), t31), t33), t34), t35), t36), t37), t38)
  thm_store.set("BINOMIAL_THEOREM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, EXP((x : Num) + (y : Num), n) == nsum(op_dot_dot(0, n), (k : Num) => binom((n, k)) * (EXP(x, k) * EXP(y, n - k)))"), t39))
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
