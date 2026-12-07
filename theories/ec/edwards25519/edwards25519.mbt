// Translated from upstream EC/edwards25519.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("EC/edwards25519")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// EC/edwards25519.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@edwards.thm("edwards_curve"))
}

///|
/// EC/edwards25519.ml:10
fn step_2() -> Unit {
  @computegroup.add_curvezero(@edwards.thm("edwards_0"))
}

///|
/// EC/edwards25519.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveneg(@edwards.thm("edwards_neg"))
}

///|
/// EC/edwards25519.ml:12
fn step_4() -> Unit {
  @computegroup.add_curveadd(@edwards.thm("edwards_add"))
}

///|
/// p_25519
fn step_5() -> Unit raise {
  thm_store.set("p_25519", @define.define_(@term_syntax.parse_term("(p_25519 : Num) == 57896044618658097711785492504343953926634992332820282019728792003956564819949")))
}

///|
/// n_25519
fn step_6() -> Unit raise {
  thm_store.set("n_25519", @define.define_(@term_syntax.parse_term("(n_25519 : Num) == 7237005577332262213973186563042994240857116359379907606001950938285454250989")))
}

///|
/// e_25519
fn step_7() -> Unit raise {
  thm_store.set("e_25519", @define.define_(@term_syntax.parse_term("(e_25519 : Num) == 57896044618658097711785492504343953926634992332820282019728792003956564819948")))
}

///|
/// d_25519
fn step_8() -> Unit raise {
  thm_store.set("d_25519", @define.define_(@term_syntax.parse_term("(d_25519 : Num) == 37095705934669439343138083508754565189542113879843219016388785533085940283555")))
}

///|
/// E_25519
fn step_9() -> Unit raise {
  thm_store.set("E_25519", @define.define_(@term_syntax.parse_term("(E_25519 : (Int, Int)) == (int_of_num(15112221349535400772501151409588531511454012693041857206046113283949847762202), int_of_num(46316835694926478169428394003475163141307993866256225615783033603165251855960))")))
}

///|
/// EE_25519
fn step_10() -> Unit raise {
  thm_store.set("EE_25519", @define.define_(@term_syntax.parse_term("(EE_25519 : (Int, Int)) == (int_of_num(31673755162551823185009131889882229316567966938545344397180697279978689160235), int_of_num(44332021396607921014542692927380285321101622747762054416338596910403709737434))")))
}

///|
/// edwards25519
fn step_11() -> Unit raise {
  thm_store.set("edwards25519", @define.define_(@term_syntax.parse_term("(edwards25519 : (Ring[Int], Int, Int)) == (integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519))")))
}

///|
/// P_25519
fn step_12() -> Unit raise {
  let t1 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("p_25519")])), @int.arith_tac)
  thm_store.set("P_25519", @tactics.prove(@term_syntax.parse_term("p_25519 == EXP(2, 255) - 19"), t1))
}

///|
/// N_25519
fn step_13() -> Unit raise {
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("n_25519")])), @int.arith_tac)
  thm_store.set("N_25519", @tactics.prove(@term_syntax.parse_term("n_25519 == EXP(2, 252) + 27742317777372353535851937790883648493"), t2))
}

///|
/// PRIME_P25519
fn step_14() -> Unit raise {
  let t6 = (fn(x3 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4 = @tactics.conv_tac(x3)
    fn(x5 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4(x5)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "29", "31", "37", "41", "43", "47", "53", "59", "83", "97", "103", "107", "127", "131", "173", "223", "239", "353", "419", "479", "487", "991", "1723", "2437", "3727", "4153", "9463", "32573", "37853", "57467", "65147", "75707", "132049", "430751", "569003", "1923133", "8574133", "2773320623", "72106336199", "1919519569386763", "31757755568855353", "75445702479781427272750846543864801", "74058212732561358302231226437062788676166966415465897661863160754340907", "57896044618658097711785492504343953926634992332820282019728792003956564819949"])))
  let t7 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("p_25519")])), t6)
  thm_store.set("PRIME_P25519", @tactics.prove(@term_syntax.parse_term("prime(p_25519)"), t7))
}

///|
/// PRIME_N25519
fn step_15() -> Unit raise {
  let t11 = (fn(x8 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s9 = @tactics.conv_tac(x8)
    fn(x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s9(x10)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "41", "43", "47", "67", "73", "79", "113", "269", "307", "1361", "1723", "2551", "2851", "2939", "3797", "5879", "17231", "22111", "30703", "34123", "41081", "82163", "132667", "137849", "409477", "531581", "1224481", "14741173", "58964693", "292386187", "213441916511", "1257559732178653", "4434155615661930479", "3044861653679985063343", "172054593956031949258510691", "198211423230930754013084525763697", "19757330305831588566944191468367130476339", "276602624281642239937218680557139826668747", "7237005577332262213973186563042994240857116359379907606001950938285454250989"])))
  let t12 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("n_25519")])), t11)
  thm_store.set("PRIME_N25519", @tactics.prove(@term_syntax.parse_term("prime(n_25519)"), t12))
}

///|
/// edwards25519_group
fn step_16() -> Unit raise {
  thm_store.set("edwards25519_group", @define.define_(@term_syntax.parse_term("(edwards25519_group : Group[(Int, Int)]) == edwards_group((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519)))")))
}

///|
/// EDWARDS_NONSINGULAR_25519
fn step_17() -> Unit raise {
  let t19 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t18 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.exp_mod_conv))
  let t17 = @simp.rewrite_tac(@list.List([@int.thm("CONG")]))
  let t16 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@equal.orelsec(@calc_num.num_sub_conv, @calc_num.num_div_conv), @prime.divides_conv)))
  let t15 = @simp.simp_tac(@list.List([@primitive.thm("EULER_CRITERION"), @simp.rewrite_rule(@list.List([thm_store.get("p_25519")]))(thm_store.get("PRIME_P25519"))]))
  let t14 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t13 = @simp.simp_tac(@list.List([@ringtheory.thm("INTEGER_MOD_RING"), @int.thm("INT_OF_NUM_EQ"), thm_store.get("e_25519"), thm_store.get("d_25519"), thm_store.get("p_25519")]))
  let t20 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@edwards.thm("edwards_nonsingular"), @misc.thm("INTEGER_MOD_RING_ROOT_EXISTS")])), t13), t14), t15), t16), t17), t18), t19)
  thm_store.set("EDWARDS_NONSINGULAR_25519", @tactics.prove(@term_syntax.parse_term("edwards_nonsingular((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519)))"), t20))
}

///|
/// EDWARDS25519_GROUP
fn step_18() -> Unit raise {
  let t26 = @tactics.conv_tac(@int.int_reduce_conv)
  let t25 = @simp.rewrite_tac(@list.List([@ringtheory.thm("IN_INTEGER_MOD_RING_CARRIER")]))
  let t24 = @simp.rewrite_tac(@list.List([thm_store.get("e_25519"), thm_store.get("d_25519"), thm_store.get("p_25519")]))
  let t23 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FIELD_INTEGER_MOD_RING"), thm_store.get("PRIME_P25519")]))
  let t22 = @simp.rewrite_tac(@list.List([thm_store.get("EDWARDS_NONSINGULAR_25519")]))
  let t21 = @tactics.match_mp_tac(@edwards.thm("EDWARDS_GROUP"))
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("edwards25519_group")])), t21), t22), t23), t24), t25), t26)
  thm_store.set("EDWARDS25519_GROUP", @tactics.prove(@term_syntax.parse_term("group_carrier(edwards25519_group) == edwards_curve((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519))) && group_id(edwards25519_group) == edwards_0((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519))) && group_inv(edwards25519_group) == edwards_neg((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519))) && group_mul(edwards25519_group) == edwards_add((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519)))"), t27))
}

///|
/// EC/edwards25519.ml:107
fn step_19() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([thm_store.get("e_25519"), thm_store.get("d_25519"), thm_store.get("p_25519")]), thm_store.get("EDWARDS25519_GROUP"))
}

///|
/// FINITE_GROUP_CARRIER_EDWARDS25519
fn step_20() -> Unit raise {
  let t31 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t30 = @simp.rewrite_tac(@list.List([thm_store.get("p_25519")]))
  let t29 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FINITE_INTEGER_MOD_RING"), @ringtheory.thm("FIELD_INTEGER_MOD_RING"), thm_store.get("PRIME_P25519")]))
  let t28 = @tactics.match_mp_tac(@edwards.thm("FINITE_EDWARDS_CURVE"))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("EDWARDS25519_GROUP")])), t28), t29), t30), t31)
  thm_store.set("FINITE_GROUP_CARRIER_EDWARDS25519", @tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(edwards25519_group))"), t32))
}

///|
/// GENERATOR_IN_GROUP_CARRIER_EDWARDS25519
fn step_21() -> Unit raise {
  let t33 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t34 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("E_25519")])), t33)
  thm_store.set("GENERATOR_IN_GROUP_CARRIER_EDWARDS25519", @tactics.prove(@term_syntax.parse_term("IN(E_25519, group_carrier(edwards25519_group))"), t34))
}

///|
/// GROUP_ELEMENT_ORDER_EDWARDS25519_E25519
fn step_22() -> Unit raise {
  let t39 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t38 = @tactics.conv_tac(@int.int_reduce_conv)
  let t37 = @simp.rewrite_tac(@list.List([thm_store.get("n_25519"), thm_store.get("p_25519")]))
  let t36 = @simp.rewrite_tac(@list.List([@edwards.thm("edwards_0"), @pair.thm("PAIR_EQ"), @ringtheory.thm("INTEGER_MOD_RING")]))
  let t35 = @simp.rewrite_tac(@list.List([thm_store.get("E_25519"), @lib.el(1, @bool.conjuncts_rule(thm_store.get("EDWARDS25519_GROUP")))]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_UNIQUE_PRIME"), thm_store.get("GENERATOR_IN_GROUP_CARRIER_EDWARDS25519"), thm_store.get("PRIME_N25519")])), t35), t36), t37), t38), t39), @tactics.refl_tac)
  thm_store.set("GROUP_ELEMENT_ORDER_EDWARDS25519_E25519", @tactics.prove(@term_syntax.parse_term("group_element_order(edwards25519_group, E_25519) == n_25519"), t40))
}

///|
/// FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS25519
fn step_23() -> Unit raise {
  let t41 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t42 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("EE_25519")])), t41)
  thm_store.set("FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS25519", @tactics.prove(@term_syntax.parse_term("IN(EE_25519, group_carrier(edwards25519_group))"), t42))
}

///|
/// GROUP_ELEMENT_ORDER_EDWARDS25519_EE25519
fn step_24() -> Unit raise {
  let t81 = @tactics.conv_tac(@prime.coprime_conv)
  let t82 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("n_25519")])), t81)
  let t80 = @tactics.conv_tac(@equal.binop_conv(@computegroup.ecgroup_mul_conv))
  let t79 = @simp.rewrite_tac(@list.List([thm_store.get("E_25519")]))
  let t83 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t79), t80), @tactics.refl_tac), t82])
  let t78 = @simp.rewrite_tac(@list.List([thm_store.get("GENERATOR_IN_GROUP_CARRIER_EDWARDS25519")]))
  let t77 = @tactics.disch_then(@tactics.match_mp_tac)
  let t76 = @simp.asm_rewrite_tac(@list.List([thm_store.get("GROUP_ELEMENT_ORDER_EDWARDS25519_E25519")]))
  let t70 = @drule.part_match(fn(x69 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x69))
  }, @grouptheory.thm("GROUP_ELEMENT_ORDER_MUL_EQ"))
  let t64 = @tactics.conv_tac(@equal.rand_conv(@computegroup.ecgroup_mul_conv))
  let t63 = @simp.rewrite_tac(@list.List([thm_store.get("E_25519"), thm_store.get("EE_25519")]))
  let t65 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t63), t64), @tactics.refl_tac), @tactics.all_tac])
  let t62 = @tactics.subgoal_then(@term_syntax.parse_term("EE_25519 == group_mul(edwards25519_group, (h : (Int, Int)), E_25519)"), fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s60 = @tactics.subst1_tac(x59)
    fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s60(x61)
    }
  })
  let t57 = @tactics.conv_tac(@int.int_reduce_conv)
  let t56 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), thm_store.get("p_25519")]))
  let t55 = @tactics.conv_tac(@equal.rand_conv(@equal.land_conv(@computegroup.ecgroup_pow_conv)))
  let t54 = @tactics.repeat_tac(@tactics.conj_tac)
  let t53 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t52 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t51 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ_ALT")]))
  let t49 = @tactics.conv_tac(@int.int_reduce_conv)
  let t48 = @simp.rewrite_tac(@list.List([thm_store.get("p_25519")]))
  let t50 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv)), t48), t49), @tactics.all_tac])
  let t47 = @simp.rewrite_tac(@list.List([thm_store.get("EDWARDS25519_GROUP"), @edwards.thm("edwards_0"), @ringtheory.thm("INTEGER_MOD_RING")]))
  let t45 = @simp.simp_tac(@list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_UNIQUE_ALT"), @calc_num.thm("ARITH")]))
  let t46 = @list.List([@tactics.conv_tac(@computegroup.ecgroup_carrier_conv), t45])
  let t44 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t58 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t44), @tactics.conj_tac), t46), @tactics.disch_tac), t47), @tactics.conj_tac), t50), t51), t52), t53), t54), t55), t56), t57), @tactics.all_tac])
  let t43 = @tactics.subgoal_then(@term_syntax.parse_term("IN((h : (Int, Int)), group_carrier(edwards25519_group)) && group_element_order(edwards25519_group, h) == 8"), @tactics.strip_assume_tac)
  let t84 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(h : (Int, Int)) == (int_of_num(14399317868200118260347934320527232580618823971194345261214217575416788799818), int_of_num(2707385501144840649318225287225658788936804267575313519463743609750303402022))")), t43), t58), t62), t65), fn(x75 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x74 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x72 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x71 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s67 = @tactics.mp_tac(x66)
            fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s67(x68)
            }
          })(t70(x71))
        })(@equal.lhand(x72))
      })((fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x73.1
      })(x74))
    })(x75)(x75)
  }), t76), t77), t78), @tactics.conj_tac), t83)
  thm_store.set("GROUP_ELEMENT_ORDER_EDWARDS25519_EE25519", @tactics.prove(@term_syntax.parse_term("group_element_order(edwards25519_group, EE_25519) == 8 * n_25519"), t84))
}

///|
/// SIZE_EDWARDS25519_GROUP
fn step_25() -> Unit raise {
  let t111 = @simp.simp_tac(@list.List([@ringtheory.thm("FINITE_INTEGER_MOD_RING"), @ringtheory.thm("CARD_INTEGER_MOD_RING"), @ringtheory.thm("IN_INTEGER_MOD_RING_CARRIER"), thm_store.get("n_25519"), thm_store.get("p_25519"), thm_store.get("d_25519"), @ringtheory.thm("INTEGER_MOD_RING"), thm_store.get("e_25519"), @int.thm("INT_OF_NUM_CLAUSES"), @calc_num.thm("ARITH_EQ")]))
  let t110 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FIELD_INTEGER_MOD_RING"), thm_store.get("PRIME_P25519")]))
  let t109 = @simp.rewrite_tac(@list.List([thm_store.get("EDWARDS_NONSINGULAR_25519")]))
  let t103 = @drule.part_match(fn(x102 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x102))
  }, @edwards.thm("CARD_BOUND_EDWARDS_CURVE"))
  let t98 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("n_25519")), thm_store.get("EDWARDS25519_GROUP")]))
  let t97 = @simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_RCANCEL"), thm_store.get("n_25519"), @calc_num.thm("ARITH_EQ")]))
  let t96 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) < 16 * (n : Num) && 2 * n <= (d : Num) * n → s == 8 * n * d → (x : Num) == 8 * n")))
  let t95 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_EQ_0"), thm_store.get("FINITE_GROUP_CARRIER_EDWARDS25519"), @arith.thm("MULT_CLAUSES"), @grouptheory.thm("GROUP_CARRIER_NONEMPTY")]))
  let t93 = @int.arith_rule(@term_syntax.parse_term("(d : Num) == 0 || d == 1 || 2 <= d"))
  let t94 = @tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s91 = @tactics.assume_tac(x90)
    fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s91(x92)
    }
  })(t93)
  let t89 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t88 = @simp.rewrite_tac(@list.List([@int.thm("divides"), @theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("GROUP_ELEMENT_ORDER_EDWARDS25519_EE25519")]))
  let t87 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_GROUP_CARRIER_EDWARDS25519"), thm_store.get("FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS25519")]))
  let t85 = @term_syntax.parse_term("EE_25519")
  let t86 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("edwards25519_group"), t85]), @grouptheory.thm("GROUP_ELEMENT_ORDER_DIVIDES_GROUP_ORDER")))
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE"), thm_store.get("FINITE_GROUP_CARRIER_EDWARDS25519")])), t86), t87), t88), t89), t94), t95), t96), t97), t98), fn(x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x105 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x104 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s100 = @tactics.mp_tac(x99)
            fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s100(x101)
            }
          })(t103(x104))
        })(@equal.lhand(x105))
      })((fn(x106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x106.1
      })(x107))
    })(x108)(x108)
  }), t109), t110), t111), @int.arith_tac)
  thm_store.set("SIZE_EDWARDS25519_GROUP", @tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(edwards25519_group), 8 * n_25519)"), t112))
}

///|
/// GENERATED_EDWARDS25519_GROUP
fn step_26() -> Unit raise {
  let t113 = @simp.rewrite_tac(@list.List([thm_store.get("GROUP_ELEMENT_ORDER_EDWARDS25519_EE25519"), @simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(thm_store.get("SIZE_EDWARDS25519_GROUP"))]))
  let t114 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.thm("SUBGROUP_GENERATED_ELEMENT_ORDER"), thm_store.get("FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS25519"), thm_store.get("FINITE_GROUP_CARRIER_EDWARDS25519")])), t113)
  thm_store.set("GENERATED_EDWARDS25519_GROUP", @tactics.prove(@term_syntax.parse_term("subgroup_generated(edwards25519_group, {EE_25519}) == edwards25519_group"), t114))
}

///|
/// CYCLIC_EDWARDS25519_GROUP
fn step_27() -> Unit raise {
  let t115 = @meson.meson_tac(@list.List([@grouptheory.thm("CYCLIC_GROUP_ALT"), thm_store.get("GENERATED_EDWARDS25519_GROUP")]))
  thm_store.set("CYCLIC_EDWARDS25519_GROUP", @tactics.prove(@term_syntax.parse_term("cyclic_group(edwards25519_group)"), t115))
}

///|
/// ABELIAN_EDWARDS25519_GROUP
fn step_28() -> Unit raise {
  let t116 = @meson.meson_tac(@list.List([thm_store.get("CYCLIC_EDWARDS25519_GROUP"), @grouptheory.thm("CYCLIC_IMP_ABELIAN_GROUP")]))
  thm_store.set("ABELIAN_EDWARDS25519_GROUP", @tactics.prove(@term_syntax.parse_term("abelian_group(edwards25519_group)"), t116))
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
  step_28()
}
