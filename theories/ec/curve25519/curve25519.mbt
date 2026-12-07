// Translated from upstream EC/curve25519.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("EC/curve25519")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// EC/curve25519.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@montgomery.thm("montgomery_curve"))
}

///|
/// EC/curve25519.ml:10
fn step_2() -> Unit {
  @computegroup.add_curveneg(@montgomery.thm("montgomery_neg"))
}

///|
/// EC/curve25519.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveadd(@montgomery.thm("montgomery_add"))
}

///|
/// p_25519
fn step_4() -> Unit raise {
  thm_store.set("p_25519", @define.define_(@term_syntax.parse_term("(p_25519 : Num) == 57896044618658097711785492504343953926634992332820282019728792003956564819949")))
}

///|
/// n_25519
fn step_5() -> Unit raise {
  thm_store.set("n_25519", @define.define_(@term_syntax.parse_term("(n_25519 : Num) == 7237005577332262213973186563042994240857116359379907606001950938285454250989")))
}

///|
/// A_25519
fn step_6() -> Unit raise {
  thm_store.set("A_25519", @define.define_(@term_syntax.parse_term("(A_25519 : Num) == 486662")))
}

///|
/// B_25519
fn step_7() -> Unit raise {
  thm_store.set("B_25519", @define.define_(@term_syntax.parse_term("(B_25519 : Num) == 1")))
}

///|
/// C_25519
fn step_8() -> Unit raise {
  thm_store.set("C_25519", @define.define_(@term_syntax.parse_term("(C_25519 : Option[(Int, Int)]) == SOME((int_of_num(9), int_of_num(14781619447589544791020593568409986887264606134616475288964881837755586237401)))")))
}

///|
/// CC_25519
fn step_9() -> Unit raise {
  thm_store.set("CC_25519", @define.define_(@term_syntax.parse_term("(CC_25519 : Option[(Int, Int)]) == SOME((int_of_num(6911272784993971428141625084124731891523734454433518466500745240824540625972), int_of_num(35197529511187359173101698576797651179158701633820552795916138355302448607023)))")))
}

///|
/// curve25519
fn step_10() -> Unit raise {
  thm_store.set("curve25519", @define.define_(@term_syntax.parse_term("(curve25519 : (Ring[Int], Int, Int)) == (integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1))")))
}

///|
/// P_25519
fn step_11() -> Unit raise {
  let t1 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("p_25519")])), @int.arith_tac)
  thm_store.set("P_25519", @tactics.prove(@term_syntax.parse_term("p_25519 == EXP(2, 255) - 19"), t1))
}

///|
/// N_25519
fn step_12() -> Unit raise {
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("n_25519")])), @int.arith_tac)
  thm_store.set("N_25519", @tactics.prove(@term_syntax.parse_term("n_25519 == EXP(2, 252) + 27742317777372353535851937790883648493"), t2))
}

///|
/// PRIME_P25519
fn step_13() -> Unit raise {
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
fn step_14() -> Unit raise {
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
/// MONTGOMERY_STRONGLY_NONSINGULAR_CURVE25519
fn step_15() -> Unit raise {
  let t22 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t21 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.exp_mod_conv))
  let t20 = @simp.rewrite_tac(@list.List([@int.thm("CONG")]))
  let t19 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@equal.orelsec(@calc_num.num_sub_conv, @calc_num.num_div_conv), @prime.divides_conv)))
  let t18 = @simp.simp_tac(@list.List([@primitive.thm("EULER_CRITERION"), @simp.rewrite_rule(@list.List([thm_store.get("p_25519")]))(thm_store.get("PRIME_P25519"))]))
  let t17 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t16 = @simp.rewrite_tac(@list.List([@int.thm("INT_OF_NUM_CLAUSES")]))
  let t15 = @simp.rewrite_tac(@list.List([@misc.thm("INTEGER_MOD_RING_ROOT_EXISTS")]))
  let t14 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t13 = @simp.rewrite_tac(@list.List([thm_store.get("A_25519"), thm_store.get("p_25519")]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_strongly_nonsingular"), thm_store.get("curve25519")])), t13), t14), t15), t16), t17), t18), t19), t20), t21), t22)
  thm_store.set("MONTGOMERY_STRONGLY_NONSINGULAR_CURVE25519", @tactics.prove(@term_syntax.parse_term("montgomery_strongly_nonsingular(curve25519)"), t23))
}

///|
/// MONTGOMERY_NONSINGULAR_CURVE25519
fn step_16() -> Unit raise {
  let t25 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@ringtheory.integer_mod_ring_red_conv, @int.int_red_conv)))
  let t24 = @simp.rewrite_tac(@list.List([thm_store.get("A_25519"), thm_store.get("p_25519"), @ringtheory.thm("IN_INTEGER_MOD_RING_CARRIER")]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_nonsingular"), thm_store.get("curve25519"), thm_store.get("p_25519")])), t24), t25)
  thm_store.set("MONTGOMERY_NONSINGULAR_CURVE25519", @tactics.prove(@term_syntax.parse_term("montgomery_nonsingular(curve25519)"), t26))
}

///|
/// curve25519_group
fn step_17() -> Unit raise {
  thm_store.set("curve25519_group", @define.define_(@term_syntax.parse_term("(curve25519_group : Group[Option[(Int, Int)]]) == montgomery_group((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1)))")))
}

///|
/// CURVE25519_GROUP
fn step_18() -> Unit raise {
  let t31 = @tactics.conv_tac(@int.int_reduce_conv)
  let t30 = @simp.simp_tac(@list.List([@ringtheory.thm("INTEGER_MOD_RING_CLAUSES"), @calc_num.thm("ARITH"), @sets.thm("IN_ELIM_THM")]))
  let t29 = @simp.rewrite_tac(@list.List([thm_store.get("A_25519"), thm_store.get("B_25519"), thm_store.get("p_25519"), @montgomery.thm("montgomery_nonsingular")]))
  let t28 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FIELD_INTEGER_MOD_RING"), @ringtheory.thm("INTEGER_MOD_RING_CHAR"), thm_store.get("PRIME_P25519")]))
  let t27 = @tactics.match_mp_tac(@montgomery.thm("MONTGOMERY_GROUP"))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("curve25519_group")])), t27), t28), t29), t30), t31)
  thm_store.set("CURVE25519_GROUP", @tactics.prove(@term_syntax.parse_term("group_carrier(curve25519_group) == montgomery_curve((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1))) && group_id(curve25519_group) == NONE && group_inv(curve25519_group) == montgomery_neg((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1))) && group_mul(curve25519_group) == montgomery_add((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1)))"), t32))
}

///|
/// EC/curve25519.ml:116
fn step_19() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([thm_store.get("A_25519"), thm_store.get("B_25519"), thm_store.get("p_25519")]), thm_store.get("CURVE25519_GROUP"))
}

///|
/// FINITE_GROUP_CARRIER_CURVE25519
fn step_20() -> Unit raise {
  let t36 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t35 = @simp.rewrite_tac(@list.List([thm_store.get("p_25519")]))
  let t34 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FINITE_INTEGER_MOD_RING"), @ringtheory.thm("FIELD_INTEGER_MOD_RING"), thm_store.get("PRIME_P25519")]))
  let t33 = @tactics.match_mp_tac(@montgomery.thm("FINITE_MONTGOMERY_CURVE"))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CURVE25519_GROUP")])), t33), t34), t35), t36)
  thm_store.set("FINITE_GROUP_CARRIER_CURVE25519", @tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(curve25519_group))"), t37))
}

///|
/// GENERATOR_IN_GROUP_CARRIER_CURVE25519
fn step_21() -> Unit raise {
  let t38 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t39 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("C_25519")])), t38)
  thm_store.set("GENERATOR_IN_GROUP_CARRIER_CURVE25519", @tactics.prove(@term_syntax.parse_term("IN(C_25519, group_carrier(curve25519_group))"), t39))
}

///|
/// GROUP_ELEMENT_ORDER_CURVE25519_C25519
fn step_22() -> Unit raise {
  let t42 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t41 = @simp.rewrite_tac(@list.List([thm_store.get("n_25519")]))
  let t40 = @simp.rewrite_tac(@list.List([thm_store.get("C_25519"), @lib.el(1, @bool.conjuncts_rule(thm_store.get("CURVE25519_GROUP"))), @ind_types.thm("option_DISTINCT")]))
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_UNIQUE_PRIME"), thm_store.get("GENERATOR_IN_GROUP_CARRIER_CURVE25519"), thm_store.get("PRIME_N25519")])), t40), t41), t42), @tactics.refl_tac)
  thm_store.set("GROUP_ELEMENT_ORDER_CURVE25519_C25519", @tactics.prove(@term_syntax.parse_term("group_element_order(curve25519_group, C_25519) == n_25519"), t43))
}

///|
/// FULLGENERATOR_IN_GROUP_CARRIER_CURVE25519
fn step_23() -> Unit raise {
  let t44 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t45 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CC_25519")])), t44)
  thm_store.set("FULLGENERATOR_IN_GROUP_CARRIER_CURVE25519", @tactics.prove(@term_syntax.parse_term("IN(CC_25519, group_carrier(curve25519_group))"), t45))
}

///|
/// GROUP_ELEMENT_ORDER_CURVE25519_CC25519
fn step_24() -> Unit raise {
  let t81 = @tactics.conv_tac(@prime.coprime_conv)
  let t82 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("n_25519")])), t81)
  let t80 = @tactics.conv_tac(@equal.binop_conv(@computegroup.ecgroup_mul_conv))
  let t79 = @simp.rewrite_tac(@list.List([thm_store.get("C_25519")]))
  let t83 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t79), t80), @tactics.refl_tac), t82])
  let t78 = @simp.rewrite_tac(@list.List([thm_store.get("GENERATOR_IN_GROUP_CARRIER_CURVE25519")]))
  let t77 = @tactics.disch_then(@tactics.match_mp_tac)
  let t76 = @simp.asm_rewrite_tac(@list.List([thm_store.get("GROUP_ELEMENT_ORDER_CURVE25519_C25519")]))
  let t70 = @drule.part_match(fn(x69 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x69))
  }, @grouptheory.thm("GROUP_ELEMENT_ORDER_MUL_EQ"))
  let t64 = @tactics.conv_tac(@equal.rand_conv(@computegroup.ecgroup_mul_conv))
  let t63 = @simp.rewrite_tac(@list.List([thm_store.get("C_25519"), thm_store.get("CC_25519")]))
  let t65 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t63), t64), @tactics.refl_tac), @tactics.all_tac])
  let t62 = @tactics.subgoal_then(@term_syntax.parse_term("CC_25519 == group_mul(curve25519_group, (h : Option[(Int, Int)]), C_25519)"), fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s60 = @tactics.subst1_tac(x59)
    fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s60(x61)
    }
  })
  let t57 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT")]))
  let t56 = @tactics.conv_tac(@equal.rand_conv(@equal.land_conv(@computegroup.ecgroup_pow_conv)))
  let t55 = @tactics.repeat_tac(@tactics.conj_tac)
  let t54 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t53 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t52 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ_ALT")]))
  let t51 = @list.List([@tactics.then_tac(@tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv)), @tactics.refl_tac), @tactics.all_tac])
  let t50 = @simp.rewrite_tac(@list.List([thm_store.get("CURVE25519_GROUP")]))
  let t48 = @simp.simp_tac(@list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_UNIQUE_ALT"), @calc_num.thm("ARITH")]))
  let t49 = @list.List([@tactics.conv_tac(@computegroup.ecgroup_carrier_conv), t48])
  let t47 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t58 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t47), @tactics.conj_tac), t49), @tactics.disch_tac), t50), @tactics.conj_tac), t51), t52), t53), t54), t55), t56), t57), @tactics.all_tac])
  let t46 = @tactics.subgoal_then(@term_syntax.parse_term("IN((h : Option[(Int, Int)]), group_carrier(curve25519_group)) && group_element_order(curve25519_group, h) == 8"), @tactics.strip_assume_tac)
  let t84 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(h : Option[(Int, Int)]) == SOME((int_of_num(39382357235489614581723060781553021112529911719440698176882885853963445705823), int_of_num(10506421237558716435988711236408671798265365380393424752549290025458740468278)))")), t46), t58), t62), t65), fn(x75 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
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
  thm_store.set("GROUP_ELEMENT_ORDER_CURVE25519_CC25519", @tactics.prove(@term_syntax.parse_term("group_element_order(curve25519_group, CC_25519) == 8 * n_25519"), t84))
}

///|
/// SIZE_CURVE25519_GROUP
fn step_25() -> Unit raise {
  let t110 = @simp.simp_tac(@list.List([@ringtheory.thm("FINITE_INTEGER_MOD_RING"), @ringtheory.thm("CARD_INTEGER_MOD_RING"), @ringtheory.thm("IN_INTEGER_MOD_RING_CARRIER"), thm_store.get("n_25519"), thm_store.get("p_25519"), @ringtheory.thm("INTEGER_MOD_RING"), thm_store.get("A_25519"), @int.thm("INT_OF_NUM_CLAUSES"), @calc_num.thm("ARITH_EQ")]))
  let t109 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FIELD_INTEGER_MOD_RING"), thm_store.get("PRIME_P25519")]))
  let t103 = @drule.part_match(fn(x102 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x102))
  }, @montgomery.thm("CARD_BOUND_MONTGOMERY_CURVE"))
  let t98 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("n_25519")), thm_store.get("CURVE25519_GROUP")]))
  let t97 = @simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_RCANCEL"), thm_store.get("n_25519"), @calc_num.thm("ARITH_EQ")]))
  let t96 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) < 16 * (n : Num) && 2 * n <= (d : Num) * n → s == 8 * n * d → (x : Num) == 8 * n")))
  let t95 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_EQ_0"), thm_store.get("FINITE_GROUP_CARRIER_CURVE25519"), @arith.thm("MULT_CLAUSES"), @grouptheory.thm("GROUP_CARRIER_NONEMPTY")]))
  let t93 = @int.arith_rule(@term_syntax.parse_term("(d : Num) == 0 || d == 1 || 2 <= d"))
  let t94 = @tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s91 = @tactics.assume_tac(x90)
    fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s91(x92)
    }
  })(t93)
  let t89 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t88 = @simp.rewrite_tac(@list.List([@int.thm("divides"), @theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("GROUP_ELEMENT_ORDER_CURVE25519_CC25519")]))
  let t87 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_GROUP_CARRIER_CURVE25519"), thm_store.get("FULLGENERATOR_IN_GROUP_CARRIER_CURVE25519")]))
  let t85 = @term_syntax.parse_term("CC_25519")
  let t86 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("curve25519_group"), t85]), @grouptheory.thm("GROUP_ELEMENT_ORDER_DIVIDES_GROUP_ORDER")))
  let t111 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE"), thm_store.get("FINITE_GROUP_CARRIER_CURVE25519")])), t86), t87), t88), t89), t94), t95), t96), t97), t98), fn(x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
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
  }), t109), t110), @int.arith_tac)
  thm_store.set("SIZE_CURVE25519_GROUP", @tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(curve25519_group), 8 * n_25519)"), t111))
}

///|
/// GENERATED_CURVE25519_GROUP
fn step_26() -> Unit raise {
  let t112 = @simp.rewrite_tac(@list.List([thm_store.get("GROUP_ELEMENT_ORDER_CURVE25519_CC25519"), @simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(thm_store.get("SIZE_CURVE25519_GROUP"))]))
  let t113 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.thm("SUBGROUP_GENERATED_ELEMENT_ORDER"), thm_store.get("FULLGENERATOR_IN_GROUP_CARRIER_CURVE25519"), thm_store.get("FINITE_GROUP_CARRIER_CURVE25519")])), t112)
  thm_store.set("GENERATED_CURVE25519_GROUP", @tactics.prove(@term_syntax.parse_term("subgroup_generated(curve25519_group, {CC_25519}) == curve25519_group"), t113))
}

///|
/// CYCLIC_CURVE25519_GROUP
fn step_27() -> Unit raise {
  let t114 = @meson.meson_tac(@list.List([@grouptheory.thm("CYCLIC_GROUP_ALT"), thm_store.get("GENERATED_CURVE25519_GROUP")]))
  thm_store.set("CYCLIC_CURVE25519_GROUP", @tactics.prove(@term_syntax.parse_term("cyclic_group(curve25519_group)"), t114))
}

///|
/// ABELIAN_CURVE25519_GROUP
fn step_28() -> Unit raise {
  let t115 = @meson.meson_tac(@list.List([thm_store.get("CYCLIC_CURVE25519_GROUP"), @grouptheory.thm("CYCLIC_IMP_ABELIAN_GROUP")]))
  thm_store.set("ABELIAN_CURVE25519_GROUP", @tactics.prove(@term_syntax.parse_term("abelian_group(curve25519_group)"), t115))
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
