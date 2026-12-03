// Translated from upstream Divstep/divstep.ml; edit this file directly.

///|
/// divstep
fn step_1() -> Unit raise {
  divstep_c.set(@pair.new_definition(@term_syntax.parse_term("(divstep : ((Real, Int, Int)) -> (Real, Int, Int))(((d : Real), (f : Int), (g : Int))) == (if d > real_of_num(0) && rem(g, int_of_num(2)) == int_of_num(1) { (real_of_num(1) - d, g, div(g - f, int_of_num(2))) } else { (real_of_num(1) + d, f, div(g + rem(g, int_of_num(2)) * f, int_of_num(2))) })")))
}

///|
let divstep_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("divstep")

///|
/// `divstep`
pub fn divstep() -> @kernel.Thm {
  divstep_c.get()
}

///|
/// divstep1
fn step_2() -> Unit raise {
  divstep1_c.set(@pair.new_definition(@term_syntax.parse_term("(divstep1 : ((Real, Int, Int)) -> (Real, Int, Int))(((d : Real), (f : Int), (g : Int))) == (if d > real_of_num(0) && rem(g, int_of_num(2)) == int_of_num(1) { (-d, g, -f) } else { (d, f, g) })")))
}

///|
let divstep1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("divstep1")

///|
/// `divstep1`
pub fn divstep1() -> @kernel.Thm {
  divstep1_c.get()
}

///|
/// divstep2
fn step_3() -> Unit raise {
  divstep2_c.set(@pair.new_definition(@term_syntax.parse_term("(divstep2 : ((Real, Int, Int)) -> (Real, Int, Int))(((d : Real), (f : Int), (g : Int))) == (real_of_num(1) + d, f, div(g + rem(g, int_of_num(2)) * f, int_of_num(2)))")))
}

///|
let divstep2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("divstep2")

///|
/// `divstep2`
pub fn divstep2() -> @kernel.Thm {
  divstep2_c.get()
}

///|
/// DIVSTEP1_DIVSTEP2
fn step_4() -> Unit raise {
  let t4 = @list.List([@int.int_arith_tac, @tactics.conv_tac(@int.int_reduce_conv)])
  let t3 = @simp.asm_rewrite_tac(@list.List([@int.int_rem_lneg(), @pair.pair_eq()]))
  let t2 = @simp.asm_rewrite_tac(@list.List([divstep2()]))
  let t1 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm(), divstep1(), divstep()]))
  let t5 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), @class.cond_cases_tac), t2), t3), @tactics.conj_tac), t4), @tactics.ap_thm_tac), @tactics.ap_term_tac), @int.int_arith_tac)
  divstep1_divstep2_c.set(@tactics.prove(@term_syntax.parse_term("∀ d : Real, ∀ f : Int, ∀ g : Int, rem(f, int_of_num(2)) == int_of_num(1) → o(divstep2, divstep1, (d, f, g)) == divstep((d, f, g))"), t5))
}

///|
let divstep1_divstep2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVSTEP1_DIVSTEP2")

///|
/// `DIVSTEP1_DIVSTEP2`
pub fn divstep1_divstep2() -> @kernel.Thm {
  divstep1_divstep2_c.get()
}

///|
/// DIVSTEP_STAYS_ODD
fn step_5() -> Unit raise {
  let t6 = @meson.meson_tac(@list.List([@pair.pair_eq()]))
  let t7 = @tactics.then_tac(@simp.rewrite_tac(@list.List([divstep()])), t6)
  divstep_stays_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ d : Real, ∀ f : Int, ∀ g : Int, ∀ d' : Real, ∀ f' : Int, ∀ g' : Int, rem(f, int_of_num(2)) == int_of_num(1) && divstep((d, f, g)) == (d', f', g') → rem(f', int_of_num(2)) == int_of_num(1)"), t7))
}

///|
let divstep_stays_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVSTEP_STAYS_ODD")

///|
/// `DIVSTEP_STAYS_ODD`
pub fn divstep_stays_odd() -> @kernel.Thm {
  divstep_stays_odd_c.get()
}

///|
/// DIVSTEP_STAYS_ZERO
fn step_6() -> Unit raise {
  let t9 = @meson.meson_tac(@list.List([]))
  let t8 = @simp.rewrite_tac(@list.List([@int.int_mul_lzero(), @int.int_add_lid(), @int.int_div_zero(), @pair.pair_eq()]))
  let t10 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([divstep(), @theorems.imp_conj(), @int.int_rem_zero(), @int.int_of_num_eq(), @calc_num.arith_eq()])), t8), t9)
  divstep_stays_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ d : Real, ∀ f : Int, ∀ g : Int, ∀ d' : Real, ∀ f' : Int, ∀ g' : Int, g == int_of_num(0) && divstep((d, f, g)) == (d', f', g') → g' == int_of_num(0)"), t10))
}

///|
let divstep_stays_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVSTEP_STAYS_ZERO")

///|
/// `DIVSTEP_STAYS_ZERO`
pub fn divstep_stays_zero() -> @kernel.Thm {
  divstep_stays_zero_c.get()
}

///|
/// DIVSTEP_MAINTAINS_GCD
fn step_7() -> Unit raise {
  let t33 = @tactics.conv_tac(@int.integer_rule)
  let t31 = @term_syntax.parse_term("(p : Int)")
  let t32 = @tactics.spec_tac(@term_syntax.parse_term("int_of_num(2)"), t31)
  let t30 = @simp.asm_rewrite_tac(@list.List([]))
  let t28 = @term_syntax.parse_term("int_of_num(2)")
  let t29 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Int)"), t28]), @int.int_division_simp()))
  let t27 = @tactics.match_mp_tac(@int.integer_rule(@term_syntax.parse_term("coprime(((k : Int), (m : Int))) → (divides((d : Int), m) && divides(d, (p : Int))) == (divides(d, m) && divides(d, k * p))")))
  let t26 = @tactics.match_mp_tac(@integer.int_gcd_eq())
  let t25 = @tactics.disch_then(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x19
    @simp.gen_rewrite_tac((x24 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x21 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s22 = @equal.rand_conv(x21)
      fn(x23 : @kernel.Term) -> @kernel.Thm raise {
        s22(x23)
      }
    }, x24), @list.List([@equal.sym(th)]))
  })
  let t18 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct1(@int.int_mul_div_eq()))]))
  let t15 = @simp.gen_rewrite_rule(fn(x14 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x14
  }, @list.List([@int.int_rem_eq_0()]))
  let t17 = @tactics.first_x_assum(fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x11 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s12 = @tactics.mp_tac(x11)
      fn(x13 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s12(x13)
      }
    })(t15(x16))
  })
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t17), t18), t25), t26), @tactics.gen_tac), t27), t29), t30), t32), t33)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ m : Int, ∀ n : Int, rem(m, int_of_num(2)) == int_of_num(1) && rem(n, int_of_num(2)) == int_of_num(0) → gcd((m, div(n, int_of_num(2)))) == gcd((m, n))"), t34)
  let t76 = @tactics.conv_tac(@int.integer_rule)
  let t75 = @tactics.match_mp_tac(@integer.int_gcd_eq())
  let t74 = @tactics.disch_then(fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s72 = @tactics.subst1_tac(x71)
    fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s72(x73)
    }
  })
  let t70 = @tactics.conv_tac(@int.int_reduce_conv)
  let t69 = @simp.asm_rewrite_tac(@list.List([@int.int_mul_lzero(), @int.int_mul_lid()]))
  let t68 = @tactics.try_tac(@tactics.disch_then(@tactics.disj_cases_then(fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s66 = @tactics.subst_all_tac(x65)
    fn(x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s66(x67)
    }
  })))
  let t64 = @tactics.conv_tac(@int.int_reduce_conv)
  let t63 = @simp.asm_rewrite_tac(@list.List([]))
  let t62 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(g : Int)"), @int.int_rem_2_cases()))
  let t60 = @equal.gsym(@int.int_add_rem())
  let t61 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@int.int_sub_rem()), t60]))
  let t54 = @drule.part_match(fn(x53 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x53))
  }, lemma)
  let t49 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x48 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s46 = @tactics.subst1_tac(x45)
      fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s46(x47)
      }
    })(@equal.sym(x48))
  }))
  let t44 = @simp.rewrite_tac(@list.List([@pair.pair_eq()]))
  let t41 = @simp.gen_rewrite_rule(fn(x38 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s39 = @equal.land_conv(x38)
    fn(x40 : @kernel.Term) -> @kernel.Thm raise {
      s39(x40)
    }
  }, @list.List([divstep()]))
  let t43 = @tactics.first_x_assum(fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x35 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s36 = @tactics.mp_tac(x35)
      fn(x37 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s36(x37)
      }
    })(t41(x42))
  })
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t43), @class.cond_cases_tac), t44), t49), fn(x59 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x56 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x55 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x50 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s51 = @tactics.mp_tac(x50)
            fn(x52 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s51(x52)
            }
          })(t54(x55))
        })(@equal.lhand(x56))
      })((fn(x57 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x57.1
      })(x58))
    })(x59)(x59)
  }), t61), t62), t63), t64), t68), t69), t70), t74), t75), t76)
  divstep_maintains_gcd_c.set(@tactics.prove(@term_syntax.parse_term("∀ d : Real, ∀ f : Int, ∀ g : Int, ∀ d' : Real, ∀ f' : Int, ∀ g' : Int, rem(f, int_of_num(2)) == int_of_num(1) && divstep((d, f, g)) == (d', f', g') → gcd((f', g')) == gcd((f, g))"), t77))
}

///|
let divstep_maintains_gcd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVSTEP_MAINTAINS_GCD")

///|
/// `DIVSTEP_MAINTAINS_GCD`
pub fn divstep_maintains_gcd() -> @kernel.Thm {
  divstep_maintains_gcd_c.get()
}

///|
/// DIVSTEP_RANGE_2SCOMPLEMENT
fn step_8() -> Unit raise {
  let t97 = @bool.spec(@term_syntax.parse_term("(g : Int)"), @int.int_rem_2_cases())
  let t98 = @tactics.disj_cases_then(fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s95 = @tactics.subst1_tac(x94)
    fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s95(x96)
    }
  })(t97)
  let t93 = @simp.asm_simp_tac(@list.List([@int.int_div_lt_eq(), @int.int_le_div_eq(), @int.int_arith(@term_syntax.parse_term("int_of_num(0) < int_of_num(2)"))]))
  let t92 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s89 = @tactics.subst1_tac(x88)
      fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s89(x90)
      }
    })(@equal.sym(x91))
  }))
  let t87 = @simp.rewrite_tac(@list.List([@pair.pair_eq()]))
  let t84 = @simp.gen_rewrite_rule(fn(x81 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s82 = @equal.land_conv(x81)
    fn(x83 : @kernel.Term) -> @kernel.Thm raise {
      s82(x83)
    }
  }, @list.List([divstep()]))
  let t86 = @tactics.first_x_assum(fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x78 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s79 = @tactics.mp_tac(x78)
      fn(x80 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s79(x80)
      }
    })(t84(x85))
  })
  let t99 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t86), @class.cond_cases_tac), t87), t92), t93), @list.List([@int.asm_int_arith_tac, @tactics.all_tac])), t98), @int.asm_int_arith_tac)
  divstep_range_2scomplement_c.set(@tactics.prove(@term_syntax.parse_term("∀ B : Int, ∀ d : Real, ∀ f : Int, ∀ g : Int, ∀ d' : Real, ∀ f' : Int, ∀ g' : Int, divstep((d, f, g)) == (d', f', g') && -B <= f && f < B && -B <= g && g < B → -B <= f' && f' < B && -B <= g' && g' < B"), t99))
}

///|
let divstep_range_2scomplement_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVSTEP_RANGE_2SCOMPLEMENT")

///|
/// `DIVSTEP_RANGE_2SCOMPLEMENT`
pub fn divstep_range_2scomplement() -> @kernel.Thm {
  divstep_range_2scomplement_c.get()
}

///|
/// DIVSTEP_RANGE_SIGNMAGNITUDE
fn step_9() -> Unit raise {
  let t119 = @bool.spec(@term_syntax.parse_term("(g : Int)"), @int.int_rem_2_cases())
  let t120 = @tactics.disj_cases_then(fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s117 = @tactics.subst1_tac(x116)
    fn(x118 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s117(x118)
    }
  })(t119)
  let t115 = @simp.asm_simp_tac(@list.List([@int.int_div_lt_eq(), @int.int_lt_div_eq(), @int.int_arith(@term_syntax.parse_term("int_of_num(0) < int_of_num(2)"))]))
  let t114 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x110 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s111 = @tactics.subst1_tac(x110)
      fn(x112 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s111(x112)
      }
    })(@equal.sym(x113))
  }))
  let t109 = @simp.rewrite_tac(@list.List([@pair.pair_eq()]))
  let t106 = @simp.gen_rewrite_rule(fn(x103 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s104 = @equal.land_conv(x103)
    fn(x105 : @kernel.Term) -> @kernel.Thm raise {
      s104(x105)
    }
  }, @list.List([divstep()]))
  let t108 = @tactics.first_x_assum(fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s101 = @tactics.mp_tac(x100)
      fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s101(x102)
      }
    })(t106(x107))
  })
  let t121 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t108), @class.cond_cases_tac), t109), t114), t115), @list.List([@int.asm_int_arith_tac, @tactics.all_tac])), t120), @int.asm_int_arith_tac)
  divstep_range_signmagnitude_c.set(@tactics.prove(@term_syntax.parse_term("∀ B : Int, ∀ d : Real, ∀ f : Int, ∀ g : Int, ∀ d' : Real, ∀ f' : Int, ∀ g' : Int, divstep((d, f, g)) == (d', f', g') && -B < f && f < B && -B < g && g < B → -B < f' && f' < B && -B < g' && g' < B"), t121))
}

///|
let divstep_range_signmagnitude_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIVSTEP_RANGE_SIGNMAGNITUDE")

///|
/// `DIVSTEP_RANGE_SIGNMAGNITUDE`
pub fn divstep_range_signmagnitude() -> @kernel.Thm {
  divstep_range_signmagnitude_c.get()
}

///|
/// ITER_DIVSTEP_ODD
fn step_10() -> Unit raise {
  let t125 = @metis.asm_metis_tac(@list.List([divstep_stays_odd(), @pair.pair()]))
  let t122 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t123 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t122)
  let t124 = @list.List([@meson.meson_tac(@list.List([])), t123])
  let t126 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@nums.induct_tac, @simp.asm_simp_tac(@list.List([@iter.iter_alt(), @pair.pair_eq()]))), t124), t125)
  iter_divstep_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Real, ∀ f : Int, ∀ g : Int, ∀ d' : Real, ∀ f' : Int, ∀ g' : Int, rem(f, int_of_num(2)) == int_of_num(1) && ITER(n, divstep, (d, f, g)) == (d', f', g') → rem(f', int_of_num(2)) == int_of_num(1)"), t126))
}

///|
let iter_divstep_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ITER_DIVSTEP_ODD")

///|
/// `ITER_DIVSTEP_ODD`
pub fn iter_divstep_odd() -> @kernel.Thm {
  iter_divstep_odd_c.get()
}

///|
/// ITER_DIVSTEP_ZERO
fn step_11() -> Unit raise {
  let t130 = @metis.asm_metis_tac(@list.List([divstep_stays_zero(), @pair.pair()]))
  let t127 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t128 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t127)
  let t129 = @list.List([@meson.meson_tac(@list.List([])), t128])
  let t131 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@iter.iter_alt(), @pair.pair_eq()]))), t129), t130)
  iter_divstep_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Real, ∀ f : Int, ∀ g : Int, ∀ d' : Real, ∀ f' : Int, ∀ g' : Int, g == int_of_num(0) && ITER(n, divstep, (d, f, g)) == (d', f', g') → g' == int_of_num(0)"), t131))
}

///|
let iter_divstep_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ITER_DIVSTEP_ZERO")

///|
/// `ITER_DIVSTEP_ZERO`
pub fn iter_divstep_zero() -> @kernel.Thm {
  iter_divstep_zero_c.get()
}

///|
/// ITER_DIVSTEP_GCD
fn step_12() -> Unit raise {
  let t132 = @metis.asm_metis_tac(@list.List([divstep_stays_odd(), divstep_maintains_gcd(), @pair.pair()]))
  let t133 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_simp_tac(@list.List([@iter.iter_alt(), @pair.pair_eq()]))), t132)
  iter_divstep_gcd_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Real, ∀ f : Int, ∀ g : Int, ∀ d' : Real, ∀ f' : Int, ∀ g' : Int, rem(f, int_of_num(2)) == int_of_num(1) && ITER(n, divstep, (d, f, g)) == (d', f', g') → gcd((f', g')) == gcd((f, g))"), t133))
}

///|
let iter_divstep_gcd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ITER_DIVSTEP_GCD")

///|
/// `ITER_DIVSTEP_GCD`
pub fn iter_divstep_gcd() -> @kernel.Thm {
  iter_divstep_gcd_c.get()
}

///|
/// ITER_DIVSTEP_BOUND_ALT
fn step_13() -> Unit raise {
  let t147 = @meson.meson_tac(@list.List([iter_divstep_zero(), @pair.pair()]))
  let t146 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t144 = @term_syntax.parse_term("(q : (Real, Int, Int))")
  let t145 = @tactics.spec_tac(@term_syntax.parse_term("ITER((n : Num), divstep, (t : (Real, Int, Int)))"), t144)
  let t143 = @tactics.disch_then(fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s140 = @tactics.mp_tac(x139)
      fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s140(x141)
      }
    })(@bool.conjunct2(x142))
  })
  let t138 = @tactics.repeat_tac(@tactics.gen_tac)
  let t136 = @equal.gsym(@iter.iter_add())
  let t137 = @simp.simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.add_sym()]))(t136)]))
  let t135 = @simp.rewrite_tac(@list.List([@arith.le_exists(), @theorems.left_imp_exists_thm(), @theorems.left_and_exists_thm()]))
  let t134 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([@arith.le_refl()]))])
  let t148 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t134), t135), t137), t138), t143), t145), t146), t147)
  iter_divstep_bound_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : (Real, Int, Int), ∀ m : Num, (∃ n : Num, n <= m && SND(SND(ITER(n, divstep, t))) == int_of_num(0)) == (SND(SND(ITER(m, divstep, t))) == int_of_num(0))"), t148))
}

///|
let iter_divstep_bound_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ITER_DIVSTEP_BOUND_ALT")

///|
/// `ITER_DIVSTEP_BOUND_ALT`
pub fn iter_divstep_bound_alt() -> @kernel.Thm {
  iter_divstep_bound_alt_c.get()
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
}
