// Translated from upstream Tutorial/Real_analysis.ml; edit this file directly.

///|
/// cheb
fn step_1() -> Unit raise {
  cheb_c.set(@define.define_(@term_syntax.parse_term("(∀ x : Real, (cheb : (Num, Real) -> Real)(0, x) == real_of_num(1)) && (∀ x : Real, cheb(1, x) == x) && (∀ n : Num, ∀ x : Real, cheb(n + 2, x) == real_of_num(2) * (x * cheb(n + 1, x)) - cheb(n, x))")))
}

///|
let cheb_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cheb")

///|
/// `cheb`
pub fn cheb() -> @kernel.Thm {
  cheb_c.get()
}

///|
/// CHEB_INDUCT
fn step_2() -> Unit raise {
  let t5 = @simp.asm_simp_tac(@list.List([@calc_num.arith()]))
  let t4 = @simp.asm_simp_tac(@list.List([@arith.add1(), @equal.gsym(@arith.add_assoc())]))
  let t3 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (P : (Num) -> Bool)(n) && P(n + 1)"), fn(x1 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1
    @meson.meson_tac(@list.List([th]))
  })
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t3), @nums.induct_tac), t4), t5)
  cheb_induct_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, P(0) && P(1) && (∀ n : Num, P(n) && P(n + 1) → P(n + 2)) → (∀ n : Num, P(n))"), t6))
}

///|
let cheb_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CHEB_INDUCT")

///|
/// `CHEB_INDUCT`
pub fn cheb_induct() -> @kernel.Thm {
  cheb_induct_c.get()
}

///|
/// CHEB_COS
fn step_3() -> Unit raise {
  let t12 = @tactics.conv_tac(@calc_rat.real_ring)
  let t11 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @transc.sin_circle()))
  let t10 = @simp.rewrite_tac(@list.List([@transc.cos_add(), @transc.cos_double(), @transc.sin_double()]))
  let t9 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), @realax.real_mul_lid(), @real.real_add_rdistrib()]))
  let t8 = @tactics.repeat_tac(@tactics.strip_tac)
  let t7 = @simp.rewrite_tac(@list.List([cheb(), @analysis.real_mul_lzero(), @realax.real_mul_lid(), @transc.cos_0()]))
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(cheb_induct()), t7), t8), t9), t10), t11), t12)
  cheb_cos_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, cheb(n, cos(x)) == cos(real_of_num(n) * x)"), t13))
}

///|
let cheb_cos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CHEB_COS")

///|
/// `CHEB_COS`
pub fn cheb_cos() -> @kernel.Thm {
  cheb_cos_c.get()
}

///|
/// CHEB_RIPPLE
fn step_4() -> Unit raise {
  let t14 = @meson.meson_tac(@list.List([cheb_cos(), @transc.acs_cos(), @transc.cos_bounds()]))
  let t15 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.real_bounds_le())])), t14)
  cheb_ripple_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) <= real_of_num(1) → abs(cheb((n : Num), x)) <= real_of_num(1)"), t15))
}

///|
let cheb_ripple_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CHEB_RIPPLE")

///|
/// `CHEB_RIPPLE`
pub fn cheb_ripple() -> @kernel.Thm {
  cheb_ripple_c.get()
}

///|
/// NUM_ADD2_CONV
fn step_5() -> Unit raise {
  let add_tm = @term_syntax.parse_term("(op_plus : (Num, Num) -> Num)")
  let two_tm = @term_syntax.parse_term("2")
  num_add2_conv_c.set(fn(x16 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x16
    let t17 = @num.num_of_int64(2L)
    let m = @nums.mk_numeral(@num.sub_num(@basics.dest_numeral(tm), t17))
    let tm_p = @kernel.mk_comb(@kernel.mk_comb(add_tm, m), two_tm)
    @equal.sym(@calc_num.num_add_conv(tm_p))
  })
}

///|
let num_add2_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_ADD2_CONV")

///|
/// `NUM_ADD2_CONV`
pub fn num_add2_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_add2_conv_c.get())(x)
}

///|
/// CHEB_CONV
fn step_6() -> Unit raise {
  cheb_conv_c.set(match @bool.conjuncts_rule(cheb()) {
    More(pth0, tail=More(pth1, tail=More(pth2, tail=Empty))) => {
      fn conv(x18 : @kernel.Term) -> @kernel.Thm raise {
        let tm = x18
        let t25 = @equal.comb2_conv(@lib.funpow(3, fn(x22 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s23 = @equal.rand_conv(x22)
          fn(x24 : @kernel.Term) -> @kernel.Thm raise {
            s23(x24)
          }
        }, @equal.thenc(@equal.land_conv(@calc_num.num_add_conv), conv)), conv)
        let t21 = @simp.gen_rewrite_conv(fn(x20 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          x20
        }, @list.List([pth2]))
        let t26 = @equal.thenc(@equal.thenc(@equal.thenc(@equal.land_conv(num_add2_conv), t21), t25), @calc_rat.real_poly_conv)
        @equal.orelsec(@simp.gen_rewrite_conv(fn(x19 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          x19
        }, @list.List([pth0, pth1])), t26)(tm)
      }
      conv
    }
    _ => raise @lib.MatchFailure("tscript.ml:39")
  })
}

///|
let cheb_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("CHEB_CONV")

///|
/// `CHEB_CONV`
pub fn cheb_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (cheb_conv_c.get())(x)
}

///|
/// Tutorial/Real_analysis.ml:50
fn step_7() -> Unit raise {
  ignore(cheb_conv(@term_syntax.parse_term("cheb(8, (x : Real))")))
}

///|
/// CHEB_2N1
fn step_8() -> Unit raise {
  let t34 = @tactics.conv_tac(@calc_rat.real_ring)
  let t30 = @int.arith_rule(@term_syntax.parse_term("(n : Num) + 3 == n + 1 + 2"))
  let t31 = @int.arith_rule(@term_syntax.parse_term("(n : Num) + 4 == n + 2 + 2"))
  let t32 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 5 == n + 3 + 2")), t31, t30, cheb()]))
  let t33 = @tactics.repeat_tac(@tactics.changed_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.add_assoc()), @arith.left_add_distrib(), @calc_num.arith()])), t32)))
  let t28 = cheb_conv(@term_syntax.parse_term("cheb(3, (x : Real))"))
  let t29 = @simp.rewrite_tac(@list.List([@calc_num.arith(), cheb(), cheb_conv(@term_syntax.parse_term("cheb(2, (x : Real))")), t28]))
  let t27 = @tactics.match_mp_tac(cheb_induct())
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()])), @tactics.gen_tac), t27), t29), t33), t34)
  cheb_2n1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, (x - real_of_num(1)) * (cheb(2 * n + 1, x) - real_of_num(1)) == pow(cheb(n + 1, x) - cheb(n, x), 2) && real_of_num(2) * ((pow(x, 2) - real_of_num(1)) * (cheb(2 * n + 2, x) - real_of_num(1))) == pow(cheb(n + 2, x) - cheb(n, x), 2)"), t35))
}

///|
let cheb_2n1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CHEB_2N1")

///|
/// `CHEB_2N1`
pub fn cheb_2n1() -> @kernel.Thm {
  cheb_2n1_c.get()
}

///|
/// IVT_LEMMA1
fn step_9() -> Unit raise {
  let t36 = @meson.asm_meson_tac(@list.List([@analysis.ivt(), @analysis.ivt2(), @analysis.real_le_total()]))
  ivt_lemma1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, (∀ x : Real, contl(f, x)) → (∀ x : Real, ∀ y : Real, f(x) <= real_of_num(0) && real_of_num(0) <= f(y) → (∃ x : Real, f(x) == real_of_num(0)))"), t36))
}

///|
let ivt_lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IVT_LEMMA1")

///|
/// `IVT_LEMMA1`
pub fn ivt_lemma1() -> @kernel.Thm {
  ivt_lemma1_c.get()
}

///|
/// IVT_LEMMA2
fn step_10() -> Unit raise {
  let t40 = @meson.asm_meson_tac(@list.List([]))
  let t39 = @simp.simp_tac(@list.List([@analysis.real_le_sub_ladd(), @analysis.real_le_sub_radd(), @analysis.real_sub_0(), @realax.real_add_lid()]))
  let t38 = @simp.asm_simp_tac(@list.List([@analysis.cont_sub(), @analysis.cont_x()]))
  let t37 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) => (f : (Real) -> Real)(x) - x"), ivt_lemma1()))
  let t41 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t37), t38), t39), t40)
  ivt_lemma2_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, (∀ x : Real, contl(f, x)) && (∃ x : Real, f(x) <= x) && (∃ y : Real, y <= f(y)) → (∃ x : Real, f(x) == x)"), t41))
}

///|
let ivt_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IVT_LEMMA2")

///|
/// `IVT_LEMMA2`
pub fn ivt_lemma2() -> @kernel.Thm {
  ivt_lemma2_c.get()
}

///|
/// SARKOVSKII_TRIVIAL
fn step_11() -> Unit raise {
  let t53 = @tactics.first_assum(fn(x52 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x50 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x45 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s46 = @tactics.undisch_tac(x45)
        fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s46(x47)
        }
      })(((x49 : @kernel.Term) => @lib.check(fn(x48 : @kernel.Term) -> Bool {
        @basics.is_eq(x48)
      }, x49))(x50))
    })((fn(x51 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x51)
    })(x52))
  })
  let t44 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(P : (Real) -> Bool)((x : Real)) || P((f : (Real) -> Real)(x)) || P(f(f(x))) → (∃ x : Real, P(x))")))
  let t43 = @simp.asm_rewrite_tac(@list.List([]))
  let t42 = @tactics.match_mp_tac(ivt_lemma2())
  let t54 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t42), t43), @tactics.conj_tac), t44), t53), @calc_rat.real_arith_tac)
  sarkovskii_trivial_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, (∀ x : Real, contl(f, x)) && (∃ x : Real, f(f(f(x))) == x) → (∃ x : Real, f(x) == x)"), t54))
}

///|
let sarkovskii_trivial_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SARKOVSKII_TRIVIAL")

///|
/// `SARKOVSKII_TRIVIAL`
pub fn sarkovskii_trivial() -> @kernel.Thm {
  sarkovskii_trivial_c.get()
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
}
