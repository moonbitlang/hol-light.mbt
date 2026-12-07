// Translated from upstream EC/excluderoots.ml; edit this file directly.

///|
/// num_modinv
fn step_1() -> Unit {
  fn gcdex(x1 : @num.Num, x2 : @num.Num) -> ((@num.Num, @num.Num)) raise {
    let (m, n) = (x1, x2)
    if @num.lt_num(n, m) {
      let (x, y) = gcdex(n, m)
      (y, x)
    } else {
      if @num.eq_num(m, @num.num_of_int64(0L)) {
        let t3 = @num.num_of_int64(1L)
        (@num.num_of_int64(0L), t3)
      } else {
        let q = @num.quo_num(n, m)
        let r = @num.sub_num(n, @num.mult_num(q, m))
        let (x_1, y_1) = gcdex(r, m)
        (@num.sub_num(y_1, @num.mult_num(q, x_1)), x_1)
      }
    }
  }
  num_modinv_c.set(fn(x4 : @num.Num) -> ((@num.Num) -> @num.Num raise) {
    let p = x4
    fn(x5 : @num.Num) -> @num.Num raise {
      let n_1 = x5
      let (x_2, _) = gcdex(n_1, p)
      if @num.eq_num(@num.mod_num(@num.mult_num(x_2, n_1), p), @pocklington.num_1()) {
        @num.mod_num(x_2, p)
      } else {
        raise Failure("num_modinv")
      }
    }
  })
}

///|
let num_modinv_c : @lib.Cell[(@num.Num) -> ((@num.Num) -> @num.Num raise) raise] = @lib.Cell::new("num_modinv")

///|
/// `num_modinv`
pub fn num_modinv(x : @num.Num) -> ((@num.Num) -> @num.Num raise) raise {
  (num_modinv_c.get())(x)
}

///|
/// EXCLUDE_MODULAR_CUBIC_ROOTS
fn step_2() -> Unit raise {
  let t73 = @simp.asm_simp_tac(@list.List([@prime.thm("PRIME_IMP_NZ"), @int.arith_rule(@term_syntax.parse_term("!((p : Num) == 0) → SUC(p - 1) == p"))]))
  let t72 = @simp.asm_simp_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.thm("EXP"))), @int.thm("CONG"), @arith.thm("MOD_LT")]))
  let t69 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("op_eq_eq(EXP((x : Num), (a : Num)), 1, mod((p : Num))) → op_eq_eq(x * EXP(x, a), x, mod(p))")))
  let t71 = @tactics.disch_then(fn(x70 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s67 = @tactics.mp_tac(x66)
      fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s67(x68)
      }
    })(t69(x70))
  })
  let t65 = @simp.asm_rewrite_tac(@list.List([]))
  let t63 = @term_syntax.parse_term("(p : Num)")
  let t64 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t63]), @pocklington.thm("FERMAT_LITTLE_PRIME")))
  let t62 = @simp.rewrite_tac(@list.List([@int.thm("INT_OF_NUM_POW"), @int.thm("INT_OF_NUM_REM"), @int.thm("INT_OF_NUM_EQ")]))
  let t61 = @tactics.repeat_tac(@tactics.strip_tac)
  let t60 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t59 = @simp.rewrite_tac(@list.List([@int.thm("INT_POW_REM"), @equal.gsym(@int.thm("num_coprime")), @int.thm("INT_OF_NUM_LT")]))
  let t58 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_FORALL_POS")), @theorems.thm("IMP_CONJ")]))
  let t55 = @term_syntax.parse_term("(x : Int)")
  let t56 = @tactics.spec_tac(@term_syntax.parse_term("rem((x : Int), int_of_num((p : Num)))"), t55)
  let t54 = @simp.asm_simp_tac(@list.List([@int.thm("INT_OF_NUM_EQ"), @prime.thm("PRIME_IMP_NZ"), @int.thm("INT_OF_NUM_LT"), @arith.thm("LE_1")]))
  let t57 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@int.thm("INT_REM_POS_EQ"), @int.thm("INT_LT_REM_EQ")])), t54), t56])
  let t53 = @tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= rem((x : Int), int_of_num((p : Num))) && rem(x, int_of_num(p)) < int_of_num(p)"), fn(x50 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s51 = @tactics.mp_tac(x50)
    fn(x52 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s51(x52)
    }
  })
  let t49 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_POW_REM"))]))
  let t48 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_REM_EQ"))]))
  let t45 = @simp.rewrite_tac(@list.List([@int.thm("INT_REM_MOD_SELF")]))
  let t43 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("coprime(((b : Int), (p : Int))) → op_eq_eq(rem(b, p), b, mod(p)) → coprime((rem(b, p), p))")))
  let t46 = @tactics.then_tac(@tactics.disch_then(fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s41 = @tactics.mp_tac(x40)
      fn(x42 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s41(x42)
      }
    })(t43(x44))
  }), t45)
  let t37 = @drule.match_mp(@int.thm("DIVIDES_LE"))
  let t39 = @tactics.disch_then(fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x34 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s35 = @tactics.mp_tac(x34)
      fn(x36 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s35(x36)
      }
    })(t37(x38))
  })
  let t33 = @simp.asm_simp_tac(@list.List([@prime.thm("PRIME_COPRIME_EQ")]))
  let t32 = @simp.once_rewrite_tac(@list.List([@prime.thm("COPRIME_SYM")]))
  let t31 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("num_coprime"))]))
  let t30 = @tactics.repeat_tac(@tactics.disch_tac)
  let t29 = @simp.rewrite_tac(@list.List([@int.thm("INT_OF_NUM_EQ"), @int.thm("INT_OF_NUM_LT")]))
  let t28 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t27 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_FORALL_POS")), @theorems.thm("IMP_CONJ")]))
  let t24 = @term_syntax.parse_term("(x : Int)")
  let t25 = @tactics.spec_tac(@term_syntax.parse_term("rem((b : Int), int_of_num((p : Num)))"), t24)
  let t23 = @simp.asm_simp_tac(@list.List([@int.thm("INT_OF_NUM_EQ"), @prime.thm("PRIME_IMP_NZ"), @int.thm("INT_OF_NUM_LT"), @arith.thm("LE_1")]))
  let t26 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@int.thm("INT_REM_POS_EQ"), @int.thm("INT_LT_REM_EQ")])), t23), t25])
  let t22 = @tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= rem((b : Int), int_of_num((p : Num))) && rem(b, int_of_num(p)) < int_of_num(p)"), fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s20 = @tactics.mp_tac(x19)
    fn(x21 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s20(x21)
    }
  })
  let t18 = @tactics.undisch_tac(@term_syntax.parse_term("!(rem((b : Int), int_of_num((p : Num))) == int_of_num(0))"))
  let t17 = @simp.rewrite_tac(@list.List([@int.thm("INT_REM_MOD_SELF")]))
  let t47 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.integer_rule(@term_syntax.parse_term("op_eq_eq(rem((b : Int), (p : Int)), b, mod(p)) && coprime((rem(b, p), p)) → coprime((b, p))"))), t17), t18), t22), t26), t27), t28), t29), t30), t31), t32), t33), t39), @int.asm_arith_tac), t46])
  let t14 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq(pow((x : Int), 3) + ((a : Int) * x + (b : Int)), int_of_num(0), mod((p : Int))) → coprime((b, p)) → coprime((x, p))")))
  let t16 = @tactics.first_x_assum(fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x11 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s12 = @tactics.mp_tac(x11)
      fn(x13 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s12(x13)
      }
    })(t14(x15))
  })
  let t10 = @tactics.match_mp_tac(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((xp : Int), (x : Int), mod((p : Int))) → op_eq_eq(xp, (c2 : Int) * pow(x, 2) + ((c1 : Int) * x + (c0 : Int)), mod(p)) → op_eq_eq(int_of_num(0), c2 * pow(x, 2) + ((c1 - int_of_num(1)) * x + c0), mod(p))")))
  let t9 = @simp.asm_rewrite_tac(@list.List([]))
  let t74 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x6 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x6
    let t8 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.repeat_tac(@tactics.disch_tac), t8)
  }), t9), t10), t16), @tactics.ants_tac), t47), t48), t49), t53), t57), t58), t59), t60), t61), t62), t64), t65), t71), t72), t73)
  let lemma_flt = @tactics.prove(@term_syntax.parse_term("(op_eq_eq(pow((x : Int), 3) + ((a : Int) * x + (b : Int)), int_of_num(0), mod(int_of_num((p : Num)))) → op_eq_eq(pow(x, p), (c2 : Int) * pow(x, 2) + ((c1 : Int) * x + (c0 : Int)), mod(int_of_num(p)))) → prime(p) → !(rem(b, int_of_num(p)) == int_of_num(0)) → op_eq_eq(pow(x, 3) + (a * x + b), int_of_num(0), mod(int_of_num(p))) → op_eq_eq(int_of_num(0), c2 * pow(x, 2) + ((c1 - int_of_num(1)) * x + c0), mod(int_of_num(p)))"), t74)
  let lemma_tolin = @tactics.prove(@term_syntax.parse_term("op_eq_eq(pow((x : Int), 3) + ((a : Int) * x + (b : Int)), int_of_num(0), mod((p : Int))) && op_eq_eq(int_of_num(0), int_of_num(1) * pow(x, 2) + ((c1 : Int) * x + (c0 : Int)), mod(p)) → op_eq_eq(int_of_num(0), int_of_num(0) * pow(x, 2) + ((a + (pow(c1, 2) - c0)) * x + (b + c0 * c1)), mod(p))"), @int.integer_tac)
  let lemma_toconst = @tactics.prove(@term_syntax.parse_term("op_eq_eq(pow((x : Int), 3) + ((a : Int) * x + (b : Int)), int_of_num(0), mod((p : Int))) && op_eq_eq(int_of_num(0), int_of_num(0) * pow(x, 2) + (int_of_num(1) * x + (c0 : Int)), mod(p)) → op_eq_eq(int_of_num(0), pow(-c0, 3) - a * c0 + b, mod(p))"), @int.integer_tac)
  let lemma_3_2 = @tactics.prove(@term_syntax.parse_term("op_eq_eq(pow((x : Int), 3) + ((a : Int) * x + (b : Int)), int_of_num(0), mod((p : Int))) → op_eq_eq((y : Int), (c3 : Int) * pow(x, 3) + ((c2 : Int) * pow(x, 2) + ((c1 : Int) * x + (c0 : Int))), mod(p)) → op_eq_eq(y, c2 * pow(x, 2) + ((c1 - a * c3) * x + (c0 - b * c3)), mod(p))"), @int.integer_tac)
  let lemma_4_3 = @tactics.prove(@term_syntax.parse_term("op_eq_eq(pow((x : Int), 3) + ((a : Int) * x + (b : Int)), int_of_num(0), mod((p : Int))) → op_eq_eq((y : Int), (c4 : Int) * pow(x, 4) + ((c3 : Int) * pow(x, 3) + ((c2 : Int) * pow(x, 2) + ((c1 : Int) * x + (c0 : Int)))), mod(p)) → op_eq_eq(y, c3 * pow(x, 3) + ((c2 - a * c4) * pow(x, 2) + ((c1 - b * c4) * x + c0)), mod(p))"), @int.integer_tac)
  let t76 = @tactics.conv_tac(@int.integer_rule)
  let t75 = @simp.rewrite_tac(@list.List([@int.thm("INT_CONG_RREM")]))
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((c2 : Int), (c2' : Int), mod((p : Int))) && op_eq_eq((c1 : Int), (c1' : Int), mod(p)) && op_eq_eq((c0 : Int), (c0' : Int), mod(p)) → op_eq_eq((y : Int), c2 * pow((x : Int), 2) + (c1 * x + c0), mod(p)) → op_eq_eq(y, c2' * pow(x, 2) + (c1' * x + c0'), mod(p))"))), t75), t76)
  let lemma_rem = @tactics.prove(@term_syntax.parse_term("op_eq_eq((y : Int), (c2 : Int) * pow((x : Int), 2) + ((c1 : Int) * x + (c0 : Int)), mod((p : Int))) → op_eq_eq(y, rem(c2, p) * pow(x, 2) + (rem(c1, p) * x + rem(c0, p)), mod(p))"), t77)
  let t78 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("INT_POW_ADD")])), @int.integer_tac)
  let lemma_mulx = @tactics.prove(@term_syntax.parse_term("op_eq_eq(pow((x : Int), (n : Num)), (c2 : Int) * pow(x, 2) + ((c1 : Int) * x + (c0 : Int)), mod((p : Int))) → op_eq_eq(pow(x, n + 1), c2 * pow(x, 3) + (c1 * pow(x, 2) + (c0 * x + int_of_num(0))), mod(p))"), t78)
  let t79 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MULT_2"), @int.thm("INT_POW_ADD")])), @int.integer_tac)
  let lemma_sqr = @tactics.prove(@term_syntax.parse_term("op_eq_eq(pow((x : Int), (n : Num)), (c2 : Int) * pow(x, 2) + ((c1 : Int) * x + (c0 : Int)), mod((p : Int))) → op_eq_eq(pow(x, 2 * n), pow(c2, 2) * pow(x, 4) + (int_of_num(2) * (c1 * c2) * pow(x, 3) + ((pow(c1, 2) + int_of_num(2) * (c0 * c2)) * pow(x, 2) + (int_of_num(2) * (c0 * c1) * x + pow(c0, 2)))), mod(p))"), t79)
  let lemma_mulc = @tactics.prove(@term_syntax.parse_term("op_eq_eq((y : Int), (c2 : Int) * pow((x : Int), 2) + ((c1 : Int) * x + (c0 : Int)), mod((p : Int))) → (∀ c : Int, op_eq_eq(c * y, c * c2 * pow(x, 2) + (c * c1 * x + c * c0), mod(p)))"), @int.integer_tac)
  let pth0 = @int.integer_rule(@term_syntax.parse_term("∀ p : Num, op_eq_eq(pow((x : Int), 0), int_of_num(0) * pow(x, 2) + (int_of_num(0) * x + int_of_num(1)), mod(int_of_num(p)))"))
  exclude_modular_cubic_roots_c.set(fn(x80 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
    let tm = x80
    fn(x81 : @kernel.Thm) -> @kernel.Thm raise {
      let primeth = x81
      let th_1 = @kernel.assume_rule(tm)
      let rule_3_2 : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(@drule.match_mp(lemma_3_2)(th_1))
      let rule_4_3 : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(@drule.match_mp(lemma_4_3)(th_1))
      let rule_mulx : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(lemma_mulx)
      let rule_mulc : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(lemma_mulc)
      let rule_sqr : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(lemma_sqr)
      let rule_rem : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(lemma_rem)
      let qtm = @kernel.rand(@kernel.concl(primeth))
      let q = @basics.dest_numeral(qtm)
      let th0 = @bool.spec(qtm, pth0)
      fn power_rule(x82 : @num.Num) -> @kernel.Thm raise {
        let n = x82
        if @num.eq_num(n, @pocklington.num_0()) {
          th0
        } else {
          let m = @num.quo_num(n, @pocklington.num_2())
          let th1 = power_rule(m)
          let th2 = (fn(x88 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(x87 : @kernel.Thm) -> @kernel.Thm raise {
              (fn(x86 : @kernel.Thm) -> @kernel.Thm raise {
                (fn(x85 : @kernel.Thm) -> @kernel.Thm raise {
                  ((x83 : @kernel.Thm) => @equal.conv_rule(@int.int_reduce_conv, x83))(((x84 : @kernel.Thm) => @equal.conv_rule(@calc_num.num_reduce_conv, x84))(x85))
                })(rule_rem(x86))
              })(rule_3_2(x87))
            })(rule_4_3(x88))
          })(rule_sqr(th1))
          if @num.eq_num(@num.mod_num(n, @pocklington.num_2()), @pocklington.num_0()) {
            th2
          } else {
            (fn(x93 : @kernel.Thm) -> @kernel.Thm raise {
              (fn(x92 : @kernel.Thm) -> @kernel.Thm raise {
                (fn(x91 : @kernel.Thm) -> @kernel.Thm raise {
                  ((x89 : @kernel.Thm) => @equal.conv_rule(@int.int_reduce_conv, x89))(((x90 : @kernel.Thm) => @equal.conv_rule(@calc_num.num_reduce_conv, x90))(x91))
                })(rule_rem(x92))
              })(rule_3_2(x93))
            })(rule_mulx(th2))
          }
        }
      }
      let th1_1 = @bool.disch(tm, power_rule(q))
      let th2_1 = @bool.mp(@drule.match_mp(lemma_flt)(th1_1), primeth)
      let th3 = @bool.mp(th2_1, @bool.eqt_elim(@int.int_reduce_conv(@equal.lhand(@kernel.concl(th2_1)))))
      let t95 = @bool.undisch(th3)
      let th4 = ((x94 : @kernel.Thm) => @equal.conv_rule(@int.int_reduce_conv, x94))(rule_rem(t95))
      let hc = @int.dest_intconst(@equal.lhand(@equal.lhand(@kernel.rand(@kernel.rator(@kernel.concl(th4))))))
      let th8 = if @num.eq_num(hc, @pocklington.num_0()) {
        th4
      } else {
        let t96 = rule_mulc(th4)
        let th5 = @bool.spec(@int.mk_intconst(num_modinv(q)(hc)), t96)
        let th6 = ((x97 : @kernel.Thm) => @equal.conv_rule(@int.int_reduce_conv, x97))(rule_rem(th5))
        let t98 = @bool.conj(@kernel.assume_rule(tm), th6)
        let th7 = @drule.match_mp(lemma_tolin)(t98)
        ((x99 : @kernel.Thm) => @equal.conv_rule(@int.int_reduce_conv, x99))(rule_rem(th7))
      }
      let lc = @int.dest_intconst(@equal.lhand(@equal.lhand(@kernel.rand(@kernel.rand(@kernel.rator(@kernel.concl(th8)))))))
      let t100 = rule_mulc(th8)
      let th9 = @bool.spec(@int.mk_intconst(num_modinv(q)(lc)), t100)
      let tha = ((x101 : @kernel.Thm) => @equal.conv_rule(@int.int_reduce_conv, x101))(rule_rem(th9))
      let t102 = @bool.conj(@kernel.assume_rule(tm), tha)
      let thb = @drule.match_mp(lemma_toconst)(t102)
      let thc = @equal.conv_rule(@int.int_reduce_conv, @simp.rewrite_rule(@list.List([@equal.gsym(@int.thm("INT_REM_EQ"))]))(thb))
      @bool.not_intro(@bool.disch(tm, thc))
    }
  })
}

///|
let exclude_modular_cubic_roots_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise] = @lib.Cell::new("EXCLUDE_MODULAR_CUBIC_ROOTS")

///|
/// `EXCLUDE_MODULAR_CUBIC_ROOTS`
pub fn exclude_modular_cubic_roots(x : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  (exclude_modular_cubic_roots_c.get())(x)
}

///|
/// `EXCLUDE_MODULAR_CUBIC_ROOTS_TAC`
pub fn exclude_modular_cubic_roots_tac(x103 : @kernel.Thm, x104 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let primeth = x103
  let defths = x104
  let t110 = @simp.rewrite_tac(defths)
  let t109 = @simp.gen_rewrite_tac(fn(x106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s107 = @equal.once_depth_conv(x106)
    fn(x108 : @kernel.Term) -> @kernel.Thm raise {
      s107(x108)
    }
  }, @list.List([@int.int_arith(@term_syntax.parse_term("pow((x : Int), 3) - int_of_num(3) * x + (b : Int) == pow(x, 3) + (-int_of_num(3) * x + b) && pow(x, 3) + int_of_num((c : Num)) == pow(x, 3) + (int_of_num(0) * x + int_of_num(c))"))]))
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Int)")), t109), t110), fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x111
      let t113 = @simp.once_rewrite_rule(defths)(primeth)
      @tactics.accept_tac(exclude_modular_cubic_roots(@kernel.rand(w))(t113))
    })(x114)(x114)
  })
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
