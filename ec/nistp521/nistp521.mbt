// Translated from upstream EC/nistp521.ml; edit this file directly.

///|
/// EC/nistp521.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@weierstrass.weierstrass_curve())
}

///|
/// EC/nistp521.ml:10
fn step_2() -> Unit {
  @computegroup.add_curveneg(@weierstrass.weierstrass_neg())
}

///|
/// EC/nistp521.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveadd(@weierstrass.weierstrass_add())
}

///|
/// p_521
fn step_4() -> Unit raise {
  p_521_c.set(@pair.new_definition(@term_syntax.parse_term("(p_521 : Num) == 6864797660130609714981900799081393217269435300143305409394463459185543183397656052122559640661454554977296311391480858037121987999716643812574028291115057151")))
}

///|
let p_521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("p_521")

///|
/// `p_521`
pub fn p_521() -> @kernel.Thm {
  p_521_c.get()
}

///|
/// n_521
fn step_5() -> Unit raise {
  n_521_c.set(@pair.new_definition(@term_syntax.parse_term("(n_521 : Num) == 6864797660130609714981900799081393217269435300143305409394463459185543183397655394245057746333217197532963996371363321113864768612440380340372808892707005449")))
}

///|
let n_521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("n_521")

///|
/// `n_521`
pub fn n_521() -> @kernel.Thm {
  n_521_c.get()
}

///|
/// SEED_521
fn step_6() -> Unit raise {
  seed_521_c.set(@pair.new_definition(@term_syntax.parse_term("(SEED_521 : Num) == 1191005445398260649615595456645891205364046259386")))
}

///|
let seed_521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEED_521")

///|
/// `SEED_521`
pub fn seed_521() -> @kernel.Thm {
  seed_521_c.get()
}

///|
/// c_521
fn step_7() -> Unit raise {
  c_521_c.set(@pair.new_definition(@term_syntax.parse_term("(c_521 : Num) == 2420736670956961470587751833778383872272949280174637971106318223956010636355557333899035866342650378575221277268886182704643828850020061383251826928984446519")))
}

///|
let c_521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("c_521")

///|
/// `c_521`
pub fn c_521() -> @kernel.Thm {
  c_521_c.get()
}

///|
/// b_521
fn step_8() -> Unit raise {
  b_521_c.set(@pair.new_definition(@term_syntax.parse_term("(b_521 : Num) == 1093849038073734274511112390766805569936207598951683748994586394495953116150735016013708737573759623248592132296706313309438452531591012912142327488478985984")))
}

///|
let b_521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b_521")

///|
/// `b_521`
pub fn b_521() -> @kernel.Thm {
  b_521_c.get()
}

///|
/// G_521
fn step_9() -> Unit raise {
  g_521_c.set(@pair.new_definition(@term_syntax.parse_term("(G_521 : Option[(Int, Int)]) == SOME((int_of_num(2661740802050217063228768716723360960729859168756973147706671368418802944996427808491545080627771902352094241225065558662157113545570916814161637315895999846), int_of_num(3757180025770020463545507224491183603594455134769762486694567779615544477440556316691234405012945539562144444537289428522585666729196580810124344277578376784)))")))
}

///|
let g_521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("G_521")

///|
/// `G_521`
pub fn g_521() -> @kernel.Thm {
  g_521_c.get()
}

///|
/// nistp521
fn step_10() -> Unit raise {
  nistp521_c.set(@define.define_(@term_syntax.parse_term("(nistp521 : (Ring[Int], Int, Int)) == (integer_mod_ring(p_521), ring_neg(integer_mod_ring(p_521), int_of_num(3)), int_of_num(b_521))")))
}

///|
let nistp521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("nistp521")

///|
/// `nistp521`
pub fn nistp521() -> @kernel.Thm {
  nistp521_c.get()
}

///|
/// P_521
fn step_11() -> Unit raise {
  let t1 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([p_521()])), t1)
  p_521_v1_c.set(@tactics.prove(@term_syntax.parse_term("p_521 == EXP(2, 521) - 1"), t2))
}

///|
let p_521_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P_521")

///|
/// `P_521`
pub fn p_521_v1() -> @kernel.Thm {
  p_521_v1_c.get()
}

///|
/// PRIME_P521
fn step_12() -> Unit raise {
  let t8 = (fn(x5 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s6 = @tactics.conv_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "29", "31", "37", "41", "43", "53", "59", "61", "79", "89", "103", "109", "113", "131", "151", "157", "173", "179", "223", "227", "257", "277", "317", "347", "397", "521", "683", "1051", "1237", "1381", "1433", "1613", "1663", "2437", "2731", "3191", "8191", "23609", "28793", "42641", "49481", "51481", "61681", "409891", "858001", "2995763", "5746001", "7623851", "8620289", "9211861", "34110701", "308761441", "2400573761", "2534364967", "24098228377", "65427463921", "674750394557", "108140989558681", "145295143558111", "361725589517273017", "173308343918874810521923841"])))
  let t4 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t9 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p_521()])), t4), t8)
  prime_p521_c.set(@lib.time(fn(x3 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x3.0, x3.1)
  }, (@term_syntax.parse_term("prime(p_521)"), t9)))
}

///|
let prime_p521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_P521")

///|
/// `PRIME_P521`
pub fn prime_p521() -> @kernel.Thm {
  prime_p521_c.get()
}

///|
/// PRIME_N521
fn step_13() -> Unit raise {
  let t15 = (fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s13 = @tactics.conv_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "29", "31", "37", "41", "47", "53", "59", "61", "71", "73", "79", "97", "109", "113", "127", "131", "157", "181", "191", "193", "227", "229", "233", "241", "257", "263", "277", "281", "311", "421", "547", "593", "641", "659", "811", "877", "1187", "1283", "1543", "5449", "6043", "9227", "10861", "14461", "15601", "17293", "17467", "20341", "65677", "92581", "133279", "161969", "370471", "495527", "777241", "6937379", "8196883", "10577321", "10924559", "19353437", "186406729", "1458105463", "101785224689", "43800962361397", "60018716061994831", "88599952463812275001", "3473195323567808068309", "4239602065187190872179", "1647781915921980690468599", "144471089338257942164514676806340723", "7427946019382605513260578233234962521", "15994076126984618329123851002118749004583184815459808099", "3636410625392624440351547907325502812950802686368714273274221490761556277859337865760708490235892541081304511", "3615194794881930010216942559103847593050265703173292383701371712350878926821661243755933835426896058418509759880171943"])))
  let t11 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t16 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([n_521()])), t11), t15)
  prime_n521_c.set(@lib.time(fn(x10 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x10.0, x10.1)
  }, (@term_syntax.parse_term("prime(n_521)"), t16)))
}

///|
let prime_n521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_N521")

///|
/// `PRIME_N521`
pub fn prime_n521() -> @kernel.Thm {
  prime_n521_c.get()
}

///|
/// SANITY_CHECK_521
fn step_14() -> Unit raise {
  let t18 = @tactics.conv_tac(@int.int_reduce_conv)
  let t17 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_rem_eq())]))
  let t19 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([g_521(), p_521(), b_521(), c_521()])), t17), t18)
  sanity_check_521_c.set(@tactics.prove(@term_syntax.parse_term("op_eq_eq(pow(int_of_num(b_521), 2) * int_of_num(c_521), -int_of_num(27), mod(int_of_num(p_521)))"), t19))
}

///|
let sanity_check_521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SANITY_CHECK_521")

///|
/// `SANITY_CHECK_521`
pub fn sanity_check_521() -> @kernel.Thm {
  sanity_check_521_c.get()
}

///|
/// p521_group
fn step_15() -> Unit raise {
  p521_group_c.set(@define.define_(@term_syntax.parse_term("(p521_group : Group[Option[(Int, Int)]]) == weierstrass_group((integer_mod_ring(p_521), ring_neg(integer_mod_ring(p_521), int_of_num(3)), int_of_num(b_521)))")))
}

///|
let p521_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("p521_group")

///|
/// `p521_group`
pub fn p521_group() -> @kernel.Thm {
  p521_group_c.get()
}

///|
/// P521_GROUP
fn step_16() -> Unit raise {
  let t24 = @tactics.conv_tac(@int.int_reduce_conv)
  let t23 = @simp.simp_tac(@list.List([@ringtheory.integer_mod_ring_clauses(), @calc_num.arith(), @sets.in_elim_thm()]))
  let t22 = @simp.rewrite_tac(@list.List([p_521(), b_521(), @weierstrass.weierstrass_nonsingular()]))
  let t21 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), @ringtheory.integer_mod_ring_char(), prime_p521()]))
  let t20 = @tactics.match_mp_tac(@weierstrass.weierstrass_group_v1())
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p521_group()])), t20), t21), t22), t23), t24)
  p521_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("group_carrier(p521_group) == weierstrass_curve((integer_mod_ring(p_521), ring_neg(integer_mod_ring(p_521), int_of_num(3)), int_of_num(b_521))) && group_id(p521_group) == NONE && group_inv(p521_group) == weierstrass_neg((integer_mod_ring(p_521), ring_neg(integer_mod_ring(p_521), int_of_num(3)), int_of_num(b_521))) && group_mul(p521_group) == weierstrass_add((integer_mod_ring(p_521), ring_neg(integer_mod_ring(p_521), int_of_num(3)), int_of_num(b_521)))"), t25))
}

///|
let p521_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P521_GROUP")

///|
/// `P521_GROUP`
pub fn p521_group_v1() -> @kernel.Thm {
  p521_group_v1_c.get()
}

///|
/// EC/nistp521.ml:112
fn step_17() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([p_521(), b_521()]), p521_group_v1())
}

///|
/// NO_ROOTS_P521
fn step_18() -> Unit raise {
  let t26 = @excluderoots.exclude_modular_cubic_roots_tac(prime_p521(), @list.List([p_521(), b_521()]))
  no_roots_p521_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Int, !op_eq_eq(pow(x, 3) - int_of_num(3) * x + int_of_num(b_521), int_of_num(0), mod(int_of_num(p_521)))"), t26))
}

///|
let no_roots_p521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NO_ROOTS_P521")

///|
/// `NO_ROOTS_P521`
pub fn no_roots_p521() -> @kernel.Thm {
  no_roots_p521_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_521
fn step_19() -> Unit raise {
  let t27 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t28 = @tactics.then_tac(@simp.rewrite_tac(@list.List([g_521()])), t27)
  generator_in_group_carrier_521_c.set(@tactics.prove(@term_syntax.parse_term("IN(G_521, group_carrier(p521_group))"), t28))
}

///|
let generator_in_group_carrier_521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_521")

///|
/// `GENERATOR_IN_GROUP_CARRIER_521`
pub fn generator_in_group_carrier_521() -> @kernel.Thm {
  generator_in_group_carrier_521_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_G521
fn step_20() -> Unit raise {
  let t31 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t30 = @simp.rewrite_tac(@list.List([n_521()]))
  let t29 = @simp.rewrite_tac(@list.List([g_521(), @lib.el(1, @bool.conjuncts_rule(p521_group_v1())), @ind_types.option_distinct()]))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_521(), prime_n521()])), t29), t30), t31), @tactics.refl_tac)
  group_element_order_g521_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(p521_group, G_521) == n_521"), t32))
}

///|
let group_element_order_g521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_G521")

///|
/// `GROUP_ELEMENT_ORDER_G521`
pub fn group_element_order_g521() -> @kernel.Thm {
  group_element_order_g521_c.get()
}

///|
/// FINITE_GROUP_CARRIER_P521
fn step_21() -> Unit raise {
  let t36 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t35 = @simp.rewrite_tac(@list.List([p_521()]))
  let t34 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring(), prime_p521()]))
  let t33 = @tactics.match_mp_tac(@weierstrass.finite_weierstrass_curve())
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p521_group_v1()])), t33), t34), t35), t36)
  finite_group_carrier_p521_c.set(@tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(p521_group))"), t37))
}

///|
let finite_group_carrier_p521_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_GROUP_CARRIER_P521")

///|
/// `FINITE_GROUP_CARRIER_P521`
pub fn finite_group_carrier_p521() -> @kernel.Thm {
  finite_group_carrier_p521_c.get()
}

///|
/// SIZE_P521_GROUP
fn step_22() -> Unit raise {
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
  let t79 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_rem_eq()), p_521(), @int.int_rem_zero()]))
  let t78 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(y : Int) - int_of_num(3) * (x : Int) + (b : Int) == y + (-int_of_num(3) * x + b)"))]))
  let t77 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Int)"), no_roots_p521()))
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
  let t65 = @simp.rewrite_tac(@list.List([p_521(), @pair.pair_eq()]))
  let t64 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t63 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier(), @ringtheory.integer_mod_ring_clauses()]))
  let t62 = @simp.rewrite_tac(@list.List([@ind_types.option_inj()]))
  let t60 = @term_syntax.parse_term("(y : Int)")
  let t61 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Int)"), t60]))
  let t59 = @simp.rewrite_tac(@list.List([@weierstrass.weierstrass_curve(), @weierstrass.weierstrass_neg(), @ind_types.option_distinct()]))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @sets.in_(), @pair.forall_pair_thm()])), t59), t61), t62), t63), t64), t65), t66)
  let t58 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t57 = @simp.rewrite_tac(@list.List([n_521()]))
  let t56 = @simp.simp_tac(@list.List([@ringtheory.card_integer_mod_ring(), p_521(), @calc_num.arith()]))
  let t54 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@arith.let_trans()))
  let t53 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t55 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([p_521()])), t53), t54])
  let t52 = @simp.rewrite_tac(@list.List([prime_p521()]))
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
  let t40 = @simp.rewrite_tac(@list.List([p521_group_v1()]))
  let t39 = @simp.rewrite_tac(@list.List([generator_in_group_carrier_521(), group_element_order_g521(), finite_group_carrier_p521()]))
  let t38 = @tactics.exists_tac(@term_syntax.parse_term("G_521"))
  let t102 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@misc.group_adhoc_order_unique_lemma()), t38), t39), t40), @tactics.conj_tac), t68), t69), t101)
  size_p521_group_c.set(@tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(p521_group), n_521)"), t102))
}

///|
let size_p521_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIZE_P521_GROUP")

///|
/// `SIZE_P521_GROUP`
pub fn size_p521_group() -> @kernel.Thm {
  size_p521_group_c.get()
}

///|
/// P521_GROUP_ORDER
fn step_23() -> Unit raise {
  let t103 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.has_size()]))(size_p521_group())]))
  p521_group_order_c.set(@tactics.prove(@term_syntax.parse_term("CARD(group_carrier(p521_group)) == n_521"), t103))
}

///|
let p521_group_order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P521_GROUP_ORDER")

///|
/// `P521_GROUP_ORDER`
pub fn p521_group_order() -> @kernel.Thm {
  p521_group_order_c.get()
}

///|
/// P521_GROUP_ELEMENT_ORDER
fn step_24() -> Unit raise {
  let t104 = @meson.meson_tac(@list.List([size_p521_group(), @sets.has_size(), @grouptheory.group_element_order_prime(), prime_n521()]))
  p521_group_element_order_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : Option[(Int, Int)], IN(P, group_carrier(p521_group)) → group_element_order(p521_group, P) == (if P == group_id(p521_group) { 1 } else { n_521 })"), t104))
}

///|
let p521_group_element_order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P521_GROUP_ELEMENT_ORDER")

///|
/// `P521_GROUP_ELEMENT_ORDER`
pub fn p521_group_element_order() -> @kernel.Thm {
  p521_group_element_order_c.get()
}

///|
/// GENERATED_P521_GROUP
fn step_25() -> Unit raise {
  let t105 = @simp.rewrite_tac(@list.List([group_element_order_g521(), @simp.rewrite_rule(@list.List([@sets.has_size()]))(size_p521_group())]))
  let t106 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.subgroup_generated_element_order(), generator_in_group_carrier_521(), finite_group_carrier_p521()])), t105)
  generated_p521_group_c.set(@tactics.prove(@term_syntax.parse_term("subgroup_generated(p521_group, {G_521}) == p521_group"), t106))
}

///|
let generated_p521_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATED_P521_GROUP")

///|
/// `GENERATED_P521_GROUP`
pub fn generated_p521_group() -> @kernel.Thm {
  generated_p521_group_c.get()
}

///|
/// CYCLIC_P521_GROUP
fn step_26() -> Unit raise {
  let t107 = @meson.meson_tac(@list.List([@grouptheory.cyclic_group_alt(), generated_p521_group()]))
  cyclic_p521_group_c.set(@tactics.prove(@term_syntax.parse_term("cyclic_group(p521_group)"), t107))
}

///|
let cyclic_p521_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CYCLIC_P521_GROUP")

///|
/// `CYCLIC_P521_GROUP`
pub fn cyclic_p521_group() -> @kernel.Thm {
  cyclic_p521_group_c.get()
}

///|
/// ABELIAN_P521_GROUP
fn step_27() -> Unit raise {
  let t108 = @meson.meson_tac(@list.List([cyclic_p521_group(), @grouptheory.cyclic_imp_abelian_group()]))
  abelian_p521_group_c.set(@tactics.prove(@term_syntax.parse_term("abelian_group(p521_group)"), t108))
}

///|
let abelian_p521_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABELIAN_P521_GROUP")

///|
/// `ABELIAN_P521_GROUP`
pub fn abelian_p521_group() -> @kernel.Thm {
  abelian_p521_group_c.get()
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
  step_27()
}
