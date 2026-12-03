// Translated from upstream EC/edwards448.ml; edit this file directly.

///|
/// EC/edwards448.ml:9
fn step_1() -> Unit {
  @computegroup.add_curve(@edwards.edwards_curve())
}

///|
/// EC/edwards448.ml:10
fn step_2() -> Unit {
  @computegroup.add_curvezero(@edwards.edwards_0())
}

///|
/// EC/edwards448.ml:11
fn step_3() -> Unit {
  @computegroup.add_curveneg(@edwards.edwards_neg())
}

///|
/// EC/edwards448.ml:12
fn step_4() -> Unit {
  @computegroup.add_curveadd(@edwards.edwards_add())
}

///|
/// p_448
fn step_5() -> Unit raise {
  p_448_c.set(@define.define_(@term_syntax.parse_term("(p_448 : Num) == 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018365439")))
}

///|
let p_448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("p_448")

///|
/// `p_448`
pub fn p_448() -> @kernel.Thm {
  p_448_c.get()
}

///|
/// n_448
fn step_6() -> Unit raise {
  n_448_c.set(@define.define_(@term_syntax.parse_term("(n_448 : Num) == 181709681073901722637330951972001133588410340171829515070372549795146003961539585716195755291692375963310293709091662304773755859649779")))
}

///|
let n_448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("n_448")

///|
/// `n_448`
pub fn n_448() -> @kernel.Thm {
  n_448_c.get()
}

///|
/// e_448
fn step_7() -> Unit raise {
  e_448_c.set(@define.define_(@term_syntax.parse_term("(e_448 : Num) == 1")))
}

///|
let e_448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("e_448")

///|
/// `e_448`
pub fn e_448() -> @kernel.Thm {
  e_448_c.get()
}

///|
/// d_448
fn step_8() -> Unit raise {
  d_448_c.set(@define.define_(@term_syntax.parse_term("(d_448 : Num) == 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018326358")))
}

///|
let d_448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("d_448")

///|
/// `d_448`
pub fn d_448() -> @kernel.Thm {
  d_448_c.get()
}

///|
/// E_448
fn step_9() -> Unit raise {
  e_448_v1_c.set(@define.define_(@term_syntax.parse_term("(E_448 : (Int, Int)) == (int_of_num(484559149530404593699549205258669689569094240458212040187660132787056912146709081364401144455726350866276831544947397859048262938744149), int_of_num(494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069))")))
}

///|
let e_448_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("E_448")

///|
/// `E_448`
pub fn e_448_v1() -> @kernel.Thm {
  e_448_v1_c.get()
}

///|
/// EE_448
fn step_10() -> Unit raise {
  ee_448_c.set(@define.define_(@term_syntax.parse_term("(EE_448 : (Int, Int)) == (int_of_num(494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069), int_of_num(242279574765202296849774602629334844784547120229106020093830066393555416020021691321995239242950195063812052916896239502005235079621290))")))
}

///|
let ee_448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EE_448")

///|
/// `EE_448`
pub fn ee_448() -> @kernel.Thm {
  ee_448_c.get()
}

///|
/// F_448
fn step_11() -> Unit raise {
  f_448_c.set(@define.define_(@term_syntax.parse_term("(F_448 : (Int, Int)) == (int_of_num(224580040295924300187604334099896036246789641632564134246125461686950415467406032909029192869357953282578032075146446173674602635247710), int_of_num(298819210078481492676017930443930673437544040154080242095928241372331506189835876003536878655418784733982303233503462500531545062832660))")))
}

///|
let f_448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("F_448")

///|
/// `F_448`
pub fn f_448() -> @kernel.Thm {
  f_448_c.get()
}

///|
/// H_448
fn step_12() -> Unit raise {
  h_448_c.set(@define.define_(@term_syntax.parse_term("(H_448 : (Int, Int)) == (int_of_num(117812161263436946737282484343310064665180535357016373416879082147939404277809514858788439644911793978499419995990477371552926308078495), int_of_num(19))")))
}

///|
let h_448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("H_448")

///|
/// `H_448`
pub fn h_448() -> @kernel.Thm {
  h_448_c.get()
}

///|
/// P_448
fn step_13() -> Unit raise {
  let t1 = @tactics.then_tac(@simp.rewrite_tac(@list.List([p_448()])), @int.arith_tac)
  p_448_v1_c.set(@tactics.prove(@term_syntax.parse_term("p_448 == EXP(2, 448) - EXP(2, 224) - 1"), t1))
}

///|
let p_448_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("P_448")

///|
/// `P_448`
pub fn p_448_v1() -> @kernel.Thm {
  p_448_v1_c.get()
}

///|
/// N_448
fn step_14() -> Unit raise {
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([n_448()])), @int.arith_tac)
  n_448_v1_c.set(@tactics.prove(@term_syntax.parse_term("n_448 == EXP(2, 446) - 13818066809895115352007386748515426880336692474882178609894547503885"), t2))
}

///|
let n_448_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("N_448")

///|
/// `N_448`
pub fn n_448_v1() -> @kernel.Thm {
  n_448_v1_c.get()
}

///|
/// PRIME_P448
fn step_15() -> Unit raise {
  let t6 = (fn(x3 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4 = @tactics.conv_tac(x3)
    fn(x5 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4(x5)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "29", "31", "37", "41", "43", "59", "61", "67", "109", "137", "149", "151", "197", "223", "229", "271", "443", "463", "593", "613", "641", "727", "1481", "1549", "1979", "2437", "2531", "2683", "2963", "6197", "9749", "17449", "18287", "47497", "116989", "189989", "196687", "217003", "379979", "411743", "1466449", "1609403", "2916841", "6700417", "36753053", "1255525949", "1335912079", "1764234391", "3402277943", "32061889897", "25136521679249", "97859369123353", "34741861125639557", "36131535570665139281", "1469495262398780123809", "167773885276849215533569", "596242599987116128415063", "37414057161322375957408148834323969"])))
  let t7 = @tactics.then_tac(@simp.rewrite_tac(@list.List([p_448()])), t6)
  prime_p448_c.set(@tactics.prove(@term_syntax.parse_term("prime(p_448)"), t7))
}

///|
let prime_p448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_P448")

///|
/// `PRIME_P448`
pub fn prime_p448() -> @kernel.Thm {
  prime_p448_c.get()
}

///|
/// PRIME_N448
fn step_16() -> Unit raise {
  let t11 = (fn(x8 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s9 = @tactics.conv_tac(x8)
    fn(x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s9(x10)
    }
  })(@pocklington.prime_rule(@list.List(["2", "3", "5", "7", "11", "13", "17", "19", "23", "31", "41", "43", "53", "61", "67", "71", "79", "83", "89", "97", "101", "113", "137", "167", "173", "179", "193", "197", "311", "337", "347", "373", "431", "691", "821", "991", "1609", "1933", "2239", "3217", "3449", "4051", "6577", "14221", "16657", "34483", "41389", "51473", "64817", "74551", "142211", "227393", "766223", "816763", "894613", "3009341", "3578453", "4847597", "7156907", "9801157", "15643211", "35796097", "47840521", "671065561", "765448337", "8464734851", "342682509629", "95024118539459", "760192948315673", "2746144996771313789", "163131120638915058577002756917", "929098197455246849020086750707", "6730519843040614479184435237013", "3591893631361984318311655378233263", "392279121964710096549298451519713063", "547972593843380542316719287015009101629889568888367769396279985548530313239"])))
  let t12 = @tactics.then_tac(@simp.rewrite_tac(@list.List([n_448()])), t11)
  prime_n448_c.set(@tactics.prove(@term_syntax.parse_term("prime(n_448)"), t12))
}

///|
let prime_n448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_N448")

///|
/// `PRIME_N448`
pub fn prime_n448() -> @kernel.Thm {
  prime_n448_c.get()
}

///|
/// edwards448_group
fn step_17() -> Unit raise {
  edwards448_group_c.set(@define.define_(@term_syntax.parse_term("(edwards448_group : Group[(Int, Int)]) == edwards_group((integer_mod_ring(p_448), int_of_num(e_448), int_of_num(d_448)))")))
}

///|
let edwards448_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edwards448_group")

///|
/// `edwards448_group`
pub fn edwards448_group() -> @kernel.Thm {
  edwards448_group_c.get()
}

///|
/// EDWARDS_NONSINGULAR_448
fn step_18() -> Unit raise {
  let t19 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t18 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.exp_mod_conv))
  let t17 = @simp.rewrite_tac(@list.List([@int.cong_v1()]))
  let t16 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@equal.orelsec(@calc_num.num_sub_conv, @calc_num.num_div_conv), @prime.divides_conv)))
  let t15 = @simp.simp_tac(@list.List([@primitive.euler_criterion(), @simp.rewrite_rule(@list.List([p_448()]))(prime_p448())]))
  let t14 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t13 = @simp.simp_tac(@list.List([@ringtheory.integer_mod_ring_v1(), @int.int_of_num_eq(), e_448(), d_448(), p_448()]))
  let t20 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@edwards.edwards_nonsingular(), @misc.integer_mod_ring_root_exists()])), t13), t14), t15), t16), t17), t18), t19)
  edwards_nonsingular_448_c.set(@tactics.prove(@term_syntax.parse_term("edwards_nonsingular((integer_mod_ring(p_448), int_of_num(e_448), int_of_num(d_448)))"), t20))
}

///|
let edwards_nonsingular_448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS_NONSINGULAR_448")

///|
/// `EDWARDS_NONSINGULAR_448`
pub fn edwards_nonsingular_448() -> @kernel.Thm {
  edwards_nonsingular_448_c.get()
}

///|
/// EDWARDS448_GROUP
fn step_19() -> Unit raise {
  let t26 = @tactics.conv_tac(@int.int_reduce_conv)
  let t25 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier()]))
  let t24 = @simp.rewrite_tac(@list.List([e_448(), d_448(), p_448()]))
  let t23 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), prime_p448()]))
  let t22 = @simp.rewrite_tac(@list.List([edwards_nonsingular_448()]))
  let t21 = @tactics.match_mp_tac(@edwards.edwards_group_v1())
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([edwards448_group()])), t21), t22), t23), t24), t25), t26)
  edwards448_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("group_carrier(edwards448_group) == edwards_curve((integer_mod_ring(p_448), int_of_num(e_448), int_of_num(d_448))) && group_id(edwards448_group) == edwards_0((integer_mod_ring(p_448), int_of_num(e_448), int_of_num(d_448))) && group_inv(edwards448_group) == edwards_neg((integer_mod_ring(p_448), int_of_num(e_448), int_of_num(d_448))) && group_mul(edwards448_group) == edwards_add((integer_mod_ring(p_448), int_of_num(e_448), int_of_num(d_448)))"), t27))
}

///|
let edwards448_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS448_GROUP")

///|
/// `EDWARDS448_GROUP`
pub fn edwards448_group_v1() -> @kernel.Thm {
  edwards448_group_v1_c.get()
}

///|
/// EC/edwards448.ml:127
fn step_20() -> Unit raise {
  @computegroup.add_ecgroup(@list.List([e_448(), d_448(), p_448()]), edwards448_group_v1())
}

///|
/// FINITE_GROUP_CARRIER_EDWARDS448
fn step_21() -> Unit raise {
  let t31 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t30 = @simp.rewrite_tac(@list.List([p_448()]))
  let t29 = @simp.rewrite_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.field_integer_mod_ring(), prime_p448()]))
  let t28 = @tactics.match_mp_tac(@edwards.finite_edwards_curve())
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([edwards448_group_v1()])), t28), t29), t30), t31)
  finite_group_carrier_edwards448_c.set(@tactics.prove(@term_syntax.parse_term("FINITE(group_carrier(edwards448_group))"), t32))
}

///|
let finite_group_carrier_edwards448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_GROUP_CARRIER_EDWARDS448")

///|
/// `FINITE_GROUP_CARRIER_EDWARDS448`
pub fn finite_group_carrier_edwards448() -> @kernel.Thm {
  finite_group_carrier_edwards448_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_EDWARDS448
fn step_22() -> Unit raise {
  let t33 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t34 = @tactics.then_tac(@simp.rewrite_tac(@list.List([e_448_v1()])), t33)
  generator_in_group_carrier_edwards448_c.set(@tactics.prove(@term_syntax.parse_term("IN(E_448, group_carrier(edwards448_group))"), t34))
}

///|
let generator_in_group_carrier_edwards448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_EDWARDS448")

///|
/// `GENERATOR_IN_GROUP_CARRIER_EDWARDS448`
pub fn generator_in_group_carrier_edwards448() -> @kernel.Thm {
  generator_in_group_carrier_edwards448_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_EDWARDS448_E448
fn step_23() -> Unit raise {
  let t39 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t38 = @tactics.conv_tac(@int.int_reduce_conv)
  let t37 = @simp.rewrite_tac(@list.List([n_448(), p_448()]))
  let t36 = @simp.rewrite_tac(@list.List([@edwards.edwards_0(), @pair.pair_eq(), @ringtheory.integer_mod_ring_v1()]))
  let t35 = @simp.rewrite_tac(@list.List([e_448_v1(), @lib.el(1, @bool.conjuncts_rule(edwards448_group_v1()))]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_edwards448(), prime_n448()])), t35), t36), t37), t38), t39), @tactics.refl_tac)
  group_element_order_edwards448_e448_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(edwards448_group, E_448) == n_448"), t40))
}

///|
let group_element_order_edwards448_e448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_EDWARDS448_E448")

///|
/// `GROUP_ELEMENT_ORDER_EDWARDS448_E448`
pub fn group_element_order_edwards448_e448() -> @kernel.Thm {
  group_element_order_edwards448_e448_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_F448
fn step_24() -> Unit raise {
  let t41 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t42 = @tactics.then_tac(@simp.rewrite_tac(@list.List([f_448()])), t41)
  generator_in_group_carrier_f448_c.set(@tactics.prove(@term_syntax.parse_term("IN(F_448, group_carrier(edwards448_group))"), t42))
}

///|
let generator_in_group_carrier_f448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_F448")

///|
/// `GENERATOR_IN_GROUP_CARRIER_F448`
pub fn generator_in_group_carrier_f448() -> @kernel.Thm {
  generator_in_group_carrier_f448_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_EDWARDS448_F448
fn step_25() -> Unit raise {
  let t47 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t46 = @tactics.conv_tac(@int.int_reduce_conv)
  let t45 = @simp.rewrite_tac(@list.List([n_448(), p_448()]))
  let t44 = @simp.rewrite_tac(@list.List([@edwards.edwards_0(), @pair.pair_eq(), @ringtheory.integer_mod_ring_v1()]))
  let t43 = @simp.rewrite_tac(@list.List([f_448(), @lib.el(1, @bool.conjuncts_rule(edwards448_group_v1()))]))
  let t48 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_f448(), prime_n448()])), t43), t44), t45), t46), t47), @tactics.refl_tac)
  group_element_order_edwards448_f448_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(edwards448_group, F_448) == n_448"), t48))
}

///|
let group_element_order_edwards448_f448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_EDWARDS448_F448")

///|
/// `GROUP_ELEMENT_ORDER_EDWARDS448_F448`
pub fn group_element_order_edwards448_f448() -> @kernel.Thm {
  group_element_order_edwards448_f448_c.get()
}

///|
/// GENERATOR_IN_GROUP_CARRIER_H448
fn step_26() -> Unit raise {
  let t49 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t50 = @tactics.then_tac(@simp.rewrite_tac(@list.List([h_448()])), t49)
  generator_in_group_carrier_h448_c.set(@tactics.prove(@term_syntax.parse_term("IN(H_448, group_carrier(edwards448_group))"), t50))
}

///|
let generator_in_group_carrier_h448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATOR_IN_GROUP_CARRIER_H448")

///|
/// `GENERATOR_IN_GROUP_CARRIER_H448`
pub fn generator_in_group_carrier_h448() -> @kernel.Thm {
  generator_in_group_carrier_h448_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_EDWARDS448_H448
fn step_27() -> Unit raise {
  let t55 = @tactics.conv_tac(@equal.land_conv(@computegroup.ecgroup_pow_conv))
  let t54 = @tactics.conv_tac(@int.int_reduce_conv)
  let t53 = @simp.rewrite_tac(@list.List([n_448(), p_448()]))
  let t52 = @simp.rewrite_tac(@list.List([@edwards.edwards_0(), @pair.pair_eq(), @ringtheory.integer_mod_ring_v1()]))
  let t51 = @simp.rewrite_tac(@list.List([h_448(), @lib.el(1, @bool.conjuncts_rule(edwards448_group_v1()))]))
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.group_element_order_unique_prime(), generator_in_group_carrier_h448(), prime_n448()])), t51), t52), t53), t54), t55), @tactics.refl_tac)
  group_element_order_edwards448_h448_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(edwards448_group, H_448) == n_448"), t56))
}

///|
let group_element_order_edwards448_h448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_EDWARDS448_H448")

///|
/// `GROUP_ELEMENT_ORDER_EDWARDS448_H448`
pub fn group_element_order_edwards448_h448() -> @kernel.Thm {
  group_element_order_edwards448_h448_c.get()
}

///|
/// EDWARDS448_ORDER_1
fn step_28() -> Unit raise {
  let t64 = @tactics.conv_tac(@int.int_reduce_conv)
  let t63 = @simp.rewrite_tac(@list.List([p_448(), @pair.pair_eq()]))
  let t62 = @simp.rewrite_tac(@list.List([edwards448_group_v1(), @edwards.edwards_0(), @ringtheory.integer_mod_ring_clauses()]))
  let t61 = @simp.rewrite_tac(@list.List([@grouptheory.group_element_order_eq_1(), @grouptheory.group_id_v1()]))
  let t60 = @tactics.exists_tac(@term_syntax.parse_term("group_id(edwards448_group)"))
  let t59 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("∀ a' : _, IN(a', (G : (_) -> Bool)) && (IN((x : _), G) → (P : (_) -> Bool)(x) == (x == a')) && a' == (a : _) → (IN(x, G) && P(x)) == (x == a)")))
  let t57 = @term_syntax.parse_term("(y : Int)")
  let t58 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Int)"), t57]))
  let t65 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @pair.forall_pair_thm(), @sets.in_elim_thm(), @sets.in_sing()])), t58), t59), t60), t61), t62), t63), t64)
  edwards448_order_1_c.set(@tactics.prove(@term_syntax.parse_term("{(p : (Int, Int)) | IN(p, group_carrier(edwards448_group)) && group_element_order(edwards448_group, p) == 1} == {(int_of_num(0), int_of_num(1))}"), t65))
}

///|
let edwards448_order_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS448_ORDER_1")

///|
/// `EDWARDS448_ORDER_1`
pub fn edwards448_order_1() -> @kernel.Thm {
  edwards448_order_1_c.get()
}

///|
/// EDWARDS448_ORDER_2
fn step_29() -> Unit raise {
  let t95 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@ringtheory.integer_mod_ring_red_conv, @int.int_red_conv)))
  let t94 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), p_448()]))
  let t92 = @tactics.disch_then(fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s90 = @tactics.subst1_tac(x89)
    fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s90(x91)
    }
  })
  let t88 = @tactics.conv_tac(@int.int_reduce_conv)
  let t87 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier()]))
  let t86 = @simp.rewrite_tac(@list.List([e_448(), d_448(), p_448(), @equal.gsym(@int.int_of_num_eq())]))
  let t85 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(edwards448_group()), @ringtheory.integer_mod_ring_char()]))
  let t84 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), prime_p448()]))
  let t93 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([edwards_nonsingular_448()])), t84), t85), t86), t87), t88), t92])
  let t78 = @drule.part_match(fn(x77 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x77))
  }, @edwards.edwards_group_element_order_eq_2())
  let t73 = @simp.rewrite_tac(@list.List([edwards448_group()]))
  let t71 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@ringtheory.integer_mod_ring_red_conv, @int.int_red_conv)))
  let t70 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier(), p_448(), d_448()]))
  let t69 = @simp.rewrite_tac(@list.List([@edwards.edwards_curve()]))
  let t72 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([edwards448_group_v1(), @sets.in_()])), t69), t70), t71), @tactics.disch_tac])
  let t68 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("IN((a : _), (G : (_) -> Bool)) && (IN((x : _), G) → (P : (_) -> Bool)(x) == (x == a)) → (IN(x, G) && P(x)) == (x == a)")))
  let t66 = @term_syntax.parse_term("(y : Int)")
  let t67 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Int)"), t66]))
  let t96 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @pair.forall_pair_thm(), @sets.in_elim_thm(), @sets.in_sing()])), t67), t68), @tactics.conj_tac), t72), t73), fn(x83 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x82 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x80 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x79 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s75 = @tactics.mp_tac(x74)
            fn(x76 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s75(x76)
            }
          })(t78(x79))
        })(@equal.lhand(x80))
      })((fn(x81 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x81.1
      })(x82))
    })(x83)(x83)
  }), @tactics.ants_tac), t93), @tactics.ap_term_tac), t94), t95)
  edwards448_order_2_c.set(@tactics.prove(@term_syntax.parse_term("{(p : (Int, Int)) | IN(p, group_carrier(edwards448_group)) && group_element_order(edwards448_group, p) == 2} == {(int_of_num(0), int_of_num(p_448) - int_of_num(1))}"), t96))
}

///|
let edwards448_order_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS448_ORDER_2")

///|
/// `EDWARDS448_ORDER_2`
pub fn edwards448_order_2() -> @kernel.Thm {
  edwards448_order_2_c.get()
}

///|
/// EDWARDS448_ORDER_4
fn step_30() -> Unit raise {
  let t122 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@ringtheory.integer_mod_ring_red_conv, @int.int_red_conv)))
  let t121 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), p_448()]))
  let t119 = @tactics.disch_then(fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s117 = @tactics.subst1_tac(x116)
    fn(x118 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s117(x118)
    }
  })
  let t115 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@ringtheory.integer_mod_ring_red_conv, @int.int_red_conv)))
  let t114 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier()]))
  let t113 = @simp.rewrite_tac(@list.List([e_448(), d_448(), p_448(), @equal.gsym(@int.int_of_num_eq())]))
  let t112 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(edwards448_group()), @ringtheory.integer_mod_ring_char()]))
  let t111 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), prime_p448()]))
  let t120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([edwards_nonsingular_448()])), t111), t112), t113), t114), t115), t119])
  let t106 = @term_syntax.parse_term("((x : Int), (y : Int))")
  let t107 = @term_syntax.parse_term("int_of_num(1)")
  let t108 = @term_syntax.parse_term("int_of_num(d_448)")
  let t109 = @term_syntax.parse_term("int_of_num(e_448)")
  let t110 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("integer_mod_ring(p_448)"), t109, t108, t107, t106]), @edwards.edwards_group_element_order_eq_4()))
  let t105 = @simp.rewrite_tac(@list.List([edwards448_group()]))
  let t103 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@ringtheory.integer_mod_ring_red_conv, @int.int_red_conv)))
  let t102 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier(), p_448(), d_448(), e_448()]))
  let t101 = @simp.rewrite_tac(@list.List([@edwards.edwards_curve()]))
  let t104 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([edwards448_group_v1(), @sets.in_()])), t101), t102), t103), @tactics.disch_tac])
  let t100 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(IN((a : _), (G : (_) -> Bool)) && IN((b : _), G)) && (IN((x : _), G) → (P : (_) -> Bool)(x) == (x == a || x == b)) → (IN(x, G) && P(x)) == (x == a || x == b)")))
  let t98 = @term_syntax.parse_term("(y : Int)")
  let t99 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Int)"), t98]))
  let t97 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t123 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @pair.forall_pair_thm(), @sets.in_elim_thm()])), t97), t99), t100), @tactics.conj_tac), t104), t105), t110), @tactics.ants_tac), t120), @tactics.binop_tac), @tactics.ap_term_tac), t121), t122)
  edwards448_order_4_c.set(@tactics.prove(@term_syntax.parse_term("{(p : (Int, Int)) | IN(p, group_carrier(edwards448_group)) && group_element_order(edwards448_group, p) == 4} == {(int_of_num(1), int_of_num(0)), (int_of_num(p_448) - int_of_num(1), int_of_num(0))}"), t123))
}

///|
let edwards448_order_4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS448_ORDER_4")

///|
/// `EDWARDS448_ORDER_4`
pub fn edwards448_order_4() -> @kernel.Thm {
  edwards448_order_4_c.get()
}

///|
/// EDWARDS448_ORDER_8
fn step_31() -> Unit raise {
  let t179 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t178 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.exp_mod_conv))
  let t177 = @simp.rewrite_tac(@list.List([@int.cong_v1()]))
  let t176 = @tactics.conv_tac(@equal.depth_conv(@equal.orelsec(@equal.orelsec(@calc_num.num_sub_conv, @calc_num.num_div_conv), @prime.divides_conv)))
  let t175 = @simp.simp_tac(@list.List([@primitive.euler_criterion(), @simp.rewrite_rule(@list.List([p_448()]))(prime_p448())]))
  let t174 = @simp.rewrite_tac(@list.List([@int.int_of_num_clauses(), @equal.gsym(@int.num_congruent())]))
  let t173 = @tactics.conv_tac(@int.int_reduce_conv)
  let t172 = @simp.rewrite_tac(@list.List([p_448(), d_448()]))
  let t171 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.not_exists_thm())]))
  let t170 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_forall_abs())]))
  let t168 = @term_syntax.parse_term("(w : Int)")
  let t169 = @tactics.spec_tac(@term_syntax.parse_term("pow(int_of_num(d_448), 2) * (z : Int) + (int_of_num(d_448) - int_of_num(2))"), t168)
  let t167 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@int.int_pow2_abs())]))
  let t166 = @simp.rewrite_tac(@list.List([]))
  let t163 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq(int_of_num(4) * (z : Int), pow(int_of_num(1) + (d : Int) * z, 2), mod((p : Int))) → op_eq_eq(pow(pow(d, 2) * z + (d - int_of_num(2)), 2), int_of_num(4) * (p + (int_of_num(1) - d)), mod(p))")))
  let t165 = @tactics.disch_then(fn(x164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x160 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s161 = @tactics.mp_tac(x160)
      fn(x162 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s161(x162)
      }
    })(t163(x164))
  })
  let t159 = @simp.rewrite_tac(@list.List([@equal.gsym(d_448())]))
  let t158 = @tactics.conv_tac(@int.int_reduce_conv)
  let t157 = @simp.rewrite_tac(@list.List([e_448(), d_448(), @int.int_mul_assoc()]))
  let t156 = @simp.abbrev_tac(@term_syntax.parse_term("(z : Int) == pow((x : Int), 4)"))
  let t155 = @simp.rewrite_tac(@list.List([@int.int_rem_eq()]))
  let t154 = @tactics.disch_then(fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s151 = @tactics.mp_tac(x150)
      fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s151(x152)
      }
    })(@bool.conjunct2(x153))
  })
  let t149 = @tactics.conv_tac(@int.int_rem_down_conv)
  let t148 = @simp.rewrite_tac(@list.List([@ringtheory.integer_mod_ring_clauses()]))
  let t146 = @tactics.disch_then(fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s144 = @tactics.subst1_tac(x143)
    fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s144(x145)
    }
  })
  let t142 = @tactics.conv_tac(@int.int_reduce_conv)
  let t141 = @simp.rewrite_tac(@list.List([@ringtheory.in_integer_mod_ring_carrier()]))
  let t140 = @simp.rewrite_tac(@list.List([e_448(), d_448(), p_448(), @equal.gsym(@int.int_of_num_eq())]))
  let t139 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(edwards448_group()), @ringtheory.integer_mod_ring_char()]))
  let t138 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), prime_p448()]))
  let t147 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([edwards_nonsingular_448()])), t138), t139), t140), t141), t142), t146])
  let t132 = @drule.part_match(fn(x131 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x131))
  }, @edwards.edwards_group_element_order_eq_8_equiv())
  let t127 = @simp.rewrite_tac(@list.List([edwards448_group()]))
  let t126 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (p → !q)"))]))
  let t124 = @term_syntax.parse_term("(y : Int)")
  let t125 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Int)"), t124]))
  let t180 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @pair.forall_pair_thm(), @sets.in_elim_thm(), @sets.not_in_empty()])), t125), t126), @tactics.disch_tac), t127), fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x136 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x134 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x133 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s129 = @tactics.mp_tac(x128)
            fn(x130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s129(x130)
            }
          })(t132(x133))
        })(@kernel.rand(x134))
      })((fn(x135 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x135.1
      })(x136))
    })(x137)(x137)
  }), @tactics.ants_tac), t147), t148), t149), t154), t155), t156), t157), t158), t159), t165), t166), t167), t169), t170), t171), t172), t173), t174), t175), t176), t177), t178), t179)
  edwards448_order_8_c.set(@tactics.prove(@term_syntax.parse_term("{(p : (Int, Int)) | IN(p, group_carrier(edwards448_group)) && group_element_order(edwards448_group, p) == 8} == {}"), t180))
}

///|
let edwards448_order_8_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EDWARDS448_ORDER_8")

///|
/// `EDWARDS448_ORDER_8`
pub fn edwards448_order_8() -> @kernel.Thm {
  edwards448_order_8_c.get()
}

///|
/// FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS448
fn step_32() -> Unit raise {
  let t181 = @tactics.conv_tac(@computegroup.ecgroup_carrier_conv)
  let t182 = @tactics.then_tac(@simp.rewrite_tac(@list.List([ee_448()])), t181)
  fullgenerator_in_group_carrier_edwards448_c.set(@tactics.prove(@term_syntax.parse_term("IN(EE_448, group_carrier(edwards448_group))"), t182))
}

///|
let fullgenerator_in_group_carrier_edwards448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS448")

///|
/// `FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS448`
pub fn fullgenerator_in_group_carrier_edwards448() -> @kernel.Thm {
  fullgenerator_in_group_carrier_edwards448_c.get()
}

///|
/// GROUP_ELEMENT_ORDER_EDWARDS448_EE448
fn step_33() -> Unit raise {
  let t209 = @tactics.conv_tac(@prime.coprime_conv)
  let t210 = @tactics.then_tac(@simp.rewrite_tac(@list.List([n_448()])), t209)
  let t208 = @tactics.conv_tac(@equal.binop_conv(@computegroup.ecgroup_mul_conv))
  let t207 = @simp.rewrite_tac(@list.List([e_448_v1()]))
  let t211 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t207), t208), @tactics.refl_tac), t210])
  let t206 = @simp.rewrite_tac(@list.List([generator_in_group_carrier_edwards448()]))
  let t205 = @tactics.disch_then(@tactics.match_mp_tac)
  let t204 = @simp.asm_rewrite_tac(@list.List([group_element_order_edwards448_e448()]))
  let t198 = @drule.part_match(fn(x197 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x197))
  }, @grouptheory.group_element_order_mul_eq())
  let t192 = @tactics.conv_tac(@equal.rand_conv(@computegroup.ecgroup_mul_conv))
  let t191 = @simp.rewrite_tac(@list.List([e_448_v1(), ee_448()]))
  let t193 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t191), t192), @tactics.refl_tac), @tactics.all_tac])
  let t190 = @tactics.subgoal_then(@term_syntax.parse_term("EE_448 == group_mul(edwards448_group, (h : (Int, Int)), E_448)"), fn(x187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s188 = @tactics.subst1_tac(x187)
    fn(x189 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s188(x189)
    }
  })
  let t185 = @simp.rewrite_tac(@list.List([edwards448_order_4(), @sets.in_insert()]))
  let t184 = @simp.expand_tac("h")
  let t186 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(IN((h : _), (s : (_) -> Bool)) && (P : (_) -> Bool)(h)) == IN(h, {(x : _) | IN(x, s) && P(x)})"))])), t184), t185), @tactics.all_tac])
  let t183 = @tactics.subgoal_then(@term_syntax.parse_term("IN((h : (Int, Int)), group_carrier(edwards448_group)) && group_element_order(edwards448_group, h) == 4"), @tactics.strip_assume_tac)
  let t212 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(h : (Int, Int)) == (int_of_num(1), int_of_num(0))")), t183), t186), t190), t193), fn(x203 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x200 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x199 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s195 = @tactics.mp_tac(x194)
            fn(x196 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s195(x196)
            }
          })(t198(x199))
        })(@equal.lhand(x200))
      })((fn(x201 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x201.1
      })(x202))
    })(x203)(x203)
  }), t204), t205), t206), @tactics.conj_tac), t211)
  group_element_order_edwards448_ee448_c.set(@tactics.prove(@term_syntax.parse_term("group_element_order(edwards448_group, EE_448) == 4 * n_448"), t212))
}

///|
let group_element_order_edwards448_ee448_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ELEMENT_ORDER_EDWARDS448_EE448")

///|
/// `GROUP_ELEMENT_ORDER_EDWARDS448_EE448`
pub fn group_element_order_edwards448_ee448() -> @kernel.Thm {
  group_element_order_edwards448_ee448_c.get()
}

///|
/// SIZE_EDWARDS448_GROUP
fn step_34() -> Unit raise {
  let t278 = @simp.simp_tac(@list.List([@ringtheory.finite_integer_mod_ring(), @ringtheory.card_integer_mod_ring(), @ringtheory.in_integer_mod_ring_carrier(), n_448(), p_448(), d_448(), @ringtheory.integer_mod_ring_v1(), e_448(), @int.int_of_num_clauses(), @calc_num.arith_eq()]))
  let t277 = @simp.rewrite_tac(@list.List([@ringtheory.field_integer_mod_ring(), prime_p448()]))
  let t276 = @simp.rewrite_tac(@list.List([edwards_nonsingular_448()]))
  let t270 = @drule.part_match(fn(x269 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x269))
  }, @edwards.card_bound_edwards_curve())
  let t265 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(n_448()), edwards448_group_v1()]))
  let t264 = @simp.rewrite_tac(@list.List([n_448()]))
  let t279 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) * 3 <= n * (d : Num) && (s : Num) < 3 * n → s == n * d → (u : Num) == (v : Num)"))), t264), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t265), fn(x275 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x274 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x272 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x271 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x266 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s267 = @tactics.mp_tac(x266)
            fn(x268 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s267(x268)
            }
          })(t270(x271))
        })(@equal.lhand(x272))
      })((fn(x273 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x273.1
      })(x274))
    })(x275)(x275)
  }), t276), t277), t278), @int.arith_tac)
  let t263 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t260 = @drule.match_mp(@grouptheory.subgroup_of_imp_subset())
  let t262 = @tactics.first_x_assum(fn(x261 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x257 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s258 = @tactics.mp_tac(x257)
      fn(x259 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s258(x259)
      }
    })(t260(x261))
  })
  let t256 = @simp.rewrite_tac(@list.List([edwards448_order_1(), edwards448_order_2(), edwards448_order_4(), edwards448_order_8()]))
  let t255 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("IN((x : _), group_carrier((G : Group[_]))) && SUBSET({(y : _) | IN(y, group_carrier(G)) && group_element_order(G, y) == (n : Num)}, (s : (_) -> Bool)) → group_element_order(G, x) == n → IN(x, s)")))
  let t254 = @tactics.repeat_tac(@tactics.conj_tac)
  let t253 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t252 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t251 = @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t250 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((i : Num) <= 3) == (i < 4)")), @theorems.left_imp_exists_thm()]))
  let t249 = @simp.simp_tac(@list.List([@equal.gsym(@calc_num.num_reduce_conv(@term_syntax.parse_term("EXP(2, 3)"))), @prime.divides_primepow(), @prime.prime_2()]))
  let t248 = @simp.rewrite_tac(@list.List([@grouptheory.group_element_order_subgroup_generated()]))
  let t247 = @simp.asm_simp_tac(@list.List([@grouptheory.finite_subgroup_generated(), finite_group_carrier_edwards448(), @grouptheory.carrier_subgroup_generated_subgroup()]))
  let t245 = @term_syntax.parse_term("(p : (Int, Int))")
  let t246 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("subgroup_generated(edwards448_group, (h : ((Int, Int)) -> Bool))"), t245]), @grouptheory.group_element_order_divides_group_order()))
  let t244 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Int, Int))"))
  let t243 = @simp.rewrite_tac(@list.List([@sets.subset()]))
  let t241 = @tactics.then_tac(@simp.simp_tac(@list.List([@sets.card_clauses(), @sets.finite_insert(), @sets.finite_empty()])), @int.arith_tac)
  let t240 = @simp.rewrite_tac(@list.List([@sets.finite_insert(), @sets.finite_empty()]))
  let t242 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@sets.card_subset()), t240), t241])
  let t238 = @term_syntax.parse_term("CARD({(int_of_num(0), int_of_num(1)), (int_of_num(0), int_of_num(p_448) - int_of_num(1)), (int_of_num(1), int_of_num(0)), (int_of_num(p_448) - int_of_num(1), int_of_num(0))})")
  let t239 = @tactics.trans_tac(@arith.le_trans())(t238)
  let t237 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac)])
  let t236 = @tactics.subgoal_then(@term_syntax.parse_term("CARD((h : ((Int, Int)) -> Bool)) <= 4"), fn(x233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s234 = @tactics.mp_tac(x233)
    fn(x235 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s234(x235)
    }
  })
  let t232 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : ((Int, Int)) -> Bool)"))(@tactics.strip_assume_tac))
  let t231 = @simp.rewrite_tac(@list.List([]))
  let t230 = @tactics.conv_tac(@equal.land_conv(@prime.divides_conv))
  let t229 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t228 = @simp.rewrite_tac(@list.List([n_448()]))
  let t227 = @simp.asm_rewrite_tac(@list.List([finite_group_carrier_edwards448(), @prime.prime_2(), @class.not_imp()]))
  let t224 = @term_syntax.parse_term("3")
  let t225 = @term_syntax.parse_term("2")
  let t226 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("edwards448_group"), t225, t224]), @grouptheory.sylow_theorem()))
  let t280 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((s : Num) == 8 * (n : Num)) → s == 4 * n * 2 → (u : Num) == (v : Num)"))), @tactics.disch_tac), t226), t227), t228), t229), t230), t231), t232), t236), t237), t239), @tactics.conj_tac), t242), t243), t244), @tactics.disch_tac), t246), t247), t248), t249), t250), t251), t252), t253), t254), t255), t256), t262), t263), t279])
  let t223 = @simp.asm_rewrite_tac(@list.List([]))
  let t222 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 2"))
  let t221 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses()]))
  let t220 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 1"))
  let t219 = @simp.asm_simp_tac(@list.List([@sets.card_eq_0(), @arith.mult_clauses(), @grouptheory.group_carrier_nonempty(), finite_group_carrier_edwards448()]))
  let t218 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 0"))
  let t217 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t216 = @simp.rewrite_tac(@list.List([@int.divides(), @theorems.left_imp_exists_thm(), group_element_order_edwards448_ee448()]))
  let t215 = @simp.rewrite_tac(@list.List([finite_group_carrier_edwards448(), fullgenerator_in_group_carrier_edwards448()]))
  let t213 = @term_syntax.parse_term("EE_448")
  let t214 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("edwards448_group"), t213]), @grouptheory.group_element_order_divides_group_order()))
  let t281 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.has_size(), finite_group_carrier_edwards448()])), t214), t215), t216), t217), t218), t219), t220), t221), t222), t223), t280)
  size_edwards448_group_c.set(@tactics.prove(@term_syntax.parse_term("HAS_SIZE(group_carrier(edwards448_group), 4 * n_448)"), t281))
}

///|
let size_edwards448_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIZE_EDWARDS448_GROUP")

///|
/// `SIZE_EDWARDS448_GROUP`
pub fn size_edwards448_group() -> @kernel.Thm {
  size_edwards448_group_c.get()
}

///|
/// GENERATED_EDWARDS448_GROUP
fn step_35() -> Unit raise {
  let t282 = @simp.rewrite_tac(@list.List([group_element_order_edwards448_ee448(), @simp.rewrite_rule(@list.List([@sets.has_size()]))(size_edwards448_group())]))
  let t283 = @tactics.then_tac(@simp.simp_tac(@list.List([@grouptheory.subgroup_generated_element_order(), fullgenerator_in_group_carrier_edwards448(), finite_group_carrier_edwards448()])), t282)
  generated_edwards448_group_c.set(@tactics.prove(@term_syntax.parse_term("subgroup_generated(edwards448_group, {EE_448}) == edwards448_group"), t283))
}

///|
let generated_edwards448_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GENERATED_EDWARDS448_GROUP")

///|
/// `GENERATED_EDWARDS448_GROUP`
pub fn generated_edwards448_group() -> @kernel.Thm {
  generated_edwards448_group_c.get()
}

///|
/// CYCLIC_EDWARDS448_GROUP
fn step_36() -> Unit raise {
  let t284 = @meson.meson_tac(@list.List([@grouptheory.cyclic_group_alt(), generated_edwards448_group()]))
  cyclic_edwards448_group_c.set(@tactics.prove(@term_syntax.parse_term("cyclic_group(edwards448_group)"), t284))
}

///|
let cyclic_edwards448_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CYCLIC_EDWARDS448_GROUP")

///|
/// `CYCLIC_EDWARDS448_GROUP`
pub fn cyclic_edwards448_group() -> @kernel.Thm {
  cyclic_edwards448_group_c.get()
}

///|
/// ABELIAN_EDWARDS448_GROUP
fn step_37() -> Unit raise {
  let t285 = @meson.meson_tac(@list.List([cyclic_edwards448_group(), @grouptheory.cyclic_imp_abelian_group()]))
  abelian_edwards448_group_c.set(@tactics.prove(@term_syntax.parse_term("abelian_group(edwards448_group)"), t285))
}

///|
let abelian_edwards448_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABELIAN_EDWARDS448_GROUP")

///|
/// `ABELIAN_EDWARDS448_GROUP`
pub fn abelian_edwards448_group() -> @kernel.Thm {
  abelian_edwards448_group_c.get()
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
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
}
