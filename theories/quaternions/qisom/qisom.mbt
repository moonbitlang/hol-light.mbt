// Translated from upstream Quaternions/qisom.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Quaternions/qisom")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// HIM_DEF
fn step_1() -> Unit raise {
  thm_store.set("HIM_DEF", @pair.new_definition(@term_syntax.parse_term("(HIm : (Cart[Real, 4]) -> Cart[Real, 3])((q : Cart[Real, 4])) == vector([op_dollar(q, 2), op_dollar(q, 3), op_dollar(q, 4)])")))
}

///|
/// HIM
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("HIM_DEF"), @quaternion.thm("quat"), @vectors.thm("VECTOR_4")]))
  thm_store.set("HIM", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, ∀ w : Real, HIm(quat((x, y, z, w))) == vector([y, z, w])"), t1))
}

///|
/// HIM_COMPONENT
fn step_3() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([@quaternion.thm("FORALL_QUAT"), thm_store.get("HIM"), @quaternion.thm("QUAT_COMPONENTS"), @vectors.thm("VECTOR_3")]))
  thm_store.set("HIM_COMPONENT", @tactics.prove(@term_syntax.parse_term("(∀ q : Cart[Real, 4], op_dollar(HIm(q), 1) == Im1(q)) && (∀ q : Cart[Real, 4], op_dollar(HIm(q), 2) == Im2(q)) && (∀ q : Cart[Real, 4], op_dollar(HIm(q), 3) == Im3(q))"), t2))
}

///|
/// HIM_EQ
fn step_4() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), thm_store.get("HIM_COMPONENT")]))
  thm_store.set("HIM_EQ", @tactics.prove(@term_syntax.parse_term("∀ p : Cart[Real, 4], ∀ q : Cart[Real, 4], (HIm(p) == HIm(q)) == (Im1(p) == Im1(q) && Im2(p) == Im2(q) && Im3(p) == Im3(q))"), t3))
}

///|
/// HIM_HX
fn step_5() -> Unit raise {
  let t4 = @simp.rewrite_tac(@list.List([@quaternion.thm("HX_DEF"), thm_store.get("HIM"), @cart.thm("CART_EQ"), @cart.thm("DIMINDEX_3"), @vectors.thm("VEC_COMPONENT"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), @vectors.thm("VECTOR_3")]))
  thm_store.set("HIM_HX", @tactics.prove(@term_syntax.parse_term("∀ a : Real, HIm(Hx(a)) == vec(0)"), t4))
}

///|
/// HIM_CNJ
fn step_6() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @quaternion.thm("QUAT_CNJ_COMPONENTS"), thm_store.get("HIM_COMPONENT"), @vectors.thm("VECTOR_NEG_COMPONENT"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), @vectors.thm("VECTOR_3")]))
  thm_store.set("HIM_CNJ", @tactics.prove(@term_syntax.parse_term("∀ q : Cart[Real, 4], HIm(cnj(q)) == -HIm(q)"), t5))
}

///|
/// HIM_MUL_HX
fn step_7() -> Unit raise {
  let t6 = @meson.meson_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t7 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VECTOR_MUL_COMPONENT"), thm_store.get("HIM_COMPONENT"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), @vectors.thm("VECTOR_3"), @quaternion.thm("MUL_HX_COMPONENTS")])), t6)
  thm_store.set("HIM_MUL_HX", @tactics.prove(@term_syntax.parse_term("(∀ a : Real, ∀ q : Cart[Real, 4], HIm(Hx(a) * q) == op_pct(a, HIm(q))) && (∀ a : Real, ∀ q : Cart[Real, 4], HIm(q * Hx(a)) == op_pct(a, HIm(q)))"), t7))
}

///|
/// HIM_ADD
fn step_8() -> Unit raise {
  let t8 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_3"), thm_store.get("HIM_COMPONENT"), @quaternion.thm("QUAT_ADD_COMPONENTS")]))
  let t9 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VECTOR_ADD_COMPONENT"), @cart.thm("DIMINDEX_3")])), t8)
  thm_store.set("HIM_ADD", @tactics.prove(@term_syntax.parse_term("∀ p : Cart[Real, 4], ∀ q : Cart[Real, 4], HIm(p + q) == HIm(p) + HIm(q)"), t9))
}

///|
/// HIM_NEG
fn step_9() -> Unit raise {
  let t10 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_3"), thm_store.get("HIM_COMPONENT"), @quaternion.thm("QUAT_NEG_COMPONENTS")]))
  let t11 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VECTOR_NEG_COMPONENT"), @cart.thm("DIMINDEX_3")])), t10)
  thm_store.set("HIM_NEG", @tactics.prove(@term_syntax.parse_term("∀ q : Cart[Real, 4], HIm(-q) == -HIm(q)"), t11))
}

///|
/// HIM_SUB
fn step_10() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_3"), thm_store.get("HIM_COMPONENT"), @quaternion.thm("QUAT_SUB_COMPONENTS")]))
  let t13 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VECTOR_SUB_COMPONENT"), @cart.thm("DIMINDEX_3")])), t12)
  thm_store.set("HIM_SUB", @tactics.prove(@term_syntax.parse_term("∀ p : Cart[Real, 4], ∀ q : Cart[Real, 4], HIm(p - q) == HIm(p) - HIm(q)"), t13))
}

///|
/// HIM_VSUM
fn step_11() -> Unit raise {
  let t17 = @simp.asm_simp_tac(@list.List([@quaternion.thm("QUAT_VSUM_COMPONENTS")]))
  let t16 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), thm_store.get("HIM_COMPONENT")]))
  let t15 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_COMPONENT")]))
  let t14 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ")]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t14), t15), t16), t17)
  thm_store.set("HIM_VSUM", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Cart[Real, 4], ∀ s : (A) -> Bool, FINITE(s) → HIm(vsum(s, f)) == vsum(s, (x : A) => HIm(f(x)))"), t18))
}

///|
/// CMUL_HIM
fn step_12() -> Unit raise {
  let t19 = @simp.rewrite_tac(@list.List([@equal.gsym(@quaternion.thm("QUAT_CMUL")), @quaternions_misc.thm("VECTOR_EQ_3"), thm_store.get("HIM_DEF"), @vectors.thm("VECTOR_3"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  thm_store.set("CMUL_HIM", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ q : Cart[Real, 4], op_pct(c, HIm(q)) == HIm(Hx(c) * q)"), t19))
}

///|
/// LINEAR_HIM
fn step_13() -> Unit raise {
  let t20 = @simp.rewrite_tac(@list.List([@vectors.thm("linear"), thm_store.get("HIM_ADD"), thm_store.get("CMUL_HIM"), @quaternion.thm("QUAT_CMUL")]))
  thm_store.set("LINEAR_HIM", @tactics.prove(@term_syntax.parse_term("linear(HIm)"), t20))
}

///|
/// HV
fn step_14() -> Unit raise {
  thm_store.set("HV", @pair.new_definition(@term_syntax.parse_term("(Hv : (Cart[Real, 3]) -> Cart[Real, 4])((x : Cart[Real, 3])) == quat((real_of_num(0), op_dollar(x, 1), op_dollar(x, 2), op_dollar(x, 3)))")))
}

///|
/// HV_COMPONENTS
fn step_15() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([thm_store.get("HV"), @quaternion.thm("QUAT_COMPONENTS"), @vectors.thm("VECTOR_4")]))
  thm_store.set("HV_COMPONENTS", @tactics.prove(@term_syntax.parse_term("(∀ x : Cart[Real, 3], Re(Hv(x)) == real_of_num(0)) && (∀ x : Cart[Real, 3], Im1(Hv(x)) == op_dollar(x, 1)) && (∀ x : Cart[Real, 3], Im2(Hv(x)) == op_dollar(x, 2)) && (∀ x : Cart[Real, 3], Im3(Hv(x)) == op_dollar(x, 3))"), t21))
}

///|
/// HV_VEC
fn step_16() -> Unit raise {
  let t22 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_COMPONENTS"), @vectors.thm("VEC_COMPONENT")]))
  thm_store.set("HV_VEC", @tactics.prove(@term_syntax.parse_term("∀ n : Num, Hv(vec(n)) == quat((real_of_num(0), real_of_num(n), real_of_num(n), real_of_num(n)))"), t22))
}

///|
/// HV_EQ_ZERO
fn step_17() -> Unit raise {
  let t23 = @simp.rewrite_tac(@list.List([@quaternions_misc.thm("VECTOR_EQ_3"), @vectors.thm("VEC_COMPONENT")]))
  let t24 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("HX_COMPONENTS")]))), t23)
  thm_store.set("HV_EQ_ZERO", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], (Hv(v) == Hx(real_of_num(0))) == (v == vec(0))"), t24))
}

///|
/// HV_ZERO
fn step_18() -> Unit raise {
  let t25 = @simp.rewrite_tac(@list.List([thm_store.get("HV_EQ_ZERO")]))
  thm_store.set("HV_ZERO", @tactics.prove(@term_syntax.parse_term("Hv(vec(0)) == Hx(real_of_num(0))"), t25))
}

///|
/// HV_VECTOR
fn step_19() -> Unit raise {
  let t26 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_COMPONENTS"), @vectors.thm("VECTOR_3")]))
  thm_store.set("HV_VECTOR", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, Hv(vector([x, y, z])) == quat((real_of_num(0), x, y, z))"), t26))
}

///|
/// HV_BASIS
fn step_20() -> Unit raise {
  let t27 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH_LE"), @calc_num.thm("ARITH_LT"), @calc_num.thm("ARITH_EQ")]))
  let t28 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_UNITS_COMPONENTS")])), t27)
  thm_store.set("HV_BASIS", @tactics.prove(@term_syntax.parse_term("Hv(basis(1)) == ii && Hv(basis(2)) == jj && Hv(basis(3)) == kk"), t28))
}

///|
/// HV_ADD
fn step_21() -> Unit raise {
  let t29 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_ADD_COMPONENTS"), @vectors.thm("VECTOR_ADD_COMPONENT"), @realax.thm("REAL_ADD_LID")]))
  thm_store.set("HV_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], Hv(x + y) == Hv(x) + Hv(y)"), t29))
}

///|
/// HV_NEG
fn step_22() -> Unit raise {
  let t30 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_NEG_COMPONENTS"), @vectors.thm("VECTOR_NEG_COMPONENT"), @calc_int.thm("REAL_NEG_0")]))
  thm_store.set("HV_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], Hv(-x) == -Hv(x)"), t30))
}

///|
/// HV_SUB
fn step_23() -> Unit raise {
  let t31 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_SUB_COMPONENTS"), @vectors.thm("VECTOR_SUB_COMPONENT"), @real.thm("REAL_SUB_RZERO")]))
  thm_store.set("HV_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], Hv(x - y) == Hv(x) - Hv(y)"), t31))
}

///|
/// HV_CMUL
fn step_24() -> Unit raise {
  let t32 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("MUL_HX_COMPONENTS"), @calc_int.thm("REAL_MUL_RZERO"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  thm_store.set("HV_CMUL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Cart[Real, 3], Hv(op_pct(a, x)) == Hx(a) * Hv(x)"), t32))
}

///|
/// HV_VSUM
fn step_25() -> Unit raise {
  let t35 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t34 = @simp.asm_simp_tac(@list.List([thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_VSUM_COMPONENTS"), @iterate.thm("SUM_0")]))
  let t33 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ")]))
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t33), t34), t35)
  thm_store.set("HV_VSUM", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Cart[Real, 3], ∀ s : (A) -> Bool, FINITE(s) → Hv(vsum(s, f)) == vsum(s, (x : A) => Hv(f(x)))"), t36))
}

///|
/// HV_INJ
fn step_26() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3")]))
  let t38 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS")])), t37)
  thm_store.set("HV_INJ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], (Hv(x) == Hv(y)) == (x == y)"), t38))
}

///|
/// LINEAR_HV
fn step_27() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([@vectors.thm("linear"), thm_store.get("HV_ADD"), thm_store.get("HV_CMUL"), @quaternion.thm("QUAT_CMUL")]))
  thm_store.set("LINEAR_HV", @tactics.prove(@term_syntax.parse_term("linear(Hv)"), t39))
}

///|
/// HIM_HV
fn step_28() -> Unit raise {
  let t40 = @simp.rewrite_tac(@list.List([thm_store.get("HIM"), thm_store.get("HV"), @cart.thm("CART_EQ"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VECTOR_3")]))
  thm_store.set("HIM_HV", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], HIm(Hv(x)) == x"), t40))
}

///|
/// CNJ_HV
fn step_29() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), @quaternion.thm("QUAT_CNJ_COMPONENTS"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_NEG_COMPONENTS"), @calc_int.thm("REAL_NEG_0")]))
  thm_store.set("CNJ_HV", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], cnj(Hv(v)) == -Hv(v)"), t41))
}

///|
/// HV_HIM
fn step_30() -> Unit raise {
  let t42 = @simp.rewrite_tac(@list.List([@quaternion.thm("FORALL_QUAT"), thm_store.get("HIM"), thm_store.get("HV"), @quaternion.thm("QUAT_COMPONENTS"), @vectors.thm("VECTOR_3")]))
  thm_store.set("HV_HIM", @tactics.prove(@term_syntax.parse_term("∀ q : Cart[Real, 4], Hv(HIm(q)) == quat((real_of_num(0), Im1(q), Im2(q), Im3(q)))"), t42))
}

///|
/// HV_HIM_EQ
fn step_31() -> Unit raise {
  let t43 = @simp.asm_rewrite_tac(@list.List([]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), thm_store.get("HV_COMPONENTS"), thm_store.get("HIM_COMPONENT")]))), @tactics.eq_tac), @tactics.disch_tac), t43)
  thm_store.set("HV_HIM_EQ", @tactics.prove(@term_syntax.parse_term("∀ q : Cart[Real, 4], (Hv(HIm(q)) == q) == (Re(q) == real_of_num(0))"), t44))
}

///|
/// DOT_HV
fn step_32() -> Unit raise {
  let t45 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_3"), @quaternion.thm("QUAT_DOT"), thm_store.get("HV_COMPONENTS"), @calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_ADD_LID")]))
  thm_store.set("DOT_HV", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], dot(Hv(u), Hv(v)) == dot(u, v)"), t45))
}

///|
/// NORM_HV
fn step_33() -> Unit raise {
  let t46 = @simp.rewrite_tac(@list.List([@vectors.thm("vector_norm"), thm_store.get("DOT_HV")]))
  thm_store.set("NORM_HV", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], norm(Hv(v)) == norm(v)"), t46))
}

///|
/// MUL_HV_EQ_CROSS_DOT
fn step_34() -> Unit raise {
  let t47 = @tactics.conv_tac(@calc_rat.real_ring)
  let t48 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_EQ"), @quaternion.thm("QUAT_SUB_COMPONENTS"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("HX_COMPONENTS"), @quaternion.thm("quat_mul"), @quaternion.thm("QUAT_COMPONENTS"), @cross.thm("CROSS_COMPONENTS"), @vectors.thm("DOT_3")])), t47)
  thm_store.set("MUL_HV_EQ_CROSS_DOT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], Hv(x) * Hv(y) == Hv(cross(x, y)) - Hx(dot(x, y))"), t48))
}

///|
/// ORTHOGONAL_TRANSFORMATION_QUAT_CONGRUENCE
fn step_35() -> Unit raise {
  let t63 = @tactics.conv_tac(@calc_rat.real_ring)
  let t62 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_SQNORM")]))
  let t61 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@quaternions_misc.thm("VECTOR_NORM_SQNORM_UNIT"))]))
  let t60 = @tactics.pop_assum(fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s58 = @tactics.mp_tac(x57)
    fn(x59 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s58(x59)
    }
  })
  let t56 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_3"), thm_store.get("HIM_COMPONENT"), @quaternion.thm("quat_mul"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_COMPONENTS"), @quaternion.thm("QUAT_CNJ_COMPONENTS")]))
  let t55 = @tactics.repeat_tac(@tactics.gen_tac)
  let t51 = @tactics.conv_tac(@qnormalizer.quat_poly)
  let t52 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CMUL_HIM"), thm_store.get("HV_CMUL")])), @tactics.ap_term_tac), t51)
  let t53 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("HV_ADD"), @quaternion.thm("QUAT_ADD_LDISTRIB"), @quaternion.thm("QUAT_ADD_RDISTRIB"), thm_store.get("HIM_ADD")])), t52])
  let t54 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.conj_tac, @tactics.repeat_tac(@tactics.strip_tac)), t53), @tactics.all_tac])
  let t50 = @simp.rewrite_tac(@list.List([@determinants.thm("orthogonal_transformation"), @vectors.thm("linear")]))
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall q; qnorm"), t50), @tactics.conj_tac), t54), t55), t56), t60), t61), t62), t63)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_QUAT_CONGRUENCE", @lib.time(fn(x49 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x49.0, x49.1)
  }, (@term_syntax.parse_term("∀ q : Cart[Real, 4], norm(q) == real_of_num(1) → orthogonal_transformation((x : Cart[Real, 3]) => HIm(cnj(q) * (Hv(x) * q)))"), t64)))
}

///|
/// ORTHOGONAL_TRANSFORMATION_QUAT_CONJUGATION
fn step_36() -> Unit raise {
  let t86 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), @quaternion.thm("QUAT_MUL_LID"), thm_store.get("ORTHOGONAL_TRANSFORMATION_QUAT_CONGRUENCE")]))
  let t85 = @tactics.conv_tac(@equal.once_depth_conv(@equal.changed_conv(@qnormalizer.quat_poly_conv)))
  let t84 = @simp.asm_simp_tac(@list.List([@quaternion.thm("QUAT_INV_EQ_CNJ")]))
  let t83 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_INV_MUL"), @equal.gsym(@quaternion.thm("HX_INV"))]))
  let t79 = @simp.rewrite_rule(@list.List([@quaternion.thm("QUAT_ENTIRE"), @quaternion.thm("HX_INJ"), @class.thm("DE_MORGAN_THM")]))
  let t80 = @theorems.destruct_tac("cnz pnz")
  let t82 = @tactics.remove_then("qnz", fn(x81 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t80(t79(x81))
  })
  let t78 = @tactics.remove_then("qeq", fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s76 = @tactics.subst_all_tac(x75)
    fn(x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s76(x77)
    }
  })
  let t73 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), @realax.thm("REAL_MUL_LINV"), @quaternion.thm("QUAT_NORM_ZERO"), @quaternion.thm("QUAT_MUL_LID")]))
  let t71 = @equal.gsym(@quaternion.thm("HX_MUL"))
  let t72 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_NORM_MUL"), @quaternion.thm("QUAT_NORM_INV"), @vectors.thm("REAL_ABS_NORM"), @quaternion.thm("QUAT_MUL_ASSOC"), @quaternion.thm("NORM_HX"), @equal.gsym(@quaternion.thm("HX_INV")), t71]))
  let t70 = @term_syntax.parse_term("inv(Hx(norm((q : Cart[Real, 4])))) * q")
  let t74 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x67 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s68 = @tactics.exists_tac(x67)
    fn(x69 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s68(x69)
    }
  }, @list.List([@term_syntax.parse_term("norm((q : Cart[Real, 4]))"), t70])), t72), t73), @tactics.all_tac])
  let t65 = @theorems.destruct_tac("@c p. qeq pnorm")
  let t66 = @tactics.subgoal_then(@term_syntax.parse_term("∃ c : Real, ∃ p : Cart[Real, 4], (q : Cart[Real, 4]) == Hx(c) * p && norm(p) == real_of_num(1)"), t65)
  let t87 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@theorems.intro_tac("forall q; qnz"), t66), t74), t78), t82), t83), t84), t85), t86)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_QUAT_CONJUGATION", @tactics.prove(@term_syntax.parse_term("∀ q : Cart[Real, 4], !(q == Hx(real_of_num(0))) → orthogonal_transformation((x : Cart[Real, 3]) => HIm(inv(q) * (Hv(x) * q)))"), t87))
}

///|
/// REFLECT_ALONG_EQ_QUAT_PRODUCT
fn step_37() -> Unit raise {
  let t102 = @tactics.conv_tac(@calc_rat.real_ring)
  let t101 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ_1"), @vectors.thm("DOT_3")]))
  let t100 = @tactics.pop_assum(fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s98 = @tactics.mp_tac(x97)
    fn(x99 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s98(x99)
    }
  })
  let t96 = @simp.rewrite_tac(@list.List([@quaternions_misc.thm("VECTOR_EQ_3"), @vectors.thm("VECTOR_SUB_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), thm_store.get("HIM_COMPONENT"), @quaternion.thm("quat_mul"), thm_store.get("HV_COMPONENTS"), @quaternion.thm("QUAT_COMPONENTS"), @vectors.thm("DOT_3")]))
  let t94 = @simp.rewrite_tac(@list.List([@real.thm("REAL_DIV_1")]))
  let t95 = @list.List([@simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("NORM_EQ_1"))])), t94])
  let t93 = @tactics.subgoal_then(@term_syntax.parse_term("dot((v : Cart[Real, 3]), v) == real_of_num(1)"), fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s91 = @tactics.subst1_tac(x90)
    fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s91(x92)
    }
  })
  let t89 = @simp.rewrite_tac(@list.List([@determinants.thm("reflect_along")]))
  let t103 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall v x; vnorm"), t89), t93), t95), t96), t100), t101), t102)
  thm_store.set("REFLECT_ALONG_EQ_QUAT_PRODUCT", @lib.time(fn(x88 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x88.0, x88.1)
  }, (@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ x : Cart[Real, 3], norm(v) == real_of_num(1) → reflect_along(v, x) == HIm(Hv(v) * (Hv(x) * Hv(v)))"), t103)))
}

///|
/// REFLECT_ALONG_EQ_QUAT_CONJUGATION
fn step_38() -> Unit raise {
  let t135 = @tactics.conv_tac(@qnormalizer.quat_poly)
  let t134 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CNJ_HV"), thm_store.get("NORM_HV"), @real.thm("REAL_POW_ONE"), @quaternion.thm("QUAT_INV_1"), @quaternion.thm("QUAT_MUL_LID")]))
  let t136 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@quaternion.thm("QUAT_INV_CNJ")])), t134), t135])
  let t133 = @tactics.subgoal_then(@term_syntax.parse_term("inv(Hv((u : Cart[Real, 3]))) == -Hv(u)"), fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s131 = @tactics.subst1_tac(x130)
    fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s131(x132)
    }
  })
  let t129 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((c : Real) == real_of_num(0)) → -real_of_num(1) * (c * inv(c)) == -real_of_num(1)"))]))
  let t128 = @tactics.conv_tac(@equal.binop_conv(@qnormalizer.quat_poly_conv))
  let t126 = @equal.gsym(@quaternion.thm("HX_INV"))
  let t127 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("HIM_NEG")), thm_store.get("HV_CMUL"), @quaternion.thm("QUAT_INV_MUL"), t126]))
  let t125 = @simp.asm_simp_tac(@list.List([thm_store.get("REFLECT_ALONG_EQ_QUAT_PRODUCT")]))
  let t124 = @simp.asm_simp_tac(@list.List([@determinants.thm("REFLECT_ALONG_SCALE")]))
  let t123 = @theorems.intro_tac("cnz unz")
  let t122 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @class.thm("DE_MORGAN_THM")]))
  let t121 = @tactics.remove_then("vnz", fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s119 = @tactics.mp_tac(x118)
    fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s119(x120)
    }
  })
  let t117 = @tactics.remove_then("veq", fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s115 = @tactics.subst_all_tac(x114)
    fn(x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s115(x116)
    }
  })
  let t112 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @real.thm("REAL_MUL_RINV"), @vectors.thm("NORM_EQ_0"), @vectors.thm("VECTOR_MUL_LID")]))
  let t111 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t110 = @term_syntax.parse_term("op_pct(inv(norm((v : Cart[Real, 3]))), v)")
  let t113 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x107 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s108 = @tactics.exists_tac(x107)
    fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s108(x109)
    }
  }, @list.List([@term_syntax.parse_term("norm((v : Cart[Real, 3]))"), t110])), t111), t112), @tactics.all_tac])
  let t105 = @theorems.destruct_tac("@c u. veq unorm")
  let t106 = @tactics.subgoal_then(@term_syntax.parse_term("∃ c : Real, ∃ u : Cart[Real, 3], (v : Cart[Real, 3]) == op_pct(c, u) && norm(u) == real_of_num(1)"), t105)
  let t104 = @theorems.intro_tac("forall v; vnz; forall x")
  let t137 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t104), t106), t113), t117), t121), t122), t123), t124), t125), t127), @tactics.ap_term_tac), t128), t129), t133), t136)
  thm_store.set("REFLECT_ALONG_EQ_QUAT_CONJUGATION", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], !(v == vec(0)) → reflect_along(v) == ((x : Cart[Real, 3]) => -HIm(inv(Hv(v)) * (Hv(x) * Hv(v))))"), t137))
}

///|
/// ORTHOGONAL_TRANSFORMATION_AS_QUAT_CONJUGATION
fn step_39() -> Unit raise {
  let t236 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @vectors.thm("NORM_EQ_0"), @quaternion.thm("QUAT_MUL_LID"), @quaternion.thm("QUAT_MUL_ASSOC")]))
  let t235 = @tactics.conv_tac(@equal.binop_conv(@qnormalizer.quat_poly_conv))
  let t234 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_INV_MUL"), @equal.gsym(@quaternion.thm("HX_INV")), @real.thm("REAL_INV_INV")]))
  let t233 = @tactics.remove_then("p", fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s230 = @tactics.subst1_tac(x229)
      fn(x231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s230(x231)
      }
    })(@equal.gsym(x232))
  })
  let t228 = @tactics.map_every(fn(x225 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s = x225
    @tactics.remove_then(s, fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      @tactics.all_tac
    })
  }, @list.List(["feq", "tnz", "hp"]))
  let t224 = @tactics.try_tac(@tactics.ap_term_tac)
  let t223 = @simp.rewrite_tac(@list.List([thm_store.get("HV_NEG"), @quaternion.thm("QUAT_MUL_LNEG"), @quaternion.thm("QUAT_MUL_RNEG"), thm_store.get("HIM_NEG"), @vectors.thm("VECTOR_NEG_NEG")]))
  let t222 = @tactics.hyp_tac(@simp.rewrite_tac, "hp")(@list.List([]))
  let t221 = @tactics.remove_then("hp", @theorems.destruct_tac("hp|hp"))
  let t220 = @tactics.hyp_tac(@simp.simp_tac, "hnz")(@list.List([thm_store.get("REFLECT_ALONG_EQ_QUAT_CONJUGATION")]))
  let t218 = @tactics.hyp_tac(@simp.simp_tac, "hnz")(@list.List([@realax.thm("REAL_MUL_LINV"), @vectors.thm("NORM_EQ_0")]))
  let t217 = @simp.rewrite_tac(@list.List([@quaternion.thm("QUAT_NORM_MUL"), @quaternion.thm("NORM_HX"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM"), thm_store.get("NORM_HV")]))
  let t216 = @simp.expand_tac("p")
  let t219 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@quaternion.thm("QUAT_NORM_MUL"), @realax.thm("REAL_MUL_LID")])), t216), t217), t218), @tactics.all_tac])
  let t215 = @simp.rewrite_tac(@list.List([@lists.thm("ITLIST"), @trivia.thm("o_THM")]))
  let t214 = @tactics.pop_assum(fn(x211 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s212 = ((x210 : @kernel.Thm) => @tactics.label_tac("p", x210))(x211)
    fn(x213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s212(x213)
    }
  })
  let t209 = @tactics.exists_tac(@term_syntax.parse_term("(q : Cart[Real, 4]) * (p : Cart[Real, 4])"))
  let t208 = @simp.abbrev_tac(@term_syntax.parse_term("(p : Cart[Real, 4]) == Hx(inv(norm((h : Cart[Real, 3])))) * Hv(h)"))
  let t206 = @tactics.conv_tac(@calc_rat.real_ring)
  let t205 = @simp.rewrite_tac(@list.List([thm_store.get("HV_HIM_EQ"), @quaternion.thm("quat_mul"), @quaternion.thm("QUAT_COMPONENTS"), @quaternion.thm("QUAT_CNJ_COMPONENTS"), thm_store.get("HV_COMPONENTS")]))
  let t207 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.asm_simp_tac(@list.List([@quaternion.thm("QUAT_INV_EQ_CNJ")]))), t205), t206), @tactics.all_tac])
  let t204 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, 3], Hv(HIm(inv((q : Cart[Real, 4])) * Hv(x) * q)) == inv(q) * Hv(x) * q"), fn(x201 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s202 = ((x200 : @kernel.Thm) => @tactics.label_tac("rel", x200))(x201)
    fn(x203 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s202(x203)
    }
  })
  let t199 = @theorems.intro_tac("@q. qnorm hp")
  let t198 = @tactics.disch_then(fn(x191 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ant = x191
    let t196 = @drule.match_mp(ant)
    @tactics.pop_assum(fn(x197 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s194 = @tactics.mp_tac(x193)
        fn(x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s194(x195)
        }
      })(t196(x197))
    })
  })
  let t190 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Cart[Real, 3]) -> Cart[Real, 3]) == ITLIST((v : Cart[Real, 3]) => (h : (Cart[Real, 3]) -> Cart[Real, 3]) => o(reflect_along(v), h), (t : List[Cart[Real, 3]]), I)"))
  let t189 = @simp.asm_rewrite_tac(@list.List([]))
  let t188 = @theorems.intro_tac("hnz tnz")
  let t187 = @simp.rewrite_tac(@list.List([@lists.thm("ALL")]))
  let t186 = @tactics.remove_then("all", fn(x183 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s184 = @tactics.mp_tac(x183)
    fn(x185 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s184(x185)
    }
  })
  let t182 = @tactics.remove_then("leq", fn(x179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s180 = @tactics.subst_all_tac(x179)
    fn(x181 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s180(x181)
    }
  })
  let t178 = @tactics.remove_then("ind_n", fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ind_n = x171
    let t176 = @drule.match_mp(ind_n)
    @tactics.remove_then("len", fn(x177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s174 = @tactics.mp_tac(x173)
        fn(x175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s174(x175)
        }
      })(t176(x177))
    })
  })
  let t170 = @theorems.intro_tac("@h t. leq len; all feq")
  let t169 = @simp.rewrite_tac(@list.List([@lists.thm("LENGTH_EQ_CONS")]))
  let t168 = @tactics.repeat_tac(@tactics.gen_tac)
  let t166 = @simp.rewrite_tac(@list.List([@quaternion.thm("NORM_HX"), @real.thm("REAL_ABS_1"), @trivia.thm("I_THM"), @quaternion.thm("QUAT_INV_1"), @quaternion.thm("QUAT_MUL_LID"), @quaternion.thm("QUAT_MUL_RID"), thm_store.get("HIM_HV")]))
  let t165 = @tactics.exists_tac(@term_syntax.parse_term("Hx(real_of_num(1))"))
  let t164 = @tactics.disch_then(fn(x161 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s162 = @tactics.subst1_tac(x161)
    fn(x163 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s162(x163)
    }
  })
  let t160 = @simp.rewrite_tac(@list.List([@lists.thm("ALL"), @lists.thm("ITLIST")]))
  let t159 = @tactics.disch_then(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s157 = @tactics.subst1_tac(x156)
    fn(x158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s157(x158)
    }
  })
  let t155 = @simp.rewrite_tac(@list.List([@lists.thm("LENGTH_EQ_NIL")]))
  let t167 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t155), t159), t160), t164), t165), t166), @tactics.all_tac])
  let t152 = @term_syntax.parse_term("(n : Num)")
  let t153 = @term_syntax.parse_term("(l : List[Cart[Real, 3]])")
  let t154 = @tactics.map_every(fn(x150 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let t = x150
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(f : (Cart[Real, 3]) -> Cart[Real, 3])"), t153, t152]))
  let t149 = @tactics.pop_assum(fn(x146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s147 = @tactics.mp_tac(x146)
    fn(x148 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s147(x148)
    }
  })
  let t145 = @simp.abbrev_tac(@term_syntax.parse_term("(n : Num) == LENGTH((l : List[Cart[Real, 3]]))"))
  let t144 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t142 = @tactics.hyp_tac(@quaternions_misc.mp_list_tac, "hp feq")(@list.List([]))
  let t141 = @theorems.intro_tac("@l. len hp feq")
  let t140 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_3")])), @int.arith_tac), @tactics.all_tac])
  let t138 = @term_syntax.parse_term("3")
  let t139 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, 3]) -> Cart[Real, 3])"), t138]), @determinants.thm("ORTHOGONAL_TRANSFORMATION_GENERATED_BY_REFLECTIONS")))
  let t237 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall f; orth"), t139), @tactics.ants_tac), t140), t141), t142), t144), t145), t149), t154), @quaternions_misc.induct_tac), t167), t168), t169), t170), t178), t182), t186), t187), t188), t189), t190), t198), t199), t204), t207), t208), t209), t214), t215), @tactics.conj_tac), t219), t220), t221), @list.List([@tactics.disj2_tac, @tactics.disj1_tac])), @tactics.gen_tac), t222), t223), @tactics.ap_term_tac), t224), t228), t233), t234), t235), t236)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_AS_QUAT_CONJUGATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 3]) -> Cart[Real, 3], orthogonal_transformation(f) → (∃ q : Cart[Real, 4], norm(q) == real_of_num(1) && ((∀ x : Cart[Real, 3], f(x) == HIm(inv(q) * (Hv(x) * q))) || (∀ x : Cart[Real, 3], f(x) == -HIm(inv(q) * (Hv(x) * q)))))"), t237))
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
  step_38()
  step_39()
}
