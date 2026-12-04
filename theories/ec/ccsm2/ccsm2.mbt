// Translated from upstream EC/ccsm2.ml; edit this file directly.

///|
/// EC/ccsm2.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@weierstrass.weierstrass_curve())
}

///|
/// EC/ccsm2.ml:10
fn step_2() -> Unit {
  @computegroup.add_curveneg(@weierstrass.weierstrass_neg())
}

///|
/// EC/ccsm2.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveadd(@weierstrass.weierstrass_add())
}

///|
/// p_sm2
fn step_4() -> Unit raise {
  p_sm2_c.set(@pair.new_definition(@term_syntax.parse_term("(p_sm2 : Num) == 115792089210356248756420345214020892766250353991924191454421193933289684991999")))
}

///|
let p_sm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("p_sm2")

///|
/// `p_sm2`
pub fn p_sm2() -> @kernel.Thm {
  p_sm2_c.get()
}

///|
/// n_sm2
fn step_5() -> Unit raise {
  n_sm2_c.set(@pair.new_definition(@term_syntax.parse_term("(n_sm2 : Num) == 115792089210356248756420345214020892766061623724957744567843809356293439045923")))
}

///|
let n_sm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("n_sm2")

///|
/// `n_sm2`
pub fn n_sm2() -> @kernel.Thm {
  n_sm2_c.get()
}

///|
/// b_sm2
fn step_6() -> Unit raise {
  b_sm2_c.set(@pair.new_definition(@term_syntax.parse_term("(b_sm2 : Num) == 18505919022281880113072981827955639221458448578012075254857346196103069175443")))
}

///|
let b_sm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b_sm2")

///|
/// `b_sm2`
pub fn b_sm2() -> @kernel.Thm {
  b_sm2_c.get()
}

///|
/// g_sm2
fn step_7() -> Unit raise {
  g_sm2_c.set(@pair.new_definition(@term_syntax.parse_term("(g_sm2 : Option[(Int, Int)]) == SOME((int_of_num(22963146547237050559479531362550074578802567295341616970375194840604139615431), int_of_num(85132369209828568825618990617112496413088388631904505083283536607588877201568)))")))
}

///|
let g_sm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("g_sm2")

///|
/// `g_sm2`
pub fn g_sm2() -> @kernel.Thm {
  g_sm2_c.get()
}

///|
/// ccsm2
fn step_8() -> Unit raise {
  ccsm2_c.set(@define.define_(@term_syntax.parse_term("(ccsm2 : (Ring[Int], Int, Int)) == (integer_mod_ring(p_sm2), ring_neg(integer_mod_ring(p_sm2), int_of_num(3)), int_of_num(b_sm2))")))
}

///|
let ccsm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ccsm2")

///|
/// `ccsm2`
pub fn ccsm2() -> @kernel.Thm {
  ccsm2_c.get()
}

///|
/// P_SM2
fn step_9() -> Unit raise {
  let t1 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([p_sm2()])), t1)
  p_sm2_v1_c.set(@tactics.prove(@term_syntax.parse_term("p_sm2 == EXP(2, 256) - EXP(2, 224) - EXP(2, 96) + (EXP(2, 64) - 1)"), t2))
}

///|
let p_sm2_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P_SM2")

///|
/// `P_SM2`
pub fn p_sm2_v1() -> @kernel.Thm {
  p_sm2_v1_c.get()
}

///|
/// PRIME_PSM2
fn step_10() -> Unit raise {
  let t8 = (fn(x5 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s6 = @tactics.conv_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "29", "31", "37", "43", "53", "61", "67", "71", "73", "79", "97", "101", "103", "137", "241", "337", "367", "571", "743", "769", "823", "1213", "1447", "2273", "2473", "4547", "5303", "5711", "30223", "34511", "54983", "71209", "179429", "363761", "3079049", "6158099", "8214737", "3017783777", "348253387243", "4641351449027", "417514796639753", "4773264379806847", "66013261729388519804782124120027", "115792089210356248756420345214020892766250353991924191454421193933289684991999"])))
  let t4 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t9 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p_sm2()])), t4), t8)
  prime_psm2_c.set(@lib.time(fn(x3 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x3.0, x3.1)
  }, (@term_syntax.parse_term("prime(p_sm2)"), t9)))
}

///|
let prime_psm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_PSM2")

///|
/// `PRIME_PSM2`
pub fn prime_psm2() -> @kernel.Thm {
  prime_psm2_c.get()
}

///|
/// PRIME_NSM2
fn step_11() -> Unit raise {
  let t15 = (fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s13 = @tactics.conv_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "23", "29", "31", "41", "43", "53", "59", "61", "71", "79", "83", "89", "101", "103", "127", "179", "181", "233", "251", "359", "431", "719", "1013", "3037", "3049", "4957", "5801", "7759", "12149", "14057", "84163", "110899", "9061163", "10042883", "17965699", "107615843", "117774739", "1413296869", "2566129871", "2368433183657", "5636460199499", "101456283590983", "3258964060712033", "18120927127286907576013935251791662753637", "125197554539772723432468576818475380947471091418362477724521", "115792089210356248756420345214020892766061623724957744567843809356293439045923"])))
  let t11 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t16 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([n_sm2()])), t11), t15)
  prime_nsm2_c.set(@lib.time(fn(x10 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x10.0, x10.1)
  }, (@term_syntax.parse_term("prime(n_sm2)"), t16)))
}

///|
let prime_nsm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_NSM2")

///|
/// `PRIME_NSM2`
pub fn prime_nsm2() -> @kernel.Thm {
  prime_nsm2_c.get()
}

///|
/// sm2_group
fn step_12() -> Unit raise {
  sm2_group_c.set(@define.define_(@term_syntax.parse_term("(sm2_group : Group[Option[(Int, Int)]]) == weierstrass_group((integer_mod_ring(p_sm2), ring_neg(integer_mod_ring(p_sm2), int_of_num(3)), int_of_num(b_sm2)))")))
}

///|
let sm2_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sm2_group")

///|
/// `sm2_group`
pub fn sm2_group() -> @kernel.Thm {
  sm2_group_c.get()
}

///|
/// SM2_GROUP
fn step_13() -> Unit raise {
  let t21 = @tactics.conv_tac(@int.int_reduce_conv)
  let t20 = @simp.simp_tac(@list.List([@ringtheory.integer_mod_ring_clauses(), @calc_num.arith(), @sets.in_elim_thm()]))
  let t19 = @simp.rewrite_tac(@list.List([p_sm2(), b_sm2(), @weierstrass.weierstrass_nonsingular()]))
  let t18 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), @ringtheory.integer_mod_ring_char(), prime_psm2()]))
  let t17 = @tactics.match_mp_tac(@weierstrass.weierstrass_group_v1())
  let t22 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([sm2_group()])), t17), t18), t19), t20), t21)
  sm2_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("group_carrier(sm2_group) == weierstrass_curve((integer_mod_ring(p_sm2), ring_neg(integer_mod_ring(p_sm2), int_of_num(3)), int_of_num(b_sm2))) && group_id(sm2_group) == NONE && group_inv(sm2_group) == weierstrass_neg((integer_mod_ring(p_sm2), ring_neg(integer_mod_ring(p_sm2), int_of_num(3)), int_of_num(b_sm2))) && group_mul(sm2_group) == weierstrass_add((integer_mod_ring(p_sm2), ring_neg(integer_mod_ring(p_sm2), int_of_num(3)), int_of_num(b_sm2)))"), t22))
}

///|
let sm2_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SM2_GROUP")

///|
/// `SM2_GROUP`
pub fn sm2_group_v1() -> @kernel.Thm {
  sm2_group_v1_c.get()
}

///|
/// EC/ccsm2.ml:98
fn step_14() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([p_sm2(), b_sm2()]), sm2_group_v1())
}

///|
/// NO_ROOTS_SM2
fn step_15() -> Unit raise {
  let t23 = @excluderoots.exclude_modular_cubic_roots_tac(prime_psm2(), @list.List([p_sm2(), b_sm2()]))
  no_roots_sm2_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Int, !op_eq_eq(pow(x, 3) - int_of_num(3) * x + int_of_num(b_sm2), int_of_num(0), mod(int_of_num(p_sm2)))"), t23))
}

///|
let no_roots_sm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NO_ROOTS_SM2")

///|
/// `NO_ROOTS_SM2`
pub fn no_roots_sm2() -> @kernel.Thm {
  no_roots_sm2_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_SM2
fn step_16() -> Unit raise {
  let t24 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t25 = @tactics.then_tac(@simp.rewrite_tac(@list.List([g_sm2()])), t24)
  generator_in_group_carrier_sm2_c.set(@tactics.prove(@term_syntax.parse_term("IN(g_sm2, group_carrier(sm2_group))"), t25))
}

///|
let generator_in_group_carrier_sm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_SM2")

///|
/// `GENERATOR_IN_GROUP_CARRIER_SM2`
pub fn generator_in_group_carrier_sm2() -> @kernel.Thm {
  generator_in_group_carrier_sm2_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_SM2
fn step_17() -> Unit raise {
  let t28 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t27 = @simp.rewrite_tac(@list.List([n_sm2()]))
  let t26 = @simp.rewrite_tac(@list.List([g_sm2(), @lib.el(1, @bool.conjuncts_rule(sm2_group_v1())), @ind_types.option_distinct()]))
  let t29 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_sm2(), prime_nsm2()])), t26), t27), t28), @tactics.refl_tac)
  group_element_order_sm2_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(sm2_group, g_sm2) == n_sm2"), t29))
}

///|
let group_element_order_sm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_SM2")

///|
/// `GROUP_ELEMENT_ORDER_SM2`
pub fn group_element_order_sm2() -> @kernel.Thm {
  group_element_order_sm2_c.get()
}

///|
/// FINITE_GROUP_CARRIER_SM2
fn step_18() -> Unit raise {
  let t33 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t32 = @simp.rewrite_tac(@list.List([p_sm2()]))
  let t31 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring(), prime_psm2()]))
  let t30 = @tactics.match_mp_tac(@weierstrass.finite_weierstrass_curve())
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([sm2_group_v1()])), t30), t31), t32), t33)
  finite_group_carrier_sm2_c.set(@tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(sm2_group))"), t34))
}

///|
let finite_group_carrier_sm2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_GROUP_CARRIER_SM2")

///|
/// `FINITE_GROUP_CARRIER_SM2`
pub fn finite_group_carrier_sm2() -> @kernel.Thm {
  finite_group_carrier_sm2_c.get()
}

///|
/// SIZE_SM2_GROUP
fn step_19() -> Unit raise {
  let t94 = @drule.match_mp(@integer.int_divides_le())
  let t96 = @tactics.disch_then(fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s92 = @tactics.mp_tac(x91)
      fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s92(x93)
      }
    })(t94(x95))
  })
  let t90 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.num_coprime()), @calc_num.arith(), @prime.coprime_2()]))
  let t87 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("divides((p : Int), (a : Int) * (b : Int)) → coprime((a, p)) → divides(p, b)")))
  let t89 = @tactics.disch_then(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s85 = @tactics.mp_tac(x84)
      fn(x86 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s85(x86)
      }
    })(t87(x88))
  })
  let t83 = @simp.rewrite_tac(@list.List([@int.int_rem_eq(), @int.integer_rule(@term_syntax.parse_term("op_eq_eq(-(y : Int), y, mod((p : Int))) == divides(p, int_of_num(2) * y)"))]))
  let t82 = @list.List([@simp.asm_simp_tac(@list.List([@int.int_rem_lt()])), @tactics.all_tac])
  let t80 = @drule.match_mp(@int.int_arith(@term_syntax.parse_term("rem(-(y : Int), (p : Int)) == y → rem(y, p) == y → rem(-y, p) == rem(y, p)")))
  let t97 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x81 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s78 = @tactics.mp_tac(x77)
      fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s78(x79)
      }
    })(t80(x81))
  })), @tactics.ants_tac), t82), t83), t89), t90), t96), @int.asm_int_arith_tac)
  let t76 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_rem_eq()), p_sm2(), @int.int_rem_zero()]))
  let t75 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(y : Int) - int_of_num(3) * (x : Int) + (b : Int) == y + (-int_of_num(3) * x + b)"))]))
  let t74 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Int)"), no_roots_sm2()))
  let t73 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t72 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s69 = @tactics.mp_tac(x68)
      fn(x70 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s69(x70)
      }
    })(@equal.sym(x71))
  }))
  let t67 = @tactics.conv_tac(@int.int_reduce_conv)
  let t98 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t67), t72), t73), t74), t75), t76), t97])
  let t66 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Int) == int_of_num(0)"))
  let t63 = @tactics.conv_tac(@int.int_reduce_conv)
  let t62 = @simp.rewrite_tac(@list.List([p_sm2(), @pair.pair_eq()]))
  let t61 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t60 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier(), @ringtheory.integer_mod_ring_clauses()]))
  let t59 = @simp.rewrite_tac(@list.List([@ind_types.option_inj()]))
  let t57 = @term_syntax.parse_term("(y : Int)")
  let t58 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Int)"), t57]))
  let t56 = @simp.rewrite_tac(@list.List([@weierstrass.weierstrass_curve(), @weierstrass.weierstrass_neg(), @ind_types.option_distinct()]))
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @sets.in_(), @pair.forall_pair_thm()])), t56), t58), t59), t60), t61), t62), t63)
  let t55 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t54 = @simp.rewrite_tac(@list.List([n_sm2()]))
  let t53 = @simp.simp_tac(@list.List([@ringtheory.card_integer_mod_ring(), p_sm2(), @calc_num.arith()]))
  let t51 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@arith.let_trans()))
  let t50 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t52 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([p_sm2()])), t50), t51])
  let t49 = @simp.rewrite_tac(@list.List([prime_psm2()]))
  let t48 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring()]))
  let t42 = @drule.part_match(fn(x41 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x41))
  }, @weierstrass.card_bound_weierstrass_curve())
  let t65 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x44 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x43 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s39 = @tactics.mp_tac(x38)
            fn(x40 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s39(x40)
            }
          })(t42(x43))
        })(@equal.lhand(x44))
      })((fn(x45 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x45.1
      })(x46))
    })(x47)(x47)
  }, t48), t49), @tactics.ants_tac), t52), t53), t54), t55), t64])
  let t37 = @simp.rewrite_tac(@list.List([sm2_group_v1()]))
  let t36 = @simp.rewrite_tac(@list.List([generator_in_group_carrier_sm2(), group_element_order_sm2(), finite_group_carrier_sm2()]))
  let t35 = @tactics.exists_tac(@term_syntax.parse_term("g_sm2"))
  let t99 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@misc.group_adhoc_order_unique_lemma()), t35), t36), t37), @tactics.conj_tac), t65), t66), t98)
  size_sm2_group_c.set(@tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(sm2_group), n_sm2)"), t99))
}

///|
let size_sm2_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIZE_SM2_GROUP")

///|
/// `SIZE_SM2_GROUP`
pub fn size_sm2_group() -> @kernel.Thm {
  size_sm2_group_c.get()
}

///|
/// SM2_GROUP_ORDER
fn step_20() -> Unit raise {
  let t100 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.has_size()]))(size_sm2_group())]))
  sm2_group_order_c.set(@tactics.prove(@term_syntax.parse_term("CARD(group_carrier(sm2_group)) == n_sm2"), t100))
}

///|
let sm2_group_order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SM2_GROUP_ORDER")

///|
/// `SM2_GROUP_ORDER`
pub fn sm2_group_order() -> @kernel.Thm {
  sm2_group_order_c.get()
}

///|
/// SM2_GROUP_ELEMENT_ORDER
fn step_21() -> Unit raise {
  let t101 = @meson.meson_tac(@list.List([size_sm2_group(), @sets.has_size(), @grouptheory.group_element_order_prime(), prime_nsm2()]))
  sm2_group_element_order_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : Option[(Int, Int)], IN(P, group_carrier(sm2_group)) → group_element_order(sm2_group, P) == (if P == group_id(sm2_group) { 1 } else { n_sm2 })"), t101))
}

///|
let sm2_group_element_order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SM2_GROUP_ELEMENT_ORDER")

///|
/// `SM2_GROUP_ELEMENT_ORDER`
pub fn sm2_group_element_order() -> @kernel.Thm {
  sm2_group_element_order_c.get()
}

///|
/// GENERATED_SM2_GROUP
fn step_22() -> Unit raise {
  let t102 = @simp.rewrite_tac(@list.List([group_element_order_sm2(), @simp.rewrite_rule(@list.List([@sets.has_size()]))(size_sm2_group())]))
  let t103 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.subgroup_generated_element_order(), generator_in_group_carrier_sm2(), finite_group_carrier_sm2()])), t102)
  generated_sm2_group_c.set(@tactics.prove(@term_syntax.parse_term("subgroup_generated(sm2_group, {g_sm2}) == sm2_group"), t103))
}

///|
let generated_sm2_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATED_SM2_GROUP")

///|
/// `GENERATED_SM2_GROUP`
pub fn generated_sm2_group() -> @kernel.Thm {
  generated_sm2_group_c.get()
}

///|
/// CYCLIC_SM2_GROUP
fn step_23() -> Unit raise {
  let t104 = @meson.meson_tac(@list.List([@grouptheory.cyclic_group_alt(), generated_sm2_group()]))
  cyclic_sm2_group_c.set(@tactics.prove(@term_syntax.parse_term("cyclic_group(sm2_group)"), t104))
}

///|
let cyclic_sm2_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CYCLIC_SM2_GROUP")

///|
/// `CYCLIC_SM2_GROUP`
pub fn cyclic_sm2_group() -> @kernel.Thm {
  cyclic_sm2_group_c.get()
}

///|
/// ABELIAN_SM2_GROUP
fn step_24() -> Unit raise {
  let t105 = @meson.meson_tac(@list.List([cyclic_sm2_group(), @grouptheory.cyclic_imp_abelian_group()]))
  abelian_sm2_group_c.set(@tactics.prove(@term_syntax.parse_term("abelian_group(sm2_group)"), t105))
}

///|
let abelian_sm2_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABELIAN_SM2_GROUP")

///|
/// `ABELIAN_SM2_GROUP`
pub fn abelian_sm2_group() -> @kernel.Thm {
  abelian_sm2_group_c.get()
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
}
