// Translated from upstream EC/wei25519.ml; edit this file directly.

///|
/// EC/wei25519.ml:10
fn step_1() -> Unit {
  @computegroup.add_curve(@weierstrass.weierstrass_curve())
}

///|
/// EC/wei25519.ml:11
fn step_2() -> Unit {
  @computegroup.add_curveneg(@weierstrass.weierstrass_neg())
}

///|
/// EC/wei25519.ml:12
fn step_3() -> Unit {
  @computegroup.add_curveadd(@weierstrass.weierstrass_add())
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
/// a_25519
fn step_6() -> Unit raise {
  a_25519_c.set(@define.define_(@term_syntax.parse_term("(a_25519 : Num) == 19298681539552699237261830834781317975544997444273427339909597334573241639236")))
}

///|
let a_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("a_25519")

///|
/// `a_25519`
pub fn a_25519() -> @kernel.Thm {
  a_25519_c.get()
}

///|
/// b_25519
fn step_7() -> Unit raise {
  b_25519_c.set(@define.define_(@term_syntax.parse_term("(b_25519 : Num) == 55751746669818908907645289078257140818241103727901012315294400837956729358436")))
}

///|
let b_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b_25519")

///|
/// `b_25519`
pub fn b_25519() -> @kernel.Thm {
  b_25519_c.get()
}

///|
/// G_25519
fn step_8() -> Unit raise {
  g_25519_c.set(@define.define_(@term_syntax.parse_term("(G_25519 : Option[(Int, Int)]) == SOME((int_of_num(19298681539552699237261830834781317975544997444273427339909597334652188435546), int_of_num(14781619447589544791020593568409986887264606134616475288964881837755586237401)))")))
}

///|
let g_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("G_25519")

///|
/// `G_25519`
pub fn g_25519() -> @kernel.Thm {
  g_25519_c.get()
}

///|
/// GG_25519
fn step_9() -> Unit raise {
  gg_25519_c.set(@define.define_(@term_syntax.parse_term("(GG_25519 : Option[(Int, Int)]) == SOME((int_of_num(26209954324546670665403455918906049867068731898706945806410342575476729061509), int_of_num(35197529511187359173101698576797651179158701633820552795916138355302448607023)))")))
}

///|
let gg_25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GG_25519")

///|
/// `GG_25519`
pub fn gg_25519() -> @kernel.Thm {
  gg_25519_c.get()
}

///|
/// P_25519
fn step_10() -> Unit raise {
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
fn step_11() -> Unit raise {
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
fn step_12() -> Unit raise {
  let t6 = (fn(x3 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4 = @tactics.conv_tac(x3)
    fn(x5 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4(x5)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "29", "31", "37", "41", "43", "47", "53", "59", "83", "97", "103", "107", "127", "131", "173", "223", "239", "353", "419", "479", "487", "991", "1723", "2437", "3727", "4153", "9463", "32573", "37853", "57467", "65147", "75707", "132049", "430751", "569003", "1923133", "8574133", "2773320623", "72106336199", "1919519569386763", "31757755568855353", "75445702479781427272750846543864801", "74058212732561358302231226437062788676166966415465897661863160754340907"])))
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
fn step_13() -> Unit raise {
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
/// wei25519_group
fn step_14() -> Unit raise {
  wei25519_group_c.set(@define.define_(@term_syntax.parse_term("(wei25519_group : Group[Option[(Int, Int)]]) == weierstrass_group((integer_mod_ring(p_25519), int_of_num(a_25519), int_of_num(b_25519)))")))
}

///|
let wei25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("wei25519_group")

///|
/// `wei25519_group`
pub fn wei25519_group() -> @kernel.Thm {
  wei25519_group_c.get()
}

///|
/// WEI25519_GROUP
fn step_15() -> Unit raise {
  let t17 = @tactics.conv_tac(@int.int_reduce_conv)
  let t16 = @simp.simp_tac(@list.List([@ringtheory.integer_mod_ring_clauses(), @calc_num.arith(), @sets.in_elim_thm()]))
  let t15 = @simp.rewrite_tac(@list.List([a_25519(), b_25519(), p_25519(), @weierstrass.weierstrass_nonsingular()]))
  let t14 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), @ringtheory.integer_mod_ring_char(), prime_p25519()]))
  let t13 = @tactics.match_mp_tac(@weierstrass.weierstrass_group_v1())
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([wei25519_group()])), t13), t14), t15), t16), t17)
  wei25519_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("group_carrier(wei25519_group) == weierstrass_curve((integer_mod_ring(p_25519), int_of_num(a_25519), int_of_num(b_25519))) && group_id(wei25519_group) == NONE && group_inv(wei25519_group) == weierstrass_neg((integer_mod_ring(p_25519), int_of_num(a_25519), int_of_num(b_25519))) && group_mul(wei25519_group) == weierstrass_add((integer_mod_ring(p_25519), int_of_num(a_25519), int_of_num(b_25519)))"), t18))
}

///|
let wei25519_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEI25519_GROUP")

///|
/// `WEI25519_GROUP`
pub fn wei25519_group_v1() -> @kernel.Thm {
  wei25519_group_v1_c.get()
}

///|
/// EC/wei25519.ml:91
fn step_16() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([a_25519(), b_25519(), p_25519()]), wei25519_group_v1())
}

///|
/// FINITE_GROUP_CARRIER_WEI25519
fn step_17() -> Unit raise {
  let t22 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t21 = @simp.rewrite_tac(@list.List([p_25519()]))
  let t20 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring(), prime_p25519()]))
  let t19 = @tactics.match_mp_tac(@weierstrass.finite_weierstrass_curve())
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([wei25519_group_v1()])), t19), t20), t21), t22)
  finite_group_carrier_wei25519_c.set(@tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(wei25519_group))"), t23))
}

///|
let finite_group_carrier_wei25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_GROUP_CARRIER_WEI25519")

///|
/// `FINITE_GROUP_CARRIER_WEI25519`
pub fn finite_group_carrier_wei25519() -> @kernel.Thm {
  finite_group_carrier_wei25519_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_WEI25519
fn step_18() -> Unit raise {
  let t24 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t25 = @tactics.then_tac(@simp.rewrite_tac(@list.List([g_25519()])), t24)
  generator_in_group_carrier_wei25519_c.set(@tactics.prove(@term_syntax.parse_term("IN(G_25519, group_carrier(wei25519_group))"), t25))
}

///|
let generator_in_group_carrier_wei25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_WEI25519")

///|
/// `GENERATOR_IN_GROUP_CARRIER_WEI25519`
pub fn generator_in_group_carrier_wei25519() -> @kernel.Thm {
  generator_in_group_carrier_wei25519_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_WEI25519_G25519
fn step_19() -> Unit raise {
  let t28 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t27 = @simp.rewrite_tac(@list.List([n_25519()]))
  let t26 = @simp.rewrite_tac(@list.List([g_25519(), @lib.el(1, @bool.conjuncts_rule(wei25519_group_v1())), @ind_types.option_distinct()]))
  let t29 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_wei25519(), prime_n25519()])), t26), t27), t28), @tactics.refl_tac)
  group_element_order_wei25519_g25519_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(wei25519_group, G_25519) == n_25519"), t29))
}

///|
let group_element_order_wei25519_g25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_WEI25519_G25519")

///|
/// `GROUP_ELEMENT_ORDER_WEI25519_G25519`
pub fn group_element_order_wei25519_g25519() -> @kernel.Thm {
  group_element_order_wei25519_g25519_c.get()
}

///|
/// FULLGENERATOR_IN_GROUP_CARRIER_WEI25519
fn step_20() -> Unit raise {
  let t30 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t31 = @tactics.then_tac(@simp.rewrite_tac(@list.List([gg_25519()])), t30)
  fullgenerator_in_group_carrier_wei25519_c.set(@tactics.prove(@term_syntax.parse_term("IN(GG_25519, group_carrier(wei25519_group))"), t31))
}

///|
let fullgenerator_in_group_carrier_wei25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FULLGENERATOR_IN_GROUP_CARRIER_WEI25519")

///|
/// `FULLGENERATOR_IN_GROUP_CARRIER_WEI25519`
pub fn fullgenerator_in_group_carrier_wei25519() -> @kernel.Thm {
  fullgenerator_in_group_carrier_wei25519_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_WEI25519_GG25519
fn step_21() -> Unit raise {
  let t67 = @tactics.conv_tac(@prime.coprime_conv)
  let t68 = @tactics.then_tac(@simp.rewrite_tac(@list.List([n_25519()])), t67)
  let t66 = @tactics.conv_tac(@equal.binop_conv(@computegroup.ecgroup_mul_conv))
  let t65 = @simp.rewrite_tac(@list.List([g_25519()]))
  let t69 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t65), t66), @tactics.refl_tac), t68])
  let t64 = @simp.rewrite_tac(@list.List([generator_in_group_carrier_wei25519()]))
  let t63 = @tactics.disch_then(@tactics.match_mp_tac)
  let t62 = @simp.asm_rewrite_tac(@list.List([group_element_order_wei25519_g25519()]))
  let t56 = @drule.part_match(fn(x55 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x55))
  }, @grouptheory.group_element_order_mul_eq())
  let t50 = @tactics.conv_tac(@equal.rand_conv(@computegroup.ecgroup_mul_conv))
  let t49 = @simp.rewrite_tac(@list.List([g_25519(), gg_25519()]))
  let t51 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t49), t50), @tactics.refl_tac), @tactics.all_tac])
  let t48 = @tactics.subgoal_then(@term_syntax.parse_term("GG_25519 == group_mul(wei25519_group, (h : Option[(Int, Int)]), G_25519)"), fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s46 = @tactics.subst1_tac(x45)
    fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s46(x47)
    }
  })
  let t43 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct()]))
  let t42 = @tactics.conv_tac(@equal.rand_conv(@equal.land_conv(@computegroup.ecgroup_pow_conv)))
  let t41 = @tactics.repeat_tac(@tactics.conj_tac)
  let t40 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t39 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t38 = @simp.rewrite_tac(@list.List([@theorems.imp_conj_alt()]))
  let t37 = @list.List([@tactics.then_tac(@tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv)), @tactics.refl_tac), @tactics.all_tac])
  let t36 = @simp.rewrite_tac(@list.List([wei25519_group_v1()]))
  let t34 = @simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_alt(), @calc_num.arith()]))
  let t35 = @list.List([@tactics.conv_tac(@computegroup.ecgroup_carrier_conv), t34])
  let t33 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t44 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t33), @tactics.conj_tac), t35), @tactics.disch_tac), t36), @tactics.conj_tac), t37), t38), t39), t40), t41), t42), t43), @tactics.all_tac])
  let t32 = @tactics.subgoal_then(@term_syntax.parse_term("IN((h : Option[(Int, Int)]), group_carrier(wei25519_group)) && group_element_order(wei25519_group, h) == 8"), @tactics.strip_assume_tac)
  let t70 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(h : Option[(Int, Int)]) == SOME((int_of_num(784994156384216107199399111990385161439916830893843497063691184659069321411), int_of_num(10506421237558716435988711236408671798265365380393424752549290025458740468278)))")), t32), t44), t48), t51), fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x58 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x57 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x52 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s53 = @tactics.mp_tac(x52)
            fn(x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s53(x54)
            }
          })(t56(x57))
        })(@equal.lhand(x58))
      })((fn(x59 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x59.1
      })(x60))
    })(x61)(x61)
  }), t62), t63), t64), @tactics.conj_tac), t69)
  group_element_order_wei25519_gg25519_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(wei25519_group, GG_25519) == 8 * n_25519"), t70))
}

///|
let group_element_order_wei25519_gg25519_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_WEI25519_GG25519")

///|
/// `GROUP_ELEMENT_ORDER_WEI25519_GG25519`
pub fn group_element_order_wei25519_gg25519() -> @kernel.Thm {
  group_element_order_wei25519_gg25519_c.get()
}

///|
/// SIZE_WEI25519_GROUP
fn step_22() -> Unit raise {
  let t96 = @simp.simp_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.card_integer_mod_ring(), n_25519(), p_25519(), @calc_num.arith_eq()]))
  let t95 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), prime_p25519()]))
  let t89 = @drule.part_match(fn(x88 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x88))
  }, @weierstrass.card_bound_weierstrass_curve())
  let t84 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(n_25519()), wei25519_group_v1()]))
  let t83 = @simp.rewrite_tac(@list.List([@arith.le_mult_rcancel(), n_25519(), @calc_num.arith_eq()]))
  let t82 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) < 16 * (n : Num) && 2 * n <= (d : Num) * n → s == 8 * n * d → (x : Num) == 8 * n")))
  let t81 = @simp.asm_simp_tac(@list.List([@sets.card_eq_0(), finite_group_carrier_wei25519(), @arith.mult_clauses(), @grouptheory.group_carrier_nonempty()]))
  let t79 = @int.arith_rule(@term_syntax.parse_term("(d : Num) == 0 || d == 1 || 2 <= d"))
  let t80 = @tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x76 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s77 = @tactics.assume_tac(x76)
    fn(x78 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s77(x78)
    }
  })(t79)
  let t75 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t74 = @simp.rewrite_tac(@list.List([@int.divides(), @theorems.left_imp_exists_thm(), group_element_order_wei25519_gg25519()]))
  let t73 = @simp.rewrite_tac(@list.List([finite_group_carrier_wei25519(), fullgenerator_in_group_carrier_wei25519()]))
  let t71 = @term_syntax.parse_term("GG_25519")
  let t72 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("wei25519_group"), t71]), @grouptheory.group_element_order_divides_group_order()))
  let t97 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.has_size(), finite_group_carrier_wei25519()])), t72), t73), t74), t75), t80), t81), t82), t83), t84), fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x91 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x90 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s86 = @tactics.mp_tac(x85)
            fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s86(x87)
            }
          })(t89(x90))
        })(@equal.lhand(x91))
      })((fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x92.1
      })(x93))
    })(x94)(x94)
  }), t95), t96), @int.arith_tac)
  size_wei25519_group_c.set(@tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(wei25519_group), 8 * n_25519)"), t97))
}

///|
let size_wei25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIZE_WEI25519_GROUP")

///|
/// `SIZE_WEI25519_GROUP`
pub fn size_wei25519_group() -> @kernel.Thm {
  size_wei25519_group_c.get()
}

///|
/// GENERATED_WEI25519_GROUP
fn step_23() -> Unit raise {
  let t98 = @simp.rewrite_tac(@list.List([group_element_order_wei25519_gg25519(), @simp.rewrite_rule(@list.List([@sets.has_size()]))(size_wei25519_group())]))
  let t99 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.subgroup_generated_element_order(), fullgenerator_in_group_carrier_wei25519(), finite_group_carrier_wei25519()])), t98)
  generated_wei25519_group_c.set(@tactics.prove(@term_syntax.parse_term("subgroup_generated(wei25519_group, {GG_25519}) == wei25519_group"), t99))
}

///|
let generated_wei25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATED_WEI25519_GROUP")

///|
/// `GENERATED_WEI25519_GROUP`
pub fn generated_wei25519_group() -> @kernel.Thm {
  generated_wei25519_group_c.get()
}

///|
/// CYCLIC_WEI25519_GROUP
fn step_24() -> Unit raise {
  let t100 = @meson.meson_tac(@list.List([@grouptheory.cyclic_group_alt(), generated_wei25519_group()]))
  cyclic_wei25519_group_c.set(@tactics.prove(@term_syntax.parse_term("cyclic_group(wei25519_group)"), t100))
}

///|
let cyclic_wei25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CYCLIC_WEI25519_GROUP")

///|
/// `CYCLIC_WEI25519_GROUP`
pub fn cyclic_wei25519_group() -> @kernel.Thm {
  cyclic_wei25519_group_c.get()
}

///|
/// ABELIAN_WEI25519_GROUP
fn step_25() -> Unit raise {
  let t101 = @meson.meson_tac(@list.List([cyclic_wei25519_group(), @grouptheory.cyclic_imp_abelian_group()]))
  abelian_wei25519_group_c.set(@tactics.prove(@term_syntax.parse_term("abelian_group(wei25519_group)"), t101))
}

///|
let abelian_wei25519_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABELIAN_WEI25519_GROUP")

///|
/// `ABELIAN_WEI25519_GROUP`
pub fn abelian_wei25519_group() -> @kernel.Thm {
  abelian_wei25519_group_c.get()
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
}
