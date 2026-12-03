// Translated from upstream Examples/gcdrecurrence.ml; edit this file directly.

///|
/// Examples/gcdrecurrence.ml:8
fn step_1() -> Unit raise {
  @int.prioritize_int(())
}

///|
/// INDUCT_SPECIAL
fn step_2() -> Unit raise {
  let t22 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t21 = @tactics.match_mp_tac(@kernel.assume_rule(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (P : (Num, Num) -> Bool)(m, n) → P(n, m + n)")))
  let t20 = @list.List([@tactics.all_tac, @tactics.asm_tac((x19 : @list.List[@kernel.Thm]) => @simp.gen_rewrite_tac(fn(x18 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x18
  }, x19))(@list.List([]))])
  let t17 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(fn(x14 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s15 = @tactics.subst_all_tac(x14)
    fn(x16 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s15(x16)
    }
  }))
  let t13 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t12 = @simp.rewrite_tac(@list.List([@arith.le_exists()]))
  let t10 = @int.arith_rule(@term_syntax.parse_term("(m : Num) <= (n : Num) || n <= m"))
  let t11 = @tactics.disj_cases_then(fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s8 = @tactics.mp_tac(x7)
    fn(x9 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s8(x9)
    }
  })(t10)
  let t6 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t5 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t4 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t3 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t2 = @wf.wf_induct_tac(@term_syntax.parse_term("(m : Num) + (n : Num)"))
  let t1 = @tactics.repeat_tac(@tactics.gen_tac)
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t1), t2), t3), t4), t5), t6), t11), t12), t13), t17), t20), t21), t22), @int.asm_arith_tac)
  induct_special_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (Num, Num) -> Bool, (∀ n : Num, P(0, n)) && (∀ m : Num, ∀ n : Num, P(m, n) == P(n, m)) && (∀ m : Num, ∀ n : Num, P(m, n) → P(n, m + n)) → (∀ m : Num, ∀ n : Num, P(m, n))"), t23))
}

///|
let induct_special_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDUCT_SPECIAL")

///|
/// `INDUCT_SPECIAL`
pub fn induct_special() -> @kernel.Thm {
  induct_special_c.get()
}

///|
/// INT_DIVISORS_RECURRENCE
fn step_3() -> Unit raise {
  let t77 = @meson.asm_meson_tac(@list.List([@prime.gcd_add(), @integer.int_divides_gcd(), @integer.int_gcd_sym(), @arith.add_sym(), @prime.gcd_sym()]))
  let t75 = @meson.meson_tac(@list.List([@prime.gcd_sym()]))
  let t76 = @list.List([@simp.asm_rewrite_tac(@list.List([@prime.gcd_0(), @integer.int_divides_0()])), t75, @tactics.all_tac])
  let t74 = @tactics.repeat_tac(@tactics.conj_tac)
  let t73 = @tactics.match_mp_tac(induct_special())
  let t70 = @kernel.assume_rule(@term_syntax.parse_term("∀ n : Num, coprime(((G : (Num) -> Int)(n + 1), G(n)))"))
  let t71 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num)"), t70))
  let t68 = @kernel.assume_rule(@term_syntax.parse_term("∀ n : Num, coprime(((G : (Num) -> Int)(n + 1), (b : Int)))"))
  let t69 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num)"), t68))
  let t67 = @simp.simp_tac(@list.List([@integer.int_gcd_pos(), @equal.gsym(@integer.int_divides_antisym_pos())]))
  let t66 = @simp.asm_rewrite_tac(@list.List([@arith.add1(), @int.arith_rule(@term_syntax.parse_term("(m : Num) + (p : Num) + 1 == m + (1 + p)"))]))
  let t72 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.add_clauses(), @bool.eqt_intro(@bool.spec_all(@integer.int_gcd_sym()))]))), t66), @tactics.gen_tac), t67), t69), t71), @int.integer_tac), @tactics.all_tac])
  let t65 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ p : Num, gcd(((G : (Num) -> Int)(m + p), G(m))) == gcd((G(m), G(p)))"), fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s63 = @tactics.assume_tac(x62)
    fn(x64 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s63(x64)
    }
  })
  let t60 = @simp.rewrite_tac(@list.List([@arith.add1()]))
  let t59 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((m : Num) + 1) == m + 2")), @calc_num.arith()]))
  let t58 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((m : Num) + (p : Num)) == m + (1 + p)"))]))
  let t57 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith(), @arith.add_clauses()]))
  let t56 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) + (p : Num) + 1 == m + (1 + p)"))]))
  let t55 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((m : Num)) + 1 == m + 2"))]))
  let t54 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((m : Num)) + (1 + (p : Num)) == m + p + 2"))]))
  let t61 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.add_clauses(), @arith.add_ac()])), @int.integer_tac), @tactics.all_tac])), t54), t55), t56), @nums.induct_tac), t57), t58), t59), t60), @int.arith_tac), @tactics.all_tac])
  let t53 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ p : Num, (G : (Num) -> Int)(m + (1 + p)) == G(m + 1) * G(p + 1) + (b : Int) * (G(m) * G(p))"), fn(x50 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s51 = @tactics.assume_tac(x50)
    fn(x52 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s51(x52)
    }
  })
  let t48 = @tactics.repeat_tac(@tactics.pop_assum(fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s46 = @tactics.mp_tac(x45)
    fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s46(x47)
    }
  }))
  let t44 = @simp.asm_rewrite_tac(@list.List([@arith.add1(), @int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 + 1 == n + 2"))]))
  let t40 = @term_syntax.parse_term("(n : Num)")
  let t43 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s38 = @tactics.assume_tac(x37)
      fn(x39 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s38(x39)
      }
    })(((x41 : @kernel.Thm) => @bool.spec(t40, x41))(x42))
  }))
  let t49 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_num.arith()])), @int.number_tac), @tactics.all_tac])), t43), t44), t48), @int.integer_tac), @tactics.all_tac])
  let t36 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, coprime(((G : (Num) -> Int)(n + 1), G(n)))"), fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s34 = @tactics.assume_tac(x33)
    fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s34(x35)
    }
  })
  let t31 = @tactics.repeat_tac(@tactics.pop_assum(fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s29 = @tactics.mp_tac(x28)
    fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s29(x30)
    }
  }))
  let t32 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) + 1 == n + 2"))]))), t31), @int.number_tac), @tactics.all_tac])
  let t27 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, coprime(((G : (Num) -> Int)(n + 1), (b : Int)))"), fn(x24 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s25 = @tactics.assume_tac(x24)
    fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s25(x26)
    }
  })
  let t78 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t27), t32), t36), t49), t53), t61), t65), t72), @tactics.gen_tac), t73), t74), t76), t77)
  int_divisors_recurrence_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : (Num) -> Int, ∀ a : Int, ∀ b : Int, G(0) == int_of_num(0) && G(1) == int_of_num(1) && coprime((a, b)) && (∀ n : Num, G(n + 2) == a * G(n + 1) + b * G(n)) → (∀ d : Int, ∀ m : Num, ∀ n : Num, (divides(d, G(m)) && divides(d, G(n))) == divides(d, G(gcd((m, n)))))"), t78))
}

///|
let int_divisors_recurrence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INT_DIVISORS_RECURRENCE")

///|
/// `INT_DIVISORS_RECURRENCE`
pub fn int_divisors_recurrence() -> @kernel.Thm {
  int_divisors_recurrence_c.get()
}

///|
/// INT_GCD_RECURRENCE
fn step_4() -> Unit raise {
  let t81 = @meson.asm_meson_tac(@list.List([int_divisors_recurrence()]))
  let t80 = @simp.rewrite_tac(@list.List([@integer.int_divides_antisym_divisors(), @integer.int_divides_gcd()]))
  let t79 = @simp.asm_simp_tac(@list.List([@equal.gsym(@integer.int_divides_antisym_pos()), @integer.int_gcd_pos()]))
  let t82 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t79), t80), t81)
  int_gcd_recurrence_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : (Num) -> Int, ∀ a : Int, ∀ b : Int, G(0) == int_of_num(0) && G(1) == int_of_num(1) && coprime((a, b)) && (∀ n : Num, G(n + 2) == a * G(n + 1) + b * G(n)) && (∀ n : Num, int_of_num(0) <= G(n)) → (∀ m : Num, ∀ n : Num, gcd((G(m), G(n))) == G(gcd((m, n))))"), t82))
}

///|
let int_gcd_recurrence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INT_GCD_RECURRENCE")

///|
/// `INT_GCD_RECURRENCE`
pub fn int_gcd_recurrence() -> @kernel.Thm {
  int_gcd_recurrence_c.get()
}

///|
/// GCD_RECURRENCE
fn step_5() -> Unit raise {
  let t88 = @equal.gsym(@int.num_gcd_v1())
  let t89 = @simp.asm_simp_tac(@list.List([@equal.gsym(@int.num_coprime()), @int.int_pos(), t88, @int.int_of_num_eq()]))
  let t86 = @equal.gsym(@int.int_of_num_mul())
  let t87 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm(), @equal.gsym(@int.int_of_num_add()), t86]))
  let t83 = @term_syntax.parse_term("int_of_num((b : Num))")
  let t84 = @term_syntax.parse_term("int_of_num((a : Num))")
  let t85 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("o(int_of_num, (G : (Num) -> Num))"), t84, t83]), int_gcd_recurrence()))
  let t90 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t85), t87), t89)
  gcd_recurrence_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : (Num) -> Num, ∀ a : Num, ∀ b : Num, G(0) == 0 && G(1) == 1 && coprime((a, b)) && (∀ n : Num, G(n + 2) == a * G(n + 1) + b * G(n)) → (∀ m : Num, ∀ n : Num, gcd((G(m), G(n))) == G(gcd((m, n))))"), t90))
}

///|
let gcd_recurrence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GCD_RECURRENCE")

///|
/// `GCD_RECURRENCE`
pub fn gcd_recurrence() -> @kernel.Thm {
  gcd_recurrence_c.get()
}

///|
/// DIVISORS_RECURRENCE
fn step_6() -> Unit raise {
  let t91 = @meson.meson_tac(@list.List([@prime.divisors_eq(), gcd_recurrence()]))
  let t92 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@prime.divides_gcd())])), t91)
  divisors_recurrence_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : (Num) -> Num, ∀ a : Num, ∀ b : Num, G(0) == 0 && G(1) == 1 && coprime((a, b)) && (∀ n : Num, G(n + 2) == a * G(n + 1) + b * G(n)) → (∀ d : Num, ∀ m : Num, ∀ n : Num, (divides(d, G(m)) && divides(d, G(n))) == divides(d, G(gcd((m, n)))))"), t92))
}

///|
let divisors_recurrence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVISORS_RECURRENCE")

///|
/// `DIVISORS_RECURRENCE`
pub fn divisors_recurrence() -> @kernel.Thm {
  divisors_recurrence_c.get()
}

///|
/// GCD_MERSENNE
fn step_7() -> Unit raise {
  let t107 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.int_pow_le_1())), @int.int_arith_tac)
  let t105 = @term_syntax.parse_term("(t : Int)")
  let t106 = @tactics.spec_tac(@term_syntax.parse_term("int_of_num(2)"), t105)
  let t108 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@int.int_reduce_conv(@term_syntax.parse_term("int_of_num(2) * int_of_num(2) - int_of_num(1)")))])), t106), @int.integer_tac), @int.int_arith_tac, t107])
  let t104 = @tactics.repeat_tac(@tactics.conj_tac)
  let t103 = @tactics.conv_tac(@int.int_reduce_conv)
  let t102 = @simp.rewrite_tac(@list.List([@int.int_pow_add(), @int.int_le_sub_ladd()]))
  let t100 = @term_syntax.parse_term("-int_of_num(2)")
  let t101 = @tactics.map_every(fn(x97 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s98 = @tactics.exists_tac(x97)
    fn(x99 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s98(x99)
    }
  }, @list.List([@term_syntax.parse_term("int_of_num(3)"), t100]))
  let t96 = @tactics.match_mp_tac(int_gcd_recurrence())
  let t93 = @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == (0 < n)"))
  let t94 = @equal.gsym(@int.int_of_num_pow())
  let t95 = @equal.gsym(@int.int_of_num_sub())
  let t109 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(@int.int_of_num_eq()), @int.num_gcd_v1(), t95, t94, @arith.exp_lt_0(), @calc_num.arith(), t93])), t96), t101), t102), t103), t104), t108)
  gcd_mersenne_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, gcd((EXP(2, m) - 1, EXP(2, n) - 1)) == EXP(2, gcd((m, n))) - 1"), t109))
}

///|
let gcd_mersenne_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GCD_MERSENNE")

///|
/// `GCD_MERSENNE`
pub fn gcd_mersenne() -> @kernel.Thm {
  gcd_mersenne_c.get()
}

///|
/// DIVIDES_MERSENNE
fn step_8() -> Unit raise {
  let t111 = @simp.simp_tac(@list.List([@arith.exp_eq_0(), @arith.eq_exp(), @calc_num.arith_eq(), @int.arith_rule(@term_syntax.parse_term("!((x : Num) == 0) && !((y : Num) == 0) → (x - 1 == y - 1) == (x == y)"))]))
  let t110 = @simp.rewrite_tac(@list.List([@prime.divides_gcd_left(), gcd_mersenne()]))
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t110), t111)
  divides_mersenne_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, divides(EXP(2, m) - 1, EXP(2, n) - 1) == divides(m, n)"), t112))
}

///|
let divides_mersenne_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVIDES_MERSENNE")

///|
/// `DIVIDES_MERSENNE`
pub fn divides_mersenne() -> @kernel.Thm {
  divides_mersenne_c.get()
}

///|
/// fib
fn step_9() -> Unit raise {
  fib_c.set(@define.define_(@term_syntax.parse_term("(fib : (Num) -> Num)(0) == 0 && fib(1) == 1 && (∀ n : Num, fib(n + 2) == fib(n + 1) + fib(n))")))
}

///|
let fib_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("fib")

///|
/// `fib`
pub fn fib() -> @kernel.Thm {
  fib_c.get()
}

///|
/// GCD_FIB
fn step_10() -> Unit raise {
  let t114 = @simp.rewrite_tac(@list.List([fib(), @prime.coprime_1()]))
  let t113 = @tactics.repeat_tac(@tactics.exists_tac(@term_syntax.parse_term("1")))
  let t115 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(gcd_recurrence()), t113), t114), @int.arith_tac)
  gcd_fib_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, gcd((fib(m), fib(n))) == fib(gcd((m, n)))"), t115))
}

///|
let gcd_fib_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GCD_FIB")

///|
/// `GCD_FIB`
pub fn gcd_fib() -> @kernel.Thm {
  gcd_fib_c.get()
}

///|
/// FIB_EQ_0
fn step_11() -> Unit raise {
  let t121 = @simp.rewrite_tac(@list.List([fib(), @calc_num.arith_eq()]))
  let t120 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t119 = @simp.simp_tac(@list.List([@arith.add1(), @arith.add_eq_0(), @calc_num.arith_eq()]))
  let t118 = @simp.rewrite_tac(@list.List([fib(), @int.arith_rule(@term_syntax.parse_term("SUC(SUC((n : Num))) == n + 2")), @arith.add_eq_0()]))
  let t117 = @tactics.match_mp_tac(@nums.num_induction())
  let t116 = @simp.rewrite_tac(@list.List([fib()]))
  let t122 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@nums.num_induction()), t116), t117), t118), t119), t120), t121)
  fib_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, (fib(n) == 0) == (n == 0)"), t122))
}

///|
let fib_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIB_EQ_0")

///|
/// `FIB_EQ_0`
pub fn fib_eq_0() -> @kernel.Thm {
  fib_eq_0_c.get()
}

///|
/// FIB_INCREASES_LE
fn step_12() -> Unit raise {
  let t126 = @simp.rewrite_tac(@list.List([@arith.add1(), fib(), @int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 + 1 == n + 2"))]))
  let t125 = @simp.rewrite_tac(@list.List([fib(), @calc_num.arith()]))
  let t124 = @tactics.match_mp_tac(@nums.num_induction())
  let t123 = @simp.rewrite_tac(@list.List([@arith.le_refl(), @arith.le_trans()]))
  let t127 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.transitive_stepwise_le()), t123), t124), t125), t126), @int.arith_tac)
  fib_increases_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → fib(m) <= fib(n)"), t127))
}

///|
let fib_increases_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIB_INCREASES_LE")

///|
/// `FIB_INCREASES_LE`
pub fn fib_increases_le() -> @kernel.Thm {
  fib_increases_le_c.get()
}

///|
/// FIB_INCREASES_LT
fn step_13() -> Unit raise {
  let t132 = @simp.rewrite_tac(@list.List([fib(), @arith.add1(), @int.arith_rule(@term_syntax.parse_term("((m : Num) < m + (n : Num)) == !(n == 0)")), fib_eq_0()]))
  let t131 = @simp.asm_simp_tac(@list.List([fib_increases_le(), @int.arith_rule(@term_syntax.parse_term("((m : Num) + 2 <= (n : Num)) == (SUC(m) < n)"))]))
  let t129 = @term_syntax.parse_term("fib((m : Num) + 2)")
  let t130 = @tactics.trans_tac(@arith.lte_trans())(t129)
  let t128 = @tactics.repeat_tac(@tactics.strip_tac)
  let t133 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@calc_num.arith()]))), t128), t130), t131), t132), @int.asm_arith_tac)
  fib_increases_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, 2 <= m && m < n → fib(m) < fib(n)"), t133))
}

///|
let fib_increases_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIB_INCREASES_LT")

///|
/// `FIB_INCREASES_LT`
pub fn fib_increases_lt() -> @kernel.Thm {
  fib_increases_lt_c.get()
}

///|
/// FIB_EQ_1
fn step_14() -> Unit raise {
  let t138 = @simp.rewrite_tac(@list.List([fib_eq_0(), @arith.add_eq_0(), @calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("((m : Num) + (n : Num) == 1) == (m == 0 && n == 1 || m == 1 && n == 0)"))]))
  let t137 = @simp.rewrite_tac(@list.List([fib(), @int.arith_rule(@term_syntax.parse_term("SUC(SUC((n : Num))) == n + 2"))]))
  let t136 = @simp.rewrite_tac(@list.List([fib(), @calc_num.arith()]))
  let t135 = @tactics.match_mp_tac(@nums.num_induction())
  let t134 = @simp.rewrite_tac(@list.List([fib(), @calc_num.arith()]))
  let t139 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@nums.num_induction()), t134), t135), t136), t137), t138), @int.arith_tac)
  fib_eq_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, (fib(n) == 1) == (n == 1 || n == 2)"), t139))
}

///|
let fib_eq_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIB_EQ_1")

///|
/// `FIB_EQ_1`
pub fn fib_eq_1() -> @kernel.Thm {
  fib_eq_1_c.get()
}

///|
/// DIVIDES_FIB
fn step_15() -> Unit raise {
  let t158 = @simp.rewrite_tac(@list.List([fib_eq_1(), fib()]))
  let t157 = @tactics.conv_tac(@equal.land_conv(@equal.sym_conv))
  let t156 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac])
  let t159 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("gcd(((m : Num), (n : Num))) == 1")), t156), @tactics.disch_tac), t157), t158), @int.asm_arith_tac)
  let t155 = @term_syntax.parse_term("(m : Num)")
  let t160 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("gcd(((m : Num), (n : Num)))"), t155]), fib_increases_lt())), @int.asm_arith_tac), t159])
  let t154 = @class.asm_cases_tac(@term_syntax.parse_term("2 <= gcd(((m : Num), (n : Num)))"))
  let t153 = @simp.asm_rewrite_tac(@list.List([@prime.gcd_refl(), @arith.lt_refl()]))
  let t152 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == (n : Num)"))
  let t151 = @list.List([@meson.asm_meson_tac(@list.List([@prime.gcd_zero()])), @tactics.all_tac])
  let t150 = @class.asm_cases_tac(@term_syntax.parse_term("gcd(((m : Num), (n : Num))) == 0"))
  let t149 = @simp.asm_rewrite_tac(@list.List([@arith.le_lt()]))
  let t148 = @class.asm_cases_tac(@term_syntax.parse_term("gcd(((m : Num), (n : Num))) == m"))
  let t147 = @simp.asm_rewrite_tac(@list.List([@prime.gcd_0()]))
  let t146 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t145 = @simp.asm_rewrite_tac(@list.List([@prime.gcd_0(), fib(), fib_eq_0(), @calc_num.arith()]))
  let t144 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t143 = @simp.rewrite_tac(@list.List([@int.gcd()]))
  let t141 = @term_syntax.parse_term("(m : Num)")
  let t142 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("gcd(((m : Num), (n : Num)))"), t141]), @int.divides_le()))
  let t140 = @simp.rewrite_tac(@list.List([@prime.divides_gcd_left(), gcd_fib()]))
  let t161 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t140), t142), t143), t144), t145), t146), t147), t148), t149), t150), t151), t152), t153), t154), t160)
  divides_fib_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, divides(fib(m), fib(n)) == (divides(m, n) || n == 0 || m == 2)"), t161))
}

///|
let divides_fib_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVIDES_FIB")

///|
/// `DIVIDES_FIB`
pub fn divides_fib() -> @kernel.Thm {
  divides_fib_c.get()
}

///|
/// pellx
fn step_16() -> Unit raise {
  pellx_c.set(@define.define_(@term_syntax.parse_term("(∀ a : Num, (pellx : (Num, Num) -> Num)(a, 0) == 1) && (∀ a : Num, pellx(a, 1) == a) && (∀ a : Num, ∀ n : Num, pellx(a, n + 2) == 2 * (a * pellx(a, n + 1)) - pellx(a, n))")))
}

///|
let pellx_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pellx")

///|
/// `pellx`
pub fn pellx() -> @kernel.Thm {
  pellx_c.get()
}

///|
/// pelly
fn step_17() -> Unit raise {
  pelly_c.set(@define.define_(@term_syntax.parse_term("(∀ a : Num, (pelly : (Num, Num) -> Num)(a, 0) == 0) && (∀ a : Num, pelly(a, 1) == 1) && (∀ a : Num, ∀ n : Num, pelly(a, n + 2) == 2 * (a * pelly(a, n + 1)) - pelly(a, n))")))
}

///|
let pelly_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pelly")

///|
/// `pelly`
pub fn pelly() -> @kernel.Thm {
  pelly_c.get()
}

///|
/// PELLY_INCREASES
fn step_18() -> Unit raise {
  let t166 = @simp.rewrite_tac(@list.List([@arith.mult_assoc(), @arith.le_mult_rcancel()]))
  let t165 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) <= (b : Num) → a - (c : Num) <= b - c")))
  let t163 = @term_syntax.parse_term("2 * pelly((a : Num), (n : Num) + 1) - pelly(a, n)")
  let t164 = @tactics.trans_tac(@arith.le_trans())(t163)
  let t162 = @simp.asm_simp_tac(@list.List([pelly(), @calc_num.arith(), @arith.le_1(), @arith.add1(), @int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 + 1 == n + 2"))]))
  let t167 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))), @tactics.disch_tac), @nums.induct_tac), t162), t164), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t165), t166), @int.asm_arith_tac)
  pelly_increases_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, !(a == 0) → pelly(a, n) <= pelly(a, n + 1)"), t167))
}

///|
let pelly_increases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PELLY_INCREASES")

///|
/// `PELLY_INCREASES`
pub fn pelly_increases() -> @kernel.Thm {
  pelly_increases_c.get()
}

///|
/// GCD_PELLY
fn step_19() -> Unit raise {
  let t182 = @simp.asm_simp_tac(@list.List([@arith.mult_clauses(), pelly_increases()]))
  let t181 = @simp.rewrite_tac(@list.List([@arith.le_mult_rcancel()]))
  let t179 = @term_syntax.parse_term("1 * pelly((a : Num), (n : Num) + 1)")
  let t180 = @tactics.trans_tac(@arith.le_trans())(t179)
  let t178 = @tactics.match_mp_tac(@equal.gsym(@int.int_of_num_sub()))
  let t177 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(a : Int) + -int_of_num(1) * (b : Int) == a - b"))]))
  let t176 = @simp.rewrite_tac(@list.List([@int.int_of_num_mul(), @arith.mult_assoc()]))
  let t175 = @simp.rewrite_tac(@list.List([pelly(), @int.int_pos(), @integer.int_coprime_neg(), @integer.int_coprime_1()]))
  let t173 = @term_syntax.parse_term("-int_of_num(1)")
  let t174 = @tactics.map_every(fn(x170 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s171 = @tactics.exists_tac(x170)
    fn(x172 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s171(x172)
    }
  }, @list.List([@term_syntax.parse_term("int_of_num(2) * int_of_num((a : Num))"), t173]))
  let t169 = @tactics.match_mp_tac(int_gcd_recurrence())
  let t168 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_eq()), @int.num_gcd_v1()]))
  let t183 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))), @tactics.disch_tac), t168), t169), t174), t175), @tactics.gen_tac), t176), t177), t178), t180), t181), t182), @int.asm_arith_tac)
  gcd_pelly_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ m : Num, ∀ n : Num, !(a == 0) → gcd((pelly(a, m), pelly(a, n))) == pelly(a, gcd((m, n)))"), t183))
}

///|
let gcd_pelly_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GCD_PELLY")

///|
/// `GCD_PELLY`
pub fn gcd_pelly() -> @kernel.Thm {
  gcd_pelly_c.get()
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
