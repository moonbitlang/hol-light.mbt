// Translated from upstream EC/nistp384.ml; edit this file directly.

///|
/// EC/nistp384.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@weierstrass.weierstrass_curve())
}

///|
/// EC/nistp384.ml:10
fn step_2() -> Unit {
  @computegroup.add_curveneg(@weierstrass.weierstrass_neg())
}

///|
/// EC/nistp384.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveadd(@weierstrass.weierstrass_add())
}

///|
/// p_384
fn step_4() -> Unit raise {
  p_384_c.set(@pair.new_definition(@term_syntax.parse_term("(p_384 : Num) == 39402006196394479212279040100143613805079739270465446667948293404245721771496870329047266088258938001861606973112319")))
}

///|
let p_384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("p_384")

///|
/// `p_384`
pub fn p_384() -> @kernel.Thm {
  p_384_c.get()
}

///|
/// n_384
fn step_5() -> Unit raise {
  n_384_c.set(@pair.new_definition(@term_syntax.parse_term("(n_384 : Num) == 39402006196394479212279040100143613805079739270465446667946905279627659399113263569398956308152294913554433653942643")))
}

///|
let n_384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("n_384")

///|
/// `n_384`
pub fn n_384() -> @kernel.Thm {
  n_384_c.get()
}

///|
/// SEED_384
fn step_6() -> Unit raise {
  seed_384_c.set(@pair.new_definition(@term_syntax.parse_term("(SEED_384 : Num) == 931760189820282162251563369853285143354633202803")))
}

///|
let seed_384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEED_384")

///|
/// `SEED_384`
pub fn seed_384() -> @kernel.Thm {
  seed_384_c.get()
}

///|
/// c_384
fn step_7() -> Unit raise {
  c_384_c.set(@pair.new_definition(@term_syntax.parse_term("(c_384 : Num) == 18749801867098873471821070971353888788690339003065439021780101954060871745882341382251168574711376101826101037376643")))
}

///|
let c_384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("c_384")

///|
/// `c_384`
pub fn c_384() -> @kernel.Thm {
  c_384_c.get()
}

///|
/// b_384
fn step_8() -> Unit raise {
  b_384_c.set(@pair.new_definition(@term_syntax.parse_term("(b_384 : Num) == 27580193559959705877849011840389048093056905856361568521428707301988689241309860865136260764883745107765439761230575")))
}

///|
let b_384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b_384")

///|
/// `b_384`
pub fn b_384() -> @kernel.Thm {
  b_384_c.get()
}

///|
/// G_384
fn step_9() -> Unit raise {
  g_384_c.set(@pair.new_definition(@term_syntax.parse_term("(G_384 : Option[(Int, Int)]) == SOME((int_of_num(26247035095799689268623156744566981891852923491109213387815615900925518854738050089022388053975719786650872476732087), int_of_num(8325710961489029985546751289520108179287853048861315594709205902480503199884419224438643760392947333078086511627871)))")))
}

///|
let g_384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("G_384")

///|
/// `G_384`
pub fn g_384() -> @kernel.Thm {
  g_384_c.get()
}

///|
/// nistp384
fn step_10() -> Unit raise {
  nistp384_c.set(@define.define_(@term_syntax.parse_term("(nistp384 : (Ring[Int], Int, Int)) == (integer_mod_ring(p_384), ring_neg(integer_mod_ring(p_384), int_of_num(3)), int_of_num(b_384))")))
}

///|
let nistp384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("nistp384")

///|
/// `nistp384`
pub fn nistp384() -> @kernel.Thm {
  nistp384_c.get()
}

///|
/// P_384
fn step_11() -> Unit raise {
  let t1 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([p_384()])), t1)
  p_384_v1_c.set(@tactics.prove(@term_syntax.parse_term("p_384 == EXP(2, 384) - EXP(2, 128) - EXP(2, 96) + (EXP(2, 32) - 1)"), t2))
}

///|
let p_384_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P_384")

///|
/// `P_384`
pub fn p_384_v1() -> @kernel.Thm {
  p_384_v1_c.get()
}

///|
/// PRIME_P384
fn step_12() -> Unit raise {
  let t8 = (fn(x5 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s6 = @tactics.conv_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "29", "41", "43", "47", "59", "61", "67", "73", "79", "97", "131", "139", "157", "181", "211", "233", "263", "271", "293", "599", "661", "881", "937", "1033", "1373", "1579", "2213", "3253", "3517", "6317", "8389", "21407", "38557", "312289", "336757", "363557", "568151", "6051631", "105957871", "246608641", "513928823", "532247449", "2862218959", "53448597593", "807145746439", "44925942675193", "1357291859799823621", "529709925838459440593", "35581458644053887931343", "23964610537191310276190549303", "862725979338887169942859774909", "20705423504133292078628634597817", "413244619895455989650825325680172591660047", "12397338596863679689524759770405177749801411", "19173790298027098165721053155794528970226934547887232785722672956982046098136719667167519737147526097"])))
  let t4 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t9 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p_384()])), t4), t8)
  prime_p384_c.set(@lib.time(fn(x3 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x3.0, x3.1)
  }, (@term_syntax.parse_term("prime(p_384)"), t9)))
}

///|
let prime_p384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_P384")

///|
/// `PRIME_P384`
pub fn prime_p384() -> @kernel.Thm {
  prime_p384_c.get()
}

///|
/// PRIME_N384
fn step_13() -> Unit raise {
  let t15 = (fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s13 = @tactics.conv_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "29", "31", "37", "41", "43", "47", "53", "59", "73", "79", "89", "97", "107", "113", "149", "151", "163", "173", "179", "181", "233", "251", "311", "347", "421", "491", "653", "659", "881", "1087", "1117", "1553", "3739", "4349", "8699", "16979", "34429", "37447", "64901", "248431", "330563", "455737", "1276987", "8463023", "9863677", "154950581", "272109983", "290064143", "228572385721", "1436833069313", "23314383343543", "37344768852931", "55942463741690639", "426632512014427833817", "120699720968197491947347", "1124679999981664229965379347", "1495199339761412565498084319", "17942392077136950785977011829", "1059392654943455286185473617842338478315215895509773412096307", "3055465788140352002733946906144561090641249606160407884365391979704929268480326390471"])))
  let t11 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t16 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([n_384()])), t11), t15)
  prime_n384_c.set(@lib.time(fn(x10 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x10.0, x10.1)
  }, (@term_syntax.parse_term("prime(n_384)"), t16)))
}

///|
let prime_n384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_N384")

///|
/// `PRIME_N384`
pub fn prime_n384() -> @kernel.Thm {
  prime_n384_c.get()
}

///|
/// SANITY_CHECK_384
fn step_14() -> Unit raise {
  let t18 = @tactics.conv_tac(@int.int_reduce_conv)
  let t17 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_rem_eq())]))
  let t19 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([g_384(), p_384(), b_384(), c_384()])), t17), t18)
  sanity_check_384_c.set(@tactics.prove(@term_syntax.parse_term("op_eq_eq(pow(int_of_num(b_384), 2) * int_of_num(c_384), -int_of_num(27), mod(int_of_num(p_384)))"), t19))
}

///|
let sanity_check_384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SANITY_CHECK_384")

///|
/// `SANITY_CHECK_384`
pub fn sanity_check_384() -> @kernel.Thm {
  sanity_check_384_c.get()
}

///|
/// p384_group
fn step_15() -> Unit raise {
  p384_group_c.set(@define.define_(@term_syntax.parse_term("(p384_group : Group[Option[(Int, Int)]]) == weierstrass_group((integer_mod_ring(p_384), ring_neg(integer_mod_ring(p_384), int_of_num(3)), int_of_num(b_384)))")))
}

///|
let p384_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("p384_group")

///|
/// `p384_group`
pub fn p384_group() -> @kernel.Thm {
  p384_group_c.get()
}

///|
/// P384_GROUP
fn step_16() -> Unit raise {
  let t24 = @tactics.conv_tac(@int.int_reduce_conv)
  let t23 = @simp.simp_tac(@list.List([@ringtheory.integer_mod_ring_clauses(), @calc_num.arith(), @sets.in_elim_thm()]))
  let t22 = @simp.rewrite_tac(@list.List([p_384(), b_384(), @weierstrass.weierstrass_nonsingular()]))
  let t21 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), @ringtheory.integer_mod_ring_char(), prime_p384()]))
  let t20 = @tactics.match_mp_tac(@weierstrass.weierstrass_group_v1())
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p384_group()])), t20), t21), t22), t23), t24)
  p384_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("group_carrier(p384_group) == weierstrass_curve((integer_mod_ring(p_384), ring_neg(integer_mod_ring(p_384), int_of_num(3)), int_of_num(b_384))) && group_id(p384_group) == NONE && group_inv(p384_group) == weierstrass_neg((integer_mod_ring(p_384), ring_neg(integer_mod_ring(p_384), int_of_num(3)), int_of_num(b_384))) && group_mul(p384_group) == weierstrass_add((integer_mod_ring(p_384), ring_neg(integer_mod_ring(p_384), int_of_num(3)), int_of_num(b_384)))"), t25))
}

///|
let p384_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P384_GROUP")

///|
/// `P384_GROUP`
pub fn p384_group_v1() -> @kernel.Thm {
  p384_group_v1_c.get()
}

///|
/// EC/nistp384.ml:114
fn step_17() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([p_384(), b_384()]), p384_group_v1())
}

///|
/// NO_ROOTS_P384
fn step_18() -> Unit raise {
  let t26 = @excluderoots.exclude_modular_cubic_roots_tac(prime_p384(), @list.List([p_384(), b_384()]))
  no_roots_p384_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Int, !op_eq_eq(pow(x, 3) - int_of_num(3) * x + int_of_num(b_384), int_of_num(0), mod(int_of_num(p_384)))"), t26))
}

///|
let no_roots_p384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NO_ROOTS_P384")

///|
/// `NO_ROOTS_P384`
pub fn no_roots_p384() -> @kernel.Thm {
  no_roots_p384_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_384
fn step_19() -> Unit raise {
  let t27 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t28 = @tactics.then_tac(@simp.rewrite_tac(@list.List([g_384()])), t27)
  generator_in_group_carrier_384_c.set(@tactics.prove(@term_syntax.parse_term("IN(G_384, group_carrier(p384_group))"), t28))
}

///|
let generator_in_group_carrier_384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_384")

///|
/// `GENERATOR_IN_GROUP_CARRIER_384`
pub fn generator_in_group_carrier_384() -> @kernel.Thm {
  generator_in_group_carrier_384_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_G384
fn step_20() -> Unit raise {
  let t31 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t30 = @simp.rewrite_tac(@list.List([n_384()]))
  let t29 = @simp.rewrite_tac(@list.List([g_384(), @lib.el(1, @bool.conjuncts_rule(p384_group_v1())), @ind_types.option_distinct()]))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_384(), prime_n384()])), t29), t30), t31), @tactics.refl_tac)
  group_element_order_g384_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(p384_group, G_384) == n_384"), t32))
}

///|
let group_element_order_g384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_G384")

///|
/// `GROUP_ELEMENT_ORDER_G384`
pub fn group_element_order_g384() -> @kernel.Thm {
  group_element_order_g384_c.get()
}

///|
/// FINITE_GROUP_CARRIER_P384
fn step_21() -> Unit raise {
  let t36 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t35 = @simp.rewrite_tac(@list.List([p_384()]))
  let t34 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring(), prime_p384()]))
  let t33 = @tactics.match_mp_tac(@weierstrass.finite_weierstrass_curve())
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([p384_group_v1()])), t33), t34), t35), t36)
  finite_group_carrier_p384_c.set(@tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(p384_group))"), t37))
}

///|
let finite_group_carrier_p384_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_GROUP_CARRIER_P384")

///|
/// `FINITE_GROUP_CARRIER_P384`
pub fn finite_group_carrier_p384() -> @kernel.Thm {
  finite_group_carrier_p384_c.get()
}

///|
/// SIZE_P384_GROUP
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
  let t79 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_rem_eq()), p_384(), @int.int_rem_zero()]))
  let t78 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(y : Int) - int_of_num(3) * (x : Int) + (b : Int) == y + (-int_of_num(3) * x + b)"))]))
  let t77 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Int)"), no_roots_p384()))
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
  let t65 = @simp.rewrite_tac(@list.List([p_384(), @pair.pair_eq()]))
  let t64 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t63 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier(), @ringtheory.integer_mod_ring_clauses()]))
  let t62 = @simp.rewrite_tac(@list.List([@ind_types.option_inj()]))
  let t60 = @term_syntax.parse_term("(y : Int)")
  let t61 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Int)"), t60]))
  let t59 = @simp.rewrite_tac(@list.List([@weierstrass.weierstrass_curve(), @weierstrass.weierstrass_neg(), @ind_types.option_distinct()]))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @sets.in_(), @pair.forall_pair_thm()])), t59), t61), t62), t63), t64), t65), t66)
  let t58 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t57 = @simp.rewrite_tac(@list.List([n_384()]))
  let t56 = @simp.simp_tac(@list.List([@ringtheory.card_integer_mod_ring(), p_384(), @calc_num.arith()]))
  let t54 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@arith.let_trans()))
  let t53 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t55 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([p_384()])), t53), t54])
  let t52 = @simp.rewrite_tac(@list.List([prime_p384()]))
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
  let t40 = @simp.rewrite_tac(@list.List([p384_group_v1()]))
  let t39 = @simp.rewrite_tac(@list.List([generator_in_group_carrier_384(), group_element_order_g384(), finite_group_carrier_p384()]))
  let t38 = @tactics.exists_tac(@term_syntax.parse_term("G_384"))
  let t102 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@misc.group_adhoc_order_unique_lemma()), t38), t39), t40), @tactics.conj_tac), t68), t69), t101)
  size_p384_group_c.set(@tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(p384_group), n_384)"), t102))
}

///|
let size_p384_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIZE_P384_GROUP")

///|
/// `SIZE_P384_GROUP`
pub fn size_p384_group() -> @kernel.Thm {
  size_p384_group_c.get()
}

///|
/// P384_GROUP_ORDER
fn step_23() -> Unit raise {
  let t103 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.has_size()]))(size_p384_group())]))
  p384_group_order_c.set(@tactics.prove(@term_syntax.parse_term("CARD(group_carrier(p384_group)) == n_384"), t103))
}

///|
let p384_group_order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P384_GROUP_ORDER")

///|
/// `P384_GROUP_ORDER`
pub fn p384_group_order() -> @kernel.Thm {
  p384_group_order_c.get()
}

///|
/// P384_GROUP_ELEMENT_ORDER
fn step_24() -> Unit raise {
  let t104 = @meson.meson_tac(@list.List([size_p384_group(), @sets.has_size(), @grouptheory.group_element_order_prime(), prime_n384()]))
  p384_group_element_order_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : Option[(Int, Int)], IN(P, group_carrier(p384_group)) → group_element_order(p384_group, P) == (if P == group_id(p384_group) { 1 } else { n_384 })"), t104))
}

///|
let p384_group_element_order_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P384_GROUP_ELEMENT_ORDER")

///|
/// `P384_GROUP_ELEMENT_ORDER`
pub fn p384_group_element_order() -> @kernel.Thm {
  p384_group_element_order_c.get()
}

///|
/// GENERATED_P384_GROUP
fn step_25() -> Unit raise {
  let t105 = @simp.rewrite_tac(@list.List([group_element_order_g384(), @simp.rewrite_rule(@list.List([@sets.has_size()]))(size_p384_group())]))
  let t106 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.subgroup_generated_element_order(), generator_in_group_carrier_384(), finite_group_carrier_p384()])), t105)
  generated_p384_group_c.set(@tactics.prove(@term_syntax.parse_term("subgroup_generated(p384_group, {G_384}) == p384_group"), t106))
}

///|
let generated_p384_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATED_P384_GROUP")

///|
/// `GENERATED_P384_GROUP`
pub fn generated_p384_group() -> @kernel.Thm {
  generated_p384_group_c.get()
}

///|
/// CYCLIC_P384_GROUP
fn step_26() -> Unit raise {
  let t107 = @meson.meson_tac(@list.List([@grouptheory.cyclic_group_alt(), generated_p384_group()]))
  cyclic_p384_group_c.set(@tactics.prove(@term_syntax.parse_term("cyclic_group(p384_group)"), t107))
}

///|
let cyclic_p384_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CYCLIC_P384_GROUP")

///|
/// `CYCLIC_P384_GROUP`
pub fn cyclic_p384_group() -> @kernel.Thm {
  cyclic_p384_group_c.get()
}

///|
/// ABELIAN_P384_GROUP
fn step_27() -> Unit raise {
  let t108 = @meson.meson_tac(@list.List([cyclic_p384_group(), @grouptheory.cyclic_imp_abelian_group()]))
  abelian_p384_group_c.set(@tactics.prove(@term_syntax.parse_term("abelian_group(p384_group)"), t108))
}

///|
let abelian_p384_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABELIAN_P384_GROUP")

///|
/// `ABELIAN_P384_GROUP`
pub fn abelian_p384_group() -> @kernel.Thm {
  abelian_p384_group_c.get()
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
