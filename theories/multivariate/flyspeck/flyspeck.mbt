// Translated from upstream Multivariate/flyspeck.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Multivariate/flyspeck")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Multivariate/flyspeck.ml:10
fn step_1() -> Unit raise {
  @vectors.prioritize_vector(())
}

///|
/// NORM_CROSS
fn step_2() -> Unit raise {
  let t8 = @tactics.conv_tac(@calc_rat.real_ring)
  let t7 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("vector_angle((x : Cart[Real, 3]), (y : Cart[Real, 3]))"), @transcendentals.thm("SIN_CIRCLE")))
  let t6 = @simp.rewrite_tac(@list.List([@geom.thm("VECTOR_ANGLE")]))
  let t4 = @term_syntax.parse_term("(y : Cart[Real, 3])")
  let t5 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Cart[Real, 3])"), t4]), @cross.thm("NORM_CROSS_DOT")))
  let t3 = @simp.simp_tac(@list.List([@vectors.thm("NORM_POS_LE"), @geom.thm("SIN_VECTOR_ANGLE_POS"), @realax.thm("REAL_LE_MUL"), @calc_num.thm("ARITH_EQ")]))
  let t2 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t1 = @tactics.match_mp_tac(@real.thm("REAL_POW_EQ"))
  let t9 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), t2), t3), t5), t6), t7), t8)
  thm_store.set("NORM_CROSS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], norm(cross(x, y)) == norm(x) * (norm(y) * sin(vector_angle(x, y)))"), t9))
}

///|
/// COPLANAR_INSERT_0_NEG
fn step_3() -> Unit raise {
  let t11 = @simp.simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN"), @vectors.thm("SPAN_NEG_EQ")]))
  let t10 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == !(a → !(b && c))"))]))
  let t12 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@convex.thm("coplanar"), @sets.thm("INSERT_SUBSET")])), t10), t11)
  thm_store.set("COPLANAR_INSERT_0_NEG", @tactics.prove(@term_syntax.parse_term("coplanar(INSERT(vec(0), INSERT(vector_neg((x : Cart[Real, _])), (s : (Cart[Real, _]) -> Bool)))) == coplanar(INSERT(vec(0), INSERT(x, s)))"), t12))
}

///|
/// COPLANAR_IMP_NEGLIGIBLE
fn step_4() -> Unit raise {
  let t13 = @meson.meson_tac(@list.List([@measure.thm("NEGLIGIBLE_AFFINE_HULL_3"), @integration.thm("NEGLIGIBLE_SUBSET")]))
  let t14 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@convex.thm("coplanar")])), t13)
  thm_store.set("COPLANAR_IMP_NEGLIGIBLE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 3]) -> Bool, coplanar(s) → negligible(s)"), t14))
}

///|
/// NOT_COPLANAR_0_4_IMP_INDEPENDENT
fn step_5() -> Unit raise {
  let t78 = @sets.set_tac(@list.List([]))
  let t77 = @tactics.match_mp_tac(@vectors.thm("SPAN_MONO"))
  let t74 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("IN((a : _), (s : (_) -> Bool)) → SUBSET(s, (t : (_) -> Bool)) → IN(a, t)")))
  let t76 = @tactics.first_x_assum(fn(x75 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t74(x75))
  })
  let t73 = @tactics.disch_then(@tactics.match_mp_tac)
  let t72 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_AC")]))
  let t64 = @term_syntax.parse_term("(v2 : Cart[Real, N])")
  let t65 = @term_syntax.parse_term("(v1 : Cart[Real, N])")
  let t66 = @list.List([@term_syntax.parse_term("(v3 : Cart[Real, N])"), t65, t64])
  let t69 = @tactics.first_x_assum(fn(x68 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x67 : @kernel.Thm) => @bool.specl(t66, x67))(x68))
  })
  let t56 = @term_syntax.parse_term("(v1 : Cart[Real, N])")
  let t57 = @term_syntax.parse_term("(v3 : Cart[Real, N])")
  let t58 = @list.List([@term_syntax.parse_term("(v2 : Cart[Real, N])"), t57, t56])
  let t70 = @tactics.first_x_assum(fn(x60 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x59 : @kernel.Thm) => @bool.specl(t58, x59))(x60))
  })
  let t48 = @term_syntax.parse_term("(v3 : Cart[Real, N])")
  let t49 = @term_syntax.parse_term("(v2 : Cart[Real, N])")
  let t50 = @list.List([@term_syntax.parse_term("(v1 : Cart[Real, N])"), t49, t48])
  let t71 = @list.List([@tactics.first_x_assum(fn(x52 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x51 : @kernel.Thm) => @bool.specl(t50, x51))(x52))
  }), t70, t69])
  let t44 = @tactics.first_x_assum(x41 => @tactics.subst_all_tac(x41))
  let t40 = @simp.asm_rewrite_tac(@list.List([]))
  let t79 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")])), @tactics.strip_tac), t40), t44), t71), t72), t73), t76), t77), t78)
  let t39 = @sets.set_tac(@list.List([]))
  let t38 = @tactics.match_mp_tac(@vectors.thm("SPAN_MONO"))
  let t37 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("SUBSET"))]))
  let t35 = @term_syntax.parse_term("(v1 : Cart[Real, N])")
  let t36 = @tactics.spec_tac(@term_syntax.parse_term("(v1 : Cart[Real, N])"), t35)
  let t34 = @tactics.pop_assum(x31 => @tactics.mp_tac(x31))
  let t30 = @simp.asm_simp_tac(@list.List([@vectors.thm("SPAN_SUPERSET"), @sets.thm("IN_INSERT")]))
  let t29 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_SUBSET"), @sets.thm("EMPTY_SUBSET")]))
  let t28 = @simp.simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN"), @misc.thm("HULL_INC"), @sets.thm("IN_INSERT")]))
  let t25 = @term_syntax.parse_term("(v3 : Cart[Real, N])")
  let t26 = @term_syntax.parse_term("(v2 : Cart[Real, N])")
  let t27 = @tactics.map_every(x22 => @tactics.exists_tac(x22), @list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)"), t26, t25]))
  let t21 = @simp.rewrite_tac(@list.List([@convex.thm("coplanar")]))
  let t80 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t21), t27), t28), t29), t30), t34), t36), t37), t38), t39), t79])
  let t20 = @tactics.subgoal_then(@term_syntax.parse_term("∀ v1 : Cart[Real, N], ∀ v2 : Cart[Real, N], ∀ v3 : Cart[Real, N], IN(v1, span({v2, v3})) → coplanar({vec(0), v1, v2, v3})"), x17 => @tactics.assume_tac(x17))
  let t16 = @simp.rewrite_tac(@list.List([@vectors.thm("dependent")]))
  let t15 = @simp.rewrite_tac(@list.List([@vectors.thm("independent"), @class.thm("CONTRAPOS_THM")]))
  let t81 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t15), t16), t20), t80)
  thm_store.set("NOT_COPLANAR_0_4_IMP_INDEPENDENT", @tactics.prove(@term_syntax.parse_term("∀ v1 : Cart[Real, N], ∀ v2 : Cart[Real, N], ∀ v3 : Cart[Real, N], !coplanar({vec(0), v1, v2, v3}) → independent({v1, v2, v3})"), t81))
}

///|
/// NOT_COPLANAR_NOT_COLLINEAR
fn step_6() -> Unit raise {
  let t95 = @sets.set_tac(@list.List([]))
  let t94 = @tactics.match_mp_tac(@misc.thm("HULL_MONO"))
  let t93 = @simp.asm_rewrite_tac(@list.List([]))
  let t92 = @tactics.exists_tac(@term_syntax.parse_term("hull(affine, {(x : Cart[Real, N]), (y : Cart[Real, N])})"))
  let t91 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("∀ t : (_) -> Bool, SUBSET(t, (s : (_) -> Bool)) && IN((x : _), t) → IN(x, s)")))
  let t90 = @tactics.repeat_tac(@tactics.conj_tac)
  let t89 = @simp.asm_simp_tac(@list.List([@misc.thm("HULL_INC"), @sets.thm("IN_INSERT")]))
  let t88 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t87 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_SUBSET"), @sets.thm("EMPTY_SUBSET")]))
  let t86 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t85 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t84 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t83 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t82 = @simp.rewrite_tac(@list.List([@convex.thm("COLLINEAR_AFFINE_HULL"), @convex.thm("coplanar"), @class.thm("CONTRAPOS_THM")]))
  let t96 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t82), t83), t84), t85), t86), t87), @tactics.strip_tac), t88), t89), t90), t91), t92), t93), t94), t95)
  thm_store.set("NOT_COPLANAR_NOT_COLLINEAR", @tactics.prove(@term_syntax.parse_term("∀ v1 : Cart[Real, N], ∀ v2 : Cart[Real, N], ∀ v3 : Cart[Real, N], ∀ w : Cart[Real, N], !coplanar({v1, v2, v3, w}) → !collinear({v1, v2, v3})"), t96))
}

///|
/// SUBSET_AFFINE_HULL_SPECIAL_SCALE
fn step_7() -> Unit raise {
  let t99 = @simp.asm_simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN"), @vectors.thm("SPAN_MUL_EQ")]))
  let t98 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a && b) == (a && c)")))
  let t97 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_SUBSET")]))
  let t100 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t97), t98), t99)
  thm_store.set("SUBSET_AFFINE_HULL_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, !(a == real_of_num(0)) → SUBSET(INSERT(vec(0), INSERT(op_pct(a, x), s)), hull(affine, t)) == SUBSET(INSERT(vec(0), INSERT(x, s)), hull(affine, t))"), t100))
}

///|
/// COLLINEAR_SPECIAL_SCALE
fn step_8() -> Unit raise {
  let t102 = @simp.asm_simp_tac(@list.List([thm_store.get("SUBSET_AFFINE_HULL_SPECIAL_SCALE")]))
  let t101 = @simp.rewrite_tac(@list.List([@convex.thm("COLLINEAR_AFFINE_HULL")]))
  let t103 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t101), t102)
  thm_store.set("COLLINEAR_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Cart[Real, _], ∀ y : Cart[Real, _], !(a == real_of_num(0)) → collinear({vec(0), op_pct(a, x), y}) == collinear({vec(0), x, y})"), t103))
}

///|
/// COLLINEAR_SCALE_ALL
fn step_9() -> Unit raise {
  let t106 = @simp.asm_simp_tac(@list.List([thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t105 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _), (b : _), (c : _)} == {a, c, b}"))]))
  let t104 = @simp.asm_simp_tac(@list.List([thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t104), t105), t106)
  thm_store.set("COLLINEAR_SCALE_ALL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ v : Cart[Real, _], ∀ w : Cart[Real, _], !(a == real_of_num(0)) && !(b == real_of_num(0)) → collinear({vec(0), op_pct(a, v), op_pct(b, w)}) == collinear({vec(0), v, w})"), t107))
}

///|
/// COPLANAR_SPECIAL_SCALE
fn step_10() -> Unit raise {
  let t109 = @simp.asm_simp_tac(@list.List([thm_store.get("SUBSET_AFFINE_HULL_SPECIAL_SCALE")]))
  let t108 = @simp.rewrite_tac(@list.List([@convex.thm("coplanar")]))
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t108), t109)
  thm_store.set("COPLANAR_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Cart[Real, _], ∀ y : Cart[Real, _], ∀ z : Cart[Real, _], !(a == real_of_num(0)) → coplanar({vec(0), op_pct(a, x), y, z}) == coplanar({vec(0), x, y, z})"), t110))
}

///|
/// COPLANAR_SCALE_ALL
fn step_11() -> Unit raise {
  let t115 = @simp.asm_simp_tac(@list.List([thm_store.get("COPLANAR_SPECIAL_SCALE")]))
  let t114 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _), (b : _), (c : _), (d : _)} == {a, c, d, b}"))]))
  let t113 = @simp.asm_simp_tac(@list.List([thm_store.get("COPLANAR_SPECIAL_SCALE")]))
  let t112 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _), (b : _), (c : _), (d : _)} == {a, c, d, b}"))]))
  let t111 = @simp.asm_simp_tac(@list.List([thm_store.get("COPLANAR_SPECIAL_SCALE")]))
  let t116 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t111), t112), t113), t114), t115)
  thm_store.set("COPLANAR_SCALE_ALL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ x : Cart[Real, _], ∀ y : Cart[Real, _], ∀ z : Cart[Real, _], !(a == real_of_num(0)) && !(b == real_of_num(0)) && !(c == real_of_num(0)) → coplanar({vec(0), op_pct(a, x), op_pct(b, y), op_pct(c, z)}) == coplanar({vec(0), x, y, z})"), t116))
}

///|
/// DROPOUT_BASIS_3
fn step_12() -> Unit raise {
  let t117 = @int.arith_rule(@term_syntax.parse_term("1 <= (i : Num) + 1"))
  let t118 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @vectors.thm("dropout"), @vectors.thm("basis"), @cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("VEC_COMPONENT"), @arith.thm("LT_IMP_LE"), @int.arith_rule(@term_syntax.parse_term("(i : Num) <= 2 → i + 1 <= 3")), t117])), @int.arith_tac)
  thm_store.set("DROPOUT_BASIS_3", @tactics.prove(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (basis : (Num) -> Cart[Real, 3])(1)) == (basis : (Num) -> Cart[Real, 2])(1) && (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (basis : (Num) -> Cart[Real, 3])(2)) == (basis : (Num) -> Cart[Real, 2])(2) && (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (basis : (Num) -> Cart[Real, 3])(3)) == (vec : (Num) -> Cart[Real, 2])(0)"), t118))
}

///|
/// COLLINEAR_BASIS_3
fn step_13() -> Unit raise {
  let t119 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @equal.gsym(@theorems.thm("EXISTS_REFL"))]))
  let t120 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH"), @realarith.thm("REAL_MUL_RID"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @calc_int.thm("REAL_MUL_RZERO"), @theorems.thm("UNWIND_THM1"), @vectors.thm("COLLINEAR_LEMMA")])), t119), @calc_rat.real_arith_tac)
  thm_store.set("COLLINEAR_BASIS_3", @tactics.prove(@term_syntax.parse_term("(collinear : ((Cart[Real, 3]) -> Bool) -> Bool)({(vec : (Num) -> Cart[Real, 3])(0), (basis : (Num) -> Cart[Real, 3])(3), (x : Cart[Real, 3])}) == ((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, x) == (vec : (Num) -> Cart[Real, 2])(0))"), t120))
}

///|
/// OPEN_DROPOUT_3
fn step_14() -> Unit raise {
  let t126 = @simp.simp_tac(@list.List([@vectors.thm("LINEAR_DROPOUT"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t125 = @tactics.match_mp_tac(@topology.thm("LINEAR_CONTINUOUS_AT"))
  let t124 = @tactics.disch_then(@tactics.match_mp_tac)
  let t123 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t121 = @term_syntax.parse_term("{(x : Cart[Real, 2]) | (P : (Cart[Real, 2]) -> Bool)(x)}")
  let t122 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3)"), t121]), @topology.thm("CONTINUOUS_OPEN_PREIMAGE_UNIV")))
  let t127 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t122), t123), t124), @tactics.gen_tac), t125), t126)
  thm_store.set("OPEN_DROPOUT_3", @tactics.prove(@term_syntax.parse_term("∀ P : (Cart[Real, 2]) -> Bool, open({(x : Cart[Real, 2]) | P(x)}) → open({(x : Cart[Real, 3]) | P(dropout(3, x))})"), t127))
}

///|
/// SLICE_DROPOUT_3
fn step_15() -> Unit raise {
  let t134 = @simp.simp_tac(@list.List([@vectors.thm("pushin"), @cart.thm("LAMBDA_BETA"), @arith.thm("LT_REFL"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t133 = @simp.asm_simp_tac(@list.List([@cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("DROPOUT_PUSHIN"), @calc_num.thm("ARITH")]))
  let t132 = @tactics.exists_tac(@term_syntax.parse_term("(pushin : (Num, Real, Cart[Real, 2]) -> Cart[Real, 3])(3, (t : Real), (y : Cart[Real, 2]))"))
  let t131 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t130 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 2])"))
  let t129 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INTER")]))
  let t128 = @simp.rewrite_tac(@list.List([@realanalysis.thm("slice")]))
  let t135 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t128), t129), t130), @tactics.eq_tac), t131), @tactics.disch_tac), t132), t133), t134)
  thm_store.set("SLICE_DROPOUT_3", @tactics.prove(@term_syntax.parse_term("∀ P : (Cart[Real, 2]) -> Bool, ∀ t : Real, slice(3, t, {(x : Cart[Real, 3]) | P(dropout(3, x))}) == {(x : Cart[Real, 2]) | P(x)}"), t135))
}

///|
/// NOT_COPLANAR_IMP_NOT_COLLINEAR_DROPOUT_3
fn step_16() -> Unit raise {
  let t206 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_REFL")]))
  let t205 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (a : Real) + ((b : Real) + (c : Real) * real_of_num(1))) == (c == x - a - b)"))]))
  let t204 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_ADD_RID")]))
  let t203 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t202 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t201 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)"))
  let t200 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t199 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV"), @cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @vectors.thm("dropout"), @vectors.thm("VECTOR_ADD_COMPONENT"), @cart.thm("LAMBDA_BETA"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VECTOR_3"), @vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH")]))
  let t198 = @simp.rewrite_tac(@list.List([@vectors.thm("SPAN_2"), @vectors.thm("SPAN_3")]))
  let t197 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, 3], IN(dropout(3, x), span({(u : Cart[Real, 2]), (v : Cart[Real, 2])})) → IN(x, span({vector([op_dollar(u, 1), op_dollar(u, 2), (r : Real)]), vector([op_dollar(v, 1), op_dollar(v, 2), (s : Real)]), basis(3)}))"), fn(x195 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x195
    @meson.asm_meson_tac(@list.List([th]))
  })
  let t194 = @simp.simp_tac(@list.List([@vectors.thm("SPAN_SUPERSET"), @sets.thm("IN_INSERT")]))
  let t193 = @simp.simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN")]))
  let t191 = @tactics.conv_tac(@calc_rat.real_ring)
  let t190 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x189 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@equal.sym(x189))
  }))
  let t185 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @vectors.thm("VEC_COMPONENT"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VECTOR_3"), @vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH")]))
  let t182 = @simp.gen_rewrite_rule(fn(x181 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x181
  }, @list.List([@cart.thm("CART_EQ")]))
  let t184 = @tactics.first_x_assum(fn(x183 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t182(x183))
  })
  let t177 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) / real_of_num(2) + ((b : Real) / real_of_num(2) + real_of_num(1) / real_of_num(2)) == real_of_num(1)) == (a + b == real_of_num(1))"))]))
  let t174 = @term_syntax.parse_term("real_of_num(1) / real_of_num(2)")
  let t175 = @term_syntax.parse_term("(b : Real) / real_of_num(2)")
  let t176 = @tactics.map_every(x171 => @tactics.exists_tac(x171), @list.List([@term_syntax.parse_term("(a : Real) / real_of_num(2)"), t175, t174]))
  let t192 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@convex.thm("AFFINE_HULL_3"), @sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")])), t176), t177), t184), t185), t190), t191), @tactics.all_tac])
  let t170 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b")))
  let t169 = @tactics.exists_tac(@term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)"))
  let t168 = @tactics.exists_tac(@term_syntax.parse_term("(vector : (List[Real]) -> Cart[Real, 3])([(op_dollar : (Cart[Real, 2], Num) -> Real)((v : Cart[Real, 2]), 1), (op_dollar : (Cart[Real, 2], Num) -> Real)(v, 2), (s : Real)])"))
  let t167 = @tactics.exists_tac(@term_syntax.parse_term("(vector : (List[Real]) -> Cart[Real, 3])([(op_dollar : (Cart[Real, 2], Num) -> Real)((u : Cart[Real, 2]), 1), (op_dollar : (Cart[Real, 2], Num) -> Real)(u, 2), (r : Real)])"))
  let t163 = @meson.meson_tac(@list.List([]))
  let t164 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((a : Real) == real_of_num(0)) → (a * (r : Real) + (x : Real) == (y : Real)) == (r == (y - x) / a)"))])), t163)
  let t162 = @simp.asm_simp_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_ADD_LID"), @realax.thm("REAL_MUL_LID"), @theorems.thm("EXISTS_REFL")]))
  let t165 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(a : Real) + (b : Real) == real_of_num(1)")), t162), t164])
  let t166 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(a : Real) == real_of_num(0)")), t165), @tactics.all_tac])
  let t161 = @tactics.subgoal_then(@term_syntax.parse_term("∃ r : Real, ∃ s : Real, (a : Real) * r + (b : Real) * s == -real_of_num(1)"), @tactics.strip_assume_tac)
  let t159 = @term_syntax.parse_term("(b : Real)")
  let t160 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Real)"), t159]))
  let t158 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t155 = @simp.gen_rewrite_rule(fn(x152 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s153 = @equal.rand_conv(x152)
    fn(x154 : @kernel.Term) -> @kernel.Thm raise {
      s153(x154)
    }
  }, @list.List([@convex.thm("AFFINE_HULL_2")]))
  let t157 = @tactics.first_x_assum(fn(x156 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t155(x156))
  })
  let t148 = @simp.asm_simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN")]))
  let t147 = @tactics.disch_then(@tactics.conjuncts_then2(x141 => @tactics.assume_tac(x141), x144 => @tactics.mp_tac(x144)))
  let t140 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY_SUBSET")]))
  let t138 = @term_syntax.parse_term("(v : Cart[Real, 2])")
  let t139 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, 2])"), t138]))
  let t137 = @simp.rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM"), @sets.thm("INSERT_SUBSET"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t136 = @simp.rewrite_tac(@list.List([@convex.thm("COLLINEAR_AFFINE_HULL"), @convex.thm("coplanar")]))
  let t207 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t136), t137), t139), t140), t147), t148), @tactics.strip_tac), t157), t158), t160), @tactics.strip_tac), t161), t166), t167), t168), t169), t170), @tactics.conj_tac), t192), t193), @tactics.disch_tac), t194), t197), @tactics.gen_tac), t198), t199), t200), t201), t202), t203), @tactics.strip_tac), t204), t205), t206)
  thm_store.set("NOT_COPLANAR_IMP_NOT_COLLINEAR_DROPOUT_3", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], !(coplanar : ((Cart[Real, 3]) -> Bool) -> Bool)({(vec : (Num) -> Cart[Real, 3])(0), (basis : (Num) -> Cart[Real, 3])(3), x, y}) → !(collinear : ((Cart[Real, 2]) -> Bool) -> Bool)({(vec : (Num) -> Cart[Real, 2])(0), (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, x), (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, y)})"), t207))
}

///|
/// SLICE_312
fn step_17() -> Unit raise {
  let t210 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("pushin"), @cart.thm("LAMBDA_BETA"), @vectors.thm("FORALL_3"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_3")]))
  let t209 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t208 = @tactics.repeat_tac(@tactics.gen_tac)
  let t211 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("EXTENSION"), @realanalysis.thm("IN_SLICE"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")])), t208), t209), @tactics.ap_thm_tac), @tactics.ap_term_tac), t210)
  thm_store.set("SLICE_312", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 3]) -> Bool, slice(1, (t : Real), s) == {(y : Cart[Real, 2]) | IN(vector([t, op_dollar(y, 1), op_dollar(y, 2)]), s)}"), t211))
}

///|
/// SLICE_123
fn step_18() -> Unit raise {
  let t214 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("pushin"), @cart.thm("LAMBDA_BETA"), @vectors.thm("FORALL_3"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_3")]))
  let t213 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t212 = @tactics.repeat_tac(@tactics.gen_tac)
  let t215 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("EXTENSION"), @realanalysis.thm("IN_SLICE"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")])), t212), t213), @tactics.ap_thm_tac), @tactics.ap_term_tac), t214)
  thm_store.set("SLICE_123", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 3]) -> Bool, slice(3, (t : Real), s) == {(y : Cart[Real, 2]) | IN(vector([op_dollar(y, 1), op_dollar(y, 2), t]), s)}"), t215))
}

///|
/// pad2d3d
fn step_19() -> Unit raise {
  thm_store.set("pad2d3d", @pair.new_definition(@term_syntax.parse_term("(pad2d3d : (Cart[Real, 2]) -> Cart[Real, 3])((x : Cart[Real, 2])) == lambda((i : Num) => if i < 3 { op_dollar(x, i) } else { real_of_num(0) })")))
}

///|
/// FORALL_PAD2D3D_THM
fn step_20() -> Unit raise {
  let t228 = @meson.asm_meson_tac(@list.List([]))
  let t227 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((i : Num) <= 3) == (i <= 2 || i == 3)"))]))
  let t226 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), thm_store.get("pad2d3d"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @int.arith_rule(@term_syntax.parse_term("((i : Num) < 3) == (i <= 2)"))]))
  let t225 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t222 = @term_syntax.parse_term("(lambda : ((Num) -> Real) -> Cart[Real, 2])((i : Num) => (op_dollar : (Cart[Real, 3], Num) -> Real)((y : Cart[Real, 3]), i))")
  let t229 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x224 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x223 : @kernel.Thm) => @bool.spec(t222, x223))(x224))
  }), t225), @tactics.ap_term_tac), t226), t227), t228)
  let t218 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @arith.thm("LT_REFL")]))
  let t217 = @simp.rewrite_tac(@list.List([thm_store.get("pad2d3d")]))
  let t230 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t217), t218), t229])
  let t216 = @tactics.repeat_tac(@tactics.strip_tac)
  let t231 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t216), t230)
  thm_store.set("FORALL_PAD2D3D_THM", @tactics.prove(@term_syntax.parse_term("∀ P : (Cart[Real, 3]) -> Bool, (∀ y : Cart[Real, 3], op_dollar(y, 3) == real_of_num(0) → P(y)) == (∀ x : Cart[Real, 2], P(pad2d3d(x)))"), t231))
}

///|
/// QUANTIFY_PAD2D3D_THM
fn step_21() -> Unit raise {
  let t233 = @meson.meson_tac(@list.List([]))
  let t232 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FORALL_PAD2D3D_THM"))]))
  let t234 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ y : _, (P : (_) -> Bool)(y)) == !(∀ x : _, !P(x))"))])), t232), t233)
  thm_store.set("QUANTIFY_PAD2D3D_THM", @tactics.prove(@term_syntax.parse_term("(∀ P : (Cart[Real, 3]) -> Bool, (∀ y : Cart[Real, 3], op_dollar(y, 3) == real_of_num(0) → P(y)) == (∀ x : Cart[Real, 2], P(pad2d3d(x)))) && (∀ P : (Cart[Real, 3]) -> Bool, (∃ y : Cart[Real, 3], op_dollar(y, 3) == real_of_num(0) && P(y)) == (∃ x : Cart[Real, 2], P(pad2d3d(x))))"), t234))
}

///|
/// LINEAR_PAD2D3D
fn step_22() -> Unit raise {
  let t237 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t236 = @tactics.repeat_tac(@tactics.strip_tac)
  let t235 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @int.arith_rule(@term_syntax.parse_term("(i : Num) < 3 → i <= 2"))]))
  let t238 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("linear"), thm_store.get("pad2d3d")])), t235), t236), t237), @calc_rat.real_arith_tac)
  thm_store.set("LINEAR_PAD2D3D", @tactics.prove(@term_syntax.parse_term("linear(pad2d3d)"), t238))
}

///|
/// INJECTIVE_PAD2D3D
fn step_23() -> Unit raise {
  let t240 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= 2 → i <= 3"))]))
  let t239 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((i : Num) < 3) == (i <= 2)"))]))
  let t241 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), thm_store.get("pad2d3d"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_3"), @cart.thm("DIMINDEX_2")])), t239), t240)
  thm_store.set("INJECTIVE_PAD2D3D", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], pad2d3d(x) == pad2d3d(y) → x == y"), t241))
}

///|
/// NORM_PAD2D3D
fn step_24() -> Unit raise {
  let t242 = @tactics.then_tac(@simp.simp_tac(@list.List([@vectors.thm("NORM_EQ"), @vectors.thm("DOT_2"), @vectors.thm("DOT_3"), thm_store.get("pad2d3d"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")])), @calc_rat.real_arith_tac)
  thm_store.set("NORM_PAD2D3D", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], norm(pad2d3d(x)) == norm(x)"), t242))
}

///|
/// PAD2D3D_QUANTIFY_CONV
fn step_25() -> Unit raise {
  let gv = @basics.genvar(@term_syntax.parse_type("Cart[Real, 2]"))
  let pth = @equal.conv_rule(@equal.binop_conv(@equal.binder_conv(@equal.rand_conv(@equal.gen_alpha_conv(gv)))), thm_store.get("QUANTIFY_PAD2D3D_THM"))
  let conv1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x243 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x243
  }, @list.List([pth]))
  let dest_quant : (@kernel.Term) -> (@kernel.Term, @kernel.Term) raise = fn(x244 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
    let tm = x244
    try {
      @basics.dest_forall(tm)
    } catch {
      Failure(_) => @basics.dest_exists(tm)
      e => raise e
    }
  }
  pad2d3d_quantify_conv_c.set(fn(x245 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x245
    let th = conv1(tm_1)
    let name = @kernel.dest_var(dest_quant(tm_1).0).0
    let ty = @kernel.dest_var(dest_quant(@kernel.rand(@kernel.concl(th))).0).1
    @equal.conv_rule(@equal.rand_conv(@equal.gen_alpha_conv(@kernel.mk_var(name, ty))), th)
  })
}

///|
let pad2d3d_quantify_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("PAD2D3D_QUANTIFY_CONV")

///|
/// `PAD2D3D_QUANTIFY_CONV`
pub fn pad2d3d_quantify_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (pad2d3d_quantify_conv_c.get())(x)
}

///|
/// PAD2D3D_TAC
fn step_26() -> Unit raise {
  let pad2d3d_tm = @term_syntax.parse_term("pad2d3d")
  let pths = @list.List([thm_store.get("LINEAR_PAD2D3D"), thm_store.get("INJECTIVE_PAD2D3D"), thm_store.get("NORM_PAD2D3D")])
  let t246 = @meson.meson_tac(@list.List([thm_store.get("LINEAR_PAD2D3D"), @vectors.thm("LINEAR_0")]))
  let t247 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES")])), t246)
  let cth = @tactics.prove(@term_syntax.parse_term("{} == IMAGE(pad2d3d, {}) && vec(0) == pad2d3d(vec(0))"), t247)
  let lasttac : @tactics.Tactic = @simp.gen_rewrite_tac(fn(x248 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s249 = @equal.redepth_conv(x248)
    fn(x250 : @kernel.Term) -> @kernel.Thm raise {
      s249(x250)
    }
  }, @list.List([@determinants.linear_invariants(pad2d3d_tm)(pths)]))
  pad2d3d_tac_c.set(fn(x251 : @tactics.Goal) -> @tactics.Goalstate raise {
    let gl = x251
    let t255 = @tactics.conv_tac(@equal.depth_conv(pad2d3d_quantify_conv))
    @tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x252 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s253 = @equal.once_depth_conv(x252)
      fn(x254 : @kernel.Term) -> @kernel.Thm raise {
        s253(x254)
      }
    }, @list.List([cth])), t255), lasttac)(gl)
  })
}

///|
let pad2d3d_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("PAD2D3D_TAC")

///|
/// `PAD2D3D_TAC`
pub fn pad2d3d_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (pad2d3d_tac_c.get())(x)
}

///|
/// plane
fn step_27() -> Unit raise {
  thm_store.set("plane", @pair.new_definition(@term_syntax.parse_term("(plane : ((Cart[Real, _]) -> Bool) -> Bool)((x : (Cart[Real, _]) -> Bool)) == (∃ u : Cart[Real, _], ∃ v : Cart[Real, _], ∃ w : Cart[Real, _], !collinear({u, v, w}) && x == hull(affine, {u, v, w}))")))
}

///|
/// PLANE_TRANSLATION_EQ
fn step_28() -> Unit raise {
  let t257 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("plane")])), (x256 : @tactics.Goal) => @determinants.geom_translate_tac(@list.List([]), x256))
  thm_store.set("PLANE_TRANSLATION_EQ", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, plane(IMAGE((x : Cart[Real, N]) => a + x, s)) == plane(s)"), t257))
}

///|
/// PLANE_TRANSLATION
fn step_29() -> Unit raise {
  let t258 = @simp.rewrite_tac(@list.List([thm_store.get("PLANE_TRANSLATION_EQ")]))
  thm_store.set("PLANE_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, plane(s) → plane(IMAGE((x : Cart[Real, N]) => a + x, s))"), t258))
}

///|
/// Multivariate/flyspeck.ml:316
fn step_30() -> Unit {
  @vectors.add_translation_invariants(@list.List([thm_store.get("PLANE_TRANSLATION_EQ")]))
}

///|
/// PLANE_LINEAR_IMAGE_EQ
fn step_31() -> Unit raise {
  let t273 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t274 = @list.List([@meson.asm_meson_tac(@list.List([@determinants.thm("COLLINEAR_LINEAR_IMAGE_EQ")])), t273])
  let t272 = @tactics.repeat_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.abs_tac))
  let t271 = @simp.asm_simp_tac(@list.List([@convex.thm("AFFINE_HULL_LINEAR_IMAGE")]))
  let t270 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(f : (_) -> _)((a : _)), f((b : _)), f((c : _))} == IMAGE(f, {a, b, c})"))]))
  let t275 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_IMAGE"), @sets.thm("IN_UNIV")])), t270), t271), t272), @tactics.binop_tac), t274)
  let t268 = @sets.set_tac(@list.List([]))
  let t269 = @list.List([@simp.asm_rewrite_tac(@list.List([@misc.thm("HULL_SUBSET")])), t268])
  let t267 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET({(u : Cart[Real, N]), (v : Cart[Real, N]), (w : Cart[Real, N])}, IMAGE((f : (Cart[Real, M]) -> Cart[Real, N]), (p : (Cart[Real, M]) -> Bool)))"), x264 => @tactics.mp_tac(x264))
  let t263 = @simp.asm_rewrite_tac(@list.List([]))
  let t262 = @tactics.repeat_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.abs_tac))
  let t276 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])), t262), @tactics.eq_tac), @tactics.disch_tac), t263), t267), t269), t275])
  let t261 = @tactics.exists_tac(@term_syntax.parse_term("∃ u : Cart[Real, N], IN(u, IMAGE((f : (Cart[Real, M]) -> Cart[Real, N]), UNIV)) && (∃ v : Cart[Real, N], IN(v, IMAGE(f, UNIV)) && (∃ w : Cart[Real, N], IN(w, IMAGE(f, UNIV)) && !collinear({u, v, w}) && IMAGE(f, (p : (Cart[Real, M]) -> Bool)) == hull(affine, {u, v, w})))"))
  let t260 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t259 = @simp.rewrite_tac(@list.List([thm_store.get("plane")]))
  let t277 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t259), t260), t261), @tactics.conj_tac), t276)
  thm_store.set("PLANE_LINEAR_IMAGE_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ p : (Cart[Real, M]) -> Bool, linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) → plane(IMAGE(f, p)) == plane(p)"), t277))
}

///|
/// PLANE_LINEAR_IMAGE
fn step_32() -> Unit raise {
  let t278 = @meson.meson_tac(@list.List([thm_store.get("PLANE_LINEAR_IMAGE_EQ")]))
  thm_store.set("PLANE_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ p : (Cart[Real, M]) -> Bool, linear(f) && plane(p) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) → plane(IMAGE(f, p))"), t278))
}

///|
/// Multivariate/flyspeck.ml:346
fn step_33() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("PLANE_LINEAR_IMAGE_EQ")]))
}

///|
/// AFFINE_PLANE
fn step_34() -> Unit raise {
  let t279 = @simp.simp_tac(@list.List([thm_store.get("plane"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @convex.thm("AFFINE_AFFINE_HULL")]))
  thm_store.set("AFFINE_PLANE", @tactics.prove(@term_syntax.parse_term("∀ p : (Cart[Real, _]) -> Bool, plane(p) → affine(p)"), t279))
}

///|
/// ROTATION_PLANE_HORIZONTAL
fn step_35() -> Unit raise {
  let t280 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t281 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("SPAN_EQ_SELF"), @vectors.thm("subspace"), @sets.thm("IN_ELIM_THM")])), t280), @calc_rat.real_arith_tac)
  let lemma = @tactics.prove(@term_syntax.parse_term("span({(z : Cart[Real, 3]) | op_dollar(z, 3) == real_of_num(0)}) == {(z : Cart[Real, 3]) | op_dollar(z, 3) == real_of_num(0)}"), t281)
  let t379 = @meson.meson_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA"), @sets.thm("INSERT_AC")]))
  let t378 = @simp.once_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_EQ")]))
  let t377 = @simp.rewrite_tac(@list.List([@vectors.thm("SPAN_BREAKDOWN_EQ"), @vectors.thm("SPAN_EMPTY"), @sets.thm("IN_SING")]))
  let t374 = @vectors.vector_arith(@term_syntax.parse_term("((b : Cart[Real, 3]) - (a : Cart[Real, 3]) == (c : Cart[Real, 3]) - a) == (b == c)"))
  let t375 = @sets.set_rule(@term_syntax.parse_term("!((a : _) == (b : _)) → DELETE({a, b}, a) == {b}"))
  let t376 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("!((a : _) == (b : _)) → DELETE({a, b}, b) == {a}")), t375, t374]))
  let t373 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_OR_THM"), @theorems.thm("UNWIND_THM2")]))
  let t372 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @theorems.thm("RIGHT_OR_DISTRIB")]))
  let t371 = @simp.rewrite_tac(@list.List([@vectors.thm("independent"), @class.thm("CONTRAPOS_THM"), @vectors.thm("dependent")]))
  let t370 = @simp.once_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_3")]))
  let t369 = @simp.rewrite_tac(@list.List([]))
  let t366 = @simp.gen_rewrite_rule(fn(x365 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x359 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s360 = @equal.rand_conv(x359)
      fn(x361 : @kernel.Term) -> @kernel.Thm raise {
        s360(x361)
      }
    })((fn(x362 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s363 = @equal.rand_conv(x362)
      fn(x364 : @kernel.Term) -> @kernel.Thm raise {
        s363(x364)
      }
    })(x365))
  }, @list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _), (b : _), (c : _)} == {b, a, c}"))]))
  let t368 = @tactics.first_x_assum(fn(x367 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t366(x367))
  })
  let t355 = @tactics.disch_then(@tactics.match_mp_tac)
  let t354 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((b : Cart[Real, 3]) - (a : Cart[Real, 3]) == (c : Cart[Real, 3]) - a) == (b == c)")), @calc_num.thm("ARITH")]))
  let t353 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES"), @sets.thm("IN_SING"), @sets.thm("NOT_IN_EMPTY")]))
  let t352 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("{(b : Cart[Real, 3]) - (a : Cart[Real, 3]), (c : Cart[Real, 3]) - a}"), @vectors.thm("INDEPENDENT_BOUND_GENERAL")))
  let t351 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@arith.thm("LE_REFL"), @vectors.thm("DIM_INJECTIVE_LINEAR_IMAGE"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_INJECTIVE")]))])
  let t350 = @tactics.exists_tac(@term_syntax.parse_term("dim({(b : Cart[Real, 3]) - (a : Cart[Real, 3]), (c : Cart[Real, 3]) - a})"))
  let t349 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t347 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @vectors.thm("VECTOR_3")]))
  let t343 = @term_syntax.parse_term("(vector : (List[Real]) -> Cart[Real, 3])([real_of_num(0), real_of_num(0), real_of_num(1)])")
  let t346 = @tactics.disch_then(fn(x345 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x344 : @kernel.Thm) => @bool.spec(t343, x344))(x345))
  })
  let t339 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @vectors.thm("SPAN_UNIV"), @sets.thm("IN_ELIM_THM")]))
  let t338 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) <= 2) == (3 <= x)"))]))
  let t337 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(r : Bool) && (!(p : Bool) → (q : Bool)) → (q → r) → p")))
  let t336 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV"), @vectors.thm("DIM_UNIV"), @cart.thm("DIMINDEX_3"), lemma]))
  let t335 = @term_syntax.parse_term("(UNIV : (Cart[Real, 3]) -> Bool)")
  let t348 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(z : Cart[Real, 3]) | op_dollar(z, 3) == real_of_num(0)}"), t335]), @vectors.thm("DIM_EQ_SPAN"))), t336), t337), t338), t339), t346), t347), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t334 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t333 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t332 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IMAGE_SUBSET"), @vectors.thm("SPAN_INC"), @sets.thm("SUBSET_TRANS")])), @tactics.all_tac])
  let t331 = @tactics.match_mp_tac(@vectors.thm("DIM_EQ_SPAN"))
  let t330 = @simp.gen_rewrite_tac(fn(x327 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s328 = @equal.rand_conv(x327)
    fn(x329 : @kernel.Term) -> @kernel.Thm raise {
      s328(x329)
    }
  }, @list.List([@equal.gsym(lemma)]))
  let t326 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("SPAN_LINEAR_IMAGE"))]))
  let t323 = @drule.match_mp(@determinants.thm("ORTHOGONAL_TRANSFORMATION_LINEAR"))
  let t325 = @tactics.first_assum(fn(x324 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t323(x324))
  })
  let t319 = @simp.asm_rewrite_tac(@list.List([]))
  let t318 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, 3]) -> Cart[Real, 3])"))
  let t317 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t315 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES")]))
  let t314 = @simp.simp_tac(@list.List([@vectors.thm("DIM_SPAN"), @vectors.thm("DIM_LE_CARD"), @sets.thm("FINITE_RULES")]))
  let t313 = @tactics.exists_tac(@term_syntax.parse_term("CARD({(b : Cart[Real, 3]) - (a : Cart[Real, 3]), (c : Cart[Real, 3]) - a})"))
  let t316 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("LET_TRANS")), t313), t314), t315), @int.arith_tac), @tactics.all_tac])
  let t312 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_3")]))
  let t311 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("span({(b : Cart[Real, 3]) - (a : Cart[Real, 3]), (c : Cart[Real, 3]) - a})"), @determinants.thm("ROTATION_LOWDIM_HORIZONTAL")))
  let t310 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : Cart[Real, B]) - (a : Cart[Real, B]) | x == (b : Cart[Real, B]) || x == (c : Cart[Real, B])} == {b - a, c - a}"))]))
  let t309 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, 3]) + (a + (x : Cart[Real, 3])) == x")), @sets.thm("IMAGE_ID")]))
  let t308 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IMAGE((x : Cart[Real, 3]) => -(a : Cart[Real, 3]) + x, {a + (x : Cart[Real, 3]) | IN(x, (s : (Cart[Real, 3]) -> Bool))}) == IMAGE((x : Cart[Real, 3]) => -a + (a + x), s)"))]))
  let t307 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Cart[Real, 3])"))
  let t306 = @simp.asm_simp_tac(@list.List([@convex.thm("AFFINE_HULL_INSERT_SPAN"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t305 = @tactics.disch_then(@tactics.conjuncts_then2(x299 => @tactics.assume_tac(x299), x302 => @tactics.subst1_tac(x302)))
  let t296 = @term_syntax.parse_term("(b : Cart[Real, 3]) == (c : Cart[Real, 3])")
  let t297 = @term_syntax.parse_term("(a : Cart[Real, 3]) == (c : Cart[Real, 3])")
  let t298 = @tactics.map_every(fn(x293 : @kernel.Term) -> @tactics.Tactic raise {
    let t = x293
    let t295 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), @tactics.all_tac])
    @tactics.thenl(@class.asm_cases_tac(t), t295)
  }, @list.List([@term_syntax.parse_term("(a : Cart[Real, 3]) == (b : Cart[Real, 3])"), t297, t296]))
  let t290 = @term_syntax.parse_term("(c : Cart[Real, 3])")
  let t291 = @term_syntax.parse_term("(b : Cart[Real, 3])")
  let t292 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Cart[Real, 3])"), t291, t290]))
  let t289 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t286 = @simp.gen_rewrite_rule(fn(x285 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x285
  }, @list.List([thm_store.get("plane")]))
  let t288 = @tactics.first_assum(fn(x287 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t286(x287))
  })
  let t380 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t288), t289), t292), t298), t305), t306), t307), t308), t309), t310), t311), t312), @tactics.ants_tac), t316), t317), t318), @tactics.strip_tac), t319), t325), t326), t330), t331), @tactics.conj_tac), t332), t333), t334), @tactics.conj_tac), t348), t349), t350), @tactics.conj_tac), t351), t352), t353), t354), t355), t368), t369), t370), t371), t372), t373), t376), t377), t378), t379)
  thm_store.set("ROTATION_PLANE_HORIZONTAL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 3]) -> Bool, plane(s) → (∃ a : Cart[Real, 3], ∃ f : (Cart[Real, 3]) -> Cart[Real, 3], orthogonal_transformation(f) && det(matrix(f)) == real_of_num(1) && IMAGE(f, IMAGE((x : Cart[Real, 3]) => a + x, s)) == {(z : Cart[Real, 3]) | op_dollar(z, 3) == real_of_num(0)})"), t380))
}

///|
/// ROTATION_HORIZONTAL_PLANE
fn step_36() -> Unit raise {
  let t409 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("MATRIX_ID"), @determinants.thm("DET_I")]))
  let t408 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_COMPOSE")), @determinants.thm("ORTHOGONAL_TRANSFORMATION_LINEAR")]))
  let t407 = @simp.rewrite_tac(@list.List([@equal.gsym(@determinants.thm("DET_MUL"))]))
  let t406 = @tactics.exists_tac(@term_syntax.parse_term("det(matrix((f : (Cart[Real, 3]) -> Cart[Real, 3])))"))
  let t405 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("∀ f : Real, f * (g : Real) == real_of_num(1) && f == real_of_num(1) → g == real_of_num(1)")))
  let t403 = @vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, 3]) + (a + (x : Cart[Real, 3])) == x"))
  let t404 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @sets.thm("IMAGE_ID"), t403]))
  let t402 = @tactics.first_x_assum(fn(x401 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x401))
  })
  let t396 = @term_syntax.parse_term("(g : (Cart[Real, 3]) -> Cart[Real, 3])")
  let t397 = @tactics.map_every(x393 => @tactics.exists_tac(x393), @list.List([@term_syntax.parse_term("-(a : Cart[Real, 3])"), t396]))
  let t389 = @drule.match_mp(@determinants.thm("ORTHOGONAL_TRANSFORMATION_INVERSE"))
  let t390 = @tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, 3]) -> Cart[Real, 3])"))(@tactics.strip_assume_tac)
  let t392 = @tactics.first_assum(fn(x391 : @kernel.Thm) -> @tactics.Tactic raise {
    t390(t389(x391))
  })
  let t387 = @tactics.x_choose_then(@term_syntax.parse_term("(f : (Cart[Real, 3]) -> Cart[Real, 3])"))(@tactics.strip_assume_tac)
  let t388 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : Cart[Real, 3])"))(t387))
  let t384 = @drule.match_mp(thm_store.get("ROTATION_PLANE_HORIZONTAL"))
  let t386 = @tactics.first_x_assum(fn(x385 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t384(x385))
  })
  let t410 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t386), t388), t392), t397), t402), t404), t405), t406), t407), t408), t409)
  thm_store.set("ROTATION_HORIZONTAL_PLANE", @tactics.prove(@term_syntax.parse_term("∀ p : (Cart[Real, 3]) -> Bool, plane(p) → (∃ a : Cart[Real, 3], ∃ f : (Cart[Real, 3]) -> Cart[Real, 3], orthogonal_transformation(f) && det(matrix(f)) == real_of_num(1) && IMAGE((x : Cart[Real, 3]) => a + x, IMAGE(f, {(z : Cart[Real, 3]) | op_dollar(z, 3) == real_of_num(0)})) == p)"), t410))
}

///|
/// COPLANAR
fn step_37() -> Unit raise {
  let t536 = @sets.set_tac(@list.List([]))
  let t535 = @simp.rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE"), @sets.thm("IMAGE_CLAUSES"), @vectors.thm("VECTOR_ADD_SUB")]))
  let t534 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t533 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@sets.thm("SUBSET_TRANS")))
  let t531 = @simp.once_rewrite_rule(@list.List([@vectors.thm("VECTOR_ADD_SYM")]))(@vectors.thm("VECTOR_SUB_ADD"))
  let t532 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @sets.thm("IMAGE_ID"), t531]))
  let t528 = @drule.match_mp(@sets.thm("IMAGE_SUBSET"))
  let t525 = @term_syntax.parse_term("(x : Cart[Real, N]) => (u : Cart[Real, N]) + x")
  let t530 = @tactics.first_assum(fn(x529 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x527 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x526 : @kernel.Thm) => @bool.ispec(t525, x526))(x527))
    })(t528(x529))
  })
  let t521 = @tactics.disch_then(x518 => @tactics.subst1_tac(x518))
  let t516 = @meson.asm_meson_tac(@list.List([@vectors.thm("INDEPENDENT_NONZERO"), @sets.thm("IN_INSERT")]))
  let t515 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((u : Cart[Real, _]) == vector_add(u, (a : Cart[Real, _]))) == (a == vec(0))"))]))
  let t517 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")])), t515), t516), @tactics.all_tac])
  let t509 = @drule.part_match(fn(x508 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x508))
  }, @convex.thm("AFFINE_HULL_INSERT_SPAN"))
  let t503 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @vectors.thm("VECTOR_ADD_RID")]))
  let t502 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), @sets.thm("FINITE_RULES")]))
  let t500 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t501 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(b : Cart[Real, N])")), t500), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t499 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_RULES"), @sets.thm("SUBSET_REFL")]))
  let t497 = @term_syntax.parse_term("(x : Cart[Real, N]) => if x == (a : Cart[Real, N]) { (u : Real) - real_of_num(1) } else { real_of_num(1) }")
  let t498 = @tactics.map_every(x494 => @tactics.exists_tac(x494), @list.List([@term_syntax.parse_term("{(a : Cart[Real, N]), (b : Cart[Real, N])}"), t497]))
  let t493 = @simp.rewrite_tac(@list.List([@vectors.thm("DEPENDENT_EXPLICIT")]))
  let t490 = @simp.gen_rewrite_rule(fn(x489 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x489
  }, @list.List([@vectors.thm("independent")]))
  let t492 = @tactics.first_x_assum(fn(x491 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t490(x491))
  })
  let t483 = @term_syntax.parse_term("(u : Real)")
  let t485 = @tactics.disch_then((x484 : @kernel.Thm) => @tactics.x_choose_tac(t483, x484))
  let t482 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IN_INSERT"), @vectors.thm("INDEPENDENT_NONZERO")])), @tactics.all_tac])
  let t481 = @simp.asm_rewrite_tac(@list.List([]))
  let t480 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM"), @vectors.thm("VECTOR_SUB_EQ"), @vectors.vector_arith(@term_syntax.parse_term("(vector_sub((b : Cart[Real, _]), (a : Cart[Real, _])) == op_pct((c : Real), vector_neg(a))) == (vector_add(op_pct(real_sub(c, real_of_num(1)), a), op_pct(real_of_num(1), b)) == vec(0))"))]))
  let t478 = @vectors.vector_arith(@term_syntax.parse_term("(u : Cart[Real, N]) + (b : Cart[Real, N]) - (u + (a : Cart[Real, N])) == b - a"))
  let t479 = @vectors.vector_arith(@term_syntax.parse_term("(u : Cart[Real, N]) - (u + (a : Cart[Real, N])) == -a"))
  let t504 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("COLLINEAR_3"), @vectors.thm("COLLINEAR_LEMMA"), @vectors.vector_arith(@term_syntax.parse_term("(vector_neg((x : Cart[Real, _])) == vec(0)) == (x == vec(0))")), t479, t478])), t480), t481), @tactics.conj_tac), t482), t485), t492), t493), t498), t499), @tactics.conj_tac), t501), t502), t503), @tactics.all_tac])
  let t475 = @term_syntax.parse_term("(u : Cart[Real, N]) + (b : Cart[Real, N])")
  let t476 = @term_syntax.parse_term("(u : Cart[Real, N]) + (a : Cart[Real, N])")
  let t477 = @tactics.map_every(x472 => @tactics.exists_tac(x472), @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t476, t475]))
  let t469 = @drule.match_mp(@sets.thm("SUBSET_TRANS"))
  let t471 = @tactics.disch_then(fn(x470 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t469(x470))
  })
  let t465 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("IMP_CONJ_ALT"))]))
  let t464 = @tactics.undisch_tac(@term_syntax.parse_term("SUBSET(span({(v : Cart[Real, N]) - (u : Cart[Real, N]), (w : Cart[Real, N]) - u}), span({(a : Cart[Real, N]), (b : Cart[Real, N])}))"))
  let t463 = @tactics.disch_then(@tactics.conjuncts_then2(x457 => @tactics.assume_tac(x457), x460 => @tactics.subst_all_tac(x460)))
  let t455 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t456 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Cart[Real, N])"), t455]))
  let t454 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t453 = @tactics.conv_tac(@equal.land_conv(@sets.has_size_conv))
  let t451 = @tactics.conjuncts_then2(x448 => @tactics.mp_tac(x448), @tactics.strip_assume_tac)
  let t452 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"))(t451))
  let t446 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES")]))
  let t445 = @simp.simp_tac(@list.List([@vectors.thm("DIM_LE_CARD"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_RULES")]))
  let t444 = @tactics.exists_tac(@term_syntax.parse_term("CARD({(v : Cart[Real, N]) - (u : Cart[Real, N]), (w : Cart[Real, N]) - u})"))
  let t443 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t447 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t443), t444), t445), t446), @int.arith_tac), @tactics.all_tac])
  let t441 = @term_syntax.parse_term("2")
  let t442 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(v : Cart[Real, N]) - (u : Cart[Real, N]), (w : Cart[Real, N]) - u}"), t441]), @vectors.thm("LOWDIM_EXPAND_BASIS")))
  let t440 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES")]))
  let t439 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @vectors.thm("VECTOR_ADD_SUB"), @sets.thm("IMAGE_ID"), @sets.thm("SIMPLE_IMAGE")]))
  let t436 = @drule.match_mp(@sets.thm("IMAGE_SUBSET"))
  let t433 = @term_syntax.parse_term("(x : Cart[Real, N]) => x - (u : Cart[Real, N])")
  let t438 = @tactics.disch_then(fn(x437 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x435 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x434 : @kernel.Thm) => @bool.ispec(t433, x434))(x435))
    })(t436(x437))
  })
  let t429 = @simp.once_rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE_GEN")]))
  let t427 = @simp.rewrite_tac(@list.List([@convex.thm("AFFINE_HULL_INSERT_SUBSET_SPAN")]))
  let t425 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("SUBSET_TRANS")))
  let t428 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x426 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t425(x426))
  }), t427), @tactics.all_tac])
  let t424 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((s : (Cart[Real, N]) -> Bool), {(u : Cart[Real, N]) + x | x : Cart[Real, N] | IN(x, span({(y : Cart[Real, N]) - u | IN(y, {(v : Cart[Real, N]), (w : Cart[Real, N])})}))})"), x421 => @tactics.mp_tac(x421))
  let t418 = @term_syntax.parse_term("(w : Cart[Real, N])")
  let t419 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t420 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, N])"), t419, t418]))
  let t416 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t417 = @list.List([@meson.meson_tac(@list.List([])), t416])
  let t415 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM2")]))
  let t414 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ x : _, ∃ u : _, ∃ v : _, ∃ w : _, (p : (_, _, _, _) -> Bool)(x, u, v, w)) == (∃ u : _, ∃ v : _, ∃ w : _, ∃ x : _, p(x, u, v, w))"))]))
  let t413 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t412 = @tactics.conv_tac(@equal.sym_conv)
  let t411 = @simp.rewrite_tac(@list.List([@convex.thm("coplanar"), thm_store.get("plane")]))
  let t537 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.gen_tac), t411), t412), t413), t414), t415), @tactics.eq_tac), t417), t420), @tactics.disch_tac), t424), t428), t429), t438), t439), t440), t442), @tactics.ants_tac), t447), t452), t453), t454), t456), t463), t464), t465), t471), t477), @tactics.conj_tac), t504), fn(x514 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x513 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x511 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x510 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t509(x510))
        })(@kernel.rand(x511))
      })((fn(x512 : @tactics.Goal) -> @kernel.Term {
        x512.1
      })(x513))
    })(x514)(x514)
  }), @tactics.ants_tac), t517), t521), t530), t532), t533), t534), t535), t536)
  thm_store.set("COPLANAR", @tactics.prove(@term_syntax.parse_term("2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (∀ s : (Cart[Real, N]) -> Bool, (coplanar : ((Cart[Real, N]) -> Bool) -> Bool)(s) == (∃ x : (Cart[Real, N]) -> Bool, (plane : ((Cart[Real, N]) -> Bool) -> Bool)(x) && (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)(s, x)))"), t537))
}

///|
/// COPLANAR_DET_EQ_0
fn step_38() -> Unit raise {
  let t653 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t652 = @tactics.match_mp_tac(@vectors.thm("SPAN_SUPERSET"))
  let t651 = @tactics.repeat_tac(@tactics.conj_tac)
  let t650 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t654 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((v1 : Cart[Real, N]) == (v0 : Cart[Real, N]) + (x : Cart[Real, N])) == (x == v1 - v0)"))])), t650), t651), t652), t653)
  let t649 = @simp.rewrite_tac(@list.List([@vectors.thm("SPAN_0")]))
  let t655 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)")), t649), @vectors.vector_arith_tac), t654])
  let t648 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_SUBSET"), @sets.thm("EMPTY_SUBSET"), @sets.thm("IN_IMAGE")]))
  let t647 = @simp.asm_simp_tac(@list.List([@sets.thm("IMAGE_SUBSET")]))
  let t646 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((v : Cart[Real, 3]) => (v0 : Cart[Real, 3]) + v, span({(v1 : Cart[Real, 3]) - v0, (v2 : Cart[Real, 3]) - v0, (v3 : Cart[Real, 3]) - v0}))"))
  let t645 = @tactics.match_mp_tac(@sets.thm("SUBSET_TRANS"))
  let t644 = @simp.rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE"), @sets.thm("IMAGE_CLAUSES"), @sets.thm("IMAGE_ID"), @vectors.thm("VECTOR_ADD_SUB")]))
  let t643 = @simp.once_rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE_GEN")]))
  let t642 = @tactics.disch_then(x639 => @tactics.subst1_tac(x639))
  let t637 = @meson.asm_meson_tac(@list.List([@vectors.thm("INDEPENDENT_NONZERO"), @sets.thm("IN_INSERT")]))
  let t636 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((u : Cart[Real, _]) == vector_add(u, (a : Cart[Real, _]))) == (a == vec(0))"))]))
  let t638 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")])), t636), t637), @tactics.all_tac])
  let t630 = @drule.part_match(fn(x629 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x629))
  }, @convex.thm("AFFINE_HULL_INSERT_SPAN"))
  let t623 = @term_syntax.parse_term("(v0 : Cart[Real, 3]) + (b : Cart[Real, 3])")
  let t624 = @term_syntax.parse_term("(v0 : Cart[Real, 3]) + (a : Cart[Real, 3])")
  let t625 = @tactics.map_every(x620 => @tactics.exists_tac(x620), @list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t624, t623]))
  let t619 = @simp.simp_tac(@list.List([thm_store.get("COPLANAR"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), thm_store.get("plane")]))
  let t618 = @tactics.disch_then(@tactics.conjuncts_then2(x612 => @tactics.assume_tac(x612), x615 => @tactics.subst_all_tac(x615)))
  let t610 = @term_syntax.parse_term("(b : Cart[Real, 3])")
  let t611 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Cart[Real, 3])"), t610]))
  let t609 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t608 = @tactics.conv_tac(@equal.land_conv(@sets.has_size_conv))
  let t606 = @tactics.conjuncts_then2(x603 => @tactics.mp_tac(x603), @tactics.strip_assume_tac)
  let t607 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : (Cart[Real, 3]) -> Bool)"))(t606))
  let t602 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) <= 2) == (n < 3)")), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t601 = @term_syntax.parse_term("2")
  let t656 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(v1 : Cart[Real, 3]) - (v0 : Cart[Real, 3]), (v2 : Cart[Real, 3]) - v0, (v3 : Cart[Real, 3]) - v0}"), t601]), @vectors.thm("LOWDIM_EXPAND_BASIS")))), t602), t607), t608), t609), t611), t618), t619), t625), fn(x635 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x634 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x632 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x631 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t630(x631))
        })(@kernel.rand(x632))
      })((fn(x633 : @tactics.Goal) -> @kernel.Term {
        x633.1
      })(x634))
    })(x635)(x635)
  }), @tactics.ants_tac), t638), t642), t643), t644), t645), t646), t647), t648), @tactics.conj_tac), t655)
  let t600 = @simp.asm_rewrite_tac(@list.List([]))
  let t599 = @tactics.match_mp_tac(@vectors.thm("SPAN_SUB"))
  let t598 = @tactics.disch_then(fn(x592 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x592
    let t597 = @simp.gen_rewrite_tac(fn(x594 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s595 = @equal.land_conv(x594)
      fn(x596 : @kernel.Term) -> @kernel.Thm raise {
        s595(x596)
      }
    }, @list.List([th]))
    @tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t597)
  })
  let t591 = @tactics.mp_tac(@vectors.vector_arith(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], x - y == x - (a : Cart[Real, 3]) - (y - a)")))
  let t590 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_SUBSET"), @sets.thm("EMPTY_SUBSET")]))
  let t589 = @tactics.match_mp_tac(@vectors.thm("SPAN_MONO"))
  let t588 = @simp.gen_rewrite_tac(fn(x585 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s586 = @equal.rand_conv(x585)
    fn(x587 : @kernel.Term) -> @kernel.Thm raise {
      s586(x587)
    }
  }, @list.List([@equal.gsym(@vectors.thm("SPAN_SPAN"))]))
  let t584 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_RULES")]))
  let t582 = @tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES")])), @int.arith_tac)
  let t583 = @list.List([@tactics.match_mp_tac(@vectors.thm("SPAN_CARD_GE_DIM")), t582])
  let t581 = @tactics.exists_tac(@term_syntax.parse_term("CARD({(b : Cart[Real, 3]) - (a : Cart[Real, 3]), (c : Cart[Real, 3]) - a})"))
  let t580 = @tactics.match_mp_tac(@arith.thm("LET_TRANS"))
  let t579 = @simp.gen_rewrite_tac(fn(x576 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s577 = @equal.land_conv(x576)
    fn(x578 : @kernel.Term) -> @kernel.Thm raise {
      s577(x578)
    }
  }, @list.List([@equal.gsym(@vectors.thm("DIM_SPAN"))]))
  let t575 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_SUBSET")]))
  let t574 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES"), @equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @vectors.thm("VECTOR_ADD_SUB"), @sets.thm("IMAGE_ID"), @sets.thm("SIMPLE_IMAGE")]))
  let t573 = @simp.once_rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE_GEN")]))
  let t570 = @drule.match_mp(@sets.thm("IMAGE_SUBSET"))
  let t567 = @term_syntax.parse_term("(x : Cart[Real, 3]) => x - (a : Cart[Real, 3])")
  let t572 = @tactics.disch_then(fn(x571 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x569 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x568 : @kernel.Thm) => @bool.ispec(t567, x568))(x569))
    })(t570(x571))
  })
  let t561 = @drule.match_mp(@sets.thm("SUBSET_TRANS"))
  let t563 = @tactics.disch_then(fn(x562 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t561(x562))
  })
  let t557 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("IMP_CONJ_ALT"))]))
  let t550 = @drule.part_match(@equal.lhand, @convex.thm("AFFINE_HULL_INSERT_SUBSET_SPAN"))
  let t544 = @term_syntax.parse_term("(c : Cart[Real, 3])")
  let t545 = @term_syntax.parse_term("(b : Cart[Real, 3])")
  let t546 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Cart[Real, 3])"), t545, t544]))
  let t657 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])), t546), fn(x556 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x555 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x553 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x552 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x551 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t550(x551))
          })(@kernel.rand(x552))
        })(@equal.lhand(x553))
      })((fn(x554 : @tactics.Goal) -> @kernel.Term {
        x554.1
      })(x555))
    })(x556)(x556)
  }), t557), t563), t572), t573), t574), t575), @tactics.strip_tac), t579), t580), t581), @tactics.conj_tac), t583), t584), t588), t589), t590), t591), t598), t599), t600), t656])
  let t543 = @simp.simp_tac(@list.List([@sets.thm("IMAGE_CLAUSES"), @convex.thm("coplanar"), @vectors.thm("VECTOR_3")]))
  let t542 = @tactics.conv_tac(@equal.once_depth_conv(@iterate.numseg_conv))
  let t541 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("numseg")), @cart.thm("DIMINDEX_3")]))
  let t540 = @simp.once_rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE_GEN")]))
  let t539 = @simp.rewrite_tac(@list.List([@vectors.thm("rows"), @vectors.thm("row"), @cart.thm("LAMBDA_ETA")]))
  let t538 = @simp.rewrite_tac(@list.List([@determinants.thm("DET_EQ_0_RANK"), @vectors.thm("RANK_ROW")]))
  let t658 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t538), t539), t540), t541), t542), t543), @tactics.eq_tac), t657)
  thm_store.set("COPLANAR_DET_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], ∀ v3 : Cart[Real, 3], coplanar({v0, v1, v2, v3}) == (det(vector([v1 - v0, v2 - v0, v3 - v0])) == real_of_num(0))"), t658))
}

///|
/// COPLANAR_CROSS_DOT
fn step_39() -> Unit raise {
  let t659 = @meson.meson_tac(@list.List([@cross.thm("CROSS_TRIPLE"), @vectors.thm("DOT_SYM")]))
  let t660 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COPLANAR_DET_EQ_0"), @equal.gsym(@cross.thm("DOT_CROSS_DET"))])), t659)
  thm_store.set("COPLANAR_CROSS_DOT", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], coplanar({v, w, x, y}) == (dot(cross(w - v, x - v), y - v) == real_of_num(0))"), t660))
}

///|
/// PLANE_AFFINE_HULL_3
fn step_40() -> Unit raise {
  let t661 = @meson.meson_tac(@list.List([@convex.thm("COLLINEAR_AFFINE_HULL_COLLINEAR")]))
  let t662 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("plane")])), t661)
  thm_store.set("PLANE_AFFINE_HULL_3", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Cart[Real, N], plane(hull(affine, {a, b, c})) == !collinear({a, b, c})"), t662))
}

///|
/// AFFINE_HULL_3_GENERATED
fn step_41() -> Unit raise {
  let t687 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t686 = @simp.rewrite_tac(@list.List([@int.thm("INT_LE_SUB_RADD"), @int.thm("INT_OF_NUM_ADD"), @int.thm("INT_OF_NUM_LE")]))
  let t685 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@int.thm("INT_LE_TRANS")))
  let t684 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t678 = @drule.part_match(fn(x677 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x677))
  }, @convex.thm("AFF_DIM_LE_CARD"))
  let t673 = @simp.rewrite_tac(@list.List([@convex.thm("AFF_DIM_AFFINE_HULL")]))
  let t672 = @tactics.exists_tac(@term_syntax.parse_term("int_of_num(2)"))
  let t671 = @tactics.match_mp_tac(@int.thm("INT_LE_TRANS"))
  let t670 = @simp.asm_rewrite_tac(@list.List([]))
  let t669 = @tactics.match_mp_tac(@convex.thm("AFF_DIM_EQ_AFFINE_HULL"))
  let t668 = @simp.gen_rewrite_tac(fn(x665 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s666 = @equal.rand_conv(x665)
    fn(x667 : @kernel.Term) -> @kernel.Thm raise {
      s666(x667)
    }
  }, @list.List([@equal.gsym(@misc.thm("HULL_HULL"))]))
  let t664 = @tactics.conv_tac(@equal.sym_conv)
  let t663 = @tactics.repeat_tac(@tactics.strip_tac)
  let t688 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@convex.thm("COLLINEAR_AFF_DIM"), @int.thm("INT_NOT_LE")])), t663), t664), t668), t669), t670), t671), t672), @tactics.conj_tac), @list.List([@tactics.all_tac, @int.asm_int_arith_tac])), t673), fn(x683 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x682 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x680 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x679 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t678(x679))
        })(@equal.lhand(x680))
      })((fn(x681 : @tactics.Goal) -> @kernel.Term {
        x681.1
      })(x682))
    })(x683)(x683)
  }), t684), t685), t686), t687), @int.arith_tac)
  thm_store.set("AFFINE_HULL_3_GENERATED", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ u : Cart[Real, N], ∀ v : Cart[Real, N], ∀ w : Cart[Real, N], SUBSET(s, hull(affine, {u, v, w})) && !collinear(s) → hull(affine, {u, v, w}) == hull(affine, s)"), t688))
}

///|
/// GEOM_HORIZONTAL_PLANE_RULE
fn step_42() -> Unit raise {
  let ifn : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(@class.taut(@term_syntax.parse_term("((p : Bool) → (x : Bool) == (x' : Bool)) && (!p → x == true) → x' → x")))
  let t692 = @meson.asm_meson_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_SURJECTIVE"), @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + ((x : Cart[Real, N]) - a) == x"))]))
  let t691 = @tactics.disch_then(@tactics.match_mp_tac)
  let t690 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @sets.thm("IMAGE_o")]))
  let t689 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("o((x : Cart[Real, N]) => (a : Cart[Real, N]) + x, (f : (Cart[Real, N]) -> Cart[Real, N]))"), @vectors.thm("QUANTIFY_SURJECTION_THM")))
  let t693 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t689), t690), t691), t692)
  let pth = @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → ((∀ P : (Cart[Real, N]) -> Bool, (∀ x : Cart[Real, N], P(x)) == (∀ x : Cart[Real, N], P(a + f(x)))) && (∀ P : (Cart[Real, N]) -> Bool, (∃ x : Cart[Real, N], P(x)) == (∃ x : Cart[Real, N], P(a + f(x)))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∀ s : (Cart[Real, N]) -> Bool, Q(s)) == (∀ s : (Cart[Real, N]) -> Bool, Q(IMAGE((x : Cart[Real, N]) => a + x, IMAGE(f, s))))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∃ s : (Cart[Real, N]) -> Bool, Q(s)) == (∃ s : (Cart[Real, N]) -> Bool, Q(IMAGE((x : Cart[Real, N]) => a + x, IMAGE(f, s)))))) && (∀ P : (Cart[Real, N]) -> Bool, {(x : Cart[Real, N]) | P(x)} == IMAGE((x : Cart[Real, N]) => a + x, IMAGE(f, {(x : Cart[Real, N]) | P(a + f(x))})))"), t693)
  let t694 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES")]))
  let cth = @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 3], ∀ f : (_) -> Cart[Real, 3], {} == IMAGE((x : Cart[Real, 3]) => a + x, IMAGE(f, {}))"), t694)
  let t697 = @meson.asm_meson_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION")]))
  let t698 = @meson.asm_meson_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_SURJECTIVE")]))
  let t699 = @meson.asm_meson_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_INJECTIVE")]))
  let t700 = @list.List([@simp.asm_simp_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_LINEAR")])), t699, t698, t697])
  let t696 = @tactics.repeat_tac(@tactics.conj_tac)
  let t695 = @simp.asm_rewrite_tac(@list.List([]))
  let t701 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t695), t696), t700)
  let oth = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 3]) -> Cart[Real, 3], (orthogonal_transformation : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Bool)(f) && (det : (Cart[Cart[Real, 3], 3]) -> Real)((matrix : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Cart[Cart[Real, 3], 3])(f)) == real_of_num(1) → (linear : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Bool)(f) && (∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], f(x) == f(y) → x == y) && (∀ y : Cart[Real, 3], ∃ x : Cart[Real, 3], f(x) == y) && (∀ x : Cart[Real, 3], (norm : (Cart[Real, 3]) -> Real)(f(x)) == (norm : (Cart[Real, 3]) -> Real)(x)) && (2 <= (dimindex : ((3) -> Bool) -> Num)((UNIV : (3) -> Bool)) → (det : (Cart[Cart[Real, 3], 3]) -> Real)((matrix : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Cart[Cart[Real, 3], 3])(f)) == real_of_num(1))"), t701)
  let fth = @meson.meson(@list.List([]), @term_syntax.parse_term("(∀ a : _, ∀ f : _, (q : (_, _) -> Bool)(a, f) → (p : Bool) == (p' : (_, _) -> Bool)(a, f)) → (∃ a : _, ∃ f : _, q(a, f)) → p == (∀ a : _, ∀ f : _, q(a, f) → p'(a, f))"))
  geom_horizontal_plane_rule_c.set(fn(x702 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x702
    let (x, bod) = @basics.dest_forall(tm)
    let th1 = @determinants.exists_genvar_rule(@bool.undisch(@bool.ispec(x, thm_store.get("ROTATION_HORIZONTAL_PLANE"))))
    match @basics.strip_exists(@kernel.concl(th1)) {
      (More(a, tail=More(f, tail=Empty)), tm1) => {
        match @bool.conjuncts_rule(@kernel.assume_rule(tm1)) {
          More(th_orth, tail=More(th_det, tail=More(th_im, tail=Empty))) => {
            let th2 = @bool.prove_hyp(th_orth, @bool.undisch(@bool.ispecl(@list.List([a, f]), pth)))
            let t703 = @bool.ispecl(@list.List([a, f]), cth)
            let t704 = @equal.subs_conv(@list.List([@equal.gsym(th_im), t703]))
            let th3 = @equal.thenc(@vectors.expand_quants_conv(@kernel.assume_rule(@kernel.concl(th2))), t704)(bod)
            let th4 = @bool.prove_hyp(th2, th3)
            let th5 = @determinants.translation_invariants(a)
            let th6 = @simp.gen_rewrite_rule(fn(x711 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              (fn(x705 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s706 = @equal.rand_conv(x705)
                fn(x707 : @kernel.Term) -> @kernel.Thm raise {
                  s706(x707)
                }
              })((fn(x708 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s709 = @equal.redepth_conv(x708)
                fn(x710 : @kernel.Term) -> @kernel.Thm raise {
                  s709(x710)
                }
              })(x711))
            }, @list.List([@kernel.assume_rule(@kernel.concl(th5))]))(th4)
            let th7 = @bool.prove_hyp(th5, th6)
            let t712 = @bool.conj(th_orth, th_det)
            let th8s = @bool.conjuncts_rule(@drule.match_mp(oth)(t712))
            let th9 = @determinants.linear_invariants(f)(th8s)
            let th10 = @simp.gen_rewrite_rule(fn(x719 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              (fn(x713 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s714 = @equal.rand_conv(x713)
                fn(x715 : @kernel.Term) -> @kernel.Thm raise {
                  s714(x715)
                }
              })((fn(x716 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s717 = @equal.redepth_conv(x716)
                fn(x718 : @kernel.Term) -> @kernel.Thm raise {
                  s717(x718)
                }
              })(x719))
            }, @list.List([th9]))(th7)
            let th11 = if (@lib.intersect(@kernel.frees(@kernel.concl(th10)), @list.List([a, f])) == @list.List([])) {
              @bool.prove_hyp(th1, @lib.itlist(@bool.simple_choose, @list.List([a, f]), th10))
            } else {
              let t720 = @bool.genl(@list.List([a, f]), @bool.disch_all(th10))
              @bool.mp(@drule.match_mp(fth)(t720), th1)
            }
            let th12 = @simp.rewrite_conv(@list.List([@kernel.assume_rule(@bool.mk_neg(@lib.hd(@kernel.hyp(th11))))]))(bod)
            let t721 = @bool.disch_all(th12)
            let th13 = ifn(@bool.conj(@bool.disch_all(th11), t721))
            let t722 = @bool.gen(x, th13)
            let th14 = @drule.match_mp(@theorems.thm("MONO_FORALL"))(t722)
            @simp.gen_rewrite_rule(fn(x729 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              (fn(x723 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s724 = @equal.try_conv(x723)
                fn(x725 : @kernel.Term) -> @kernel.Thm raise {
                  s724(x725)
                }
              })((fn(x726 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s727 = @equal.land_conv(x726)
                fn(x728 : @kernel.Term) -> @kernel.Thm raise {
                  s727(x728)
                }
              })(x729))
            }, @list.List([@theorems.thm("FORALL_SIMP")]))(th14)
          }
          _ => raise @lib.MatchFailure("tscript.ml:650")
        }
      }
      _ => raise @lib.MatchFailure("tscript.ml:649")
    }
  })
}

///|
let geom_horizontal_plane_rule_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("GEOM_HORIZONTAL_PLANE_RULE")

///|
/// `GEOM_HORIZONTAL_PLANE_RULE`
pub fn geom_horizontal_plane_rule(x : @kernel.Term) -> @kernel.Thm raise {
  (geom_horizontal_plane_rule_c.get())(x)
}

///|
/// `GEOM_HORIZONTAL_PLANE_TAC`
pub fn geom_horizontal_plane_tac(x730 : @kernel.Term) -> @tactics.Tactic {
  let p = x730
  fn(x746 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x732 : @tactics.Goal) -> @tactics.Tactic raise {
      let (asl, w) = x732
      let (_, _) = @basics.strip_forall(w)
      let t737 = @kernel.freesl(asl.map(fn(x736 : (String, @kernel.Thm)) -> @kernel.Term {
        (fn(x734 : @kernel.Thm) -> @kernel.Term {
          @kernel.concl(x734)
        })((fn(x735 : (String, @kernel.Thm)) -> @kernel.Thm {
          x735.1
        })(x736))
      }))
      let avs_p = @lib.subtract(@kernel.frees(w), t737)
      let (avs_1, _) = @basics.strip_forall(w)
      let t741 = @tactics.spec_tac(p, p)
      let t740 = @tactics.map_every(fn(x738 : @kernel.Term) -> @tactics.Tactic {
        let t = x738
        @tactics.spec_tac(t, t)
      }, @lib.subtract(avs_1.concat(avs_p), @list.List([p])).rev())
      @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, avs_1), t740), t741), fn(x745 : @tactics.Goal) -> @tactics.Goalstate raise {
        (fn(x744 : @tactics.Goal) -> @tactics.Tactic raise {
          (fn(x742 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.match_mp_tac(geom_horizontal_plane_rule(x742))
          })((fn(x743 : @tactics.Goal) -> @kernel.Term {
            x743.1
          })(x744))
        })(x745)(x745)
      })
    })(x746)(x746)
  }
}

///|
/// lin_combo
fn step_43() -> Unit raise {
  thm_store.set("lin_combo", @pair.new_definition(@term_syntax.parse_term("(lin_combo : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Real) -> Cart[Real, N])((V : (Cart[Real, N]) -> Bool), (f : (Cart[Real, N]) -> Real)) == vsum(V, (v : Cart[Real, N]) => op_pct(f(v), v))")))
}

///|
/// affsign
fn step_44() -> Unit raise {
  thm_store.set("affsign", @pair.new_definition(@term_syntax.parse_term("(affsign : ((Real) -> Bool, (Cart[Real, A]) -> Bool, (Cart[Real, A]) -> Bool, Cart[Real, A]) -> Bool)((sgn : (Real) -> Bool), (s : (Cart[Real, A]) -> Bool), (t : (Cart[Real, A]) -> Bool), (v : Cart[Real, A])) == (∃ f : (Cart[Real, A]) -> Real, v == lin_combo(UNION(s, t), f) && (∀ w : Cart[Real, A], t(w) → sgn(f(w))) && sum(UNION(s, t), f) == real_of_num(1))")))
}

///|
/// sgn_gt
fn step_45() -> Unit raise {
  thm_store.set("sgn_gt", @pair.new_definition(@term_syntax.parse_term("(sgn_gt : (Real) -> Bool) == ((t : Real) => real_of_num(0) < t)")))
}

///|
/// sgn_ge
fn step_46() -> Unit raise {
  thm_store.set("sgn_ge", @pair.new_definition(@term_syntax.parse_term("(sgn_ge : (Real) -> Bool) == ((t : Real) => real_of_num(0) <= t)")))
}

///|
/// sgn_lt
fn step_47() -> Unit raise {
  thm_store.set("sgn_lt", @pair.new_definition(@term_syntax.parse_term("(sgn_lt : (Real) -> Bool) == ((t : Real) => t < real_of_num(0))")))
}

///|
/// sgn_le
fn step_48() -> Unit raise {
  thm_store.set("sgn_le", @pair.new_definition(@term_syntax.parse_term("(sgn_le : (Real) -> Bool) == ((t : Real) => t <= real_of_num(0))")))
}

///|
/// aff_gt_def
fn step_49() -> Unit raise {
  thm_store.set("aff_gt_def", @pair.new_definition(@term_syntax.parse_term("(aff_gt : ((Cart[Real, _]) -> Bool, (Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool) == affsign(sgn_gt)")))
}

///|
/// aff_ge_def
fn step_50() -> Unit raise {
  thm_store.set("aff_ge_def", @pair.new_definition(@term_syntax.parse_term("(aff_ge : ((Cart[Real, _]) -> Bool, (Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool) == affsign(sgn_ge)")))
}

///|
/// aff_lt_def
fn step_51() -> Unit raise {
  thm_store.set("aff_lt_def", @pair.new_definition(@term_syntax.parse_term("(aff_lt : ((Cart[Real, _]) -> Bool, (Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool) == affsign(sgn_lt)")))
}

///|
/// aff_le_def
fn step_52() -> Unit raise {
  thm_store.set("aff_le_def", @pair.new_definition(@term_syntax.parse_term("(aff_le : ((Cart[Real, _]) -> Bool, (Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool) == affsign(sgn_le)")))
}

///|
/// AFFSIGN
fn step_53() -> Unit raise {
  let t747 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t748 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("affsign"), thm_store.get("lin_combo"), @sets.thm("IN_ELIM_THM")])), t747)
  thm_store.set("AFFSIGN", @tactics.prove(@term_syntax.parse_term("affsign((sgn : (Real) -> Bool), (s : (Cart[Real, _]) -> Bool), (t : (Cart[Real, _]) -> Bool)) == {(y : Cart[Real, _]) | ∃ f : (Cart[Real, _]) -> Real, y == vsum(UNION(s, t), (v : Cart[Real, _]) => op_pct(f(v), v)) && (∀ w : Cart[Real, _], IN(w, t) → sgn(f(w))) && sum(UNION(s, t), f) == real_of_num(1)}"), t748))
}

///|
/// AFFSIGN_ALT
fn step_54() -> Unit raise {
  let t750 = @meson.meson_tac(@list.List([]))
  let t749 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN"), @sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t751 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(IN((w : _), UNION((s : (_) -> Bool), (t : (_) -> Bool))) → IN(w, t) → (P : (_) -> Bool)(w)) == (IN(w, t) → P(w))"))])), t749), t750)
  thm_store.set("AFFSIGN_ALT", @tactics.prove(@term_syntax.parse_term("affsign((sgn : (Real) -> Bool), (s : (Cart[Real, _]) -> Bool), (t : (Cart[Real, _]) -> Bool)) == {(y : Cart[Real, _]) | ∃ f : (Cart[Real, _]) -> Real, (∀ w : Cart[Real, _], IN(w, UNION(s, t)) → IN(w, t) → sgn(f(w))) && sum(UNION(s, t), f) == real_of_num(1) && vsum(UNION(s, t), (v : Cart[Real, _]) => op_pct(f(v), v)) == y}"), t751))
}

///|
/// IN_AFFSIGN
fn step_55() -> Unit raise {
  let t752 = @sets.set_tac(@list.List([]))
  let t753 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN"), @sets.thm("IN_ELIM_THM")])), t752)
  thm_store.set("IN_AFFSIGN", @tactics.prove(@term_syntax.parse_term("IN((y : Cart[Real, _]), affsign((sgn : (Real) -> Bool), (s : (Cart[Real, _]) -> Bool), (t : (Cart[Real, _]) -> Bool))) == (∃ u : (Cart[Real, _]) -> Real, (∀ x : Cart[Real, _], IN(x, t) → sgn(u(x))) && sum(UNION(s, t), u) == real_of_num(1) && vsum(UNION(s, t), (x : Cart[Real, _]) => op_pct(u(x), x)) == y)"), t753))
}

///|
/// AFFSIGN_DISJOINT_DIFF
fn step_56() -> Unit raise {
  let t754 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN"), @sets.set_rule(@term_syntax.parse_term("UNION(DIFF((s : (_) -> Bool), (t : (_) -> Bool)), t) == UNION(s, t)"))]))
  thm_store.set("AFFSIGN_DISJOINT_DIFF", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, affsign((sgn : (Real) -> Bool), s, t) == affsign(sgn, DIFF(s, t), t)"), t754))
}

///|
/// AFF_GE_DISJOINT_DIFF
fn step_57() -> Unit raise {
  let t755 = @tactics.match_accept_tac(thm_store.get("AFFSIGN_DISJOINT_DIFF"))
  let t756 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def")])), t755)
  thm_store.set("AFF_GE_DISJOINT_DIFF", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, aff_ge(s, t) == aff_ge(DIFF(s, t), t)"), t756))
}

///|
/// AFFSIGN_INJECTIVE_LINEAR_IMAGE
fn step_58() -> Unit raise {
  let t759 = @simp.simp_tac(@list.List([@trivia.thm("o_THM"), @vectors.thm("VECTOR_MUL_LZERO")]))
  let t758 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && !(p && !(q : Bool))) == (p && q)"))]))
  let t757 = @simp.simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t760 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("VSUM_SUPERSET")), t757), t758), t759)
  let lemma0 = @tactics.prove(@term_syntax.parse_term("vsum((s : (Cart[Real, _]) -> Bool), (x : Cart[Real, _]) => op_pct((u : (Cart[Real, _]) -> Real)(x), x)) == vsum({(x : Cart[Real, _]) | IN(x, s) && !(u(x) == real_of_num(0))}, (x : Cart[Real, _]) => op_pct(u(x), x))"), t760)
  let t825 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_VSUM"), @trivia.thm("o_DEF"), @equal.gsym(@vectors.thm("LINEAR_CMUL"))]))
  let t824 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t823 = @tactics.disch_then(x820 => @tactics.subst1_tac(x820))
  let t818 = @meson.asm_meson_tac(@list.List([]))
  let t819 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t818), @tactics.all_tac])
  let t812 = @drule.part_match(fn(x811 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x811))
  }, @vectors.thm("VSUM_IMAGE"))
  let t826 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(fn(x817 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x816 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x814 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x813 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t812(x813))
        })(@equal.lhand(x814))
      })((fn(x815 : @tactics.Goal) -> @kernel.Term {
        x815.1
      })(x816))
    })(x817)(x817)
  }, @tactics.ants_tac), t819), t823), t824), t825)
  let t807 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t806 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("sum")), @iterate.thm("support"), @iterate.thm("NEUTRAL_REAL_ADD"), @trivia.thm("o_THM")]))
  let t805 = @simp.once_rewrite_tac(@list.List([@iterate.thm("ITERATE_EXPAND_CASES")]))
  let t803 = @simp.gen_rewrite_rule(fn(x802 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x798 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x792 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s793 = @equal.land_conv(x792)
        fn(x794 : @kernel.Term) -> @kernel.Thm raise {
          s793(x794)
        }
      })((fn(x795 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s796 = @equal.rator_conv(x795)
        fn(x797 : @kernel.Term) -> @kernel.Thm raise {
          s796(x797)
        }
      })(x798))
    })((fn(x799 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s800 = @equal.rator_conv(x799)
      fn(x801 : @kernel.Term) -> @kernel.Thm raise {
        s800(x801)
      }
    })(x802))
  }, @list.List([@iterate.thm("sum")]))
  let t827 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x804 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t803(x804))
  }), t805), t806), @class.cond_cases_tac), t807), t826])
  let t788 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(x : Cart[Real, M]) | IN(x, (s : (Cart[Real, M]) -> Bool)) && !((u : (Cart[Real, N]) -> Real)((f : (Cart[Real, M]) -> Cart[Real, N])(x)) == real_of_num(0))})"), x785 => @tactics.assume_tac(x785))
  let t783 = @tactics.conv_tac(@equal.sym_conv)
  let t784 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t783])
  let t782 = @tactics.subgoal_then(@term_syntax.parse_term("{(y : Cart[Real, N]) | IN(y, IMAGE((f : (Cart[Real, M]) -> Cart[Real, N]), (s : (Cart[Real, M]) -> Bool))) && !((u : (Cart[Real, N]) -> Real)(y) == real_of_num(0))} == IMAGE(f, {(x : Cart[Real, M]) | IN(x, s) && !(u(f(x)) == real_of_num(0))})"), x779 => @tactics.subst1_tac(x779))
  let t778 = @simp.once_rewrite_tac(@list.List([lemma0]))
  let t777 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("((p : Bool) → (z : _) == (x : _)) → (p && x == (y : _)) == (p && z == y)")))
  let t775 = @tactics.disch_then(x772 => @tactics.subst1_tac(x772))
  let t776 = @list.List([@meson.asm_meson_tac(@list.List([])), t775])
  let t765 = @drule.part_match(fn(x764 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x764))
  }, @iterate.thm("SUM_IMAGE"))
  let t828 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x771 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x770 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x768 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x766 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t765(x766))
        })(((x767 : @kernel.Term) => @lib.funpow(3, @equal.lhand, x767))(x768))
      })((fn(x769 : @tactics.Goal) -> @kernel.Term {
        x769.1
      })(x770))
    })(x771)(x771)
  }), @tactics.ants_tac), t776), t777), @tactics.disch_tac), t778), t782), t784), t788), t827)
  let lemma1 = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) → (sum(IMAGE(f, s), (u : (Cart[Real, N]) -> Real)) == real_of_num(1) && vsum(IMAGE(f, s), (x : Cart[Real, N]) => op_pct(u(x), x)) == (y : Cart[Real, N])) == (sum(s, o(u, f)) == real_of_num(1) && f(vsum(s, (x : Cart[Real, M]) => op_pct(o(u, f, x), x))) == y)"), t828)
  let t854 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @class.thm("ETA_AX")]))
  let t853 = @tactics.exists_tac(@term_syntax.parse_term("o((u : (Cart[Real, M]) -> Real), (g : (Cart[Real, N]) -> Cart[Real, M]))"))
  let t852 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Cart[Real, M]) -> Real)"))(@tactics.strip_assume_tac))
  let t850 = @tactics.conjuncts_then2(x844 => @tactics.subst1_tac(x844), x847 => @tactics.mp_tac(x847))
  let t851 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Cart[Real, M])"))(t850))
  let t843 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, M])"))(@tactics.strip_assume_tac))
  let t842 = @simp.asm_rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))
  let t855 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), @vectors.thm("LINEAR_INJECTIVE_LEFT_INVERSE"))), t842), t843), t851), t852), t853), t854)
  let t841 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t840 = @simp.asm_rewrite_tac(@list.List([]))
  let t839 = @tactics.exists_tac(@term_syntax.parse_term("o((u : (Cart[Real, N]) -> Real), (f : (Cart[Real, M]) -> Cart[Real, N]))"))
  let t838 = @simp.asm_rewrite_tac(@list.List([]))
  let t837 = @tactics.exists_tac(@term_syntax.parse_term("vsum(UNION((s : (Cart[Real, M]) -> Bool), (t : (Cart[Real, M]) -> Bool)), (x : Cart[Real, M]) => op_pct(o((u : (Cart[Real, N]) -> Real), (f : (Cart[Real, M]) -> Cart[Real, N]), x), x))"))
  let t856 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Real)"))(@tactics.strip_assume_tac)), t837), t838), t839), t840), t841), t855])
  let t836 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t835 = @tactics.first_assum(fn(x833 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x833
    @simp.rewrite_tac(@list.List([@drule.match_mp(lemma1)(th)]))
  })
  let t832 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_UNION"))]))
  let t831 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), thm_store.get("IN_AFFSIGN")]))
  let t830 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t829 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), thm_store.get("IN_AFFSIGN")]))
  let t857 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t829), t830), t831), t832), t835), t836), @tactics.eq_tac), t856)
  thm_store.set("AFFSIGN_INJECTIVE_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, M]) -> Bool, ∀ t : (Cart[Real, M]) -> Bool, ∀ v : _, linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) → affsign(sgn, IMAGE(f, s), IMAGE(f, t)) == IMAGE(f, affsign(sgn, s, t))"), t857))
}

///|
/// AFF_GE_INJECTIVE_LINEAR_IMAGE
fn step_59() -> Unit raise {
  let t858 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("AFFSIGN_INJECTIVE_LINEAR_IMAGE")]))
  thm_store.set("AFF_GE_INJECTIVE_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ t : (Cart[Real, M]) -> Bool, linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) → aff_ge(IMAGE(f, s), IMAGE(f, t)) == IMAGE(f, aff_ge(s, t))"), t858))
}

///|
/// AFF_GT_INJECTIVE_LINEAR_IMAGE
fn step_60() -> Unit raise {
  let t859 = @simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("AFFSIGN_INJECTIVE_LINEAR_IMAGE")]))
  thm_store.set("AFF_GT_INJECTIVE_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ t : (Cart[Real, M]) -> Bool, linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) → aff_gt(IMAGE(f, s), IMAGE(f, t)) == IMAGE(f, aff_gt(s, t))"), t859))
}

///|
/// AFF_LE_INJECTIVE_LINEAR_IMAGE
fn step_61() -> Unit raise {
  let t860 = @simp.rewrite_tac(@list.List([thm_store.get("aff_le_def"), thm_store.get("AFFSIGN_INJECTIVE_LINEAR_IMAGE")]))
  thm_store.set("AFF_LE_INJECTIVE_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ t : (Cart[Real, M]) -> Bool, linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) → aff_le(IMAGE(f, s), IMAGE(f, t)) == IMAGE(f, aff_le(s, t))"), t860))
}

///|
/// AFF_LT_INJECTIVE_LINEAR_IMAGE
fn step_62() -> Unit raise {
  let t861 = @simp.rewrite_tac(@list.List([thm_store.get("aff_lt_def"), thm_store.get("AFFSIGN_INJECTIVE_LINEAR_IMAGE")]))
  thm_store.set("AFF_LT_INJECTIVE_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ t : (Cart[Real, M]) -> Bool, linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) → aff_lt(IMAGE(f, s), IMAGE(f, t)) == IMAGE(f, aff_lt(s, t))"), t861))
}

///|
/// Multivariate/flyspeck.ml:813
fn step_63() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("AFFSIGN_INJECTIVE_LINEAR_IMAGE"), thm_store.get("AFF_GE_INJECTIVE_LINEAR_IMAGE"), thm_store.get("AFF_GT_INJECTIVE_LINEAR_IMAGE"), thm_store.get("AFF_LE_INJECTIVE_LINEAR_IMAGE"), thm_store.get("AFF_LT_INJECTIVE_LINEAR_IMAGE")]))
}

///|
/// IN_AFFSIGN_TRANSLATION
fn step_64() -> Unit raise {
  let t949 = @sets.set_tac(@list.List([]))
  let t948 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t947 = @tactics.first_x_assum(fn(x946 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x946))
  })
  let t942 = @simp.gen_rewrite_tac(fn(x939 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s940 = @equal.land_conv(x939)
    fn(x941 : @kernel.Term) -> @kernel.Thm raise {
      s940(x941)
    }
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_LID"))]))
  let t938 = @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_RMUL")]))
  let t937 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_ADD_LDISTRIB"), @vectors.thm("VSUM_ADD")]))
  let t936 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("VECTOR_ADD_SUB")]))
  let t935 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t933 = @simp.asm_simp_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) + (x : Cart[Real, N]) == a + (y : Cart[Real, N])) == (x == y)"))]))
  let t927 = @drule.part_match(fn(x926 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x926))
  }, @vectors.thm("VSUM_IMAGE"))
  let t921 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t920 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("sum")), @iterate.thm("support"), @iterate.thm("NEUTRAL_REAL_ADD")]))
  let t919 = @simp.once_rewrite_tac(@list.List([@iterate.thm("ITERATE_EXPAND_CASES")]))
  let t917 = @simp.gen_rewrite_rule(fn(x916 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x912 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x906 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s907 = @equal.land_conv(x906)
        fn(x908 : @kernel.Term) -> @kernel.Thm raise {
          s907(x908)
        }
      })((fn(x909 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s910 = @equal.rator_conv(x909)
        fn(x911 : @kernel.Term) -> @kernel.Thm raise {
          s910(x911)
        }
      })(x912))
    })((fn(x913 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s914 = @equal.rator_conv(x913)
      fn(x915 : @kernel.Term) -> @kernel.Thm raise {
        s914(x915)
      }
    })(x916))
  }, @list.List([@iterate.thm("sum")]))
  let t922 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x918 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t917(x918))
  }), t919), t920), @class.cond_cases_tac), t921), @tactics.all_tac])
  let t902 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(x : Cart[Real, N]) | IN(x, UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool))) && !((f : (Cart[Real, N]) -> Real)(x) == real_of_num(0))})"), x899 => @tactics.assume_tac(x899))
  let t897 = @sets.set_tac(@list.List([]))
  let t896 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_SUB")]))
  let t895 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @sets.thm("FORALL_IN_IMAGE"), @vectors.thm("VECTOR_MUL_EQ_0")]))
  let t894 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t893 = @tactics.match_mp_tac(@vectors.thm("VSUM_SUPERSET"))
  let t898 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t893), @tactics.conj_tac), t894), t895), t896), t897)])
  let t892 = @tactics.exists_tac(@term_syntax.parse_term("vsum(IMAGE((x : Cart[Real, N]) => (a : Cart[Real, N]) + x, {(x : Cart[Real, N]) | IN(x, UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool))) && !((f : (Cart[Real, N]) -> Real)(x) == real_of_num(0))}), (v : Cart[Real, N]) => op_pct(f(v - a), v))"))
  let t891 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t889 = @meson.meson_tac(@list.List([]))
  let t888 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t890 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.match_mp_tac(@vectors.thm("VSUM_SUPERSET"))), t888), t889), @tactics.all_tac])
  let t887 = @tactics.exists_tac(@term_syntax.parse_term("(a : Cart[Real, N]) + vsum({(x : Cart[Real, N]) | IN(x, UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool))) && !((f : (Cart[Real, N]) -> Real)(x) == real_of_num(0))}, (v : Cart[Real, N]) => op_pct(f(v), v))"))
  let t886 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t883 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("VECTOR_ADD_SUB"), @class.thm("ETA_AX")]))
  let t882 = @simp.simp_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) + (x : Cart[Real, N]) == a + (y : Cart[Real, N])) == (x == y)"))]))
  let t876 = @drule.part_match(fn(x875 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x875))
  }, @iterate.thm("SUM_IMAGE"))
  let t884 = @tactics.then_tac(@tactics.then_tac(fn(x881 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x880 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x878 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x877 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t876(x877))
        })(@equal.lhs(x878))
      })((fn(x879 : @tactics.Goal) -> @kernel.Term {
        x879.1
      })(x880))
    })(x881)(x881)
  }, t882), t883)
  let t885 = @list.List([@tactics.all_tac, @simp.asm_rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @class.thm("ETA_AX"), @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (x : Cart[Real, N]) - a == x"))])), t884])
  let t871 = @tactics.repeat_tac(@tactics.conj_tac)
  let t870 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_UNION"))]))
  let t869 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => (f : (Cart[Real, N]) -> Real)(x - (a : Cart[Real, N]))"))
  let t867 = @tactics.conjuncts_then2(x864 => @tactics.subst_all_tac(x864), @tactics.strip_assume_tac)
  let t868 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"))(t867))
  let t863 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ x : _, (s : (_) -> Bool)(x) → (p : (_) -> Bool)(x)) == (∀ x : _, IN(x, s) → p(x))"))]))
  let t862 = @simp.rewrite_tac(@list.List([thm_store.get("affsign"), thm_store.get("lin_combo")]))
  let t950 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t862), t863), t868), t869), t870), t871), t885), t886), t887), @tactics.conj_tac), t890), t891), t892), @tactics.conj_tac), t898), t902), t922), fn(x932 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x931 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x929 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x928 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t927(x928))
        })(@equal.rhs(x929))
      })((fn(x930 : @tactics.Goal) -> @kernel.Term {
        x930.1
      })(x931))
    })(x932)(x932)
  }), t933), t935), t936), t937), @tactics.ap_thm_tac), @tactics.ap_term_tac), t938), t942), @tactics.ap_thm_tac), @tactics.ap_term_tac), t947), t948), t949)
  thm_store.set("IN_AFFSIGN_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, ∀ a : Cart[Real, N], ∀ v : Cart[Real, N], affsign(sgn, s, t, v) → affsign(sgn, IMAGE((x : Cart[Real, N]) => a + x, s), IMAGE((x : Cart[Real, N]) => a + x, t), a + v)"), t950))
}

///|
/// AFFSIGN_TRANSLATION
fn step_65() -> Unit raise {
  let t976 = @simp.rewrite_tac(@list.List([]))
  let t973 = @drule.match_mp(thm_store.get("IN_AFFSIGN_TRANSLATION"))
  let t970 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t975 = @tactics.disch_then(fn(x974 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x972 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x971 : @kernel.Thm) => @bool.spec(t970, x971))(x972))
    })(t973(x974))
  })
  let t966 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t977 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")])), @tactics.gen_tac), t966), t975), t976)
  let t965 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t964 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Cart[Real, N]) + (x : Cart[Real, N])"))
  let t963 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t961 = @vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) + (a + (x : Cart[Real, N])) == x"))
  let t962 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), t961, @sets.thm("IMAGE_ID")]))
  let t958 = @drule.match_mp(thm_store.get("IN_AFFSIGN_TRANSLATION"))
  let t955 = @term_syntax.parse_term("-(a : Cart[Real, N])")
  let t960 = @tactics.disch_then(fn(x959 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x957 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x956 : @kernel.Thm) => @bool.spec(t955, x956))(x957))
    })(t958(x959))
  })
  let t978 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])), @tactics.gen_tac), t960), t962), @tactics.disch_tac), t963), t964), t965), @vectors.vector_arith_tac), t977])
  let t951 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t979 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t951), @tactics.conj_tac), t978)
  thm_store.set("AFFSIGN_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, affsign(sgn, IMAGE((x : Cart[Real, N]) => a + x, s), IMAGE((x : Cart[Real, N]) => a + x, t)) == IMAGE((x : Cart[Real, N]) => a + x, affsign(sgn, s, t))"), t979))
}

///|
/// AFF_GE_TRANSLATION
fn step_66() -> Unit raise {
  let t980 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("AFFSIGN_TRANSLATION")]))
  thm_store.set("AFF_GE_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, aff_ge(IMAGE((x : Cart[Real, N]) => a + x, s), IMAGE((x : Cart[Real, N]) => a + x, t)) == IMAGE((x : Cart[Real, N]) => a + x, aff_ge(s, t))"), t980))
}

///|
/// AFF_GT_TRANSLATION
fn step_67() -> Unit raise {
  let t981 = @simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("AFFSIGN_TRANSLATION")]))
  thm_store.set("AFF_GT_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, aff_gt(IMAGE((x : Cart[Real, N]) => a + x, s), IMAGE((x : Cart[Real, N]) => a + x, t)) == IMAGE((x : Cart[Real, N]) => a + x, aff_gt(s, t))"), t981))
}

///|
/// AFF_LE_TRANSLATION
fn step_68() -> Unit raise {
  let t982 = @simp.rewrite_tac(@list.List([thm_store.get("aff_le_def"), thm_store.get("AFFSIGN_TRANSLATION")]))
  thm_store.set("AFF_LE_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, aff_le(IMAGE((x : Cart[Real, N]) => a + x, s), IMAGE((x : Cart[Real, N]) => a + x, t)) == IMAGE((x : Cart[Real, N]) => a + x, aff_le(s, t))"), t982))
}

///|
/// AFF_LT_TRANSLATION
fn step_69() -> Unit raise {
  let t983 = @simp.rewrite_tac(@list.List([thm_store.get("aff_lt_def"), thm_store.get("AFFSIGN_TRANSLATION")]))
  thm_store.set("AFF_LT_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, aff_lt(IMAGE((x : Cart[Real, N]) => a + x, s), IMAGE((x : Cart[Real, N]) => a + x, t)) == IMAGE((x : Cart[Real, N]) => a + x, aff_lt(s, t))"), t983))
}

///|
/// Multivariate/flyspeck.ml:909
fn step_70() -> Unit {
  @vectors.add_translation_invariants(@list.List([thm_store.get("AFFSIGN_TRANSLATION"), thm_store.get("AFF_GE_TRANSLATION"), thm_store.get("AFF_GT_TRANSLATION"), thm_store.get("AFF_LE_TRANSLATION"), thm_store.get("AFF_LT_TRANSLATION")]))
}

///|
/// AFF_TAC
fn step_71() -> Unit raise {
  let t1001 = @sets.set_tac(@list.List([]))
  let t1000 = @simp.rewrite_tac(@list.List([]))
  let t999 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) == (x : Real)) == (x == real_of_num(1))"))]))
  let t998 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM"), @calc_int.thm("REAL_ADD_RID"), @vectors.thm("VECTOR_ADD_RID")]))
  let t996 = @vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) - (y : Cart[Real, N]) == (z : Cart[Real, N])) == (x == y + z)"))
  let t997 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) - (y : Real) == (z : Real)) == (x == y + z)")), t996]))
  let t995 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @realax.thm("real_ge")]))
  let t989 = @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < real_of_num(0) && (b : Real) <= real_of_num(0) → a + b <= real_of_num(0)"))
  let t990 = @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < real_of_num(0) && (b : Real) < real_of_num(0) → a + b < real_of_num(0)"))
  let t991 = @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) / real_of_num(2) < real_of_num(0)) == (a < real_of_num(0))"))
  let t992 = @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) / real_of_num(2) <= real_of_num(0)) == (a <= real_of_num(0))"))
  let t993 = @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (a : Real) / real_of_num(2)) == (real_of_num(0) < a)"))
  let t994 = @simp.simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION"), @convex.thm("AFFINE_HULL_FINITE_STEP_GEN"), @sets.thm("FINITE_EMPTY"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @realarith.thm("REAL_LT_ADD"), @realarith.thm("REAL_LE_ADD"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (a : Real) / real_of_num(2)) == (real_of_num(0) <= a)")), t993, t992, t991, t990, t989]))
  let t988 = @simp.rewrite_tac(@list.List([@sets.thm("UNION_EMPTY")]))
  let t987 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION(INSERT((x : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == INSERT(x, UNION(s, t))"))]))
  let t986 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("aff_gt_def"), thm_store.get("aff_le_def"), thm_store.get("aff_lt_def"), thm_store.get("sgn_ge"), thm_store.get("sgn_gt"), thm_store.get("sgn_le"), thm_store.get("sgn_lt"), thm_store.get("AFFSIGN_ALT")]))
  let t985 = @tactics.repeat_tac(@tactics.strip_tac)
  let t984 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @class.thm("DE_MORGAN_THM")]))
  aff_tac_c.set(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("DISJOINT_INSERT"), @sets.thm("DISJOINT_EMPTY")])), t984), t985), t986), t987), t988), t994), t995), t997), t998), t999), t1000), t1001))
}

///|
let aff_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("AFF_TAC")

///|
/// `AFF_TAC`
pub fn aff_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (aff_tac_c.get())(x)
}

///|
/// AFF_GE_1_1
fn step_72() -> Unit raise {
  thm_store.set("AFF_GE_1_1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ v : Cart[Real, _], ∀ w : _, DISJOINT({x}, {v}) → aff_ge({x}, {v}) == {(y : Cart[Real, _]) | ∃ t1 : Real, ∃ t2 : Real, real_le(real_of_num(0), t2) && real_add(t1, t2) == real_of_num(1) && y == vector_add(op_pct(t1, x), op_pct(t2, v))}"), aff_tac))
}

///|
/// AFF_GE_1_2
fn step_73() -> Unit raise {
  thm_store.set("AFF_GE_1_2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ v : Cart[Real, _], ∀ w : Cart[Real, _], DISJOINT({x}, {v, w}) → aff_ge({x}, {v, w}) == {(y : Cart[Real, _]) | ∃ t1 : Real, ∃ t2 : Real, ∃ t3 : Real, real_le(real_of_num(0), t2) && real_le(real_of_num(0), t3) && real_add(t1, real_add(t2, t3)) == real_of_num(1) && y == vector_add(op_pct(t1, x), vector_add(op_pct(t2, v), op_pct(t3, w)))}"), aff_tac))
}

///|
/// AFF_GE_2_1
fn step_74() -> Unit raise {
  thm_store.set("AFF_GE_2_1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ v : Cart[Real, _], ∀ w : Cart[Real, _], DISJOINT({x, v}, {w}) → aff_ge({x, v}, {w}) == {(y : Cart[Real, _]) | ∃ t1 : Real, ∃ t2 : Real, ∃ t3 : Real, real_le(real_of_num(0), t3) && real_add(t1, real_add(t2, t3)) == real_of_num(1) && y == vector_add(op_pct(t1, x), vector_add(op_pct(t2, v), op_pct(t3, w)))}"), aff_tac))
}

///|
/// AFF_GT_1_1
fn step_75() -> Unit raise {
  thm_store.set("AFF_GT_1_1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ v : Cart[Real, _], ∀ w : _, DISJOINT({x}, {v}) → aff_gt({x}, {v}) == {(y : Cart[Real, _]) | ∃ t1 : Real, ∃ t2 : Real, real_lt(real_of_num(0), t2) && real_add(t1, t2) == real_of_num(1) && y == vector_add(op_pct(t1, x), op_pct(t2, v))}"), aff_tac))
}

///|
/// AFF_GT_1_2
fn step_76() -> Unit raise {
  thm_store.set("AFF_GT_1_2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ v : Cart[Real, _], ∀ w : Cart[Real, _], DISJOINT({x}, {v, w}) → aff_gt({x}, {v, w}) == {(y : Cart[Real, _]) | ∃ t1 : Real, ∃ t2 : Real, ∃ t3 : Real, real_lt(real_of_num(0), t2) && real_lt(real_of_num(0), t3) && real_add(t1, real_add(t2, t3)) == real_of_num(1) && y == vector_add(op_pct(t1, x), vector_add(op_pct(t2, v), op_pct(t3, w)))}"), aff_tac))
}

///|
/// AFF_GT_2_1
fn step_77() -> Unit raise {
  thm_store.set("AFF_GT_2_1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ v : Cart[Real, _], ∀ w : Cart[Real, _], DISJOINT({x, v}, {w}) → aff_gt({x, v}, {w}) == {(y : Cart[Real, _]) | ∃ t1 : Real, ∃ t2 : Real, ∃ t3 : Real, real_lt(real_of_num(0), t3) && real_add(t1, real_add(t2, t3)) == real_of_num(1) && y == vector_add(op_pct(t1, x), vector_add(op_pct(t2, v), op_pct(t3, w)))}"), aff_tac))
}

///|
/// AFF_GT_3_1
fn step_78() -> Unit raise {
  thm_store.set("AFF_GT_3_1", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, _], ∀ w : Cart[Real, _], ∀ x : Cart[Real, _], ∀ y : Cart[Real, _], DISJOINT({v, w, x}, {y}) → aff_gt({v, w, x}, {y}) == {(z : Cart[Real, _]) | ∃ t1 : Real, ∃ t2 : Real, ∃ t3 : Real, ∃ t4 : Real, real_lt(real_of_num(0), t4) && real_add(t1, real_add(t2, real_add(t3, t4))) == real_of_num(1) && z == vector_add(op_pct(t1, v), vector_add(op_pct(t2, w), vector_add(op_pct(t3, x), op_pct(t4, y))))}"), aff_tac))
}

///|
/// AFF_LT_1_1
fn step_79() -> Unit raise {
  thm_store.set("AFF_LT_1_1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ v : Cart[Real, _], DISJOINT({x}, {v}) → aff_lt({x}, {v}) == {(y : Cart[Real, _]) | ∃ t1 : Real, ∃ t2 : Real, real_lt(t2, real_of_num(0)) && real_add(t1, t2) == real_of_num(1) && y == vector_add(op_pct(t1, x), op_pct(t2, v))}"), aff_tac))
}

///|
/// AFF_LT_2_1
fn step_80() -> Unit raise {
  thm_store.set("AFF_LT_2_1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ v : Cart[Real, _], ∀ w : Cart[Real, _], DISJOINT({x, v}, {w}) → aff_lt({x, v}, {w}) == {(y : Cart[Real, _]) | ∃ t1 : Real, ∃ t2 : Real, ∃ t3 : Real, real_lt(t3, real_of_num(0)) && real_add(t1, real_add(t2, t3)) == real_of_num(1) && y == vector_add(op_pct(t1, x), vector_add(op_pct(t2, v), op_pct(t3, w)))}"), aff_tac))
}

///|
/// AFF_GE_1_2_0
fn step_81() -> Unit raise {
  let t1005 = @sets.set_tac(@list.List([]))
  let t1004 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((t : Real) + (s : Real) == real_of_num(1)) == (t == real_of_num(1) - s)")), @theorems.thm("EXISTS_REFL")]))
  let t1003 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : _, ∃ b : _, ∃ c : _, (P : (_, _) -> Bool)(b, c) && (Q : (_, _) -> Bool)(b, c) && (R : (_, _, _) -> Bool)(a, b, c) && (S : (_, _) -> Bool)(b, c)) == (∃ b : _, ∃ c : _, P(b, c) && Q(b, c) && S(b, c) && (∃ a : _, R(a, b, c)))"))]))
  let t1002 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID")]))
  let t1006 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("AFF_GE_1_2"), @sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _)}, {(b : _), (c : _)}) == (!(b == a) && !(c == a))"))])), t1002), t1003), t1004), t1005)
  thm_store.set("AFF_GE_1_2_0", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, _], ∀ w : Cart[Real, _], !(v == vec(0)) && !(w == vec(0)) → aff_ge({vec(0)}, {v, w}) == {vector_add(op_pct((a : Real), v), op_pct((b : Real), w)) | real_le(real_of_num(0), a) && real_le(real_of_num(0), b)}"), t1006))
}

///|
/// AFF_GE_1_1_0
fn step_82() -> Unit raise {
  let t1017 = @meson.meson_tac(@list.List([@realarith.thm("REAL_LE_ADD"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) → real_of_num(0) <= a / real_of_num(2) && a / real_of_num(2) + a / real_of_num(2) == a"))]))
  let t1016 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t1015 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_1_2_0"), @equal.gsym(@vectors.thm("VECTOR_ADD_RDISTRIB"))]))
  let t1014 = @simp.gen_rewrite_tac(fn(x1013 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1007 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1008 = @equal.land_conv(x1007)
      fn(x1009 : @kernel.Term) -> @kernel.Thm raise {
        s1008(x1009)
      }
    })((fn(x1010 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1011 = @equal.rand_conv(x1010)
      fn(x1012 : @kernel.Term) -> @kernel.Thm raise {
        s1011(x1012)
      }
    })(x1013))
  }, @list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _)} == {a, a}"))]))
  let t1018 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1014), t1015), t1016), t1017)
  thm_store.set("AFF_GE_1_1_0", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, _], !(v == vec(0)) → aff_ge({vec(0)}, {v}) == {op_pct((a : Real), v) | real_of_num(0) <= a}"), t1018))
}

///|
/// AFF_GE_2_1_0
fn step_83() -> Unit raise {
  let t1023 = @sets.set_tac(@list.List([]))
  let t1022 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((t : Real) + (u : Real) == real_of_num(1)) == (t == real_of_num(1) - u)")), @theorems.thm("UNWIND_THM2")]))
  let t1021 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : _, ∃ b : _, ∃ c : _, (P : (_, _, _) -> Bool)(a, b, c)) == (∃ c : _, ∃ b : _, ∃ a : _, P(a, b, c))"))]))
  let t1020 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool)) == (q && p && r)"))]))
  let t1019 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1024 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("AFF_GE_2_1"), @vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID")])), t1019), t1020), t1021), t1022), t1023)
  thm_store.set("AFF_GE_2_1_0", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, _], ∀ w : Cart[Real, _], DISJOINT({vec(0), v}, {w}) → aff_ge({vec(0), v}, {w}) == {vector_add(op_pct(s, v), op_pct(t, w)) | s : Real, t : Real | real_le(real_of_num(0), t)}"), t1024))
}

///|
/// CONVEX_AFFSIGN
fn step_84() -> Unit raise {
  let t1089 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_MUL_RZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t1088 = @tactics.disch_then(x1085 => @tactics.subst1_tac(x1085))
  let t1084 = @simp.rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM")]))
  let t1083 = @tactics.match_mp_tac(@theorems.thm("MONO_AND"))
  let t1082 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1079 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("FINITE_SUBSET")))
  let t1081 = @tactics.first_x_assum(fn(x1080 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t1079(x1080))
  })
  let t1078 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t1076 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t1075 = @simp.rewrite_tac(@list.List([@iterate.thm("support"), @iterate.thm("NEUTRAL_REAL_ADD")]))
  let t1074 = @simp.once_rewrite_tac(@list.List([@iterate.thm("iterate")]))
  let t1073 = @simp.gen_rewrite_tac(fn(x1072 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1066 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1067 = @equal.land_conv(x1066)
      fn(x1068 : @kernel.Term) -> @kernel.Thm raise {
        s1067(x1068)
      }
    })((fn(x1069 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1070 = @equal.once_depth_conv(x1069)
      fn(x1071 : @kernel.Term) -> @kernel.Thm raise {
        s1070(x1071)
      }
    })(x1072))
  }, @list.List([@iterate.thm("sum")]))
  let t1064 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("sum(UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool)), (g : (Cart[Real, N]) -> Real)) == real_of_num(1)")))
  let t1065 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("sum(UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool)), (f : (Cart[Real, N]) -> Real)) == real_of_num(1)"))), t1064]))
  let t1060 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1059 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @real.thm("REAL_SUB_ADD")]))
  let t1058 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC")), @iterate.thm("SUM_LMUL")]))
  let t1052 = @drule.part_match(fn(x1051 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x1051))
  }, @iterate.thm("SUM_ADD_GEN"))
  let t1061 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(fn(x1057 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x1056 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x1054 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x1053 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t1052(x1053))
        })(@equal.lhand(x1054))
      })((fn(x1055 : @tactics.Goal) -> @kernel.Term {
        x1055.1
      })(x1056))
    })(x1057)(x1057)
  }, t1058), t1059), t1060)
  let t1062 = @meson.asm_meson_tac(@list.List([]))
  let t1047 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1046 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC")), @vectors.thm("VSUM_LMUL")]))
  let t1040 = @drule.part_match(fn(x1039 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x1039))
  }, @vectors.thm("VSUM_ADD_GEN"))
  let t1063 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), fn(x1045 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x1044 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x1042 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x1041 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t1040(x1041))
        })(@equal.lhand(x1042))
      })((fn(x1043 : @tactics.Goal) -> @kernel.Term {
        x1043.1
      })(x1044))
    })(x1045)(x1045)
  }), t1046), t1047), t1062, t1061])
  let t1035 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1034 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_RDISTRIB")]))
  let t1033 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => (real_of_num(1) - (u : Real)) * (f : (Cart[Real, N]) -> Real)(x) + u * (g : (Cart[Real, N]) -> Real)(x)"))
  let t1032 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Real)"))
  let t1031 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"))
  let t1030 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t1029 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("IMP_CONJ"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1026 = @term_syntax.parse_term("(u : Real)")
  let t1027 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t1028 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1027, t1026]))
  let t1025 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN"), @convex.thm("CONVEX_ALT")]))
  let t1090 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1025), t1028), t1029), t1030), t1031), @tactics.strip_tac), t1032), @tactics.strip_tac), t1033), t1034), t1035), t1063), t1065), t1073), t1074), t1075), @class.cond_cases_tac), t1076), t1078), t1081), t1082), @tactics.gen_tac), t1083), t1084), t1088), t1089)
  thm_store.set("CONVEX_AFFSIGN", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, (∀ x : Real, ∀ y : Real, ∀ u : Real, sgn(x) && sgn(y) && real_of_num(0) <= u && u <= real_of_num(1) → sgn((real_of_num(1) - u) * x + u * y)) → (∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, convex(affsign(sgn, s, t)))"), t1090))
}

///|
/// CONVEX_AFF_GE
fn step_85() -> Unit raise {
  let t1092 = @simp.simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LE_ADD"), @realarith.thm("REAL_SUB_LE")]))
  let t1091 = @tactics.match_mp_tac(thm_store.get("CONVEX_AFFSIGN"))
  let t1093 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("sgn_ge")])), t1091), t1092)
  thm_store.set("CONVEX_AFF_GE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, convex(aff_ge(s, t))"), t1093))
}

///|
/// CONVEX_AFF_LE
fn step_86() -> Unit raise {
  let t1097 = @simp.simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LE_ADD"), @realarith.thm("REAL_SUB_LE")]))
  let t1095 = @equal.gsym(@calc_int.thm("REAL_MUL_RNEG"))
  let t1096 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= real_of_num(0)) == (real_of_num(0) <= -x)")), @calc_int.thm("REAL_NEG_ADD"), t1095]))
  let t1094 = @tactics.match_mp_tac(thm_store.get("CONVEX_AFFSIGN"))
  let t1098 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("aff_le_def"), thm_store.get("sgn_le")])), t1094), t1096), t1097)
  thm_store.set("CONVEX_AFF_LE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, convex(aff_le(s, t))"), t1098))
}

///|
/// CONVEX_AFF_GT
fn step_87() -> Unit raise {
  let t1106 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_ADD"), @real.thm("REAL_LT_MUL"), @realarith.thm("REAL_SUB_LT")]))
  let t1105 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_MUL_LID")]))
  let t1104 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1103 = @simp.asm_rewrite_tac(@list.List([]))
  let t1102 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1100 = @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= real_of_num(1)) == (x == real_of_num(1) || x < real_of_num(1))"))
  let t1101 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (x == real_of_num(0) || real_of_num(0) < x)")), t1100]))
  let t1099 = @tactics.match_mp_tac(thm_store.get("CONVEX_AFFSIGN"))
  let t1107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("sgn_gt")])), t1099), t1101), t1102), t1103), t1104), t1105), t1106)
  thm_store.set("CONVEX_AFF_GT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, convex(aff_gt(s, t))"), t1107))
}

///|
/// CONVEX_AFF_LT
fn step_88() -> Unit raise {
  let t1117 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_ADD"), @real.thm("REAL_LT_MUL"), @realarith.thm("REAL_SUB_LT")]))
  let t1116 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_MUL_LID")]))
  let t1115 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1114 = @simp.asm_rewrite_tac(@list.List([]))
  let t1113 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1111 = @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= real_of_num(1)) == (x == real_of_num(1) || x < real_of_num(1))"))
  let t1112 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (x == real_of_num(0) || real_of_num(0) < x)")), t1111]))
  let t1109 = @equal.gsym(@calc_int.thm("REAL_MUL_RNEG"))
  let t1110 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < real_of_num(0)) == (real_of_num(0) < -x)")), @calc_int.thm("REAL_NEG_ADD"), t1109]))
  let t1108 = @tactics.match_mp_tac(thm_store.get("CONVEX_AFFSIGN"))
  let t1118 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("aff_lt_def"), thm_store.get("sgn_lt")])), t1108), t1110), t1112), t1113), t1114), t1115), t1116), t1117)
  thm_store.set("CONVEX_AFF_LT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, convex(aff_lt(s, t))"), t1118))
}

///|
/// AFFSIGN_SUBSET_AFFINE_HULL
fn step_89() -> Unit raise {
  let t1119 = @sets.set_tac(@list.List([]))
  let t1120 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@convex.thm("AFFINE_HULL_FINITE"), thm_store.get("AFFSIGN")])), t1119)
  thm_store.set("AFFSIGN_SUBSET_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(affsign(sgn, s, t), hull(affine, UNION(s, t)))"), t1120))
}

///|
/// AFF_GE_SUBSET_AFFINE_HULL
fn step_90() -> Unit raise {
  let t1121 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("AFFSIGN_SUBSET_AFFINE_HULL")]))
  thm_store.set("AFF_GE_SUBSET_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(aff_ge(s, t), hull(affine, UNION(s, t)))"), t1121))
}

///|
/// AFF_LE_SUBSET_AFFINE_HULL
fn step_91() -> Unit raise {
  let t1122 = @simp.rewrite_tac(@list.List([thm_store.get("aff_le_def"), thm_store.get("AFFSIGN_SUBSET_AFFINE_HULL")]))
  thm_store.set("AFF_LE_SUBSET_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(aff_le(s, t), hull(affine, UNION(s, t)))"), t1122))
}

///|
/// AFF_GT_SUBSET_AFFINE_HULL
fn step_92() -> Unit raise {
  let t1123 = @simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("AFFSIGN_SUBSET_AFFINE_HULL")]))
  thm_store.set("AFF_GT_SUBSET_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(aff_gt(s, t), hull(affine, UNION(s, t)))"), t1123))
}

///|
/// AFF_LT_SUBSET_AFFINE_HULL
fn step_93() -> Unit raise {
  let t1124 = @simp.rewrite_tac(@list.List([thm_store.get("aff_lt_def"), thm_store.get("AFFSIGN_SUBSET_AFFINE_HULL")]))
  thm_store.set("AFF_LT_SUBSET_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(aff_lt(s, t), hull(affine, UNION(s, t)))"), t1124))
}

///|
/// AFFSIGN_EQ_AFFINE_HULL
fn step_94() -> Unit raise {
  let t1126 = @sets.set_tac(@list.List([]))
  let t1125 = @simp.rewrite_tac(@list.List([@sets.thm("UNION_EMPTY"), @sets.thm("NOT_IN_EMPTY")]))
  let t1127 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN"), @convex.thm("AFFINE_HULL_FINITE")])), t1125), t1126)
  thm_store.set("AFFSIGN_EQ_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, ∀ t : _, affsign(sgn, s, {}) == hull(affine, s)"), t1127))
}

///|
/// AFF_GE_EQ_AFFINE_HULL
fn step_95() -> Unit raise {
  let t1128 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("AFFSIGN_EQ_AFFINE_HULL")]))
  thm_store.set("AFF_GE_EQ_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : _, aff_ge(s, {}) == hull(affine, s)"), t1128))
}

///|
/// AFF_LE_EQ_AFFINE_HULL
fn step_96() -> Unit raise {
  let t1129 = @simp.rewrite_tac(@list.List([thm_store.get("aff_le_def"), thm_store.get("AFFSIGN_EQ_AFFINE_HULL")]))
  thm_store.set("AFF_LE_EQ_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : _, aff_le(s, {}) == hull(affine, s)"), t1129))
}

///|
/// AFF_GT_EQ_AFFINE_HULL
fn step_97() -> Unit raise {
  let t1130 = @simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("AFFSIGN_EQ_AFFINE_HULL")]))
  thm_store.set("AFF_GT_EQ_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : _, aff_gt(s, {}) == hull(affine, s)"), t1130))
}

///|
/// AFF_LT_EQ_AFFINE_HULL
fn step_98() -> Unit raise {
  let t1131 = @simp.rewrite_tac(@list.List([thm_store.get("aff_lt_def"), thm_store.get("AFFSIGN_EQ_AFFINE_HULL")]))
  thm_store.set("AFF_LT_EQ_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : _, aff_lt(s, {}) == hull(affine, s)"), t1131))
}

///|
/// AFFSIGN_SUBSET_AFFSIGN
fn step_99() -> Unit raise {
  let t1134 = @meson.asm_meson_tac(@list.List([]))
  let t1133 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1132 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1135 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1132), @tactics.gen_tac), t1133), t1134)
  thm_store.set("AFFSIGN_SUBSET_AFFSIGN", @tactics.prove(@term_syntax.parse_term("∀ sgn1 : (Real) -> Bool, ∀ sgn2 : (Real) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, (∀ x : Real, sgn1(x) → sgn2(x)) → SUBSET(affsign(sgn1, s, t), affsign(sgn2, s, t))"), t1135))
}

///|
/// AFF_GT_SUBSET_AFF_GE
fn step_100() -> Unit raise {
  let t1138 = @simp.simp_tac(@list.List([thm_store.get("sgn_gt"), thm_store.get("sgn_ge"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t1137 = @tactics.match_mp_tac(thm_store.get("AFFSIGN_SUBSET_AFFSIGN"))
  let t1136 = @simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("aff_ge_def")]))
  let t1139 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1136), t1137), t1138)
  thm_store.set("AFF_GT_SUBSET_AFF_GE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(aff_gt(s, t), aff_ge(s, t))"), t1139))
}

///|
/// AFFSIGN_MONO_LEFT
fn step_101() -> Unit raise {
  let t1148 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1147 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (s' : (_) -> Bool)) → {(x : _) | IN(x, UNION(s', (t : (_) -> Bool))) && IN(x, UNION(s, t))} == UNION(s, t)"))]))
  let t1145 = @equal.gsym(@vectors.thm("VSUM_RESTRICT_SET"))
  let t1146 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("SUM_RESTRICT_SET")), t1145]))
  let t1144 = @simp.rewrite_tac(@list.List([@class.thm("COND_RAND"), @class.thm("COND_RATOR"), @vectors.thm("VECTOR_MUL_LZERO")]))
  let t1143 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => if IN(x, UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool))) { (u : (Cart[Real, N]) -> Real)(x) } else { real_of_num(0) }"))
  let t1142 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Real)"))(@tactics.strip_assume_tac))
  let t1141 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t1140 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1149 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1140), t1141), t1142), t1143), t1144), t1146), t1147), t1148)
  thm_store.set("AFFSIGN_MONO_LEFT", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, N]) -> Bool, ∀ s' : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, SUBSET(s, s') → SUBSET(affsign(sgn, s, t), affsign(sgn, s', t))"), t1149))
}

///|
/// AFFSIGN_MONO_SHUFFLE
fn step_102() -> Unit raise {
  let t1153 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1152 = @simp.asm_rewrite_tac(@list.List([]))
  let t1151 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1150 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1154 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1150), @tactics.gen_tac), t1151), t1152), t1153)
  thm_store.set("AFFSIGN_MONO_SHUFFLE", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ s' : (Cart[Real, _]) -> Bool, ∀ t' : (Cart[Real, _]) -> Bool, UNION(s', t') == UNION(s, t) && SUBSET(t', t) → SUBSET(affsign(sgn, s, t), affsign(sgn, s', t'))"), t1154))
}

///|
/// AFF_GT_MONO_LEFT
fn step_103() -> Unit raise {
  let t1155 = @simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("AFFSIGN_MONO_LEFT")]))
  thm_store.set("AFF_GT_MONO_LEFT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ s' : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, s') → SUBSET(aff_gt(s, t), aff_gt(s', t))"), t1155))
}

///|
/// AFF_GE_MONO_LEFT
fn step_104() -> Unit raise {
  let t1156 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("AFFSIGN_MONO_LEFT")]))
  thm_store.set("AFF_GE_MONO_LEFT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ s' : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, s') → SUBSET(aff_ge(s, t), aff_ge(s', t))"), t1156))
}

///|
/// AFF_LT_MONO_LEFT
fn step_105() -> Unit raise {
  let t1157 = @simp.rewrite_tac(@list.List([thm_store.get("aff_lt_def"), thm_store.get("AFFSIGN_MONO_LEFT")]))
  thm_store.set("AFF_LT_MONO_LEFT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ s' : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, s') → SUBSET(aff_lt(s, t), aff_lt(s', t))"), t1157))
}

///|
/// AFF_LE_MONO_LEFT
fn step_106() -> Unit raise {
  let t1158 = @simp.rewrite_tac(@list.List([thm_store.get("aff_le_def"), thm_store.get("AFFSIGN_MONO_LEFT")]))
  thm_store.set("AFF_LE_MONO_LEFT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ s' : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, s') → SUBSET(aff_le(s, t), aff_le(s', t))"), t1158))
}

///|
/// AFFSIGN_MONO_RIGHT
fn step_107() -> Unit raise {
  let t1167 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1166 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((t : (_) -> Bool), (t' : (_) -> Bool)) → {(x : _) | IN(x, UNION((s : (_) -> Bool), t')) && IN(x, UNION(s, t))} == UNION(s, t)"))]))
  let t1164 = @equal.gsym(@vectors.thm("VSUM_RESTRICT_SET"))
  let t1165 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("SUM_RESTRICT_SET")), t1164]))
  let t1163 = @simp.rewrite_tac(@list.List([@class.thm("COND_RAND"), @class.thm("COND_RATOR"), @vectors.thm("VECTOR_MUL_LZERO")]))
  let t1162 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => if IN(x, UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool))) { (u : (Cart[Real, N]) -> Real)(x) } else { real_of_num(0) }"))
  let t1161 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Real)"))(@tactics.strip_assume_tac))
  let t1160 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t1159 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1168 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1159), t1160), t1161), t1162), t1163), t1165), t1166), t1167)
  thm_store.set("AFFSIGN_MONO_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, ∀ t' : (Cart[Real, N]) -> Bool, sgn(real_of_num(0)) && SUBSET(t, t') && DISJOINT(s, t') → SUBSET(affsign(sgn, s, t), affsign(sgn, s, t'))"), t1168))
}

///|
/// AFF_GE_MONO_RIGHT
fn step_108() -> Unit raise {
  let t1169 = @simp.simp_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("AFFSIGN_MONO_RIGHT"), thm_store.get("sgn_ge"), @realarith.thm("REAL_POS")]))
  thm_store.set("AFF_GE_MONO_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ t' : (Cart[Real, _]) -> Bool, SUBSET(t, t') && DISJOINT(s, t') → SUBSET(aff_ge(s, t), aff_ge(s, t'))"), t1169))
}

///|
/// AFF_LE_MONO_RIGHT
fn step_109() -> Unit raise {
  let t1170 = @simp.simp_tac(@list.List([thm_store.get("aff_le_def"), thm_store.get("AFFSIGN_MONO_RIGHT"), thm_store.get("sgn_le"), @realax.thm("REAL_LE_REFL")]))
  thm_store.set("AFF_LE_MONO_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ t' : (Cart[Real, _]) -> Bool, SUBSET(t, t') && DISJOINT(s, t') → SUBSET(aff_le(s, t), aff_le(s, t'))"), t1170))
}

///|
/// AFFINE_HULL_SUBSET_AFFSIGN
fn step_110() -> Unit raise {
  let t1173 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1174 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("AFFSIGN_MONO_RIGHT")), t1173)
  let t1175 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN_EQ_AFFINE_HULL"), @sets.thm("SUBSET_REFL")])), t1174])
  let t1172 = @tactics.exists_tac(@term_syntax.parse_term("affsign((sgn : (Real) -> Bool), (s : (Cart[Real, N]) -> Bool), {})"))
  let t1171 = @tactics.match_mp_tac(@sets.thm("SUBSET_TRANS"))
  let t1176 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1171), t1172), @tactics.conj_tac), t1175)
  thm_store.set("AFFINE_HULL_SUBSET_AFFSIGN", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, sgn(real_of_num(0)) && DISJOINT(s, t) → SUBSET(hull(affine, s), affsign(sgn, s, t))"), t1176))
}

///|
/// AFFINE_HULL_SUBSET_AFF_GE
fn step_111() -> Unit raise {
  let t1177 = @simp.simp_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("sgn_ge"), @realax.thm("REAL_LE_REFL"), thm_store.get("AFFINE_HULL_SUBSET_AFFSIGN")]))
  thm_store.set("AFFINE_HULL_SUBSET_AFF_GE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, DISJOINT(s, t) → SUBSET(hull(affine, s), aff_ge(s, t))"), t1177))
}

///|
/// AFF_GE_AFF_GT_DECOMP
fn step_112() -> Unit raise {
  let t1201 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t1200 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_DELETE"), @iterate.thm("SUM_DELETE"), @vectors.thm("VSUM_DELETE"), @real.thm("REAL_SUB_RZERO"), @sets.thm("FINITE_UNION"), @sets.thm("IN_UNION")]))
  let t1199 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((a : _), (t : (_) -> Bool)) && DISJOINT((s : (_) -> Bool), t) → UNION(s, DELETE(t, a)) == DELETE(UNION(s, t), a)"))]))
  let t1198 = @tactics.exists_tac(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Real)"))
  let t1197 = @simp.asm_rewrite_tac(@list.List([]))
  let t1196 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, N])"))
  let t1195 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1194 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t1193 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → (real_of_num(0) < x) == !(x == real_of_num(0))"))]))
  let t1191 = @simp.gen_rewrite_rule(fn(x1190 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1190
  }, @list.List([@class.thm("NOT_FORALL_THM")]))
  let t1202 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.first_x_assum(fn(x1192 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1191(x1192))
  })), t1193), t1194), t1195), t1196), @tactics.strip_tac), t1197), t1198), t1199), t1200), t1201)
  let t1186 = @simp.asm_rewrite_tac(@list.List([]))
  let t1203 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.exists_tac(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Real)"))), t1186), t1202])
  let t1185 = @class.asm_cases_tac(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, (t : (Cart[Real, N]) -> Bool)) → real_of_num(0) < (u : (Cart[Real, N]) -> Real)(x)"))
  let t1184 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Real)"))(@tactics.strip_assume_tac))
  let t1183 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1182 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t1181 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("aff_gt_def"), thm_store.get("AFFSIGN"), thm_store.get("sgn_ge"), thm_store.get("sgn_gt")]))
  let t1180 = @simp.asm_simp_tac(@list.List([@sets.thm("DELETE_SUBSET"), thm_store.get("AFF_GE_MONO_RIGHT")]))
  let t1179 = @simp.rewrite_tac(@list.List([thm_store.get("AFF_GT_SUBSET_AFF_GE")]))
  let t1178 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((t' : (_) -> Bool), (t : (_) -> Bool)) && (∀ a : _, IN(a, (s : (_) -> Bool)) → SUBSET((f : (_, _) -> Bool)(a), t)) && (∀ y : _, IN(y, t) → IN(y, t') || (∃ a : _, IN(a, s) && IN(y, f(a)))) → t == UNION(t', UNIONS({f((a : _)) | IN(a, s)}))")))
  let t1204 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1178), t1179), t1180), t1181), t1182), t1183), t1184), t1185), t1203)
  thm_store.set("AFF_GE_AFF_GT_DECOMP", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, FINITE(s) && FINITE((t : (Cart[Real, N]) -> Bool)) && DISJOINT(s, t) → aff_ge(s, t) == UNION(aff_gt(s, t), UNIONS({aff_ge(s, DELETE(t, a)) | a : Cart[Real, N] | IN(a, t)}))"), t1204))
}

///|
/// AFFSIGN_SPECIAL_SCALE
fn step_113() -> Unit raise {
  let t1245 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_SYM")]))
  let t1244 = @tactics.disch_then(fn(x1243 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1242 : (@kernel.Term) -> @kernel.Thm raise) -> @tactics.Tactic {
      @tactics.conv_tac((fn(x1239 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1240 = @equal.rand_conv(x1239)
        fn(x1241 : @kernel.Term) -> @kernel.Thm raise {
          s1240(x1241)
        }
      })(x1242))
    })(@vectors.expand_quants_conv(x1243))
  })
  let t1233 = @drule.match_mp(@vectors.thm("QUANTIFY_SURJECTION_THM"))
  let t1235 = @tactics.disch_then(fn(x1234 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1233(x1234))
  })
  let t1227 = @drule.match_mp(@meson.meson(@list.List([@real.thm("REAL_LT_IMP_NZ"), @real.thm("REAL_DIV_LMUL")]), @term_syntax.parse_term("∀ a : Real, real_of_num(0) < a → (∀ y : Real, ∃ x : Real, a * x == y)")))
  let t1229 = @tactics.first_assum(fn(x1228 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1227(x1228))
  })
  let t1223 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_REFL")]))
  let t1222 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == real_of_num(1) - (v : Real) - (v' : Real)) == (v == real_of_num(1) - (x + v'))"))]))
  let t1221 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t1220 = @simp.gen_rewrite_tac(fn(x1219 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1213 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1214 = @equal.binop_conv(x1213)
      fn(x1215 : @kernel.Term) -> @kernel.Thm raise {
        s1214(x1215)
      }
    })((fn(x1216 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1217 = @equal.binder_conv(x1216)
      fn(x1218 : @kernel.Term) -> @kernel.Thm raise {
        s1217(x1218)
      }
    })(x1219))
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t1212 = @simp.gen_rewrite_tac(fn(x1209 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1210 = @equal.binop_conv(x1209)
    fn(x1211 : @kernel.Term) -> @kernel.Thm raise {
      s1210(x1211)
    }
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t1208 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t1207 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION"), @convex.thm("AFFINE_HULL_FINITE_STEP_GEN"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t1206 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN_ALT"), @sets.thm("IN_ELIM_THM"), @sets.thm("INSERT_UNION_EQ")]))
  let t1205 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1246 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")])), t1205), t1206), t1207), t1208), t1212), t1220), t1221), t1222), t1223), t1229), t1235), t1244), t1245)
  thm_store.set("AFFSIGN_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ a : Real, ∀ v : Cart[Real, _], FINITE(s) && FINITE(t) && !IN(vec(0), t) && !IN(v, t) && !IN(op_pct(a, v), t) && (∀ x : Real, sgn(x) → sgn(x / real_of_num(2))) && (∀ x : Real, ∀ y : Real, sgn(x) && sgn(y) → sgn(x + y)) && real_of_num(0) < a → affsign(sgn, INSERT(vec(0), INSERT(op_pct(a, v), s)), t) == affsign(sgn, INSERT(vec(0), INSERT(v, s)), t)"), t1246))
}

///|
/// AFF_GE_SPECIAL_SCALE
fn step_114() -> Unit raise {
  let t1249 = @simp.asm_rewrite_tac(@list.List([thm_store.get("sgn_ge")]))
  let t1248 = @tactics.match_mp_tac(thm_store.get("AFFSIGN_SPECIAL_SCALE"))
  let t1247 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def")]))
  let t1250 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1247), t1248), t1249), @calc_rat.real_arith_tac)
  thm_store.set("AFF_GE_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ a : Real, ∀ v : Cart[Real, _], FINITE(s) && FINITE(t) && !IN(vec(0), t) && !IN(v, t) && !IN(op_pct(a, v), t) && real_of_num(0) < a → aff_ge(INSERT(vec(0), INSERT(op_pct(a, v), s)), t) == aff_ge(INSERT(vec(0), INSERT(v, s)), t)"), t1250))
}

///|
/// AFF_LE_SPECIAL_SCALE
fn step_115() -> Unit raise {
  let t1253 = @simp.asm_rewrite_tac(@list.List([thm_store.get("sgn_le")]))
  let t1252 = @tactics.match_mp_tac(thm_store.get("AFFSIGN_SPECIAL_SCALE"))
  let t1251 = @simp.rewrite_tac(@list.List([thm_store.get("aff_le_def")]))
  let t1254 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1251), t1252), t1253), @calc_rat.real_arith_tac)
  thm_store.set("AFF_LE_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ a : Real, ∀ v : Cart[Real, _], FINITE(s) && FINITE(t) && !IN(vec(0), t) && !IN(v, t) && !IN(op_pct(a, v), t) && real_of_num(0) < a → aff_le(INSERT(vec(0), INSERT(op_pct(a, v), s)), t) == aff_le(INSERT(vec(0), INSERT(v, s)), t)"), t1254))
}

///|
/// AFF_GT_SPECIAL_SCALE
fn step_116() -> Unit raise {
  let t1257 = @simp.asm_rewrite_tac(@list.List([thm_store.get("sgn_gt")]))
  let t1256 = @tactics.match_mp_tac(thm_store.get("AFFSIGN_SPECIAL_SCALE"))
  let t1255 = @simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def")]))
  let t1258 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1255), t1256), t1257), @calc_rat.real_arith_tac)
  thm_store.set("AFF_GT_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ a : Real, ∀ v : Cart[Real, _], FINITE(s) && FINITE(t) && !IN(vec(0), t) && !IN(v, t) && !IN(op_pct(a, v), t) && real_of_num(0) < a → aff_gt(INSERT(vec(0), INSERT(op_pct(a, v), s)), t) == aff_gt(INSERT(vec(0), INSERT(v, s)), t)"), t1258))
}

///|
/// AFF_LT_SPECIAL_SCALE
fn step_117() -> Unit raise {
  let t1261 = @simp.asm_rewrite_tac(@list.List([thm_store.get("sgn_lt")]))
  let t1260 = @tactics.match_mp_tac(thm_store.get("AFFSIGN_SPECIAL_SCALE"))
  let t1259 = @simp.rewrite_tac(@list.List([thm_store.get("aff_lt_def")]))
  let t1262 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1259), t1260), t1261), @calc_rat.real_arith_tac)
  thm_store.set("AFF_LT_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ a : Real, ∀ v : Cart[Real, _], FINITE(s) && FINITE(t) && !IN(vec(0), t) && !IN(v, t) && !IN(op_pct(a, v), t) && real_of_num(0) < a → aff_lt(INSERT(vec(0), INSERT(op_pct(a, v), s)), t) == aff_lt(INSERT(vec(0), INSERT(v, s)), t)"), t1262))
}

///|
/// AFF_GE_SCALE_LEMMA
fn step_118() -> Unit raise {
  let t1277 = @tactics.conv_tac(@calc_rat.real_field)
  let t1276 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (a : Real)"))
  let t1275 = @tactics.replicate_tac(2, @tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac))
  let t1274 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC")]))
  let t1273 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t1272 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real)"))
  let t1270 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) / (a : Real)"))
  let t1271 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(a : Real) * (b : Real)")), t1270])
  let t1269 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1267 = @term_syntax.parse_term("(c : Real)")
  let t1268 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(b : Real)"), t1267]))
  let t1266 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("SUBSET_ANTISYM_EQ")), @sets.thm("SUBSET"), @sets.thm("FORALL_IN_GSPEC")]))
  let t1265 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_1_2_0"), @vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ"), @sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _)}, {(b : _), (c : _)}) == (!(b == a) && !(c == a))"))]))
  let t1264 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO")]))
  let t1263 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Cart[Real, N]) == vec(0)"))
  let t1278 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1263), t1264), t1265), t1266), @tactics.conj_tac), t1268), t1269), @tactics.strip_tac), t1271), t1272), t1273), t1274), t1275), t1276), t1277)
  thm_store.set("AFF_GE_SCALE_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ u : Cart[Real, N], ∀ v : Cart[Real, N], real_of_num(0) < a && !(v == vec(0)) → aff_ge({vec(0)}, {op_pct(a, u), v}) == aff_ge({vec(0)}, {u, v})"), t1278))
}

///|
/// AFFSIGN_0
fn step_119() -> Unit raise {
  let t1299 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1298 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t1296 = @simp.simp_tac(@list.List([@class.thm("ETA_AX"), @real.thm("REAL_SUB_ADD")]))
  let t1295 = @tactics.mp_tac(@sets.set_rule(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, DELETE(UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool)), vec(0))) → !(x == vec(0))")))
  let t1294 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => if x == vec(0) { real_of_num(1) - sum(DELETE(UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool)), vec(0)), (x : Cart[Real, N]) => (f : (Cart[Real, N]) -> Real)(x)) } else { f(x) }"))
  let t1300 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")), @tactics.disch_tac), t1294), t1295), t1296), t1298), t1299)
  let t1293 = @simp.asm_rewrite_tac(@list.List([]))
  let t1292 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"))
  let t1291 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")
  let t1301 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1291])), @tactics.strip_tac), t1292), t1293), t1300])
  let t1290 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1289 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC"), @sets.thm("SUBSET"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1288 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t1287 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DELETE"), @vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID")]))
  let t1286 = @simp.asm_simp_tac(@list.List([@iterate.thm("SUM_CLAUSES"), @vectors.thm("VSUM_CLAUSES"), @sets.thm("FINITE_UNION"), @sets.thm("FINITE_DELETE")]))
  let t1283 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("IN((x : _), DIFF((s : (_) -> Bool), (t : (_) -> Bool))) → UNION(s, t) == INSERT(x, DELETE(UNION(s, t), x))")))
  let t1285 = @tactics.first_assum(fn(x1284 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(t1283(x1284))
  })
  let t1279 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN")]))
  let t1302 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1279), t1285), t1286), t1287), t1288), t1289), t1290), @tactics.conj_tac), t1301)
  thm_store.set("AFFSIGN_0", @tactics.prove(@term_syntax.parse_term("∀ sgn : (Real) -> Bool, ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, FINITE(s) && FINITE(t) && IN(vec(0), DIFF(s, t)) → affsign(sgn, s, t) == {vsum(UNION(s, t), (v : Cart[Real, N]) => op_pct(f(v), v)) | f : (Cart[Real, N]) -> Real | ∀ x : Cart[Real, N], IN(x, t) → sgn(f(x))}"), t1302))
}

///|
/// AFF_GE_0_AFFINE_MULTIPLE_CONVEX
fn step_120() -> Unit raise {
  let t1381 = @simp.simp_tac(@list.List([@sets.thm("IN_DIFF")]))
  let t1380 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t1379 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @vectors.thm("VSUM_LMUL"), @equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t1378 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => if IN(x, (t : (Cart[Real, N]) -> Bool)) { (c : Real) * (v : (Cart[Real, N]) -> Real)(x) } else { (u : (Cart[Real, N]) -> Real)(x) }"))
  let t1377 = @tactics.disch_then(fn(x1376 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x1376))
  })
  let t1372 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x1366 => @tactics.assume_tac(x1366), x1369 => @tactics.mp_tac(x1369))))
  let t1365 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(v : (Cart[Real, N]) -> Real)"))(x1359 => @tactics.mp_tac(x1359)), x1362 => @tactics.assume_tac(x1362)))
  let t1358 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Real)"))(fn(x1354 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x1354))
  }), x1355 => @tactics.mp_tac(x1355)))
  let t1349 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t1350 = @term_syntax.parse_term("(c : Real)")
  let t1382 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1350, t1349])), t1358), t1365), t1372), t1377), t1378), t1379), @tactics.ap_thm_tac), @tactics.ap_term_tac), t1380), t1381)
  let t1342 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @real.thm("REAL_MUL_RINV"), @vectors.thm("VECTOR_MUL_LID")]))
  let t1343 = @tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @class.asm_cases_tac(@term_syntax.parse_term("sum((t : (Cart[Real, N]) -> Bool), (f : (Cart[Real, N]) -> Real)) == real_of_num(0)"))), t1342)
  let t1344 = @simp.asm_simp_tac(@list.List([@iterate.thm("SUM_POS_LE")]))
  let t1341 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV")]))
  let t1340 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC")), @iterate.thm("SUM_LMUL"), @vectors.thm("VSUM_LMUL")]))
  let t1339 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) / (y : Real) == inv(y) * x"))]))
  let t1338 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @iterate.thm("SUM_POS_LE")]))
  let t1345 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => (f : (Cart[Real, N]) -> Real)(x) / sum((t : (Cart[Real, N]) -> Bool), f)")), t1338), t1339), t1340), t1341)
  let t1337 = @simp.rewrite_tac(@list.List([]))
  let t1346 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")), t1337), t1345, t1344, t1343])
  let t1336 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1335 = @tactics.exists_tac(@term_syntax.parse_term("op_pct(inv(sum((t : (Cart[Real, N]) -> Bool), (f : (Cart[Real, N]) -> Real))), vsum(t, (v : Cart[Real, N]) => op_pct(f(v), v)))"))
  let t1347 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("sum((t : (Cart[Real, N]) -> Bool), (f : (Cart[Real, N]) -> Real))")), t1335), t1336), t1346)
  let t1334 = @meson.meson_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t1333 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("SUM_DELTA")]))
  let t1332 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => if x == (a : Cart[Real, N]) { real_of_num(1) } else { real_of_num(0) }"))
  let t1329 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t1331 = @tactics.disch_then((x1330 : @kernel.Thm) => @tactics.x_choose_tac(t1329, x1330))
  let t1326 = @simp.gen_rewrite_rule(fn(x1325 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1325
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t1328 = @tactics.first_x_assum(fn(x1327 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1326(x1327))
  })
  let t1321 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @equal.gsym(@theorems.thm("EXISTS_REFL"))]))
  let t1320 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t1318 = @simp.rewrite_tac(@list.List([]))
  let t1319 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")), t1318), @tactics.all_tac])
  let t1317 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t1316 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @realax.thm("REAL_LE_REFL")]))
  let t1315 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1314 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("VSUM_0")]))
  let t1313 = @term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)")
  let t1348 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t1313]), @iterate.thm("SUM_POS_EQ_0"))), t1314), @tactics.disch_tac), t1315), t1316), t1317), @tactics.conj_tac), t1319), t1320), t1321), t1328), t1331), t1332), t1333), t1334), t1347])
  let t1312 = @class.asm_cases_tac(@term_syntax.parse_term("sum((t : (Cart[Real, N]) -> Bool), (f : (Cart[Real, N]) -> Real)) == real_of_num(0)"))
  let t1311 = @tactics.exists_tac(@term_syntax.parse_term("vsum(DIFF((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool)), (x : Cart[Real, N]) => op_pct((f : (Cart[Real, N]) -> Real)(x), x))"))
  let t1383 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)")), @tactics.disch_tac), t1311), t1312), t1348), t1382])
  let t1310 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1309 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_GSPEC")]))
  let t1308 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t1307 = @simp.asm_simp_tac(@list.List([@vectors.thm("SPAN_FINITE"), @sets.thm("FINITE_DIFF"), @convex.thm("CONVEX_HULL_FINITE")]))
  let t1306 = @simp.asm_simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN"), @misc.thm("HULL_INC")]))
  let t1305 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_UNION"), @sets.thm("FINITE_DIFF"), @sets.set_rule(@term_syntax.parse_term("DISJOINT(DIFF((s : (_) -> Bool), (t : (_) -> Bool)), t)"))]))
  let t1304 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION((s : (_) -> Bool), (t : (_) -> Bool)) == UNION(DIFF(s, t), t)"))]))
  let t1303 = @simp.asm_simp_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("AFFSIGN_0"), thm_store.get("sgn_ge")]))
  let t1384 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1303), t1304), t1305), t1306), t1307), t1308), t1309), t1310), @tactics.conj_tac), t1383)
  thm_store.set("AFF_GE_0_AFFINE_MULTIPLE_CONVEX", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, FINITE(s) && FINITE(t) && IN(vec(0), DIFF(s, t)) && !(t == {}) → aff_ge(s, t) == {(x : Cart[Real, N]) + op_pct((c : Real), (y : Cart[Real, N])) | IN(x, hull(affine, DIFF(s, t))) && IN(y, hull(convex, t)) && real_of_num(0) <= c}"), t1384))
}

///|
/// AFF_GE_0_MULTIPLE_AFFINE_CONVEX
fn step_121() -> Unit raise {
  let t1417 = @simp.asm_simp_tac(@list.List([@vectors.thm("SPAN_MUL"), @vectors.thm("VECTOR_ADD_LDISTRIB")]))
  let t1414 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t1415 = @term_syntax.parse_term("(c : Real)")
  let t1416 = @tactics.map_every(x1411 => @tactics.exists_tac(x1411), @list.List([@term_syntax.parse_term("op_pct((c : Real), (x : Cart[Real, N]))"), t1415, t1414]))
  let t1410 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1407 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t1408 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1409 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(c : Real)"), t1408, t1407]))
  let t1406 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_GSPEC")]))
  let t1418 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_0_AFFINE_MULTIPLE_CONVEX"), @convex.thm("AFFINE_HULL_EQ_SPAN"), @misc.thm("HULL_INC")])), t1406), t1409), @tactics.strip_tac), t1410), t1416), t1417)
  let t1405 = @sets.set_tac(@list.List([]))
  let t1404 = @tactics.match_mp_tac(thm_store.get("AFFINE_HULL_SUBSET_AFF_GE"))
  let t1403 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("aff_ge_def"))]))
  let t1402 = @simp.once_rewrite_tac(@list.List([thm_store.get("AFFSIGN_DISJOINT_DIFF")]))
  let t1419 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def")])), t1402), t1403), t1404), t1405)
  let t1399 = @simp.asm_simp_tac(@list.List([@vectors.thm("SPAN_MUL"), @vectors.thm("VECTOR_ADD_LDISTRIB"), @vectors.thm("VECTOR_MUL_ASSOC"), @real.thm("REAL_MUL_RINV"), @vectors.thm("VECTOR_MUL_LID")]))
  let t1397 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t1398 = @term_syntax.parse_term("op_pct(inv((c : Real)), (x : Cart[Real, N]))")
  let t1400 = @tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.map_every(x1394 => @tactics.exists_tac(x1394), @list.List([@term_syntax.parse_term("(c : Real)"), t1398, t1397]))), t1399)
  let t1401 = @list.List([@tactics.then_tac(@tactics.disj1_tac, @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_ADD_RID")]))), t1400])
  let t1393 = @class.asm_cases_tac(@term_syntax.parse_term("(c : Real) == real_of_num(0)"))
  let t1392 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNION")]))
  let t1389 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t1390 = @term_syntax.parse_term("(c : Real)")
  let t1391 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t1390, t1389]))
  let t1388 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_GSPEC")]))
  let t1420 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_0_AFFINE_MULTIPLE_CONVEX"), @convex.thm("AFFINE_HULL_EQ_SPAN"), @misc.thm("HULL_INC")])), t1388), t1391), @tactics.strip_tac), t1392), t1393), t1401), t1419, t1418])
  let t1387 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1386 = @simp.rewrite_tac(@list.List([@sets.thm("UNION_SUBSET")]))
  let t1385 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t1421 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1385), t1386), t1387), t1420)
  thm_store.set("AFF_GE_0_MULTIPLE_AFFINE_CONVEX", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, FINITE(s) && FINITE(t) && IN(vec(0), DIFF(s, t)) && !(t == {}) → aff_ge(s, t) == UNION(hull(affine, DIFF(s, t)), {op_pct((c : Real), (x : Cart[Real, N]) + (y : Cart[Real, N])) | IN(x, hull(affine, DIFF(s, t))) && IN(y, hull(convex, t)) && real_of_num(0) <= c})"), t1421))
}

///|
/// AFF_GE_0_AFFINE_CONVEX_CONE
fn step_122() -> Unit raise {
  let t1427 = @sets.set_tac(@list.List([]))
  let t1428 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@convex.thm("CONVEX_CONE_HULL_CONVEX_HULL_NONEMPTY"), thm_store.get("AFF_GE_0_AFFINE_MULTIPLE_CONVEX")])), t1427)
  let t1426 = @sets.set_tac(@list.List([]))
  let t1425 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_RID")]))
  let t1424 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : Cart[Real, N]) + (y : Cart[Real, N]) | (P : (Cart[Real, N]) -> Bool)(x) && y == (a : Cart[Real, N])} == {(x : Cart[Real, N]) + a | P(x)}"))]))
  let t1423 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SING"), @sets.thm("DIFF_EMPTY")]))
  let t1429 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("AFF_GE_EQ_AFFINE_HULL"), @convex.thm("CONVEX_CONE_HULL_EMPTY")])), t1423), t1424), t1425), t1426), t1428])
  let t1422 = @class.asm_cases_tac(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool) == {}"))
  let t1430 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1422), t1429)
  thm_store.set("AFF_GE_0_AFFINE_CONVEX_CONE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, FINITE(s) && FINITE(t) && IN(vec(0), DIFF(s, t)) → aff_ge(s, t) == {(x : Cart[Real, N]) + (y : Cart[Real, N]) | IN(x, hull(affine, DIFF(s, t))) && IN(y, hull(convex_cone, t))}"), t1430))
}

///|
/// AFF_GE_0_N
fn step_123() -> Unit raise {
  let t1434 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), @vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID")]))
  let t1433 = @simp.asm_simp_tac(@list.List([@sets.thm("EXTENSION"), thm_store.get("sgn_ge"), @sets.thm("IN_ELIM_THM"), @sets.thm("INSERT_UNION"), @sets.thm("UNION_EMPTY")]))
  let t1432 = @simp.asm_simp_tac(@list.List([thm_store.get("AFFSIGN_0"), @sets.thm("IN_DIFF"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t1431 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def")]))
  let t1435 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1431), t1432), t1433), t1434)
  thm_store.set("AFF_GE_0_N", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, FINITE(s) && !IN(vec(0), s) → aff_ge({vec(0)}, s) == {(y : Cart[Real, N]) | ∃ u : (Cart[Real, N]) -> Real, (∀ x : Cart[Real, N], IN(x, s) → real_of_num(0) <= u(x)) && y == vsum(s, (x : Cart[Real, N]) => op_pct(u(x), x))}"), t1435))
}

///|
/// AFF_GE_0_CONVEX_HULL
fn step_124() -> Unit raise {
  let t1440 = @meson.meson_tac(@list.List([@vectors.thm("VECTOR_ADD_LID")]))
  let t1439 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t1438 = @simp.rewrite_tac(@list.List([@convex.thm("AFFINE_HULL_SING"), @sets.thm("IN_SING")]))
  let t1437 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("!IN((a : _), (s : (_) -> Bool)) → DIFF({a}, s) == {a}"))]))
  let t1436 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_0_AFFINE_MULTIPLE_CONVEX"), @sets.thm("IN_DIFF"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("IN_INSERT")]))
  let t1441 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1436), t1437), t1438), t1439), t1440)
  thm_store.set("AFF_GE_0_CONVEX_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, FINITE(s) && !(s == {}) && !IN(vec(0), s) → aff_ge({vec(0)}, s) == {op_pct((t : Real), (y : Cart[Real, N])) | real_of_num(0) <= t && IN(y, hull(convex, s))}"), t1441))
}

///|
/// AFF_GE_0_CONVEX_HULL_ALT
fn step_125() -> Unit raise {
  let t1453 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_LE")]))
  let t1452 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @realarith.thm("REAL_LT_REFL")]))
  let t1451 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(0)"))
  let t1450 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1454 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))), t1450), @tactics.ap_term_tac), @tactics.abs_tac), t1451), t1452), t1453)
  let t1449 = @simp.asm_rewrite_tac(@list.List([@sets.thm("MEMBER_NOT_EMPTY"), @convex.thm("CONVEX_HULL_EQ_EMPTY")]))
  let t1448 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS"), @vectors.thm("VECTOR_MUL_LZERO")]))
  let t1455 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)")), t1448), t1449), t1454])
  let t1447 = @simp.asm_rewrite_tac(@list.List([]))
  let t1446 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Real, N]) == vec(0)"))
  let t1445 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t1456 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_0_CONVEX_HULL"), @sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INSERT")])), t1445), t1446), t1447), t1455)
  let t1444 = @sets.set_tac(@list.List([]))
  let t1443 = @simp.rewrite_tac(@list.List([@convex.thm("AFFINE_HULL_SING"), @sets.thm("NOT_IN_EMPTY")]))
  let t1457 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("AFF_GE_EQ_AFFINE_HULL"), @convex.thm("CONVEX_HULL_EMPTY")])), t1443), t1444), t1456])
  let t1442 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool) == {}"))
  let t1458 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1442), t1457)
  thm_store.set("AFF_GE_0_CONVEX_HULL_ALT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, FINITE(s) && !IN(vec(0), s) → aff_ge({vec(0)}, s) == INSERT(vec(0), {op_pct((t : Real), (y : Cart[Real, N])) | real_of_num(0) < t && IN(y, hull(convex, s))})"), t1458))
}

///|
/// AFF_GE_0_CONVEX_CONE_NEGATIONS
fn step_126() -> Unit raise {
  let t1462 = @sets.set_tac(@list.List([]))
  let t1461 = @simp.rewrite_tac(@list.List([@convex.thm("SPAN_CONVEX_CONE_ALLSIGNS"), @equal.gsym(@convex.thm("CONVEX_CONE_HULL_UNION"))]))
  let t1460 = @simp.asm_simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN"), @misc.thm("HULL_INC")]))
  let t1459 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_0_AFFINE_CONVEX_CONE")]))
  let t1463 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1459), t1460), t1461), @tactics.ap_term_tac), t1462)
  thm_store.set("AFF_GE_0_CONVEX_CONE_NEGATIONS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, FINITE(s) && FINITE(t) && IN(vec(0), DIFF(s, t)) → aff_ge(s, t) == hull(convex_cone, UNION(s, UNION(t, IMAGE(op_minus_minus, DIFF(s, t)))))"), t1463))
}

///|
/// CONVEX_HULL_AFF_GE
fn step_127() -> Unit raise {
  let t1467 = @meson.meson_tac(@list.List([]))
  let t1466 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1465 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1464 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t1468 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("aff_ge_def"), thm_store.get("AFFSIGN"), @convex.thm("CONVEX_HULL_FINITE"), thm_store.get("sgn_ge"), @sets.thm("UNION_EMPTY")])), t1464), t1465), @tactics.ap_term_tac), t1466), t1467)
  thm_store.set("CONVEX_HULL_AFF_GE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, hull(convex, s) == aff_ge({}, s)"), t1468))
}

///|
/// POLYHEDRON_AFF_GE
fn step_128() -> Unit raise {
  let t1499 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION"), @sets.thm("FINITE_DIFF"), @sets.thm("FINITE_IMAGE")]))
  let t1498 = @tactics.match_mp_tac(@polytope.thm("POLYHEDRON_CONVEX_CONE_HULL"))
  let t1497 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_0_CONVEX_CONE_NEGATIONS"), @sets.thm("FINITE_INSERT")]))
  let t1496 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t1495 = @tactics.subgoal_then(@term_syntax.parse_term("IN(vec(0), DIFF(INSERT(vec(0), (s : (Cart[Real, N]) -> Bool)), (t : (Cart[Real, N]) -> Bool)))"), x1492 => @tactics.assume_tac(x1492))
  let t1491 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1490 = @determinants.geom_origin_tac(@term_syntax.parse_term("(a : Cart[Real, N])"))
  let t1488 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t1489 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Cart[Real, N])"), t1488]))
  let t1486 = @meson.asm_meson_tac(@list.List([]))
  let t1485 = @simp.rewrite_tac(@list.List([@polytope.thm("polytope")]))
  let t1484 = @tactics.match_mp_tac(@polytope.thm("POLYTOPE_IMP_POLYHEDRON"))
  let t1483 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CONVEX_HULL_AFF_GE"))]))
  let t1487 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1483), t1484), t1485), t1486), @tactics.all_tac])
  let t1482 = @tactics.match_mp_tac(@sets.thm("SET_PROVE_CASES"))
  let t1480 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t1481 = @tactics.spec_tac(@term_syntax.parse_term("DIFF((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool))"), t1480)
  let t1479 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t1476 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1477 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@sets.thm("FINITE_DIFF")])), t1476), @tactics.all_tac])
  let t1475 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE(DIFF((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool))) && FINITE(t) && DISJOINT(DIFF(s, t), t)"), x1472 => @tactics.mp_tac(x1472))
  let t1471 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("aff_ge_def"))]))
  let t1470 = @simp.once_rewrite_tac(@list.List([thm_store.get("AFFSIGN_DISJOINT_DIFF")]))
  let t1469 = @simp.rewrite_tac(@list.List([thm_store.get("aff_ge_def")]))
  let t1500 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1469), t1470), t1471), t1475), t1477), t1479), t1481), t1482), @tactics.conj_tac), t1487), t1489), t1490), t1491), t1495), t1496), t1497), t1498), t1499)
  thm_store.set("POLYHEDRON_AFF_GE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, FINITE(s) && FINITE(t) → polyhedron(aff_ge(s, t))"), t1500))
}

///|
/// CLOSED_AFF_GE
fn step_129() -> Unit raise {
  let t1501 = @simp.simp_tac(@list.List([thm_store.get("POLYHEDRON_AFF_GE"), @polytope.thm("POLYHEDRON_IMP_CLOSED")]))
  thm_store.set("CLOSED_AFF_GE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, FINITE(s) && FINITE(t) → closed(aff_ge(s, t))"), t1501))
}

///|
/// CONIC_AFF_GE_0
fn step_130() -> Unit raise {
  let t1515 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_MUL")]))
  let t1514 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC")), @vectors.thm("VSUM_LMUL")]))
  let t1513 = @tactics.exists_tac(@term_syntax.parse_term("(v : Cart[Real, N]) => (c : Real) * (u : (Cart[Real, N]) -> Real)(v)"))
  let t1512 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Real)"))(@tactics.strip_assume_tac))
  let t1511 = @tactics.disch_then(@tactics.conjuncts_then2(x1505 => @tactics.mp_tac(x1505), x1508 => @tactics.assume_tac(x1508)))
  let t1504 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)"))
  let t1503 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1502 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_0_N"), @convex.thm("conic")]))
  let t1516 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1502), t1503), @tactics.gen_tac), t1504), t1511), t1512), t1513), t1514), t1515)
  thm_store.set("CONIC_AFF_GE_0", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, FINITE(s) && !IN(vec(0), s) → conic(aff_ge({vec(0)}, s))"), t1516))
}

///|
/// ANGLES_ADD_AFF_GE
fn step_131() -> Unit raise {
  let t1552 = @tactics.conv_tac(@calc_rat.real_field)
  let t1551 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (a : Real) + (b : Real)"))
  let t1550 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("real_div"), @real.thm("REAL_MUL_AC")]))
  let t1549 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @realarith.thm("REAL_LT_IMP_LE"), @vectors.thm("VECTOR_ADD_LDISTRIB")]))
  let t1547 = @term_syntax.parse_term("(b : Real) / ((a : Real) + b)")
  let t1548 = @tactics.map_every(x1544 => @tactics.exists_tac(x1544), @list.List([@term_syntax.parse_term("(a : Real) / (a + (b : Real))"), t1547]))
  let t1543 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1542 = @simp.rewrite_tac(@list.List([@topology.thm("BETWEEN_IN_SEGMENT"), @convex.thm("CONVEX_HULL_2"), @convex.thm("SEGMENT_CONVEX_HULL")]))
  let t1541 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1540 = @simp.asm_simp_tac(@list.List([@geom.thm("VECTOR_ANGLE_RMUL"), @geom.thm("VECTOR_ANGLE_LMUL"), @real.thm("REAL_INV_EQ_0"), @real.thm("REAL_LE_INV_EQ"), @real.thm("REAL_LT_IMP_NZ"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t1539 = @simp.asm_rewrite_tac(@list.List([@geom.thm("angle"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t1535 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)")
  let t1536 = @term_syntax.parse_term("op_pct(inv((a : Real) + (b : Real)), (x : Cart[Real, N]))")
  let t1537 = @term_syntax.parse_term("(w : Cart[Real, N])")
  let t1538 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : Cart[Real, N])"), t1537, t1536, t1535]), @geom.thm("ANGLES_ADD_BETWEEN")))
  let t1534 = @list.List([@calc_rat.asm_real_arith_tac, @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_ADD_LID")])), @tactics.all_tac])
  let t1533 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Real) == real_of_num(0) && (b : Real) == real_of_num(0) || real_of_num(0) < a + b"), @tactics.strip_assume_tac)
  let t1532 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, x1529 => @tactics.mp_tac(x1529)))
  let t1527 = @term_syntax.parse_term("(b : Real)")
  let t1528 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Real)"), t1527]))
  let t1526 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1525 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_1_2_0")]))
  let t1524 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x1518 => @tactics.assume_tac(x1518), x1521 => @tactics.mp_tac(x1521))))
  let t1517 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1553 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(u : Cart[Real, N])")), t1517), t1524), t1525), t1526), t1528), t1532), t1533), t1534), @tactics.disch_tac), t1538), t1539), t1540), t1541), t1542), t1543), t1548), t1549), t1550), t1551), t1552)
  thm_store.set("ANGLES_ADD_AFF_GE", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, N], ∀ v : Cart[Real, N], ∀ w : Cart[Real, N], ∀ x : Cart[Real, N], !(v == u) && !(w == u) && !(x == u) && IN(x, aff_ge({u}, {v, w})) → angle((v, u, x)) + angle((x, u, w)) == angle((v, u, w))"), t1553))
}

///|
/// AFF_GE_2_1_0_DROPOUT_3
fn step_132() -> Unit raise {
  let t1573 = @tactics.conv_tac(@calc_rat.real_ring)
  let t1572 = @simp.simp_tac(@list.List([@vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3")]))
  let t1571 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t1570 = @simp.asm_rewrite_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3")]))
  let t1567 = @simp.gen_rewrite_rule(fn(x1566 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1566
  }, @list.List([@cart.thm("CART_EQ")]))
  let t1569 = @tactics.first_x_assum(fn(x1568 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1567(x1568))
  })
  let t1574 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("op_dollar((w : Cart[Real, 3]), 3) - (t : Real) * op_dollar((z : Cart[Real, 3]), 3)"))), t1569), t1570), t1571), t1572), t1573)
  let t1575 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([@vectors.thm("DROPOUT_ADD"), @vectors.thm("DROPOUT_MUL"), thm_store.get("DROPOUT_BASIS_3")]))), @vectors.vector_arith_tac), t1574])
  let t1562 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1561 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ t : _, (∃ s : _, (P : (_, _) -> Bool)(s, t)) == (Q : (_) -> Bool)(t)) → (∃ s : _, ∃ t : _, P(s, t)) == (∃ t : _, Q(t))")))
  let t1560 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1559 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_2_1_0"), @sets.set_rule(@term_syntax.parse_term("DISJOINT((s : (_) -> Bool), {(a : _)}) == !IN(a, s)")), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), thm_store.get("AFF_GE_1_1_0")]))
  let t1558 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t1557 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), @tactics.all_tac])
  let t1556 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 3]) == basis(3)"))
  let t1555 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), @tactics.all_tac])
  let t1554 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 3]) == vec(0)"))
  let t1576 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1554), t1555), t1556), t1557), t1558), @tactics.disch_tac), t1559), t1560), t1561), t1562), @tactics.eq_tac), t1575)
  thm_store.set("AFF_GE_2_1_0_DROPOUT_3", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 3], ∀ z : Cart[Real, 3], !(collinear : ((Cart[Real, 3]) -> Bool) -> Bool)({(vec : (Num) -> Cart[Real, 3])(0), (basis : (Num) -> Cart[Real, 3])(3), z}) → (IN : (Cart[Real, 3], (Cart[Real, 3]) -> Bool) -> Bool)(w, (aff_ge : ((Cart[Real, 3]) -> Bool, (Cart[Real, 3]) -> Bool, Cart[Real, 3]) -> Bool)({(vec : (Num) -> Cart[Real, 3])(0), (basis : (Num) -> Cart[Real, 3])(3)}, {z})) == (IN : (Cart[Real, 2], (Cart[Real, 2]) -> Bool) -> Bool)((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, w), (aff_ge : ((Cart[Real, 2]) -> Bool, (Cart[Real, 2]) -> Bool, Cart[Real, 2]) -> Bool)({(vec : (Num) -> Cart[Real, 2])(0)}, {(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, z)}))"), t1576))
}

///|
/// AFF_GE_2_1_0_SEMIALGEBRAIC
fn step_133() -> Unit raise {
  let t1577 = @simp.simp_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA_ALT")]))
  let t1578 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@cross.thm("CROSS_EQ_0")])), t1577)
  let lemma0 = @tactics.prove(@term_syntax.parse_term("!((y : Cart[Real, 3]) == vec(0)) → (∃ s : Real, (x : Cart[Real, 3]) == op_pct(s, y)) == (cross(y, x) == vec(0))"), t1578)
  let t1583 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_LMUL"), @real.thm("REAL_LE_MUL_EQ"), @vectors.thm("DOT_POS_LT")]))
  let t1582 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, N]) == op_pct((t : Real), (y : Cart[Real, N]))"))
  let t1581 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1580 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1579 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t1584 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1579), @tactics.ap_term_tac), t1580), t1581), t1582), t1583)
  let lemma1 = @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], !(y == vec(0)) → (∃ t : Real, real_of_num(0) <= t && x == op_pct(t, y)) == ((∃ t : Real, x == op_pct(t, y)) && real_of_num(0) <= dot(x, y))"), t1584)
  let t1595 = @simp.asm_simp_tac(@list.List([lemma0, lemma1, @cross.thm("CROSS_RMUL"), @cross.thm("CROSS_RSUB"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t1594 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@cross.thm("CROSS_EQ_0"))])))
  let t1593 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) == (b : Cart[Real, N]) + (c : Cart[Real, N])) == (a - c == b)"))]))
  let t1592 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t1591 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_2_1_0"), @sets.thm("IN_ELIM_THM"), @sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _), (b : _)}, {(c : _)}) == (!(a == c) && !(b == c))"))]))
  let t1588 = @term_syntax.parse_term("(y : Cart[Real, 3]) == (x : Cart[Real, 3])")
  let t1589 = @term_syntax.parse_term("(y : Cart[Real, 3]) == vec(0)")
  let t1590 = @tactics.map_every(fn(x1585 : @kernel.Term) -> @tactics.Tactic raise {
    let t = x1585
    let t1587 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), @tactics.all_tac])
    @tactics.thenl(@class.asm_cases_tac(t), t1587)
  }, @list.List([@term_syntax.parse_term("(x : Cart[Real, 3]) == vec(0)"), t1589, t1588]))
  let t1596 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1590), @tactics.strip_tac), t1591), t1592), t1593), t1594), t1595)
  thm_store.set("AFF_GE_2_1_0_SEMIALGEBRAIC", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], ∀ z : Cart[Real, 3], !collinear({vec(0), x, y}) && !collinear({vec(0), x, z}) → IN(z, aff_ge({vec(0), x}, {y})) == (cross(cross(x, y), cross(x, z)) == vec(0) && real_of_num(0) <= dot(cross(x, z), cross(x, y)))"), t1596))
}

///|
/// HALFLINE_REFL
fn step_134() -> Unit raise {
  let t1597 = @simp.asm_rewrite_tac(@list.List([@sets.thm("DIFF_EQ_EMPTY"), @equal.gsym(thm_store.get("CONVEX_HULL_AFF_GE")), @convex.thm("CONVEX_HULL_SING")]))
  let t1598 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("AFF_GE_DISJOINT_DIFF")])), t1597)
  thm_store.set("HALFLINE_REFL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], aff_ge({x}, {x}) == {x}"), t1598))
}

///|
/// HALFLINE_EXPLICIT
fn step_135() -> Unit raise {
  let t1605 = @meson.meson_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t1604 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING"), @sets.thm("EXTENSION")]))
  let t1602 = @meson.meson(@list.List([]), @term_syntax.parse_term("(∃ x : _, ∃ y : _, (P : (_) -> Bool)(y) && x == (f : (_) -> _)(y) && (Q : (_, _) -> Bool)(x, y)) == (∃ y : _, P(y) && Q(f(y), y))"))
  let t1603 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(real_of_num(1) - (x : Real), (v : Cart[Real, N])) + op_pct(x, v) == v")), t1602]))
  let t1601 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) + (y : Real) == real_of_num(1)) == (x == real_of_num(1) - y)"))]))
  let t1600 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("HALFLINE_REFL")])), aff_tac])
  let t1599 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, N]) == (y : Cart[Real, N])"))
  let t1606 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1599), t1600), t1601), t1603), t1604), t1605)
  thm_store.set("HALFLINE_EXPLICIT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], aff_ge({x}, {y}) == {(z : Cart[Real, N]) | ∃ t1 : Real, ∃ t2 : Real, real_of_num(0) <= t2 && t1 + t2 == real_of_num(1) && z == op_pct(t1, x) + op_pct(t2, y)}"), t1606))
}

///|
/// HALFLINE
fn step_136() -> Unit raise {
  let t1607 = @sets.set_tac(@list.List([]))
  let t1608 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("HALFLINE_EXPLICIT"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) + (y : Real) == real_of_num(1)) == (x == real_of_num(1) - y)"))])), t1607)
  thm_store.set("HALFLINE", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], aff_ge({x}, {y}) == {(z : Cart[Real, N]) | ∃ t : Real, real_of_num(0) <= t && z == op_pct(real_of_num(1) - t, x) + op_pct(t, y)}"), t1608))
}

///|
/// CLOSED_HALFLINE
fn step_137() -> Unit raise {
  let t1609 = @simp.simp_tac(@list.List([thm_store.get("CLOSED_AFF_GE"), @sets.thm("FINITE_SING")]))
  thm_store.set("CLOSED_HALFLINE", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ y : Cart[Real, _], closed(aff_ge({x}, {y}))"), t1609))
}

///|
/// SEGMENT_SUBSET_HALFLINE
fn step_138() -> Unit raise {
  let t1610 = @sets.set_tac(@list.List([]))
  let t1611 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@convex.thm("SEGMENT_CONVEX_HULL"), @convex.thm("CONVEX_HULL_2"), thm_store.get("HALFLINE_EXPLICIT")])), t1610)
  thm_store.set("SEGMENT_SUBSET_HALFLINE", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ y : Cart[Real, _], SUBSET(segment([(x, y)]), aff_ge({x}, {y}))"), t1611))
}

///|
/// ENDS_IN_HALFLINE
fn step_139() -> Unit raise {
  let t1612 = @meson.meson_tac(@list.List([thm_store.get("SEGMENT_SUBSET_HALFLINE"), @sets.thm("SUBSET"), @topology.thm("ENDS_IN_SEGMENT")]))
  thm_store.set("ENDS_IN_HALFLINE", @tactics.prove(@term_syntax.parse_term("(∀ x : Cart[Real, _], ∀ y : Cart[Real, _], IN(x, aff_ge({x}, {y}))) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], IN(y, aff_ge({x}, {y})))"), t1612))
}

///|
/// HALFLINE_SUBSET_AFFINE_HULL
fn step_140() -> Unit raise {
  let t1613 = @simp.rewrite_tac(@list.List([thm_store.get("AFF_GE_SUBSET_AFFINE_HULL"), @sets.set_rule(@term_syntax.parse_term("{(x : _), (y : _)} == UNION({x}, {y})"))]))
  thm_store.set("HALFLINE_SUBSET_AFFINE_HULL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ y : Cart[Real, _], SUBSET(aff_ge({x}, {y}), hull(affine, {x, y}))"), t1613))
}

///|
/// HALFLINE_INTER_COMPACT_SEGMENT
fn step_141() -> Unit raise {
  let t1674 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @real.thm("REAL_LT_IMP_NZ")]))
  let t1673 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_SUB_LE"), @realarith.thm("REAL_LT_IMP_LE"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → (x + y == real_of_num(0)) == (x == real_of_num(0) && y == real_of_num(0))"))]))
  let t1672 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t1671 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) == op_pct(real_of_num(1) - (u : Real), op_pct(real_of_num(1) - (s : Real), a) + op_pct(s, (b : Cart[Real, N]))) + op_pct(u, op_pct(real_of_num(1) - (t : Real), a) + op_pct(t, b))) == (op_pct((real_of_num(1) - u) * s + u * t, b - a) == vec(0))"))]))
  let t1670 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x1664 => @tactics.assume_tac(x1664), x1667 => @tactics.mp_tac(x1667))))
  let t1663 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Real)"))
  let t1662 = @simp.asm_rewrite_tac(@list.List([@topology.thm("IN_SEGMENT"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1661 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IN_INTER"), thm_store.get("ENDS_IN_HALFLINE")])), @tactics.all_tac])
  let t1660 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : Cart[Real, N]), segment([((u : Cart[Real, N]), (v : Cart[Real, N]))]))"), x1657 => @tactics.mp_tac(x1657))
  let t1656 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1655 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")]))
  let t1654 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @vectors.thm("VECTOR_MUL_LID"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_ADD_RID")]))
  let t1652 = @term_syntax.parse_term("(t : Real) == real_of_num(0)")
  let t1653 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("(s : Real) == real_of_num(0)"), t1652]))
  let t1650 = @tactics.x_choose_then(@term_syntax.parse_term("(t : Real)"))(x1647 => @tactics.mp_tac(x1647))
  let t1651 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(s : Real)"))(x1644 => @tactics.mp_tac(x1644)), t1650))
  let t1643 = @simp.gen_rewrite_tac(fn(x1642 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1636 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1637 = @equal.land_conv(x1636)
      fn(x1638 : @kernel.Term) -> @kernel.Thm raise {
        s1637(x1638)
      }
    })((fn(x1639 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1640 = @equal.top_depth_conv(x1639)
      fn(x1641 : @kernel.Term) -> @kernel.Thm raise {
        s1640(x1641)
      }
    })(x1642))
  }, @list.List([thm_store.get("HALFLINE"), @sets.thm("IN_ELIM_THM")]))
  let t1635 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IN_INTER"), @topology.thm("ENDS_IN_SEGMENT")])), @tactics.all_tac])
  let t1634 = @tactics.subgoal_then(@term_syntax.parse_term("IN((u : Cart[Real, N]), aff_ge({(a : Cart[Real, N])}, {(b : Cart[Real, N])})) && IN((v : Cart[Real, N]), aff_ge({a}, {b}))"), x1631 => @tactics.mp_tac(x1631))
  let t1630 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("SEGMENT_SYM")])), @tactics.all_tac])
  let t1629 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == (a : Cart[Real, N])"))
  let t1628 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1675 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(u : Cart[Real, N]) == (a : Cart[Real, N])")), t1628), t1629), t1630), t1634), t1635), t1643), t1651), t1653), t1654), t1655), t1656), t1660), t1661), t1662), t1663), t1670), t1671), t1672), t1673), t1674), @calc_rat.real_arith_tac)
  let t1625 = @simp.rewrite_tac(@list.List([thm_store.get("HALFLINE_SUBSET_AFFINE_HULL")]))
  let t1624 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (u : (_) -> Bool)) → SUBSET(INTER(s, (t : (_) -> Bool)), u)")))
  let t1623 = @simp.rewrite_tac(@list.List([@convex.thm("COLLINEAR_AFFINE_HULL_COLLINEAR"), @vectors.thm("COLLINEAR_2")]))
  let t1622 = @tactics.exists_tac(@term_syntax.parse_term("hull(affine, {(a : Cart[Real, N]), (b : Cart[Real, N])})"))
  let t1626 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("COLLINEAR_SUBSET")), t1622), t1623), t1624), t1625)
  let t1621 = @meson.asm_meson_tac(@list.List([thm_store.get("ENDS_IN_HALFLINE")]))
  let t1627 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY")), @sets.thm("IN_INTER")])), t1621), t1626])
  let t1620 = @simp.asm_simp_tac(@list.List([@convex.thm("CONVEX_INTER"), thm_store.get("CONVEX_AFF_GE")]))
  let t1619 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSED_INTER_COMPACT"), thm_store.get("CLOSED_AFF_GE"), @sets.thm("FINITE_SING")]))
  let t1676 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@convex.thm("COMPACT_CONVEX_COLLINEAR_SEGMENT")), t1619), t1620), @tactics.conj_tac), t1627), t1675])
  let t1618 = @tactics.subgoal_then(@term_syntax.parse_term("∃ u : Cart[Real, N], ∃ v : Cart[Real, N], INTER(aff_ge({(a : Cart[Real, N])}, {(b : Cart[Real, N])}), (s : (Cart[Real, N]) -> Bool)) == segment([(u, v)])"), @tactics.strip_assume_tac)
  let t1616 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1615 = @simp.asm_rewrite_tac(@list.List([@topology.thm("SEGMENT_REFL"), thm_store.get("HALFLINE_REFL")]))
  let t1617 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(a : Cart[Real, N])")), t1615), t1616), @tactics.all_tac])
  let t1614 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, N]) == (a : Cart[Real, N])"))
  let t1677 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1614), t1617), t1618), t1676)
  thm_store.set("HALFLINE_INTER_COMPACT_SEGMENT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ a : Cart[Real, N], ∀ b : Cart[Real, N], compact(s) && convex(s) && IN(a, s) → (∃ c : Cart[Real, N], INTER(aff_ge({a}, {b}), s) == segment([(a, c)]))"), t1677))
}

///|
/// conv0
fn step_142() -> Unit raise {
  thm_store.set("conv0", @pair.new_definition(@term_syntax.parse_term("(conv0 : ((Cart[Real, A]) -> Bool, Cart[Real, A]) -> Bool)((S : (Cart[Real, A]) -> Bool)) == affsign(sgn_gt, {}, S)")))
}

///|
/// CONV0_INJECTIVE_LINEAR_IMAGE
fn step_143() -> Unit raise {
  let t1685 = @simp.asm_rewrite_tac(@list.List([thm_store.get("conv0"), @sets.thm("IMAGE_CLAUSES")]))
  let t1682 = @drule.match_mp(thm_store.get("AFFSIGN_INJECTIVE_LINEAR_IMAGE"))
  let t1684 = @tactics.first_assum(fn(x1683 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1681 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.assume_tac(@equal.gsym(x1681))
    })(t1682(x1683))
  })
  let t1686 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t1684), t1685)
  thm_store.set("CONV0_INJECTIVE_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, linear(f) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], f(x) == f(y) → x == y) → conv0(IMAGE(f, s)) == IMAGE(f, conv0(s))"), t1686))
}

///|
/// Multivariate/flyspeck.ml:1794
fn step_144() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("CONV0_INJECTIVE_LINEAR_IMAGE")]))
}

///|
/// CONV0_TRANSLATION
fn step_145() -> Unit raise {
  let t1687 = @simp.rewrite_tac(@list.List([thm_store.get("conv0"), @equal.gsym(thm_store.get("AFFSIGN_TRANSLATION")), @sets.thm("IMAGE_CLAUSES")]))
  thm_store.set("CONV0_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, conv0(IMAGE((x : Cart[Real, _]) => vector_add(a, x), s)) == IMAGE((x : Cart[Real, _]) => vector_add(a, x), conv0(s))"), t1687))
}

///|
/// Multivariate/flyspeck.ml:1800
fn step_146() -> Unit {
  @vectors.add_translation_invariants(@list.List([thm_store.get("CONV0_TRANSLATION")]))
}

///|
/// CONV0_SUBSET_CONVEX_HULL
fn step_147() -> Unit raise {
  let t1691 = @meson.meson_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t1690 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1689 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1688 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1692 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("conv0"), thm_store.get("AFFSIGN"), thm_store.get("sgn_gt"), @convex.thm("CONVEX_HULL_FINITE"), @sets.thm("UNION_EMPTY")])), t1688), t1689), t1690), t1691)
  thm_store.set("CONV0_SUBSET_CONVEX_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, SUBSET(conv0(s), hull(convex, s))"), t1692))
}

///|
/// CONV0_AFF_GT
fn step_148() -> Unit raise {
  let t1693 = @simp.rewrite_tac(@list.List([thm_store.get("conv0"), thm_store.get("aff_gt_def")]))
  thm_store.set("CONV0_AFF_GT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, conv0(s) == aff_gt({}, s)"), t1693))
}

///|
/// CONVEX_HULL_CONV0_DECOMP
fn step_149() -> Unit raise {
  let t1697 = @sets.set_tac(@list.List([]))
  let t1696 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_EMPTY")]))
  let t1695 = @tactics.match_mp_tac(thm_store.get("AFF_GE_AFF_GT_DECOMP"))
  let t1694 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1698 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CONV0_AFF_GT"), thm_store.get("CONVEX_HULL_AFF_GE")])), t1694), t1695), t1696), t1697)
  thm_store.set("CONVEX_HULL_CONV0_DECOMP", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, FINITE(s) → hull(convex, s) == UNION(conv0(s), UNIONS({hull(convex, DELETE(s, a)) | a : Cart[Real, N] | IN(a, s)}))"), t1698))
}

///|
/// CONVEX_CONV0
fn step_150() -> Unit raise {
  let t1699 = @simp.rewrite_tac(@list.List([thm_store.get("CONV0_AFF_GT"), thm_store.get("CONVEX_AFF_GT")]))
  thm_store.set("CONVEX_CONV0", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, convex(conv0(s))"), t1699))
}

///|
/// BOUNDED_CONV0
fn step_151() -> Unit raise {
  let t1702 = @simp.asm_simp_tac(@list.List([@convex.thm("BOUNDED_CONVEX_HULL"), thm_store.get("CONV0_SUBSET_CONVEX_HULL")]))
  let t1701 = @tactics.exists_tac(@term_syntax.parse_term("hull(convex, (s : (Cart[Real, N]) -> Bool))"))
  let t1700 = @tactics.match_mp_tac(@topology.thm("BOUNDED_SUBSET"))
  let t1703 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1700), t1701), t1702)
  thm_store.set("BOUNDED_CONV0", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, bounded(s) → bounded(conv0(s))"), t1703))
}

///|
/// MEASURABLE_CONV0
fn step_152() -> Unit raise {
  let t1705 = @simp.asm_simp_tac(@list.List([thm_store.get("CONVEX_CONV0"), thm_store.get("BOUNDED_CONV0")]))
  let t1704 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_CONVEX"))
  let t1706 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1704), t1705)
  thm_store.set("MEASURABLE_CONV0", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, bounded(s) → measurable(conv0(s))"), t1706))
}

///|
/// NEGLIGIBLE_CONVEX_HULL_DIFF_CONV0
fn step_153() -> Unit raise {
  let t1716 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_DELETE"), @sets.thm("CARD_DELETE")]))
  let t1715 = @tactics.match_mp_tac(@measure.thm("NEGLIGIBLE_CONVEX_HULL"))
  let t1714 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1713 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t1712 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_IMAGE")]))
  let t1711 = @simp.once_rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE")]))
  let t1710 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_UNIONS"))
  let t1709 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_DIFF"))
  let t1708 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DIFF(UNION((s : (_) -> Bool), (t : (_) -> Bool)), s) == DIFF(t, s)"))]))
  let t1707 = @simp.asm_simp_tac(@list.List([thm_store.get("CONVEX_HULL_CONV0_DECOMP")]))
  let t1717 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1707), t1708), t1709), t1710), t1711), t1712), t1713), t1714), t1715), t1716), @int.asm_arith_tac)
  thm_store.set("NEGLIGIBLE_CONVEX_HULL_DIFF_CONV0", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (FINITE : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (CARD : ((Cart[Real, N]) -> Bool) -> Num)(s) <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) + 1 → (negligible : ((Cart[Real, N]) -> Bool) -> Bool)((DIFF : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((hull : (((Cart[Real, N]) -> Bool) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((convex : ((Cart[Real, N]) -> Bool) -> Bool), s), (conv0 : ((Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(s)))"), t1717))
}

///|
/// MEASURE_CONV0_CONVEX_HULL
fn step_154() -> Unit raise {
  let t1722 = @simp.asm_simp_tac(@list.List([thm_store.get("CONV0_SUBSET_CONVEX_HULL"), @integration.thm("NEGLIGIBLE_EMPTY"), @sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (t : (_) -> Bool)) → DIFF(s, t) == {}"))]))
  let t1721 = @simp.asm_simp_tac(@list.List([thm_store.get("NEGLIGIBLE_CONVEX_HULL_DIFF_CONV0")]))
  let t1720 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_UNION"))
  let t1719 = @simp.asm_simp_tac(@list.List([@measure.thm("MEASURABLE_CONVEX_HULL"), @topology.thm("FINITE_IMP_BOUNDED")]))
  let t1718 = @tactics.match_mp_tac(@measure.thm("MEASURE_NEGLIGIBLE_SYMDIFF"))
  let t1723 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1718), t1719), t1720), t1721), t1722)
  thm_store.set("MEASURE_CONV0_CONVEX_HULL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (FINITE : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (CARD : ((Cart[Real, N]) -> Bool) -> Num)(s) <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) + 1 → (measure : ((Cart[Real, N]) -> Bool) -> Real)((conv0 : ((Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(s)) == (measure : ((Cart[Real, N]) -> Bool) -> Real)((hull : (((Cart[Real, N]) -> Bool) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((convex : ((Cart[Real, N]) -> Bool) -> Bool), s))"), t1723))
}

///|
/// orthonormal
fn step_155() -> Unit raise {
  thm_store.set("orthonormal", @pair.new_definition(@term_syntax.parse_term("(orthonormal : (Cart[Real, 3], Cart[Real, 3], Cart[Real, 3]) -> Bool)((e1 : Cart[Real, 3]), (e2 : Cart[Real, 3]), (e3 : Cart[Real, 3])) == (dot(e1, e1) == real_of_num(1) && dot(e2, e2) == real_of_num(1) && dot(e3, e3) == real_of_num(1) && dot(e1, e2) == real_of_num(0) && dot(e1, e3) == real_of_num(0) && dot(e2, e3) == real_of_num(0) && real_of_num(0) < dot(cross(e1, e2), e3))")))
}

///|
/// ORTHONORMAL_LINEAR_IMAGE
fn step_156() -> Unit raise {
  let t1725 = @simp.simp_tac(@list.List([@determinants.thm("orthogonal_transformation"), @vectors.thm("VECTOR_MUL_LID")]))
  let t1724 = @simp.simp_tac(@list.List([thm_store.get("orthonormal"), @cross.thm("CROSS_ORTHOGONAL_TRANSFORMATION")]))
  let t1726 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @theorems.thm("CONJ_ASSOC"), @equal.gsym(@determinants.thm("ORTHOGONAL_TRANSFORMATION"))])), t1724), t1725)
  thm_store.set("ORTHONORMAL_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 3]) -> Cart[Real, 3], (linear : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Bool)(f) && (∀ x : Cart[Real, 3], (norm : (Cart[Real, 3]) -> Real)(f(x)) == (norm : (Cart[Real, 3]) -> Real)(x)) && (2 <= (dimindex : ((3) -> Bool) -> Num)((UNIV : (3) -> Bool)) → (det : (Cart[Cart[Real, 3], 3]) -> Real)((matrix : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Cart[Cart[Real, 3], 3])(f)) == real_of_num(1)) → (∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(f(e1), f(e2), f(e3)) == orthonormal(e1, e2, e3))"), t1726))
}

///|
/// Multivariate/flyspeck.ml:1879
fn step_157() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("ORTHONORMAL_LINEAR_IMAGE")]))
}

///|
/// ORTHONORMAL_PERMUTE
fn step_158() -> Unit raise {
  let t1732 = @simp.asm_rewrite_tac(@list.List([]))
  let t1731 = @simp.once_rewrite_tac(@list.List([@vectors.thm("DOT_SYM")]))
  let t1730 = @simp.asm_rewrite_tac(@list.List([]))
  let t1729 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@cross.thm("CROSS_TRIPLE"))]))
  let t1728 = @simp.asm_rewrite_tac(@list.List([]))
  let t1727 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1733 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("orthonormal")])), t1727), t1728), t1729), t1730), t1731), t1732)
  thm_store.set("ORTHONORMAL_PERMUTE", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) → orthonormal(e2, e3, e1)"), t1733))
}

///|
/// ORTHONORMAL_CROSS
fn step_159() -> Unit raise {
  let t1761 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_SQUARE")]))
  let t1760 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) * x && real_of_num(0) <= (y : Real) * y → -x * x + y * -y <= real_of_num(0)")))
  let t1759 = @tactics.disch_then(@tactics.conjuncts_then(x1756 => @tactics.subst1_tac(x1756)))
  let t1755 = @list.List([@tactics.conv_tac(@calc_rat.real_ring), @tactics.all_tac])
  let t1754 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("((u : Real) == real_of_num(1) && (v : Real) == real_of_num(1) && (w : Real) == real_of_num(0) → (a : Real) == (b : Real) && -(c : Real) == (d : Real) || a == -b && c == d) && (a == -b && c == d → (x : Real) <= real_of_num(0)) → u == real_of_num(1) && v == real_of_num(1) && w == real_of_num(0) && real_of_num(0) < x → a == b && -c == d")))
  let t1753 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_LZERO"), @realarith.thm("REAL_MUL_RID")]))
  let t1752 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @real.thm("REAL_SUB_RZERO"), @realax.thm("REAL_ADD_LID")]))
  let t1751 = @simp.asm_rewrite_tac(@list.List([]))
  let t1750 = @class.asm_cases_tac(@term_syntax.parse_term("op_dollar((e3 : Cart[Real, 3]), 1) == real_of_num(0)"))
  let t1749 = @simp.asm_rewrite_tac(@list.List([]))
  let t1748 = @class.asm_cases_tac(@term_syntax.parse_term("op_dollar((e2 : Cart[Real, 3]), 1) == real_of_num(0)"))
  let t1747 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1746 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_SUB_RZERO"), @calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_MUL_LID")]))
  let t1745 = @simp.simp_tac(@list.List([@cross.thm("cross"), @vectors.thm("DOT_3"), @vectors.thm("VECTOR_3"), @cart.thm("CART_EQ"), @vectors.thm("FORALL_3"), @cart.thm("DIMINDEX_3"), @vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @realarith.thm("REAL_POS")]))
  let t1744 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LID"), @realax.thm("REAL_MUL_LID"), @realarith.thm("REAL_MUL_RID")]))
  let t1743 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Real) == real_of_num(1)"))
  let t1742 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Real) == -real_of_num(1)"))
  let t1741 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("((k : Real) * k == real_of_num(1)) == (k == real_of_num(1) || k == -real_of_num(1))"))]))
  let t1740 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @realarith.thm("REAL_MUL_RID")]))
  let t1739 = @simp.rewrite_tac(@list.List([thm_store.get("orthonormal"), @vectors.thm("DOT_LMUL"), @vectors.thm("DOT_RMUL")]))
  let t1738 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Real)"))
  let t1736 = @term_syntax.parse_term("(e1 : Cart[Real, 3])")
  let t1762 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) → cross(e3, e1) == e2"), fn(x1734 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1734
    @meson.meson_tac(@list.List([th, thm_store.get("ORTHONORMAL_PERMUTE")]))
  }), (x1737 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t1736, x1737)), t1738), t1739), t1740), t1741), t1742), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1743), t1744), t1745), t1746), t1747), t1748), t1749), t1750), t1751), t1752), t1753), t1754), @tactics.conj_tac), t1755), t1759), t1760), t1761)
  thm_store.set("ORTHONORMAL_CROSS", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) → cross(e2, e3) == e1 && cross(e3, e1) == e2 && cross(e1, e2) == e3"), t1762))
}

///|
/// ORTHONORMAL_IMP_NONZERO
fn step_160() -> Unit raise {
  let t1765 = @simp.asm_rewrite_tac(@list.List([thm_store.get("orthonormal"), @vectors.thm("DOT_LZERO")]))
  let t1764 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t1763 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1766 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1763), t1764), @tactics.strip_tac), t1765), @calc_rat.real_arith_tac)
  thm_store.set("ORTHONORMAL_IMP_NONZERO", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) → !(e1 == vec(0)) && !(e2 == vec(0)) && !(e3 == vec(0))"), t1766))
}

///|
/// ORTHONORMAL_IMP_DISTINCT
fn step_161() -> Unit raise {
  let t1769 = @simp.asm_rewrite_tac(@list.List([thm_store.get("orthonormal"), @vectors.thm("DOT_LZERO")]))
  let t1768 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t1767 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1770 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1767), t1768), @tactics.strip_tac), t1769), @calc_rat.real_arith_tac)
  thm_store.set("ORTHONORMAL_IMP_DISTINCT", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) → !(e1 == e2) && !(e1 == e3) && !(e2 == e3)"), t1770))
}

///|
/// ORTHONORMAL_IMP_INDEPENDENT
fn step_162() -> Unit raise {
  let t1777 = @meson.asm_meson_tac(@list.List([@vectors.thm("DOT_SYM")]))
  let t1776 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("orthogonal")]))
  let t1775 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1774 = @simp.rewrite_tac(@list.List([@sets.thm("pairwise"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1773 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("orthonormal")])))
  let t1772 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([thm_store.get("ORTHONORMAL_IMP_NONZERO")]))])
  let t1771 = @tactics.match_mp_tac(@vectors.thm("PAIRWISE_ORTHOGONAL_INDEPENDENT"))
  let t1778 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1771), @tactics.conj_tac), t1772), t1773), t1774), t1775), t1776), t1777)
  thm_store.set("ORTHONORMAL_IMP_INDEPENDENT", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) → independent({e1, e2, e3})"), t1778))
}

///|
/// ORTHONORMAL_IMP_SPANNING
fn step_163() -> Unit raise {
  let t1791 = @sets.set_tac(@list.List([]))
  let t1790 = @simp.asm_rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH")]))
  let t1787 = @drule.match_mp(thm_store.get("ORTHONORMAL_IMP_DISTINCT"))
  let t1789 = @tactics.first_assum(fn(x1788 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t1787(x1788))
  })
  let t1783 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("IN_INSERT")]))
  let t1782 = @simp.rewrite_tac(@list.List([@vectors.thm("DIM_UNIV"), @cart.thm("DIMINDEX_3"), @sets.thm("HAS_SIZE"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t1781 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHONORMAL_IMP_INDEPENDENT"), @sets.thm("SUBSET_UNIV")]))
  let t1779 = @term_syntax.parse_term("{(e1 : Cart[Real, 3]), (e2 : Cart[Real, 3]), (e3 : Cart[Real, 3])}")
  let t1780 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(UNIV : (Cart[Real, 3]) -> Bool)"), t1779]), @vectors.thm("CARD_EQ_DIM")))
  let t1792 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1780), t1781), t1782), t1783), t1789), t1790), t1791)
  thm_store.set("ORTHONORMAL_IMP_SPANNING", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) → span({e1, e2, e3}) == UNIV"), t1792))
}

///|
/// ORTHONORMAL_IMP_INDEPENDENT_EXPLICIT_0
fn step_164() -> Unit raise {
  let t1794 = @meson.asm_meson_tac(@list.List([thm_store.get("ORTHONORMAL_IMP_INDEPENDENT"), thm_store.get("ORTHONORMAL_IMP_DISTINCT")]))
  let t1793 = @tactics.match_mp_tac(@vectors.thm("INDEPENDENT_3"))
  let t1795 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1793), t1794)
  thm_store.set("ORTHONORMAL_IMP_INDEPENDENT_EXPLICIT_0", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], ∀ t1 : Real, ∀ t2 : Real, ∀ t3 : Real, orthonormal(e1, e2, e3) → (op_pct(t1, e1) + (op_pct(t2, e2) + op_pct(t3, e3)) == vec(0)) == (t1 == real_of_num(0) && t2 == real_of_num(0) && t3 == real_of_num(0))"), t1795))
}

///|
/// ORTHONORMAL_IMP_INDEPENDENT_EXPLICIT
fn step_165() -> Unit raise {
  let t1796 = @simp.simp_tac(@list.List([thm_store.get("ORTHONORMAL_IMP_INDEPENDENT_EXPLICIT_0"), @realarith.thm("REAL_SUB_0"), @vectors.vector_arith(@term_syntax.parse_term("(op_pct((a : Real), (x : Cart[Real, 3])) + (op_pct((b : Real), (y : Cart[Real, 3])) + op_pct((c : Real), (z : Cart[Real, 3]))) == op_pct((a' : Real), x) + (op_pct((b' : Real), y) + op_pct((c' : Real), z))) == (op_pct(a - a', x) + (op_pct(b - b', y) + op_pct(c - c', z)) == vec(0))"))]))
  thm_store.set("ORTHONORMAL_IMP_INDEPENDENT_EXPLICIT", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], ∀ s1 : Real, ∀ s2 : Real, ∀ s3 : Real, ∀ t1 : Real, ∀ t2 : Real, ∀ t3 : Real, orthonormal(e1, e2, e3) → (op_pct(s1, e1) + (op_pct(s2, e2) + op_pct(s3, e3)) == op_pct(t1, e1) + (op_pct(t2, e2) + op_pct(t3, e3))) == (s1 == t1 && s2 == t2 && s3 == t3)"), t1796))
}

///|
/// arcV
fn step_166() -> Unit raise {
  thm_store.set("arcV", @pair.new_definition(@term_syntax.parse_term("(arcV : (Cart[Real, _], Cart[Real, _], Cart[Real, _]) -> Real)((u : Cart[Real, _]), (v : Cart[Real, _]), (w : Cart[Real, _])) == acs(real_div(dot(vector_sub(v, u), vector_sub(w, u)), real_mul(vector_norm(vector_sub(v, u)), vector_norm(vector_sub(w, u)))))")))
}

///|
/// ARCV_ANGLE
fn step_167() -> Unit raise {
  let t1804 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO"), @transcendentals.thm("ACS_0")]))
  let t1803 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("NORM_0"), @vectors.thm("DOT_RZERO")]))
  let t1802 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, N]) == (u : Cart[Real, N])"))
  let t1801 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO"), @transcendentals.thm("ACS_0")]))
  let t1800 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("NORM_0"), @vectors.thm("DOT_LZERO")]))
  let t1799 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == (u : Cart[Real, N])"))
  let t1798 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_EQ")]))
  let t1797 = @simp.rewrite_tac(@list.List([thm_store.get("arcV"), @geom.thm("angle"), @geom.thm("vector_angle")]))
  let t1805 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1797), t1798), t1799), t1800), t1801), t1802), t1803), t1804)
  thm_store.set("ARCV_ANGLE", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, N], ∀ v : Cart[Real, N], ∀ w : Cart[Real, N], arcV(u, v, w) == angle((v, u, w))"), t1805))
}

///|
/// ARCV_LINEAR_IMAGE_EQ
fn step_168() -> Unit raise {
  let t1806 = @simp.rewrite_tac(@list.List([thm_store.get("ARCV_ANGLE"), @geom.thm("ANGLE_LINEAR_IMAGE_EQ")]))
  thm_store.set("ARCV_LINEAR_IMAGE_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ a : Cart[Real, _], ∀ b : Cart[Real, _], ∀ c : Cart[Real, _], linear(f) && (∀ x : Cart[Real, _], norm(f(x)) == norm(x)) → arcV(f(a), f(b), f(c)) == arcV(a, b, c)"), t1806))
}

///|
/// Multivariate/flyspeck.ml:1995
fn step_169() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("ARCV_LINEAR_IMAGE_EQ")]))
}

///|
/// ARCV_TRANSLATION_EQ
fn step_170() -> Unit raise {
  let t1807 = @simp.rewrite_tac(@list.List([thm_store.get("ARCV_ANGLE"), @geom.thm("ANGLE_TRANSLATION_EQ")]))
  thm_store.set("ARCV_TRANSLATION_EQ", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, _], ∀ b : Cart[Real, _], ∀ c : Cart[Real, _], ∀ d : Cart[Real, _], arcV(vector_add(a, b), vector_add(a, c), vector_add(a, d)) == arcV(b, c, d)"), t1807))
}

///|
/// Multivariate/flyspeck.ml:2001
fn step_171() -> Unit {
  @vectors.add_translation_invariants(@list.List([thm_store.get("ARCV_TRANSLATION_EQ")]))
}

///|
/// AZIM_EXISTS
fn step_172() -> Unit raise {
  let t1808 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_PI2"), @transcendentals.thm("COS_PI2")]))
  let t1809 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("FORALL_2"), @transcendentals.thm("rotate2d"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_2")])), t1808), @calc_rat.real_arith_tac)
  let lemma = @tactics.prove(@term_syntax.parse_term("op_pct(cos((p : Real)), (e : Cart[Real, 2])) + op_pct(sin(p), rotate2d(pi / real_of_num(2), e)) == rotate2d(p, e)"), t1809)
  let t1964 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_CMUL"), @transcendentals.thm("LINEAR_ROTATE2D"), @vectors.thm("VECTOR_MUL_LID")]))
  let t1962 = @bool.spec_all(@transcendentals.thm("LINEAR_ROTATE2D"))
  let t1963 = @simp.simp_tac(@list.List([@equal.gsym(@drule.match_mp(@vectors.thm("LINEAR_CMUL"))(t1962))]))
  let t1961 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct((a : Real), op_pct((b : Real), (x : Cart[Real, 2]))) == op_pct(b, op_pct(a, x))"))]))
  let t1960 = @tactics.first_x_assum(fn(x1955 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x1955
    @simp.gen_rewrite_tac(fn(x1957 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1958 = @equal.land_conv(x1957)
      fn(x1959 : @kernel.Term) -> @kernel.Thm raise {
        s1958(x1959)
      }
    }, @list.List([@equal.sym(th_2)]))
  })
  let t1954 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_EQ_0")]))
  let t1953 = @tactics.exists_tac(@term_syntax.parse_term("norm((v1 : Cart[Real, 2]))"))
  let t1952 = @tactics.match_mp_tac(@vectors.thm("VECTOR_MUL_LCANCEL_IMP"))
  let t1951 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LID")]))
  let t1950 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ROTATE2D_ADD")]))
  let t1949 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_ADD_SYM")]))
  let t1948 = @simp.rewrite_tac(@list.List([lemma]))
  let t1946 = @equal.gsym(@vectors.thm("VECTOR_ADD_LDISTRIB"))
  let t1947 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC")), t1946]))
  let t1944 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_EQ_1"), @vectors.thm("orthogonal")]))
  let t1945 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.thm("ROTATION_ROTATE2D_EXISTS_ORTHOGONAL_ORIENTED")), t1944), @tactics.all_tac])
  let t1943 = @tactics.subgoal_then(@term_syntax.parse_term("(e2 : Cart[Real, 2]) == rotate2d(pi / real_of_num(2), (e1 : Cart[Real, 2]))"), x1940 => @tactics.subst1_tac(x1940))
  let t1939 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_EQ_1")])), @tactics.all_tac])
  let t1938 = @tactics.subgoal_then(@term_syntax.parse_term("norm((e1 : Cart[Real, 2])) == real_of_num(1) && norm((e2 : Cart[Real, 2])) == real_of_num(1)"), @tactics.strip_assume_tac)
  let t1937 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT")]))
  let t1935 = @term_syntax.parse_term("norm((v2 : Cart[Real, 2]))")
  let t1936 = @tactics.map_every(x1932 => @tactics.exists_tac(x1932), @list.List([@term_syntax.parse_term("norm((v1 : Cart[Real, 2]))"), t1935]))
  let t1931 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Real)"))
  let t1930 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1928 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t1929 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(e1 : Cart[Real, 2])"), t1928]), @transcendentals.thm("ROTATION_ROTATE2D_EXISTS_GEN")))
  let t1927 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1926 = @simp.asm_rewrite_tac(@list.List([]))
  let t1925 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1924 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1923 = @term_syntax.parse_term("(v2 : Cart[Real, 2])")
  let t1965 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v1 : Cart[Real, 2])"), t1923]), @transcendentals.thm("ROTATION_ROTATE2D_EXISTS_GEN"))), t1924), t1925), @tactics.strip_tac), t1926), t1927), t1929), t1930), t1931), @tactics.strip_tac), t1936), t1937), t1938), t1939), t1943), t1945), t1947), t1948), t1949), t1950), t1951), t1952), t1953), t1954), t1960), t1961), @tactics.ap_term_tac), t1963), @tactics.ap_term_tac), t1964)
  let t1922 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_CMUL"), @transcendentals.thm("LINEAR_ROTATE2D"), @vectors.thm("VECTOR_MUL_LID")]))
  let t1920 = @bool.spec_all(@transcendentals.thm("LINEAR_ROTATE2D"))
  let t1921 = @simp.simp_tac(@list.List([@equal.gsym(@drule.match_mp(@vectors.thm("LINEAR_CMUL"))(t1920))]))
  let t1919 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct((a : Real), op_pct((b : Real), (x : Cart[Real, 2]))) == op_pct(b, op_pct(a, x))"))]))
  let t1918 = @tactics.first_x_assum(fn(x1913 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x1913
    @simp.gen_rewrite_tac(fn(x1915 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1916 = @equal.land_conv(x1915)
      fn(x1917 : @kernel.Term) -> @kernel.Thm raise {
        s1916(x1917)
      }
    }, @list.List([@equal.sym(th_1)]))
  })
  let t1912 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_EQ_0"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t1911 = @tactics.exists_tac(@term_syntax.parse_term("(norm : (Cart[Real, 2]) -> Real)((basis : (Num) -> Cart[Real, 2])(1))"))
  let t1910 = @tactics.match_mp_tac(@vectors.thm("VECTOR_MUL_LCANCEL_IMP"))
  let t1909 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LID")]))
  let t1908 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ROTATE2D_ADD")]))
  let t1907 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_ADD_SYM")]))
  let t1906 = @simp.rewrite_tac(@list.List([lemma]))
  let t1904 = @equal.gsym(@vectors.thm("VECTOR_ADD_LDISTRIB"))
  let t1905 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC")), t1904]))
  let t1902 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_EQ_1"), @vectors.thm("orthogonal")]))
  let t1903 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.thm("ROTATION_ROTATE2D_EXISTS_ORTHOGONAL_ORIENTED")), t1902), @tactics.all_tac])
  let t1901 = @tactics.subgoal_then(@term_syntax.parse_term("(e2 : Cart[Real, 2]) == rotate2d(pi / real_of_num(2), (e1 : Cart[Real, 2]))"), x1898 => @tactics.subst1_tac(x1898))
  let t1897 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_EQ_1")])), @tactics.all_tac])
  let t1896 = @tactics.subgoal_then(@term_syntax.parse_term("norm((e1 : Cart[Real, 2])) == real_of_num(1) && norm((e2 : Cart[Real, 2])) == real_of_num(1)"), @tactics.strip_assume_tac)
  let t1895 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_ADD_RID")]))
  let t1894 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT")]))
  let t1892 = @term_syntax.parse_term("norm((v2 : Cart[Real, 2]))")
  let t1893 = @tactics.map_every(x1889 => @tactics.exists_tac(x1889), @list.List([@term_syntax.parse_term("real_of_num(0)"), t1892]))
  let t1888 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Real)"))
  let t1887 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1885 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 2])(1)")
  let t1886 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(e1 : Cart[Real, 2])"), t1885]), @transcendentals.thm("ROTATION_ROTATE2D_EXISTS_GEN")))
  let t1884 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1883 = @simp.asm_rewrite_tac(@list.List([]))
  let t1882 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1881 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1880 = @term_syntax.parse_term("(v2 : Cart[Real, 2])")
  let t1966 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(basis : (Num) -> Cart[Real, 2])(1)"), t1880]), @transcendentals.thm("ROTATION_ROTATE2D_EXISTS_GEN"))), t1881), t1882), @tactics.strip_tac), t1883), t1884), t1886), t1887), t1888), @tactics.strip_tac), t1893), t1894), t1895), t1896), t1897), t1901), t1903), t1905), t1906), t1907), t1908), t1909), t1910), t1911), t1912), t1918), t1919), @tactics.ap_term_tac), t1921), @tactics.ap_term_tac), t1922), t1965])
  let t1879 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT")]))
  let t1878 = @class.asm_cases_tac(@term_syntax.parse_term("(v1 : Cart[Real, 2]) == vec(0)"))
  let t1877 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t1876 = @simp.simp_tac(@list.List([@cross.thm("cross"), @vectors.thm("VECTOR_3"), thm_store.get("pad2d3d"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t1875 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1874 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t1873 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool) && (e : Bool) && (f : Bool)) == (d && e && a && b && c && f)"))]))
  let t1872 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t1871 = @simp.rewrite_tac(@list.List([thm_store.get("orthonormal")]))
  let t1870 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t1867 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t1868 = @tactics.map_every(fn(x1865 : @kernel.Term) -> @tactics.Tactic {
    let t = x1865
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(v2 : Cart[Real, 3])"), t1867]))
  let t1863 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t1862 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t1864 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(x1859 => @simp.expand_tac(x1859), @list.List(["v1", "v2"])), t1862), t1863), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1858 = @tactics.subgoal_then(@term_syntax.parse_term("op_dollar((v1 : Cart[Real, 3]), 3) == real_of_num(0) && op_dollar((v2 : Cart[Real, 3]), 3) == real_of_num(0)"), x1855 => @tactics.mp_tac(x1855))
  let t1854 = @simp.asm_rewrite_tac(@list.List([]))
  let t1852 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_EQ_RDIV_EQ")), @theorems.thm("EXISTS_REFL")]))
  let t1851 = @tactics.conv_tac(@equal.binop_conv(@equal.binop_conv(@equal.once_depth_conv(@equal.sym_conv))))
  let t1850 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t1849 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VEC_COMPONENT"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("FORALL_3"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_SUB_COMPONENT"), @calc_int.thm("REAL_MUL_RZERO"), @realarith.thm("REAL_MUL_RID"), @real.thm("REAL_SUB_RZERO")]))
  let t1848 = @tactics.map_every(x1845 => @simp.expand_tac(x1845), @list.List(["v1", "v2"]))
  let t1853 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA"), @vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")])), t1848), t1849), t1850), t1851), t1852), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1844 = @tactics.subgoal_then(@term_syntax.parse_term("collinear({vec(0), op_pct((w : Real), basis(3)), (w1 : Cart[Real, 3])}) == (w1 - op_pct(op_dollar(w1, 3), basis(3)) == vec(0)) && collinear({vec(0), op_pct(w, basis(3)), (w2 : Cart[Real, 3])}) == (w2 - op_pct(op_dollar(w2, 3), basis(3)) == vec(0))"), fn(x1842 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1842
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1841 = @simp.abbrev_tac(@term_syntax.parse_term("(v2 : Cart[Real, 3]) == (w2 : Cart[Real, 3]) - op_pct(op_dollar(w2, 3), basis(3))"))
  let t1840 = @simp.abbrev_tac(@term_syntax.parse_term("(v1 : Cart[Real, 3]) == (w1 : Cart[Real, 3]) - op_pct(op_dollar(w1, 3), basis(3))"))
  let t1839 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1838 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, 3]) == (a : Cart[Real, 3]) + ((b : Cart[Real, 3]) + (c : Cart[Real, 3]))) == (x - c == a + b)"))]))
  let t1837 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ e3 : _, (p : (_) -> Bool)(e3) && e3 == (a : _) → (q : (_) -> Bool)(e3)) == (p(a) → q(a))"))]))
  let t1836 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t1835 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct((a : Real), (x : Cart[Real, 3])) == op_pct(a, (y : Cart[Real, 3]))) == (op_pct(a, x - y) == vec(0))"))]))
  let t1833 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (w : Real) → abs(w) == w"))
  let t1834 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (w : Real) → w * (x : Real) / (w * w) * w == x")), t1833]))
  let t1832 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realarith.thm("REAL_MUL_RID")]))
  let t1831 = @simp.simp_tac(@list.List([@vectors.thm("DOT_LMUL"), @vectors.thm("NORM_MUL"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("DOT_RMUL"), @vectors.thm("DOT_BASIS"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("NORM_BASIS"), @vectors.thm("BASIS_COMPONENT")]))
  let t1829 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t1828 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1830 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("NORM_0")])), t1828), t1829), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1827 = @simp.gen_rewrite_tac(fn(x1824 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1825 = @equal.land_conv(x1824)
    fn(x1826 : @kernel.Term) -> @kernel.Thm raise {
      s1825(x1826)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (w : Real)) == (w == real_of_num(0) || real_of_num(0) < w)"))]))
  let t1823 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t1821 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t1820 = @tactics.exists_tac(@term_syntax.parse_term("dot((w : Cart[Real, 3]), (w2 : Cart[Real, 3])) / dot(w, w)"))
  let t1819 = @simp.gen_rewrite_tac(fn(x1818 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1818
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t1817 = @tactics.exists_tac(@term_syntax.parse_term("dot((w : Cart[Real, 3]), (w1 : Cart[Real, 3])) / dot(w, w)"))
  let t1816 = @simp.gen_rewrite_tac(fn(x1815 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1815
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t1814 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t1813 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1812 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t1810 = @term_syntax.parse_term("(v : Cart[Real, 3])")
  let t1967 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1811 : @tactics.Goal) => @determinants.gen_geom_origin_tac(t1810, @list.List(["e1", "e2", "e3"]), x1811), t1812), t1813), t1814), t1816), t1817), t1819), t1820), (x1822 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t1821, x1822)), t1823), t1827), @tactics.strip_tac), t1830), t1831), t1832), t1834), t1835), t1836), t1837), t1838), t1839), t1840), t1841), t1844), t1853), t1854), t1858), t1864), t1868), t1870), t1871), t1872), t1873), t1874), pad2d3d_tac), t1875), t1876), t1877), t1878), t1879), t1966)
  thm_store.set("AZIM_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], ∃ theta : Real, real_of_num(0) <= theta && theta < real_of_num(2) * pi && (∃ h1 : Real, ∃ h2 : Real, ∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) && op_pct(distance((w, v)), e3) == w - v && !(w == v) → (∃ psi : Real, ∃ r1 : Real, ∃ r2 : Real, w1 - v == op_pct(r1 * cos(psi), e1) + (op_pct(r1 * sin(psi), e2) + op_pct(h1, w - v)) && w2 - v == op_pct(r2 * cos(psi + theta), e1) + (op_pct(r2 * sin(psi + theta), e2) + op_pct(h2, w - v)) && (!collinear({v, w, w1}) → real_of_num(0) < r1) && (!collinear({v, w, w2}) → real_of_num(0) < r2)))"), t1967))
}

///|
/// azim_spec
fn step_173() -> Unit raise {
  let t1968 = @simp.rewrite_rule(@list.List([@class.thm("RIGHT_EXISTS_IMP_THM")]))(thm_store.get("AZIM_EXISTS"))
  thm_store.set("azim_spec", @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(t1968))
}

///|
/// azim_def
fn step_174() -> Unit raise {
  thm_store.set("azim_def", @pair.new_definition(@term_syntax.parse_term("(azim : (Cart[Real, 3], Cart[Real, 3], Cart[Real, 3], Cart[Real, 3]) -> Real)((v : Cart[Real, 3]), (w : Cart[Real, 3]), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) == (if collinear({v, w, w1}) || collinear({v, w, w2}) { real_of_num(0) } else { select((theta : Real) => real_of_num(0) <= theta && theta < real_of_num(2) * pi && (∃ h1 : Real, ∃ h2 : Real, ∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) && op_pct(distance((w, v)), e3) == w - v && !(w == v) → (∃ psi : Real, ∃ r1 : Real, ∃ r2 : Real, w1 - v == op_pct(r1 * cos(psi), e1) + (op_pct(r1 * sin(psi), e2) + op_pct(h1, w - v)) && w2 - v == op_pct(r2 * cos(psi + theta), e1) + (op_pct(r2 * sin(psi + theta), e2) + op_pct(h2, w - v)) && real_of_num(0) < r1 && real_of_num(0) < r2))) })")))
}

///|
/// azim
fn step_175() -> Unit raise {
  let t2094 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("DOT_LZERO")]))
  let t2093 = @tactics.disch_then(x2090 => @tactics.subst1_tac(x2090))
  let t2089 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DIST_EQ_0"), @real.thm("REAL_POW_EQ_0"), @calc_num.thm("ARITH")]))
  let t2088 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("(pow((d : Real) * ((h : Real) * d), 2) == d * d * ((r : Real) * real_of_num(1) + h * (d * (h * d)))) == (d == real_of_num(0) || r == real_of_num(0))"))]))
  let t2087 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_CIRCLE")]))
  let t2086 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(r : Real) * (c : Real) + (r * (s : Real) + (f : Real)) == r * (s + c) + f"))]))
  let t2085 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(r : Real) * (c : Real) * (r * c) == pow(r, 2) * pow(c, 2)"))]))
  let t2084 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID"), @realarith.thm("REAL_MUL_RID")]))
  let t2083 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t2082 = @simp.once_rewrite_tac(@list.List([@vectors.thm("DOT_SYM")]))
  let t2081 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_LADD"), @vectors.thm("DOT_RADD"), @vectors.thm("DOT_LMUL"), @vectors.thm("DOT_RMUL"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t2080 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("orthonormal")])))
  let t2079 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_CAUCHY_SCHWARZ_EQUAL"))]))
  let t2078 = @tactics.undisch_then(@term_syntax.parse_term("op_pct(distance(((w : Cart[Real, 3]), (v : Cart[Real, 3]))), (e3 : Cart[Real, 3])) == w - v"), fn(x2077 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x2077))
  })
  let t2073 = @simp.asm_rewrite_tac(@list.List([]))
  let t2072 = @simp.once_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_3")]))
  let t2069 = @simp.gen_rewrite_rule(fn(x2066 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2067 = @equal.rand_conv(x2066)
    fn(x2068 : @kernel.Term) -> @kernel.Thm raise {
      s2067(x2068)
    }
  }, @list.List([@sets.set_rule(@term_syntax.parse_term("{(v : _), (w : _), (x : _)} == {w, v, x}"))]))
  let t2071 = @tactics.first_assum(fn(x2070 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2069(x2070))
  })
  let t2062 = @simp.asm_rewrite_tac(@list.List([]))
  let t2058 = @term_syntax.parse_term("real_of_num(0)")
  let t2059 = @tactics.map_every(x2055 => @tactics.exists_tac(x2055), @list.List([@term_syntax.parse_term("(r1 : Real)"), t2058]))
  let t2053 = @term_syntax.parse_term("(r2 : Real)")
  let t2054 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r1 : Real)"), t2053]))
  let t2052 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @calc_int.thm("REAL_ADD_RID")]))
  let t2051 = @tactics.x_gen_tac(@term_syntax.parse_term("(psi : Real)"))
  let t2050 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2049 = @simp.asm_rewrite_tac(@list.List([]))
  let t2043 = @term_syntax.parse_term("(e3 : Cart[Real, 3])")
  let t2044 = @term_syntax.parse_term("(e2 : Cart[Real, 3])")
  let t2045 = @list.List([@term_syntax.parse_term("(e1 : Cart[Real, 3])"), t2044, t2043])
  let t2048 = @tactics.first_x_assum(fn(x2047 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2046 : @kernel.Thm) => @bool.specl(t2045, x2046))(x2047))
  })
  let t2037 = @term_syntax.parse_term("(e3 : Cart[Real, 3])")
  let t2038 = @term_syntax.parse_term("(e2 : Cart[Real, 3])")
  let t2039 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(e1 : Cart[Real, 3])"), t2038, t2037]))
  let t2035 = @term_syntax.parse_term("(h2 : Real)")
  let t2036 = @tactics.map_every(x2032 => @tactics.exists_tac(x2032), @list.List([@term_syntax.parse_term("(h1 : Real)"), t2035]))
  let t2030 = @term_syntax.parse_term("(h2 : Real)")
  let t2031 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(h1 : Real)"), t2030]))
  let t2029 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t2028 = @tactics.disch_then(@tactics.choose_then(fn(x2027 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2026 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(@bool.conjunct2(x2026))
    })(@bool.conjunct2(x2027))
  }))
  let t2020 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t2021 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t2022 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t2060 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : Cart[Real, 3])"), t2022, t2021, t2020]), thm_store.get("AZIM_EXISTS"))), t2028), t2029), t2031), @tactics.disch_tac), t2036), t2039), @tactics.strip_tac), t2048), t2049), t2050), t2051), t2052), t2054), @tactics.strip_tac), t2059)
  let t2018 = @term_syntax.parse_term("(r2 : Real)")
  let t2019 = @tactics.map_every(x2015 => @tactics.exists_tac(x2015), @list.List([@term_syntax.parse_term("real_of_num(0)"), t2018]))
  let t2013 = @term_syntax.parse_term("(r1 : Real)")
  let t2014 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r2 : Real)"), t2013]))
  let t2012 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @calc_int.thm("REAL_ADD_RID")]))
  let t2011 = @tactics.x_gen_tac(@term_syntax.parse_term("(psi : Real)"))
  let t2010 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2009 = @simp.asm_rewrite_tac(@list.List([]))
  let t2003 = @term_syntax.parse_term("(e3 : Cart[Real, 3])")
  let t2004 = @term_syntax.parse_term("(e2 : Cart[Real, 3])")
  let t2005 = @list.List([@term_syntax.parse_term("(e1 : Cart[Real, 3])"), t2004, t2003])
  let t2008 = @tactics.first_x_assum(fn(x2007 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2006 : @kernel.Thm) => @bool.specl(t2005, x2006))(x2007))
  })
  let t1997 = @term_syntax.parse_term("(e3 : Cart[Real, 3])")
  let t1998 = @term_syntax.parse_term("(e2 : Cart[Real, 3])")
  let t1999 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(e1 : Cart[Real, 3])"), t1998, t1997]))
  let t1995 = @term_syntax.parse_term("(h2 : Real)")
  let t1996 = @tactics.map_every(x1992 => @tactics.exists_tac(x1992), @list.List([@term_syntax.parse_term("(h1 : Real)"), t1995]))
  let t1990 = @term_syntax.parse_term("(h1 : Real)")
  let t1991 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(h2 : Real)"), t1990]))
  let t1989 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1988 = @tactics.disch_then(@tactics.choose_then(fn(x1987 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1986 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(@bool.conjunct2(x1986))
    })(@bool.conjunct2(x1987))
  }))
  let t1980 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t1981 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t1982 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t2061 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : Cart[Real, 3])"), t1982, t1981, t1980]), thm_store.get("AZIM_EXISTS"))), t1988), t1989), t1991), @tactics.disch_tac), t1996), t1999), @tactics.strip_tac), t2008), t2009), t2010), t2011), t2012), t2014), @tactics.strip_tac), t2019), t2060])
  let t1979 = @tactics.first_x_assum(@tactics.disj_cases_tac)
  let t1978 = @simp.simp_tac(@list.List([@transcendentals.thm("PI_POS"), @real.thm("REAL_LT_MUL"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @realax.thm("REAL_LE_REFL")]))
  let t1976 = @simp.asm_rewrite_tac(@list.List([]))
  let t1972 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t1973 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t1974 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t1975 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : Cart[Real, 3])"), t1974, t1973, t1972]), thm_store.get("AZIM_EXISTS")))
  let t1971 = @tactics.conv_tac(@class.select_conv)
  let t1970 = @simp.asm_rewrite_tac(@list.List([]))
  let t1977 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("DE_MORGAN_THM")]))), t1970), t1971), t1975), t1976)])
  let t1969 = @simp.once_rewrite_tac(@list.List([thm_store.get("azim_def")]))
  let t2095 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1969), @class.cond_cases_tac), t1977), t1978), t1979), t2061), t2062), t2071), t2072), t2073), t2078), t2079), t2080), t2081), t2082), t2083), t2084), t2085), t2086), t2087), t2088), t2089), t2093), t2094)
  thm_store.set("azim", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], real_of_num(0) <= azim(v, w, w1, w2) && azim(v, w, w1, w2) < real_of_num(2) * pi && (∃ h1 : Real, ∃ h2 : Real, ∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], orthonormal(e1, e2, e3) && op_pct(distance((w, v)), e3) == w - v && !(w == v) → (∃ psi : Real, ∃ r1 : Real, ∃ r2 : Real, w1 - v == op_pct(r1 * cos(psi), e1) + (op_pct(r1 * sin(psi), e2) + op_pct(h1, w - v)) && w2 - v == op_pct(r2 * cos(psi + azim(v, w, w1, w2)), e1) + (op_pct(r2 * sin(psi + azim(v, w, w1, w2)), e2) + op_pct(h2, w - v)) && (!collinear({v, w, w1}) → real_of_num(0) < r1) && (!collinear({v, w, w2}) → real_of_num(0) < r2)))"), t2095))
}

///|
/// AZIM_UNIQUE
fn step_176() -> Unit raise {
  let t2173 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("PI_POS"), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < pi → (x : Real) * (real_of_num(2) * pi) / (real_of_num(2) * pi) == x")), @floor.thm("INTEGER_CLOSED")]))
  let t2172 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Real)"))(@tactics.strip_assume_tac))
  let t2171 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) * ((m : Real) * pi) + (x : Real) == real_of_num(2) * ((n : Real) * pi)) == (x == (n - m) * (real_of_num(2) * pi))"))]))
  let t2170 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_EQ_ADD_LCANCEL")]))
  let t2169 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Real)"))(@tactics.strip_assume_tac))
  let t2168 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((psi : Real) + (theta : Real) == (phi : Real) + (az : Real) + (x : Real)) == (psi == phi + (x + (az - theta)))"))]))
  let t2167 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_COS_EQ")]))
  let t2166 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) && real_of_num(0) < (y : Real) → (abs(x) == abs(y)) == (x == y)"))]))
  let t2165 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("SIN_CIRCLE"), @equal.gsym(@real.thm("REAL_EQ_SQUARE_ABS"))]))
  let t2162 = @drule.match_mp(@calc_rat.real_field(@term_syntax.parse_term("(r : Real) * (c : Real) == (r' : Real) * (c' : Real) && r * (s : Real) == r' * (s' : Real) && (u : Real) == (v : Real) → pow(s, 2) + pow(c, 2) == real_of_num(1) && pow(s', 2) + pow(c', 2) == real_of_num(1) && real_of_num(0) < r && (pow(r, 2) == pow(r', 2) → r == r') → s == s' && c == c'")))
  let t2164 = @tactics.disch_then(@tactics.conjuncts_then(fn(x2163 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2162(x2163))
  }))
  let t2158 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, x2155 => @tactics.mp_tac(x2155)))
  let t2154 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool)) == ((c && d) && a && b)"))]))
  let t2153 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHONORMAL_IMP_INDEPENDENT_EXPLICIT")]))
  let t2152 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC")]))
  let t2151 = @tactics.undisch_then(@term_syntax.parse_term("op_pct(distance(((w : Cart[Real, 3]), (v : Cart[Real, 3]))), (e3 : Cart[Real, 3])) == w - v"), fn(x2150 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x2150))
  })
  let t2144 = @term_syntax.parse_term("(s2 : Real)")
  let t2145 = @term_syntax.parse_term("(s1 : Real)")
  let t2146 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(phi : Real)"), t2145, t2144]))
  let t2143 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t2137 = @term_syntax.parse_term("(e3 : Cart[Real, 3])")
  let t2138 = @term_syntax.parse_term("(e2 : Cart[Real, 3])")
  let t2139 = @list.List([@term_syntax.parse_term("(e1 : Cart[Real, 3])"), t2138, t2137])
  let t2142 = @tactics.disch_then(fn(x2141 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2140 : @kernel.Thm) => @bool.specl(t2139, x2140))(x2141))
  })
  let t2132 = @term_syntax.parse_term("(k2 : Real)")
  let t2133 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k1 : Real)"), t2132]))
  let t2131 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t2130 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x < (k : Real) && real_of_num(0) <= (y : Real) && y < k → abs(x - y) < k"))]))
  let t2129 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x2123 => @tactics.assume_tac(x2123), x2126 => @tactics.mp_tac(x2126))))
  let t2122 = @simp.asm_rewrite_tac(@list.List([]))
  let t2118 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t2119 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t2120 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t2121 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : Cart[Real, 3])"), t2120, t2119, t2118]), thm_store.get("azim")))
  let t2117 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @real.thm("REAL_ABS_DIV"), @real.thm("REAL_ABS_MUL"), @calc_int.thm("REAL_ABS_NUM"), @transcendentals.thm("REAL_ABS_PI"), @real.thm("REAL_LT_LDIV_EQ"), @real.thm("REAL_LT_MUL"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @transcendentals.thm("PI_POS"), @floor.thm("INTEGER_CLOSED"), @realax.thm("REAL_MUL_LID")]))
  let t2116 = @tactics.match_mp_tac(@floor.thm("REAL_EQ_INTEGERS_IMP"))
  let t2114 = @tactics.conv_tac(@calc_rat.real_field)
  let t2115 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_POS")), t2114)])
  let t2113 = @tactics.subgoal_then(@term_syntax.parse_term("(azim((v : Cart[Real, 3]), (w : Cart[Real, 3]), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) - (theta : Real)) / (real_of_num(2) * pi) == real_of_num(0)"), x2110 => @tactics.mp_tac(x2110))
  let t2108 = @simp.asm_simp_tac(@list.List([@theorems.thm("CONJ_ASSOC"), @real.thm("REAL_LT_IMP_NZ"), @transcendentals.thm("SIN_CIRCLE"), @calc_rat.real_ring(@term_syntax.parse_term("pow((s : Real), 2) + pow((c : Real), 2) == real_of_num(1) → ((r : Real) * c == real_of_num(0) && r * s == real_of_num(0)) == (r == real_of_num(0))"))]))
  let t2107 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHONORMAL_IMP_INDEPENDENT_EXPLICIT_0")]))
  let t2106 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) + ((b : Cart[Real, N]) + op_pct((c : Real), (x : Cart[Real, N]))) == op_pct((d : Real), x)) == (a + (b + op_pct(c - d, x)) == vec(0))"))]))
  let t2105 = @tactics.undisch_then(@term_syntax.parse_term("op_pct(distance(((w : Cart[Real, 3]), (v : Cart[Real, 3]))), (e3 : Cart[Real, 3])) == w - v"), fn(x2104 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x2104))
  })
  let t2100 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_EQ")]))
  let t2099 = @simp.asm_rewrite_tac(@list.List([]))
  let t2098 = @simp.rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA")]))
  let t2097 = @simp.once_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_3")]))
  let t2109 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _), (b : _), (c : _)} == {b, a, c}"))])), t2097), t2098), t2099), t2100), t2105), t2106), t2107), t2108), @tactics.all_tac])
  let t2096 = @tactics.subgoal_then(@term_syntax.parse_term("!collinear({(v : Cart[Real, 3]), (w : Cart[Real, 3]), (w2 : Cart[Real, 3])}) && !collinear({v, w, (w1 : Cart[Real, 3])})"), @tactics.strip_assume_tac)
  let t2174 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2096), t2109), t2113), t2115), t2116), t2117), t2121), t2122), t2129), t2130), t2131), t2133), t2142), t2143), t2146), t2151), t2152), t2153), t2154), t2158), t2164), t2165), t2166), t2167), t2168), t2169), t2170), t2171), t2172), t2173)
  thm_store.set("AZIM_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], ∀ h1 : Real, ∀ h2 : Real, ∀ r1 : Real, ∀ r2 : Real, ∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], ∀ psi : Real, ∀ theta : Real, real_of_num(0) <= theta && theta < real_of_num(2) * pi && orthonormal(e1, e2, e3) && op_pct(distance((w, v)), e3) == w - v && !(w == v) && real_of_num(0) < r1 && real_of_num(0) < r2 && w1 - v == op_pct(r1 * cos(psi), e1) + (op_pct(r1 * sin(psi), e2) + op_pct(h1, w - v)) && w2 - v == op_pct(r2 * cos(psi + theta), e1) + (op_pct(r2 * sin(psi + theta), e2) + op_pct(h2, w - v)) → azim(v, w, w1, w2) == theta"), t2174))
}

///|
/// AZIM_TRANSLATION
fn step_177() -> Unit raise {
  let t2180 = @simp.rewrite_tac(@list.List([@determinants.thm("COLLINEAR_TRANSLATION_EQ")]))
  let t2179 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(a : Cart[Real, 3]) + (x : Cart[Real, 3]), a + (y : Cart[Real, 3]), a + (z : Cart[Real, 3])} == IMAGE((x : Cart[Real, 3]) => a + x, {x, y, z})"))]))
  let t2176 = @vectors.norm_arith(@term_syntax.parse_term("distance((vector_add((a : Cart[Real, _]), (v : Cart[Real, _])), vector_add(a, (w : Cart[Real, _])))) == distance((v, w))"))
  let t2177 = @vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, 3]) + (w : Cart[Real, 3]) == a + (v : Cart[Real, 3])) == (w == v)"))
  let t2178 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, 3]) + (w : Cart[Real, 3]) - (a + (v : Cart[Real, 3])) == w - v")), t2177, t2176]))
  let t2175 = @simp.rewrite_tac(@list.List([thm_store.get("azim_def")]))
  let t2181 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2175), t2178), t2179), t2180)
  thm_store.set("AZIM_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 3], ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], azim(a + v, a + w, a + w1, a + w2) == azim(v, w, w1, w2)"), t2181))
}

///|
/// Multivariate/flyspeck.ml:2317
fn step_178() -> Unit {
  @vectors.add_translation_invariants(@list.List([thm_store.get("AZIM_TRANSLATION")]))
}

///|
/// AZIM_LINEAR_IMAGE
fn step_179() -> Unit raise {
  let t2205 = @simp.asm_simp_tac(@list.List([@determinants.thm("COLLINEAR_LINEAR_IMAGE_EQ")]))
  let t2204 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(f : (_) -> _)((x : _)), f((y : _)), f((z : _))} == IMAGE(f, {x, y, z})"))]))
  let t2203 = @simp.asm_rewrite_tac(@list.List([]))
  let t2202 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("PRESERVES_NORM_INJECTIVE")])), @tactics.all_tac])
  let t2201 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], ((f : (Cart[Real, 3]) -> Cart[Real, 3])(x) == f(y)) == (x == y)"), x2198 => @tactics.assume_tac(x2198))
  let t2196 = @equal.gsym(@vectors.thm("LINEAR_ADD"))
  let t2197 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("LINEAR_CMUL")), t2196]))
  let t2195 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHONORMAL_LINEAR_IMAGE")]))
  let t2194 = @tactics.disch_then(fn(x2193 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2192 : (@kernel.Term) -> @kernel.Thm raise) -> @tactics.Tactic {
      @tactics.conv_tac((fn(x2189 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2190 = @equal.land_conv(x2189)
        fn(x2191 : @kernel.Term) -> @kernel.Thm raise {
          s2190(x2191)
        }
      })(x2192))
    })(@vectors.expand_quants_conv(x2193))
  })
  let t2185 = @list.List([@meson.asm_meson_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_SURJECTIVE")])), @tactics.all_tac])
  let t2184 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f : (Cart[Real, 3]) -> Cart[Real, 3])"), @vectors.thm("QUANTIFY_SURJECTION_THM")))
  let t2183 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("LINEAR_SUB")), @vectors.thm("dist")]))
  let t2182 = @simp.rewrite_tac(@list.List([thm_store.get("azim_def")]))
  let t2206 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2182), t2183), t2184), @tactics.ants_tac), t2185), t2194), t2195), t2197), t2201), t2202), t2203), t2204), t2205)
  thm_store.set("AZIM_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 3]) -> Cart[Real, 3], (linear : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Bool)(f) && (∀ x : Cart[Real, 3], (norm : (Cart[Real, 3]) -> Real)(f(x)) == (norm : (Cart[Real, 3]) -> Real)(x)) && (2 <= (dimindex : ((3) -> Bool) -> Num)((UNIV : (3) -> Bool)) → (det : (Cart[Cart[Real, 3], 3]) -> Real)((matrix : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Cart[Cart[Real, 3], 3])(f)) == real_of_num(1)) → (∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], azim(f(v), f(w), f(w1), f(w2)) == azim(v, w, w1, w2))"), t2206))
}

///|
/// Multivariate/flyspeck.ml:2339
fn step_180() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("AZIM_LINEAR_IMAGE")]))
}

///|
/// AZIM_DEGENERATE
fn step_181() -> Unit raise {
  let t2209 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")]))
  let t2208 = @simp.asm_rewrite_tac(@list.List([]))
  let t2207 = @simp.once_rewrite_tac(@list.List([thm_store.get("azim_def")]))
  let t2210 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2207), t2208), t2209)
  thm_store.set("AZIM_DEGENERATE", @tactics.prove(@term_syntax.parse_term("(∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], v == w → azim(v, w, w1, w2) == real_of_num(0)) && (∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], collinear({v, w, w1}) → azim(v, w, w1, w2) == real_of_num(0)) && (∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], collinear({v, w, w2}) → azim(v, w, w1, w2) == real_of_num(0))"), t2210))
}

///|
/// AZIM_REFL_ALT
fn step_182() -> Unit raise {
  let t2212 = @simp.rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")]))
  let t2211 = @tactics.match_mp_tac(@lib.last(@bool.conjuncts_rule(thm_store.get("AZIM_DEGENERATE"))))
  let t2213 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2211), t2212)
  thm_store.set("AZIM_REFL_ALT", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], azim(v, v, x, y) == real_of_num(0)"), t2213))
}

///|
/// AZIM_SPECIAL_SCALE
fn step_183() -> Unit raise {
  let t2245 = @simp.asm_simp_tac(@list.List([thm_store.get("COLLINEAR_SPECIAL_SCALE"), @real.thm("REAL_LT_IMP_NZ")]))
  let t2244 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_EQ")]))
  let t2243 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_IMP_NZ"), @vectors.thm("VECTOR_MUL_EQ_0")]))
  let t2242 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct((a : Real), (x : Cart[Real, 3])) == op_pct(a, (y : Cart[Real, 3]))) == (op_pct(a, x - y) == vec(0))"))]))
  let t2241 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t2240 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) → abs(a) == a"))]))
  let t2239 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ")]))
  let t2238 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_SYM")]))
  let t2237 = @tactics.disch_then(fn(x2236 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2234 : (@kernel.Term) -> @kernel.Thm raise) -> @tactics.Tactic {
      @tactics.conv_tac((fn(x2231 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2232 = @equal.rand_conv(x2231)
        fn(x2233 : @kernel.Term) -> @kernel.Thm raise {
          s2232(x2233)
        }
      })(x2234))
    })(((x2235 : @kernel.Thm) => @vectors.partial_expand_quants_conv(@list.List(["psi", "r1", "r2"]), x2235))(x2236))
  })
  let t2225 = @drule.match_mp(@vectors.thm("QUANTIFY_SURJECTION_THM"))
  let t2227 = @tactics.disch_then(fn(x2226 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2225(x2226))
  })
  let t2219 = @drule.match_mp(@meson.meson(@list.List([@real.thm("REAL_LT_IMP_NZ"), @real.thm("REAL_DIV_LMUL")]), @term_syntax.parse_term("∀ a : Real, real_of_num(0) < a → (∀ y : Real, ∃ x : Real, a * x == y)")))
  let t2221 = @tactics.first_assum(fn(x2220 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2219(x2220))
  })
  let t2215 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t2214 = @simp.rewrite_tac(@list.List([thm_store.get("azim_def")]))
  let t2246 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2214), t2215), t2221), t2227), t2237), t2238), t2239), t2240), t2241), t2242), t2243), t2244), t2245)
  thm_store.set("AZIM_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ v : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], real_of_num(0) < a → azim(vec(0), op_pct(a, v), w1, w2) == azim(vec(0), v, w1, w2)"), t2246))
}

///|
/// AZIM_SCALE_ALL
fn step_184() -> Unit raise {
  let lemma = @meson.meson(@list.List([@real.thm("REAL_LT_IMP_NZ"), @real.thm("REAL_DIV_LMUL")]), @term_syntax.parse_term("∀ a : Real, real_of_num(0) < a → (∀ y : Real, ∃ x : Real, a * x == y)"))
  let scale_quant_tac : (((@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise) -> ((@kernel.Term) -> ((@list.List[String]) -> @tactics.Tactic raise) raise) raise = fn(x2247 : ((@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise) -> ((@kernel.Term) -> ((@list.List[String]) -> @tactics.Tactic raise) raise) {
    let side = x2247
    fn(x2248 : @kernel.Term) -> ((@list.List[String]) -> @tactics.Tactic raise) {
      let asm_ = x2248
      fn(x2249 : @list.List[String]) -> @tactics.Tactic raise {
        let avoid = x2249
        let t2264 = @tactics.disch_then(fn(x2263 : @kernel.Thm) -> @tactics.Tactic raise {
          (fn(x2261 : (@kernel.Term) -> @kernel.Thm raise) -> @tactics.Tactic raise {
            @tactics.conv_tac(side(x2261))
          })(((x2262 : @kernel.Thm) => @vectors.partial_expand_quants_conv(avoid, x2262))(x2263))
        })
        let t2255 = @drule.match_mp(@vectors.thm("QUANTIFY_SURJECTION_THM"))
        let t2257 = @tactics.disch_then(fn(x2256 : @kernel.Thm) -> @tactics.Tactic raise {
          @tactics.mp_tac(t2255(x2256))
        })
        let t2251 = @kernel.assume_rule(asm_)
        @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@drule.match_mp(lemma)(t2251)), t2257), t2264)
      }
    }
  }
  let t2287 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @real.thm("REAL_MUL_AC")]))
  let t2285 = @equal.gsym(@vectors.thm("VECTOR_ADD_LDISTRIB"))
  let t2286 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC")), t2285, @vectors.thm("VECTOR_MUL_LCANCEL"), @real.thm("REAL_LT_IMP_NZ"), @real.thm("REAL_LT_MUL_EQ")]))
  let t2283 = @term_syntax.parse_term("real_of_num(0) < (c : Real)")
  let t2284 = scale_quant_tac(fn(x2280 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2281 = @equal.land_conv(x2280)
    fn(x2282 : @kernel.Term) -> @kernel.Thm raise {
      s2281(x2282)
    }
  })(t2283)(@list.List(["psi", "h1", "r1"]))
  let t2278 = @term_syntax.parse_term("real_of_num(0) < (b : Real)")
  let t2279 = scale_quant_tac(fn(x2275 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2276 = @equal.land_conv(x2275)
    fn(x2277 : @kernel.Term) -> @kernel.Thm raise {
      s2276(x2277)
    }
  })(t2278)(@list.List(["psi", "h2", "r2"]))
  let t2273 = @term_syntax.parse_term("real_of_num(0) < (a : Real)")
  let t2274 = scale_quant_tac(fn(x2270 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2271 = @equal.rand_conv(x2270)
    fn(x2272 : @kernel.Term) -> @kernel.Thm raise {
      s2271(x2272)
    }
  })(t2273)(@list.List(["psi", "r1", "r2"]))
  let t2269 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ")]))
  let t2268 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) → abs(a) == a")), @vectors.thm("VECTOR_MUL_LCANCEL")]))
  let t2267 = @simp.asm_simp_tac(@list.List([@vectors.thm("DIST_0"), @vectors.thm("NORM_MUL"), @equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t2266 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))
  let t2265 = @simp.asm_simp_tac(@list.List([thm_store.get("azim_def"), thm_store.get("COLLINEAR_SCALE_ALL"), @real.thm("REAL_LT_IMP_NZ")]))
  let t2288 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2265), @class.cond_cases_tac), t2266), t2267), t2268), t2269), t2274), t2279), t2284), t2286), t2287)
  thm_store.set("AZIM_SCALE_ALL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ v : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], real_of_num(0) < a && real_of_num(0) < (b : Real) && real_of_num(0) < (c : Real) → azim(vec(0), op_pct(a, v), op_pct(b, w1), op_pct(c, w2)) == azim(vec(0), v, w1, w2)"), t2288))
}

///|
/// AZIM_ARG
fn step_185() -> Unit raise {
  let t2290 = @tactics.conv_tac(@complexes.complex_ring)
  let t2289 = @equal.gsym(@transcendentals.thm("CX_COS"))
  let t2291 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("CEXP_EULER"), @complexes.thm("COMPLEX_BASIS"), @equal.gsym(@transcendentals.thm("CX_SIN")), t2289, @complexes.thm("COMPLEX_CMUL"), @complexes.thm("CX_MUL")])), t2290)
  let lemma = @tactics.prove(@term_syntax.parse_term("op_pct((r : Real) * cos((t : Real)), basis(1)) + op_pct(r * sin(t), basis(2)) == Cx(r) * cexp(ii * Cx(t))"), t2291)
  let t2342 = @tactics.conv_tac(@complexes.complex_ring)
  let t2341 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_ADD")]))
  let t2340 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV")]))
  let t2339 = @tactics.exists_tac(@term_syntax.parse_term("(r2 : Real) / (r1 : Real)"))
  let t2338 = @tactics.match_mp_tac(@transcendentals.thm("ARG_UNIQUE"))
  let t2337 = @tactics.conv_tac(@equal.sym_conv)
  let t2334 = @equal.gsym(@transcendentals.thm("CEXP_SUB"))
  let t2335 = @equal.gsym(@complexes.thm("CX_DIV"))
  let t2336 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("complex_div")), t2335, t2334]))
  let t2333 = @simp.once_rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(a : Cart[Real, 2]) * (b : Cart[Real, 2]) * ((c : Cart[Real, 2]) * (d : Cart[Real, 2])) == a * c * (b * d)"))]))
  let t2332 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_INV_MUL")]))
  let t2331 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_RID"), lemma]))
  let t2330 = @simp.rewrite_tac(@list.List([@vectors.thm("DROPOUT_ADD"), @vectors.thm("DROPOUT_MUL"), thm_store.get("DROPOUT_BASIS_3")]))
  let t2329 = @tactics.disch_then(fn(x2328 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x2328))
  })
  let t2325 = @term_syntax.parse_term("(r2 : Real)")
  let t2326 = @term_syntax.parse_term("(r1 : Real)")
  let t2327 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(psi : Real)"), t2326, t2325]))
  let t2324 = @simp.simp_tac(@list.List([thm_store.get("orthonormal"), @vectors.thm("DOT_BASIS_BASIS"), @cross.thm("CROSS_BASIS"), @cart.thm("DIMINDEX_3"), @vectors.thm("NORM_BASIS"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_MUL_LID"), @vectors.thm("BASIS_NONZERO"), @real.thm("REAL_LT_01"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t2318 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t2319 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(2)")
  let t2320 = @list.List([@term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(1)"), t2319, t2318])
  let t2323 = @tactics.disch_then(fn(x2322 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2321 : @kernel.Thm) => @bool.specl(t2320, x2321))(x2322))
  })
  let t2313 = @term_syntax.parse_term("(h2 : Real)")
  let t2314 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(h1 : Real)"), t2313]))
  let t2312 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t2311 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x2305 => @tactics.assume_tac(x2305), x2308 => @tactics.mp_tac(x2308))))
  let t2304 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == azim(vec(0), basis(3), (x : Cart[Real, 3]), (y : Cart[Real, 3]))"))
  let t2300 = @term_syntax.parse_term("(y : Cart[Real, 3])")
  let t2301 = @term_syntax.parse_term("(x : Cart[Real, 3])")
  let t2302 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t2303 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t2302, t2301, t2300]), thm_store.get("azim")))
  let t2298 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0"), @complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LZERO"), @transcendentals.thm("ARG_0")]))
  let t2297 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("COLLINEAR_BASIS_3")])))
  let t2299 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("AZIM_DEGENERATE")])), t2297), t2298), @tactics.all_tac])
  let t2296 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({vec(0), basis(3), (y : Cart[Real, 3])})"))
  let t2294 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0"), @complexes.thm("complex_div"), @complexes.thm("COMPLEX_INV_0"), @complexes.thm("COMPLEX_MUL_RZERO"), @transcendentals.thm("ARG_0")]))
  let t2293 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("COLLINEAR_BASIS_3")])))
  let t2295 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("AZIM_DEGENERATE")])), t2293), t2294), @tactics.all_tac])
  let t2292 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({vec(0), basis(3), (x : Cart[Real, 3])})"))
  let t2343 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2292), t2295), t2296), t2299), t2303), t2304), t2311), t2312), t2314), t2323), t2324), t2327), t2329), t2330), t2331), t2332), t2333), t2336), t2337), t2338), t2339), t2340), @tactics.ap_term_tac), @tactics.ap_term_tac), t2341), t2342)
  thm_store.set("AZIM_ARG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], azim(vec(0), basis(3), x, y) == Arg(dropout(3, y) / dropout(3, x))"), t2343))
}

///|
/// REAL_CONTINUOUS_AT_AZIM_SHARP
fn step_186() -> Unit raise {
  let t2450 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t2449 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("CX_DIV"), @complexes.thm("COMPLEX_DIV_RMUL"), @complexes.thm("CX_INJ")]))
  let t2448 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @realarith.thm("REAL_LT_IMP_LE"), @complexes.thm("COMPLEX_EQ")]))
  let t2447 = @tactics.exists_tac(@term_syntax.parse_term("Re((z : Cart[Real, 2])) / (w : Real)"))
  let t2446 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t2445 = @tactics.disch_then(x2442 => @tactics.subst1_tac(x2442))
  let t2441 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0"), @complexes.thm("CX_INJ")]))
  let t2435 = @drule.part_match(fn(x2434 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2434))
  }, thm_store.get("AFF_GE_1_1_0"))
  let t2430 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_EQ_0"), @real.thm("REAL_LE_RDIV_EQ"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t2429 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_RID"), @complexes.thm("RE_DIV_CX"), @complexes.thm("IM_DIV_CX"), @complexes.thm("real")]))
  let t2428 = @simp.rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_CMUL")]))
  let t2427 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t2425 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t2424 = @simp.asm_rewrite_tac(@list.List([]))
  let t2423 = @simp.gen_rewrite_tac(fn(x2420 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2421 = @equal.land_conv(x2420)
    fn(x2422 : @kernel.Term) -> @kernel.Thm raise {
      s2421(x2422)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t2419 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t2418 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t2417 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t2415 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t2414 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t2411 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t2412 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w1 : Cart[Real, 3]))"), t2411)
  let t2409 = @term_syntax.parse_term("(v2 : Cart[Real, 2])")
  let t2410 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w2 : Cart[Real, 3]))"), t2409)
  let t2406 = @simp.gen_rewrite_rule(fn(x2403 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2404 = @equal.rand_conv(x2403)
    fn(x2405 : @kernel.Term) -> @kernel.Thm raise {
      s2404(x2405)
    }
  }, @list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t2408 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x2407 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2406(x2407))
  }))
  let t2399 = @simp.asm_rewrite_tac(@list.List([]))
  let t2397 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t2398 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(w2 : Cart[Real, 3])"), t2397]), thm_store.get("AFF_GE_2_1_0_DROPOUT_3")))
  let t2396 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_AT_ARG"))
  let t2395 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_AT_WITHIN"))
  let t2393 = @simp.simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_AT"), @vectors.thm("LINEAR_DROPOUT"), @cart.thm("DIMINDEX_3"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t2392 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST"), @class.thm("ETA_AX")]))
  let t2391 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_COMPLEX_MUL"))
  let t2394 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("complex_div")])), t2391), t2392), t2393), @tactics.all_tac])
  let t2390 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@realanalysis.thm("REAL_CONTINUOUS_CONTINUOUS_AT_COMPOSE")))
  let t2389 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("AZIM_ARG")]))
  let t2387 = @tactics.then_tac(@tactics.disch_then(x2384 => @tactics.subst1_tac(x2384)), @tactics.disch_tac)
  let t2380 = @meson.meson_tac(@list.List([]))
  let t2381 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA_ALT"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")])), t2380)
  let t2382 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")]))
  let t2383 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), t2382, t2381])
  let t2379 = @tactics.disch_then(fn(x2378 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x2378))
  })
  let t2377 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t2376 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t2388 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum_list(fn(x2375 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2374 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x2374))(x2375))
  }), t2376), t2377), t2379), t2383), t2387])
  let t2370 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("IN_SING")]))
  let t2362 = @drule.part_match(fn(x2361 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2361))
  }, thm_store.get("AFF_GE_SPECIAL_SCALE"))
  let t2357 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x2351 => @tactics.assume_tac(x2351), x2354 => @tactics.mp_tac(x2354))))
  let t2350 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2349 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LE_LT"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t2348 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t2347 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t2346 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t2344 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t2451 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(v : Cart[Real, 3])")), (x2345 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t2344, x2345)), t2346), t2347), t2348), t2349), @tactics.disch_tac), t2350), t2357), fn(x2369 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2368 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2366 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2365 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x2364 : @kernel.Term) -> @tactics.Tactic raise {
            (fn(x2363 : @kernel.Term) -> @tactics.Tactic raise {
              @tactics.mp_tac(t2362(x2363))
            })(@kernel.rand(x2364))
          })(@kernel.rand(x2365))
        })(@equal.lhand(x2366))
      })((fn(x2367 : @tactics.Goal) -> @kernel.Term {
        x2367.1
      })(x2368))
    })(x2369)(x2369)
  }), t2370), @tactics.ants_tac), t2388), t2389), t2390), @tactics.conj_tac), t2394), t2395), t2396), t2398), t2399), t2408), t2410), t2412), t2414), (x2416 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t2415, x2416)), t2417), t2418), t2419), t2423), t2424), @tactics.disch_tac), t2425), t2427), t2428), t2429), t2430), @tactics.strip_tac), fn(x2440 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2439 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2437 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2436 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t2435(x2436))
        })(@kernel.rand(x2437))
      })((fn(x2438 : @tactics.Goal) -> @kernel.Term {
        x2438.1
      })(x2439))
    })(x2440)(x2440)
  }), t2441), t2445), t2446), t2447), t2448), t2449), t2450)
  thm_store.set("REAL_CONTINUOUS_AT_AZIM_SHARP", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({v, w, w1}) && !IN(w2, aff_ge({v, w}, {w1})) → real_continuous(azim(v, w, w1), at(w2))"), t2451))
}

///|
/// REAL_CONTINUOUS_AT_AZIM
fn step_187() -> Unit raise {
  let t2471 = @simp.asm_rewrite_tac(@list.List([@misc.thm("HULL_SUBSET")]))
  let t2470 = @simp.simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET({(a : _), (b : _), (c : _), (d : _)}, (s : (_) -> Bool)) == (SUBSET({a, b, c}, s) && IN(d, s))"))]))
  let t2467 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t2468 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t2469 = @tactics.map_every(x2464 => @tactics.exists_tac(x2464), @list.List([@term_syntax.parse_term("(v : Cart[Real, 3])"), t2468, t2467]))
  let t2463 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION({(a : _), (b : _)}, {(c : _)}) == {a, b, c}"))]))
  let t2462 = @simp.rewrite_tac(@list.List([@convex.thm("coplanar"), @class.thm("CONTRAPOS_THM")]))
  let t2461 = @tactics.pop_assum(x2458 => @tactics.mp_tac(x2458))
  let t2456 = @drule.match_mp(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(thm_store.get("AFF_GE_SUBSET_AFFINE_HULL")))
  let t2472 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2457 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2456(x2457))
  }), t2461), t2462), t2463), @tactics.disch_tac), t2469), t2470), t2471)
  let t2473 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("NOT_COPLANAR_NOT_COLLINEAR"), @sets.thm("INSERT_AC")])), t2472])
  let t2452 = @tactics.match_mp_tac(thm_store.get("REAL_CONTINUOUS_AT_AZIM_SHARP"))
  let t2474 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2452), @tactics.conj_tac), t2473)
  thm_store.set("REAL_CONTINUOUS_AT_AZIM", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !coplanar({v, w, w1, w2}) → real_continuous(azim(v, w, w1), at(w2))"), t2474))
}

///|
/// AZIM_REFL
fn step_188() -> Unit raise {
  let t2486 = @simp.asm_simp_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("REAL_CX"), @complexes.thm("RE_CX"), @realarith.thm("REAL_POS")]))
  let t2485 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_DIV_REFL"), @complexes.thm("REAL_CX"), @complexes.thm("RE_CX"), @realarith.thm("REAL_POS")]))
  let t2484 = @class.asm_cases_tac(@term_syntax.parse_term("dropout(3, (w : Cart[Real, 3])) == Cx(real_of_num(0))"))
  let t2483 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 3])"))
  let t2482 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("AZIM_ARG"), @transcendentals.thm("ARG_EQ_0")]))
  let t2481 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), thm_store.get("AZIM_DEGENERATE")]))
  let t2480 = @simp.gen_rewrite_tac(fn(x2477 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2478 = @equal.land_conv(x2477)
    fn(x2479 : @kernel.Term) -> @kernel.Thm raise {
      s2478(x2479)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (x == real_of_num(0) || real_of_num(0) < x)"))]))
  let t2475 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t2487 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])")), (x2476 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t2475, x2476)), @tactics.gen_tac), t2480), @tactics.strip_tac), t2481), t2482), t2483), t2484), t2485), t2486)
  thm_store.set("AZIM_REFL", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], azim(v0, v1, w, w) == real_of_num(0)"), t2487))
}

///|
/// AZIM_EQ
fn step_189() -> Unit raise {
  let t2575 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((y : Real) == (t : Real) + (z : Real)) == (t == y - z)")), @theorems.thm("EXISTS_REFL")]))
  let t2574 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH"), @realarith.thm("REAL_MUL_RID"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @calc_int.thm("REAL_MUL_RZERO"), @theorems.thm("UNWIND_THM1"), @vectors.thm("VECTOR_ADD_COMPONENT"), @realax.thm("REAL_ADD_LID"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t2573 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_CMUL"))]))
  let t2572 = @simp.rewrite_tac(@list.List([]))
  let t2571 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t2570 = @simp.gen_rewrite_tac(fn(x2569 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2569
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t2568 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + ((b : Real) + (c : Real)) == real_of_num(1)) == (a == real_of_num(1) - b - c)")), @theorems.thm("EXISTS_REFL")]))
  let t2567 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : _, ∃ b : _, ∃ c : _, (p : (_) -> Bool)(c) && (q : (_, _, _) -> Bool)(a, b, c) && (r : (_, _) -> Bool)(b, c)) == (∃ c : _, p(c) && (∃ b : _, r(b, c) && (∃ a : _, q(a, b, c))))"))]))
  let t2566 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID")]))
  let t2564 = @tactics.disch_then(x2561 => @tactics.subst1_tac(x2561))
  let t2560 = @meson.asm_meson_tac(@list.List([thm_store.get("DROPOUT_BASIS_3"), @vectors.thm("DROPOUT_0")]))
  let t2565 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _), (b : _)}, {(x : _)}) == (!(x == a) && !(x == b))"))])), t2560), t2564])
  let t2553 = @drule.part_match(fn(x2552 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2552))
  }, thm_store.get("AFF_GT_2_1"))
  let t2547 = @complexes.complex_field(@term_syntax.parse_term("!((w : Cart[Real, 2]) == Cx(real_of_num(0))) → ((y : Cart[Real, 2]) / w == (x : Cart[Real, 2]) * ((u : Cart[Real, 2]) / w)) == (y == x * u)"))
  let t2548 = @simp.asm_simp_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0")), t2547]))
  let t2546 = @tactics.disch_then(x2543 => @tactics.subst1_tac(x2543))
  let t2541 = @equal.gsym(@complexes.thm("COMPLEX_VEC_0"))
  let t2542 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("complex_div")), t2541]))
  let t2540 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_ENTIRE"), @complexes.thm("COMPLEX_INV_EQ_0")]))
  let t2539 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("COLLINEAR_BASIS_3")])))
  let t2533 = @drule.part_match(fn(x2532 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2532))
  }, @transcendentals.thm("ARG_EQ"))
  let t2528 = @tactics.conv_tac(@equal.land_conv(@equal.sym_conv))
  let t2527 = @simp.rewrite_tac(@list.List([thm_store.get("AZIM_ARG")]))
  let t2525 = @tactics.disch_then(x2522 => @tactics.subst1_tac(x2522))
  let t2521 = @meson.meson_tac(@list.List([]))
  let t2520 = @simp.rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA")]))
  let t2519 = @tactics.undisch_tac(@term_syntax.parse_term("!(collinear : ((Cart[Real, 3]) -> Bool) -> Bool)({(vec : (Num) -> Cart[Real, 3])(0), (basis : (Num) -> Cart[Real, 3])(3), (op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])((v1 : Real), (basis : (Num) -> Cart[Real, 3])(3))})"))
  let t2517 = @tactics.first_x_assum(x2514 => @tactics.contr_tac(x2514))
  let t2518 = @tactics.try_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")]))), t2517))
  let t2513 = @tactics.disch_then(fn(x2512 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst_all_tac(@equal.sym(x2512))
  })
  let t2508 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2526 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("NOT_IN_EMPTY")])), t2508), t2513), t2518), t2519), t2520), t2521), t2525])
  let t2501 = @drule.part_match(fn(x2500 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2500))
  }, thm_store.get("AFF_GT_SPECIAL_SCALE"))
  let t2496 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2495 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t2494 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t2493 = @simp.gen_rewrite_tac(fn(x2490 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2491 = @equal.land_conv(x2490)
    fn(x2492 : @kernel.Term) -> @kernel.Thm raise {
      s2491(x2492)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (x == real_of_num(0) || real_of_num(0) < x)"))]))
  let t2488 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t2576 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])")), (x2489 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t2488, x2489)), @tactics.gen_tac), t2493), @tactics.strip_tac), t2494), t2495), t2496), fn(x2507 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2506 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2504 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2503 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x2502 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t2501(x2502))
          })(@kernel.rand(x2503))
        })(@kernel.rand(x2504))
      })((fn(x2505 : @tactics.Goal) -> @kernel.Term {
        x2505.1
      })(x2506))
    })(x2507)(x2507)
  }), @tactics.ants_tac), t2526), t2527), t2528), fn(x2538 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2537 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2535 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2534 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t2533(x2534))
        })(@equal.lhand(x2535))
      })((fn(x2536 : @tactics.Goal) -> @kernel.Term {
        x2536.1
      })(x2537))
    })(x2538)(x2538)
  }), t2539), t2540), t2542), t2546), t2548), fn(x2559 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2558 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2556 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2555 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x2554 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t2553(x2554))
          })(@kernel.rand(x2555))
        })(@kernel.rand(x2556))
      })((fn(x2557 : @tactics.Goal) -> @kernel.Term {
        x2557.1
      })(x2558))
    })(x2559)(x2559)
  }), @tactics.ants_tac), t2565), t2566), t2567), t2568), @tactics.ap_term_tac), t2570), t2571), t2572), @tactics.ap_term_tac), t2573), t2574), t2575)
  thm_store.set("AZIM_EQ", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], !collinear({v0, v1, w}) && !collinear({v0, v1, x}) && !collinear({v0, v1, y}) → (azim(v0, v1, w, x) == azim(v0, v1, w, y)) == IN(y, aff_gt({v0, v1}, {x}))"), t2576))
}

///|
/// AZIM_EQ_ALT
fn step_190() -> Unit raise {
  let t2577 = @meson.meson_tac(@list.List([]))
  let t2578 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("AZIM_EQ"))])), t2577)
  thm_store.set("AZIM_EQ_ALT", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], !collinear({v0, v1, w}) && !collinear({v0, v1, x}) && !collinear({v0, v1, y}) → (azim(v0, v1, w, x) == azim(v0, v1, w, y)) == IN(x, aff_gt({v0, v1}, {y}))"), t2578))
}

///|
/// AZIM_EQ_0
fn step_191() -> Unit raise {
  let t2581 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_EQ")]))
  let t2582 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("AZIM_REFL")])), t2581])
  let t2580 = @tactics.exists_tac(@term_syntax.parse_term("azim((v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (w : Cart[Real, 3]), (x : Cart[Real, 3])) == azim(v0, v1, w, w)"))
  let t2579 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t2583 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2579), t2580), @tactics.conj_tac), t2582)
  thm_store.set("AZIM_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], !collinear({v0, v1, w}) && !collinear({v0, v1, x}) → (azim(v0, v1, w, x) == real_of_num(0)) == IN(w, aff_gt({v0, v1}, {x}))"), t2583))
}

///|
/// AZIM_EQ_0_ALT
fn step_192() -> Unit raise {
  let t2586 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_EQ_ALT")]))
  let t2587 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("AZIM_REFL")])), t2586])
  let t2585 = @tactics.exists_tac(@term_syntax.parse_term("azim((v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (w : Cart[Real, 3]), (x : Cart[Real, 3])) == azim(v0, v1, w, w)"))
  let t2584 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t2588 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2584), t2585), @tactics.conj_tac), t2587)
  thm_store.set("AZIM_EQ_0_ALT", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], !collinear({v0, v1, w}) && !collinear({v0, v1, x}) → (azim(v0, v1, w, x) == real_of_num(0)) == IN(x, aff_gt({v0, v1}, {w}))"), t2588))
}

///|
/// AZIM_EQ_0_GE
fn step_193() -> Unit raise {
  let t2621 = @simp.asm_simp_tac(@list.List([@equal.gsym(@convex.thm("COLLINEAR_3_AFFINE_HULL"))]))
  let t2620 = @simp.rewrite_tac(@list.List([thm_store.get("AFF_GE_EQ_AFFINE_HULL"), @sets.thm("IN_UNION")]))
  let t2619 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DELETE({(x : _)}, x) == {}"))]))
  let t2618 = @simp.rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE"), @sets.thm("IMAGE_CLAUSES"), @sets.thm("UNIONS_1")]))
  let t2617 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_EQ_0")]))
  let t2615 = @tactics.disch_then(x2612 => @tactics.subst1_tac(x2612))
  let t2611 = @tactics.first_assum(x2608 => @tactics.contr_tac(x2608))
  let t2607 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])))
  let t2606 = @tactics.disch_then(x2603 => @tactics.subst_all_tac(x2603))
  let t2602 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SING")]))
  let t2616 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("DISJOINT_INSERT"), @sets.thm("DISJOINT_EMPTY")])), t2602), @tactics.conj_tac), t2606), t2607), t2611), t2615])
  let t2595 = @drule.part_match(fn(x2594 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2594))
  }, thm_store.get("AFF_GE_AFF_GT_DECOMP"))
  let t2590 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.strip_tac])
  let t2589 = @class.asm_cases_tac(@term_syntax.parse_term("(v1 : Cart[Real, 3]) == (v0 : Cart[Real, 3])"))
  let t2622 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2589), t2590), fn(x2601 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2600 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2598 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2597 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x2596 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t2595(x2596))
          })(@kernel.rand(x2597))
        })(@kernel.rand(x2598))
      })((fn(x2599 : @tactics.Goal) -> @kernel.Term {
        x2599.1
      })(x2600))
    })(x2601)(x2601)
  }), @tactics.ants_tac), t2616), t2617), t2618), t2619), t2620), t2621)
  thm_store.set("AZIM_EQ_0_GE", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], !collinear({v0, v1, w}) && !collinear({v0, v1, x}) → (azim(v0, v1, w, x) == real_of_num(0)) == IN(w, aff_ge({v0, v1}, {x}))"), t2622))
}

///|
/// AZIM_COMPL_EQ_0
fn step_194() -> Unit raise {
  let t2637 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_mul"), @complexes.thm("RE"), @complexes.thm("IM"), @complexes.thm("cnj")]))
  let t2636 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ARG_EQ_0"), @complexes.thm("real"), @complexes.thm("IM_COMPLEX_DIV_EQ_0"), @complexes.thm("RE_COMPLEX_DIV_GE_0")]))
  let t2635 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE"), thm_store.get("AZIM_ARG")]))
  let t2634 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2633 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t2632 = @simp.asm_rewrite_tac(@list.List([]))
  let t2631 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t2630 = @simp.gen_rewrite_tac(fn(x2627 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2628 = @equal.land_conv(x2627)
    fn(x2629 : @kernel.Term) -> @kernel.Thm raise {
      s2628(x2629)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t2626 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t2624 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t2623 = @determinants.geom_origin_tac(@term_syntax.parse_term("(z : Cart[Real, 3])"))
  let t2638 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])), t2623), (x2625 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t2624, x2625)), t2626), t2630), t2631), t2632), t2633), @tactics.disch_tac), t2634), t2635), t2636), t2637), @calc_rat.real_arith_tac)
  thm_store.set("AZIM_COMPL_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({z, w, w1}) && !collinear({z, w, w2}) && azim(z, w, w1, w2) == real_of_num(0) → azim(z, w, w2, w1) == real_of_num(0)"), t2638))
}

///|
/// AZIM_COMPL
fn step_195() -> Unit raise {
  let t2664 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_INV_DIV")]))
  let t2663 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("dropout(3, (w2 : Cart[Real, 3])) / dropout(3, (w1 : Cart[Real, 3]))"), @transcendentals.thm("ARG_INV")))
  let t2662 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2661 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ARG_EQ_0")]))
  let t2660 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t2659 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE"), thm_store.get("AZIM_ARG")]))
  let t2658 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2657 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t2656 = @simp.asm_rewrite_tac(@list.List([]))
  let t2655 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t2654 = @simp.gen_rewrite_tac(fn(x2651 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2652 = @equal.land_conv(x2651)
    fn(x2653 : @kernel.Term) -> @kernel.Thm raise {
      s2652(x2653)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t2650 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t2648 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t2647 = @determinants.geom_origin_tac(@term_syntax.parse_term("(z : Cart[Real, 3])"))
  let t2646 = @tactics.disch_then(fn(x2640 : @kernel.Thm) -> @tactics.Tactic {
    let th = x2640
    let t2645 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.pop_assum(x2642 => @tactics.mp_tac(x2642)), t2645)
  })
  let t2639 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("AZIM_COMPL_EQ_0")])), @tactics.all_tac])
  let t2665 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @class.cond_cases_tac), t2639), t2646), t2647), (x2649 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t2648, x2649)), t2650), t2654), t2655), t2656), t2657), @tactics.disch_tac), t2658), t2659), t2660), t2661), t2662), t2663), t2664)
  thm_store.set("AZIM_COMPL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({z, w, w1}) && !collinear({z, w, w2}) → azim(z, w, w2, w1) == (if azim(z, w, w1, w2) == real_of_num(0) { real_of_num(0) } else { real_of_num(2) * pi - azim(z, w, w1, w2) })"), t2665))
}

///|
/// AZIM_EQ_PI_SYM
fn step_196() -> Unit raise {
  let t2677 = @simp.asm_rewrite_tac(@list.List([]))
  let t2670 = @drule.part_match(fn(x2669 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2669))
  }, thm_store.get("AZIM_COMPL"))
  let t2678 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x2676 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2675 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2673 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2672 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x2671 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t2670(x2671))
          })(@equal.lhand(x2672))
        })(@kernel.rand(x2673))
      })((fn(x2674 : @tactics.Goal) -> @kernel.Term {
        x2674.1
      })(x2675))
    })(x2676)(x2676)
  }), t2677), @calc_rat.real_arith_tac)
  thm_store.set("AZIM_EQ_PI_SYM", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({z, w, w1}) && !collinear({z, w, w2}) → (azim(z, w, w1, w2) == pi) == (azim(z, w, w2, w1) == pi)"), t2678))
}

///|
/// AZIM_EQ_0_SYM
fn step_197() -> Unit raise {
  let t2679 = @meson.meson_tac(@list.List([thm_store.get("AZIM_COMPL_EQ_0")]))
  thm_store.set("AZIM_EQ_0_SYM", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({z, w, w1}) && !collinear({z, w, w2}) → (azim(z, w, w1, w2) == real_of_num(0)) == (azim(z, w, w2, w1) == real_of_num(0))"), t2679))
}

///|
/// AZIM_EQ_0_GE_ALT
fn step_198() -> Unit raise {
  let t2680 = @meson.asm_meson_tac(@list.List([thm_store.get("AZIM_EQ_0_SYM"), thm_store.get("AZIM_EQ_0_GE")]))
  thm_store.set("AZIM_EQ_0_GE_ALT", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], !collinear({v0, v1, w}) && !collinear({v0, v1, x}) → (azim(v0, v1, w, x) == real_of_num(0)) == IN(x, aff_ge({v0, v1}, {w}))"), t2680))
}

///|
/// AZIM_EQ_PI
fn step_199() -> Unit raise {
  let t2865 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_REFL")]))
  let t2864 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (t : Real) + (y : Real)) == (t == x - y)"))]))
  let t2863 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH"), @realarith.thm("REAL_MUL_RID"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @calc_int.thm("REAL_MUL_RZERO"), @theorems.thm("UNWIND_THM1"), @vectors.thm("VECTOR_ADD_COMPONENT"), @realax.thm("REAL_ADD_LID"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t2862 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t2861 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t2860 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t2859 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM2")]))
  let t2858 = @simp.gen_rewrite_tac(fn(x2857 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2851 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2852 = @equal.rand_conv(x2851)
      fn(x2853 : @kernel.Term) -> @kernel.Thm raise {
        s2852(x2853)
      }
    })((fn(x2854 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2855 = @equal.binder_conv(x2854)
      fn(x2856 : @kernel.Term) -> @kernel.Thm raise {
        s2855(x2856)
      }
    })(x2857))
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t2850 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM2")]))
  let t2849 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t2848 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((s : Real) + (t : Real) == real_of_num(1)) == (s == real_of_num(1) - t)"))]))
  let t2847 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID"), @sets.thm("IN_ELIM_THM")]))
  let t2845 = @tactics.disch_then(x2842 => @tactics.subst1_tac(x2842))
  let t2841 = @meson.asm_meson_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t2846 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _)}, {(x : _)}) == !(x == a)"))])), t2841), t2845])
  let t2834 = @drule.part_match(fn(x2833 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2833))
  }, thm_store.get("AFF_LT_1_1"))
  let t2828 = @tactics.disch_then(x2825 => @tactics.subst1_tac(x2825))
  let t2824 = @tactics.first_assum(x2821 => @tactics.contr_tac(x2821))
  let t2820 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])))
  let t2819 = @tactics.disch_then(x2816 => @tactics.subst_all_tac(x2816))
  let t2829 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _), (b : _)}, {(x : _)}) == (!(x == a) && !(x == b))"))])), @tactics.conj_tac), t2819), t2820), t2824), t2828])
  let t2809 = @drule.part_match(fn(x2808 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2808))
  }, thm_store.get("AFF_LT_2_1"))
  let t2866 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(fn(x2815 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2814 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2812 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2811 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x2810 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t2809(x2810))
          })(@kernel.rand(x2811))
        })(@kernel.rand(x2812))
      })((fn(x2813 : @tactics.Goal) -> @kernel.Term {
        x2813.1
      })(x2814))
    })(x2815)(x2815)
  }, @tactics.ants_tac), t2829), fn(x2840 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2839 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2837 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2836 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x2835 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t2834(x2835))
          })(@kernel.rand(x2836))
        })(@equal.lhand(x2837))
      })((fn(x2838 : @tactics.Goal) -> @kernel.Term {
        x2838.1
      })(x2839))
    })(x2840)(x2840)
  }), @tactics.ants_tac), t2846), t2847), t2848), t2849), t2850), t2858), t2859), t2860), @tactics.ap_term_tac), t2861), t2862), @tactics.ap_term_tac), t2863), t2864), t2865)
  let t2804 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_INV_EQ")]))
  let t2803 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t2801 = @equal.gsym(@real.thm("REAL_INV_NEG"))
  let t2802 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @equal.gsym(@calc_int.thm("REAL_MUL_RNEG")), t2801]))
  let t2800 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < real_of_num(0)) == (real_of_num(0) < -x)"))]))
  let t2797 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t2796 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_DIV"))]))
  let t2795 = @tactics.disch_then(x2792 => @tactics.subst1_tac(x2792))
  let t2790 = @complexes.complex_field(@term_syntax.parse_term("!((t : Cart[Real, 2]) == Cx(real_of_num(0))) → ((v : Cart[Real, 2]) == t * (y : Cart[Real, 2])) == (y == v / t)"))
  let t2791 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_INJ"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < real_of_num(0) → !(x == real_of_num(0))")), t2790]))
  let t2789 = @tactics.conjuncts_then2(x2783 => @tactics.assume_tac(x2783), x2786 => @tactics.mp_tac(x2786))
  let t2798 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Real)"))(t2789)), t2791), t2795), t2796), t2797)
  let t2781 = @tactics.conv_tac(@calc_rat.real_field)
  let t2782 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(x2778 => @tactics.mp_tac(x2778))), t2781)])
  let t2777 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_MUL")), @complexes.thm("CX_INJ")]))
  let t2776 = @tactics.exists_tac(@term_syntax.parse_term("(v : Real) / Re((y : Cart[Real, 2]))"))
  let t2775 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2771 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x2771))
  }, x2772 => @tactics.assume_tac(x2772)))
  let t2799 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("real")), @complexes.thm("REAL")])), t2775), t2776), t2777), @tactics.conj_tac), t2782), t2798])
  let t2767 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM2"), @complexes.thm("COMPLEX_ADD_LID")]))
  let t2766 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((t1 : Real) + (t2 : Real) == real_of_num(1)) == (t1 == real_of_num(1) - t2)"))]))
  let t2765 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t2764 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @sets.thm("IN_ELIM_THM"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t2763 = @tactics.disch_then(x2760 => @tactics.subst1_tac(x2760))
  let t2759 = @simp.asm_rewrite_tac(@list.List([@sets.thm("DISJOINT_INSERT"), @sets.thm("DISJOINT_EMPTY"), @sets.thm("IN_SING")]))
  let t2752 = @drule.part_match(fn(x2751 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2751))
  }, thm_store.get("AFF_LT_1_1"))
  let t2747 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2746 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ"), @real.thm("REAL_EQ_LDIV_EQ"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t2745 = @simp.rewrite_tac(@list.List([@complexes.thm("real"), @complexes.thm("RE_DIV_CX"), @complexes.thm("IM_DIV_CX"), @complexes.thm("CX_INJ")]))
  let t2744 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t2743 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_VEC_0")]))
  let t2742 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t2741 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Real) == real_of_num(0)"))
  let t2740 = @simp.gen_rewrite_tac(fn(x2737 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2738 = @equal.land_conv(x2737)
    fn(x2739 : @kernel.Term) -> @kernel.Thm raise {
      s2738(x2739)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t2736 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t2734 = @term_syntax.parse_term("(v : Cart[Real, 2])")
  let t2732 = @term_syntax.parse_term("(v : Cart[Real, 2])")
  let t2733 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w : Cart[Real, 3]))"), t2732)
  let t2730 = @term_syntax.parse_term("(y : Cart[Real, 2])")
  let t2731 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (x : Cart[Real, 3]))"), t2730)
  let t2729 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t2867 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(x2726 => @tactics.mp_tac(x2726))), t2729), t2731), t2733), (x2735 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t2734, x2735)), t2736), t2740), t2741), t2742), t2743), t2744), t2745), t2746), t2747), fn(x2758 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2757 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2755 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2754 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x2753 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t2752(x2753))
          })(@kernel.rand(x2754))
        })(@kernel.rand(x2755))
      })((fn(x2756 : @tactics.Goal) -> @kernel.Term {
        x2756.1
      })(x2757))
    })(x2758)(x2758)
  }), t2759), t2763), t2764), t2765), t2766), t2767), @tactics.eq_tac), t2799), t2800), t2802), t2803), t2804), @calc_rat.asm_real_arith_tac), t2866])
  let t2725 = @tactics.exists_tac(@term_syntax.parse_term("(IN : (Cart[Real, 2], (Cart[Real, 2]) -> Bool) -> Bool)((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w : Cart[Real, 3])), (aff_lt : ((Cart[Real, 2]) -> Bool, (Cart[Real, 2]) -> Bool, Cart[Real, 2]) -> Bool)({(vec : (Num) -> Cart[Real, 2])(0)}, {(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (x : Cart[Real, 3]))}))"))
  let t2724 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t2723 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ARG_EQ_PI")]))
  let t2722 = @tactics.conv_tac(@equal.land_conv(@equal.sym_conv))
  let t2721 = @tactics.conv_tac(@equal.land_conv(@equal.sym_conv))
  let t2720 = @simp.rewrite_tac(@list.List([thm_store.get("AZIM_ARG")]))
  let t2718 = @tactics.disch_then(x2715 => @tactics.subst1_tac(x2715))
  let t2714 = @meson.meson_tac(@list.List([]))
  let t2713 = @simp.rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA")]))
  let t2712 = @tactics.undisch_tac(@term_syntax.parse_term("!(collinear : ((Cart[Real, 3]) -> Bool) -> Bool)({(vec : (Num) -> Cart[Real, 3])(0), (basis : (Num) -> Cart[Real, 3])(3), (op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])((v1 : Real), (basis : (Num) -> Cart[Real, 3])(3))})"))
  let t2710 = @tactics.first_x_assum(x2707 => @tactics.contr_tac(x2707))
  let t2711 = @tactics.try_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")]))), t2710))
  let t2706 = @tactics.disch_then(fn(x2705 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst_all_tac(@equal.sym(x2705))
  })
  let t2701 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2719 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("NOT_IN_EMPTY")])), t2701), t2706), t2711), t2712), t2713), t2714), t2718])
  let t2694 = @drule.part_match(fn(x2693 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x2693))
  }, thm_store.get("AFF_LT_SPECIAL_SCALE"))
  let t2689 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2688 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t2687 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t2686 = @simp.gen_rewrite_tac(fn(x2683 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2684 = @equal.land_conv(x2683)
    fn(x2685 : @kernel.Term) -> @kernel.Thm raise {
      s2684(x2685)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (x == real_of_num(0) || real_of_num(0) < x)"))]))
  let t2681 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t2868 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])")), (x2682 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t2681, x2682)), @tactics.gen_tac), t2686), @tactics.strip_tac), t2687), t2688), t2689), fn(x2700 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x2699 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x2697 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x2696 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x2695 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t2694(x2695))
          })(@kernel.rand(x2696))
        })(@kernel.rand(x2697))
      })((fn(x2698 : @tactics.Goal) -> @kernel.Term {
        x2698.1
      })(x2699))
    })(x2700)(x2700)
  }), @tactics.ants_tac), t2719), t2720), t2721), t2722), t2723), t2724), t2725), @tactics.conj_tac), t2867)
  thm_store.set("AZIM_EQ_PI", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], !collinear({v0, v1, w}) && !collinear({v0, v1, x}) → (azim(v0, v1, w, x) == pi) == IN(w, aff_lt({v0, v1}, {x}))"), t2868))
}

///|
/// AZIM_EQ_PI_ALT
fn step_200() -> Unit raise {
  let t2875 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_EQ_PI")]))
  let t2872 = @drule.match_mp(thm_store.get("AZIM_EQ_PI_SYM"))
  let t2874 = @tactics.first_assum(fn(x2873 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(t2872(x2873))
  })
  let t2876 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t2874), t2875)
  thm_store.set("AZIM_EQ_PI_ALT", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], !collinear({v0, v1, w}) && !collinear({v0, v1, x}) → (azim(v0, v1, w, x) == pi) == IN(x, aff_lt({v0, v1}, {w}))"), t2876))
}

///|
/// AZIM_EQ_0_PI_IMP_COPLANAR
fn step_201() -> Unit raise {
  let t2963 = @tactics.conv_tac(@calc_rat.real_field)
  let t2962 = @tactics.repeat_tac(@tactics.pop_assum(x2959 => @tactics.mp_tac(x2959)))
  let t2964 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("op_dollar((w2 : Cart[Real, 3]), 1) / op_dollar((w1 : Cart[Real, 3]), 1)")), t2962), t2963)
  let t2958 = @tactics.conv_tac(@calc_rat.real_field)
  let t2957 = @tactics.repeat_tac(@tactics.pop_assum(x2954 => @tactics.mp_tac(x2954)))
  let t2965 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("op_dollar((w2 : Cart[Real, 3]), 2) / op_dollar((w1 : Cart[Real, 3]), 2)")), t2957), t2958)
  let t2953 = @tactics.conv_tac(@calc_rat.real_ring)
  let t2966 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(x2950 => @tactics.mp_tac(x2950))), t2953), t2965, t2964])
  let t2949 = @tactics.subgoal_then(@term_syntax.parse_term("!(op_dollar((w1 : Cart[Real, 3]), 2) == real_of_num(0)) || !(op_dollar((w2 : Cart[Real, 3]), 1) == real_of_num(0))"), @tactics.strip_assume_tac)
  let t2948 = @simp.asm_simp_tac(@list.List([@theorems.thm("EXISTS_REFL"), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (w : Real) → ((x : Real) - (k : Real) * (w * real_of_num(1)) - (y : Real) == real_of_num(0)) == (k == (x - y) / w)"))]))
  let t2947 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t2946 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t2945 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @real.thm("REAL_SUB_RZERO")]))
  let t2944 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2943 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("VEC_COMPONENT"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_SUB_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("BASIS_COMPONENT")]))
  let t2942 = @tactics.repeat_tac(@tactics.pop_assum(x2939 => @tactics.mp_tac(x2939)))
  let t2938 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t2937 = @simp.rewrite_tac(@list.List([@vectors.thm("SPAN_BREAKDOWN_EQ"), @vectors.thm("SPAN_EMPTY"), @sets.thm("IN_SING")]))
  let t2936 = @simp.simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN"), @sets.thm("IN_INSERT"), @misc.thm("HULL_INC")]))
  let t2935 = @simp.rewrite_tac(@list.List([@misc.thm("HULL_SUBSET")]))
  let t2934 = @simp.once_rewrite_tac(@list.List([@sets.thm("INSERT_SUBSET")]))
  let t2933 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _), (b : _), (c : _), (d : _)} == {d, a, b, c}"))]))
  let t2930 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t2931 = @term_syntax.parse_term("(op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])((w : Real), (basis : (Num) -> Cart[Real, 3])(3))")
  let t2932 = @tactics.map_every(x2927 => @tactics.exists_tac(x2927), @list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t2931, t2930]))
  let t2926 = @simp.rewrite_tac(@list.List([@convex.thm("coplanar")]))
  let t2925 = @simp.simp_tac(@list.List([@vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_2")]))
  let t2924 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2923 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_DEF"), @complexes.thm("IM_DEF")]))
  let t2922 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * -(y : Real) + (a : Real) * (b : Real) == real_of_num(0)) == (x * y == a * b)"))]))
  let t2921 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_mul"), @complexes.thm("cnj"), @complexes.thm("IM"), @complexes.thm("RE")]))
  let t2920 = @simp.rewrite_tac(@list.List([@complexes.thm("real"), @complexes.thm("IM_COMPLEX_DIV_EQ_0")]))
  let t2919 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3"), @transcendentals.thm("ARG_EQ_0_PI")]))
  let t2918 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_ARG"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t2917 = @simp.simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE")]))
  let t2916 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t2915 = @simp.asm_rewrite_tac(@list.List([]))
  let t2914 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t2913 = @simp.gen_rewrite_tac(fn(x2910 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2911 = @equal.land_conv(x2910)
    fn(x2912 : @kernel.Term) -> @kernel.Thm raise {
      s2911(x2912)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t2909 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t2907 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t2906 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])"))
  let t2902 = @term_syntax.parse_term("(v0 : Cart[Real, 3])")
  let t2903 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t2904 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t2905 = @tactics.map_every(fn(x2900 : @kernel.Term) -> @tactics.Tactic {
    let t = x2900
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(w2 : Cart[Real, 3])"), t2904, t2903, t2902]))
  let t2898 = @tactics.pop_assum(x2895 => @tactics.mp_tac(x2895))
  let t2894 = @tactics.conv_tac(@class.taut)
  let t2893 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_AC")]))
  let t2892 = @simp.asm_rewrite_tac(@list.List([]))
  let t2889 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t2890 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t2891 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t2899 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t2891, t2890, t2889]), thm_store.get("NOT_COPLANAR_NOT_COLLINEAR"))), t2892), t2893), t2894), t2898])
  let t2888 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (w2 : Cart[Real, 3])})"))
  let t2886 = @tactics.pop_assum(x2883 => @tactics.mp_tac(x2883))
  let t2882 = @tactics.conv_tac(@class.taut)
  let t2881 = @simp.asm_rewrite_tac(@list.List([]))
  let t2878 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t2879 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t2880 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t2887 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t2880, t2879, t2878]), thm_store.get("NOT_COPLANAR_NOT_COLLINEAR"))), t2881), t2882), t2886])
  let t2877 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (w1 : Cart[Real, 3])})"))
  let t2967 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2877), t2887), t2888), t2899), t2905), t2906), (x2908 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t2907, x2908)), t2909), t2913), t2914), t2915), t2916), t2917), t2918), t2919), t2920), t2921), t2922), t2923), @tactics.disch_tac), t2924), @tactics.disch_tac), @tactics.disch_tac), t2925), @tactics.disch_tac), t2926), t2932), t2933), t2934), t2935), t2936), t2937), t2938), t2942), t2943), t2944), t2945), t2946), t2947), t2948), t2949), t2966)
  thm_store.set("AZIM_EQ_0_PI_IMP_COPLANAR", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], azim(v0, v1, w1, w2) == real_of_num(0) || azim(v0, v1, w1, w2) == pi → coplanar({v0, v1, w1, w2})"), t2967))
}

///|
/// AZIM_SAME_WITHIN_AFF_GE
fn step_202() -> Unit raise {
  let t3003 = @meson.asm_meson_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t3002 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_LE")]))
  let t3001 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_INV_EQ")]))
  let t3000 = @tactics.match_mp_tac(@transcendentals.thm("ARG_MUL_CX"))
  let t2999 = @simp.once_rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(a : Cart[Real, 2]) * ((b : Cart[Real, 2]) * (c : Cart[Real, 2])) == b * (a * c)"))]))
  let t2998 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_INV_MUL"), @equal.gsym(@complexes.thm("CX_INV"))]))
  let t2997 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL")]))
  let t2996 = @tactics.repeat_tac(@tactics.disch_tac)
  let t2995 = @tactics.disch_then(x2992 => @tactics.subst1_tac(x2992))
  let t2991 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID")]))
  let t2990 = @simp.rewrite_tac(@list.List([@vectors.thm("DROPOUT_ADD"), @vectors.thm("DROPOUT_MUL"), thm_store.get("DROPOUT_BASIS_3")]))
  let t2986 = @term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3)")
  let t2989 = @tactics.disch_then(fn(x2988 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2987 : @kernel.Thm) => @equal.ap_term(t2986, x2987))(x2988))
  })
  let t2981 = @term_syntax.parse_term("(b : Real)")
  let t2982 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Real)"), t2981]))
  let t2980 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @sets.thm("IN_ELIM_THM")]))
  let t2979 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_1_2_0"), @vectors.thm("BASIS_NONZERO"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_3"), @sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _)}, {(b : _), (c : _)}) == (!(b == a) && !(c == a))"))]))
  let t2978 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3"), thm_store.get("AZIM_ARG")]))
  let t2977 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_SCALE_LEMMA")]))
  let t2976 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), @tactics.all_tac])
  let t2975 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, 3]) == vec(0)"))
  let t2974 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2973 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t2972 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_DEGENERATE"), @vectors.thm("VECTOR_MUL_LZERO"), @realarith.thm("REAL_LE_LT")]))
  let t2971 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Real) == real_of_num(0)"))
  let t2970 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Real)"))
  let t2968 = @term_syntax.parse_term("(u : Cart[Real, 3])")
  let t3004 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(a : Cart[Real, 3])")), (x2969 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t2968, x2969)), t2970), t2971), t2972), t2973), @tactics.disch_tac), t2974), t2975), t2976), t2977), t2978), t2979), t2980), t2982), @tactics.disch_tac), @tactics.disch_tac), t2989), t2990), t2991), t2995), t2996), t2997), t2998), t2999), t3000), t3001), t3002), t3003)
  thm_store.set("AZIM_SAME_WITHIN_AFF_GE", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 3], ∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ z : Cart[Real, 3], IN(v, aff_ge({a}, {u, w})) && !collinear({a, u, v}) && !collinear({a, u, w}) → azim(a, u, v, z) == azim(a, u, w, z)"), t3004))
}

///|
/// AZIM_SAME_WITHIN_AFF_GE_ALT
fn step_203() -> Unit raise {
  let t3038 = @simp.asm_simp_tac(@list.List([]))
  let t3032 = @drule.part_match(fn(x3031 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3031))
  }, thm_store.get("AZIM_COMPL"))
  let t3027 = @tactics.disch_then(x3024 => @tactics.subst1_tac(x3024))
  let t3023 = @simp.asm_rewrite_tac(@list.List([]))
  let t3017 = @drule.part_match(fn(x3016 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3016))
  }, thm_store.get("AZIM_COMPL"))
  let t3012 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_DEGENERATE")]))
  let t3011 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(a : Cart[Real, 3]), (u : Cart[Real, 3]), (z : Cart[Real, 3])})"))
  let t3008 = @drule.match_mp(thm_store.get("AZIM_SAME_WITHIN_AFF_GE"))
  let t3010 = @tactics.first_assum(fn(x3009 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t3008(x3009))
  })
  let t3039 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t3010), t3011), t3012), fn(x3022 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3021 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3019 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x3018 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t3017(x3018))
        })(@equal.lhand(x3019))
      })((fn(x3020 : @tactics.Goal) -> @kernel.Term {
        x3020.1
      })(x3021))
    })(x3022)(x3022)
  }), t3023), t3027), fn(x3037 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3036 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3034 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x3033 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t3032(x3033))
        })(@kernel.rand(x3034))
      })((fn(x3035 : @tactics.Goal) -> @kernel.Term {
        x3035.1
      })(x3036))
    })(x3037)(x3037)
  }), t3038)
  thm_store.set("AZIM_SAME_WITHIN_AFF_GE_ALT", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 3], ∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ z : Cart[Real, 3], IN(v, aff_ge({a}, {u, w})) && !collinear({a, u, v}) && !collinear({a, u, w}) → azim(a, u, z, v) == azim(a, u, z, w)"), t3039))
}

///|
/// COLLINEAR_WITHIN_AFF_GE_COLLINEAR
fn step_204() -> Unit raise {
  let t3061 = @meson.meson_tac(@list.List([]))
  let t3060 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_RDISTRIB")), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t3058 = @term_syntax.parse_term("(c : Real)")
  let t3059 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(b : Real)"), t3058]))
  let t3057 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3056 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GE_1_2_0"), @sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _)}, {(b : _), (c : _)}) == (!(b == a) && !(c == a))"))]))
  let t3053 = @term_syntax.parse_term("(a : Real)")
  let t3055 = @tactics.disch_then(@tactics.conjuncts_then2(x3050 => @tactics.mp_tac(x3050), (x3054 : @kernel.Thm) => @tactics.x_choose_tac(t3053, x3054)))
  let t3049 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA_ALT")]))
  let t3062 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(z : _), (v : _), (w : _)} == {z, w, v}"))])), t3049), t3055), t3056), t3057), t3059), @tactics.strip_tac), t3060), t3061)
  let t3048 = @meson.meson_tac(@list.List([@convex.thm("CONVEX_HULL_SUBSET_AFFINE_HULL"), @sets.thm("SUBSET")]))
  let t3047 = @simp.asm_simp_tac(@list.List([@convex.thm("COLLINEAR_3_AFFINE_HULL")]))
  let t3046 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(z : _), (v : _), (w : _)} == {z, w, v}"))]))
  let t3045 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CONVEX_HULL_AFF_GE"))]))
  let t3044 = @simp.asm_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DIFF({(a : _)}, {a, (b : _)}) == {}"))]))
  let t3063 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("AFF_GE_DISJOINT_DIFF")])), t3044), t3045), t3046), t3047), t3048), t3062])
  let t3043 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Cart[Real, N]) == vec(0)"))
  let t3042 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), @tactics.all_tac])
  let t3041 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, N]) == vec(0)"))
  let t3040 = @tactics.repeat_tac(@tactics.gen_tac)
  let t3064 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(a : Cart[Real, N])")), t3040), t3041), t3042), t3043), t3063)
  thm_store.set("COLLINEAR_WITHIN_AFF_GE_COLLINEAR", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ u : Cart[Real, N], ∀ v : Cart[Real, N], ∀ w : Cart[Real, N], IN(v, aff_ge({a}, {u, w})) && collinear({a, u, w}) → collinear({a, v, w})"), t3064))
}

///|
/// AZIM_EQ_IMP
fn step_205() -> Unit raise {
  let t3100 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (t : Real) → (inv(t) * (a : Real) - inv(t) * (b : Real) + (inv(t) * (c : Real) - inv(t) * (d : Real)) == real_of_num(1)) == (a + c - (b + d) == t)"))])), @calc_rat.asm_real_arith_tac), @vectors.vector_arith_tac])
  let t3099 = @tactics.exists_tac(@term_syntax.parse_term("inv((t3 : Real)) * (s2 : Real) - inv(t3) * (t2 : Real)"))
  let t3098 = @tactics.exists_tac(@term_syntax.parse_term("inv((t3 : Real)) * (s1 : Real) - inv(t3) * (t1 : Real)"))
  let t3097 = @simp.asm_rewrite_tac(@list.List([]))
  let t3096 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3095 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_ADD_LDISTRIB"), @vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @real.thm("REAL_LT_IMP_NZ"), @vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) == (y : Cart[Real, N]) + ((z : Cart[Real, N]) + op_pct(real_of_num(1), (w : Cart[Real, N])))) == (w == x - (y + z))"))]))
  let t3091 = @term_syntax.parse_term("(op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])(inv((t3 : Real)))")
  let t3094 = @tactics.first_x_assum(fn(x3093 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3092 : @kernel.Thm) => @equal.ap_term(t3091, x3092))(x3093))
  })
  let t3087 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, x3084 => @tactics.mp_tac(x3084)))
  let t3079 = @term_syntax.parse_term("(s2 : Real)")
  let t3080 = @term_syntax.parse_term("(s1 : Real)")
  let t3081 = @term_syntax.parse_term("(t3 : Real)")
  let t3082 = @term_syntax.parse_term("(t2 : Real)")
  let t3083 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t1 : Real)"), t3082, t3081, t3080, t3079]))
  let t3078 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3077 = @simp.rewrite_tac(@list.List([@convex.thm("AFFINE_HULL_2"), @sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t3076 = @simp.asm_simp_tac(@list.List([thm_store.get("AFF_GT_2_1"), @sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _), (b : _)}, {(c : _)}) == (!(c == a) && !(c == b))"))]))
  let t3075 = @simp.asm_simp_tac(@list.List([@misc.thm("HULL_INC"), @sets.thm("IN_INSERT")]))
  let t3074 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Real, 3]) == (v1 : Cart[Real, 3])"))
  let t3073 = @simp.asm_simp_tac(@list.List([@misc.thm("HULL_INC"), @sets.thm("IN_INSERT")]))
  let t3072 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Real, 3]) == (v0 : Cart[Real, 3])"))
  let t3071 = @simp.asm_simp_tac(@list.List([@convex.thm("COLLINEAR_3_IN_AFFINE_HULL")]))
  let t3070 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((s : Bool) && (p : Bool) → (r : Bool)) → p → !(q : Bool) && !r && s → (t : Bool)")))
  let t3069 = @tactics.undisch_tac(@term_syntax.parse_term("collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (x : Cart[Real, 3])})"))
  let t3068 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_EQ_ALT")]))])
  let t3067 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (x : Cart[Real, 3])})"))
  let t3066 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3065 = @class.asm_cases_tac(@term_syntax.parse_term("(v1 : Cart[Real, 3]) == (v0 : Cart[Real, 3])"))
  let t3101 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3065), t3066), t3067), t3068), t3069), t3070), t3071), t3072), t3073), t3074), t3075), t3076), t3077), t3078), t3083), t3087), t3094), t3095), t3096), t3097), t3098), t3099), @tactics.conj_tac), t3100)
  thm_store.set("AZIM_EQ_IMP", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], !collinear({v0, v1, w}) && !collinear({v0, v1, y}) && IN(x, aff_gt({v0, v1}, {y})) → azim(v0, v1, w, x) == azim(v0, v1, w, y)"), t3101))
}

///|
/// AZIM_EQ_0_GE_IMP
fn step_206() -> Unit raise {
  let t3106 = @meson.asm_meson_tac(@list.List([thm_store.get("AZIM_EQ_0_GE_ALT")]))
  let t3105 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_DEGENERATE")]))
  let t3104 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (x : Cart[Real, 3])})"))
  let t3103 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_DEGENERATE")]))
  let t3102 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (w : Cart[Real, 3])})"))
  let t3107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3102), t3103), t3104), t3105), t3106)
  thm_store.set("AZIM_EQ_0_GE_IMP", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], IN(x, aff_ge({v0, v1}, {w})) → azim(v0, v1, w, x) == real_of_num(0)"), t3107))
}

///|
/// REAL_SGN_SIN_AZIM
fn step_207() -> Unit raise {
  let t3185 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LT"), @realax.thm("REAL_MUL_LID")]))
  let t3184 = @simp.gen_rewrite_tac(fn(x3183 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3177 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3178 = @equal.rand_conv(x3177)
      fn(x3179 : @kernel.Term) -> @kernel.Thm raise {
        s3178(x3179)
      }
    })((fn(x3180 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3181 = @equal.land_conv(x3180)
      fn(x3182 : @kernel.Term) -> @kernel.Thm raise {
        s3181(x3182)
      }
    })(x3183))
  }, @list.List([@real.thm("real_sgn")]))
  let t3176 = @simp.rewrite_tac(@list.List([@transcendentals.thm("IM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @real.thm("REAL_SGN_MUL")]))
  let t3175 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_NZ"), @realax.thm("REAL_MUL_LID")]))
  let t3174 = @simp.gen_rewrite_tac(fn(x3173 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3167 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3168 = @equal.rand_conv(x3167)
      fn(x3169 : @kernel.Term) -> @kernel.Thm raise {
        s3168(x3169)
      }
    })((fn(x3170 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3171 = @equal.land_conv(x3170)
      fn(x3172 : @kernel.Term) -> @kernel.Thm raise {
        s3171(x3172)
      }
    })(x3173))
  }, @list.List([@real.thm("real_sgn")]))
  let t3166 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_MUL_CX"), @real.thm("REAL_SGN_MUL")]))
  let t3165 = @simp.gen_rewrite_tac((x3164 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x3161 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3162 = @equal.rand_conv(x3161)
    fn(x3163 : @kernel.Term) -> @kernel.Thm raise {
      s3162(x3163)
    }
  }, x3164), @list.List([@transcendentals.thm("ARG")]))
  let t3160 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_CX"), @transcendentals.thm("ARG_0"), @transcendentals.thm("SIN_0")]))
  let t3159 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t3158 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_DIV_1")]))
  let t3157 = @simp.gen_rewrite_tac(fn(x3156 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3150 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3151 = @equal.rand_conv(x3150)
      fn(x3152 : @kernel.Term) -> @kernel.Thm raise {
        s3151(x3152)
      }
    })((fn(x3153 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3154 = @equal.rand_conv(x3153)
      fn(x3155 : @kernel.Term) -> @kernel.Thm raise {
        s3154(x3155)
      }
    })(x3156))
  }, @list.List([@real.thm("real_sgn")]))
  let t3149 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("IM_DIV_CX"), @real.thm("REAL_SGN_DIV")]))
  let t3147 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (x : Real)"), x3144 => @tactics.assume_tac(x3144)), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac]))
  let t3143 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ARG_0"), @transcendentals.thm("SIN_0"), @complexes.thm("IM_CX"), @real.thm("REAL_SGN_0")]))
  let t3148 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_INV_0"), @complexes.thm("COMPLEX_MUL_RZERO")])), t3143), t3147])
  let t3142 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t3141 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t3140 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3139 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t3137 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t3136 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t3133 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t3134 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (y : Cart[Real, 3]))"), t3133)
  let t3131 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t3132 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (x : Cart[Real, 3]))"), t3131)
  let t3129 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), @cross.thm("cross"), @vectors.thm("VECTOR_3"), @vectors.thm("DOT_3"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @calc_num.thm("ARITH"), @complexes.thm("cnj"), @complexes.thm("complex_mul"), @complexes.thm("RE_DEF"), @complexes.thm("IM_DEF"), @cart.thm("DIMINDEX_2"), @complexes.thm("complex"), @vectors.thm("VECTOR_2"), @vectors.thm("BASIS_COMPONENT")]))
  let t3130 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("REAL_SGN_IM_COMPLEX_DIV")])), @tactics.ap_term_tac), t3129), @calc_rat.real_arith_tac)])
  let t3128 = @tactics.exists_tac(@term_syntax.parse_term("real_sgn(Im(dropout(3, (y : Cart[Real, 3])) / dropout(3, (x : Cart[Real, 3]))))"))
  let t3127 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t3126 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID"), thm_store.get("AZIM_ARG")]))
  let t3125 = @simp.gen_rewrite_tac(fn(x3124 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3118 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3119 = @equal.rand_conv(x3118)
      fn(x3120 : @kernel.Term) -> @kernel.Thm raise {
        s3119(x3120)
      }
    })((fn(x3121 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3122 = @equal.land_conv(x3121)
      fn(x3123 : @kernel.Term) -> @kernel.Thm raise {
        s3122(x3123)
      }
    })(x3124))
  }, @list.List([@real.thm("real_sgn")]))
  let t3117 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SGN_MUL")]))
  let t3116 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), @cross.thm("CROSS_LMUL"), @vectors.thm("DOT_LMUL")]))
  let t3115 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3114 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")]))
  let t3113 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @cross.thm("CROSS_LZERO"), @vectors.thm("DOT_LZERO"), @real.thm("REAL_SGN_0"), thm_store.get("AZIM_REFL_ALT"), @transcendentals.thm("SIN_0")]))
  let t3112 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t3111 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t3109 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t3108 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))
  let t3186 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(v : Cart[Real, 3])")), t3108), (x3110 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t3109, x3110)), t3111), t3112), t3113), t3114), t3115), t3116), t3117), t3125), t3126), t3127), t3128), @tactics.conj_tac), t3130), t3132), t3134), t3136), (x3138 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t3137, x3138)), t3139), t3140), @tactics.disch_tac), t3141), t3142), t3148), t3149), t3157), t3158), t3159), t3160), t3165), t3166), t3174), t3175), t3176), t3184), t3185)
  thm_store.set("REAL_SGN_SIN_AZIM", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], real_sgn(sin(azim(v, w, x, y))) == real_sgn(dot(cross(w - v, x - v), y - v))"), t3186))
}

///|
/// AZIM_IN_UPPER_HALFSPACE
fn step_208() -> Unit raise {
  let t3191 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_SGN_SIN_AZIM")]))
  let t3192 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_SGN_INEQS"))])), t3191)
  let t3190 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_SUB"), @transcendentals.thm("SIN_PI"), @transcendentals.thm("COS_PI"), thm_store.get("azim"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) - pi < pi) == (x < real_of_num(2) * pi)"))]))
  let t3189 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("azim((v : Cart[Real, 3]), (w : Cart[Real, 3]), (x : Cart[Real, 3]), (y : Cart[Real, 3])) - pi"), @transcendentals.thm("SIN_POS_PI")))
  let t3193 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.eq_tac, @simp.simp_tac(@list.List([@transcendentals.thm("SIN_POS_PI_LE"), thm_store.get("azim")]))), t3189), t3190), @calc_rat.real_arith_tac), t3192])
  let t3188 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0) <= sin(azim((v : Cart[Real, 3]), (w : Cart[Real, 3]), (x : Cart[Real, 3]), (y : Cart[Real, 3])))"))
  let t3187 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t3194 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3187), t3188), @tactics.conj_tac), t3193)
  thm_store.set("AZIM_IN_UPPER_HALFSPACE", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ x : Cart[Real, 3], ∀ y : Cart[Real, 3], (azim(v, w, x, y) <= pi) == (real_of_num(0) <= dot(cross(w - v, x - v), y - v))"), t3194))
}

///|
/// dihV
fn step_209() -> Unit raise {
  thm_store.set("dihV", @pair.new_definition(@term_syntax.parse_term("(dihV : (Cart[Real, _], Cart[Real, _], Cart[Real, _], Cart[Real, _]) -> Real)((w0 : Cart[Real, _]), (w1 : Cart[Real, _]), (w2 : Cart[Real, _]), (w3 : Cart[Real, _])) == LET((va : Cart[Real, _]) => LET_END(LET((vb : Cart[Real, _]) => LET_END(LET((vc : Cart[Real, _]) => LET_END(LET((vap : Cart[Real, _]) => LET_END(LET((vbp : Cart[Real, _]) => LET_END(arcV(vec(0), vap, vbp)), vector_sub(op_pct(dot(vc, vc), vb), op_pct(dot(vb, vc), vc)))), vector_sub(op_pct(dot(vc, vc), va), op_pct(dot(va, vc), vc)))), vector_sub(w1, w0))), vector_sub(w3, w0))), vector_sub(w2, w0))")))
}

///|
/// DIHV
fn step_210() -> Unit raise {
  let t3195 = @simp.rewrite_tac(@list.List([thm_store.get("dihV"), thm_store.get("ARCV_ANGLE")]))
  thm_store.set("DIHV", @tactics.prove(@term_syntax.parse_term("dihV((w0 : Cart[Real, N]), (w1 : Cart[Real, N]), (w2 : Cart[Real, N]), (w3 : Cart[Real, N])) == LET((va : Cart[Real, N]) => LET_END(LET((vb : Cart[Real, N]) => LET_END(LET((vc : Cart[Real, N]) => LET_END(LET((vap : Cart[Real, N]) => LET_END(LET((vbp : Cart[Real, N]) => LET_END(angle((vap, vec(0), vbp))), op_pct(dot(vc, vc), vb) - op_pct(dot(vb, vc), vc))), op_pct(dot(vc, vc), va) - op_pct(dot(va, vc), vc))), w1 - w0)), w3 - w0)), w2 - w0)"), t3195))
}

///|
/// DIHV_TRANSLATION_EQ
fn step_211() -> Unit raise {
  let t3196 = @simp.rewrite_tac(@list.List([thm_store.get("DIHV"), @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (x : Cart[Real, N]) - (a + (y : Cart[Real, N])) == x - y"))]))
  thm_store.set("DIHV_TRANSLATION_EQ", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ w0 : Cart[Real, N], ∀ w1 : Cart[Real, N], ∀ w2 : Cart[Real, N], ∀ w3 : Cart[Real, N], dihV(a + w0, a + w1, a + w2, a + w3) == dihV(w0, w1, w2, w3)"), t3196))
}

///|
/// Multivariate/flyspeck.ml:3019
fn step_212() -> Unit {
  @vectors.add_translation_invariants(@list.List([thm_store.get("DIHV_TRANSLATION_EQ")]))
}

///|
/// DIHV_LINEAR_IMAGE
fn step_213() -> Unit raise {
  let t3204 = @simp.asm_simp_tac(@list.List([@geom.thm("VECTOR_ANGLE_LINEAR_IMAGE_EQ")]))
  let t3203 = @simp.rewrite_tac(@list.List([@geom.thm("angle"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3201 = @equal.gsym(@vectors.thm("LINEAR_SUB"))
  let t3202 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("LINEAR_CMUL")), t3201]))
  let t3200 = @simp.asm_simp_tac(@list.List([@vectors.thm("PRESERVES_NORM_PRESERVES_DOT")]))
  let t3199 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3198 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("LINEAR_SUB"))]))
  let t3197 = @simp.rewrite_tac(@list.List([thm_store.get("DIHV")]))
  let t3205 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3197), t3198), t3199), t3200), t3202), t3203), t3204)
  thm_store.set("DIHV_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ w0 : Cart[Real, M], ∀ w1 : Cart[Real, M], ∀ w2 : Cart[Real, M], ∀ w3 : Cart[Real, M], linear(f) && (∀ x : Cart[Real, M], norm(f(x)) == norm(x)) → dihV(f(w0), f(w1), f(w2), f(w3)) == dihV(w0, w1, w2, w3)"), t3205))
}

///|
/// Multivariate/flyspeck.ml:3033
fn step_214() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("DIHV_LINEAR_IMAGE")]))
}

///|
/// DIHV_SPECIAL_SCALE
fn step_215() -> Unit raise {
  let t3212 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_ENTIRE")]))
  let t3211 = @simp.rewrite_tac(@list.List([@geom.thm("VECTOR_ANGLE_LMUL"), @geom.thm("VECTOR_ANGLE_RMUL")]))
  let t3210 = @simp.rewrite_tac(@list.List([@geom.thm("angle"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3209 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct((a : Real), op_pct(a, (x : Cart[Real, N]))) - op_pct(a, op_pct((b : Real), op_pct(a, (y : Cart[Real, N])))) == op_pct(a * a, x - op_pct(b, y))"))]))
  let t3208 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LMUL"), @vectors.thm("DOT_RMUL"), @equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t3207 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3206 = @simp.rewrite_tac(@list.List([thm_store.get("DIHV"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3213 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3206), t3207), t3208), t3209), t3210), t3211), t3212)
  thm_store.set("DIHV_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ v : Cart[Real, N], ∀ w1 : Cart[Real, N], ∀ w2 : Cart[Real, N], !(a == real_of_num(0)) → dihV(vec(0), op_pct(a, v), w1, w2) == dihV(vec(0), v, w1, w2)"), t3213))
}

///|
/// DIHV_RANGE
fn step_216() -> Unit raise {
  let t3215 = @simp.rewrite_tac(@list.List([@geom.thm("ANGLE_RANGE")]))
  let t3214 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3216 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DIHV")])), t3214), t3215)
  thm_store.set("DIHV_RANGE", @tactics.prove(@term_syntax.parse_term("∀ w0 : Cart[Real, _], ∀ w1 : Cart[Real, _], ∀ w2 : Cart[Real, _], ∀ w3 : Cart[Real, _], real_of_num(0) <= dihV(w0, w1, w2, w3) && dihV(w0, w1, w2, w3) <= pi"), t3216))
}

///|
/// COS_AZIM_DIHV
fn step_217() -> Unit raise {
  let t3296 = @equal.gsym(@transcendentals.thm("COS_ADD"))
  let t3297 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("SIN_NEG")), t3296]))
  let t3295 = @simp.gen_rewrite_tac((x3294 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x3291 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3292 = @equal.land_conv(x3291)
    fn(x3293 : @kernel.Term) -> @kernel.Thm raise {
      s3292(x3293)
    }
  }, x3294), @list.List([@equal.gsym(@transcendentals.thm("COS_NEG"))]))
  let t3290 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (b : Real) + (c : Real) * (d : Real)) == (b - -c * d == a)"))]))
  let t3289 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (r1 : Real) && real_of_num(0) < (r2 : Real) → r1 * r2 * (x : Real) / (r1 * r2) == x"))]))
  let t3288 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(r1 : Real) * (c1 : Real) * ((r2 : Real) * (c2 : Real)) + r1 * (s1 : Real) * (r2 * (s2 : Real)) == r1 * r2 * (c1 * c2 + s1 * s2)"))]))
  let t3287 = @simp.asm_simp_tac(@list.List([@real.thm("POW_2_SQRT"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t3286 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("SIN_CIRCLE"), @realarith.thm("REAL_MUL_RID"), @real.thm("REAL_POW_EQ_0"), @real.thm("REAL_LT_IMP_NZ")]))
  let t3285 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(r : Real) * (c : Real) * (r * c) + r * (s : Real) * (r * s) == pow(r, 2) * (pow(s, 2) + pow(c, 2))"))]))
  let t3284 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t3283 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t3282 = @simp.rewrite_tac(@list.List([@vectors.thm("VEC_COMPONENT"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t3281 = @simp.rewrite_tac(@list.List([@vectors.thm("vector_norm"), @equal.gsym(@vectors.thm("DOT_EQ_0")), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), @vectors.thm("DOT_3")]))
  let t3280 = @simp.rewrite_tac(@list.List([@geom.thm("COS_ANGLE"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3279 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + ((b : Cart[Real, N]) + (c : Cart[Real, N])) - c == a + b"))]))
  let t3278 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_ADD_LID")]))
  let t3277 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t3276 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t3275 = @tactics.disch_then(fn(x3274 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x3274))
  })
  let t3271 = @term_syntax.parse_term("(r2 : Real)")
  let t3272 = @term_syntax.parse_term("(r1 : Real)")
  let t3273 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(psi : Real)"), t3272, t3271]))
  let t3270 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t3269 = @simp.simp_tac(@list.List([thm_store.get("orthonormal"), @vectors.thm("DOT_BASIS_BASIS"), @cross.thm("CROSS_BASIS"), @cart.thm("DIMINDEX_3"), @vectors.thm("NORM_BASIS"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_MUL_LID"), @vectors.thm("BASIS_NONZERO"), @real.thm("REAL_LT_01"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3263 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t3264 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(2)")
  let t3265 = @list.List([@term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(1)"), t3264, t3263])
  let t3268 = @tactics.disch_then(fn(x3267 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3266 : @kernel.Thm) => @bool.specl(t3265, x3266))(x3267))
  })
  let t3258 = @term_syntax.parse_term("(h2 : Real)")
  let t3259 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(h1 : Real)"), t3258]))
  let t3257 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t3256 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x3250 => @tactics.assume_tac(x3250), x3253 => @tactics.mp_tac(x3253))))
  let t3249 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == azim(vec(0), basis(3), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3]))"))
  let t3245 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t3246 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t3247 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t3248 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t3247, t3246, t3245]), thm_store.get("azim")))
  let t3244 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_MUL_LID")]))
  let t3243 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t3242 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3241 = @simp.rewrite_tac(@list.List([thm_store.get("DIHV"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3240 = @tactics.disch_then(fn(x3239 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@bool.conjunct2(x3239))
  })
  let t3237 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t3238 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(w1 : Cart[Real, 3])"), t3237]))
  let t3236 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t3234 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("DIHV_SPECIAL_SCALE"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("COLLINEAR_SPECIAL_SCALE"), thm_store.get("COLLINEAR_BASIS_3")]))
  let t3233 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t3232 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t3231 = @simp.gen_rewrite_tac(fn(x3228 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3229 = @equal.land_conv(x3228)
    fn(x3230 : @kernel.Term) -> @kernel.Thm raise {
      s3229(x3230)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t3227 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t3225 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t3224 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v : Cart[Real, 3])"))
  let t3223 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t3221 = @tactics.pop_assum(x3218 => @tactics.mp_tac(x3218))
  let t3222 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), t3221])
  let t3217 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, 3]) == (v : Cart[Real, 3])"))
  let t3298 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3217), t3222), t3223), t3224), (x3226 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t3225, x3226)), t3227), t3231), t3232), t3233), t3234), @tactics.disch_tac), t3236), t3238), t3240), t3241), t3242), t3243), t3244), t3248), t3249), t3256), t3257), t3259), t3268), t3269), t3270), t3273), t3275), t3276), t3277), t3278), t3279), t3280), t3281), t3282), t3283), t3284), t3285), t3286), t3287), t3288), t3289), t3290), t3295), t3297), @tactics.ap_term_tac), @calc_rat.real_arith_tac)
  thm_store.set("COS_AZIM_DIHV", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], !collinear({v, w, v1}) && !collinear({v, w, v2}) → cos(azim(v, w, v1, v2)) == cos(dihV(v, w, v1, v2))"), t3298))
}

///|
/// AZIM_DIHV_SAME
fn step_218() -> Unit raise {
  let t3300 = @simp.asm_simp_tac(@list.List([thm_store.get("COS_AZIM_DIHV"), thm_store.get("azim"), @realarith.thm("REAL_LT_IMP_LE"), thm_store.get("DIHV_RANGE")]))
  let t3299 = @tactics.match_mp_tac(@transcendentals.thm("COS_INJ_PI"))
  let t3301 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3299), t3300)
  thm_store.set("AZIM_DIHV_SAME", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], !collinear({v, w, v1}) && !collinear({v, w, v2}) && azim(v, w, v1, v2) < pi → azim(v, w, v1, v2) == dihV(v, w, v1, v2)"), t3301))
}

///|
/// AZIM_DIHV_COMPL
fn step_219() -> Unit raise {
  let t3309 = @simp.asm_simp_tac(@list.List([thm_store.get("azim")]))
  let t3308 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(p : Real) <= (x : Real) && x < real_of_num(2) * p → real_of_num(0) <= real_of_num(2) * p - x && real_of_num(2) * p - x <= p")))
  let t3307 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIHV_RANGE")]))
  let t3306 = @simp.asm_simp_tac(@list.List([thm_store.get("COS_AZIM_DIHV"), @calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_MUL_LID")]))
  let t3305 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3304 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_SUB"), @transcendentals.thm("SIN_NPI"), @transcendentals.thm("COS_NPI"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t3303 = @tactics.match_mp_tac(@transcendentals.thm("COS_INJ_PI"))
  let t3302 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == real_of_num(2) * pi - (y : Real)) == (y == real_of_num(2) * pi - x)"))]))
  let t3310 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3302), t3303), t3304), t3305), t3306), t3307), t3308), t3309)
  thm_store.set("AZIM_DIHV_COMPL", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], !collinear({v, w, v1}) && !collinear({v, w, v2}) && pi <= azim(v, w, v1, v2) → azim(v, w, v1, v2) == real_of_num(2) * pi - dihV(v, w, v1, v2)"), t3310))
}

///|
/// AZIM_DIVH
fn step_220() -> Unit raise {
  let t3312 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_DIHV_SAME"), thm_store.get("AZIM_DIHV_COMPL")]))
  let t3311 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@realarith.thm("REAL_NOT_LT")])))
  let t3313 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t3311), t3312)
  thm_store.set("AZIM_DIVH", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], !collinear({v, w, v1}) && !collinear({v, w, v2}) → azim(v, w, v1, v2) == (if azim(v, w, v1, v2) < pi { dihV(v, w, v1, v2) } else { real_of_num(2) * pi - dihV(v, w, v1, v2) })"), t3313))
}

///|
/// AZIM_DIHV_EQ_0
fn step_221() -> Unit raise {
  let t3334 = @simp.asm_rewrite_tac(@list.List([thm_store.get("azim")]))
  let t3333 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < real_of_num(2) * pi && !(a < pi) → (a == real_of_num(0)) == (real_of_num(2) * pi - a == real_of_num(0))")))
  let t3332 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) * (p : Real) - (real_of_num(2) * p - (a : Real)) == real_of_num(0)) == (a == real_of_num(0))"))]))
  let t3331 = @tactics.disch_then(x3328 => @tactics.subst1_tac(x3328))
  let t3327 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (p : Real) - (b : Real)) == (b == p - a)"))]))
  let t3326 = @simp.asm_simp_tac(@list.List([]))
  let t3325 = @simp.asm_rewrite_tac(@list.List([]))
  let t3318 = @drule.part_match(fn(x3317 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3317))
  }, thm_store.get("AZIM_DIVH"))
  let t3335 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x3324 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3323 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3321 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x3320 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x3319 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t3318(x3319))
          })(@equal.lhs(x3320))
        })(@equal.lhs(x3321))
      })((fn(x3322 : @tactics.Goal) -> @kernel.Term {
        x3322.1
      })(x3323))
    })(x3324)(x3324)
  }), t3325), @class.cond_cases_tac), t3326), t3327), t3331), t3332), t3333), t3334)
  thm_store.set("AZIM_DIHV_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) → (azim(v0, v1, w1, w2) == real_of_num(0)) == (dihV(v0, v1, w1, w2) == real_of_num(0))"), t3335))
}

///|
/// AZIM_DIHV_EQ_PI
fn step_222() -> Unit raise {
  let t3347 = @simp.asm_rewrite_tac(@list.List([]))
  let t3340 = @drule.part_match(fn(x3339 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3339))
  }, thm_store.get("AZIM_DIVH"))
  let t3348 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x3346 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3345 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3343 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x3342 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x3341 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t3340(x3341))
          })(@equal.lhs(x3342))
        })(@equal.lhs(x3343))
      })((fn(x3344 : @tactics.Goal) -> @kernel.Term {
        x3344.1
      })(x3345))
    })(x3346)(x3346)
  }), t3347), @calc_rat.real_arith_tac)
  thm_store.set("AZIM_DIHV_EQ_PI", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) → (azim(v0, v1, w1, w2) == pi) == (dihV(v0, v1, w1, w2) == pi)"), t3348))
}

///|
/// AZIM_EQ_0_PI_EQ_COPLANAR
fn step_223() -> Unit raise {
  let t3388 = @tactics.conv_tac(@calc_rat.real_ring)
  let t3387 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_2"), @cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @cart.thm("DIMINDEX_2"), @vectors.thm("VEC_COMPONENT"), @vectors.thm("VECTOR_SUB_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t3386 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_CAUCHY_SCHWARZ_EQUAL"))]))
  let t3384 = @tactics.disch_then(fn(x3383 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x3383))
  })
  let t3385 = @list.List([@tactics.repeat_tac(@tactics.pop_assum(x3377 => @tactics.mp_tac(x3377))), t3384])
  let t3372 = @drule.part_match(fn(x3371 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x3371))
  }, @geom.thm("COLLINEAR_VECTOR_ANGLE"))
  let t3367 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3366 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))
  let t3365 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 2])"))
  let t3364 = @simp.rewrite_tac(@list.List([@geom.thm("angle"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3363 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t3361 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3360 = @simp.rewrite_tac(@list.List([thm_store.get("DIHV")]))
  let t3359 = @simp.simp_tac(@list.List([thm_store.get("AZIM_DIHV_EQ_0"), thm_store.get("AZIM_DIHV_EQ_PI")]))
  let t3358 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_SUBSET"), @sets.thm("IN_ELIM_THM"), @theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM"), @sets.thm("EMPTY_SUBSET")]))
  let t3357 = geom_horizontal_plane_tac(@term_syntax.parse_term("(p : (Cart[Real, 3]) -> Bool)"))
  let t3352 = @term_syntax.parse_term("(p : (Cart[Real, 3]) -> Bool)")
  let t3353 = @term_syntax.parse_term("(v3 : Cart[Real, 3])")
  let t3354 = @term_syntax.parse_term("(v2 : Cart[Real, 3])")
  let t3355 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t3356 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t3355, t3354, t3353, t3352]))
  let t3351 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3350 = @simp.simp_tac(@list.List([@equal.gsym(@theorems.thm("IMP_CONJ_ALT")), thm_store.get("COPLANAR"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t3349 = @simp.rewrite_tac(@list.List([thm_store.get("AZIM_EQ_0_PI_IMP_COPLANAR")]))
  let t3389 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) == (b : Bool)) == ((a → b) && (b → a))"))])), t3349), t3350), t3351), t3356), t3357), t3358), t3359), t3360), t3361), t3363), pad2d3d_tac), t3364), t3365), t3366), t3367), fn(x3376 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3375 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3373 : @kernel.Term) -> @tactics.Tactic raise {
        @tactics.mp_tac(t3372(x3373))
      })((fn(x3374 : @tactics.Goal) -> @kernel.Term {
        x3374.1
      })(x3375))
    })(x3376)(x3376)
  }), @tactics.ants_tac), t3385), t3386), t3387), t3388)
  thm_store.set("AZIM_EQ_0_PI_EQ_COPLANAR", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) → (azim(v0, v1, w1, w2) == real_of_num(0) || azim(v0, v1, w1, w2) == pi) == coplanar({v0, v1, w1, w2})"), t3389))
}

///|
/// DIHV_EQ_0_PI_EQ_COPLANAR
fn step_224() -> Unit raise {
  let t3390 = @equal.gsym(thm_store.get("AZIM_DIHV_EQ_PI"))
  let t3391 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("AZIM_DIHV_EQ_0")), t3390, thm_store.get("AZIM_EQ_0_PI_EQ_COPLANAR")]))
  thm_store.set("DIHV_EQ_0_PI_EQ_COPLANAR", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) → (dihV(v0, v1, w1, w2) == real_of_num(0) || dihV(v0, v1, w1, w2) == pi) == coplanar({v0, v1, w1, w2})"), t3391))
}

///|
/// DIHV_SYM
fn step_225() -> Unit raise {
  let t3394 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_SYM"), @geom.thm("ANGLE_SYM")]))
  let t3393 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3392 = @simp.rewrite_tac(@list.List([thm_store.get("DIHV")]))
  let t3395 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3392), t3393), t3394)
  thm_store.set("DIHV_SYM", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, N], ∀ v1 : Cart[Real, N], ∀ v2 : Cart[Real, N], ∀ v3 : Cart[Real, N], dihV(v0, v1, v3, v2) == dihV(v0, v1, v2, v3)"), t3395))
}

///|
/// DIHV_NEG
fn step_226() -> Unit raise {
  let t3400 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @geom.thm("VECTOR_ANGLE_NEG2")]))
  let t3399 = @simp.rewrite_tac(@list.List([@geom.thm("angle"), @vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) - -(b : Cart[Real, N]) == -(a - b)"))]))
  let t3398 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RNEG")]))
  let t3397 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_RNEG"), @vectors.thm("DOT_LNEG"), @calc_int.thm("REAL_NEG_NEG")]))
  let t3396 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3401 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DIHV"), @vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) - -(b : Cart[Real, N]) == -(a - b)"))])), t3396), t3397), t3398), t3399), t3400)
  thm_store.set("DIHV_NEG", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, _], ∀ v1 : Cart[Real, _], ∀ v2 : Cart[Real, _], ∀ v3 : Cart[Real, _], dihV(vector_neg(v0), vector_neg(v1), vector_neg(v2), vector_neg(v3)) == dihV(v0, v1, v2, v3)"), t3401))
}

///|
/// DIHV_NEG_0
fn step_227() -> Unit raise {
  let t3406 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_NEG_0")]))
  let t3405 = @simp.gen_rewrite_tac(fn(x3402 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3403 = @equal.rand_conv(x3402)
    fn(x3404 : @kernel.Term) -> @kernel.Thm raise {
      s3403(x3404)
    }
  }, @list.List([@equal.gsym(thm_store.get("DIHV_NEG"))]))
  let t3407 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3405), t3406)
  thm_store.set("DIHV_NEG_0", @tactics.prove(@term_syntax.parse_term("∀ v1 : Cart[Real, _], ∀ v2 : Cart[Real, _], ∀ v3 : Cart[Real, _], dihV(vec(0), vector_neg(v1), vector_neg(v2), vector_neg(v3)) == dihV(vec(0), v1, v2, v3)"), t3407))
}

///|
/// DIHV_ARCV
fn step_228() -> Unit raise {
  let t3413 = @simp.simp_tac(@list.List([@vectors.thm("DOT_POS_LE"), @vectors.thm("DOT_EQ_0")]))
  let t3412 = @simp.rewrite_tac(@list.List([@geom.thm("VECTOR_ANGLE_LMUL"), @geom.thm("VECTOR_ANGLE_RMUL")]))
  let t3411 = @simp.rewrite_tac(@list.List([thm_store.get("ARCV_ANGLE"), @geom.thm("angle"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3410 = @simp.simp_tac(@list.List([@vectors.thm("DOT_SYM"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3409 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3408 = @simp.rewrite_tac(@list.List([thm_store.get("dihV"), @vectors.thm("orthogonal"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3414 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(u : Cart[Real, N])")), t3408), t3409), t3410), t3411), t3412), t3413)
  thm_store.set("DIHV_ARCV", @tactics.prove(@term_syntax.parse_term("∀ e : Cart[Real, N], ∀ u : Cart[Real, N], ∀ v : Cart[Real, N], ∀ w : Cart[Real, N], orthogonal(e - u, v - u) && orthogonal(e - u, w - u) && !(e == u) → dihV(u, e, v, w) == arcV(u, v, w)"), t3414))
}

///|
/// AZIM_DIHV_SAME_STRONG
fn step_229() -> Unit raise {
  let t3415 = @meson.meson_tac(@list.List([thm_store.get("AZIM_DIHV_SAME"), thm_store.get("AZIM_DIHV_EQ_PI")]))
  let t3416 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")])), t3415)
  thm_store.set("AZIM_DIHV_SAME_STRONG", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], !collinear({v, w, v1}) && !collinear({v, w, v2}) && azim(v, w, v1, v2) <= pi → azim(v, w, v1, v2) == dihV(v, w, v1, v2)"), t3416))
}

///|
/// AZIM_ARCV
fn step_230() -> Unit raise {
  let t3421 = @simp.asm_rewrite_tac(@list.List([]))
  let t3420 = @tactics.match_mp_tac(thm_store.get("AZIM_DIHV_SAME_STRONG"))
  let t3419 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("DIHV_ARCV"))]))
  let t3418 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3417 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Cart[Real, 3]) == (e : Cart[Real, 3])"))
  let t3422 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3417), t3418), @tactics.strip_tac), t3419), t3420), t3421)
  thm_store.set("AZIM_ARCV", @tactics.prove(@term_syntax.parse_term("∀ e : Cart[Real, 3], ∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], orthogonal(e - u, v - u) && orthogonal(e - u, w - u) && !collinear({u, e, v}) && !collinear({u, e, w}) && azim(u, e, v, w) <= pi → azim(u, e, v, w) == arcV(u, v, w)"), t3422))
}

///|
/// COLLINEAR_AZIM_0_OR_PI
fn step_231() -> Unit raise {
  let t3429 = @meson.asm_meson_tac(@list.List([thm_store.get("NOT_COPLANAR_NOT_COLLINEAR")]))
  let t3428 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(u : _), (e : _), (v : _), (w : _)} == {u, v, w, e}"))]))
  let t3427 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_EQ_0_PI_EQ_COPLANAR")]))
  let t3426 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_DEGENERATE")]))
  let t3425 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(u : Cart[Real, 3]), (e : Cart[Real, 3]), (w : Cart[Real, 3])})"))
  let t3424 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_DEGENERATE")]))
  let t3423 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(u : Cart[Real, 3]), (e : Cart[Real, 3]), (v : Cart[Real, 3])})"))
  let t3430 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3423), t3424), t3425), t3426), t3427), t3428), t3429)
  thm_store.set("COLLINEAR_AZIM_0_OR_PI", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, 3], ∀ e : Cart[Real, 3], ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], collinear({u, v, w}) → azim(u, e, v, w) == real_of_num(0) || azim(u, e, v, w) == pi"), t3430))
}

///|
/// REAL_CONTINUOUS_WITHIN_DIHV_COMPOSE
fn step_232() -> Unit raise {
  let t3440 = @simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_LIFT_DOT2"), @trivia.thm("o_DEF"), @topology.thm("CONTINUOUS_SUB")]))
  let t3439 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t3438 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_MUL"))
  let t3437 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_SUB"))
  let t3436 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_EQ"), @equal.gsym(@vectors.thm("COLLINEAR_3_DOT_MULTIPLES"))]))
  let t3435 = @tactics.match_mp_tac(@geom.thm("CONTINUOUS_WITHIN_CX_VECTOR_ANGLE_COMPOSE"))
  let t3434 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))
  let t3433 = @simp.rewrite_tac(@list.List([thm_store.get("ARCV_ANGLE"), @geom.thm("angle"), @realanalysis.thm("REAL_CONTINUOUS_CONTINUOUS"), @trivia.thm("o_DEF")]))
  let t3432 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3431 = @simp.rewrite_tac(@list.List([thm_store.get("dihV")]))
  let t3441 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3431), t3432), t3433), t3434), t3435), t3436), @tactics.conj_tac), t3437), @tactics.conj_tac), t3438), t3439), t3440)
  thm_store.set("REAL_CONTINUOUS_WITHIN_DIHV_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ h : (Cart[Real, M]) -> Cart[Real, N], ∀ k : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, !collinear({f(x), g(x), h(x)}) && !collinear({f(x), g(x), k(x)}) && continuous(f, within(at(x), s)) && continuous(g, within(at(x), s)) && continuous(h, within(at(x), s)) && continuous(k, within(at(x), s)) → real_continuous((x : Cart[Real, M]) => dihV(f(x), g(x), h(x), k(x)), within(at(x), s))"), t3441))
}

///|
/// REAL_CONTINUOUS_AT_DIHV_COMPOSE
fn step_233() -> Unit raise {
  let t3442 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_CONTINUOUS_WITHIN_DIHV_COMPOSE")]))
  let t3443 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t3442)
  thm_store.set("REAL_CONTINUOUS_AT_DIHV_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ h : (Cart[Real, M]) -> Cart[Real, N], ∀ k : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], !collinear({f(x), g(x), h(x)}) && !collinear({f(x), g(x), k(x)}) && continuous(f, at(x)) && continuous(g, at(x)) && continuous(h, at(x)) && continuous(k, at(x)) → real_continuous((x : Cart[Real, M]) => dihV(f(x), g(x), h(x), k(x)), at(x))"), t3443))
}

///|
/// REAL_CONTINUOUS_WITHINREAL_DIHV_COMPOSE
fn step_234() -> Unit raise {
  let t3444 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), thm_store.get("REAL_CONTINUOUS_WITHIN_DIHV_COMPOSE"), @vectors.thm("LIFT_DROP")]))
  let t3445 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("CONTINUOUS_CONTINUOUS_WITHINREAL"), @realanalysis.thm("REAL_CONTINUOUS_REAL_CONTINUOUS_WITHINREAL")])), t3444)
  thm_store.set("REAL_CONTINUOUS_WITHINREAL_DIHV_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, N], ∀ g : (Real) -> Cart[Real, N], ∀ h : (Real) -> Cart[Real, N], ∀ k : (Real) -> Cart[Real, N], ∀ x : Real, ∀ s : (Real) -> Bool, !collinear({f(x), g(x), h(x)}) && !collinear({f(x), g(x), k(x)}) && continuous(f, within(atreal(x), s)) && continuous(g, within(atreal(x), s)) && continuous(h, within(atreal(x), s)) && continuous(k, within(atreal(x), s)) → real_continuous((x : Real) => dihV(f(x), g(x), h(x), k(x)), within(atreal(x), s))"), t3445))
}

///|
/// REAL_CONTINUOUS_ATREAL_DIHV_COMPOSE
fn step_235() -> Unit raise {
  let t3446 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_CONTINUOUS_WITHINREAL_DIHV_COMPOSE")]))
  let t3447 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("WITHINREAL_UNIV"))])), t3446)
  thm_store.set("REAL_CONTINUOUS_ATREAL_DIHV_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, N], ∀ g : (Real) -> Cart[Real, N], ∀ h : (Real) -> Cart[Real, N], ∀ k : (Real) -> Cart[Real, N], ∀ x : Real, !collinear({f(x), g(x), h(x)}) && !collinear({f(x), g(x), k(x)}) && continuous(f, atreal(x)) && continuous(g, atreal(x)) && continuous(h, atreal(x)) && continuous(k, atreal(x)) → real_continuous((x : Real) => dihV(f(x), g(x), h(x), k(x)), atreal(x))"), t3447))
}

///|
/// REAL_CONTINUOUS_AT_DIHV
fn step_236() -> Unit raise {
  let t3485 = @meson.meson_tac(@list.List([@vectors.thm("VECTOR_MUL_LID")]))
  let t3484 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @vectors.thm("DOT_EQ_0")]))
  let t3480 = @term_syntax.parse_term("(op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(inv((dot : (Cart[Real, N], Cart[Real, N]) -> Real)((w : Cart[Real, N]), w)))")
  let t3483 = @tactics.disch_then(fn(x3482 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3481 : @kernel.Thm) => @equal.ap_term(t3480, x3481))(x3482))
  })
  let t3476 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA_ALT")]))
  let t3475 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, N]) == vec(0)"))
  let t3473 = @term_syntax.parse_term("(w : Cart[Real, N])")
  let t3474 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(z : Cart[Real, N])"), t3473]))
  let t3472 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @class.thm("CONTRAPOS_THM"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3471 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v : Cart[Real, N])"))
  let t3470 = @tactics.pop_assum(x3467 => @tactics.mp_tac(x3467))
  let t3466 = @tactics.match_mp_tac(@geom.thm("REAL_CONTINUOUS_WITHIN_VECTOR_ANGLE"))
  let t3465 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @class.thm("ETA_AX")]))
  let t3464 = @simp.rewrite_tac(@list.List([thm_store.get("ARCV_ANGLE"), @geom.thm("angle")]))
  let t3486 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x3461 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3462 = @equal.land_conv(x3461)
    fn(x3463 : @kernel.Term) -> @kernel.Thm raise {
      s3462(x3463)
    }
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))])), t3464), t3465), t3466), t3470), t3471), t3472), t3474), t3475), t3476), t3483), t3484), t3485)
  let t3460 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_CONST"), @trivia.thm("o_DEF"), @topology.thm("CONTINUOUS_SUB"), @topology.thm("CONTINUOUS_AT_ID"), @topology.thm("CONTINUOUS_LIFT_DOT2")]))
  let t3459 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_MUL"))
  let t3487 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_SUB")), @tactics.conj_tac), t3459), t3460), t3486])
  let t3458 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_CONTINUOUS_AT_COMPOSE"))
  let t3457 = @simp.gen_rewrite_tac(fn(x3454 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3455 = @equal.land_conv(x3454)
    fn(x3456 : @kernel.Term) -> @kernel.Thm raise {
      s3455(x3456)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t3453 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t3452 = @simp.rewrite_tac(@list.List([thm_store.get("dihV")]))
  let t3451 = @simp.gen_rewrite_tac(fn(x3448 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3449 = @equal.land_conv(x3448)
    fn(x3450 : @kernel.Term) -> @kernel.Thm raise {
      s3449(x3450)
    }
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t3488 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3451), t3452), t3453), t3457), t3458), @tactics.conj_tac), t3487)
  thm_store.set("REAL_CONTINUOUS_AT_DIHV", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ w : Cart[Real, N], ∀ w1 : Cart[Real, N], ∀ w2 : Cart[Real, N], !collinear({v, w, w2}) → real_continuous(dihV(v, w, w1), at(w2))"), t3488))
}

///|
/// REAL_CONTINUOUS_WITHIN_AZIM_COMPOSE
fn step_237() -> Unit raise {
  let t3499 = @meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_EQ")]))
  let t3500 = @meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_EQ")]))
  let t3498 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3501 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(t : (Cart[Real, M]) -> Bool)")), t3498)
  let t3497 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3502 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)")), t3497), t3501, t3500, t3499])
  let t3496 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3495 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSED_IN_CLOSED")]))
  let t3494 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_UNION_LOCAL"))
  let t3493 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t3492 = @tactics.subgoal_then(@term_syntax.parse_term("(u : (Cart[Real, M]) -> Bool) == UNION(INTER(u, (s : (Cart[Real, M]) -> Bool)), INTER(u, (t : (Cart[Real, M]) -> Bool)))"), x3489 => @tactics.subst1_tac(x3489))
  let t3503 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3492), t3493), t3494), t3495), t3496), t3502)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ t : (Cart[Real, M]) -> Bool, ∀ u : (Cart[Real, M]) -> Bool, ∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ h : (Cart[Real, M]) -> Cart[Real, N], (closed(s) && closed(t)) && UNION(s, t) == UNIV && (continuous_on(g, INTER(u, s)) && continuous_on(h, INTER(u, t))) && (∀ x : Cart[Real, M], IN(x, INTER(u, s)) → g(x) == f(x)) && (∀ x : Cart[Real, M], IN(x, INTER(u, t)) → h(x) == f(x)) → continuous_on(f, u)"), t3503)
  let t3608 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("AZIM_EQ_0_PI_EQ_COPLANAR")), thm_store.get("AZIM_EQ_0_GE_ALT")]))
  let t3605 = @equal.gsym(thm_store.get("COPLANAR_CROSS_DOT"))
  let t3606 = @bool.spec(@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t3605)
  let t3607 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))(t3606)]))
  let t3604 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= real_of_num(0) → (real_of_num(0) <= x) == (x == real_of_num(0))"))]))
  let t3603 = @simp.asm_rewrite_tac(@list.List([thm_store.get("AZIM_IN_UPPER_HALFSPACE"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3602 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= pi → x == pi) → pi <= x")))
  let t3601 = @simp.asm_rewrite_tac(@list.List([]))
  let t3600 = @tactics.match_mp_tac(@equal.gsym(thm_store.get("AZIM_DIHV_COMPL")))
  let t3599 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3596 = @term_syntax.parse_term("(z : Cart[Real, 3])")
  let t3597 = @term_syntax.parse_term("(y : Cart[Real, 3])")
  let t3598 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, 3])"), t3597, t3596]))
  let t3609 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP")])), t3598), t3599), t3600), t3601), t3602), t3603), t3604), t3607), t3608)
  let t3595 = @simp.asm_rewrite_tac(@list.List([thm_store.get("AZIM_IN_UPPER_HALFSPACE"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3594 = @tactics.match_mp_tac(@equal.gsym(thm_store.get("AZIM_DIHV_SAME_STRONG")))
  let t3593 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3590 = @term_syntax.parse_term("(z : Cart[Real, 3])")
  let t3591 = @term_syntax.parse_term("(y : Cart[Real, 3])")
  let t3592 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, 3])"), t3591, t3590]))
  let t3610 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP"), @realax.thm("real_ge")])), t3592), t3593), t3594), t3595), t3609])
  let t3589 = @simp.rewrite_tac(@list.List([@cart.thm("FORALL_PASTECART"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNIV"), @sets.thm("IN_UNION"), @sets.thm("IN_INTER"), @complexes.thm("CX_INJ"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @sets.thm("IN_ELIM_THM"), @class.thm("DE_MORGAN_THM")]))
  let t3587 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_AT_COMPOSE"), @topology.thm("LINEAR_CONTINUOUS_AT"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t3586 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t3585 = @simp.asm_rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @topology.thm("CONTINUOUS_CONST")]))
  let t3584 = @tactics.match_mp_tac(thm_store.get("REAL_CONTINUOUS_AT_DIHV_COMPOSE"))
  let t3583 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("REAL_CONTINUOUS_CONTINUOUS"))]))
  let t3582 = @simp.gen_rewrite_tac(fn(x3579 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3580 = @equal.land_conv(x3579)
    fn(x3581 : @kernel.Term) -> @kernel.Thm raise {
      s3580(x3581)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t3577 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t3578 = @tactics.try_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_SUB")), t3577))
  let t3576 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_SUB")]))
  let t3575 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3572 = @term_syntax.parse_term("(z : Cart[Real, 3])")
  let t3573 = @term_syntax.parse_term("(y : Cart[Real, 3])")
  let t3574 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, 3])"), t3573, t3572]))
  let t3571 = @simp.rewrite_tac(@list.List([@cart.thm("FORALL_PASTECART"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNIV"), @sets.thm("IN_UNION"), @sets.thm("IN_INTER"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @sets.thm("IN_ELIM_THM"), @class.thm("DE_MORGAN_THM")]))
  let t3588 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"))), t3571), t3574), t3575), t3576), t3578), t3582), t3583), t3584), t3585), t3586), t3587), @tactics.all_tac])
  let t3570 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNION"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3568 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_COMPOSE"), @topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t3567 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t3566 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.match_mp_tac(@cross.thm("CONTINUOUS_ON_CROSS")), @tactics.all_tac]))
  let t3565 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_LIFT_DOT2"))
  let t3564 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSED_UNIV"), @topology.thm("CLOSED_HALFSPACE_COMPONENT_GE"), @topology.thm("CLOSED_HALFSPACE_COMPONENT_LE")]))
  let t3569 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@topology.thm("CONTINUOUS_CLOSED_PREIMAGE"))), t3564), t3565), t3566), t3567), t3568), @tactics.all_tac])
  let t3560 = @term_syntax.parse_term("(z : Cart[Real, Finite_sum[3, Finite_sum[3, 3]]]) => Cx(real_of_num(2) * pi - dihV(vec(0), fstcart(z), fstcart(sndcart(z)), sndcart(sndcart(z))))")
  let t3561 = @term_syntax.parse_term("(z : Cart[Real, Finite_sum[3, Finite_sum[3, 3]]]) => Cx(dihV(vec(0), fstcart(z), fstcart(sndcart(z)), sndcart(sndcart(z))))")
  let t3562 = @term_syntax.parse_term("{(z : Cart[Real, Finite_sum[3, Finite_sum[3, 3]]]) | IN(z, UNIV) && IN(lift(dot(cross(fstcart(z), fstcart(sndcart(z))), sndcart(sndcart(z)))), {(x : Cart[Real, Unit]) | op_dollar(x, 1) <= real_of_num(0)})}")
  let t3563 = @tactics.map_every(x3557 => @tactics.exists_tac(x3557), @list.List([@term_syntax.parse_term("{(z : Cart[Real, Finite_sum[3, Finite_sum[3, 3]]]) | IN(z, UNIV) && IN(lift(dot(cross(fstcart(z), fstcart(sndcart(z))), sndcart(sndcart(z)))), {(x : Cart[Real, Unit]) | op_dollar(x, 1) >= real_of_num(0)})}"), t3562, t3561, t3560]))
  let t3611 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(lemma), t3563), @tactics.conj_tac), t3569), @tactics.conj_tac), t3570), @tactics.conj_tac), t3588), t3589), @tactics.conj_tac), t3610)
  let t3556 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_COMPOSE"), @topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t3555 = @tactics.try_tac(@simp.gen_rewrite_tac(fn(x3552 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3553 = @equal.land_conv(x3552)
    fn(x3554 : @kernel.Term) -> @kernel.Thm raise {
      s3553(x3554)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))])))
  let t3548 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_LIFT_DOT2"))
  let t3549 = @tactics.repeat_tac(@tactics.then_tac(@tactics.orelse_tac(@tactics.match_mp_tac(@cross.thm("CONTINUOUS_ON_CROSS")), t3548), @tactics.conj_tac))
  let t3547 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSED_SING"), @vectors.thm("drop"), @topology.thm("CLOSED_UNIV"), @topology.thm("CLOSED_HALFSPACE_COMPONENT_GE")]))
  let t3546 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_CLOSED_PREIMAGE"))
  let t3545 = @tactics.match_mp_tac(@topology.thm("CLOSED_INTER"))
  let t3544 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(z : _) | (f : (_) -> Cart[Real, _])(z) == vec(0) && drop((g : (_) -> Cart[Real, Unit])(z)) >= real_of_num(0)} == INTER({(z : _) | IN(z, UNIV) && IN(f(z), {vec(0)})}, {(z : _) | IN(z, UNIV) && IN(g(z), {(k : Cart[Real, Unit]) | drop(k) >= real_of_num(0)})})"))]))
  let t3550 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([@vectors.thm("LIFT_DROP"), @realax.thm("real_ge")]), @term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (drop(lift(x)) >= real_of_num(0))"))])), t3544), t3545), @tactics.conj_tac), t3546), t3547), t3549)
  let t3543 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_LIFT_DOT2"))
  let t3542 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3541 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t3540 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_MUL"))
  let t3539 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUB"))
  let t3538 = @simp.simp_tac(@list.List([@topology.thm("CLOSED_UNIV"), @topology.thm("CLOSED_SING"), @vectors.thm("LIFT_SUB"), @realarith.thm("REAL_POW_2"), @vectors.thm("LIFT_CMUL")]))
  let t3537 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_CLOSED_PREIMAGE"))
  let t3536 = @simp.simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (f : (_) -> _)(x) == (a : _)} == {(x : _) | IN(x, UNIV) && IN(f(x), {a})}"))]))
  let t3535 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_EQ")), @vectors.thm("LIFT_NUM")]))
  let t3534 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_SUB_0"))]))
  let t3533 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_CAUCHY_SCHWARZ_EQUAL"))]))
  let t3551 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CLOSED_UNION")), @tactics.conj_tac), t3533), t3534), t3535), t3536), t3537), t3538), t3539), @tactics.conj_tac), t3540), t3541), t3542), t3543), @tactics.conj_tac), t3550])
  let t3532 = @tactics.match_mp_tac(@topology.thm("CLOSED_UNION"))
  let t3530 = @simp.rewrite_tac(@list.List([thm_store.get("AFF_GE_2_1_0_SEMIALGEBRAIC"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM"), @class.thm("DE_MORGAN_THM")]))
  let t3531 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, !IN(x, (s : (_) -> Bool)) → IN(x, (t : (_) -> Bool)) == IN(x, (t' : (_) -> Bool))) → UNION(s, t) == UNION(s, t')"))), t3530), @tactics.all_tac])
  let t3529 = @tactics.exists_tac(@term_syntax.parse_term("{(z : Cart[Real, Finite_sum[3, Finite_sum[3, 3]]]) | cross(cross(fstcart(z), fstcart(sndcart(z))), cross(fstcart(z), sndcart(sndcart(z)))) == vec(0) && real_of_num(0) <= dot(cross(fstcart(z), sndcart(sndcart(z))), cross(fstcart(z), fstcart(sndcart(z))))}"))
  let t3528 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("∀ t' : (Cart[Real, _]) -> Bool, UNION((s : (Cart[Real, _]) -> Bool), (t : (Cart[Real, _]) -> Bool)) == UNION(s, t') && closed(UNION(s, t')) → closed(UNION(s, t))")))
  let t3612 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("closed"))])), t3528), t3529), @tactics.conj_tac), t3531), t3532), @tactics.conj_tac), t3551), t3555), t3556), t3611])
  let t3527 = @tactics.match_mp_tac(@meson.meson(@list.List([@topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_AT")]), @term_syntax.parse_term("open((s : (Cart[Real, _]) -> Bool)) && continuous_on((f : (Cart[Real, _]) -> Cart[Real, _]), s) → (∀ z : Cart[Real, _], IN(z, s) → continuous(f, at(z)))")))
  let t3526 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ x : _, !(P : (_) -> Bool)(x) && !(Q : (_) -> Bool)(x) && !(R : (_) -> Bool)(x) → (J : (_) -> Bool)(x)) == (∀ x : _, IN(x, DIFF(UNIV, UNION(UNION({(x : _) | P(x)}, {(x : _) | Q(x)}), {(x : _) | R(x)}))) → J(x))"))]))
  let t3523 = @sets.set_rule(@term_syntax.parse_term("UNION({(a : _)}, {(b : _)}) == {a, b}"))
  let t3524 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, 3]) + (x : Cart[Real, 3]) == (b : Cart[Real, 3]) + x) == (a == b)")), @theorems.thm("UNWIND_THM1"), t3523]))
  let t3522 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@vectors.thm("VECTOR_ADD_SYM")]))(thm_store.get("AFF_GE_TRANSLATION")), @vectors.thm("VECTOR_SUB")]))
  let t3520 = @sets.set_rule(@term_syntax.parse_term("{(a : Cart[Real, 3]) - (b : Cart[Real, 3])} == IMAGE((x : Cart[Real, 3]) => x - b, {a})"))
  let t3521 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_UNION")), t3520]))
  let t3519 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _), (b : _)} == UNION({a}, {b})"))]))
  let t3518 = @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("vec(0) == (f : (Cart[Real, M]) -> Cart[Real, 3])((x : Cart[Real, M])) - f(x)")))
  let t3517 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("INSERT_AC")])), @tactics.all_tac])))
  let t3525 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @equal.gsym(@vectors.thm("COLLINEAR_3"))])), t3517), t3518), t3519), t3521), t3522), t3524)])
  let t3516 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Cart[Real, Finite_sum[3, Finite_sum[3, 3]]], !collinear({vec(0), fstcart(z), fstcart(sndcart(z))}) && !collinear({vec(0), fstcart(z), sndcart(sndcart(z))}) && !IN(sndcart(sndcart(z)), aff_ge({vec(0), fstcart(z)}, {fstcart(sndcart(z))})) → continuous((z : Cart[Real, Finite_sum[3, Finite_sum[3, 3]]]) => Cx(azim(vec(0), fstcart(z), fstcart(sndcart(z)), sndcart(sndcart(z)))), at(z))"), @tactics.match_mp_tac)
  let t3515 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_WITHIN"))
  let t3512 = @simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_PASTECART"), @topology.thm("CONTINUOUS_SUB")]))
  let t3513 = @tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_WITHIN_COMPOSE")), t3512)
  let t3511 = @simp.simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@vectors.thm("VECTOR_ADD_SYM")]))(thm_store.get("AZIM_TRANSLATION")), @vectors.thm("VECTOR_SUB")]))
  let t3510 = @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("vec(0) == (f : (Cart[Real, M]) -> Cart[Real, 3])((y : Cart[Real, M])) - f(y)")))
  let t3509 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, M])"))
  let t3514 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")])), t3509), t3510), t3511), t3513])
  let t3508 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, M]) => Cx(azim((f : (Cart[Real, M]) -> Cart[Real, 3])(x), (g : (Cart[Real, M]) -> Cart[Real, 3])(x), (h : (Cart[Real, M]) -> Cart[Real, 3])(x), (k : (Cart[Real, M]) -> Cart[Real, 3])(x)))) == o((z : Cart[Real, Finite_sum[3, Finite_sum[3, 3]]]) => Cx(azim(vec(0), fstcart(z), fstcart(sndcart(z)), sndcart(sndcart(z)))), (x : Cart[Real, M]) => pastecart(g(x) - f(x), pastecart(h(x) - f(x), k(x) - f(x))))"), x3505 => @tactics.subst1_tac(x3505))
  let t3504 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_CONTINUOUS"), @trivia.thm("o_DEF")]))
  let t3613 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3504), t3508), t3514), t3515), t3516), t3525), t3526), t3527), @tactics.conj_tac), t3612)
  thm_store.set("REAL_CONTINUOUS_WITHIN_AZIM_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, 3], ∀ g : (Cart[Real, M]) -> Cart[Real, 3], ∀ h : (Cart[Real, M]) -> Cart[Real, 3], ∀ k : (Cart[Real, M]) -> Cart[Real, 3], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, !collinear({f(x), g(x), h(x)}) && !collinear({f(x), g(x), k(x)}) && !IN(k(x), aff_ge({f(x), g(x)}, {h(x)})) && continuous(f, within(at(x), s)) && continuous(g, within(at(x), s)) && continuous(h, within(at(x), s)) && continuous(k, within(at(x), s)) → real_continuous((x : Cart[Real, M]) => azim(f(x), g(x), h(x), k(x)), within(at(x), s))"), t3613))
}

///|
/// REAL_CONTINUOUS_AT_AZIM_COMPOSE
fn step_238() -> Unit raise {
  let t3614 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_CONTINUOUS_WITHIN_AZIM_COMPOSE")]))
  let t3615 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t3614)
  thm_store.set("REAL_CONTINUOUS_AT_AZIM_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, 3], ∀ g : (Cart[Real, M]) -> Cart[Real, 3], ∀ h : (Cart[Real, M]) -> Cart[Real, 3], ∀ k : (Cart[Real, M]) -> Cart[Real, 3], ∀ x : Cart[Real, M], !collinear({f(x), g(x), h(x)}) && !collinear({f(x), g(x), k(x)}) && !IN(k(x), aff_ge({f(x), g(x)}, {h(x)})) && continuous(f, at(x)) && continuous(g, at(x)) && continuous(h, at(x)) && continuous(k, at(x)) → real_continuous((x : Cart[Real, M]) => azim(f(x), g(x), h(x), k(x)), at(x))"), t3615))
}

///|
/// REAL_CONTINUOUS_WITHINREAL_AZIM_COMPOSE
fn step_239() -> Unit raise {
  let t3616 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), thm_store.get("REAL_CONTINUOUS_WITHIN_AZIM_COMPOSE"), @vectors.thm("LIFT_DROP")]))
  let t3617 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("CONTINUOUS_CONTINUOUS_WITHINREAL"), @realanalysis.thm("REAL_CONTINUOUS_REAL_CONTINUOUS_WITHINREAL")])), t3616)
  thm_store.set("REAL_CONTINUOUS_WITHINREAL_AZIM_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 3], ∀ g : (Real) -> Cart[Real, 3], ∀ h : (Real) -> Cart[Real, 3], ∀ k : (Real) -> Cart[Real, 3], ∀ x : Real, ∀ s : (Real) -> Bool, !collinear({f(x), g(x), h(x)}) && !collinear({f(x), g(x), k(x)}) && !IN(k(x), aff_ge({f(x), g(x)}, {h(x)})) && continuous(f, within(atreal(x), s)) && continuous(g, within(atreal(x), s)) && continuous(h, within(atreal(x), s)) && continuous(k, within(atreal(x), s)) → real_continuous((x : Real) => azim(f(x), g(x), h(x), k(x)), within(atreal(x), s))"), t3617))
}

///|
/// REAL_CONTINUOUS_ATREAL_AZIM_COMPOSE
fn step_240() -> Unit raise {
  let t3618 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_CONTINUOUS_WITHINREAL_AZIM_COMPOSE")]))
  let t3619 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("WITHINREAL_UNIV"))])), t3618)
  thm_store.set("REAL_CONTINUOUS_ATREAL_AZIM_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 3], ∀ g : (Real) -> Cart[Real, 3], ∀ h : (Real) -> Cart[Real, 3], ∀ k : (Real) -> Cart[Real, 3], ∀ x : Real, !collinear({f(x), g(x), h(x)}) && !collinear({f(x), g(x), k(x)}) && !IN(k(x), aff_ge({f(x), g(x)}, {h(x)})) && continuous(f, atreal(x)) && continuous(g, atreal(x)) && continuous(h, atreal(x)) && continuous(k, atreal(x)) → real_continuous((x : Real) => azim(f(x), g(x), h(x), k(x)), atreal(x))"), t3619))
}

///|
/// ZENITH_EXISTS
fn step_241() -> Unit raise {
  let t3651 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t3650 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LSUB"), @vectors.thm("DOT_RMUL"), @vectors.thm("DOT_LMUL")]))
  let t3649 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t3648 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t3647 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((u : Cart[Real, 3]) - (u' : Cart[Real, 3]) == (x : Cart[Real, 3])) == (u' == u - x)"))]))
  let t3646 = @tactics.disch_then(fn(x3645 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x3645))
  })
  let t3641 = @simp.simp_tac(@list.List([@vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @realax.thm("REAL_MUL_LID")]))
  let t3640 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_EQ_MUL_LCANCEL")]))
  let t3639 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (w : Real) → (n : Real) * (abs(w) * (x : Real) * (y : Real)) == w * (n * (x * y))"))]))
  let t3638 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_RMUL"), @vectors.thm("NORM_MUL")]))
  let t3636 = @term_syntax.parse_term("(op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])((w : Real), (basis : (Num) -> Cart[Real, 3])(3))")
  let t3637 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Cart[Real, 3])"), t3636]), @geom.thm("VECTOR_ANGLE")))
  let t3635 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3634 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ")]))
  let t3633 = @simp.rewrite_tac(@list.List([thm_store.get("ARCV_ANGLE"), @geom.thm("angle"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3632 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM2")]))
  let t3631 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_LCANCEL"), @real.thm("REAL_LT_IMP_NZ")]))
  let t3630 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (w : Real) → abs(w) * real_of_num(1) == w"))]))
  let t3629 = @simp.simp_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t3628 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @realarith.thm("REAL_LE_LT")]))
  let t3627 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t3626 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t3624 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t3623 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((u : Cart[Real, 3]) == (u' : Cart[Real, 3]) + (x : Cart[Real, 3])) == (u - u' == x)"))]))
  let t3622 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t3620 = @term_syntax.parse_term("(v : Cart[Real, 3])")
  let t3652 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((u : Cart[Real, 3]) == (v : Cart[Real, 3]) + ((u' : Cart[Real, 3]) + (x : Cart[Real, 3]))) == (u - v == u' + x)"))])), (x3621 : @tactics.Goal) => @determinants.gen_geom_origin_tac(t3620, @list.List(["u'", "e3"]), x3621)), t3622), t3623), (x3625 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t3624, x3625)), t3626), t3627), t3628), @tactics.disch_tac), t3629), t3630), t3631), t3632), t3633), t3634), t3635), t3637), t3638), t3639), t3640), t3641), t3646), t3647), t3648), t3649), t3650), t3651), @calc_rat.real_arith_tac)
  thm_store.set("ZENITH_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], !(u == v) && !(w == v) → (∃ u' : Cart[Real, 3], ∃ r : Real, ∃ phi : Real, ∃ e3 : Cart[Real, 3], phi == arcV(v, u, w) && r == distance((u, v)) && op_pct(distance((w, v)), e3) == w - v && dot(u', e3) == real_of_num(0) && u == v + (u' + op_pct(r * cos(phi), e3)))"), t3652))
}

///|
/// SPHERICAL_COORDINATES
fn step_242() -> Unit raise {
  let t3828 = @simp.asm_simp_tac(@list.List([@complexes.thm("REAL_NORM"), @complexes.thm("real")]))
  let t3827 = @simp.asm_rewrite_tac(@list.List([]))
  let t3826 = @class.asm_cases_tac(@term_syntax.parse_term("Im((d1 : Cart[Real, 2])) == real_of_num(0)"))
  let t3825 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("real")]))
  let t3822 = @simp.gen_rewrite_rule(fn(x3819 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3820 = @equal.rand_conv(x3819)
    fn(x3821 : @kernel.Term) -> @kernel.Thm raise {
      s3820(x3821)
    }
  }, @list.List([@complexes.thm("COMPLEX_EQ")]))
  let t3824 = @tactics.first_x_assum(fn(x3823 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3822(x3823))
  })
  let t3829 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@transcendentals.thm("ARG_EQ_0")])), t3824), t3825), t3826), t3827), t3828), @calc_rat.real_arith_tac)
  let t3815 = @tactics.conv_tac(@complexes.complex_ring)
  let t3814 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("CEXP_EULER"), @transcendentals.thm("CX_SIN"), @transcendentals.thm("CX_COS"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t3813 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @transcendentals.thm("ARG")))
  let t3812 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3830 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_DIV_1"), @complexes.thm("COMPLEX_MUL_LID")])), t3812), t3813), t3814), t3815), t3829])
  let t3811 = @class.asm_cases_tac(@term_syntax.parse_term("(d1 : Cart[Real, 2]) == Cx(real_of_num(1))"))
  let t3810 = @tactics.repeat_tac(@tactics.gen_tac)
  let t3809 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t3808 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_VEC_0")]))
  let t3807 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t3806 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Real) == real_of_num(0)"))
  let t3805 = @simp.gen_rewrite_tac(fn(x3802 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3803 = @equal.land_conv(x3802)
    fn(x3804 : @kernel.Term) -> @kernel.Thm raise {
      s3803(x3804)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t3801 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Real)"))
  let t3799 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t3798 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t3795 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t3796 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (u : Cart[Real, 3]))"), t3795)
  let t3793 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t3794 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (v : Cart[Real, 3]))"), t3793)
  let t3791 = @term_syntax.parse_term("(d1 : Cart[Real, 2])")
  let t3792 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (e1 : Cart[Real, 3]))"), t3791)
  let t3789 = @term_syntax.parse_term("(d2 : Cart[Real, 2])")
  let t3790 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (e2 : Cart[Real, 3]))"), t3789)
  let t3787 = @tactics.conv_tac(@calc_rat.real_ring)
  let t3786 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @cross.thm("cross"), @vectors.thm("VECTOR_3"), @vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @complexes.thm("complex_mul"), @complexes.thm("ii"), @complexes.thm("complex"), @complexes.thm("RE_DEF"), @complexes.thm("IM_DEF"), @vectors.thm("VECTOR_2")]))
  let t3783 = @drule.match_mp(thm_store.get("ORTHONORMAL_CROSS"))
  let t3785 = @tactics.first_assum(fn(x3784 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3783(x3784))
  })
  let t3779 = @simp.asm_simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("!((x : Cart[Real, 2]) == Cx(real_of_num(0))) → ((y : Cart[Real, 2]) / x == ii) == (y == ii * x)"))]))
  let t3778 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ"), @calc_int.thm("REAL_ABS_NUM")]))
  let t3777 = @class.asm_cases_tac(@term_syntax.parse_term("dropout(3, (e1 : Cart[Real, 3])) == Cx(real_of_num(0))"))
  let t3775 = @tactics.conv_tac(@calc_rat.real_ring)
  let t3774 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @vectors.thm("DOT_2"), @cart.thm("DIMINDEX_2"), @vectors.thm("DOT_3")]))
  let t3771 = @simp.gen_rewrite_rule(fn(x3770 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3770
  }, @list.List([thm_store.get("orthonormal")]))
  let t3773 = @tactics.first_x_assum(fn(x3772 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3771(x3772))
  })
  let t3776 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ_1")])), t3773), t3774), t3775), @tactics.all_tac])
  let t3788 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) && (a && b → (c : Bool)) → a && b && c"))), @tactics.conj_tac), t3776), t3777), t3778), t3779), @tactics.disch_tac), t3785), t3786), t3787), @tactics.all_tac])
  let t3766 = @tactics.subgoal_then(@term_syntax.parse_term("(norm : (Cart[Real, 2]) -> Real)((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (e1 : Cart[Real, 3]))) == real_of_num(1) && (norm : (Cart[Real, 2]) -> Real)((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (e2 : Cart[Real, 3]))) == real_of_num(1) && (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, e2) / (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, e1) == ii"), x3763 => @tactics.mp_tac(x3763))
  let t3760 = @simp.gen_rewrite_rule(fn(x3757 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3758 = @equal.rand_conv(x3757)
    fn(x3759 : @kernel.Term) -> @kernel.Thm raise {
      s3758(x3759)
    }
  }, @list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t3762 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x3761 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3760(x3761))
  }))
  let t3751 = @simp.gen_rewrite_rule(fn(x3748 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3749 = @equal.land_conv(x3748)
    fn(x3750 : @kernel.Term) -> @kernel.Thm raise {
      s3749(x3750)
    }
  }, @list.List([thm_store.get("AZIM_ARG")]))
  let t3753 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x3752 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3751(x3752))
  }))
  let t3743 = @tactics.conv_tac(@calc_rat.real_ring)
  let t3742 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t3739 = @simp.gen_rewrite_rule(fn(x3738 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3738
  }, @list.List([thm_store.get("orthonormal")]))
  let t3741 = @tactics.first_x_assum(fn(x3740 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3739(x3740))
  })
  let t3734 = @simp.asm_rewrite_tac(@list.List([]))
  let t3733 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t3732 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3731 = @simp.simp_tac(@list.List([@vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3")]))
  let t3730 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_3"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_3"), @vectors.thm("FORALL_2")]))
  let t3728 = @simp.simp_tac(@list.List([@vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t3727 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), @vectors.thm("DOT_2"), @vectors.thm("DOT_3")]))
  let t3726 = @tactics.undisch_then(@term_syntax.parse_term("norm((v : Cart[Real, 3])) == (r : Real)"), fn(x3725 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x3725))
  })
  let t3721 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_CIRCLE"), @realarith.thm("REAL_MUL_RID")]))
  let t3720 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_MUL"), @equal.gsym(@realax.thm("REAL_ADD_LDISTRIB"))]))
  let t3719 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(x : Real) + pow((a : Real), 2) == (y : Real) + pow((b : Real), 2) → a == b → x == y")))
  let t3718 = @tactics.undisch_tac(@term_syntax.parse_term("op_dollar((v : Cart[Real, 3]), 3) == (r : Real) * cos((phi : Real))"))
  let t3717 = @list.List([@meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_MUL"), @vectors.thm("NORM_POS_LE"), @geom.thm("SIN_VECTOR_ANGLE_POS")])), @tactics.all_tac])
  let t3729 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ_SQUARE")])), @tactics.conj_tac), t3717), t3718), t3719), t3720), t3721), t3726), t3727), t3728), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3744 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(norm : (Cart[Real, 2]) -> Real)((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (v : Cart[Real, 3]))) == (r : Real) * sin((phi : Real))"), x3714 => @tactics.subst1_tac(x3714)), t3729), t3730), t3731), t3732), t3733), t3734), t3741), t3742), t3743)])
  let t3713 = @tactics.subgoal_then(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (v : Cart[Real, 3])) == (op_pct : (Real, Cart[Real, 2]) -> Cart[Real, 2])((norm : (Cart[Real, 2]) -> Real)((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, v)), (op_pct : (Real, Cart[Real, 2]) -> Cart[Real, 2])(cos((theta : Real)), (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (e1 : Cart[Real, 3]))) + (op_pct : (Real, Cart[Real, 2]) -> Cart[Real, 2])(sin(theta), (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (e2 : Cart[Real, 3]))))"), x3710 => @tactics.mp_tac(x3710))
  let t3708 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @cross.thm("CROSS_LZERO"), @vectors.thm("DOT_LZERO"), @realarith.thm("REAL_LT_REFL"), @vectors.thm("DOT_LMUL"), @vectors.thm("DOT_BASIS_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @realarith.thm("REAL_MUL_RID")]))
  let t3707 = @class.asm_cases_tac(@term_syntax.parse_term("(c : Real) == real_of_num(0)"))
  let t3706 = @simp.asm_rewrite_tac(@list.List([thm_store.get("orthonormal"), @vectors.thm("DOT_LZERO"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t3705 = @tactics.undisch_tac(@term_syntax.parse_term("orthonormal((e1 : Cart[Real, 3]), (e2 : Cart[Real, 3]), basis(3))"))
  let t3709 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")])), @tactics.strip_tac), t3705), t3706), t3707), t3708), @tactics.disch_tac])
  let t3704 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t3700 = @term_syntax.parse_term("(e1 : Cart[Real, 3])")
  let t3701 = @term_syntax.parse_term("(u : Cart[Real, 3])")
  let t3702 = @term_syntax.parse_term("(op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])((w : Real), (basis : (Num) -> Cart[Real, 3])(3))")
  let t3703 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t3702, t3701, t3700]), thm_store.get("AZIM_EQ_0_ALT")))
  let t3699 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @realax.thm("REAL_MUL_LID")]))
  let t3697 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t3698 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : Cart[Real, 3])"), t3697]), @geom.thm("VECTOR_ANGLE")))
  let t3696 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3695 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, 3]) == basis(3)"))
  let t3694 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3693 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Cart[Real, 3]) == basis(3)"))
  let t3692 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3691 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, 3]) == vec(0)"))
  let t3690 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3689 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Cart[Real, 3]) == vec(0)"))
  let t3688 = @simp.asm_simp_tac(@list.List([@geom.thm("VECTOR_ANGLE_RMUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t3687 = @simp.rewrite_tac(@list.List([thm_store.get("ARCV_ANGLE"), @geom.thm("angle"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3686 = @simp.asm_rewrite_tac(@list.List([]))
  let t3685 = @class.asm_cases_tac(@term_syntax.parse_term("(e3 : Cart[Real, 3]) == basis(3)"))
  let t3684 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LCANCEL")]))
  let t3683 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (w : Real) → abs(w) * real_of_num(1) == w"))]))
  let t3682 = @simp.simp_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t3681 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t3680 = @tactics.disch_then(fn(x3679 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@equal.gsym(x3679))
  })
  let t3675 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3674 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, 3]) == op_pct((w : Real), basis(3))"))
  let t3673 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3672 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Cart[Real, 3]) == op_pct((w : Real), basis(3))"))
  let t3664 = @term_syntax.parse_term("(theta : Real)")
  let t3665 = @term_syntax.parse_term("(phi : Real)")
  let t3666 = @term_syntax.parse_term("(r : Real)")
  let t3667 = @term_syntax.parse_term("(e3 : Cart[Real, 3])")
  let t3668 = @term_syntax.parse_term("(e2 : Cart[Real, 3])")
  let t3669 = @term_syntax.parse_term("(e1 : Cart[Real, 3])")
  let t3670 = @term_syntax.parse_term("(v : Cart[Real, 3])")
  let t3671 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, 3])"), t3670, t3669, t3668, t3667, t3666, t3665, t3664]))
  let t3663 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")]))
  let t3662 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3661 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t3660 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t3659 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t3657 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t3656 = @simp.rewrite_tac(@list.List([@determinants.translation_invariants(@term_syntax.parse_term("(v : Cart[Real, 3])"))]))
  let t3655 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_RID"), @vectors.thm("VECTOR_ADD_LID")]))
  let t3653 = @term_syntax.parse_term("(v : Cart[Real, 3])")
  let t3831 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((u' : Cart[Real, 3]) == (u : Cart[Real, 3]) + ((v : Cart[Real, 3]) + (w : Cart[Real, 3]))) == (u' - u == v + w)"))])), (x3654 : @tactics.Goal) => @determinants.gen_geom_origin_tac(t3653, @list.List(["e1", "e2", "e3"]), x3654)), t3655), t3656), (x3658 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t3657, x3658)), t3659), t3660), t3661), t3662), t3663), @tactics.disch_tac), t3671), t3672), t3673), t3674), t3675), t3680), t3681), t3682), t3683), t3684), t3685), t3686), t3687), t3688), t3689), t3690), t3691), t3692), t3693), t3694), t3695), t3696), @tactics.strip_tac), t3698), t3699), @tactics.disch_tac), t3703), t3704), @tactics.ants_tac), t3709), t3713), t3744), t3753), t3762), t3766), t3788), t3790), t3792), t3794), t3796), t3798), (x3800 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t3799, x3800)), t3801), t3805), t3806), t3807), t3808), t3809), @tactics.disch_tac), t3810), t3811), t3830)
  thm_store.set("SPHERICAL_COORDINATES", @tactics.prove(@term_syntax.parse_term("∀ u : Cart[Real, 3], ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ u' : Cart[Real, 3], ∀ e1 : Cart[Real, 3], ∀ e2 : Cart[Real, 3], ∀ e3 : Cart[Real, 3], ∀ r : Real, ∀ phi : Real, ∀ theta : Real, !collinear({v, w, u}) && !collinear({v, w, u'}) && orthonormal(e1, e2, e3) && op_pct(distance((w, v)), e3) == w - v && IN(v + e1, aff_gt({v, w}, {u})) && r == distance((v, u')) && phi == arcV(v, u', w) && theta == azim(v, w, u, u') → u' == v + (op_pct(r * (cos(theta) * sin(phi)), e1) + (op_pct(r * (sin(theta) * sin(phi)), e2) + op_pct(r * cos(phi), e3)))"), t3831))
}

///|
/// wedge
fn step_243() -> Unit raise {
  thm_store.set("wedge", @pair.new_definition(@term_syntax.parse_term("(wedge : (Cart[Real, 3], Cart[Real, 3], Cart[Real, 3], Cart[Real, 3], Cart[Real, 3]) -> Bool)((v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) == {(y : Cart[Real, 3]) | !collinear({v0, v1, y}) && real_of_num(0) < azim(v0, v1, w1, y) && azim(v0, v1, w1, y) < azim(v0, v1, w1, w2)}")))
}

///|
/// WEDGE_ALT
fn step_244() -> Unit raise {
  let t3832 = @simp.simp_tac(@list.List([thm_store.get("wedge"), @convex.thm("COLLINEAR_3_AFFINE_HULL")]))
  thm_store.set("WEDGE_ALT", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !(v0 == v1) → wedge(v0, v1, w1, w2) == {(y : Cart[Real, 3]) | !IN(y, hull(affine, {v0, v1})) && real_of_num(0) < azim(v0, v1, w1, y) && azim(v0, v1, w1, y) < azim(v0, v1, w1, w2)}"), t3832))
}

///|
/// WEDGE_TRANSLATION
fn step_245() -> Unit raise {
  let t3838 = @simp.rewrite_tac(@list.List([@determinants.thm("COLLINEAR_TRANSLATION_EQ")]))
  let t3837 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(a : Cart[Real, N]) + (x : Cart[Real, N]), a + (y : Cart[Real, N]), a + (z : Cart[Real, N])} == IMAGE((x : Cart[Real, N]) => a + x, {x, y, z})"))]))
  let t3836 = @simp.rewrite_tac(@list.List([thm_store.get("wedge"), @sets.thm("IN_ELIM_THM"), thm_store.get("AZIM_TRANSLATION")]))
  let t3835 = @list.List([@meson.meson_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, 3]) + ((x : Cart[Real, 3]) - a) == x"))])), @tactics.all_tac])
  let t3834 = @tactics.match_mp_tac(@sets.thm("SURJECTIVE_IMAGE_EQ"))
  let t3833 = @tactics.conv_tac(@equal.sym_conv)
  let t3839 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3833), t3834), @tactics.conj_tac), t3835), t3836), t3837), t3838)
  thm_store.set("WEDGE_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 3], ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], wedge(a + v, a + w, a + w1, a + w2) == IMAGE((x : Cart[Real, 3]) => a + x, wedge(v, w, w1, w2))"), t3839))
}

///|
/// Multivariate/flyspeck.ml:3738
fn step_246() -> Unit {
  @vectors.add_translation_invariants(@list.List([thm_store.get("WEDGE_TRANSLATION")]))
}

///|
/// WEDGE_LINEAR_IMAGE
fn step_247() -> Unit raise {
  let t3847 = @meson.asm_meson_tac(@list.List([@determinants.thm("COLLINEAR_LINEAR_IMAGE_EQ"), @vectors.thm("PRESERVES_NORM_INJECTIVE")]))
  let t3846 = @tactics.subst1_tac(@sets.set_rule(@term_syntax.parse_term("{(f : (Cart[Real, 3]) -> Cart[Real, 3])((v : Cart[Real, 3])), f((w : Cart[Real, 3])), f((y : Cart[Real, 3]))} == IMAGE(f, {v, w, y})")))
  let t3845 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_LINEAR_IMAGE")]))
  let t3844 = @simp.rewrite_tac(@list.List([thm_store.get("wedge"), @sets.thm("IN_ELIM_THM")]))
  let t3843 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 3])"))
  let t3842 = @list.List([@meson.asm_meson_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_SURJECTIVE"), @determinants.thm("ORTHOGONAL_TRANSFORMATION")])), @tactics.all_tac])
  let t3841 = @tactics.match_mp_tac(@sets.thm("SURJECTIVE_IMAGE_EQ"))
  let t3840 = @tactics.conv_tac(@equal.sym_conv)
  let t3848 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3840), t3841), @tactics.conj_tac), t3842), t3843), t3844), @tactics.binop_tac), t3845), t3846), t3847)
  thm_store.set("WEDGE_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 3]) -> Cart[Real, 3], (linear : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Bool)(f) && (∀ x : Cart[Real, 3], (norm : (Cart[Real, 3]) -> Real)(f(x)) == (norm : (Cart[Real, 3]) -> Real)(x)) && (2 <= (dimindex : ((3) -> Bool) -> Num)((UNIV : (3) -> Bool)) → (det : (Cart[Cart[Real, 3], 3]) -> Real)((matrix : ((Cart[Real, 3]) -> Cart[Real, 3]) -> Cart[Cart[Real, 3], 3])(f)) == real_of_num(1)) → (∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], wedge(f(v), f(w), f(w1), f(w2)) == (IMAGE : ((Cart[Real, 3]) -> Cart[Real, 3], (Cart[Real, 3]) -> Bool, Cart[Real, 3]) -> Bool)(f, wedge(v, w, w1, w2)))"), t3848))
}

///|
/// Multivariate/flyspeck.ml:3755
fn step_248() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("WEDGE_LINEAR_IMAGE")]))
}

///|
/// WEDGE_SPECIAL_SCALE
fn step_249() -> Unit raise {
  let t3849 = @simp.simp_tac(@list.List([thm_store.get("wedge"), thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE"), @real.thm("REAL_LT_IMP_NZ")]))
  thm_store.set("WEDGE_SPECIAL_SCALE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ v : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], real_of_num(0) < a && !collinear({vec(0), op_pct(a, v), w1}) && !collinear({vec(0), op_pct(a, v), w2}) → wedge(vec(0), op_pct(a, v), w1, w2) == wedge(vec(0), v, w1, w2)"), t3849))
}

///|
/// WEDGE_DEGENERATE
fn step_250() -> Unit raise {
  let t3851 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL"), @real.thm("REAL_LT_ANTISYM"), @sets.thm("EMPTY_GSPEC")]))
  let t3850 = @simp.simp_tac(@list.List([thm_store.get("AZIM_DEGENERATE")]))
  let t3852 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("wedge")])), t3850), t3851)
  thm_store.set("WEDGE_DEGENERATE", @tactics.prove(@term_syntax.parse_term("(∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], z == w → wedge(z, w, w1, w2) == {}) && (∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], collinear({z, w, w1}) → wedge(z, w, w1, w2) == {}) && (∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], collinear({z, w, w2}) → wedge(z, w, w1, w2) == {})"), t3852))
}

///|
/// AFF_GT_LEMMA
fn step_251() -> Unit raise {
  let t3876 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @real.thm("REAL_LT_IMP_NZ")]))
  let t3875 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_LT_MUL"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t3873 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) / (t1 : Real)"))
  let t3874 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(a : Real) * (t1 : Real)")), t3873])
  let t3872 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : Real)"))(@tactics.strip_assume_tac))
  let t3871 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((y : Cart[Real, N]) - (a : Cart[Real, N]) - (b : Cart[Real, N]) == vec(0)) == (y == a + b)"))]))
  let t3870 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Real)"))
  let t3869 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t3868 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t3867 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t3866 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM2")]))
  let t3865 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : _, ∃ b : _, ∃ c : _, (P : (_, _, _) -> Bool)(a, b, c)) == (∃ b : _, ∃ c : _, ∃ a : _, P(a, b, c))"))]))
  let t3864 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (v : Real) - (v' : Real) - (v'' : Real) == real_of_num(0)) == (v == real_of_num(1) - v' - v'')"))]))
  let t3863 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t3862 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t3861 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t3860 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3859 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3858 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")]))
  let t3857 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @vectors.vector_arith(@term_syntax.parse_term("(vec(0) == op_pct((a : Real), (x : Cart[Real, _]))) == (op_pct(a, x) == vec(0))"))]))
  let t3856 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t3855 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION"), @convex.thm("AFFINE_HULL_FINITE_STEP_GEN"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @realarith.thm("REAL_LT_ADD"), @misc.thm("REAL_HALF"), @sets.thm("FINITE_EMPTY")]))
  let t3854 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((x : _), {(a : _)}) == (a == x)"))]))
  let t3853 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION({(a : _)}, {(b : _), (c : _)}) == {a, b, c}"))]))
  let t3877 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN_ALT"), thm_store.get("aff_gt_def"), thm_store.get("sgn_gt"), @sets.thm("IN_ELIM_THM")])), t3853), t3854), t3855), t3856), t3857), t3858), t3859), t3860), t3861), t3862), t3863), t3864), t3865), t3866), t3867), t3868), @tactics.ap_term_tac), t3869), t3870), t3871), @tactics.eq_tac), t3872), t3874), t3875), t3876)
  thm_store.set("AFF_GT_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ v1 : _, ∀ v2 : Cart[Real, N], real_of_num(0) < (t1 : Real) && !(v2 == vec(0)) → aff_gt({vec(0)}, {op_pct(t1, basis(1)), v2}) == {op_pct((a : Real), basis(1)) + op_pct((b : Real), v2) | real_of_num(0) < a && real_of_num(0) < b}"), t3877))
}

///|
/// WEDGE_LUNE_GT
fn step_252() -> Unit raise {
  let t3878 = @meson.meson_tac(@list.List([]))
  let t3879 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH"), @realarith.thm("REAL_MUL_RID"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @calc_int.thm("REAL_MUL_RZERO"), @theorems.thm("UNWIND_THM1")])), t3878)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ a : _, ∀ x : Cart[Real, 3], (∃ a : Real, x == (op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])(a, (basis : (Num) -> Cart[Real, 3])(3))) == ((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, x) == (vec : (Num) -> Cart[Real, 2])(0))"), t3879)
  let t4111 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (z : Real) → (w : Real) / z * ((b : Real) * z) == b * w"))]))
  let t4110 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_RDIV_EQ"), @real.thm("REAL_LT_MUL")]))
  let t4109 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ATN_MONO_LT_EQ")]))
  let t4108 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(pi / real_of_num(2) - (x : Real) < pi / real_of_num(2) - (y : Real)) == (y < x)"))]))
  let t4107 = @simp.rewrite_tac(@list.List([@complexes.thm("RE"), @realarith.thm("REAL_SUB_LT"), @transcendentals.thm("ATN_BOUNDS")]))
  let t4106 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("ARG_ATAN_UPPERHALF"), @real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_IMP_NZ"), @complexes.thm("IM")]))
  let t4105 = @list.List([@simp.asm_rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("ARG_LT_PI"))])), @tactics.all_tac])
  let t4104 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < Im((z : Cart[Real, 2]))"), x4101 => @tactics.assume_tac(x4101))
  let t4100 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("IM"), @complexes.thm("IM_CX")]))
  let t4099 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE"), @complexes.thm("IM"), @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4098 = @tactics.subgoal_then(@term_syntax.parse_term("Cx((a : Real)) + Cx((b : Real)) * (z : Cart[Real, 2]) == complex((a + b * Re(z), b * Im(z)))"), x4095 => @tactics.subst1_tac(x4095))
  let t4094 = @term_syntax.parse_term("(b : Real)")
  let t4112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Real)"), t4094])), @tactics.strip_tac), t4098), t4099), t4100), t4104), t4105), t4106), t4107), t4108), t4109), t4110), t4111), @calc_rat.asm_real_arith_tac)
  let t4091 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t4090 = @simp.gen_rewrite_tac(fn(x4089 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4083 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4084 = @equal.binop_conv(x4083)
      fn(x4085 : @kernel.Term) -> @kernel.Thm raise {
        s4084(x4085)
      }
    })((fn(x4086 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4087 = @equal.rand_conv(x4086)
      fn(x4088 : @kernel.Term) -> @kernel.Thm raise {
        s4087(x4088)
      }
    })(x4089))
  }, @list.List([@transcendentals.thm("ARG")]))
  let t4082 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_INJ"), @complexes.thm("COMPLEX_NORM_ZERO"), @complexes.complex_field(@term_syntax.parse_term("!((nu : Cart[Real, 2]) == Cx(real_of_num(0))) → ((w : Cart[Real, 2]) == (nw : Cart[Real, 2]) / nu * (u : Cart[Real, 2])) == (nu * w == nw * u)"))]))
  let t4081 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("CX_DIV")]))
  let t4079 = @equal.gsym(@complexes.thm("COMPLEX_ADD_LDISTRIB"))
  let t4080 = @simp.simp_tac(@list.List([@complexes.thm("CX_MUL"), @equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC")), t4079]))
  let t4078 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_DIV"), @complexes.thm("COMPLEX_NORM_NZ"), @realarith.thm("REAL_SUB_LT")]))
  let t4077 = @tactics.exists_tac(@term_syntax.parse_term("norm((w : Cart[Real, 2])) / norm((u : Cart[Real, 2])) * (real_of_num(1) - (t : Real))"))
  let t4076 = @tactics.exists_tac(@term_syntax.parse_term("norm((w : Cart[Real, 2])) / norm((u : Cart[Real, 2])) * (t : Real)"))
  let t4075 = @list.List([@meson.asm_meson_tac(@list.List([@transcendentals.thm("ARG_0"), @realarith.thm("REAL_LT_REFL")])), @tactics.all_tac])
  let t4074 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t4073 = @simp.abbrev_tac(@term_syntax.parse_term("(u : Cart[Real, 2]) == Cx((t : Real)) + Cx(real_of_num(1) - t) * (z : Cart[Real, 2])"))
  let t4072 = @simp.asm_rewrite_tac(@list.List([]))
  let t4071 = @simp.gen_rewrite_tac(fn(x4070 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4064 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4065 = @equal.land_conv(x4064)
      fn(x4066 : @kernel.Term) -> @kernel.Thm raise {
        s4065(x4066)
      }
    })((fn(x4067 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4068 = @equal.once_depth_conv(x4067)
      fn(x4069 : @kernel.Term) -> @kernel.Thm raise {
        s4068(x4069)
      }
    })(x4070))
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t4062 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_REFL")]))
  let t4061 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_RID"), @transcendentals.thm("ARG_NUM")]))
  let t4063 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @complexes.thm("COMPLEX_MUL_LZERO")])), t4061), t4062), @tactics.all_tac])
  let t4060 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(1)"))
  let t4058 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_REFL")]))
  let t4059 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @complexes.thm("COMPLEX_ADD_LID"), @complexes.thm("COMPLEX_MUL_LID")])), t4058), @tactics.all_tac])
  let t4057 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(0)"))
  let t4056 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Real)"))(x4053 => @tactics.mp_tac(x4053)))
  let t4092 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), t4056), t4057), t4059), t4060), t4063), t4071), t4072), t4073), t4074), t4075), @tactics.strip_tac), t4076), t4077), t4078), t4080), t4081), t4082), t4090), t4091)
  let t4048 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("ARG_LE_PI"))]))
  let t4047 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t4046 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LID")]))
  let t4045 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4044 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @complexes.thm("IM_ADD"), @complexes.thm("IM_CX"), @complexes.thm("IM_MUL_CX")]))
  let t4049 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")])), t4044), t4045), t4046), t4047), t4048), @calc_rat.asm_real_arith_tac)
  let t4043 = @meson.asm_meson_tac(@list.List([@transcendentals.thm("ARG_LT_PI"), @real.thm("REAL_LT_IMP_NZ"), @realarith.thm("REAL_LT_TRANS")]))
  let t4042 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_SUB_0")]))
  let t4041 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_CX"), @complexes.thm("IM_MUL_CX"), @realax.thm("REAL_ADD_LID"), @realarith.thm("REAL_ENTIRE")]))
  let t4037 = @term_syntax.parse_term("Im")
  let t4040 = @tactics.disch_then(fn(x4039 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4038 : @kernel.Thm) => @equal.ap_term(t4037, x4038))(x4039))
  })
  let t4032 = @tactics.conv_tac(@complexes.complex_ring)
  let t4033 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL")])), t4032), @tactics.all_tac])
  let t4031 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(1)"))
  let t4050 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.thm("CONTINUOUS_WITHIN_UPPERHALF_ARG")), t4031), t4033), t4040), t4041), t4042), t4043), t4049])
  let t4030 = @tactics.exists_tac(@term_syntax.parse_term("{(z : Cart[Real, 2]) | real_of_num(0) <= Im(z)}"))
  let t4051 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_WITHIN_SUBSET")), t4030), @tactics.conj_tac), t4050)
  let t4027 = @simp.simp_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_SUB"), @realanalysis.thm("REAL_CONTINUOUS_CONST"), @realanalysis.thm("REAL_CONTINUOUS_WITHIN_ID")]))
  let t4026 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("REAL_CONTINUOUS_CONTINUOUS"))]))
  let t4025 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t4024 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t4028 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@canal.thm("CONTINUOUS_COMPLEX_MUL")), t4024), t4025), t4026), t4027)
  let t4023 = @simp.rewrite_tac(@list.List([@trivia.thm("I_DEF"), @realanalysis.thm("REAL_CONTINUOUS_WITHIN_ID")]))
  let t4022 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("REAL_CONTINUOUS_CONTINUOUS"))]))
  let t4029 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x4019 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4020 = @equal.land_conv(x4019)
    fn(x4021 : @kernel.Term) -> @kernel.Thm raise {
      s4020(x4021)
    }
  }, @list.List([@equal.sym(@bool.conjunct2(@bool.spec_all(@trivia.thm("I_O_ID"))))])), t4022), t4023), t4028])
  let t4052 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ADD")), @tactics.conj_tac), t4029), t4051])
  let t4018 = @simp.rewrite_tac(@list.List([]))
  let t4017 = @tactics.match_mp_tac(@realanalysis.thm("CONTINUOUS_WITHINREAL_COMPOSE"))
  let t4016 = @simp.rewrite_tac(@list.List([@trivia.thm("o_ASSOC")]))
  let t4015 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t4014 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t4013 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_CONTINUOUS"), @misc.thm("IN_REAL_INTERVAL")]))
  let t4093 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")])), t4013), t4014), @tactics.strip_tac), t4015), t4016), t4017), t4018), @tactics.conj_tac), t4052), t4092])
  let t4012 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_ADD_RID"), @transcendentals.thm("ARG_NUM"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4011 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @complexes.thm("COMPLEX_ADD_LID"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t4010 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS"), @real.thm("REAL_SUB_REFL"), @complexes.thm("COMPLEX_MUL_LZERO")]))
  let t4006 = @term_syntax.parse_term("Arg((w : Cart[Real, 2]))")
  let t4007 = @term_syntax.parse_term("real_of_num(1)")
  let t4008 = @term_syntax.parse_term("real_of_num(0)")
  let t4009 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(t : Real) => Arg(Cx(t) + Cx(real_of_num(1) - t) * (z : Cart[Real, 2]))"), t4008, t4007, t4006]), @realanalysis.thm("REAL_IVT_DECREASING")))
  let t4113 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])")), @tactics.strip_tac), t4009), t4010), t4011), t4012), @tactics.ants_tac), t4093), t4112])
  let t4005 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_ELIM_THM")]))
  let t4004 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t4003 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4002 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t4001 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t3999 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("COMPLEX_MUL_RID"), @complexes.thm("CX_INJ")]))
  let t3998 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_VEC_0")]))
  let t3997 = @simp.simp_tac(@list.List([thm_store.get("AFF_GT_LEMMA")]))
  let t3996 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t3995 = @class.asm_cases_tac(@term_syntax.parse_term("(v1 : Real) == real_of_num(0)"))
  let t3994 = @simp.gen_rewrite_tac(fn(x3991 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3992 = @equal.land_conv(x3991)
    fn(x3993 : @kernel.Term) -> @kernel.Thm raise {
      s3992(x3993)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t3990 = @tactics.x_gen_tac(@term_syntax.parse_term("(v1 : Real)"))
  let t3988 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t3987 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t3984 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t3985 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w1 : Cart[Real, 3]))"), t3984)
  let t3982 = @term_syntax.parse_term("(v2 : Cart[Real, 2])")
  let t3983 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w2 : Cart[Real, 3]))"), t3982)
  let t3981 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < Arg(dropout(3, (w2 : Cart[Real, 3])) / dropout(3, (w1 : Cart[Real, 3])))"))
  let t3980 = @tactics.undisch_tac(@term_syntax.parse_term("Arg(dropout(3, (w2 : Cart[Real, 3])) / dropout(3, (w1 : Cart[Real, 3]))) < pi"))
  let t3978 = @kernel.assume_rule(@term_syntax.parse_term("!((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w2 : Cart[Real, 3])) == (vec : (Num) -> Cart[Real, 2])(0))"))
  let t3979 = @tactics.mp_tac(@bool.conj(@kernel.assume_rule(@term_syntax.parse_term("!((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w1 : Cart[Real, 3])) == (vec : (Num) -> Cart[Real, 2])(0))")), t3978))
  let t3977 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("{(x : Cart[Real, _]) | (P : (Cart[Real, _]) -> Bool)(x)} == (s : (Cart[Real, _]) -> Bool) → {(y : Cart[Real, _]) | P(dropout(3, y))} == {(y : Cart[Real, _]) | IN(dropout(3, y), s)}")))
  let t3975 = @meson.meson_tac(@list.List([@vectors.thm("VECTOR_ADD_SYM")]))
  let t3974 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t3973 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((y : Cart[Real, 2]) - (a : Cart[Real, 2]) - (b : Cart[Real, 2]) == vec(0)) == (y == a + b)"))]))
  let t3972 = @simp.rewrite_tac(@list.List([@vectors.thm("DROPOUT_SUB"), @vectors.thm("DROPOUT_MUL")]))
  let t3971 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_EXISTS_AND_THM"), lemma]))
  let t3970 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((y : Cart[Real, N]) - (a : Cart[Real, N]) - (b : Cart[Real, N]) - (c : Cart[Real, N]) == vec(0)) == (y - b - c == a)"))]))
  let t3969 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t3968 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : _, ∃ b : _, ∃ c : _, (P : (_, _, _) -> Bool)(a, b, c)) == (∃ c : _, ∃ b : _, ∃ a : _, P(a, b, c))"))]))
  let t3967 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t3966 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : _, ∃ b : _, ∃ c : _, ∃ d : _, (P : (_, _, _, _) -> Bool)(a, b, c, d)) == (∃ b : _, ∃ c : _, ∃ d : _, ∃ a : _, P(a, b, c, d))"))]))
  let t3965 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool)) == (c && d && a && b)"))]))
  let t3964 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) == (x : Real) + (v : Real)) == (v == real_of_num(1) - x)"))]))
  let t3963 = @simp.rewrite_tac(@list.List([@real.thm("REAL_EQ_SUB_RADD"), @theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t3962 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3961 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t3960 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION"), @convex.thm("AFFINE_HULL_FINITE_STEP_GEN"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @realarith.thm("REAL_LT_ADD"), @misc.thm("REAL_HALF"), @sets.thm("FINITE_EMPTY")]))
  let t3959 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((x : _), {(a : _)}) == (a == x)"))]))
  let t3958 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION({(a : _)}, {(b : _), (c : _)}) == {a, b, c}"))]))
  let t3976 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN_ALT"), thm_store.get("aff_gt_def"), thm_store.get("sgn_gt"), @sets.thm("IN_ELIM_THM")])), t3958), t3959), t3960), t3961), t3962), t3963), t3964), t3965), t3966), t3967), t3968), t3969), t3970), t3971), t3972), t3973), t3974), t3975)])
  let t3957 = @tactics.exists_tac(@term_syntax.parse_term("{(y : Cart[Real, 3]) | (IN : (Cart[Real, 2], (Cart[Real, 2]) -> Bool) -> Bool)((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, y), (aff_gt : ((Cart[Real, 2]) -> Bool, (Cart[Real, 2]) -> Bool, Cart[Real, 2]) -> Bool)({(vec : (Num) -> Cart[Real, 2])(0)}, {(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w1 : Cart[Real, 3])), (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w2 : Cart[Real, 3]))}))}"))
  let t3956 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t3955 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3954 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t3953 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION"), @convex.thm("AFFINE_HULL_FINITE_STEP_GEN"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @realarith.thm("REAL_LT_ADD"), @misc.thm("REAL_HALF"), @sets.thm("FINITE_EMPTY")]))
  let t3952 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((x : _), {(a : _)}) == (a == x)"))]))
  let t3951 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION({(a : _), (b : _)}, {(c : _), (d : _)}) == {a, b, d, c}"))]))
  let t3950 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN_ALT"), thm_store.get("aff_gt_def"), thm_store.get("sgn_gt"), @sets.thm("IN_ELIM_THM")]))
  let t3948 = @tactics.disch_then(x3945 => @tactics.subst1_tac(x3945))
  let t3944 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DROPOUT_BASIS_3"), @vectors.thm("DROPOUT_0"), @vectors.thm("DROPOUT_MUL"), @vectors.thm("VECTOR_MUL_RZERO")]))
  let t3943 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x3942 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3941 : @kernel.Thm) => @lib.check(fn(x3940 : @kernel.Thm) -> Bool {
      (fn(x3938 : @kernel.Term) -> Bool {
        @basics.is_neg(x3938)
      })((fn(x3939 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x3939)
      })(x3940))
    }, x3941))(x3942))
  }))
  let t3934 = @tactics.disch_then(@tactics.disj_cases_then(fn(x3933 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst_all_tac(@equal.sym(x3933))
  }))
  let t3949 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")])), t3934), t3943), t3944), t3948])
  let t3928 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DROPOUT_BASIS_3"), @vectors.thm("DROPOUT_0"), @vectors.thm("DROPOUT_MUL"), @vectors.thm("VECTOR_MUL_RZERO")]))
  let t3927 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x3926 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3925 : @kernel.Thm) => @lib.check(fn(x3924 : @kernel.Thm) -> Bool {
      (fn(x3922 : @kernel.Term) -> Bool {
        @basics.is_neg(x3922)
      })((fn(x3923 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x3923)
      })(x3924))
    }, x3925))(x3926))
  }))
  let t3929 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3927), t3928), @tactics.all_tac])
  let t3918 = @tactics.subgoal_then(@term_syntax.parse_term("!((w1 : Cart[Real, 3]) == vec(0)) && !((w2 : Cart[Real, 3]) == vec(0)) && !(w1 == basis(3)) && !(w2 == basis(3))"), @tactics.strip_assume_tac)
  let t3912 = @drule.part_match(fn(x3911 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3911))
  }, thm_store.get("AFF_GT_SPECIAL_SCALE"))
  let t3907 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t3906 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("COLLINEAR_BASIS_3")])))
  let t3905 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t3904 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_ARG")]))
  let t3903 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) && (b : Bool) && (c : Bool)) == !(!a → !(b && c))"))]))
  let t3902 = @tactics.replicate_tac(2, @tactics.disch_then(@tactics.conjuncts_then2(x3896 => @tactics.assume_tac(x3896), x3899 => @tactics.mp_tac(x3899))))
  let t3894 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t3895 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(w1 : Cart[Real, 3])"), t3894]))
  let t3893 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t3891 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t3890 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t3889 = @simp.asm_rewrite_tac(@list.List([]))
  let t3888 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t3887 = @simp.gen_rewrite_tac(fn(x3884 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3885 = @equal.land_conv(x3884)
    fn(x3886 : @kernel.Term) -> @kernel.Thm raise {
      s3885(x3886)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t3883 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t3881 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t3880 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])"))
  let t4114 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("wedge")])), t3880), (x3882 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t3881, x3882)), t3883), t3887), t3888), t3889), t3890), t3891), t3893), @tactics.disch_tac), t3895), t3902), t3903), t3904), t3905), t3906), @tactics.strip_tac), t3907), fn(x3917 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3916 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3914 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x3913 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t3912(x3913))
        })(@kernel.rand(x3914))
      })((fn(x3915 : @tactics.Goal) -> @kernel.Term {
        x3915.1
      })(x3916))
    })(x3917)(x3917)
  }), t3918), t3929), @tactics.ants_tac), t3949), t3950), t3951), t3952), t3953), t3954), t3955), t3956), t3957), @tactics.conj_tac), t3976), t3977), t3979), t3980), t3981), t3983), t3985), t3987), (x3989 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t3988, x3989)), t3990), t3994), t3995), t3996), t3997), t3998), t3999), @tactics.disch_tac), t4001), t4002), t4003), t4004), t4005), @tactics.conj_tac), t4113)
  thm_store.set("WEDGE_LUNE_GT", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) && real_of_num(0) < azim(v0, v1, w1, w2) && azim(v0, v1, w1, w2) < pi → wedge(v0, v1, w1, w2) == aff_gt({v0, v1}, {w1, w2})"), t4114))
}

///|
/// WEDGE_LUNE_GE
fn step_253() -> Unit raise {
  let t4200 = @meson.asm_meson_tac(@list.List([@convex.thm("COLLINEAR_3_AFFINE_HULL")]))
  let t4199 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DELETE({(a : _)}, a) == {}")), thm_store.get("AFF_GE_EQ_AFFINE_HULL")]))
  let t4198 = @simp.rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE"), @sets.thm("IMAGE_CLAUSES"), @sets.thm("UNIONS_1")]))
  let t4197 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t4195 = @tactics.disch_then(x4192 => @tactics.subst1_tac(x4192))
  let t4191 = @simp.asm_rewrite_tac(@list.List([@sets.thm("DISJOINT_INSERT"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("DISJOINT_EMPTY")]))
  let t4196 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")])), t4191), t4195])
  let t4182 = @drule.part_match(fn(x4181 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x4181))
  }, thm_store.get("AFF_GE_AFF_GT_DECOMP"))
  let t4176 = @tactics.disch_then(x4173 => @tactics.subst1_tac(x4173))
  let t4172 = @simp.asm_rewrite_tac(@list.List([@sets.thm("DISJOINT_INSERT"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("DISJOINT_EMPTY")]))
  let t4177 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")])), t4172), t4176])
  let t4164 = @drule.part_match(fn(x4163 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x4163))
  }, thm_store.get("AFF_GE_AFF_GT_DECOMP"))
  let t4159 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @theorems.thm("DISJ_ACI")]))
  let t4157 = @sets.set_rule(@term_syntax.parse_term("!((w1 : _) == (w2 : _)) → DELETE({w1, w2}, w2) == {w1}"))
  let t4158 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("!((w1 : _) == (w2 : _)) → DELETE({w1, w2}, w1) == {w2}")), t4157]))
  let t4156 = @simp.rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE"), @sets.thm("IMAGE_CLAUSES"), @sets.thm("UNIONS_2")]))
  let t4155 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t4153 = @tactics.disch_then(x4150 => @tactics.subst1_tac(x4150))
  let t4149 = @simp.asm_rewrite_tac(@list.List([@sets.thm("DISJOINT_INSERT"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("DISJOINT_EMPTY")]))
  let t4154 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")])), t4149), t4153])
  let t4142 = @drule.part_match(fn(x4141 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x4141))
  }, thm_store.get("AFF_GE_AFF_GT_DECOMP"))
  let t4137 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 3])"))
  let t4136 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, !(c : (_) -> Bool)(x) → ((p : (_) -> Bool)(x) || (q : (_) -> Bool)(x) || IN(x, (t : (_) -> Bool))) == IN(x, (e : (_) -> Bool))) → UNION({(x : _) | !c(x) && p(x)}, UNION({(x : _) | !c(x) && q(x)}, DIFF(t, {(x : _) | c(x)}))) == DIFF(e, {(x : _) | c(x)})")))
  let t4135 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t4132 = @simp.asm_rewrite_tac(@list.List([@sets.thm("DISJOINT_INSERT"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("DISJOINT_EMPTY")]))
  let t4131 = @tactics.match_mp_tac(thm_store.get("AFFINE_HULL_SUBSET_AFF_GE"))
  let t4130 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | IN(x, (s : (_) -> Bool))} == s"))]))
  let t4133 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@convex.thm("COLLINEAR_3_AFFINE_HULL")])), t4130), t4131), t4132)
  let t4134 = @list.List([@simp.asm_simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), thm_store.get("AZIM_DEGENERATE")])), t4133, @tactics.all_tac])
  let t4129 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4128 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("AZIM_EQ_ALT"), thm_store.get("AZIM_EQ_0_ALT"), @equal.gsym(thm_store.get("wedge")), thm_store.get("WEDGE_LUNE_GT")]))
  let t4127 = @tactics.exists_tac(@term_syntax.parse_term("{(x : Cart[Real, 3]) | collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), x})}"))
  let t4126 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("∀ c : (_) -> Bool, SUBSET(c, {(x : _) | (p : (_) -> Bool)(x)}) && SUBSET(c, (s : (_) -> Bool)) && UNION({(x : _) | !(!c(x) → !p(x))}, UNION({(x : _) | !(!c(x) → !(q : (_) -> Bool)(x))}, DIFF({(x : _) | !c(x) && (r : (_) -> Bool)(x)}, c))) == DIFF(s, c) → {(x : _) | p(x) || q(x) || r(x)} == s")))
  let t4125 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) → (real_of_num(0) <= (x : Real) && x <= a) == (x == real_of_num(0) || x == a || real_of_num(0) < x && x < a)"))]))
  let t4124 = @simp.asm_rewrite_tac(@list.List([thm_store.get("AZIM_REFL"), @realarith.thm("REAL_LT_REFL")]))
  let t4123 = @class.asm_cases_tac(@term_syntax.parse_term("(w1 : Cart[Real, 3]) == (w2 : Cart[Real, 3])"))
  let t4118 = @term_syntax.parse_term("(w2 : Cart[Real, 3]) == (v1 : Cart[Real, 3])")
  let t4119 = @term_syntax.parse_term("(w1 : Cart[Real, 3]) == (v1 : Cart[Real, 3])")
  let t4120 = @term_syntax.parse_term("(w2 : Cart[Real, 3]) == (v0 : Cart[Real, 3])")
  let t4121 = @term_syntax.parse_term("(w1 : Cart[Real, 3]) == (v0 : Cart[Real, 3])")
  let t4122 = @tactics.map_every(fn(x4115 : @kernel.Term) -> @tactics.Tactic raise {
    let t = x4115
    let t4117 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), @tactics.no_tac), @tactics.all_tac])
    @tactics.thenl(@class.asm_cases_tac(t), t4117)
  }, @list.List([@term_syntax.parse_term("(v1 : Cart[Real, 3]) == (v0 : Cart[Real, 3])"), t4121, t4120, t4119, t4118]))
  let t4201 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4122), t4123), t4124), @tactics.strip_tac), t4125), t4126), t4127), t4128), t4129), t4134), t4135), t4136), t4137), @tactics.disch_tac), fn(x4148 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4147 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4145 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4144 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x4143 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t4142(x4143))
          })(@kernel.rand(x4144))
        })(@kernel.rand(x4145))
      })((fn(x4146 : @tactics.Goal) -> @kernel.Term {
        x4146.1
      })(x4147))
    })(x4148)(x4148)
  }), @tactics.ants_tac), t4154), t4155), t4156), t4158), t4159), fn(x4171 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4170 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4168 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4167 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x4166 : @kernel.Term) -> @tactics.Tactic raise {
            (fn(x4165 : @kernel.Term) -> @tactics.Tactic raise {
              @tactics.mp_tac(t4164(x4165))
            })(@kernel.rand(x4166))
          })(@equal.lhand(x4167))
        })(@kernel.rand(x4168))
      })((fn(x4169 : @tactics.Goal) -> @kernel.Term {
        x4169.1
      })(x4170))
    })(x4171)(x4171)
  }), @tactics.ants_tac), t4177), fn(x4190 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4189 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4187 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4186 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x4185 : @kernel.Term) -> @tactics.Tactic raise {
            (fn(x4184 : @kernel.Term) -> @tactics.Tactic raise {
              (fn(x4183 : @kernel.Term) -> @tactics.Tactic raise {
                @tactics.mp_tac(t4182(x4183))
              })(@kernel.rand(x4184))
            })(@equal.lhand(x4185))
          })(@kernel.rand(x4186))
        })(@kernel.rand(x4187))
      })((fn(x4188 : @tactics.Goal) -> @kernel.Term {
        x4188.1
      })(x4189))
    })(x4190)(x4190)
  }), @tactics.ants_tac), t4196), t4197), t4198), t4199), t4200)
  thm_store.set("WEDGE_LUNE_GE", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) && real_of_num(0) < azim(v0, v1, w1, w2) && azim(v0, v1, w1, w2) < pi → {(x : Cart[Real, 3]) | real_of_num(0) <= azim(v0, v1, w1, x) && azim(v0, v1, w1, x) <= azim(v0, v1, w1, w2)} == aff_ge({v0, v1}, {w1, w2})"), t4201))
}

///|
/// WEDGE_LUNE
fn step_254() -> Unit raise {
  let t4214 = @meson.asm_meson_tac(@list.List([thm_store.get("AZIM_EQ_0_PI_IMP_COPLANAR")]))
  let t4215 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("azim"), @realarith.thm("REAL_LT_LE")])), t4214)
  let t4213 = @simp.asm_rewrite_tac(@list.List([]))
  let t4212 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _), (b : _), (c : _), (d : _)} == {a, b, d, c}"))]))
  let t4209 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t4210 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t4211 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t4216 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t4211, t4210, t4209]), thm_store.get("NOT_COPLANAR_NOT_COLLINEAR"))), t4212), t4213)
  let t4208 = @simp.asm_rewrite_tac(@list.List([]))
  let t4205 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t4206 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t4207 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t4217 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t4207, t4206, t4205]), thm_store.get("NOT_COPLANAR_NOT_COLLINEAR"))), t4208), t4216, t4215])
  let t4204 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4203 = @simp.asm_rewrite_tac(@list.List([]))
  let t4202 = @tactics.match_mp_tac(thm_store.get("WEDGE_LUNE_GT"))
  let t4218 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4202), t4203), t4204), t4217)
  thm_store.set("WEDGE_LUNE", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !coplanar({v0, v1, w1, w2}) && azim(v0, v1, w1, w2) < pi → wedge(v0, v1, w1, w2) == aff_gt({v0, v1}, {w1, w2})"), t4218))
}

///|
/// WEDGE
fn step_255() -> Unit raise {
  let t4608 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("ARG_MUL_CX"), @realarith.thm("REAL_LT_LE")]))
  let t4607 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO")]))
  let t4606 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(0)"))
  let t4605 = @simp.asm_simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("!((x : Cart[Real, 2]) == Cx(real_of_num(0))) → ((z : Cart[Real, 2]) / x == (t : Cart[Real, 2])) == (z == t * x)"))]))
  let t4604 = @tactics.undisch_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) / (x : Cart[Real, 2]) == Cx((t : Real))"))
  let t4603 = @tactics.undisch_tac(@term_syntax.parse_term("Arg((x : Cart[Real, 2])) < Arg((z : Cart[Real, 2]))"))
  let t4602 = @simp.abbrev_tac(@term_syntax.parse_term("(t : Real) == Re((z : Cart[Real, 2]) / (x : Cart[Real, 2]))"))
  let t4601 = @tactics.disch_then(fn(x4600 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x4600))
  })
  let t4599 = @simp.rewrite_tac(@list.List([@complexes.thm("REAL")]))
  let t4598 = @tactics.match_mp_tac(@transcendentals.thm("ARG_INV"))
  let t4597 = @simp.gen_rewrite_tac(fn(x4596 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4590 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4591 = @equal.land_conv(x4590)
      fn(x4592 : @kernel.Term) -> @kernel.Thm raise {
        s4591(x4592)
      }
    })((fn(x4593 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4594 = @equal.rand_conv(x4593)
      fn(x4595 : @kernel.Term) -> @kernel.Thm raise {
        s4594(x4595)
      }
    })(x4596))
  }, @list.List([@equal.gsym(@complexes.thm("COMPLEX_INV_DIV"))]))
  let t4589 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("ARG")]))
  let t4588 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && !(x == real_of_num(0)) && (y : Real) == (k : Real) - (z : Real) → k < y + (x + z)")))
  let t4587 = @tactics.disch_then(x4584 => @tactics.subst1_tac(x4584))
  let t4583 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t4581 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t4582 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, 2])"), t4581]), @transcendentals.thm("ARG_LE_DIV_SUM")))
  let t4580 = @simp.asm_rewrite_tac(@list.List([]))
  let t4578 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4577 = @simp.asm_simp_tac(@list.List([@equal.gsym(@transcendentals.thm("ARG_LE_DIV_SUM"))]))
  let t4576 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_ADD_SYM")]))
  let t4579 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE"))])), t4576), t4577), t4578), @tactics.all_tac])
  let t4575 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("Arg((z : Cart[Real, 2])) <= Arg((x : Cart[Real, 2])) || Arg(x) < Arg(z)")))
  let t4574 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_SUB_RADD")]))
  let t4573 = @simp.simp_tac(@list.List([@transcendentals.thm("PI_POS"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < pi → (!((z : Real) == real_of_num(0)) && !(z == pi) && !(z < pi)) == (pi < z)"))]))
  let t4572 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t4570 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("ARG_INV"), @equal.gsym(@transcendentals.thm("ARG_EQ_0"))]))
  let t4569 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("ARG_MUL_CX"), @realarith.thm("REAL_LT_LE")]))
  let t4568 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("CX_INJ")]))
  let t4567 = @tactics.disch_then(fn(x4566 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x4566))
  })
  let t4562 = @simp.rewrite_tac(@list.List([@complexes.thm("REAL")]))
  let t4561 = @tactics.disch_then(@tactics.conjuncts_then2(x4555 => @tactics.mp_tac(x4555), x4558 => @tactics.assume_tac(x4558)))
  let t4553 = @simp.gen_rewrite_rule(fn(x4552 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4552
  }, @list.List([@transcendentals.thm("ARG_EQ_0")]))
  let t4571 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4554 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4553(x4554))
  }), t4561), t4562), t4567), t4568), t4569), t4570), @tactics.all_tac])
  let t4548 = @simp.asm_rewrite_tac(@list.List([]))
  let t4547 = @class.asm_cases_tac(@term_syntax.parse_term("Arg((x : Cart[Real, 2])) == real_of_num(0)"))
  let t4546 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("complex_div"))]))
  let t4545 = @tactics.repeat_tac(@tactics.gen_tac)
  let t4544 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG_INV"), @equal.gsym(@transcendentals.thm("ARG_EQ_0")), @transcendentals.thm("ARG_INV_EQ_0")]))
  let t4543 = @simp.simp_tac(@list.List([@complexes.thm("complex_div"), @transcendentals.thm("ARG_MUL_CX")]))
  let t4542 = @simp.rewrite_tac(@list.List([@complexes.thm("real"), @complexes.thm("RE_DIV_CX"), @complexes.thm("IM_DIV_CX"), @complexes.thm("CX_INJ")]))
  let t4541 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t4540 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_VEC_0")]))
  let t4539 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t4538 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t4537 = @simp.gen_rewrite_tac(fn(x4534 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4535 = @equal.land_conv(x4534)
    fn(x4536 : @kernel.Term) -> @kernel.Thm raise {
      s4535(x4536)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t4533 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t4531 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t4530 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0"))]))
  let t4529 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t4522 = @term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0)))")
  let t4523 = @term_syntax.parse_term("!((w : Cart[Real, 2]) == Cx(real_of_num(0)))")
  let t4524 = @term_syntax.parse_term("!((x : Cart[Real, 2]) == Cx(real_of_num(0)))")
  let t4525 = @term_syntax.parse_term("!(Arg((z : Cart[Real, 2]) / (w : Cart[Real, 2])) == real_of_num(0))")
  let t4526 = @term_syntax.parse_term("!(Arg((z : Cart[Real, 2]) / (w : Cart[Real, 2])) == pi)")
  let t4527 = @tactics.map_every(x4519 => @tactics.undisch_tac(x4519), @list.List([@term_syntax.parse_term("!(Arg((z : Cart[Real, 2]) / (w : Cart[Real, 2])) < pi)"), t4526, t4525, t4524, t4523, t4522]))
  let t4518 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("ARG_LT_NZ")]))
  let t4517 = @list.List([@simp.asm_rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LZERO"), @realarith.thm("REAL_NOT_LT"), @transcendentals.thm("ARG"), @transcendentals.thm("ARG_0")])), @tactics.all_tac])
  let t4516 = @simp.asm_rewrite_tac(@list.List([]))
  let t4515 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t4514 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@complexes.thm("COMPLEX_VEC_0")])))
  let t4513 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0")]))
  let t4511 = @term_syntax.parse_term("(x : Cart[Real, 2])")
  let t4512 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (x3 : Cart[Real, 3]))"), t4511)
  let t4510 = @tactics.x_gen_tac(@term_syntax.parse_term("(x3 : Cart[Real, 3])"))
  let t4509 = @tactics.repeat_tac(@tactics.gen_tac)
  let t4507 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t4508 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w2 : Cart[Real, 3]))"), t4507)
  let t4505 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t4506 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w1 : Cart[Real, 3]))"), t4505)
  let t4504 = @tactics.pop_assum_list(fn(x4503 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4502 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x4502))(x4503))
  })
  let t4498 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t4497 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM"), @transcendentals.thm("ARG")]))
  let t4496 = @tactics.disch_then(fn(x4495 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x4495))
  })
  let t4490 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("ARG_INV"), @equal.gsym(@transcendentals.thm("ARG_EQ_0"))]))
  let t4489 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_INV_DIV"))]))
  let t4488 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_INV_DIV")]))
  let t4487 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("ARG_INV_EQ_0"))]))
  let t4491 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@transcendentals.thm("ARG_LT_NZ")])), t4487), t4488), t4489), t4490), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t4486 = @simp.asm_rewrite_tac(@list.List([thm_store.get("AZIM_ARG"), thm_store.get("COLLINEAR_BASIS_3")]))
  let t4485 = @simp.asm_simp_tac(@list.List([thm_store.get("COLLINEAR_SPECIAL_SCALE"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("AZIM_SPECIAL_SCALE")]))
  let t4478 = @drule.part_match(fn(x4477 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x4477))
  }, thm_store.get("WEDGE_LUNE_GE"))
  let t4473 = @simp.gen_rewrite_tac((x4472 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x4469 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4470 = @equal.rand_conv(x4469)
    fn(x4471 : @kernel.Term) -> @kernel.Thm raise {
      s4470(x4471)
    }
  }, x4472), @list.List([@sets.set_rule(@term_syntax.parse_term("{(a : _), (b : _)} == {b, a}"))]))
  let t4468 = @simp.rewrite_tac(@list.List([thm_store.get("wedge")]))
  let t4466 = @simp.asm_rewrite_tac(@list.List([thm_store.get("AZIM_ARG")]))
  let t4465 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("AZIM_EQ_0_PI_EQ_COPLANAR")), thm_store.get("COLLINEAR_BASIS_3")]))
  let t4464 = @tactics.match_mp_tac(thm_store.get("WEDGE_LUNE"))
  let t4463 = @tactics.disch_then(x4460 => @tactics.subst1_tac(x4460))
  let t4459 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t4453 = @drule.part_match(fn(x4452 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x4452))
  }, thm_store.get("AFF_GT_SPECIAL_SCALE"))
  let t4467 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(fn(x4458 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4457 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4455 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4454 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t4453(x4454))
        })(@kernel.rand(x4455))
      })((fn(x4456 : @tactics.Goal) -> @kernel.Term {
        x4456.1
      })(x4457))
    })(x4458)(x4458)
  }, t4459), t4463), t4464), t4465), t4466), @tactics.all_tac])
  let t4445 = @meson.asm_meson_tac(@list.List([@transcendentals.thm("ARG_LT_NZ")]))
  let t4446 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("ARG_LT_PI"))])), t4445)
  let t4444 = @simp.simp_tac(@list.List([@vectors.thm("dropout"), @vectors.thm("VECTOR_2"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_2")]))
  let t4443 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_mul"), @complexes.thm("cnj"), @complexes.thm("RE_DEF"), @complexes.thm("IM_DEF"), @complexes.thm("complex")]))
  let t4447 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("IM_COMPLEX_DIV_GT_0")])), t4443), t4444), @calc_rat.real_arith_tac), t4446])
  let t4442 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0) < Im(dropout(3, (w2 : Cart[Real, 3])) / dropout(3, (w1 : Cart[Real, 3])))"))
  let t4448 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_TRANS")), t4442), @tactics.conj_tac), t4447), @tactics.all_tac])
  let t4441 = @tactics.subgoal_then(@term_syntax.parse_term("(op_dollar((w1 : Cart[Real, 3]), 2) * op_dollar((w2 : Cart[Real, 3]), 1) < op_dollar(w1, 1) * op_dollar(w2, 2)) == (Arg(dropout(3, w2) / dropout(3, w1)) < pi)"), x4438 => @tactics.subst1_tac(x4438))
  let t4437 = @simp.rewrite_tac(@list.List([thm_store.get("AZIM_ARG"), thm_store.get("COLLINEAR_BASIS_3")]))
  let t4436 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL_EQ"), @realarith.thm("REAL_SUB_LT")]))
  let t4435 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((v : Real) * -(x2 : Real) * (y1 : Real) + v * (x1 : Real) * (y2 : Real) > real_of_num(0)) == (real_of_num(0) < v * (x1 * y2 - x2 * y1))"))]))
  let t4434 = @simp.simp_tac(@list.List([@cross.thm("cross"), @vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("DOT_3"), @vectors.thm("VECTOR_3"), @vectors.thm("VECTOR_MUL_COMPONENT"), @calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_SUB_RZERO"), @calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_MUL_RZERO"), @real.thm("REAL_SUB_LZERO"), @realax.thm("REAL_MUL_LID"), @calc_int.thm("REAL_ADD_RID")]))
  let t4433 = @simp.rewrite_tac(@list.List([@cross.thm("CROSS_LMUL")]))
  let t4431 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @real.thm("REAL_LT_DIV"), @real.thm("REAL_LT_IMP_NZ"), @real.thm("REAL_LT_MUL")]))
  let t4429 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) * (v2 : Real)"))
  let t4430 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(t : Real) / (v2 : Real)")), t4429])
  let t4428 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Real)"))(@tactics.strip_assume_tac))
  let t4427 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RNEG"), @realax.thm("REAL_MUL_ASSOC")]))
  let t4426 = @simp.asm_simp_tac(@list.List([@theorems.thm("EXISTS_REFL"), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (v : Real) → ((x : Real) == (a : Real) * v + (b : Real)) == (a == (x - b) / v)"))]))
  let t4425 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t4424 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Real)"))
  let t4423 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t4422 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t4420 = @simp.rewrite_rule(@list.List([@complexes.thm("RE_DEF"), @complexes.thm("IM_DEF")]))(@complexes.thm("IM_MUL_II"))
  let t4421 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH"), @realarith.thm("REAL_MUL_RID"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @calc_int.thm("REAL_MUL_RZERO"), @theorems.thm("UNWIND_THM1"), @vectors.thm("VECTOR_ADD_COMPONENT"), @cross.thm("cross"), @vectors.thm("VECTOR_3"), @simp.rewrite_rule(@list.List([@complexes.thm("RE_DEF"), @complexes.thm("IM_DEF")]))(@complexes.thm("RE_MUL_II")), t4420, @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_ADD_RID"), @real.thm("REAL_SUB_LZERO"), @real.thm("REAL_SUB_RZERO")]))
  let t4419 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t4418 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t4417 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : _, ∃ b : _, ∃ c : _, (P : (_, _, _) -> Bool)(a, b, c)) == (∃ c : _, ∃ b : _, ∃ a : _, P(a, b, c))"))]))
  let t4416 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t4415 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((s : Real) + (t : Real) == real_of_num(1)) == (s == real_of_num(1) - t)"))]))
  let t4414 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : _, ∃ b : _, ∃ c : _, ∃ d : _, (P : (_, _, _, _) -> Bool)(a, b, c, d)) == (∃ d : _, ∃ c : _, ∃ b : _, ∃ a : _, P(a, b, c, d))"))]))
  let t4413 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID")]))
  let t4411 = @tactics.disch_then(x4408 => @tactics.subst1_tac(x4408))
  let t4406 = @equal.gsym(thm_store.get("COLLINEAR_BASIS_3"))
  let t4407 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0")), t4406]))
  let t4405 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ENTIRE"), @complexes.complex_ring(@term_syntax.parse_term("(ii * (x : Cart[Real, 2]) == x) == (x == Cx(real_of_num(0)))")), @complexes.thm("COMPLEX_VEC_0"), @complexes.thm("II_NZ")]))
  let t4412 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _), (b : _)}, {(x : _)}) == (!(x == a) && !(x == b))"))])), t4405), t4407), t4411])
  let t4404 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ROTATE2D_PI2")]))
  let t4397 = @drule.part_match(fn(x4396 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x4396))
  }, thm_store.get("AFF_GT_2_1"))
  let t4391 = @tactics.disch_then(x4388 => @tactics.subst1_tac(x4388))
  let t4387 = @simp.asm_simp_tac(@list.List([@cross.thm("CROSS_EQ_0"), @cross.thm("CROSS_EQ_SELF"), @vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t4392 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DISJOINT({(a : _), (b : _), (c : _)}, {(x : _)}) == (!(x == a) && !(x == b) && !(x == c))"))])), t4387), t4391])
  let t4380 = @drule.part_match(fn(x4379 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x4379))
  }, thm_store.get("AFF_GT_3_1"))
  let t4372 = @tactics.conv_tac(@calc_rat.real_field)
  let t4370 = @term_syntax.parse_term("real_of_num(0) < (t : Real)")
  let t4371 = @tactics.map_every(x4367 => @tactics.undisch_tac(x4367), @list.List([@term_syntax.parse_term("real_of_num(0) < (v : Real)"), t4370]))
  let t4366 = @simp.asm_simp_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_MUL_LID"), @real.thm("REAL_LT_MUL"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t4365 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_II"), @complexes.thm("IM_II")]))
  let t4364 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("IM_ADD"), @complexes.thm("RE_ADD")]))
  let t4362 = @term_syntax.parse_term("(t : Real)")
  let t4363 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(s : Real)"), t4362]))
  let t4373 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])), t4363), @tactics.strip_tac), t4364), t4365), t4366), t4371), t4372)
  let t4361 = @tactics.conv_tac(@calc_rat.real_field)
  let t4360 = @tactics.undisch_tac(@term_syntax.parse_term("!((v : Real) == real_of_num(0))"))
  let t4359 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_II"), @complexes.thm("IM_II")]))
  let t4358 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @complexes.thm("COMPLEX_EQ"), @complexes.thm("IM_ADD"), @complexes.thm("RE_ADD")]))
  let t4357 = @term_syntax.parse_term("Im((x : Cart[Real, 2])) / (v : Real)")
  let t4374 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.map_every(x4354 => @tactics.exists_tac(x4354), @list.List([@term_syntax.parse_term("Re((x : Cart[Real, 2])) / (v : Real)"), t4357]))), t4358), t4359), t4360), t4361), t4373])
  let t4353 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM2"), @complexes.thm("COMPLEX_ADD_LID")]))
  let t4352 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((t1 : Real) + (t2 : Real) == real_of_num(1)) == (t1 == real_of_num(1) - t2)"))]))
  let t4351 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : _, ∃ b : _, ∃ c : _, (P : (_, _, _) -> Bool)(a, b, c)) == (∃ b : _, ∃ c : _, ∃ a : _, P(a, b, c))"))]))
  let t4350 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @sets.thm("IN_ELIM_THM"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t4348 = @tactics.disch_then(x4345 => @tactics.subst1_tac(x4345))
  let t4344 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t4340 = @term_syntax.parse_term("Re")
  let t4343 = @tactics.disch_then(fn(x4342 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4341 : @kernel.Thm) => @equal.ap_term(t4340, x4341))(x4342))
  })
  let t4336 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_ENTIRE"), @complexes.thm("II_NZ"), @complexes.thm("CX_INJ")]))
  let t4349 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.once_depth_conv(@equal.sym_conv)), t4336), t4343), t4344), @calc_rat.asm_real_arith_tac), t4348])
  let t4335 = @simp.asm_rewrite_tac(@list.List([@sets.thm("DISJOINT_INSERT"), @sets.thm("DISJOINT_EMPTY"), @sets.thm("IN_SING")]))
  let t4328 = @drule.part_match(fn(x4327 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x4327))
  }, thm_store.get("AFF_GT_2_1"))
  let t4323 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ARG_LT_PI"), @transcendentals.thm("ROTATE2D_PI2")]))
  let t4322 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4321 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ"), @real.thm("REAL_EQ_LDIV_EQ"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t4320 = @simp.rewrite_tac(@list.List([@complexes.thm("real"), @complexes.thm("RE_DIV_CX"), @complexes.thm("IM_DIV_CX"), @complexes.thm("CX_INJ")]))
  let t4319 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t4318 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_VEC_0")]))
  let t4317 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t4316 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Real) == real_of_num(0)"))
  let t4315 = @simp.gen_rewrite_tac(fn(x4312 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4313 = @equal.land_conv(x4312)
    fn(x4314 : @kernel.Term) -> @kernel.Thm raise {
      s4313(x4314)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t4311 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t4309 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t4307 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t4308 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w1 : Cart[Real, 3]))"), t4307)
  let t4305 = @term_syntax.parse_term("(v2 : Cart[Real, 2])")
  let t4306 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w2 : Cart[Real, 3]))"), t4305)
  let t4303 = @term_syntax.parse_term("(x : Cart[Real, 2])")
  let t4304 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (y : Cart[Real, 3]))"), t4303)
  let t4302 = @simp.rewrite_tac(@list.List([thm_store.get("wedge"), @sets.thm("IN_ELIM_THM"), thm_store.get("AZIM_ARG"), thm_store.get("COLLINEAR_BASIS_3")]))
  let t4301 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t4297 = @simp.gen_rewrite_rule(fn(x4294 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4295 = @equal.rand_conv(x4294)
    fn(x4296 : @kernel.Term) -> @kernel.Thm raise {
      s4295(x4296)
    }
  }, @list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t4299 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x4298 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4297(x4298))
  }))
  let t4288 = @simp.gen_rewrite_rule(fn(x4287 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4281 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4282 = @equal.rand_conv(x4281)
      fn(x4283 : @kernel.Term) -> @kernel.Thm raise {
        s4282(x4283)
      }
    })((fn(x4284 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4285 = @equal.land_conv(x4284)
      fn(x4286 : @kernel.Term) -> @kernel.Thm raise {
        s4285(x4286)
      }
    })(x4287))
  }, @list.List([thm_store.get("AZIM_ARG")]))
  let t4290 = @tactics.first_x_assum(fn(x4289 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4288(x4289))
  })
  let t4276 = @simp.gen_rewrite_rule(fn(x4273 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4274 = @equal.land_conv(x4273)
    fn(x4275 : @kernel.Term) -> @kernel.Thm raise {
      s4274(x4275)
    }
  }, @list.List([thm_store.get("AZIM_ARG")]))
  let t4375 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4277 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4276(x4277))
  }), t4290), t4299), t4301), t4302), t4304), t4306), t4308), (x4310 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t4309, x4310)), t4311), t4315), t4316), t4317), t4318), t4319), t4320), t4321), t4322), t4323), fn(x4334 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4333 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4331 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4330 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x4329 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t4328(x4329))
          })(@kernel.rand(x4330))
        })(@kernel.rand(x4331))
      })((fn(x4332 : @tactics.Goal) -> @kernel.Term {
        x4332.1
      })(x4333))
    })(x4334)(x4334)
  }), t4335), @tactics.ants_tac), t4349), t4350), t4351), t4352), t4353), @tactics.eq_tac), t4374), @tactics.all_tac])
  let t4269 = @tactics.exists_tac(@term_syntax.parse_term("IN(dropout(3, (y : Cart[Real, 3])), aff_gt({vec(0), dropout(3, (w1 : Cart[Real, 3]))}, {rotate2d(pi / real_of_num(2), dropout(3, w1))}))"))
  let t4268 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t4267 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 3])"))
  let t4266 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")]))
  let t4432 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4266), t4267), t4268), t4269), @tactics.conj_tac), t4375), fn(x4386 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4385 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4383 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4382 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x4381 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t4380(x4381))
          })(@kernel.rand(x4382))
        })(@kernel.rand(x4383))
      })((fn(x4384 : @tactics.Goal) -> @kernel.Term {
        x4384.1
      })(x4385))
    })(x4386)(x4386)
  }), @tactics.ants_tac), t4392), fn(x4403 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4402 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4400 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4399 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x4398 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t4397(x4398))
          })(@kernel.rand(x4399))
        })(@equal.lhand(x4400))
      })((fn(x4401 : @tactics.Goal) -> @kernel.Term {
        x4401.1
      })(x4402))
    })(x4403)(x4403)
  }), t4404), @tactics.ants_tac), t4412), t4413), t4414), t4415), t4416), t4417), t4418), t4419), t4421), t4422), @tactics.ap_term_tac), t4423), t4424), t4425), t4426), t4427), @tactics.eq_tac), t4428), t4430), t4431), @tactics.all_tac])
  let t4263 = @meson.meson_tac(@list.List([]))
  let t4264 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA")])), t4263), @tactics.all_tac])
  let t4262 = @class.asm_cases_tac(@term_syntax.parse_term("(w2 : Cart[Real, 3]) == op_pct((v2 : Real), basis(3))"))
  let t4260 = @meson.meson_tac(@list.List([]))
  let t4261 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA")])), t4260), @tactics.all_tac])
  let t4259 = @class.asm_cases_tac(@term_syntax.parse_term("(w1 : Cart[Real, 3]) == op_pct((v2 : Real), basis(3))"))
  let t4255 = @term_syntax.parse_term("(w2 : Cart[Real, 3]) == basis(3)")
  let t4256 = @term_syntax.parse_term("(w1 : Cart[Real, 3]) == basis(3)")
  let t4257 = @term_syntax.parse_term("(w2 : Cart[Real, 3]) == vec(0)")
  let t4258 = @tactics.map_every(fn(x4252 : @kernel.Term) -> @tactics.Tactic raise {
    let t = x4252
    let t4254 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), @tactics.no_tac), @tactics.all_tac])
    @tactics.thenl(@class.asm_cases_tac(t), t4254)
  }, @list.List([@term_syntax.parse_term("(w1 : Cart[Real, 3]) == vec(0)"), t4257, t4256, t4255]))
  let t4265 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4258), t4259), t4261), t4262), t4264)
  let t4251 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("WEDGE_SPECIAL_SCALE")]))
  let t4250 = @tactics.thenl(@tactics.strip_tac, @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac]))
  let t4249 = @simp.gen_rewrite_tac(fn(x4246 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4247 = @equal.land_conv(x4246)
    fn(x4248 : @kernel.Term) -> @kernel.Thm raise {
      s4247(x4248)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (x == real_of_num(0) || real_of_num(0) < x)"))]))
  let t4245 = @tactics.x_gen_tac(@term_syntax.parse_term("(v2 : Real)"))
  let t4243 = @term_syntax.parse_term("(v2 : Cart[Real, 3])")
  let t4242 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("VECTOR_ADD_LID")]))
  let t4241 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_RID"), @determinants.translation_invariants(@term_syntax.parse_term("(v1 : Cart[Real, 3])"))]))
  let t4240 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v1 : Cart[Real, 3])"))
  let t4239 = @tactics.pop_assum_list(fn(x4238 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4237 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x4237))(x4238))
  })
  let t4233 = @simp.rewrite_tac(@list.List([@pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  let t4232 = @simp.asm_rewrite_tac(@list.List([]))
  let t4231 = @class.asm_cases_tac(@term_syntax.parse_term("azim((v1 : Cart[Real, 3]), (v2 : Cart[Real, 3]), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) == pi"))
  let t4230 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("AZIM_EQ_PI_ALT"))]))
  let t4228 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_ANTISYM"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF"), @sets.thm("EMPTY_GSPEC")]))
  let t4229 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("wedge")])), t4228), @tactics.all_tac])
  let t4227 = @class.asm_cases_tac(@term_syntax.parse_term("azim((v1 : Cart[Real, 3]), (v2 : Cart[Real, 3]), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) == real_of_num(0)"))
  let t4226 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("AZIM_EQ_0_GE_ALT"))]))
  let t4223 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t4224 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(x4220 => @tactics.mp_tac(x4220)), t4223), @tactics.strip_tac)
  let t4219 = @simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_DEGENERATE")]))
  let t4225 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.disj_cases_tac), t4219), t4224])
  let t4609 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @class.cond_cases_tac), t4225), t4226), t4227), t4229), t4230), t4231), t4232), t4233), t4239), t4240), t4241), t4242), (x4244 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t4243, x4244)), t4245), t4249), t4250), t4251), t4265), t4432), t4433), t4434), t4435), t4436), t4437), @tactics.strip_tac), t4441), t4448), @class.cond_cases_tac), t4467), t4468), t4473), fn(x4484 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4483 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4481 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4480 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x4479 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t4478(x4479))
          })(@kernel.rand(x4480))
        })(@kernel.rand(x4481))
      })((fn(x4482 : @tactics.Goal) -> @kernel.Term {
        x4482.1
      })(x4483))
    })(x4484)(x4484)
  }), t4485), t4486), @tactics.ants_tac), t4491), t4496), t4497), t4498), t4504), t4506), t4508), t4509), @tactics.strip_tac), t4510), t4512), @tactics.gen_tac), t4513), t4514), t4515), t4516), t4517), t4518), t4527), t4529), t4530), (x4532 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t4531, x4532)), t4533), t4537), t4538), t4539), t4540), t4541), t4542), t4543), t4544), @tactics.disch_tac), t4545), t4546), t4547), t4548), t4571), t4572), t4573), @tactics.strip_tac), t4574), t4575), t4579), t4580), t4582), t4583), t4587), t4588), t4589), t4597), t4598), t4599), t4601), t4602), t4603), t4604), t4605), t4606), t4607), t4608)
  thm_store.set("WEDGE", @tactics.prove(@term_syntax.parse_term("wedge((v1 : Cart[Real, 3]), (v2 : Cart[Real, 3]), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) == (if collinear({v1, v2, w1}) || collinear({v1, v2, w2}) { {} } else { LET((z : Cart[Real, 3]) => LET_END(LET((u1 : Cart[Real, 3]) => LET_END(LET((u2 : Cart[Real, 3]) => LET_END(LET((n : Cart[Real, 3]) => LET_END(LET((d : Real) => LET_END(if IN(w2, aff_ge({v1, v2}, {w1})) { {} } else { if IN(w2, aff_lt({v1, v2}, {w1})) { aff_gt({v1, v2, w1}, {v1 + n}) } else { if d > real_of_num(0) { aff_gt({v1, v2}, {w1, w2}) } else { DIFF(UNIV, aff_ge({v1, v2}, {w1, w2})) } } }), dot(n, u2))), cross(z, u1))), w2 - v1)), w1 - v1)), v2 - v1) })"), t4609))
}

///|
/// OPEN_WEDGE
fn step_256() -> Unit raise {
  let t4661 = @simp.simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @realax.thm("REAL_LE_REFL"), @transcendentals.thm("ARG")]))
  let t4660 = @tactics.match_mp_tac(@transcendentals.thm("OPEN_ARG_LTT"))
  let t4659 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSED_SING")]))
  let t4658 = @tactics.match_mp_tac(@topology.thm("OPEN_DIFF"))
  let t4657 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | !(x == (a : _)) && (P : (_) -> Bool)(x)} == DIFF({(x : _) | P(x)}, {a})"))]))
  let t4656 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4655 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t4654 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_VEC_0")]))
  let t4653 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t4652 = @class.asm_cases_tac(@term_syntax.parse_term("(v1 : Real) == real_of_num(0)"))
  let t4651 = @simp.gen_rewrite_tac(fn(x4648 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4649 = @equal.land_conv(x4648)
    fn(x4650 : @kernel.Term) -> @kernel.Thm raise {
      s4649(x4650)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t4647 = @tactics.x_gen_tac(@term_syntax.parse_term("(v1 : Real)"))
  let t4645 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t4644 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t4641 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t4642 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w1 : Cart[Real, 3]))"), t4641)
  let t4639 = @term_syntax.parse_term("(v2 : Cart[Real, 2])")
  let t4640 = @tactics.spec_tac(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w2 : Cart[Real, 3]))"), t4639)
  let t4638 = @tactics.undisch_tac(@term_syntax.parse_term("!((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w2 : Cart[Real, 3])) == (vec : (Num) -> Cart[Real, 2])(0))"))
  let t4637 = @tactics.undisch_tac(@term_syntax.parse_term("!((dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (w1 : Cart[Real, 3])) == (vec : (Num) -> Cart[Real, 2])(0))"))
  let t4636 = @tactics.match_mp_tac(thm_store.get("OPEN_DROPOUT_3"))
  let t4635 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @vectors.thm("DROPOUT_0")]))
  let t4634 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("COLLINEAR_BASIS_3")])))
  let t4633 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t4632 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_ARG")]))
  let t4631 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) && (b : Bool) && (c : Bool)) == !(!a → !(b && c))"))]))
  let t4630 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4629 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t4628 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t4627 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t4626 = @simp.gen_rewrite_tac(fn(x4623 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4624 = @equal.land_conv(x4623)
    fn(x4625 : @kernel.Term) -> @kernel.Thm raise {
      s4624(x4625)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t4622 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t4620 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t4619 = @determinants.geom_origin_tac(@term_syntax.parse_term("(z : Cart[Real, 3])"))
  let t4618 = @simp.rewrite_tac(@list.List([thm_store.get("wedge")]))
  let t4615 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t4616 = @tactics.then_tac(@tactics.first_x_assum(x4612 => @tactics.mp_tac(x4612)), t4615)
  let t4611 = @simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_DEGENERATE"), @topology.thm("OPEN_EMPTY")]))
  let t4617 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.strip_assume_tac), t4611), t4616])
  let t4610 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 3]) == (w : Cart[Real, 3]) || collinear({z, w, (w1 : Cart[Real, 3])}) || collinear({z, w, (w2 : Cart[Real, 3])})"))
  let t4662 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4610), t4617), t4618), t4619), (x4621 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t4620, x4621)), t4622), t4626), t4627), t4628), t4629), t4630), t4631), t4632), t4633), t4634), t4635), t4636), t4637), t4638), t4640), t4642), t4644), (x4646 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t4645, x4646)), t4647), t4651), t4652), t4653), t4654), t4655), t4656), t4657), t4658), t4659), t4660), t4661)
  thm_store.set("OPEN_WEDGE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], open(wedge(z, w, w1, w2))"), t4662))
}

///|
/// ARG_EQ_SUBSET_HALFLINE
fn step_257() -> Unit raise {
  let t4694 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_ADD_LID"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4692 = @term_syntax.parse_term("(u : Real)")
  let t4693 = @tactics.map_every(x4689 => @tactics.exists_tac(x4689), @list.List([@term_syntax.parse_term("real_of_num(1) - (u : Real)"), t4692]))
  let t4688 = @simp.rewrite_tac(@list.List([thm_store.get("HALFLINE_EXPLICIT"), @sets.thm("IN_ELIM_THM"), @vectors.thm("VECTOR_MUL_RZERO")]))
  let t4687 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_CMUL"))]))
  let t4686 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : Real)"))(@tactics.strip_assume_tac))
  let t4685 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("ARG_EQ")]))
  let t4684 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@complexes.thm("COMPLEX_VEC_0")])))
  let t4683 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ENDS_IN_HALFLINE")]))
  let t4682 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, 2]) == vec(0)"))
  let t4681 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 2])"))
  let t4680 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t4679 = @tactics.disch_then(fn(x4678 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x4678))
  })
  let t4677 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4676 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t4675 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t4672 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("!SUBSET((s : (_) -> Bool), {(a : _)}) → (∃ z : _, !(a == z) && IN(z, s))")))
  let t4674 = @tactics.first_x_assum(fn(x4673 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4672(x4673))
  })
  let t4667 = @simp.simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_SING"), thm_store.get("ENDS_IN_HALFLINE")]))
  let t4664 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("SUBSET_TRANS")))
  let t4666 = @tactics.first_x_assum(fn(x4665 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t4664(x4665))
  })
  let t4663 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t4668 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(basis : (Num) -> Cart[Real, 2])(1)")), t4663), t4666), t4667), @tactics.all_tac])
  let t4695 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("SUBSET({(z : Cart[Real, 2]) | Arg(z) == (a : Real)}, {vec(0)})"))), t4668), t4674), t4675), t4676), t4677), t4679), t4680), t4681), t4682), t4683), t4684), t4685), t4686), t4687), t4688), t4693), t4694), @calc_rat.asm_real_arith_tac)
  thm_store.set("ARG_EQ_SUBSET_HALFLINE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∃ b : Cart[Real, 2], !(b == vec(0)) && SUBSET({(z : Cart[Real, 2]) | Arg(z) == a}, aff_ge({vec(0)}, {b}))"), t4695))
}

///|
/// ARG_DIV_EQ_SUBSET_HALFLINE
fn step_258() -> Unit raise {
  let t4704 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @equal.gsym(@complexes.thm("CX_MUL")), @realarith.thm("REAL_MUL_RID"), thm_store.get("ARG_EQ_SUBSET_HALFLINE")]))
  let t4703 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t4701 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t4700 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @realarith.thm("REAL_LE_LT")]))
  let t4699 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t4698 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t4696 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t4705 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), (x4697 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t4696, x4697)), t4698), t4699), t4700), @tactics.disch_tac), t4701), t4703), t4704)
  thm_store.set("ARG_DIV_EQ_SUBSET_HALFLINE", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ a : Real, !(w == vec(0)) → (∃ b : Cart[Real, 2], !(b == vec(0)) && SUBSET({(z : Cart[Real, 2]) | Arg(z / w) == a}, aff_ge({vec(0)}, {b})))"), t4705))
}

///|
/// COPLANAR_AZIM_EQ
fn step_259() -> Unit raise {
  let t4774 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_2"), @vectors.thm("FORALL_3"), @cart.thm("LAMBDA_BETA"), @vectors.thm("dropout"), @vectors.thm("pushin"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @calc_num.thm("ARITH"), @vectors.thm("BASIS_COMPONENT")]))
  let t4771 = @simp.gen_rewrite_rule(fn(x4770 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4770
  }, @list.List([@cart.thm("CART_EQ")]))
  let t4773 = @tactics.first_x_assum(fn(x4772 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4771(x4772))
  })
  let t4764 = @term_syntax.parse_term("op_dollar((x : Cart[Real, 3]), 3)")
  let t4765 = @term_syntax.parse_term("(v : Real)")
  let t4766 = @tactics.map_every(x4761 => @tactics.exists_tac(x4761), @list.List([@term_syntax.parse_term("real_of_num(1) - (v : Real) - op_dollar((x : Cart[Real, 3]), 3)"), t4765, t4764]))
  let t4760 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(v : Real)"))(@tactics.strip_assume_tac))
  let t4759 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID")]))
  let t4758 = @tactics.disch_then(fn(x4755 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4755
    let t4757 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (x : Cart[Real, 3]))"), th))
    @tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 3])")), @tactics.disch_tac), t4757)
  })
  let t4754 = @simp.rewrite_tac(@list.List([@convex.thm("AFFINE_HULL_3"), thm_store.get("HALFLINE"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t4751 = @simp.gen_rewrite_rule(fn(x4750 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4750
  }, @list.List([@sets.thm("SUBSET")]))
  let t4753 = @tactics.first_x_assum(fn(x4752 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4751(x4752))
  })
  let t4744 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t4745 = @term_syntax.parse_term("(pushin : (Num, Real, Cart[Real, 2]) -> Cart[Real, 3])(3, real_of_num(0), (b : Cart[Real, 2]))")
  let t4746 = @tactics.map_every(x4741 => @tactics.exists_tac(x4741), @list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t4745, t4744]))
  let t4740 = @simp.rewrite_tac(@list.List([@convex.thm("coplanar")]))
  let t4737 = @drule.match_mp(thm_store.get("ARG_DIV_EQ_SUBSET_HALFLINE"))
  let t4733 = @term_syntax.parse_term("(a : Real)")
  let t4735 = @tactics.x_choose_then(@term_syntax.parse_term("(b : Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t4739 = @tactics.disch_then(fn(x4738 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x4736 : @kernel.Thm) -> @tactics.Tactic raise {
      t4735(((x4734 : @kernel.Thm) => @bool.spec(t4733, x4734))(x4736))
    })(t4737(x4738))
  })
  let t4732 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t4728 = @simp.gen_rewrite_rule(fn(x4725 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4726 = @equal.rand_conv(x4725)
    fn(x4727 : @kernel.Term) -> @kernel.Thm raise {
      s4726(x4727)
    }
  }, @list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t4730 = @tactics.first_x_assum(fn(x4729 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4728(x4729))
  })
  let t4721 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("AZIM_ARG")]))
  let t4720 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4719 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LE_LT"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t4718 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t4717 = @class.asm_cases_tac(@term_syntax.parse_term("(v1 : Real) == real_of_num(0)"))
  let t4716 = @tactics.x_gen_tac(@term_syntax.parse_term("(v1 : Real)"))
  let t4714 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t4713 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])"))
  let t4712 = @tactics.pop_assum(x4709 => @tactics.mp_tac(x4709))
  let t4708 = @simp.asm_rewrite_tac(@list.List([]))
  let t4707 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("azim_def"), @sets.thm("EMPTY_GSPEC"), @convex.thm("COPLANAR_EMPTY")])), @tactics.all_tac])
  let t4706 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (w1 : Cart[Real, 3])})"))
  let t4775 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4706), t4707), t4708), t4712), t4713), (x4715 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t4714, x4715)), t4716), t4717), t4718), t4719), t4720), t4721), t4730), t4732), t4739), t4740), t4746), t4753), t4754), t4758), t4759), t4760), t4766), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t4773), t4774), @calc_rat.real_arith_tac)
  thm_store.set("COPLANAR_AZIM_EQ", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ a : Real, (collinear({v0, v1, w1}) → !(a == real_of_num(0))) → coplanar({(z : Cart[Real, 3]) | azim(v0, v1, w1, z) == a})"), t4775))
}

///|
/// delta_x
fn step_260() -> Unit raise {
  thm_store.set("delta_x", @pair.new_definition(@term_syntax.parse_term("(delta_x : (Real, Real, Real, Real, Real, Real) -> Real)((x1 : Real), (x2 : Real), (x3 : Real), (x4 : Real), (x5 : Real), (x6 : Real)) == x1 * (x4 * (-x1 + (x2 + (x3 - x4 + (x5 + x6))))) + (x2 * (x5 * (x1 - x2 + (x3 + (x4 - x5 + x6)))) + (x3 * (x6 * (x1 + (x2 - x3 + (x4 + (x5 - x6))))) - x2 * (x3 * x4) - x1 * (x3 * x5) - x1 * (x2 * x6) - x4 * (x5 * x6)))")))
}

///|
/// VOLUME_OF_CLOSED_TETRAHEDRON
fn step_261() -> Unit raise {
  let t4784 = @tactics.conv_tac(@calc_rat.real_ring)
  let t4783 = @simp.simp_tac(@list.List([@vectors.thm("DOT_3"), @vectors.thm("VECTOR_SUB_COMPONENT"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t4782 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("NORM_POW_2")]))
  let t4781 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_MUL"), @real.thm("REAL_POW2_ABS"), thm_store.get("delta_x")]))
  let t4780 = @simp.simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @real.thm("REAL_ABS_POS"), @realarith.thm("REAL_POS")]))
  let t4779 = @tactics.match_mp_tac(@real.thm("SQRT_UNIQUE"))
  let t4778 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / real_of_num(6) == (y : Real) / real_of_num(12)) == (y == real_of_num(2) * x)"))]))
  let t4777 = @simp.rewrite_tac(@list.List([@measure.thm("MEASURE_TETRAHEDRON")]))
  let t4776 = @simp.rewrite_tac(@list.List([@pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  let t4785 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4776), t4777), t4778), t4779), t4780), t4781), t4782), t4783), t4784)
  thm_store.set("VOLUME_OF_CLOSED_TETRAHEDRON", @tactics.prove(@term_syntax.parse_term("∀ x1 : Cart[Real, 3], ∀ x2 : Cart[Real, 3], ∀ x3 : Cart[Real, 3], ∀ x4 : Cart[Real, 3], measure(hull(convex, {x1, x2, x3, x4})) == sqrt(delta_x(pow(distance((x1, x2)), 2), pow(distance((x1, x3)), 2), pow(distance((x1, x4)), 2), pow(distance((x3, x4)), 2), pow(distance((x2, x4)), 2), pow(distance((x2, x3)), 2))) / real_of_num(12)"), t4785))
}

///|
/// VOLUME_OF_TETRAHEDRON
fn step_262() -> Unit raise {
  let t4789 = @simp.simp_tac(@list.List([@cart.thm("DIMINDEX_3"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("CARD_CLAUSES")]))
  let t4788 = @tactics.match_mp_tac(thm_store.get("MEASURE_CONV0_CONVEX_HULL"))
  let t4787 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("VOLUME_OF_CLOSED_TETRAHEDRON"))]))
  let t4786 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t4790 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4786), t4787), t4788), t4789), @int.arith_tac)
  thm_store.set("VOLUME_OF_TETRAHEDRON", @tactics.prove(@term_syntax.parse_term("∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], ∀ v3 : Cart[Real, 3], ∀ v4 : Cart[Real, 3], measure(conv0({v1, v2, v3, v4})) == LET((x12 : Real) => LET_END(LET((x13 : Real) => LET_END(LET((x14 : Real) => LET_END(LET((x23 : Real) => LET_END(LET((x24 : Real) => LET_END(LET((x34 : Real) => LET_END(sqrt(delta_x(x12, x13, x14, x34, x24, x23)) / real_of_num(12)), pow(distance((v3, v4)), 2))), pow(distance((v2, v4)), 2))), pow(distance((v2, v3)), 2))), pow(distance((v1, v4)), 2))), pow(distance((v1, v3)), 2))), pow(distance((v1, v2)), 2))"), t4790))
}

///|
/// AREA_UNIT_CBALL
fn step_263() -> Unit raise {
  let t4849 = @simp.asm_simp_tac(@list.List([@misc.thm("ABS_SQUARE_LT_1"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_SUB_LE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4848 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("pow((s : Real), 2) == real_of_num(1) - pow((x : Real), 2) && pow(x, 2) < real_of_num(1) → inv(s) + (x * (-(real_of_num(2) * x) * (inv(real_of_num(2)) * inv(s))) + s) == real_of_num(2) * s")))
  let t4847 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LT"), @misc.thm("ABS_SQUARE_LT_1")]))
  let t4846 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_LZERO"), @calc_int.thm("REAL_MUL_RNEG"), @real.thm("REAL_INV_MUL")]))
  let t4845 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID"), @real.thm("REAL_POW_1"), @realarith.thm("REAL_MUL_RID")]))
  let t4844 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t4843 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4850 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL"), @real.thm("REAL_BOUNDS_LT")])), t4843), @realanalysis.real_diff_tac), t4844), t4845), t4846), t4847), t4848), t4849)
  let t4842 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_SQRT")]))
  let t4841 = @simp.simp_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_SUB"), @realanalysis.thm("REAL_CONTINUOUS_ON_POW"), @realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t4840 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_COMPOSE"))
  let t4839 = @simp.gen_rewrite_tac(fn(x4836 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4837 = @equal.land_conv(x4836)
    fn(x4838 : @kernel.Term) -> @kernel.Thm raise {
      s4837(x4838)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t4835 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t4834 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_MUL"))
  let t4833 = @simp.simp_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ASN"), @misc.thm("IN_REAL_INTERVAL"), @real.thm("REAL_BOUNDS_LE")]))
  let t4851 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_ADD")), t4833), t4834), t4835), t4839), t4840), t4841), t4842), t4850])
  let t4832 = @tactics.disch_then(@tactics.match_mp_tac)
  let t4831 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) / real_of_num(2) - -(x / real_of_num(2)) == x"))]))
  let t4830 = @simp.rewrite_tac(@list.List([@real.thm("SQRT_0"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_ADD_RID")]))
  let t4829 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4828 = @simp.rewrite_tac(@list.List([@transcendentals.thm("ASN_1"), @transcendentals.thm("ASN_NEG_1")]))
  let t4824 = @term_syntax.parse_term("real_of_num(1)")
  let t4825 = @term_syntax.parse_term("-real_of_num(1)")
  let t4826 = @term_syntax.parse_term("(x : Real) => real_of_num(2) * sqrt(real_of_num(1) - pow(x, 2))")
  let t4827 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => asn(x) + x * sqrt(real_of_num(1) - pow(x, 2))"), t4826, t4825, t4824]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS_INTERIOR")))
  let t4822 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POS_LE"), @realarith.thm("REAL_SUB_LE"), @equal.gsym(@real.thm("REAL_LE_SQUARE_ABS")), @calc_int.thm("REAL_ABS_NUM")]))
  let t4821 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → -x <= x")))
  let t4820 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("REAL_POW_ONE")])), @calc_rat.real_arith_tac)])
  let t4819 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("DROP_NEG")]))
  let t4813 = @drule.part_match(fn(x4812 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x4812))
  }, @integration.thm("CONTENT_1"))
  let t4808 = @simp.rewrite_tac(@list.List([@real.thm("REAL_BOUNDS_LE"), @vectors.thm("VECTOR_ADD_LID"), @vectors.thm("VECTOR_SUB_LZERO")]))
  let t4807 = @simp.simp_tac(@list.List([@misc.thm("IN_REAL_INTERVAL"), @measure.thm("MEASURE_INTERVAL")]))
  let t4823 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t4807), t4808), @tactics.disch_tac), fn(x4818 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4817 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4815 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4814 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t4813(x4814))
        })(@kernel.rand(x4815))
      })((fn(x4816 : @tactics.Goal) -> @kernel.Term {
        x4816.1
      })(x4817))
    })(x4818)(x4818)
  }), t4819), @tactics.ants_tac), t4820), t4821), t4822), @tactics.all_tac])
  let t4806 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => real_of_num(2) * sqrt(real_of_num(1) - pow(t, 2))"))
  let t4805 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ"))
  let t4804 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV"), @topology.thm("BALL_1")]))
  let t4803 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4802 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, (abs(t) <= real_of_num(1)) == IN(t, real_interval([(-real_of_num(1), real_of_num(1))]))"), fn(x4800 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4800
    @simp.rewrite_tac(@list.List([th]))
  })
  let t4799 = @simp.rewrite_tac(@list.List([@measure.thm("MEASURE_EMPTY")]))
  let t4798 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t4797 = @simp.rewrite_tac(@list.List([@vectors.thm("VEC_COMPONENT"), @vectors.thm("DROPOUT_0"), @real.thm("REAL_SUB_RZERO")]))
  let t4796 = @simp.simp_tac(@list.List([@cart.thm("DIMINDEX_1"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @topology.thm("COMPACT_CBALL"), @realanalysis.thm("SLICE_CBALL")]))
  let t4795 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t4792 = @term_syntax.parse_type("N")
  let t4793 = (@term_syntax.parse_type("2"), t4792)
  let t4791 = @term_syntax.parse_type("M")
  let t4794 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("1"), t4791), t4793]), @realanalysis.thm("FUBINI_SIMPLE_COMPACT")))
  let t4852 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4794), t4795), t4796), t4797), t4798), t4799), t4802), t4803), t4804), t4805), t4806), @tactics.conj_tac), t4823), t4827), t4828), t4829), t4830), t4831), t4832), @tactics.conj_tac), t4851)
  thm_store.set("AREA_UNIT_CBALL", @tactics.prove(@term_syntax.parse_term("(measure : ((Cart[Real, 2]) -> Bool) -> Real)((cball : ((Cart[Real, 2], Real), Cart[Real, 2]) -> Bool)(((vec : (Num) -> Cart[Real, 2])(0), real_of_num(1)))) == pi"), t4852))
}

///|
/// AREA_CBALL
fn step_264() -> Unit raise {
  let t4900 = @simp.asm_rewrite_tac(@list.List([]))
  let t4899 = @simp.once_rewrite_tac(@list.List([@vectors.thm("NORM_SUB")]))
  let t4898 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LE_LDIV_EQ"), @realax.thm("REAL_MUL_LID")]))
  let t4897 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t4896 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_abs")]))
  let t4895 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV")]))
  let t4894 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @real.thm("REAL_MUL_RINV")]))
  let t4893 = @tactics.exists_tac(@term_syntax.parse_term("op_pct(inv((r : Real)), (w : Cart[Real, 2]) - (z : Cart[Real, 2]))"))
  let t4892 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t4891 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @real.thm("REAL_LE_LMUL"), @vectors.thm("dist")]))
  let t4890 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(abs((r : Real)) * (x : Real) <= r) == (abs(r) * x <= r * real_of_num(1))"))]))
  let t4889 = @simp.rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((z : Cart[Real, _]), vector_add((a : Cart[Real, _]), z))) == vector_norm(a)")), @vectors.thm("NORM_MUL")]))
  let t4888 = @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL")]))
  let t4887 = @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL_0"), @sets.thm("IN_IMAGE")]))
  let t4886 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t4885 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t4884 = @tactics.disch_then(fn(x4883 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x4883))
  })
  let t4879 = @simp.gen_rewrite_tac(fn(x4878 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4872 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4873 = @equal.land_conv(x4872)
      fn(x4874 : @kernel.Term) -> @kernel.Thm raise {
        s4873(x4874)
      }
    })((fn(x4875 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4876 = @equal.once_depth_conv(x4875)
      fn(x4877 : @kernel.Term) -> @kernel.Thm raise {
        s4876(x4877)
      }
    })(x4878))
  }, @list.List([@realax.thm("REAL_MUL_SYM")]))
  let t4871 = @tactics.disch_then(fn(x4870 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@bool.conjunct2(x4870))
  })
  let t4866 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_abs"), @cart.thm("DIMINDEX_2")]))
  let t4865 = @simp.rewrite_tac(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE"), @measure.thm("MEASURABLE_CBALL"), thm_store.get("AREA_UNIT_CBALL")]))
  let t4861 = @term_syntax.parse_term("pi")
  let t4862 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t4863 = @term_syntax.parse_term("(r : Real)")
  let t4864 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(cball : ((Cart[Real, 2], Real), Cart[Real, 2]) -> Bool)(((vec : (Num) -> Cart[Real, 2])(0), real_of_num(1)))"), t4863, t4862, t4861]), @measure.thm("HAS_MEASURE_AFFINITY")))
  let t4860 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (r : Real)"), x4857 => @tactics.assume_tac(x4857))
  let t4855 = @simp.rewrite_tac(@list.List([@measure.thm("HAS_MEASURE_0"), @integration.thm("NEGLIGIBLE_SING")]))
  let t4854 = @tactics.match_mp_tac(@measure.thm("MEASURE_UNIQUE"))
  let t4856 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@topology.thm("CBALL_SING"), @realarith.thm("REAL_POW_2"), @calc_int.thm("REAL_MUL_RZERO")])), t4854), t4855), @tactics.all_tac])
  let t4853 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Real) == real_of_num(0)"))
  let t4901 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4853), t4856), t4860), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t4864), t4865), t4866), t4871), t4879), t4884), @tactics.ap_term_tac), t4885), t4886), t4887), t4888), t4889), t4890), t4891), t4892), @tactics.disch_tac), t4893), t4894), @tactics.conj_tac), @list.List([@vectors.norm_arith_tac, @tactics.all_tac])), t4895), t4896), t4897), t4898), t4899), t4900)
  thm_store.set("AREA_CBALL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ r : Real, real_of_num(0) <= r → measure(cball((z, r))) == pi * pow(r, 2)"), t4901))
}

///|
/// AREA_BALL
fn step_265() -> Unit raise {
  let t4905 = @simp.simp_tac(@list.List([@topology.thm("BOUNDED_CBALL"), @measure.thm("NEGLIGIBLE_CONVEX_FRONTIER"), @convex.thm("CONVEX_CBALL")]))
  let t4904 = @tactics.match_mp_tac(@measure.thm("MEASURE_INTERIOR"))
  let t4903 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4902 = @equal.gsym(thm_store.get("AREA_CBALL"))
  let t4906 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(@topology.thm("INTERIOR_CBALL")), t4902])), t4903), t4904), t4905)
  thm_store.set("AREA_BALL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ r : Real, real_of_num(0) <= r → measure(ball((z, r))) == pi * pow(r, 2)"), t4906))
}

///|
/// VOLUME_CBALL
fn step_266() -> Unit raise {
  let t4936 = @tactics.conv_tac(@calc_rat.real_ring)
  let t4937 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t4936)
  let t4935 = @tactics.conv_tac(@calc_rat.real_ring)
  let t4934 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t4933 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4938 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t4933), @realanalysis.real_diff_tac), t4934), t4935), t4937])
  let t4932 = @simp.rewrite_tac(@list.List([]))
  let t4928 = @term_syntax.parse_term("(r : Real)")
  let t4929 = @term_syntax.parse_term("-(r : Real)")
  let t4930 = @term_syntax.parse_term("(t : Real) => pi * (pow((r : Real), 2) - pow(t, 2))")
  let t4931 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => pi * (pow((r : Real), 2) * t - real_of_num(1) / real_of_num(3) * pow(t, 3))"), t4930, t4929, t4928]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t4925 = @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (r : Real) → abs(x) <= abs(r)"))
  let t4926 = @simp.simp_tac(@list.List([thm_store.get("AREA_CBALL"), @real.thm("SQRT_POS_LE"), @realarith.thm("REAL_SUB_LE"), @equal.gsym(@real.thm("REAL_LE_SQUARE_ABS")), @real.thm("SQRT_POW_2"), t4925]))
  let t4924 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL"), @real.thm("REAL_BOUNDS_LE")]))
  let t4927 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t4924), t4926), @tactics.all_tac])
  let t4923 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => pi * (pow((r : Real), 2) - pow(t, 2))"))
  let t4922 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ"))
  let t4921 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t4920 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4919 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, (abs(t) <= (r : Real)) == IN(t, real_interval([(-r, r)]))"), fn(x4917 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4917
    @simp.rewrite_tac(@list.List([th]))
  })
  let t4916 = @simp.rewrite_tac(@list.List([@measure.thm("MEASURE_EMPTY")]))
  let t4915 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t4914 = @simp.rewrite_tac(@list.List([@vectors.thm("VEC_COMPONENT"), @vectors.thm("DROPOUT_0"), @real.thm("REAL_SUB_RZERO")]))
  let t4913 = @simp.simp_tac(@list.List([@cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @topology.thm("COMPACT_CBALL"), @realanalysis.thm("SLICE_CBALL")]))
  let t4912 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t4909 = @term_syntax.parse_type("N")
  let t4910 = (@term_syntax.parse_type("3"), t4909)
  let t4908 = @term_syntax.parse_type("M")
  let t4911 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("2"), t4908), t4910]), @realanalysis.thm("FUBINI_SIMPLE_COMPACT")))
  let t4907 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4939 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(z : Cart[Real, 3])")), t4907), t4911), t4912), t4913), t4914), t4915), t4916), t4919), t4920), t4921), t4922), t4923), @tactics.conj_tac), t4927), t4931), t4932), @tactics.ants_tac), t4938)
  thm_store.set("VOLUME_CBALL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ r : Real, real_of_num(0) <= r → measure(cball((z, r))) == real_of_num(4) / real_of_num(3) * (pi * pow(r, 3))"), t4939))
}

///|
/// VOLUME_BALL
fn step_267() -> Unit raise {
  let t4943 = @simp.simp_tac(@list.List([@topology.thm("BOUNDED_CBALL"), @measure.thm("NEGLIGIBLE_CONVEX_FRONTIER"), @convex.thm("CONVEX_CBALL")]))
  let t4942 = @tactics.match_mp_tac(@measure.thm("MEASURE_INTERIOR"))
  let t4941 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4940 = @equal.gsym(thm_store.get("VOLUME_CBALL"))
  let t4944 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(@topology.thm("INTERIOR_CBALL")), t4940])), t4941), t4942), t4943)
  thm_store.set("VOLUME_BALL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ r : Real, real_of_num(0) <= r → measure(ball((z, r))) == real_of_num(4) / real_of_num(3) * (pi * pow(r, 3))"), t4944))
}

///|
/// rconesgn
fn step_268() -> Unit raise {
  thm_store.set("rconesgn", @pair.new_definition(@term_syntax.parse_term("(rconesgn : ((Real, Real) -> Bool, Cart[Real, A], Cart[Real, A], Real, Cart[Real, A]) -> Bool)((sgn : (Real, Real) -> Bool), (v : Cart[Real, A]), (w : Cart[Real, A]), (h : Real)) == {(x : Cart[Real, A]) | sgn(dot(x - v, w - v), distance((x, v)) * (distance((w, v)) * h))}")))
}

///|
/// rcone_gt
fn step_269() -> Unit raise {
  thm_store.set("rcone_gt", @pair.new_definition(@term_syntax.parse_term("(rcone_gt : (Cart[Real, _], Cart[Real, _], Real, Cart[Real, _]) -> Bool) == rconesgn(op_gt)")))
}

///|
/// rcone_ge
fn step_270() -> Unit raise {
  thm_store.set("rcone_ge", @pair.new_definition(@term_syntax.parse_term("(rcone_ge : (Cart[Real, _], Cart[Real, _], Real, Cart[Real, _]) -> Bool) == rconesgn(op_gt_eq)")))
}

///|
/// rcone_eq
fn step_271() -> Unit raise {
  thm_store.set("rcone_eq", @pair.new_definition(@term_syntax.parse_term("(rcone_eq : (Cart[Real, _], Cart[Real, _], Real, Cart[Real, _]) -> Bool) == rconesgn(op_eq)")))
}

///|
/// frustum
fn step_272() -> Unit raise {
  thm_store.set("frustum", @pair.new_definition(@term_syntax.parse_term("(frustum : (Cart[Real, N], Cart[Real, N], Real, Real, Real, Cart[Real, N]) -> Bool)((v0 : Cart[Real, N]), (v1 : Cart[Real, N]), (h1 : Real), (h2 : Real), (a : Real)) == {(y : Cart[Real, N]) | rcone_gt(v0, v1, a, y) && LET((d : Real) => LET_END(LET((n : Real) => LET_END(h1 * n < d && d < h2 * n), norm(v1 - v0))), dot(y - v0, v1 - v0))}")))
}

///|
/// frustt
fn step_273() -> Unit raise {
  thm_store.set("frustt", @pair.new_definition(@term_syntax.parse_term("(frustt : (Cart[Real, _], Cart[Real, _], Real, Real, Cart[Real, _]) -> Bool)((v0 : Cart[Real, _]), (v1 : Cart[Real, _]), (h : Real), (a : Real)) == frustum(v0, v1, real_of_num(0), h, a)")))
}

///|
/// FRUSTUM_DEGENERATE
fn step_274() -> Unit raise {
  let t4947 = @sets.set_tac(@list.List([]))
  let t4946 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @realarith.thm("REAL_LT_REFL")]))
  let t4945 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t4948 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("frustum"), @vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("NORM_0"), @vectors.thm("DOT_RZERO")])), t4945), t4946), t4947)
  thm_store.set("FRUSTUM_DEGENERATE", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, _], ∀ h1 : Real, ∀ h2 : Real, ∀ a : Real, frustum(v0, v0, h1, h2, a) == {}"), t4948))
}

///|
/// CONVEX_RCONE_GT
fn step_275() -> Unit raise {
  let t4965 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_CONVEX_BOUND2_LT")), @calc_rat.asm_real_arith_tac)
  let t4964 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL")]))
  let t4963 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("norm((x : Cart[Real, N])) == (a : Real) && norm((y : Cart[Real, N])) == (b : Real) → norm(x + y) <= a + b")))
  let t4962 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t4961 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t4960 = @simp.asm_rewrite_tac(@list.List([]))
  let t4959 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t4966 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ADD_RDISTRIB")), @realax.thm("REAL_MUL_ASSOC")])), t4959), t4960), t4961), t4962), t4963), t4964), @tactics.conj_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), @calc_rat.asm_real_arith_tac), t4965])
  let t4958 = @tactics.exists_tac(@term_syntax.parse_term("(real_of_num(1) - (t : Real)) * (norm((x : Cart[Real, N])) * (norm((v1 : Cart[Real, N])) * (a : Real))) + t * (norm((y : Cart[Real, N])) * (norm(v1) * a))"))
  let t4957 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t4956 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4953 = @term_syntax.parse_term("(t : Real)")
  let t4954 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t4955 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t4954, t4953]))
  let t4952 = @simp.rewrite_tac(@list.List([@convex.thm("CONVEX_ALT"), @sets.thm("IN_ELIM_THM"), @realax.thm("real_gt"), @vectors.thm("DOT_LADD"), @vectors.thm("DOT_LMUL")]))
  let t4951 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t4950 = @tactics.repeat_tac(@tactics.gen_tac)
  let t4949 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, N])"))
  let t4967 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("rcone_gt"), thm_store.get("rconesgn")])), t4949), t4950), t4951), t4952), @tactics.disch_tac), t4955), t4956), t4957), t4958), @tactics.conj_tac), t4966)
  thm_store.set("CONVEX_RCONE_GT", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, N], ∀ v1 : Cart[Real, N], ∀ a : Real, real_of_num(0) <= a → convex(rcone_gt(v0, v1, a))"), t4967))
}

///|
/// OPEN_RCONE_GT
fn step_276() -> Unit raise {
  let t4984 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@topology.thm("CONTINUOUS_AT_LIFT_NORM"))]))
  let t4983 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_CMUL"))
  let t4982 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@topology.thm("CONTINUOUS_AT_LIFT_DOT"))]))
  let t4981 = @simp.once_rewrite_tac(@list.List([@vectors.thm("DOT_SYM")]))
  let t4980 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_SUB"))
  let t4979 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")]))
  let t4978 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t4977 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_SUB")]))
  let t4976 = @tactics.disch_then(@tactics.match_mp_tac)
  let t4975 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @realax.thm("real_gt"), @realarith.thm("REAL_SUB_LT"), @vectors.thm("LIFT_DROP")]))
  let t4974 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("drop"))]))
  let t4973 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_HALFSPACE_COMPONENT_GT")]))
  let t4971 = @term_syntax.parse_term("{(x : Cart[Real, Unit]) | op_dollar(x, 1) > real_of_num(0)}")
  let t4972 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N]) => lift(dot(x, (v1 : Cart[Real, N])) - norm(x) * (norm(v1) * (a : Real)))"), t4971]), @topology.thm("CONTINUOUS_OPEN_PREIMAGE_UNIV")))
  let t4970 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t4969 = @tactics.repeat_tac(@tactics.gen_tac)
  let t4968 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, N])"))
  let t4985 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("rcone_gt"), thm_store.get("rconesgn")])), t4968), t4969), t4970), t4972), t4973), t4974), t4975), t4976), @tactics.gen_tac), t4977), t4978), t4979), t4980), t4981), t4982), t4983), t4984)
  thm_store.set("OPEN_RCONE_GT", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, N], ∀ v1 : Cart[Real, N], ∀ a : Real, open(rcone_gt(v0, v1, a))"), t4985))
}

///|
/// RCONE_GT_NEG
fn step_277() -> Unit raise {
  let t4991 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LNEG")]))
  let t4990 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(real_of_num(2), (v : Cart[Real, N])) - (x : Cart[Real, N]) - v == -(x - v)"))]))
  let t4989 = @simp.rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance((vector_sub(op_pct(real_of_num(2), (x : Cart[Real, _])), (y : Cart[Real, _])), x)) == distance((y, x))"))]))
  let t4992 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("rcone_gt"), thm_store.get("rconesgn"), thm_store.get("rcone_ge"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNIV")])), t4989), t4990), t4991), @calc_rat.real_arith_tac)
  let t4993 = @list.List([@meson.meson_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) - (a - (b : Cart[Real, N])) == b"))])), t4992])
  let t4988 = @simp.rewrite_tac(@list.List([]))
  let t4987 = @tactics.match_mp_tac(@sets.thm("SURJECTIVE_IMAGE_EQ"))
  let t4986 = @tactics.conv_tac(@equal.sym_conv)
  let t4994 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4986), t4987), t4988), @tactics.conj_tac), t4993)
  thm_store.set("RCONE_GT_NEG", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, N], ∀ v1 : Cart[Real, N], ∀ a : Real, rcone_gt(v0, v1, -a) == IMAGE((x : Cart[Real, N]) => op_pct(real_of_num(2), v0) - x, DIFF(UNIV, rcone_ge(v0, v1, a)))"), t4994))
}

///|
/// VOLUME_FRUSTT_STRONG
fn step_278() -> Unit raise {
  let t5106 = @tactics.conv_tac(@calc_rat.real_field)
  let t5105 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (a : Real)"))
  let t5107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t5105), t5106)
  let t5104 = @tactics.conv_tac(@calc_rat.real_ring)
  let t5103 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t5102 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5108 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5102), @realanalysis.real_diff_tac), t5103), t5104), t5107])
  let t5101 = @simp.rewrite_tac(@list.List([]))
  let t5097 = @term_syntax.parse_term("(h : Real)")
  let t5098 = @term_syntax.parse_term("real_of_num(0)")
  let t5099 = @term_syntax.parse_term("(t : Real) => pi * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 2))")
  let t5100 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => pi / real_of_num(3) * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 3))"), t5099, t5098, t5097]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t5095 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@realarith.thm("REAL_NOT_LT")])))
  let t5096 = @list.List([@meson.asm_meson_tac(@list.List([@misc.thm("REAL_INTERVAL_EQ_EMPTY"), @realanalysis.thm("HAS_REAL_INTEGRAL_EMPTY")])), t5095])
  let t5094 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_OPEN_INTERVAL")]))
  let t5093 = @simp.rewrite_tac(@list.List([@equal.gsym(@misc.thm("IN_REAL_INTERVAL")), @realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t5089 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POS_LT"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_LT_MUL"), @real.thm("REAL_POW_MUL"), @equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @real.thm("REAL_POW_LT")]))
  let t5088 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LT_SQUARE")]))
  let t5090 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL_0"), @sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))), t5088), t5089), @calc_rat.real_arith_tac)
  let t5087 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_POW_MUL")]))
  let t5086 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @real.thm("SQRT_POS_LT"), @real.thm("REAL_LT_MUL")]))
  let t5080 = @drule.part_match(fn(x5079 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x5079))
  }, thm_store.get("AREA_BALL"))
  let t5091 = @list.List([@tactics.then_tac(@tactics.then_tac(fn(x5085 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5084 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5082 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5081 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t5080(x5081))
        })(@kernel.rand(x5082))
      })((fn(x5083 : @tactics.Goal) -> @kernel.Term {
        x5083.1
      })(x5084))
    })(x5085)(x5085)
  }, t5086), t5087), t5090])
  let t5075 = @tactics.exists_tac(@term_syntax.parse_term("(measure : ((Cart[Real, 2]) -> Bool) -> Real)((ball : ((Cart[Real, 2], Real), Cart[Real, 2]) -> Bool)(((vec : (Num) -> Cart[Real, 2])(0), sqrt(inv(pow((a : Real), 2)) - real_of_num(1)) * (t : Real))))"))
  let t5074 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t5073 = @simp.asm_rewrite_tac(@list.List([@sets.thm("EMPTY_GSPEC"), @theorems.thm("CONJ_ASSOC"), @measure.thm("MEASURE_EMPTY"), @measure.thm("MEASURABLE_EMPTY")]))
  let t5072 = @simp.rewrite_tac(@list.List([]))
  let t5092 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), @tactics.disch_tac), t5072), @class.cond_cases_tac), t5073), t5074), t5075), @tactics.conj_tac), t5091), @tactics.all_tac])
  let t5071 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => if real_of_num(0) < t && t < (h : Real) { pi * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 2)) } else { real_of_num(0) }"))
  let t5070 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ"))
  let t5068 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_1_LT"), @realarith.thm("REAL_LT_IMP_LE"), @calc_num.thm("ARITH"), @real.thm("REAL_POW_LT")]))
  let t5067 = @tactics.match_mp_tac(@real.thm("REAL_INV_1_LT"))
  let t5069 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LT")])), t5067), t5068), @tactics.all_tac])
  let t5066 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv(pow((a : Real), 2)) - real_of_num(1)"), x5063 => @tactics.assume_tac(x5063))
  let t5062 = @simp.simp_tac(@list.List([thm_store.get("SLICE_312"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @sets.thm("IN_ELIM_THM"), @vectors.thm("VECTOR_3"), @vectors.thm("DOT_3"), @equal.gsym(@vectors.thm("DOT_2"))]))
  let t5061 = @simp.asm_rewrite_tac(@list.List([]))
  let t5060 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5059 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t5057 = @term_syntax.parse_type("M")
  let t5058 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("2"), t5057)]), @realanalysis.thm("FUBINI_SIMPLE_CONVEX_STRONG")))
  let t5054 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO")]))
  let t5053 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_LT_RDIV_EQ"), @real.thm("REAL_POW_LT")]))
  let t5052 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LT_SQUARE")]))
  let t5051 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ"))]))
  let t5050 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt"), @realax.thm("REAL_MUL_LID")]))
  let t5049 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5048 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t5047 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), thm_store.get("rcone_gt"), thm_store.get("rconesgn")]))
  let t5044 = @term_syntax.parse_term("(a : Real)")
  let t5045 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(1)")
  let t5046 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t5045, t5044]), thm_store.get("CONVEX_RCONE_GT")))
  let t5043 = @simp.rewrite_tac(@list.List([@convex.thm("CONVEX_HALFSPACE_COMPONENT_LT")]))
  let t5042 = @tactics.match_mp_tac(@convex.thm("CONVEX_INTER"))
  let t5041 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (y : Real)) == (y > real_of_num(0))"))]))
  let t5055 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x) && (R : (_) -> Bool)(x)} == INTER({(x : _) | Q(x)}, {(x : _) | P(x) && R(x)})"))])), t5041), t5042), t5043), t5046), t5047), t5048), t5049), t5050), t5051), t5052), t5053), t5054)
  let t5040 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE2"))
  let t5037 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@realarith.thm("REAL_LTE_TRANS")))
  let t5039 = @tactics.first_x_assum(fn(x5038 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t5037(x5038))
  })
  let t5036 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 3])"))
  let t5035 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_LT_RDIV_EQ"), @real.thm("REAL_POW_LT")]))
  let t5034 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LT_SQUARE")]))
  let t5033 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_BALL"), @topology.thm("IN_BALL_0"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t5032 = @tactics.exists_tac(@term_syntax.parse_term("(ball : ((Cart[Real, 3], Real), Cart[Real, 3]) -> Bool)(((vec : (Num) -> Cart[Real, 3])(0), (h : Real) / (a : Real)))"))
  let t5056 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("BOUNDED_SUBSET")), t5032), t5033), t5034), t5035), t5036), @tactics.strip_tac), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t5039), t5040), @calc_rat.asm_real_arith_tac), t5055, @tactics.all_tac])
  let t5031 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5030 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) && (a && b → (c : Bool)) → a && b && c")))
  let t5029 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((real_of_num(0) * (x : Real) < (y : Real) && (u : Real) < (v : Real)) && real_of_num(0) < y && y < (h : Real)) == (real_of_num(0) < y && y < h && u < v)"))]))
  let t5028 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_POW_LT"), @real.thm("REAL_LT_RDIV_EQ")]))
  let t5027 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @vectors.thm("NORM_LT_SQUARE")]))
  let t5026 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @real.thm("REAL_LT_IMP_NZ")]))
  let t5025 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @real.thm("REAL_LT_LMUL_EQ"), @real.thm("REAL_LT_MUL_EQ"), @vectors.thm("NORM_POS_LT")]))
  let t5024 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_abs"), @realarith.thm("REAL_MUL_RID")]))
  let t5023 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) * ((x : Real) * (a : Real)) == x * (n * a)"))]))
  let t5022 = @simp.simp_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_BASIS"), @vectors.thm("DOT_BASIS"), @vectors.thm("DOT_RMUL"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5021 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@real.thm("REAL_NOT_LE")])))
  let t5019 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_POS"), @real.thm("REAL_ABS_POS"), @vectors.thm("COMPONENT_LE_NORM"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5018 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t5017 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t5016 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t5015 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * (y : Real) <= (n : Real) * (b * real_of_num(1) * (a : Real))) == (b * (real_of_num(1) * y) <= b * (a * n))"))]))
  let t5014 = @simp.simp_tac(@list.List([@vectors.thm("DOT_RMUL"), @vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_MUL"), @vectors.thm("DOT_BASIS"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5013 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t5012 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 3])"))
  let t5011 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT")]))
  let t5020 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ y : Cart[Real, 3], !((norm : (Cart[Real, 3]) -> Real)(y) * ((norm : (Cart[Real, 3]) -> Real)((op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])((b : Real), (basis : (Num) -> Cart[Real, 3])(1))) * (a : Real)) < (dot : (Cart[Real, 3], Cart[Real, 3]) -> Real)(y, (op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])(b, (basis : (Num) -> Cart[Real, 3])(1))))"), fn(x5009 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5009
    @simp.rewrite_tac(@list.List([th, @sets.thm("EMPTY_GSPEC"), @measure.thm("MEASURABLE_EMPTY"), @topology.thm("BOUNDED_EMPTY"), @convex.thm("CONVEX_EMPTY"), @measure.thm("MEASURE_EMPTY")]))
  }), t5011), t5012), t5013), t5014), t5015), t5016), t5017), t5018), t5019), @tactics.all_tac])
  let t5008 = @simp.asm_rewrite_tac(@list.List([]))
  let t5007 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(1) <= (a : Real)"))
  let t5006 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_RZERO"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @realarith.thm("REAL_LT_REFL"), @measure.thm("MEASURABLE_EMPTY"), @measure.thm("MEASURE_EMPTY"), @sets.thm("EMPTY_GSPEC"), @vectors.thm("VECTOR_MUL_LZERO"), @topology.thm("BOUNDED_EMPTY"), @convex.thm("CONVEX_EMPTY")]))
  let t5003 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == real_of_num(0) || real_of_num(0) < x")))
  let t5005 = @tactics.first_assum(fn(x5004 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.disj_cases_tac(t5003(x5004))
  })
  let t5002 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.disch_tac))
  let t5001 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Real)"))
  let t4999 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t4998 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("DIST_0"), @realax.thm("real_gt")]))
  let t4997 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])"))
  let t4996 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t4995 = @simp.rewrite_tac(@list.List([thm_store.get("frustt"), thm_store.get("frustum"), thm_store.get("rcone_gt"), thm_store.get("rconesgn"), @sets.thm("IN_ELIM_THM")]))
  let t5109 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t4995), t4996), t4997), t4998), (x5000 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t4999, x5000)), t5001), t5002), t5005), t5006), t5007), t5008), t5020), t5021), t5022), t5023), t5024), t5025), t5026), t5027), t5028), t5029), t5030), t5031), t5056), @tactics.strip_tac), t5058), t5059), t5060), t5061), t5062), t5066), t5069), t5070), t5071), @tactics.conj_tac), t5092), t5093), t5094), @class.cond_cases_tac), t5096), t5100), t5101), @tactics.ants_tac), t5108)
  thm_store.set("VOLUME_FRUSTT_STRONG", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ h : Real, ∀ a : Real, real_of_num(0) < a → bounded(frustt(v0, v1, h, a)) && convex(frustt(v0, v1, h, a)) && measurable(frustt(v0, v1, h, a)) && measure(frustt(v0, v1, h, a)) == (if v1 == v0 || real_of_num(1) <= a || h < real_of_num(0) { real_of_num(0) } else { pi * ((pow(h / a, 2) - pow(h, 2)) * (h / real_of_num(3))) })"), t5109))
}

///|
/// VOLUME_FRUSTT
fn step_279() -> Unit raise {
  let t5110 = @simp.simp_tac(@list.List([thm_store.get("VOLUME_FRUSTT_STRONG")]))
  thm_store.set("VOLUME_FRUSTT", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ h : Real, ∀ a : Real, real_of_num(0) < a → measurable(frustt(v0, v1, h, a)) && measure(frustt(v0, v1, h, a)) == (if v1 == v0 || real_of_num(1) <= a || h < real_of_num(0) { real_of_num(0) } else { pi * ((pow(h / a, 2) - pow(h, 2)) * (h / real_of_num(3))) })"), t5110))
}

///|
/// scale
fn step_280() -> Unit raise {
  thm_store.set("scale", @pair.new_definition(@term_syntax.parse_term("(scale : (Cart[Real, 3], Cart[Real, 3]) -> Cart[Real, 3])((t : Cart[Real, 3]), (u : Cart[Real, 3])) == vector([op_dollar(t, 1) * op_dollar(u, 1), op_dollar(t, 2) * op_dollar(u, 2), op_dollar(t, 3) * op_dollar(u, 3)])")))
}

///|
/// normball
fn step_281() -> Unit raise {
  thm_store.set("normball", @pair.new_definition(@term_syntax.parse_term("(normball : (Cart[Real, A], Real, Cart[Real, A]) -> Bool)((x : Cart[Real, A]), (r : Real)) == {(y : Cart[Real, A]) | distance((y, x)) < r}")))
}

///|
/// ellipsoid
fn step_282() -> Unit raise {
  thm_store.set("ellipsoid", @pair.new_definition(@term_syntax.parse_term("(ellipsoid : (Cart[Real, 3], Real, Cart[Real, 3]) -> Bool)((t : Cart[Real, 3]), (r : Real)) == IMAGE(scale(t), normball(vec(0), r))")))
}

///|
/// NORMBALL_BALL
fn step_283() -> Unit raise {
  let t5111 = @simp.rewrite_tac(@list.List([thm_store.get("normball"), @topology.thm("ball"), @vectors.thm("DIST_SYM")]))
  thm_store.set("NORMBALL_BALL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, _], ∀ r : Real, normball(z, r) == ball((z, r))"), t5111))
}

///|
/// MEASURE_SCALE
fn step_284() -> Unit raise {
  let t5129 = @meson.meson_tac(@list.List([@measure.thm("measurable"), @measure.thm("MEASURE_UNIQUE")]))
  let t5130 = @list.List([@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @class.thm("FUN_EQ_THM"), thm_store.get("scale"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_3"), @vectors.thm("VECTOR_3"), @calc_num.thm("ARITH"), @vectors.thm("FORALL_3")])), t5129])
  let t5128 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, 3]) => lambda((k : Num) => op_dollar((t : Cart[Real, 3]), k) * op_dollar(x, k))) == scale(t)"), x5125 => @tactics.subst1_tac(x5125))
  let t5124 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_3"), @determinants.thm("PRODUCT_3")]))
  let t5121 = @drule.match_mp(@measure.thm("HAS_MEASURE_STRETCH"))
  let t5118 = @term_syntax.parse_term("(i : Num) => op_dollar((t : Cart[Real, 3]), i)")
  let t5123 = @tactics.disch_then(fn(x5122 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5120 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x5119 : @kernel.Thm) => @bool.spec(t5118, x5119))(x5120))
    })(t5121(x5122))
  })
  let t5131 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x5112 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5113 = @equal.land_conv(x5112)
    fn(x5114 : @kernel.Term) -> @kernel.Thm raise {
      s5113(x5114)
    }
  }, @list.List([@measure.thm("HAS_MEASURE_MEASURE")]))), t5123), t5124), t5128), t5130)
  thm_store.set("MEASURE_SCALE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 3]) -> Bool, measurable(s) → measurable(IMAGE(scale((t : Cart[Real, 3])), s)) && measure(IMAGE(scale(t), s)) == abs(op_dollar(t, 1) * (op_dollar(t, 2) * op_dollar(t, 3))) * measure(s)"), t5131))
}

///|
/// MEASURE_ELLIPSOID
fn step_285() -> Unit raise {
  let t5146 = @simp.rewrite_tac(@list.List([@measure.thm("MEASURABLE_BALL")]))
  let t5145 = @tactics.match_mp_tac(thm_store.get("MEASURE_SCALE"))
  let t5144 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("ball"))]))
  let t5143 = @simp.once_rewrite_tac(@list.List([@vectors.thm("DIST_SYM")]))
  let t5142 = @simp.rewrite_tac(@list.List([thm_store.get("normball"), thm_store.get("ellipsoid")]))
  let t5139 = @drule.match_mp(thm_store.get("VOLUME_BALL"))
  let t5136 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)")
  let t5141 = @tactics.first_x_assum(fn(x5140 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5138 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x5135 : @kernel.Thm) -> @tactics.Tactic raise {
        @tactics.subst1_tac(@equal.sym(x5135))
      })(((x5137 : @kernel.Thm) => @bool.spec(t5136, x5137))(x5138))
    })(t5139(x5140))
  })
  let t5147 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5141), t5142), t5143), t5144), t5145), t5146)
  thm_store.set("MEASURE_ELLIPSOID", @tactics.prove(@term_syntax.parse_term("∀ t : Cart[Real, 3], ∀ r : Real, real_of_num(0) <= r → measurable(ellipsoid(t, r)) && measure(ellipsoid(t, r)) == abs(op_dollar(t, 1) * (op_dollar(t, 2) * op_dollar(t, 3))) * (real_of_num(4) / real_of_num(3) * (pi * pow(r, 3)))"), t5147))
}

///|
/// MEASURABLE_ELLIPSOID
fn step_286() -> Unit raise {
  let t5152 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY_GSPEC"), @measure.thm("MEASURABLE_EMPTY")]))
  let t5151 = @simp.asm_simp_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("!(real_of_num(0) <= (r : Real)) → !(norm((x : Cart[Real, 3])) < r)"))]))
  let t5150 = @simp.rewrite_tac(@list.List([thm_store.get("ellipsoid"), thm_store.get("NORMBALL_BALL"), @sets.thm("IMAGE"), @topology.thm("IN_BALL_0")]))
  let t5149 = @simp.asm_simp_tac(@list.List([thm_store.get("MEASURE_ELLIPSOID")]))
  let t5148 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (r : Real)"))
  let t5153 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5148), t5149), t5150), t5151), t5152)
  thm_store.set("MEASURABLE_ELLIPSOID", @tactics.prove(@term_syntax.parse_term("∀ t : Cart[Real, 3], ∀ r : Real, measurable(ellipsoid(t, r))"), t5153))
}

///|
/// conic_cap
fn step_287() -> Unit raise {
  thm_store.set("conic_cap", @pair.new_definition(@term_syntax.parse_term("(conic_cap : (Cart[Real, _], Cart[Real, _], Real, Real, Cart[Real, _]) -> Bool)((v0 : Cart[Real, _]), (v1 : Cart[Real, _]), (r : Real), (a : Real)) == INTER(normball(v0, r), rcone_gt(v0, v1, a))")))
}

///|
/// CONIC_CAP_DEGENERATE
fn step_288() -> Unit raise {
  let t5156 = @sets.set_tac(@list.List([]))
  let t5155 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt"), @realarith.thm("REAL_LT_REFL")]))
  let t5154 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_REFL"), @vectors.thm("DOT_RZERO"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t5157 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("conic_cap"), thm_store.get("rcone_gt"), thm_store.get("rconesgn"), @vectors.thm("VECTOR_SUB_REFL")])), t5154), t5155), t5156)
  thm_store.set("CONIC_CAP_DEGENERATE", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, _], ∀ r : Real, ∀ a : Real, conic_cap(v0, v0, r, a) == {}"), t5157))
}

///|
/// BOUNDED_CONIC_CAP
fn step_289() -> Unit raise {
  let t5162 = @sets.set_tac(@list.List([]))
  let t5161 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_BALL")]))
  let t5160 = @tactics.exists_tac(@term_syntax.parse_term("ball(((v0 : Cart[Real, 3]), (r : Real)))"))
  let t5159 = @tactics.match_mp_tac(@topology.thm("BOUNDED_SUBSET"))
  let t5158 = @simp.rewrite_tac(@list.List([thm_store.get("conic_cap"), thm_store.get("NORMBALL_BALL")]))
  let t5163 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5158), t5159), t5160), t5161), t5162)
  thm_store.set("BOUNDED_CONIC_CAP", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, bounded(conic_cap(v0, v1, r, a))"), t5163))
}

///|
/// MEASURABLE_CONIC_CAP
fn step_290() -> Unit raise {
  let t5170 = @sets.set_tac(@list.List([]))
  let t5169 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_BALL")]))
  let t5168 = @tactics.exists_tac(@term_syntax.parse_term("ball(((v0 : Cart[Real, 3]), (r : Real)))"))
  let t5167 = @tactics.match_mp_tac(@topology.thm("BOUNDED_SUBSET"))
  let t5166 = @simp.simp_tac(@list.List([@topology.thm("OPEN_INTER"), thm_store.get("OPEN_RCONE_GT"), @topology.thm("OPEN_BALL")]))
  let t5165 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_OPEN"))
  let t5164 = @simp.rewrite_tac(@list.List([thm_store.get("conic_cap"), thm_store.get("NORMBALL_BALL")]))
  let t5171 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5164), t5165), t5166), t5167), t5168), t5169), t5170)
  thm_store.set("MEASURABLE_CONIC_CAP", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, measurable(conic_cap(v0, v1, r, a))"), t5171))
}

///|
/// VOLUME_CONIC_CAP_STRONG
fn step_291() -> Unit raise {
  let t5370 = @tactics.conv_tac(@calc_rat.real_field)
  let t5369 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (a : Real)"))
  let t5371 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t5369), t5370)
  let t5368 = @tactics.conv_tac(@calc_rat.real_ring)
  let t5367 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t5366 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5365 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE"), @realarith.thm("REAL_SUB_LE")]))
  let t5372 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * (r : Real) <= r) == (real_of_num(0) <= r * (real_of_num(1) - a))"))])), t5365), t5366), @realanalysis.real_diff_tac), t5367), t5368), t5371])
  let t5364 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5360 = @term_syntax.parse_term("(r : Real)")
  let t5361 = @term_syntax.parse_term("(a : Real) * (r : Real)")
  let t5362 = @term_syntax.parse_term("(t : Real) => pi * (pow((r : Real), 2) - pow(t, 2))")
  let t5363 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => pi * (pow((r : Real), 2) * t - pow(t, 3) / real_of_num(3))"), t5362, t5361, t5360]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t5358 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POS_LE"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_SUB_LE"), @real.thm("REAL_POW_LE2")]))
  let t5356 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5355 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) * (r : Real)"))
  let t5357 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5355), t5356), @tactics.all_tac])
  let t5354 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (t : Real)"), x5351 => @tactics.assume_tac(x5351))
  let t5345 = @drule.part_match(fn(x5344 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x5344))
  }, thm_store.get("AREA_BALL"))
  let t5340 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5359 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t5340), @tactics.strip_tac), fn(x5350 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5349 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5347 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5346 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t5345(x5346))
        })(@kernel.rand(x5347))
      })((fn(x5348 : @tactics.Goal) -> @kernel.Term {
        x5348.1
      })(x5349))
    })(x5350)(x5350)
  }), t5354), t5357), t5358), @tactics.all_tac])
  let t5339 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => pi * (pow((r : Real), 2) - pow(t, 2))"))
  let t5338 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ"))
  let t5336 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LE2"), @realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5335 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t5334 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ"), @real.thm("REAL_POW_LT"), @equal.gsym(@real.thm("REAL_POW_MUL"))]))
  let t5333 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → ((x : Real) < a) == (x < a && x < b)")))
  let t5331 = @equal.gsym(@real.thm("REAL_LT_RDIV_EQ"))
  let t5332 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), t5331, @real.thm("REAL_POW_LT")]))
  let t5330 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < (r : Real) - (t : Real)) == (t + x < r)"))]))
  let t5329 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_2")]))
  let t5328 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 2])"))
  let t5327 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POS_LE"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_SUB_LE"), @real.thm("REAL_POW_LE2")]))
  let t5325 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5324 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) * (r : Real)"))
  let t5326 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5324), t5325), @tactics.all_tac])
  let t5323 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (t : Real)"), x5320 => @tactics.assume_tac(x5320))
  let t5319 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL_0"), @vectors.thm("NORM_LT_SQUARE_ALT")]))
  let t5318 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t5317 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5337 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t5317), @tactics.strip_tac), @tactics.ap_term_tac), t5318), t5319), t5323), t5326), t5327), t5328), t5329), t5330), t5332), t5333), t5334), t5335), t5336), @tactics.all_tac])
  let t5316 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => (measure : ((Cart[Real, 2]) -> Bool) -> Real)((ball : ((Cart[Real, 2], Real), Cart[Real, 2]) -> Bool)(((vec : (Num) -> Cart[Real, 2])(0), sqrt(pow((r : Real), 2) - pow(t, 2)))))"))
  let t5373 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ")), t5316), @tactics.conj_tac), t5337), t5338), t5339), @tactics.conj_tac), t5359), t5363), t5364), @tactics.ants_tac), t5372)
  let t5313 = @tactics.conv_tac(@calc_rat.real_field)
  let t5312 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (a : Real)"))
  let t5314 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t5312), t5313)
  let t5311 = @tactics.conv_tac(@calc_rat.real_ring)
  let t5310 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t5309 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5315 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5309), @realanalysis.real_diff_tac), t5310), t5311), t5314])
  let t5308 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5304 = @term_syntax.parse_term("(a : Real) * (r : Real)")
  let t5305 = @term_syntax.parse_term("real_of_num(0)")
  let t5306 = @term_syntax.parse_term("(t : Real) => pi * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 2))")
  let t5307 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => pi / real_of_num(3) * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 3))"), t5306, t5305, t5304]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t5302 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_MUL"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("SQRT_POS_LT"), @realax.thm("REAL_LE_MUL"), @real.thm("SQRT_POW_2")]))
  let t5296 = @drule.part_match(fn(x5295 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x5295))
  }, thm_store.get("AREA_BALL"))
  let t5291 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5303 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t5291), @tactics.strip_tac), fn(x5301 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5300 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5298 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5297 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t5296(x5297))
        })(@kernel.rand(x5298))
      })((fn(x5299 : @tactics.Goal) -> @kernel.Term {
        x5299.1
      })(x5300))
    })(x5301)(x5301)
  }), t5302), @tactics.all_tac])
  let t5290 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => pi * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 2))"))
  let t5289 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ"))
  let t5287 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_SQUARE_ABS"))]))
  let t5286 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t5285 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_POW_LT"), @equal.gsym(@real.thm("REAL_POW_MUL"))]))
  let t5284 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= (a : Real) → ((x : Real) < b) == (x < a && x < b)")))
  let t5282 = @equal.gsym(@real.thm("REAL_LT_RDIV_EQ"))
  let t5283 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), t5282, @real.thm("REAL_POW_LT")]))
  let t5281 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_2")]))
  let t5280 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 2])"))
  let t5279 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LT_RDIV_EQ"), @real.thm("REAL_POW_LT")]))
  let t5278 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < ((a : Real) - real_of_num(1)) * (t : Real)) == (t + x < t * a)"))]))
  let t5277 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POS_LE"), @realax.thm("REAL_LE_MUL"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_POW_MUL")]))
  let t5276 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL_0"), @vectors.thm("NORM_LT_SQUARE_ALT")]))
  let t5275 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t5274 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5288 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t5274), @tactics.strip_tac), @tactics.ap_term_tac), t5275), t5276), t5277), t5278), t5279), t5280), t5281), t5283), t5284), t5285), t5286), t5287), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5273 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => (measure : ((Cart[Real, 2]) -> Bool) -> Real)((ball : ((Cart[Real, 2], Real), Cart[Real, 2]) -> Bool)(((vec : (Num) -> Cart[Real, 2])(0), sqrt(inv(pow((a : Real), 2)) - real_of_num(1)) * t)))"))
  let t5374 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ")), t5273), @tactics.conj_tac), t5288), t5289), t5290), @tactics.conj_tac), t5303), t5307), t5308), @tactics.ants_tac), t5315), t5373])
  let t5272 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_SUB_LE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5271 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * (r : Real) <= r) == (real_of_num(0) <= r * (real_of_num(1) - a))"))]))
  let t5270 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) * (r : Real)"))
  let t5269 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_COMBINE"))
  let t5268 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pi * (real_of_num(2) / real_of_num(3) * ((real_of_num(1) - (a : Real)) * pow((r : Real), 3))) == pi / real_of_num(3) * ((inv(pow(a, 2)) - real_of_num(1)) * pow(a * r, 3)) + (pi * (real_of_num(2) / real_of_num(3) * ((real_of_num(1) - a) * pow(r, 3))) - pi / real_of_num(3) * ((inv(pow(a, 2)) - real_of_num(1)) * pow(a * r, 3)))"))]))
  let t5267 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), @vectors.thm("DOT_3"), @vectors.thm("VECTOR_3"), @vectors.thm("DOT_2")]))
  let t5266 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_OPEN_INTERVAL")]))
  let t5265 = @simp.rewrite_tac(@list.List([@equal.gsym(@misc.thm("IN_REAL_INTERVAL")), @realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t5263 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t5262 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t5261 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_SQUARE")]))
  let t5260 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && (c : Real) <= (d : Real) → !(real_of_num(0) < (r : Real) && d + (a + b) < c)")))
  let t5259 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_LT_SQUARE"), @vectors.thm("DOT_3"), @vectors.thm("VECTOR_3")]))
  let t5258 = @tactics.subgoal_then(@term_syntax.parse_term("∀ y : Cart[Real, 2], !((norm : (Cart[Real, 3]) -> Real)((vector : (List[Real]) -> Cart[Real, 3])([(t : Real), (op_dollar : (Cart[Real, 2], Num) -> Real)(y, 1), (op_dollar : (Cart[Real, 2], Num) -> Real)(y, 2)])) < (r : Real))"), fn(x5256 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x5256
    @simp.rewrite_tac(@list.List([th_2, @sets.thm("EMPTY_GSPEC"), @measure.thm("MEASURE_EMPTY"), @measure.thm("MEASURABLE_EMPTY")]))
  })
  let t5254 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (r : Real)"), fn(x5252 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x5252
    @simp.rewrite_tac(@list.List([th_1, @vectors.thm("NORM_POW_2")]))
  })
  let t5255 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_LT_SQUARE")])), t5254), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5251 = @simp.asm_rewrite_tac(@list.List([]))
  let t5250 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) < (r : Real)"))
  let t5249 = @simp.asm_rewrite_tac(@list.List([@sets.thm("EMPTY_GSPEC"), @measure.thm("MEASURE_EMPTY"), @measure.thm("MEASURABLE_EMPTY")]))
  let t5248 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (t : Real)"))
  let t5247 = @simp.rewrite_tac(@list.List([]))
  let t5264 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), @tactics.disch_tac), t5247), t5248), t5249), t5250), t5251), t5255), t5258), t5259), @tactics.gen_tac), t5260), t5261), t5262), t5263), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5246 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => if real_of_num(0) < t && t < (r : Real) { (measure : ((Cart[Real, 2]) -> Bool) -> Real)({(y : Cart[Real, 2]) | pow((norm : (Cart[Real, 3]) -> Real)((vector : (List[Real]) -> Cart[Real, 3])([t, (op_dollar : (Cart[Real, 2], Num) -> Real)(y, 1), (op_dollar : (Cart[Real, 2], Num) -> Real)(y, 2)])), 2) < pow(r, 2) && (t * t + (dot : (Cart[Real, 2], Cart[Real, 2]) -> Real)(y, y)) * pow((a : Real), 2) < pow(t, 2)}) } else { real_of_num(0) }"))
  let t5245 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ"))
  let t5243 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_1_LT"), @realarith.thm("REAL_LT_IMP_LE"), @calc_num.thm("ARITH"), @real.thm("REAL_POW_LT")]))
  let t5242 = @tactics.match_mp_tac(@real.thm("REAL_INV_1_LT"))
  let t5244 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LT")])), t5242), t5243), @tactics.all_tac])
  let t5241 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv(pow((a : Real), 2)) - real_of_num(1)"), x5238 => @tactics.assume_tac(x5238))
  let t5237 = @simp.simp_tac(@list.List([thm_store.get("SLICE_312"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @sets.thm("IN_ELIM_THM"), @vectors.thm("VECTOR_3"), @vectors.thm("DOT_3"), @equal.gsym(@vectors.thm("DOT_2"))]))
  let t5236 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5235 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t5233 = @term_syntax.parse_type("M")
  let t5234 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("2"), t5233)]), @realanalysis.thm("FUBINI_SIMPLE_CONVEX_STRONG")))
  let t5230 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO")]))
  let t5229 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_LT_RDIV_EQ"), @real.thm("REAL_POW_LT")]))
  let t5228 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LT_SQUARE")]))
  let t5227 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ"))]))
  let t5226 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt"), @realax.thm("REAL_MUL_LID")]))
  let t5225 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5224 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t5223 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), thm_store.get("rcone_gt"), thm_store.get("rconesgn")]))
  let t5220 = @term_syntax.parse_term("(a : Real)")
  let t5221 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(1)")
  let t5222 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t5221, t5220]), thm_store.get("CONVEX_RCONE_GT")))
  let t5219 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("IN_BALL_0")), @convex.thm("CONVEX_BALL"), @sets.thm("SIMPLE_IMAGE"), @sets.thm("IMAGE_ID")]))
  let t5218 = @tactics.match_mp_tac(@convex.thm("CONVEX_INTER"))
  let t5231 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})"))])), t5218), t5219), t5222), t5223), t5224), t5225), t5226), t5227), t5228), t5229), t5230)
  let t5217 = @simp.simp_tac(@list.List([@topology.thm("BOUNDED_BALL"), @topology.thm("IN_BALL_0"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t5216 = @tactics.exists_tac(@term_syntax.parse_term("(ball : ((Cart[Real, 3], Real), Cart[Real, 3]) -> Bool)(((vec : (Num) -> Cart[Real, 3])(0), (r : Real)))"))
  let t5232 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("BOUNDED_SUBSET")), t5216), t5217), t5231, @tactics.strip_tac])
  let t5215 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5214 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) && (a && b → (c : Bool) && (d : Bool)) → a && b && c && d")))
  let t5212 = @tactics.rule_assum_tac(@simp.once_rewrite_rule(@list.List([@realarith.thm("REAL_NOT_LT")])))
  let t5211 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY_GSPEC"), @measure.thm("MEASURE_EMPTY"), @measure.thm("MEASURABLE_EMPTY"), @topology.thm("BOUNDED_EMPTY"), @convex.thm("CONVEX_EMPTY")]))
  let t5213 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("(r : Real) < real_of_num(0) → !(norm((x : Cart[Real, _])) < r)"))])), t5211), t5212])
  let t5210 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @real.thm("REAL_LT_IMP_NZ")]))
  let t5209 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @calc_int.thm("REAL_MUL_LZERO"), @topology.thm("IN_BALL_0"), @sets.thm("IN_ELIM_THM")]))
  let t5208 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_POW_LT"), @real.thm("REAL_LT_RDIV_EQ")]))
  let t5207 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @vectors.thm("NORM_LT_SQUARE")]))
  let t5206 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @real.thm("REAL_LT_LMUL_EQ"), @real.thm("REAL_LT_MUL_EQ"), @vectors.thm("NORM_POS_LT")]))
  let t5205 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_abs"), @realarith.thm("REAL_MUL_RID")]))
  let t5204 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) * ((x : Real) * (a : Real)) == x * (n * a)"))]))
  let t5203 = @simp.simp_tac(@list.List([@vectors.thm("DOT_RMUL"), @vectors.thm("NORM_MUL"), @vectors.thm("REAL_ABS_NORM"), @vectors.thm("DOT_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("NORM_BASIS")]))
  let t5202 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@real.thm("REAL_NOT_LE")])))
  let t5200 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_POS"), @real.thm("REAL_ABS_POS"), @vectors.thm("COMPONENT_LE_NORM"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5199 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t5198 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t5197 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t5196 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * (y : Real) <= (n : Real) * (b * real_of_num(1) * (a : Real))) == (b * (real_of_num(1) * y) <= b * (a * n))"))]))
  let t5195 = @simp.simp_tac(@list.List([@vectors.thm("DOT_RMUL"), @vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_MUL"), @vectors.thm("DOT_BASIS"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5194 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t5193 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 3])"))
  let t5192 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT")]))
  let t5201 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ y : Cart[Real, 3], !((norm : (Cart[Real, 3]) -> Real)(y) * ((norm : (Cart[Real, 3]) -> Real)((op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])((b : Real), (basis : (Num) -> Cart[Real, 3])(1))) * (a : Real)) < (dot : (Cart[Real, 3], Cart[Real, 3]) -> Real)(y, (op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])(b, (basis : (Num) -> Cart[Real, 3])(1))))"), fn(x5190 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5190
    @simp.rewrite_tac(@list.List([th, @sets.thm("EMPTY_GSPEC"), @sets.thm("INTER_EMPTY"), @measure.thm("MEASURE_EMPTY"), @measure.thm("MEASURABLE_EMPTY"), @topology.thm("BOUNDED_EMPTY"), @convex.thm("CONVEX_EMPTY")]))
  }), t5192), t5193), t5194), t5195), t5196), t5197), t5198), t5199), t5200), @tactics.all_tac])
  let t5189 = @simp.asm_rewrite_tac(@list.List([]))
  let t5188 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(1) <= (a : Real)"))
  let t5186 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY_GSPEC"), @sets.thm("INTER_EMPTY"), @measure.thm("MEASURE_EMPTY"), @measure.thm("MEASURABLE_EMPTY"), @convex.thm("CONVEX_EMPTY"), @topology.thm("BOUNDED_EMPTY")]))
  let t5185 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE"), @vectors.thm("NORM_POS_LE")]))
  let t5187 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @equal.gsym(@real.thm("REAL_NOT_LE")), @vectors.thm("DOT_RZERO")])), t5185), t5186), @tactics.all_tac])
  let t5182 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == real_of_num(0) || real_of_num(0) < x")))
  let t5184 = @tactics.first_assum(fn(x5183 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.disj_cases_tac(t5182(x5183))
  })
  let t5181 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.disch_tac))
  let t5180 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Real)"))
  let t5178 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t5177 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("DIST_0"), @realax.thm("real_gt")]))
  let t5176 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])"))
  let t5175 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t5173 = @equal.gsym(@topology.thm("ball"))
  let t5174 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(thm_store.get("normball")), t5173]))
  let t5172 = @simp.rewrite_tac(@list.List([thm_store.get("conic_cap"), thm_store.get("rcone_gt"), thm_store.get("rconesgn"), @sets.thm("IN_ELIM_THM")]))
  let t5375 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5172), t5174), t5175), t5176), t5177), (x5179 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t5178, x5179)), t5180), t5181), t5184), t5187), t5188), t5189), t5201), t5202), t5203), t5204), t5205), t5206), t5207), t5208), t5209), t5210), @class.cond_cases_tac), t5213), t5214), t5215), t5232), t5234), t5235), t5236), t5237), t5241), t5244), t5245), t5246), @tactics.conj_tac), t5264), t5265), t5266), t5267), t5268), t5269), t5270), t5271), t5272), @tactics.conj_tac), t5374)
  thm_store.set("VOLUME_CONIC_CAP_STRONG", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, real_of_num(0) < a → bounded(conic_cap(v0, v1, r, a)) && convex(conic_cap(v0, v1, r, a)) && measurable(conic_cap(v0, v1, r, a)) && measure(conic_cap(v0, v1, r, a)) == (if v1 == v0 || real_of_num(1) <= a || r < real_of_num(0) { real_of_num(0) } else { real_of_num(2) / real_of_num(3) * (pi * ((real_of_num(1) - a) * pow(r, 3))) })"), t5375))
}

///|
/// VOLUME_CONIC_CAP
fn step_292() -> Unit raise {
  let t5376 = @simp.simp_tac(@list.List([thm_store.get("VOLUME_CONIC_CAP_STRONG")]))
  thm_store.set("VOLUME_CONIC_CAP", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, real_of_num(0) < a → measurable(conic_cap(v0, v1, r, a)) && measure(conic_cap(v0, v1, r, a)) == (if v1 == v0 || real_of_num(1) <= a || r < real_of_num(0) { real_of_num(0) } else { real_of_num(2) / real_of_num(3) * (pi * ((real_of_num(1) - a) * pow(r, 3))) })"), t5376))
}

///|
/// NEGLIGIBLE_CIRCULAR_CONE_0_NONPARALLEL
fn step_293() -> Unit raise {
  let t5452 = @simp.asm_rewrite_tac(@list.List([@geom.thm("VECTOR_ANGLE_RMUL"), @geom.thm("VECTOR_ANGLE_REFL")]))
  let t5451 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@geom.thm("VECTOR_ANGLE_RMUL"), @vectors.thm("VECTOR_MUL_EQ_0"), @class.thm("DE_MORGAN_THM")])))
  let t5450 = @tactics.undisch_tac(@term_syntax.parse_term("vector_angle((c : Cart[Real, N]), op_pct(inv((a : Real)) * (u : Real) - inv(a) + real_of_num(1), c)) == (k : Real)"))
  let t5449 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.vector_arith(@term_syntax.parse_term("vector_add((c : Cart[Real, _]), op_pct((a : Real), c)) == op_pct(real_add(a, real_of_num(1)), c)"))])))
  let t5448 = @tactics.disch_then(x5445 => @tactics.subst_all_tac(x5445))
  let t5444 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(vector_add(op_pct((a : Real), (c : Cart[Real, _])), (x : Cart[Real, _])) == op_pct((b : Real), c)) == (x == op_pct(real_sub(b, a), c))"))]))
  let t5443 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @vectors.thm("VECTOR_ADD_LDISTRIB"), @vectors.thm("VECTOR_MUL_LID"), @realax.thm("REAL_MUL_LINV")]))
  let t5439 = @term_syntax.parse_term("(x : Cart[Real, N]) => op_pct(inv((a : Real)), x)")
  let t5442 = @tactics.disch_then(fn(x5441 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5440 : @kernel.Thm) => @equal.ap_term(t5439, x5440))(x5441))
  })
  let t5435 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : Real)"))(x5432 => @tactics.mp_tac(x5432)))
  let t5431 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_EQ_0"), @geom.thm("VECTOR_ANGLE_RMUL"), @vectors.thm("COLLINEAR_LEMMA")]))
  let t5430 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && a < real_of_num(1) → !(abs(a) == real_of_num(1))"))]))
  let t5429 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("((a : Real) * (x : Real) == x) == (a == real_of_num(1) || x == real_of_num(0))"))]))
  let t5428 = @simp.rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((x : Cart[Real, _]), vector_add(x, (a : Cart[Real, _])))) == vector_norm(a)")), @vectors.thm("NORM_MUL")]))
  let t5427 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))
  let t5426 = @simp.rewrite_tac(@list.List([@geom.thm("angle"), @vectors.thm("VECTOR_ADD_SUB")]))
  let t5420 = @term_syntax.parse_term("(c : Cart[Real, N]) + (x : Cart[Real, N])")
  let t5421 = @term_syntax.parse_term("(c : Cart[Real, N])")
  let t5422 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)")
  let t5423 = @term_syntax.parse_term("(c : Cart[Real, N]) + op_pct((a : Real), (x : Cart[Real, N]))")
  let t5424 = @term_syntax.parse_term("(c : Cart[Real, N])")
  let t5425 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)"), t5424, t5423, t5422, t5421, t5420]), @geom.thm("CONGRUENT_TRIANGLES_ASA_FULL")))
  let t5419 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5418 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) || !(b : Bool)) == (a → !b)"))]))
  let t5417 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_ADD_RID"), @geom.thm("VECTOR_ANGLE_REFL")])), @tactics.all_tac])
  let t5416 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) == real_of_num(0)"))
  let t5415 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_RID"), @geom.thm("VECTOR_ANGLE_REFL")])), @tactics.all_tac])
  let t5414 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, N]) == vec(0)"))
  let t5413 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT")), @real.thm("REAL_LT_INV_EQ"), @vectors.thm("NORM_0")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5412 = @class.asm_cases_tac(@term_syntax.parse_term("(c : Cart[Real, N]) + op_pct((a : Real), (x : Cart[Real, N])) == vec(0)"))
  let t5411 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT")), @real.thm("REAL_LT_INV_EQ"), @vectors.thm("NORM_0")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5410 = @class.asm_cases_tac(@term_syntax.parse_term("(c : Cart[Real, N]) + (x : Cart[Real, N]) == vec(0)"))
  let t5409 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t5408 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV"), @sets.thm("IN_DIFF"), @topology.thm("IN_BALL_0"), @realarith.thm("REAL_NOT_LT"), @complexes.thm("CX_INJ")]))
  let t5406 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t5407 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Real)"), t5406]))
  let t5404 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_INV_EQ")]))
  let t5403 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @topology.thm("IN_BALL_0"), @vectors.thm("NORM_0"), @sets.thm("IN_UNIV")]))
  let t5402 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@geom.thm("CONTINUOUS_ON_CX_VECTOR_ANGLE")))
  let t5401 = @simp.simp_tac(@list.List([@topology.thm("CLOSED_DIFF"), @topology.thm("CLOSED_UNIV"), @topology.thm("OPEN_BALL")]))
  let t5405 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_CLOSED_PREIMAGE_CONSTANT")), t5401), t5402), t5403), t5404), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5400 = @tactics.exists_tac(@term_syntax.parse_term("(c : Cart[Real, N])"))
  let t5399 = @tactics.match_mp_tac(@measure.thm("STARLIKE_NEGLIGIBLE_STRONG"))
  let t5398 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t5397 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_COUNTABLE_UNIONS"))
  let t5396 = @simp.rewrite_tac(@list.List([@integration.thm("NEGLIGIBLE_INSERT")]))
  let t5394 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t5393 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t5392 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((n : Num)))"))
  let t5391 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5390 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5389 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t5388 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT"), @topology.thm("IN_BALL_0"), @realarith.thm("REAL_NOT_LT"), @real.thm("REAL_LT_INV_EQ")]))
  let t5387 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("norm((x : Cart[Real, N]))"), @real.thm("REAL_ARCH_INV")))
  let t5386 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t5385 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t5384 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t5383 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNIV")]))
  let t5382 = @simp.asm_rewrite_tac(@list.List([]))
  let t5381 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, N]) == vec(0)"))
  let t5380 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t5379 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t5395 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_INSERT"), @sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM"), @complexes.thm("CX_INJ")])), t5379), @tactics.disch_tac), t5380), t5381), t5382), t5383), t5384), t5385), t5386), t5387), t5388), t5389), t5390), t5391), t5392), t5393), t5394), @calc_rat.asm_real_arith_tac)])
  let t5378 = @tactics.exists_tac(@term_syntax.parse_term("INSERT(vec(0), UNIONS({{(x : Cart[Real, N]) | IN(x, DIFF(UNIV, ball((vec(0), inv(real_of_num((n : Num)) + real_of_num(1)))))) && Cx(vector_angle((c : Cart[Real, N]), x)) == Cx((k : Real))} | IN(n, UNIV)}))"))
  let t5377 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))
  let t5453 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5377), t5378), @tactics.conj_tac), t5395), t5396), t5397), t5398), t5399), t5400), @tactics.conj_tac), t5405), t5407), t5408), t5409), t5410), t5411), t5412), t5413), t5414), t5415), t5416), t5417), t5418), t5419), t5425), t5426), t5427), t5428), t5429), t5430), t5431), t5435), t5442), t5443), t5444), t5448), t5449), t5450), t5451), t5452), @calc_rat.asm_real_arith_tac)
  thm_store.set("NEGLIGIBLE_CIRCULAR_CONE_0_NONPARALLEL", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, N], ∀ k : Real, !(c == vec(0)) && !(k == real_of_num(0)) && !(k == pi) → negligible({(x : Cart[Real, N]) | vector_angle(c, x) == k})"), t5453))
}

///|
/// NEGLIGIBLE_CIRCULAR_CONE_0
fn step_294() -> Unit raise {
  let t5516 = @meson.meson_tac(@list.List([@geom.thm("VECTOR_ANGLE_EQ_PI_RIGHT"), @geom.thm("VECTOR_ANGLE_SYM")]))
  let t5515 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t5514 = @simp.asm_simp_tac(@list.List([thm_store.get("NEGLIGIBLE_CIRCULAR_CONE_0_NONPARALLEL"), @realarith.thm("REAL_SUB_0"), @calc_rat.real_arith(@term_syntax.parse_term("((p : Real) - (x : Real) == p) == (x == real_of_num(0))"))]))
  let t5517 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("{(x : Cart[Real, N]) | vector_angle((b : Cart[Real, N]), x) == pi - vector_angle((c : Cart[Real, N]), b)}")), t5514), t5515), t5516)
  let t5513 = @meson.meson_tac(@list.List([@geom.thm("VECTOR_ANGLE_EQ_0_RIGHT"), @geom.thm("VECTOR_ANGLE_SYM")]))
  let t5512 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t5511 = @simp.asm_simp_tac(@list.List([thm_store.get("NEGLIGIBLE_CIRCULAR_CONE_0_NONPARALLEL")]))
  let t5518 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("{(x : Cart[Real, N]) | vector_angle((b : Cart[Real, N]), x) == vector_angle((c : Cart[Real, N]), b)}")), t5511), t5512), t5513), t5517])
  let t5510 = @tactics.first_x_assum(@tactics.disj_cases_then(x5507 => @tactics.subst_all_tac(x5507)))
  let t5506 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))
  let t5505 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("NEGLIGIBLE_CIRCULAR_CONE_0_NONPARALLEL")]))])
  let t5504 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Real) == real_of_num(0) || k == pi"))
  let t5502 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t5501 = @simp.rewrite_tac(@list.List([@geom.thm("VECTOR_ANGLE_SYM")]))
  let t5498 = @simp.gen_rewrite_rule(fn(x5497 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x5497
  }, @list.List([@geom.thm("ORTHOGONAL_VECTOR_ANGLE")]))
  let t5500 = @tactics.first_x_assum(fn(x5499 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t5498(x5499))
  })
  let t5493 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (d : Num) → 1 <= d")), @iterate.thm("IN_NUMSEG"), @calc_num.thm("ARITH")]))
  let t5492 = @simp.rewrite_tac(@list.List([@geom.thm("VECTOR_ANGLE_REFL"), @vectors.thm("BASIS_EQ_0")]))
  let t5491 = @tactics.disch_then(x5488 => @tactics.subst1_tac(x5488))
  let t5485 = @drule.match_mp(@geom.thm("VECTOR_ANGLE_EQ_PI_LEFT"))
  let t5482 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1)")
  let t5487 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x5486 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5484 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x5483 : @kernel.Thm) => @bool.spec(t5482, x5483))(x5484))
    })(t5485(x5486))
  }))
  let t5476 = @drule.match_mp(@geom.thm("VECTOR_ANGLE_EQ_0_LEFT"))
  let t5473 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1)")
  let t5478 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x5477 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5475 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x5474 : @kernel.Thm) => @bool.spec(t5473, x5474))(x5475))
    })(t5476(x5477))
  }))
  let t5469 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("DE_MORGAN_THM"))]))
  let t5468 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (d : Num) → 1 <= d")), @iterate.thm("IN_NUMSEG"), @calc_num.thm("ARITH")]))
  let t5467 = @simp.rewrite_tac(@list.List([@vectors.thm("BASIS_EQ_0")]))
  let t5465 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(2)")
  let t5466 = @tactics.map_every(x5462 => @tactics.exists_tac(x5462), @list.List([@term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1)"), t5465]))
  let t5503 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("∀ a : _, ∀ b : _, (P : (_) -> Bool)(a) || P(b) → (∃ x : _, P(x))"))), t5466), t5467), t5468), t5469), @tactics.strip_tac), t5478), t5487), t5491), t5492), t5493), t5500), t5501), t5502), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5461 = @tactics.subgoal_then(@term_syntax.parse_term("∃ b : Cart[Real, N], !(b == vec(0)) && !(vector_angle((c : Cart[Real, N]), b) == real_of_num(0)) && !(vector_angle(c, b) == pi)"), @tactics.strip_assume_tac)
  let t5460 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("NEGLIGIBLE_CIRCULAR_CONE_0_NONPARALLEL")]))])
  let t5459 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Real) == real_of_num(0) || k == pi"))
  let t5458 = @list.List([@simp.asm_simp_tac(@list.List([@vectors.thm("ORTHOGONAL_BASIS_BASIS"), @calc_num.thm("ARITH"), @int.arith_rule(@term_syntax.parse_term("2 <= (d : Num) → 1 <= d"))])), @tactics.all_tac])
  let t5457 = @tactics.subgoal_then(@term_syntax.parse_term("(orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool)((basis : (Num) -> Cart[Real, N])(1), (basis : (Num) -> Cart[Real, N])(2))"), x5454 => @tactics.assume_tac(x5454))
  let t5519 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5457), t5458), t5459), t5460), t5461), t5503), t5504), t5505), t5506), t5510), t5518)
  thm_store.set("NEGLIGIBLE_CIRCULAR_CONE_0", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, N], ∀ k : Real, 2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(c == (vec : (Num) -> Cart[Real, N])(0)) → (negligible : ((Cart[Real, N]) -> Bool) -> Bool)({(x : Cart[Real, N]) | (vector_angle : (Cart[Real, N], Cart[Real, N]) -> Real)(c, x) == k})"), t5519))
}

///|
/// NEGLIGIBLE_CIRCULAR_CONE
fn step_295() -> Unit raise {
  let t5527 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) + (x : Cart[Real, N]) == x - a"))]))
  let t5526 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t5525 = @simp.asm_simp_tac(@list.List([thm_store.get("NEGLIGIBLE_CIRCULAR_CONE_0")]))
  let t5524 = @tactics.exists_tac(@term_syntax.parse_term("{(x : Cart[Real, N]) | vector_angle((c : Cart[Real, N]), x) == (k : Real)}"))
  let t5523 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))
  let t5522 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Cart[Real, N])"))
  let t5521 = @tactics.match_mp_tac(@measure.thm("NEGLIGIBLE_TRANSLATION_REV"))
  let t5520 = @simp.rewrite_tac(@list.List([@integration.thm("NEGLIGIBLE_INSERT")]))
  let t5528 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5520), t5521), t5522), t5523), t5524), t5525), t5526), t5527)
  thm_store.set("NEGLIGIBLE_CIRCULAR_CONE", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ c : Cart[Real, N], ∀ k : Real, 2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(c == (vec : (Num) -> Cart[Real, N])(0)) → (negligible : ((Cart[Real, N]) -> Bool) -> Bool)((INSERT : (Cart[Real, N], (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(a, {(x : Cart[Real, N]) | (vector_angle : (Cart[Real, N], Cart[Real, N]) -> Real)(c, x - a) == k}))"), t5528))
}

///|
/// NEGLIGIBLE_RCONE_EQ
fn step_296() -> Unit raise {
  let t5563 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT")]))
  let t5564 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), t5563))
  let t5562 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @vectors.thm("REAL_ABS_NORM"), @calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) * ((w : Real) * (h : Real)) <= x * w) == (real_of_num(0) < x * (w * (h - real_of_num(1))))"))]))
  let t5560 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t5561 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, 3])"), t5560]), @vectors.thm("NORM_CAUCHY_SCHWARZ_ABS")))
  let t5559 = @tactics.repeat_tac(@tactics.disch_tac)
  let t5558 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 3])"))
  let t5557 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET({(x : _) | (P : (_) -> Bool)(x)}, {(a : _)}) == (∀ x : _, !(x == a) → !P(x))"))]))
  let t5556 = @simp.rewrite_tac(@list.List([@integration.thm("NEGLIGIBLE_SING")]))
  let t5555 = @tactics.exists_tac(@term_syntax.parse_term("{(vec : (Num) -> Cart[Real, 3])(0)}"))
  let t5565 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET")), t5555), t5556), t5557), t5558), t5559), t5561), t5562), t5564), @calc_rat.asm_real_arith_tac)
  let t5554 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_CAUCHY_SCHWARZ_DIV")]))
  let t5553 = @tactics.match_mp_tac(@transcendentals.thm("ACS_INJ"))
  let t5552 = @simp.gen_rewrite_tac(fn(x5551 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5545 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5546 = @equal.rand_conv(x5545)
      fn(x5547 : @kernel.Term) -> @kernel.Thm raise {
        s5546(x5547)
      }
    })((fn(x5548 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5549 = @equal.once_depth_conv(x5548)
      fn(x5550 : @kernel.Term) -> @kernel.Thm raise {
        s5549(x5550)
      }
    })(x5551))
  }, @list.List([@vectors.thm("DOT_SYM")]))
  let t5544 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_EQ_0"), @calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && !((w : Real) == real_of_num(0)) → ((a : Real) == x * (w * (b : Real))) == (a / (w * x) == b)"))]))
  let t5543 = @simp.asm_simp_tac(@list.List([@geom.thm("vector_angle")]))
  let t5542 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t5541 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 3])"))
  let t5540 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, !(x == (a : _)) → IN(x, (s : (_) -> Bool)) == IN(x, (t : (_) -> Bool))) → SUBSET(UNION(DIFF(s, t), DIFF(t, s)), {a})")))
  let t5539 = @simp.rewrite_tac(@list.List([@integration.thm("NEGLIGIBLE_SING")]))
  let t5538 = @tactics.exists_tac(@term_syntax.parse_term("{(vec : (Num) -> Cart[Real, 3])(0)}"))
  let t5537 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))
  let t5536 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@measure.thm("HAS_MEASURE_NEGLIGIBLE_SYMDIFF")))
  let t5535 = @simp.rewrite_tac(@list.List([@equal.gsym(@measure.thm("HAS_MEASURE_0"))]))
  let t5534 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5533 = @term_syntax.parse_term("acs((h : Real))")
  let t5566 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(w : Cart[Real, 3])"), t5533]), thm_store.get("NEGLIGIBLE_CIRCULAR_CONE_0"))), t5534), t5535), t5536), t5537), t5538), t5539), t5540), t5541), @tactics.disch_tac), t5542), t5543), t5544), t5552), t5553), t5554), t5565])
  let t5532 = @class.asm_cases_tac(@term_syntax.parse_term("abs((h : Real)) <= real_of_num(1)"))
  let t5531 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_0"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t5530 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5529 = @determinants.geom_origin_tac(@term_syntax.parse_term("(z : Cart[Real, 3])"))
  let t5567 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("rcone_eq"), thm_store.get("rconesgn")])), t5529), t5530), t5531), t5532), t5566)
  thm_store.set("NEGLIGIBLE_RCONE_EQ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 3], ∀ z : Cart[Real, 3], ∀ h : Real, !(w == z) → negligible(rcone_eq(z, w, h))"), t5567))
}

///|
/// NEGLIGIBLE_ARG_EQ
fn step_297() -> Unit raise {
  let t5591 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_ADD"), @transcendentals.thm("COS_ADD"), @transcendentals.thm("SIN_PI2"), @transcendentals.thm("COS_PI2")]))
  let t5589 = @equal.gsym(@transcendentals.thm("CX_COS"))
  let t5590 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("CX_SIN")), t5589, @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t5587 = @equal.gsym(@complexes.thm("IM_DEF"))
  let t5588 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_2"), @equal.gsym(@complexes.thm("RE_DEF")), t5587]))
  let t5586 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CEXP_EULER")]))
  let t5585 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_CMUL")), @vectors.thm("DOT_RMUL"), @realarith.thm("REAL_ENTIRE")]))
  let t5584 = @tactics.disch_then(x5581 => @tactics.subst1_tac(x5581))
  let t5580 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x5574 => @tactics.assume_tac(x5574), x5577 => @tactics.mp_tac(x5577))))
  let t5573 = @simp.asm_rewrite_tac(@list.List([]))
  let t5572 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @transcendentals.thm("ARG")))
  let t5571 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t5570 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t5569 = @simp.simp_tac(@list.List([@measure.thm("NEGLIGIBLE_HYPERPLANE"), @complexes.thm("COMPLEX_VEC_0"), @transcendentals.thm("CEXP_NZ")]))
  let t5568 = @tactics.exists_tac(@term_syntax.parse_term("{(z : Cart[Real, 2]) | dot(cexp(ii * Cx(pi / real_of_num(2) + (t : Real))), z) == real_of_num(0)}"))
  let t5592 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))), t5568), t5569), t5570), t5571), @tactics.disch_tac), t5572), t5573), t5580), t5584), t5585), @tactics.disj2_tac), t5586), t5588), t5590), t5591), @calc_rat.real_arith_tac)
  thm_store.set("NEGLIGIBLE_ARG_EQ", @tactics.prove(@term_syntax.parse_term("∀ t : Real, negligible({(z : Cart[Real, 2]) | Arg(z) == t})"), t5592))
}

///|
/// MEASURABLE_CLOSED_SECTOR_LE
fn step_298() -> Unit raise {
  let t5599 = @simp.rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL")]))
  let t5597 = @equal.gsym(@topology.thm("cball"))
  let t5598 = @simp.rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("norm((z : Cart[Real, _])) == distance((vec(0), z))")), t5597]))
  let t5596 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CLOSED_ARG_LE")]))
  let t5595 = @tactics.match_mp_tac(@topology.thm("COMPACT_INTER_CLOSED"))
  let t5594 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(z : _) | (P : (_) -> Bool)(z) && (Q : (_) -> Bool)(z)} == INTER({(z : _) | P(z)}, {(z : _) | Q(z)})"))]))
  let t5593 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_COMPACT"))
  let t5600 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5593), t5594), t5595), t5596), t5598), t5599)
  thm_store.set("MEASURABLE_CLOSED_SECTOR_LE", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ t : Real, measurable({(z : Cart[Real, 2]) | norm(z) <= r && Arg(z) <= t})"), t5600))
}

///|
/// MEASURABLE_CLOSED_SECTOR_LT
fn step_299() -> Unit raise {
  let t5607 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM")]))
  let t5606 = @simp.rewrite_tac(@list.List([thm_store.get("NEGLIGIBLE_ARG_EQ"), @integration.thm("NEGLIGIBLE_UNION_EQ")]))
  let t5605 = @tactics.exists_tac(@term_syntax.parse_term("{(z : Cart[Real, 2]) | Arg(z) == (t : Real)}"))
  let t5604 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))
  let t5603 = @simp.rewrite_tac(@list.List([thm_store.get("MEASURABLE_CLOSED_SECTOR_LE")]))
  let t5602 = @tactics.exists_tac(@term_syntax.parse_term("{(z : Cart[Real, 2]) | norm(z) <= (r : Real) && Arg(z) <= (t : Real)}"))
  let t5601 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_NEGLIGIBLE_SYMDIFF"))
  let t5608 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5601), t5602), t5603), t5604), t5605), t5606), t5607), @calc_rat.real_arith_tac)
  thm_store.set("MEASURABLE_CLOSED_SECTOR_LT", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ t : Real, measurable({(z : Cart[Real, 2]) | norm(z) <= r && Arg(z) < t})"), t5608))
}

///|
/// MEASURABLE_CLOSED_SECTOR_LTE
fn step_300() -> Unit raise {
  let t5610 = @simp.simp_tac(@list.List([@measure.thm("MEASURABLE_DIFF"), @realarith.thm("REAL_NOT_LT"), thm_store.get("MEASURABLE_CLOSED_SECTOR_LE")]))
  let t5609 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(z : _) | (P : (_) -> Bool)(z) && (Q : (_) -> Bool)(z) && (R : (_) -> Bool)(z)} == DIFF({(z : _) | P(z) && R(z)}, {(z : _) | P(z) && !Q(z)})"))]))
  let t5611 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5609), t5610)
  thm_store.set("MEASURABLE_CLOSED_SECTOR_LTE", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ s : Real, ∀ t : Real, measurable({(z : Cart[Real, 2]) | norm(z) <= r && s < Arg(z) && Arg(z) <= t})"), t5611))
}

///|
/// MEASURE_CLOSED_SECTOR_LE
fn step_301() -> Unit raise {
  let t5748 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.disch_then(x5745 => @tactics.subst1_tac(x5745))])
  let t5744 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("ROTATE2D_EQ_0")]))
  let t5743 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t5749 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real)"), t5743]), @transcendentals.thm("ARG_ROTATE2D")))), t5744), @tactics.ants_tac), t5748), @calc_rat.asm_real_arith_tac)
  let t5742 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.disch_then(x5739 => @tactics.subst1_tac(x5739))])
  let t5738 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("ROTATE2D_EQ_0")]))
  let t5736 = @term_syntax.parse_term("rotate2d((x : Real), (z : Cart[Real, 2]))")
  let t5737 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("-(x : Real)"), t5736]), @transcendentals.thm("ARG_ROTATE2D")))
  let t5735 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("ROTATE2D_ADD")), @realax.thm("REAL_ADD_LINV"), @transcendentals.thm("ROTATE2D_ZERO")])), @tactics.all_tac])
  let t5750 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.subgoal_then(@term_syntax.parse_term("(z : Cart[Real, 2]) == rotate2d(-(x : Real), rotate2d(x, z))"), x5732 => @tactics.subst1_tac(x5732))), t5735), t5737), t5738), @tactics.ants_tac), t5742), @calc_rat.asm_real_arith_tac), t5749])
  let t5731 = @simp.rewrite_tac(@list.List([@transcendentals.thm("NORM_ROTATE2D")]))
  let t5730 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@transcendentals.thm("Arg_DEF"), @transcendentals.thm("ROTATE2D_0")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5729 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t5728 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t5727 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t5726 = @list.List([@meson.asm_meson_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_SURJECTIVE"), @transcendentals.thm("ORTHOGONAL_TRANSFORMATION_ROTATE2D")])), @tactics.all_tac])
  let t5725 = @tactics.match_mp_tac(@sets.thm("SURJECTIVE_IMAGE_EQ"))
  let t5724 = @tactics.conv_tac(@equal.sym_conv)
  let t5723 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([@measure.thm("MEASURE_ORTHOGONAL_IMAGE_EQ"), @transcendentals.thm("ORTHOGONAL_TRANSFORMATION_ROTATE2D")]))])
  let t5722 = @tactics.exists_tac(@term_syntax.parse_term("measure(IMAGE(rotate2d((x : Real)), {(z : Cart[Real, 2]) | norm(z) <= (r : Real) && real_of_num(0) < Arg(z) && Arg(z) < (y : Real)}))"))
  let t5721 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t5719 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t5718 = @tactics.mp_tac(@transcendentals.thm("ARG"))
  let t5717 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM")]))
  let t5716 = @simp.rewrite_tac(@list.List([thm_store.get("NEGLIGIBLE_ARG_EQ"), @integration.thm("NEGLIGIBLE_UNION_EQ")]))
  let t5715 = @tactics.exists_tac(@term_syntax.parse_term("UNION({(z : Cart[Real, 2]) | Arg(z) == real_of_num(0)}, {(z : Cart[Real, 2]) | Arg(z) == (y : Real)})"))
  let t5714 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))
  let t5713 = @simp.rewrite_tac(@list.List([thm_store.get("MEASURABLE_CLOSED_SECTOR_LE")]))
  let t5720 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("MEASURE_NEGLIGIBLE_SYMDIFF")), t5713), t5714), t5715), t5716), t5717), t5718), t5719), @calc_rat.real_arith_tac)])
  let t5712 = @tactics.exists_tac(@term_syntax.parse_term("measure({(z : Cart[Real, 2]) | norm(z) <= (r : Real) && real_of_num(0) < Arg(z) && Arg(z) < (y : Real)})"))
  let t5711 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t5709 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM")]))
  let t5708 = @simp.rewrite_tac(@list.List([thm_store.get("NEGLIGIBLE_ARG_EQ"), @integration.thm("NEGLIGIBLE_UNION_EQ")]))
  let t5707 = @tactics.exists_tac(@term_syntax.parse_term("{(z : Cart[Real, 2]) | Arg(z) == (x : Real) + (y : Real)}"))
  let t5706 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))
  let t5705 = @simp.rewrite_tac(@list.List([thm_store.get("MEASURABLE_CLOSED_SECTOR_LTE")]))
  let t5710 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("MEASURE_NEGLIGIBLE_SYMDIFF")), t5705), t5706), t5707), t5708), t5709), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5704 = @tactics.exists_tac(@term_syntax.parse_term("measure({(z : Cart[Real, 2]) | norm(z) <= (r : Real) && (x : Real) < Arg(z) && Arg(z) < x + (y : Real)})"))
  let t5703 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t5702 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t5701 = @simp.rewrite_tac(@list.List([@measure.thm("MEASURE_EMPTY"), @real.thm("REAL_SUB_RZERO"), @calc_int.thm("REAL_EQ_ADD_LCANCEL")]))
  let t5699 = @sets.set_rule(@term_syntax.parse_term("INTER({(z : _) | (P : (_) -> Bool)(z) && (Q : (_) -> Bool)(z)}, {(z : _) | P(z) && !Q(z) && (R : (_) -> Bool)(z)}) == {}"))
  let t5700 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE")), t5699]))
  let t5698 = @simp.simp_tac(@list.List([@measure.thm("MEASURE_UNION"), thm_store.get("MEASURABLE_CLOSED_SECTOR_LE"), thm_store.get("MEASURABLE_CLOSED_SECTOR_LTE")]))
  let t5697 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(z : _) | (Q : (_) -> Bool)(z) || (R : (_) -> Bool)(z)} == UNION({(z : _) | Q(z)}, {(z : _) | R(z)})"))]))
  let t5751 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → (norm((z : Cart[Real, 2])) <= (r : Real) && Arg(z) <= x + y) == (norm(z) <= r && Arg(z) <= x || norm(z) <= r && x < Arg(z) && Arg(z) <= x + y)"))])), t5697), t5698), t5700), t5701), t5702), t5703), t5704), @tactics.conj_tac), t5710), t5711), t5712), @tactics.conj_tac), t5720), t5721), t5722), @tactics.conj_tac), t5723), @tactics.ap_term_tac), t5724), t5725), @tactics.conj_tac), t5726), t5727), t5728), t5729), t5730), t5731), @tactics.ap_term_tac), @tactics.eq_tac), t5750)
  let t5693 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ATREAL"), @transcendentals.thm("SIN_0"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t5692 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX"), @realanalysis.thm("REAL_CONTINUOUS_AT_SIN")]))
  let t5694 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_LMUL")), t5692), t5693])
  let t5691 = @tactics.subgoal_then(@term_syntax.parse_term("real_continuous((t : Real) => pow((r : Real), 2) * sin(t), atreal(real_of_num(0)))"), x5688 => @tactics.mp_tac(x5688))
  let t5695 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_ATREAL_WITHINREAL")), t5691), t5694)
  let t5685 = @tactics.match_mp_tac(@transcendentals.thm("SIN_POS_PI_LE"))
  let t5684 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= sin((x : Real))"), fn(x5682 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5682
    @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realax.thm("REAL_LE_REFL"), @realax.thm("REAL_LE_MUL"), th]))
  })
  let t5681 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @realarith.thm("REAL_POW_2"), @realax.thm("REAL_MUL_ASSOC")]))
  let t5679 = @equal.gsym(@complexes.thm("RE_DEF"))
  let t5680 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("IM_DEF")), t5679, @complexes.thm("IM"), @complexes.thm("RE")]))
  let t5678 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_2"), @determinants.thm("PRODUCT_2"), @cart.thm("DIMINDEX_2"), @vectors.thm("VEC_COMPONENT")]))
  let t5686 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@measure.thm("MEASURE_INTERVAL"), @integration.thm("CONTENT_CLOSED_INTERVAL_CASES")])), t5678), t5680), t5681), t5684), t5685), @calc_rat.asm_real_arith_tac)
  let t5672 = @tactics.then_tac(@tactics.match_mp_tac(@transcendentals.thm("SIN_MONO_LE")), @calc_rat.asm_real_arith_tac)
  let t5673 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.thm("SIN_POS_PI_LE")), @calc_rat.asm_real_arith_tac), t5672])
  let t5671 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t5674 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_MUL2")), t5671), @tactics.conj_tac), t5673)
  let t5670 = @tactics.match_mp_tac(@transcendentals.thm("SIN_POS_PI_LE"))
  let t5669 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t5675 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t5669), t5670), @calc_rat.asm_real_arith_tac)
  let t5668 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE"), @real.thm("REAL_ABS_POS"), @transcendentals.thm("COS_BOUND")]))
  let t5667 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t5666 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @vectors.thm("REAL_ABS_NORM")]))
  let t5676 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((a : Real) * (b : Real)) <= (c : Real) * real_of_num(1) → a * b <= c"))), t5666), t5667), t5668)
  let t5665 = @tactics.match_mp_tac(@transcendentals.thm("COS_POS_PI_LE"))
  let t5664 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t5677 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t5664), t5665), @calc_rat.asm_real_arith_tac), t5676, t5675, t5674])
  let t5663 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5662 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("ARG")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5661 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= Arg((z : Cart[Real, 2])) && Arg(z) < pi / real_of_num(2) && Arg(z) <= pi / real_of_num(2)"), @tactics.strip_assume_tac)
  let t5660 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID")]))
  let t5658 = @equal.gsym(@transcendentals.thm("CX_SIN"))
  let t5659 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @equal.gsym(@transcendentals.thm("CX_COS")), t5658, @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("IM_ADD")]))
  let t5657 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @transcendentals.thm("CEXP_EULER")]))
  let t5656 = @tactics.subst1_tac(@lib.last(@bool.conjuncts_rule(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @transcendentals.thm("ARG")))))
  let t5654 = @equal.gsym(@complexes.thm("RE_DEF"))
  let t5655 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("IM_DEF")), t5654, @complexes.thm("IM"), @complexes.thm("RE")]))
  let t5653 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("VEC_COMPONENT")]))
  let t5652 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t5651 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @vectors.thm("IN_INTERVAL")]))
  let t5650 = @simp.rewrite_tac(@list.List([thm_store.get("MEASURABLE_CLOSED_SECTOR_LE"), @measure.thm("MEASURABLE_INTERVAL")]))
  let t5687 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("MEASURE_SUBSET")), t5650), t5651), t5652), @tactics.strip_tac), t5653), t5655), t5656), t5657), t5659), t5660), t5661), t5662), t5663), t5677), t5686])
  let t5649 = @tactics.exists_tac(@term_syntax.parse_term("measure(interval([(vec(0), complex(((r : Real), r * sin((x : Real)))))]))"))
  let t5648 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5647 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @measure.thm("MEASURE_POS_LE"), thm_store.get("MEASURABLE_CLOSED_SECTOR_LE")]))
  let t5646 = @tactics.disch_then(@tactics.conjuncts_then2(x5640 => @tactics.assume_tac(x5640), x5643 => @tactics.mp_tac(x5643)))
  let t5639 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t5638 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t5637 = @simp.simp_tac(@list.List([@transcendentals.thm("PI_POS"), @real.thm("REAL_LT_DIV"), @sets.thm("IN_ELIM_THM"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t5636 = @tactics.exists_tac(@term_syntax.parse_term("pi / real_of_num(2)"))
  let t5696 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("EVENTUALLY_WITHINREAL")])), t5636), t5637), t5638), t5639), t5646), t5647), @tactics.strip_tac), t5648), t5649), @tactics.conj_tac), t5687), t5695])
  let t5635 = @simp.rewrite_tac(@list.List([]))
  let t5634 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => pow((r : Real), 2) * sin(t)"))
  let t5752 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_COMPARISON")), t5634), t5635), @tactics.conj_tac), t5696), t5751])
  let t5633 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5632 = @simp.rewrite_tac(@list.List([]))
  let t5630 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t5629 = @tactics.disch_then(@tactics.match_mp_tac)
  let t5627 = @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (p : Real) → (t : Real) / (real_of_num(2) * p) * (real_of_num(2) * p) == t"))
  let t5628 = @simp.simp_tac(@list.List([@transcendentals.thm("PI_POS"), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (p : Real) → (t : Real) / (real_of_num(2) * p) * (p * (r : Real)) == t * (r / real_of_num(2))")), t5627]))
  let t5626 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t5624 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5623 = @simp.asm_rewrite_tac(@list.List([@topology.thm("cball"), @vectors.norm_arith(@term_syntax.parse_term("distance((vec(0), (z : Cart[Real, _]))) == norm(z)"))]))
  let t5621 = @term_syntax.parse_term("(r : Real)")
  let t5622 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 2])(0)"), t5621]), thm_store.get("AREA_CBALL")))
  let t5617 = @term_syntax.parse_term("real_of_num(2) * pi")
  let t5618 = @list.List([@term_syntax.parse_term("(t : Real) / (real_of_num(2) * pi)"), t5617])
  let t5631 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x5620 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5619 : @kernel.Thm) => @bool.specl(t5618, x5619))(x5620))
  }), t5622), t5623), t5624), t5626), t5628), t5629), t5630), @calc_rat.asm_real_arith_tac)])
  let t5612 = @term_syntax.parse_term("real_of_num(2) * pi")
  let t5613 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => measure({(z : Cart[Real, 2]) | norm(z) <= (r : Real) && Arg(z) <= t})"), t5612]), @realanalysis.thm("REAL_CONTINUOUS_ADDITIVE_IMP_LINEAR_INTERVAL")))
  let t5753 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5613), @tactics.ants_tac), t5631), t5632), t5633), t5752)
  thm_store.set("MEASURE_CLOSED_SECTOR_LE", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ r : Real, real_of_num(0) <= r && real_of_num(0) <= t && t <= real_of_num(2) * pi → measure({(x : Cart[Real, 2]) | norm(x) <= r && Arg(x) <= t}) == t * (pow(r, 2) / real_of_num(2))"), t5753))
}

///|
/// HAS_MEASURE_OPEN_SECTOR_LT
fn step_302() -> Unit raise {
  let t5764 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t5763 = @tactics.mp_tac(@transcendentals.thm("ARG"))
  let t5762 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_0"), @sets.thm("SUBSET"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM")]))
  let t5761 = @simp.rewrite_tac(@list.List([thm_store.get("NEGLIGIBLE_ARG_EQ"), @simp.rewrite_rule(@list.List([@topology.thm("sphere")]))(@measure.thm("NEGLIGIBLE_SPHERE")), @integration.thm("NEGLIGIBLE_UNION_EQ")]))
  let t5760 = @tactics.exists_tac(@term_syntax.parse_term("UNION({(x : Cart[Real, 2]) | distance((vec(0), x)) == (r : Real)}, UNION({(z : Cart[Real, 2]) | Arg(z) == real_of_num(0)}, {(z : Cart[Real, 2]) | Arg(z) == (t : Real)}))"))
  let t5759 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))
  let t5758 = @simp.asm_simp_tac(@list.List([thm_store.get("MEASURE_CLOSED_SECTOR_LE"), thm_store.get("MEASURABLE_CLOSED_SECTOR_LE")]))
  let t5757 = @simp.rewrite_tac(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE")]))
  let t5756 = @tactics.exists_tac(@term_syntax.parse_term("{(x : Cart[Real, 2]) | norm(x) <= (r : Real) && Arg(x) <= (t : Real)}"))
  let t5755 = @tactics.match_mp_tac(@measure.thm("HAS_MEASURE_NEGLIGIBLE_SYMDIFF"))
  let t5754 = @simp.asm_simp_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("!(real_of_num(0) <= (r : Real)) → !(norm((x : Cart[Real, _])) < r)")), @sets.thm("EMPTY_GSPEC"), @measure.thm("HAS_MEASURE_EMPTY")]))
  let t5765 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t5754), t5755), t5756), t5757), t5758), t5759), t5760), t5761), t5762), t5763), t5764), @calc_rat.real_arith_tac)
  thm_store.set("HAS_MEASURE_OPEN_SECTOR_LT", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ r : Real, real_of_num(0) <= t && t <= real_of_num(2) * pi → has_measure({(x : Cart[Real, 2]) | norm(x) < r && real_of_num(0) < Arg(x) && Arg(x) < t}, if real_of_num(0) <= r { t * (pow(r, 2) / real_of_num(2)) } else { real_of_num(0) })"), t5765))
}

///|
/// MEASURE_OPEN_SECTOR_LT
fn step_303() -> Unit raise {
  let t5766 = @simp.simp_tac(@list.List([@simp.rewrite_rule(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE")]))(thm_store.get("HAS_MEASURE_OPEN_SECTOR_LT"))]))
  thm_store.set("MEASURE_OPEN_SECTOR_LT", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ r : Real, real_of_num(0) <= t && t <= real_of_num(2) * pi → measure({(x : Cart[Real, 2]) | norm(x) < r && real_of_num(0) < Arg(x) && Arg(x) < t}) == (if real_of_num(0) <= r { t * (pow(r, 2) / real_of_num(2)) } else { real_of_num(0) })"), t5766))
}

///|
/// HAS_MEASURE_OPEN_SECTOR_LT_GEN
fn step_304() -> Unit raise {
  let t5781 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5780 = @tactics.match_mp_tac(thm_store.get("HAS_MEASURE_OPEN_SECTOR_LT"))
  let t5779 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5778 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("CX_INJ")]))
  let t5777 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t5776 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_VEC_0")]))
  let t5775 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t5774 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t5773 = @simp.gen_rewrite_tac(fn(x5770 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5771 = @equal.land_conv(x5770)
    fn(x5772 : @kernel.Term) -> @kernel.Thm raise {
      s5771(x5772)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t5769 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t5767 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t5782 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5768 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t5767, x5768), t5769), t5773), t5774), t5775), t5776), t5777), t5778), t5779), t5780), t5781)
  thm_store.set("HAS_MEASURE_OPEN_SECTOR_LT_GEN", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == vec(0)) → has_measure({(x : Cart[Real, 2]) | norm(x) < (r : Real) && real_of_num(0) < Arg(x / w) && Arg(x / w) < Arg(z / w)}, if real_of_num(0) <= r { Arg(z / w) * (pow(r, 2) / real_of_num(2)) } else { real_of_num(0) })"), t5782))
}

///|
/// MEASURABLE_BALL_WEDGE
fn step_305() -> Unit raise {
  let t5786 = @simp.asm_simp_tac(@list.List([thm_store.get("OPEN_WEDGE")]))
  let t5785 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t5787 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("OPEN_INTER")), t5785), t5786)
  let t5784 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_BALL")]))
  let t5788 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("BOUNDED_INTER")), t5784), t5787])
  let t5783 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_OPEN"))
  let t5789 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5783), @tactics.conj_tac), t5788)
  thm_store.set("MEASURABLE_BALL_WEDGE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], measurable(INTER(ball((z, (r : Real))), wedge(z, w, w1, w2)))"), t5789))
}

///|
/// VOLUME_BALL_WEDGE
fn step_306() -> Unit raise {
  let t5889 = @tactics.conv_tac(@calc_rat.real_ring)
  let t5890 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t5889)
  let t5888 = @tactics.conv_tac(@calc_rat.real_ring)
  let t5887 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t5886 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5891 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t5886), @realanalysis.real_diff_tac), t5887), t5888), t5890])
  let t5885 = @simp.rewrite_tac(@list.List([]))
  let t5881 = @term_syntax.parse_term("(r : Real)")
  let t5882 = @term_syntax.parse_term("-(r : Real)")
  let t5883 = @term_syntax.parse_term("(t : Real) => Arg((v2 : Cart[Real, 2])) * ((pow((r : Real), 2) - pow(t, 2)) / real_of_num(2))")
  let t5884 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => Arg((v2 : Cart[Real, 2])) * ((pow((r : Real), 2) * t - real_of_num(1) / real_of_num(3) * pow(t, 3)) / real_of_num(2))"), t5883, t5882, t5881]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t5878 = @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (r : Real) → abs(x) <= abs(r)"))
  let t5879 = @simp.simp_tac(@list.List([thm_store.get("AREA_CBALL"), @real.thm("SQRT_POS_LE"), @realarith.thm("REAL_SUB_LE"), @equal.gsym(@real.thm("REAL_LE_SQUARE_ABS")), @real.thm("SQRT_POW_2"), t5878]))
  let t5877 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL"), @real.thm("REAL_BOUNDS_LE")]))
  let t5880 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t5877), t5879), @tactics.all_tac])
  let t5876 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => Arg((v2 : Cart[Real, 2])) * ((pow((r : Real), 2) - pow(t, 2)) / real_of_num(2))"))
  let t5875 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ"))
  let t5874 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_OPEN_INTERVAL")]))
  let t5873 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t5872 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5871 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, (abs(t) < (r : Real)) == IN(t, real_interval((-r, r)))"), fn(x5869 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x5869
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t5868 = @simp.asm_simp_tac(@list.List([thm_store.get("MEASURE_OPEN_SECTOR_LT"), @realax.thm("REAL_LE_REFL"), @transcendentals.thm("ARG"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5867 = @list.List([@meson.meson_tac(@list.List([@transcendentals.thm("ARG_0"), @realarith.thm("REAL_LT_REFL")])), @tactics.all_tac])
  let t5866 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, ∀ z : Cart[Real, 2], (!(z == Cx(real_of_num(0))) && real_of_num(0) < Arg(z) && Arg(z) < t) == (real_of_num(0) < Arg(z) && Arg(z) < t)"), fn(x5864 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5864
    @simp.rewrite_tac(@list.List([th]))
  })
  let t5863 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5862 = @simp.simp_tac(@list.List([@transcendentals.thm("ARG_DIV_CX"), @complexes.thm("COMPLEX_MUL_RID"), @complexes.thm("CX_INJ")]))
  let t5861 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_BASIS"), @complexes.thm("COMPLEX_VEC_0")]))
  let t5860 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t5859 = @class.asm_cases_tac(@term_syntax.parse_term("(v1 : Real) == real_of_num(0)"))
  let t5858 = @simp.gen_rewrite_tac(fn(x5855 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5856 = @equal.land_conv(x5855)
    fn(x5857 : @kernel.Term) -> @kernel.Thm raise {
      s5856(x5857)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t5854 = @tactics.x_gen_tac(@term_syntax.parse_term("(v1 : Real)"))
  let t5852 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t5851 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t5849 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM"), @theorems.thm("IMP_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t5847 = @term_syntax.parse_term("(r : Real)")
  let t5848 = @tactics.spec_tac(@term_syntax.parse_term("(r : Real)"), t5847)
  let t5846 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (r : Real)"))
  let t5844 = @term_syntax.parse_term("(v1 : Cart[Real, 2])")
  let t5845 = @tactics.map_every(fn(x5842 : @kernel.Term) -> @tactics.Tactic {
    let t = x5842
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(v2 : Cart[Real, 2])"), t5844]))
  let t5840 = @term_syntax.parse_term("!((v2 : Cart[Real, 2]) == vec(0))")
  let t5841 = @tactics.map_every(x5837 => @tactics.undisch_tac(x5837), @list.List([@term_syntax.parse_term("!((v1 : Cart[Real, 2]) == vec(0))"), t5840]))
  let t5836 = @simp.rewrite_tac(@list.List([@measure.thm("MEASURE_EMPTY")]))
  let t5835 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t5834 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @topology.thm("IN_BALL_0"), @sets.thm("IN_ELIM_THM")]))
  let t5833 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_EMPTY")]))
  let t5832 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RATOR")]))
  let t5831 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t5830 = @simp.rewrite_tac(@list.List([thm_store.get("SLICE_DROPOUT_3"), @vectors.thm("VEC_COMPONENT"), @real.thm("REAL_SUB_RZERO")]))
  let t5828 = @term_syntax.parse_term("(v2 : Cart[Real, 2]) == dropout(3, (w2 : Cart[Real, 3]))")
  let t5829 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(v1 : Cart[Real, 2]) == dropout(3, (w1 : Cart[Real, 3]))"), t5828]))
  let t5827 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @vectors.thm("DROPOUT_0")]))
  let t5826 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("COLLINEAR_BASIS_3")])))
  let t5825 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t5824 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_ARG")]))
  let t5823 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) && (b : Bool) && (c : Bool)) == !(!a → !(b && c))"))]))
  let t5820 = @simp.simp_tac(@list.List([@realanalysis.thm("SLICE_INTER"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @realanalysis.thm("SLICE_BALL")]))
  let t5819 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), thm_store.get("OPEN_WEDGE")]))
  let t5818 = @tactics.match_mp_tac(@topology.thm("OPEN_INTER"))
  let t5821 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("wedge"))])), t5818), t5819)
  let t5822 = @list.List([@meson.meson_tac(@list.List([@topology.thm("BOUNDED_SUBSET"), @sets.thm("INTER_SUBSET"), @topology.thm("BOUNDED_BALL")])), t5821, t5820])
  let t5817 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5816 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t5815 = @tactics.exists_tac(@term_syntax.parse_term("3"))
  let t5812 = @term_syntax.parse_type("N")
  let t5813 = (@term_syntax.parse_type("3"), t5812)
  let t5811 = @term_syntax.parse_type("M")
  let t5814 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("2"), t5811), t5813]), @realanalysis.thm("FUBINI_SIMPLE_OPEN")))
  let t5810 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5809 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t5808 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t5807 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t5806 = @simp.gen_rewrite_tac(fn(x5803 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5804 = @equal.land_conv(x5803)
    fn(x5805 : @kernel.Term) -> @kernel.Thm raise {
      s5804(x5805)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t5802 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t5800 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t5799 = @determinants.geom_origin_tac(@term_syntax.parse_term("(z : Cart[Real, 3])"))
  let t5798 = @simp.rewrite_tac(@list.List([thm_store.get("wedge")]))
  let t5795 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @class.thm("DE_MORGAN_THM")]))
  let t5796 = @tactics.then_tac(@tactics.first_x_assum(x5792 => @tactics.mp_tac(x5792)), t5795)
  let t5791 = @simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_DEGENERATE"), thm_store.get("AZIM_DEGENERATE"), @sets.thm("INTER_EMPTY"), @calc_int.thm("REAL_MUL_LZERO"), @measure.thm("MEASURE_EMPTY")]))
  let t5797 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.strip_assume_tac), t5791), t5796])
  let t5790 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 3]) == (w : Cart[Real, 3]) || collinear({z, w, (w1 : Cart[Real, 3])}) || collinear({z, w, (w2 : Cart[Real, 3])})"))
  let t5892 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5790), t5797), t5798), t5799), (x5801 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t5800, x5801)), t5802), t5806), t5807), t5808), t5809), t5810), t5814), t5815), t5816), t5817), t5822), t5823), t5824), t5825), t5826), t5827), t5829), t5830), t5831), t5832), t5833), t5834), t5835), t5836), t5841), t5845), t5846), t5848), t5849), t5851), (x5853 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(1L, t5852, x5853)), t5854), t5858), t5859), t5860), t5861), t5862), t5863), t5866), t5867), t5868), t5871), t5872), t5873), t5874), t5875), t5876), @tactics.conj_tac), t5880), t5884), t5885), @tactics.ants_tac), t5891)
  thm_store.set("VOLUME_BALL_WEDGE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ r : Real, ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], real_of_num(0) <= r → measure(INTER(ball((z, r)), wedge(z, w, w1, w2))) == azim(z, w, w1, w2) * (real_of_num(2) * (pow(r, 3) / real_of_num(3)))"), t5892))
}

///|
/// HAS_MEASURE_LUNE
fn step_307() -> Unit raise {
  let t6032 = @simp.asm_simp_tac(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE"), thm_store.get("MEASURABLE_BALL_WEDGE"), thm_store.get("VOLUME_BALL_WEDGE")]))
  let t6030 = @equal.gsym(thm_store.get("WEDGE_LUNE_GT"))
  let t6031 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("AZIM_DIHV_SAME")), t6030]))
  let t6029 = @tactics.subst1_tac(@sets.set_rule(@term_syntax.parse_term("{(w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])} == {w2, w1}")))
  let t6027 = @tactics.disch_then(fn(x6026 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@bool.conjunct1(x6026))
  })
  let t6022 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t6018 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t6019 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t6020 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t6021 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t6020, t6019, t6018]), thm_store.get("azim")))
  let t6017 = @tactics.disch_then(x6014 => @tactics.subst1_tac(x6014))
  let t6013 = @simp.asm_rewrite_tac(@list.List([]))
  let t6006 = @drule.part_match(fn(x6005 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x6005))
  }, thm_store.get("AZIM_COMPL"))
  let t6028 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(fn(x6012 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x6011 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x6009 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x6008 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x6007 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t6006(x6007))
          })(@equal.lhand(x6008))
        })(@kernel.rand(x6009))
      })((fn(x6010 : @tactics.Goal) -> @kernel.Term {
        x6010.1
      })(x6011))
    })(x6012)(x6012)
  }, t6013), t6017), t6021), t6022), t6027), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t6001 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < azim(vec(0), basis(3), (w2 : Cart[Real, 3]), (w1 : Cart[Real, 3])) && azim(vec(0), basis(3), w2, w1) < pi"), x5998 => @tactics.assume_tac(x5998))
  let t5996 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))]))
  let t5995 = @tactics.match_mp_tac(thm_store.get("AZIM_DIHV_COMPL"))
  let t5994 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (y : Real) - (z : Real)) == (z == y - x)"))]))
  let t5993 = @tactics.disch_then(x5990 => @tactics.subst1_tac(x5990))
  let t5989 = @simp.asm_rewrite_tac(@list.List([]))
  let t5983 = @drule.part_match(fn(x5982 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x5982))
  }, thm_store.get("AZIM_COMPL"))
  let t5997 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(fn(x5988 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5987 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5985 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5984 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t5983(x5984))
        })(@kernel.rand(x5985))
      })((fn(x5986 : @tactics.Goal) -> @kernel.Term {
        x5986.1
      })(x5987))
    })(x5988)(x5988)
  }, t5989), t5993), t5994), t5995), t5996), @tactics.all_tac])
  let t5978 = @tactics.subgoal_then(@term_syntax.parse_term("dihV(vec(0), basis(3), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) == azim(vec(0), basis(3), w2, w1)"), x5975 => @tactics.subst1_tac(x5975))
  let t5973 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL")]))
  let t5970 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t5971 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t5972 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t5974 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t5972, t5971, t5970]), thm_store.get("AZIM_DIVH"))), t5973), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5969 = @class.asm_cases_tac(@term_syntax.parse_term("azim(vec(0), basis(3), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) == pi"))
  let t5967 = @simp.asm_simp_tac(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE"), thm_store.get("MEASURABLE_BALL_WEDGE"), thm_store.get("VOLUME_BALL_WEDGE")]))
  let t5966 = @equal.gsym(thm_store.get("WEDGE_LUNE_GT"))
  let t5968 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("AZIM_DIHV_SAME")), t5966])), t5967), @tactics.all_tac])
  let t5965 = @class.asm_cases_tac(@term_syntax.parse_term("azim(vec(0), basis(3), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) < pi"))
  let t5964 = @list.List([@simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_LE"), thm_store.get("azim")])), @tactics.all_tac])
  let t5963 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < azim(vec(0), basis(3), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3]))"), x5960 => @tactics.assume_tac(x5960))
  let t5958 = @simp.asm_rewrite_tac(@list.List([]))
  let t5957 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5956 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t5955 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t5954 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION({(a : _), (b : _)}, {(c : _), (d : _)}) == {a, b, c, d}"))]))
  let t5953 = @simp.simp_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("AFFSIGN"), thm_store.get("sgn_gt"), @convex.thm("AFFINE_HULL_FINITE"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t5952 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((t : (_) -> Bool), (u : (_) -> Bool)) → SUBSET(INTER((s : (_) -> Bool), t), u)")))
  let t5951 = @list.List([@meson.asm_meson_tac(@list.List([@convex.thm("COPLANAR_AFFINE_HULL_COPLANAR"), thm_store.get("AZIM_EQ_0_PI_IMP_COPLANAR")])), @tactics.all_tac])
  let t5950 = @tactics.exists_tac(@term_syntax.parse_term("hull(affine, {vec(0), basis(3), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])})"))
  let t5949 = @tactics.match_mp_tac(@convex.thm("COPLANAR_SUBSET"))
  let t5948 = @tactics.match_mp_tac(thm_store.get("COPLANAR_IMP_NEGLIGIBLE"))
  let t5947 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @measure.thm("HAS_MEASURE_0")]))
  let t5946 = @tactics.disch_then(fn(x5945 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x5945))
  })
  let t5941 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("PI_POS")]))
  let t5934 = @drule.part_match(fn(x5933 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x5933))
  }, thm_store.get("AZIM_DIVH"))
  let t5959 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("azim(vec(0), basis(3), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) == real_of_num(0)"))), fn(x5940 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5939 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5937 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5936 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x5935 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t5934(x5935))
          })(@equal.lhs(x5936))
        })(@equal.lhand(x5937))
      })((fn(x5938 : @tactics.Goal) -> @kernel.Term {
        x5938.1
      })(x5939))
    })(x5940)(x5940)
  }), t5941), t5946), t5947), t5948), t5949), t5950), @tactics.conj_tac), t5951), t5952), t5953), t5954), t5955), @tactics.gen_tac), t5956), t5957), t5958), @tactics.all_tac])
  let t5929 = @class.asm_cases_tac(@term_syntax.parse_term("azim(vec(0), basis(3), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])) == real_of_num(0)"))
  let t5928 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ")]))
  let t5927 = @tactics.disch_then(x5924 => @tactics.subst1_tac(x5924))
  let t5923 = @simp.asm_rewrite_tac(@list.List([]))
  let t5922 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t5921 = @class.asm_cases_tac(@term_syntax.parse_term("(w2 : Cart[Real, 3]) == basis(3)"))
  let t5920 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t5919 = @class.asm_cases_tac(@term_syntax.parse_term("(w1 : Cart[Real, 3]) == basis(3)"))
  let t5918 = @simp.asm_simp_tac(@list.List([thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t5917 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t5916 = @class.asm_cases_tac(@term_syntax.parse_term("(w2 : Cart[Real, 3]) == op_pct((w : Real), basis(3))"))
  let t5915 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t5914 = @class.asm_cases_tac(@term_syntax.parse_term("(w1 : Cart[Real, 3]) == op_pct((w : Real), basis(3))"))
  let t5913 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t5912 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t5911 = @class.asm_cases_tac(@term_syntax.parse_term("(w2 : Cart[Real, 3]) == vec(0)"))
  let t5910 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t5909 = @class.asm_cases_tac(@term_syntax.parse_term("(w1 : Cart[Real, 3]) == vec(0)"))
  let t5905 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t5906 = @term_syntax.parse_term("(w : Real)")
  let t5907 = @term_syntax.parse_term("{(w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])}")
  let t5908 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("({} : (Cart[Real, 3]) -> Bool)"), t5907, t5906, t5905]), thm_store.get("AFF_GT_SPECIAL_SCALE")))
  let t5904 = @simp.asm_simp_tac(@list.List([thm_store.get("DIHV_SPECIAL_SCALE")]))
  let t5903 = @tactics.repeat_tac(@tactics.gen_tac)
  let t5902 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.all_tac])
  let t5901 = @simp.asm_rewrite_tac(@list.List([]))
  let t5900 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Real) == real_of_num(0)"))
  let t5899 = @simp.gen_rewrite_tac(fn(x5896 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5897 = @equal.land_conv(x5896)
    fn(x5898 : @kernel.Term) -> @kernel.Thm raise {
      s5897(x5898)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t5895 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)"))
  let t5893 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t6033 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(z : Cart[Real, 3])")), (x5894 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t5893, x5894)), t5895), t5899), t5900), t5901), t5902), @tactics.disch_tac), t5903), t5904), t5908), t5909), t5910), t5911), t5912), t5913), t5914), t5915), t5916), t5917), t5918), t5919), t5920), t5921), t5922), t5923), t5927), t5928), @tactics.strip_tac), t5929), t5959), t5963), t5964), t5965), t5968), t5969), t5974), t5978), t5997), t6001), t6028), t6029), t6031), t6032)
  thm_store.set("HAS_MEASURE_LUNE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ r : Real, ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], real_of_num(0) <= r && !(w == z) && !collinear({z, w, w1}) && !collinear({z, w, w2}) && !(dihV(z, w, w1, w2) == pi) → has_measure(INTER(ball((z, r)), aff_gt({z, w}, {w1, w2})), dihV(z, w, w1, w2) * (real_of_num(2) * (pow(r, 3) / real_of_num(3))))"), t6033))
}

///|
/// HAS_MEASURE_LUNE_SIMPLE
fn step_308() -> Unit raise {
  let t6047 = @meson.asm_meson_tac(@list.List([thm_store.get("AZIM_EQ_0_PI_IMP_COPLANAR")]))
  let t6046 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * pi - pi == pi")), @class.thm("COND_ID")]))
  let t6042 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t6043 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t6044 = @term_syntax.parse_term("(w : Cart[Real, 3])")
  let t6045 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, 3])"), t6044, t6043, t6042]), thm_store.get("AZIM_DIVH")))
  let t6041 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6040 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("NOT_COPLANAR_NOT_COLLINEAR"), @sets.thm("INSERT_AC")])), @tactics.all_tac])))
  let t6039 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) && (a && b → (c : Bool)) → a && b && c")))
  let t6038 = @simp.asm_rewrite_tac(@list.List([]))
  let t6037 = @tactics.match_mp_tac(thm_store.get("HAS_MEASURE_LUNE"))
  let t6036 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6035 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @convex.thm("COPLANAR_3")])), @tactics.all_tac])
  let t6034 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, 3]) == (z : Cart[Real, 3])"))
  let t6048 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6034), t6035), t6036), t6037), t6038), t6039), t6040), t6041), t6045), t6046), t6047)
  thm_store.set("HAS_MEASURE_LUNE_SIMPLE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 3], ∀ w : Cart[Real, 3], ∀ r : Real, ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], real_of_num(0) <= r && !coplanar({z, w, w1, w2}) → has_measure(INTER(ball((z, r)), aff_gt({z, w}, {w1, w2})), dihV(z, w, w1, w2) * (real_of_num(2) * (pow(r, 3) / real_of_num(3))))"), t6048))
}

///|
/// MEASURABLE_BALL_AFF_GT
fn step_309() -> Unit raise {
  let t6049 = @meson.meson_tac(@list.List([@measure.thm("MEASURABLE_CONVEX"), @convex.thm("CONVEX_INTER"), thm_store.get("CONVEX_AFF_GT"), @convex.thm("CONVEX_BALL"), @topology.thm("BOUNDED_INTER"), @topology.thm("BOUNDED_BALL")]))
  thm_store.set("MEASURABLE_BALL_AFF_GT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, _], ∀ r : Real, ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, measurable(INTER(ball((z, r)), aff_gt(s, t)))"), t6049))
}

///|
/// AFF_GT_SHUFFLE
fn step_310() -> Unit raise {
  let t6126 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t6125 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t6124 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6123 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t6127 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x6120 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6121 = @equal.rand_conv(x6120)
    fn(x6122 : @kernel.Term) -> @kernel.Thm raise {
      s6121(x6122)
    }
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")])), t6123), t6124), t6125), t6126), @vectors.vector_arith_tac)
  let t6119 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO")]))
  let t6118 = @simp.rewrite_tac(@list.List([]))
  let t6117 = @tactics.repeat_tac(@tactics.gen_tac)
  let t6116 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t6115 = @tactics.first_x_assum(fn(x6110 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x6110
    @simp.gen_rewrite_tac(fn(x6112 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6113 = @equal.rand_conv(x6112)
      fn(x6114 : @kernel.Term) -> @kernel.Thm raise {
        s6113(x6114)
      }
    }, @list.List([@equal.sym(th_2)]))
  })
  let t6109 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(y : Cart[Real, N]) - op_pct(-(a : Real), (v : Cart[Real, N])) == y - op_pct(a, -v)"))]))
  let t6108 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t6107 = @simp.asm_simp_tac(@list.List([@iterate.thm("SUM_CASES_1"), @sets.thm("FINITE_UNION"), @sets.thm("IN_UNION")]))
  let t6106 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => if x == vec(0) { real_of_num(2) * (a : Real) + (f : (Cart[Real, N]) -> Real)(vec(0)) } else { f(x) }"))
  let t6105 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real)"))
  let t6104 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"))(@tactics.strip_assume_tac))
  let t6103 = @tactics.conjuncts_then2(x6097 => @tactics.assume_tac(x6097), x6100 => @tactics.mp_tac(x6100))
  let t6128 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : Real)"))(t6103)), t6104), t6105), t6106), t6107), @tactics.conj_tac), t6108), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t6109), t6115), t6116), t6117), t6118), @tactics.disch_tac), @class.cond_cases_tac), t6119), t6127])
  let t6096 = @tactics.disch_then(@tactics.disj_cases_then(x6093 => @tactics.mp_tac(x6093)))
  let t6092 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t6129 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.disch_then(@tactics.disj_cases_then(x6089 => @tactics.mp_tac(x6089))), t6092), t6096), t6128)
  let t6085 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO")]))
  let t6084 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6083 = @simp.rewrite_tac(@list.List([]))
  let t6082 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t6081 = @tactics.first_x_assum(fn(x6076 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x6076
    @simp.gen_rewrite_tac(fn(x6078 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6079 = @equal.rand_conv(x6078)
      fn(x6080 : @kernel.Term) -> @kernel.Thm raise {
        s6079(x6080)
      }
    }, @list.List([@equal.gsym(th_1)]))
  })
  let t6086 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(-(a : Real), -(x : Cart[Real, N])) == op_pct(a, x)"))])), t6081), t6082), t6083), t6084), @class.cond_cases_tac), t6085)
  let t6087 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@iterate.thm("SUM_CASES_1"), @sets.thm("FINITE_UNION"), @sets.thm("IN_UNION")])), @calc_rat.real_arith_tac)
  let t6088 = @list.List([@meson.asm_meson_tac(@list.List([])), t6087, t6086])
  let t6075 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6074 = @simp.rewrite_tac(@list.List([]))
  let t6073 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => if x == vec(0) { (f : (Cart[Real, N]) -> Real)(x) + real_of_num(2) * (v : Real) } else { f(x) }"))
  let t6072 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"))(@tactics.strip_assume_tac))
  let t6071 = @tactics.exists_tac(@term_syntax.parse_term("-(v : Real)"))
  let t6069 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t6070 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.first_assum(fn(x6066 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6066
    let t6068 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
    @tactics.then_tac(@tactics.mp_tac(th), t6068)
  })), t6069), @tactics.disj1_tac])
  let t6065 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Real) == real_of_num(0)"))
  let t6063 = @simp.asm_rewrite_tac(@list.List([]))
  let t6064 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.exists_tac(@term_syntax.parse_term("(v : Real)"))), t6063), @tactics.disj2_tac])
  let t6062 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (v : Real)"))
  let t6130 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(v : Real)"))(x6059 => @tactics.assume_tac(x6059))), t6062), t6064), t6065), t6070), t6071), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t6072), t6073), t6074), t6075), t6088), t6129])
  let t6058 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t6057 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM")]))
  let t6056 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(IN((x : _), UNION((s : (_) -> Bool), (t : (_) -> Bool))) → IN(x, t) → (P : (_) -> Bool)(x)) == (IN(x, t) → P(x))"))]))
  let t6055 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("!IN((a : _), (s : (_) -> Bool)) → (IN((w : _), UNION(s, (t : (_) -> Bool))) → w == a || IN(w, t) → (P : (_) -> Bool)(w)) == (IN(w, t) → P(w))"))]))
  let t6054 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t6053 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION"), @convex.thm("AFFINE_HULL_FINITE_STEP_GEN"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @realarith.thm("REAL_LT_ADD"), @misc.thm("REAL_HALF"), @sets.thm("FINITE_EMPTY")]))
  let t6051 = @sets.set_rule(@term_syntax.parse_term("UNION((s : (_) -> Bool), INSERT((v : _), (t : (_) -> Bool))) == INSERT(v, UNION(s, t))"))
  let t6052 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION(INSERT((v : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == INSERT(v, UNION(s, t))")), t6051]))
  let t6050 = @simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("AFFSIGN_ALT"), thm_store.get("sgn_gt")]))
  let t6131 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6050), t6052), t6053), t6054), t6055), t6056), t6057), t6058), @tactics.eq_tac), t6130)
  thm_store.set("AFF_GT_SHUFFLE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, ∀ v : Cart[Real, N], FINITE(s) && FINITE(t) && IN(vec(0), s) && !IN(vec(0), t) && !IN(v, s) && !IN(-v, s) && !IN(v, t) → aff_gt(INSERT(v, s), t) == UNION(aff_gt(s, INSERT(v, t)), UNION(aff_gt(s, INSERT(-v, t)), aff_gt(s, t)))"), t6131))
}

///|
/// MEASURE_BALL_AFF_GT_SHUFFLE_LEMMA
fn step_311() -> Unit raise {
  let t6139 = @sets.set_tac(@list.List([]))
  let t6136 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@integration.thm("NEGLIGIBLE_SUBSET")))
  let t6138 = @tactics.first_assum(fn(x6137 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6136(x6137))
  })
  let t6135 = @simp.asm_simp_tac(@list.List([@measure.thm("MEASURABLE_UNION")]))
  let t6134 = @tactics.match_mp_tac(@measure.thm("MEASURE_NEGLIGIBLE_SYMDIFF"))
  let t6133 = @simp.asm_simp_tac(@list.List([@equal.gsym(@measure.thm("MEASURE_DISJOINT_UNION")), @sets.thm("DISJOINT")]))
  let t6132 = @simp.rewrite_tac(@list.List([@sets.thm("UNION_ASSOC")]))
  let t6140 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6132), t6133), t6134), t6135), t6138), t6139)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, ∀ u : (Cart[Real, N]) -> Bool, measurable(s) && measurable(t) && INTER(s, t) == {} && negligible(u) → measure(UNION(s, UNION(t, u))) == measure(s) + measure(t)"), t6140)
  let t6244 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_GE_1")]))
  let t6243 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) && (x : Num) <= n → x - 1 < n")))
  let t6242 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_DELETE"), @sets.thm("IN_UNION"), @sets.thm("FINITE_UNION")]))
  let t6241 = @simp.asm_simp_tac(@list.List([@vectors.thm("DIM_LE_CARD"), @sets.thm("FINITE_DELETE"), @sets.thm("FINITE_UNION"), @vectors.thm("DIM_SPAN")]))
  let t6240 = @tactics.exists_tac(@term_syntax.parse_term("CARD(DELETE(UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool)), vec(0)))"))
  let t6239 = @tactics.match_mp_tac(@arith.thm("LET_TRANS"))
  let t6238 = @tactics.match_mp_tac(@measure.thm("NEGLIGIBLE_LOWDIM"))
  let t6237 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("SPAN_DELETE_0"))]))
  let t6236 = @simp.asm_simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN"), @sets.thm("IN_UNION"), @misc.thm("HULL_INC")]))
  let t6235 = @simp.rewrite_tac(@list.List([thm_store.get("AFF_GT_SUBSET_AFFINE_HULL")]))
  let t6234 = @tactics.exists_tac(@term_syntax.parse_term("hull(affine, UNION((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool)))"))
  let t6233 = @tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET"))
  let t6232 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_SUBSET")]))
  let t6231 = @tactics.exists_tac(@term_syntax.parse_term("aff_gt((s : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool))"))
  let t6245 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET")), t6231), t6232), t6233), t6234), t6235), t6236), t6237), t6238), t6239), t6240), t6241), t6242), t6243), t6244)
  let t6230 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t6229 = @simp.rewrite_tac(@list.List([]))
  let t6228 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t6227 = @tactics.first_x_assum(fn(x6222 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x6222
    @simp.gen_rewrite_tac(fn(x6224 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6225 = @equal.rand_conv(x6224)
      fn(x6226 : @kernel.Term) -> @kernel.Thm raise {
        s6225(x6226)
      }
    }, @list.List([@equal.gsym(th_1)]))
  })
  let t6221 = @tactics.exists_tac(@term_syntax.parse_term("op_pct((a : Real) + (b : Real), (v : Cart[Real, N])) + ((y : Cart[Real, N]) - op_pct(a, v) - (y - op_pct(b, -v)))"))
  let t6220 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t6218 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_SUB"), @sets.thm("FINITE_UNION")]))
  let t6217 = @simp.asm_rewrite_tac(@list.List([]))
  let t6219 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac), t6217), @vectors.vector_arith_tac), t6218])
  let t6216 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], op_pct(if x == (v : Cart[Real, N]) { (a : Real) + (b : Real) } else { (f : (Cart[Real, N]) -> Real)(x) - (g : (Cart[Real, N]) -> Real)(x) }, x) == op_pct(if x == v { a } else { f(x) }, x) - op_pct(if x == v { -b } else { g(x) }, x)"), fn(x6214 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6214
    @simp.rewrite_tac(@list.List([th]))
  })
  let t6213 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t6212 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_DELETE_CASES"), @sets.thm("FINITE_UNION"), @sets.thm("IN_UNION")]))
  let t6211 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("!IN((a : _), (t : (_) -> Bool)) → UNION(DELETE((s : (_) -> Bool), a), t) == DELETE(UNION(s, t), a)"))]))
  let t6209 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t6206 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t6210 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x6208 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6207 : @kernel.Thm) => @bool.spec(t6206, x6207))(x6208))
  }), t6209), @calc_rat.asm_real_arith_tac)])
  let t6202 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t6201 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_DELETE"), @sets.thm("IN_UNION")]))
  let t6200 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), @sets.thm("FINITE_DELETE"), @sets.thm("FINITE_UNION")]))
  let t6196 = @term_syntax.parse_term("(x : Cart[Real, N]) => if x == (v : Cart[Real, N]) { (a : Real) + (b : Real) } else { (f : (Cart[Real, N]) -> Real)(x) - (g : (Cart[Real, N]) -> Real)(x) }")
  let t6199 = @tactics.disch_then(fn(x6198 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6197 : @kernel.Thm) => @bool.spec(t6196, x6197))(x6198))
  })
  let t6192 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, x6189 => @tactics.mp_tac(x6189)))
  let t6188 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_DELETE"), @sets.thm("FINITE_UNION")]))
  let t6185 = @simp.gen_rewrite_rule(fn(x6184 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6184
  }, @list.List([@vectors.thm("INDEPENDENT_EXPLICIT")]))
  let t6187 = @tactics.first_x_assum(fn(x6186 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6185(x6186))
  })
  let t6178 = @tactics.conjuncts_then2(x6175 => @tactics.assume_tac(x6175), @tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Real)"))(@tactics.strip_assume_tac))
  let t6179 = @tactics.x_choose_then(@term_syntax.parse_term("(b : Real)"))(t6178)
  let t6174 = @tactics.conjuncts_then2(x6171 => @tactics.assume_tac(x6171), @tactics.x_choose_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"))(@tactics.strip_assume_tac))
  let t6180 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(a : Real)"))(t6174), t6179))
  let t6170 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t6169 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_ELIM_THM")]))
  let t6168 = @simp.gen_rewrite_tac(fn(x6167 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6167
  }, @list.List([@sets.thm("EXTENSION")]))
  let t6166 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("!IN((a : _), (s : (_) -> Bool)) → (IN((w : _), UNION(s, (t : (_) -> Bool))) → w == a || IN(w, t) → (P : (_) -> Bool)(w)) == (IN(w, t) → P(w))"))]))
  let t6165 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t6164 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION"), @convex.thm("AFFINE_HULL_FINITE_STEP_GEN"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @realarith.thm("REAL_LT_ADD"), @misc.thm("REAL_HALF"), @sets.thm("FINITE_EMPTY")]))
  let t6162 = @sets.set_rule(@term_syntax.parse_term("UNION((s : (_) -> Bool), INSERT((v : _), (t : (_) -> Bool))) == INSERT(v, UNION(s, t))"))
  let t6163 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION(INSERT((v : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == INSERT(v, UNION(s, t))")), t6162]))
  let t6161 = @simp.rewrite_tac(@list.List([thm_store.get("aff_gt_def"), thm_store.get("AFFSIGN_ALT"), thm_store.get("sgn_gt")]))
  let t6246 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("INTER((t : (_) -> Bool), (u : (_) -> Bool)) == {} → INTER(INTER((s : (_) -> Bool), t), INTER(s, u)) == {}"))), t6161), t6163), t6164), t6165), t6166), t6168), t6169), t6170), t6180), t6187), t6188), t6192), t6199), t6200), t6201), t6202), @tactics.conj_tac), t6210), t6211), t6212), t6213), t6216), t6219), t6220), t6221), @tactics.conj_tac), @list.List([@tactics.all_tac, @vectors.vector_arith_tac])), @tactics.ap_term_tac), @tactics.binop_tac), t6227), t6228), @tactics.gen_tac), t6229), @class.cond_cases_tac), t6230), t6245])
  let t6160 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MEASURABLE_BALL_AFF_GT")]))
  let t6159 = @tactics.match_mp_tac(lemma)
  let t6158 = @simp.rewrite_tac(@list.List([@sets.thm("UNION_OVER_INTER")]))
  let t6157 = @tactics.disch_then(x6154 => @tactics.subst1_tac(x6154))
  let t6153 = @simp.asm_rewrite_tac(@list.List([]))
  let t6145 = @drule.part_match(fn(x6144 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x6144))
  }, thm_store.get("AFF_GT_SHUFFLE"))
  let t6247 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x6152 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x6151 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x6149 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x6148 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x6147 : @kernel.Term) -> @tactics.Tactic raise {
            (fn(x6146 : @kernel.Term) -> @tactics.Tactic raise {
              @tactics.mp_tac(t6145(x6146))
            })(@kernel.rand(x6147))
          })(@kernel.rand(x6148))
        })(@equal.lhand(x6149))
      })((fn(x6150 : @tactics.Goal) -> @kernel.Term {
        x6150.1
      })(x6151))
    })(x6152)(x6152)
  }), t6153), t6157), t6158), t6159), t6160), @tactics.conj_tac), t6246)
  thm_store.set("MEASURE_BALL_AFF_GT_SHUFFLE_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, ∀ v : Cart[Real, N], real_of_num(0) <= r && (independent : ((Cart[Real, N]) -> Bool) -> Bool)((INSERT : (Cart[Real, N], (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(v, (UNION : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((DELETE : ((Cart[Real, N]) -> Bool, Cart[Real, N], Cart[Real, N]) -> Bool)(s, (vec : (Num) -> Cart[Real, N])(0)), t))) && (FINITE : ((Cart[Real, N]) -> Bool) -> Bool)(s) && (FINITE : ((Cart[Real, N]) -> Bool) -> Bool)(t) && (CARD : ((Cart[Real, N]) -> Bool) -> Num)((UNION : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(s, t)) <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)((vec : (Num) -> Cart[Real, N])(0), s) && !(IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)((vec : (Num) -> Cart[Real, N])(0), t) && !(IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(v, s) && !(IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(-v, s) && !(IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(v, t) → (measure : ((Cart[Real, N]) -> Bool) -> Real)((INTER : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((ball : ((Cart[Real, N], Real), Cart[Real, N]) -> Bool)(((vec : (Num) -> Cart[Real, N])(0), r)), (aff_gt : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((INSERT : (Cart[Real, N], (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(v, s), t))) == (measure : ((Cart[Real, N]) -> Bool) -> Real)((INTER : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((ball : ((Cart[Real, N], Real), Cart[Real, N]) -> Bool)(((vec : (Num) -> Cart[Real, N])(0), r)), (aff_gt : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(s, (INSERT : (Cart[Real, N], (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(v, t)))) + (measure : ((Cart[Real, N]) -> Bool) -> Real)((INTER : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((ball : ((Cart[Real, N], Real), Cart[Real, N]) -> Bool)(((vec : (Num) -> Cart[Real, N])(0), r)), (aff_gt : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(s, (INSERT : (Cart[Real, N], (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(-v, t))))"), t6247))
}

///|
/// MEASURE_BALL_AFF_GT_SHUFFLE
fn step_312() -> Unit raise {
  let t6295 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_DELETE"), @vectors.vector_arith(@term_syntax.parse_term("(-(v : Cart[Real, N]) == v) == (v == vec(0))")), @sets.thm("IN_INSERT"), @sets.thm("IN_UNION")]))
  let t6294 = @tactics.match_mp_tac(@vectors.thm("SPAN_SUPERSET"))
  let t6293 = @tactics.match_mp_tac(@vectors.thm("SPAN_NEG"))
  let t6292 = @simp.gen_rewrite_tac(fn(x6289 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6290 = @equal.land_conv(x6289)
    fn(x6291 : @kernel.Term) -> @kernel.Thm raise {
      s6290(x6291)
    }
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_NEG_NEG"))]))
  let t6288 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t6287 = @tactics.exists_tac(@term_syntax.parse_term("(v : Cart[Real, N])"))
  let t6286 = @simp.rewrite_tac(@list.List([@vectors.thm("dependent"), @class.thm("CONTRAPOS_THM")]))
  let t6284 = @simp.gen_rewrite_rule(fn(x6283 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6283
  }, @list.List([@vectors.thm("independent")]))
  let t6296 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x6285 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6284(x6285))
  }), t6286), @tactics.disch_tac), t6287), t6288), t6292), t6293), t6294), t6295)
  let t6279 = @sets.set_tac(@list.List([]))
  let t6277 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@vectors.thm("INDEPENDENT_MONO")))
  let t6297 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x6278 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6277(x6278))
  }), t6279), t6296])
  let t6276 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_NEG_EQ_0")]))
  let t6275 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_UNION"), @sets.thm("IN_UNION"), @sets.thm("FINITE_INSERT")]))
  let t6274 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION(INSERT((a : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == INSERT(a, UNION(s, t))"))]))
  let t6273 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, x6270 => @tactics.mp_tac(x6270)))
  let t6269 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION")]))
  let t6266 = @drule.match_mp(@vectors.thm("INDEPENDENT_BOUND"))
  let t6268 = @tactics.first_assum(fn(x6267 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6266(x6267))
  })
  let t6262 = @simp.asm_rewrite_tac(@list.List([]))
  let t6261 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("IN_UNION"), @class.thm("DE_MORGAN_THM")]))
  let t6258 = @drule.match_mp(@vectors.thm("INDEPENDENT_NONZERO"))
  let t6260 = @tactics.first_assum(fn(x6259 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6258(x6259))
  })
  let t6254 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("FINITE_INSERT")]))
  let t6253 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@sets.thm("INSERT_AC")]))])
  let t6249 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t6250 = @term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)")
  let t6251 = @term_syntax.parse_term("INSERT(vec(0), (s : (Cart[Real, N]) -> Bool))")
  let t6252 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(r : Real)"), t6251, t6250, t6249]), thm_store.get("MEASURE_BALL_AFF_GT_SHUFFLE_LEMMA")))
  let t6248 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6298 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @class.thm("DE_MORGAN_THM")])), t6248), t6252), @tactics.ants_tac), t6253), t6254), t6260), t6261), @tactics.strip_tac), t6262), t6268), t6269), t6273), t6274), t6275), @tactics.disch_tac), t6276), @tactics.conj_tac), t6297)
  thm_store.set("MEASURE_BALL_AFF_GT_SHUFFLE", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, ∀ v : Cart[Real, N], real_of_num(0) <= r && !IN(v, UNION(s, t)) && independent(INSERT(v, UNION(s, t))) → measure(INTER(ball((vec(0), r)), aff_gt(INSERT(vec(0), INSERT(v, s)), t))) == measure(INTER(ball((vec(0), r)), aff_gt(INSERT(vec(0), s), INSERT(v, t)))) + measure(INTER(ball((vec(0), r)), aff_gt(INSERT(vec(0), s), INSERT(-v, t))))"), t6298))
}

///|
/// MEASURE_LUNE_DECOMPOSITION
fn step_313() -> Unit raise {
  let t6315 = @simp.asm_simp_tac(@list.List([thm_store.get("NOT_COPLANAR_0_4_IMP_INDEPENDENT")]))
  let t6314 = @simp.asm_rewrite_tac(@list.List([@sets.thm("UNION_EMPTY"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t6313 = @tactics.match_mp_tac(thm_store.get("MEASURE_BALL_AFF_GT_SHUFFLE"))
  let t6312 = @tactics.conv_tac(@equal.sym_conv)
  let t6311 = @simp.asm_simp_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE")]))(thm_store.get("HAS_MEASURE_LUNE_SIMPLE")))]))
  let t6310 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6306 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)")
  let t6307 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t6308 = @term_syntax.parse_term("(v2 : Cart[Real, 3])")
  let t6309 = @tactics.map_every(fn(x6302 : @kernel.Term) -> @tactics.Tactic raise {
    let t_1 = x6302
    let t6304 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @convex.thm("COPLANAR_3")])), @tactics.all_tac])
    @tactics.thenl(@class.asm_cases_tac(t_1), t6304)
  }, distinctpairs_l(@list.List([@term_syntax.parse_term("(v3 : Cart[Real, 3])"), t6308, t6307, t6306])).map(fn(x6305 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
    @basics.mk_eq(x6305.0, x6305.1)
  }))
  let t6316 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6309), t6310), t6311), t6312), t6313), t6314), t6315)
  thm_store.set("MEASURE_LUNE_DECOMPOSITION", @tactics.prove(@term_syntax.parse_term("∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], ∀ v3 : Cart[Real, 3], real_of_num(0) <= (r : Real) && !coplanar({vec(0), v1, v2, v3}) → measure(INTER(ball((vec(0), r)), aff_gt({vec(0)}, {v1, v2, v3}))) + measure(INTER(ball((vec(0), r)), aff_gt({vec(0)}, {-v1, v2, v3}))) == dihV(vec(0), v1, v2, v3) * (real_of_num(2) * (pow(r, 3) / real_of_num(3)))"), t6316))
}

///|
fn[TA] distinctpairs_l(x6299 : @list.List[TA]) -> @list.List[(TA, TA)] raise {
  let l = x6299
  match l {
    More(x, tail=t) => @lib.itlist(fn(x6300 : TA, x6301 : @list.List[(TA, TA)]) -> @list.List[(TA, TA)] {
      let y = x6300
      let a = x6301
      a.prepend((x, y))
    }, t, distinctpairs_l(t))
    Empty => @list.List([])
  }
}

///|
/// SOLID_TRIANGLE_CONGRUENT_NEG
fn step_314() -> Unit raise {
  let t6335 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_NEG_EQ_0")]))
  let t6334 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("-(x : Cart[Real, N]) - op_pct((a : Real), -(w : Cart[Real, N])) == -(x - op_pct(a, w))"))]))
  let t6333 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(vec(0) == -(x : Cart[Real, N])) == (vec(0) == x)"))]))
  let t6332 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t6331 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t6330 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_UNION"), @convex.thm("AFFINE_HULL_FINITE_STEP_GEN"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @realarith.thm("REAL_LT_ADD"), @misc.thm("REAL_HALF"), @sets.thm("FINITE_EMPTY")]))
  let t6329 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((x : _), {(a : _)}) == (a == x)"))]))
  let t6328 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION({(a : _)}, {(b : _), (c : _), (d : _)}) == {a, b, d, c}"))]))
  let t6327 = @simp.rewrite_tac(@list.List([thm_store.get("AFFSIGN_ALT"), thm_store.get("aff_gt_def"), thm_store.get("sgn_gt"), @sets.thm("IN_ELIM_THM")]))
  let t6326 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER"), @topology.thm("IN_BALL_0"), @vectors.thm("NORM_NEG")]))
  let t6325 = @list.List([@meson.meson_tac(@list.List([@vectors.thm("VECTOR_NEG_NEG")])), @tactics.all_tac])
  let t6324 = @tactics.match_mp_tac(@sets.thm("SURJECTIVE_IMAGE_EQ"))
  let t6323 = @tactics.conv_tac(@equal.sym_conv)
  let t6321 = @simp.rewrite_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION"), @vectors.thm("linear"), @vectors.thm("NORM_NEG")]))
  let t6322 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("MEASURE_ORTHOGONAL_IMAGE_EQ")), t6321), @tactics.conj_tac), @vectors.vector_arith_tac)])
  let t6320 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(ball((vec(0), (r : Real))), aff_gt({vec(0)}, {-(v1 : Cart[Real, N]), -(v2 : Cart[Real, N]), -(v3 : Cart[Real, N])})) == IMAGE(op_minus_minus, INTER(ball((vec(0), r)), aff_gt({vec(0)}, {v1, v2, v3})))"), x6317 => @tactics.subst1_tac(x6317))
  let t6336 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6320), t6322), t6323), t6324), @tactics.conj_tac), t6325), t6326), t6327), t6328), t6329), t6330), t6331), t6332), t6333), t6334), t6335)
  thm_store.set("SOLID_TRIANGLE_CONGRUENT_NEG", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ v1 : Cart[Real, N], ∀ v2 : Cart[Real, N], ∀ v3 : Cart[Real, N], measure(INTER(ball((vec(0), r)), aff_gt({vec(0)}, {-v1, -v2, -v3}))) == measure(INTER(ball((vec(0), r)), aff_gt({vec(0)}, {v1, v2, v3})))"), t6336))
}

///|
/// VOLUME_SOLID_TRIANGLE
fn step_315() -> Unit raise {
  let tac : ((@kernel.Term) -> @kernel.Term raise) -> @tactics.Tactic raise = fn(x6337 : (@kernel.Term) -> @kernel.Term raise) -> @tactics.Tactic raise {
    let convl = x6337
    let t6369 = @tactics.disch_then(x6366 => @tactics.subst1_tac(x6366))
    let t6364 = @simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC")]))
    let t6363 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("INSERT_AC")])))
    let t6365 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("NOT_COPLANAR_0_4_IMP_INDEPENDENT")), t6363), t6364)
    let t6362 = @tactics.first_assum(x6359 => @tactics.contr_tac(x6359))
    let t6358 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@convex.thm("COPLANAR_3")])))
    let t6357 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("INSERT_AC")])))
    let t6370 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.strip_thm_then(x6354 => @tactics.subst_all_tac(x6354))), t6357), t6358), t6362), t6365])), t6369])
    let t6353 = @simp.asm_simp_tac(@list.List([@sets.thm("UNION_EMPTY"), @realarith.thm("REAL_LT_IMP_LE")]))
    let t6352 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("UNION(INSERT((a : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == INSERT(a, UNION(s, t))"))]))
    let t6351 = @simp.asm_rewrite_tac(@list.List([@sets.thm("UNION_EMPTY"), @sets.thm("IN_INSERT"), @sets.thm("IN_UNION"), @sets.thm("NOT_IN_EMPTY")]))
    let t6343 = @drule.part_match(fn(x6342 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhs(@kernel.rand(x6342))
    }, thm_store.get("MEASURE_BALL_AFF_GT_SHUFFLE"))
    @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(fn(x6350 : @tactics.Goal) -> @tactics.Goalstate raise {
      (fn(x6349 : @tactics.Goal) -> @tactics.Tactic raise {
        (fn(x6347 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x6346 : @kernel.Term) -> @tactics.Tactic raise {
            (fn(x6345 : @kernel.Term) -> @tactics.Tactic raise {
              (fn(x6344 : @kernel.Term) -> @tactics.Tactic raise {
                @tactics.mp_tac(t6343(x6344))
              })(convl(x6345))
            })(@equal.lhand(x6346))
          })(@equal.lhand(x6347))
        })((fn(x6348 : @tactics.Goal) -> @kernel.Term {
          x6348.1
        })(x6349))
      })(x6350)(x6350)
    }, t6351), t6352), t6353), @tactics.ants_tac), t6370)
  }
  let t6441 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_AC")]))
  let t6440 = @simp.rewrite_tac(@list.List([thm_store.get("SOLID_TRIANGLE_CONGRUENT_NEG")]))
  let t6439 = @simp.rewrite_tac(@list.List([thm_store.get("DIHV_NEG_0")]))
  let t6438 = @simp.asm_rewrite_tac(@list.List([]))
  let t6437 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("INSERT_AC")])))
  let t6436 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @sets.thm("INSERT_AC")]))
  let t6435 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_NEG_NEG")]))
  let t6432 = @term_syntax.parse_term("-(v2 : Cart[Real, 3])")
  let t6433 = @term_syntax.parse_term("-(v1 : Cart[Real, 3])")
  let t6434 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("-(v3 : Cart[Real, 3])"), t6433, t6432]), thm_store.get("MEASURE_LUNE_DECOMPOSITION")))
  let t6429 = @term_syntax.parse_term("-(v1 : Cart[Real, 3])")
  let t6430 = @term_syntax.parse_term("-(v3 : Cart[Real, 3])")
  let t6431 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("-(v2 : Cart[Real, 3])"), t6430, t6429]), thm_store.get("MEASURE_LUNE_DECOMPOSITION")))
  let t6426 = @term_syntax.parse_term("-(v3 : Cart[Real, 3])")
  let t6427 = @term_syntax.parse_term("-(v2 : Cart[Real, 3])")
  let t6428 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("-(v1 : Cart[Real, 3])"), t6427, t6426]), thm_store.get("MEASURE_LUNE_DECOMPOSITION")))
  let t6423 = @term_syntax.parse_term("(v2 : Cart[Real, 3])")
  let t6424 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t6425 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v3 : Cart[Real, 3])"), t6424, t6423]), thm_store.get("MEASURE_LUNE_DECOMPOSITION")))
  let t6420 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t6421 = @term_syntax.parse_term("(v3 : Cart[Real, 3])")
  let t6422 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v2 : Cart[Real, 3])"), t6421, t6420]), thm_store.get("MEASURE_LUNE_DECOMPOSITION")))
  let t6417 = @term_syntax.parse_term("(v3 : Cart[Real, 3])")
  let t6418 = @term_syntax.parse_term("(v2 : Cart[Real, 3])")
  let t6419 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v1 : Cart[Real, 3])"), t6418, t6417]), thm_store.get("MEASURE_LUNE_DECOMPOSITION")))
  let t6416 = @tactics.map_every(tac, @list.List([fn(x6411 : @kernel.Term) -> @kernel.Term {
    x6411
  }, @equal.lhand, @kernel.rand, fn(x6412 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@equal.lhand(x6412))
  }, fn(x6413 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@equal.lhand(x6413))
  }, fn(x6414 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x6414))
  }, fn(x6415 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x6415))
  }]))
  let t6409 = @simp.asm_rewrite_tac(@list.List([]))
  let t6408 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{vec(0), (a : Cart[Real, _]), (b : Cart[Real, _]), (c : Cart[Real, _])} == {vec(0), b, c, a}"))]))
  let t6410 = @list.List([@tactics.then_tac(@tactics.replicate_tac(3, @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COPLANAR_INSERT_0_NEG")])), t6408)), t6409), @tactics.all_tac])
  let t6407 = @tactics.subgoal_then(@term_syntax.parse_term("!coplanar({vec(0), (v1 : Cart[Real, 3]), (v2 : Cart[Real, 3]), (v3 : Cart[Real, 3])}) && !coplanar({vec(0), -v1, v2, v3}) && !coplanar({vec(0), v1, -v2, v3}) && !coplanar({vec(0), -v1, -v2, v3}) && !coplanar({vec(0), -v1, -v2, v3}) && !coplanar({vec(0), -v1, v2, -v3}) && !coplanar({vec(0), v1, -v2, -v3}) && !coplanar({vec(0), -v1, -v2, -v3}) && !coplanar({vec(0), -v1, -v2, -v3})"), @tactics.strip_assume_tac)
  let t6405 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6402 = @term_syntax.parse_term("(v2 : Cart[Real, 3]) == (v1 : Cart[Real, 3])")
  let t6403 = @term_syntax.parse_term("(v3 : Cart[Real, 3]) == (v1 : Cart[Real, 3])")
  let t6404 = @tactics.map_every(fn(x6393 : @kernel.Term) -> @tactics.Tactic raise {
    let t = x6393
    let t6400 = @simp.asm_rewrite_tac(@list.List([]))
    let t6399 = @meson.asm_meson_tac(@list.List([]))
    let t6398 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("INSERT_AC"), @convex.thm("COPLANAR_3")])))
    let t6401 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(x6395 => @tactics.subst_all_tac(x6395)), t6398), t6399), t6400])
    @tactics.thenl(@class.asm_cases_tac(t), t6401)
  }, @list.List([@term_syntax.parse_term("(v3 : Cart[Real, 3]) == (v2 : Cart[Real, 3])"), t6403, t6402]))
  let t6392 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t6391 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t6390 = @simp.asm_simp_tac(@list.List([thm_store.get("NOT_COPLANAR_0_4_IMP_INDEPENDENT")]))
  let t6389 = @simp.asm_simp_tac(@list.List([@vectors.thm("DIM_UNIV"), @cart.thm("DIMINDEX_3"), @sets.thm("SUBSET_UNIV")]))
  let t6388 = @tactics.match_mp_tac(@vectors.thm("CARD_GE_DIM_INDEPENDENT"))
  let t6387 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("((s : (_) -> Bool) == UNIV) == SUBSET(UNIV, s)"))]))
  let t6386 = @simp.simp_tac(@list.List([@convex.thm("AFFINE_HULL_EQ_SPAN"), @misc.thm("HULL_INC"), @sets.thm("IN_INSERT"), @vectors.thm("SPAN_INSERT_0")]))
  let t6385 = @simp.rewrite_tac(@list.List([thm_store.get("AFF_GT_EQ_AFFINE_HULL")]))
  let t6384 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(t : (_) -> Bool) == UNIV → INTER((s : (_) -> Bool), t) == s")))
  let t6383 = @tactics.disch_then(fn(x6382 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x6382))
  })
  let t6378 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t6377 = @term_syntax.parse_term("(r : Real)")
  let t6406 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t6377]), thm_store.get("VOLUME_BALL"))), t6378), t6383), @tactics.ap_term_tac), t6384), t6385), t6386), t6387), t6388), t6389), t6390), t6391), t6392), t6404), t6405), @tactics.all_tac])
  let t6376 = @tactics.subgoal_then(@term_syntax.parse_term("measure(INTER(ball((vec(0), (r : Real))), aff_gt({vec(0), (v1 : Cart[Real, 3]), (v2 : Cart[Real, 3]), (v3 : Cart[Real, 3])}, {}))) == real_of_num(4) / real_of_num(3) * (pi * pow(r, 3))"), x6373 => @tactics.mp_tac(x6373))
  let t6372 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6371 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t6442 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])"))), t6371), t6372), t6376), t6406), t6407), t6410), t6416), t6419), t6422), t6425), t6428), t6431), t6434), t6435), t6436), t6437), t6438), t6439), t6440), t6441), @calc_rat.real_arith_tac)
  thm_store.set("VOLUME_SOLID_TRIANGLE", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], ∀ v3 : Cart[Real, 3], real_of_num(0) < r && !coplanar({v0, v1, v2, v3}) → measure(INTER(ball((v0, r)), aff_gt({v0}, {v1, v2, v3}))) == LET((a123 : Real) => LET_END(LET((a231 : Real) => LET_END(LET((a312 : Real) => LET_END((a123 + (a231 + (a312 - pi))) * (pow(r, 3) / real_of_num(3))), dihV(v0, v3, v1, v2))), dihV(v0, v2, v3, v1))), dihV(v0, v1, v2, v3))"), t6442))
}

///|
/// MEASURABLE_BOUNDED_INTER_OPEN
fn step_316() -> Unit raise {
  let t6461 = @simp.asm_simp_tac(@list.List([@topology.thm("OPEN_INTER"), @topology.thm("OPEN_INTERVAL"), @topology.thm("BOUNDED_INTER"), @topology.thm("BOUNDED_INTERVAL")]))
  let t6460 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_OPEN"))
  let t6459 = @simp.asm_rewrite_tac(@list.List([]))
  let t6458 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_INTER"))
  let t6455 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (i : (_) -> Bool)) → INTER(s, (t : (_) -> Bool)) == INTER(s, INTER(t, i))")))
  let t6457 = @tactics.disch_then(fn(x6456 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(t6455(x6456))
  })
  let t6450 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t6451 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Cart[Real, N])"), t6450]))
  let t6449 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t6446 = @drule.match_mp(@topology.thm("BOUNDED_SUBSET_OPEN_INTERVAL"))
  let t6448 = @tactics.first_x_assum(fn(x6447 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6446(x6447))
  })
  let t6462 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6448), t6449), t6451), t6457), t6458), t6459), t6460), t6461)
  thm_store.set("MEASURABLE_BOUNDED_INTER_OPEN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, measurable(s) && bounded(s) && open(t) → measurable(INTER(s, t))"), t6462))
}

///|
/// SLICE_SPECIAL_WEDGE
fn step_317() -> Unit raise {
  let t6475 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LZERO"), @transcendentals.thm("ARG_0"), @realarith.thm("REAL_LT_REFL")]))
  let t6474 = @simp.asm_rewrite_tac(@list.List([]))
  let t6473 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t6472 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t6471 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @complexes.thm("COMPLEX_VEC_0")]))
  let t6470 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6469 = @simp.rewrite_tac(@list.List([thm_store.get("SLICE_DROPOUT_3"), @vectors.thm("VEC_COMPONENT"), @real.thm("REAL_SUB_RZERO")]))
  let t6467 = @term_syntax.parse_term("(v2 : Cart[Real, 2]) == dropout(3, (w2 : Cart[Real, 3]))")
  let t6468 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(v1 : Cart[Real, 2]) == dropout(3, (w1 : Cart[Real, 3]))"), t6467]))
  let t6466 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @vectors.thm("DROPOUT_0")]))
  let t6465 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3")]))
  let t6464 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_ARG")]))
  let t6463 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) && (b : Bool) && (c : Bool)) == !(!a → !(b && c))"))]))
  let t6476 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("wedge")])), t6463), t6464), t6465), t6466), t6468), t6469), t6470), t6471), t6472), t6473), t6474), t6475)
  thm_store.set("SLICE_SPECIAL_WEDGE", @tactics.prove(@term_syntax.parse_term("∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], !collinear({vec(0), basis(3), w1}) && !collinear({vec(0), basis(3), w2}) → slice(3, (t : Real), wedge(vec(0), basis(3), w1, w2)) == {(z : Cart[Real, 2]) | real_of_num(0) < Arg(z / dropout(3, w1)) && Arg(z / dropout(3, w1)) < Arg(dropout(3, w2) / dropout(3, w1))}"), t6476))
}

///|
/// VOLUME_FRUSTT_WEDGE
fn step_318() -> Unit raise {
  let t6625 = @tactics.conv_tac(@calc_rat.real_field)
  let t6624 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (a : Real)"))
  let t6626 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t6624), t6625)
  let t6623 = @tactics.conv_tac(@calc_rat.real_ring)
  let t6622 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6621 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6627 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t6621), @realanalysis.real_diff_tac), t6622), t6623), t6626])
  let t6620 = @simp.rewrite_tac(@list.List([]))
  let t6616 = @term_syntax.parse_term("(h : Real)")
  let t6617 = @term_syntax.parse_term("real_of_num(0)")
  let t6618 = @term_syntax.parse_term("(t : Real) => (g : Real) / real_of_num(2) * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 2))")
  let t6619 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => (g : Real) / real_of_num(6) * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 3))"), t6618, t6617, t6616]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t6615 = @simp.abbrev_tac(@term_syntax.parse_term("(g : Real) == Arg(dropout(3, (w2 : Cart[Real, 3])) / dropout(3, (w1 : Cart[Real, 3])))"))
  let t6613 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@realarith.thm("REAL_NOT_LT")])))
  let t6614 = @list.List([@meson.asm_meson_tac(@list.List([@misc.thm("REAL_INTERVAL_EQ_EMPTY"), @realanalysis.thm("HAS_REAL_INTEGRAL_EMPTY")])), t6613])
  let t6612 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_OPEN_INTERVAL")]))
  let t6611 = @simp.rewrite_tac(@list.List([@equal.gsym(@misc.thm("IN_REAL_INTERVAL")), @realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t6609 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_MUL"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6608 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t6607 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t6606 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL"), @calc_int.thm("REAL_MUL_RZERO"), @real.thm("SQRT_0")]))
  let t6605 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(0)"))
  let t6604 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (t : Real)) == (t == real_of_num(0) || real_of_num(0) < t)"))]))
  let t6603 = @simp.asm_rewrite_tac(@list.List([]))
  let t6602 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) < (h : Real)"))
  let t6601 = @simp.rewrite_tac(@list.List([]))
  let t6610 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), @tactics.disch_tac), t6601), t6602), t6603), t6604), t6605), t6606), t6607), t6608), t6609), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6600 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => if real_of_num(0) < t && t < (h : Real) { Arg(dropout(3, (w2 : Cart[Real, 3])) / dropout(3, (w1 : Cart[Real, 3]))) / real_of_num(2) * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 2)) } else { real_of_num(0) }"))
  let t6599 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ"))
  let t6598 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_SPECIAL_SCALE"), thm_store.get("AZIM_ARG"), thm_store.get("COLLINEAR_BASIS_3")]))
  let t6597 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_MUL_EQ"), @real.thm("SQRT_POS_LT")]))
  let t6595 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_1_LT"), @realarith.thm("REAL_LT_IMP_LE"), @calc_num.thm("ARITH"), @real.thm("REAL_POW_LT")]))
  let t6594 = @tactics.match_mp_tac(@real.thm("REAL_INV_1_LT"))
  let t6596 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LT")])), t6594), t6595), @tactics.all_tac])
  let t6593 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv(pow((a : Real), 2)) - real_of_num(1)"), x6590 => @tactics.assume_tac(x6590))
  let t6589 = @simp.rewrite_tac(@list.List([@class.thm("COND_ID")]))
  let t6588 = @simp.asm_simp_tac(@list.List([@simp.rewrite_rule(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE")]))(thm_store.get("HAS_MEASURE_OPEN_SECTOR_LT_GEN"))]))
  let t6587 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("COLLINEAR_BASIS_3")])))
  let t6586 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @topology.thm("IN_BALL_0"), @sets.thm("IN_ELIM_THM")]))
  let t6585 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_EMPTY"), @measure.thm("MEASURABLE_EMPTY"), @measure.thm("MEASURE_EMPTY")]))
  let t6584 = @simp.gen_rewrite_tac(fn(x6583 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6579 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x6575 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x6569 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s6570 = @equal.rand_conv(x6569)
          fn(x6571 : @kernel.Term) -> @kernel.Thm raise {
            s6570(x6571)
          }
        })((fn(x6572 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s6573 = @equal.rator_conv(x6572)
          fn(x6574 : @kernel.Term) -> @kernel.Thm raise {
            s6573(x6574)
          }
        })(x6575))
      })((fn(x6576 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6577 = @equal.land_conv(x6576)
        fn(x6578 : @kernel.Term) -> @kernel.Thm raise {
          s6577(x6578)
        }
      })(x6579))
    })((fn(x6580 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6581 = @equal.top_depth_conv(x6580)
      fn(x6582 : @kernel.Term) -> @kernel.Thm raise {
        s6581(x6582)
      }
    })(x6583))
  }, @list.List([@class.thm("COND_RATOR"), @class.thm("COND_RAND")]))
  let t6568 = @simp.gen_rewrite_tac(fn(x6567 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6561 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6562 = @equal.land_conv(x6561)
      fn(x6563 : @kernel.Term) -> @kernel.Thm raise {
        s6562(x6563)
      }
    })((fn(x6564 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6565 = @equal.top_depth_conv(x6564)
      fn(x6566 : @kernel.Term) -> @kernel.Thm raise {
        s6565(x6566)
      }
    })(x6567))
  }, @list.List([@class.thm("COND_RATOR"), @class.thm("COND_RAND")]))
  let t6559 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_3"), @vectors.thm("DOT_2"), @vectors.thm("VECTOR_3"), @real.thm("REAL_INV_POW")]))
  let t6558 = @simp.asm_rewrite_tac(@list.List([]))
  let t6557 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (t : Real)"))
  let t6556 = @simp.asm_simp_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_LT_MUL_EQ"), @real.thm("REAL_LT_INV_EQ")]))
  let t6555 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @real.thm("SQRT_POS_LT"), @real.thm("REAL_POW_MUL"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_LT_MUL_EQ")]))
  let t6553 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_1_LT"), @realarith.thm("REAL_LT_IMP_LE"), @calc_num.thm("ARITH"), @real.thm("REAL_POW_LT")]))
  let t6552 = @tactics.match_mp_tac(@real.thm("REAL_INV_1_LT"))
  let t6554 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LT")])), t6552), t6553), @tactics.all_tac])
  let t6551 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv(pow((a : Real), 2)) - real_of_num(1)"), x6548 => @tactics.assume_tac(x6548))
  let t6547 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @vectors.thm("NORM_LT_SQUARE")]))
  let t6546 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @vectors.thm("NORM_POS_LE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6545 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && (a < (t : Real)) == ((u : Real) < (v : Real)) → (a < t && real_of_num(0) < t) == (u < v)")))
  let t6544 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL_0"), @sets.thm("IN_DELETE")]))
  let t6543 = @simp.asm_rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY")]))
  let t6542 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) < (h : Real)"))
  let t6541 = @simp.simp_tac(@list.List([thm_store.get("SLICE_123"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @sets.thm("IN_ELIM_THM"), @vectors.thm("VECTOR_3"), @vectors.thm("DOT_3"), @equal.gsym(@vectors.thm("DOT_2"))]))
  let t6539 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t6540 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : Real)"), t6539]))
  let t6560 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")])), t6540), t6541), t6542), t6543), t6544), t6545), t6546), t6547), t6551), t6554), t6555), t6556), t6557), t6558), t6559), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6538 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, (slice : (Num, Real, (Cart[Real, 3]) -> Bool, Cart[Real, 2]) -> Bool)(3, t, {(y : Cart[Real, 3]) | (norm : (Cart[Real, 3]) -> Real)(y) * (a : Real) < (op_dollar : (Cart[Real, 3], Num) -> Real)(y, 3) && real_of_num(0) < (op_dollar : (Cart[Real, 3], Num) -> Real)(y, 3) && (op_dollar : (Cart[Real, 3], Num) -> Real)(y, 3) < (h : Real)}) == (if t < h { (ball : ((Cart[Real, 2], Real), Cart[Real, 2]) -> Bool)(((vec : (Num) -> Cart[Real, 2])(0), sqrt(inv(pow(a, 2)) - real_of_num(1)) * t)) } else { ({} : (Cart[Real, 2]) -> Bool) })"), fn(x6536 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x6536
    @simp.asm_simp_tac(@list.List([th_1, thm_store.get("SLICE_SPECIAL_WEDGE")]))
  })
  let t6535 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LMUL_EQ"), @realanalysis.thm("SLICE_INTER"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6534 = @simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_SPECIAL_SCALE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6533 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6532 = @tactics.exists_tac(@term_syntax.parse_term("3"))
  let t6530 = @term_syntax.parse_type("M")
  let t6531 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("2"), t6530)]), @realanalysis.thm("FUBINI_SIMPLE_ALT")))
  let t6529 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((real_of_num(0) * (x : Real) < (y : Real) && (u : Real) < (v : Real)) && real_of_num(0) < y && y < (h : Real)) == (real_of_num(0) < y && y < h && u < v)"))]))
  let t6528 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_POW_LT"), @real.thm("REAL_LT_RDIV_EQ")]))
  let t6527 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @vectors.thm("NORM_LT_SQUARE")]))
  let t6526 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @real.thm("REAL_LT_IMP_NZ")]))
  let t6525 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @real.thm("REAL_LT_LMUL_EQ"), @real.thm("REAL_LT_MUL_EQ"), @vectors.thm("NORM_POS_LT")]))
  let t6524 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_abs"), @realarith.thm("REAL_MUL_RID")]))
  let t6523 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) * ((x : Real) * (a : Real)) == x * (n * a)"))]))
  let t6522 = @simp.simp_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_BASIS"), @vectors.thm("DOT_BASIS"), @vectors.thm("DOT_RMUL"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6521 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@real.thm("REAL_NOT_LE")])))
  let t6519 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_POS"), @real.thm("REAL_ABS_POS"), @vectors.thm("COMPONENT_LE_NORM"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6518 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t6517 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t6516 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t6515 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * (y : Real) <= (n : Real) * (b * real_of_num(1) * (a : Real))) == (b * (real_of_num(1) * y) <= b * (a * n))"))]))
  let t6514 = @simp.simp_tac(@list.List([@vectors.thm("DOT_RMUL"), @vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_MUL"), @vectors.thm("DOT_BASIS"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6513 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t6512 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 3])"))
  let t6511 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT")]))
  let t6520 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ y : Cart[Real, 3], !((norm : (Cart[Real, 3]) -> Real)(y) * ((norm : (Cart[Real, 3]) -> Real)((op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])((b : Real), (basis : (Num) -> Cart[Real, 3])(3))) * (a : Real)) < (dot : (Cart[Real, 3], Cart[Real, 3]) -> Real)(y, (op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])(b, (basis : (Num) -> Cart[Real, 3])(3))))"), fn(x6509 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6509
    @simp.rewrite_tac(@list.List([th, @sets.thm("EMPTY_GSPEC"), @measure.thm("MEASURABLE_EMPTY"), @sets.thm("INTER_EMPTY"), @measure.thm("MEASURE_EMPTY")]))
  }), t6511), t6512), t6513), t6514), t6515), t6516), t6517), t6518), t6519), @tactics.all_tac])
  let t6508 = @simp.asm_rewrite_tac(@list.List([]))
  let t6507 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(1) <= (a : Real)"))
  let t6506 = @tactics.repeat_tac(@tactics.gen_tac)
  let t6505 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0")]))
  let t6504 = @simp.asm_simp_tac(@list.List([thm_store.get("COLLINEAR_SPECIAL_SCALE"), thm_store.get("WEDGE_SPECIAL_SCALE")]))
  let t6503 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t6502 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) == real_of_num(0)"))
  let t6501 = @simp.gen_rewrite_tac(fn(x6498 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6499 = @equal.land_conv(x6498)
    fn(x6500 : @kernel.Term) -> @kernel.Thm raise {
      s6499(x6500)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t6497 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Real)"))
  let t6495 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t6494 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("DIST_0"), @realax.thm("real_gt")]))
  let t6493 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])"))
  let t6492 = @tactics.pop_assum_list(fn(x6491 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6490 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x6490))(x6491))
  })
  let t6486 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t6485 = @simp.rewrite_tac(@list.List([thm_store.get("frustt"), thm_store.get("frustum"), thm_store.get("rcone_gt"), thm_store.get("rconesgn"), @sets.thm("IN_ELIM_THM")]))
  let t6482 = @simp.asm_simp_tac(@list.List([thm_store.get("VOLUME_FRUSTT_STRONG"), thm_store.get("OPEN_WEDGE")]))
  let t6483 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MEASURABLE_BOUNDED_INTER_OPEN")), t6482)
  let t6481 = @simp.asm_simp_tac(@list.List([thm_store.get("VOLUME_FRUSTT_STRONG")]))
  let t6484 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("BOUNDED_INTER")), t6481), t6483, @tactics.all_tac])
  let t6480 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6479 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) && (a && b → (c : Bool)) → a && b && c")))
  let t6478 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("INSERT_AC"), @vectors.thm("COLLINEAR_2")])), @tactics.strip_tac])
  let t6477 = @class.asm_cases_tac(@term_syntax.parse_term("(v1 : Cart[Real, 3]) == (v0 : Cart[Real, 3])"))
  let t6628 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6477), t6478), t6479), t6480), t6484), t6485), t6486), t6492), t6493), t6494), (x6496 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t6495, x6496)), t6497), t6501), t6502), t6503), t6504), t6505), @tactics.disch_tac), t6506), @tactics.strip_tac), t6507), t6508), t6520), t6521), t6522), t6523), t6524), t6525), t6526), t6527), t6528), t6529), @tactics.disch_tac), t6531), t6532), t6533), t6534), t6535), t6538), t6560), t6568), t6584), t6585), t6586), t6587), t6588), t6589), t6593), t6596), t6597), t6598), t6599), t6600), @tactics.conj_tac), t6610), t6611), t6612), @class.cond_cases_tac), t6614), t6615), t6619), t6620), @tactics.ants_tac), t6627)
  thm_store.set("VOLUME_FRUSTT_WEDGE", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], ∀ h : Real, ∀ a : Real, real_of_num(0) < a && !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) → bounded(INTER(frustt(v0, v1, h, a), wedge(v0, v1, w1, w2))) && measurable(INTER(frustt(v0, v1, h, a), wedge(v0, v1, w1, w2))) && measure(INTER(frustt(v0, v1, h, a), wedge(v0, v1, w1, w2))) == (if real_of_num(1) <= a || h < real_of_num(0) { real_of_num(0) } else { azim(v0, v1, w1, w2) * ((pow(h / a, 2) - pow(h, 2)) * (h / real_of_num(6))) })"), t6628))
}

///|
/// VOLUME_CONIC_CAP_WEDGE_WEAK
fn step_319() -> Unit raise {
  let t6855 = @tactics.conv_tac(@calc_rat.real_field)
  let t6854 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (a : Real)"))
  let t6856 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t6854), t6855)
  let t6853 = @tactics.conv_tac(@calc_rat.real_ring)
  let t6852 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6851 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6850 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE"), @realarith.thm("REAL_SUB_LE")]))
  let t6857 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * (r : Real) <= r) == (real_of_num(0) <= r * (real_of_num(1) - a))"))])), t6850), t6851), @realanalysis.real_diff_tac), t6852), t6853), t6856])
  let t6849 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6846 = @term_syntax.parse_term("(r : Real)")
  let t6847 = @term_syntax.parse_term("(a : Real) * (r : Real)")
  let t6848 = @term_syntax.parse_term("(t : Real) => (k : Real) * ((pow((r : Real), 2) - pow(t, 2)) / real_of_num(2))")
  let t6858 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => (k : Real) / real_of_num(2) * (pow((r : Real), 2) * t - pow(t, 3) / real_of_num(3))"), t6848, t6847, t6846]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS"))), t6849), @tactics.ants_tac), t6857)
  let t6845 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LE_RDIV_EQ")]))
  let t6844 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE2"))
  let t6843 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_POW"), @equal.gsym(@real.thm("REAL_POW_MUL"))]))
  let t6842 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((r : Real) - (t : Real) <= t * ((a : Real) - real_of_num(1))) == (r <= t * a)"))]))
  let t6841 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POW_2"), @real.thm("REAL_POW_MUL"), @realax.thm("REAL_LE_MUL"), @real.thm("SQRT_POS_LT"), @real.thm("REAL_LT_MUL"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("SQRT_POS_LE")]))
  let t6840 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t6839 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t6838 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE2_REV"))
  let t6837 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POW_2")]))
  let t6836 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_SQUARE_ABS")), @realarith.thm("REAL_SUB_LE")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t6835 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= pow((r : Real), 2) - pow((t : Real), 2)"), x6832 => @tactics.assume_tac(x6832))
  let t6831 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) && pow(a, 2) == (x : Real) → x / real_of_num(2) == pow(min(a, b), 2) / real_of_num(2)")))
  let t6829 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6828 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) * (r : Real)"))
  let t6830 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t6828), t6829), @tactics.all_tac])
  let t6827 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (t : Real)"), x6824 => @tactics.assume_tac(x6824))
  let t6823 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t6859 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t6823), @tactics.strip_tac), @tactics.ap_term_tac), t6827), t6830), t6831), t6835), t6836), t6837), t6838), t6839), t6840), t6841), t6842), t6843), t6844), t6845), @calc_rat.asm_real_arith_tac), t6858])
  let t6822 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => (k : Real) * ((pow((r : Real), 2) - pow(t, 2)) / real_of_num(2))"))
  let t6860 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ")), t6822), @tactics.conj_tac), t6859)
  let t6817 = @tactics.conv_tac(@calc_rat.real_field)
  let t6816 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (a : Real)"))
  let t6818 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t6816), t6817)
  let t6815 = @tactics.conv_tac(@calc_rat.real_ring)
  let t6814 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6813 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6819 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t6813), @realanalysis.real_diff_tac), t6814), t6815), t6818])
  let t6812 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6809 = @term_syntax.parse_term("(a : Real) * (r : Real)")
  let t6810 = @term_syntax.parse_term("real_of_num(0)")
  let t6811 = @term_syntax.parse_term("(t : Real) => (k : Real) * (pow(t, 2) * ((inv(pow((a : Real), 2)) - real_of_num(1)) / real_of_num(2)))")
  let t6820 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => (k : Real) / real_of_num(6) * ((inv(pow((a : Real), 2)) - real_of_num(1)) * pow(t, 3))"), t6811, t6810, t6809]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS"))), t6812), @tactics.ants_tac), t6819)
  let t6807 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_MUL"), @real.thm("SQRT_POW_2"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE")])), @calc_rat.real_arith_tac)
  let t6805 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POS_LE"), @real.thm("REAL_POW_MUL"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6804 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_POW_2"), @realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6802 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (x : Real) → real_of_num(0) <= a → real_of_num(0) <= x")))
  let t6806 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x6803 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6802(x6803))
  }), t6804), t6805])
  let t6801 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= pow((r : Real), 2) - pow((t : Real), 2)"), x6798 => @tactics.assume_tac(x6798))
  let t6797 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t6796 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t6808 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE2_REV")), t6796), t6797), t6801), t6806), t6807])
  let t6795 = @tactics.subgoal_then(@term_syntax.parse_term("(t : Real) * sqrt(inv(pow((a : Real), 2)) - real_of_num(1)) <= sqrt(pow((r : Real), 2) - pow(t, 2))"), fn(x6793 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x6793
    @simp.simp_tac(@list.List([th_2, @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → min(b, a) == a"))]))
  })
  let t6791 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE2"))
  let t6790 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_MUL"))]))
  let t6789 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_POW_LT")]))
  let t6792 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((t : Real) * ((a : Real) - real_of_num(1)) <= (r : Real) - t) == (t * a <= r)"))])), t6789), t6790), t6791), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t6788 = @tactics.subgoal_then(@term_syntax.parse_term("pow((t : Real), 2) * (inv(pow((a : Real), 2)) - real_of_num(1)) <= pow((r : Real), 2) - pow(t, 2)"), x6785 => @tactics.assume_tac(x6785))
  let t6784 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t6821 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t6784), @tactics.strip_tac), @tactics.ap_term_tac), t6788), t6792), t6795), t6808), t6820])
  let t6783 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => (k : Real) * (pow(t, 2) * ((inv(pow((a : Real), 2)) - real_of_num(1)) / real_of_num(2)))"))
  let t6861 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ")), t6783), @tactics.conj_tac), t6821), t6860])
  let t6782 = @simp.abbrev_tac(@term_syntax.parse_term("(k : Real) == Arg(dropout(3, (w2 : Cart[Real, 3])) / dropout(3, (w1 : Cart[Real, 3])))"))
  let t6781 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_SUB_LE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6780 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * (r : Real) <= r) == (real_of_num(0) <= r * (real_of_num(1) - a))"))]))
  let t6779 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) * (r : Real)"))
  let t6778 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_COMBINE"))
  let t6777 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (a : Real)) * ((az : Real) / real_of_num(3) * pow((r : Real), 3)) == az / real_of_num(6) * ((inv(pow(a, 2)) - real_of_num(1)) * pow(a * r, 3)) + (az * (real_of_num(1) / real_of_num(3) * ((real_of_num(1) - a) * pow(r, 3))) - az / real_of_num(6) * ((inv(pow(a, 2)) - real_of_num(1)) * pow(a * r, 3)))"))]))
  let t6776 = @simp.asm_simp_tac(@list.List([thm_store.get("AZIM_ARG"), thm_store.get("COLLINEAR_BASIS_3")]))
  let t6775 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), @vectors.thm("DOT_3"), @vectors.thm("VECTOR_3"), @vectors.thm("DOT_2")]))
  let t6774 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_OPEN_INTERVAL")]))
  let t6773 = @simp.rewrite_tac(@list.List([@equal.gsym(@misc.thm("IN_REAL_INTERVAL")), @realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t6772 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_MIN"), @real.thm("SQRT_POS_LE"), @realarith.thm("REAL_LT_IMP_LE"), @realax.thm("REAL_LE_MUL"), @real.thm("REAL_POW_LE2"), @calc_num.thm("ARITH"), @realarith.thm("REAL_SUB_LE"), @real.thm("REAL_LT_MUL"), @real.thm("SQRT_POS_LT")]))
  let t6771 = @simp.rewrite_tac(@list.List([@class.thm("COND_ID")]))
  let t6770 = @simp.asm_simp_tac(@list.List([@simp.rewrite_rule(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE")]))(thm_store.get("HAS_MEASURE_OPEN_SECTOR_LT_GEN"))]))
  let t6769 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("COLLINEAR_BASIS_3")])))
  let t6768 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @topology.thm("IN_BALL_0"), @sets.thm("IN_ELIM_THM")]))
  let t6767 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_EMPTY"), @measure.thm("MEASURABLE_EMPTY"), @measure.thm("MEASURE_EMPTY")]))
  let t6766 = @simp.gen_rewrite_tac(fn(x6765 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6761 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x6757 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x6751 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s6752 = @equal.rand_conv(x6751)
          fn(x6753 : @kernel.Term) -> @kernel.Thm raise {
            s6752(x6753)
          }
        })((fn(x6754 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s6755 = @equal.rator_conv(x6754)
          fn(x6756 : @kernel.Term) -> @kernel.Thm raise {
            s6755(x6756)
          }
        })(x6757))
      })((fn(x6758 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6759 = @equal.land_conv(x6758)
        fn(x6760 : @kernel.Term) -> @kernel.Thm raise {
          s6759(x6760)
        }
      })(x6761))
    })((fn(x6762 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6763 = @equal.top_depth_conv(x6762)
      fn(x6764 : @kernel.Term) -> @kernel.Thm raise {
        s6763(x6764)
      }
    })(x6765))
  }, @list.List([@class.thm("COND_RATOR"), @class.thm("COND_RAND")]))
  let t6750 = @simp.gen_rewrite_tac(fn(x6749 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6743 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6744 = @equal.land_conv(x6743)
      fn(x6745 : @kernel.Term) -> @kernel.Thm raise {
        s6744(x6745)
      }
    })((fn(x6746 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6747 = @equal.top_depth_conv(x6746)
      fn(x6748 : @kernel.Term) -> @kernel.Thm raise {
        s6747(x6748)
      }
    })(x6749))
  }, @list.List([@class.thm("COND_RATOR"), @class.thm("COND_RAND")]))
  let t6741 = @tactics.conv_tac(@calc_rat.real_field)
  let t6740 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (a : Real)"))
  let t6739 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + ((b : Real) + (c : Real)) < (d : Real)) == (a + b < d - c)"))]))
  let t6738 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_2"), @vectors.thm("DOT_3"), @vectors.thm("VECTOR_3")]))
  let t6737 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("SQRT_POS_LT"), @real.thm("REAL_LT_MUL"), @realarith.thm("REAL_SUB_LT"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_POW_MUL")]))
  let t6735 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t6736 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LT2")), t6735), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t6734 = @tactics.subgoal_then(@term_syntax.parse_term("pow((t : Real), 2) < pow((r : Real), 2)"), x6731 => @tactics.assume_tac(x6731))
  let t6730 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (r : Real)"), x6727 => @tactics.assume_tac(x6727))
  let t6726 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LT_SQUARE")]))
  let t6725 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ"))]))
  let t6724 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL_0"), @real.thm("REAL_LT_MIN")]))
  let t6722 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t6721 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_POW_2")]))
  let t6720 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(r : Real) <= (t : Real) && real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) → !(a + (b + t) < r)")))
  let t6719 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_3"), @vectors.thm("VECTOR_3")]))
  let t6718 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LT_SQUARE"), @class.thm("DE_MORGAN_THM")]))
  let t6723 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY"), @class.thm("DE_MORGAN_THM")])), @tactics.disj1_tac), t6718), @tactics.disj2_tac), t6719), t6720), t6721), t6722), @calc_rat.asm_real_arith_tac)])
  let t6717 = @simp.asm_rewrite_tac(@list.List([]))
  let t6716 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) < (r : Real)"))
  let t6714 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @vectors.thm("NORM_POS_LE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6711 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) < (t : Real)) → real_of_num(0) <= (a : Real) → !(a < t)")))
  let t6713 = @tactics.first_x_assum(fn(x6712 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6711(x6712))
  })
  let t6715 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY"), @class.thm("DE_MORGAN_THM")])), @tactics.disj2_tac), t6713), t6714)])
  let t6710 = @simp.asm_rewrite_tac(@list.List([]))
  let t6709 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (t : Real)"))
  let t6708 = @simp.simp_tac(@list.List([thm_store.get("SLICE_123"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @sets.thm("IN_ELIM_THM"), @vectors.thm("VECTOR_3"), @vectors.thm("DOT_3"), @equal.gsym(@vectors.thm("DOT_2"))]))
  let t6706 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t6707 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : Real)"), t6706]))
  let t6742 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")])), t6707), t6708), t6709), t6710), t6715), t6716), t6717), t6723), t6724), t6725), t6726), t6730), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t6734), t6736), t6737), t6738), t6739), @tactics.binop_tac), @tactics.ap_term_tac), t6740), t6741), @tactics.all_tac])
  let t6705 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, (slice : (Num, Real, (Cart[Real, 3]) -> Bool, Cart[Real, 2]) -> Bool)(3, t, {(y : Cart[Real, 3]) | (norm : (Cart[Real, 3]) -> Real)(y) < (r : Real) && (norm : (Cart[Real, 3]) -> Real)(y) * (a : Real) < (op_dollar : (Cart[Real, 3], Num) -> Real)(y, 3)}) == (if real_of_num(0) < t && t < r { (ball : ((Cart[Real, 2], Real), Cart[Real, 2]) -> Bool)(((vec : (Num) -> Cart[Real, 2])(0), min(sqrt(pow(r, 2) - pow(t, 2)), t * sqrt(inv(pow(a, 2)) - real_of_num(1))))) } else { ({} : (Cart[Real, 2]) -> Bool) })"), fn(x6703 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x6703
    @simp.asm_simp_tac(@list.List([th_1, thm_store.get("SLICE_SPECIAL_WEDGE")]))
  })
  let t6701 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_1_LT"), @realarith.thm("REAL_LT_IMP_LE"), @calc_num.thm("ARITH"), @real.thm("REAL_POW_LT")]))
  let t6700 = @tactics.match_mp_tac(@real.thm("REAL_INV_1_LT"))
  let t6702 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LT")])), t6700), t6701), @tactics.all_tac])
  let t6699 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv(pow((a : Real), 2)) - real_of_num(1)"), x6696 => @tactics.assume_tac(x6696))
  let t6694 = @kernel.assume_rule(@term_syntax.parse_term("!((b : Real) == real_of_num(0))"))
  let t6695 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@drule.match_mp(thm_store.get("COLLINEAR_SPECIAL_SCALE"))(t6694)])))
  let t6693 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LMUL_EQ"), @realanalysis.thm("SLICE_INTER"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6692 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && IN(x, (s : (_) -> Bool))} == INTER({(x : _) | P(x)}, s)"))]))
  let t6691 = @simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_SPECIAL_SCALE"), thm_store.get("AZIM_SPECIAL_SCALE")]))
  let t6690 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real)"), x6687 => @tactics.assume_tac(x6687))
  let t6686 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6685 = @tactics.exists_tac(@term_syntax.parse_term("3"))
  let t6683 = @term_syntax.parse_type("M")
  let t6684 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("2"), t6683)]), @realanalysis.thm("FUBINI_SIMPLE_ALT")))
  let t6681 = @tactics.rule_assum_tac(@simp.once_rewrite_rule(@list.List([@realarith.thm("REAL_NOT_LT")])))
  let t6680 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY_GSPEC"), @measure.thm("MEASURE_EMPTY"), @measure.thm("MEASURABLE_EMPTY"), @topology.thm("BOUNDED_EMPTY"), @convex.thm("CONVEX_EMPTY")]))
  let t6682 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("(r : Real) < real_of_num(0) → !(norm((x : Cart[Real, _])) < r)"))])), t6680), t6681])
  let t6679 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @real.thm("REAL_LT_IMP_NZ")]))
  let t6678 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @calc_int.thm("REAL_MUL_LZERO"), @topology.thm("IN_BALL_0"), @sets.thm("IN_ELIM_THM")]))
  let t6677 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_POW_LT"), @real.thm("REAL_LT_RDIV_EQ")]))
  let t6676 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @vectors.thm("NORM_LT_SQUARE")]))
  let t6675 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @real.thm("REAL_LT_LMUL_EQ"), @real.thm("REAL_LT_MUL_EQ"), @vectors.thm("NORM_POS_LT")]))
  let t6674 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_abs"), @realarith.thm("REAL_MUL_RID")]))
  let t6673 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) * ((x : Real) * (a : Real)) == x * (n * a)"))]))
  let t6672 = @simp.simp_tac(@list.List([@vectors.thm("DOT_RMUL"), @vectors.thm("NORM_MUL"), @vectors.thm("REAL_ABS_NORM"), @vectors.thm("DOT_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @vectors.thm("NORM_BASIS")]))
  let t6671 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@real.thm("REAL_NOT_LE")])))
  let t6669 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_POS"), @real.thm("REAL_ABS_POS"), @vectors.thm("COMPONENT_LE_NORM"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6668 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t6667 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t6666 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t6665 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * (y : Real) <= (n : Real) * (b * real_of_num(1) * (a : Real))) == (b * (real_of_num(1) * y) <= b * (a * n))"))]))
  let t6664 = @simp.simp_tac(@list.List([@vectors.thm("DOT_RMUL"), @vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_MUL"), @vectors.thm("DOT_BASIS"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6663 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t6662 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 3])"))
  let t6661 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT")]))
  let t6670 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ y : Cart[Real, 3], !((norm : (Cart[Real, 3]) -> Real)(y) * ((norm : (Cart[Real, 3]) -> Real)((op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])((b : Real), (basis : (Num) -> Cart[Real, 3])(3))) * (a : Real)) < (dot : (Cart[Real, 3], Cart[Real, 3]) -> Real)(y, (op_pct : (Real, Cart[Real, 3]) -> Cart[Real, 3])(b, (basis : (Num) -> Cart[Real, 3])(3))))"), fn(x6659 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6659
    @simp.rewrite_tac(@list.List([th, @sets.thm("EMPTY_GSPEC"), @sets.thm("INTER_EMPTY"), @measure.thm("MEASURE_EMPTY"), @measure.thm("MEASURABLE_EMPTY"), @topology.thm("BOUNDED_EMPTY"), @convex.thm("CONVEX_EMPTY")]))
  }), t6661), t6662), t6663), t6664), t6665), t6666), t6667), t6668), t6669), @tactics.all_tac])
  let t6658 = @simp.asm_rewrite_tac(@list.List([]))
  let t6657 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(1) <= (a : Real)"))
  let t6656 = @tactics.repeat_tac(@tactics.gen_tac)
  let t6655 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0")]))
  let t6654 = @simp.simp_tac(@list.List([thm_store.get("COLLINEAR_SPECIAL_SCALE"), thm_store.get("WEDGE_SPECIAL_SCALE")]))
  let t6653 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO")]))
  let t6652 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) == real_of_num(0)"))
  let t6651 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Real)"))
  let t6649 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t6648 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("DIST_0"), @realax.thm("real_gt")]))
  let t6647 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])"))
  let t6646 = @tactics.pop_assum_list(fn(x6645 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6644 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x6644))(x6645))
  })
  let t6640 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t6638 = @equal.gsym(@topology.thm("ball"))
  let t6639 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(thm_store.get("normball")), t6638]))
  let t6637 = @simp.rewrite_tac(@list.List([thm_store.get("conic_cap"), thm_store.get("rcone_gt"), thm_store.get("rconesgn"), @sets.thm("IN_ELIM_THM")]))
  let t6634 = @simp.asm_simp_tac(@list.List([thm_store.get("VOLUME_CONIC_CAP_STRONG"), thm_store.get("OPEN_WEDGE")]))
  let t6635 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MEASURABLE_BOUNDED_INTER_OPEN")), t6634)
  let t6633 = @simp.asm_simp_tac(@list.List([thm_store.get("VOLUME_CONIC_CAP_STRONG")]))
  let t6636 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("BOUNDED_INTER")), t6633), t6635, @tactics.all_tac])
  let t6632 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6631 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) && (a && b → (c : Bool)) → a && b && c")))
  let t6630 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_2"), @sets.thm("INSERT_AC")])), @tactics.strip_tac])
  let t6629 = @class.asm_cases_tac(@term_syntax.parse_term("(v1 : Cart[Real, 3]) == (v0 : Cart[Real, 3])"))
  let t6862 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6629), t6630), t6631), t6632), t6636), t6637), t6639), t6640), t6646), t6647), t6648), (x6650 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t6649, x6650)), t6651), t6652), t6653), t6654), t6655), @tactics.disch_tac), t6656), @tactics.strip_tac), t6657), t6658), t6670), t6671), t6672), t6673), t6674), t6675), t6676), t6677), t6678), t6679), @class.cond_cases_tac), t6682), @tactics.strip_tac), t6684), t6685), t6686), t6690), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t6691), t6692), t6693), t6695), t6699), t6702), t6705), t6742), t6750), t6766), t6767), t6768), t6769), t6770), t6771), t6772), t6773), t6774), t6775), t6776), t6777), t6778), t6779), t6780), t6781), t6782), @tactics.conj_tac), t6861)
  thm_store.set("VOLUME_CONIC_CAP_WEDGE_WEAK", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, real_of_num(0) < a && !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) → bounded(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) && measurable(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) && measure(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) == (if real_of_num(1) <= a || r < real_of_num(0) { real_of_num(0) } else { azim(v0, v1, w1, w2) / real_of_num(3) * ((real_of_num(1) - a) * pow(r, 3)) })"), t6862))
}

///|
/// BOUNDED_CONIC_CAP_WEDGE
fn step_320() -> Unit raise {
  let t6866 = @sets.set_tac(@list.List([]))
  let t6865 = @simp.rewrite_tac(@list.List([thm_store.get("BOUNDED_CONIC_CAP")]))
  let t6864 = @tactics.exists_tac(@term_syntax.parse_term("conic_cap((v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (r : Real), (a : Real))"))
  let t6863 = @tactics.match_mp_tac(@topology.thm("BOUNDED_SUBSET"))
  let t6867 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6863), t6864), t6865), t6866)
  thm_store.set("BOUNDED_CONIC_CAP_WEDGE", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, bounded(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2)))"), t6867))
}

///|
/// MEASURABLE_CONIC_CAP_WEDGE
fn step_321() -> Unit raise {
  let t6869 = @simp.rewrite_tac(@list.List([thm_store.get("BOUNDED_CONIC_CAP"), thm_store.get("MEASURABLE_CONIC_CAP"), thm_store.get("OPEN_WEDGE")]))
  let t6868 = @tactics.match_mp_tac(thm_store.get("MEASURABLE_BOUNDED_INTER_OPEN"))
  let t6870 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6868), t6869)
  thm_store.set("MEASURABLE_CONIC_CAP_WEDGE", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, measurable(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2)))"), t6870))
}

///|
/// VOLUME_CONIC_CAP_COMPL
fn step_322() -> Unit raise {
  let t6903 = @sets.set_tac(@list.List([]))
  let t6902 = @tactics.repeat_tac(@tactics.pop_assum(x6899 => @tactics.mp_tac(x6899)))
  let t6896 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@integration.thm("NEGLIGIBLE_SUBSET")))
  let t6898 = @tactics.first_x_assum(fn(x6897 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6896(x6897))
  })
  let t6895 = @simp.asm_rewrite_tac(@list.List([]))
  let t6894 = @tactics.match_mp_tac(@measure.thm("MEASURE_NEGLIGIBLE_SYMDIFF"))
  let t6892 = @tactics.disch_then(fn(x6891 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x6891))
  })
  let t6893 = @list.List([@meson.asm_meson_tac(@list.List([@measure.thm("MEASURABLE_LINEAR_IMAGE"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_LINEAR")])), t6892])
  let t6887 = @simp.asm_rewrite_tac(@list.List([@sets.thm("DISJOINT")]))
  let t6881 = @drule.part_match(fn(x6880 : @kernel.Term) -> @kernel.Term raise {
    @equal.rhs(@kernel.rand(x6880))
  }, @measure.thm("MEASURE_DISJOINT_UNION"))
  let t6876 = @list.List([@meson.asm_meson_tac(@list.List([@measure.thm("MEASURE_ORTHOGONAL_IMAGE_EQ")])), @tactics.all_tac])
  let t6875 = @tactics.exists_tac(@term_syntax.parse_term("measure((s : (Cart[Real, N]) -> Bool)) + measure((t' : (Cart[Real, N]) -> Bool))"))
  let t6874 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t6873 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6872 = @simp.asm_simp_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_SURJECTIVE")]))
  let t6871 = @class.asm_cases_tac(@term_syntax.parse_term("orthogonal_transformation((f : (Cart[Real, N]) -> Cart[Real, N]))"))
  let t6904 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6871), t6872), t6873), t6874), t6875), @tactics.conj_tac), t6876), fn(x6886 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x6885 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x6883 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x6882 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t6881(x6882))
        })(@equal.lhand(x6883))
      })((fn(x6884 : @tactics.Goal) -> @kernel.Term {
        x6884.1
      })(x6885))
    })(x6886)(x6886)
  }), t6887), @tactics.ants_tac), t6893), t6894), t6895), t6898), t6902), t6903)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, ∀ t' : (Cart[Real, N]) -> Bool, ∀ u : (Cart[Real, N]) -> Bool, measurable(s) && measurable(t) && measurable(u) && orthogonal_transformation(f) && SUBSET(s, u) && SUBSET(t', u) && INTER(s, t') == {} && negligible(DIFF(u, UNION(s, t'))) && ((∀ y : Cart[Real, N], ∃ x : Cart[Real, N], f(x) == y) → IMAGE(f, t) == t') → measure(s) + measure(t) == measure(u)"), t6904)
  let t6994 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("dropout"), @cart.thm("LAMBDA_BETA"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_3"), @vectors.thm("VECTOR_3")]))
  let t6993 = @tactics.subgoal_then(@term_syntax.parse_term("(dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, (vector : (List[Real]) -> Cart[Real, 3])([(op_dollar : (Cart[Real, 3], Num) -> Real)((x : Cart[Real, 3]), 1), (op_dollar : (Cart[Real, 3], Num) -> Real)(x, 2), -(op_dollar : (Cart[Real, 3], Num) -> Real)(x, 3)])) == (dropout : (Num, Cart[Real, 3]) -> Cart[Real, 2])(3, x)"), fn(x6991 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6991
    @simp.rewrite_tac(@list.List([th]))
  })
  let t6990 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t6989 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_BASIS_3"), thm_store.get("wedge"), thm_store.get("AZIM_ARG")]))
  let t6988 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (b' : Bool)) → (a && b) == (a && b')")))
  let t6987 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((n : Real) * (a : Real) > -(x : Real)) == (n * -a < x)"))]))
  let t6986 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ"), @vectors.thm("DOT_3"), @vectors.thm("VECTOR_3")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6985 = @tactics.subgoal_then(@term_syntax.parse_term("(norm : (Cart[Real, 3]) -> Real)((vector : (List[Real]) -> Cart[Real, 3])([(op_dollar : (Cart[Real, 3], Num) -> Real)((x : Cart[Real, 3]), 1), (op_dollar : (Cart[Real, 3], Num) -> Real)(x, 2), -(op_dollar : (Cart[Real, 3], Num) -> Real)(x, 3)])) == (norm : (Cart[Real, 3]) -> Real)(x)"), x6982 => @tactics.subst1_tac(x6982))
  let t6981 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 3])"))
  let t6980 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER"), @topology.thm("IN_BALL_0"), @sets.thm("IN_ELIM_THM"), @vectors.thm("VECTOR_3")]))
  let t6979 = @simp.asm_rewrite_tac(@list.List([]))
  let t6978 = @tactics.match_mp_tac(@sets.thm("SURJECTIVE_IMAGE_EQ"))
  let t6977 = @simp.rewrite_tac(@list.List([]))
  let t6975 = @simp.asm_rewrite_tac(@list.List([]))
  let t6974 = @tactics.disch_then(@tactics.conjuncts_then2(x6968 => @tactics.assume_tac(x6968), x6971 => @tactics.mp_tac(x6971)))
  let t6967 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INTER"), @sets.thm("IN_UNION")]))
  let t6966 = @simp.simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6965 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), thm_store.get("rcone_eq"), thm_store.get("rconesgn"), @vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0")]))
  let t6964 = @simp.simp_tac(@list.List([thm_store.get("NEGLIGIBLE_RCONE_EQ"), @vectors.thm("BASIS_NONZERO"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t6963 = @tactics.exists_tac(@term_syntax.parse_term("(rcone_eq : (Cart[Real, 3], Cart[Real, 3], Real, Cart[Real, 3]) -> Bool)((vec : (Num) -> Cart[Real, 3])(0), (basis : (Num) -> Cart[Real, 3])(3), (a : Real))"))
  let t6976 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET")), t6963), t6964), t6965), t6966), t6967), @tactics.gen_tac), t6974), t6975), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6961 = @meson.meson_tac(@list.List([@real.thm("REAL_LT_ANTISYM")]))
  let t6962 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_INTER"), @sets.thm("IN_ELIM_THM"), @realax.thm("real_gt")])), t6961), @tactics.all_tac])
  let t6960 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t6959 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t6957 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac), @tactics.ap_term_tac))
  let t6956 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), @vectors.thm("VECTOR_3"), @vectors.thm("vector_norm"), @vectors.thm("DOT_3"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t6958 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION"), @vectors.thm("linear")])), t6956), t6957), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6955 = @tactics.exists_tac(@term_syntax.parse_term("INTER(INTER(ball((vec(0), (r : Real))), {(x : Cart[Real, 3]) | norm(x) * (a : Real) > op_dollar(x, 3)}), wedge(vec(0), basis(3), (w1 : Cart[Real, 3]), (w2 : Cart[Real, 3])))"))
  let t6954 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, 3]) => (vector : (List[Real]) -> Cart[Real, 3])([(op_dollar : (Cart[Real, 3], Num) -> Real)(x, 1), (op_dollar : (Cart[Real, 3], Num) -> Real)(x, 2), -(op_dollar : (Cart[Real, 3], Num) -> Real)(x, 3)])"))
  let t6953 = @simp.simp_tac(@list.List([@vectors.thm("NORM_BASIS"), @vectors.thm("DOT_BASIS"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH"), @realax.thm("REAL_MUL_LID")]))
  let t6952 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MEASURABLE_BALL_WEDGE")]))
  let t6951 = @tactics.repeat_tac(@tactics.disch_tac)
  let t6950 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0"), @realax.thm("real_gt")]))
  let t6949 = @simp.rewrite_tac(@list.List([thm_store.get("conic_cap"), thm_store.get("rcone_gt"), thm_store.get("NORMBALL_BALL"), thm_store.get("rconesgn")]))
  let t6943 = @term_syntax.parse_term("-(a : Real)")
  let t6944 = @term_syntax.parse_term("(r : Real)")
  let t6945 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t6946 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t6947 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t6948 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t6947, t6946, t6945, t6944, t6943]), thm_store.get("MEASURABLE_CONIC_CAP_WEDGE")))
  let t6937 = @term_syntax.parse_term("(a : Real)")
  let t6938 = @term_syntax.parse_term("(r : Real)")
  let t6939 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t6940 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t6941 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t6942 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 3])(0)"), t6941, t6940, t6939, t6938, t6937]), thm_store.get("MEASURABLE_CONIC_CAP_WEDGE")))
  let t6936 = @tactics.match_mp_tac(lemma)
  let t6935 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LMUL_EQ"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (v1 : Real) → (n : Real) * (abs(v1) * (y : Real) * (a : Real)) == v1 * (n * (y * a))"))]))
  let t6934 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("DOT_RMUL")]))
  let t6933 = @tactics.repeat_tac(@tactics.disch_tac)
  let t6932 = @simp.asm_simp_tac(@list.List([thm_store.get("COLLINEAR_SPECIAL_SCALE")]))
  let t6930 = @term_syntax.parse_term("!collinear({vec(0), op_pct((v1 : Real), basis(3)), (w2 : Cart[Real, 3])})")
  let t6931 = @tactics.map_every(x6927 => @tactics.undisch_tac(x6927), @list.List([@term_syntax.parse_term("!collinear({vec(0), op_pct((v1 : Real), basis(3)), (w1 : Cart[Real, 3])})"), t6930]))
  let t6926 = @simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_SPECIAL_SCALE")]))
  let t6924 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_EMPTY"), @measure.thm("MEASURE_EMPTY")]))
  let t6925 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_DEGENERATE"), thm_store.get("AZIM_DEGENERATE")])), t6924), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6923 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({vec(0), op_pct((v1 : Real), basis(3)), (w2 : Cart[Real, 3])})"))
  let t6922 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6921 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("VOLUME_BALL_WEDGE"))]))
  let t6919 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_EMPTY"), @measure.thm("MEASURE_EMPTY")]))
  let t6920 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_DEGENERATE"), thm_store.get("AZIM_DEGENERATE")])), t6919), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6918 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({vec(0), op_pct((v1 : Real), basis(3)), (w1 : Cart[Real, 3])})"))
  let t6917 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6916 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("VOLUME_BALL_WEDGE"))]))
  let t6914 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_EMPTY"), @measure.thm("MEASURE_EMPTY")]))
  let t6915 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), thm_store.get("WEDGE_DEGENERATE"), thm_store.get("AZIM_DEGENERATE")])), t6914), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6913 = @simp.gen_rewrite_tac(fn(x6910 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6911 = @equal.land_conv(x6910)
    fn(x6912 : @kernel.Term) -> @kernel.Thm raise {
      s6911(x6912)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (x == real_of_num(0) || real_of_num(0) < x)"))]))
  let t6909 = @tactics.x_gen_tac(@term_syntax.parse_term("(v1 : Real)"))
  let t6907 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t6906 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DIST_0"), @realax.thm("real_gt")]))
  let t6905 = @determinants.geom_origin_tac(@term_syntax.parse_term("(v0 : Cart[Real, 3])"))
  let t6995 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("conic_cap"), thm_store.get("rcone_gt"), thm_store.get("NORMBALL_BALL"), thm_store.get("rconesgn")])), t6905), t6906), (x6908 : @tactics.Goal) => @determinants.geom_basis_multiple_tac(3L, t6907, x6908)), t6909), t6913), @tactics.strip_tac), t6915), t6916), t6917), t6918), t6920), t6921), t6922), t6923), t6925), t6926), t6931), t6932), t6933), t6934), t6935), t6936), t6942), t6948), t6949), t6950), t6951), t6952), t6953), t6954), t6955), @tactics.conj_tac), t6958), @tactics.conj_tac), t6959), @tactics.conj_tac), t6960), @tactics.conj_tac), t6962), @tactics.conj_tac), t6976), t6977), @tactics.disch_tac), t6978), t6979), t6980), t6981), t6985), t6986), t6987), t6988), @tactics.strip_tac), t6989), t6990), t6993), t6994)
  thm_store.set("VOLUME_CONIC_CAP_COMPL", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, real_of_num(0) <= r → measure(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) + measure(INTER(conic_cap(v0, v1, r, -a), wedge(v0, v1, w1, w2))) == azim(v0, v1, w1, w2) * (real_of_num(2) * (pow(r, 3) / real_of_num(3)))"), t6995))
}

///|
/// VOLUME_CONIC_CAP_WEDGE_MEDIUM
fn step_323() -> Unit raise {
  let t7015 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0")]))
  let t7010 = @term_syntax.parse_term("real_of_num(0)")
  let t7011 = @term_syntax.parse_term("(r : Real)")
  let t7012 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t7013 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t7014 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t7016 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t7014, t7013, t7012, t7011, t7010]), thm_store.get("VOLUME_CONIC_CAP_COMPL"))), t7015), @calc_rat.asm_real_arith_tac)
  let t7009 = @simp.rewrite_tac(@list.List([@topology.thm("BALL_EQ_EMPTY")]))
  let t7008 = @tactics.subgoal_then(@term_syntax.parse_term("ball(((v0 : Cart[Real, 3]), (r : Real))) == {}"), fn(x7006 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7006
    @simp.simp_tac(@list.List([th, @sets.thm("INTER_EMPTY"), @measure.thm("MEASURE_EMPTY")]))
  })
  let t7017 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("conic_cap"), thm_store.get("NORMBALL_BALL")])), t7008), t7009), @calc_rat.asm_real_arith_tac), t7016])
  let t7005 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t7004 = @simp.asm_rewrite_tac(@list.List([]))
  let t7002 = @simp.asm_rewrite_tac(@list.List([]))
  let t7001 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) == real_of_num(1)"))
  let t7000 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")]))
  let t7003 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("VOLUME_CONIC_CAP_WEDGE_WEAK")])), t7000), t7001), t7002), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t6997 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) → real_of_num(0) < a || a == real_of_num(0)")))
  let t6999 = @tactics.first_x_assum(fn(x6998 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.disj_cases_tac(t6997(x6998))
  })
  let t6996 = @tactics.repeat_tac(@tactics.strip_tac)
  let t7018 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("BOUNDED_CONIC_CAP_WEDGE"), thm_store.get("MEASURABLE_CONIC_CAP_WEDGE")])), t6996), t6999), t7003), t7004), t7005), @class.cond_cases_tac), t7017)
  thm_store.set("VOLUME_CONIC_CAP_WEDGE_MEDIUM", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, real_of_num(0) <= a && !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) → bounded(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) && measurable(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) && measure(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) == (if real_of_num(1) < abs(a) || r < real_of_num(0) { real_of_num(0) } else { azim(v0, v1, w1, w2) / real_of_num(3) * ((real_of_num(1) - a) * pow(r, 3)) })"), t7018))
}

///|
/// VOLUME_CONIC_CAP_WEDGE
fn step_324() -> Unit raise {
  let t7044 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(1) < -(a : Real)) → max(a, -real_of_num(1)) == a"))])), @calc_rat.real_arith_tac)
  let t7045 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) < -(a : Real) → max(a, -real_of_num(1)) == -real_of_num(1)"))])), @calc_rat.real_arith_tac), t7044])
  let t7043 = @simp.asm_rewrite_tac(@list.List([]))
  let t7042 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) <= (a : Real)) → !(real_of_num(1) < a) && abs(a) == -a"))]))
  let t7041 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT")), @calc_int.thm("REAL_ABS_NEG")]))
  let t7039 = @simp.rewrite_tac(@list.List([@topology.thm("BALL_EQ_EMPTY")]))
  let t7038 = @tactics.subgoal_then(@term_syntax.parse_term("ball(((v0 : Cart[Real, 3]), (r : Real))) == {}"), fn(x7036 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7036
    @simp.simp_tac(@list.List([th, @sets.thm("INTER_EMPTY"), @measure.thm("MEASURE_EMPTY")]))
  })
  let t7040 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("conic_cap"), thm_store.get("NORMBALL_BALL")])), t7038), t7039), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t7035 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Real) < real_of_num(0)"))
  let t7029 = @term_syntax.parse_term("(a : Real)")
  let t7030 = @term_syntax.parse_term("(r : Real)")
  let t7031 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t7032 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t7033 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t7034 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t7033, t7032, t7031, t7030, t7029]), thm_store.get("VOLUME_CONIC_CAP_COMPL")))
  let t7028 = @simp.asm_rewrite_tac(@list.List([]))
  let t7022 = @term_syntax.parse_term("-(a : Real)")
  let t7023 = @term_syntax.parse_term("(r : Real)")
  let t7024 = @term_syntax.parse_term("(w2 : Cart[Real, 3])")
  let t7025 = @term_syntax.parse_term("(w1 : Cart[Real, 3])")
  let t7026 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t7027 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t7026, t7025, t7024, t7023, t7022]), thm_store.get("VOLUME_CONIC_CAP_WEDGE_MEDIUM")))
  let t7021 = @simp.asm_simp_tac(@list.List([thm_store.get("VOLUME_CONIC_CAP_WEDGE_MEDIUM"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) → abs(a) == a && max(a, -real_of_num(1)) == a"))]))
  let t7020 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (a : Real)"))
  let t7019 = @tactics.repeat_tac(@tactics.strip_tac)
  let t7046 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("BOUNDED_CONIC_CAP_WEDGE"), thm_store.get("MEASURABLE_CONIC_CAP_WEDGE")])), t7019), t7020), t7021), t7027), t7028), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), @tactics.strip_tac), t7034), t7035), t7040), t7041), t7042), @class.cond_cases_tac), t7043), t7045)
  thm_store.set("VOLUME_CONIC_CAP_WEDGE", @tactics.prove(@term_syntax.parse_term("∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ w1 : Cart[Real, 3], ∀ w2 : Cart[Real, 3], ∀ r : Real, ∀ a : Real, !collinear({v0, v1, w1}) && !collinear({v0, v1, w2}) → bounded(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) && measurable(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) && measure(INTER(conic_cap(v0, v1, r, a), wedge(v0, v1, w1, w2))) == (if real_of_num(1) < a || r < real_of_num(0) { real_of_num(0) } else { azim(v0, v1, w1, w2) / real_of_num(3) * ((real_of_num(1) - max(a, -real_of_num(1))) * pow(r, 3)) })"), t7046))
}

///|
/// cone
fn step_325() -> Unit raise {
  thm_store.set("cone", @pair.new_definition(@term_syntax.parse_term("(cone : (Cart[Real, A], (Cart[Real, A]) -> Bool, Cart[Real, A]) -> Bool)((v : Cart[Real, A]), (S : (Cart[Real, A]) -> Bool)) == affsign(sgn_ge, {v}, S)")))
}

///|
/// cone0
fn step_326() -> Unit raise {
  thm_store.set("cone0", @pair.new_definition(@term_syntax.parse_term("(cone0 : (Cart[Real, A], (Cart[Real, A]) -> Bool, Cart[Real, A]) -> Bool)((v : Cart[Real, A]), (S : (Cart[Real, A]) -> Bool)) == affsign(sgn_gt, {v}, S)")))
}

///|
/// solid_triangle
fn step_327() -> Unit raise {
  thm_store.set("solid_triangle", @pair.new_definition(@term_syntax.parse_term("(solid_triangle : (Cart[Real, _], (Cart[Real, _]) -> Bool, Real, Cart[Real, _]) -> Bool)((v0 : Cart[Real, _]), (S : (Cart[Real, _]) -> Bool), (r : Real)) == INTER(normball(v0, r), cone0(v0, S))")))
}

///|
/// rect
fn step_328() -> Unit raise {
  thm_store.set("rect", @pair.new_definition(@term_syntax.parse_term("(rect : (Cart[Real, 3], Cart[Real, 3], Cart[Real, 3]) -> Bool)((a : Cart[Real, 3]), (b : Cart[Real, 3])) == {(v : Cart[Real, 3]) | ∀ i : Num, op_dollar(a, i) < op_dollar(v, i) && op_dollar(v, i) < op_dollar(b, i)}")))
}

///|
/// RECT_INTERVAL
fn step_329() -> Unit raise {
  let t7047 = @meson.meson_tac(@list.List([@cart.thm("FINITE_INDEX_INRANGE")]))
  let t7048 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("rect"), @sets.thm("EXTENSION"), @vectors.thm("IN_INTERVAL"), @sets.thm("IN_ELIM_THM")])), t7047)
  thm_store.set("RECT_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 3], ∀ b : Cart[Real, 3], rect(a, b) == interval((a, b))"), t7048))
}

///|
/// RCONE_GE_GT
fn step_330() -> Unit raise {
  let t7049 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @sets.thm("EXTENSION"), @sets.thm("IN_UNION"), @vectors.thm("NORM_SUB"), @sets.thm("IN_ELIM_THM")]))
  let t7050 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("rcone_ge"), thm_store.get("rcone_gt"), thm_store.get("rconesgn")])), t7049), @calc_rat.real_arith_tac)
  thm_store.set("RCONE_GE_GT", @tactics.prove(@term_syntax.parse_term("rcone_ge((z : Cart[Real, _]), (w : Cart[Real, _]), (h : Real)) == UNION(rcone_gt(z, w, h), {(x : Cart[Real, _]) | dot(vector_sub(x, z), vector_sub(w, z)) == real_mul(vector_norm(vector_sub(x, z)), real_mul(vector_norm(vector_sub(w, z)), h))})"), t7050))
}

///|
/// RCONE_GT_GE
fn step_331() -> Unit raise {
  let t7051 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @sets.thm("EXTENSION"), @sets.thm("IN_DIFF"), @vectors.thm("NORM_SUB"), @sets.thm("IN_ELIM_THM")]))
  let t7052 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("rcone_ge"), thm_store.get("rcone_gt"), thm_store.get("rconesgn")])), t7051), @calc_rat.real_arith_tac)
  thm_store.set("RCONE_GT_GE", @tactics.prove(@term_syntax.parse_term("rcone_gt((z : Cart[Real, _]), (w : Cart[Real, _]), (h : Real)) == DIFF(rcone_ge(z, w, h), {(x : Cart[Real, _]) | dot(vector_sub(x, z), vector_sub(w, z)) == real_mul(vector_norm(vector_sub(x, z)), real_mul(vector_norm(vector_sub(w, z)), h))})"), t7052))
}

///|
/// Multivariate/flyspeck.ml:6599
fn step_332() -> Unit raise {
  @preterm.override_interface("NULLSET", @term_syntax.parse_term("(negligible : ((Cart[Real, 3]) -> Bool) -> Bool)"))
}

///|
/// Multivariate/flyspeck.ml:6600
fn step_333() -> Unit raise {
  @preterm.override_interface("vol", @term_syntax.parse_term("(measure : ((Cart[Real, 3]) -> Bool) -> Real)"))
}

///|
/// is_sphere
fn step_334() -> Unit raise {
  thm_store.set("is_sphere", @pair.new_definition(@term_syntax.parse_term("(is_sphere : ((Cart[Real, 3]) -> Bool) -> Bool)((x : (Cart[Real, 3]) -> Bool)) == (∃ v : Cart[Real, 3], ∃ r : Real, r > real_of_num(0) && x == {(w : Cart[Real, 3]) | norm(w - v) == r})")))
}

///|
/// c_cone
fn step_335() -> Unit raise {
  thm_store.set("c_cone", @pair.new_definition(@term_syntax.parse_term("(c_cone : ((Cart[Real, 3], Cart[Real, 3], Real), Cart[Real, 3]) -> Bool)(((v : Cart[Real, 3]), (w : Cart[Real, 3]), (r : Real))) == {(x : Cart[Real, 3]) | dot(x - v, w) == norm(x - v) * (norm(w) * r)}")))
}

///|
/// circular_cone
fn step_336() -> Unit raise {
  thm_store.set("circular_cone", @pair.new_definition(@term_syntax.parse_term("(circular_cone : ((Cart[Real, 3]) -> Bool) -> Bool)((V : (Cart[Real, 3]) -> Bool)) == op_q(GABS((f : ((Cart[Real, 3], Cart[Real, 3])) -> Bool) => ∀ v : Cart[Real, 3], ∀ w : Cart[Real, 3], GEQ(f((v, w)), ∃ r : Real, !(w == vec(0)) && V == c_cone((v, w, r)))))")))
}

///|
/// NULLSET_RULES
fn step_337() -> Unit raise {
  let t7078 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((w : Cart[Real, N]) + (v : Cart[Real, N]) == v) == (w == vec(0))"))]))
  let t7077 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.vector_arith(@term_syntax.parse_term("(w : Cart[Real, N]) + (v : Cart[Real, N]) - v == w"))]))
  let t7076 = @simp.asm_rewrite_tac(@list.List([thm_store.get("rcone_eq"), thm_store.get("rconesgn")]))
  let t7073 = @term_syntax.parse_term("(r : Real)")
  let t7074 = @term_syntax.parse_term("(v : Cart[Real, 3])")
  let t7075 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(w : Cart[Real, 3]) + (v : Cart[Real, 3])"), t7074, t7073]), thm_store.get("NEGLIGIBLE_RCONE_EQ")))
  let t7072 = @simp.asm_rewrite_tac(@list.List([]))
  let t7071 = @simp.rewrite_tac(@list.List([@pair.thm("EXISTS_PAIRED_THM"), thm_store.get("c_cone")]))
  let t7069 = @simp.gen_rewrite_rule(fn(x7068 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x7068
  }, @list.List([thm_store.get("circular_cone")]))
  let t7079 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x7070 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t7069(x7070))
  }), t7071), @tactics.strip_tac), t7072), t7075), t7076), t7077), t7078)
  let t7064 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@topology.thm("sphere")]))(@measure.thm("NEGLIGIBLE_SPHERE"))]))
  let t7063 = @simp.once_rewrite_tac(@list.List([@vectors.thm("DIST_SYM")]))
  let t7062 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("dist"))]))
  let t7060 = @simp.gen_rewrite_rule(fn(x7059 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x7059
  }, @list.List([thm_store.get("is_sphere")]))
  let t7080 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x7061 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t7060(x7061))
  }), @tactics.strip_tac), t7062), t7063), t7064)
  let t7055 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t7054 = @simp.simp_tac(@list.List([thm_store.get("COPLANAR"), @cart.thm("DIMINDEX_3"), @calc_num.thm("ARITH")]))
  let t7081 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("COPLANAR_IMP_NEGLIGIBLE")), t7054), t7055), t7080, t7079])
  let t7053 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (Cart[Real, 3]) -> Bool)"))
  let t7082 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@integration.thm("NEGLIGIBLE_UNION")])), t7053), @tactics.strip_tac), t7081)
  thm_store.set("NULLSET_RULES", @tactics.prove(@term_syntax.parse_term("(∀ P : (Cart[Real, 3]) -> Bool, plane(P) || is_sphere(P) || circular_cone(P) → negligible(P)) && (∀ s : (Cart[Real, 3]) -> Bool, ∀ t : (Cart[Real, 3]) -> Bool, negligible(s) && negligible(t) → negligible(UNION(s, t)))"), t7082))
}

///|
/// primitive
fn step_338() -> Unit raise {
  thm_store.set("primitive", @pair.new_definition(@term_syntax.parse_term("(primitive : ((Cart[Real, 3]) -> Bool) -> Bool)((C : (Cart[Real, 3]) -> Bool)) == ((∃ v0 : Cart[Real, 3], ∃ v1 : Cart[Real, 3], ∃ v2 : Cart[Real, 3], ∃ v3 : Cart[Real, 3], ∃ r : Real, C == solid_triangle(v0, {v1, v2, v3}, r)) || (∃ v0 : Cart[Real, 3], ∃ v1 : Cart[Real, 3], ∃ v2 : Cart[Real, 3], ∃ v3 : Cart[Real, 3], C == conv0({v0, v1, v2, v3})) || (∃ v0 : Cart[Real, 3], ∃ v1 : Cart[Real, 3], ∃ v2 : Cart[Real, 3], ∃ v3 : Cart[Real, 3], ∃ h : Real, ∃ a : Real, real_of_num(0) < a && C == INTER(frustt(v0, v1, h, a), wedge(v0, v1, v2, v3))) || (∃ v0 : Cart[Real, 3], ∃ v1 : Cart[Real, 3], ∃ v2 : Cart[Real, 3], ∃ v3 : Cart[Real, 3], ∃ r : Real, ∃ c : Real, C == INTER(conic_cap(v0, v1, r, c), wedge(v0, v1, v2, v3))) || (∃ a : Cart[Real, 3], ∃ b : Cart[Real, 3], C == rect(a, b)) || (∃ t : Cart[Real, 3], ∃ r : Real, C == ellipsoid(t, r)) || (∃ v0 : Cart[Real, 3], ∃ v1 : Cart[Real, 3], ∃ v2 : Cart[Real, 3], ∃ v3 : Cart[Real, 3], ∃ r : Real, C == INTER(normball(v0, r), wedge(v0, v1, v2, v3))))")))
}

///|
/// MEASURABLE_RULES
fn step_339() -> Unit raise {
  let t7143 = @simp.simp_tac(@list.List([thm_store.get("MEASURABLE_BALL_WEDGE")]))
  let t7144 = @simp.simp_tac(@list.List([thm_store.get("MEASURABLE_ELLIPSOID")]))
  let t7145 = @simp.simp_tac(@list.List([@measure.thm("MEASURABLE_INTERVAL")]))
  let t7142 = @simp.rewrite_tac(@list.List([thm_store.get("MEASURABLE_CONIC_CAP"), thm_store.get("BOUNDED_CONIC_CAP"), thm_store.get("OPEN_WEDGE")]))
  let t7141 = @tactics.match_mp_tac(thm_store.get("MEASURABLE_BOUNDED_INTER_OPEN"))
  let t7140 = @simp.asm_rewrite_tac(@list.List([]))
  let t7146 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7140), t7141), t7142)
  let t7139 = @simp.asm_simp_tac(@list.List([thm_store.get("VOLUME_FRUSTT_WEDGE")]))
  let t7138 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_DEGENERATE"), @sets.thm("INTER_EMPTY"), @measure.thm("MEASURABLE_EMPTY")])), @tactics.all_tac])
  let t7137 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (v3 : Cart[Real, 3])})"))
  let t7136 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("WEDGE_DEGENERATE"), @sets.thm("INTER_EMPTY"), @measure.thm("MEASURABLE_EMPTY")])), @tactics.all_tac])
  let t7135 = @class.asm_cases_tac(@term_syntax.parse_term("collinear({(v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (v2 : Cart[Real, 3])})"))
  let t7134 = @tactics.disch_then(@tactics.conjuncts_then2(x7128 => @tactics.assume_tac(x7128), x7131 => @tactics.subst1_tac(x7131)))
  let t7123 = @term_syntax.parse_term("(a : Real)")
  let t7124 = @term_syntax.parse_term("(h : Real)")
  let t7125 = @term_syntax.parse_term("(v3 : Cart[Real, 3])")
  let t7126 = @term_syntax.parse_term("(v2 : Cart[Real, 3])")
  let t7127 = @term_syntax.parse_term("(v1 : Cart[Real, 3])")
  let t7147 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(v0 : Cart[Real, 3])"), t7127, t7126, t7125, t7124, t7123])), t7134), t7135), t7136), t7137), t7138), t7139)
  let t7122 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t7121 = @tactics.match_mp_tac(@topology.thm("FINITE_IMP_BOUNDED"))
  let t7120 = @tactics.match_mp_tac(thm_store.get("MEASURABLE_CONV0"))
  let t7119 = @simp.asm_rewrite_tac(@list.List([]))
  let t7148 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7119), t7120), t7121), t7122)
  let t7118 = @simp.rewrite_tac(@list.List([thm_store.get("MEASURABLE_BALL_AFF_GT")]))
  let t7117 = @simp.asm_rewrite_tac(@list.List([thm_store.get("solid_triangle"), thm_store.get("NORMBALL_BALL"), thm_store.get("cone0"), @equal.gsym(thm_store.get("aff_gt_def"))]))
  let t7149 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7117), t7118), t7148, t7147, t7146, t7145, t7144, t7143])
  let t7116 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t7115 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)(x7112 => @tactics.mp_tac(x7112)))
  let t7111 = @simp.rewrite_tac(@list.List([thm_store.get("NORMBALL_BALL"), thm_store.get("RECT_INTERVAL")]))
  let t7110 = @simp.rewrite_tac(@list.List([thm_store.get("primitive")]))
  let t7109 = @tactics.x_gen_tac(@term_syntax.parse_term("(C : (Cart[Real, 3]) -> Bool)"))
  let t7107 = @simp.simp_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("scale"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_3"), @vectors.thm("VECTOR_3"), @vectors.thm("FORALL_3")]))
  let t7106 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t7105 = @tactics.disch_then(fn(x7104 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@bool.conjunct1(x7104))
  })
  let t7100 = @simp.rewrite_tac(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE")]))
  let t7096 = @term_syntax.parse_term("(i : Num) => op_dollar((t : Cart[Real, 3]), i)")
  let t7099 = @tactics.disch_then(fn(x7098 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x7097 : @kernel.Thm) => @bool.spec(t7096, x7097))(x7098))
  })
  let t7090 = @drule.match_mp(@measure.thm("HAS_MEASURE_STRETCH"))
  let t7092 = @tactics.disch_then(fn(x7091 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t7090(x7091))
  })
  let t7086 = @simp.rewrite_tac(@list.List([@measure.thm("HAS_MEASURE_MEASURE")]))
  let t7085 = @term_syntax.parse_term("(t : Cart[Real, 3])")
  let t7108 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(X : (Cart[Real, 3]) -> Bool)"), t7085])), t7086), t7092), t7099), t7100), t7105), t7106), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t7107)])
  let t7084 = @simp.simp_tac(@list.List([@equal.gsym(@measure.thm("HAS_MEASURE_0")), @measure.thm("HAS_MEASURE_MEASURABLE_MEASURE")]))
  let t7083 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@class.thm("ETA_AX")]))(@measure.thm("MEASURABLE_TRANSLATION"))]))
  let t7150 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@measure.thm("MEASURABLE_UNION"), @measure.thm("MEASURABLE_INTER"), @measure.thm("MEASURABLE_DIFF")])), t7083), t7084), @tactics.conj_tac), t7108), t7109), t7110), t7111), t7115), t7116), t7149)
  thm_store.set("MEASURABLE_RULES", @tactics.prove(@term_syntax.parse_term("(∀ C : (Cart[Real, 3]) -> Bool, primitive(C) → measurable(C)) && (∀ Z : (Cart[Real, 3]) -> Bool, negligible(Z) → measurable(Z)) && (∀ X : (Cart[Real, 3]) -> Bool, ∀ t : Cart[Real, 3], measurable(X) → measurable(IMAGE(scale(t), X))) && (∀ X : (Cart[Real, _]) -> Bool, ∀ v : Cart[Real, _], measurable(X) → measurable(IMAGE(vector_add(v), X))) && (∀ s : (Cart[Real, 3]) -> Bool, ∀ t : (Cart[Real, 3]) -> Bool, measurable(s) && measurable(t) → measurable(UNION(s, t))) && (∀ s : (Cart[Real, 3]) -> Bool, ∀ t : (Cart[Real, 3]) -> Bool, measurable(s) && measurable(t) → measurable(INTER(s, t))) && (∀ s : (Cart[Real, 3]) -> Bool, ∀ t : (Cart[Real, 3]) -> Bool, measurable(s) && measurable(t) → measurable(DIFF(s, t)))"), t7150))
}

///|
/// vol_solid_triangle
fn step_340() -> Unit raise {
  thm_store.set("vol_solid_triangle", @pair.new_definition(@term_syntax.parse_term("(vol_solid_triangle : (Cart[Real, _], Cart[Real, _], Cart[Real, _], Cart[Real, _], Real) -> Real)((v0 : Cart[Real, _]), (v1 : Cart[Real, _]), (v2 : Cart[Real, _]), (v3 : Cart[Real, _]), (r : Real)) == LET((a123 : Real) => LET_END(LET((a231 : Real) => LET_END(LET((a312 : Real) => LET_END((a123 + (a231 + (a312 - pi))) * (pow(r, 3) / real_of_num(3))), dihV(v0, v3, v1, v2))), dihV(v0, v2, v3, v1))), dihV(v0, v1, v2, v3))")))
}

///|
/// vol_frustt_wedge
fn step_341() -> Unit raise {
  thm_store.set("vol_frustt_wedge", @pair.new_definition(@term_syntax.parse_term("(vol_frustt_wedge : (Cart[Real, 3], Cart[Real, 3], Cart[Real, 3], Cart[Real, 3], Real, Real) -> Real)((v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (v2 : Cart[Real, 3]), (v3 : Cart[Real, 3]), (h : Real), (a : Real)) == azim(v0, v1, v2, v3) * (pow(h, 3) * ((real_of_num(1) / (a * a) - real_of_num(1)) / real_of_num(6)))")))
}

///|
/// vol_conic_cap_wedge
fn step_342() -> Unit raise {
  thm_store.set("vol_conic_cap_wedge", @pair.new_definition(@term_syntax.parse_term("(vol_conic_cap_wedge : (Cart[Real, 3], Cart[Real, 3], Cart[Real, 3], Cart[Real, 3], Real, Real) -> Real)((v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (v2 : Cart[Real, 3]), (v3 : Cart[Real, 3]), (r : Real), (c : Real)) == azim(v0, v1, v2, v3) * ((real_of_num(1) - c) * (pow(r, 3) / real_of_num(3)))")))
}

///|
/// vol_conv
fn step_343() -> Unit raise {
  thm_store.set("vol_conv", @pair.new_definition(@term_syntax.parse_term("(vol_conv : (Cart[Real, _], Cart[Real, _], Cart[Real, _], Cart[Real, _]) -> Real)((v1 : Cart[Real, _]), (v2 : Cart[Real, _]), (v3 : Cart[Real, _]), (v4 : Cart[Real, _])) == LET((x12 : Real) => LET_END(LET((x13 : Real) => LET_END(LET((x14 : Real) => LET_END(LET((x23 : Real) => LET_END(LET((x24 : Real) => LET_END(LET((x34 : Real) => LET_END(sqrt(delta_x(x12, x13, x14, x34, x24, x23)) / real_of_num(12)), pow(distance((v3, v4)), 2))), pow(distance((v2, v4)), 2))), pow(distance((v2, v3)), 2))), pow(distance((v1, v4)), 2))), pow(distance((v1, v3)), 2))), pow(distance((v1, v2)), 2))")))
}

///|
/// vol_rect
fn step_344() -> Unit raise {
  thm_store.set("vol_rect", @pair.new_definition(@term_syntax.parse_term("(vol_rect : (Cart[Real, _], Cart[Real, _]) -> Real)((a : Cart[Real, _]), (b : Cart[Real, _])) == (if op_dollar(a, 1) < op_dollar(b, 1) && op_dollar(a, 2) < op_dollar(b, 2) && op_dollar(a, 3) < op_dollar(b, 3) { (op_dollar(b, 3) - op_dollar(a, 3)) * ((op_dollar(b, 2) - op_dollar(a, 2)) * (op_dollar(b, 1) - op_dollar(a, 1))) } else { real_of_num(0) })")))
}

///|
/// vol_ball_wedge
fn step_345() -> Unit raise {
  thm_store.set("vol_ball_wedge", @pair.new_definition(@term_syntax.parse_term("(vol_ball_wedge : (Cart[Real, 3], Cart[Real, 3], Cart[Real, 3], Cart[Real, 3], Real) -> Real)((v0 : Cart[Real, 3]), (v1 : Cart[Real, 3]), (v2 : Cart[Real, 3]), (v3 : Cart[Real, 3]), (r : Real)) == azim(v0, v1, v2, v3) * (real_of_num(2) * (pow(r, 3) / real_of_num(3)))")))
}

///|
/// SDIFF
fn step_346() -> Unit raise {
  thm_store.set("SDIFF", @pair.new_definition(@term_syntax.parse_term("(SDIFF : ((_) -> Bool, (_) -> Bool, _) -> Bool)((X : (_) -> Bool), (Y : (_) -> Bool)) == UNION(DIFF(X, Y), DIFF(Y, X))")))
}

///|
/// volume_props
fn step_347() -> Unit raise {
  let t7218 = @simp.simp_tac(@list.List([thm_store.get("VOLUME_BALL_WEDGE"), thm_store.get("NORMBALL_BALL"), thm_store.get("vol_ball_wedge")]))
  let t7217 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t7216 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @real.thm("REAL_SUB_REFL"), @class.thm("COND_ID")]))
  let t7215 = @class.asm_cases_tac(@term_syntax.parse_term("op_dollar((a : Cart[Real, 3]), 3) == op_dollar((b : Cart[Real, 3]), 3)"))
  let t7214 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @real.thm("REAL_SUB_REFL"), @class.thm("COND_ID")]))
  let t7213 = @class.asm_cases_tac(@term_syntax.parse_term("op_dollar((a : Cart[Real, 3]), 2) == op_dollar((b : Cart[Real, 3]), 2)"))
  let t7212 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @real.thm("REAL_SUB_REFL"), @class.thm("COND_ID")]))
  let t7211 = @class.asm_cases_tac(@term_syntax.parse_term("op_dollar((a : Cart[Real, 3]), 1) == op_dollar((b : Cart[Real, 3]), 1)"))
  let t7210 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")]))
  let t7208 = @term_syntax.parse_term("(b : Cart[Real, 3])")
  let t7209 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Cart[Real, 3])"), t7208]))
  let t7207 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3"), @determinants.thm("PRODUCT_3")]))
  let t7206 = @simp.rewrite_tac(@list.List([@integration.thm("CONTENT_CLOSED_INTERVAL_CASES")]))
  let t7219 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("vol_rect"), thm_store.get("RECT_INTERVAL"), @measure.thm("MEASURE_INTERVAL")])), t7206), t7207), t7209), t7210), t7211), t7212), t7213), t7214), t7215), t7216), t7217)
  let t7205 = @tactics.repeat_tac(@tactics.strip_tac)
  let t7204 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) <= (c : Real) → max(c, -real_of_num(1)) == c"))]))
  let t7203 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(c : Real) <= real_of_num(1) → !(real_of_num(1) < c)"))]))
  let t7202 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (r : Real) → !(r < real_of_num(0))"))]))
  let t7220 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("VOLUME_CONIC_CAP_WEDGE"), thm_store.get("vol_conic_cap_wedge")])), t7202), t7203), t7204), t7205), @calc_rat.real_arith_tac)
  let t7201 = @tactics.conv_tac(@calc_rat.real_field)
  let t7200 = @tactics.repeat_tac(@tactics.pop_assum(x7197 => @tactics.mp_tac(x7197)))
  let t7196 = @simp.asm_rewrite_tac(@list.List([]))
  let t7195 = @tactics.repeat_tac(@tactics.strip_tac)
  let t7194 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= real_of_num(1) → (real_of_num(1) <= a) == (a == real_of_num(1))"))]))
  let t7193 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (h : Real) → !(h < real_of_num(0))"))]))
  let t7221 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("VOLUME_FRUSTT_WEDGE"), thm_store.get("vol_frustt_wedge")])), t7193), t7194), t7195), @class.cond_cases_tac), t7196), t7200), t7201)
  let t7222 = @simp.rewrite_tac(@list.List([thm_store.get("vol_conv"), thm_store.get("VOLUME_OF_TETRAHEDRON")]))
  let t7192 = @simp.asm_rewrite_tac(@list.List([]))
  let t7191 = @tactics.match_mp_tac(thm_store.get("VOLUME_SOLID_TRIANGLE"))
  let t7190 = @simp.rewrite_tac(@list.List([thm_store.get("cone0"), @equal.gsym(thm_store.get("aff_gt_def"))]))
  let t7189 = @simp.rewrite_tac(@list.List([thm_store.get("solid_triangle"), thm_store.get("vol_solid_triangle"), thm_store.get("NORMBALL_BALL")]))
  let t7223 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7189), t7190), t7191), t7192)
  let t7224 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@class.thm("ETA_AX")]))(@measure.thm("MEASURE_TRANSLATION"))]))
  let t7188 = @simp.simp_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("scale"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_3"), @vectors.thm("VECTOR_3"), @vectors.thm("FORALL_3")]))
  let t7187 = @tactics.disch_then(fn(x7186 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x7186))
  })
  let t7182 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_3"), @determinants.thm("PRODUCT_3")]))
  let t7181 = @tactics.disch_then(fn(x7180 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@bool.conjunct2(x7180))
  })
  let t7176 = @simp.rewrite_tac(@list.List([@measure.thm("HAS_MEASURE_MEASURABLE_MEASURE")]))
  let t7172 = @term_syntax.parse_term("(i : Num) => op_dollar((t : Cart[Real, 3]), i)")
  let t7175 = @tactics.disch_then(fn(x7174 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x7173 : @kernel.Thm) => @bool.spec(t7172, x7173))(x7174))
  })
  let t7165 = @drule.match_mp(@measure.thm("HAS_MEASURE_STRETCH"))
  let t7168 = @tactics.disch_then(fn(x7167 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x7166 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(t7165(x7166))
    })(@bool.conjunct1(x7167))
  })
  let t7161 = @simp.rewrite_tac(@list.List([@measure.thm("HAS_MEASURE_MEASURE")]))
  let t7160 = @term_syntax.parse_term("(t : Cart[Real, 3])")
  let t7225 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(X : (Cart[Real, 3]) -> Bool)"), t7160])), t7161), t7168), t7175), t7176), t7181), t7182), t7187), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t7188)
  let t7159 = @sets.set_tac(@list.List([]))
  let t7158 = @simp.rewrite_tac(@list.List([thm_store.get("SDIFF")]))
  let t7155 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@integration.thm("NEGLIGIBLE_SUBSET")))
  let t7157 = @tactics.first_x_assum(fn(x7156 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t7155(x7156))
  })
  let t7154 = @simp.asm_rewrite_tac(@list.List([]))
  let t7153 = @tactics.match_mp_tac(@measure.thm("MEASURE_NEGLIGIBLE_SYMDIFF"))
  let t7152 = @term_syntax.parse_term("(t : (Cart[Real, 3]) -> Bool)")
  let t7226 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(s : (Cart[Real, 3]) -> Bool)"), t7152])), @tactics.strip_tac), t7153), t7154), t7157), t7158), t7159)
  let t7227 = @list.List([@simp.simp_tac(@list.List([@equal.gsym(@measure.thm("HAS_MEASURE_0")), @measure.thm("HAS_MEASURE_MEASURABLE_MEASURE")])), t7226, t7225, t7224, t7223, t7222, t7221, t7220, t7219, t7218])
  let t7151 = @tactics.repeat_tac(@tactics.conj_tac)
  let t7228 = @tactics.thenl(@tactics.then_tac(@simp.simp_tac(@list.List([@measure.thm("MEASURE_POS_LE"), @realax.thm("real_ge"), @realax.thm("real_gt")])), t7151), t7227)
  thm_store.set("volume_props", @tactics.prove(@term_syntax.parse_term("(∀ C : (Cart[Real, 3]) -> Bool, measurable(C) → measure(C) >= real_of_num(0)) && (∀ Z : (Cart[Real, 3]) -> Bool, negligible(Z) → measure(Z) == real_of_num(0)) && (∀ X : (Cart[Real, 3]) -> Bool, ∀ Y : (Cart[Real, 3]) -> Bool, measurable(X) && measurable(Y) && negligible(SDIFF(X, Y)) → measure(X) == measure(Y)) && (∀ X : (Cart[Real, 3]) -> Bool, ∀ t : Cart[Real, 3], measurable(X) && measurable(IMAGE(scale(t), X)) → measure(IMAGE(scale(t), X)) == abs(op_dollar(t, 1) * (op_dollar(t, 2) * op_dollar(t, 3))) * measure(X)) && (∀ X : (Cart[Real, 3]) -> Bool, ∀ v : Cart[Real, 3], measurable(X) → measure(IMAGE(op_plus(v), X)) == measure(X)) && (∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], ∀ v3 : Cart[Real, 3], ∀ r : Real, r > real_of_num(0) && !coplanar({v0, v1, v2, v3}) → measure(solid_triangle(v0, {v1, v2, v3}, r)) == vol_solid_triangle(v0, v1, v2, v3, r)) && (∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], ∀ v3 : Cart[Real, 3], measure(conv0({v0, v1, v2, v3})) == vol_conv(v0, v1, v2, v3)) && (∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], ∀ v3 : Cart[Real, 3], ∀ h : Real, ∀ a : Real, !collinear({v0, v1, v2}) && !collinear({v0, v1, v3}) && h >= real_of_num(0) && a > real_of_num(0) && a <= real_of_num(1) → measure(INTER(frustt(v0, v1, h, a), wedge(v0, v1, v2, v3))) == vol_frustt_wedge(v0, v1, v2, v3, h, a)) && (∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], ∀ v3 : Cart[Real, 3], ∀ r : Real, ∀ c : Real, !collinear({v0, v1, v2}) && !collinear({v0, v1, v3}) && r >= real_of_num(0) && c >= -real_of_num(1) && c <= real_of_num(1) → measure(INTER(conic_cap(v0, v1, r, c), wedge(v0, v1, v2, v3))) == vol_conic_cap_wedge(v0, v1, v2, v3, r, c)) && (∀ a : Cart[Real, 3], ∀ b : Cart[Real, 3], measure(rect(a, b)) == vol_rect(a, b)) && (∀ v0 : Cart[Real, 3], ∀ v1 : Cart[Real, 3], ∀ v2 : Cart[Real, 3], ∀ v3 : Cart[Real, 3], ∀ r : Real, !collinear({v0, v1, v2}) && !collinear({v0, v1, v3}) && r >= real_of_num(0) → measure(INTER(normball(v0, r), wedge(v0, v1, v2, v3))) == vol_ball_wedge(v0, v1, v2, v3, r))"), t7228))
}

///|
/// POLYHEDRON_COLLINEAR_FACES_STRONG
fn step_348() -> Unit raise {
  let t7316 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @real.thm("REAL_LT_IMP_NZ")]))
  let t7315 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC")]))
  let t7314 = @simp.expand_tac("p")
  let t7313 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_INV_EQ"), @real.thm("REAL_INV_LT_1")]))
  let t7317 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("inv((t : Real))")), t7313), t7314), t7315), t7316), @vectors.vector_arith_tac)
  let t7312 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t7311 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_LT_IMP_NZ")]))
  let t7318 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.rand_conv(@equal.sym_conv)), t7311), t7312), t7317])
  let t7310 = @simp.rewrite_tac(@list.List([@topology.thm("IN_SEGMENT")]))
  let t7309 = @simp.expand_tac("p")
  let t7306 = @meson.asm_meson_tac(@list.List([@polytope.thm("FACE_OF_IMP_SUBSET"), @sets.thm("SUBSET")]))
  let t7307 = @meson.asm_meson_tac(@list.List([@polytope.thm("FACE_OF_IMP_SUBSET"), @sets.thm("SUBSET")]))
  let t7308 = @list.List([@meson.asm_meson_tac(@list.List([@convex.thm("RELATIVE_INTERIOR_SUBSET"), @sets.thm("SUBSET")])), t7307, t7306, @tactics.all_tac])
  let t7305 = @tactics.repeat_tac(@tactics.conj_tac)
  let t7304 = @simp.asm_rewrite_tac(@list.List([]))
  let t7298 = @term_syntax.parse_term("(q : Cart[Real, N])")
  let t7299 = @term_syntax.parse_term("op_pct((t : Real), (q : Cart[Real, N]))")
  let t7300 = @list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)"), t7299, t7298])
  let t7303 = @tactics.disch_then(fn(x7302 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x7301 : @kernel.Thm) => @bool.specl(t7300, x7301))(x7302))
  })
  let t7294 = @tactics.disch_then(fn(x7293 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x7292 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
      @tactics.mp_tac(@lib.last(x7292))
    })(@bool.conjuncts_rule(x7293))
  })
  let t7288 = @simp.rewrite_tac(@list.List([@polytope.thm("face_of")]))
  let t7287 = @list.List([@meson.asm_meson_tac(@list.List([@polytope.thm("facet_of")])), @tactics.all_tac])
  let t7286 = @tactics.subgoal_then(@term_syntax.parse_term("face_of((g : (Cart[Real, N]) -> Bool), (P : (Cart[Real, N]) -> Bool))"), x7283 => @tactics.mp_tac(x7283))
  let t7280 = @meson.asm_meson_tac(@list.List([@polytope.thm("facet_of"), @polytope.thm("FACET_OF_REFL"), @sets.thm("SUBSET_ANTISYM"), @polytope.thm("FACE_OF_IMP_SUBSET")]))
  let t7279 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t7281 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([@polytope.thm("facet_of")])), t7279])), t7280])
  let t7278 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_REFL"), @class.thm("NOT_IMP")]))
  let t7276 = @term_syntax.parse_term("(P : (Cart[Real, N]) -> Bool)")
  let t7277 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Bool)")
  let t7282 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(P : (Cart[Real, N]) -> Bool)"), t7277, t7276]), @polytope.thm("SUBSET_OF_FACE_OF")))), t7278), @tactics.conj_tac), t7281), @tactics.all_tac])
  let t7275 = @tactics.subgoal_then(@term_syntax.parse_term("!IN(vec(0), (g : (Cart[Real, N]) -> Bool))"), x7272 => @tactics.assume_tac(x7272))
  let t7270 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t7271 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@polytope.thm("FACE_OF_POLYHEDRON_SUBSET_FACET")), t7270), @tactics.all_tac])
  let t7269 = @tactics.subgoal_then(@term_syntax.parse_term("∃ g : (Cart[Real, N]) -> Bool, facet_of(g, (P : (Cart[Real, N]) -> Bool)) && SUBSET((f' : (Cart[Real, N]) -> Bool), g)"), @tactics.strip_assume_tac)
  let t7268 = @tactics.disch_then(fn(x7267 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(@equal.sym(x7267))
  })
  let t7262 = @term_syntax.parse_term("(t : Real)")
  let t7263 = @tactics.spec_tac(@term_syntax.parse_term("(u : Real)"), t7262)
  let t7258 = @term_syntax.parse_term("(t : Real) / (s : Real) == (u : Real)")
  let t7259 = @term_syntax.parse_term("real_of_num(0) < (t : Real)")
  let t7260 = @term_syntax.parse_term("real_of_num(0) < (s : Real)")
  let t7261 = @tactics.map_every(fn(x7257 : @kernel.Term) -> @tactics.Tactic raise {
    (fn(x7252 : @kernel.Term) -> (((@kernel.Thm) -> @tactics.Tactic raise) -> @tactics.Tactic raise) {
      fn(x7253 : (@kernel.Thm) -> @tactics.Tactic raise) -> @tactics.Tactic {
        let s7254 = @tactics.undisch_then(x7252, x7253)
        fn(x7255 : @tactics.Goal) -> @tactics.Goalstate raise {
          s7254(x7255)
        }
      }
    })(x7257)(fn(_ : @kernel.Thm) -> @tactics.Tactic {
      @tactics.all_tac
    })
  }, @list.List([@term_syntax.parse_term("(s : Real) < (t : Real)"), t7260, t7259, t7258]))
  let t7250 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_MUL_LID")]))
  let t7249 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_RDIV_EQ")]))
  let t7251 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("u"), t7249), t7250), @tactics.all_tac])
  let t7248 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (u : Real) && real_of_num(1) < u"), x7245 => @tactics.mp_tac(x7245))
  let t7244 = @simp.abbrev_tac(@term_syntax.parse_term("(u : Real) == (t : Real) / (s : Real)"))
  let t7243 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LID"), @equal.gsym(@realax.thm("real_div"))]))
  let t7242 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t7241 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @real.thm("REAL_LT_IMP_NZ")]))
  let t7237 = @term_syntax.parse_term("(op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(inv((s : Real)))")
  let t7240 = @tactics.first_x_assum(fn(x7239 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x7238 : @kernel.Thm) => @equal.ap_term(t7237, x7238))(x7239))
  })
  let t7233 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)")))
  let t7232 = @tactics.repeat_tac(@tactics.strip_tac)
  let t7231 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t7230 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt")]))
  let t7229 = @tactics.match_mp_tac(@real.thm("REAL_WLOG_LT"))
  let t7319 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ P : _, ∀ f : _, ∀ f' : _, ∀ p : _, ∀ q : _, ∀ s : _, ∀ t : _, (Q : (_, _, _, _, _, _, _) -> Bool)(P, f, f', p, q, s, t)) == (∀ s : _, ∀ t : _, ∀ P : _, ∀ f : _, ∀ f' : _, ∀ p : _, ∀ q : _, Q(P, f, f', p, q, s, t))"))])), t7229), t7230), @tactics.conj_tac), t7231), t7232), t7233), t7240), t7241), t7242), t7243), t7244), t7248), t7251), t7261), t7263), @tactics.gen_tac), @tactics.strip_tac), t7268), t7269), t7271), t7275), t7282), t7286), t7287), t7288), t7294), t7303), t7304), t7305), t7308), t7309), t7310), @tactics.conj_tac), t7318)
  thm_store.set("POLYHEDRON_COLLINEAR_FACES_STRONG", @tactics.prove(@term_syntax.parse_term("∀ P : (Cart[Real, N]) -> Bool, ∀ f : (Cart[Real, N]) -> Bool, ∀ f' : (Cart[Real, N]) -> Bool, ∀ p : Cart[Real, N], ∀ q : Cart[Real, N], ∀ s : Real, ∀ t : Real, polyhedron(P) && IN(vec(0), relative_interior(P)) && face_of(f, P) && !(f == P) && face_of(f', P) && !(f' == P) && IN(p, f) && IN(q, f') && s > real_of_num(0) && t > real_of_num(0) && op_pct(s, p) == op_pct(t, q) → s == t"), t7319))
}

///|
/// POLYHEDRON_COLLINEAR_FACES
fn step_349() -> Unit raise {
  let t7320 = @meson.meson_tac(@list.List([thm_store.get("POLYHEDRON_COLLINEAR_FACES_STRONG"), @convex.thm("INTERIOR_SUBSET_RELATIVE_INTERIOR"), @sets.thm("SUBSET")]))
  thm_store.set("POLYHEDRON_COLLINEAR_FACES", @tactics.prove(@term_syntax.parse_term("∀ P : (Cart[Real, N]) -> Bool, ∀ f : (Cart[Real, N]) -> Bool, ∀ f' : (Cart[Real, N]) -> Bool, ∀ p : Cart[Real, N], ∀ q : Cart[Real, N], ∀ s : Real, ∀ t : Real, polyhedron(P) && IN(vec(0), interior(P)) && face_of(f, P) && !(f == P) && face_of(f', P) && !(f' == P) && IN(p, f) && IN(q, f') && s > real_of_num(0) && t > real_of_num(0) && op_pct(s, p) == op_pct(t, q) → s == t"), t7320))
}

///|
/// vertices
fn step_350() -> Unit raise {
  thm_store.set("vertices", @pair.new_definition(@term_syntax.parse_term("(vertices : ((Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((s : (Cart[Real, N]) -> Bool)) == {(x : Cart[Real, N]) | extreme_point_of(x, s)}")))
}

///|
/// edges
fn step_351() -> Unit raise {
  thm_store.set("edges", @pair.new_definition(@term_syntax.parse_term("(edges : ((Cart[Real, _]) -> Bool, (Cart[Real, _]) -> Bool) -> Bool)((s : (Cart[Real, _]) -> Bool)) == {{(v : Cart[Real, _]), (w : Cart[Real, _])} | edge_of(segment([(v, w)]), s)}")))
}

///|
/// VERTICES_TRANSLATION
fn step_352() -> Unit raise {
  let t7322 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("vertices")])), (x7321 : @tactics.Goal) => @determinants.geom_translate_tac(@list.List([]), x7321))
  thm_store.set("VERTICES_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, vertices(IMAGE((x : Cart[Real, _]) => vector_add(a, x), s)) == IMAGE((x : Cart[Real, _]) => vector_add(a, x), vertices(s))"), t7322))
}

///|
/// VERTICES_LINEAR_IMAGE
fn step_353() -> Unit raise {
  let t7323 = @simp.rewrite_tac(@list.List([thm_store.get("vertices"), @polytope.thm("EXTREME_POINTS_OF_LINEAR_IMAGE")]))
  thm_store.set("VERTICES_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, linear(f) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], f(x) == f(y) → x == y) → vertices(IMAGE(f, s)) == IMAGE(f, vertices(s))"), t7323))
}

///|
/// EDGES_TRANSLATION
fn step_354() -> Unit raise {
  let t7325 = @sets.set_tac(@list.List([]))
  let t7326 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("edges")])), (x7324 : @tactics.Goal) => @determinants.geom_translate_tac(@list.List([]), x7324)), t7325)
  thm_store.set("EDGES_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, edges(IMAGE((x : Cart[Real, _]) => vector_add(a, x), s)) == IMAGE(IMAGE((x : Cart[Real, _]) => vector_add(a, x)), edges(s))"), t7326))
}

///|
/// EDGES_LINEAR_IMAGE
fn step_355() -> Unit raise {
  let t7354 = @meson.asm_meson_tac(@list.List([@polytope.thm("EDGE_OF_LINEAR_IMAGE"), @topology.thm("CLOSED_SEGMENT_LINEAR_IMAGE")]))
  let t7353 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES")]))
  let t7349 = @term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])((w : Cart[Real, M]))")
  let t7350 = @tactics.map_every(x7346 => @tactics.exists_tac(x7346), @list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])((v : Cart[Real, M]))"), t7349]))
  let t7345 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t7344 = @term_syntax.parse_term("(w : Cart[Real, M])")
  let t7351 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(v : Cart[Real, M])"), t7344])), @tactics.disch_tac), t7345), t7350)
  let t7341 = @tactics.disch_then(@tactics.conjuncts_then(x7338 => @tactics.subst_all_tac(x7338)))
  let t7342 = @tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), @tactics.gen_tac)), t7341)
  let t7343 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("ENDS_IN_SEGMENT"), @polytope.thm("EDGE_OF_IMP_SUBSET"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE")])), t7342])
  let t7337 = @tactics.subgoal_then(@term_syntax.parse_term("∃ v : Cart[Real, M], ∃ w : Cart[Real, M], (x : Cart[Real, N]) == (f : (Cart[Real, M]) -> Cart[Real, N])(v) && (y : Cart[Real, N]) == f(w)"), x7334 => @tactics.mp_tac(x7334))
  let t7333 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_GSPEC")]))
  let t7332 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t7331 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t7330 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t7352 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t7330])), @tactics.strip_tac), t7331), t7332), t7333), t7337), t7343), t7351])
  let t7329 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_GSPEC"), @sets.thm("FORALL_IN_IMAGE")]))
  let t7328 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t7327 = @simp.rewrite_tac(@list.List([thm_store.get("edges")]))
  let t7355 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t7327), t7328), t7329), @tactics.conj_tac), t7352), t7353), t7354)
  thm_store.set("EDGES_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) → edges(IMAGE(f, s)) == IMAGE(IMAGE(f), edges(s))"), t7355))
}

///|
/// Multivariate/flyspeck.ml:6923
fn step_356() -> Unit {
  @vectors.add_translation_invariants(@list.List([thm_store.get("VERTICES_TRANSLATION"), thm_store.get("EDGES_TRANSLATION")]))
}

///|
/// Multivariate/flyspeck.ml:6924
fn step_357() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("VERTICES_LINEAR_IMAGE"), thm_store.get("EDGES_LINEAR_IMAGE")]))
}

///|
/// Multivariate/flyspeck.ml:6980
fn step_358() -> Unit raise {
  let t7356 = @term_syntax.parse_term("(∀ x : Cart[Real, _], !(x == (a : Cart[Real, _])) → (f : (Cart[Real, _]) -> Cart[Real, _])(x) == (g : (Cart[Real, _]) -> Cart[Real, _])(x)) → op_minus_minus_gt((x : Cart[Real, _]) => f(x), (l : Cart[Real, _]), within(at(a), (s : (Cart[Real, _]) -> Bool))) == op_minus_minus_gt(g, l, within(at(a), s))")
  let t7357 = @term_syntax.parse_term("(∀ x : Cart[Real, _], !(x == (a : Cart[Real, _])) → (f : (Cart[Real, _]) -> Cart[Real, _])(x) == (g : (Cart[Real, _]) -> Cart[Real, _])(x)) → op_minus_minus_gt((x : Cart[Real, _]) => f(x), (l : Cart[Real, _]), at(a)) == op_minus_minus_gt(g, l, at(a))")
  let t7358 = @term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) → (f : (_) -> Real)(x) == (g : (_) -> Real)(x)) → product(s, (i : _) => f(i)) == product(s, g)")
  let t7359 = @term_syntax.parse_term("(∀ i : Num, (a : Num) <= i && i <= (b : Num) → (f : (Num) -> Real)(i) == (g : (Num) -> Real)(i)) → product(op_dot_dot(a, b), (i : Num) => f(i)) == product(op_dot_dot(a, b), g)")
  let t7360 = @term_syntax.parse_term("(∀ x : _, (p : (_) -> Bool)(x) → (f : (_) -> Real)(x) == (g : (_) -> Real)(x)) → product({(y : _) | p(y)}, (i : _) => f(i)) == product({(y : _) | p(y)}, g)")
  let t7361 = @term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) → (f : (_) -> Cart[Real, _])(x) == (g : (_) -> Cart[Real, _])(x)) → vsum(s, (i : _) => f(i)) == vsum(s, g)")
  let t7362 = @term_syntax.parse_term("(∀ i : Num, (a : Num) <= i && i <= (b : Num) → (f : (Num) -> Cart[Real, _])(i) == (g : (Num) -> Cart[Real, _])(i)) → vsum(op_dot_dot(a, b), (i : Num) => f(i)) == vsum(op_dot_dot(a, b), g)")
  let t7363 = @term_syntax.parse_term("(∀ x : _, (p : (_) -> Bool)(x) → (f : (_) -> Cart[Real, _])(x) == (g : (_) -> Cart[Real, _])(x)) → vsum({(y : _) | p(y)}, (i : _) => f(i)) == vsum({(y : _) | p(y)}, g)")
  let t7364 = @term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) → (f : (_) -> Real)(x) == (g : (_) -> Real)(x)) → sum(s, (i : _) => f(i)) == sum(s, g)")
  let t7365 = @term_syntax.parse_term("(∀ i : Num, (a : Num) <= i && i <= (b : Num) → (f : (Num) -> Real)(i) == (g : (Num) -> Real)(i)) → sum(op_dot_dot(a, b), (i : Num) => f(i)) == sum(op_dot_dot(a, b), g)")
  let t7366 = @term_syntax.parse_term("(∀ x : _, (p : (_) -> Bool)(x) → (f : (_) -> Real)(x) == (g : (_) -> Real)(x)) → sum({(y : _) | p(y)}, (i : _) => f(i)) == sum({(y : _) | p(y)}, g)")
  let t7367 = @term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) → (f : (_) -> Num)(x) == (g : (_) -> Num)(x)) → nsum(s, (i : _) => f(i)) == nsum(s, g)")
  let t7368 = @term_syntax.parse_term("(∀ i : Num, (a : Num) <= i && i <= (b : Num) → (f : (Num) -> Num)(i) == (g : (Num) -> Num)(i)) → nsum(op_dot_dot(a, b), (i : Num) => f(i)) == nsum(op_dot_dot(a, b), g)")
  let t7369 = @term_syntax.parse_term("(∀ x : _, (p : (_) -> Bool)(x) → (f : (_) -> Num)(x) == (g : (_) -> Num)(x)) → nsum({(y : _) | p(y)}, (i : _) => f(i)) == nsum({(y : _) | p(y)}, g)")
  let t7370 = @term_syntax.parse_term("(g : Bool) == (g' : Bool) → (g' → (t : _) == (t' : _)) → (!g' → (e : _) == (e' : _)) → (if g { t } else { e }) == (if g' { t' } else { e' })")
  let bcs = @list.List([@term_syntax.parse_term("(p : Bool) == (p' : Bool) → (p' → (q : Bool) == (q' : Bool)) → (p → q) == (p' → q')"), t7370, t7369, t7368, t7367, t7366, t7365, t7364, t7363, t7362, t7361, t7360, t7359, t7358, t7357, t7356])
  let equiv : (@kernel.Term) -> ((@kernel.Term) -> Bool raise) raise = fn(x7371 : @kernel.Term) -> ((@kernel.Term) -> Bool raise) {
    let t1 = x7371
    fn(x7372 : @kernel.Term) -> Bool raise {
      let t2 = x7372
      (@lib.can((x7373 : @kernel.Term) => @drule.term_match(@list.List([]), t1, x7373), t2) && @lib.can((x7374 : @kernel.Term) => @drule.term_match(@list.List([]), t2, x7374), t1))
    }
  }
  let congs_p = @lib.filter(fn(x7375 : @kernel.Thm) -> Bool raise {
    let th = x7375
    bcs.any(equiv(@kernel.concl(th)))
  }, @simp.basic_congs())
  @simp.set_basic_congs(congs_p)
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
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
  step_126()
  step_127()
  step_128()
  step_129()
  step_130()
  step_131()
  step_132()
  step_133()
  step_134()
  step_135()
  step_136()
  step_137()
  step_138()
  step_139()
  step_140()
  step_141()
  step_142()
  step_143()
  step_144()
  step_145()
  step_146()
  step_147()
  step_148()
  step_149()
  step_150()
  step_151()
  step_152()
  step_153()
  step_154()
  step_155()
  step_156()
  step_157()
  step_158()
  step_159()
  step_160()
  step_161()
  step_162()
  step_163()
  step_164()
  step_165()
  step_166()
  step_167()
  step_168()
  step_169()
  step_170()
  step_171()
  step_172()
  step_173()
  step_174()
  step_175()
  step_176()
  step_177()
  step_178()
  step_179()
  step_180()
  step_181()
  step_182()
  step_183()
  step_184()
  step_185()
  step_186()
  step_187()
  step_188()
  step_189()
  step_190()
  step_191()
  step_192()
  step_193()
  step_194()
  step_195()
  step_196()
  step_197()
  step_198()
  step_199()
  step_200()
  step_201()
  step_202()
  step_203()
  step_204()
  step_205()
  step_206()
  step_207()
  step_208()
  step_209()
  step_210()
  step_211()
  step_212()
  step_213()
  step_214()
  step_215()
  step_216()
  step_217()
  step_218()
  step_219()
  step_220()
  step_221()
  step_222()
  step_223()
  step_224()
  step_225()
  step_226()
  step_227()
  step_228()
  step_229()
  step_230()
  step_231()
  step_232()
  step_233()
  step_234()
  step_235()
  step_236()
  step_237()
  step_238()
  step_239()
  step_240()
  step_241()
  step_242()
  step_243()
  step_244()
  step_245()
  step_246()
  step_247()
  step_248()
  step_249()
  step_250()
  step_251()
  step_252()
  step_253()
  step_254()
  step_255()
  step_256()
  step_257()
  step_258()
  step_259()
  step_260()
  step_261()
  step_262()
  step_263()
  step_264()
  step_265()
  step_266()
  step_267()
  step_268()
  step_269()
  step_270()
  step_271()
  step_272()
  step_273()
  step_274()
  step_275()
  step_276()
  step_277()
  step_278()
  step_279()
  step_280()
  step_281()
  step_282()
  step_283()
  step_284()
  step_285()
  step_286()
  step_287()
  step_288()
  step_289()
  step_290()
  step_291()
  step_292()
  step_293()
  step_294()
  step_295()
  step_296()
  step_297()
  step_298()
  step_299()
  step_300()
  step_301()
  step_302()
  step_303()
  step_304()
  step_305()
  step_306()
  step_307()
  step_308()
  step_309()
  step_310()
  step_311()
  step_312()
  step_313()
  step_314()
  step_315()
  step_316()
  step_317()
  step_318()
  step_319()
  step_320()
  step_321()
  step_322()
  step_323()
  step_324()
  step_325()
  step_326()
  step_327()
  step_328()
  step_329()
  step_330()
  step_331()
  step_332()
  step_333()
  step_334()
  step_335()
  step_336()
  step_337()
  step_338()
  step_339()
  step_340()
  step_341()
  step_342()
  step_343()
  step_344()
  step_345()
  step_346()
  step_347()
  step_348()
  step_349()
  step_350()
  step_351()
  step_352()
  step_353()
  step_354()
  step_355()
  step_356()
  step_357()
  step_358()
}
