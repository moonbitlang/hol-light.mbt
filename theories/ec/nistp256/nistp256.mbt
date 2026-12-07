// Translated from upstream EC/nistp256.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("EC/nistp256")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// EC/nistp256.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@weierstrass.thm("weierstrass_curve"))
}

///|
/// EC/nistp256.ml:10
fn step_2() -> Unit {
  @computegroup.add_curveneg(@weierstrass.thm("weierstrass_neg"))
}

///|
/// EC/nistp256.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveadd(@weierstrass.thm("weierstrass_add"))
}

///|
/// p_256
fn step_4() -> Unit raise {
  thm_store.set("p_256", @pair.new_definition(@term_syntax.parse_term("(p_256 : Num) == 115792089210356248762697446949407573530086143415290314195533631308867097853951")))
}

///|
/// n_256
fn step_5() -> Unit raise {
  thm_store.set("n_256", @pair.new_definition(@term_syntax.parse_term("(n_256 : Num) == 115792089210356248762697446949407573529996955224135760342422259061068512044369")))
}

///|
/// SEED_256
fn step_6() -> Unit raise {
  thm_store.set("SEED_256", @pair.new_definition(@term_syntax.parse_term("(SEED_256 : Num) == 1122468115042657169822351801880191947498376363664")))
}

///|
/// c_256
fn step_7() -> Unit raise {
  thm_store.set("c_256", @pair.new_definition(@term_syntax.parse_term("(c_256 : Num) == 57436011470200155964173534038266061871440426244159038175955947309464595790349")))
}

///|
/// b_256
fn step_8() -> Unit raise {
  thm_store.set("b_256", @pair.new_definition(@term_syntax.parse_term("(b_256 : Num) == 41058363725152142129326129780047268409114441015993725554835256314039467401291")))
}

///|
/// G_256
fn step_9() -> Unit raise {
  thm_store.set("G_256", @pair.new_definition(@term_syntax.parse_term("(G_256 : Option[(Int, Int)]) == SOME((int_of_num(48439561293906451759052585252797914202762949526041747995844080717082404635286), int_of_num(36134250956749795798585127919587881956611106672985015071877198253568414405109)))")))
}

///|
/// nistp256
fn step_10() -> Unit raise {
  thm_store.set("nistp256", @define.define_(@term_syntax.parse_term("(nistp256 : (Ring[Int], Int, Int)) == (integer_mod_ring(p_256), ring_neg(integer_mod_ring(p_256), int_of_num(3)), int_of_num(b_256))")))
}

///|
/// P_256
fn step_11() -> Unit raise {
  let t1 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("p_256")])), t1)
  thm_store.set("P_256", @tactics.prove(@term_syntax.parse_term("p_256 == EXP(2, 256) - EXP(2, 224) + (EXP(2, 192) + (EXP(2, 96) - 1))"), t2))
}

///|
/// PRIME_P256
fn step_12() -> Unit raise {
  let t8 = (fn(x5 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s6 = @tactics.conv_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "23", "43", "53", "107", "157", "173", "181", "197", "241", "257", "313", "641", "661", "727", "757", "919", "1087", "1531", "2411", "3677", "3769", "4349", "17449", "18169", "65537", "78283", "490463", "704251", "6700417", "204061199", "34282281433", "66417393611", "11290956913871", "46076956964474543", "774023187263532362759620327192479577272145303", "835945042244614951780389953367877943453916927241"])))
  let t4 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t9 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("p_256")])), t4), t8)
  thm_store.set("PRIME_P256", @lib.time(fn(x3 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x3.0, x3.1)
  }, (@term_syntax.parse_term("prime(p_256)"), t9)))
}

///|
/// PRIME_N256
fn step_13() -> Unit raise {
  let t15 = (fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s13 = @tactics.conv_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "29", "31", "37", "41", "43", "71", "97", "127", "131", "151", "229", "263", "311", "337", "373", "727", "1201", "1297", "1511", "3023", "3407", "9547", "16879", "17449", "38189", "104471", "126241", "155317", "3969899", "9350987", "187019741", "191039911", "311245691", "622491383", "1002328039319", "208150935158385979", "2624747550333869278416773953"])))
  let t11 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t16 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("n_256")])), t11), t15)
  thm_store.set("PRIME_N256", @lib.time(fn(x10 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x10.0, x10.1)
  }, (@term_syntax.parse_term("prime(n_256)"), t16)))
}

///|
/// SANITY_CHECK_256
fn step_14() -> Unit raise {
  let t18 = @tactics.conv_tac(@int.int_reduce_conv)
  let t17 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_REM_EQ"))]))
  let t19 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("G_256"), thm_store.get("p_256"), thm_store.get("b_256"), thm_store.get("c_256")])), t17), t18)
  thm_store.set("SANITY_CHECK_256", @tactics.prove(@term_syntax.parse_term("op_eq_eq(pow(int_of_num(b_256), 2) * int_of_num(c_256), -int_of_num(27), mod(int_of_num(p_256)))"), t19))
}

///|
/// p256_group
fn step_15() -> Unit raise {
  thm_store.set("p256_group", @define.define_(@term_syntax.parse_term("(p256_group : Group[Option[(Int, Int)]]) == weierstrass_group((integer_mod_ring(p_256), ring_neg(integer_mod_ring(p_256), int_of_num(3)), int_of_num(b_256)))")))
}

///|
/// P256_GROUP
fn step_16() -> Unit raise {
  let t24 = @tactics.conv_tac(@int.int_reduce_conv)
  let t23 = @simp.simp_tac(@list.List([@ringtheory.thm("INTEGER_MOD_RING_CLAUSES"), @calc_num.thm("ARITH"), @sets.thm("IN_ELIM_THM")]))
  let t22 = @simp.rewrite_tac(@list.List([thm_store.get("p_256"), thm_store.get("b_256"), @weierstrass.thm("weierstrass_nonsingular")]))
  let t21 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FIELD_INTEGER_MOD_RING"), @ringtheory.thm("INTEGER_MOD_RING_CHAR"), thm_store.get("PRIME_P256")]))
  let t20 = @tactics.match_mp_tac(@weierstrass.thm("WEIERSTRASS_GROUP"))
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("p256_group")])), t20), t21), t22), t23), t24)
  thm_store.set("P256_GROUP", @tactics.prove(@term_syntax.parse_term("group_carrier(p256_group) == weierstrass_curve((integer_mod_ring(p_256), ring_neg(integer_mod_ring(p_256), int_of_num(3)), int_of_num(b_256))) && group_id(p256_group) == NONE && group_inv(p256_group) == weierstrass_neg((integer_mod_ring(p_256), ring_neg(integer_mod_ring(p_256), int_of_num(3)), int_of_num(b_256))) && group_mul(p256_group) == weierstrass_add((integer_mod_ring(p_256), ring_neg(integer_mod_ring(p_256), int_of_num(3)), int_of_num(b_256)))"), t25))
}

///|
/// EC/nistp256.ml:101
fn step_17() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([thm_store.get("p_256"), thm_store.get("b_256")]), thm_store.get("P256_GROUP"))
}

///|
/// NO_ROOTS_P256
fn step_18() -> Unit raise {
  let t26 = @excluderoots.exclude_modular_cubic_roots_tac(thm_store.get("PRIME_P256"), @list.List([thm_store.get("p_256"), thm_store.get("b_256")]))
  thm_store.set("NO_ROOTS_P256", @tactics.prove(@term_syntax.parse_term("∀ x : Int, !op_eq_eq(pow(x, 3) - int_of_num(3) * x + int_of_num(b_256), int_of_num(0), mod(int_of_num(p_256)))"), t26))
}

///|
/// GENERATOR_IN_GROUP_CARRIER_256
fn step_19() -> Unit raise {
  let t27 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t28 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("G_256")])), t27)
  thm_store.set("GENERATOR_IN_GROUP_CARRIER_256", @tactics.prove(@term_syntax.parse_term("IN(G_256, group_carrier(p256_group))"), t28))
}

///|
/// GROUP_ELEMENT_ORDER_G256
fn step_20() -> Unit raise {
  let t31 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t30 = @simp.rewrite_tac(@list.List([thm_store.get("n_256")]))
  let t29 = @simp.rewrite_tac(@list.List([thm_store.get("G_256"), @lib.el(1, @bool.conjuncts_rule(thm_store.get("P256_GROUP"))), @ind_types.thm("option_DISTINCT")]))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_UNIQUE_PRIME"), thm_store.get("GENERATOR_IN_GROUP_CARRIER_256"), thm_store.get("PRIME_N256")])), t29), t30), t31), @tactics.refl_tac)
  thm_store.set("GROUP_ELEMENT_ORDER_G256", @tactics.prove(@term_syntax.parse_term("group_element_order(p256_group, G_256) == n_256"), t32))
}

///|
/// FINITE_GROUP_CARRIER_P256
fn step_21() -> Unit raise {
  let t36 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t35 = @simp.rewrite_tac(@list.List([thm_store.get("p_256")]))
  let t34 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FINITE_INTEGER_MOD_RING"), @ringtheory.thm("FIELD_INTEGER_MOD_RING"), thm_store.get("PRIME_P256")]))
  let t33 = @tactics.match_mp_tac(@weierstrass.thm("FINITE_WEIERSTRASS_CURVE"))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("P256_GROUP")])), t33), t34), t35), t36)
  thm_store.set("FINITE_GROUP_CARRIER_P256", @tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(p256_group))"), t37))
}

///|
/// SIZE_P256_GROUP
fn step_22() -> Unit raise {
  let t97 = @drule.match_mp(@integer.thm("INT_DIVIDES_LE"))
  let t99 = @tactics.disch_then(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s95 = @tactics.mp_tac(x94)
      fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s95(x96)
      }
    })(t97(x98))
  })
  let t93 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("num_coprime")), @calc_num.thm("ARITH"), @prime.thm("COPRIME_2")]))
  let t90 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("divides((p : Int), (a : Int) * (b : Int)) → coprime((a, p)) → divides(p, b)")))
  let t92 = @tactics.disch_then(fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s88 = @tactics.mp_tac(x87)
      fn(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s88(x89)
      }
    })(t90(x91))
  })
  let t86 = @simp.rewrite_tac(@list.List([@int.thm("INT_REM_EQ"), @int.integer_rule(@term_syntax.parse_term("op_eq_eq(-(y : Int), y, mod((p : Int))) == divides(p, int_of_num(2) * y)"))]))
  let t85 = @list.List([@simp.asm_simp_tac(@list.List([@int.thm("INT_REM_LT")])), @tactics.all_tac])
  let t83 = @drule.match_mp(@int.int_arith(@term_syntax.parse_term("rem(-(y : Int), (p : Int)) == y → rem(y, p) == y → rem(-y, p) == rem(y, p)")))
  let t100 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x80 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s81 = @tactics.mp_tac(x80)
      fn(x82 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s81(x82)
      }
    })(t83(x84))
  })), @tactics.ants_tac), t85), t86), t92), t93), t99), @int.asm_int_arith_tac)
  let t79 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_REM_EQ")), thm_store.get("p_256"), @int.thm("INT_REM_ZERO")]))
  let t78 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(y : Int) - int_of_num(3) * (x : Int) + (b : Int) == y + (-int_of_num(3) * x + b)"))]))
  let t77 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Int)"), thm_store.get("NO_ROOTS_P256")))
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
  let t65 = @simp.rewrite_tac(@list.List([thm_store.get("p_256"), @pair.thm("PAIR_EQ")]))
  let t64 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t63 = @simp.rewrite_tac(@list.List([@ringtheory.thm("IN_INTEGER_MOD_RING_CARRIER"), @ringtheory.thm("INTEGER_MOD_RING_CLAUSES")]))
  let t62 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_INJ")]))
  let t60 = @term_syntax.parse_term("(y : Int)")
  let t61 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Int)"), t60]))
  let t59 = @simp.rewrite_tac(@list.List([@weierstrass.thm("weierstrass_curve"), @weierstrass.thm("weierstrass_neg"), @ind_types.thm("option_DISTINCT")]))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @sets.thm("IN"), @pair.thm("FORALL_PAIR_THM")])), t59), t61), t62), t63), t64), t65), t66)
  let t58 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t57 = @simp.rewrite_tac(@list.List([thm_store.get("n_256")]))
  let t56 = @simp.simp_tac(@list.List([@ringtheory.thm("CARD_INTEGER_MOD_RING"), thm_store.get("p_256"), @calc_num.thm("ARITH")]))
  let t54 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@arith.thm("LET_TRANS")))
  let t53 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t55 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("p_256")])), t53), t54])
  let t52 = @simp.rewrite_tac(@list.List([thm_store.get("PRIME_P256")]))
  let t51 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FINITE_INTEGER_MOD_RING"), @ringtheory.thm("FIELD_INTEGER_MOD_RING")]))
  let t45 = @drule.part_match(fn(x44 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x44))
  }, @weierstrass.thm("CARD_BOUND_WEIERSTRASS_CURVE"))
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
  let t40 = @simp.rewrite_tac(@list.List([thm_store.get("P256_GROUP")]))
  let t39 = @simp.rewrite_tac(@list.List([thm_store.get("GENERATOR_IN_GROUP_CARRIER_256"), thm_store.get("GROUP_ELEMENT_ORDER_G256"), thm_store.get("FINITE_GROUP_CARRIER_P256")]))
  let t38 = @tactics.exists_tac(@term_syntax.parse_term("G_256"))
  let t102 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@misc.thm("GROUP_ADHOC_ORDER_UNIQUE_LEMMA")), t38), t39), t40), @tactics.conj_tac), t68), t69), t101)
  thm_store.set("SIZE_P256_GROUP", @tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(p256_group), n_256)"), t102))
}

///|
/// P256_GROUP_ORDER
fn step_23() -> Unit raise {
  let t103 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(thm_store.get("SIZE_P256_GROUP"))]))
  thm_store.set("P256_GROUP_ORDER", @tactics.prove(@term_syntax.parse_term("CARD(group_carrier(p256_group)) == n_256"), t103))
}

///|
/// P256_GROUP_ELEMENT_ORDER
fn step_24() -> Unit raise {
  let t104 = @meson.meson_tac(@list.List([thm_store.get("SIZE_P256_GROUP"), @sets.thm("HAS_SIZE"), @grouptheory.thm("GROUP_ELEMENT_ORDER_PRIME"), thm_store.get("PRIME_N256")]))
  thm_store.set("P256_GROUP_ELEMENT_ORDER", @tactics.prove(@term_syntax.parse_term("∀ P : Option[(Int, Int)], IN(P, group_carrier(p256_group)) → group_element_order(p256_group, P) == (if P == group_id(p256_group) { 1 } else { n_256 })"), t104))
}

///|
/// GENERATED_P256_GROUP
fn step_25() -> Unit raise {
  let t105 = @simp.rewrite_tac(@list.List([thm_store.get("GROUP_ELEMENT_ORDER_G256"), @simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(thm_store.get("SIZE_P256_GROUP"))]))
  let t106 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.thm("SUBGROUP_GENERATED_ELEMENT_ORDER"), thm_store.get("GENERATOR_IN_GROUP_CARRIER_256"), thm_store.get("FINITE_GROUP_CARRIER_P256")])), t105)
  thm_store.set("GENERATED_P256_GROUP", @tactics.prove(@term_syntax.parse_term("subgroup_generated(p256_group, {G_256}) == p256_group"), t106))
}

///|
/// CYCLIC_P256_GROUP
fn step_26() -> Unit raise {
  let t107 = @meson.meson_tac(@list.List([@grouptheory.thm("CYCLIC_GROUP_ALT"), thm_store.get("GENERATED_P256_GROUP")]))
  thm_store.set("CYCLIC_P256_GROUP", @tactics.prove(@term_syntax.parse_term("cyclic_group(p256_group)"), t107))
}

///|
/// ABELIAN_P256_GROUP
fn step_27() -> Unit raise {
  let t108 = @meson.meson_tac(@list.List([thm_store.get("CYCLIC_P256_GROUP"), @grouptheory.thm("CYCLIC_IMP_ABELIAN_GROUP")]))
  thm_store.set("ABELIAN_P256_GROUP", @tactics.prove(@term_syntax.parse_term("abelian_group(p256_group)"), t108))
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
