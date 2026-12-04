// Translated from upstream 100/sqrt.ml; edit this file directly.

///|
/// IRRATIONAL_SQRT_NONSQUARE
fn step_1() -> Unit raise {
  let t24 = @meson.asm_meson_tac(@list.List([@prime.exp_mult_exists(), @real.real_abs_zero(), @realax.real_of_num_eq()]))
  let t23 = @simp.rewrite_tac(@list.List([@calc_int.real_of_num_pow(), @realax.real_of_num_mul(), @realax.real_of_num_eq()]))
  let t22 = @list.List([@meson.asm_meson_tac(@list.List([@real.real_abs_zero()])), @tactics.all_tac])
  let t19 = @drule.match_mp(@calc_rat.real_field(@term_syntax.parse_term("(p : Real) == pow((n : Real) / (m : Real), 2) → !(m == real_of_num(0)) → pow(m, 2) * p == pow(n, 2)")))
  let t21 = @tactics.disch_then(fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s17 = @tactics.mp_tac(x16)
      fn(x18 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s17(x18)
      }
    })(t19(x20))
  })
  let t15 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_div()]))
  let t12 = @simp.gen_rewrite_rule(fn(x11 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x11
  }, @list.List([@int.integer()]))
  let t14 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t12(x13))
  }))
  let t10 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow2_abs())]))
  let t9 = @simp.simp_tac(@list.List([@real.sqrt_pow_2(), @realarith.real_pos()]))
  let t5 = @term_syntax.parse_term("(x : Real) => pow(x, 2)")
  let t8 = @tactics.first_assum(fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3 = @tactics.mp_tac(x2)
      fn(x4 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3(x4)
      }
    })(((x6 : @kernel.Thm) => @equal.ap_term(t5, x6))(x7))
  })
  let t1 = @tactics.repeat_tac(@tactics.strip_tac)
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@floor.rational()])), t1), t8), t9), t10), t14), t15), t21), @tactics.ants_tac), t22), t23), t24)
  irrational_sqrt_nonsquare_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, rational(sqrt(real_of_num(n))) → (∃ m : Num, n == EXP(m, 2))"), t25))
}

///|
let irrational_sqrt_nonsquare_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IRRATIONAL_SQRT_NONSQUARE")

///|
/// `IRRATIONAL_SQRT_NONSQUARE`
pub fn irrational_sqrt_nonsquare() -> @kernel.Thm {
  irrational_sqrt_nonsquare_c.get()
}

///|
/// IRRATIONAL_SQRT_PRIME
fn step_2() -> Unit raise {
  let t34 = @simp.rewrite_tac(@list.List([@prime.prime_exp(), @calc_num.arith_eq()]))
  let t30 = @drule.match_mp(irrational_sqrt_nonsquare())
  let t31 = @tactics.choose_then(fn(x27 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s28 = @tactics.subst1_tac(x27)
    fn(x29 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s28(x29)
    }
  })
  let t33 = @tactics.disch_then(fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t31(t30(x32))
  })
  let t26 = @simp.rewrite_tac(@list.List([]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))), t26), t33), t34)
  irrational_sqrt_prime_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) → !rational(sqrt(real_of_num(p)))"), t35))
}

///|
let irrational_sqrt_prime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IRRATIONAL_SQRT_PRIME")

///|
/// `IRRATIONAL_SQRT_PRIME`
pub fn irrational_sqrt_prime() -> @kernel.Thm {
  irrational_sqrt_prime_c.get()
}

///|
/// IRRATIONAL_SQRT_2
fn step_3() -> Unit raise {
  let t36 = @simp.simp_tac(@list.List([irrational_sqrt_prime(), @prime.prime_2()]))
  irrational_sqrt_2_c.set(@tactics.prove(@term_syntax.parse_term("!rational(sqrt(real_of_num(2)))"), t36))
}

///|
let irrational_sqrt_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IRRATIONAL_SQRT_2")

///|
/// `IRRATIONAL_SQRT_2`
pub fn irrational_sqrt_2() -> @kernel.Thm {
  irrational_sqrt_2_c.get()
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
}
