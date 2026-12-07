// Translated from upstream Multivariate/tarski.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Multivariate/tarski")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// TARSKI_AXIOM_1_EUCLIDEAN
fn step_1() -> Unit raise {
  thm_store.set("TARSKI_AXIOM_1_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], distance((a, b)) == distance((b, a))"), @vectors.norm_arith_tac))
}

///|
/// TARSKI_AXIOM_2_EUCLIDEAN
fn step_2() -> Unit raise {
  thm_store.set("TARSKI_AXIOM_2_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, _], ∀ b : Cart[Real, _], ∀ p : Cart[Real, _], ∀ q : Cart[Real, _], ∀ r : Cart[Real, _], ∀ s : Cart[Real, _], distance((a, b)) == distance((p, q)) && distance((a, b)) == distance((r, s)) → distance((p, q)) == distance((r, s))"), @calc_rat.real_arith_tac))
}

///|
/// TARSKI_AXIOM_3_EUCLIDEAN
fn step_3() -> Unit raise {
  thm_store.set("TARSKI_AXIOM_3_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, _], ∀ b : Cart[Real, _], ∀ c : Cart[Real, _], distance((a, b)) == distance((c, c)) → a == b"), @vectors.norm_arith_tac))
}

///|
/// TARSKI_AXIOM_4_EUCLIDEAN
fn step_4() -> Unit raise {
  let t7 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @vectors.thm("NORM_EQ_0")]))
  let t6 = @simp.simp_tac(@list.List([@real.thm("REAL_ABS_REFL"), @realarith.thm("REAL_POS"), @realarith.thm("REAL_LE_ADD"), @real.thm("REAL_LE_DIV"), @vectors.thm("NORM_POS_LE")]))
  let t8 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(a : Real) == real_of_num(1) + (b : Real) → a * (q : Real) == q + b * q"))), t6), t7])
  let t5 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("NORM_MUL"), @vectors.thm("NORM_NEG"), @real.thm("REAL_ABS_DIV"), @vectors.thm("REAL_ABS_NORM"), @vectors.vector_arith(@term_syntax.parse_term("(q : Cart[Real, _]) - -op_pct((a : Real), q) == op_pct(real_of_num(1) + a, q)"))]))
  let t4 = @simp.rewrite_tac(@list.List([@vectors.thm("between"), @vectors.thm("DIST_0")]))
  let t9 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-op_pct(distance(((b : Cart[Real, 2]), (c : Cart[Real, 2]))) / norm((q : Cart[Real, 2])), q)")), t4), t5), @tactics.conj_tac), t8)
  let t10 = @list.List([@simp.asm_simp_tac(@list.List([@vectors.thm("BETWEEN_REFL"), @vectors.thm("VECTOR_CHOOSE_SIZE"), @vectors.thm("DIST_POS_LE")])), t9])
  let t3 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Cart[Real, 2]) == vec(0)"))
  let t2 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_0")]))
  let t1 = @tactics.repeat_tac(@tactics.gen_tac)
  let t11 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@determinants.geom_origin_tac(@term_syntax.parse_term("(a : Cart[Real, 2])")), t1), t2), t3), t10)
  thm_store.set("TARSKI_AXIOM_4_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ q : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∃ x : Cart[Real, 2], between(a, (q, x)) && distance((a, x)) == distance((b, c))"), t11))
}

///|
/// TARSKI_AXIOM_5_EUCLIDEAN
fn step_5() -> Unit raise {
  let t22 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_EQ_MUL_RCANCEL"), @vectors.thm("NORM_EQ_0"), @realax.thm("real_abs"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t21 = @simp.asm_rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((b : Cart[Real, N]), b + (x : Cart[Real, N]))) == norm(x)")), @vectors.thm("NORM_MUL")]))
  let t20 = @tactics.undisch_tac(@term_syntax.parse_term("distance(((b : Cart[Real, N]), (x : Cart[Real, N]))) == distance((b, (y : Cart[Real, N])))"))
  let t19 = @tactics.repeat_tac(@tactics.strip_tac)
  let t18 = @simp.asm_simp_tac(@list.List([]))
  let t15 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@vectors.thm("BETWEEN_EXISTS_EXTENSION")))
  let t17 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s13 = @tactics.mp_tac(x12)
      fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s13(x14)
      }
    })(t15(x16))
  }))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t17), t18), t19), t20), t21), t22)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], !(b == a) && between(b, (a, x)) && between(b, (a, y)) && distance((b, x)) == distance((b, y)) → x == y"), t23)
  let t56 = @meson.asm_meson_tac(@list.List([@vectors.thm("BETWEEN_TRANSLATION"), @determinants.thm("orthogonal_transformation"), @vectors.norm_arith(@term_syntax.parse_term("distance(((a : Cart[Real, N]) + (x : Cart[Real, N]), a + (y : Cart[Real, N]))) == distance((x, y))")), @determinants.thm("ORTHOGONAL_TRANSFORMATION_ISOMETRY"), @convex.thm("BETWEEN_LINEAR_IMAGE_EQ"), @vectors.thm("DIST_EQ_0"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_INJECTIVE")]))
  let t54 = @vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) + (x : Cart[Real, N]) == a + (y : Cart[Real, N])) == (x == y)"))
  let t55 = @simp.asm_rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((a : Cart[Real, N]) + (x : Cart[Real, N]), a + (y : Cart[Real, N]))) == distance((x, y))")), @vectors.thm("BETWEEN_TRANSLATION"), t54]))
  let t51 = @term_syntax.parse_term("(k : Cart[Real, 2]) + (f : (Cart[Real, 2]) -> Cart[Real, 2])((b : Cart[Real, 2]))")
  let t52 = @tactics.map_every(fn(x48 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s49 = @tactics.exists_tac(x48)
    fn(x50 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s49(x50)
    }
  }, @list.List([@term_syntax.parse_term("(k : Cart[Real, 2]) + (f : (Cart[Real, 2]) -> Cart[Real, 2])((a : Cart[Real, 2]))"), t51]))
  let t53 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(lemma), t52), @tactics.all_tac])
  let t47 = @tactics.subgoal_then(@term_syntax.parse_term("(x' : Cart[Real, 2]) == (k : Cart[Real, 2]) + (f : (Cart[Real, 2]) -> Cart[Real, 2])((x : Cart[Real, 2]))"), fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s45 = @tactics.subst1_tac(x44)
    fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s45(x46)
    }
  })
  let t43 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s41 = @tactics.subst_all_tac(x40)
    fn(x42 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s41(x42)
    }
  }))
  let t37 = @tactics.conjuncts_then2(fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s32 = @tactics.assume_tac(x31)
    fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s32(x33)
    }
  }, fn(x34 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s35 = @tactics.mp_tac(x34)
    fn(x36 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s35(x36)
    }
  })
  let t38 = @tactics.x_choose_then(@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])"))(t37)
  let t39 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Cart[Real, 2])"))(t38))
  let t30 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("DIST_EQ_0"), @vectors.thm("DIST_SYM")])), @tactics.all_tac])
  let t24 = @term_syntax.parse_term("(c' : Cart[Real, 2])")
  let t25 = @term_syntax.parse_term("(b' : Cart[Real, 2])")
  let t26 = @term_syntax.parse_term("(a' : Cart[Real, 2])")
  let t27 = @term_syntax.parse_term("(c : Cart[Real, 2])")
  let t28 = @term_syntax.parse_term("(b : Cart[Real, 2])")
  let t29 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Cart[Real, 2])"), t28, t27, t26, t25, t24]), @convex.thm("RIGID_TRANSFORMATION_BETWEEN_3")))
  let t57 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t29), @tactics.ants_tac), t30), t39), t43), t47), t53), t55), t56)
  thm_store.set("TARSKI_AXIOM_5_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ x : Cart[Real, 2], ∀ a' : Cart[Real, 2], ∀ b' : Cart[Real, 2], ∀ c' : Cart[Real, 2], ∀ x' : Cart[Real, 2], !(a == b) && distance((a, b)) == distance((a', b')) && distance((a, c)) == distance((a', c')) && distance((b, c)) == distance((b', c')) && between(b, (a, x)) && between(b', (a', x')) && distance((b, x)) == distance((b', x')) → distance((c, x)) == distance((c', x'))"), t57))
}

///|
/// TARSKI_AXIOM_6_EUCLIDEAN
fn step_6() -> Unit raise {
  let t58 = @simp.simp_tac(@list.List([@vectors.thm("BETWEEN_REFL_EQ")]))
  thm_store.set("TARSKI_AXIOM_6_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, _], ∀ b : Cart[Real, _], between(b, (a, a)) → a == b"), t58))
}

///|
/// TARSKI_AXIOM_7_EUCLIDEAN
fn step_7() -> Unit raise {
  let t122 = @list.List([@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))), @tactics.all_tac])
  let t121 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (real_of_num(1) - (d : Real)) * (real_of_num(1) + (e : Real)) && real_of_num(0) <= d * e"), fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s119 = @tactics.mp_tac(x118)
    fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s119(x120)
    }
  })
  let t117 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_LE_RDIV_EQ")]))
  let t123 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(real_of_num(1) - (d : Real) + ((e : Real) - d * e)) / (real_of_num(1) - d + e)")), t117), t121), t122), @calc_rat.asm_real_arith_tac)
  let t116 = @tactics.conv_tac(@calc_rat.real_field)
  let t115 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) - (d : Real) + (e : Real)"))
  let t114 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("BASIS_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VECTOR_SUB_COMPONENT")]))
  let t113 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])))
  let t112 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_LE_RDIV_EQ")]))
  let t124 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(e : Real) / (real_of_num(1) - (d : Real) + e)")), t112), t113), t114), t115), t116), t123])
  let t125 = @tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(op_pct : (Real, Cart[Real, 2]) -> Cart[Real, 2])((real_of_num(1) - (d : Real) + ((e : Real) - d * e)) / (real_of_num(1) - d + e), (basis : (Num) -> Cart[Real, 2])(1))")), @tactics.conj_tac), t124)
  let t111 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_RID"), @theorems.thm("IMP_IMP")]))
  let t110 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_MUL_RZERO")]))
  let t109 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s102 = @tactics.mp_tac(x101)
      fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s102(x103)
      }
    })(((x107 : @kernel.Thm) => @lib.check(fn(x106 : @kernel.Thm) -> Bool {
      (fn(x104 : @kernel.Term) -> Bool {
        @basics.is_eq(x104)
      })((fn(x105 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x105)
      })(x106))
    }, x107))(x108))
  }))
  let t126 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(d : Real) == real_of_num(1) && (e : Real) == real_of_num(0)")), @list.List([@tactics.all_tac, @calc_rat.asm_real_arith_tac])), t109), t110), t111), t125])
  let t100 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) - (d : Real) + (e : Real)"), fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s98 = @tactics.assume_tac(x97)
    fn(x99 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s98(x99)
    }
  })
  let t96 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID")]))
  let t95 = @simp.asm_rewrite_tac(@list.List([@topology.thm("BETWEEN_IN_SEGMENT"), @topology.thm("IN_SEGMENT")]))
  let t94 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t93 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t90 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@vectors.thm("BETWEEN_EXISTS_EXTENSION")))
  let t84 = @simp.rewrite_rule(@list.List([@topology.thm("BETWEEN_IN_SEGMENT"), @topology.thm("IN_SEGMENT")]))
  let t85 = @tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac)
  let t92 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t85(t84(x86))
  }, fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s88 = @tactics.mp_tac(x87)
      fn(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s88(x89)
      }
    })(t90(x91))
  }))
  let t83 = @simp.once_rewrite_tac(@list.List([@vectors.thm("BETWEEN_SYM")]))
  let t82 = @tactics.repeat_tac(@tactics.gen_tac)
  let t81 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_MUL_LID")]))
  let t80 = @tactics.repeat_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  }))
  let t78 = @simp.simp_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_BASIS"), @realax.thm("real_abs"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @realarith.thm("REAL_MUL_RID")]))
  let t76 = @term_syntax.parse_term("(q : Cart[Real, 2])")
  let t74 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2"), @vectors.thm("between"), @vectors.thm("DIST_0")]))
  let t73 = @simp.rewrite_tac(@list.List([@vectors.thm("BETWEEN_REFL_EQ")]))
  let t75 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")])), t73), t74), @vectors.norm_arith_tac), @tactics.all_tac])
  let t72 = @determinants.geom_normalize_tac(@term_syntax.parse_term("(q : Cart[Real, 2])"))
  let t71 = @determinants.geom_origin_tac(@term_syntax.parse_term("(a : Cart[Real, 2])"))
  let t69 = @tactics.pop_assum(fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s67 = @tactics.mp_tac(x66)
    fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s67(x68)
    }
  })
  let t70 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("BETWEEN_REFL"), @vectors.thm("BETWEEN_SYM")])), t69])
  let t65 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Cart[Real, 2]) == (a : Cart[Real, 2]) && (b : Cart[Real, 2]) == (q : Cart[Real, 2])"))
  let t63 = @tactics.pop_assum(fn(x60 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s61 = @tactics.mp_tac(x60)
    fn(x62 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s61(x62)
    }
  })
  let t64 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("BETWEEN_REFL"), @vectors.thm("BETWEEN_SYM")])), t63])
  let t59 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Cart[Real, 2]) == (c : Cart[Real, 2])"))
  let t127 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t59), t64), t65), t70), t71), t72), @tactics.conj_tac), t75), (x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @determinants.geom_basis_multiple_tac(1L, t76, x77)), t78), @tactics.gen_tac), t80), t81), t82), t83), @tactics.disch_tac), @tactics.disch_tac), t92), t93), t94), @tactics.strip_tac), t95), t96), t100), t126)
  thm_store.set("TARSKI_AXIOM_7_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ p : Cart[Real, 2], ∀ q : Cart[Real, 2], between(p, (a, c)) && between(q, (b, c)) → (∃ x : Cart[Real, 2], between(x, (p, b)) && between(x, (q, a)))"), t127))
}

///|
/// TARSKI_AXIOM_8_EUCLIDEAN
fn step_8() -> Unit raise {
  let t137 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t136 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t133 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 2])(2)")
  let t134 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 2])(1)")
  let t135 = @tactics.map_every(fn(x130 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s131 = @tactics.exists_tac(x130)
    fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s131(x132)
    }
  }, @list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, 2])(0)"), t134, t133]))
  let t129 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("COLLINEAR_BETWEEN_CASES")), @vectors.thm("COLLINEAR_3_2D")]))
  let t128 = @simp.once_rewrite_tac(@list.List([@vectors.thm("BETWEEN_SYM")]))
  let t138 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("DE_MORGAN_THM"))])), t128), t129), t135), t136), t137)
  thm_store.set("TARSKI_AXIOM_8_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∃ a : Cart[Real, 2], ∃ b : Cart[Real, 2], ∃ c : Cart[Real, 2], !between(b, (a, c)) && !between(c, (b, a)) && !between(a, (c, b))"), t138))
}

///|
/// TARSKI_AXIOM_9_EUCLIDEAN
fn step_9() -> Unit raise {
  let t145 = @tactics.conv_tac(@calc_rat.real_field)
  let t144 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_2"), @vectors.thm("VECTOR_SUB_COMPONENT")]))
  let t143 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), @vectors.thm("COLLINEAR_3_2D")]))
  let t142 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) == !(pow(x, 2) == real_of_num(0))"))]))
  let t141 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("NORM_EQ"), @vectors.norm_arith(@term_syntax.parse_term("!((p : Cart[Real, _]) == (q : Cart[Real, _])) == !(norm(p - q) == real_of_num(0))"))]))
  let t140 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("COLLINEAR_BETWEEN_CASES"))]))
  let t139 = @simp.once_rewrite_tac(@list.List([@vectors.thm("BETWEEN_SYM")]))
  let t146 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t139), t140), t141), t142), t143), t144), t145)
  thm_store.set("TARSKI_AXIOM_9_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ p : Cart[Real, 2], ∀ q : Cart[Real, 2], ∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], !(p == q) && distance((a, p)) == distance((a, q)) && distance((b, p)) == distance((b, q)) && distance((c, p)) == distance((c, q)) → between(b, (a, c)) || between(c, (b, a)) || between(a, (c, b))"), t146))
}

///|
/// TARSKI_AXIOM_10_EUCLIDEAN
fn step_10() -> Unit raise {
  let t163 = @equal.gsym(@vectors.thm("between"))
  let t164 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("dist")), t163]))
  let t162 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_ADD_LDISTRIB")), @real.thm("REAL_EQ_MUL_LCANCEL")]))
  let t161 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @realarith.thm("REAL_LE_ADD"), @realarith.thm("REAL_POS"), @realax.thm("real_abs")]))
  let t160 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_LZERO"), @vectors.thm("NORM_NEG"), @vectors.vector_arith(@term_syntax.parse_term("(b : Cart[Real, N]) - op_pct(real_of_num(1) + (u : Real), b) == -op_pct(u, b)"))]))
  let t159 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("between"), @vectors.thm("dist"), @equal.gsym(@vectors.thm("VECTOR_SUB_LDISTRIB"))]))
  let t157 = @term_syntax.parse_term("op_pct(real_of_num(1) + (u : Real), (c : Cart[Real, N]))")
  let t158 = @tactics.map_every(fn(x154 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s155 = @tactics.exists_tac(x154)
    fn(x156 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s155(x156)
    }
  }, @list.List([@term_syntax.parse_term("op_pct(real_of_num(1) + (u : Real), (b : Cart[Real, N]))"), t157]))
  let t153 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Real)"))
  let t152 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @vectors.vector_arith(@term_syntax.parse_term("(d : Cart[Real, N]) + op_pct((u : Real), d - vec(0)) == op_pct(real_of_num(1) + u, d)"))]))
  let t149 = @term_syntax.parse_term("(t : Cart[Real, N])")
  let t150 = @term_syntax.parse_term("(d : Cart[Real, N])")
  let t151 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)"), t150, t149]), @vectors.thm("BETWEEN_EXISTS_EXTENSION")))
  let t148 = @tactics.repeat_tac(@tactics.strip_tac)
  let t147 = @determinants.geom_origin_tac(@term_syntax.parse_term("(a : Cart[Real, N])"))
  let t165 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t147), t148), t151), t152), t153), @tactics.strip_tac), t158), t159), t160), t161), t162), t164), @calc_rat.real_arith_tac)
  thm_store.set("TARSKI_AXIOM_10_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Cart[Real, N], ∀ d : Cart[Real, N], ∀ t : Cart[Real, N], between(d, (a, t)) && between(d, (b, c)) && !(a == d) → (∃ x : Cart[Real, N], ∃ y : Cart[Real, N], between(b, (a, x)) && between(c, (a, y)) && between(t, (x, y)))"), t165))
}

///|
/// TARSKI_AXIOM_11_EUCLIDEAN
fn step_11() -> Unit raise {
  let t267 = @meson.asm_meson_tac(@list.List([@sets.thm("IMAGE_EQ_EMPTY"), @sets.thm("MEMBER_NOT_EMPTY")]))
  let t266 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(s : (Real) -> Bool)"), @sets.thm("SUP")))
  let t265 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (s : Real) && s <= (y : Real) → abs(x - y) == abs(x - s) + abs(s - y)")))
  let t264 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t263 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t262 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → (abs(y) == abs(x) + abs(x - y)) == (x <= y)"))]))
  let t261 = @simp.simp_tac(@list.List([@vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL"), @realarith.thm("REAL_MUL_RID")]))
  let t260 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_RDISTRIB")), @vectors.thm("NORM_MUL")]))
  let t259 = @simp.rewrite_tac(@list.List([@vectors.thm("between"), @vectors.thm("dist"), @vectors.norm_arith(@term_syntax.parse_term("norm(vec(0) - (x : Cart[Real, _])) == norm(x)"))]))
  let t258 = @tactics.disch_then(fn(x255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x255
    let t257 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(op_pct : (Real, Cart[Real, 2]) -> Cart[Real, 2])(sup((s : (Real) -> Bool)), (basis : (Num) -> Cart[Real, 2])(1))")), t257)
  })
  let t254 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM"), @sets.thm("FORALL_IN_IMAGE")]))
  let t253 = @tactics.remove_then("*", fn(x250 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s251 = @tactics.mp_tac(x250)
    fn(x252 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s251(x252)
    }
  })
  let t248 = @tactics.x_choose_then(@term_syntax.parse_term("(t : (Real) -> Bool)"))(@tactics.strip_assume_tac)
  let t249 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(s : (Real) -> Bool)"))(@tactics.strip_assume_tac), t248))
  let t247 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t268 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET_IMAGE")])), t247), t249), t253), t254), t258), t259), t260), t261), t262), @tactics.disch_tac), t263), @tactics.disch_tac), t264), @tactics.disch_tac), t265), t266), t267)
  let t244 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @vectors.thm("VECTOR_MUL_LID")]))
  let t243 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @real.thm("REAL_LE_INV_EQ"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t242 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t241 = @tactics.exists_tac(@term_syntax.parse_term("inv((u : Real)) * (d : Real)"))
  let t240 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_MUL_EQ_0")]))
  let t239 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Real) == real_of_num(0)"))
  let t238 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : Real)"))(fn(x235 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s236 = @tactics.mp_tac(x235)
    fn(x237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s236(x237)
    }
  }))
  let t234 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID"), @sets.thm("IN_ELIM_THM")]))
  let t233 = @simp.rewrite_tac(@list.List([@topology.thm("BETWEEN_IN_SEGMENT"), @topology.thm("IN_SEGMENT")]))
  let t232 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC")]))
  let t227 = @term_syntax.parse_term("(y : Cart[Real, 2])")
  let t228 = @list.List([@term_syntax.parse_term("(z : Cart[Real, 2])"), t227])
  let t231 = @tactics.remove_then("*", fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s225 = @tactics.mp_tac(x224)
      fn(x226 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s225(x226)
      }
    })(((x229 : @kernel.Thm) => @bool.specl(t228, x229))(x230))
  })
  let t223 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 2])"))
  let t222 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @class.thm("DE_MORGAN_THM")]))
  let t221 = @tactics.undisch_tac(@term_syntax.parse_term("!((z : Cart[Real, 2]) == vec(0))"))
  let t220 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t219 = @simp.asm_rewrite_tac(@list.List([]))
  let t216 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t245 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x213 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s214 = @tactics.mp_tac(x213)
      fn(x215 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s214(x215)
      }
    })(((x217 : @kernel.Thm) => @bool.spec(t216, x217))(x218))
  }), t219), t220), t221), t222), @tactics.strip_tac), t223), @tactics.disch_tac), t231), t232), t233), t234), t238), t239), t240), @tactics.strip_tac), t241), t242), t243), t244)
  let t212 = @meson.asm_meson_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_LE_MUL")]))
  let t211 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_LID"), @sets.thm("IN_ELIM_THM")]))
  let t210 = @simp.asm_rewrite_tac(@list.List([@topology.thm("BETWEEN_IN_SEGMENT"), @topology.thm("IN_SEGMENT")]))
  let t205 = @term_syntax.parse_term("(op_pct : (Real, Cart[Real, 2]) -> Cart[Real, 2])((c : Real), (basis : (Num) -> Cart[Real, 2])(1))")
  let t206 = @list.List([@term_syntax.parse_term("(x : Cart[Real, 2])"), t205])
  let t209 = @tactics.first_x_assum(fn(x208 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s203 = @tactics.mp_tac(x202)
      fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s203(x204)
      }
    })(((x207 : @kernel.Thm) => @bool.specl(t206, x207))(x208))
  })
  let t246 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 2])")), @tactics.disch_tac), t209), t210), t211), t212), t245])
  let t201 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t269 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t201), @tactics.conj_tac), t246), t268])
  let t200 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((X : (Cart[Real, 2]) -> Bool), IMAGE((c : Real) => op_pct(c, basis(1)), {(c : Real) | real_of_num(0) <= c})) && SUBSET((Y : (Cart[Real, 2]) -> Bool), IMAGE((c : Real) => op_pct(c, basis(1)), {(c : Real) | real_of_num(0) <= c}))"), fn(x197 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s198 = @tactics.mp_tac(x197)
    fn(x199 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s198(x199)
    }
  })
  let t196 = @tactics.disch_then(fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s194 = ((x192 : @kernel.Thm) => @tactics.label_tac("*", x192))(x193)
    fn(x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s194(x195)
    }
  })
  let t191 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t190 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP")]))
  let t189 = @tactics.repeat_tac(@tactics.gen_tac)
  let t188 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)"))
  let t186 = @term_syntax.parse_term("(c : Cart[Real, 2])")
  let t184 = @tactics.repeat_tac(@tactics.pop_assum(fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s182 = @tactics.mp_tac(x181)
    fn(x183 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s182(x183)
    }
  }))
  let t185 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t184])
  let t179 = @tactics.choose_then(fn(x176 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s177 = @tactics.mp_tac(x176)
    fn(x178 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s177(x178)
    }
  })
  let t180 = @tactics.subgoal_then(@term_syntax.parse_term("∃ c : Cart[Real, 2], IN(c, (Y : (Cart[Real, 2]) -> Bool))"), t179)
  let t175 = @simp.asm_rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY")]))
  let t174 = @class.asm_cases_tac(@term_syntax.parse_term("(Y : (Cart[Real, 2]) -> Bool) == {}"))
  let t172 = @tactics.pop_assum(fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s170 = @tactics.mp_tac(x169)
    fn(x171 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s170(x171)
    }
  })
  let t173 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("BETWEEN_REFL")])), t172])
  let t168 = @class.asm_cases_tac(@term_syntax.parse_term("∀ x : Cart[Real, 2], IN(x, (X : (Cart[Real, 2]) -> Bool)) → x == vec(0)"))
  let t167 = @tactics.repeat_tac(@tactics.gen_tac)
  let t166 = @determinants.geom_origin_tac(@term_syntax.parse_term("(a : Cart[Real, 2])"))
  let t270 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])), t166), t167), t168), t173), t174), t175), t180), t185), (x187 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @determinants.geom_basis_multiple_tac(1L, t186, x187)), t188), @tactics.disch_tac), t189), @tactics.disch_tac), @tactics.disch_tac), t190), t191), t196), t200), t269)
  thm_store.set("TARSKI_AXIOM_11_EUCLIDEAN", @tactics.prove(@term_syntax.parse_term("∀ X : (Cart[Real, 2]) -> Bool, ∀ Y : (Cart[Real, 2]) -> Bool, (∃ a : Cart[Real, 2], ∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], IN(x, X) && IN(y, Y) → between(x, (a, y))) → (∃ b : Cart[Real, 2], ∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], IN(x, X) && IN(y, Y) → between(b, (x, y)))"), t270))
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
}
