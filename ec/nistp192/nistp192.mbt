// Translated from upstream EC/nistp192.ml; edit this file directly.

///|
/// EC/nistp192.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@weierstrass.weierstrass_curve())
}

///|
/// EC/nistp192.ml:10
fn step_2() -> Unit {
  @computegroup.add_curveneg(@weierstrass.weierstrass_neg())
}

///|
/// EC/nistp192.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveadd(@weierstrass.weierstrass_add())
}

///|
/// p_192
fn step_4() -> Unit raise {
  p_192_c.set(@pair.new_definition(@term_syntax.parse_term("(p_192 : Num) == 6277101735386680763835789423207666416083908700390324961279")))
}

///|
let p_192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("p_192")

///|
/// `p_192`
pub fn p_192() -> @kernel.Thm {
  p_192_c.get()
}

///|
/// n_192
fn step_5() -> Unit raise {
  n_192_c.set(@pair.new_definition(@term_syntax.parse_term("(n_192 : Num) == 6277101735386680763835789423176059013767194773182842284081")))
}

///|
let n_192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("n_192")

///|
/// `n_192`
pub fn n_192() -> @kernel.Thm {
  n_192_c.get()
}

///|
/// SEED_192
fn step_6() -> Unit raise {
  seed_192_c.set(@pair.new_definition(@term_syntax.parse_term("(SEED_192 : Num) == 275585503993527016686210752207080241786546919125")))
}

///|
let seed_192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEED_192")

///|
/// `SEED_192`
pub fn seed_192() -> @kernel.Thm {
  seed_192_c.get()
}

///|
/// c_192
fn step_7() -> Unit raise {
  c_192_c.set(@pair.new_definition(@term_syntax.parse_term("(c_192 : Num) == 1191689908718309326471930603292001425137626342642504031845")))
}

///|
let c_192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("c_192")

///|
/// `c_192`
pub fn c_192() -> @kernel.Thm {
  c_192_c.get()
}

///|
/// b_192
fn step_8() -> Unit raise {
  b_192_c.set(@pair.new_definition(@term_syntax.parse_term("(b_192 : Num) == 2455155546008943817740293915197451784769108058161191238065")))
}

///|
let b_192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b_192")

///|
/// `b_192`
pub fn b_192() -> @kernel.Thm {
  b_192_c.get()
}

///|
/// G_192
fn step_9() -> Unit raise {
  g_192_c.set(@pair.new_definition(@term_syntax.parse_term("(G_192 : Option[(Int, Int)]) == SOME((int_of_num(602046282375688656758213480587526111916698976636884684818), int_of_num(174050332293622031404857552280219410364023488927386650641)))")))
}

///|
let g_192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("G_192")

///|
/// `G_192`
pub fn g_192() -> @kernel.Thm {
  g_192_c.get()
}

///|
/// P_192
fn step_10() -> Unit raise {
  let t1 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([p_192()])), t1)
  p_192_v1_c.set(@tactics.prove(@term_syntax.parse_term("p_192 == EXP(2, 192) - EXP(2, 64) - 1"), t2))
}

///|
let p_192_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P_192")

///|
/// `P_192`
pub fn p_192_v1() -> @kernel.Thm {
  p_192_v1_c.get()
}

///|
/// PRIME_P192
fn step_11() -> Unit raise {
  let t8 = (fn(x5 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s6 = @tactics.conv_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "17", "19", "23", "29", "31", "37", "41", "43", "47", "59", "61", "101", "103", "151", "163", "191", "229", "283", "607", "619", "631", "907", "2477", "54251", "149309", "275729", "379787", "723127", "8413201", "11393611", "252396031", "455827231987", "108341181769254293", "5933177618131140283", "288626509448065367648032903"])))
  let t4 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t9 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p_192()])), t4), t8)
  prime_p192_c.set(@lib.time(fn(x3 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x3.0, x3.1)
  }, (@term_syntax.parse_term("prime(p_192)"), t9)))
}

///|
let prime_p192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_P192")

///|
/// `PRIME_P192`
pub fn prime_p192() -> @kernel.Thm {
  prime_p192_c.get()
}

///|
/// PRIME_N192
fn step_12() -> Unit raise {
  let t15 = (fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s13 = @tactics.conv_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "23", "29", "31", "43", "47", "59", "61", "71", "73", "103", "199", "239", "331", "439", "547", "569", "881", "1031", "1693", "1889", "2063", "2389", "4127", "6829", "51419", "53197", "54623", "60449", "15716741", "46245989", "51920273", "103840547", "7244839476697597", "7532705587894727", "9564682313913860059195669", "3433859179316188682119986911"])))
  let t11 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t16 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([n_192()])), t11), t15)
  prime_n192_c.set(@lib.time(fn(x10 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x10.0, x10.1)
  }, (@term_syntax.parse_term("prime(n_192)"), t16)))
}

///|
let prime_n192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_N192")

///|
/// `PRIME_N192`
pub fn prime_n192() -> @kernel.Thm {
  prime_n192_c.get()
}

///|
/// SANITY_CHECK_192
fn step_13() -> Unit raise {
  let t18 = @tactics.conv_tac(@int.int_reduce_conv)
  let t17 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_rem_eq())]))
  let t19 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([g_192(), p_192(), b_192(), c_192()])), t17), t18)
  sanity_check_192_c.set(@tactics.prove(@term_syntax.parse_term("op_eq_eq(pow(int_of_num(b_192), 2) * int_of_num(c_192), -int_of_num(27), mod(int_of_num(p_192)))"), t19))
}

///|
let sanity_check_192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SANITY_CHECK_192")

///|
/// `SANITY_CHECK_192`
pub fn sanity_check_192() -> @kernel.Thm {
  sanity_check_192_c.get()
}

///|
/// p192_group
fn step_14() -> Unit raise {
  p192_group_c.set(@define.define_(@term_syntax.parse_term("(p192_group : Group[Option[(Int, Int)]]) == weierstrass_group((integer_mod_ring(p_192), ring_neg(integer_mod_ring(p_192), int_of_num(3)), int_of_num(b_192)))")))
}

///|
let p192_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("p192_group")

///|
/// `p192_group`
pub fn p192_group() -> @kernel.Thm {
  p192_group_c.get()
}

///|
/// P192_GROUP
fn step_15() -> Unit raise {
  let t24 = @tactics.conv_tac(@int.int_reduce_conv)
  let t23 = @simp.simp_tac(@list.List([@ringtheory.integer_mod_ring_clauses(), @calc_num.arith(), @sets.in_elim_thm()]))
  let t22 = @simp.rewrite_tac(@list.List([p_192(), b_192(), @weierstrass.weierstrass_nonsingular()]))
  let t21 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), @ringtheory.integer_mod_ring_char(), prime_p192()]))
  let t20 = @tactics.match_mp_tac(@weierstrass.weierstrass_group_v1())
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p192_group()])), t20), t21), t22), t23), t24)
  p192_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("group_carrier(p192_group) == weierstrass_curve((integer_mod_ring(p_192), ring_neg(integer_mod_ring(p_192), int_of_num(3)), int_of_num(b_192))) && group_id(p192_group) == NONE && group_inv(p192_group) == weierstrass_neg((integer_mod_ring(p_192), ring_neg(integer_mod_ring(p_192), int_of_num(3)), int_of_num(b_192))) && group_mul(p192_group) == weierstrass_add((integer_mod_ring(p_192), ring_neg(integer_mod_ring(p_192), int_of_num(3)), int_of_num(b_192)))"), t25))
}

///|
let p192_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P192_GROUP")

///|
/// `P192_GROUP`
pub fn p192_group_v1() -> @kernel.Thm {
  p192_group_v1_c.get()
}

///|
/// EC/nistp192.ml:94
fn step_16() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([p_192(), b_192()]), p192_group_v1())
}

///|
/// NO_ROOTS_P192
fn step_17() -> Unit raise {
  let t26 = @excluderoots.exclude_modular_cubic_roots_tac(prime_p192(), @list.List([p_192(), b_192()]))
  no_roots_p192_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Int, !op_eq_eq(pow(x, 3) - int_of_num(3) * x + int_of_num(b_192), int_of_num(0), mod(int_of_num(p_192)))"), t26))
}

///|
let no_roots_p192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NO_ROOTS_P192")

///|
/// `NO_ROOTS_P192`
pub fn no_roots_p192() -> @kernel.Thm {
  no_roots_p192_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_192
fn step_18() -> Unit raise {
  let t27 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t28 = @tactics.then_tac(@simp.rewrite_tac(@list.List([g_192()])), t27)
  generator_in_group_carrier_192_c.set(@tactics.prove(@term_syntax.parse_term("IN(G_192, group_carrier(p192_group))"), t28))
}

///|
let generator_in_group_carrier_192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_192")

///|
/// `GENERATOR_IN_GROUP_CARRIER_192`
pub fn generator_in_group_carrier_192() -> @kernel.Thm {
  generator_in_group_carrier_192_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_G192
fn step_19() -> Unit raise {
  let t31 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t30 = @simp.rewrite_tac(@list.List([n_192()]))
  let t29 = @simp.rewrite_tac(@list.List([g_192(), @lib.el(1, @bool.conjuncts_rule(p192_group_v1())), @ind_types.option_distinct()]))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_192(), prime_n192()])), t29), t30), t31), @tactics.refl_tac)
  group_element_order_g192_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(p192_group, G_192) == n_192"), t32))
}

///|
let group_element_order_g192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_G192")

///|
/// `GROUP_ELEMENT_ORDER_G192`
pub fn group_element_order_g192() -> @kernel.Thm {
  group_element_order_g192_c.get()
}

///|
/// FINITE_GROUP_CARRIER_P192
fn step_20() -> Unit raise {
  let t36 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t35 = @simp.rewrite_tac(@list.List([p_192()]))
  let t34 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring(), prime_p192()]))
  let t33 = @tactics.match_mp_tac(@weierstrass.finite_weierstrass_curve())
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p192_group_v1()])), t33), t34), t35), t36)
  finite_group_carrier_p192_c.set(@tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(p192_group))"), t37))
}

///|
let finite_group_carrier_p192_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_GROUP_CARRIER_P192")

///|
/// `FINITE_GROUP_CARRIER_P192`
pub fn finite_group_carrier_p192() -> @kernel.Thm {
  finite_group_carrier_p192_c.get()
}

///|
/// SIZE_P192_GROUP
fn step_21() -> Unit raise {
  let t97 = @drule.match_mp(@integer.int_divides_le())
  let t99 = @tactics.disch_then(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s95 = @tactics.mp_tac(x94)
      fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s95(x96)
      }
    })(t97(x98))
  })
  let t93 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.num_coprime()), @calc_num.arith(), @prime.coprime_2()]))
  let t90 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("divides((p : Int), (a : Int) * (b : Int)) → coprime((a, p)) → divides(p, b)")))
  let t92 = @tactics.disch_then(fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s88 = @tactics.mp_tac(x87)
      fn(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s88(x89)
      }
    })(t90(x91))
  })
  let t86 = @simp.rewrite_tac(@list.List([@int.int_rem_eq(), @int.integer_rule(@term_syntax.parse_term("op_eq_eq(-(y : Int), y, mod((p : Int))) == divides(p, int_of_num(2) * y)"))]))
  let t85 = @list.List([@simp.asm_simp_tac(@list.List([@int.int_rem_lt()])), @tactics.all_tac])
  let t83 = @drule.match_mp(@int.int_arith(@term_syntax.parse_term("rem(-(y : Int), (p : Int)) == y → rem(y, p) == y → rem(-y, p) == rem(y, p)")))
  let t100 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x80 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s81 = @tactics.mp_tac(x80)
      fn(x82 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s81(x82)
      }
    })(t83(x84))
  })), @tactics.ants_tac), t85), t86), t92), t93), t99), @int.asm_int_arith_tac)
  let t79 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_rem_eq()), p_192(), @int.int_rem_zero()]))
  let t78 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(y : Int) - int_of_num(3) * (x : Int) + (b : Int) == y + (-int_of_num(3) * x + b)"))]))
  let t77 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Int)"), no_roots_p192()))
  let t76 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t75 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s72 = @tactics.mp_tac(x71)
      fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s72(x73)
      }
    })(@equal.sym(x74))
  }))
  let t70 = @tactics.conv_tac(@int.int_reduce_conv)
  let t101 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t70), t75), t76), t77), t78), t79), t100])
  let t69 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Int) == int_of_num(0)"))
  let t66 = @tactics.conv_tac(@int.int_reduce_conv)
  let t65 = @simp.rewrite_tac(@list.List([p_192(), @pair.pair_eq()]))
  let t64 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t63 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier(), @ringtheory.integer_mod_ring_clauses()]))
  let t62 = @simp.rewrite_tac(@list.List([@ind_types.option_inj()]))
  let t60 = @term_syntax.parse_term("(y : Int)")
  let t61 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Int)"), t60]))
  let t59 = @simp.rewrite_tac(@list.List([@weierstrass.weierstrass_curve(), @weierstrass.weierstrass_neg(), @ind_types.option_distinct()]))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @sets.in_(), @pair.forall_pair_thm()])), t59), t61), t62), t63), t64), t65), t66)
  let t58 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t57 = @simp.rewrite_tac(@list.List([n_192()]))
  let t56 = @simp.simp_tac(@list.List([@ringtheory.card_integer_mod_ring(), p_192(), @calc_num.arith()]))
  let t54 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@arith.let_trans()))
  let t53 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t55 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([p_192()])), t53), t54])
  let t52 = @simp.rewrite_tac(@list.List([prime_p192()]))
  let t51 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring()]))
  let t45 = @drule.part_match(fn(x44 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x44))
  }, @weierstrass.card_bound_weierstrass_curve())
  let t68 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(fn(x50 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x47 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x46 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s42 = @tactics.mp_tac(x41)
            fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s42(x43)
            }
          })(t45(x46))
        })(@equal.lhand(x47))
      })((fn(x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x48.1
      })(x49))
    })(x50)(x50)
  }, t51), t52), @tactics.ants_tac), t55), t56), t57), t58), t67])
  let t40 = @simp.rewrite_tac(@list.List([p192_group_v1()]))
  let t39 = @simp.rewrite_tac(@list.List([generator_in_group_carrier_192(), group_element_order_g192(), finite_group_carrier_p192()]))
  let t38 = @tactics.exists_tac(@term_syntax.parse_term("G_192"))
  let t102 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@misc.group_adhoc_order_unique_lemma()), t38), t39), t40), @tactics.conj_tac), t68), t69), t101)
  size_p192_group_c.set(@tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(p192_group), n_192)"), t102))
}

///|
let size_p192_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIZE_P192_GROUP")

///|
/// `SIZE_P192_GROUP`
pub fn size_p192_group() -> @kernel.Thm {
  size_p192_group_c.get()
}

///|
/// P192_GROUP_ORDER
fn step_22() -> Unit raise {
  let t103 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.has_size()]))(size_p192_group())]))
  p192_group_order_c.set(@tactics.prove(@term_syntax.parse_term("CARD(group_carrier(p192_group)) == n_192"), t103))
}

///|
let p192_group_order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P192_GROUP_ORDER")

///|
/// `P192_GROUP_ORDER`
pub fn p192_group_order() -> @kernel.Thm {
  p192_group_order_c.get()
}

///|
/// P192_GROUP_ELEMENT_ORDER
fn step_23() -> Unit raise {
  let t104 = @meson.meson_tac(@list.List([size_p192_group(), @sets.has_size(), @grouptheory.group_element_order_prime(), prime_n192()]))
  p192_group_element_order_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : Option[(Int, Int)], IN(P, group_carrier(p192_group)) → group_element_order(p192_group, P) == (if P == group_id(p192_group) { 1 } else { n_192 })"), t104))
}

///|
let p192_group_element_order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P192_GROUP_ELEMENT_ORDER")

///|
/// `P192_GROUP_ELEMENT_ORDER`
pub fn p192_group_element_order() -> @kernel.Thm {
  p192_group_element_order_c.get()
}

///|
/// GENERATED_P192_GROUP
fn step_24() -> Unit raise {
  let t105 = @simp.rewrite_tac(@list.List([group_element_order_g192(), @simp.rewrite_rule(@list.List([@sets.has_size()]))(size_p192_group())]))
  let t106 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.subgroup_generated_element_order(), generator_in_group_carrier_192(), finite_group_carrier_p192()])), t105)
  generated_p192_group_c.set(@tactics.prove(@term_syntax.parse_term("subgroup_generated(p192_group, {G_192}) == p192_group"), t106))
}

///|
let generated_p192_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATED_P192_GROUP")

///|
/// `GENERATED_P192_GROUP`
pub fn generated_p192_group() -> @kernel.Thm {
  generated_p192_group_c.get()
}

///|
/// CYCLIC_P192_GROUP
fn step_25() -> Unit raise {
  let t107 = @meson.meson_tac(@list.List([@grouptheory.cyclic_group_alt(), generated_p192_group()]))
  cyclic_p192_group_c.set(@tactics.prove(@term_syntax.parse_term("cyclic_group(p192_group)"), t107))
}

///|
let cyclic_p192_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CYCLIC_P192_GROUP")

///|
/// `CYCLIC_P192_GROUP`
pub fn cyclic_p192_group() -> @kernel.Thm {
  cyclic_p192_group_c.get()
}

///|
/// ABELIAN_P192_GROUP
fn step_26() -> Unit raise {
  let t108 = @meson.meson_tac(@list.List([cyclic_p192_group(), @grouptheory.cyclic_imp_abelian_group()]))
  abelian_p192_group_c.set(@tactics.prove(@term_syntax.parse_term("abelian_group(p192_group)"), t108))
}

///|
let abelian_p192_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABELIAN_P192_GROUP")

///|
/// `ABELIAN_P192_GROUP`
pub fn abelian_p192_group() -> @kernel.Thm {
  abelian_p192_group_c.get()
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
  step_25()
  step_26()
}
