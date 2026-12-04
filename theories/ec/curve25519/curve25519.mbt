// Translated from upstream EC/curve25519.ml; edit this file directly.

///|
/// EC/curve25519.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@montgomery.montgomery_curve())
}

///|
/// EC/curve25519.ml:10
fn step_2() -> Unit {
  @computegroup.add_curveneg(@montgomery.montgomery_neg())
}

///|
/// EC/curve25519.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveadd(@montgomery.montgomery_add())
}

///|
/// p_25519
fn step_4() -> Unit raise {
  p_25519_c.set(@define.define_(@term_syntax.parse_term("(p_25519 : Num) == 57896044618658097711785492504343953926634992332820282019728792003956564819949")))
}

///|
let p_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("p_25519")

///|
/// `p_25519`
pub fn p_25519() -> @kernel.Thm {
  p_25519_c.get()
}

///|
/// n_25519
fn step_5() -> Unit raise {
  n_25519_c.set(@define.define_(@term_syntax.parse_term("(n_25519 : Num) == 7237005577332262213973186563042994240857116359379907606001950938285454250989")))
}

///|
let n_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("n_25519")

///|
/// `n_25519`
pub fn n_25519() -> @kernel.Thm {
  n_25519_c.get()
}

///|
/// A_25519
fn step_6() -> Unit raise {
  a_25519_c.set(@define.define_(@term_syntax.parse_term("(A_25519 : Num) == 486662")))
}

///|
let a_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("A_25519")

///|
/// `A_25519`
pub fn a_25519() -> @kernel.Thm {
  a_25519_c.get()
}

///|
/// B_25519
fn step_7() -> Unit raise {
  b_25519_c.set(@define.define_(@term_syntax.parse_term("(B_25519 : Num) == 1")))
}

///|
let b_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("B_25519")

///|
/// `B_25519`
pub fn b_25519() -> @kernel.Thm {
  b_25519_c.get()
}

///|
/// C_25519
fn step_8() -> Unit raise {
  c_25519_c.set(@define.define_(@term_syntax.parse_term("(C_25519 : Option[(Int, Int)]) == SOME((int_of_num(9), int_of_num(14781619447589544791020593568409986887264606134616475288964881837755586237401)))")))
}

///|
let c_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("C_25519")

///|
/// `C_25519`
pub fn c_25519() -> @kernel.Thm {
  c_25519_c.get()
}

///|
/// CC_25519
fn step_9() -> Unit raise {
  cc_25519_c.set(@define.define_(@term_syntax.parse_term("(CC_25519 : Option[(Int, Int)]) == SOME((int_of_num(6911272784993971428141625084124731891523734454433518466500745240824540625972), int_of_num(35197529511187359173101698576797651179158701633820552795916138355302448607023)))")))
}

///|
let cc_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CC_25519")

///|
/// `CC_25519`
pub fn cc_25519() -> @kernel.Thm {
  cc_25519_c.get()
}

///|
/// curve25519
fn step_10() -> Unit raise {
  curve25519_c.set(@define.define_(@term_syntax.parse_term("(curve25519 : (Ring[Int], Int, Int)) == (integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1))")))
}

///|
let curve25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("curve25519")

///|
/// `curve25519`
pub fn curve25519() -> @kernel.Thm {
  curve25519_c.get()
}

///|
/// P_25519
fn step_11() -> Unit raise {
  let t1 = @tactics.then_tac(@simp.rewrite_tac(@list.List([p_25519()])), @int.arith_tac)
  p_25519_v1_c.set(@tactics.prove(@term_syntax.parse_term("p_25519 == EXP(2, 255) - 19"), t1))
}

///|
let p_25519_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P_25519")

///|
/// `P_25519`
pub fn p_25519_v1() -> @kernel.Thm {
  p_25519_v1_c.get()
}

///|
/// N_25519
fn step_12() -> Unit raise {
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([n_25519()])), @int.arith_tac)
  n_25519_v1_c.set(@tactics.prove(@term_syntax.parse_term("n_25519 == EXP(2, 252) + 27742317777372353535851937790883648493"), t2))
}

///|
let n_25519_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("N_25519")

///|
/// `N_25519`
pub fn n_25519_v1() -> @kernel.Thm {
  n_25519_v1_c.get()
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
  let t7 = @tactics.then_tac(@simp.rewrite_tac(@list.List([p_25519()])), t6)
  prime_p25519_c.set(@tactics.prove(@term_syntax.parse_term("prime(p_25519)"), t7))
}

///|
let prime_p25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_P25519")

///|
/// `PRIME_P25519`
pub fn prime_p25519() -> @kernel.Thm {
  prime_p25519_c.get()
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
  let t12 = @tactics.then_tac(@simp.rewrite_tac(@list.List([n_25519()])), t11)
  prime_n25519_c.set(@tactics.prove(@term_syntax.parse_term("prime(n_25519)"), t12))
}

///|
let prime_n25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_N25519")

///|
/// `PRIME_N25519`
pub fn prime_n25519() -> @kernel.Thm {
  prime_n25519_c.get()
}

///|
/// MONTGOMERY_STRONGLY_NONSINGULAR_CURVE25519
fn step_15() -> Unit raise {
  let t22 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t21 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.exp_mod_conv))
  let t20 = @simp.rewrite_tac(@list.List([@int.cong_v1()]))
  let t19 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@equal.orelsec(@calc_num.num_sub_conv, @calc_num.num_div_conv), @prime.divides_conv)))
  let t18 = @simp.simp_tac(@list.List([@primitive.euler_criterion(), @simp.rewrite_rule(@list.List([p_25519()]))(prime_p25519())]))
  let t17 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t16 = @simp.rewrite_tac(@list.List([@int.int_of_num_clauses()]))
  let t15 = @simp.rewrite_tac(@list.List([@misc.integer_mod_ring_root_exists()]))
  let t14 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t13 = @simp.rewrite_tac(@list.List([a_25519(), p_25519()]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@montgomery.montgomery_strongly_nonsingular(), curve25519()])), t13), t14), t15), t16), t17), t18), t19), t20), t21), t22)
  montgomery_strongly_nonsingular_curve25519_c.set(@tactics.prove(@term_syntax.parse_term("montgomery_strongly_nonsingular(curve25519)"), t23))
}

///|
let montgomery_strongly_nonsingular_curve25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_STRONGLY_NONSINGULAR_CURVE25519")

///|
/// `MONTGOMERY_STRONGLY_NONSINGULAR_CURVE25519`
pub fn montgomery_strongly_nonsingular_curve25519() -> @kernel.Thm {
  montgomery_strongly_nonsingular_curve25519_c.get()
}

///|
/// MONTGOMERY_NONSINGULAR_CURVE25519
fn step_16() -> Unit raise {
  let t25 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@ringtheory.integer_mod_ring_red_conv, @int.int_red_conv)))
  let t24 = @simp.rewrite_tac(@list.List([a_25519(), p_25519(), @ringtheory.in_integer_mod_ring_carrier()]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@montgomery.montgomery_nonsingular(), curve25519(), p_25519()])), t24), t25)
  montgomery_nonsingular_curve25519_c.set(@tactics.prove(@term_syntax.parse_term("montgomery_nonsingular(curve25519)"), t26))
}

///|
let montgomery_nonsingular_curve25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_NONSINGULAR_CURVE25519")

///|
/// `MONTGOMERY_NONSINGULAR_CURVE25519`
pub fn montgomery_nonsingular_curve25519() -> @kernel.Thm {
  montgomery_nonsingular_curve25519_c.get()
}

///|
/// curve25519_group
fn step_17() -> Unit raise {
  curve25519_group_c.set(@define.define_(@term_syntax.parse_term("(curve25519_group : Group[Option[(Int, Int)]]) == montgomery_group((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1)))")))
}

///|
let curve25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("curve25519_group")

///|
/// `curve25519_group`
pub fn curve25519_group() -> @kernel.Thm {
  curve25519_group_c.get()
}

///|
/// CURVE25519_GROUP
fn step_18() -> Unit raise {
  let t31 = @tactics.conv_tac(@int.int_reduce_conv)
  let t30 = @simp.simp_tac(@list.List([@ringtheory.integer_mod_ring_clauses(), @calc_num.arith(), @sets.in_elim_thm()]))
  let t29 = @simp.rewrite_tac(@list.List([a_25519(), b_25519(), p_25519(), @montgomery.montgomery_nonsingular()]))
  let t28 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), @ringtheory.integer_mod_ring_char(), prime_p25519()]))
  let t27 = @tactics.match_mp_tac(@montgomery.montgomery_group_v1())
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([curve25519_group()])), t27), t28), t29), t30), t31)
  curve25519_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("group_carrier(curve25519_group) == montgomery_curve((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1))) && group_id(curve25519_group) == NONE && group_inv(curve25519_group) == montgomery_neg((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1))) && group_mul(curve25519_group) == montgomery_add((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1)))"), t32))
}

///|
let curve25519_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CURVE25519_GROUP")

///|
/// `CURVE25519_GROUP`
pub fn curve25519_group_v1() -> @kernel.Thm {
  curve25519_group_v1_c.get()
}

///|
/// EC/curve25519.ml:116
fn step_19() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([a_25519(), b_25519(), p_25519()]), curve25519_group_v1())
}

///|
/// FINITE_GROUP_CARRIER_CURVE25519
fn step_20() -> Unit raise {
  let t36 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t35 = @simp.rewrite_tac(@list.List([p_25519()]))
  let t34 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring(), prime_p25519()]))
  let t33 = @tactics.match_mp_tac(@montgomery.finite_montgomery_curve())
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([curve25519_group_v1()])), t33), t34), t35), t36)
  finite_group_carrier_curve25519_c.set(@tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(curve25519_group))"), t37))
}

///|
let finite_group_carrier_curve25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_GROUP_CARRIER_CURVE25519")

///|
/// `FINITE_GROUP_CARRIER_CURVE25519`
pub fn finite_group_carrier_curve25519() -> @kernel.Thm {
  finite_group_carrier_curve25519_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_CURVE25519
fn step_21() -> Unit raise {
  let t38 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t39 = @tactics.then_tac(@simp.rewrite_tac(@list.List([c_25519()])), t38)
  generator_in_group_carrier_curve25519_c.set(@tactics.prove(@term_syntax.parse_term("IN(C_25519, group_carrier(curve25519_group))"), t39))
}

///|
let generator_in_group_carrier_curve25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_CURVE25519")

///|
/// `GENERATOR_IN_GROUP_CARRIER_CURVE25519`
pub fn generator_in_group_carrier_curve25519() -> @kernel.Thm {
  generator_in_group_carrier_curve25519_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_CURVE25519_C25519
fn step_22() -> Unit raise {
  let t42 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t41 = @simp.rewrite_tac(@list.List([n_25519()]))
  let t40 = @simp.rewrite_tac(@list.List([c_25519(), @lib.el(1, @bool.conjuncts_rule(curve25519_group_v1())), @ind_types.option_distinct()]))
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_curve25519(), prime_n25519()])), t40), t41), t42), @tactics.refl_tac)
  group_element_order_curve25519_c25519_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(curve25519_group, C_25519) == n_25519"), t43))
}

///|
let group_element_order_curve25519_c25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_CURVE25519_C25519")

///|
/// `GROUP_ELEMENT_ORDER_CURVE25519_C25519`
pub fn group_element_order_curve25519_c25519() -> @kernel.Thm {
  group_element_order_curve25519_c25519_c.get()
}

///|
/// FULLGENERATOR_IN_GROUP_CARRIER_CURVE25519
fn step_23() -> Unit raise {
  let t44 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t45 = @tactics.then_tac(@simp.rewrite_tac(@list.List([cc_25519()])), t44)
  fullgenerator_in_group_carrier_curve25519_c.set(@tactics.prove(@term_syntax.parse_term("IN(CC_25519, group_carrier(curve25519_group))"), t45))
}

///|
let fullgenerator_in_group_carrier_curve25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FULLGENERATOR_IN_GROUP_CARRIER_CURVE25519")

///|
/// `FULLGENERATOR_IN_GROUP_CARRIER_CURVE25519`
pub fn fullgenerator_in_group_carrier_curve25519() -> @kernel.Thm {
  fullgenerator_in_group_carrier_curve25519_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_CURVE25519_CC25519
fn step_24() -> Unit raise {
  let t81 = @tactics.conv_tac(@prime.coprime_conv)
  let t82 = @tactics.then_tac(@simp.rewrite_tac(@list.List([n_25519()])), t81)
  let t80 = @tactics.conv_tac(@equal.binop_conv(@computegroup.ecgroup_mul_conv))
  let t79 = @simp.rewrite_tac(@list.List([c_25519()]))
  let t83 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t79), t80), @tactics.refl_tac), t82])
  let t78 = @simp.rewrite_tac(@list.List([generator_in_group_carrier_curve25519()]))
  let t77 = @tactics.disch_then(@tactics.match_mp_tac)
  let t76 = @simp.asm_rewrite_tac(@list.List([group_element_order_curve25519_c25519()]))
  let t70 = @drule.part_match(fn(x69 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x69))
  }, @grouptheory.group_element_order_mul_eq())
  let t64 = @tactics.conv_tac(@equal.rand_conv(@computegroup.ecgroup_mul_conv))
  let t63 = @simp.rewrite_tac(@list.List([c_25519(), cc_25519()]))
  let t65 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t63), t64), @tactics.refl_tac), @tactics.all_tac])
  let t62 = @tactics.subgoal_then(@term_syntax.parse_term("CC_25519 == group_mul(curve25519_group, (h : Option[(Int, Int)]), C_25519)"), fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s60 = @tactics.subst1_tac(x59)
    fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s60(x61)
    }
  })
  let t57 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct()]))
  let t56 = @tactics.conv_tac(@equal.rand_conv(@equal.land_conv(@computegroup.ecgroup_pow_conv)))
  let t55 = @tactics.repeat_tac(@tactics.conj_tac)
  let t54 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t53 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t52 = @simp.rewrite_tac(@list.List([@theorems.imp_conj_alt()]))
  let t51 = @list.List([@tactics.then_tac(@tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv)), @tactics.refl_tac), @tactics.all_tac])
  let t50 = @simp.rewrite_tac(@list.List([curve25519_group_v1()]))
  let t48 = @simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_alt(), @calc_num.arith()]))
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
  group_element_order_curve25519_cc25519_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(curve25519_group, CC_25519) == 8 * n_25519"), t84))
}

///|
let group_element_order_curve25519_cc25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_CURVE25519_CC25519")

///|
/// `GROUP_ELEMENT_ORDER_CURVE25519_CC25519`
pub fn group_element_order_curve25519_cc25519() -> @kernel.Thm {
  group_element_order_curve25519_cc25519_c.get()
}

///|
/// SIZE_CURVE25519_GROUP
fn step_25() -> Unit raise {
  let t110 = @simp.simp_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.card_integer_mod_ring(), @ringtheory.in_integer_mod_ring_carrier(), n_25519(), p_25519(), @ringtheory.integer_mod_ring_v1(), a_25519(), @int.int_of_num_clauses(), @calc_num.arith_eq()]))
  let t109 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), prime_p25519()]))
  let t103 = @drule.part_match(fn(x102 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x102))
  }, @montgomery.card_bound_montgomery_curve())
  let t98 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(n_25519()), curve25519_group_v1()]))
  let t97 = @simp.rewrite_tac(@list.List([@arith.le_mult_rcancel(), n_25519(), @calc_num.arith_eq()]))
  let t96 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) < 16 * (n : Num) && 2 * n <= (d : Num) * n → s == 8 * n * d → (x : Num) == 8 * n")))
  let t95 = @simp.asm_simp_tac(@list.List([@sets.card_eq_0(), finite_group_carrier_curve25519(), @arith.mult_clauses(), @grouptheory.group_carrier_nonempty()]))
  let t93 = @int.arith_rule(@term_syntax.parse_term("(d : Num) == 0 || d == 1 || 2 <= d"))
  let t94 = @tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s91 = @tactics.assume_tac(x90)
    fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s91(x92)
    }
  })(t93)
  let t89 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t88 = @simp.rewrite_tac(@list.List([@int.divides(), @theorems.left_imp_exists_thm(), group_element_order_curve25519_cc25519()]))
  let t87 = @simp.rewrite_tac(@list.List([finite_group_carrier_curve25519(), fullgenerator_in_group_carrier_curve25519()]))
  let t85 = @term_syntax.parse_term("CC_25519")
  let t86 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("curve25519_group"), t85]), @grouptheory.group_element_order_divides_group_order()))
  let t111 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.has_size(), finite_group_carrier_curve25519()])), t86), t87), t88), t89), t94), t95), t96), t97), t98), fn(x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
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
  size_curve25519_group_c.set(@tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(curve25519_group), 8 * n_25519)"), t111))
}

///|
let size_curve25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIZE_CURVE25519_GROUP")

///|
/// `SIZE_CURVE25519_GROUP`
pub fn size_curve25519_group() -> @kernel.Thm {
  size_curve25519_group_c.get()
}

///|
/// GENERATED_CURVE25519_GROUP
fn step_26() -> Unit raise {
  let t112 = @simp.rewrite_tac(@list.List([group_element_order_curve25519_cc25519(), @simp.rewrite_rule(@list.List([@sets.has_size()]))(size_curve25519_group())]))
  let t113 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.subgroup_generated_element_order(), fullgenerator_in_group_carrier_curve25519(), finite_group_carrier_curve25519()])), t112)
  generated_curve25519_group_c.set(@tactics.prove(@term_syntax.parse_term("subgroup_generated(curve25519_group, {CC_25519}) == curve25519_group"), t113))
}

///|
let generated_curve25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATED_CURVE25519_GROUP")

///|
/// `GENERATED_CURVE25519_GROUP`
pub fn generated_curve25519_group() -> @kernel.Thm {
  generated_curve25519_group_c.get()
}

///|
/// CYCLIC_CURVE25519_GROUP
fn step_27() -> Unit raise {
  let t114 = @meson.meson_tac(@list.List([@grouptheory.cyclic_group_alt(), generated_curve25519_group()]))
  cyclic_curve25519_group_c.set(@tactics.prove(@term_syntax.parse_term("cyclic_group(curve25519_group)"), t114))
}

///|
let cyclic_curve25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CYCLIC_CURVE25519_GROUP")

///|
/// `CYCLIC_CURVE25519_GROUP`
pub fn cyclic_curve25519_group() -> @kernel.Thm {
  cyclic_curve25519_group_c.get()
}

///|
/// ABELIAN_CURVE25519_GROUP
fn step_28() -> Unit raise {
  let t115 = @meson.meson_tac(@list.List([cyclic_curve25519_group(), @grouptheory.cyclic_imp_abelian_group()]))
  abelian_curve25519_group_c.set(@tactics.prove(@term_syntax.parse_term("abelian_group(curve25519_group)"), t115))
}

///|
let abelian_curve25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABELIAN_CURVE25519_GROUP")

///|
/// `ABELIAN_CURVE25519_GROUP`
pub fn abelian_curve25519_group() -> @kernel.Thm {
  abelian_curve25519_group_c.get()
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
