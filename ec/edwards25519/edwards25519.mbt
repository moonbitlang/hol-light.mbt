// Translated from upstream EC/edwards25519.ml; edit this file directly.

///|
/// EC/edwards25519.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@edwards.edwards_curve())
}

///|
/// EC/edwards25519.ml:10
fn step_2() -> Unit {
  @computegroup.add_curvezero(@edwards.edwards_0())
}

///|
/// EC/edwards25519.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveneg(@edwards.edwards_neg())
}

///|
/// EC/edwards25519.ml:12
fn step_4() -> Unit {
  @computegroup.add_curveadd(@edwards.edwards_add())
}

///|
/// p_25519
fn step_5() -> Unit raise {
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
fn step_6() -> Unit raise {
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
/// e_25519
fn step_7() -> Unit raise {
  e_25519_c.set(@define.define_(@term_syntax.parse_term("(e_25519 : Num) == 57896044618658097711785492504343953926634992332820282019728792003956564819948")))
}

///|
let e_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("e_25519")

///|
/// `e_25519`
pub fn e_25519() -> @kernel.Thm {
  e_25519_c.get()
}

///|
/// d_25519
fn step_8() -> Unit raise {
  d_25519_c.set(@define.define_(@term_syntax.parse_term("(d_25519 : Num) == 37095705934669439343138083508754565189542113879843219016388785533085940283555")))
}

///|
let d_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("d_25519")

///|
/// `d_25519`
pub fn d_25519() -> @kernel.Thm {
  d_25519_c.get()
}

///|
/// E_25519
fn step_9() -> Unit raise {
  e_25519_v1_c.set(@define.define_(@term_syntax.parse_term("(E_25519 : (Int, Int)) == (int_of_num(15112221349535400772501151409588531511454012693041857206046113283949847762202), int_of_num(46316835694926478169428394003475163141307993866256225615783033603165251855960))")))
}

///|
let e_25519_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("E_25519")

///|
/// `E_25519`
pub fn e_25519_v1() -> @kernel.Thm {
  e_25519_v1_c.get()
}

///|
/// EE_25519
fn step_10() -> Unit raise {
  ee_25519_c.set(@define.define_(@term_syntax.parse_term("(EE_25519 : (Int, Int)) == (int_of_num(31673755162551823185009131889882229316567966938545344397180697279978689160235), int_of_num(44332021396607921014542692927380285321101622747762054416338596910403709737434))")))
}

///|
let ee_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EE_25519")

///|
/// `EE_25519`
pub fn ee_25519() -> @kernel.Thm {
  ee_25519_c.get()
}

///|
/// edwards25519
fn step_11() -> Unit raise {
  edwards25519_c.set(@define.define_(@term_syntax.parse_term("(edwards25519 : (Ring[Int], Int, Int)) == (integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519))")))
}

///|
let edwards25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards25519")

///|
/// `edwards25519`
pub fn edwards25519() -> @kernel.Thm {
  edwards25519_c.get()
}

///|
/// P_25519
fn step_12() -> Unit raise {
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
fn step_13() -> Unit raise {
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
fn step_14() -> Unit raise {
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
fn step_15() -> Unit raise {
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
/// edwards25519_group
fn step_16() -> Unit raise {
  edwards25519_group_c.set(@define.define_(@term_syntax.parse_term("(edwards25519_group : Group[(Int, Int)]) == edwards_group((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519)))")))
}

///|
let edwards25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards25519_group")

///|
/// `edwards25519_group`
pub fn edwards25519_group() -> @kernel.Thm {
  edwards25519_group_c.get()
}

///|
/// EDWARDS_NONSINGULAR_25519
fn step_17() -> Unit raise {
  let t19 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t18 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.exp_mod_conv))
  let t17 = @simp.rewrite_tac(@list.List([@int.cong_v1()]))
  let t16 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@equal.orelsec(@calc_num.num_sub_conv, @calc_num.num_div_conv), @prime.divides_conv)))
  let t15 = @simp.simp_tac(@list.List([@primitive.euler_criterion(), @simp.rewrite_rule(@list.List([p_25519()]))(prime_p25519())]))
  let t14 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t13 = @simp.simp_tac(@list.List([@ringtheory.integer_mod_ring_v1(), @int.int_of_num_eq(), e_25519(), d_25519(), p_25519()]))
  let t20 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@edwards.edwards_nonsingular(), @misc.integer_mod_ring_root_exists()])), t13), t14), t15), t16), t17), t18), t19)
  edwards_nonsingular_25519_c.set(@tactics.prove(@term_syntax.parse_term("edwards_nonsingular((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519)))"), t20))
}

///|
let edwards_nonsingular_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_NONSINGULAR_25519")

///|
/// `EDWARDS_NONSINGULAR_25519`
pub fn edwards_nonsingular_25519() -> @kernel.Thm {
  edwards_nonsingular_25519_c.get()
}

///|
/// EDWARDS25519_GROUP
fn step_18() -> Unit raise {
  let t26 = @tactics.conv_tac(@int.int_reduce_conv)
  let t25 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier()]))
  let t24 = @simp.rewrite_tac(@list.List([e_25519(), d_25519(), p_25519()]))
  let t23 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), prime_p25519()]))
  let t22 = @simp.rewrite_tac(@list.List([edwards_nonsingular_25519()]))
  let t21 = @tactics.match_mp_tac(@edwards.edwards_group_v1())
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([edwards25519_group()])), t21), t22), t23), t24), t25), t26)
  edwards25519_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("group_carrier(edwards25519_group) == edwards_curve((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519))) && group_id(edwards25519_group) == edwards_0((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519))) && group_inv(edwards25519_group) == edwards_neg((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519))) && group_mul(edwards25519_group) == edwards_add((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519)))"), t27))
}

///|
let edwards25519_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS25519_GROUP")

///|
/// `EDWARDS25519_GROUP`
pub fn edwards25519_group_v1() -> @kernel.Thm {
  edwards25519_group_v1_c.get()
}

///|
/// EC/edwards25519.ml:107
fn step_19() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([e_25519(), d_25519(), p_25519()]), edwards25519_group_v1())
}

///|
/// FINITE_GROUP_CARRIER_EDWARDS25519
fn step_20() -> Unit raise {
  let t31 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t30 = @simp.rewrite_tac(@list.List([p_25519()]))
  let t29 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring(), prime_p25519()]))
  let t28 = @tactics.match_mp_tac(@edwards.finite_edwards_curve())
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([edwards25519_group_v1()])), t28), t29), t30), t31)
  finite_group_carrier_edwards25519_c.set(@tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(edwards25519_group))"), t32))
}

///|
let finite_group_carrier_edwards25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_GROUP_CARRIER_EDWARDS25519")

///|
/// `FINITE_GROUP_CARRIER_EDWARDS25519`
pub fn finite_group_carrier_edwards25519() -> @kernel.Thm {
  finite_group_carrier_edwards25519_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_EDWARDS25519
fn step_21() -> Unit raise {
  let t33 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t34 = @tactics.then_tac(@simp.rewrite_tac(@list.List([e_25519_v1()])), t33)
  generator_in_group_carrier_edwards25519_c.set(@tactics.prove(@term_syntax.parse_term("IN(E_25519, group_carrier(edwards25519_group))"), t34))
}

///|
let generator_in_group_carrier_edwards25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_EDWARDS25519")

///|
/// `GENERATOR_IN_GROUP_CARRIER_EDWARDS25519`
pub fn generator_in_group_carrier_edwards25519() -> @kernel.Thm {
  generator_in_group_carrier_edwards25519_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_EDWARDS25519_E25519
fn step_22() -> Unit raise {
  let t39 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t38 = @tactics.conv_tac(@int.int_reduce_conv)
  let t37 = @simp.rewrite_tac(@list.List([n_25519(), p_25519()]))
  let t36 = @simp.rewrite_tac(@list.List([@edwards.edwards_0(), @pair.pair_eq(), @ringtheory.integer_mod_ring_v1()]))
  let t35 = @simp.rewrite_tac(@list.List([e_25519_v1(), @lib.el(1, @bool.conjuncts_rule(edwards25519_group_v1()))]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_edwards25519(), prime_n25519()])), t35), t36), t37), t38), t39), @tactics.refl_tac)
  group_element_order_edwards25519_e25519_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(edwards25519_group, E_25519) == n_25519"), t40))
}

///|
let group_element_order_edwards25519_e25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_EDWARDS25519_E25519")

///|
/// `GROUP_ELEMENT_ORDER_EDWARDS25519_E25519`
pub fn group_element_order_edwards25519_e25519() -> @kernel.Thm {
  group_element_order_edwards25519_e25519_c.get()
}

///|
/// FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS25519
fn step_23() -> Unit raise {
  let t41 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t42 = @tactics.then_tac(@simp.rewrite_tac(@list.List([ee_25519()])), t41)
  fullgenerator_in_group_carrier_edwards25519_c.set(@tactics.prove(@term_syntax.parse_term("IN(EE_25519, group_carrier(edwards25519_group))"), t42))
}

///|
let fullgenerator_in_group_carrier_edwards25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS25519")

///|
/// `FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS25519`
pub fn fullgenerator_in_group_carrier_edwards25519() -> @kernel.Thm {
  fullgenerator_in_group_carrier_edwards25519_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_EDWARDS25519_EE25519
fn step_24() -> Unit raise {
  let t81 = @tactics.conv_tac(@prime.coprime_conv)
  let t82 = @tactics.then_tac(@simp.rewrite_tac(@list.List([n_25519()])), t81)
  let t80 = @tactics.conv_tac(@equal.binop_conv(@computegroup.ecgroup_mul_conv))
  let t79 = @simp.rewrite_tac(@list.List([e_25519_v1()]))
  let t83 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t79), t80), @tactics.refl_tac), t82])
  let t78 = @simp.rewrite_tac(@list.List([generator_in_group_carrier_edwards25519()]))
  let t77 = @tactics.disch_then(@tactics.match_mp_tac)
  let t76 = @simp.asm_rewrite_tac(@list.List([group_element_order_edwards25519_e25519()]))
  let t70 = @drule.part_match(fn(x69 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x69))
  }, @grouptheory.group_element_order_mul_eq())
  let t64 = @tactics.conv_tac(@equal.rand_conv(@computegroup.ecgroup_mul_conv))
  let t63 = @simp.rewrite_tac(@list.List([e_25519_v1(), ee_25519()]))
  let t65 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t63), t64), @tactics.refl_tac), @tactics.all_tac])
  let t62 = @tactics.subgoal_then(@term_syntax.parse_term("EE_25519 == group_mul(edwards25519_group, (h : (Int, Int)), E_25519)"), fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s60 = @tactics.subst1_tac(x59)
    fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s60(x61)
    }
  })
  let t57 = @tactics.conv_tac(@int.int_reduce_conv)
  let t56 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), p_25519()]))
  let t55 = @tactics.conv_tac(@equal.rand_conv(@equal.land_conv(@computegroup.ecgroup_pow_conv)))
  let t54 = @tactics.repeat_tac(@tactics.conj_tac)
  let t53 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t52 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t51 = @simp.rewrite_tac(@list.List([@theorems.imp_conj_alt()]))
  let t49 = @tactics.conv_tac(@int.int_reduce_conv)
  let t48 = @simp.rewrite_tac(@list.List([p_25519()]))
  let t50 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv)), t48), t49), @tactics.all_tac])
  let t47 = @simp.rewrite_tac(@list.List([edwards25519_group_v1(), @edwards.edwards_0(), @ringtheory.integer_mod_ring_v1()]))
  let t45 = @simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_alt(), @calc_num.arith()]))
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
  group_element_order_edwards25519_ee25519_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(edwards25519_group, EE_25519) == 8 * n_25519"), t84))
}

///|
let group_element_order_edwards25519_ee25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_EDWARDS25519_EE25519")

///|
/// `GROUP_ELEMENT_ORDER_EDWARDS25519_EE25519`
pub fn group_element_order_edwards25519_ee25519() -> @kernel.Thm {
  group_element_order_edwards25519_ee25519_c.get()
}

///|
/// SIZE_EDWARDS25519_GROUP
fn step_25() -> Unit raise {
  let t111 = @simp.simp_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.card_integer_mod_ring(), @ringtheory.in_integer_mod_ring_carrier(), n_25519(), p_25519(), d_25519(), @ringtheory.integer_mod_ring_v1(), e_25519(), @int.int_of_num_clauses(), @calc_num.arith_eq()]))
  let t110 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), prime_p25519()]))
  let t109 = @simp.rewrite_tac(@list.List([edwards_nonsingular_25519()]))
  let t103 = @drule.part_match(fn(x102 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x102))
  }, @edwards.card_bound_edwards_curve())
  let t98 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(n_25519()), edwards25519_group_v1()]))
  let t97 = @simp.rewrite_tac(@list.List([@arith.le_mult_rcancel(), n_25519(), @calc_num.arith_eq()]))
  let t96 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) < 16 * (n : Num) && 2 * n <= (d : Num) * n → s == 8 * n * d → (x : Num) == 8 * n")))
  let t95 = @simp.asm_simp_tac(@list.List([@sets.card_eq_0(), finite_group_carrier_edwards25519(), @arith.mult_clauses(), @grouptheory.group_carrier_nonempty()]))
  let t93 = @int.arith_rule(@term_syntax.parse_term("(d : Num) == 0 || d == 1 || 2 <= d"))
  let t94 = @tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s91 = @tactics.assume_tac(x90)
    fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s91(x92)
    }
  })(t93)
  let t89 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t88 = @simp.rewrite_tac(@list.List([@int.divides(), @theorems.left_imp_exists_thm(), group_element_order_edwards25519_ee25519()]))
  let t87 = @simp.rewrite_tac(@list.List([finite_group_carrier_edwards25519(), fullgenerator_in_group_carrier_edwards25519()]))
  let t85 = @term_syntax.parse_term("EE_25519")
  let t86 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("edwards25519_group"), t85]), @grouptheory.group_element_order_divides_group_order()))
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.has_size(), finite_group_carrier_edwards25519()])), t86), t87), t88), t89), t94), t95), t96), t97), t98), fn(x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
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
  size_edwards25519_group_c.set(@tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(edwards25519_group), 8 * n_25519)"), t112))
}

///|
let size_edwards25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIZE_EDWARDS25519_GROUP")

///|
/// `SIZE_EDWARDS25519_GROUP`
pub fn size_edwards25519_group() -> @kernel.Thm {
  size_edwards25519_group_c.get()
}

///|
/// GENERATED_EDWARDS25519_GROUP
fn step_26() -> Unit raise {
  let t113 = @simp.rewrite_tac(@list.List([group_element_order_edwards25519_ee25519(), @simp.rewrite_rule(@list.List([@sets.has_size()]))(size_edwards25519_group())]))
  let t114 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.subgroup_generated_element_order(), fullgenerator_in_group_carrier_edwards25519(), finite_group_carrier_edwards25519()])), t113)
  generated_edwards25519_group_c.set(@tactics.prove(@term_syntax.parse_term("subgroup_generated(edwards25519_group, {EE_25519}) == edwards25519_group"), t114))
}

///|
let generated_edwards25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATED_EDWARDS25519_GROUP")

///|
/// `GENERATED_EDWARDS25519_GROUP`
pub fn generated_edwards25519_group() -> @kernel.Thm {
  generated_edwards25519_group_c.get()
}

///|
/// CYCLIC_EDWARDS25519_GROUP
fn step_27() -> Unit raise {
  let t115 = @meson.meson_tac(@list.List([@grouptheory.cyclic_group_alt(), generated_edwards25519_group()]))
  cyclic_edwards25519_group_c.set(@tactics.prove(@term_syntax.parse_term("cyclic_group(edwards25519_group)"), t115))
}

///|
let cyclic_edwards25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CYCLIC_EDWARDS25519_GROUP")

///|
/// `CYCLIC_EDWARDS25519_GROUP`
pub fn cyclic_edwards25519_group() -> @kernel.Thm {
  cyclic_edwards25519_group_c.get()
}

///|
/// ABELIAN_EDWARDS25519_GROUP
fn step_28() -> Unit raise {
  let t116 = @meson.meson_tac(@list.List([cyclic_edwards25519_group(), @grouptheory.cyclic_imp_abelian_group()]))
  abelian_edwards25519_group_c.set(@tactics.prove(@term_syntax.parse_term("abelian_group(edwards25519_group)"), t116))
}

///|
let abelian_edwards25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABELIAN_EDWARDS25519_GROUP")

///|
/// `ABELIAN_EDWARDS25519_GROUP`
pub fn abelian_edwards25519_group() -> @kernel.Thm {
  abelian_edwards25519_group_c.get()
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
