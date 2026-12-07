// Translated from upstream Tutorial/Vectors.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Tutorial/Vectors")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Tutorial/Vectors.ml:5
fn step_1() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("orthogonal((A : Cart[Real, _]) - (B : Cart[Real, _]), (C : Cart[Real, _]) - B) → pow(norm(C - A), 2) == pow(norm(B - A), 2) + pow(norm(C - B), 2)")))
}

///|
/// Tutorial/Vectors.ml:8
fn step_2() -> Unit raise {
  ignore(@rqe_tactics_ext.e(@solovay.solovay_vector_tac))
}

///|
/// Tutorial/Vectors.ml:9
fn step_3() -> Unit raise {
  ignore(@rqe_tactics_ext.e(@tactics.conv_tac(@calc_rat.real_ring)))
}

///|
/// Tutorial/Vectors.ml:11
fn step_4() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], dot(x, y) <= norm(x) * norm(y)")))
}

///|
/// Tutorial/Vectors.ml:12
fn step_5() -> Unit raise {
  ignore(@rqe_tactics_ext.e(@solovay.solovay_vector_tac))
}

///|
/// FORALL_3
fn step_6() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (i : Num) && i <= 3) == (i == 1 || i == 2 || i == 3)"))]))
  thm_store.set("FORALL_3", @tactics.prove(@term_syntax.parse_term("(∀ i : Num, 1 <= i && i <= 3 → (P : (Num) -> Bool)(i)) == (P(1) && P(2) && P(3))"), t1))
}

///|
/// SUM_3
fn step_7() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_SING_NUMSEG"), @calc_num.thm("ARITH"), @realax.thm("REAL_ADD_ASSOC")]))
  let t2 = @calc_num.num_conv(@term_syntax.parse_term("2"))
  let t4 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("3")), t2, @iterate.thm("SUM_CLAUSES_NUMSEG")])), t3)
  thm_store.set("SUM_3", @tactics.prove(@term_syntax.parse_term("∀ t : (Num) -> Real, sum(op_dot_dot(1, 3), t) == t(1) + (t(2) + t(3))"), t4))
}

///|
/// VECTOR_3
fn step_8() -> Unit raise {
  let t5 = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let t6 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), t5, @lists.thm("EL"), @lists.thm("HD"), @lists.thm("TL")]))
  let t7 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("vector"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_3"), @lists.thm("LENGTH"), @calc_num.thm("ARITH")])), t6)
  thm_store.set("VECTOR_3", @tactics.prove(@term_syntax.parse_term("(op_dollar : (Cart[Real, 3], Num) -> Real)((vector : (List[Real]) -> Cart[Real, 3])([(x : Real), (y : Real), (z : Real)]), 1) == x && (op_dollar : (Cart[Real, 3], Num) -> Real)((vector : (List[Real]) -> Cart[Real, 3])([x, y, z]), 2) == y && (op_dollar : (Cart[Real, 3], Num) -> Real)((vector : (List[Real]) -> Cart[Real, 3])([x, y, z]), 3) == z"), t7))
}

///|
/// DOT_VECTOR
fn step_9() -> Unit raise {
  let t8 = @simp.rewrite_tac(@list.List([@vectors.thm("dot"), @cart.thm("DIMINDEX_3"), thm_store.get("SUM_3"), thm_store.get("VECTOR_3")]))
  thm_store.set("DOT_VECTOR", @tactics.prove(@term_syntax.parse_term("(dot : (Cart[Real, 3], Cart[Real, 3]) -> Real)((vector : (List[Real]) -> Cart[Real, 3])([(x1 : Real), (y1 : Real), (z1 : Real)]), (vector : (List[Real]) -> Cart[Real, 3])([(x2 : Real), (y2 : Real), (z2 : Real)])) == x1 * x2 + (y1 * y2 + z1 * z2)"), t8))
}

///|
/// VECTOR_ZERO
fn step_10() -> Unit raise {
  let t9 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_3"), thm_store.get("FORALL_3"), @vectors.thm("VEC_COMPONENT"), thm_store.get("VECTOR_3"), @calc_num.thm("ARITH")]))
  thm_store.set("VECTOR_ZERO", @tactics.prove(@term_syntax.parse_term("((vector : (List[Real]) -> Cart[Real, 3])([(x : Real), (y : Real), (z : Real)]) == (vec : (Num) -> Cart[Real, 3])(0)) == (x == real_of_num(0) && y == real_of_num(0) && z == real_of_num(0))"), t9))
}

///|
/// ORTHOGONAL_VECTOR
fn step_11() -> Unit raise {
  let t10 = @simp.rewrite_tac(@list.List([@vectors.thm("orthogonal"), thm_store.get("DOT_VECTOR")]))
  thm_store.set("ORTHOGONAL_VECTOR", @tactics.prove(@term_syntax.parse_term("(orthogonal : (Cart[Real, 3], Cart[Real, 3]) -> Bool)((vector : (List[Real]) -> Cart[Real, 3])([(x1 : Real), (y1 : Real), (z1 : Real)]), (vector : (List[Real]) -> Cart[Real, 3])([(x2 : Real), (y2 : Real), (z2 : Real)])) == (x1 * x2 + (y1 * y2 + z1 * z2) == real_of_num(0))"), t10))
}

///|
/// Tutorial/Vectors.ml:68
fn step_12() -> Unit {
  @printer.parse_as_infix("cross", (20L, "right"))
}

///|
/// cross
fn step_13() -> Unit raise {
  thm_store.set("cross", @pair.new_definition(@term_syntax.parse_term("(cross : (Cart[Real, 3], Cart[Real, 3]) -> Cart[Real, 3])((a : Cart[Real, 3]), (b : Cart[Real, 3])) == vector([op_dollar(a, 2) * op_dollar(b, 3) - op_dollar(a, 3) * op_dollar(b, 2), op_dollar(a, 3) * op_dollar(b, 1) - op_dollar(a, 1) * op_dollar(b, 3), op_dollar(a, 1) * op_dollar(b, 2) - op_dollar(a, 2) * op_dollar(b, 1)])")))
}

///|
/// VEC3_TAC
fn step_14() -> Unit raise {
  let t11 = @tactics.conv_tac(@calc_rat.real_ring)
  vec3_tac_c.set(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), thm_store.get("FORALL_3"), thm_store.get("SUM_3"), @cart.thm("DIMINDEX_3"), thm_store.get("VECTOR_3"), @vectors.thm("vector_add"), @vectors.thm("vec"), @vectors.thm("dot"), thm_store.get("cross"), @vectors.thm("orthogonal"), @vectors.thm("basis"), @calc_num.thm("ARITH")])), t11))
}

///|
let vec3_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("VEC3_TAC")

///|
/// `VEC3_TAC`
pub fn vec3_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (vec3_tac_c.get())(x)
}

///|
/// `VEC3_RULE`
pub fn vec3_rule(x12 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x12
  @tactics.prove(tm, vec3_tac)
}

///|
/// ORTHOGONAL_CROSS
fn step_15() -> Unit raise {
  thm_store.set("ORTHOGONAL_CROSS", vec3_rule(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], orthogonal(cross(x, y), x) && orthogonal(cross(x, y), y) && orthogonal(x, cross(x, y)) && orthogonal(y, cross(x, y))")))
}

///|
/// LEMMA_0
fn step_16() -> Unit raise {
  thm_store.set("LEMMA_0", vec3_rule(@term_syntax.parse_term("!((basis : (Num) -> Cart[Real, 3])(1) == (vec : (Num) -> Cart[Real, 3])(0)) && !((basis : (Num) -> Cart[Real, 3])(2) == (vec : (Num) -> Cart[Real, 3])(0)) && !((basis : (Num) -> Cart[Real, 3])(3) == (vec : (Num) -> Cart[Real, 3])(0))")))
}

///|
/// LEMMA_1
fn step_17() -> Unit raise {
  thm_store.set("LEMMA_1", vec3_rule(@term_syntax.parse_term("∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], dot(u, cross(u, v)) == real_of_num(0)")))
}

///|
/// LEMMA_2
fn step_18() -> Unit raise {
  thm_store.set("LEMMA_2", vec3_rule(@term_syntax.parse_term("∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], dot(v, cross(u, v)) == real_of_num(0)")))
}

///|
/// LEMMA_3
fn step_19() -> Unit raise {
  thm_store.set("LEMMA_3", vec3_rule(@term_syntax.parse_term("∀ u : Cart[Real, 3], dot(vec(0), u) == real_of_num(0)")))
}

///|
/// LEMMA_4
fn step_20() -> Unit raise {
  thm_store.set("LEMMA_4", vec3_rule(@term_syntax.parse_term("∀ u : Cart[Real, 3], dot(u, vec(0)) == real_of_num(0)")))
}

///|
/// LEMMA_5
fn step_21() -> Unit raise {
  thm_store.set("LEMMA_5", vec3_rule(@term_syntax.parse_term("∀ x : Cart[Real, 3], cross(x, x) == vec(0)")))
}

///|
/// LEMMA_6
fn step_22() -> Unit raise {
  thm_store.set("LEMMA_6", vec3_rule(@term_syntax.parse_term("∀ u : Cart[Real, 3], !(u == vec(0)) → !(cross(u, basis(1)) == vec(0)) || !(cross(u, basis(2)) == vec(0)) || !(cross(u, basis(3)) == vec(0))")))
}

///|
/// LEMMA_7
fn step_23() -> Unit raise {
  thm_store.set("LEMMA_7", vec3_rule(@term_syntax.parse_term("∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], cross(u, v) == vec(0) → dot(u, cross(v, w)) == real_of_num(0)")))
}

///|
/// NORMAL_EXISTS
fn step_24() -> Unit raise {
  let t17 = @meson.asm_meson_tac(@list.List([thm_store.get("LEMMA_0"), thm_store.get("LEMMA_1"), thm_store.get("LEMMA_2"), thm_store.get("LEMMA_3"), thm_store.get("LEMMA_4"), thm_store.get("LEMMA_5"), thm_store.get("LEMMA_6"), thm_store.get("LEMMA_7")]))
  let t16 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("orthogonal")]))
  let t13 = @term_syntax.parse_term("cross((u : Cart[Real, 3]), (v : Cart[Real, 3])) == vec(0)")
  let t14 = @term_syntax.parse_term("(v : Cart[Real, 3]) == vec(0)")
  let t15 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, 3]) == vec(0)"), t14, t13]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t15), t16), t17)
  thm_store.set("NORMAL_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], ∃ w : Cart[Real, 3], !(w == vec(0)) && orthogonal(u, w) && orthogonal(v, w)"), t18))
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
}
