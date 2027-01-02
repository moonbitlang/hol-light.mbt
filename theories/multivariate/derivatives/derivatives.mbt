// Translated from upstream Multivariate/derivatives.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Multivariate/derivatives")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Multivariate/derivatives.ml:16
fn step_1() -> Unit {
  @printer.parse_as_infix("has_derivative", (12L, "right"))
}

///|
/// has_derivative
fn step_2() -> Unit raise {
  thm_store.set("has_derivative", @pair.new_definition(@term_syntax.parse_term("(has_derivative : ((Cart[Real, _]) -> Cart[Real, _], (Cart[Real, _]) -> Cart[Real, _], Net[Cart[Real, _]]) -> Bool)((f : (Cart[Real, _]) -> Cart[Real, _]), (f' : (Cart[Real, _]) -> Cart[Real, _]), (net : Net[Cart[Real, _]])) == (linear(f') && op_minus_minus_gt((y : Cart[Real, _]) => op_pct(inv(norm(y - netlimit(net))), f(y) - (f(netlimit(net)) + f'(y - netlimit(net)))), vec(0), net))")))
}

///|
/// has_derivative_within
fn step_3() -> Unit raise {
  let t3 = @simp.asm_simp_tac(@list.List([@topology.thm("LIM_TRIVIAL"), @topology.thm("NETLIMIT_WITHIN")]))
  let t2 = @class.asm_cases_tac(@term_syntax.parse_term("trivial_limit(within(at((x : Cart[Real, M])), (s : (Cart[Real, M]) -> Bool)))"))
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative")]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), @tactics.ap_term_tac), t2), t3)
  thm_store.set("has_derivative_within", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, has_derivative(f, f', within(at(x), s)) == (linear(f') && op_minus_minus_gt((y : Cart[Real, M]) => op_pct(inv(norm(y - x)), f(y) - (f(x) + f'(y - x))), vec(0), within(at(x), s)))"), t4))
}

///|
/// has_derivative_at
fn step_4() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative_within")]))
  let t6 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t5)
  thm_store.set("has_derivative_at", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], has_derivative(f, f', at(x)) == (linear(f') && op_minus_minus_gt((y : Cart[Real, M]) => op_pct(inv(norm(y - x)), f(y) - (f(x) + f'(y - x))), vec(0), at(x)))"), t6))
}

///|
/// HAS_DERIVATIVE_WITHIN
fn step_5() -> Unit raise {
  let t9 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t8 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("NORM_MUL")]))
  let t7 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.vector_arith(@term_syntax.parse_term("(x' : Cart[Real, N]) - ((x : Cart[Real, N]) + (d : Cart[Real, N])) == x' - x - d"))]))
  let t10 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("has_derivative_within"), @topology.thm("LIM_WITHIN")])), @tactics.ap_term_tac), t7), t8), t9)
  thm_store.set("HAS_DERIVATIVE_WITHIN", @tactics.prove(@term_syntax.parse_term("has_derivative((f : (Cart[Real, _]) -> Cart[Real, _]), (f' : (Cart[Real, _]) -> Cart[Real, _]), within(at((x : Cart[Real, _])), (s : (Cart[Real, _]) -> Bool))) == (linear(f') && (∀ e : Real, real_of_num(0) < e → (∃ d : Real, real_of_num(0) < d && (∀ x' : Cart[Real, _], IN(x', s) && real_of_num(0) < norm(x' - x) && norm(x' - x) < d → norm(f(x') - f(x) - f'(x' - x)) / norm(x' - x) < e))))"), t10))
}

///|
/// HAS_DERIVATIVE_AT
fn step_6() -> Unit raise {
  let t11 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN"), @sets.thm("IN_UNIV")]))
  let t12 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t11)
  thm_store.set("HAS_DERIVATIVE_AT", @tactics.prove(@term_syntax.parse_term("has_derivative((f : (Cart[Real, _]) -> Cart[Real, _]), (f' : (Cart[Real, _]) -> Cart[Real, _]), at((x : Cart[Real, _]))) == (linear(f') && (∀ e : Real, real_of_num(0) < e → (∃ d : Real, real_of_num(0) < d && (∀ x' : Cart[Real, _], real_of_num(0) < norm(x' - x) && norm(x' - x) < d → norm(f(x') - f(x) - f'(x' - x)) / norm(x' - x) < e))))"), t12))
}

///|
/// HAS_DERIVATIVE_AT_WITHIN
fn step_7() -> Unit raise {
  let t13 = @meson.meson_tac(@list.List([]))
  let t14 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN"), thm_store.get("HAS_DERIVATIVE_AT")])), t13)
  thm_store.set("HAS_DERIVATIVE_AT_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ x : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, has_derivative(f, (f' : (Cart[Real, _]) -> Cart[Real, _]), at(x)) → has_derivative(f, f', within(at(x), s))"), t14))
}

///|
/// HAS_DERIVATIVE_WITHIN_OPEN
fn step_8() -> Unit raise {
  let t15 = @simp.simp_tac(@list.List([thm_store.get("has_derivative_within"), thm_store.get("has_derivative_at"), @topology.thm("LIM_WITHIN_OPEN")]))
  thm_store.set("HAS_DERIVATIVE_WITHIN_OPEN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ a : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, IN(a, s) && open(s) → has_derivative(f, f', within(at(a), s)) == has_derivative(f, f', at(a))"), t15))
}

///|
/// HAS_DERIVATIVE_WITHIN_OPEN_IN
fn step_9() -> Unit raise {
  let t18 = @simp.asm_rewrite_tac(@list.List([]))
  let t17 = @tactics.match_mp_tac(@topology.thm("LIM_WITHIN_OPEN_IN"))
  let t16 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative_within")]))
  let t19 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t16), @tactics.ap_term_tac), t17), t18)
  thm_store.set("HAS_DERIVATIVE_WITHIN_OPEN_IN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, ∀ u : (Cart[Real, M]) -> Bool, IN(a, s) && open_in(subtopology(euclidean, u), s) → has_derivative(f, f', within(at(a), s)) == has_derivative(f, f', within(at(a), u))"), t19))
}

///|
/// HAS_DERIVATIVE_LINEAR
fn step_10() -> Unit raise {
  let t22 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @topology.thm("LIM_CONST")]))
  let t21 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, _]) + op_pct(-real_of_num(1), (y : Cart[Real, _]) + (x + op_pct(-real_of_num(1), y))) == vec(0)"))]))
  let t20 = @simp.simp_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, _]) - (y : Cart[Real, _]) == x + op_pct(-real_of_num(1), y)"))]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_derivative"), @vectors.thm("linear")])), t20), t21), t22)
  thm_store.set("HAS_DERIVATIVE_LINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], linear(f) → has_derivative(f, f, net)"), t23))
}

///|
/// HAS_DERIVATIVE_ID
fn step_11() -> Unit raise {
  let t24 = @simp.simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_LINEAR"), @vectors.thm("LINEAR_ID")]))
  thm_store.set("HAS_DERIVATIVE_ID", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, _]], has_derivative((x : Cart[Real, _]) => x, (h : Cart[Real, _]) => h, net)"), t24))
}

///|
/// HAS_DERIVATIVE_CONST
fn step_12() -> Unit raise {
  let t26 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_RID"), @vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("VECTOR_MUL_RZERO"), @topology.thm("LIM_CONST")]))
  let t25 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative"), @vectors.thm("linear")]))
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t25), t26)
  thm_store.set("HAS_DERIVATIVE_CONST", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, _], ∀ net : Net[Cart[Real, _]], has_derivative((x : Cart[Real, _]) => c, (h : Cart[Real, _]) => vec(0), net)"), t27))
}

///|
/// HAS_DERIVATIVE_LIFT_COMPONENT
fn step_13() -> Unit raise {
  let t29 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_ADD"), @vectors.thm("LIFT_CMUL")]))
  let t28 = @simp.rewrite_tac(@list.List([@vectors.thm("linear"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VECTOR_ADD_COMPONENT")]))
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_LINEAR"))), t28), t29)
  thm_store.set("HAS_DERIVATIVE_LIFT_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, N]], has_derivative((x : Cart[Real, N]) => lift(op_dollar(x, (i : Num))), (x : Cart[Real, N]) => lift(op_dollar(x, i)), net)"), t30))
}

///|
/// HAS_DERIVATIVE_CMUL
fn step_14() -> Unit raise {
  let t43 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t42 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO")]))
  let t38 = @drule.match_mp(@topology.thm("LIM_CMUL"))
  let t35 = @term_syntax.parse_term("(c : Real)")
  let t41 = @tactics.disch_then(fn(x40 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x39 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x37 : @kernel.Thm) -> @tactics.Tactic raise {
        @tactics.mp_tac(((x36 : @kernel.Thm) => @bool.spec(t35, x36))(x37))
      })(t38(x39))
    })(@bool.conjunct2(x40))
  })
  let t31 = @simp.simp_tac(@list.List([thm_store.get("has_derivative"), @vectors.thm("LINEAR_COMPOSE_CMUL")]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t31), t41), t42), t43), @tactics.ap_thm_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.abs_tac), @vectors.vector_arith_tac)
  thm_store.set("HAS_DERIVATIVE_CMUL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], ∀ c : Real, has_derivative(f, f', net) → has_derivative((x : Cart[Real, _]) => op_pct(c, f(x)), (h : Cart[Real, _]) => op_pct(c, f'(h)), net)"), t44))
}

///|
/// HAS_DERIVATIVE_CMUL_EQ
fn step_15() -> Unit raise {
  let t65 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @vectors.thm("VECTOR_MUL_LID"), @class.thm("ETA_AX")]))
  let t60 = @term_syntax.parse_term("(c : Real)")
  let t63 = @tactics.disch_then(fn(x62 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x61 : @kernel.Thm) => @bool.spec(t60, x61))(x62))
  })
  let t54 = @term_syntax.parse_term("inv((c : Real))")
  let t64 = @list.List([@tactics.disch_then(fn(x56 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x55 : @kernel.Thm) => @bool.spec(t54, x55))(x56))
  }), t63])
  let t48 = @drule.match_mp(thm_store.get("HAS_DERIVATIVE_CMUL"))
  let t50 = @tactics.disch_then(fn(x49 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t48(x49))
  })
  let t66 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t50), t64), t65)
  thm_store.set("HAS_DERIVATIVE_CMUL_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], ∀ c : Real, !(c == real_of_num(0)) → has_derivative((x : Cart[Real, _]) => op_pct(c, f(x)), (h : Cart[Real, _]) => op_pct(c, f'(h)), net) == has_derivative(f, f', net)"), t66))
}

///|
/// HAS_DERIVATIVE_NEG
fn step_16() -> Unit raise {
  let t67 = @simp.simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CMUL")]))
  let t68 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@vectors.thm("VECTOR_NEG_MINUS1")])), t67)
  thm_store.set("HAS_DERIVATIVE_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], has_derivative(f, f', net) → has_derivative((x : Cart[Real, _]) => -f(x), (h : Cart[Real, _]) => -f'(h), net)"), t68))
}

///|
/// HAS_DERIVATIVE_NEG_EQ
fn step_17() -> Unit raise {
  let t75 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_NEG_NEG"), @class.thm("ETA_AX")]))
  let t72 = @drule.match_mp(thm_store.get("HAS_DERIVATIVE_NEG"))
  let t74 = @tactics.disch_then(fn(x73 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t72(x73))
  })
  let t76 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t74), t75)
  thm_store.set("HAS_DERIVATIVE_NEG_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], has_derivative((x : Cart[Real, _]) => -f(x), (h : Cart[Real, _]) => -f'(h), net) == has_derivative(f, f', net)"), t76))
}

///|
/// HAS_DERIVATIVE_ADD
fn step_18() -> Unit raise {
  let t91 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t90 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_LID")]))
  let t87 = @drule.match_mp(@topology.thm("LIM_ADD"))
  let t89 = @tactics.disch_then(fn(x88 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t87(x88))
  })
  let t81 = @drule.match_mp(@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool) → b && d")))
  let t83 = @tactics.disch_then(fn(x82 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t81(x82))
  })
  let t77 = @simp.simp_tac(@list.List([thm_store.get("has_derivative"), @vectors.thm("LINEAR_COMPOSE_ADD")]))
  let t92 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t77), t83), t89), t90), t91), @tactics.ap_thm_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.abs_tac), @vectors.vector_arith_tac)
  thm_store.set("HAS_DERIVATIVE_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ g' : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], has_derivative(f, f', net) && has_derivative(g, g', net) → has_derivative((x : Cart[Real, _]) => f(x) + g(x), (h : Cart[Real, _]) => f'(h) + g'(h), net)"), t92))
}

///|
/// HAS_DERIVATIVE_SUB
fn step_19() -> Unit raise {
  let t93 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_SUB"), thm_store.get("HAS_DERIVATIVE_ADD"), thm_store.get("HAS_DERIVATIVE_NEG")]))
  thm_store.set("HAS_DERIVATIVE_SUB", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ g' : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], has_derivative(f, f', net) && has_derivative(g, g', net) → has_derivative((x : Cart[Real, _]) => f(x) - g(x), (h : Cart[Real, _]) => f'(h) - g'(h), net)"), t93))
}

///|
/// HAS_DERIVATIVE_VSUM
fn step_20() -> Unit raise {
  let t100 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t99 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t98 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_ADD"))
  let t97 = @tactics.repeat_tac(@tactics.strip_tac)
  let t96 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), thm_store.get("HAS_DERIVATIVE_CONST")]))
  let t95 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t94 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t101 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t94), t95), t96), t97), t98), t99), t100)
  thm_store.set("HAS_DERIVATIVE_VSUM", @tactics.prove(@term_syntax.parse_term("∀ f : (_, Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], ∀ s : (_) -> Bool, FINITE(s) && (∀ a : _, IN(a, s) → has_derivative(f(a), (f' : (_, Cart[Real, _]) -> Cart[Real, _])(a), net)) → has_derivative((x : Cart[Real, _]) => vsum(s, (a : _) => f(a, x)), (h : Cart[Real, _]) => vsum(s, (a : _) => f'(a, h)), net)"), t101))
}

///|
/// HAS_DERIVATIVE_VSUM_NUMSEG
fn step_21() -> Unit raise {
  let t103 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @iterate.thm("FINITE_NUMSEG")]))
  let t102 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_VSUM"))
  let t104 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t102), t103)
  thm_store.set("HAS_DERIVATIVE_VSUM_NUMSEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Num, Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → has_derivative(f(i), (f' : (Num, Cart[Real, _]) -> Cart[Real, _])(i), net)) → has_derivative((x : Cart[Real, _]) => vsum(op_dot_dot(m, n), (i : Num) => f(i, x)), (h : Cart[Real, _]) => vsum(op_dot_dot(m, n), (i : Num) => f'(i, h)), net)"), t104))
}

///|
/// HAS_DERIVATIVE_COMPONENTWISE_WITHIN
fn step_22() -> Unit raise {
  let t118 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @vectors.thm("VECTOR_SUB_COMPONENT"), @vectors.thm("LIFT_NUM")]))
  let t115 = @equal.gsym(@vectors.thm("LIFT_SUB"))
  let t116 = @equal.gsym(@vectors.thm("LIFT_CMUL"))
  let t117 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_ADD")), t116, t115]))
  let t114 = @simp.simp_tac(@list.List([@theorems.thm("AND_FORALL_THM"), @class.taut(@term_syntax.parse_term("(((p : Bool) → (q : Bool)) && (p → (r : Bool))) == (p → q && r)"))]))
  let t113 = @simp.gen_rewrite_tac(fn(x112 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s107 = @equal.land_conv(x106)
      fn(x108 : @kernel.Term) -> @kernel.Thm raise {
        s107(x108)
      }
    })((fn(x109 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s110 = @equal.once_depth_conv(x109)
      fn(x111 : @kernel.Term) -> @kernel.Thm raise {
        s110(x111)
      }
    })(x112))
  }, @list.List([@vectors.thm("LINEAR_COMPONENTWISE"), @topology.thm("LIM_COMPONENTWISE_LIFT")]))
  let t105 = @simp.once_rewrite_tac(@list.List([thm_store.get("has_derivative_within")]))
  let t119 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t105), t113), t114), t117), t118)
  thm_store.set("HAS_DERIVATIVE_COMPONENTWISE_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f', (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(a), s)) == (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (has_derivative : ((Cart[Real, M]) -> Cart[Real, Unit], (Cart[Real, M]) -> Cart[Real, Unit], Net[Cart[Real, M]]) -> Bool)((x : Cart[Real, M]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f(x), i)), (x : Cart[Real, M]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f'(x), i)), (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(a), s)))"), t119))
}

///|
/// HAS_DERIVATIVE_COMPONENTWISE_AT
fn step_23() -> Unit raise {
  let t120 = @tactics.match_accept_tac(thm_store.get("HAS_DERIVATIVE_COMPONENTWISE_WITHIN"))
  let t121 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t120)
  thm_store.set("HAS_DERIVATIVE_COMPONENTWISE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f', (at : (Cart[Real, M]) -> Net[Cart[Real, M]])(a)) == (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (has_derivative : ((Cart[Real, M]) -> Cart[Real, Unit], (Cart[Real, M]) -> Cart[Real, Unit], Net[Cart[Real, M]]) -> Bool)((x : Cart[Real, M]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f(x), i)), (x : Cart[Real, M]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f'(x), i)), (at : (Cart[Real, M]) -> Net[Cart[Real, M]])(a)))"), t121))
}

///|
/// HAS_DERIVATIVE_PASTECART_EQ
fn step_24() -> Unit raise {
  let t125 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ACI")]))
  let t124 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_PASTECART_EQ"), @vectors.thm("LINEAR_PASTECART_EQ")]))
  let t122 = @equal.gsym(@vectors.thm("PASTECART_VEC"))
  let t123 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("PASTECART_CMUL")), t122]))
  let t126 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_derivative"), @vectors.thm("PASTECART_SUB"), @vectors.thm("PASTECART_ADD")])), t123), t124), t125)
  thm_store.set("HAS_DERIVATIVE_PASTECART_EQ", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, M]], ∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, P], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M]) -> Cart[Real, P], has_derivative((x : Cart[Real, M]) => pastecart(f(x), g(x)), (x : Cart[Real, M]) => pastecart(f'(x), g'(x)), net) == (has_derivative(f, f', net) && has_derivative(g, g', net))"), t126))
}

///|
/// HAS_DERIVATIVE_PASTECART
fn step_25() -> Unit raise {
  let t127 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_PASTECART_EQ")]))
  thm_store.set("HAS_DERIVATIVE_PASTECART", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, M]], ∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, P], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M]) -> Cart[Real, P], has_derivative(f, f', net) && has_derivative(g, g', net) → has_derivative((x : Cart[Real, M]) => pastecart(f(x), g(x)), (x : Cart[Real, M]) => pastecart(f'(x), g'(x)), net)"), t127))
}

///|
/// HAS_DERIVATIVE_VMUL_COMPONENT
fn step_26() -> Unit raise {
  let t150 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LET_TRANS"), @vectors.thm("COMPONENT_LE_NORM"), @real.thm("REAL_LE_LMUL"), @real.thm("REAL_ABS_POS")]))
  let t149 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT"), @real.thm("REAL_ABS_MUL"), @vectors.thm("NORM_MUL")]))
  let t148 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@metric.thm("EVENTUALLY_MONO")))
  let t147 = @simp.rewrite_tac(@list.List([]))
  let t146 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t145 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t144 = @simp.rewrite_tac(@list.List([@topology.thm("tendsto"), @vectors.thm("dist"), @vectors.thm("LIFT_NUM"), @vectors.thm("VECTOR_SUB_RZERO"), @trivia.thm("o_THM"), @vectors.thm("NORM_LIFT")]))
  let t141 = @simp.gen_rewrite_rule(fn(x140 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x140
  }, @list.List([@topology.thm("tendsto")]))
  let t143 = @tactics.first_x_assum(fn(x142 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t141(x142))
  })
  let t136 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_COMPONENT"))]))
  let t134 = @equal.gsym(@vectors.thm("VECTOR_ADD_COMPONENT"))
  let t135 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_COMPONENT")), t134]))
  let t133 = @tactics.match_mp_tac(@topology.thm("LIM_VMUL"))
  let t132 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC")]))
  let t131 = @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("vec(0) == op_pct(real_of_num(0), (v : Cart[Real, P]))")))
  let t129 = @equal.gsym(@vectors.thm("VECTOR_SUB_RDISTRIB"))
  let t130 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_RDISTRIB")), t129]))
  let t128 = @tactics.repeat_tac(@tactics.strip_tac)
  let t151 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("has_derivative"), @vectors.thm("LINEAR_VMUL_COMPONENT")])), t128), t130), t131), t132), t133), t135), t136), t143), t144), t145), @tactics.gen_tac), t146), t147), t148), t149), t150)
  thm_store.set("HAS_DERIVATIVE_VMUL_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ c : (Cart[Real, M]) -> Cart[Real, N], ∀ c' : (Cart[Real, M]) -> Cart[Real, N], ∀ k : Num, ∀ v : Cart[Real, P], 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(c, c', (net : Net[Cart[Real, M]])) → (has_derivative : ((Cart[Real, M]) -> Cart[Real, P], (Cart[Real, M]) -> Cart[Real, P], Net[Cart[Real, M]]) -> Bool)((x : Cart[Real, M]) => (op_pct : (Real, Cart[Real, P]) -> Cart[Real, P])((op_dollar : (Cart[Real, N], Num) -> Real)(c(x), k), v), (x : Cart[Real, M]) => (op_pct : (Real, Cart[Real, P]) -> Cart[Real, P])((op_dollar : (Cart[Real, N], Num) -> Real)(c'(x), k), v), net)"), t151))
}

///|
/// HAS_DERIVATIVE_VMUL_DROP
fn step_27() -> Unit raise {
  let t152 = @simp.simp_tac(@list.List([@vectors.thm("drop"), @arith.thm("LE_REFL"), @cart.thm("DIMINDEX_1"), thm_store.get("HAS_DERIVATIVE_VMUL_COMPONENT")]))
  thm_store.set("HAS_DERIVATIVE_VMUL_DROP", @tactics.prove(@term_syntax.parse_term("∀ c : (Cart[Real, _]) -> Cart[Real, Unit], ∀ c' : (Cart[Real, _]) -> Cart[Real, Unit], ∀ v : Cart[Real, _], has_derivative(c, c', (net : Net[Cart[Real, _]])) → has_derivative((x : Cart[Real, _]) => op_pct(drop(c(x)), v), (x : Cart[Real, _]) => op_pct(drop(c'(x)), v), net)"), t152))
}

///|
/// HAS_DERIVATIVE_LIFT_DOT
fn step_28() -> Unit raise {
  let t173 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("DOT_RZERO"), @vectors.thm("LIFT_NUM")]))
  let t169 = @drule.match_mp(@topology.thm("LIM_LIFT_DOT"))
  let t172 = @tactics.disch_then(fn(x171 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x170 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(t169(x170))
    })(@bool.conjunct2(x171))
  })
  let t165 = @simp.simp_tac(@list.List([@vectors.thm("LINEAR_COMPOSE"), @vectors.thm("LINEAR_LIFT_DOT")]))
  let t164 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")])), @tactics.all_tac])
  let t163 = @tactics.subgoal_then(@term_syntax.parse_term("((t : Cart[Real, M]) => lift(dot((v : Cart[Real, N]), (f' : (Cart[Real, M]) -> Cart[Real, N])(t)))) == o((y : Cart[Real, N]) => lift(dot(v, y)), f')"), x160 => @tactics.subst1_tac(x160))
  let t157 = @equal.gsym(@vectors.thm("DOT_RMUL"))
  let t158 = @equal.gsym(@vectors.thm("DOT_RSUB"))
  let t159 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_RADD")), t158, t157]))
  let t154 = @equal.gsym(@vectors.thm("LIFT_CMUL"))
  let t155 = @equal.gsym(@vectors.thm("LIFT_ADD"))
  let t156 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_SUB")), t155, t154]))
  let t153 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative")]))
  let t174 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t153), t156), t159), t163), t164), t165), t172), t173)
  thm_store.set("HAS_DERIVATIVE_LIFT_DOT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], has_derivative(f, f', (net : Net[Cart[Real, M]])) → has_derivative((x : Cart[Real, M]) => lift(dot((v : Cart[Real, N]), f(x))), (t : Cart[Real, M]) => lift(dot(v, f'(t))), net)"), t174))
}

///|
/// HAS_DERIVATIVE_TRANSFORM_WITHIN
fn step_29() -> Unit raise {
  let t179 = @simp.asm_simp_tac(@list.List([@vectors.thm("DIST_REFL")]))
  let t178 = @tactics.exists_tac(@term_syntax.parse_term("(d : Real)"))
  let t177 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a && b → c → d)"))]))(@topology.thm("LIM_TRANSFORM_WITHIN")))
  let t176 = @tactics.replicate_tac(4, @tactics.disch_tac)
  let t175 = @simp.simp_tac(@list.List([thm_store.get("has_derivative_within"), @theorems.thm("IMP_CONJ")]))
  let t180 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t175), t176), t177), t178), t179)
  thm_store.set("HAS_DERIVATIVE_TRANSFORM_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ x : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ d : Real, real_of_num(0) < d && IN(x, s) && (∀ x' : Cart[Real, _], IN(x', s) && distance((x', x)) < d → f(x') == g(x')) && has_derivative(f, f', within(at(x), s)) → has_derivative(g, f', within(at(x), s))"), t180))
}

///|
/// HAS_DERIVATIVE_TRANSFORM_AT
fn step_30() -> Unit raise {
  let t181 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_TRANSFORM_WITHIN"), @sets.thm("IN_UNIV")]))
  let t182 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t181)
  thm_store.set("HAS_DERIVATIVE_TRANSFORM_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ x : Cart[Real, _], ∀ d : Real, real_of_num(0) < d && (∀ x' : Cart[Real, _], distance((x', x)) < d → f(x') == g(x')) && has_derivative(f, f', at(x)) → has_derivative(g, f', at(x))"), t182))
}

///|
/// HAS_DERIVATIVE_TRANSFORM_WITHIN_OPEN
fn step_31() -> Unit raise {
  let t187 = @simp.asm_simp_tac(@list.List([]))
  let t186 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)"))
  let t185 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool) → (e : Bool)) == (a && b && c → d → e)"))]))(@topology.thm("LIM_TRANSFORM_WITHIN_OPEN")))
  let t184 = @tactics.replicate_tac(4, @tactics.disch_tac)
  let t183 = @simp.simp_tac(@list.List([thm_store.get("has_derivative_at"), @theorems.thm("IMP_CONJ")]))
  let t188 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t183), t184), t185), t186), t187)
  thm_store.set("HAS_DERIVATIVE_TRANSFORM_WITHIN_OPEN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ x : Cart[Real, M], open(s) && IN(x, s) && (∀ y : Cart[Real, M], IN(y, s) → f(y) == g(y)) && has_derivative(f, (f' : (Cart[Real, M]) -> Cart[Real, N]), at(x)) → has_derivative(g, f', at(x))"), t188))
}

///|
/// Multivariate/derivatives.ml:317
fn step_32() -> Unit {
  @printer.parse_as_infix("differentiable", (12L, "right"))
}

///|
/// Multivariate/derivatives.ml:318
fn step_33() -> Unit {
  @printer.parse_as_infix("differentiable_on", (12L, "right"))
}

///|
/// differentiable
fn step_34() -> Unit raise {
  thm_store.set("differentiable", @pair.new_definition(@term_syntax.parse_term("(differentiable : ((Cart[Real, _]) -> Cart[Real, _], Net[Cart[Real, _]]) -> Bool)((f : (Cart[Real, _]) -> Cart[Real, _]), (net : Net[Cart[Real, _]])) == (∃ f' : (Cart[Real, _]) -> Cart[Real, _], has_derivative(f, f', net))")))
}

///|
/// differentiable_on
fn step_35() -> Unit raise {
  thm_store.set("differentiable_on", @pair.new_definition(@term_syntax.parse_term("(differentiable_on : ((Cart[Real, _]) -> Cart[Real, _], (Cart[Real, _]) -> Bool) -> Bool)((f : (Cart[Real, _]) -> Cart[Real, _]), (s : (Cart[Real, _]) -> Bool)) == (∀ x : Cart[Real, _], IN(x, s) → differentiable(f, within(at(x), s)))")))
}

///|
/// HAS_DERIVATIVE_IMP_DIFFERENTIABLE
fn step_36() -> Unit raise {
  let t189 = @meson.meson_tac(@list.List([]))
  let t190 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t189)
  thm_store.set("HAS_DERIVATIVE_IMP_DIFFERENTIABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ f' : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], has_derivative(f, f', net) → differentiable(f, net)"), t190))
}

///|
/// DIFFERENTIABLE_AT_WITHIN
fn step_37() -> Unit raise {
  let t191 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_AT_WITHIN")]))
  let t192 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t191)
  thm_store.set("DIFFERENTIABLE_AT_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ x : Cart[Real, _], differentiable(f, at(x)) → differentiable(f, within(at(x), s))"), t192))
}

///|
/// DIFFERENTIABLE_WITHIN_OPEN
fn step_38() -> Unit raise {
  let t193 = @simp.simp_tac(@list.List([thm_store.get("differentiable"), thm_store.get("HAS_DERIVATIVE_WITHIN_OPEN")]))
  thm_store.set("DIFFERENTIABLE_WITHIN_OPEN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ a : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, IN(a, s) && open(s) → differentiable(f, within(at(a), s)) == differentiable(f, at(a))"), t193))
}

///|
/// DIFFERENTIABLE_AT_IMP_DIFFERENTIABLE_ON
fn step_39() -> Unit raise {
  let t194 = @meson.meson_tac(@list.List([thm_store.get("DIFFERENTIABLE_AT_WITHIN")]))
  let t195 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable_on")])), t194)
  thm_store.set("DIFFERENTIABLE_AT_IMP_DIFFERENTIABLE_ON", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, (∀ x : Cart[Real, _], IN(x, s) → differentiable(f, at(x))) → differentiable_on(f, s)"), t195))
}

///|
/// DIFFERENTIABLE_ON_EQ_DIFFERENTIABLE_AT
fn step_40() -> Unit raise {
  let t196 = @simp.simp_tac(@list.List([thm_store.get("differentiable_on"), thm_store.get("DIFFERENTIABLE_WITHIN_OPEN")]))
  thm_store.set("DIFFERENTIABLE_ON_EQ_DIFFERENTIABLE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, open(s) → differentiable_on(f, s) == (∀ x : Cart[Real, _], IN(x, s) → differentiable(f, at(x)))"), t196))
}

///|
/// DIFFERENTIABLE_TRANSFORM_WITHIN
fn step_41() -> Unit raise {
  let t197 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_TRANSFORM_WITHIN")]))
  let t198 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t197)
  thm_store.set("DIFFERENTIABLE_TRANSFORM_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ x : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ d : Real, real_of_num(0) < d && IN(x, s) && (∀ x' : Cart[Real, _], IN(x', s) && distance((x', x)) < d → f(x') == g(x')) && differentiable(f, within(at(x), s)) → differentiable(g, within(at(x), s))"), t198))
}

///|
/// DIFFERENTIABLE_TRANSFORM_AT
fn step_42() -> Unit raise {
  let t199 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_TRANSFORM_AT")]))
  let t200 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t199)
  thm_store.set("DIFFERENTIABLE_TRANSFORM_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ x : Cart[Real, _], ∀ d : Real, real_of_num(0) < d && (∀ x' : Cart[Real, _], distance((x', x)) < d → f(x') == g(x')) && differentiable(f, at(x)) → differentiable(g, at(x))"), t200))
}

///|
/// DIFFERENTIABLE_ON_EQ
fn step_43() -> Unit raise {
  let t209 = @meson.asm_meson_tac(@list.List([thm_store.get("DIFFERENTIABLE_TRANSFORM_WITHIN"), @real.thm("REAL_LT_01")]))
  let t208 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable_on")]))
  let t207 = @tactics.disch_then(@tactics.conjuncts_then2(x201 => @tactics.assume_tac(x201), x204 => @tactics.mp_tac(x204)))
  let t210 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t207), t208), t209)
  thm_store.set("DIFFERENTIABLE_ON_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, (∀ x : Cart[Real, M], IN(x, s) → f(x) == g(x)) && differentiable_on(f, s) → differentiable_on(g, s)"), t210))
}

///|
/// frechet_derivative
fn step_44() -> Unit raise {
  thm_store.set("frechet_derivative", @pair.new_definition(@term_syntax.parse_term("(frechet_derivative : ((Cart[Real, _]) -> Cart[Real, _], Net[Cart[Real, _]], Cart[Real, _]) -> Cart[Real, _])((f : (Cart[Real, _]) -> Cart[Real, _]), (net : Net[Cart[Real, _]])) == select((f' : (Cart[Real, _]) -> Cart[Real, _]) => has_derivative(f, f', net))")))
}

///|
/// FRECHET_DERIVATIVE_WORKS
fn step_45() -> Unit raise {
  let t213 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable")]))
  let t212 = @tactics.conv_tac(@equal.rand_conv(@class.select_conv))
  let t211 = @simp.rewrite_tac(@list.List([thm_store.get("frechet_derivative")]))
  let t214 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t211), t212), t213)
  thm_store.set("FRECHET_DERIVATIVE_WORKS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], differentiable(f, net) == has_derivative(f, frechet_derivative(f, net), net)"), t214))
}

///|
/// LINEAR_FRECHET_DERIVATIVE
fn step_46() -> Unit raise {
  let t215 = @simp.simp_tac(@list.List([thm_store.get("FRECHET_DERIVATIVE_WORKS"), thm_store.get("has_derivative")]))
  thm_store.set("LINEAR_FRECHET_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], differentiable(f, net) → linear(frechet_derivative(f, net))"), t215))
}

///|
/// jacobian
fn step_47() -> Unit raise {
  thm_store.set("jacobian", @pair.new_definition(@term_syntax.parse_term("(jacobian : ((Cart[Real, _]) -> Cart[Real, _], Net[Cart[Real, _]]) -> Cart[Cart[Real, _], _])((f : (Cart[Real, _]) -> Cart[Real, _]), (net : Net[Cart[Real, _]])) == matrix(frechet_derivative(f, net))")))
}

///|
/// JACOBIAN_WORKS
fn step_48() -> Unit raise {
  let t219 = @simp.simp_tac(@list.List([@class.thm("ETA_AX")]))
  let t218 = @simp.simp_tac(@list.List([thm_store.get("jacobian"), @vectors.thm("MATRIX_WORKS"), thm_store.get("has_derivative")]))
  let t217 = @simp.rewrite_tac(@list.List([thm_store.get("FRECHET_DERIVATIVE_WORKS")]))
  let t216 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("differentiable")]))])
  let t220 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t216), t217), t218), t219)
  thm_store.set("JACOBIAN_WORKS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], differentiable(f, net) == has_derivative(f, (h : Cart[Real, _]) => matrix_vector_mul(jacobian(f, net), h), net)"), t220))
}

///|
/// LIM_MUL_NORM_WITHIN
fn step_49() -> Unit raise {
  let t235 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL2"), @vectors.thm("NORM_POS_LE")]))
  let t234 = @simp.gen_rewrite_tac(fn(x231 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s232 = @equal.rand_conv(x231)
    fn(x233 : @kernel.Term) -> @kernel.Thm raise {
      s232(x233)
    }
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t230 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("REAL_ABS_NORM")]))
  let t229 = @tactics.repeat_tac(@tactics.strip_tac)
  let t228 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_MIN"), @real.thm("REAL_LT_01")]))
  let t227 = @tactics.exists_tac(@term_syntax.parse_term("min((d : Real), real_of_num(1))"))
  let t226 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t225 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t224 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t223 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t222 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t221 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_WITHIN")]))
  let t236 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t221), t222), t223), t224), t225), t226), t227), t228), t229), t230), t234), t235)
  thm_store.set("LIM_MUL_NORM_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ a : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, op_minus_minus_gt(f, vec(0), within(at(a), s)) → op_minus_minus_gt((x : Cart[Real, _]) => op_pct(norm(x - a), f(x)), vec(0), within(at(a), s))"), t236))
}

///|
/// DIFFERENTIABLE_IMP_CONTINUOUS_WITHIN
fn step_50() -> Unit raise {
  let t272 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, _]) + ((b : Cart[Real, _]) - ((c : Cart[Real, _]) + a)) - (vec(0) + vec(0)) == b - c"))]))
  let t271 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t268 = @drule.match_mp(@vectors.thm("LINEAR_0"))
  let t270 = @tactics.first_assum(fn(x269 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(t268(x269))
  })
  let t263 = @vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, _]) - (y : Cart[Real, _]) == vec(0)) == (x == y)"))
  let t264 = @simp.simp_tac(@list.List([@topology.thm("LIM_WITHIN"), @equal.gsym(@vectors.thm("DIST_NZ")), @real.thm("REAL_MUL_RINV"), @vectors.thm("NORM_EQ_0"), t263, @vectors.thm("VECTOR_MUL_LID"), @vectors.thm("VECTOR_SUB_REFL")]))
  let t260 = @drule.match_mp(@topology.thm("LIM_ADD"))
  let t262 = @tactics.disch_then(fn(x261 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t260(x261))
  })
  let t256 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @theorems.thm("IMP_IMP"), @sets.thm("IN_UNIV")]))
  let t255 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_WITHIN"), @trivia.thm("o_DEF")]))
  let t253 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_SUB"), @topology.thm("CONTINUOUS_CONST"), @topology.thm("CONTINUOUS_WITHIN_ID")]))
  let t252 = @simp.asm_simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_WITHIN")]))
  let t254 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_WITHIN_COMPOSE")), t252), t253), @tactics.all_tac])
  let t251 = @tactics.subgoal_then(@term_syntax.parse_term("continuous(o((f' : (Cart[Real, M]) -> Cart[Real, N]), (y : Cart[Real, M]) => y - (x : Cart[Real, M])), within(at(x), (s : (Cart[Real, M]) -> Bool)))"), x248 => @tactics.mp_tac(x248))
  let t245 = @drule.match_mp(thm_store.get("LIM_MUL_NORM_WITHIN"))
  let t247 = @tactics.first_x_assum(fn(x246 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t245(x246))
  })
  let t241 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f' : (Cart[Real, M]) -> Cart[Real, N])"))(x238 => @tactics.mp_tac(x238)))
  let t237 = @tactics.repeat_tac(@tactics.gen_tac)
  let t273 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable"), thm_store.get("has_derivative_within"), @topology.thm("CONTINUOUS_WITHIN")])), t237), t241), @tactics.strip_tac), t247), t251), t254), t255), t256), t262), t264), t270), t271), t272)
  thm_store.set("DIFFERENTIABLE_IMP_CONTINUOUS_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, differentiable(f, within(at((x : Cart[Real, M])), s)) → continuous(f, within(at(x), s))"), t273))
}

///|
/// DIFFERENTIABLE_IMP_CONTINUOUS_AT
fn step_51() -> Unit raise {
  let t274 = @simp.rewrite_tac(@list.List([thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_WITHIN")]))
  let t275 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t274)
  thm_store.set("DIFFERENTIABLE_IMP_CONTINUOUS_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], differentiable(f, at(x)) → continuous(f, at(x))"), t275))
}

///|
/// DIFFERENTIABLE_IMP_CONTINUOUS_ON
fn step_52() -> Unit raise {
  let t276 = @simp.simp_tac(@list.List([thm_store.get("differentiable_on"), @topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN"), thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_WITHIN")]))
  thm_store.set("DIFFERENTIABLE_IMP_CONTINUOUS_ON", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, differentiable_on(f, s) → continuous_on(f, s)"), t276))
}

///|
/// HAS_DERIVATIVE_WITHIN_SUBSET
fn step_53() -> Unit raise {
  let t277 = @meson.meson_tac(@list.List([@topology.thm("LIM_WITHIN_SUBSET")]))
  let t278 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_derivative_within")])), t277)
  thm_store.set("HAS_DERIVATIVE_WITHIN_SUBSET", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ x : Cart[Real, _], has_derivative(f, (f' : (Cart[Real, _]) -> Cart[Real, _]), within(at(x), s)) && SUBSET(t, s) → has_derivative(f, f', within(at(x), t))"), t278))
}

///|
/// DIFFERENTIABLE_WITHIN_SUBSET
fn step_54() -> Unit raise {
  let t279 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_SUBSET")]))
  let t280 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t279)
  thm_store.set("DIFFERENTIABLE_WITHIN_SUBSET", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ t : (Cart[Real, M]) -> Bool, differentiable(f, within(at((x : Cart[Real, M])), t)) && SUBSET(s, t) → differentiable(f, within(at(x), s))"), t280))
}

///|
/// DIFFERENTIABLE_ON_SUBSET
fn step_55() -> Unit raise {
  let t281 = @meson.meson_tac(@list.List([@sets.thm("SUBSET"), thm_store.get("DIFFERENTIABLE_WITHIN_SUBSET")]))
  let t282 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable_on")])), t281)
  thm_store.set("DIFFERENTIABLE_ON_SUBSET", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ t : (Cart[Real, M]) -> Bool, differentiable_on(f, t) && SUBSET(s, t) → differentiable_on(f, s)"), t282))
}

///|
/// DIFFERENTIABLE_ON_EMPTY
fn step_56() -> Unit raise {
  let t283 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable_on"), @sets.thm("NOT_IN_EMPTY")]))
  thm_store.set("DIFFERENTIABLE_ON_EMPTY", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], differentiable_on(f, {})"), t283))
}

///|
/// HAS_DERIVATIVE_WITHIN_ALT
fn step_57() -> Unit raise {
  let t337 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t336 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_RMUL_EQ"), @real.thm("REAL_LT_LDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t335 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real) / real_of_num(2) * norm((y : Cart[Real, M]) - (x : Cart[Real, M]))"))
  let t334 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t333 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, M])"))
  let t332 = @simp.asm_rewrite_tac(@list.List([]))
  let t331 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t330 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t329 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t326 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t338 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x328 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x327 : @kernel.Thm) => @bool.spec(t326, x327))(x328))
  }), t329), t330), t331), @tactics.strip_tac), t332), t333), @tactics.strip_tac), t334), t335), t336), t337), @calc_rat.real_arith_tac)
  let t322 = @meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_0"), @vectors.thm("NORM_0"), @realax.thm("REAL_LE_REFL")]))
  let t321 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_SUB_EQ"), @vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("NORM_0"), @calc_int.thm("REAL_MUL_RZERO"), @vectors.vector_arith(@term_syntax.parse_term("vec(0) - (x : Cart[Real, _]) == -x")), @vectors.thm("NORM_NEG")]))
  let t318 = @simp.gen_rewrite_rule(fn(x315 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s316 = @equal.rand_conv(x315)
    fn(x317 : @kernel.Term) -> @kernel.Thm raise {
      s316(x317)
    }
  }, @list.List([@vectors.thm("NORM_POS_LT")]))
  let t320 = @tactics.first_x_assum(fn(x319 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t318(x319))
  })
  let t311 = @list.List([@simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")])), @tactics.all_tac])
  let t310 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < norm((y : Cart[Real, M]) - (x : Cart[Real, M]))"))
  let t309 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, M])"))
  let t308 = @simp.asm_rewrite_tac(@list.List([]))
  let t307 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t306 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t305 = @simp.asm_rewrite_tac(@list.List([]))
  let t302 = @term_syntax.parse_term("(e : Real)")
  let t339 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x304 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x303 : @kernel.Thm) => @bool.spec(t302, x303))(x304))
  }), t305), t306), t307), @tactics.strip_tac), t308), t309), @tactics.disch_tac), t310), t311), t320), t321), t322), t338])
  let t298 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t297 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, M]) - ((b : Cart[Real, M]) + (c : Cart[Real, M])) == a - b - c"))]))
  let t296 = @simp.simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LT_LDIV_EQ")]))
  let t295 = @simp.gen_rewrite_tac(fn(x294 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x288 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s289 = @equal.land_conv(x288)
      fn(x290 : @kernel.Term) -> @kernel.Thm raise {
        s289(x290)
      }
    })((fn(x291 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s292 = @equal.once_depth_conv(x291)
      fn(x293 : @kernel.Term) -> @kernel.Thm raise {
        s292(x293)
      }
    })(x294))
  }, @list.List([@realax.thm("REAL_MUL_SYM")]))
  let t287 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t286 = @class.asm_cases_tac(@term_syntax.parse_term("linear((f' : (Cart[Real, M]) -> Cart[Real, N]))"))
  let t285 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t284 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative_within"), @topology.thm("LIM_WITHIN")]))
  let t340 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t284), t285), t286), t287), t295), t296), t297), @tactics.eq_tac), @tactics.disch_tac), t298), @tactics.disch_tac), t339)
  thm_store.set("HAS_DERIVATIVE_WITHIN_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ x : Cart[Real, M], has_derivative(f, f', within(at(x), s)) == (linear(f') && (∀ e : Real, real_of_num(0) < e → (∃ d : Real, real_of_num(0) < d && (∀ y : Cart[Real, M], IN(y, s) && norm(y - x) < d → norm(f(y) - f(x) - f'(y - x)) <= e * norm(y - x)))))"), t340))
}

///|
/// HAS_DERIVATIVE_AT_ALT
fn step_58() -> Unit raise {
  let t341 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_ALT"), @sets.thm("IN_UNIV")]))
  let t342 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t341)
  thm_store.set("HAS_DERIVATIVE_AT_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], has_derivative(f, f', at(x)) == (linear(f') && (∀ e : Real, real_of_num(0) < e → (∃ d : Real, real_of_num(0) < d && (∀ y : Cart[Real, M], norm(y - x) < d → norm(f(y) - f(x) - f'(y - x)) <= e * norm(y - x)))))"), t342))
}

///|
/// DIFF_CHAIN_WITHIN
fn step_59() -> Unit raise {
  let t462 = @simp.asm_rewrite_tac(@list.List([]))
  let t461 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) <= (x : Real) * (b : Real) && (v : Real) <= b → u + v <= b * (real_of_num(1) + x)")))
  let t460 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_TRIANGLE_SUB")]))
  let t459 = @tactics.exists_tac(@term_syntax.parse_term("norm((f' : (Cart[Real, M]) -> Cart[Real, N])((y : Cart[Real, M]) - (x : Cart[Real, M]))) + norm((f : (Cart[Real, M]) -> Cart[Real, N])(y) - f(x) - f'(y - x))"))
  let t458 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t457 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ"), @realarith.thm("REAL_LT_ADD"), @real.thm("REAL_LT_01")]))
  let t456 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t455 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t454 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ"), @real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t453 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t452 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t451 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @real.thm("REAL_LT_IMP_NZ")]))
  let t450 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * ((e : Real) * (h : Real) * (b' : Real) * (x : Real)) <= e * x - (d : Real)) == (d <= e * ((real_of_num(1) - h * (b' * b)) * x))"))]))
  let t449 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t448 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LMUL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t447 = @tactics.exists_tac(@term_syntax.parse_term("(B2 : Real) * ((e : Real) / real_of_num(2) / B2 * norm((y : Cart[Real, M]) - (x : Cart[Real, M])))"))
  let t446 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t445 = @simp.asm_rewrite_tac(@list.List([]))
  let t444 = @tactics.exists_tac(@term_syntax.parse_term("(B2 : Real) * norm((f : (Cart[Real, M]) -> Cart[Real, N])((y : Cart[Real, M])) - f((x : Cart[Real, M])) - (f' : (Cart[Real, M]) -> Cart[Real, N])(y - x))"))
  let t443 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t440 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (d : Real) → (b : Real) <= (ee : Real) - d → a + b <= ee")))
  let t442 = @tactics.first_assum(fn(x441 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t440(x441))
  })
  let t439 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("LINEAR_SUB"))]))
  let t438 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, M]) - (b : Cart[Real, M]) - (c1 : Cart[Real, M]) - (a - b - (c2 : Cart[Real, M])) == c2 - c1"))]))
  let t437 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_TRIANGLE_SUB")]))
  let t436 = @tactics.exists_tac(@term_syntax.parse_term("norm((g : (Cart[Real, N]) -> Cart[Real, P])((f : (Cart[Real, M]) -> Cart[Real, N])((y : Cart[Real, M]))) - g(f((x : Cart[Real, M]))) - (g' : (Cart[Real, N]) -> Cart[Real, P])(f(y) - f(x))) + norm(g(f(y)) - g(f(x)) - g'((f' : (Cart[Real, M]) -> Cart[Real, N])(y - x)) - (g(f(y)) - g(f(x)) - g'(f(y) - f(x))))"))
  let t435 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t434 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t432 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_TRANS")]))
  let t431 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @realarith.thm("REAL_LT_ADD"), @real.thm("REAL_LT_01")]))
  let t430 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (x : Real) + x == x * (a + real_of_num(1))"))]))
  let t429 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_ADD2")]))
  let t428 = @tactics.exists_tac(@term_syntax.parse_term("(B1 : Real) * norm((y : Cart[Real, M]) - (x : Cart[Real, M])) + norm(y - x)"))
  let t427 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t426 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_TRIANGLE_SUB")]))
  let t425 = @tactics.exists_tac(@term_syntax.parse_term("norm((f' : (Cart[Real, M]) -> Cart[Real, N])((y : Cart[Real, M]) - (x : Cart[Real, M]))) + norm((f : (Cart[Real, M]) -> Cart[Real, N])(y) - f(x) - f'(y - x))"))
  let t424 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t433 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IN_IMAGE")])), @tactics.all_tac])), t424), t425), t426), t427), t428), t429), t430), t431), t432), @tactics.disch_tac])
  let t420 = @term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])((y : Cart[Real, M]))")
  let t423 = @tactics.first_x_assum(fn(x422 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x421 : @kernel.Thm) => @bool.spec(t420, x421))(x422))
  })
  let t416 = @list.List([@meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_TRANS")])), @tactics.disch_tac])
  let t412 = @term_syntax.parse_term("(y : Cart[Real, M])")
  let t415 = @tactics.first_x_assum(fn(x414 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x413 : @kernel.Thm) => @bool.spec(t412, x413))(x414))
  })
  let t408 = @list.List([@meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_TRANS")])), @tactics.disch_tac])
  let t404 = @term_syntax.parse_term("(y : Cart[Real, M])")
  let t407 = @tactics.disch_then(fn(x406 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x405 : @kernel.Thm) => @bool.spec(t404, x405))(x406))
  })
  let t400 = @tactics.undisch_tac(@term_syntax.parse_term("∀ y : Cart[Real, M], IN(y, (s : (Cart[Real, M]) -> Bool)) && norm(y - (x : Cart[Real, M])) < (d2 : Real) → norm((f : (Cart[Real, M]) -> Cart[Real, N])(y) - f(x) - (f' : (Cart[Real, M]) -> Cart[Real, N])(y - x)) <= norm(y - x)"))
  let t399 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, M])"))
  let t398 = @simp.asm_rewrite_tac(@list.List([]))
  let t397 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t396 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t395 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @realarith.thm("REAL_LT_ADD"), @real.thm("REAL_LT_01")]))
  let t393 = @term_syntax.parse_term("(de : Real) / ((B1 : Real) + real_of_num(1))")
  let t394 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(d0 : Real)"), t393]), @real.thm("REAL_DOWN2")))
  let t392 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d0 : Real)"))(@tactics.strip_assume_tac))
  let t391 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @realarith.thm("REAL_LT_ADD"), @real.thm("REAL_LT_01")]))
  let t389 = @term_syntax.parse_term("(d2 : Real)")
  let t390 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(d1 : Real)"), t389]), @real.thm("REAL_DOWN2")))
  let t388 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d2 : Real)"))(@tactics.strip_assume_tac))
  let t387 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01"), @realax.thm("REAL_MUL_LID")]))
  let t383 = @term_syntax.parse_term("real_of_num(1)")
  let t386 = @tactics.first_x_assum(fn(x385 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x384 : @kernel.Thm) => @bool.spec(t383, x384))(x385))
  })
  let t379 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(de : Real)"))(@tactics.strip_assume_tac))
  let t378 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @realarith.thm("REAL_LT_ADD")]))
  let t374 = @term_syntax.parse_term("(e : Real) / real_of_num(2) / (real_of_num(1) + (B1 : Real))")
  let t377 = @tactics.disch_then(fn(x376 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x375 : @kernel.Thm) => @bool.spec(t374, x375))(x376))
  })
  let t370 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d1 : Real)"))(@tactics.strip_assume_tac))
  let t369 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t368 = @tactics.first_x_assum(fn(x365 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x365
    let t367 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(e : Real) / real_of_num(2) / (B2 : Real)"), th_2))
    @tactics.then_tac(@tactics.mp_tac(th_2), t367)
  })
  let t364 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x357 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x357
    let t359 = @drule.match_mp(@vectors.thm("LINEAR_BOUNDED_POS"))(th_1)
    let t360 = @tactics.x_choose_tac(@term_syntax.parse_term("(B2 : Real)"), t359)
    @tactics.then_tac(@tactics.assume_tac(th_1), t360)
  }, x361 => @tactics.mp_tac(x361)))
  let t356 = @tactics.disch_then(fn(x353 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x353
    let t355 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)")), @tactics.disch_tac), t355)
  })
  let t350 = @drule.match_mp(@vectors.thm("LINEAR_BOUNDED_POS"))
  let t348 = @term_syntax.parse_term("(B1 : Real)")
  let t352 = @tactics.first_assum(fn(x351 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x349 : @kernel.Thm) => @tactics.x_choose_tac(t348, x349))(t350(x351))
  })
  let t347 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, x344 => @tactics.mp_tac(x344)))
  let t343 = @simp.simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_ALT"), @vectors.thm("LINEAR_COMPOSE")]))
  let t463 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t343), t347), t352), t356), t364), t368), t369), t370), @tactics.disch_tac), t377), t378), t379), t386), t387), t388), t390), t391), t392), t394), t395), t396), t397), @tactics.strip_tac), t398), t399), @tactics.disch_tac), t400), t407), @tactics.ants_tac), t408), t415), @tactics.ants_tac), t416), t423), @tactics.ants_tac), t433), t434), t435), t436), t437), t438), t439), t442), t443), t444), t445), t446), t447), t448), t449), t450), t451), t452), t453), t454), t455), t456), t457), t458), t459), t460), t461), t462)
  thm_store.set("DIFF_CHAIN_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, P], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, P], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, has_derivative(f, f', within(at(x), s)) && has_derivative(g, g', within(at(f(x)), IMAGE(f, s))) → has_derivative(o(g, f), o(g', f'), within(at(x), s))"), t463))
}

///|
/// DIFF_CHAIN_AT
fn step_60() -> Unit raise {
  let t464 = @meson.asm_meson_tac(@list.List([thm_store.get("DIFF_CHAIN_WITHIN"), @topology.thm("LIM_WITHIN_SUBSET"), @sets.thm("SUBSET_UNIV"), thm_store.get("HAS_DERIVATIVE_WITHIN_SUBSET")]))
  let t465 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t464)
  thm_store.set("DIFF_CHAIN_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, P], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, P], ∀ x : Cart[Real, M], has_derivative(f, f', at(x)) && has_derivative(g, g', at(f(x))) → has_derivative(o(g, f), o(g', f'), at(x))"), t465))
}

///|
/// HAS_DERIVATIVE_WITHIN_REFLECT
fn step_61() -> Unit raise {
  let t480 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("VECTOR_NEG_NEG"), @class.thm("ETA_AX"), @equal.gsym(@sets.thm("IMAGE_o")), @sets.thm("IMAGE_ID")]))
  let t479 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t481 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t479), t480)
  let t478 = @simp.simp_tac(@list.List([@vectors.thm("LINEAR_NEGATION"), thm_store.get("HAS_DERIVATIVE_LINEAR")]))
  let t477 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("VECTOR_NEG_NEG"), @class.thm("ETA_AX")]))
  let t474 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(thm_store.get("DIFF_CHAIN_WITHIN")))
  let t471 = @term_syntax.parse_term("(op_minus_minus : (Cart[Real, M]) -> Cart[Real, M])")
  let t476 = @tactics.disch_then(fn(x475 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x473 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x472 : @kernel.Thm) => @bool.spec(t471, x472))(x473))
    })(t474(x475))
  })
  let t482 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t476), t477), t478), t481])
  let t467 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(q : Bool) && (q → (p : Bool)) → p && q")))
  let t466 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t483 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) == (q : Bool)) == ((q → p) && (p → q))"))])), t466), t467), @tactics.conj_tac), t482)
  thm_store.set("HAS_DERIVATIVE_WITHIN_REFLECT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ a : Cart[Real, M], has_derivative((x : Cart[Real, M]) => f(-x), (x : Cart[Real, M]) => f'(-x), within(at(-a), IMAGE(op_minus_minus, s))) == has_derivative(f, f', within(at(a), s))"), t483))
}

///|
/// HAS_DERIVATIVE_AT_REFLECT
fn step_62() -> Unit raise {
  let t489 = @simp.rewrite_tac(@list.List([@vectors.thm("REFLECT_UNIV")]))
  let t488 = @simp.gen_rewrite_tac(fn(x485 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s486 = @equal.rand_conv(x485)
    fn(x487 : @kernel.Term) -> @kernel.Thm raise {
      s486(x487)
    }
  }, @list.List([@equal.gsym(thm_store.get("HAS_DERIVATIVE_WITHIN_REFLECT"))]))
  let t484 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))]))
  let t490 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t484), t488), t489)
  thm_store.set("HAS_DERIVATIVE_AT_REFLECT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], has_derivative((x : Cart[Real, M]) => f(-x), (x : Cart[Real, M]) => f'(-x), at(-a)) == has_derivative(f, f', at(a))"), t490))
}

///|
/// DIFFERENTIABLE_ON_REFLECT
fn step_63() -> Unit raise {
  let t505 = @meson.meson_tac(@list.List([]))
  let t504 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("VECTOR_NEG_NEG"), @class.thm("ETA_AX"), @equal.gsym(@sets.thm("IMAGE_o")), @sets.thm("IMAGE_ID")]))
  let t503 = @simp.gen_rewrite_tac(fn(x500 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s501 = @equal.land_conv(x500)
    fn(x502 : @kernel.Term) -> @kernel.Thm raise {
      s501(x502)
    }
  }, @list.List([@equal.gsym(thm_store.get("HAS_DERIVATIVE_WITHIN_REFLECT"))]))
  let t499 = @tactics.disch_then(@tactics.choose_then(x496 => @tactics.mp_tac(x496)))
  let t495 = @simp.rewrite_tac(@list.List([]))
  let t494 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t493 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t492 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t491 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable_on"), thm_store.get("differentiable"), @sets.thm("FORALL_IN_IMAGE")]))
  let t506 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t491), @tactics.eq_tac), t492), t493), t494), t495), t499), t503), t504), t505)
  thm_store.set("DIFFERENTIABLE_ON_REFLECT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, differentiable_on((x : Cart[Real, M]) => f(-x), IMAGE(op_minus_minus, s)) == differentiable_on(f, s)"), t506))
}

///|
/// DIFFERENTIABLE_LINEAR
fn step_64() -> Unit raise {
  let t507 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_LINEAR")]))
  let t508 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t507)
  thm_store.set("DIFFERENTIABLE_LINEAR", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, M]], ∀ f : (Cart[Real, M]) -> Cart[Real, N], linear(f) → differentiable(f, net)"), t508))
}

///|
/// DIFFERENTIABLE_CONST
fn step_65() -> Unit raise {
  let t509 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CONST")]))
  let t510 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t509)
  thm_store.set("DIFFERENTIABLE_CONST", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, _], ∀ net : Net[Cart[Real, _]], differentiable((z : Cart[Real, _]) => c, net)"), t510))
}

///|
/// DIFFERENTIABLE_ID
fn step_66() -> Unit raise {
  let t511 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_ID")]))
  let t512 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t511)
  thm_store.set("DIFFERENTIABLE_ID", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, _]], differentiable((z : Cart[Real, _]) => z, net)"), t512))
}

///|
/// DIFFERENTIABLE_LIFT_COMPONENT
fn step_67() -> Unit raise {
  let t513 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_LIFT_COMPONENT")]))
  let t514 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t513)
  thm_store.set("DIFFERENTIABLE_LIFT_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, N]], differentiable((x : Cart[Real, N]) => lift(op_dollar(x, (i : Num))), net)"), t514))
}

///|
/// DIFFERENTIABLE_CMUL
fn step_68() -> Unit raise {
  let t515 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CMUL")]))
  let t516 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t515)
  thm_store.set("DIFFERENTIABLE_CMUL", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, _]], ∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ c : Real, differentiable(f, net) → differentiable((x : Cart[Real, _]) => op_pct(c, f(x)), net)"), t516))
}

///|
/// DIFFERENTIABLE_NEG
fn step_69() -> Unit raise {
  let t517 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_NEG")]))
  let t518 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t517)
  thm_store.set("DIFFERENTIABLE_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], differentiable(f, net) → differentiable((z : Cart[Real, _]) => -f(z), net)"), t518))
}

///|
/// DIFFERENTIABLE_ADD
fn step_70() -> Unit raise {
  let t519 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_ADD")]))
  let t520 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t519)
  thm_store.set("DIFFERENTIABLE_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], differentiable(f, net) && differentiable(g, net) → differentiable((z : Cart[Real, _]) => f(z) + g(z), net)"), t520))
}

///|
/// DIFFERENTIABLE_SUB
fn step_71() -> Unit raise {
  let t521 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_SUB")]))
  let t522 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t521)
  thm_store.set("DIFFERENTIABLE_SUB", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], differentiable(f, net) && differentiable(g, net) → differentiable((z : Cart[Real, _]) => f(z) - g(z), net)"), t522))
}

///|
/// DIFFERENTIABLE_VSUM
fn step_72() -> Unit raise {
  let t538 = @meson.meson_tac(@list.List([]))
  let t535 = @drule.match_mp(thm_store.get("HAS_DERIVATIVE_VSUM"))
  let t537 = @tactics.disch_then(@tactics.choose_then(fn(x536 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t535(x536))
  }))
  let t531 = @simp.gen_rewrite_tac(fn(x530 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x524 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s525 = @equal.land_conv(x524)
      fn(x526 : @kernel.Term) -> @kernel.Thm raise {
        s525(x526)
      }
    })((fn(x527 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s528 = @equal.top_depth_conv(x527)
      fn(x529 : @kernel.Term) -> @kernel.Thm raise {
        s528(x529)
      }
    })(x530))
  }, @list.List([@class.thm("RIGHT_IMP_EXISTS_THM"), @class.thm("SKOLEM_THM"), @theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t523 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable")]))
  let t539 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t523), t531), t537), t538)
  thm_store.set("DIFFERENTIABLE_VSUM", @tactics.prove(@term_syntax.parse_term("∀ f : (_, Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], ∀ s : (_) -> Bool, FINITE(s) && (∀ a : _, IN(a, s) → differentiable(f(a), net)) → differentiable((x : Cart[Real, _]) => vsum(s, (a : _) => f(a, x)), net)"), t539))
}

///|
/// DIFFERENTIABLE_VSUM_NUMSEG
fn step_73() -> Unit raise {
  let t540 = @simp.simp_tac(@list.List([thm_store.get("DIFFERENTIABLE_VSUM"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  thm_store.set("DIFFERENTIABLE_VSUM_NUMSEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Num, Cart[Real, _]) -> Cart[Real, _], ∀ net : Net[Cart[Real, _]], ∀ m : Num, ∀ n : Num, FINITE((s : (_) -> Bool)) && (∀ i : Num, m <= i && i <= n → differentiable(f(i), net)) → differentiable((x : Cart[Real, _]) => vsum(op_dot_dot(m, n), (a : Num) => f(a, x)), net)"), t540))
}

///|
/// DIFFERENTIABLE_CHAIN_AT
fn step_74() -> Unit raise {
  let t541 = @meson.meson_tac(@list.List([thm_store.get("DIFF_CHAIN_AT")]))
  let t542 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t541)
  thm_store.set("DIFFERENTIABLE_CHAIN_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ x : Cart[Real, _], differentiable(f, at(x)) && differentiable(g, at(f(x))) → differentiable(o(g, f), at(x))"), t542))
}

///|
/// DIFFERENTIABLE_CHAIN_WITHIN
fn step_75() -> Unit raise {
  let t543 = @meson.meson_tac(@list.List([thm_store.get("DIFF_CHAIN_WITHIN")]))
  let t544 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t543)
  thm_store.set("DIFFERENTIABLE_CHAIN_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ x : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, differentiable(f, within(at(x), s)) && differentiable(g, within(at(f(x)), IMAGE(f, s))) → differentiable(o(g, f), within(at(x), s))"), t544))
}

///|
/// DIFFERENTIABLE_COMPONENTWISE_WITHIN
fn step_76() -> Unit raise {
  let t562 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @vectors.thm("LIFT_DROP"), @class.thm("ETA_AX")]))
  let t561 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, M]) => (lambda : ((Num) -> Real) -> Cart[Real, N])((i : Num) => drop((g' : (Num, Cart[Real, M]) -> Cart[Real, Unit])(i, x)))"))
  let t559 = @term_syntax.parse_term("(g' : (Num, Cart[Real, M]) -> Cart[Real, Unit])")
  let t563 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x560 : @kernel.Thm) => @tactics.x_choose_tac(t559, x560)), t561), t562)
  let t558 = @simp.asm_rewrite_tac(@list.List([]))
  let t557 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (x : Cart[Real, M]) => lift(op_dollar((g' : (Cart[Real, M]) -> Cart[Real, N])(x), i))"))
  let t555 = @term_syntax.parse_term("(g' : (Cart[Real, M]) -> Cart[Real, N])")
  let t564 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x556 : @kernel.Thm) => @tactics.x_choose_tac(t555, x556)), t557), t558), t563])
  let t554 = @simp.rewrite_tac(@list.List([@class.thm("RIGHT_IMP_EXISTS_THM"), @class.thm("SKOLEM_THM")]))
  let t553 = @simp.gen_rewrite_tac(fn(x552 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x546 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s547 = @equal.land_conv(x546)
      fn(x548 : @kernel.Term) -> @kernel.Thm raise {
        s547(x548)
      }
    })((fn(x549 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s550 = @equal.once_depth_conv(x549)
      fn(x551 : @kernel.Term) -> @kernel.Thm raise {
        s550(x551)
      }
    })(x552))
  }, @list.List([thm_store.get("HAS_DERIVATIVE_COMPONENTWISE_WITHIN")]))
  let t545 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable")]))
  let t565 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t545), t553), t554), @tactics.eq_tac), t564)
  thm_store.set("DIFFERENTIABLE_COMPONENTWISE_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, (differentiable : ((Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(a), s)) == (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (differentiable : ((Cart[Real, M]) -> Cart[Real, Unit], Net[Cart[Real, M]]) -> Bool)((x : Cart[Real, M]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f(x), i)), (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(a), s)))"), t565))
}

///|
/// DIFFERENTIABLE_COMPONENTWISE_AT
fn step_77() -> Unit raise {
  let t566 = @tactics.match_accept_tac(thm_store.get("DIFFERENTIABLE_COMPONENTWISE_WITHIN"))
  let t567 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t566)
  thm_store.set("DIFFERENTIABLE_COMPONENTWISE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], (differentiable : ((Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, (at : (Cart[Real, M]) -> Net[Cart[Real, M]])(a)) == (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (differentiable : ((Cart[Real, M]) -> Cart[Real, Unit], Net[Cart[Real, M]]) -> Bool)((x : Cart[Real, M]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f(x), i)), (at : (Cart[Real, M]) -> Net[Cart[Real, M]])(a)))"), t567))
}

///|
/// DIFFERENTIABLE_ON_LINEAR
fn step_78() -> Unit raise {
  let t568 = @simp.simp_tac(@list.List([thm_store.get("differentiable_on"), thm_store.get("DIFFERENTIABLE_LINEAR")]))
  thm_store.set("DIFFERENTIABLE_ON_LINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, linear(f) → differentiable_on(f, s)"), t568))
}

///|
/// DIFFERENTIABLE_ON_CONST
fn step_79() -> Unit raise {
  let t569 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable_on"), thm_store.get("DIFFERENTIABLE_CONST")]))
  thm_store.set("DIFFERENTIABLE_ON_CONST", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ c : Cart[Real, _], differentiable_on((z : Cart[Real, _]) => c, s)"), t569))
}

///|
/// DIFFERENTIABLE_ON_ID
fn step_80() -> Unit raise {
  let t570 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable_on"), thm_store.get("DIFFERENTIABLE_ID")]))
  thm_store.set("DIFFERENTIABLE_ON_ID", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, differentiable_on((z : Cart[Real, _]) => z, s)"), t570))
}

///|
/// DIFFERENTIABLE_ON_COMPOSE
fn step_81() -> Unit raise {
  let t571 = @meson.meson_tac(@list.List([thm_store.get("DIFFERENTIABLE_CHAIN_WITHIN")]))
  let t572 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("differentiable_on"), @sets.thm("FORALL_IN_IMAGE")])), t571)
  thm_store.set("DIFFERENTIABLE_ON_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, differentiable_on(f, s) && differentiable_on(g, IMAGE(f, s)) → differentiable_on(o(g, f), s)"), t572))
}

///|
/// DIFFERENTIABLE_ON_NEG
fn step_82() -> Unit raise {
  let t573 = @simp.simp_tac(@list.List([thm_store.get("differentiable_on"), thm_store.get("DIFFERENTIABLE_NEG")]))
  thm_store.set("DIFFERENTIABLE_ON_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, differentiable_on(f, s) → differentiable_on((z : Cart[Real, _]) => -f(z), s)"), t573))
}

///|
/// DIFFERENTIABLE_ON_ADD
fn step_83() -> Unit raise {
  let t574 = @simp.simp_tac(@list.List([thm_store.get("differentiable_on"), thm_store.get("DIFFERENTIABLE_ADD")]))
  thm_store.set("DIFFERENTIABLE_ON_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, differentiable_on(f, s) && differentiable_on(g, s) → differentiable_on((z : Cart[Real, _]) => f(z) + g(z), s)"), t574))
}

///|
/// DIFFERENTIABLE_ON_SUB
fn step_84() -> Unit raise {
  let t575 = @simp.simp_tac(@list.List([thm_store.get("differentiable_on"), thm_store.get("DIFFERENTIABLE_SUB")]))
  thm_store.set("DIFFERENTIABLE_ON_SUB", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, differentiable_on(f, s) && differentiable_on(g, s) → differentiable_on((z : Cart[Real, _]) => f(z) - g(z), s)"), t575))
}

///|
/// FRECHET_DERIVATIVE_UNIQUE_WITHIN
fn step_85() -> Unit raise {
  let t669 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID"), @realarith.thm("REAL_LT_REFL")]))
  let t668 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @real.thm("REAL_LT_IMP_NZ"), @realax.thm("REAL_MUL_ASSOC")]))
  let t667 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV"), @real.thm("REAL_ABS_ABS")]))
  let t666 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_CMUL"), @equal.gsym(@vectors.thm("VECTOR_SUB_LDISTRIB")), @vectors.thm("NORM_MUL")]))
  let t665 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_BASIS"), @realarith.thm("REAL_MUL_RID")]))
  let t664 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_SUB"), @vectors.thm("NORM_MUL")]))
  let t660 = @term_syntax.parse_term("(x : Cart[Real, M]) + op_pct((c : Real), basis((i : Num)))")
  let t663 = @tactics.first_x_assum(fn(x662 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x661 : @kernel.Thm) => @bool.spec(t660, x661))(x662))
  })
  let t656 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : Real)"))(@tactics.strip_assume_tac))
  let t655 = @simp.asm_rewrite_tac(@list.List([]))
  let t650 = @term_syntax.parse_term("(d : Real)")
  let t651 = @list.List([@term_syntax.parse_term("(i : Num)"), t650])
  let t654 = @tactics.first_x_assum(fn(x653 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x652 : @kernel.Thm) => @bool.specl(t651, x652))(x653))
  })
  let t646 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t645 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t641 = @term_syntax.parse_term("(e : Real)")
  let t644 = @tactics.disch_then(fn(x643 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x642 : @kernel.Thm) => @bool.spec(t641, x642))(x643))
  })
  let t635 = @simp.gen_rewrite_rule(fn(x634 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x634
  }, @list.List([@topology.thm("LIM_WITHIN")]))
  let t637 = @tactics.first_x_assum(fn(x636 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t635(x636))
  })
  let t630 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Real) == norm((f' : (Cart[Real, M]) -> Cart[Real, N])(basis((i : Num))) - (f'' : (Cart[Real, M]) -> Cart[Real, N])(basis(i)))"))
  let t629 = @simp.pure_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_POS_LT"))]))
  let t628 = @simp.gen_rewrite_tac(fn(x627 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x627
  }, @list.List([@class.taut(@term_syntax.parse_term("(p : Bool) == !!p"))]))
  let t626 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_EQ"))]))
  let t625 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t624 = @simp.asm_rewrite_tac(@list.List([]))
  let t623 = @tactics.match_mp_tac(@vectors.thm("LINEAR_EQ_STDBASIS"))
  let t622 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(fx : Cart[Real, M]) - ((fa : Cart[Real, M]) + (f'' : Cart[Real, M])) - (fx - (fa + (f' : Cart[Real, M]))) == f' - f''"))]))
  let t621 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_LDISTRIB")), @vectors.thm("NORM_MUL")]))
  let t620 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("NETLIMIT_WITHIN"), @topology.thm("TRIVIAL_LIMIT_WITHIN")])), @tactics.all_tac])
  let t619 = @tactics.subgoal_then(@term_syntax.parse_term("netlimit(within(at((x : Cart[Real, M])), (s : (Cart[Real, M]) -> Bool))) == x"), x616 => @tactics.subst_all_tac(x616))
  let t613 = @drule.match_mp(@topology.thm("LIM_SUB"))
  let t615 = @tactics.disch_then(fn(x614 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t613(x614))
  })
  let t609 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t608 = @tactics.disch_then(@tactics.conjuncts_then(@tactics.conjuncts_then2(x602 => @tactics.assume_tac(x602), x605 => @tactics.mp_tac(x605))))
  let t600 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_ADD_SUB"), @vectors.thm("NORM_MUL"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL"), @vectors.thm("VECTOR_MUL_EQ_0"), @realarith.thm("REAL_MUL_RID"), @class.thm("DE_MORGAN_THM"), @real.thm("REAL_ABS_NZ"), @vectors.thm("BASIS_NONZERO")]))
  let t599 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_EQ"))]))
  let t598 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("dist")]))
  let t597 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, M]) + op_pct((d : Real), basis(1))"))
  let t596 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t595 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")]))
  let t590 = @term_syntax.parse_term("(e : Real)")
  let t591 = @list.List([@term_syntax.parse_term("1"), t590])
  let t594 = @tactics.first_x_assum(fn(x593 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x592 : @kernel.Thm) => @bool.specl(t591, x592))(x593))
  })
  let t586 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t601 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("LIMPT_APPROACHABLE")])), t586), @tactics.disch_tac), t594), t595), t596), t597), t598), t599), t600), @tactics.all_tac])
  let t585 = @tactics.subgoal_then(@term_syntax.parse_term("limit_point_of((x : Cart[Real, M]), (s : (Cart[Real, M]) -> Bool))"), x582 => @tactics.assume_tac(x582))
  let t581 = @tactics.disch_then(@tactics.conjuncts_then2(x578 => @tactics.mp_tac(x578), @tactics.strip_assume_tac))
  let t577 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t576 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative")]))
  let t670 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t576), t577), t581), t585), t601), t608), t609), t615), t619), t620), t621), t622), @tactics.disch_tac), t623), t624), t625), @tactics.strip_tac), t626), t628), t629), @tactics.disch_tac), t630), t637), t644), t645), t646), t654), t655), t656), t663), t664), t665), t666), t667), t668), t669)
  thm_store.set("FRECHET_DERIVATIVE_UNIQUE_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ f'' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f', (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x), s)) && (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f'', (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x), s)) && (∀ i : Num, ∀ e : Real, 1 <= i && i <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) && real_of_num(0) < e → (∃ d : Real, real_of_num(0) < abs(d) && abs(d) < e && (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(x + (op_pct : (Real, Cart[Real, M]) -> Cart[Real, M])(d, (basis : (Num) -> Cart[Real, M])(i)), s))) → f' == f''"), t670))
}

///|
/// FRECHET_DERIVATIVE_UNIQUE_AT
fn step_86() -> Unit raise {
  let t679 = @meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (e : Real) → real_of_num(0) < abs(e / real_of_num(2)) && abs(e / real_of_num(2)) < e"))]))
  let t678 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @topology.thm("WITHIN_UNIV")]))
  let t675 = @term_syntax.parse_term("(UNIV : (Cart[Real, M]) -> Bool)")
  let t676 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t677 = @tactics.map_every(x672 => @tactics.exists_tac(x672), @list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t676, t675]))
  let t671 = @tactics.match_mp_tac(thm_store.get("FRECHET_DERIVATIVE_UNIQUE_WITHIN"))
  let t680 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t671), t677), t678), t679)
  thm_store.set("FRECHET_DERIVATIVE_UNIQUE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ f'' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], has_derivative(f, f', at(x)) && has_derivative(f, f'', at(x)) → f' == f''"), t680))
}

///|
/// HAS_FRECHET_DERIVATIVE_UNIQUE_AT
fn step_87() -> Unit raise {
  let t689 = @meson.asm_meson_tac(@list.List([]))
  let t688 = @tactics.conv_tac(@class.select_conv)
  let t687 = @simp.asm_rewrite_tac(@list.List([thm_store.get("frechet_derivative")]))
  let t685 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t686 = @tactics.map_every(x682 => @tactics.exists_tac(x682), @list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t685]))
  let t681 = @tactics.match_mp_tac(thm_store.get("FRECHET_DERIVATIVE_UNIQUE_AT"))
  let t690 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t681), t686), t687), t688), t689)
  thm_store.set("HAS_FRECHET_DERIVATIVE_UNIQUE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], has_derivative(f, f', at(x)) → frechet_derivative(f, at(x)) == f'"), t690))
}

///|
/// FRECHET_DERIVATIVE_CONST_AT
fn step_88() -> Unit raise {
  let t692 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CONST")]))
  let t691 = @tactics.match_mp_tac(thm_store.get("HAS_FRECHET_DERIVATIVE_UNIQUE_AT"))
  let t693 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t691), t692)
  thm_store.set("FRECHET_DERIVATIVE_CONST_AT", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, N], ∀ a : Cart[Real, M], frechet_derivative((x : Cart[Real, M]) => c, at(a)) == ((h : Cart[Real, M]) => vec(0))"), t693))
}

///|
/// FRECHET_DERIVATIVE_UNIQUE_WITHIN_CLOSED_INTERVAL
fn step_89() -> Unit raise {
  let t733 = @simp.asm_rewrite_tac(@list.List([]))
  let t732 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t728 = @term_syntax.parse_term("(i : Num)")
  let t731 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x730 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x729 : @kernel.Thm) => @bool.spec(t728, x729))(x730))
  }))
  let t724 = @simp.asm_simp_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_ADD_RID"), @realarith.thm("REAL_MUL_RID")]))
  let t723 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t722 = @tactics.subgoal_then(@term_syntax.parse_term("∀ P : (Num) -> Bool, (∀ j : Num, 1 <= j && j <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) → P(j)) == (P((i : Num)) && (∀ j : Num, 1 <= j && j <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) && !(j == i) → P(j)))"), fn(x720 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x720
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t719 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("BASIS_COMPONENT")]))
  let t718 = @simp.rewrite_tac(@list.List([@vectors.thm("IN_INTERVAL")]))
  let t717 = @tactics.undisch_tac(@term_syntax.parse_term("IN((x : Cart[Real, M]), interval([((a : Cart[Real, M]), (b : Cart[Real, M]))]))"))
  let t715 = @simp.asm_rewrite_tac(@list.List([]))
  let t711 = @term_syntax.parse_term("(i : Num)")
  let t714 = @tactics.first_x_assum(fn(x713 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x712 : @kernel.Thm) => @bool.spec(t711, x712))(x713))
  })
  let t716 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)")), t714), t715), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t707 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t706 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NEG"), @equal.gsym(@theorems.thm("LEFT_OR_DISTRIB"))]))
  let t705 = @tactics.exists_tac(@term_syntax.parse_term("min(op_dollar((b : Cart[Real, M]), (i : Num)) - op_dollar((a : Cart[Real, M]), i), (e : Real)) / real_of_num(2)"))
  let t704 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : Real, (P : (Real) -> Bool)(a) || P(-a)) → (∃ a : Real, P(a))")))
  let t702 = @term_syntax.parse_term("(e : Real)")
  let t703 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t702]))
  let t701 = @simp.asm_rewrite_tac(@list.List([]))
  let t698 = @term_syntax.parse_term("interval([((a : Cart[Real, M]), (b : Cart[Real, M]))])")
  let t699 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t700 = @tactics.map_every(x695 => @tactics.exists_tac(x695), @list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t699, t698]))
  let t694 = @tactics.match_mp_tac(thm_store.get("FRECHET_DERIVATIVE_UNIQUE_WITHIN"))
  let t734 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t694), t700), t701), t703), @tactics.strip_tac), t704), t705), t706), t707), @tactics.conj_tac), t716), t717), t718), @tactics.disch_tac), t719), t722), t723), t724), t731), t732), t733), @calc_rat.real_arith_tac)
  thm_store.set("FRECHET_DERIVATIVE_UNIQUE_WITHIN_CLOSED_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ f'' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ a : Cart[Real, M], ∀ b : Cart[Real, M], (∀ i : Num, 1 <= i && i <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) → (op_dollar : (Cart[Real, M], Num) -> Real)(a, i) < (op_dollar : (Cart[Real, M], Num) -> Real)(b, i)) && (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(x, (interval : (List[(Cart[Real, M], Cart[Real, M])], Cart[Real, M]) -> Bool)([(a, b)])) && (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f', (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x), (interval : (List[(Cart[Real, M], Cart[Real, M])], Cart[Real, M]) -> Bool)([(a, b)]))) && (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f'', (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x), (interval : (List[(Cart[Real, M], Cart[Real, M])], Cart[Real, M]) -> Bool)([(a, b)]))) → f' == f''"), t734))
}

///|
/// FRECHET_DERIVATIVE_UNIQUE_WITHIN_OPEN_INTERVAL
fn step_90() -> Unit raise {
  let t781 = @simp.asm_rewrite_tac(@list.List([]))
  let t780 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t776 = @term_syntax.parse_term("(i : Num)")
  let t779 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x778 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x777 : @kernel.Thm) => @bool.spec(t776, x777))(x778))
  }))
  let t772 = @simp.asm_simp_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_ADD_RID"), @realarith.thm("REAL_MUL_RID")]))
  let t771 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t770 = @tactics.subgoal_then(@term_syntax.parse_term("∀ P : (Num) -> Bool, (∀ j : Num, 1 <= j && j <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) → P(j)) == (P((i : Num)) && (∀ j : Num, 1 <= j && j <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) && !(j == i) → P(j)))"), fn(x768 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x768
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t767 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("BASIS_COMPONENT")]))
  let t766 = @simp.rewrite_tac(@list.List([@vectors.thm("IN_INTERVAL")]))
  let t765 = @tactics.undisch_tac(@term_syntax.parse_term("IN((x : Cart[Real, M]), interval(((a : Cart[Real, M]), (b : Cart[Real, M]))))"))
  let t763 = @simp.asm_rewrite_tac(@list.List([]))
  let t759 = @term_syntax.parse_term("(i : Num)")
  let t762 = @tactics.disch_then(fn(x761 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x760 : @kernel.Thm) => @bool.spec(t759, x760))(x761))
  })
  let t753 = @simp.gen_rewrite_rule(fn(x752 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x752
  }, @list.List([@vectors.thm("IN_INTERVAL")]))
  let t755 = @tactics.first_x_assum(fn(x754 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t753(x754))
  })
  let t764 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)")), t755), t762), t763), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t748 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t747 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NEG"), @equal.gsym(@theorems.thm("LEFT_OR_DISTRIB"))]))
  let t746 = @tactics.exists_tac(@term_syntax.parse_term("min(op_dollar((b : Cart[Real, M]), (i : Num)) - op_dollar((a : Cart[Real, M]), i), (e : Real)) / real_of_num(3)"))
  let t745 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ a : Real, (P : (Real) -> Bool)(a) || P(-a)) → (∃ a : Real, P(a))")))
  let t743 = @term_syntax.parse_term("(e : Real)")
  let t744 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t743]))
  let t742 = @simp.asm_rewrite_tac(@list.List([]))
  let t739 = @term_syntax.parse_term("interval(((a : Cart[Real, M]), (b : Cart[Real, M])))")
  let t740 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t741 = @tactics.map_every(x736 => @tactics.exists_tac(x736), @list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t740, t739]))
  let t735 = @tactics.match_mp_tac(thm_store.get("FRECHET_DERIVATIVE_UNIQUE_WITHIN"))
  let t782 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t735), t741), t742), t744), @tactics.strip_tac), t745), t746), t747), t748), @tactics.conj_tac), t764), t765), t766), @tactics.disch_tac), t767), t770), t771), t772), t779), t780), t781), @calc_rat.real_arith_tac)
  thm_store.set("FRECHET_DERIVATIVE_UNIQUE_WITHIN_OPEN_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ f'' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ a : Cart[Real, M], ∀ b : Cart[Real, M], IN(x, interval((a, b))) && has_derivative(f, f', within(at(x), interval((a, b)))) && has_derivative(f, f'', within(at(x), interval((a, b)))) → f' == f''"), t782))
}

///|
/// FRECHET_DERIVATIVE_AT
fn step_91() -> Unit raise {
  let t783 = @meson.meson_tac(@list.List([thm_store.get("has_derivative"), thm_store.get("FRECHET_DERIVATIVE_WORKS"), thm_store.get("differentiable"), thm_store.get("FRECHET_DERIVATIVE_UNIQUE_AT")]))
  thm_store.set("FRECHET_DERIVATIVE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], has_derivative(f, f', at(x)) → f' == frechet_derivative(f, at(x))"), t783))
}

///|
/// FRECHET_DERIVATIVE_WITHIN_CLOSED_INTERVAL
fn step_92() -> Unit raise {
  let t784 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative"), thm_store.get("FRECHET_DERIVATIVE_WORKS"), thm_store.get("differentiable"), thm_store.get("FRECHET_DERIVATIVE_UNIQUE_WITHIN_CLOSED_INTERVAL")]))
  thm_store.set("FRECHET_DERIVATIVE_WITHIN_CLOSED_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ a : Cart[Real, M], ∀ b : Cart[Real, M], (∀ i : Num, 1 <= i && i <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) → (op_dollar : (Cart[Real, M], Num) -> Real)(a, i) < (op_dollar : (Cart[Real, M], Num) -> Real)(b, i)) && (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(x, (interval : (List[(Cart[Real, M], Cart[Real, M])], Cart[Real, M]) -> Bool)([(a, b)])) && (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f', (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x), (interval : (List[(Cart[Real, M], Cart[Real, M])], Cart[Real, M]) -> Bool)([(a, b)]))) → (frechet_derivative : ((Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]], Cart[Real, M]) -> Cart[Real, N])(f, (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x), (interval : (List[(Cart[Real, M], Cart[Real, M])], Cart[Real, M]) -> Bool)([(a, b)]))) == f'"), t784))
}

///|
/// DIFFERENTIAL_COMPONENT_POS_AT_MINIMUM
fn step_93() -> Unit raise {
  let t856 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INTER"), @topology.thm("IN_BALL"), @vectors.norm_arith(@term_syntax.parse_term("distance(((x : Cart[Real, M]), x + (e : Cart[Real, M]))) == norm(e)"))]))
  let t855 = @list.List([@tactics.first_x_assum(@tactics.match_mp_tac), @calc_rat.asm_real_arith_tac])
  let t854 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL_EQ")]))
  let t853 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) < real_of_num(0)) == (real_of_num(0) < x * -y)"))]))
  let t852 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @vectors.thm("VECTOR_MUL_COMPONENT"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t851 = @tactics.first_assum(fn(x849 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x849
    @simp.rewrite_tac(@list.List([@drule.match_mp(@vectors.thm("LINEAR_CMUL"))(th)]))
  })
  let t848 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(fx : Real) <= (fy : Real) && (a : Real) == -(b : Real) && b < real_of_num(0) → a <= abs(fy - (fx + b))")))
  let t846 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < abs(x)"))
  let t847 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LE_RDIV_EQ"), @vectors.thm("VECTOR_SUB_COMPONENT"), @vectors.thm("VECTOR_ADD_COMPONENT"), t846]))
  let t845 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV2_EQ"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t844 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT"), @real.thm("REAL_INV_MUL"), @calc_rat.real_arith(@term_syntax.parse_term("((d : Real) <= (a : Real) * inv((b : Real)) * (c : Real)) == (d <= c * a / b)"))]))
  let t843 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV"), @real.thm("REAL_ABS_MUL"), @vectors.thm("REAL_ABS_NORM"), @real.thm("REAL_ABS_ABS")]))
  let t842 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t841 = @simp.asm_simp_tac(@list.List([@vectors.thm("COMPONENT_LE_NORM")]))
  let t840 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("abs(op_dollar((y : Cart[Real, _]), (k : Num))) <= norm(y) && !(abs(op_dollar(y, k)) < (e : Real)) → !(norm(y) < e)")))
  let t839 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < abs(x)")), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t838 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL")]))
  let t837 = @simp.asm_rewrite_tac(@list.List([]))
  let t835 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t834 = @tactics.match_mp_tac(@convex.thm("IN_CONVEX_SET"))
  let t836 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) + op_pct((a : Real), (y : Cart[Real, N]) - x) == op_pct(real_of_num(1) - a, x) + op_pct(a, y)"))])), t834), t835), @tactics.disch_tac])
  let t833 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b")))
  let t831 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MIN"), @real.thm("REAL_LT_01"), @misc.thm("REAL_HALF"), @real.thm("REAL_LT_DIV"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t832 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.expand_tac("de"), @tactics.conj_tac), @list.List([@tactics.all_tac, @calc_rat.real_arith_tac])), t831), @tactics.all_tac])
  let t830 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (de : Real) && de <= real_of_num(1)"), @tactics.strip_assume_tac)
  let t828 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_LT_MIN")])), @tactics.strip_tac)
  let t827 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_LT_MIN"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t826 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (de : Real) / (x : Real) → abs(min(real_of_num(1), de / real_of_num(2) / x)) < de / x")))
  let t825 = @simp.expand_tac("de")
  let t829 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")])), t825), t826), t827), t828])
  let t824 = @tactics.subgoal_then(@term_syntax.parse_term("norm(op_pct((de : Real), (y : Cart[Real, M]) - (x : Cart[Real, M]))) < min((d : Real), (e : Real))"), x821 => @tactics.mp_tac(x821))
  let t820 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("VECTOR_ADD_SUB"), @class.thm("NOT_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t816 = @term_syntax.parse_term("(x : Cart[Real, M]) + op_pct((de : Real), (y : Cart[Real, M]) - x)")
  let t819 = @tactics.disch_then(fn(x818 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x817 : @kernel.Thm) => @bool.spec(t816, x817))(x818))
  })
  let t812 = @simp.abbrev_tac(@term_syntax.parse_term("(de : Real) == min(real_of_num(1), min((d : Real), (e : Real)) / real_of_num(2) / norm((y : Cart[Real, M]) - (x : Cart[Real, M])))"))
  let t811 = @tactics.disch_then(@tactics.conjuncts_then2(x805 => @tactics.assume_tac(x805), x808 => @tactics.mp_tac(x808)))
  let t804 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t803 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ"), @class.thm("NOT_EXISTS_THM"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < -(x : Real)) == (x < real_of_num(0))"))]))
  let t799 = @term_syntax.parse_term("-op_dollar((f' : (Cart[Real, M]) -> Cart[Real, N])((y : Cart[Real, M]) - (x : Cart[Real, M])), (k : Num)) / norm(y - x)")
  let t802 = @tactics.disch_then(fn(x801 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x800 : @kernel.Thm) => @bool.spec(t799, x800))(x801))
  })
  let t793 = @simp.gen_rewrite_rule(fn(x792 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x792
  }, @list.List([@topology.thm("LIM_WITHIN")]))
  let t795 = @tactics.first_x_assum(fn(x794 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t793(x794))
  })
  let t788 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))]))
  let t787 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("LINEAR_0"), @vectors.thm("VEC_COMPONENT"), @realax.thm("REAL_LE_REFL")])), @tactics.all_tac])
  let t786 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Real, M]) == (x : Cart[Real, M])"))
  let t785 = @tactics.repeat_tac(@tactics.strip_tac)
  let t857 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_derivative_within")])), t785), t786), t787), t788), @tactics.disch_tac), t795), t802), t803), t804), t811), t812), t819), t820), t824), t829), t830), t832), t833), @tactics.conj_tac), t836), t837), t838), t839), t840), t841), t842), t843), t844), t845), t847), t848), t851), t852), t853), t854), @tactics.conj_tac), t855), t856)
  thm_store.set("DIFFERENTIAL_COMPONENT_POS_AT_MINIMUM", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, ∀ k : Num, ∀ e : Real, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(x, s) && (convex : ((Cart[Real, M]) -> Bool) -> Bool)(s) && (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f', (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x), s)) && real_of_num(0) < e && (∀ w : Cart[Real, M], (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(w, (INTER : ((Cart[Real, M]) -> Bool, (Cart[Real, M]) -> Bool, Cart[Real, M]) -> Bool)(s, (ball : ((Cart[Real, M], Real), Cart[Real, M]) -> Bool)((x, e)))) → (op_dollar : (Cart[Real, N], Num) -> Real)(f(x), k) <= (op_dollar : (Cart[Real, N], Num) -> Real)(f(w), k)) → (∀ y : Cart[Real, M], (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(y, s) → real_of_num(0) <= (op_dollar : (Cart[Real, N], Num) -> Real)(f'(y - x), k))"), t857))
}

///|
/// DIFFERENTIAL_COMPONENT_NEG_AT_MAXIMUM
fn step_94() -> Unit raise {
  let t865 = @simp.asm_simp_tac(@list.List([@calc_int.thm("REAL_LE_NEG2"), @vectors.thm("VECTOR_NEG_COMPONENT"), @real.thm("REAL_NEG_GE0")]))
  let t864 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_NEG")]))
  let t858 = @term_syntax.parse_term("(e : Real)")
  let t859 = @term_syntax.parse_term("(k : Num)")
  let t860 = @term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)")
  let t861 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t862 = @term_syntax.parse_term("(x : Cart[Real, M]) => -(f' : (Cart[Real, M]) -> Cart[Real, N])(x)")
  let t863 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, M]) => -(f : (Cart[Real, M]) -> Cart[Real, N])(x)"), t862, t861, t860, t859, t858]), thm_store.get("DIFFERENTIAL_COMPONENT_POS_AT_MINIMUM")))
  let t866 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t863), t864), t865)
  thm_store.set("DIFFERENTIAL_COMPONENT_NEG_AT_MAXIMUM", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, ∀ k : Num, ∀ e : Real, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(x, s) && (convex : ((Cart[Real, M]) -> Bool) -> Bool)(s) && (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f', (within : (Net[Cart[Real, M]], (Cart[Real, M]) -> Bool) -> Net[Cart[Real, M]])((at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x), s)) && real_of_num(0) < e && (∀ w : Cart[Real, M], (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(w, (INTER : ((Cart[Real, M]) -> Bool, (Cart[Real, M]) -> Bool, Cart[Real, M]) -> Bool)(s, (ball : ((Cart[Real, M], Real), Cart[Real, M]) -> Bool)((x, e)))) → (op_dollar : (Cart[Real, N], Num) -> Real)(f(w), k) <= (op_dollar : (Cart[Real, N], Num) -> Real)(f(x), k)) → (∀ y : Cart[Real, M], (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(y, s) → (op_dollar : (Cart[Real, N], Num) -> Real)(f'(y - x), k) <= real_of_num(0))"), t866))
}

///|
/// DROP_DIFFERENTIAL_POS_AT_MINIMUM
fn step_95() -> Unit raise {
  let t874 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_1"), @arith.thm("LE_REFL")]))
  let t872 = @term_syntax.parse_term("(e : Real)")
  let t873 = @tactics.map_every(x869 => @tactics.exists_tac(x869), @list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, Unit])"), t872]))
  let t868 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIAL_COMPONENT_POS_AT_MINIMUM"))
  let t867 = @simp.rewrite_tac(@list.List([@vectors.thm("drop")]))
  let t875 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t867), @tactics.strip_tac), t868), t873), t874)
  thm_store.set("DROP_DIFFERENTIAL_POS_AT_MINIMUM", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, Unit], ∀ f' : (Cart[Real, N]) -> Cart[Real, Unit], ∀ x : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ e : Real, IN(x, s) && convex(s) && has_derivative(f, f', within(at(x), s)) && real_of_num(0) < e && (∀ w : Cart[Real, N], IN(w, INTER(s, ball((x, e)))) → drop(f(x)) <= drop(f(w))) → (∀ y : Cart[Real, N], IN(y, s) → real_of_num(0) <= drop(f'(y - x)))"), t875))
}

///|
/// DROP_DIFFERENTIAL_NEG_AT_MAXIMUM
fn step_96() -> Unit raise {
  let t883 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_1"), @arith.thm("LE_REFL")]))
  let t881 = @term_syntax.parse_term("(e : Real)")
  let t882 = @tactics.map_every(x878 => @tactics.exists_tac(x878), @list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, Unit])"), t881]))
  let t877 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIAL_COMPONENT_NEG_AT_MAXIMUM"))
  let t876 = @simp.rewrite_tac(@list.List([@vectors.thm("drop")]))
  let t884 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t876), @tactics.strip_tac), t877), t882), t883)
  thm_store.set("DROP_DIFFERENTIAL_NEG_AT_MAXIMUM", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, Unit], ∀ f' : (Cart[Real, N]) -> Cart[Real, Unit], ∀ x : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ e : Real, IN(x, s) && convex(s) && has_derivative(f, f', within(at(x), s)) && real_of_num(0) < e && (∀ w : Cart[Real, N], IN(w, INTER(s, ball((x, e)))) → drop(f(w)) <= drop(f(x))) → (∀ y : Cart[Real, N], IN(y, s) → drop(f'(y - x)) <= real_of_num(0))"), t884))
}

///|
/// DIFFERENTIAL_COMPONENT_ZERO_AT_MAXMIN
fn step_97() -> Unit raise {
  let t956 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && !((y : Real) == real_of_num(0)) → x / y * (y / x) == real_of_num(1)")), @vectors.thm("NORM_EQ_0"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("VECTOR_MUL_LID")]))
  let t955 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t954 = @tactics.first_assum(fn(x952 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x952
    @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@vectors.thm("LINEAR_CMUL"))(th_2))]))
  })
  let t951 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_COMPONENT"))]))
  let t947 = @term_syntax.parse_term("op_star(norm((h : Cart[Real, M])) / (e : Real))")
  let t950 = @tactics.disch_then(fn(x949 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x948 : @kernel.Thm) => @equal.ap_term(t947, x948))(x949))
  })
  let t942 = @calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) <= real_of_num(0) && x <= real_of_num(0)) == (x == real_of_num(0))"))
  let t943 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= -(x : Real) && real_of_num(0) <= x) == (x == real_of_num(0))")), @vectors.thm("VECTOR_NEG_COMPONENT"), t942]))
  let t941 = @tactics.first_assum(fn(x939 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x939
    @simp.rewrite_tac(@list.List([@drule.match_mp(@vectors.thm("LINEAR_NEG"))(th_1)]))
  })
  let t938 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (e : Cart[Real, N]) - x == -e && x + e - x == e"))]))
  let t937 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @real.thm("REAL_DIV_RMUL"), @vectors.thm("NORM_EQ_0"), @realarith.thm("REAL_LT_IMP_LE"), @realax.thm("REAL_LE_REFL")]))
  let t936 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_DIV"), @vectors.thm("REAL_ABS_NORM")]))
  let t935 = @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.norm_arith(@term_syntax.parse_term("distance(((x : Cart[Real, N]), x - (e : Cart[Real, N]))) == norm(e) && distance((x, x + e)) == norm(e)"))]))
  let t934 = @tactics.remove_then("*", fn(x931 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x931
    let t933 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Cart[Real, M]) - op_pct((e : Real) / norm((h : Cart[Real, M])), h)"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Cart[Real, M]) + op_pct((e : Real) / norm((h : Cart[Real, M])), h)"), th)), t933)
  })
  let t929 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_0"), @vectors.thm("VEC_COMPONENT")])), @tactics.all_tac])
  let t930 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(h : Cart[Real, M]) == vec(0)")), t929)
  let t926 = @simp.gen_rewrite_rule(fn(x925 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x925
  }, @list.List([thm_store.get("has_derivative_at")]))
  let t928 = @tactics.first_x_assum(fn(x927 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(t926(x927))
  })
  let t924 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Cart[Real, M])"))
  let t923 = @tactics.disch_then(x920 => @tactics.label_tac("*", x920))
  let t918 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_AT_WITHIN"), @topology.thm("CENTRE_IN_CBALL"), @convex.thm("CONVEX_CBALL"), @realarith.thm("REAL_LT_IMP_LE"), @sets.thm("IN_INTER")]))
  let t911 = @term_syntax.parse_term("(e : Real)")
  let t912 = @term_syntax.parse_term("(k : Num)")
  let t913 = @term_syntax.parse_term("cball(((x : Cart[Real, M]), (e : Real)))")
  let t914 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t915 = @term_syntax.parse_term("(f' : (Cart[Real, M]) -> Cart[Real, N])")
  let t916 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t915, t914, t913, t912, t911]), thm_store.get("DIFFERENTIAL_COMPONENT_POS_AT_MINIMUM")))
  let t906 = @term_syntax.parse_term("(e : Real)")
  let t907 = @term_syntax.parse_term("(k : Num)")
  let t908 = @term_syntax.parse_term("cball(((x : Cart[Real, M]), (e : Real)))")
  let t909 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t910 = @term_syntax.parse_term("(f' : (Cart[Real, M]) -> Cart[Real, N])")
  let t917 = @list.List([@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t910, t909, t908, t907, t906]), thm_store.get("DIFFERENTIAL_COMPONENT_NEG_AT_MAXIMUM"))), t916])
  let t905 = @tactics.first_x_assum(@tactics.disj_cases_tac)
  let t904 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e : Real)"))(@tactics.strip_assume_tac))
  let t903 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t899 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t902 = @tactics.disch_then(fn(x901 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x900 : @kernel.Thm) => @bool.spec(t899, x900))(x901))
  })
  let t893 = @simp.gen_rewrite_rule(fn(x892 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x892
  }, @list.List([@topology.thm("OPEN_CONTAINS_CBALL")]))
  let t895 = @tactics.first_assum(fn(x894 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t893(x894))
  })
  let t888 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(x885 => @tactics.assume_tac(x885)))
  let t957 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t888), t895), t902), t903), t904), t905), t917), t918), t923), t924), t928), t930), t934), t935), t936), t937), t938), t941), t943), t950), t951), t954), t955), t956)
  thm_store.set("DIFFERENTIAL_COMPONENT_ZERO_AT_MAXMIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, ∀ k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(x, s) && (open : ((Cart[Real, M]) -> Bool) -> Bool)(s) && (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f', (at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x)) && ((∀ w : Cart[Real, M], (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(w, s) → (op_dollar : (Cart[Real, N], Num) -> Real)(f(w), k) <= (op_dollar : (Cart[Real, N], Num) -> Real)(f(x), k)) || (∀ w : Cart[Real, M], (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(w, s) → (op_dollar : (Cart[Real, N], Num) -> Real)(f(x), k) <= (op_dollar : (Cart[Real, N], Num) -> Real)(f(w), k))) → (∀ h : Cart[Real, M], (op_dollar : (Cart[Real, N], Num) -> Real)(f'(h), k) == real_of_num(0))"), t957))
}

///|
/// DIFFERENTIAL_ZERO_MAXMIN_COMPONENT
fn step_98() -> Unit raise {
  let t965 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_COMPONENT"), @vectors.thm("FORALL_DOT_EQ_0")]))
  let t964 = @simp.asm_rewrite_tac(@list.List([@topology.thm("CENTRE_IN_BALL"), @topology.thm("OPEN_BALL")]))
  let t959 = @term_syntax.parse_term("(k : Num)")
  let t960 = @term_syntax.parse_term("ball(((x : Cart[Real, M]), (e : Real)))")
  let t961 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t962 = @term_syntax.parse_term("(h : Cart[Real, M]) => matrix_vector_mul(jacobian((f : (Cart[Real, M]) -> Cart[Real, N]), at((x : Cart[Real, M]))), h)")
  let t963 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t962, t961, t960, t959]), thm_store.get("DIFFERENTIAL_COMPONENT_ZERO_AT_MAXMIN")))
  let t958 = @tactics.repeat_tac(@tactics.strip_tac)
  let t966 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("JACOBIAN_WORKS")])), t958), t963), t964), t965)
  thm_store.set("DIFFERENTIAL_ZERO_MAXMIN_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ e : Real, ∀ k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && real_of_num(0) < e && ((∀ y : Cart[Real, M], (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(y, (ball : ((Cart[Real, M], Real), Cart[Real, M]) -> Bool)((x, e))) → (op_dollar : (Cart[Real, N], Num) -> Real)(f(y), k) <= (op_dollar : (Cart[Real, N], Num) -> Real)(f(x), k)) || (∀ y : Cart[Real, M], (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(y, (ball : ((Cart[Real, M], Real), Cart[Real, M]) -> Bool)((x, e))) → (op_dollar : (Cart[Real, N], Num) -> Real)(f(x), k) <= (op_dollar : (Cart[Real, N], Num) -> Real)(f(y), k))) && (differentiable : ((Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, (at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x)) → (op_dollar : (Cart[Cart[Real, M], N], Num) -> Cart[Real, M])((jacobian : ((Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Cart[Cart[Real, M], N])(f, (at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x)), k) == (vec : (Num) -> Cart[Real, M])(0)"), t966))
}

///|
/// DIFFERENTIAL_ZERO_MAXMIN
fn step_99() -> Unit raise {
  let t973 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_EQ")), @vectors.thm("LIFT_NUM"), @class.thm("FUN_EQ_THM"), @vectors.thm("LIFT_DROP")]))
  let t972 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("drop")), @cart.thm("DIMINDEX_1"), @arith.thm("LE_REFL")]))
  let t967 = @term_syntax.parse_term("1")
  let t968 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t969 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t970 = @term_syntax.parse_term("(f' : (Cart[Real, N]) -> Cart[Real, Unit])")
  let t971 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, Unit])"), t970, t969, t968, t967]), thm_store.get("DIFFERENTIAL_COMPONENT_ZERO_AT_MAXMIN")))
  let t974 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t971), t972), t973)
  thm_store.set("DIFFERENTIAL_ZERO_MAXMIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, Unit], ∀ f' : (Cart[Real, N]) -> Cart[Real, Unit], ∀ x : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, IN(x, s) && open(s) && has_derivative(f, f', at(x)) && ((∀ y : Cart[Real, N], IN(y, s) → drop(f(y)) <= drop(f(x))) || (∀ y : Cart[Real, N], IN(y, s) → drop(f(x)) <= drop(f(y)))) → f' == ((v : Cart[Real, N]) => vec(0))"), t974))
}

///|
/// ROLLE
fn step_100() -> Unit raise {
  let t990 = @meson.asm_meson_tac(@list.List([@vectors.thm("INTERVAL_OPEN_SUBSET_CLOSED"), @sets.thm("SUBSET"), @topology.thm("OPEN_INTERVAL")]))
  let t987 = @term_syntax.parse_term("interval(((a : Cart[Real, Unit]), (b : Cart[Real, Unit])))")
  let t988 = @term_syntax.parse_term("(c : Cart[Real, Unit])")
  let t989 = @tactics.map_every(x984 => @tactics.exists_tac(x984), @list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, Unit])"), t988, t987]))
  let t983 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIAL_ZERO_MAXMIN"))
  let t982 = @simp.asm_rewrite_tac(@list.List([]))
  let t981 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Cart[Real, Unit])"))
  let t979 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t980 = @list.List([@meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_REFL")])), t979])
  let t978 = @simp.asm_simp_tac(@list.List([@topology.thm("SEGMENT_1"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t975 = @term_syntax.parse_term("(b : Cart[Real, Unit])")
  let t976 = @term_syntax.parse_term("(a : Cart[Real, Unit])")
  let t977 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, Unit])"), t976, t975]), @paths.thm("CONTINUOUS_IVT_LOCAL_EXTREMUM")))
  let t991 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t977), t978), @tactics.ants_tac), t980), t981), @tactics.disch_tac), t982), t983), t989), t990)
  thm_store.set("ROLLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, Unit], ∀ f' : (Cart[Real, Unit], Cart[Real, Unit]) -> Cart[Real, Unit], ∀ a : Cart[Real, Unit], ∀ b : Cart[Real, Unit], drop(a) < drop(b) && f(a) == f(b) && continuous_on(f, interval([(a, b)])) && (∀ x : Cart[Real, Unit], IN(x, interval((a, b))) → has_derivative(f, f'(x), at(x))) → (∃ x : Cart[Real, Unit], IN(x, interval((a, b))) && f'(x) == ((v : Cart[Real, Unit]) => vec(0)))"), t991))
}

///|
/// MVT
fn step_101() -> Unit raise {
  let t1016 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @realarith.thm("REAL_SUB_LT"), @real.thm("REAL_LT_IMP_NZ")]))
  let t1015 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_SUB_EQ"), @equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("DROP_SUB"), @vectors.thm("DROP_CMUL")]))
  let t1009 = @term_syntax.parse_term("(b : Cart[Real, Unit]) - (a : Cart[Real, Unit])")
  let t1012 = @tactics.disch_then(@tactics.conjuncts_then2(x1003 => @tactics.assume_tac(x1003), fn(x1011 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1010 : @kernel.Thm) => @bool.spec(t1009, x1010))(x1011))
  }))
  let t1002 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t1001 = @simp.simp_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1013 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t1001), t1002), t1012)
  let t998 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CMUL"), thm_store.get("HAS_DERIVATIVE_ID"), @class.thm("ETA_AX")]))
  let t997 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_SUB"))
  let t999 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t997), t998)
  let t1000 = @list.List([@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((fa : Cart[Real, _]) - op_pct((k : Real), (a : Cart[Real, _])) == (fb : Cart[Real, _]) - op_pct(k, (b : Cart[Real, _]))) == (fb - fa == op_pct(k, b - a))"))])), t999])
  let t1014 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUB"), @topology.thm("CONTINUOUS_ON_CMUL"), @topology.thm("CONTINUOUS_ON_ID")])), @tactics.conj_tac), t1000), t1013])
  let t996 = @simp.rewrite_tac(@list.List([]))
  let t992 = @term_syntax.parse_term("(b : Cart[Real, Unit])")
  let t993 = @term_syntax.parse_term("(a : Cart[Real, Unit])")
  let t994 = @term_syntax.parse_term("(k : Cart[Real, Unit]) => (x : Cart[Real, Unit]) => (f' : (Cart[Real, Unit], Cart[Real, Unit]) -> Cart[Real, Unit])(k, x) - op_pct(drop((f : (Cart[Real, Unit]) -> Cart[Real, Unit])((b : Cart[Real, Unit])) - f((a : Cart[Real, Unit]))) / drop(b - a), x)")
  let t995 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Cart[Real, Unit]) => (f : (Cart[Real, Unit]) -> Cart[Real, Unit])(x) - op_pct(drop(f((b : Cart[Real, Unit])) - f((a : Cart[Real, Unit]))) / drop(b - a), x)"), t994, t993, t992]), thm_store.get("ROLLE")))
  let t1017 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t995), t996), @tactics.ants_tac), t1014), t1015), t1016)
  thm_store.set("MVT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, Unit], ∀ f' : (Cart[Real, Unit], Cart[Real, Unit]) -> Cart[Real, Unit], ∀ a : Cart[Real, Unit], ∀ b : Cart[Real, Unit], drop(a) < drop(b) && continuous_on(f, interval([(a, b)])) && (∀ x : Cart[Real, Unit], IN(x, interval((a, b))) → has_derivative(f, f'(x), at(x))) → (∃ x : Cart[Real, Unit], IN(x, interval((a, b))) && f(b) - f(a) == f'(x, b - a))"), t1017))
}

///|
/// MVT_SIMPLE
fn step_102() -> Unit raise {
  let t1023 = @meson.asm_meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_OPEN"), @topology.thm("OPEN_INTERVAL"), thm_store.get("HAS_DERIVATIVE_WITHIN_SUBSET"), @vectors.thm("INTERVAL_OPEN_SUBSET_CLOSED"), @sets.thm("SUBSET")]))
  let t1022 = @meson.asm_meson_tac(@list.List([thm_store.get("differentiable_on"), thm_store.get("differentiable")]))
  let t1024 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_ON")), t1022), t1023])
  let t1021 = @simp.asm_rewrite_tac(@list.List([]))
  let t1020 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1019 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1018 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_FORALL")), @tactics.gen_tac))
  let t1025 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("MVT")), t1018), t1019), t1020), t1021), @tactics.conj_tac), t1024)
  thm_store.set("MVT_SIMPLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, Unit], ∀ f' : (Cart[Real, Unit], Cart[Real, Unit]) -> Cart[Real, Unit], ∀ a : Cart[Real, Unit], ∀ b : Cart[Real, Unit], drop(a) < drop(b) && (∀ x : Cart[Real, Unit], IN(x, interval([(a, b)])) → has_derivative(f, f'(x), within(at(x), interval([(a, b)])))) → (∃ x : Cart[Real, Unit], IN(x, interval((a, b))) && f(b) - f(a) == f'(x, b - a))"), t1025))
}

///|
/// MVT_VERY_SIMPLE
fn step_103() -> Unit raise {
  let t1044 = @simp.simp_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(@vectors.thm("INTERVAL_OPEN_SUBSET_CLOSED"))]))
  let t1043 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1040 = @drule.match_mp(thm_store.get("MVT_SIMPLE"))
  let t1042 = @tactics.disch_then(fn(x1041 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1040(x1041))
  })
  let t1045 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT"), @vectors.thm("DROP_EQ")])), t1042), t1043), t1044)
  let t1036 = @meson.meson_tac(@list.List([@vectors.thm("LINEAR_0")]))
  let t1035 = @simp.rewrite_tac(@list.List([@vectors.thm("INTERVAL_SING"), @sets.thm("IN_SING"), thm_store.get("has_derivative"), @theorems.thm("UNWIND_THM2")]))
  let t1031 = @term_syntax.parse_term("(a : Cart[Real, Unit])")
  let t1034 = @tactics.first_x_assum(fn(x1033 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1032 : @kernel.Thm) => @bool.spec(t1031, x1032))(x1033))
  })
  let t1027 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1046 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL")])), t1027), t1034), t1035), t1036), t1045])
  let t1026 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, Unit]) == (a : Cart[Real, Unit])"))
  let t1047 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1026), t1046)
  thm_store.set("MVT_VERY_SIMPLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, Unit], ∀ f' : (Cart[Real, Unit], Cart[Real, Unit]) -> Cart[Real, Unit], ∀ a : Cart[Real, Unit], ∀ b : Cart[Real, Unit], drop(a) <= drop(b) && (∀ x : Cart[Real, Unit], IN(x, interval([(a, b)])) → has_derivative(f, f'(x), within(at(x), interval([(a, b)])))) → (∃ x : Cart[Real, Unit], IN(x, interval([(a, b)])) && f(b) - f(a) == f'(x, b - a))"), t1047))
}

///|
/// MVT_SEGMENT
fn step_104() -> Unit raise {
  let t1081 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_LID"), @vectors.thm("VECTOR_ADD_RID")]))
  let t1080 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_MUL_LID"), @real.thm("REAL_SUB_REFL")]))
  let t1079 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DROP_VEC")]))
  let t1082 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@convex.thm("SEGMENT_IMAGE_INTERVAL"), @sets.thm("EXISTS_IN_IMAGE")])), t1079), t1080), t1081)
  let t1075 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1074 = @simp.asm_simp_tac(@list.List([@convex.thm("SEGMENT_IMAGE_INTERVAL")]))
  let t1076 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t1074), t1075)
  let t1073 = @simp.rewrite_tac(@list.List([@vectors.thm("LINEAR_ID")]))
  let t1072 = @tactics.match_mp_tac(@vectors.thm("LINEAR_VMUL_DROP"))
  let t1071 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_LINEAR"))
  let t1070 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CONST")]))
  let t1069 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_ADD"))
  let t1068 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(real_of_num(1) - (x : Real), (a : Cart[Real, N])) + op_pct(x, (b : Cart[Real, N])) == a + op_pct(x, b - a)"))]))
  let t1077 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1067 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1061 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1062 = @equal.land_conv(x1061)
      fn(x1063 : @kernel.Term) -> @kernel.Thm raise {
        s1062(x1063)
      }
    })((fn(x1064 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1065 = @equal.abs_conv(x1064)
      fn(x1066 : @kernel.Term) -> @kernel.Thm raise {
        s1065(x1066)
      }
    })(x1067))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_LID"))])), t1068), t1069), t1070), t1071), t1072), t1073), t1076])
  let t1060 = @simp.asm_simp_tac(@list.List([@topology.thm("OPEN_INTERVAL"), @equal.gsym(@convex.thm("SEGMENT_IMAGE_INTERVAL"))]))
  let t1059 = @tactics.match_mp_tac(thm_store.get("DIFF_CHAIN_WITHIN"))
  let t1058 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_INTERVAL")]))
  let t1055 = @drule.match_mp(@meson.meson(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_OPEN")]), @term_syntax.parse_term("IN((a : Cart[Real, _]), (s : (Cart[Real, _]) -> Bool)) → open(s) && has_derivative((f : (Cart[Real, _]) -> Cart[Real, _]), (f' : (Cart[Real, _]) -> Cart[Real, _]), within(at(a), s)) → has_derivative(f, f', at(a))")))
  let t1057 = @tactics.first_assum(fn(x1056 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t1055(x1056))
  })
  let t1078 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])")), @tactics.disch_tac), t1057), t1058), t1059), t1060), @tactics.conj_tac), t1077)
  let t1054 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_ADD"), @topology.thm("CONTINUOUS_ON_VMUL"), @trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("CONTINUOUS_ON_ID"), @vectors.thm("LIFT_SUB"), @topology.thm("CONTINUOUS_ON_SUB")]))
  let t1053 = @simp.asm_simp_tac(@list.List([@equal.gsym(@convex.thm("SEGMENT_IMAGE_INTERVAL"))]))
  let t1083 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE")), t1053), t1054), t1078])), t1082])
  let t1052 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_VEC"), @real.thm("REAL_LT_01"), @trivia.thm("o_THM")]))
  let t1048 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(1)")
  let t1049 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(0)")
  let t1050 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => o((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, Unit])(op_pct(real_of_num(1) - drop(x), (a : Cart[Real, N])) + op_pct(drop(x), (b : Cart[Real, N]))), (x : Cart[Real, Unit]) => op_pct(drop(x), b - a))")
  let t1051 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o((f : (Cart[Real, N]) -> Cart[Real, Unit]), (x : Cart[Real, Unit]) => op_pct(real_of_num(1) - drop(x), (a : Cart[Real, N])) + op_pct(drop(x), (b : Cart[Real, N])))"), t1050, t1049, t1048]), thm_store.get("MVT")))
  let t1084 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1051), t1052), @tactics.ants_tac), t1083)
  thm_store.set("MVT_SEGMENT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, Unit], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, Unit], ∀ a : Cart[Real, N], ∀ b : Cart[Real, N], !(a == b) && continuous_on(f, segment([(a, b)])) && (∀ x : Cart[Real, N], IN(x, segment((a, b))) → has_derivative(f, f'(x), within(at(x), segment((a, b))))) → (∃ c : Cart[Real, N], IN(c, segment((a, b))) && f(b) - f(a) == f'(c, b - a))"), t1084))
}

///|
/// MVT_SEGMENT_SIMPLE
fn step_105() -> Unit raise {
  let t1115 = @meson.meson_tac(@list.List([@vectors.thm("DIST_SYM"), @realarith.thm("REAL_LT_REFL")]))
  let t1114 = @simp.simp_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1113 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("DIST_NZ")), @real.thm("REAL_LT_MIN"), @topology.thm("SEGMENT_CLOSED_OPEN"), @sets.thm("IN_UNION")]))
  let t1110 = @tactics.exists_tac(@term_syntax.parse_term("min(distance(((x : Cart[Real, N]), (a : Cart[Real, N]))), distance((x, (b : Cart[Real, N]))))"))
  let t1111 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("DE_MORGAN_THM")]))), t1110)
  let t1109 = @tactics.first_x_assum(@tactics.disj_cases_then(x1106 => @tactics.subst_all_tac(x1106)))
  let t1112 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("distance(((a : Cart[Real, N]), (b : Cart[Real, N])))")), t1109), t1111])
  let t1105 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, N]) == (a : Cart[Real, N]) || x == (b : Cart[Real, N])"))
  let t1104 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT")]))
  let t1103 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_WITHIN_SET"))
  let t1102 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative_within")]))
  let t1101 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t1100 = @simp.asm_rewrite_tac(@list.List([]))
  let t1096 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1099 = @tactics.first_x_assum(fn(x1098 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1097 : @kernel.Thm) => @bool.spec(t1096, x1097))(x1098))
  })
  let t1092 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, Unit])((x : Cart[Real, N]))"))
  let t1091 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable")]))
  let t1090 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t1089 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable_on")]))
  let t1088 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_ON"))
  let t1087 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(@topology.thm("SEGMENT_OPEN_SUBSET_CLOSED"))]))])
  let t1086 = @simp.asm_rewrite_tac(@list.List([]))
  let t1085 = @tactics.match_mp_tac(thm_store.get("MVT_SEGMENT"))
  let t1116 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1085), t1086), @tactics.conj_tac), t1087), t1088), t1089), t1090), @tactics.disch_tac), t1091), t1092), t1099), t1100), t1101), t1102), @tactics.ap_term_tac), t1103), t1104), t1105), t1112), t1113), t1114), t1115)
  thm_store.set("MVT_SEGMENT_SIMPLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, Unit], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, Unit], ∀ a : Cart[Real, N], ∀ b : Cart[Real, N], !(a == b) && (∀ x : Cart[Real, N], IN(x, segment([(a, b)])) → has_derivative(f, f'(x), within(at(x), segment((a, b))))) → (∃ c : Cart[Real, N], IN(c, segment((a, b))) && f(b) - f(a) == f'(c, b - a))"), t1116))
}

///|
/// MVT_GENERAL
fn step_106() -> Unit raise {
  let t1142 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), @vectors.thm("NORM_CAUCHY_SCHWARZ")]))
  let t1141 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ"), @equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t1140 = @tactics.exists_tac(@term_syntax.parse_term("norm((f : (Cart[Real, Unit]) -> Cart[Real, N])((b : Cart[Real, Unit])) - f((a : Cart[Real, Unit])))"))
  let t1139 = @tactics.match_mp_tac(@real.thm("REAL_LE_LCANCEL_IMP"))
  let t1138 = @list.List([@simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("NORM_0"), @vectors.thm("NORM_POS_LE")])), @tactics.all_tac])
  let t1137 = @class.asm_cases_tac(@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, N])((b : Cart[Real, Unit])) == f((a : Cart[Real, Unit]))"))
  let t1135 = @equal.gsym(@vectors.thm("DOT_RSUB"))
  let t1136 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_THM"), @equal.gsym(@vectors.thm("LIFT_SUB")), t1135, @vectors.thm("LIFT_EQ")]))
  let t1134 = @tactics.disch_then(@tactics.conjuncts_then2(x1128 => @tactics.assume_tac(x1128), x1131 => @tactics.mp_tac(x1131)))
  let t1127 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t1126 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1124 = @simp.asm_simp_tac(@list.List([@class.thm("ETA_AX")]))
  let t1123 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_LIFT_DOT"))
  let t1122 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t1121 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1125 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_LIFT_DOT"), @topology.thm("CONTINUOUS_ON_COMPOSE")])), t1121), t1122), t1123), t1124), @tactics.all_tac])
  let t1117 = @term_syntax.parse_term("(b : Cart[Real, Unit])")
  let t1118 = @term_syntax.parse_term("(a : Cart[Real, Unit])")
  let t1119 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => (t : Cart[Real, Unit]) => lift(dot((f : (Cart[Real, Unit]) -> Cart[Real, N])((b : Cart[Real, Unit])) - f((a : Cart[Real, Unit])), (f' : (Cart[Real, Unit], Cart[Real, Unit]) -> Cart[Real, N])(x, t)))")
  let t1120 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("o(o(lift, (y : Cart[Real, N]) => dot((f : (Cart[Real, Unit]) -> Cart[Real, N])((b : Cart[Real, Unit])) - f((a : Cart[Real, Unit])), y)), f)"), t1119, t1118, t1117]), thm_store.get("MVT")))
  let t1143 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1120), @tactics.ants_tac), t1125), t1126), t1127), t1134), t1136), @tactics.disch_tac), t1137), t1138), t1139), t1140), t1141), t1142)
  thm_store.set("MVT_GENERAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : (Cart[Real, Unit], Cart[Real, Unit]) -> Cart[Real, N], ∀ a : Cart[Real, Unit], ∀ b : Cart[Real, Unit], drop(a) < drop(b) && continuous_on(f, interval([(a, b)])) && (∀ x : Cart[Real, Unit], IN(x, interval((a, b))) → has_derivative(f, f'(x), at(x))) → (∃ x : Cart[Real, Unit], IN(x, interval((a, b))) && norm(f(b) - f(a)) <= norm(f'(x, b - a)))"), t1143))
}

///|
/// DIFFERENTIABLE_BOUND
fn step_107() -> Unit raise {
  let t1191 = @meson.asm_meson_tac(@list.List([@vectors.thm("INTERVAL_OPEN_SUBSET_CLOSED"), @sets.thm("SUBSET")]))
  let t1190 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t1189 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)"))
  let t1188 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_WITHIN_SUBSET"))
  let t1187 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_ADD"), thm_store.get("HAS_DERIVATIVE_CONST"), thm_store.get("HAS_DERIVATIVE_VMUL_DROP"), thm_store.get("HAS_DERIVATIVE_ID")]))
  let t1186 = @tactics.match_mp_tac(thm_store.get("DIFF_CHAIN_WITHIN"))
  let t1185 = @tactics.disch_then(fn(x1183 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1183
    @simp.once_rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(thm_store.get("HAS_DERIVATIVE_WITHIN_OPEN"))(th))]))
  })
  let t1182 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("OPEN_INTERVAL")])), @tactics.all_tac])
  let t1181 = @tactics.subgoal_then(@term_syntax.parse_term("(IN : (Cart[Real, Unit], (Cart[Real, Unit]) -> Bool) -> Bool)((a : Cart[Real, Unit]), (interval : ((Cart[Real, Unit], Cart[Real, Unit]), Cart[Real, Unit]) -> Bool)(((vec : (Num) -> Cart[Real, Unit])(0), (vec : (Num) -> Cart[Real, Unit])(1)))) && (open : ((Cart[Real, Unit]) -> Bool) -> Bool)((interval : ((Cart[Real, Unit], Cart[Real, Unit]), Cart[Real, Unit]) -> Bool)(((vec : (Num) -> Cart[Real, Unit])(0), (vec : (Num) -> Cart[Real, Unit])(1))))"), x1178 => @tactics.mp_tac(x1178))
  let t1177 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, Unit])"))
  let t1175 = @meson.asm_meson_tac(@list.List([thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_WITHIN"), thm_store.get("differentiable"), @topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))
  let t1174 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t1173 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)"))
  let t1172 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUBSET"))
  let t1171 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_ADD"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("CONTINUOUS_ON_VMUL"), @trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_ON_ID")]))
  let t1176 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE")), t1171), t1172), t1173), t1174), t1175), @tactics.all_tac])
  let t1170 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t1169 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@vectors.thm("VECTOR_ADD_LID"), @realax.thm("REAL_LE_TRANS")]))])
  let t1168 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LID")]))
  let t1167 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @vectors.thm("DROP_VEC"), @vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, _]) + op_pct(real_of_num(1), (y : Cart[Real, _]) - x) == y")), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("VECTOR_ADD_RID")]))
  let t1163 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(1)")
  let t1164 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(0)")
  let t1165 = @term_syntax.parse_term("(u : Cart[Real, Unit]) => o((f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M]) + op_pct(drop(u), (y : Cart[Real, M]) - x)), (u : Cart[Real, Unit]) => vec(0) + op_pct(drop(u), y - x))")
  let t1166 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("o((f : (Cart[Real, M]) -> Cart[Real, N]), (u : Cart[Real, Unit]) => (x : Cart[Real, M]) + op_pct(drop(u), (y : Cart[Real, M]) - x))"), t1165, t1164, t1163]), thm_store.get("MVT_GENERAL")))
  let t1162 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @vectors.thm("INTERVAL_OPEN_SUBSET_CLOSED")])), @tactics.all_tac])
  let t1161 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : Cart[Real, Unit], IN(u, interval((vec(0), vec(1)))) → IN((x : Cart[Real, M]) + op_pct(drop(u), (y : Cart[Real, M]) - x), (s : (Cart[Real, M]) -> Bool))"), x1158 => @tactics.assume_tac(x1158))
  let t1156 = @meson.asm_meson_tac(@list.List([@convex.thm("CONVEX_ALT")]))
  let t1155 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, _]) + op_pct((u : Real), (y : Cart[Real, _]) - x) == op_pct(real_of_num(1) - u, x) + op_pct(u, y)"))]))
  let t1154 = @simp.simp_tac(@list.List([@vectors.thm("VEC_COMPONENT"), @arith.thm("LE_REFL"), @cart.thm("DIMINDEX_1")]))
  let t1157 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("IN_INTERVAL"), @vectors.thm("FORALL_DIMINDEX_1"), @vectors.thm("drop")])), t1154), t1155), t1156), @tactics.all_tac])
  let t1153 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : Cart[Real, Unit], IN(u, interval([(vec(0), vec(1))])) → IN((x : Cart[Real, M]) + op_pct(drop(u), (y : Cart[Real, M]) - x), (s : (Cart[Real, M]) -> Bool))"), x1150 => @tactics.assume_tac(x1150))
  let t1149 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("ONORM"), thm_store.get("has_derivative"), @realax.thm("REAL_LE_TRANS"), @vectors.thm("NORM_POS_LE"), @real.thm("REAL_LE_RMUL")])), @tactics.all_tac])
  let t1148 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, M], ∀ y : Cart[Real, M], IN(x, (s : (Cart[Real, M]) -> Bool)) → norm((f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(x, y)) <= (B : Real) * norm(y)"), x1145 => @tactics.assume_tac(x1145))
  let t1144 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1192 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@vectors.thm("NORM_SUB")])), t1144), t1148), t1149), t1153), t1157), t1161), t1162), t1166), t1167), t1168), @tactics.ants_tac), t1169), t1170), @tactics.conj_tac), t1176), t1177), @tactics.disch_tac), t1181), t1182), t1185), t1186), t1187), t1188), t1189), t1190), t1191)
  thm_store.set("DIFFERENTIABLE_BOUND", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ B : Real, convex(s) && (∀ x : Cart[Real, M], IN(x, s) → has_derivative(f, f'(x), within(at(x), s))) && (∀ x : Cart[Real, M], IN(x, s) → onorm(f'(x)) <= B) → (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], IN(x, s) && IN(y, s) → norm(f(x) - f(y)) <= B * norm(x - y))"), t1192))
}

///|
/// ONORM_DERIVATIVES_LE
fn step_108() -> Unit raise {
  let t1274 = @simp.asm_simp_tac(@list.List([@vectors.thm("REAL_ABS_NORM"), @vectors.thm("ONORM")]))
  let t1273 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((g : Real)) <= (x : Real) * (h : Real) → (u : Real) <= (v : Real) && abs(u - v - ((f : Real) - g)) < ((b : Real) - x) * h → f <= b * h")))
  let t1272 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ"), @vectors.thm("NORM_POS_LT"), @vectors.thm("NORM_LIFT")]))
  let t1270 = @equal.gsym(@realax.thm("real_div"))
  let t1271 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(t1270)]))
  let t1269 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t1268 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Cart[Real, M])"))
  let t1267 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t1266 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1265 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT"), @vectors.thm("DIST_0"), @vectors.thm("VECTOR_ADD_SUB"), @vectors.thm("NORM_POS_LT")]))
  let t1264 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@metric.thm("EVENTUALLY_MP")))
  let t1263 = @simp.gen_rewrite_tac(fn(x1260 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1261 = @equal.land_conv(x1260)
    fn(x1262 : @kernel.Term) -> @kernel.Thm raise {
      s1261(x1262)
    }
  }, @list.List([@topology.thm("EVENTUALLY_AT_ZERO")]))
  let t1259 = @simp.asm_simp_tac(@list.List([@topology.thm("ONORM_LE_EVENTUALLY")]))
  let t1256 = @simp.gen_rewrite_rule(fn(x1255 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1255
  }, @list.List([thm_store.get("has_derivative_at")]))
  let t1258 = @tactics.first_assum(@tactics.conjuncts_then(fn(x1257 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1254 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.assume_tac(@bool.conjunct1(x1254))
    })(t1256(x1257))
  }))
  let t1250 = @tactics.first_assum(fn(x1243 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1243
    let t1249 = @simp.gen_rewrite_tac(fn(x1246 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1247 = @equal.land_conv(x1246)
      fn(x1248 : @kernel.Term) -> @kernel.Thm raise {
        s1247(x1248)
      }
    }, @list.List([@equal.gsym(@metric.thm("EVENTUALLY_AND"))]))
    let t1245 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
    @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(th), t1245), t1249)
  })
  let t1242 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LT")]))
  let t1238 = @term_syntax.parse_term("(b : Real) - onorm((g' : (Cart[Real, M]) -> Cart[Real, P]))")
  let t1241 = @tactics.disch_then(fn(x1240 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1239 : @kernel.Thm) => @bool.spec(t1238, x1239))(x1240))
  })
  let t1275 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("tendsto")])), t1241), t1242), t1250), t1258), t1259), t1263), t1264), t1265), t1266), t1267), t1268), @tactics.strip_tac), t1269), t1271), t1272), t1273), t1274)
  let t1234 = @tactics.conv_tac(@vectors.norm_arith)
  let t1233 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LIFT")]))
  let t1232 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t1231 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t1230 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @equal.gsym(@realax.thm("REAL_ADD_LDISTRIB"))]))
  let t1229 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, M])"))
  let t1228 = @tactics.match_mp_tac(@metric.thm("ALWAYS_EVENTUALLY"))
  let t1227 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIM_NULL_COMPARISON")))
  let t1226 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_ADD"))]))
  let t1223 = @drule.match_mp(@topology.thm("LIM_NULL_ADD"))
  let t1225 = @tactics.disch_then(fn(x1224 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1223(x1224))
  })
  let t1219 = @simp.gen_rewrite_tac(fn(x1218 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1212 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1213 = @equal.land_conv(x1212)
      fn(x1214 : @kernel.Term) -> @kernel.Thm raise {
        s1213(x1214)
      }
    })((fn(x1215 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1216 = @equal.once_depth_conv(x1215)
      fn(x1217 : @kernel.Term) -> @kernel.Thm raise {
        s1216(x1217)
      }
    })(x1218))
  }, @list.List([@topology.thm("LIM_NULL_NORM")]))
  let t1211 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t1209 = @simp.gen_rewrite_rule(fn(x1208 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1208
  }, @list.List([thm_store.get("has_derivative_at")]))
  let t1276 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x1210 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1207 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(@bool.conjunct2(x1207))
    })(t1209(x1210))
  })), t1211), t1219), t1225), t1226), t1227), t1228), t1229), t1230), t1231), t1232), t1233), t1234), t1275])
  let t1203 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_gt((y : Cart[Real, M]) => op_pct(inv(norm(y - (x : Cart[Real, M]))), lift(norm((f : (Cart[Real, M]) -> Cart[Real, N])(y) - f(x)) - norm((g : (Cart[Real, M]) -> Cart[Real, P])(y) - g(x)) - (norm((f' : (Cart[Real, M]) -> Cart[Real, N])(y - x)) - norm((g' : (Cart[Real, M]) -> Cart[Real, P])(y - x))))), vec(0), at(x))"), x1200 => @tactics.mp_tac(x1200))
  let t1199 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Real)"))
  let t1198 = @simp.once_rewrite_tac(@list.List([@calc_rat.thm("REAL_LE_TRANS_LTE")]))
  let t1197 = @tactics.disch_then(@tactics.conjuncts_then(x1194 => @tactics.assume_tac(x1194)))
  let t1193 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t1277 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1193), t1197), t1198), t1199), @tactics.disch_tac), t1203), t1276)
  thm_store.set("ONORM_DERIVATIVES_LE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, P], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M]) -> Cart[Real, P], ∀ x : Cart[Real, M], has_derivative(f, f', at(x)) && has_derivative(g, g', at(x)) && eventually((y : Cart[Real, M]) => norm(f(y) - f(x)) <= norm(g(y) - g(x)), at(x)) → onorm(f') <= onorm(g')"), t1277))
}

///|
/// HAS_DERIVATIVE_ZERO_CONSTANT
fn step_109() -> Unit raise {
  let t1284 = @meson.meson_tac(@list.List([]))
  let t1283 = @simp.simp_tac(@list.List([@vectors.thm("NORM_LE_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t1282 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("ONORM_CONST"), @vectors.thm("NORM_0"), @realax.thm("REAL_LE_REFL")]))
  let t1278 = @term_syntax.parse_term("real_of_num(0)")
  let t1279 = @term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)")
  let t1280 = @term_syntax.parse_term("(x : Cart[Real, M]) => (h : Cart[Real, M]) => (vec : (Num) -> Cart[Real, N])(0)")
  let t1281 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t1280, t1279, t1278]), thm_store.get("DIFFERENTIABLE_BOUND")))
  let t1285 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1281), t1282), t1283), t1284)
  thm_store.set("HAS_DERIVATIVE_ZERO_CONSTANT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, convex(s) && (∀ x : Cart[Real, M], IN(x, s) → has_derivative(f, (h : Cart[Real, M]) => vec(0), within(at(x), s))) → (∃ c : Cart[Real, N], ∀ x : Cart[Real, M], IN(x, s) → f(x) == c)"), t1285))
}

///|
/// HAS_DERIVATIVE_ZERO_UNIQUE
fn step_110() -> Unit raise {
  let t1286 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_ZERO_CONSTANT")]))
  thm_store.set("HAS_DERIVATIVE_ZERO_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ a : Cart[Real, _], ∀ c : Cart[Real, _], convex(s) && IN(a, s) && f(a) == c && (∀ x : Cart[Real, _], IN(x, s) → has_derivative(f, (h : Cart[Real, _]) => vec(0), within(at(x), s))) → (∀ x : Cart[Real, _], IN(x, s) → f(x) == c)"), t1286))
}

///|
/// HAS_DERIVATIVE_ZERO_CONNECTED_CONSTANT
fn step_111() -> Unit raise {
  let t1340 = @meson.asm_meson_tac(@list.List([thm_store.get("differentiable")]))
  let t1339 = @simp.asm_simp_tac(@list.List([thm_store.get("DIFFERENTIABLE_ON_EQ_DIFFERENTIABLE_AT")]))
  let t1338 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_ON"))
  let t1341 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_CLOSED_IN_PREIMAGE_CONSTANT")), t1338), t1339), t1340)
  let t1337 = @meson.asm_meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_AT_WITHIN"), @vectors.thm("DIST_SYM"), @vectors.thm("DIST_REFL")]))
  let t1336 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL"), @convex.thm("CONVEX_BALL")]))
  let t1334 = @term_syntax.parse_term("ball(((x : Cart[Real, M]), (e : Real)))")
  let t1335 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t1334]), thm_store.get("HAS_DERIVATIVE_ZERO_CONSTANT")))
  let t1333 = @simp.asm_rewrite_tac(@list.List([]))
  let t1332 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @topology.thm("IN_BALL")]))
  let t1331 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1330 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1329 = @simp.asm_rewrite_tac(@list.List([]))
  let t1325 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t1328 = @tactics.disch_then(fn(x1327 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1326 : @kernel.Thm) => @bool.spec(t1325, x1326))(x1327))
  })
  let t1319 = @simp.gen_rewrite_rule(fn(x1318 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1318
  }, @list.List([@topology.thm("OPEN_CONTAINS_BALL")]))
  let t1321 = @tactics.first_x_assum(fn(x1320 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1319(x1320))
  })
  let t1314 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t1342 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@topology.thm("open_in"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")])), t1314), @tactics.strip_tac), t1321), t1328), t1329), t1330), t1331), t1332), @tactics.strip_tac), t1333), t1335), t1336), t1337), t1341])
  let t1313 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t1309 = @term_syntax.parse_term("{(x : Cart[Real, M]) | IN(x, (s : (Cart[Real, M]) -> Bool)) && (f : (Cart[Real, M]) -> Cart[Real, N])(x) == f((a : Cart[Real, M]))}")
  let t1312 = @tactics.disch_then(fn(x1311 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1310 : @kernel.Thm) => @bool.spec(t1309, x1310))(x1311))
  })
  let t1303 = @simp.gen_rewrite_rule(fn(x1302 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1302
  }, @list.List([@topology.thm("CONNECTED_CLOPEN")]))
  let t1305 = @tactics.first_assum(fn(x1304 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1303(x1304))
  })
  let t1296 = @term_syntax.parse_term("(a : Cart[Real, M])")
  let t1298 = @tactics.disch_then((x1297 : @kernel.Thm) => @tactics.x_choose_tac(t1296, x1297))
  let t1293 = @simp.gen_rewrite_rule(fn(x1292 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1292
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t1295 = @tactics.first_x_assum(fn(x1294 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1293(x1294))
  })
  let t1288 = @simp.asm_rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY")]))
  let t1287 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool) == {}"))
  let t1343 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1287), t1288), t1295), t1298), t1305), t1312), @tactics.ants_tac), t1313), @tactics.conj_tac), t1342)
  thm_store.set("HAS_DERIVATIVE_ZERO_CONNECTED_CONSTANT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, open(s) && connected(s) && (∀ x : Cart[Real, M], IN(x, s) → has_derivative(f, (h : Cart[Real, M]) => vec(0), at(x))) → (∃ c : Cart[Real, N], ∀ x : Cart[Real, M], IN(x, s) → f(x) == c)"), t1343))
}

///|
/// HAS_DERIVATIVE_ZERO_CONNECTED_UNIQUE
fn step_112() -> Unit raise {
  let t1344 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_ZERO_CONNECTED_CONSTANT")]))
  thm_store.set("HAS_DERIVATIVE_ZERO_CONNECTED_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ a : Cart[Real, _], ∀ c : Cart[Real, _], open(s) && connected(s) && IN(a, s) && f(a) == c && (∀ x : Cart[Real, _], IN(x, s) → has_derivative(f, (h : Cart[Real, _]) => vec(0), at(x))) → (∀ x : Cart[Real, _], IN(x, s) → f(x) == c)"), t1344))
}

///|
/// DIFFERENTIABLE_DISCRETE_PREIMAGES
fn step_113() -> Unit raise {
  let t1437 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t1436 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT"), @vectors.thm("NORM_NEG"), @vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM"), @calc_rat.real_arith(@term_syntax.parse_term("inv((x : Real)) * (y : Real) == y / x"))]))
  let t1435 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct((c : Real), (p : Cart[Real, N]) - p) - (v : Cart[Real, N]) == -v"))]))
  let t1434 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t1433 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1432 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @vectors.thm("dist"), @class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP")]))
  let t1428 = @term_syntax.parse_term("(d : Real)")
  let t1431 = @tactics.disch_then(fn(x1430 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1429 : @kernel.Thm) => @bool.spec(t1428, x1429))(x1430))
  })
  let t1422 = @simp.gen_rewrite_rule(fn(x1421 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1421
  }, @list.List([@topology.thm("LIMPT_APPROACHABLE")]))
  let t1424 = @tactics.first_x_assum(fn(x1423 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1422(x1423))
  })
  let t1416 = @tactics.conjuncts_then2(x1410 => @tactics.assume_tac(x1410), x1413 => @tactics.mp_tac(x1413))
  let t1417 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(t1416))
  let t1409 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("VECTOR_SUB_RZERO"), @vectors.vector_arith(@term_syntax.parse_term("op_pct((c : Real), (y : Cart[Real, N]) - ((x : Cart[Real, N]) + (d : Cart[Real, N]))) == op_pct(c, y - x) - op_pct(c, d)"))]))
  let t1408 = @simp.asm_rewrite_tac(@list.List([]))
  let t1404 = @term_syntax.parse_term("(B : Real)")
  let t1407 = @tactics.disch_then(fn(x1406 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1405 : @kernel.Thm) => @bool.spec(t1404, x1405))(x1406))
  })
  let t1400 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_WITHIN")]))
  let t1399 = @tactics.disch_then(@tactics.conjuncts_then2(x1393 => @tactics.assume_tac(x1393), x1396 => @tactics.mp_tac(x1396)))
  let t1391 = @simp.asm_rewrite_tac(@list.List([thm_store.get("has_derivative_within")]))
  let t1392 = @list.List([@meson.asm_meson_tac(@list.List([])), t1391])
  let t1390 = @tactics.subgoal_then(@term_syntax.parse_term("has_derivative((f : (Cart[Real, N]) -> Cart[Real, N]), (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x0 : Cart[Real, N])), within(at(x0), (s : (Cart[Real, N]) -> Bool)))"), x1387 => @tactics.mp_tac(x1387))
  let t1386 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))(@tactics.strip_assume_tac))
  let t1385 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(thm_store.get("has_derivative"))])))
  let t1384 = @simp.asm_simp_tac(@list.List([thm_store.get("LINEAR_FRECHET_DERIVATIVE")]))
  let t1382 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])")
  let t1383 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x0 : Cart[Real, N]))"), t1382]), @vectors.thm("LINEAR_INVERTIBLE_BOUNDED_BELOW_POS")))
  let t1381 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t1380 = @simp.asm_simp_tac(@list.List([@determinants.thm("DET_MATRIX_EQ_0")]))
  let t1379 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("has_derivative")])))
  let t1375 = @term_syntax.parse_term("(x0 : Cart[Real, N])")
  let t1378 = @tactics.first_x_assum(fn(x1377 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1376 : @kernel.Thm) => @bool.spec(t1375, x1376))(x1377))
  })
  let t1369 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @topology.thm("LIM_CONST")]))
  let t1366 = @simp.asm_rewrite_tac(@list.List([]))
  let t1365 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1367 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_SEQUENTIALLY")])), t1365), t1366)
  let t1368 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_ON"), thm_store.get("differentiable_on"), thm_store.get("differentiable")])), t1367])
  let t1370 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("continuous_on((f : (Cart[Real, N]) -> Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"), x1362 => @tactics.mp_tac(x1362)), t1368), t1369])
  let t1361 = @simp.rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t1360 = @tactics.exists_tac(@term_syntax.parse_term("o((f : (Cart[Real, N]) -> Cart[Real, N]), (x : (Num) -> Cart[Real, N]))"))
  let t1359 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @topology.thm("LIM_UNIQUE")))
  let t1358 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : (Num) -> Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t1357 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DELETE"), @sets.thm("IN_ELIM_THM"), @theorems.thm("FORALL_AND_THM")]))
  let t1355 = @simp.gen_rewrite_rule(fn(x1354 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1354
  }, @list.List([@topology.thm("LIMPT_SEQUENTIAL")]))
  let t1371 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1356 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1355(x1356))
  }), t1357), t1358), t1359), t1360), t1361), @tactics.conj_tac), t1370), @tactics.all_tac])
  let t1350 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])((x0 : Cart[Real, N])) == (y : Cart[Real, N])"), x1347 => @tactics.assume_tac(x1347))
  let t1346 = @tactics.x_gen_tac(@term_syntax.parse_term("(x0 : Cart[Real, N])"))
  let t1345 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_ELIM_THM")]))
  let t1438 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1345), t1346), @tactics.strip_tac), t1350), t1371), t1378), t1379), t1380), t1381), t1383), t1384), t1385), t1386), t1390), t1392), t1399), t1400), t1407), t1408), t1409), t1417), t1424), t1431), t1432), t1433), @tactics.gen_tac), @tactics.strip_tac), t1434), t1435), t1436), t1437)
  thm_store.set("DIFFERENTIABLE_DISCRETE_PREIMAGES", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ y : Cart[Real, N], (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), within(at(x), s))) && (∀ x : Cart[Real, N], IN(x, s) && f(x) == y → !(det(matrix(f'(x))) == real_of_num(0))) → {(l : Cart[Real, N]) | IN(l, s) && limit_point_of(l, {(x : Cart[Real, N]) | IN(x, s) && f(x) == y})} == {}"), t1438))
}

///|
/// DIFFERENTIABLE_DISCRETE_PREIMAGES_CLOSED
fn step_114() -> Unit raise {
  let t1448 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_RESTRICT")]))
  let t1445 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIMPT_SUBSET")))
  let t1447 = @tactics.first_x_assum(fn(x1446 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t1445(x1446))
  })
  let t1442 = @simp.rewrite_rule(@list.List([@topology.thm("CLOSED_LIMPT")]))
  let t1444 = @tactics.first_x_assum(fn(x1443 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t1442(x1443))
  })
  let t1449 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(l : Cart[Real, N])")), @tactics.disch_tac), t1444), t1447), t1448)
  let t1441 = @meson.asm_meson_tac(@list.List([]))
  let t1450 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_DISCRETE_PREIMAGES")), t1441), t1449])
  let t1440 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"))
  let t1439 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("∀ s : (_) -> Bool, {(x : _) | IN(x, s) && (P : (_) -> Bool)(x)} == {} && (∀ x : _, P(x) → IN(x, s)) → {(x : _) | P(x)} == {}")))
  let t1451 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1439), t1440), @tactics.conj_tac), t1450)
  thm_store.set("DIFFERENTIABLE_DISCRETE_PREIMAGES_CLOSED", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ y : Cart[Real, N], closed(s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), within(at(x), s))) && (∀ x : Cart[Real, N], IN(x, s) && f(x) == y → !(det(matrix(f'(x))) == real_of_num(0))) → {(l : Cart[Real, N]) | limit_point_of(l, {(x : Cart[Real, N]) | IN(x, s) && f(x) == y})} == {}"), t1451))
}

///|
/// DIFFERENTIABLE_COUNTABLE_PREIMAGES
fn step_115() -> Unit raise {
  let t1456 = @meson.asm_meson_tac(@list.List([]))
  let t1455 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_DISCRETE_PREIMAGES"))
  let t1454 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (R : (_) -> Bool)(x)} == {} → {(x : _) | (P(x) && (Q : (_) -> Bool)(x)) && R(x)} == {}")))
  let t1453 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("DISCRETE_SET")), @sets.thm("IN_ELIM_THM")]))
  let t1452 = @tactics.match_mp_tac(@topology.thm("DISCRETE_IMP_COUNTABLE"))
  let t1457 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1452), t1453), t1454), t1455), t1456)
  thm_store.set("DIFFERENTIABLE_COUNTABLE_PREIMAGES", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ y : Cart[Real, N], (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), within(at(x), s))) && (∀ x : Cart[Real, N], IN(x, s) && f(x) == y → !(det(matrix(f'(x))) == real_of_num(0))) → COUNTABLE({(x : Cart[Real, N]) | IN(x, s) && f(x) == y})"), t1457))
}

///|
/// DIFFERENTIABLE_FINITE_PREIMAGES
fn step_116() -> Unit raise {
  let t1473 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_RESTRICT")]))
  let t1472 = @tactics.match_mp_tac(@topology.thm("DISCRETE_EQ_FINITE_COMPACT"))
  let t1471 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t1468 = @drule.match_mp(thm_store.get("DIFFERENTIABLE_DISCRETE_PREIMAGES"))
  let t1470 = @tactics.disch_then(fn(x1469 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1468(x1469))
  })
  let t1464 = @tactics.disch_then(@tactics.conjuncts_then2(x1458 => @tactics.assume_tac(x1458), x1461 => @tactics.mp_tac(x1461)))
  let t1474 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1464), t1470), t1471), t1472), t1473)
  thm_store.set("DIFFERENTIABLE_FINITE_PREIMAGES", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ y : Cart[Real, N], compact(s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), within(at(x), s))) && (∀ x : Cart[Real, N], IN(x, s) && f(x) == y → !(det(matrix(f'(x))) == real_of_num(0))) → FINITE({(x : Cart[Real, N]) | IN(x, s) && f(x) == y})"), t1474))
}

///|
/// DIFFERENTIABLE_FINITE_PREIMAGES_GEN
fn step_117() -> Unit raise {
  let t1482 = @simp.asm_simp_tac(@list.List([@sets.thm("SUBSET_RESTRICT")]))
  let t1481 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"))
  let t1480 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_WITHIN_SUBSET"))
  let t1479 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1478 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t1477 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t1476 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_FINITE_PREIMAGES"))
  let t1475 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | IN(x, (s : (_) -> Bool)) && (f : (_) -> _)(x) == (y : _)} == {(x : _) | IN(x, {(x : _) | IN(x, s) && f(x) == y}) && f(x) == y}"))]))
  let t1483 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1475), t1476), t1477), t1478), t1479), t1480), t1481), t1482)
  thm_store.set("DIFFERENTIABLE_FINITE_PREIMAGES_GEN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ y : Cart[Real, N], compact({(x : Cart[Real, N]) | IN(x, s) && f(x) == y}) && (∀ x : Cart[Real, N], IN(x, s) && f(x) == y → has_derivative(f, f'(x), within(at(x), s))) && (∀ x : Cart[Real, N], IN(x, s) && f(x) == y → !(det(matrix(f'(x))) == real_of_num(0))) → FINITE({(x : Cart[Real, N]) | IN(x, s) && f(x) == y})"), t1483))
}

///|
/// HAS_DERIVATIVE_INVERSE_WITHIN
fn step_118() -> Unit raise {
  let t1604 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1603 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ")]))
  let t1602 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV2_EQ"), @real.thm("REAL_LE_RMUL_EQ")]))
  let t1601 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(e : Real) * (inv((B : Real)) / (C : Real)) * (n : Real) == n / B * e / C"))]))
  let t1600 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t1599 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_INV_MUL")]))
  let t1596 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@realax.thm("REAL_LE_TRANS")))
  let t1598 = @tactics.first_x_assum(fn(x1597 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t1596(x1597))
  })
  let t1595 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_RDIV_EQ"))]))
  let t1594 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1593 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@realax.thm("REAL_LE_TRANS")))
  let t1592 = @tactics.first_x_assum(fn(x1581 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x1581
    let t1586 = @drule.part_match(@equal.lhand, th_1)
    fn(x1591 : @tactics.Goal) -> @tactics.Goalstate raise {
      (fn(x1590 : @tactics.Goal) -> @tactics.Tactic raise {
        (fn(x1588 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x1587 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t1586(x1587))
          })(@equal.lhand(x1588))
        })((fn(x1589 : @tactics.Goal) -> @kernel.Term {
          x1589.1
        })(x1590))
      })(x1591)(x1591)
    }
  })
  let t1579 = @tactics.conv_tac(@vectors.norm_arith)
  let t1578 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_SUB")]))
  let t1580 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))), t1578), t1579), @tactics.all_tac])
  let t1576 = @term_syntax.parse_term("norm((g' : (Cart[Real, N]) -> Cart[Real, M])((f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M])) - f((a : Cart[Real, M])) - (f' : (Cart[Real, M]) -> Cart[Real, N])(x - a)))")
  let t1577 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t1576)
  let t1574 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ"))]))
  let t1573 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1572 = @simp.asm_simp_tac(@list.List([]))
  let t1570 = @term_syntax.parse_term("(B : Real) * norm((f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M])) - f((a : Cart[Real, M])))")
  let t1571 = @tactics.trans_tac(@realarith.thm("REAL_LET_TRANS"))(t1570)
  let t1575 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1571), t1572), t1573), t1574), @tactics.disch_tac])
  let t1566 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t1569 = @tactics.first_x_assum(fn(x1568 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1567 : @kernel.Thm) => @bool.spec(t1566, x1567))(x1568))
  })
  let t1562 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1561 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t1560 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MIN"), @real.thm("REAL_LT_DIV")]))
  let t1559 = @tactics.exists_tac(@term_syntax.parse_term("min((k : Real), (d : Real) / (B : Real))"))
  let t1558 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t1557 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_LT_MUL")]))
  let t1553 = @term_syntax.parse_term("(e : Real) / ((B : Real) * (C : Real))")
  let t1556 = @tactics.first_x_assum(fn(x1555 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1554 : @kernel.Thm) => @bool.spec(t1553, x1554))(x1555))
  })
  let t1549 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1547 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_INV_MUL"), @real.thm("REAL_INV_INV")]))
  let t1546 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_RDIV_EQ")), @misc.thm("REAL_HALF")]))
  let t1545 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1544 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t1541 = @drule.match_mp(@vectors.norm_arith(@term_syntax.parse_term("norm((y : Cart[Real, N]) - (b : Cart[Real, N]) - (f' : Cart[Real, N])) <= (B : Real) / real_of_num(2) * norm((x : Cart[Real, M]) - (a : Cart[Real, M])) → norm(x - a) * B <= norm(f') → norm(y - b) >= B / real_of_num(2) * norm(x - a)")))
  let t1543 = @tactics.disch_then(fn(x1542 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1541(x1542))
  })
  let t1537 = @simp.asm_rewrite_tac(@list.List([]))
  let t1533 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t1536 = @tactics.first_x_assum(fn(x1535 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1534 : @kernel.Thm) => @bool.spec(t1533, x1534))(x1535))
  })
  let t1529 = @simp.asm_rewrite_tac(@list.List([]))
  let t1528 = @tactics.disch_then(fn(x1525 : @kernel.Thm) -> @tactics.Tactic {
    let th = x1525
    let t1527 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.repeat_tac(@tactics.disch_tac), t1527)
  })
  let t1524 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t1523 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1522 = @simp.rewrite_tac(@list.List([]))
  let t1521 = @tactics.match_mp_tac(@theorems.thm("MONO_AND"))
  let t1520 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1519 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1518 = @simp.asm_simp_tac(@list.List([@theorems.thm("IMP_CONJ"), @sets.thm("FORALL_IN_IMAGE"), @vectors.thm("dist")]))
  let t1514 = @term_syntax.parse_term("(d : Real)")
  let t1517 = @tactics.disch_then(fn(x1516 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1515 : @kernel.Thm) => @bool.spec(t1514, x1515))(x1516))
  })
  let t1508 = @simp.gen_rewrite_rule(fn(x1507 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1507
  }, @list.List([@topology.thm("continuous_within")]))
  let t1510 = @tactics.first_x_assum(fn(x1509 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1508(x1509))
  })
  let t1503 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t1502 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t1498 = @term_syntax.parse_term("(B : Real) / real_of_num(2)")
  let t1501 = @tactics.first_x_assum(fn(x1500 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1499 : @kernel.Thm) => @bool.spec(t1498, x1499))(x1500))
  })
  let t1494 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)"))]))
  let t1493 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) / (B : Real)"))
  let t1492 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))(@tactics.strip_assume_tac))
  let t1491 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1548 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f' : (Cart[Real, M]) -> Cart[Real, N])"), @vectors.thm("LINEAR_INJECTIVE_BOUNDED_BELOW_POS"))), @tactics.ants_tac), t1491), t1492), t1493), t1494), t1501), t1502), t1503), t1510), t1517), t1518), t1519), t1520), t1521), t1522), t1523), t1524), t1528), t1529), @tactics.disch_tac), t1536), t1537), t1543), t1544), t1545), t1546), t1547), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1490 = @tactics.subgoal_then(@term_syntax.parse_term("∃ B : Real, ∃ k : Real, real_of_num(0) < B && real_of_num(0) < k && (∀ x : Cart[Real, M], IN(x, (s : (Cart[Real, M]) -> Bool)) && norm((f : (Cart[Real, M]) -> Cart[Real, N])(x) - f((a : Cart[Real, M]))) < k → norm(x - a) <= B * norm(f(x) - f(a)))"), @tactics.strip_assume_tac)
  let t1489 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(C : Real)"))(@tactics.strip_assume_tac))
  let t1488 = @simp.asm_rewrite_tac(@list.List([]))
  let t1487 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(g' : (Cart[Real, N]) -> Cart[Real, M])"), @vectors.thm("LINEAR_BOUNDED_POS")))
  let t1486 = @simp.asm_simp_tac(@list.List([@theorems.thm("IMP_CONJ"), @sets.thm("FORALL_IN_IMAGE")]))
  let t1485 = @simp.asm_rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_ALT")]))
  let t1484 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))
  let t1605 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1484), t1485), @tactics.strip_tac), t1486), t1487), t1488), t1489), t1490), t1548), t1549), @tactics.disch_tac), t1556), t1557), t1558), t1559), t1560), t1561), t1562), t1569), @tactics.ants_tac), t1575), t1577), @tactics.conj_tac), t1580), t1592), t1593), t1594), t1595), t1598), t1599), t1600), t1601), t1602), t1603), t1604)
  thm_store.set("HAS_DERIVATIVE_INVERSE_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, M], ∀ g' : (Cart[Real, N]) -> Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, ∀ a : Cart[Real, M], IN(a, s) && (∀ x : Cart[Real, M], IN(x, s) → g(f(x)) == x) && has_derivative(f, f', within(at(a), s)) && linear(g') && o(g', f') == I && continuous(g, within(at(f(a)), IMAGE(f, s))) → has_derivative(g, g', within(at(f(a)), IMAGE(f, s)))"), t1605))
}

///|
/// HAS_DERIVATIVE_INVERSE_BASIC
fn step_119() -> Unit raise {
  let t1756 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_MUL_SYM"), @realarith.thm("REAL_LT_TRANS")]))
  let t1755 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LE_LDIV_EQ")]))
  let t1754 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1753 = @simp.asm_simp_tac(@list.List([@realax.thm("real_div"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @real.thm("REAL_LE_LMUL_EQ")]))
  let t1752 = @list.List([@meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_TRANS")])), @tactics.all_tac])
  let t1751 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real) / (B : Real) * norm((g : (Cart[Real, N]) -> Cart[Real, M])((z : Cart[Real, N])) - g((y : Cart[Real, N])))"))
  let t1750 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1749 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t1748 = @simp.asm_rewrite_tac(@list.List([]))
  let t1747 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Real)"))
  let t1746 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1745 = @simp.asm_rewrite_tac(@list.List([]))
  let t1743 = @term_syntax.parse_term("(d' : Real)")
  let t1744 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(d : Real)"), t1743]), @real.thm("REAL_DOWN2")))
  let t1742 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d' : Real)"))(@tactics.strip_assume_tac))
  let t1741 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV")]))
  let t1737 = @term_syntax.parse_term("(e : Real) / (B : Real)")
  let t1740 = @tactics.first_x_assum(fn(x1739 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1738 : @kernel.Thm) => @bool.spec(t1737, x1738))(x1739))
  })
  let t1733 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1732 = @simp.asm_rewrite_tac(@list.List([]))
  let t1731 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_AT_ALT")]))
  let t1729 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_TRIANGLE_SUB")]))
  let t1728 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1727 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("norm((dg : Cart[Real, _])) <= norm((dg' : Cart[Real, _])) + norm(dg - dg') && real_of_num(2) * (real_of_num(1) - (h : Real)) * norm(dg) == real_of_num(1) * norm(dg) && norm(dg') <= (c : Real) * norm((d : Cart[Real, _])) → norm(dg - dg') <= h * norm(dg) → norm(dg) <= real_of_num(2) * c * norm(d)")))
  let t1726 = @simp.rewrite_tac(@list.List([]))
  let t1725 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t1724 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t1723 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1722 = @tactics.disch_then(@tactics.conjuncts_then2(x1716 => @tactics.assume_tac(x1716), x1719 => @tactics.mp_tac(x1719)))
  let t1715 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t1714 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t1713 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1712 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1708 = @term_syntax.parse_term("real_of_num(1) / real_of_num(2)")
  let t1711 = @tactics.first_x_assum(fn(x1710 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1709 : @kernel.Thm) => @bool.spec(t1708, x1709))(x1710))
  })
  let t1730 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * (C : Real)")), t1711), t1712), t1713), t1714), t1715), t1722), t1723), t1724), t1725), t1726), t1727), t1728), t1729), @tactics.all_tac])
  let t1704 = @tactics.subgoal_then(@term_syntax.parse_term("∃ B : Real, ∃ d : Real, real_of_num(0) < B && real_of_num(0) < d && (∀ z : Cart[Real, N], norm(z - (y : Cart[Real, N])) < d → norm((g : (Cart[Real, N]) -> Cart[Real, M])(z) - g(y)) <= B * norm(z - y))"), @tactics.strip_assume_tac)
  let t1702 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_REFL"), @realarith.thm("REAL_LT_TRANS")]))
  let t1701 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("-((gz : Cart[Real, N]) - (gy : Cart[Real, N]) - ((z : Cart[Real, N]) - (y : Cart[Real, N]))) == z - y - (gz - gy)"))]))
  let t1700 = @simp.gen_rewrite_tac(fn(x1697 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1698 = @equal.land_conv(x1697)
    fn(x1699 : @kernel.Term) -> @kernel.Thm raise {
      s1698(x1699)
    }
  }, @list.List([@equal.gsym(@vectors.thm("NORM_NEG"))]))
  let t1696 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_SUB")]))
  let t1695 = @simp.asm_rewrite_tac(@list.List([]))
  let t1694 = @tactics.exists_tac(@term_syntax.parse_term("norm((g' : (Cart[Real, N]) -> Cart[Real, M])((f : (Cart[Real, M]) -> Cart[Real, N])((g : (Cart[Real, N]) -> Cart[Real, M])((z : Cart[Real, N]))) - (y : Cart[Real, N]) - (f' : (Cart[Real, M]) -> Cart[Real, N])(g(z) - g(y))))"))
  let t1693 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1692 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_TRANS"), @real.thm("REAL_LE_LMUL_EQ")]))])
  let t1691 = @tactics.exists_tac(@term_syntax.parse_term("(C : Real) * norm((f : (Cart[Real, M]) -> Cart[Real, N])((g : (Cart[Real, N]) -> Cart[Real, M])((z : Cart[Real, N]))) - (y : Cart[Real, N]) - (f' : (Cart[Real, M]) -> Cart[Real, N])(g(z) - g(y)))"))
  let t1690 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1689 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @real.thm("REAL_LE_RMUL"), @real.thm("REAL_DIV_LMUL"), @real.thm("REAL_EQ_IMP_LE"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("NORM_POS_LE")]))])
  let t1688 = @tactics.exists_tac(@term_syntax.parse_term("(C : Real) * ((e : Real) / C * norm((g : (Cart[Real, N]) -> Cart[Real, M])((z : Cart[Real, N])) - g((y : Cart[Real, N]))))"))
  let t1687 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1686 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t1685 = @simp.asm_rewrite_tac(@list.List([]))
  let t1684 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t1683 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1682 = @simp.asm_rewrite_tac(@list.List([]))
  let t1680 = @term_syntax.parse_term("(d2 : Real)")
  let t1681 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(d1 : Real)"), t1680]), @real.thm("REAL_DOWN2")))
  let t1679 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d2 : Real)"))(@tactics.strip_assume_tac))
  let t1678 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("dist")]))
  let t1675 = @simp.gen_rewrite_rule(fn(x1674 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1674
  }, @list.List([@topology.thm("open_def")]))
  let t1671 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t1677 = @tactics.first_x_assum(fn(x1676 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1673 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x1672 : @kernel.Thm) => @bool.spec(t1671, x1672))(x1673))
    })(t1675(x1676))
  })
  let t1667 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d1 : Real)"))(@tactics.strip_assume_tac))
  let t1666 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("dist")]))
  let t1662 = @term_syntax.parse_term("(d0 : Real)")
  let t1665 = @tactics.disch_then(fn(x1664 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1663 : @kernel.Thm) => @bool.spec(t1662, x1663))(x1664))
  })
  let t1656 = @simp.gen_rewrite_rule(fn(x1655 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1655
  }, @list.List([@topology.thm("continuous_at")]))
  let t1658 = @tactics.first_x_assum(fn(x1657 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1656(x1657))
  })
  let t1648 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, M])((z : Cart[Real, N]))")
  let t1645 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t1651 = @tactics.disch_then(fn(x1650 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1647 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.assume_tac(((x1646 : @kernel.Thm) => @bool.gen(t1645, x1646))(x1647))
    })(((x1649 : @kernel.Thm) => @bool.spec(t1648, x1649))(x1650))
  })
  let t1640 = @tactics.conjuncts_then2(x1634 => @tactics.assume_tac(x1634), x1637 => @tactics.mp_tac(x1637))
  let t1641 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d0 : Real)"))(t1640))
  let t1633 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV")]))
  let t1629 = @term_syntax.parse_term("(e : Real) / (C : Real)")
  let t1632 = @tactics.disch_then(@tactics.conjuncts_then2(x1623 => @tactics.assume_tac(x1623), fn(x1631 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1630 : @kernel.Thm) => @bool.spec(t1629, x1630))(x1631))
  }))
  let t1620 = @simp.gen_rewrite_rule(fn(x1619 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1619
  }, @list.List([thm_store.get("HAS_DERIVATIVE_AT_ALT")]))
  let t1622 = @tactics.first_x_assum(fn(x1621 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1620(x1621))
  })
  let t1703 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)")), @tactics.disch_tac), t1622), t1632), t1633), t1641), t1651), t1658), t1665), t1666), t1667), t1677), t1678), t1679), t1681), t1682), t1683), t1684), @tactics.strip_tac), t1685), t1686), @tactics.disch_tac), t1687), t1688), @tactics.conj_tac), t1689), t1690), t1691), @tactics.conj_tac), t1692), t1693), t1694), t1695), t1696), t1700), t1701), t1702), @tactics.all_tac])
  let t1615 = @tactics.subgoal_then(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ d : Real, real_of_num(0) < d && (∀ z : Cart[Real, N], norm(z - (y : Cart[Real, N])) < d → norm((g : (Cart[Real, N]) -> Cart[Real, M])(z) - g(y) - (g' : (Cart[Real, N]) -> Cart[Real, M])(z - y)) <= e * norm(g(z) - g(y))))"), x1612 => @tactics.assume_tac(x1612))
  let t1609 = @drule.match_mp(@vectors.thm("LINEAR_BOUNDED_POS"))
  let t1607 = @term_syntax.parse_term("(C : Real)")
  let t1611 = @tactics.first_assum(fn(x1610 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x1608 : @kernel.Thm) => @tactics.x_choose_tac(t1607, x1608))(t1609(x1610))
  })
  let t1606 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1757 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")])), t1606), t1611), t1615), t1703), t1704), t1730), t1731), t1732), t1733), @tactics.disch_tac), t1740), t1741), t1742), t1744), t1745), t1746), t1747), @tactics.strip_tac), t1748), t1749), @tactics.disch_tac), t1750), t1751), @tactics.conj_tac), t1752), t1753), t1754), t1755), t1756)
  thm_store.set("HAS_DERIVATIVE_INVERSE_BASIC", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, M], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, M], ∀ t : (Cart[Real, N]) -> Bool, ∀ y : Cart[Real, N], has_derivative(f, f', at(g(y))) && linear(g') && o(g', f') == I && continuous(g, at(y)) && open(t) && IN(y, t) && (∀ z : Cart[Real, N], IN(z, t) → f(g(z)) == z) → has_derivative(g, g', at(y))"), t1757))
}

///|
/// HAS_DERIVATIVE_INVERSE_BASIC_X
fn step_120() -> Unit raise {
  let t1758 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_INVERSE_BASIC")]))
  thm_store.set("HAS_DERIVATIVE_INVERSE_BASIC_X", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, M], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, M], ∀ t : (Cart[Real, N]) -> Bool, ∀ x : Cart[Real, M], has_derivative(f, f', at(x)) && linear(g') && o(g', f') == I && continuous(g, at(f(x))) && g(f(x)) == x && open(t) && IN(f(x), t) && (∀ y : Cart[Real, N], IN(y, t) → f(g(y)) == y) → has_derivative(g, g', at(f(x)))"), t1758))
}

///|
/// HAS_DERIVATIVE_INVERSE_DIEUDONNE
fn step_121() -> Unit raise {
  let t1762 = @meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_AT"), @sets.thm("IN_IMAGE")]))
  let t1761 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((f : (Cart[Real, M]) -> Cart[Real, N]), (s : (Cart[Real, M]) -> Bool))"))
  let t1760 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, M]) -> Cart[Real, N])"))
  let t1759 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_INVERSE_BASIC_X"))
  let t1763 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1759), t1760), t1761), t1762)
  thm_store.set("HAS_DERIVATIVE_INVERSE_DIEUDONNE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, open(s) && open(IMAGE(f, s)) && continuous_on(f, s) && continuous_on(g, IMAGE(f, s)) && (∀ x : Cart[Real, M], IN(x, s) → g(f(x)) == x) → (∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, M], ∀ x : Cart[Real, M], IN(x, s) && has_derivative(f, f', at(x)) && linear(g') && o(g', f') == I → has_derivative(g, g', at(f(x))))"), t1763))
}

///|
/// HAS_DERIVATIVE_INVERSE
fn step_122() -> Unit raise {
  let t1767 = @meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_INTERIOR"), @topology.thm("CONTINUOUS_ON_INVERSE"), @topology.thm("OPEN_INTERIOR"), @sets.thm("IN_IMAGE"), @topology.thm("INTERIOR_SUBSET"), @sets.thm("SUBSET")]))
  let t1766 = @tactics.exists_tac(@term_syntax.parse_term("interior(IMAGE((f : (Cart[Real, M]) -> Cart[Real, N]), (s : (Cart[Real, M]) -> Bool)))"))
  let t1765 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, M]) -> Cart[Real, N])"))
  let t1764 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_INVERSE_BASIC_X"))
  let t1768 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1764), t1765), t1766), t1767)
  thm_store.set("HAS_DERIVATIVE_INVERSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, M], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, ∀ x : Cart[Real, M], compact(s) && IN(x, s) && IN(f(x), interior(IMAGE(f, s))) && continuous_on(f, s) && (∀ x : Cart[Real, M], IN(x, s) → g(f(x)) == x) && has_derivative(f, f', at(x)) && linear(g') && o(g', f') == I → has_derivative(g, g', at(f(x)))"), t1768))
}

///|
/// BROUWER_SURJECTIVE
fn step_123() -> Unit raise {
  let t1770 = @simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_ADD"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("CONTINUOUS_ON_SUB"), @degree.thm("BROUWER"), @sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @topology.thm("CONTINUOUS_ON_ID")]))
  let t1769 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((f : (Cart[Real, N]) -> Cart[Real, N])((y : Cart[Real, N])) == (x : Cart[Real, N])) == (x + (y - f(y)) == y)"))]))
  let t1771 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1769), t1770)
  thm_store.set("BROUWER_SURJECTIVE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, compact(t) && convex(t) && !(t == {}) && continuous_on(f, t) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, s) && IN(y, t) → IN(x + (y - f(y)), t)) → (∀ x : Cart[Real, N], IN(x, s) → (∃ y : Cart[Real, N], IN(y, t) && f(y) == x))"), t1771))
}

///|
/// BROUWER_SURJECTIVE_CBALL
fn step_124() -> Unit raise {
  let t1774 = @simp.asm_simp_tac(@list.List([@topology.thm("CBALL_EQ_EMPTY"), @realarith.thm("REAL_LT_IMP_LE"), @realarith.thm("REAL_NOT_LT")]))
  let t1773 = @simp.asm_rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL"), @convex.thm("CONVEX_CBALL")]))
  let t1772 = @tactics.match_mp_tac(thm_store.get("BROUWER_SURJECTIVE"))
  let t1775 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1772), t1773), t1774)
  thm_store.set("BROUWER_SURJECTIVE_CBALL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ a : Cart[Real, N], ∀ e : Real, real_of_num(0) < e && continuous_on(f, cball((a, e))) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, s) && IN(y, cball((a, e))) → IN(x + (y - f(y)), cball((a, e)))) → (∀ x : Cart[Real, N], IN(x, s) → (∃ y : Cart[Real, N], IN(y, cball((a, e))) && f(y) == x))"), t1775))
}

///|
/// SUSSMANN_OPEN_MAPPING
fn step_125() -> Unit raise {
  let t1897 = @meson.asm_meson_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist"), @vectors.thm("NORM_SUB"), @realarith.thm("REAL_LT_IMP_LE"), @realax.thm("REAL_LE_TRANS")]))
  let t1896 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_RDIV_EQ"))]))
  let t1895 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1894 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_NEG")]))
  let t1893 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real) * norm((z : Cart[Real, N]) - (f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M])))"))
  let t1892 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1891 = @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist"), @vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (x + (y : Cart[Real, N])) == -y"))]))
  let t1888 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))
  let t1890 = @tactics.first_assum(fn(x1889 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t1888(x1889))
  })
  let t1887 = @simp.rewrite_tac(@list.List([]))
  let t1886 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, M]) + (g' : (Cart[Real, N]) -> Cart[Real, M])((z : Cart[Real, N]) - (f : (Cart[Real, M]) -> Cart[Real, N])(x))"))
  let t1885 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t1884 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : Cart[Real, N])"))(fn(x1883 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x1883))
  }))
  let t1882 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(@topology.thm("BALL_SUBSET_CBALL"))]))
  let t1881 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t1880 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t1879 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1878 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @sets.thm("SUBSET")]))
  let t1877 = @tactics.disch_then(fn(x1874 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1874
    let t1876 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(e : Real) / real_of_num(2)")), t1876)
  })
  let t1873 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERIOR")]))
  let t1871 = @meson.asm_meson_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ"), @realax.thm("REAL_MUL_SYM"), @topology.thm("IN_CBALL"), @vectors.thm("dist"), @vectors.thm("DIST_SYM")]))
  let t1870 = @simp.asm_rewrite_tac(@list.List([]))
  let t1869 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real) * norm((z : Cart[Real, N]) - (f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M])))"))
  let t1868 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1867 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LE_LDIV_EQ")]))
  let t1866 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) / real_of_num(2) * (b : Real) * (x : Real) <= (e : Real) * (real_of_num(1) / real_of_num(2))) == (x * b <= e)"))]))
  let t1865 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1864 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_INV_MUL"), @realax.thm("REAL_MUL_ASSOC")]))
  let t1863 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((e : Real) / real_of_num(2) <= e - (x : Real)) == (x <= e / real_of_num(2))"))]))
  let t1862 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist")])), @tactics.all_tac])
  let t1861 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real) / real_of_num(2)"))
  let t1860 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1857 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (a : Real) → (y : Real) <= (b : Real) - a → x + y <= b")))
  let t1859 = @tactics.first_x_assum(fn(x1858 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t1857(x1858))
  })
  let t1856 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_TRIANGLE")]))
  let t1855 = @tactics.exists_tac(@term_syntax.parse_term("norm((f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M]) + (g' : (Cart[Real, N]) -> Cart[Real, M])((z : Cart[Real, N]) - f(x))) - z) + norm(f(x) - (y : Cart[Real, N]))"))
  let t1854 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1853 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(f0 : Cart[Real, N]) - ((y : Cart[Real, N]) + ((z : Cart[Real, N]) - (f1 : Cart[Real, N]))) == f1 - z + (f0 - y)"))]))
  let t1852 = @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist")]))
  let t1851 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) - (b : Cart[Real, N]) - ((c : Cart[Real, N]) - b) == a - c"))]))
  let t1849 = @meson.asm_meson_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist"), @vectors.thm("NORM_SUB"), @realarith.thm("REAL_LET_TRANS")]))
  let t1848 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ"))]))
  let t1847 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1846 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_NEG")]))
  let t1845 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real) * norm((z : Cart[Real, N]) - (f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M])))"))
  let t1850 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS")), t1845), t1846), t1847), t1848), t1849), @tactics.all_tac])
  let t1844 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_SUB")]))
  let t1840 = @term_syntax.parse_term("(x : Cart[Real, M]) + (g' : (Cart[Real, N]) -> Cart[Real, M])((z : Cart[Real, N]) - (f : (Cart[Real, M]) -> Cart[Real, N])(x))")
  let t1843 = @tactics.first_x_assum(fn(x1842 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1841 : @kernel.Thm) => @bool.spec(t1840, x1841))(x1842))
  })
  let t1835 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t1836 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t1835]))
  let t1833 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_TRANS"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t1832 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_RDIV_EQ"))]))
  let t1831 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1830 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_NEG")]))
  let t1829 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real) * norm((y : Cart[Real, N]) - (f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M])))"))
  let t1828 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1827 = @simp.gen_rewrite_tac(fn(x1826 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1820 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1821 = @equal.land_conv(x1820)
      fn(x1822 : @kernel.Term) -> @kernel.Thm raise {
        s1821(x1822)
      }
    })((fn(x1823 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1824 = @equal.once_depth_conv(x1823)
      fn(x1825 : @kernel.Term) -> @kernel.Thm raise {
        s1824(x1825)
      }
    })(x1826))
  }, @list.List([@vectors.thm("NORM_SUB")]))
  let t1819 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (x + (y : Cart[Real, N])) == -y"))]))
  let t1818 = @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist")]))
  let t1817 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t1816 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t1815 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUBSET"), @sets.thm("SUBSET_TRANS")])), @tactics.all_tac])
  let t1814 = @tactics.exists_tac(@term_syntax.parse_term("cball(((x : Cart[Real, M]), (e1 : Real)))"))
  let t1813 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUBSET"))
  let t1811 = @simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUB"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("CONTINUOUS_ON_ID"), @topology.thm("LINEAR_CONTINUOUS_ON")]))
  let t1810 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t1809 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t1808 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t1812 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_ADD")), t1808), t1809), t1810), t1811), @tactics.all_tac])
  let t1807 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t1834 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))])), t1807), @tactics.conj_tac), t1812), t1813), t1814), @tactics.conj_tac), t1815), t1816), t1817), t1818), t1819), t1827), @tactics.disch_tac), t1828), t1829), t1830), t1831), t1832), t1833), @tactics.all_tac])
  let t1872 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t1834), t1836), @tactics.strip_tac), t1843), t1844), @tactics.ants_tac), t1850), t1851), @tactics.disch_tac), t1852), t1853), t1854), t1855), t1856), t1859), t1860), t1861), @tactics.conj_tac), t1862), t1863), t1864), t1865), t1866), t1867), t1868), t1869), t1870), t1871), @tactics.all_tac])
  let t1806 = @simp.rewrite_tac(@list.List([]))
  let t1802 = @term_syntax.parse_term("(e : Real)")
  let t1803 = @term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M]))")
  let t1804 = @term_syntax.parse_term("cball(((f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M])), (e : Real) / real_of_num(2)))")
  let t1805 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N]) => (f : (Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M]) + (g' : (Cart[Real, N]) -> Cart[Real, M])(y - f(x)))"), t1804, t1803, t1802]), thm_store.get("BROUWER_SURJECTIVE_CBALL")))
  let t1801 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e : Real)"))(@tactics.strip_assume_tac))
  let t1800 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV")]))
  let t1798 = @term_syntax.parse_term("(e1 : Real) / (B : Real)")
  let t1799 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(e0 : Real) / (B : Real)"), t1798]), @real.thm("REAL_DOWN2")))
  let t1797 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e1 : Real)"))(@tactics.strip_assume_tac))
  let t1794 = @simp.gen_rewrite_rule(fn(x1793 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1793
  }, @list.List([@topology.thm("IN_INTERIOR_CBALL")]))
  let t1796 = @tactics.first_x_assum(fn(x1795 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1794(x1795))
  })
  let t1789 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e0 : Real)"))(@tactics.strip_assume_tac))
  let t1788 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t1784 = @term_syntax.parse_term("real_of_num(1) / (real_of_num(2) * (B : Real))")
  let t1787 = @tactics.first_x_assum(fn(x1786 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1785 : @kernel.Thm) => @bool.spec(t1784, x1785))(x1786))
  })
  let t1780 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))(@tactics.strip_assume_tac))
  let t1778 = @kernel.assume_rule(@term_syntax.parse_term("linear((g' : (Cart[Real, N]) -> Cart[Real, M]))"))
  let t1779 = @tactics.mp_tac(@drule.match_mp(@vectors.thm("LINEAR_BOUNDED_POS"))(t1778))
  let t1777 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1776 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))
  let t1898 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_AT_ALT")])), t1776), t1777), t1779), t1780), t1787), t1788), t1789), t1796), t1797), t1799), t1800), t1801), t1805), t1806), @tactics.ants_tac), t1872), t1873), t1877), t1878), t1879), t1880), t1881), t1882), t1884), t1885), t1886), t1887), t1890), t1891), t1892), t1893), t1894), t1895), t1896), t1897)
  thm_store.set("SUSSMANN_OPEN_MAPPING", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, ∀ x : Cart[Real, M], open(s) && continuous_on(f, s) && IN(x, s) && has_derivative(f, f', at(x)) && linear(g') && o(f', g') == I → (∀ t : (Cart[Real, M]) -> Bool, SUBSET(t, s) && IN(x, interior(t)) → IN(f(x), interior(IMAGE(f, t))))"), t1898))
}

///|
/// DIFFERENTIABLE_IMP_OPEN_MAP_GEN
fn step_126() -> Unit raise {
  let t1911 = @meson.asm_meson_tac(@list.List([]))
  let t1910 = @simp.asm_simp_tac(@list.List([thm_store.get("DIFFERENTIABLE_ON_EQ_DIFFERENTIABLE_AT"), thm_store.get("differentiable")]))
  let t1909 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_ON"))
  let t1908 = @simp.asm_simp_tac(@list.List([@sets.thm("SUBSET_REFL"), @topology.thm("INTERIOR_OPEN")]))
  let t1907 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1906 = @simp.asm_simp_tac(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM"), @theorems.thm("IMP_IMP")]))
  let t1901 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t1902 = @term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)")
  let t1903 = @term_syntax.parse_term("(g' : (Cart[Real, M], Cart[Real, N]) -> Cart[Real, M])((x : Cart[Real, M]))")
  let t1904 = @term_syntax.parse_term("(f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M]))")
  let t1905 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t1904, t1903, t1902, t1901]), thm_store.get("SUSSMANN_OPEN_MAPPING")))
  let t1900 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t1899 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("SUBSET_INTERIOR_EQ")), @sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t1912 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1899), t1900), @tactics.disch_tac), t1905), t1906), t1907), t1908), t1909), t1910), t1911)
  thm_store.set("DIFFERENTIABLE_IMP_OPEN_MAP_GEN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M], Cart[Real, N]) -> Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, open(s) && (∀ x : Cart[Real, M], IN(x, s) → has_derivative(f, f'(x), at(x)) && linear(g'(x)) && o(f'(x), g'(x)) == I) → open(IMAGE(f, s))"), t1912))
}

///|
/// DIFFERENTIABLE_IMP_OPEN_MAP
fn step_127() -> Unit raise {
  let t1916 = @meson.asm_meson_tac(@list.List([@determinants.thm("DET_MATRIX_EQ_0_RIGHT"), thm_store.get("has_derivative")]))
  let t1915 = @simp.asm_simp_tac(@list.List([@equal.gsym(@class.thm("SKOLEM_THM")), @class.thm("RIGHT_EXISTS_IMP_THM")]))
  let t1914 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t1913 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_OPEN_MAP_GEN"))
  let t1917 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1913), t1914), t1915), t1916)
  thm_store.set("DIFFERENTIABLE_IMP_OPEN_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, open(s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), at(x)) && !(det(matrix(f'(x))) == real_of_num(0))) → open(IMAGE(f, s))"), t1917))
}

///|
/// DIFFERENTIABLE_IMP_OPEN_MAP_ALT
fn step_128() -> Unit raise {
  let t1941 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_OPEN")]))
  let t1938 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("HAS_DERIVATIVE_WITHIN_SUBSET")))
  let t1935 = @term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)")
  let t1940 = @tactics.disch_then(fn(x1939 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1937 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x1936 : @kernel.Thm) => @bool.spec(t1935, x1936))(x1937))
    })(t1938(x1939))
  })
  let t1931 = @simp.rewrite_tac(@list.List([]))
  let t1930 = @tactics.match_mp_tac(@theorems.thm("MONO_AND"))
  let t1929 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t1925 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t1928 = @tactics.first_x_assum(fn(x1927 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1926 : @kernel.Thm) => @bool.spec(t1925, x1926))(x1927))
  })
  let t1921 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t1920 = @simp.asm_rewrite_tac(@list.List([]))
  let t1919 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t1918 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_OPEN_MAP"))
  let t1942 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1918), t1919), t1920), t1921), @tactics.disch_tac), t1928), @tactics.ants_tac), t1929), t1930), t1931), t1940), t1941)
  thm_store.set("DIFFERENTIABLE_IMP_OPEN_MAP_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), within(at(x), s)) && !(det(matrix(f'(x))) == real_of_num(0))) && open(t) && SUBSET(t, s) → open(IMAGE(f, t))"), t1942))
}

///|
/// HAS_DERIVATIVE_INVERSE_STRONG
fn step_129() -> Unit raise {
  let t1979 = @meson.asm_meson_tac(@list.List([@vectors.thm("DIST_SYM")]))
  let t1978 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t1977 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_SYM")]))
  let t1976 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t1975 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1974 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @topology.thm("IN_BALL"), @sets.thm("IN_IMAGE"), @sets.thm("IN_INTER")]))
  let t1973 = @simp.asm_rewrite_tac(@list.List([]))
  let t1972 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (d : Real)"))
  let t1971 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t1970 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1969 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERIOR")]))
  let t1968 = @list.List([@simp.asm_simp_tac(@list.List([@sets.thm("IN_INTER"), @topology.thm("OPEN_BALL"), @topology.thm("INTERIOR_OPEN"), @topology.thm("OPEN_INTER"), @sets.thm("INTER_SUBSET"), @topology.thm("CENTRE_IN_BALL")])), @tactics.all_tac])
  let t1964 = @term_syntax.parse_term("INTER(ball(((x : Cart[Real, N]), (e : Real))), (s : (Cart[Real, N]) -> Bool))")
  let t1967 = @tactics.disch_then(fn(x1966 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1965 : @kernel.Thm) => @bool.spec(t1964, x1965))(x1966))
  })
  let t1960 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SUSSMANN_OPEN_MAPPING"), @vectors.thm("LINEAR_INVERSE_LEFT"), thm_store.get("has_derivative")])), @tactics.all_tac])
  let t1959 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : (Cart[Real, N]) -> Bool, SUBSET(t, (s : (Cart[Real, N]) -> Bool)) && IN((x : Cart[Real, N]), interior(t)) → IN((f : (Cart[Real, N]) -> Cart[Real, N])(x), interior(IMAGE(f, t)))"), x1956 => @tactics.mp_tac(x1956))
  let t1955 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1954 = @simp.rewrite_tac(@list.List([@topology.thm("continuous_at")]))
  let t1950 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("SUBSET"), @topology.thm("INTERIOR_SUBSET")]))
  let t1951 = @meson.asm_meson_tac(@list.List([@topology.thm("INTERIOR_OPEN"), thm_store.get("SUSSMANN_OPEN_MAPPING"), @vectors.thm("LINEAR_INVERSE_LEFT"), @sets.thm("SUBSET_REFL"), thm_store.get("has_derivative")]))
  let t1952 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_INTERIOR")]))
  let t1953 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([])), t1952, t1951, t1950])
  let t1949 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1948 = @simp.asm_rewrite_tac(@list.List([]))
  let t1947 = @tactics.exists_tac(@term_syntax.parse_term("interior(IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (s : (Cart[Real, N]) -> Bool)))"))
  let t1946 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, N]) -> Cart[Real, N])"))
  let t1945 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("has_derivative"), @vectors.thm("RIGHT_INVERSE_LINEAR"), @vectors.thm("LINEAR_INVERSE_LEFT")])), @tactics.all_tac])
  let t1944 = @tactics.subgoal_then(@term_syntax.parse_term("linear((g' : (Cart[Real, N]) -> Cart[Real, N])) && o(g', (f' : (Cart[Real, N]) -> Cart[Real, N])) == I"), @tactics.strip_assume_tac)
  let t1943 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_INVERSE_BASIC_X"))
  let t1980 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1943), t1944), t1945), t1946), t1947), t1948), t1949), t1953), t1954), t1955), @tactics.disch_tac), t1959), t1960), t1967), @tactics.ants_tac), t1968), t1969), t1970), t1971), t1972), t1973), t1974), t1975), t1976), t1977), t1978), t1979)
  thm_store.set("HAS_DERIVATIVE_INVERSE_STRONG", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ x : Cart[Real, N], open(s) && IN(x, s) && continuous_on(f, s) && (∀ x : Cart[Real, N], IN(x, s) → g(f(x)) == x) && has_derivative(f, f', at(x)) && o(f', g') == I → has_derivative(g, g', at(f(x)))"), t1980))
}

///|
/// HAS_DERIVATIVE_INVERSE_STRONG_X
fn step_130() -> Unit raise {
  let t1997 = @simp.asm_rewrite_tac(@list.List([]))
  let t1995 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t1996 = @tactics.map_every(x1992 => @tactics.exists_tac(x1992), @list.List([@term_syntax.parse_term("(f' : (Cart[Real, N]) -> Cart[Real, N])"), t1995]))
  let t1991 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_INVERSE_STRONG"))
  let t1990 = @tactics.first_assum(fn(x1981 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1981
    @simp.gen_rewrite_tac(fn(x1989 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1983 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1984 = @equal.rand_conv(x1983)
        fn(x1985 : @kernel.Term) -> @kernel.Thm raise {
          s1984(x1985)
        }
      })((fn(x1986 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1987 = @equal.rand_conv(x1986)
        fn(x1988 : @kernel.Term) -> @kernel.Thm raise {
          s1987(x1988)
        }
      })(x1989))
    }, @list.List([@equal.sym(th)]))
  })
  let t1998 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1990), t1991), t1996), t1997)
  thm_store.set("HAS_DERIVATIVE_INVERSE_STRONG_X", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ y : Cart[Real, N], open(s) && IN(g(y), s) && continuous_on(f, s) && (∀ x : Cart[Real, N], IN(x, s) → g(f(x)) == x) && has_derivative(f, f', at(g(y))) && o(f', g') == I && f(g(y)) == y → has_derivative(g, g', at(y))"), t1998))
}

///|
/// HAS_DERIVATIVE_INVERSE_ON
fn step_131() -> Unit raise {
  let t2002 = @meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_AT"), thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_AT"), thm_store.get("differentiable")]))
  let t2001 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"))
  let t2000 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))"))
  let t1999 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_INVERSE_STRONG"))
  let t2003 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1999), t2000), t2001), t2002)
  thm_store.set("HAS_DERIVATIVE_INVERSE_ON", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, open(s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x), at(x)) && (g : (Cart[Real, N]) -> Cart[Real, N])(f(x)) == x && o(f'(x), (g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x)) == I) → (∀ x : Cart[Real, N], IN(x, s) → has_derivative(g, g'(x), at(f(x))))"), t2003))
}

///|
/// HAS_DERIVATIVE_SEQUENCE_LIPSCHITZ
fn step_132() -> Unit raise {
  let t2033 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_NEG"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (e : Real) / real_of_num(2) * (h : Real) && (b : Real) <= e / real_of_num(2) * h → a + b <= e * h"))]))
  let t2032 = @tactics.match_mp_tac(@vectors.thm("NORM_TRIANGLE_LE"))
  let t2031 = @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("(f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((m : Num), (x : Cart[Real, M]), (h : Cart[Real, M])) - f'((n : Num), x, h) == f'(m, x, h) - (g' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(x, h) + -(f'(n, x, h) - g'(x, h))")))
  let t2030 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Cart[Real, M])"))
  let t2029 = @simp.asm_simp_tac(@list.List([@vectors.thm("ONORM"), @vectors.thm("LINEAR_COMPOSE_SUB"), @class.thm("ETA_AX")]))
  let t2028 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_ALT")])))
  let t2027 = @tactics.subgoal_then(@term_syntax.parse_term("∀ h : Cart[Real, M], norm((f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((m : Num), (x : Cart[Real, M]), h) - f'((n : Num), x, h)) <= (e : Real) * norm(h)"), x2024 => @tactics.mp_tac(x2024))
  let t2023 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t2022 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_SUB"), @class.thm("ETA_AX")]))
  let t2021 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, M]) => (h : Cart[Real, M]) => (f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((m : Num), x, h) - f'((n : Num), x, h)"))
  let t2020 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_BOUND"))
  let t2019 = @simp.asm_rewrite_tac(@list.List([]))
  let t2018 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) >= (N : Num)"))
  let t2017 = @simp.asm_rewrite_tac(@list.List([]))
  let t2016 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) >= (N : Num)"))
  let t2014 = @term_syntax.parse_term("(n : Num)")
  let t2015 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(m : Num)"), t2014]))
  let t2013 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t2012 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2011 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t2007 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t2010 = @tactics.first_x_assum(fn(x2009 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2008 : @kernel.Thm) => @bool.spec(t2007, x2008))(x2009))
  })
  let t2034 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2010), t2011), t2012), t2013), @tactics.disch_tac), t2015), t2016), t2017), t2018), t2019), t2020), t2021), t2022), t2023), @tactics.disch_tac), t2027), t2028), t2029), t2030), t2031), t2032), t2033)
  thm_store.set("HAS_DERIVATIVE_SEQUENCE_LIPSCHITZ", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ f : (Num, Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], convex(s) && (∀ n : Num, ∀ x : Cart[Real, M], IN(x, s) → has_derivative(f(n), f'(n, x), within(at(x), s))) && (∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ x : Cart[Real, M], ∀ h : Cart[Real, M], n >= N && IN(x, s) → norm(f'(n, x, h) - g'(x, h)) <= e * norm(h))) → (∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ m : Num, ∀ n : Num, ∀ x : Cart[Real, M], ∀ y : Cart[Real, M], m >= N && n >= N && IN(x, s) && IN(y, s) → norm(f(m, x) - f(n, x) - (f(m, y) - f(n, y))) <= e * norm(x - y)))"), t2034))
}

///|
/// HAS_DERIVATIVE_SEQUENCE
fn step_133() -> Unit raise {
  let t2328 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_TRIANGLE")]))
  let t2327 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("norm((x : Cart[Real, _]) + ((y : Cart[Real, _]) + (z : Cart[Real, _]))) == norm((a : Cart[Real, _])) && norm(x + (y + z)) <= norm(x) + norm(y + z) && norm(y + z) <= norm(y) + norm(z) → norm(a) <= norm(x) + (norm(y) + norm(z))")))
  let t2326 = @simp.gen_rewrite_tac(fn(x2325 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    ((x2321 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x2318 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2319 = @equal.rand_conv(x2318)
      fn(x2320 : @kernel.Term) -> @kernel.Thm raise {
        s2319(x2320)
      }
    }, x2321))((fn(x2322 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2323 = @equal.land_conv(x2322)
      fn(x2324 : @kernel.Term) -> @kernel.Thm raise {
        s2323(x2324)
      }
    })(x2325))
  }, @list.List([@vectors.thm("NORM_SUB")]))
  let t2317 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) <= (a : Real) + ((b : Real) + (c : Real)) → a <= (e : Real) / real_of_num(3) * (n : Real) → b <= e / real_of_num(3) * n → c <= e / real_of_num(3) * n → d <= e * n")))
  let t2316 = @list.List([@meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_TRANS"), @vectors.thm("NORM_SUB")])), @tactics.all_tac])
  let t2312 = @term_syntax.parse_term("(y : Cart[Real, M])")
  let t2315 = @tactics.first_x_assum(fn(x2314 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2313 : @kernel.Thm) => @bool.spec(t2312, x2313))(x2314))
  })
  let t2308 = @list.List([@meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_TRANS"), @vectors.thm("NORM_SUB")])), @tactics.all_tac])
  let t2304 = @term_syntax.parse_term("(y : Cart[Real, M])")
  let t2307 = @tactics.remove_then("D1", fn(x2306 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2305 : @kernel.Thm) => @bool.spec(t2304, x2305))(x2306))
  })
  let t2297 = @term_syntax.parse_term("(y : Cart[Real, M])")
  let t2300 = @tactics.remove_then("D2", fn(x2299 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2298 : @kernel.Thm) => @bool.spec(t2297, x2298))(x2299))
  })
  let t2293 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, M])"))
  let t2292 = @simp.asm_rewrite_tac(@list.List([]))
  let t2291 = @tactics.exists_tac(@term_syntax.parse_term("(d1 : Real)"))
  let t2290 = @tactics.disch_then(x2287 => @tactics.label_tac("D2", x2287))
  let t2285 = @tactics.disch_then(x2282 => @tactics.label_tac("D1", x2282))
  let t2280 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d1 : Real)"))(@tactics.strip_assume_tac))
  let t2279 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t2274 = @term_syntax.parse_term("(e : Real) / real_of_num(3)")
  let t2278 = @tactics.disch_then(fn(x2277 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2276 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2275 : @kernel.Thm) => @bool.spec(t2274, x2275))(x2276))
    })(@bool.conjunct2(x2277))
  })
  let t2270 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_ALT")]))
  let t2269 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) + (n : Num) >= m && m + n >= n"))]))
  let t2264 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t2265 = @list.List([@term_syntax.parse_term("(N1 : Num) + (N2 : Num)"), t2264])
  let t2268 = @tactics.first_x_assum(fn(x2267 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2266 : @kernel.Thm) => @bool.specl(t2265, x2266))(x2267))
  })
  let t2255 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t2256 = @term_syntax.parse_term("(y : Cart[Real, M])")
  let t2257 = @list.List([@term_syntax.parse_term("(N1 : Num) + (N2 : Num)"), t2256, t2255])
  let t2252 = @term_syntax.parse_term("(y : Cart[Real, M])")
  let t2260 = @tactics.remove_then("A", fn(x2259 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2254 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2253 : @kernel.Thm) => @bool.gen(t2252, x2253))(x2254))
    })(((x2258 : @kernel.Thm) => @bool.specl(t2257, x2258))(x2259))
  })
  let t2243 = @term_syntax.parse_term("(y : Cart[Real, M]) - (x : Cart[Real, M])")
  let t2244 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t2245 = @list.List([@term_syntax.parse_term("(N1 : Num) + (N2 : Num)"), t2244, t2243])
  let t2240 = @term_syntax.parse_term("(y : Cart[Real, M])")
  let t2248 = @tactics.remove_then("C", fn(x2247 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2242 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2241 : @kernel.Thm) => @bool.gen(t2240, x2241))(x2242))
    })(((x2246 : @kernel.Thm) => @bool.specl(t2245, x2246))(x2247))
  })
  let t2236 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N2 : Num)"))(x2233 => @tactics.label_tac("A", x2233)))
  let t2231 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N1 : Num)"))(x2228 => @tactics.label_tac("C", x2228)))
  let t2226 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t2225 = @tactics.map_every(fn(x2217 : String) -> @tactics.Tactic raise {
    let s = x2217
    let t2222 = @term_syntax.parse_term("(e : Real) / real_of_num(3)")
    @tactics.remove_then(s, fn(x2224 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2223 : @kernel.Thm) => @bool.spec(t2222, x2223))(x2224))
    })
  }, @list.List(["C", "O"]))
  let t2216 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2214 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL"), @topology.thm("LIM_CONST")]))
  let t2213 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("has_derivative_within"), @vectors.thm("linear")])))
  let t2212 = @simp.asm_simp_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY"), @topology.thm("LIM_SUB"), @topology.thm("LIM_ADD"), @topology.thm("LIM_CMUL")]))
  let t2210 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(n, (x : Cart[Real, M]), op_pct((c : Real), (u : Cart[Real, M]))) - op_pct(c, f'(n, x, u))"))
  let t2211 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(n, (x : Cart[Real, M]), (u : Cart[Real, M]) + (v : Cart[Real, M])) - (f'(n, x, u) + f'(n, x, v))")), t2210])
  let t2209 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @topology.thm("LIM_UNIQUE")))
  let t2206 = @term_syntax.parse_term("(u : Cart[Real, M])")
  let t2207 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(c : Real)"), t2206]))
  let t2205 = @term_syntax.parse_term("(v : Cart[Real, M])")
  let t2208 = @list.List([@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, M])"), t2205])), t2207])
  let t2204 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_EQ"))]))
  let t2203 = @simp.rewrite_tac(@list.List([@vectors.thm("linear")]))
  let t2201 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t2200 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @vectors.thm("NORM_EQ_0")]))
  let t2199 = @simp.asm_simp_tac(@list.List([@arith.thm("GE"), @vectors.thm("NORM_0"), @calc_int.thm("REAL_MUL_RZERO"), @vectors.thm("NORM_LE_0")]))
  let t2198 = @tactics.disch_then(fn(x2196 : @kernel.Thm) -> @tactics.Tactic {
    let th = x2196
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th))
  })
  let t2191 = @term_syntax.parse_term("(u : Cart[Real, M])")
  let t2192 = @list.List([@term_syntax.parse_term("(x : Cart[Real, M])"), t2191])
  let t2195 = @tactics.disch_then(fn(x2194 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2193 : @kernel.Thm) => @bool.specl(t2192, x2193))(x2194))
  })
  let t2187 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t2186 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2185 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_POS_LT"), @real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t2180 = @term_syntax.parse_term("(e : Real) / real_of_num(2) / norm((u : Cart[Real, M]))")
  let t2183 = @tactics.remove_then("O", fn(x2182 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2181 : @kernel.Thm) => @bool.spec(t2180, x2181))(x2182))
  })
  let t2174 = @term_syntax.parse_term("(e : Real)")
  let t2184 = @list.List([@tactics.remove_then("O", fn(x2176 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2175 : @kernel.Thm) => @bool.spec(t2174, x2175))(x2176))
  }), t2183])
  let t2170 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Cart[Real, M]) == vec(0)"))
  let t2169 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2202 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("LIM_SEQUENTIALLY"), @vectors.thm("dist")])), t2169), t2170), t2184), t2185), t2186), @tactics.gen_tac), t2187), @tactics.gen_tac), t2195), t2198), t2199), t2200), t2201), @calc_rat.real_arith_tac)])
  let t2215 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_tac("D", @term_syntax.parse_term("∀ u : Cart[Real, M], op_minus_minus_gt((n : Num) => (f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(n, (x : Cart[Real, M]), u), (g' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(x, u), sequentially)"), t2202), t2203), t2204), @tactics.conj_tac), t2208), t2209), t2211), t2212), t2213), t2214), @tactics.all_tac])
  let t2166 = @meson.asm_meson_tac(@list.List([]))
  let t2165 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("GE"))]))
  let t2164 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (y : Cart[Real, N]) - ((u : Cart[Real, N]) - (v : Cart[Real, N])) == x - u - (y - v)"))]))
  let t2163 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t2162 = @simp.asm_simp_tac(@list.List([@metric.thm("SEQUENTIALLY"), @topology.thm("LIM_SUB"), @topology.thm("LIM_CONST")]))
  let t2161 = @simp.rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY"), @metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t2160 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) => (f : (Num, Cart[Real, M]) -> Cart[Real, N])((n : Num), (u : Cart[Real, M])) - f(n, (v : Cart[Real, M])) - (f(m, u) - f(m, v))"))
  let t2159 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @topology.thm("LIM_NORM_UBOUND")))
  let t2153 = @term_syntax.parse_term("(v : Cart[Real, M])")
  let t2154 = @term_syntax.parse_term("(u : Cart[Real, M])")
  let t2155 = @list.List([@term_syntax.parse_term("(m : Num)"), t2154, t2153])
  let t2150 = @term_syntax.parse_term("(m : Num)")
  let t2158 = @tactics.first_x_assum(fn(x2157 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2152 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2151 : @kernel.Thm) => @bool.gen(t2150, x2151))(x2152))
    })(((x2156 : @kernel.Thm) => @bool.specl(t2155, x2156))(x2157))
  })
  let t2145 = @term_syntax.parse_term("(v : Cart[Real, M])")
  let t2146 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Cart[Real, M])"), t2145]))
  let t2144 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2143 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t2142 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t2141 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2140 = @simp.asm_rewrite_tac(@list.List([]))
  let t2136 = @term_syntax.parse_term("(e : Real)")
  let t2139 = @tactics.remove_then("A", fn(x2138 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2137 : @kernel.Thm) => @bool.spec(t2136, x2137))(x2138))
  })
  let t2167 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)")), @tactics.disch_tac), t2139), t2140), t2141), t2142), t2143), t2144), @tactics.disch_tac), t2146), @tactics.strip_tac), t2158), @tactics.disch_tac), t2159), t2160), t2161), t2162), t2163), t2164), t2165), t2166)])
  let t2168 = @tactics.subgoal_tac("C", @term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ x : Cart[Real, M], ∀ y : Cart[Real, M], n >= N && IN(x, (s : (Cart[Real, M]) -> Bool)) && IN(y, s) → norm((f : (Num, Cart[Real, M]) -> Cart[Real, N])(n, x) - f(n, y) - ((g : (Cart[Real, M]) -> Cart[Real, N])(x) - g(y))) <= e * norm(x - y))"), t2167)
  let t2132 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_ALT")]))
  let t2131 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t2130 = @tactics.disch_then(x2127 => @tactics.label_tac("B", x2127))
  let t2125 = @simp.simp_tac(@list.List([]))
  let t2124 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2122 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @vectors.thm("NORM_EQ_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t2117 = @term_syntax.parse_term("(n : Num)")
  let t2118 = @list.List([@term_syntax.parse_term("(m : Num)"), t2117])
  let t2121 = @tactics.first_x_assum(fn(x2120 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2119 : @kernel.Thm) => @bool.specl(t2118, x2119))(x2120))
  })
  let t2107 = @term_syntax.parse_term("(x0 : Cart[Real, M])")
  let t2108 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t2109 = @term_syntax.parse_term("(n : Num)")
  let t2110 = @list.List([@term_syntax.parse_term("(m : Num)"), t2109, t2108, t2107])
  let t2113 = @tactics.first_x_assum(fn(x2112 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2111 : @kernel.Thm) => @bool.specl(t2110, x2111))(x2112))
  })
  let t2103 = @tactics.match_mp_tac(@vectors.thm("NORM_TRIANGLE_LT"))
  let t2102 = @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("(f : (Num, Cart[Real, M]) -> Cart[Real, N])((m : Num), (x : Cart[Real, M])) - f((n : Num), x) == f(m, x) - f(n, x) - (f(m, (x0 : Cart[Real, M])) - f(n, x0)) + (f(m, x0) - f(n, x0))")))
  let t2099 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(m : Num) >= (N1 : Num) + (N2 : Num) → m >= N1 && m >= N2")))
  let t2101 = @tactics.disch_then(@tactics.conjuncts_then(fn(x2100 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(t2099(x2100))
  }))
  let t2098 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2097 = @tactics.exists_tac(@term_syntax.parse_term("(N1 : Num) + (N2 : Num)"))
  let t2094 = @term_syntax.parse_term("(N2 : Num)")
  let t2096 = @tactics.disch_then((x2095 : @kernel.Thm) => @tactics.x_choose_tac(t2094, x2095))
  let t2093 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @vectors.thm("NORM_POS_LT"), @misc.thm("REAL_HALF"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t2089 = @term_syntax.parse_term("(e : Real) / real_of_num(2) / norm((x : Cart[Real, M]) - (x0 : Cart[Real, M]))")
  let t2092 = @tactics.remove_then("A", fn(x2091 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2090 : @kernel.Thm) => @bool.spec(t2089, x2090))(x2091))
  })
  let t2085 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N1 : Num)"))(@tactics.strip_assume_tac))
  let t2084 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t2080 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t2083 = @tactics.remove_then("B", fn(x2082 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2081 : @kernel.Thm) => @bool.spec(t2080, x2081))(x2082))
  })
  let t2076 = @simp.asm_simp_tac(@list.List([]))
  let t2075 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, M]) == (x0 : Cart[Real, M])"))
  let t2074 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2073 = @tactics.disch_then(x2070 => @tactics.label_tac("B", x2070))
  let t2068 = @simp.rewrite_tac(@list.List([@topology.thm("cauchy"), @vectors.thm("dist")]))
  let t2065 = @drule.match_mp(@topology.thm("CONVERGENT_IMP_CAUCHY"))
  let t2067 = @tactics.first_x_assum(fn(x2066 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2065(x2066))
  })
  let t2061 = @simp.gen_rewrite_tac(fn(x2060 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2060
  }, @list.List([@topology.thm("CONVERGENT_EQ_CAUCHY")]))
  let t2059 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t2123 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("SKOLEM_THM")), @class.thm("RIGHT_EXISTS_IMP_THM")])), t2059), @tactics.disch_tac), t2061), t2067), t2068), t2073), t2074), @tactics.disch_tac), t2075), t2076), t2083), t2084), t2085), t2092), t2093), t2096), t2097), t2098), t2101), t2102), t2103), t2113), t2121), t2122), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2058 = @tactics.subgoal_then(@term_syntax.parse_term("∃ g : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], IN(x, (s : (Cart[Real, M]) -> Bool)) → op_minus_minus_gt((n : Num) => (f : (Num, Cart[Real, M]) -> Cart[Real, N])(n, x), g(x), sequentially)"), x2055 => @tactics.mp_tac(x2055))
  let t2052 = @meson.asm_meson_tac(@list.List([]))
  let t2051 = @simp.asm_rewrite_tac(@list.List([]))
  let t2053 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_SEQUENCE_LIPSCHITZ")), t2051), t2052)])
  let t2054 = @tactics.subgoal_tac("A", @term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ m : Num, ∀ n : Num, ∀ x : Cart[Real, M], ∀ y : Cart[Real, M], m >= N && n >= N && IN(x, (s : (Cart[Real, M]) -> Bool)) && IN(y, s) → norm((f : (Num, Cart[Real, M]) -> Cart[Real, N])(m, x) - f(n, x) - (f(m, y) - f(n, y))) <= e * norm(x - y))"), t2053)
  let t2050 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x0 : Cart[Real, M])"))(@tactics.strip_assume_tac))
  let t2049 = @tactics.disch_then(@tactics.conjuncts_then2(x2043 => @tactics.label_tac("O", x2043), x2046 => @tactics.mp_tac(x2046)))
  let t2041 = @tactics.replicate_tac(2, @tactics.disch_then(@tactics.conjuncts_then2(x2035 => @tactics.assume_tac(x2035), x2038 => @tactics.mp_tac(x2038))))
  let t2329 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2041), t2049), t2050), t2054), t2058), t2123), t2124), @tactics.gen_tac), t2125), t2130), t2131), @tactics.disch_tac), t2132), t2168), @tactics.conj_tac), t2215), t2216), @tactics.disch_tac), t2225), t2226), t2231), t2236), t2248), t2260), t2268), t2269), t2270), t2278), t2279), t2280), t2285), t2290), t2291), t2292), t2293), @tactics.disch_tac), t2300), t2307), @tactics.ants_tac), t2308), t2315), @tactics.ants_tac), t2316), t2317), t2326), t2327), t2328), @tactics.ap_term_tac), @vectors.vector_arith_tac)
  thm_store.set("HAS_DERIVATIVE_SEQUENCE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ f : (Num, Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], convex(s) && (∀ n : Num, ∀ x : Cart[Real, M], IN(x, s) → has_derivative(f(n), f'(n, x), within(at(x), s))) && (∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ x : Cart[Real, M], ∀ h : Cart[Real, M], n >= N && IN(x, s) → norm(f'(n, x, h) - g'(x, h)) <= e * norm(h))) && (∃ x : Cart[Real, M], ∃ l : Cart[Real, N], IN(x, s) && op_minus_minus_gt((n : Num) => f(n, x), l, sequentially)) → (∃ g : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], IN(x, s) → op_minus_minus_gt((n : Num) => f(n, x), g(x), sequentially) && has_derivative(g, g'(x), within(at(x), s)))"), t2329))
}

///|
/// HAS_ANTIDERIVATIVE_SEQUENCE
fn step_134() -> Unit raise {
  let t2359 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + ((b : Cart[Real, N]) - a) == b")), @topology.thm("LIM_CONST")]))
  let t2358 = @term_syntax.parse_term("(f : (Num, Cart[Real, M]) -> Cart[Real, N])(0, (a : Cart[Real, M]))")
  let t2360 = @tactics.then_tac(@tactics.map_every(x2355 => @tactics.exists_tac(x2355), @list.List([@term_syntax.parse_term("(a : Cart[Real, M])"), t2358])), t2359)
  let t2354 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CONST"), @class.thm("ETA_AX")]))
  let t2353 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_ADD"))
  let t2352 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@class.thm("FUN_EQ_THM")])), @vectors.vector_arith_tac), @tactics.all_tac])
  let t2351 = @tactics.subgoal_then(@term_syntax.parse_term("(f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((n : Num), (x : Cart[Real, M])) == ((h : Cart[Real, M]) => f'(n, x, h) + vec(0))"), x2348 => @tactics.subst1_tac(x2348))
  let t2361 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2351), t2352), t2353), t2354), t2360])
  let t2347 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t2346 = @simp.asm_rewrite_tac(@list.List([]))
  let t2342 = @term_syntax.parse_term("(g' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])")
  let t2343 = @term_syntax.parse_term("(f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])")
  let t2344 = @term_syntax.parse_term("(n : Num) => (x : Cart[Real, M]) => (f : (Num, Cart[Real, M]) -> Cart[Real, N])(n, x) + (f(0, (a : Cart[Real, M])) - f(n, a))")
  let t2345 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)"), t2344, t2343, t2342]), thm_store.get("HAS_DERIVATIVE_SEQUENCE")))
  let t2339 = @term_syntax.parse_term("(a : Cart[Real, M])")
  let t2341 = @tactics.disch_then((x2340 : @kernel.Thm) => @tactics.x_choose_tac(t2339, x2340))
  let t2336 = @simp.gen_rewrite_rule(fn(x2335 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2335
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t2338 = @tactics.first_x_assum(fn(x2337 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2336(x2337))
  })
  let t2331 = @simp.asm_rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY")]))
  let t2330 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool) == {}"))
  let t2362 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2330), t2331), t2338), t2341), t2345), t2346), @tactics.ants_tac), t2347), @tactics.conj_tac), t2361)
  thm_store.set("HAS_ANTIDERIVATIVE_SEQUENCE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ f : (Num, Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], convex(s) && (∀ n : Num, ∀ x : Cart[Real, M], IN(x, s) → has_derivative(f(n), f'(n, x), within(at(x), s))) && (∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ x : Cart[Real, M], ∀ h : Cart[Real, M], n >= N && IN(x, s) → norm(f'(n, x, h) - g'(x, h)) <= e * norm(h))) → (∃ g : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], IN(x, s) → has_derivative(g, g'(x), within(at(x), s)))"), t2362))
}

///|
/// HAS_ANTIDERIVATIVE_LIMIT
fn step_135() -> Unit raise {
  let t2412 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @realax.thm("REAL_OF_NUM_LE"), @real.thm("REAL_OF_NUM_LT")]))
  let t2411 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t2410 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t2409 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((N : Num)))"))
  let t2408 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t2407 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t2406 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t2405 = @simp.asm_simp_tac(@list.List([]))
  let t2404 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((n : Num)) + real_of_num(1)) * norm((h : Cart[Real, M]))"))
  let t2403 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t2401 = @term_syntax.parse_term("(h : Cart[Real, M])")
  let t2402 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, M])"), t2401]))
  let t2400 = @simp.rewrite_tac(@list.List([@arith.thm("GE")]))
  let t2399 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2398 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t2397 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2394 = @simp.gen_rewrite_rule(fn(x2393 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2393
  }, @list.List([@real.thm("REAL_ARCH_INV")]))
  let t2396 = @tactics.first_assum(fn(x2395 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2394(x2395))
  })
  let t2389 = @simp.asm_simp_tac(@list.List([]))
  let t2388 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2387 = @tactics.x_gen_tac(@term_syntax.parse_term("(f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])"))
  let t2386 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2385 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Num, Cart[Real, M]) -> Cart[Real, N])"))
  let t2384 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2383 = @tactics.pop_assum(x2380 => @tactics.mp_tac(x2380))
  let t2379 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t2377 = @simp.simp_tac(@list.List([]))
  let t2376 = @tactics.undisch_tac(@term_syntax.parse_term("convex((s : (Cart[Real, M]) -> Bool))"))
  let t2375 = @tactics.match_mp_tac(thm_store.get("HAS_ANTIDERIVATIVE_SEQUENCE"))
  let t2374 = @simp.rewrite_tac(@list.List([@class.thm("SKOLEM_THM")]))
  let t2373 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_INV_EQ"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(1)"))]))
  let t2369 = @term_syntax.parse_term("inv(real_of_num((n : Num)) + real_of_num(1))")
  let t2366 = @term_syntax.parse_term("(n : Num)")
  let t2372 = @tactics.first_x_assum(fn(x2371 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2368 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2367 : @kernel.Thm) => @bool.gen(t2366, x2367))(x2368))
    })(((x2370 : @kernel.Thm) => @bool.spec(t2369, x2370))(x2371))
  })
  let t2413 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2372), t2373), t2374), @tactics.disch_tac), t2375), t2376), t2377), t2379), t2383), t2384), t2385), t2386), t2387), t2388), t2389), t2396), t2397), t2398), @tactics.strip_tac), t2399), t2400), t2402), @tactics.strip_tac), t2403), t2404), t2405), t2406), t2407), t2408), t2409), t2410), t2411), t2412), @int.asm_arith_tac)
  thm_store.set("HAS_ANTIDERIVATIVE_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ g' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], convex(s) && (∀ e : Real, real_of_num(0) < e → (∃ f : (Cart[Real, M]) -> Cart[Real, N], ∃ f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], IN(x, s) → has_derivative(f, f'(x), within(at(x), s)) && (∀ h : Cart[Real, M], norm(f'(x, h) - g'(x, h)) <= e * norm(h)))) → (∃ g : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], IN(x, s) → has_derivative(g, g'(x), within(at(x), s)))"), t2413))
}

///|
/// HAS_DERIVATIVE_SERIES
fn step_136() -> Unit raise {
  let t2421 = @simp.asm_simp_tac(@list.List([@class.thm("ETA_AX"), @misc.thm("FINITE_INTER_NUMSEG"), thm_store.get("HAS_DERIVATIVE_VSUM")]))
  let t2420 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Cart[Real, M]) => (h : Cart[Real, M]) => vsum(INTER((k : (Num) -> Bool), op_dot_dot(0, n)), (n : Num) => (f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(n, x, h))"))
  let t2419 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_SEQUENCE"))
  let t2418 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(x2415 => @tactics.assume_tac(x2415)))
  let t2414 = @simp.rewrite_tac(@list.List([@topology.thm("sums")]))
  let t2422 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2414), t2418), t2419), t2420), t2421)
  thm_store.set("HAS_DERIVATIVE_SERIES", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ f : (Num, Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Num, Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ k : (Num) -> Bool, convex(s) && (∀ n : Num, ∀ x : Cart[Real, M], IN(x, s) → has_derivative(f(n), f'(n, x), within(at(x), s))) && (∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ x : Cart[Real, M], ∀ h : Cart[Real, M], n >= N && IN(x, s) → norm(vsum(INTER(k, op_dot_dot(0, n)), (i : Num) => f'(i, x, h)) - g'(x, h)) <= e * norm(h))) && (∃ x : Cart[Real, M], ∃ l : Cart[Real, N], IN(x, s) && sums((n : Num) => f(n, x), l, k)) → (∃ g : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], IN(x, s) → sums((n : Num) => f(n, x), g(x), k) && has_derivative(g, g'(x), within(at(x), s)))"), t2422))
}

///|
/// HAS_DERIVATIVE_BILINEAR_WITHIN
fn step_137() -> Unit raise {
  let t2545 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t2544 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t2541 = @kernel.assume_rule(@term_syntax.parse_term("bilinear((h : (Cart[Real, M], Cart[Real, N]) -> Cart[Real, P]))"))
  let t2543 = @simp.rewrite_tac(@list.List([@vectors.thm("BILINEAR_RZERO"), @vectors.thm("BILINEAR_LZERO"), @vectors.thm("BILINEAR_LADD"), @vectors.thm("BILINEAR_RADD"), @vectors.thm("BILINEAR_LMUL"), @vectors.thm("BILINEAR_RMUL"), @vectors.thm("BILINEAR_LSUB"), @vectors.thm("BILINEAR_RSUB")]).map(fn(x2542 : @kernel.Thm) -> @kernel.Thm raise {
    @drule.match_mp(x2542)(t2541)
  }))
  let t2538 = @drule.match_mp(@topology.thm("LIM_ADD"))
  let t2540 = @tactics.disch_then(fn(x2539 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2538(x2539))
  })
  let t2546 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")])), t2540), t2543), t2544), @tactics.ap_thm_tac), @tactics.binop_tac), t2545), @vectors.vector_arith_tac)
  let t2532 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @real.thm("REAL_LT_MUL")]))
  let t2531 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @real.thm("REAL_LT_IMP_NZ"), @realax.thm("REAL_MUL_LID")]))
  let t2530 = @term_syntax.parse_term("(i : Real) * ((b : Real) * ((c : Real) * (x : Real) * ((d : Real) * x))) == i * x * (x * (b * (c * d)))")
  let t2533 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t2530)])), t2531), t2532)
  let t2529 = @meson.asm_meson_tac(@list.List([@real.thm("REAL_LE_LMUL"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_LE_MUL2"), @vectors.thm("NORM_POS_LE"), @realax.thm("REAL_LE_TRANS")]))
  let t2528 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_INV_EQ"), @vectors.thm("NORM_POS_LE")]))
  let t2534 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), t2528), t2529), t2533])
  let t2527 = @tactics.exists_tac(@term_syntax.parse_term("inv(norm((x' : Cart[Real, Q]) - (x : Cart[Real, Q]))) * ((B : Real) * ((C : Real) * norm(x' - x) * ((D : Real) * norm(x' - x))))"))
  let t2526 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t2525 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @vectors.thm("REAL_ABS_NORM"), @real.thm("REAL_ABS_INV")]))
  let t2524 = @tactics.x_gen_tac(@term_syntax.parse_term("(x' : Cart[Real, Q])"))
  let t2523 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @vectors.thm("NORM_MUL"), @real.thm("REAL_LT_MUL")]))
  let t2522 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real) / ((B : Real) * ((C : Real) * (D : Real)))"))
  let t2521 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2520 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_WITHIN"), @vectors.thm("dist"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t2517 = @kernel.assume_rule(@term_syntax.parse_term("linear((g' : (Cart[Real, Q]) -> Cart[Real, N]))"))
  let t2518 = @drule.match_mp(@vectors.thm("LINEAR_BOUNDED_POS"))(t2517)
  let t2519 = @tactics.x_choose_then(@term_syntax.parse_term("(D : Real)"))(@tactics.strip_assume_tac)(t2518)
  let t2514 = @kernel.assume_rule(@term_syntax.parse_term("linear((f' : (Cart[Real, Q]) -> Cart[Real, M]))"))
  let t2515 = @drule.match_mp(@vectors.thm("LINEAR_BOUNDED_POS"))(t2514)
  let t2516 = @tactics.x_choose_then(@term_syntax.parse_term("(C : Real)"))(@tactics.strip_assume_tac)(t2515)
  let t2511 = @drule.match_mp(@vectors.thm("BILINEAR_BOUNDED_POS"))
  let t2512 = @tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))(@tactics.strip_assume_tac)
  let t2547 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x2513 : @kernel.Thm) -> @tactics.Tactic raise {
    t2512(t2511(x2513))
  }), t2516), t2519), t2520), t2521), @tactics.strip_tac), t2522), t2523), t2524), t2525), @tactics.strip_tac), t2526), t2527), @tactics.conj_tac), t2534), t2546])
  let t2510 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_gt((y : Cart[Real, Q]) => op_pct(inv(norm(y - (x : Cart[Real, Q]))), (h : (Cart[Real, M], Cart[Real, N]) -> Cart[Real, P])((f' : (Cart[Real, Q]) -> Cart[Real, M])(y - x), (g' : (Cart[Real, Q]) -> Cart[Real, N])(y - x))), vec(0), within(at(x), (s : (Cart[Real, Q]) -> Bool)))"), x2507 => @tactics.mp_tac(x2507))
  let t2504 = @drule.match_mp(@topology.thm("LIM_ADD"))
  let t2506 = @tactics.disch_then(fn(x2505 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2504(x2505))
  })
  let t2500 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t2499 = @tactics.disch_then(@tactics.ante_res_then(x2496 => @tactics.mp_tac(x2496)))
  let t2495 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t2494 = @tactics.remove_then("contf", x2491 => @tactics.mp_tac(x2491))
  let t2490 = @tactics.remove_then("dg", x2487 => @tactics.mp_tac(x2487))
  let t2486 = @tactics.disch_then(@tactics.ante_res_then(x2483 => @tactics.mp_tac(x2483)))
  let t2482 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t2481 = @tactics.remove_then("df", x2478 => @tactics.mp_tac(x2478))
  let t2477 = @tactics.remove_then("contg", x2474 => @tactics.mp_tac(x2474))
  let t2473 = @simp.asm_rewrite_tac(@list.List([]))
  let t2471 = @term_syntax.parse_term("(h : (Cart[Real, M], Cart[Real, N]) -> Cart[Real, P])")
  let t2472 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("within(at((x : Cart[Real, Q])), (s : (Cart[Real, Q]) -> Bool))"), t2471]), @topology.thm("LIM_BILINEAR")))
  let t2469 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2468 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("linear")]))
  let t2467 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.thm("linear")])))
  let t2465 = @simp.gen_rewrite_rule(fn(x2464 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2464
  }, @list.List([@vectors.thm("bilinear")]))
  let t2470 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x2466 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(t2465(x2466))
  }), t2467), t2468), t2469), @vectors.vector_arith_tac), @tactics.all_tac])
  let t2463 = @tactics.disch_then(@tactics.conjuncts_then2(x2456 => @tactics.assume_tac(x2456), x2460 => @tactics.label_tac("dg", x2460)))
  let t2453 = @simp.gen_rewrite_rule(fn(x2452 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2452
  }, @list.List([thm_store.get("has_derivative_within")]))
  let t2455 = @tactics.first_x_assum(fn(x2454 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2453(x2454))
  })
  let t2446 = @simp.asm_simp_tac(@list.List([@topology.thm("LIM_LINEAR"), @topology.thm("LIM_SUB"), @topology.thm("LIM_CONST"), @topology.thm("LIM_WITHIN_ID")]))
  let t2445 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_0"), @vectors.thm("VECTOR_SUB_REFL")])), @tactics.all_tac])
  let t2444 = @tactics.subgoal_then(@term_syntax.parse_term("vec(0) == (f' : (Cart[Real, Q]) -> Cart[Real, M])((x : Cart[Real, Q]) - x)"), x2441 => @tactics.subst1_tac(x2441))
  let t2440 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_CONST")]))
  let t2439 = @tactics.match_mp_tac(@topology.thm("LIM_ADD"))
  let t2447 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x2436 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2437 = @equal.land_conv(x2436)
    fn(x2438 : @kernel.Term) -> @kernel.Thm raise {
      s2437(x2438)
    }
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_RID"))])), t2439), t2440), t2444), t2445), t2446)])
  let t2448 = @tactics.subgoal_tac("contf", @term_syntax.parse_term("op_minus_minus_gt((y : Cart[Real, Q]) => (f : (Cart[Real, Q]) -> Cart[Real, M])((x : Cart[Real, Q])) + (f' : (Cart[Real, Q]) -> Cart[Real, M])(y - x), f(x), within(at(x), (s : (Cart[Real, Q]) -> Bool)))"), t2447)
  let t2435 = @tactics.disch_then(@tactics.conjuncts_then2(x2428 => @tactics.assume_tac(x2428), x2432 => @tactics.label_tac("df", x2432)))
  let t2427 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative_within")]))
  let t2426 = @tactics.undisch_tac(@term_syntax.parse_term("has_derivative((f : (Cart[Real, Q]) -> Cart[Real, M]), (f' : (Cart[Real, Q]) -> Cart[Real, M]), within(at((x : Cart[Real, Q])), (s : (Cart[Real, Q]) -> Bool)))"))
  let t2423 = @meson.asm_meson_tac(@list.List([thm_store.get("differentiable"), thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_WITHIN")]))
  let t2424 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("CONTINUOUS_WITHIN"))])), t2423)])
  let t2425 = @tactics.subgoal_tac("contg", @term_syntax.parse_term("op_minus_minus_gt((g : (Cart[Real, Q]) -> Cart[Real, N]), g((x : Cart[Real, Q])), within(at(x), (s : (Cart[Real, Q]) -> Bool)))"), t2424)
  let t2548 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2425), t2426), t2427), t2435), t2448), t2455), t2463), @tactics.conj_tac), t2470), t2472), t2473), @tactics.strip_tac), t2477), t2481), t2482), t2486), t2490), t2494), t2495), t2499), t2500), t2506), t2510), t2547)
  thm_store.set("HAS_DERIVATIVE_BILINEAR_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ h : (Cart[Real, M], Cart[Real, N]) -> Cart[Real, P], ∀ f : (Cart[Real, Q]) -> Cart[Real, M], ∀ g : (Cart[Real, Q]) -> Cart[Real, N], ∀ f' : (Cart[Real, Q]) -> Cart[Real, M], ∀ g' : (Cart[Real, Q]) -> Cart[Real, N], ∀ x : Cart[Real, Q], ∀ s : (Cart[Real, Q]) -> Bool, has_derivative(f, f', within(at(x), s)) && has_derivative(g, g', within(at(x), s)) && bilinear(h) → has_derivative((x : Cart[Real, Q]) => h(f(x), g(x)), (d : Cart[Real, Q]) => h(f(x), g'(d)) + h(f'(d), g(x)), within(at(x), s))"), t2548))
}

///|
/// HAS_DERIVATIVE_BILINEAR_AT
fn step_138() -> Unit raise {
  let t2550 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("has_derivative_within")), thm_store.get("HAS_DERIVATIVE_BILINEAR_WITHIN")]))
  let t2549 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))]))
  let t2551 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_derivative_at")])), t2549), t2550)
  thm_store.set("HAS_DERIVATIVE_BILINEAR_AT", @tactics.prove(@term_syntax.parse_term("∀ h : (Cart[Real, M], Cart[Real, N]) -> Cart[Real, P], ∀ f : (Cart[Real, Q]) -> Cart[Real, M], ∀ g : (Cart[Real, Q]) -> Cart[Real, N], ∀ f' : (Cart[Real, Q]) -> Cart[Real, M], ∀ g' : (Cart[Real, Q]) -> Cart[Real, N], ∀ x : Cart[Real, Q], has_derivative(f, f', at(x)) && has_derivative(g, g', at(x)) && bilinear(h) → has_derivative((x : Cart[Real, Q]) => h(f(x), g(x)), (d : Cart[Real, Q]) => h(f(x), g'(d)) + h(f'(d), g(x)), at(x))"), t2551))
}

///|
/// BILINEAR_DIFFERENTIABLE_AT_COMPOSE
fn step_139() -> Unit raise {
  let t2560 = @meson.meson_tac(@list.List([]))
  let t2559 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FRECHET_DERIVATIVE_WORKS")), thm_store.get("differentiable")]))
  let t2556 = @drule.match_mp(thm_store.get("HAS_DERIVATIVE_BILINEAR_AT"))
  let t2558 = @tactics.disch_then(fn(x2557 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2556(x2557))
  })
  let t2552 = @simp.rewrite_tac(@list.List([thm_store.get("FRECHET_DERIVATIVE_WORKS")]))
  let t2561 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2552), t2558), t2559), t2560)
  thm_store.set("BILINEAR_DIFFERENTIABLE_AT_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, P], ∀ h : (Cart[Real, N], Cart[Real, P]) -> Cart[Real, Q], ∀ a : Cart[Real, M], differentiable(f, at(a)) && differentiable(g, at(a)) && bilinear(h) → differentiable((x : Cart[Real, M]) => h(f(x), g(x)), at(a))"), t2561))
}

///|
/// BILINEAR_DIFFERENTIABLE_WITHIN_COMPOSE
fn step_140() -> Unit raise {
  let t2570 = @meson.meson_tac(@list.List([]))
  let t2569 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FRECHET_DERIVATIVE_WORKS")), thm_store.get("differentiable")]))
  let t2566 = @drule.match_mp(thm_store.get("HAS_DERIVATIVE_BILINEAR_WITHIN"))
  let t2568 = @tactics.disch_then(fn(x2567 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2566(x2567))
  })
  let t2562 = @simp.rewrite_tac(@list.List([thm_store.get("FRECHET_DERIVATIVE_WORKS")]))
  let t2571 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2562), t2568), t2569), t2570)
  thm_store.set("BILINEAR_DIFFERENTIABLE_WITHIN_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, P], ∀ h : (Cart[Real, N], Cart[Real, P]) -> Cart[Real, Q], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, differentiable(f, within(at(x), s)) && differentiable(g, within(at(x), s)) && bilinear(h) → differentiable((x : Cart[Real, M]) => h(f(x), g(x)), within(at(x), s))"), t2571))
}

///|
/// BILINEAR_DIFFERENTIABLE_ON_COMPOSE
fn step_141() -> Unit raise {
  let t2572 = @meson.meson_tac(@list.List([thm_store.get("BILINEAR_DIFFERENTIABLE_WITHIN_COMPOSE")]))
  let t2573 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable_on")])), t2572)
  thm_store.set("BILINEAR_DIFFERENTIABLE_ON_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, P], ∀ h : (Cart[Real, N], Cart[Real, P]) -> Cart[Real, Q], ∀ s : (Cart[Real, M]) -> Bool, differentiable_on(f, s) && differentiable_on(g, s) && bilinear(h) → differentiable_on((x : Cart[Real, M]) => h(f(x), g(x)), s)"), t2573))
}

///|
/// DIFFERENTIABLE_AT_LIFT_DOT2
fn step_142() -> Unit raise {
  let t2580 = @simp.rewrite_tac(@list.List([]))
  let t2577 = @drule.match_mp(@drule.match_mp(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool) → (s : Bool)) == (r → p && q → s)"))]))(thm_store.get("BILINEAR_DIFFERENTIABLE_AT_COMPOSE")))(@topology.thm("BILINEAR_DOT")))
  let t2579 = @tactics.disch_then(fn(x2578 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2577(x2578))
  })
  let t2581 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2579), t2580)
  thm_store.set("DIFFERENTIABLE_AT_LIFT_DOT2", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], differentiable(f, at(x)) && differentiable(g, at(x)) → differentiable((x : Cart[Real, M]) => lift(dot(f(x), g(x))), at(x))"), t2581))
}

///|
/// DIFFERENTIABLE_WITHIN_LIFT_DOT2
fn step_143() -> Unit raise {
  let t2588 = @simp.rewrite_tac(@list.List([]))
  let t2585 = @drule.match_mp(@drule.match_mp(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool) → (s : Bool)) == (r → p && q → s)"))]))(thm_store.get("BILINEAR_DIFFERENTIABLE_WITHIN_COMPOSE")))(@topology.thm("BILINEAR_DOT")))
  let t2587 = @tactics.disch_then(fn(x2586 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2585(x2586))
  })
  let t2589 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2587), t2588)
  thm_store.set("DIFFERENTIABLE_WITHIN_LIFT_DOT2", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, differentiable(f, within(at(x), s)) && differentiable(g, within(at(x), s)) → differentiable((x : Cart[Real, M]) => lift(dot(f(x), g(x))), within(at(x), s))"), t2589))
}

///|
/// DIFFERENTIABLE_ON_LIFT_DOT2
fn step_144() -> Unit raise {
  let t2596 = @simp.rewrite_tac(@list.List([]))
  let t2593 = @drule.match_mp(@drule.match_mp(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool) → (s : Bool)) == (r → p && q → s)"))]))(thm_store.get("BILINEAR_DIFFERENTIABLE_ON_COMPOSE")))(@topology.thm("BILINEAR_DOT")))
  let t2595 = @tactics.disch_then(fn(x2594 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2593(x2594))
  })
  let t2597 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2595), t2596)
  thm_store.set("DIFFERENTIABLE_ON_LIFT_DOT2", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, differentiable_on(f, s) && differentiable_on(g, s) → differentiable_on((x : Cart[Real, M]) => lift(dot(f(x), g(x))), s)"), t2597))
}

///|
/// HAS_DERIVATIVE_MUL_WITHIN
fn step_145() -> Unit raise {
  let t2605 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("DROP_CMUL"), @vectors.thm("LIFT_DROP")]))
  let t2601 = @bool.ispec(@term_syntax.parse_term("(x : Cart[Real, Unit]) => (y : Cart[Real, M]) => op_pct(drop(x), y)"), thm_store.get("HAS_DERIVATIVE_BILINEAR_WITHIN"))
  let t2602 = @drule.match_mp(@simp.rewrite_rule(@list.List([@vectors.thm("BILINEAR_DROP_MUL")]))(t2601))
  let t2604 = @tactics.disch_then(fn(x2603 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2602(x2603))
  })
  let t2606 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2604), t2605)
  thm_store.set("HAS_DERIVATIVE_MUL_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Real, ∀ f' : (Cart[Real, M]) -> Real, ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, has_derivative(o(lift, f), o(lift, f'), within(at(a), s)) && has_derivative(g, g', within(at(a), s)) → has_derivative((x : Cart[Real, M]) => op_pct(f(x), g(x)), (h : Cart[Real, M]) => op_pct(f(a), g'(h)) + op_pct(f'(h), g(a)), within(at(a), s))"), t2606))
}

///|
/// HAS_DERIVATIVE_MUL_AT
fn step_146() -> Unit raise {
  let t2607 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_MUL_WITHIN")]))
  let t2608 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t2607)
  thm_store.set("HAS_DERIVATIVE_MUL_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Real, ∀ f' : (Cart[Real, M]) -> Real, ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], has_derivative(o(lift, f), o(lift, f'), at(a)) && has_derivative(g, g', at(a)) → has_derivative((x : Cart[Real, M]) => op_pct(f(x), g(x)), (h : Cart[Real, M]) => op_pct(f(a), g'(h)) + op_pct(f'(h), g(a)), at(a))"), t2608))
}

///|
/// HAS_DERIVATIVE_SQNORM_AT
fn step_147() -> Unit raise {
  let t2616 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @vectors.thm("DOT_SYM")]))
  let t2615 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t2614 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_ID"), @topology.thm("BILINEAR_DOT"), @vectors.thm("NORM_POW_2")]))
  let t2609 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t2610 = @term_syntax.parse_term("(x : Cart[Real, N]) => x")
  let t2611 = @term_syntax.parse_term("(x : Cart[Real, N]) => x")
  let t2612 = @term_syntax.parse_term("(x : Cart[Real, N]) => x")
  let t2613 = @term_syntax.parse_term("(x : Cart[Real, N]) => x")
  let t2617 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N]) => (y : Cart[Real, N]) => lift(dot(x, y))"), t2613, t2612, t2611, t2610, t2609]), thm_store.get("HAS_DERIVATIVE_BILINEAR_AT")))), t2614), t2615), @tactics.ap_thm_tac), @tactics.ap_term_tac), t2616), @vectors.vector_arith_tac)
  thm_store.set("HAS_DERIVATIVE_SQNORM_AT", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], has_derivative((x : Cart[Real, N]) => lift(pow(norm(x), 2)), (x : Cart[Real, N]) => op_pct(real_of_num(2), lift(dot(a, x))), at(a))"), t2617))
}

///|
/// DIFFERENTIABLE_MUL_WITHIN
fn step_148() -> Unit raise {
  let t2623 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @vectors.thm("BILINEAR_DROP_MUL")]))
  let t2618 = @term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)")
  let t2619 = @term_syntax.parse_term("(a : Cart[Real, M])")
  let t2620 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => (y : Cart[Real, N]) => op_pct(drop(x), y)")
  let t2621 = @term_syntax.parse_term("(g : (Cart[Real, M]) -> Cart[Real, N])")
  let t2622 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o(lift, (f : (Cart[Real, M]) -> Real))"), t2621, t2620, t2619, t2618]), thm_store.get("BILINEAR_DIFFERENTIABLE_WITHIN_COMPOSE")))
  let t2624 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2622), t2623)
  thm_store.set("DIFFERENTIABLE_MUL_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Real, ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, differentiable(o(lift, f), within(at(a), s)) && differentiable(g, within(at(a), s)) → differentiable((x : Cart[Real, M]) => op_pct(f(x), g(x)), within(at(a), s))"), t2624))
}

///|
/// DIFFERENTIABLE_MUL_AT
fn step_149() -> Unit raise {
  let t2625 = @simp.rewrite_tac(@list.List([thm_store.get("DIFFERENTIABLE_MUL_WITHIN")]))
  let t2626 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t2625)
  thm_store.set("DIFFERENTIABLE_MUL_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Real, ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ a : Cart[Real, M], differentiable(o(lift, f), at(a)) && differentiable(g, at(a)) → differentiable((x : Cart[Real, M]) => op_pct(f(x), g(x)), at(a))"), t2626))
}

///|
/// DIFFERENTIABLE_SQNORM_AT
fn step_150() -> Unit raise {
  let t2627 = @meson.meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_SQNORM_AT")]))
  let t2628 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("differentiable")])), t2627)
  thm_store.set("DIFFERENTIABLE_SQNORM_AT", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], differentiable((x : Cart[Real, N]) => lift(pow(norm(x), 2)), at(a))"), t2628))
}

///|
/// DIFFERENTIABLE_ON_MUL
fn step_151() -> Unit raise {
  let t2633 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @vectors.thm("BILINEAR_DROP_MUL")]))
  let t2629 = @term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)")
  let t2630 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => (y : Cart[Real, N]) => op_pct(drop(x), y)")
  let t2631 = @term_syntax.parse_term("(g : (Cart[Real, M]) -> Cart[Real, N])")
  let t2632 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o(lift, (f : (Cart[Real, M]) -> Real))"), t2631, t2630, t2629]), thm_store.get("BILINEAR_DIFFERENTIABLE_ON_COMPOSE")))
  let t2634 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2632), t2633)
  thm_store.set("DIFFERENTIABLE_ON_MUL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Real, ∀ g : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, differentiable_on(o(lift, f), s) && differentiable_on(g, s) → differentiable_on((x : Cart[Real, M]) => op_pct(f(x), g(x)), s)"), t2634))
}

///|
/// DIFFERENTIABLE_ON_SQNORM
fn step_152() -> Unit raise {
  let t2635 = @simp.simp_tac(@list.List([thm_store.get("DIFFERENTIABLE_AT_IMP_DIFFERENTIABLE_ON"), thm_store.get("DIFFERENTIABLE_SQNORM_AT")]))
  thm_store.set("DIFFERENTIABLE_ON_SQNORM", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, differentiable_on((x : Cart[Real, N]) => lift(pow(norm(x), 2)), s)"), t2635))
}

///|
/// BAIRE1_PARTIAL_DERIVATIVES
fn step_153() -> Unit raise {
  let t2744 = @simp.rewrite_tac(@list.List([@topology.thm("SEQ_HARMONIC_OFFSET")]))
  let t2743 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_CMUL"))
  let t2742 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL"), @realax.thm("real_div")]))
  let t2741 = @simp.expand_tac("d")
  let t2740 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_VMUL"))
  let t2739 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_CONST")]))
  let t2738 = @tactics.match_mp_tac(@topology.thm("LIM_ADD"))
  let t2737 = @simp.gen_rewrite_tac(fn(x2734 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2735 = @equal.land_conv(x2734)
    fn(x2736 : @kernel.Term) -> @kernel.Thm raise {
      s2735(x2736)
    }
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_RID"))]))
  let t2733 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_0"), @realax.thm("REAL_INV_0"), @vectors.thm("VECTOR_MUL_LZERO"), @metric.thm("EVENTUALLY_TRUE")]))
  let t2732 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL")]))
  let t2731 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("has_derivative_at")])))
  let t2730 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t2745 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("LIM_COMPOSE_AT")), t2730), t2731), t2732), t2733), t2737), t2738), t2739), t2740), t2741), t2742), t2743), t2744)
  let t2727 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LID")]))
  let t2726 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @real.thm("REAL_LT_IMP_NZ")]))
  let t2725 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @vectors.thm("VECTOR_SUB_LDISTRIB")]))
  let t2728 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - ((y : Cart[Real, N]) + (z : Cart[Real, N])) == x - y - z"))])), t2725), t2726), t2727)
  let t2724 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative")]))
  let t2723 = @tactics.match_mp_tac(@vectors.thm("LINEAR_CMUL"))
  let t2729 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2723), t2724), t2728])
  let t2722 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Real, ∀ y : Cart[Real, M], (f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((x : Cart[Real, M]), op_pct(a, y)) == op_pct(a, f'(x, y))"), fn(x2720 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2720
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2719 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @realarith.thm("REAL_LT_IMP_LE"), @vectors.thm("NORM_BASIS")]))
  let t2746 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("VECTOR_ADD_SUB"), @vectors.thm("NORM_MUL")])), t2719), t2722), t2729), t2745])
  let t2718 = @tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => op_pct(inv((d : (Num, Cart[Real, M]) -> Real)(n, (x : Cart[Real, M]))), (f : (Cart[Real, M]) -> Cart[Real, N])(x + op_pct(d(n, x), basis((j : Num)))) - f(x)) - (f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(x, basis(j))) == o((y : Cart[Real, M]) => op_pct(inv(norm(y - x)), f(y) - (f(x) + f'(x, y - x))), (n : Num) => x + op_pct(d(n, x), basis(j)))"), x2715 => @tactics.subst1_tac(x2715))
  let t2714 = @simp.rewrite_tac(@list.List([]))
  let t2713 = @simp.once_rewrite_tac(@list.List([@topology.thm("LIM_NULL")]))
  let t2712 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @vectors.thm("MATRIX_COMPONENT"), @vectors.thm("transp"), @cart.thm("LAMBDA_ETA")]))
  let t2711 = @tactics.match_mp_tac(@topology.thm("LIM_COMPONENT"))
  let t2710 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("TRANSP_COMPONENT"))]))
  let t2708 = @equal.gsym(@vectors.thm("LIFT_CMUL"))
  let t2709 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_COMPONENT")), t2708]))
  let t2747 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])")), @tactics.disch_tac), t2709), t2710), t2711), t2712), t2713), t2714), t2718), t2746)
  let t2707 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_LIFT_SETDIST")]))
  let t2706 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t2705 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_VMUL"))
  let t2704 = @simp.asm_rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t2703 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool) == UNIV"))
  let t2702 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @vectors.thm("LIFT_CMUL")]))
  let t2701 = @simp.expand_tac("d")
  let t2696 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t2695 = @simp.asm_simp_tac(@list.List([@topology.thm("SETDIST_EQ_0_SING"), @topology.thm("CLOSURE_CLOSED"), @equal.gsym(@topology.thm("OPEN_CLOSED"))]))
  let t2694 = @simp.rewrite_tac(@list.List([@topology.thm("SETDIST_POS_LT")]))
  let t2693 = @simp.simp_tac(@list.List([@real.thm("REAL_INV_LT_1"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) < real_of_num((n : Num)) + real_of_num(2)"))]))
  let t2692 = @tactics.match_mp_tac(@real.thm("REAL_LT_LMUL"))
  let t2691 = @simp.rewrite_tac(@list.List([@topology.thm("SETDIST_POS_LE")]))
  let t2690 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x * inv((n : Real)) < x * real_of_num(1) → !(x <= abs(x) / n)")))
  let t2689 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs(real_of_num((n : Num)) + real_of_num(2)) == real_of_num(n) + real_of_num(2)"))]))
  let t2688 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_DIV"), @vectors.thm("NORM_BASIS"), @realarith.thm("REAL_MUL_RID")]))
  let t2687 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SING"), @vectors.norm_arith(@term_syntax.parse_term("distance(((x : Cart[Real, N]), x + (y : Cart[Real, N]))) == norm(y)"))]))
  let t2684 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("SETDIST_LE_DIST")))
  let t2680 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t2681 = @list.List([@term_syntax.parse_term("{(x : Cart[Real, M])}"), t2680])
  let t2686 = @tactics.disch_then(fn(x2685 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2683 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2682 : @kernel.Thm) => @bool.specl(t2681, x2682))(x2683))
    })(t2684(x2685))
  })
  let t2676 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((x : _), (s : (_) -> Bool)) == !IN(x, DIFF(UNIV, s))"))]))
  let t2675 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t2674 = @simp.expand_tac("d")
  let t2673 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t2672 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t2670 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t2697 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x2671 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t2670(x2671))
  }), t2672), t2673), @tactics.disch_tac), t2674), @class.cond_cases_tac), t2675), t2676), t2686), t2687), t2688), t2689), t2690), t2691), t2692), t2693), t2694), t2695), t2696)
  let t2669 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t2668 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_VMUL"))
  let t2667 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_ID")]))
  let t2698 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_ADD")), t2667), t2668), t2669), t2697])
  let t2666 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t2665 = @simp.gen_rewrite_tac(fn(x2662 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2663 = @equal.land_conv(x2662)
    fn(x2664 : @kernel.Term) -> @kernel.Thm raise {
      s2663(x2664)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t2661 = @simp.asm_rewrite_tac(@list.List([]))
  let t2660 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUB"))
  let t2699 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_LIFT_COMPONENT_COMPOSE")), t2660), t2661), t2665), t2666), @tactics.conj_tac), t2698)
  let t2659 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_IMP_NZ")]))
  let t2700 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@topology.thm("CONTINUOUS_ON_INV"))), t2659), t2699])
  let t2658 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t2657 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_MUL"))
  let t2748 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t2657), t2658), @tactics.conj_tac), t2700), t2701), t2702), t2703), t2704), t2705), t2706), t2707), t2747])
  let t2656 = @simp.rewrite_tac(@list.List([]))
  let t2655 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Cart[Real, M]) => op_pct(inv((d : (Num, Cart[Real, M]) -> Real)(n, x)), lift(op_dollar((f : (Cart[Real, M]) -> Cart[Real, N])(x + op_pct(d(n, x), basis((j : Num)))) - f(x), (i : Num))))"))
  let t2654 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_ON"), thm_store.get("differentiable"), thm_store.get("DIFFERENTIABLE_ON_EQ_DIFFERENTIABLE_AT")])), @tactics.all_tac])
  let t2653 = @tactics.subgoal_then(@term_syntax.parse_term("continuous_on((f : (Cart[Real, M]) -> Cart[Real, N]), (s : (Cart[Real, M]) -> Bool))"), x2650 => @tactics.assume_tac(x2650))
  let t2648 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @topology.thm("baire")]))
  let t2647 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t2646 = @simp.asm_simp_tac(@list.List([@topology.thm("SETDIST_EQ_0_SING"), @topology.thm("CLOSURE_CLOSED"), @equal.gsym(@topology.thm("OPEN_CLOSED"))]))
  let t2645 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_01"), @topology.thm("SETDIST_POS_LT")]))
  let t2644 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(2)"))]))
  let t2643 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t2642 = @simp.rewrite_tac(@list.List([]))
  let t2641 = @simp.expand_tac("d")
  let t2649 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2641), t2642), t2643), t2644), @class.cond_cases_tac), t2645), t2646), t2647), t2648])
  let t2640 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ x : Cart[Real, M], IN(x, (s : (Cart[Real, M]) -> Bool)) → real_of_num(0) < (d : (Num, Cart[Real, M]) -> Real)(n, x)"), x2637 => @tactics.assume_tac(x2637))
  let t2636 = @simp.abbrev_tac(@term_syntax.parse_term("(d : (Num, Cart[Real, M]) -> Real) == ((n : Num) => (x : Cart[Real, M]) => (if (s : (Cart[Real, M]) -> Bool) == UNIV { real_of_num(1) } else { setdist(({x}, DIFF(UNIV, s))) }) / (real_of_num(n) + real_of_num(2)))"))
  let t2749 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2636), t2640), t2649), t2653), t2654), t2655), t2656), @tactics.conj_tac), t2748)
  thm_store.set("BAIRE1_PARTIAL_DERIVATIVES", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ i : Num, ∀ j : Num, (∀ x : Cart[Real, M], (IN : (Cart[Real, M], (Cart[Real, M]) -> Bool) -> Bool)(x, s) → (has_derivative : ((Cart[Real, M]) -> Cart[Real, N], (Cart[Real, M]) -> Cart[Real, N], Net[Cart[Real, M]]) -> Bool)(f, f'(x), (at : (Cart[Real, M]) -> Net[Cart[Real, M]])(x))) && (open : ((Cart[Real, M]) -> Bool) -> Bool)(s) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) → (baire : (Num, (Cart[Real, M]) -> Bool, (Cart[Real, M]) -> Cart[Real, Unit]) -> Bool)(1, s, (x : Cart[Real, M]) => lift((op_dollar : (Cart[Real, M], Num) -> Real)((op_dollar : (Cart[Cart[Real, M], N], Num) -> Cart[Real, M])((matrix : ((Cart[Real, M]) -> Cart[Real, N]) -> Cart[Cart[Real, M], N])(f'(x)), i), j)))"), t2749))
}

///|
/// BAIRE1_DET_JACOBIAN
fn step_154() -> Unit raise {
  let t2769 = @meson.asm_meson_tac(@list.List([]))
  let t2768 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG")]))
  let t2765 = @drule.match_mp(@permutations.thm("PERMUTES_IMAGE"))
  let t2767 = @tactics.first_assum(fn(x2766 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2765(x2766))
  })
  let t2761 = @simp.asm_rewrite_tac(@list.List([]))
  let t2760 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))
  let t2759 = @tactics.match_mp_tac(thm_store.get("BAIRE1_PARTIAL_DERIVATIVES"))
  let t2758 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2757 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t2756 = @tactics.match_mp_tac(@topology.thm("BAIRE_PRODUCT"))
  let t2755 = @tactics.match_mp_tac(@topology.thm("BAIRE_CMUL"))
  let t2754 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")]))
  let t2753 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t2752 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("FORALL_IN_GSPEC")]))
  let t2751 = @tactics.match_mp_tac(@topology.thm("BAIRE_VSUM"))
  let t2750 = @simp.rewrite_tac(@list.List([@determinants.thm("det"), @vectors.thm("LIFT_SUM"), @trivia.thm("o_DEF")]))
  let t2770 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2750), t2751), t2752), t2753), @tactics.disch_tac), t2754), t2755), t2756), t2757), t2758), t2759), t2760), t2761), t2767), t2768), t2769)
  thm_store.set("BAIRE1_DET_JACOBIAN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), at(x))) && open(s) → baire(1, s, (x : Cart[Real, N]) => lift(det(matrix(f'(x)))))"), t2770))
}

///|
/// GATEAUX_DERIVATIVE_WITHIN
fn step_155() -> Unit raise {
  let t2880 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @vectors.thm("VECTOR_MUL_LID")]))
  let t2879 = @tactics.match_mp_tac(@vectors.vector_arith(@term_syntax.parse_term("op_pct((a : Real), (y : Cart[Real, N])) == (z : Cart[Real, N]) → (c : Cart[Real, N]) - op_pct(a, (x : Cart[Real, N]) + y) == c - op_pct(a, x) - z")))
  let t2878 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_LDISTRIB")]))
  let t2876 = @equal.gsym(@vectors.thm("NORM_MUL"))
  let t2877 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_INV")), t2876]))
  let t2875 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @real.thm("REAL_ABS_ABS")]))
  let t2874 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t2873 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("DROP_VEC"), @vectors.thm("LIFT_DROP")]))
  let t2872 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01"), @vectors.thm("FORALL_LIFT"), @vectors.thm("LIFT_DROP")]))
  let t2871 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2870 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_WITHIN"), @vectors.thm("DIST_0"), @vectors.thm("NORM_POS_LT"), @sets.thm("IN_ELIM_THM")]))
  let t2869 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIM_TRANSFORM_EVENTUALLY")))
  let t2868 = @simp.once_rewrite_tac(@list.List([@topology.thm("LIM_NULL_NORM")]))
  let t2867 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_EQ_0"), @calc_rat.real_field(@term_syntax.parse_term("!((y : Real) == real_of_num(0)) → y * ((x : Real) * inv(y)) == x"))]))
  let t2866 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @vectors.thm("VECTOR_MUL_RZERO")]))
  let t2863 = @drule.match_mp(@topology.thm("LIM_CMUL"))
  let t2860 = @term_syntax.parse_term("norm((y : Cart[Real, M]))")
  let t2865 = @tactics.disch_then(fn(x2864 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2862 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2861 : @kernel.Thm) => @bool.spec(t2860, x2861))(x2862))
    })(t2863(x2864))
  })
  let t2856 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_INV_MUL"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t2855 = @list.List([@meson.meson_tac(@list.List([@real.thm("REAL_LT_01")])), @tactics.all_tac])
  let t2854 = @simp.simp_tac(@list.List([@topology.thm("EVENTUALLY_WITHIN"), @equal.gsym(@vectors.thm("DIST_NZ")), @vectors.thm("VECTOR_ADD_SUB"), @sets.thm("IN_ELIM_THM")]))
  let t2853 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_EQ")), @vectors.thm("LIFT_NUM"), @vectors.thm("LIFT_DROP")]))
  let t2852 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("VECTOR_EQ_ADDR"), @vectors.thm("VECTOR_MUL_EQ_0")]))
  let t2849 = @drule.match_mp(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool) → (s : Bool)) == (p && r → q → s)"))]))(@topology.thm("LIM_COMPOSE_WITHIN")))
  let t2851 = @tactics.disch_then(fn(x2850 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2849(x2850))
  })
  let t2843 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_RID"), @theorems.thm("IMP_IMP")]))
  let t2844 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_WITHIN"), @vectors.thm("DROP_VEC"), @vectors.thm("VECTOR_MUL_LZERO")])), t2843)
  let t2842 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_WITHIN_ID")]))
  let t2841 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t2840 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_MUL"))
  let t2839 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t2845 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ADD")), t2839), t2840), t2841), t2842), t2844])
  let t2838 = @tactics.subgoal_then(@term_syntax.parse_term("continuous((t : Cart[Real, Unit]) => (x : Cart[Real, M]) + op_pct(drop(t), (y : Cart[Real, M])), within(at(vec(0)), {(t : Cart[Real, Unit]) | IN(x + op_pct(drop(t), y), (s : (Cart[Real, M]) -> Bool))}))"), x2835 => @tactics.mp_tac(x2835))
  let t2834 = @simp.once_rewrite_tac(@list.List([@topology.thm("LIM_NULL")]))
  let t2833 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_RID"), @vectors.thm("VECTOR_SUB_REFL"), @topology.thm("LIM_CONST")]))
  let t2832 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Real, M]) == vec(0)"))
  let t2829 = @drule.match_mp(@vectors.thm("LINEAR_CMUL"))
  let t2831 = @tactics.first_x_assum(fn(x2830 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t2829(x2830))
  })
  let t2823 = @drule.match_mp(@vectors.thm("LINEAR_0"))
  let t2825 = @tactics.first_assum(fn(x2824 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t2823(x2824))
  })
  let t2819 = @tactics.disch_then(@tactics.conjuncts_then2(x2813 => @tactics.assume_tac(x2813), x2816 => @tactics.mp_tac(x2816)))
  let t2812 = @simp.asm_simp_tac(@list.List([thm_store.get("has_derivative"), @topology.thm("NETLIMIT_WITHIN")]))
  let t2808 = @sets.set_tac(@list.List([]))
  let t2807 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("LIMPT_SUBSET")))
  let t2809 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("DROP_VEC"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_ADD_RID")])), t2807), t2808)
  let t2806 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_WITHIN_ID")]))
  let t2805 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_VMUL"))
  let t2804 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t2810 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ADD")), t2804), t2805), t2806), t2809])
  let t2803 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RCANCEL"), @vectors.thm("DROP_EQ")]))
  let t2802 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) + (x : Cart[Real, N]) == a + (y : Cart[Real, N])) == (x == y)"))]))
  let t2799 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIMIT_POINT_OF_IMAGE")))
  let t2796 = @term_syntax.parse_term("(r : Cart[Real, Unit]) => (x : Cart[Real, M]) + op_pct(drop(r), (y : Cart[Real, M]))")
  let t2801 = @tactics.disch_then(fn(x2800 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2798 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2797 : @kernel.Thm) => @bool.ispec(t2796, x2797))(x2798))
    })(t2799(x2800))
  })
  let t2792 = @simp.rewrite_tac(@list.List([@topology.thm("TRIVIAL_LIMIT_WITHIN"), @class.thm("CONTRAPOS_THM")]))
  let t2789 = @simp.gen_rewrite_rule(fn(x2788 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2788
  }, @list.List([@topology.thm("TRIVIAL_LIMIT_WITHIN")]))
  let t2791 = @tactics.first_x_assum(fn(x2790 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2789(x2790))
  })
  let t2784 = @tactics.match_mp_tac(@topology.thm("LIM_TRIVIAL"))
  let t2811 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  }), t2784), t2791), t2792), t2801), t2802), t2803), @tactics.ants_tac), t2810), @tactics.all_tac])
  let t2782 = @class.asm_cases_tac(@term_syntax.parse_term("trivial_limit(within(at((x : Cart[Real, M])), (s : (Cart[Real, M]) -> Bool)))"))
  let t2780 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DROP_VEC"), @vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_RID"), @vectors.thm("VECTOR_SUB_REFL"), @topology.thm("LIM_CONST")]))
  let t2778 = @simp.rewrite_rule(@list.List([thm_store.get("has_derivative")]))
  let t2775 = @drule.match_mp(@vectors.thm("LINEAR_0"))
  let t2781 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(x2779 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2777 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x2776 : @kernel.Thm) -> @tactics.Tactic raise {
        @tactics.assume_tac(t2775(x2776))
      })(@bool.conjunct1(x2777))
    })(t2778(x2779))
  }), t2780), @tactics.all_tac])
  let t2771 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Real, M]) == vec(0)"))
  let t2881 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2771), t2781), t2782), t2811), t2812), t2819), t2825), t2831), t2832), t2833), t2834), t2838), t2845), t2851), t2852), t2853), t2854), @tactics.ants_tac), t2855), t2856), t2865), t2866), t2867), t2868), t2869), t2870), t2871), t2872), t2873), t2874), @tactics.strip_tac), t2875), t2877), @tactics.ap_term_tac), t2878), t2879), t2880)
  thm_store.set("GATEAUX_DERIVATIVE_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ s : (Cart[Real, M]) -> Bool, ∀ x : Cart[Real, M], ∀ y : Cart[Real, M], has_derivative(f, f', within(at(x), s)) → op_minus_minus_gt((t : Cart[Real, Unit]) => op_pct(inv(drop(t)), f(x + op_pct(drop(t), y)) - f(x)), f'(y), within(at(vec(0)), {(t : Cart[Real, Unit]) | IN(x + op_pct(drop(t), y), s)}))"), t2881))
}

///|
/// GATEAUX_DERIVATIVE
fn step_156() -> Unit raise {
  let t2892 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @sets.thm("UNIV_GSPEC")]))
  let t2889 = @drule.match_mp(thm_store.get("GATEAUX_DERIVATIVE_WITHIN"))
  let t2886 = @term_syntax.parse_term("(y : Cart[Real, M])")
  let t2891 = @tactics.disch_then(fn(x2890 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2888 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2887 : @kernel.Thm) => @bool.spec(t2886, x2887))(x2888))
    })(t2889(x2890))
  })
  let t2882 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))]))
  let t2893 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2882), t2891), t2892)
  thm_store.set("GATEAUX_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ y : Cart[Real, M], has_derivative(f, f', at(x)) → op_minus_minus_gt((t : Cart[Real, Unit]) => op_pct(inv(drop(t)), f(x + op_pct(drop(t), y)) - f(x)), f'(y), at(vec(0)))"), t2893))
}

///|
/// GATEAUX_DERIVATIVE_LIPSCHITZ
fn step_157() -> Unit raise {
  let t3059 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_LID"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t3057 = @equal.gsym(@realax.thm("real_div"))
  let t3058 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(t3057)]))
  let t3056 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("dist"))]))
  let t3055 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @vectors.thm("NORM_EQ_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3054 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_NEG"), @vectors.vector_arith(@term_syntax.parse_term("op_pct((a : Real), (y : Cart[Real, M]) - ((x : Cart[Real, M]) + op_pct((b : Real), (u : Cart[Real, M])))) == -(op_pct(a * b, u) - op_pct(a, y - x)) && op_pct(a, y - x - op_pct(b, u)) == -(op_pct(a * b, u) - op_pct(a, y - x))"))]))
  let t3052 = @equal.gsym(@vectors.thm("NORM_MUL"))
  let t3053 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_INV")), t3052]))
  let t3051 = @simp.gen_rewrite_tac(fn(x3050 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3046 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3040 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3041 = @equal.land_conv(x3040)
        fn(x3042 : @kernel.Term) -> @kernel.Thm raise {
          s3041(x3042)
        }
      })((fn(x3043 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3044 = @equal.land_conv(x3043)
        fn(x3045 : @kernel.Term) -> @kernel.Thm raise {
          s3044(x3045)
        }
      })(x3046))
    })((fn(x3047 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3048 = @equal.rand_conv(x3047)
      fn(x3049 : @kernel.Term) -> @kernel.Thm raise {
        s3048(x3049)
      }
    })(x3050))
  }, @list.List([@equal.gsym(@vectors.thm("REAL_ABS_NORM"))]))
  let t3039 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(@realax.thm("real_div"))]))
  let t3038 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ"), @equal.gsym(@real.thm("REAL_LE_LDIV_EQ")), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3037 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@realax.thm("REAL_LE_TRANS")))
  let t3034 = @tactics.first_x_assum(fn(x3023 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x3023
    let t3028 = @drule.part_match(@equal.lhand, th_1)
    fn(x3033 : @tactics.Goal) -> @tactics.Goalstate raise {
      (fn(x3032 : @tactics.Goal) -> @tactics.Tactic raise {
        (fn(x3030 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x3029 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t3028(x3029))
          })(@equal.lhand(x3030))
        })((fn(x3031 : @tactics.Goal) -> @kernel.Term {
          x3031.1
        })(x3032))
      })(x3033)(x3033)
    }
  })
  let t3022 = @equal.gsym(@vectors.thm("LINEAR_SUB"))
  let t3035 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("LINEAR_CMUL")), t3022])), t3034)
  let t3020 = @simp.asm_simp_tac(@list.List([@topology.thm("IN_CBALL"), @simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(@vectors.thm("dist")), @vectors.thm("REAL_ABS_NORM"), @realarith.thm("REAL_LT_IMP_LE"), @vectors.thm("VECTOR_ADD_SUB"), @vectors.thm("NORM_MUL"), @realarith.thm("REAL_MUL_RID")]))
  let t3019 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @topology.thm("IN_SPHERE_0")])))
  let t3017 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))
  let t3021 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.first_x_assum(fn(x3018 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t3017(x3018))
  })), t3019), t3020), @tactics.all_tac])
  let t3036 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x3005 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3005
    let t3011 = @drule.part_match(fn(x3010 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@kernel.rand(x3010))
    }, th)
    fn(x3016 : @tactics.Goal) -> @tactics.Goalstate raise {
      (fn(x3015 : @tactics.Goal) -> @tactics.Tactic raise {
        (fn(x3013 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x3012 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t3011(x3012))
          })(@equal.lhand(x3013))
        })((fn(x3014 : @tactics.Goal) -> @kernel.Term {
          x3014.1
        })(x3015))
      })(x3016)(x3016)
    }
  }), @tactics.ants_tac), t3021), t3035])
  let t3004 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("norm((y : Cart[Real, M]) - (z : Cart[Real, M])) <= (a : Real) && norm((d : Cart[Real, M]) - (e : Cart[Real, M])) <= (b : Real) → norm(y - ((x : Cart[Real, M]) + d)) - norm(z - x - e) <= a + b")))
  let t3003 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(y : Real) - (x : Real) <= (B : Real) * (e : Real) + (D : Real) * e → x < e → y < (B + (D + real_of_num(1))) * e")))
  let t3002 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3000 = @equal.gsym(@realax.thm("real_div"))
  let t3001 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(t3000)]))
  let t2999 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM"), @equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("DROP_VEC")]))
  let t2997 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @equal.gsym(@vectors.thm("VECTOR_SUB_LDISTRIB")), @vectors.thm("NORM_MUL")]))
  let t2998 = @list.List([@simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @vectors.thm("NORM_EQ_0"), @vectors.thm("VECTOR_SUB_EQ"), @vectors.thm("VECTOR_MUL_LID")])), t2997])
  let t2996 = @tactics.subgoal_then(@term_syntax.parse_term("(f' : (Cart[Real, M]) -> Cart[Real, N])((u : Cart[Real, M])) == op_pct(inv(norm((y : Cart[Real, M]) - (x : Cart[Real, M]))), op_pct(norm(y - x), f'(u)))"), x2993 => @tactics.subst1_tac(x2993))
  let t2992 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ"), @vectors.thm("LIFT_DROP")]))
  let t2991 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_LIFT"), @vectors.thm("REAL_ABS_NORM")]))
  let t2986 = @term_syntax.parse_term("lift(norm((y : Cart[Real, M]) - (x : Cart[Real, M])))")
  let t2987 = @list.List([@term_syntax.parse_term("(u : Cart[Real, M])"), t2986])
  let t2990 = @tactics.first_x_assum(fn(x2989 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2988 : @kernel.Thm) => @bool.specl(t2987, x2988))(x2989))
  })
  let t2981 = @tactics.match_mp_tac(@real.thm("REAL_DIV_LMUL"))
  let t2980 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t2982 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE")), t2980), @tactics.ap_thm_tac), @tactics.ap_term_tac), t2981), @calc_rat.asm_real_arith_tac)])
  let t2978 = @term_syntax.parse_term("((B : Real) + ((D : Real) + real_of_num(1))) * ((e : Real) / (B + (D + real_of_num(1))) * norm((y : Cart[Real, M]) - (x : Cart[Real, M])))")
  let t2979 = @tactics.trans_tac(@realarith.thm("REAL_LTE_TRANS"))(t2978)
  let t2977 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t2975 = @equal.gsym(@realax.thm("real_div"))
  let t2976 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(t2975)]))
  let t2974 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : Cart[Real, M])"))(@tactics.strip_assume_tac))
  let t2973 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @vectors.thm("NORM_EQ_0"), @vectors.thm("VECTOR_SUB_EQ"), @topology.thm("IN_BALL")]))
  let t2972 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_0"), @vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t2968 = @term_syntax.parse_term("op_pct(inv(norm((y : Cart[Real, M]) - (x : Cart[Real, M]))), y - x)")
  let t2971 = @tactics.disch_then(fn(x2970 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2969 : @kernel.Thm) => @bool.spec(t2968, x2969))(x2970))
  })
  let t2964 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @topology.thm("IN_SPHERE"), @sets.thm("IN_ELIM_THM")]))
  let t2961 = @simp.gen_rewrite_rule(fn(x2958 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2959 = @equal.rand_conv(x2958)
    fn(x2960 : @kernel.Term) -> @kernel.Thm raise {
      s2959(x2960)
    }
  }, @list.List([@sets.thm("UNIONS_IMAGE")]))
  let t2963 = @tactics.first_x_assum(fn(x2962 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2961(x2962))
  })
  let t2954 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, M])"))
  let t2953 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @vectors.thm("dist"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t2952 = @simp.asm_simp_tac(@list.List([@sets.thm("REAL_LT_INF_FINITE"), @sets.thm("FINITE_IMAGE"), @sets.thm("IMAGE_EQ_EMPTY")]))
  let t2951 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_MIN")]))
  let t2950 = @tactics.exists_tac(@term_syntax.parse_term("min((r : Real), inf(IMAGE((d : (Cart[Real, M]) -> Real), (k : (Cart[Real, M]) -> Bool))))"))
  let t2949 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : (Cart[Real, M]) -> Real)"))
  let t2948 = @simp.asm_rewrite_tac(@list.List([@class.thm("SKOLEM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @theorems.thm("FORALL_AND_THM")]))
  let t2947 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (B : Real) && real_of_num(0) < (D : Real) → real_of_num(0) < B + (D + real_of_num(1))"))]))
  let t2943 = @term_syntax.parse_term("(e : Real) / ((B : Real) + ((D : Real) + real_of_num(1)))")
  let t2946 = @tactics.disch_then(fn(x2945 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2944 : @kernel.Thm) => @bool.spec(t2943, x2944))(x2945))
  })
  let t2939 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t2938 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_0")]))
  let t2935 = @simp.gen_rewrite_rule(fn(x2932 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2933 = @equal.binder_conv(x2932)
    fn(x2934 : @kernel.Term) -> @kernel.Thm raise {
      s2933(x2934)
    }
  }, @list.List([@topology.thm("LIM_AT")]))
  let t2937 = @tactics.first_assum(fn(x2936 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2935(x2936))
  })
  let t2928 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES"), @sets.thm("UNIONS_0"), @sets.thm("SUBSET_EMPTY"), @topology.thm("SPHERE_EQ_EMPTY")]))
  let t2927 = @class.asm_cases_tac(@term_syntax.parse_term("(k : (Cart[Real, M]) -> Bool) == {}"))
  let t2926 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : (Cart[Real, M]) -> Bool)"))
  let t2925 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (B : Real) && real_of_num(0) < (D : Real) → real_of_num(0) < B + (D + real_of_num(1))"))]))
  let t2921 = @term_syntax.parse_term("(e : Real) / ((B : Real) + ((D : Real) + real_of_num(1)))")
  let t2924 = @tactics.disch_then(fn(x2923 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2922 : @kernel.Thm) => @bool.spec(t2921, x2922))(x2923))
  })
  let t2917 = @simp.rewrite_tac(@list.List([@topology.thm("COMPACT_SPHERE")]))
  let t2916 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(sphere : ((Cart[Real, M], Real), Cart[Real, M]) -> Bool)(((vec : (Num) -> Cart[Real, M])(0), real_of_num(1)))"), @topology.thm("COMPACT_IMP_TOTALLY_BOUNDED")))
  let t2915 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2914 = @simp.asm_rewrite_tac(@list.List([thm_store.get("has_derivative_at"), @topology.thm("LIM_AT"), @vectors.thm("DIST_0")]))
  let t2913 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(D : Real)"))(@tactics.strip_assume_tac))
  let t2910 = @drule.match_mp(@vectors.thm("LINEAR_BOUNDED_POS"))
  let t2912 = @tactics.first_assum(fn(x2911 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2910(x2911))
  })
  let t2906 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Real)"))(@tactics.strip_assume_tac))
  let t2905 = @simp.asm_rewrite_tac(@list.List([]))
  let t2902 = @simp.gen_rewrite_rule(fn(x2901 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2901
  }, @list.List([@topology.thm("OPEN_CONTAINS_CBALL")]))
  let t2898 = @term_syntax.parse_term("(x : Cart[Real, M])")
  let t2904 = @tactics.first_assum(fn(x2903 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2900 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2899 : @kernel.Thm) => @bool.spec(t2898, x2899))(x2900))
    })(t2902(x2903))
  })
  let t2894 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3060 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("LIPSCHITZ_ON_POS")])), t2894), t2904), t2905), t2906), t2912), t2913), t2914), t2915), @tactics.disch_tac), t2916), t2917), t2924), t2925), t2926), t2927), t2928), @list.List([@calc_rat.asm_real_arith_tac, @tactics.strip_tac])), t2937), t2938), t2939), t2946), t2947), t2948), t2949), @tactics.strip_tac), t2950), t2951), t2952), t2953), t2954), @tactics.strip_tac), t2963), t2964), t2971), t2972), t2973), t2974), t2976), t2977), t2979), @tactics.conj_tac), t2982), t2990), t2991), t2992), t2996), t2998), t2999), t3001), t3002), t3003), t3004), @tactics.conj_tac), t3036), t3037), t3038), t3039), t3051), t3053), t3054), t3055), t3056), t3058), t3059)
  thm_store.set("GATEAUX_DERIVATIVE_LIPSCHITZ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M]) -> Cart[Real, N], ∀ x : Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, IN(x, s) && open(s) && (∃ B : Real, ∀ u : Cart[Real, M], ∀ v : Cart[Real, M], IN(u, s) && IN(v, s) → norm(f(u) - f(v)) <= B * norm(u - v)) && linear(f') && (∀ y : Cart[Real, M], op_minus_minus_gt((t : Cart[Real, Unit]) => op_pct(inv(drop(t)), f(x + op_pct(drop(t), y)) - f(x)), f'(y), at(vec(0)))) → has_derivative(f, f', at(x))"), t3060))
}

///|
/// INVERSE_FUNCTION_THEOREM
fn step_158() -> Unit raise {
  let t4841 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4837 = @drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))
  let t4840 = @tactics.disch_then(fn(x4839 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x4838 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(t4837(x4838))
    })(@bool.conjunct1(x4839))
  })
  let t4833 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4832 = @simp.expand_tac("U")
  let t4831 = @tactics.undisch_tac(@term_syntax.parse_term("IN((u1 : (Cart[Real, N]) -> Bool), (U : ((Cart[Real, N]) -> Bool) -> Bool))"))
  let t4830 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])))
  let t4829 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_SUB"), @vectors.thm("VECTOR_NEG_SUB")]))
  let t4828 = @tactics.exists_tac(@term_syntax.parse_term("min((t0 : Real), (t1 : Real)) / real_of_num(2)"))
  let t4827 = @tactics.disch_then(fn(x4826 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x4826))
  })
  let t4825 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t4824 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(@vectors.thm("dist"))]))
  let t4823 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t4822 = @list.List([@calc_rat.asm_real_arith_tac, @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER"), @topology.thm("IN_BALL")]))])
  let t4818 = @term_syntax.parse_term("min((t0 : Real), (t1 : Real)) / real_of_num(2)")
  let t4821 = @tactics.disch_then(fn(x4820 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4819 : @kernel.Thm) => @bool.spec(t4818, x4819))(x4820))
  })
  let t4814 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t4812 = @tactics.conjuncts_then2(x4806 => @tactics.assume_tac(x4806), x4809 => @tactics.mp_tac(x4809))
  let t4813 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t1 : Real)"))(t4812))
  let t4803 = @drule.match_mp(@meson.meson(@list.List([@sets.thm("SUBSET")]), @term_syntax.parse_term("(∃ w : (Cart[Real, _]) -> Bool, open(w) && (∃ t0 : _, (P : (_) -> Bool)(t0) && (∀ t : _, (R : (_, _) -> Bool)(t, t0) → IN((f : (_) -> Cart[Real, _])(t), w))) && SUBSET(w, (u : (Cart[Real, _]) -> Bool))) → (∃ t0 : _, P(t0) && (∀ t : _, R(t, t0) → IN(f(t), u)))")))
  let t4805 = @tactics.disch_then(fn(x4804 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4803(x4804))
  })
  let t4799 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @topology.thm("CENTRE_IN_BALL")]))
  let t4795 = @term_syntax.parse_term("ball(((a : Cart[Real, N]), (dd : Real)))")
  let t4798 = @tactics.remove_then("L8", fn(x4797 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4796 : @kernel.Thm) => @bool.spec(t4795, x4796))(x4797))
  })
  let t4791 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ x : _, ∃ t : _, (P : (_) -> Bool)(t) && (A : (_) -> Bool)(t) && (B : (_) -> Bool)(x) && (R : (_, _) -> Bool)(x, t)) → (∀ t : _, ∀ x : _, P(t) && R(x, t) → (Q : (_, _) -> Bool)(x, t)) → (∃ t : _, ∃ x : _, P(t) && A(t) && B(x) && Q(x, t))")))
  let t4790 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(@vectors.thm("dist"))]))
  let t4789 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM"), @theorems.thm("IMP_IMP")]))
  let t4788 = @simp.asm_simp_tac(@list.List([@topology.thm("IN_BALL"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (t : Real) → abs(t) == t"))]))
  let t4787 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ"), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (n : Real) → (l : Real) / n * ((t : Real) * n) == l * t"))]))
  let t4786 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_NEG")]))
  let t4785 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_NEG"), @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + op_pct((t : Real), -(h : Cart[Real, N])) == a - op_pct(t, h)"))]))
  let t4784 = @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("(b : Cart[Real, N]) - (f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])) == -(f(a) - b)")))
  let t4783 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_CMUL")]))
  let t4782 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) + (b : Cart[Real, N]) == (c : Cart[Real, N])) == (c - a == b)"))]))
  let t4781 = @simp.asm_rewrite_tac(@list.List([]))
  let t4780 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) == a + (x : Cart[Real, N])) == (x == vec(0))")), @vectors.thm("VECTOR_SUB_EQ"), @real.thm("REAL_LT_IMP_NZ")]))
  let t4777 = @drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ t : Real, (P : (Real) -> Bool)(t)) → (∀ t : Real, real_of_num(0) < t → P(t))")))
  let t4779 = @tactics.disch_then(fn(x4778 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4777(x4778))
  })
  let t4773 = @simp.simp_tac(@list.List([]))
  let t4772 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET(INTER((b : (_) -> Bool), {(x : _) | IN(x, (s : (_) -> Bool)) && (f : (_) -> _)(x) == (y : _)}), (c : (_) -> Bool)) == (∀ x : _, IN(x, b) && IN(x, s) && y == f(x) → IN(x, c))"))]))
  let t4768 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])) + op_pct((t : Real), (b : Cart[Real, N]) - f(a))")
  let t4765 = @term_syntax.parse_term("(t : Real)")
  let t4771 = @tactics.disch_then(fn(x4770 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x4767 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x4766 : @kernel.Thm) => @bool.gen(t4765, x4766))(x4767))
    })(((x4769 : @kernel.Thm) => @bool.spec(t4768, x4769))(x4770))
  })
  let t4760 = @tactics.conjuncts_then2(x4754 => @tactics.assume_tac(x4754), x4757 => @tactics.mp_tac(x4757))
  let t4761 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(dd : Real)"))(t4760))
  let t4753 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t4748 = @term_syntax.parse_term("(l : Real) / norm((f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])) - (b : Cart[Real, N]))")
  let t4749 = @list.List([@term_syntax.parse_term("(a : Cart[Real, N])"), t4748])
  let t4752 = @tactics.remove_then("L5", fn(x4751 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4750 : @kernel.Thm) => @bool.specl(t4749, x4750))(x4751))
  })
  let t4736 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4737 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("CBALL_DIFF_SPHERE"))])), t4736)
  let t4735 = @simp.asm_simp_tac(@list.List([@topology.thm("IN_CBALL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4734 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t4733 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(@vectors.thm("dist")), @realarith.thm("REAL_NOT_LT")]))
  let t4732 = @tactics.disch_then(fn(x4729 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_5 = x4729
    let t4731 = @tactics.subst1_tac(@equal.sym(th_5))
    @tactics.then_tac(@tactics.assume_tac(th_5), t4731)
  })
  let t4738 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@topology.thm("FRONTIER_BALL"), @topology.thm("IN_SPHERE"), @topology.thm("IN_BALL")])), t4732), t4733), t4734), t4735), t4737])
  let t4728 = @tactics.match_mp_tac(@theorems.thm("MONO_OR"))
  let t4727 = @simp.gen_rewrite_tac(fn(x4724 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4725 = @equal.rand_conv(x4724)
    fn(x4726 : @kernel.Term) -> @kernel.Thm raise {
      s4725(x4726)
    }
  }, @list.List([@theorems.thm("DISJ_SYM")]))
  let t4723 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @sets.thm("IN_INTER"), @class.thm("DE_MORGAN_THM")]))
  let t4722 = @simp.expand_tac("vv")
  let t4719 = @drule.match_mp(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(@topology.thm("FRONTIER_INTER_SUBSET")))
  let t4721 = @tactics.disch_then(fn(x4720 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4719(x4720))
  })
  let t4715 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t4739 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(INTER((s : (_) -> Bool), IMAGE((f : (_) -> _), (t : (_) -> Bool))) == {}) == (∀ x : _, IN(x, t) → !IN(f(x), s))"))])), t4715), t4721), t4722), t4723), t4727), t4728), @tactics.conj_tac), t4738)
  let t4712 = @meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUBSET")]))
  let t4711 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t4710 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE"))
  let t4709 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @topology.thm("CENTRE_IN_BALL"), @real.thm("REAL_LT_MUL")]))
  let t4707 = @simp.gen_rewrite_rule(fn(x4706 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4706
  }, @list.List([@topology.thm("CLOSURE_NONEMPTY_OPEN_INTER")]))
  let t4713 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4708 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t4707(x4708))
  }), t4709), t4710), t4711), t4712)
  let t4705 = @sets.set_tac(@list.List([]))
  let t4702 = @drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))
  let t4704 = @tactics.disch_then(fn(x4703 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4702(x4703))
  })
  let t4698 = @tactics.disch_then(fn(x4697 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@bool.conjunct1(x4697))
  })
  let t4693 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4692 = @simp.expand_tac("U")
  let t4714 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("IN((u1 : (Cart[Real, N]) -> Bool), (U : ((Cart[Real, N]) -> Bool) -> Bool))")), t4692), t4693), t4698), t4704), t4705), t4713])
  let t4691 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, (t2 : (_) -> Bool)) → IN((f : (_) -> _)(x), (s1 : (_) -> Bool))) && !(INTER(t2, {(x : _) | IN(x, (t1 : (_) -> Bool)) && IN(f(x), (s2 : (_) -> Bool))}) == {}) → !(INTER(INTER(s1, s2), IMAGE(f, INTER(t1, t2))) == {})")))
  let t4740 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("vv"), t4691), @tactics.conj_tac), t4714)
  let t4690 = @simp.simp_tac(@list.List([@convex.thm("CONVEX_BALL"), @convex.thm("CONVEX_INTER")]))
  let t4689 = @tactics.match_mp_tac(@convex.thm("CONVEX_CONNECTED"))
  let t4741 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("vv"), t4689), t4690)
  let t4687 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSURE_BALL")]))
  let t4686 = @sets.set_tac(@list.List([]))
  let t4688 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("SUBSET_CLOSURE")), t4686), t4687])
  let t4685 = @term_syntax.parse_term("closure(ball(((a : Cart[Real, N]), (q : Real))))")
  let t4742 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t4685), @tactics.conj_tac), t4688)
  let t4684 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t4683 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE"))
  let t4682 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@paths.thm("OPEN_COMPONENTS")))
  let t4681 = @tactics.disch_then(fn(x4680 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@bool.conjunct1(x4680))
  })
  let t4676 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4675 = @simp.expand_tac("U")
  let t4674 = @tactics.undisch_tac(@term_syntax.parse_term("IN((u1 : (Cart[Real, N]) -> Bool), (U : ((Cart[Real, N]) -> Bool) -> Bool))"))
  let t4673 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t4743 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("OPEN_INTER")), t4673), t4674), t4675), t4676), t4681), t4682), t4683), t4684), t4742, t4741, t4740, t4739])
  let t4672 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4671 = @simp.asm_simp_tac(@list.List([@topology.thm("OPEN_BALL"), @topology.thm("OPEN_INTER"), @topology.thm("BOUNDED_BALL"), @topology.thm("BOUNDED_INTER")]))
  let t4670 = @tactics.remove_then("L3", @tactics.match_mp_tac)
  let t4669 = @simp.expand_tac("vv")
  let t4668 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t4666 = @term_syntax.parse_term("IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), INTER(ball(((a : Cart[Real, N]), (q : Real))), (u1 : (Cart[Real, N]) -> Bool)))")
  let t4667 = @tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t4666)
  let t4662 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (t : Real) → abs(t) == t"))]))
  let t4663 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")])), t4662)
  let t4661 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_RMUL_EQ"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t4659 = @meson.asm_meson_tac(@list.List([]))
  let t4660 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@vectors.thm("NORM_SUB")])), t4659), @tactics.all_tac])
  let t4658 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) <= (e : Real) && (x : Real) * n < real_of_num(1) * n → x * n < e")))
  let t4657 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL")]))
  let t4656 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(b : Cart[Real, N]) - (a : Cart[Real, N]) - op_pct((t : Real), b - a) == op_pct(real_of_num(1) - t, b - a)"))]))
  let t4664 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((b : Cart[Real, N]), (a : Cart[Real, N]) + (x : Cart[Real, N]))) == norm(b - a - x)"))])), t4656), t4657), t4658), @tactics.conj_tac), t4660), t4661), @calc_rat.asm_real_arith_tac), t4663])
  let t4655 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t4654 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MIN"), @real.thm("REAL_LT_01"), @real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_DIV"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t4653 = @tactics.exists_tac(@term_syntax.parse_term("min(real_of_num(1), (dd : Real) * (q : Real) / norm((b : Cart[Real, N]) - (f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]))))"))
  let t4652 = @simp.rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((a : Cart[Real, N]), a + (x : Cart[Real, N]))) == norm(x)"))]))
  let t4651 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER"), @topology.thm("IN_BALL")]))
  let t4665 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("vv"), t4651), t4652), t4653), t4654), t4655), @tactics.strip_tac), @tactics.conj_tac), t4664), @tactics.all_tac])
  let t4649 = @simp.simp_tac(@list.List([@topology.thm("OPEN_BALL"), @topology.thm("OPEN_INTER")]))
  let t4650 = @list.List([@tactics.then_tac(@simp.expand_tac("vv"), t4649), @tactics.disch_tac])
  let t4648 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t4647 = @tactics.exists_tac(@term_syntax.parse_term("(vv : (Cart[Real, N]) -> Bool)"))
  let t4646 = @simp.abbrev_tac(@term_syntax.parse_term("(vv : (Cart[Real, N]) -> Bool) == INTER(ball(((b : Cart[Real, N]), (e : Real))), ball(((f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])), (dd : Real) * (q : Real))))"))
  let t4645 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Real)"))
  let t4643 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_INTER"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t4642 = @tactics.match_mp_tac(@topology.thm("SUBSET_CBALL"))
  let t4641 = @simp.asm_rewrite_tac(@list.List([]))
  let t4639 = @term_syntax.parse_term("cball(((a : Cart[Real, N]), (rr : Real)))")
  let t4640 = @tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t4639)
  let t4638 = @simp.asm_rewrite_tac(@list.List([@topology.thm("BALL_SUBSET_CBALL")]))
  let t4637 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((b : (_) -> Bool), (c : (_) -> Bool)) && SUBSET((b' : (_) -> Bool), (c' : (_) -> Bool)) && SUBSET(c', (s : (_) -> Bool)) && SUBSET(c, (v : (_) -> Bool)) → (SUBSET(INTER(b, b'), v) && SUBSET(INTER(b, b'), s)) && SUBSET(INTER(c, c'), s)")))
  let t4636 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF"), @topology.thm("BALL_MIN_INTER"), @topology.thm("CBALL_MIN_INTER"), @real.thm("REAL_LT_MIN"), @real.thm("REAL_MIN_LT"), @calc_rat.real_arith(@term_syntax.parse_term("((r : Real) / real_of_num(2) < r) == (real_of_num(0) < r)"))]))
  let t4635 = @tactics.exists_tac(@term_syntax.parse_term("min((q : Real), (rr : Real) / real_of_num(2))"))
  let t4634 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Real)"))
  let t4633 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_INTER"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t4629 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t4632 = @tactics.disch_then(fn(x4631 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4630 : @kernel.Thm) => @bool.spec(t4629, x4630))(x4631))
  })
  let t4625 = @simp.asm_rewrite_tac(@list.List([]))
  let t4644 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(v : (Cart[Real, N]) -> Bool)"), @topology.thm("OPEN_CONTAINS_CBALL"))), t4625), t4632), t4633), t4634), @tactics.strip_tac), t4635), t4636), t4637), t4638), t4640), t4641), t4642), @calc_rat.asm_real_arith_tac), t4643])
  let t4624 = @tactics.subgoal_then(@term_syntax.parse_term("∃ q : Real, real_of_num(0) < q && q < (rr : Real) && SUBSET(ball(((a : Cart[Real, N]), q)), INTER((v : (Cart[Real, N]) -> Bool), (s : (Cart[Real, N]) -> Bool))) && SUBSET(cball((a, q)), s)"), x4621 => @tactics.mp_tac(x4621))
  let t4619 = @term_syntax.parse_term("(dd : Real)")
  let t4620 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(rr : Real)"), t4619]))
  let t4617 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t4618 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t4617])
  let t4613 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t4616 = @tactics.remove_then("L2", fn(x4615 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4614 : @kernel.Thm) => @bool.spec(t4613, x4614))(x4615))
  })
  let t4744 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : (Cart[Real, N]) -> Bool)")), @tactics.strip_tac), t4616), @tactics.ants_tac), t4618), t4620), @tactics.strip_tac), t4624), t4644), t4645), @tactics.strip_tac), t4646), t4647), t4648), @tactics.conj_tac), t4650), @tactics.conj_tac), t4665), t4667), @tactics.conj_tac), t4668), t4669), t4670), t4671), t4672), t4743), @tactics.all_tac])
  let t4609 = @tactics.subgoal_then(@term_syntax.parse_term("∀ w : (Cart[Real, N]) -> Bool, open(w) && IN((a : Cart[Real, N]), w) → (∃ w' : (Cart[Real, N]) -> Bool, open(w') && (∃ t1 : Real, real_of_num(0) < t1 && (∀ t : Real, real_of_num(0) < t && t < t1 → IN((f : (Cart[Real, N]) -> Cart[Real, N])(a) + op_pct(t, (b : Cart[Real, N]) - f(a)), w'))) && SUBSET(w', IMAGE(f, INTER((u1 : (Cart[Real, N]) -> Bool), w))))"), x4606 => @tactics.label_tac("L8", x4606))
  let t4603 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4602 = @simp.asm_simp_tac(@list.List([@topology.thm("CONNECTED_INSERT")]))
  let t4601 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x4597 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x4597
    let t4600 = @tactics.assume_tac(@drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))(th_4))
    let t4599 = @tactics.assume_tac(@drule.match_mp(@topology.thm("IN_COMPONENTS_NONEMPTY"))(th_4))
    @tactics.then_tac(@tactics.then_tac(@tactics.assume_tac(@drule.match_mp(@topology.thm("IN_COMPONENTS_CONNECTED"))(th_4)), t4599), t4600)
  }))
  let t4594 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("COMPONENTS_MAXIMAL")))
  let t4596 = @tactics.first_assum(fn(x4595 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t4594(x4595))
  })
  let t4593 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((z : _), (u : (_) -> Bool)) == SUBSET(INSERT(z, u), u)"))]))
  let t4592 = @tactics.exists_tac(@term_syntax.parse_term("(a : Cart[Real, N])"))
  let t4591 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY")), @sets.thm("IN_INTER")]))
  let t4590 = @simp.asm_rewrite_tac(@list.List([]))
  let t4587 = @term_syntax.parse_term("(u1 : (Cart[Real, N]) -> Bool)")
  let t4588 = @term_syntax.parse_term("(u0 : (Cart[Real, N]) -> Bool)")
  let t4589 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(x : Cart[Real, N]) | IN(x, (s : (Cart[Real, N]) -> Bool)) && IN((f : (Cart[Real, N]) -> Cart[Real, N])(x), ball(((b : Cart[Real, N]), (e : Real))))}"), t4588, t4587]), @topology.thm("COMPONENTS_NONOVERLAP")))
  let t4586 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4585 = @simp.expand_tac("U")
  let t4604 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.undisch_tac(@term_syntax.parse_term("IN((u1 : (Cart[Real, N]) -> Bool), (U : ((Cart[Real, N]) -> Bool) -> Bool))"))), t4585), t4586), @tactics.strip_tac), t4589), t4590), t4591), t4592), @tactics.conj_tac), t4593), t4596), t4601), t4602), t4603), @tactics.all_tac])
  let t4584 = @tactics.subgoal_then(@term_syntax.parse_term("!((f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])) == (b : Cart[Real, N]))"), x4581 => @tactics.assume_tac(x4581))
  let t4580 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t4579 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"), x4576 => @tactics.assume_tac(x4576))
  let t4572 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4571 = @tactics.exists_tac(@term_syntax.parse_term("{(x : Cart[Real, N]) | IN(x, (s : (Cart[Real, N]) -> Bool)) && IN((f : (Cart[Real, N]) -> Cart[Real, N])(x), ball(((b : Cart[Real, N]), (e : Real))))}"))
  let t4570 = @tactics.match_mp_tac(@topology.thm("COMPONENTS_NONOVERLAP"))
  let t4569 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t4567 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("IN((z : _), (u1 : (_) -> Bool)) → !(u1 == (u0 : (_) -> Bool)) && (INTER(u0, u1) == {}) == !(u0 == u1) → !IN(z, u0)")))
  let t4573 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x4568 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t4567(x4568))
  }), @tactics.conj_tac), t4569), t4570), t4571), t4572)
  let t4566 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t4565 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t4564 = @simp.rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("norm((a : Cart[Real, N]) - (z : Cart[Real, N]) - (h : Cart[Real, N])) == norm(z - (a - h))"))]))
  let t4563 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x")), @vectors.thm("VECTOR_MUL_LID")]))
  let t4562 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @real.thm("REAL_MUL_RINV"), @real.thm("REAL_LT_IMP_NZ")]))
  let t4561 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_MUL")), @vectors.thm("VECTOR_SUB_LDISTRIB")]))
  let t4560 = @tactics.exists_tac(@term_syntax.parse_term("abs((t : Real))"))
  let t4574 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LCANCEL_IMP")), t4560), t4561), t4562), t4563), t4564), t4565), t4566), t4573])
  let t4559 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) - op_pct(real_of_num(1), a - (z : Cart[Real, N])) == z")), @class.thm("NOT_IMP")]))
  let t4558 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @real.thm("REAL_MUL_RINV"), @real.thm("REAL_LT_IMP_NZ")]))
  let t4554 = @term_syntax.parse_term("(t : Real)")
  let t4555 = @list.List([@term_syntax.parse_term("op_pct(inv((t : Real)), (a : Cart[Real, N]) - (z : Cart[Real, N]))"), t4554])
  let t4575 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4557 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4556 : @kernel.Thm) => @bool.specl(t4555, x4556))(x4557))
  }), t4558), t4559), @tactics.conj_tac), t4574)])
  let t4550 = @tactics.subgoal_then(@term_syntax.parse_term("∃ t : Real, ∃ z : Cart[Real, N], real_of_num(0) < t && t < (t0 : Real) && IN(z, (u1 : (Cart[Real, N]) -> Bool)) && norm(z - ((a : Cart[Real, N]) - op_pct(t, (h : Cart[Real, N])))) < (l : Real) * t"), @tactics.strip_assume_tac)
  let t4548 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4546 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("(∀ v : _, !SUBSET((s : (_) -> Bool), {v})) → (∀ u : _, IN(u, s) → (∃ v : _, IN(v, s) && !(v == u)))")))
  let t4543 = @term_syntax.parse_term("(u0 : (Cart[Real, N]) -> Bool)")
  let t4549 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x4547 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x4545 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x4544 : @kernel.Thm) => @bool.spec(t4543, x4544))(x4545))
    })(t4546(x4547))
  }), t4548), @tactics.all_tac])
  let t4539 = @tactics.subgoal_then(@term_syntax.parse_term("∃ u1 : (Cart[Real, N]) -> Bool, IN(u1, (U : ((Cart[Real, N]) -> Bool) -> Bool)) && !(u1 == (u0 : (Cart[Real, N]) -> Bool)) && IN((a : Cart[Real, N]), closure(u1))"), @tactics.strip_assume_tac)
  let t4537 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4536 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t4534 = @term_syntax.parse_term("(u0 : (Cart[Real, N]) -> Bool)")
  let t4535 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ball(((x : Cart[Real, N]), (r : Real)))"), t4534]), @topology.thm("OPEN_INTER_CLOSURE_EQ_EMPTY")))
  let t4533 = @simp.once_rewrite_tac(@list.List([@sets.thm("INTER_COMM")]))
  let t4532 = @simp.asm_rewrite_tac(@list.List([]))
  let t4531 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4538 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("U"), t4531), t4532), t4533), t4535), t4536), t4537), @tactics.all_tac])
  let t4530 = @tactics.subgoal_then(@term_syntax.parse_term("IN((u0 : (Cart[Real, N]) -> Bool), (U : ((Cart[Real, N]) -> Bool) -> Bool))"), x4527 => @tactics.assume_tac(x4527))
  let t4523 = @term_syntax.parse_term("(u0 : (Cart[Real, N]) -> Bool)")
  let t4524 = @term_syntax.parse_term("(t0 : Real)")
  let t4525 = @term_syntax.parse_term("(l : Real)")
  let t4526 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(h : Cart[Real, N])"), t4525, t4524, t4523]))
  let t4522 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t4520 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4521 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4520), @tactics.all_tac])
  let t4514 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t4515 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t4516 = @list.List([@term_syntax.parse_term("(e : Real)"), t4515, t4514])
  let t4519 = @tactics.remove_then("L7", fn(x4518 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4517 : @kernel.Thm) => @bool.specl(t4516, x4517))(x4518))
  })
  let t4506 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_DELETE"), @sets.thm("INTER_COMM")]))
  let t4505 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_UNIONS"), @sets.thm("EMPTY_UNIONS"), @sets.thm("FORALL_IN_GSPEC")]))
  let t4504 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("INTER((k : (_) -> Bool), UNIONS({(f : (_, _) -> Bool)((x : _)) | IN(x, DELETE((s : (_) -> Bool), (a : _)))})) == {} → INTER(k, DIFF(UNIONS({f((x : _)) | IN(x, s)}), f(a))) == {}")))
  let t4503 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("INTER((k : (_) -> Bool), DIFF((t : (_) -> Bool), (s : (_) -> Bool))) == {} → !SUBSET(k, s) → SUBSET(k, t) → false")))
  let t4502 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t4501 = @tactics.subgoal_then(@term_syntax.parse_term("!SUBSET((k : (Cart[Real, N]) -> Bool), closure((u : (Cart[Real, N]) -> Bool)))"), x4498 => @tactics.mp_tac(x4498))
  let t4507 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("SUBSET((k : (Cart[Real, N]) -> Bool), UNIONS({closure((u : (Cart[Real, N]) -> Bool)) | IN(u, (U : ((Cart[Real, N]) -> Bool) -> Bool))}))")), t4501), t4502), t4503), t4504), t4505), t4506)
  let t4508 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4497 = @simp.asm_rewrite_tac(@list.List([]))
  let t4496 = @tactics.disch_then(@tactics.match_mp_tac)
  let t4495 = @simp.rewrite_tac(@list.List([@sets.thm("DISJOINT")]))
  let t4492 = @simp.gen_rewrite_rule(fn(x4491 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4491
  }, @list.List([@sets.thm("pairwise")]))
  let t4494 = @tactics.first_x_assum(fn(x4493 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4492(x4493))
  })
  let t4487 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(INTER((s : (_) -> Bool), INTER((t : (_) -> Bool), (k : (_) -> Bool))) == {}) == (INTER(INTER(k, s), INTER(k, t)) == {})"))]))
  let t4509 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4487), t4494), t4495), t4496), t4497), t4508, t4507])
  let t4486 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4485 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY_UNIONS"), @sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_DELETE")]))
  let t4484 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSURE_UNIONS"), @sets.thm("FINITE_DELETE"), @sets.thm("INTER_UNIONS")]))
  let t4483 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((x : _), (s : (_) -> Bool)) → INSERT(x, DELETE(s, x)) == s"))]))
  let t4481 = @equal.gsym(@sets.thm("UNIONS_INSERT"))
  let t4482 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSED_CLOSURE"), @equal.gsym(@topology.thm("CLOSURE_UNION")), t4481]))
  let t4480 = @tactics.exists_tac(@term_syntax.parse_term("closure(UNIONS(DELETE((U : ((Cart[Real, N]) -> Bool) -> Bool), (u : (Cart[Real, N]) -> Bool))))"))
  let t4479 = @tactics.exists_tac(@term_syntax.parse_term("closure((u : (Cart[Real, N]) -> Bool))"))
  let t4478 = @simp.asm_rewrite_tac(@list.List([]))
  let t4477 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(k : (Cart[Real, N]) -> Bool)"), @topology.thm("CONNECTED_CLOSED")))
  let t4476 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)"))(@tactics.strip_assume_tac))
  let t4475 = @simp.asm_rewrite_tac(@list.List([]))
  let t4472 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((k : (_) -> Bool), UNIONS({(f : (_, _) -> Bool)((u : _)) | IN(u, (U : (_) -> Bool))})) → !(k == {}) → (∃ u : _, IN(u, U) && !(INTER(k, f(u)) == {}))")))
  let t4474 = @tactics.first_assum(fn(x4473 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4472(x4473))
  })
  let t4467 = @sets.set_tac(@list.List([]))
  let t4468 = @list.List([@tactics.disch_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("pairwise")])), t4467)])
  let t4510 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!pairwise((u : (Cart[Real, N]) -> Bool) => (v : (Cart[Real, N]) -> Bool) => DISJOINT(INTER((k : (Cart[Real, N]) -> Bool), closure(u)), INTER(k, closure(v))), (U : ((Cart[Real, N]) -> Bool) -> Bool))"), x4464 => @tactics.mp_tac(x4464)), t4468), t4474), t4475), t4476), t4477), t4478), t4479), t4480), t4482), t4483), t4484), t4485), t4486), t4509), @tactics.all_tac])
  let t4463 = @tactics.subgoal_then(@term_syntax.parse_term("∃ a : Cart[Real, N], IN(a, (k : (Cart[Real, N]) -> Bool)) && (∀ v : (Cart[Real, N]) -> Bool, !SUBSET({(u : (Cart[Real, N]) -> Bool) | IN(u, (U : ((Cart[Real, N]) -> Bool) -> Bool)) && IN(a, closure(u))}, {v}))"), @tactics.strip_assume_tac)
  let t4457 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4456 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL"), @simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(@vectors.thm("dist"))]))
  let t4454 = @drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))
  let t4458 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4455 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4454(x4455))
  }), t4456), t4457)
  let t4450 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t4449 = @simp.asm_simp_tac(@list.List([@paths.thm("PATH_IMAGE_NONEMPTY"), @sets.thm("SIMPLE_IMAGE"), @sets.thm("IMAGE_EQ_EMPTY")]))
  let t4459 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("REAL_SUP_LE")), t4449), t4450), t4458])
  let t4447 = @term_syntax.parse_term("norm((f : (Cart[Real, N]) -> Cart[Real, N])((q : Cart[Real, N])) - (b : Cart[Real, N]))")
  let t4448 = @tactics.trans_tac(@realarith.thm("REAL_LET_TRANS"))(t4447)
  let t4444 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t4443 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(@vectors.thm("dist"))]))
  let t4445 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_IMAGE"), @sets.thm("FORALL_IN_IMAGE")])), t4443), t4444)
  let t4442 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4439 = @drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))
  let t4441 = @tactics.first_assum(fn(x4440 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4439(x4440))
  })
  let t4433 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t4435 = @tactics.first_x_assum(fn(x4434 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t4433(x4434))
  })
  let t4432 = @simp.asm_simp_tac(@list.List([@paths.thm("COMPACT_PATH_IMAGE")]))
  let t4446 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("COMPACT_CONTINUOUS_IMAGE")), t4432), t4435), t4441), t4442), t4445])
  let t4431 = @simp.asm_simp_tac(@list.List([@sets.thm("IMAGE_EQ_EMPTY"), @paths.thm("PATH_IMAGE_NONEMPTY")]))
  let t4429 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t4430 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), path_image((g : (Cart[Real, Unit]) -> Cart[Real, N])))"), t4429]), @topology.thm("DISTANCE_ATTAINS_SUP")))
  let t4427 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t4426 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4425 = @simp.rewrite_tac(@list.List([@topology.thm("BALL_SUBSET_CBALL")]))
  let t4424 = @term_syntax.parse_term("ball(((x : Cart[Real, N]), (r : Real)))")
  let t4428 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t4424), t4425), t4426), t4427])
  let t4423 = @list.List([@meson.asm_meson_tac(@list.List([@paths.thm("PATHFINISH_IN_PATH_IMAGE")])), @tactics.all_tac])
  let t4422 = @list.List([@meson.asm_meson_tac(@list.List([@paths.thm("PATHSTART_IN_PATH_IMAGE")])), @tactics.all_tac])
  let t4421 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @class.thm("NOT_IMP")]))
  let t4420 = @simp.asm_simp_tac(@list.List([@paths.thm("COMPACT_PATH_IMAGE"), @paths.thm("CONNECTED_PATH_IMAGE")]))
  let t4416 = @term_syntax.parse_term("path_image((g : (Cart[Real, Unit]) -> Cart[Real, N]))")
  let t4419 = @tactics.remove_then("I1", fn(x4418 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4417 : @kernel.Thm) => @bool.spec(t4416, x4417))(x4418))
  })
  let t4460 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, N])"))(@tactics.strip_assume_tac)), t4419), t4420), t4421), @tactics.conj_tac), t4422), @tactics.conj_tac), t4423), @tactics.conj_tac), t4428), t4430), t4431), @tactics.ants_tac), t4446), t4448), @tactics.conj_tac), t4459)
  let t4412 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4411 = @simp.asm_simp_tac(@list.List([@topology.thm("CONNECTED_INSERT")]))
  let t4408 = @drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))
  let t4410 = @tactics.first_assum(fn(x4409 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t4408(x4409))
  })
  let t4402 = @drule.match_mp(@topology.thm("IN_COMPONENTS_NONEMPTY"))
  let t4404 = @tactics.first_assum(fn(x4403 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t4402(x4403))
  })
  let t4396 = @drule.match_mp(@topology.thm("IN_COMPONENTS_CONNECTED"))
  let t4398 = @tactics.first_assum(fn(x4397 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t4396(x4397))
  })
  let t4390 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("COMPONENTS_MAXIMAL")))
  let t4392 = @tactics.first_assum(fn(x4391 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t4390(x4391))
  })
  let t4461 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((z : _), (u : (_) -> Bool)) == SUBSET(INSERT(z, u), u)"))]))), t4392), t4398), t4404), t4410), t4411), t4412), t4460])
  let t4389 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t4384 = @term_syntax.parse_term("(z2 : Cart[Real, N])")
  let t4385 = @list.List([@term_syntax.parse_term("(z1 : Cart[Real, N])"), t4384])
  let t4388 = @tactics.disch_then(fn(x4387 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4386 : @kernel.Thm) => @bool.specl(t4385, x4386))(x4387))
  })
  let t4379 = @simp.rewrite_tac(@list.List([@paths.thm("path_connected")]))
  let t4380 = @list.List([@simp.asm_simp_tac(@list.List([@paths.thm("CONNECTED_OPEN_PATH_CONNECTED")])), t4379])
  let t4378 = @tactics.subgoal_then(@term_syntax.parse_term("path_connected((u : (Cart[Real, N]) -> Bool))"), x4375 => @tactics.mp_tac(x4375))
  let t4373 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t4374 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE")), t4373), @tactics.disch_tac])
  let t4372 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t4369 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@paths.thm("OPEN_COMPONENTS")))
  let t4371 = @tactics.first_assum(fn(x4370 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4369(x4370))
  })
  let t4363 = @drule.match_mp(@topology.thm("IN_COMPONENTS_CONNECTED"))
  let t4365 = @tactics.first_assum(fn(x4364 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t4363(x4364))
  })
  let t4359 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4358 = @simp.expand_tac("U")
  let t4357 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("IN((u : (Cart[Real, N]) -> Bool), (U : ((Cart[Real, N]) -> Bool) -> Bool))")))
  let t4356 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4462 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)")), t4356), t4357), t4358), t4359), @tactics.strip_tac), t4365), t4371), t4372), @tactics.conj_tac), t4374), t4378), t4380), t4388), t4389), @tactics.conj_tac), t4461), @tactics.all_tac])
  let t4355 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : (Cart[Real, N]) -> Bool, IN(u, (U : ((Cart[Real, N]) -> Bool) -> Bool)) → !SUBSET((k : (Cart[Real, N]) -> Bool), closure(u))"), x4352 => @tactics.assume_tac(x4352))
  let t4350 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4349 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS_0")]))
  let t4351 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(f : (_) -> _)((x : _)) | IN(x, {})} == {}"))])), t4349), t4350), @tactics.disch_tac])
  let t4348 = @class.asm_cases_tac(@term_syntax.parse_term("(U : ((Cart[Real, N]) -> Bool) -> Bool) == {}"))
  let t4346 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4345 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t4343 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)")
  let t4344 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ball(((x : Cart[Real, N]), (r : Real)))"), t4343]), @topology.thm("OPEN_INTER_CLOSURE_EQ_EMPTY")))
  let t4342 = @simp.once_rewrite_tac(@list.List([@sets.thm("INTER_COMM")]))
  let t4341 = @simp.asm_rewrite_tac(@list.List([]))
  let t4340 = @tactics.exists_tac(@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"))
  let t4339 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_GSPEC")]))
  let t4338 = @simp.expand_tac("U")
  let t4334 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)")
  let t4335 = @term_syntax.parse_term("(t0 : Real)")
  let t4336 = @term_syntax.parse_term("(l : Real)")
  let t4337 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(h : Cart[Real, N])"), t4336, t4335, t4334]))
  let t4333 = @simp.asm_simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t4327 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t4328 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t4329 = @list.List([@term_syntax.parse_term("(e : Real)"), t4328, t4327])
  let t4332 = @tactics.remove_then("L7", fn(x4331 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4330 : @kernel.Thm) => @bool.specl(t4329, x4330))(x4331))
  })
  let t4323 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t4322 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"), x4319 => @tactics.assume_tac(x4319))
  let t4318 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, N])"))
  let t4347 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIONS_GSPEC"), @sets.thm("IN_ELIM_THM")])), t4318), @tactics.disch_tac), t4322), t4323), t4332), t4333), t4337), @tactics.strip_tac), t4338), t4339), t4340), t4341), t4342), t4344), t4345), t4346), @tactics.all_tac])
  let t4317 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((k : (Cart[Real, N]) -> Bool), UNIONS({closure((u : (Cart[Real, N]) -> Bool)) | IN(u, (U : ((Cart[Real, N]) -> Bool) -> Bool))}))"), x4314 => @tactics.mp_tac(x4314))
  let t4310 = @sets.set_tac(@list.List([]))
  let t4304 = @drule.match_mp(@topology.thm("COMPONENTS_NONOVERLAP"))
  let t4309 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x4305 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4304(x4305))
  }, x4306 => @tactics.mp_tac(x4306)))
  let t4298 = @drule.match_mp(@class.taut(@term_syntax.parse_term("((p : Bool) && (x : Bool)) && ((q : Bool) && (y : Bool)) && (r : Bool) → (p && q) && r")))
  let t4300 = @tactics.disch_then(fn(x4299 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4298(x4299))
  })
  let t4294 = @tactics.disch_then(@tactics.conjuncts_then2(x4288 => @tactics.assume_tac(x4288), x4291 => @tactics.mp_tac(x4291)))
  let t4287 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4286 = @simp.expand_tac("U")
  let t4311 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4286), t4287), t4294), t4300), t4309), t4310)
  let t4285 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4284 = @term_syntax.parse_term("(r : Real)")
  let t4312 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t4284]), @topology.thm("BALL_SUBSET_CBALL"))), t4285), t4311])
  let t4283 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4282 = @tactics.exists_tac(@term_syntax.parse_term("(IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)"))
  let t4281 = @tactics.match_mp_tac(@card.thm("CARD_LE_RELATIONAL_FULL"))
  let t4279 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@card.thm("CARD_LE_FINITE")))
  let t4278 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4277 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_AT_WITHIN"))
  let t4275 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4276 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t4275])
  let t4274 = @simp.rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL")]))
  let t4273 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t4280 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_FINITE_PREIMAGES")), t4273), t4274), @tactics.conj_tac), t4276), t4277), t4278), t4279])
  let t4313 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("FINITE({(z : Cart[Real, N]) | IN(z, cball(((x : Cart[Real, N]), (r : Real)))) && (f : (Cart[Real, N]) -> Cart[Real, N])(z) == (b : Cart[Real, N])})"), x4270 => @tactics.mp_tac(x4270)), t4280), t4281), t4282), t4283), @tactics.conj_tac), t4312), @tactics.all_tac])
  let t4269 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE((U : ((Cart[Real, N]) -> Bool) -> Bool))"), x4266 => @tactics.assume_tac(x4266))
  let t4259 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4258 = @simp.asm_rewrite_tac(@list.List([@topology.thm("CENTRE_IN_BALL")]))
  let t4254 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t4257 = @tactics.disch_then(fn(x4256 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4255 : @kernel.Thm) => @bool.spec(t4254, x4255))(x4256))
  })
  let t4260 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET")])), t4257), t4258), t4259)
  let t4250 = @simp.asm_rewrite_tac(@list.List([]))
  let t4249 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4248 = @simp.expand_tac("U")
  let t4247 = @tactics.exists_tac(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)"))
  let t4246 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t4245 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4244 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) → IN((f : (_) -> _)(x), (t : (_) -> Bool))) → INTER(DIFF((u : (_) -> Bool), t), IMAGE(f, s)) == {}")))
  let t4261 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("CBALL_DIFF_SPHERE"))])), t4244), t4245), t4246), t4247), t4248), t4249), t4250)
  let t4262 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4243 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t4242 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE"))
  let t4240 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@paths.thm("OPEN_COMPONENTS")))
  let t4263 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4241 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t4240(x4241))
  }), t4242), t4243)
  let t4264 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("BOUNDED_SUBSET"), @topology.thm("BOUNDED_BALL")])), t4263, t4262, t4261, t4260])
  let t4239 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4238 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @convex.thm("CONNECTED_BALL"), @class.thm("NOT_IMP")]))
  let t4233 = @term_syntax.parse_term("ball(((b : Cart[Real, N]), (e : Real)))")
  let t4234 = @list.List([@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)"), t4233])
  let t4237 = @tactics.remove_then("L3", fn(x4236 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4235 : @kernel.Thm) => @bool.specl(t4234, x4235))(x4236))
  })
  let t4228 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSURE_BALL")]))
  let t4227 = @simp.asm_simp_tac(@list.List([@topology.thm("SUBSET_CLOSURE")]))
  let t4226 = @term_syntax.parse_term("closure(ball(((x : Cart[Real, N]), (r : Real))))")
  let t4229 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t4226), t4227), t4228), @tactics.all_tac])
  let t4225 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(closure((u : (Cart[Real, N]) -> Bool)), (s : (Cart[Real, N]) -> Bool))"), x4222 => @tactics.assume_tac(x4222))
  let t4220 = @simp.asm_rewrite_tac(@list.List([]))
  let t4219 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4218 = @simp.expand_tac("U")
  let t4221 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t4218), t4219), t4220), @tactics.all_tac])
  let t4217 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((u : (Cart[Real, N]) -> Bool), ball(((x : Cart[Real, N]), (r : Real))))"), x4214 => @tactics.assume_tac(x4214))
  let t4211 = @drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))
  let t4213 = @tactics.first_assum(fn(x4212 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t4211(x4212))
  })
  let t4205 = @drule.match_mp(@topology.thm("IN_COMPONENTS_CONNECTED"))
  let t4207 = @tactics.first_assum(fn(x4206 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t4205(x4206))
  })
  let t4199 = @drule.match_mp(@topology.thm("IN_COMPONENTS_NONEMPTY"))
  let t4201 = @tactics.first_assum(fn(x4200 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t4199(x4200))
  })
  let t4195 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4194 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4265 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("U"), t4194), t4195), t4201), t4207), t4213), t4217), t4221), t4225), t4229), t4237), t4238), t4239), t4264), @tactics.all_tac])
  let t4193 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : (Cart[Real, N]) -> Bool, IN(u, (U : ((Cart[Real, N]) -> Bool) -> Bool)) → !(INTER(u, {(x : Cart[Real, N]) | IN(x, (s : (Cart[Real, N]) -> Bool)) && (f : (Cart[Real, N]) -> Cart[Real, N])(x) == (b : Cart[Real, N])}) == {})"), x4190 => @tactics.assume_tac(x4190))
  let t4186 = @meson.asm_meson_tac(@list.List([@topology.thm("COMPONENTS_NONOVERLAP")]))
  let t4185 = @simp.rewrite_tac(@list.List([@sets.thm("DISJOINT")]))
  let t4184 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t4183 = @tactics.disch_then(fn(x4182 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x4181 : (@kernel.Thm, @kernel.Thm)) -> @tactics.Tactic {
      @tactics.mp_tac((fn(x4180 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
        x4180.1
      })(x4181))
    })(@bool.eq_imp_rule(x4182))
  })
  let t4176 = @simp.asm_simp_tac(@list.List([@topology.thm("OPEN_IN_OPEN_EQ"), @topology.thm("OPEN_UNION"), @sets.thm("SUBSET_UNION")]))
  let t4174 = @term_syntax.parse_term("(u' : (Cart[Real, N]) -> Bool)")
  let t4175 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)"), t4174]), @topology.thm("SEPARATION_OPEN_IN_UNION")))
  let t4173 = @simp.asm_simp_tac(@list.List([@topology.thm("INTERIOR_OPEN"), @sets.thm("IN_DIFF")]))
  let t4172 = @class.asm_cases_tac(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool) == (u' : (Cart[Real, N]) -> Bool)"))
  let t4170 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t4169 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE"))
  let t4167 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@paths.thm("OPEN_COMPONENTS")))
  let t4171 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.first_x_assum(fn(x4168 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t4167(x4168))
  })), t4169), t4170), @tactics.all_tac])
  let t4166 = @tactics.subgoal_then(@term_syntax.parse_term("open((u : (Cart[Real, N]) -> Bool)) && open((u' : (Cart[Real, N]) -> Bool))"), @tactics.strip_assume_tac)
  let t4165 = @tactics.x_gen_tac(@term_syntax.parse_term("(u' : (Cart[Real, N]) -> Bool)"))
  let t4163 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t4162 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4164 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("UNIONS_COMPONENTS"))])), t4162), t4163])
  let t4161 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : Cart[Real, N]), UNIONS(components({(x : Cart[Real, N]) | IN(x, (s : (Cart[Real, N]) -> Bool)) && IN((f : (Cart[Real, N]) -> Cart[Real, N])(x), ball(((b : Cart[Real, N]), (e : Real))))})))"), x4158 => @tactics.mp_tac(x4158))
  let t4157 = @simp.rewrite_tac(@list.List([@topology.thm("frontier")]))
  let t4156 = @tactics.undisch_tac(@term_syntax.parse_term("IN((z : Cart[Real, N]), frontier((u : (Cart[Real, N]) -> Bool)))"))
  let t4155 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4152 = @simp.rewrite_tac(@list.List([]))
  let t4153 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))])), t4152)
  let t4151 = @simp.asm_rewrite_tac(@list.List([]))
  let t4154 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("frontier"), @sets.thm("IN_DIFF")]))), t4151), t4153])
  let t4150 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : Cart[Real, N]), closure((u : (Cart[Real, N]) -> Bool)))"), x4147 => @tactics.mp_tac(x4147))
  let t4145 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4146 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("frontier")]))), t4145), @tactics.all_tac])
  let t4187 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN((z : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"), x4142 => @tactics.assume_tac(x4142)), t4146), t4150), t4154), t4155), t4156), t4157), t4161), t4164), t4165), @tactics.strip_tac), t4166), t4171), t4172), t4173), t4175), t4176), t4183), @tactics.ants_tac), t4184), t4185), t4186)
  let t4139 = @sets.set_tac(@list.List([]))
  let t4137 = @term_syntax.parse_term("(e : Real)")
  let t4138 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(b : Cart[Real, N])"), t4137]), @topology.thm("BALL_SUBSET_CBALL")))
  let t4135 = @drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))
  let t4140 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4136 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4135(x4136))
  }), t4138), t4139)
  let t4141 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUBSET")])), t4140])
  let t4131 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSED_CBALL")]))
  let t4130 = @tactics.match_mp_tac(@topology.thm("IMAGE_CLOSURE_SUBSET"))
  let t4129 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET(IMAGE((f : (_) -> _), (s : (_) -> Bool)), (t : (_) -> Bool)) → IN((z : _), s) → IN(f(z), t)")))
  let t4127 = @simp.asm_rewrite_tac(@list.List([]))
  let t4128 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("frontier"), @sets.thm("IN_DIFF")]))), t4127), @tactics.all_tac])
  let t4188 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN((z : Cart[Real, N]), closure((u : (Cart[Real, N]) -> Bool)))"), x4124 => @tactics.mp_tac(x4124)), t4128), t4129), t4130), t4131), @tactics.conj_tac), t4141), t4187])
  let t4123 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("CBALL_DIFF_BALL")), @sets.thm("IN_DIFF")]))
  let t4121 = @simp.asm_rewrite_tac(@list.List([]))
  let t4120 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4119 = @simp.expand_tac("U")
  let t4118 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t4117 = @tactics.match_mp_tac(@topology.thm("SUBSET_CLOSURE"))
  let t4116 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([@topology.thm("CLOSURE_BALL")]))])
  let t4115 = @term_syntax.parse_term("closure(ball(((x : Cart[Real, N]), (r : Real))))")
  let t4122 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t4115), @tactics.conj_tac), t4116), t4117), t4118), t4119), t4120), t4121), @tactics.all_tac])
  let t4114 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(closure((u : (Cart[Real, N]) -> Bool)), (s : (Cart[Real, N]) -> Bool))"), x4111 => @tactics.assume_tac(x4111))
  let t4110 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4109 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4189 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("U"), t4109), t4110), t4114), t4122), t4123), @tactics.conj_tac), t4188), @tactics.all_tac])
  let t4108 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : (Cart[Real, N]) -> Bool, ∀ z : Cart[Real, N], IN(u, (U : ((Cart[Real, N]) -> Bool) -> Bool)) && IN(z, frontier(u)) → IN((f : (Cart[Real, N]) -> Cart[Real, N])(z), sphere(((b : Cart[Real, N]), (e : Real))))"), x4105 => @tactics.assume_tac(x4105))
  let t4103 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4102 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(@topology.thm("BALL_SUBSET_CBALL")))
  let t4100 = @equal.gsym(@topology.thm("IN_CBALL"))
  let t4101 = @simp.rewrite_tac(@list.List([@equal.gsym(@simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(@vectors.thm("dist"))), t4100]))
  let t4097 = @drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))
  let t4099 = @tactics.first_assum(fn(x4098 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t4097(x4098))
  })
  let t4093 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("IN_COMPONENTS_CONNECTED")])), @tactics.all_tac])
  let t4092 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4091 = @simp.asm_rewrite_tac(@list.List([]))
  let t4090 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t4089 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4088 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4104 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("U"), t4088), t4089), t4090), t4091), t4092), t4093), t4099), t4101), t4102), t4103), @tactics.all_tac])
  let t4087 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : (Cart[Real, N]) -> Bool, IN(u, (U : ((Cart[Real, N]) -> Bool) -> Bool)) → SUBSET(u, ball(((x : Cart[Real, N]), (r : Real))))"), x4084 => @tactics.assume_tac(x4084))
  let t4083 = @simp.abbrev_tac(@term_syntax.parse_term("(U : ((Cart[Real, N]) -> Bool) -> Bool) == {(c : (Cart[Real, N]) -> Bool) | IN(c, components({(x : Cart[Real, N]) | IN(x, (s : (Cart[Real, N]) -> Bool)) && IN((f : (Cart[Real, N]) -> Cart[Real, N])(x), ball(((b : Cart[Real, N]), (e : Real))))})) && !(INTER(c, ball(((x : Cart[Real, N]), (r : Real)))) == {})}"))
  let t4081 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @topology.thm("SUBSET_BALL"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4080 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INTER")]))
  let t4079 = @tactics.exists_tac(@term_syntax.parse_term("(z1 : Cart[Real, N])"))
  let t4078 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t4082 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t4078), t4079), t4080), t4081), @tactics.all_tac])
  let t4077 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((k : (Cart[Real, N]) -> Bool), ball(((x : Cart[Real, N]), (r : Real))))"), x4074 => @tactics.assume_tac(x4074))
  let t4072 = @simp.asm_simp_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(@topology.thm("BALL_SUBSET_CBALL"))]))
  let t4071 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t4070 = @tactics.subst1_tac(@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])((z1 : Cart[Real, N])) == (b : Cart[Real, N])"))))
  let t4069 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")])))
  let t4068 = @simp.asm_simp_tac(@list.List([@equal.gsym(@topology.thm("IN_BALL"))]))
  let t4067 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])((z1 : Cart[Real, N]))"))
  let t4066 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("∀ fz1 : Cart[Real, N], (e : Real) <= real_of_num(2) / real_of_num(3) * (dr : Real) && norm((fz : Cart[Real, N]) - fz1) <= e && distance(((fx : Cart[Real, N]), fz1)) < dr / real_of_num(3) → norm(fz - fx) < dr")))
  let t4064 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t4065 = @list.List([@meson.asm_meson_tac(@list.List([])), t4064])
  let t4063 = @tactics.subgoal_then(@term_syntax.parse_term("(d : Real) * (r : Real) <= norm((f : (Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N])) - (w : Cart[Real, N]))"), x4060 => @tactics.mp_tac(x4060))
  let t4059 = @simp.once_rewrite_tac(@list.List([@vectors.thm("NORM_SUB")]))
  let t4058 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t4057 = @simp.rewrite_tac(@list.List([@topology.thm("IN_SPHERE"), @vectors.thm("dist")]))
  let t4056 = @simp.asm_simp_tac(@list.List([@topology.thm("FRONTIER_BALL"), @sets.thm("EXTENSION"), @sets.thm("IN_INTER"), @sets.thm("NOT_IN_EMPTY")]))
  let t4055 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t4054 = @simp.asm_rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM")]))
  let t4052 = @term_syntax.parse_term("ball(((x : Cart[Real, N]), (r : Real)))")
  let t4053 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"), t4052]), @topology.thm("CONNECTED_INTER_FRONTIER")))
  let t4073 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4053), t4054), @tactics.ants_tac), t4055), t4056), t4057), t4058), t4059), @tactics.strip_tac), t4063), t4065), t4066), t4067), t4068), t4069), t4070), t4071), t4072), @tactics.all_tac])
  let t4051 = @tactics.subgoal_then(@term_syntax.parse_term("∀ c : (Cart[Real, N]) -> Bool, connected(c) && !(INTER(c, ball(((x : Cart[Real, N]), (r : Real)))) == {}) && (∀ z : Cart[Real, N], IN(z, c) → norm((f : (Cart[Real, N]) -> Cart[Real, N])(z) - (b : Cart[Real, N])) <= (e : Real)) → SUBSET(c, ball((x, r)))"), x4048 => @tactics.assume_tac(x4048))
  let t4046 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4044 = @term_syntax.parse_term("(r' : Real)")
  let t4045 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t4044]), @topology.thm("BALL_SUBSET_CBALL")))
  let t4042 = @equal.gsym(@topology.thm("IN_BALL"))
  let t4043 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("dist")), t4042]))
  let t4041 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t4040 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("∀ a : Cart[Real, N], norm(a - (x : Cart[Real, N])) < (dr : Real) / real_of_num(3) && norm(a - (y : Cart[Real, N])) < dr / real_of_num(3) → norm(x - y) <= real_of_num(2) / real_of_num(3) * dr")))
  let t4039 = @simp.expand_tac("b")
  let t4038 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t4037 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t4036 = @simp.asm_simp_tac(@list.List([@topology.thm("CBALL_EQ_EMPTY"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (r : Real) → !(r < real_of_num(0))"))]))
  let t4035 = @simp.asm_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("({(f : (_) -> _)((x : _)) | IN(x, (s : (_) -> Bool))} == {}) == (s == {})"))]))
  let t4034 = @tactics.match_mp_tac(@sets.thm("REAL_SUP_LE"))
  let t4033 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@realax.thm("REAL_LE_TRANS")))
  let t4032 = @simp.asm_simp_tac(@list.List([@topology.thm("COMPACT_CBALL"), @convex.thm("CONNECTED_CBALL"), @topology.thm("SUBSET_CBALL"), @realarith.thm("REAL_LT_IMP_LE"), @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(@topology.thm("BALL_SUBSET_CBALL"))]))
  let t4029 = @term_syntax.parse_term("cball(((x : Cart[Real, N]), (r' : Real)))")
  let t4047 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.remove_then("I1", fn(x4031 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4030 : @kernel.Thm) => @bool.spec(t4029, x4030))(x4031))
  }), t4032), t4033), t4034), t4035), t4036), t4037), t4038), @tactics.disch_tac), t4039), t4040), t4041), t4043), t4045), t4046), @tactics.all_tac])
  let t4025 = @tactics.subgoal_then(@term_syntax.parse_term("(e : Real) <= real_of_num(2) / real_of_num(3) * ((d : Real) * (r : Real))"), x4022 => @tactics.assume_tac(x4022))
  let t4018 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t4016 = @term_syntax.parse_term("norm((f : (Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N])) - (b : Cart[Real, N]))")
  let t4017 = @tactics.trans_tac(@realarith.thm("REAL_LTE_TRANS"))(t4016)
  let t4015 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t4014 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP"), @sets.thm("IN_SING")]))
  let t4019 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")])), t4014), t4015), t4017), t4018)
  let t4011 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4012 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@paths.thm("CONNECTED_INFINITE_IFF_CARD_EQ"), @topology.thm("CONNECTED_CARD_EQ_IFF_NONTRIVIAL")])), t4011)
  let t4010 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4009 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_AT_WITHIN"))
  let t4008 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4007 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t4006 = @simp.asm_rewrite_tac(@list.List([]))
  let t4005 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t4013 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_FINITE_PREIMAGES")), t4005), t4006), @tactics.conj_tac), t4007), t4008), t4009), t4010), t4012])
  let t4004 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @equal.gsym(@sets.thm("INFINITE"))]))
  let t4001 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@sets.thm("FINITE_SUBSET")))
  let t4003 = @tactics.disch_then(fn(x4002 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4001(x4002))
  })
  let t3996 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET(IMAGE((f : (_) -> _), (k : (_) -> Bool)), {(b : _)}) → SUBSET(k, {(x : _) | IN(x, k) && f(x) == b})")))
  let t4020 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x3997 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3996(x3997))
  }), t4003), t4004), @tactics.conj_tac), t4013), t4019])
  let t4021 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!SUBSET(IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (k : (Cart[Real, N]) -> Bool)), {(b : Cart[Real, N])})"), x3990 => @tactics.mp_tac(x3990)), t4020), @tactics.all_tac])
  let t3989 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (e : Real)"), x3986 => @tactics.assume_tac(x3986))
  let t3983 = @tactics.disch_then(@tactics.conjuncts_then2(x3976 => @tactics.label_tac("S1", x3976), x3980 => @tactics.label_tac("S2", x3980)))
  let t3974 = @meson.asm_meson_tac(@list.List([@topology.thm("COMPACT_IMP_BOUNDED"), @topology.thm("COMPACT_CONTINUOUS_IMAGE"), @topology.thm("CONTINUOUS_ON_SUBSET"), @sets.thm("SUBSET_TRANS")]))
  let t3973 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_TRANSLATION_EQ")]))
  let t3972 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (b : Cart[Real, N]) == -b + x"))]))
  let t3971 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("bounded"))]))
  let t3984 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ z : _, IN(z, (c : (_) -> Bool)) → norm((f : (_) -> Cart[Real, N])(z) - (b : Cart[Real, N])) <= (B : Real)) == (∀ z : Cart[Real, N], IN(z, IMAGE((x : Cart[Real, N]) => x - b, IMAGE(f, c))) → norm(z) <= B)"))])), t3971), t3972), t3973), t3974)
  let t3985 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t3984, t3983])
  let t3970 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3969 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_IMP"), @sets.thm("EXISTS_IN_GSPEC"), @sets.thm("FORALL_IN_GSPEC")]))
  let t3968 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("{norm((f : (Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N])) - (b : Cart[Real, N])) | IN(z, (k : (Cart[Real, N]) -> Bool))}"), @sets.thm("SUP")))
  let t3967 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t3966 = @tactics.subgoal_then(@term_syntax.parse_term("!((k : (Cart[Real, N]) -> Bool) == {})"), x3963 => @tactics.assume_tac(x3963))
  let t3959 = @meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUBSET"), @sets.thm("SUBSET_TRANS")]))
  let t3958 = @tactics.match_mp_tac(@topology.thm("COMPACT_CONTINUOUS_IMAGE"))
  let t3956 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3957 = @tactics.orelse_tac(@tactics.match_mp_tac(@topology.thm("COMPACT_IMP_BOUNDED")), t3956)
  let t3955 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3954 = @simp.asm_simp_tac(@list.List([@sets.thm("FUN_IN_IMAGE"), @sets.thm("IMAGE_EQ_EMPTY")]))
  let t3951 = @simp.once_rewrite_tac(@list.List([@topology.thm("HAUSDIST_SYM")]))
  let t3952 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (c : (Cart[Real, N]) -> Bool))")), t3951)
  let t3953 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (k : (Num, Cart[Real, N]) -> Bool)((q : (Num) -> Num)((n : Num))))")), t3952])
  let t3950 = @tactics.match_mp_tac(@topology.thm("REAL_LT_HAUSDIST_POINT_EXISTS"))
  let t3949 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∃ z : _, IN(z, (c : (_) -> Bool)) && distance(((x : Cart[Real, N]), (f : (_) -> Cart[Real, N])(z))) < (a : Real)) == (∃ z : Cart[Real, N], IN(z, IMAGE(f, c)) && distance((x, z)) < a)"))]))
  let t3947 = @term_syntax.parse_term("(∃ z : _, IN(z, (c : (_) -> Bool)) && distance(((x : Cart[Real, N]), (f : (_) -> Cart[Real, N])(z))) < (a : Real)) → (∃ z : _, IN(z, c) && norm((b : Cart[Real, N]) + x) - norm(b + f(z)) <= a)")
  let t3948 = @tactics.match_mp_tac(@meson.meson(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((x : Cart[Real, N]), (y : Cart[Real, N]))) < (a : Real) → norm((b : Cart[Real, N]) + x) - norm(b + y) <= a"))]), t3947))
  let t3945 = @meson.asm_meson_tac(@list.List([@topology.thm("COMPACT_IMP_BOUNDED"), @topology.thm("COMPACT_CONTINUOUS_IMAGE"), @topology.thm("CONTINUOUS_ON_SUBSET"), @sets.thm("SUBSET_TRANS")]))
  let t3946 = @tactics.thenl(@tactics.conj_tac, @list.List([@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) - (y : Real) <= (z : Real)) == (x - z <= y)"))])), t3945]))
  let t3944 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_TRANSLATION_EQ")]))
  let t3943 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (b : Cart[Real, N]) == -b + x"))]))
  let t3942 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("bounded"))]))
  let t3941 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ z : _, IN(z, (c : (_) -> Bool)) → norm((f : (_) -> Cart[Real, N])(z) - (b : Cart[Real, N])) <= (B : Real)) == (∀ z : Cart[Real, N], IN(z, IMAGE((x : Cart[Real, N]) => x - b, IMAGE(f, c))) → norm(z) <= B)"))]))
  let t3940 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t3939 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t3938 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_GSPEC")]))
  let t3937 = @tactics.match_mp_tac(@sets.thm("REAL_LE_SUP"))
  let t3936 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_SUB_RADD"))]))
  let t3935 = @tactics.x_gen_tac(@term_syntax.parse_term("(x1 : Cart[Real, N])"))
  let t3934 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t3933 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac]))
  let t3932 = @tactics.match_mp_tac(@sets.thm("REAL_SUP_LE"))
  let t3931 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real) - (y : Real)) <= (e : Real)) == (x <= y + e && y <= x + e)"))]))
  let t3930 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Real)"))
  let t3929 = @simp.once_rewrite_tac(@list.List([@calc_rat.thm("REAL_LE_TRANS_LTE")]))
  let t3927 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real) - (y : Real)) <= (h : Real) → x < (e : Real) + (a : Real) / real_of_num(2) → h < a / real_of_num(2) → y <= a + e")))
  let t3926 = @meson.asm_meson_tac(@list.List([@misc.thm("MONOTONE_BIGGER"), @realax.thm("REAL_OF_NUM_LE")]))
  let t3925 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(1)")), @real.thm("REAL_LE_RADD")]))
  let t3924 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t3921 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < (a : Real) → (y : Real) <= x → y <= a")))
  let t3923 = @tactics.first_x_assum(fn(x3922 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t3921(x3922))
  })
  let t3920 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t3919 = @term_syntax.parse_term("(e : Real) + inv(real_of_num((q : (Num) -> Num)((n : Num))) + real_of_num(1))")
  let t3928 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@realarith.thm("REAL_LTE_TRANS"))(t3919), t3920), t3923), t3924), t3925), t3926), t3927])
  let t3918 = @tactics.subgoal_then(@term_syntax.parse_term("sup({norm((f : (Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N])) - (b : Cart[Real, N])) | IN(z, (k : (Num, Cart[Real, N]) -> Bool)((q : (Num) -> Num)((n : Num))))}) < (e : Real) + (a : Real) / real_of_num(2)"), x3915 => @tactics.mp_tac(x3915))
  let t3914 = @simp.asm_simp_tac(@list.List([@topology.thm("COMPACT_IMP_BOUNDED")]))
  let t3909 = @term_syntax.parse_term("(k : (Num, Cart[Real, N]) -> Bool)((q : (Num) -> Num)((n : Num)))")
  let t3910 = @list.List([@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"), t3909])
  let t3913 = @tactics.first_x_assum(fn(x3912 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3911 : @kernel.Thm) => @bool.specl(t3910, x3911))(x3912))
  })
  let t3905 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_0"), @vectors.thm("NORM_LIFT"), @topology.thm("REAL_ABS_HAUSDIST"), @arith.thm("LE_REFL")]))
  let t3901 = @term_syntax.parse_term("(n : Num)")
  let t3904 = @tactics.disch_then(fn(x3903 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3902 : @kernel.Thm) => @bool.spec(t3901, x3902))(x3903))
  })
  let t3897 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3895 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3894 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@topology.thm("tendsto"))]))
  let t3892 = @term_syntax.parse_term("(e : Real)")
  let t3893 = @tactics.spec_tac(@term_syntax.parse_term("(de : Real)"), t3892)
  let t3891 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (de : Real)"))
  let t3896 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@metric.thm("EVENTUALLY_AND"), @metric.thm("ARCH_EVENTUALLY_INV1"), @misc.thm("REAL_HALF")])), t3891), t3893), t3894), t3895])
  let t3890 = @tactics.subgoal_then(@term_syntax.parse_term("eventually((n : Num) => inv(real_of_num(n) + real_of_num(1)) < (a : Real) / real_of_num(2) && distance((lift(hausdist(((k : (Num, Cart[Real, N]) -> Bool)((q : (Num) -> Num)(n)), (c : (Cart[Real, N]) -> Bool)))), vec(0))) < (de : Real), sequentially)"), x3887 => @tactics.mp_tac(x3887))
  let t3886 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(de : Real)"))(@tactics.strip_assume_tac))
  let t3885 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t3881 = @term_syntax.parse_term("(a : Real) / real_of_num(2)")
  let t3884 = @tactics.disch_then(fn(x3883 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3882 : @kernel.Thm) => @bool.spec(t3881, x3882))(x3883))
  })
  let t3876 = @simp.rewrite_tac(@list.List([@topology.thm("HAUSDIST_UNIFORMLY_CONTINUOUS_ON")]))
  let t3875 = @meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUBSET")]))
  let t3874 = @simp.rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL")]))
  let t3877 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("COMPACT_UNIFORMLY_CONTINUOUS")), t3874), t3875), t3876])
  let t3873 = @tactics.subgoal_then(@term_syntax.parse_term("uniformly_continuous_on((f : (Cart[Real, N]) -> Cart[Real, N]), cball(((x : Cart[Real, N]), (r : Real))))"), x3870 => @tactics.mp_tac(x3870))
  let t3869 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_SUB_RADD")]))
  let t3868 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t3867 = @simp.once_rewrite_tac(@list.List([@calc_rat.thm("REAL_LE_TRANS_LTE")]))
  let t3960 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) < (y : Real)) == (y - x <= real_of_num(0))"))])), t3867), t3868), @tactics.disch_tac), t3869), t3873), t3877), t3884), t3885), t3886), t3890), t3896), t3897), t3904), t3905), @tactics.strip_tac), t3913), t3914), t3918), t3928), t3929), t3930), @tactics.disch_tac), t3931), @tactics.conj_tac), t3932), t3933), t3934), t3935), @tactics.disch_tac), t3936), t3937), t3938), t3939), t3940), t3941), t3942), t3943), t3944), t3946), t3948), t3949), t3950), t3953), t3954), t3955), t3957), t3958), t3959)
  let t3866 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3865 = @simp.asm_simp_tac(@list.List([@trivia.thm("o_THM"), @topology.thm("COMPACT_IMP_BOUNDED")]))
  let t3864 = @tactics.exists_tac(@term_syntax.parse_term("o((k : (Num, Cart[Real, N]) -> Bool), (q : (Num) -> Num))"))
  let t3863 = @tactics.match_mp_tac(@topology.thm("SUBSET_COMPACT_HAUSDIST_LIMIT"))
  let t3961 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(IN((a : _), (s : (_) -> Bool)) && IN((b : _), s)) == SUBSET({a, b}, s)"))])), t3863), t3864), t3865), t3866), t3960])
  let t3862 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t3860 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3859 = @simp.asm_simp_tac(@list.List([@trivia.thm("o_THM"), @topology.thm("COMPACT_IMP_BOUNDED")]))
  let t3858 = @tactics.exists_tac(@term_syntax.parse_term("o((k : (Num, Cart[Real, N]) -> Bool), (q : (Num) -> Num))"))
  let t3861 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONNECTED_HAUSDIST_LIMIT")), t3858), t3859), t3860), @tactics.all_tac])
  let t3857 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t3856 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : (Num) -> Num)"))(@tactics.strip_assume_tac))
  let t3855 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"))
  let t3854 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3853 = @simp.gen_rewrite_tac(fn(x3850 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3851 = @equal.land_conv(x3850)
    fn(x3852 : @kernel.Term) -> @kernel.Thm raise {
      s3851(x3852)
    }
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t3848 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM")]))
  let t3849 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t3848])
  let t3847 = @simp.asm_rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL")]))
  let t3845 = @term_syntax.parse_term("cball(((x : Cart[Real, N]), (r : Real)))")
  let t3846 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : (Num, Cart[Real, N]) -> Bool)"), t3845]), @topology.thm("COMPACT_HAUSDIST")))
  let t3844 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @theorems.thm("FORALL_AND_THM"), @real.thm("REAL_NOT_LE")]))
  let t3843 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : (Num, Cart[Real, N]) -> Bool)"))
  let t3842 = @simp.rewrite_tac(@list.List([@class.thm("SKOLEM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3841 = @simp.gen_rewrite_tac(fn(x3840 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3834 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3835 = @equal.land_conv(x3834)
      fn(x3836 : @kernel.Term) -> @kernel.Thm raise {
        s3835(x3836)
      }
    })((fn(x3837 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3838 = @equal.once_depth_conv(x3837)
      fn(x3839 : @kernel.Term) -> @kernel.Thm raise {
        s3838(x3839)
      }
    })(x3840))
  }, @list.List([@class.thm("NOT_FORALL_THM")]))
  let t3833 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_INV_EQ"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(1)"))]))
  let t3832 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((e : Real) + (i : Real) <= e) == !(real_of_num(0) < i)"))]))
  let t3828 = @term_syntax.parse_term("(e : Real) + inv(real_of_num((n : Num)) + real_of_num(1))")
  let t3825 = @term_syntax.parse_term("(n : Num)")
  let t3831 = @tactics.remove_then("I2", fn(x3830 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3827 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x3826 : @kernel.Thm) => @bool.gen(t3825, x3826))(x3827))
    })(((x3829 : @kernel.Thm) => @bool.spec(t3828, x3829))(x3830))
  })
  let t3821 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM")), @real.thm("REAL_NOT_LE")]))
  let t3820 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t3819 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (p → !q)"))]))
  let t3962 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ k : _, (P : (_) -> Bool)(k)) == !(∀ k : _, !P(k))"))])), t3819), t3820), t3821), t3831), t3832), t3833), t3841), t3842), t3843), t3844), @tactics.strip_tac), t3846), t3847), @tactics.ants_tac), t3849), t3853), t3854), t3855), t3856), t3857), @tactics.conj_tac), t3861), t3862), @tactics.conj_tac), t3961), @tactics.all_tac])
  let t3818 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : (Cart[Real, N]) -> Bool, compact(k) && connected(k) && IN((z1 : Cart[Real, N]), k) && IN((z2 : Cart[Real, N]), k) && SUBSET(k, cball(((x : Cart[Real, N]), (r : Real)))) && sup({norm((f : (Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N])) - (b : Cart[Real, N])) | IN(z, k)}) == (e : Real)"), @tactics.strip_assume_tac)
  let t3814 = @tactics.disch_then(@tactics.conjuncts_then2(x3807 => @tactics.label_tac("I1", x3807), x3811 => @tactics.label_tac("I2", x3811)))
  let t3799 = @term_syntax.parse_term("(e : Real)")
  let t3815 = @tactics.then_tac(@tactics.first_x_assum(fn(x3805 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(_ : @kernel.Thm) -> @tactics.Tactic {
      @tactics.all_tac
    })(((x3804 : @kernel.Thm) => @lib.check(fn(x3803 : @kernel.Thm) -> Bool raise {
      (fn(x3801 : @kernel.Term) -> Bool raise {
        (fn(x3800 : @kernel.Term) -> Bool {
          (t3799 == x3800)
        })(@kernel.rand(x3801))
      })((fn(x3802 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x3802)
      })(x3803))
    }, x3804))(x3805))
  }), t3814)
  let t3795 = @simp.asm_simp_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("norm((x : Cart[Real, N])) <= (B : Real) → norm(x - (b : Cart[Real, N])) <= B + norm(b)"))]))
  let t3794 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real) + norm((b : Cart[Real, N]))"))
  let t3791 = @term_syntax.parse_term("(B : Real)")
  let t3793 = @tactics.disch_then((x3792 : @kernel.Thm) => @tactics.x_choose_tac(t3791, x3792))
  let t3790 = @simp.rewrite_tac(@list.List([@topology.thm("bounded"), @sets.thm("FORALL_IN_IMAGE")]))
  let t3788 = @drule.match_mp(@topology.thm("COMPACT_IMP_BOUNDED"))
  let t3796 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x3789 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3788(x3789))
  }), t3790), t3793), t3794), t3795)
  let t3797 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUBSET")])), t3796])
  let t3784 = @simp.asm_rewrite_tac(@list.List([]))
  let t3782 = @term_syntax.parse_term("(k : (Cart[Real, N]) -> Bool)")
  let t3783 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t3782]), @topology.thm("COMPACT_CONTINUOUS_IMAGE")))
  let t3781 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t3780 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t3779 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_GSPEC"), @sets.thm("FORALL_IN_GSPEC"), @vectors.thm("NORM_POS_LE")]))
  let t3778 = @tactics.match_mp_tac(@sets.thm("REAL_LE_SUP"))
  let t3777 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : (Cart[Real, N]) -> Bool)"))
  let t3816 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)")), t3777), @tactics.strip_tac), t3778), t3779), t3780), @tactics.conj_tac), t3781), t3783), t3784), @tactics.ants_tac), t3797)
  let t3776 = @meson.asm_meson_tac(@list.List([@topology.thm("BALL_SUBSET_CBALL"), @topology.thm("SUBSET_CBALL"), @realarith.thm("REAL_LT_IMP_LE"), @sets.thm("SUBSET")]))
  let t3775 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL"), @topology.thm("COMPACT_CBALL"), @convex.thm("CONNECTED_CBALL")]))
  let t3774 = @tactics.exists_tac(@term_syntax.parse_term("cball(((x : Cart[Real, N]), (r' : Real)))"))
  let t3817 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("!({(f : (_) -> _)((x : _)) | (P : (_) -> Bool)(x)} == {}) == (∃ x : _, P(x))"))])), t3774), t3775), t3776), t3816, t3815])
  let t3773 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3772 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC"), @class.thm("NOT_IMP")]))
  let t3771 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("{sup({norm((f : (Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N])) - (b : Cart[Real, N])) | IN(z, (k : (Cart[Real, N]) -> Bool))}) | compact(k) && connected(k) && IN((z1 : Cart[Real, N]), k) && IN((z2 : Cart[Real, N]), k) && SUBSET(k, cball(((x : Cart[Real, N]), (r : Real))))}"), @sets.thm("INF")))
  let t3770 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Real) == inf({sup({norm((f : (Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N])) - (b : Cart[Real, N])) | IN(z, (k : (Cart[Real, N]) -> Bool))}) | compact(k) && connected(k) && IN((z1 : Cart[Real, N]), k) && IN((z2 : Cart[Real, N]), k) && SUBSET(k, cball(((x : Cart[Real, N]), (r : Real))))})"))
  let t3769 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS"), @topology.thm("SUBSET_CBALL"), @realarith.thm("REAL_LT_IMP_LE")])), @tactics.all_tac])
  let t3768 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(cball(((x : Cart[Real, N]), (r' : Real))), (s : (Cart[Real, N]) -> Bool))"), x3765 => @tactics.assume_tac(x3765))
  let t3764 = @simp.asm_rewrite_tac(@list.List([]))
  let t3763 = @class.asm_cases_tac(@term_syntax.parse_term("(z1 : Cart[Real, N]) == (z2 : Cart[Real, N])"))
  let t3762 = @simp.abbrev_tac(@term_syntax.parse_term("(b : Cart[Real, N]) == (f : (Cart[Real, N]) -> Cart[Real, N])((z2 : Cart[Real, N]))"))
  let t3760 = @term_syntax.parse_term("(z2 : Cart[Real, N])")
  let t3761 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(z1 : Cart[Real, N])"), t3760]))
  let t3759 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @topology.thm("CENTRE_IN_BALL")]))
  let t3758 = @tactics.exists_tac(@term_syntax.parse_term("ball(((x : Cart[Real, N]), (r' : Real)))"))
  let t3754 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t3753 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_MIN"), @misc.thm("REAL_HALF"), @topology.thm("CBALL_MIN_INTER")]))
  let t3752 = @tactics.exists_tac(@term_syntax.parse_term("min((r' : Real), (r : Real) / real_of_num(2))"))
  let t3751 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r' : Real)"))(@tactics.strip_assume_tac))
  let t3750 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_LT_MUL"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(3)"))]))
  let t3749 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @topology.thm("CENTRE_IN_BALL")]))
  let t3746 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t3755 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x3748 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3747 : @kernel.Thm) => @bool.spec(t3746, x3747))(x3748))
  }), t3749), t3750), t3751), t3752), t3753), @tactics.conj_tac), t3754)
  let t3742 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t3756 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE")), t3742), t3755])
  let t3741 = @tactics.disch_then(fn(x3740 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3739 : (@kernel.Thm, @kernel.Thm)) -> @tactics.Tactic {
      @tactics.mp_tac((fn(x3738 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
        x3738.0
      })(x3739))
    })(@bool.eq_imp_rule(x3740))
  })
  let t3757 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("{(y : Cart[Real, N]) | IN(y, (s : (Cart[Real, N]) -> Bool)) && IN((f : (Cart[Real, N]) -> Cart[Real, N])(y), ball(((w : Cart[Real, N]), (d : Real) * (r : Real) / real_of_num(3))))}"), @topology.thm("OPEN_CONTAINS_CBALL"))), t3741), @tactics.ants_tac), t3756), @tactics.all_tac])
  let t3734 = @tactics.subgoal_then(@term_syntax.parse_term("∃ r' : Real, real_of_num(0) < r' && r' < (r : Real) && SUBSET(IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), cball(((x : Cart[Real, N]), r'))), ball(((w : Cart[Real, N]), (d : Real) * r / real_of_num(3))))"), @tactics.strip_assume_tac)
  let t3732 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t3731 = @simp.asm_rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(@vectors.thm("dist"))]))
  let t3730 = @tactics.first_x_assum(fn(x3718 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x3718
    let t3724 = @drule.part_match(fn(x3723 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rand(x3723))
    }, th_3)
    fn(x3729 : @tactics.Goal) -> @tactics.Goalstate raise {
      (fn(x3728 : @tactics.Goal) -> @tactics.Tactic raise {
        (fn(x3726 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x3725 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t3724(x3725))
          })(@kernel.rand(x3726))
        })((fn(x3727 : @tactics.Goal) -> @kernel.Term {
          x3727.1
        })(x3728))
      })(x3729)(x3729)
    }
  })
  let t3733 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])")), @tactics.disch_tac), t3730), t3731), t3732), @tactics.all_tac])
  let t3717 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Cart[Real, N], norm(z - (x : Cart[Real, N])) == (r : Real) → (d : Real) * r <= norm((f : (Cart[Real, N]) -> Cart[Real, N])(z) - (w : Cart[Real, N]))"), x3714 => @tactics.assume_tac(x3714))
  let t3713 = @simp.abbrev_tac(@term_syntax.parse_term("(w : Cart[Real, N]) == (f : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))"))
  let t3711 = @term_syntax.parse_term("(d : Real)")
  let t3712 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r : Real)"), t3711]))
  let t3709 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3710 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3709])
  let t3705 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t3708 = @tactics.use_then("L2", fn(x3707 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3706 : @kernel.Thm) => @bool.spec(t3705, x3706))(x3707))
  })
  let t3701 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t3699 = @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist")]))
  let t3698 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t3697 = @simp.expand_tac("b")
  let t3695 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)"))
  let t3696 = @simp.asm_simp_tac(@list.List([@realax.thm("real_div"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @real.thm("REAL_LE_LMUL_EQ"), @real.thm("REAL_LT_INV_EQ"), t3695]))
  let t3692 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) <= (d : Real) * ((e : Real) / real_of_num(2) / (B : Real)) * (n : Real) → e / real_of_num(2) / B * (d * n) <= e / real_of_num(2) / B * (n' : Real) → s <= n' * (e / real_of_num(2)) / B")))
  let t3694 = @tactics.first_x_assum(fn(x3693 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t3692(x3693))
  })
  let t3691 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_RDIV_EQ"))]))
  let t3690 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3689 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) * (e : Real) && (y : Real) <= x * (e / real_of_num(2)) → y < x * e")))
  let t3688 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t3687 = @simp.asm_rewrite_tac(@list.List([]))
  let t3685 = @term_syntax.parse_term("(B : Real) * norm((eta : Cart[Real, N]))")
  let t3686 = @tactics.trans_tac(@realarith.thm("REAL_LET_TRANS"))(t3685)
  let t3684 = @simp.abbrev_tac(@term_syntax.parse_term("(eta : Cart[Real, N]) == (b : Cart[Real, N]) - (f : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])) - (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, (z : Cart[Real, N]) - x)"))
  let t3682 = @simp.asm_rewrite_tac(@list.List([]))
  let t3683 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("NORM_SUB")])), t3682])
  let t3677 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t3680 = @tactics.remove_then("*", fn(x3679 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3678 : @kernel.Thm) => @bool.spec(t3677, x3678))(x3679))
  })
  let t3673 = @tactics.conv_tac(@vectors.vector_arith)
  let t3672 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_SUB")]))
  let t3671 = @tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE"))
  let t3681 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))), t3671), t3672), @tactics.ap_term_tac), t3673), t3680])
  let t3669 = @term_syntax.parse_term("norm((g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]), (b : Cart[Real, N]) - (f : (Cart[Real, N]) -> Cart[Real, N])(x) - (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, (z : Cart[Real, N]) - x)))")
  let t3670 = @tactics.trans_tac(@realarith.thm("REAL_LET_TRANS"))(t3669)
  let t3668 = @simp.rewrite_tac(@list.List([@vectors.thm("dist")]))
  let t3667 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t3666 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_INTER"), @topology.thm("IN_BALL"), @sets.thm("IN_ELIM_THM"), @real.thm("REAL_LT_MIN")]))
  let t3665 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Cart[Real, N])"))
  let t3664 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_MIN")]))
  let t3663 = @tactics.exists_tac(@term_syntax.parse_term("min((p : Real), min((r1 : Real), (d : Real) * r1))"))
  let t3661 = @tactics.conjuncts_then2(x3654 => @tactics.assume_tac(x3654), x3658 => @tactics.label_tac("*", x3658))
  let t3662 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r1 : Real)"))(t3661))
  let t3653 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_DIV"), @misc.thm("REAL_HALF")]))
  let t3649 = @term_syntax.parse_term("(d : Real) * ((e : Real) / real_of_num(2) / (B : Real))")
  let t3652 = @tactics.disch_then(@tactics.conjuncts_then2(x3643 => @tactics.assume_tac(x3643), fn(x3651 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3650 : @kernel.Thm) => @bool.spec(t3649, x3650))(x3651))
  }))
  let t3641 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_AT_ALT")]))
  let t3642 = @list.List([@meson.asm_meson_tac(@list.List([])), t3641])
  let t3640 = @tactics.subgoal_then(@term_syntax.parse_term("has_derivative((f : (Cart[Real, N]) -> Cart[Real, N]), (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])), at(x))"), x3637 => @tactics.mp_tac(x3637))
  let t3636 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))(@tactics.strip_assume_tac))
  let t3632 = @drule.match_mp(@vectors.thm("LINEAR_BOUNDED_POS"))
  let t3634 = @tactics.disch_then(fn(x3633 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3632(x3633))
  })
  let t3635 = @list.List([@meson.asm_meson_tac(@list.List([])), t3634])
  let t3628 = @tactics.subgoal_then(@term_syntax.parse_term("linear((g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])))"), x3625 => @tactics.mp_tac(x3625))
  let t3623 = @term_syntax.parse_term("(d : Real)")
  let t3624 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Real)"), t3623]))
  let t3622 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3618 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t3621 = @tactics.remove_then("L2", fn(x3620 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3619 : @kernel.Thm) => @bool.spec(t3618, x3619))(x3620))
  })
  let t3700 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3621), t3622), t3624), @tactics.strip_tac), t3628), t3635), t3636), t3640), t3642), t3652), t3653), t3662), t3663), t3664), t3665), @tactics.disch_tac), t3666), t3667), t3668), @tactics.strip_tac), t3670), @tactics.conj_tac), t3681), @tactics.ants_tac), t3683), t3684), @tactics.disch_tac), t3686), t3687), t3688), t3689), t3690), t3691), t3694), t3696), t3697), t3698), t3699), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t3614 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ e : Real, real_of_num(0) < e && IN(x, (s : (Cart[Real, N]) -> Bool)) → (∃ d : Real, real_of_num(0) < d && (∀ b : Cart[Real, N], !((f : (Cart[Real, N]) -> Cart[Real, N])(x) == b) → SUBSET(INTER(ball((x, d)), {(z : Cart[Real, N]) | IN(z, s) && f(z) == b}), ball((x + (g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x, b - f(x)), e * norm(b - f(x)))))))"), x3611 => @tactics.label_tac("L5", x3611))
  let t3608 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t3607 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t3606 = @simp.gen_rewrite_tac(fn(x3603 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3604 = @equal.rand_conv(x3603)
    fn(x3605 : @kernel.Term) -> @kernel.Thm raise {
      s3604(x3605)
    }
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t3602 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (B : Real) → B * (real_of_num(1) / (real_of_num(4) * B) * (x : Real) + real_of_num(1) / (real_of_num(2) * B) * x) == real_of_num(3) / real_of_num(4) * x"))]))
  let t3601 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")])))
  let t3600 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@realax.thm("REAL_LE_TRANS")))
  let t3599 = @tactics.first_x_assum(fn(x3588 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x3588
    let t3593 = @drule.part_match(@kernel.rand, th_2)
    fn(x3598 : @tactics.Goal) -> @tactics.Goalstate raise {
      (fn(x3597 : @tactics.Goal) -> @tactics.Tactic raise {
        (fn(x3595 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x3594 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t3593(x3594))
          })(@kernel.rand(x3595))
        })((fn(x3596 : @tactics.Goal) -> @kernel.Term {
          x3596.1
        })(x3597))
      })(x3598)(x3598)
    }
  })
  let t3587 = @simp.asm_rewrite_tac(@list.List([]))
  let t3586 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real)"))
  let t3585 = @tactics.match_mp_tac(@real.thm("REAL_LE_LCANCEL_IMP"))
  let t3584 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("(a : Real) + (d : Real) <= norm((f' : Cart[Real, N])) → norm((fy : Cart[Real, N]) - (fx : Cart[Real, N]) - f') <= d → a <= norm(fy - fx)")))
  let t3583 = @tactics.disch_then(fn(x3576 : @kernel.Thm) -> @tactics.Tactic {
    let th_1 = x3576
    @tactics.first_x_assum(fn(x3582 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac((fn(x3581 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x3581)(th_1)
      })(x3582))
    })
  })
  let t3575 = @simp.asm_rewrite_tac(@list.List([]))
  let t3572 = @drule.match_mp(@vectors.norm_arith(@term_syntax.parse_term("norm((x : Cart[Real, N]) - (y : Cart[Real, N])) <= (e : Real) / real_of_num(2) → real_of_num(0) < e → norm(y - x) < e")))
  let t3574 = @tactics.first_assum(fn(x3573 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3572(x3573))
  })
  let t3568 = @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist")]))
  let t3566 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t3567 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t3566])
  let t3565 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MIN"), @real.thm("REAL_LT_DIV"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2) && real_of_num(0) < real_of_num(4)")), @real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_01"), @topology.thm("CBALL_MIN_INTER"), @sets.thm("IN_INTER")]))
  let t3563 = @term_syntax.parse_term("real_of_num(1) / (real_of_num(4) * (B : Real))")
  let t3564 = @tactics.map_every(x3560 => @tactics.exists_tac(x3560), @list.List([@term_syntax.parse_term("min((e0 : Real) / real_of_num(2), (e1 : Real))"), t3563]))
  let t3559 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e1 : Real)"))(@tactics.strip_assume_tac))
  let t3558 = @simp.asm_rewrite_tac(@list.List([]))
  let t3554 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t3557 = @tactics.disch_then(fn(x3556 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3555 : @kernel.Thm) => @bool.spec(t3554, x3555))(x3556))
  })
  let t3548 = @simp.gen_rewrite_rule(fn(x3547 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3547
  }, @list.List([@topology.thm("OPEN_CONTAINS_CBALL")]))
  let t3550 = @tactics.first_x_assum(fn(x3549 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3548(x3549))
  })
  let t3543 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e0 : Real)"))(@tactics.strip_assume_tac))
  let t3542 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t3538 = @term_syntax.parse_term("real_of_num(1) / (real_of_num(2) * (B : Real))")
  let t3541 = @tactics.first_x_assum(fn(x3540 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3539 : @kernel.Thm) => @bool.spec(t3538, x3539))(x3540))
  })
  let t3534 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : Real)"))
  let t3533 = @simp.asm_simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3532 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))"), @vectors.thm("LINEAR_BOUNDED_POS")))
  let t3530 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_AT_ALT")]))
  let t3531 = @list.List([@simp.asm_simp_tac(@list.List([])), t3530])
  let t3529 = @tactics.subgoal_then(@term_syntax.parse_term("has_derivative((f : (Cart[Real, N]) -> Cart[Real, N]), (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])), at(x))"), x3526 => @tactics.mp_tac(x3526))
  let t3609 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])")), @tactics.disch_tac), t3529), t3531), @tactics.strip_tac), t3532), t3533), t3534), @tactics.strip_tac), t3541), t3542), t3543), t3550), t3557), t3558), t3559), t3564), t3565), @tactics.conj_tac), t3567), t3568), @tactics.strip_tac), t3574), t3575), t3583), t3584), t3585), t3586), t3587), t3599), t3600), t3601), t3602), t3606), t3607), t3608), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3525 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, (s : (Cart[Real, N]) -> Bool)) → (∃ r : Real, ∃ d : Real, real_of_num(0) < r && real_of_num(0) < d && SUBSET(cball((x, r)), s) && (∀ y : Cart[Real, N], IN(y, cball((x, r))) → d * norm(y - x) <= norm((f : (Cart[Real, N]) -> Cart[Real, N])(y) - f(x))))"), x3522 => @tactics.label_tac("L2", x3522))
  let t3517 = @simp.once_rewrite_tac(@list.List([@vectors.thm("NORM_SUB")]))
  let t3518 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t3517), @calc_rat.asm_real_arith_tac)
  let t3516 = @tactics.conv_tac(@vectors.norm_arith)
  let t3515 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (l : Real)"))
  let t3514 = @tactics.undisch_tac(@term_syntax.parse_term("norm((h : Cart[Real, N]) - (u : Cart[Real, N])) <= min((l : Real), (m : Real) / real_of_num(2))"))
  let t3513 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LMUL_EQ"), @real.thm("REAL_POW_LT"), @real.thm("REAL_LT_LDIV_EQ"), @vectors.norm_arith(@term_syntax.parse_term("real_of_num(0) < (l : Real) → real_of_num(0) < norm((h : Cart[Real, N])) + l"))]))
  let t3519 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) / real_of_num(2) / (b : Real) * (x : Real) < a) == (a * (x / b) < a * real_of_num(2))"))])), t3513), t3514), t3515), t3516), t3518])
  let t3511 = @term_syntax.parse_term("pow((e : Real), 2)")
  let t3512 = @tactics.trans_tac(@realarith.thm("REAL_LTE_TRANS"))(t3511)
  let t3510 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LMUL_EQ"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (t : Real) → ((a : Real) * (abs(t) * (u : Real)) < (x : Real)) == (t * (a * u) < x)"))]))
  let t3509 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_CMUL"), @vectors.thm("NORM_MUL"), @vectors.thm("DROP_CMUL")]))
  let t3508 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_LADD")]))
  let t3507 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t3506 = @simp.expand_tac("p")
  let t3505 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(p : Real) + (x : Real) < (y : Real) + (d : Real) → abs((q : Real) - p - -d) <= x → q < y")))
  let t3504 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_NEG"), @vectors.thm("DROP_NEG")]))
  let t3502 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_1"), @vectors.thm("DROP_SUB")]))
  let t3499 = @vectors.norm_arith(@term_syntax.parse_term("real_of_num(0) < (l : Real) → real_of_num(0) < norm((h : Cart[Real, N])) + l"))
  let t3500 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), t3499])), @calc_rat.asm_real_arith_tac)
  let t3498 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("norm((y : Cart[Real, N]) - (x : Cart[Real, N])) <= (l : Real) → norm(x) <= norm(y) + l")))
  let t3501 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_LE_LMUL_EQ"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x"))])), t3498), @calc_rat.asm_real_arith_tac), t3500])
  let t3497 = @term_syntax.parse_term("(t : Real) * (norm((h : Cart[Real, N])) + (l : Real))")
  let t3503 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@realarith.thm("REAL_LET_TRANS"))(t3497), @tactics.conj_tac), t3501), t3502])
  let t3496 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) - (t : Cart[Real, N]) - a == -t")), @vectors.thm("NORM_NEG")]))
  let t3492 = @term_syntax.parse_term("(a : Cart[Real, N]) - op_pct((t : Real), (u : Cart[Real, N]))")
  let t3495 = @tactics.remove_then("*", fn(x3494 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3493 : @kernel.Thm) => @bool.spec(t3492, x3493))(x3494))
  })
  let t3487 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("NORM_SUB"), @realax.thm("REAL_LE_REFL")]))
  let t3488 = @list.List([@tactics.then_tac(@simp.expand_tac("p"), t3487), @tactics.all_tac])
  let t3485 = @term_syntax.parse_term("drop((p : (Cart[Real, N]) -> Cart[Real, Unit])((a : Cart[Real, N]) - op_pct((t : Real), (u : Cart[Real, N]))))")
  let t3486 = @tactics.trans_tac(@realarith.thm("REAL_LET_TRANS"))(t3485)
  let t3484 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("NORM_LT_SQUARE"), @equal.gsym(@vectors.thm("NORM_POW_2"))]))
  let t3482 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL")]))
  let t3481 = @simp.once_rewrite_tac(@list.List([@vectors.thm("NORM_SUB")]))
  let t3480 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LIFT")]))
  let t3479 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@realarith.thm("REAL_LET_TRANS")))
  let t3473 = @drule.part_match(@equal.lhand, @vectors.thm("NORM_PASTECART_LE"))
  let t3469 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t3483 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("(u : Cart[Real, N]) == (h : Cart[Real, N]) + (u - h)"))), t3469), fn(x3478 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3477 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3475 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x3474 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t3473(x3474))
        })(@equal.lhand(x3475))
      })((fn(x3476 : @tactics.Goal) -> @kernel.Term {
        x3476.1
      })(x3477))
    })(x3478)(x3478)
  }), t3479), t3480), t3481), @calc_rat.asm_real_arith_tac), t3482])
  let t3468 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3467 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @sets.thm("IN_ELIM_THM")]))
  let t3465 = @term_syntax.parse_term("(u : Cart[Real, N])")
  let t3466 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : Real)"), t3465]))
  let t3464 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_LIFT"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC"), @topology.thm("IN_CBALL")]))
  let t3463 = @simp.rewrite_tac(@list.List([@cart.thm("PASTECART_IN_PCROSS"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t3462 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("FORALL_PASTECART")]))
  let t3461 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @vectors.norm_arith(@term_syntax.parse_term("real_of_num(0) < (l : Real) → real_of_num(0) < norm((h : Cart[Real, N])) + l"))]))
  let t3460 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @vectors.thm("LIFT_DROP"), @misc.thm("REAL_HALF"), @real.thm("REAL_LT_MIN")]))
  let t3459 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM"), @vectors.thm("DROP_VEC"), @realarith.thm("REAL_NOT_LT"), @real.thm("REAL_NOT_LE"), @real.thm("REAL_LE_MIN")]))
  let t3458 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_EQ_EMPTY"), @cart.thm("PCROSS_EQ_EMPTY"), @topology.thm("CBALL_EQ_EMPTY"), @topology.thm("INTERVAL_EQ_EMPTY_1")]))
  let t3457 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("!((s : (_) -> Bool) == {}) && SUBSET(s, (t : (_) -> Bool)) → SUBSET(s, t) && !(t == {})")))
  let t3455 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUB"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("CONTINUOUS_ON_MUL"), @trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @topology.thm("LINEAR_CONTINUOUS_ON"), @topology.thm("OPEN_UNIV"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART"), @class.thm("ETA_AX")]))
  let t3454 = @simp.simp_tac(@list.List([@topology.thm("CONNECTED_PCROSS_EQ"), @convex.thm("CONNECTED_INTERVAL"), @convex.thm("CONNECTED_CBALL")]))
  let t3456 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONNECTED_CONTINUOUS_IMAGE")), t3454), t3455), @tactics.all_tac])
  let t3453 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(r : Bool) && (p : Bool) && (q : Bool) → p && q && r")))
  let t3451 = @meson.meson_tac(@list.List([]))
  let t3450 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_VEC"), @simp.once_rewrite_rule(@list.List([@vectors.thm("DIST_SYM")]))(@vectors.thm("dist"))]))
  let t3449 = @simp.rewrite_tac(@list.List([@vectors.thm("EXISTS_LIFT"), @topology.thm("IN_INTERVAL_1"), @topology.thm("IN_CBALL"), @vectors.thm("LIFT_DROP")]))
  let t3448 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t3447 = @simp.rewrite_tac(@list.List([@cart.thm("EXISTS_PASTECART"), @cart.thm("PASTECART_IN_PCROSS")]))
  let t3452 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t3447), t3448), t3449), t3450), t3451), @tactics.all_tac])
  let t3446 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, {(a : Cart[Real, N]) - op_pct((t : Real), (u : Cart[Real, N])) | norm(u - (h : Cart[Real, N])) <= x && real_of_num(0) < t && t < y} == IMAGE((z : Cart[Real, Finite_sum[Unit, N]]) => a - op_pct(drop(fstcart(z)), sndcart(z)), PCROSS(interval((vec(0), lift(y))), cball((h, x))))"), fn(x3444 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3444
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3443 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_MIN"))]))
  let t3442 = @tactics.match_mp_tac(@topology.thm("EXISTS_COMPONENT_SUPERSET"))
  let t3441 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ u : _, ∀ t : _, (P : (_, _) -> Bool)(u, t) → IN((f : (_, _) -> _)(t, u), (c : (_) -> Bool))) == SUBSET({f((t : _), (u : _)) | P(u, t)}, c)"))]))
  let t3440 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_LT_MIN"), @misc.thm("REAL_HALF"), @vectors.norm_arith(@term_syntax.parse_term("real_of_num(0) < (l : Real) → real_of_num(0) < norm((h : Cart[Real, N])) + l"))]))
  let t3439 = @tactics.exists_tac(@term_syntax.parse_term("min((d : Real) / (norm((h : Cart[Real, N])) + (l : Real)), (m : Real) / real_of_num(2))"))
  let t3437 = @tactics.conjuncts_then2(x3430 => @tactics.assume_tac(x3430), x3434 => @tactics.label_tac("*", x3434))
  let t3438 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(t3437))
  let t3429 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_POW_LT"), @misc.thm("REAL_HALF"), @vectors.norm_arith(@term_syntax.parse_term("real_of_num(0) < (l : Real) → real_of_num(0) < norm((h : Cart[Real, N])) + l"))]))
  let t3425 = @term_syntax.parse_term("pow((e : Real), 2) / real_of_num(2) / (norm((h : Cart[Real, N])) + (l : Real))")
  let t3428 = @tactics.disch_then(fn(x3427 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3426 : @kernel.Thm) => @bool.spec(t3425, x3426))(x3427))
  })
  let t3421 = @tactics.disch_then(@tactics.conjuncts_then2(x3415 => @tactics.assume_tac(x3415), x3418 => @tactics.mp_tac(x3418)))
  let t3414 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_AT_ALT")]))
  let t3413 = @list.List([@simp.asm_simp_tac(@list.List([])), @tactics.all_tac])
  let t3412 = @tactics.subgoal_then(@term_syntax.parse_term("has_derivative((p : (Cart[Real, N]) -> Cart[Real, Unit]), (p' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, Unit])((a : Cart[Real, N])), at(a))"), x3409 => @tactics.mp_tac(x3409))
  let t3406 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_MIN"), @misc.thm("REAL_HALF")]))
  let t3405 = @tactics.exists_tac(@term_syntax.parse_term("min((l : Real), (m : Real) / real_of_num(2))"))
  let t3407 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(l : Real)"))(@tactics.strip_assume_tac)), t3405), t3406)
  let t3404 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_POW_2")), @vectors.thm("LIFT_DROP")]))
  let t3403 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_CMUL")]))
  let t3402 = @simp.expand_tac("p'")
  let t3401 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(h : Real) == real_of_num(2) * (e : Real) → abs((h' : Real) - h) < e → e <= h'")))
  let t3400 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_1"), @vectors.thm("DROP_SUB")]))
  let t3399 = @simp.rewrite_tac(@list.List([@vectors.thm("dist")]))
  let t3395 = @term_syntax.parse_term("(h' : Cart[Real, N])")
  let t3398 = @tactics.remove_then("*", fn(x3397 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3396 : @kernel.Thm) => @bool.spec(t3395, x3396))(x3397))
  })
  let t3391 = @tactics.x_gen_tac(@term_syntax.parse_term("(h' : Cart[Real, N])"))
  let t3390 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t3389 = @tactics.exists_tac(@term_syntax.parse_term("(d : Real) / real_of_num(2)"))
  let t3387 = @tactics.conjuncts_then2(x3380 => @tactics.assume_tac(x3380), x3384 => @tactics.label_tac("*", x3384))
  let t3388 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(t3387))
  let t3379 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LT")]))
  let t3375 = @term_syntax.parse_term("pow((e : Real), 2)")
  let t3378 = @tactics.disch_then(fn(x3377 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3376 : @kernel.Thm) => @bool.spec(t3375, x3376))(x3377))
  })
  let t3371 = @simp.rewrite_tac(@list.List([@topology.thm("continuous_at")]))
  let t3367 = @term_syntax.parse_term("(h : Cart[Real, N])")
  let t3370 = @tactics.disch_then(fn(x3369 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3368 : @kernel.Thm) => @bool.spec(t3367, x3368))(x3369))
  })
  let t3362 = @simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_AT"), @topology.thm("OPEN_UNIV"), @sets.thm("IN_UNIV")]))
  let t3361 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative")]))
  let t3363 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("LINEAR_CONTINUOUS_ON")), t3361), t3362])
  let t3408 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("continuous_on((p' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, Unit])((a : Cart[Real, N])), UNIV)"), x3358 => @tactics.mp_tac(x3358)), t3363), t3370), t3371), t3378), t3379), t3388), t3389), t3390), t3391), @tactics.disch_tac), t3398), t3399), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3400), t3401), t3402), t3403), t3404), t3407])
  let t3357 = @tactics.subgoal_then(@term_syntax.parse_term("∃ l : Real, real_of_num(0) < l && (∀ h' : Cart[Real, N], norm(h' - (h : Cart[Real, N])) <= l → pow((e : Real), 2) <= drop((p' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, Unit])((a : Cart[Real, N]), h')))"), x3354 => @tactics.mp_tac(x3354))
  let t3353 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Real)"))(@tactics.strip_assume_tac))
  let t3352 = @simp.rewrite_tac(@list.List([@vectors.thm("PASTECART_VEC"), @vectors.thm("DIST_0"), @vectors.thm("FORALL_LIFT"), @vectors.thm("LIFT_DROP")]))
  let t3351 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("DROP_VEC")]))
  let t3346 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)")
  let t3347 = @list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(0)"), t3346])
  let t3350 = @tactics.disch_then(fn(x3349 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3348 : @kernel.Thm) => @bool.specl(t3347, x3348))(x3349))
  })
  let t3340 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t3341 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("open_def"), @cart.thm("FORALL_PASTECART"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV")])), t3340)
  let t3339 = @simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("CONTINUOUS_ON_MUL"), @trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @topology.thm("LINEAR_CONTINUOUS_ON"), @topology.thm("OPEN_UNIV"), @topology.thm("CONTINUOUS_ON_ADD"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART"), @class.thm("ETA_AX")]))
  let t3338 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUB"))
  let t3337 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_UNIV")]))
  let t3342 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE")), t3337), t3338), t3339), t3341])
  let t3336 = @tactics.subgoal_then(@term_syntax.parse_term("open({(z : Cart[Real, Finite_sum[Unit, N]]) | IN(z, UNIV) && IN((a : Cart[Real, N]) - op_pct(drop(fstcart(z)), (h : Cart[Real, N]) + sndcart(z)), (s : (Cart[Real, N]) -> Bool))})"), x3333 => @tactics.mp_tac(x3333))
  let t3331 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CONST"), @class.thm("ETA_AX")]))
  let t3330 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_SUB"))
  let t3329 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))])
  let t3328 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), thm_store.get("HAS_DERIVATIVE_SQNORM_AT")]))
  let t3323 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t3324 = @term_syntax.parse_term("(x : Cart[Real, N]) => op_pct(real_of_num(2), lift(dot((f : (Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N])) - (b : Cart[Real, N]), x)))")
  let t3325 = @term_syntax.parse_term("(h : Cart[Real, N]) => (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((z : Cart[Real, N]), h) - vec(0)")
  let t3326 = @term_syntax.parse_term("(x : Cart[Real, N]) => lift(pow(norm(x), 2))")
  let t3327 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N]) => (f : (Cart[Real, N]) -> Cart[Real, N])(x) - (b : Cart[Real, N])"), t3326, t3325, t3324, t3323]), thm_store.get("DIFF_CHAIN_AT")))
  let t3322 = @simp.rewrite_tac(@list.List([]))
  let t3321 = @simp.expand_tac("p'")
  let t3332 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3321), t3322), t3327), t3328), @tactics.ants_tac), t3329), t3330), t3331), @tactics.all_tac])
  let t3320 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Cart[Real, N], IN(z, (s : (Cart[Real, N]) -> Bool)) → has_derivative((p : (Cart[Real, N]) -> Cart[Real, Unit]), (p' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, Unit])(z), at(z))"), x3317 => @tactics.assume_tac(x3317))
  let t3316 = @simp.abbrev_tac(@term_syntax.parse_term("(p' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, Unit]) == ((z : Cart[Real, N]) => (h : Cart[Real, N]) => op_pct(real_of_num(2), lift(dot((f : (Cart[Real, N]) -> Cart[Real, N])(z) - (b : Cart[Real, N]), (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(z, h)))))"))
  let t3315 = @simp.abbrev_tac(@term_syntax.parse_term("(p : (Cart[Real, N]) -> Cart[Real, Unit]) == ((z : Cart[Real, N]) => lift(pow(norm((f : (Cart[Real, N]) -> Cart[Real, N])(z) - (b : Cart[Real, N])), 2)))"))
  let t3312 = @simp.asm_rewrite_tac(@list.List([]))
  let t3311 = @tactics.exists_tac(@term_syntax.parse_term("(h : Cart[Real, N])"))
  let t3313 = @tactics.then_tac(@tactics.then_tac(@tactics.undisch_then(@term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]), (f : (Cart[Real, N]) -> Cart[Real, N])(a) - (b : Cart[Real, N])) == (h : Cart[Real, N])"), fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  }), t3311), t3312)
  let t3309 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3308 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_THM"), @trivia.thm("I_THM"), @class.thm("FUN_EQ_THM")])))
  let t3314 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t3308), t3309), t3313])
  let t3307 = @tactics.subgoal_then(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]), (h : Cart[Real, N])) == (f : (Cart[Real, N]) -> Cart[Real, N])(a) - (b : Cart[Real, N])"), x3304 => @tactics.assume_tac(x3304))
  let t3303 = @simp.abbrev_tac(@term_syntax.parse_term("(h : Cart[Real, N]) == (g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]), (f : (Cart[Real, N]) -> Cart[Real, N])(a) - (b : Cart[Real, N]))"))
  let t3301 = @simp.asm_rewrite_tac(@list.List([]))
  let t3300 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3302 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("e"), t3300), t3301), @tactics.all_tac])
  let t3299 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (e : Real)"), x3296 => @tactics.assume_tac(x3296))
  let t3292 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3293 = @tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t3292)
  let t3291 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3288 = @term_syntax.parse_term("(e0 : Real)")
  let t3289 = @term_syntax.parse_term("(e : Real)")
  let t3290 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(b : Cart[Real, N])"), t3289, t3288]), @topology.thm("SUBSET_BALL")))
  let t3285 = @drule.match_mp(@topology.thm("IN_COMPONENTS_SUBSET"))
  let t3287 = @tactics.first_x_assum(fn(x3286 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3285(x3286))
  })
  let t3281 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("IN_COMPONENTS_NONEMPTY")])), @tactics.all_tac])
  let t3280 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("!((c : (_) -> Bool) == {}) && SUBSET(c, (s : (_) -> Bool)) → SUBSET(c, s) && !(s == {})")))
  let t3279 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@topology.thm("IN_COMPONENTS_CONNECTED")]))])
  let t3294 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")])), @tactics.conj_tac), t3279), t3280), @tactics.conj_tac), t3281), t3287), t3290), t3291), t3293])
  let t3277 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)")
  let t3278 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(x : Cart[Real, N]) | IN(x, (s : (Cart[Real, N]) -> Bool)) && IN((f : (Cart[Real, N]) -> Cart[Real, N])(x), ball(((b : Cart[Real, N]), (e0 : Real))))}"), t3277]), @topology.thm("EXISTS_COMPONENT_SUPERSET")))
  let t3276 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"))(@tactics.strip_assume_tac))
  let t3295 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.replicate_tac(3, @tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), @tactics.gen_tac)), t3276), t3278), @tactics.ants_tac), t3294)])
  let t3275 = @tactics.subgoal_then(@term_syntax.parse_term("∃ h : Cart[Real, N], ∃ l : Real, ∃ t0 : Real, ∃ c : (Cart[Real, N]) -> Bool, IN(c, components({(x : Cart[Real, N]) | IN(x, (s : (Cart[Real, N]) -> Bool)) && IN((f : (Cart[Real, N]) -> Cart[Real, N])(x), ball(((b : Cart[Real, N]), (e : Real))))})) && (g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]), f(a) - b) == h && real_of_num(0) < l && real_of_num(0) < t0 && (∀ u : Cart[Real, N], ∀ t : Real, norm(u - h) <= l && real_of_num(0) < t && t < t0 → IN(a - op_pct(t, u), c))"), x3272 => @tactics.mp_tac(x3272))
  let t3271 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Real) == norm((f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])) - (b : Cart[Real, N]))"))
  let t3266 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LIFT")]))
  let t3265 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@realarith.thm("REAL_LET_TRANS")))
  let t3259 = @drule.part_match(@equal.lhand, @vectors.thm("NORM_PASTECART_LE"))
  let t3255 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t3254 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))
  let t3253 = @term_syntax.parse_term("(t : Real)")
  let t3267 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(z : Cart[Real, N])"), t3253])), t3254), @tactics.strip_tac), t3255), fn(x3264 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3263 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3261 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x3260 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t3259(x3260))
        })(@equal.lhand(x3261))
      })((fn(x3262 : @tactics.Goal) -> @kernel.Term {
        x3262.1
      })(x3263))
    })(x3264)(x3264)
  }), t3265), t3266), @calc_rat.asm_real_arith_tac)
  let t3252 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @topology.thm("CENTRE_IN_BALL")]))
  let t3251 = @simp.rewrite_tac(@list.List([@topology.thm("CONNECTED_COMPONENT_IN_COMPONENTS")]))
  let t3268 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("c"), t3251), t3252)
  let t3250 = @meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_0")]))
  let t3269 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL")])), t3250), t3268, t3267])
  let t3249 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3248 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t3244 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)")
  let t3245 = @term_syntax.parse_term("(d : Real) / real_of_num(2)")
  let t3246 = @term_syntax.parse_term("(d : Real) / real_of_num(2)")
  let t3247 = @tactics.map_every(x3241 => @tactics.exists_tac(x3241), @list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)"), t3246, t3245, t3244]))
  let t3240 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t3238 = @simp.rewrite_tac(@list.List([@vectors.thm("PASTECART_VEC"), @vectors.thm("DIST_0"), @vectors.thm("FORALL_LIFT"), @vectors.thm("LIFT_DROP")]))
  let t3237 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @topology.thm("CENTRE_IN_BALL")]))
  let t3236 = @tactics.match_mp_tac(@topology.thm("CONNECTED_COMPONENT_REFL"))
  let t3235 = @simp.expand_tac("c")
  let t3239 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t3235), t3236), t3237), t3238])
  let t3234 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3229 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)")
  let t3230 = @list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(0)"), t3229])
  let t3233 = @tactics.disch_then(fn(x3232 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3231 : @kernel.Thm) => @bool.specl(t3230, x3231))(x3232))
  })
  let t3223 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t3224 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("open_def"), @cart.thm("FORALL_PASTECART"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV")])), t3223)
  let t3222 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL")]))
  let t3221 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE"))
  let t3220 = @tactics.match_mp_tac(@paths.thm("OPEN_CONNECTED_COMPONENT"))
  let t3219 = @simp.expand_tac("c")
  let t3218 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUB"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("CONTINUOUS_ON_MUL"), @trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @topology.thm("LINEAR_CONTINUOUS_ON"), @topology.thm("OPEN_UNIV"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART"), @class.thm("ETA_AX")]))
  let t3225 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE")), t3218), t3219), t3220), t3221), t3222), t3224])
  let t3217 = @tactics.subgoal_then(@term_syntax.parse_term("open({(z : Cart[Real, Finite_sum[Unit, N]]) | IN(z, UNIV) && IN((a : Cart[Real, N]) - op_pct(drop(fstcart(z)), sndcart(z)), (c : (Cart[Real, N]) -> Bool))})"), x3214 => @tactics.mp_tac(x3214))
  let t3270 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool) == connected_component({(x : Cart[Real, N]) | IN(x, (s : (Cart[Real, N]) -> Bool)) && IN((f : (Cart[Real, N]) -> Cart[Real, N])(x), ball(((b : Cart[Real, N]), (e0 : Real))))}, (a : Cart[Real, N]))")), t3217), t3225), t3233), t3234), @tactics.ants_tac), t3239), t3240), t3247), t3248), t3249), t3269), @tactics.all_tac])
  let t3213 = @class.asm_cases_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])) == (b : Cart[Real, N])"))
  let t3209 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LMUL_EQ")]))
  let t3207 = @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / (y : Real) * (z : Real) < (t : Real)) == (x * z / y < t)"))
  let t3208 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ"), @vectors.norm_arith(@term_syntax.parse_term("real_of_num(0) < norm((h : Cart[Real, N])) + real_of_num(1)")), t3207]))
  let t3206 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RMUL"), @vectors.thm("NORM_POS_LE"), @calc_rat.real_arith(@term_syntax.parse_term("min((a : Real), (b : Real)) <= b"))]))
  let t3204 = @term_syntax.parse_term("(t : Real) / (norm((h : Cart[Real, N])) + real_of_num(1)) * norm(h)")
  let t3205 = @tactics.trans_tac(@realarith.thm("REAL_LET_TRANS"))(t3204)
  let t3202 = @vectors.norm_arith(@term_syntax.parse_term("real_of_num(0) < norm((h : Cart[Real, N])) + real_of_num(1)"))
  let t3203 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x")), @real.thm("REAL_LT_MIN"), @misc.thm("REAL_HALF"), @real.thm("REAL_LT_DIV"), t3202]))
  let t3210 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((a : Cart[Real, N]) - (x : Cart[Real, N]), a)) == norm(x)"))])), t3203), t3205), t3206), t3208), t3209), @calc_rat.real_arith_tac)
  let t3201 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @vectors.norm_arith(@term_syntax.parse_term("real_of_num(0) < norm((h : Cart[Real, N])) + real_of_num(1)"))]))
  let t3200 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_MIN"), @misc.thm("REAL_HALF"), @real.thm("REAL_MIN_LT")]))
  let t3199 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("NORM_0"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t3211 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t3199), t3200), t3201), @calc_rat.asm_real_arith_tac), t3210])
  let t3198 = @tactics.exists_tac(@term_syntax.parse_term("(a : Cart[Real, N]) - op_pct(min((t0 : Real) / real_of_num(2), (t : Real) / (norm((h : Cart[Real, N])) + real_of_num(1))), h)"))
  let t3197 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t3196 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSURE_APPROACHABLE")]))
  let t3193 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)")
  let t3194 = @term_syntax.parse_term("(t0 : Real)")
  let t3195 = @term_syntax.parse_term("(l : Real)")
  let t3212 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(h : Cart[Real, N])"), t3195, t3194, t3193])), @tactics.strip_tac), t3196), t3197), @tactics.disch_tac), t3198), @tactics.conj_tac), t3211), @tactics.all_tac])
  let t3192 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ a : _, ∀ b : _, ∀ c : _, ∀ d : _, (Q : (_, _, _, _) -> Bool)(a, b, c, d) → (P : (_, _, _, _) -> Bool)(a, b, c, d)) && (∃ a : _, ∃ b : _, ∃ c : _, ∃ d : _, Q(a, b, c, d)) → (∃ a : _, ∃ b : _, ∃ c : _, ∃ d : _, P(a, b, c, d) && Q(a, b, c, d))")))
  let t3191 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3520 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(e0 : Real)")), t3191), t3192), @tactics.conj_tac), t3212), t3213), t3270), t3271), t3275), t3295), t3299), t3302), t3303), t3307), t3314), t3315), t3316), t3320), t3332), t3336), t3342), t3350), t3351), t3352), t3353), t3357), t3408), t3412), t3413), t3414), t3421), t3428), t3429), t3438), t3439), t3440), t3441), t3442), t3443), t3446), t3452), t3453), @tactics.conj_tac), t3456), t3457), t3458), t3459), t3460), t3461), t3462), t3463), t3464), t3466), t3467), t3468), t3483), t3484), t3486), @tactics.conj_tac), t3488), t3495), t3496), @tactics.ants_tac), t3503), t3504), t3505), t3506), t3507), t3508), t3509), t3510), t3512), @tactics.conj_tac), t3519), @tactics.all_tac])
  let t3190 = @tactics.subgoal_then(@term_syntax.parse_term("∀ e : Real, ∀ a : Cart[Real, N], ∀ b : Cart[Real, N], real_of_num(0) < e && IN(a, (s : (Cart[Real, N]) -> Bool)) && norm((f : (Cart[Real, N]) -> Cart[Real, N])(a) - b) <= e → (∃ h : Cart[Real, N], ∃ l : Real, ∃ t0 : Real, ∃ c : (Cart[Real, N]) -> Bool, IN(a, closure(c)) && (g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(a, f(a) - b) == h && IN(c, components({(x : Cart[Real, N]) | IN(x, s) && IN(f(x), ball((b, e)))})) && real_of_num(0) < l && real_of_num(0) < t0 && (∀ u : Cart[Real, N], ∀ t : Real, norm(u - h) <= l && real_of_num(0) < t && t < t0 → IN(a - op_pct(t, u), c)))"), x3187 => @tactics.label_tac("L7", x3187))
  let t3184 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @topology.thm("CLOSURE_SUBSET")]))
  let t3183 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_OPEN_MAP"))
  let t3182 = @simp.asm_simp_tac(@list.List([@topology.thm("INTERIOR_OPEN")]))
  let t3181 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_SUBSET")])), @tactics.all_tac])
  let t3180 = @simp.asm_rewrite_tac(@list.List([]))
  let t3179 = @tactics.match_mp_tac(@topology.thm("FRONTIER_OPEN_MAP_IMAGE_SUBSET"))
  let t3176 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("INTER((v : (_) -> Bool), (s : (_) -> Bool)) == {} → SUBSET((t : (_) -> Bool), s) → INTER(v, t) == {}")))
  let t3178 = @tactics.first_x_assum(fn(x3177 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t3176(x3177))
  })
  let t3175 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t3174 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t3172 = @term_syntax.parse_term("IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (u : (Cart[Real, N]) -> Bool))")
  let t3173 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : (Cart[Real, N]) -> Bool)"), t3172]), @topology.thm("CONNECTED_INTER_FRONTIER")))
  let t3171 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(p : Bool) → false) → p")))
  let t3185 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3171), @tactics.disch_tac), t3173), t3174), @tactics.conj_tac), t3175), t3178), t3179), t3180), @tactics.conj_tac), t3181), t3182), t3183), t3184), @tactics.all_tac])
  let t3170 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : (Cart[Real, N]) -> Bool, ∀ v : (Cart[Real, N]) -> Bool, bounded(u) && open(u) && SUBSET(closure(u), (s : (Cart[Real, N]) -> Bool)) && open(v) && connected(v) && !(INTER(v, IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), u)) == {}) && INTER(v, IMAGE(f, frontier(u))) == {} → SUBSET(v, IMAGE(f, u))"), x3167 => @tactics.label_tac("L3", x3167))
  let t3164 = @meson.asm_meson_tac(@list.List([thm_store.get("differentiable")]))
  let t3163 = @simp.asm_simp_tac(@list.List([thm_store.get("DIFFERENTIABLE_ON_EQ_DIFFERENTIABLE_AT")]))
  let t3165 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_ON")), t3163), t3164), @tactics.all_tac])
  let t3162 = @tactics.subgoal_then(@term_syntax.parse_term("continuous_on((f : (Cart[Real, N]) -> Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"), x3159 => @tactics.assume_tac(x3159))
  let t3154 = @meson.asm_meson_tac(@list.List([thm_store.get("differentiable")]))
  let t3153 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t3152 = @simp.asm_simp_tac(@list.List([thm_store.get("DIFFERENTIABLE_ON_EQ_DIFFERENTIABLE_AT")]))
  let t3151 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_ON"))
  let t3148 = @simp.asm_simp_tac(@list.List([]))
  let t3146 = @term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)")
  let t3147 = @tactics.map_every(x3143 => @tactics.exists_tac(x3143), @list.List([@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))"), t3146]))
  let t3142 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_INVERSE_STRONG"))
  let t3149 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])")), @tactics.disch_tac), t3142), t3147), t3148)
  let t3150 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t3149])
  let t3155 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) && ((r : Bool) → (q : Bool))) && r → p && q && r")))), @tactics.conj_tac), t3150), t3151), t3152), t3153), t3154)
  let t3139 = @simp.asm_simp_tac(@list.List([@sets.thm("SUBSET"), @topology.thm("INTERIOR_OPEN")]))
  let t3140 = @tactics.then_tac(@tactics.disch_then(@tactics.match_mp_tac), t3139)
  let t3138 = @meson.asm_meson_tac(@list.List([thm_store.get("differentiable")]))
  let t3137 = @simp.asm_simp_tac(@list.List([thm_store.get("DIFFERENTIABLE_ON_EQ_DIFFERENTIABLE_AT")]))
  let t3141 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_ON")), t3137), t3138), t3140])
  let t3136 = @simp.asm_simp_tac(@list.List([]))
  let t3131 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t3132 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t3133 = @term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))")
  let t3134 = @term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))")
  let t3135 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t3134, t3133, t3132, t3131]), thm_store.get("SUSSMANN_OPEN_MAPPING")))
  let t3130 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t3129 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t3156 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("SUBSET_INTERIOR_EQ"))])), t3129), t3130), @tactics.disch_tac), t3135), t3136), @tactics.ants_tac), t3141), t3155])
  let t3128 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t3127 = @simp.asm_simp_tac(@list.List([@sets.thm("FUN_IN_IMAGE"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t3126 = @simp.asm_simp_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @trivia.thm("o_THM"), @sets.thm("SUBSET"), @topology.thm("HOMEOMORPHISM")]))
  let t3125 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")])))
  let t3124 = @tactics.exists_tac(@term_syntax.parse_term("o((g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]), (g : (Cart[Real, N]) -> Cart[Real, N]))"))
  let t3123 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (t : (Cart[Real, N]) -> Bool))"))
  let t3122 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"))
  let t3121 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3120 = @simp.gen_rewrite_tac(fn(x3117 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3118 = @equal.rand_conv(x3117)
    fn(x3119 : @kernel.Term) -> @kernel.Thm raise {
      s3118(x3119)
    }
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t3116 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x3110 => @tactics.assume_tac(x3110), x3113 => @tactics.mp_tac(x3113))))
  let t3109 = @simp.rewrite_tac(@list.List([@sets.thm("INJECTIVE_ON_LEFT_INVERSE")]))
  let t3108 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"))
  let t3107 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3106 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("OPEN_INTER"), @sets.thm("IN_INTER")])), @tactics.all_tac])
  let t3104 = @drule.match_mp(@meson.meson(@list.List([@sets.thm("INTER_SUBSET")]), @term_syntax.parse_term("(∃ t : (_) -> Bool, (P : ((_) -> Bool) -> Bool)(t)) → (∀ s : (_) -> Bool, (∀ t : (_) -> Bool, P(t) → P(INTER(s, t))) → (∃ t : (_) -> Bool, SUBSET(t, s) && P(t)))")))
  let t3101 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t3157 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(fn(x3105 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3103 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x3102 : @kernel.Thm) => @bool.spec(t3101, x3102))(x3103))
    })(t3104(x3105))
  }), @tactics.ants_tac), t3106), t3107), t3108), t3109), t3116), t3120), t3121), t3122), @tactics.disch_tac), t3123), t3124), t3125), t3126), t3127), t3128), @tactics.conj_tac), t3156)
  let t3096 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t3097 = @tactics.spec_tac(@term_syntax.parse_term("(a : Cart[Real, N])"), t3096)
  let t3158 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("IN((a : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))")), t3097), t3157])
  let t3095 = @tactics.subgoal_then(@term_syntax.parse_term("∃ u : (Cart[Real, N]) -> Bool, open(u) && IN((a : Cart[Real, N]), u) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, u) && IN(y, u) && (f : (Cart[Real, N]) -> Cart[Real, N])(x) == f(y) → x == y)"), x3092 => @tactics.mp_tac(x3092))
  let t3091 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3090 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t3089 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) && (r : Bool)) == ((p → q) && (p → r))"))]))
  let t3088 = @tactics.x_gen_tac(@term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t3087 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @class.thm("SKOLEM_THM")]))
  let t3085 = @simp.gen_rewrite_tac(fn(x3084 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3078 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3079 = @equal.land_conv(x3078)
      fn(x3080 : @kernel.Term) -> @kernel.Thm raise {
        s3079(x3080)
      }
    })((fn(x3081 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3082 = @equal.once_depth_conv(x3081)
      fn(x3083 : @kernel.Term) -> @kernel.Thm raise {
        s3082(x3083)
      }
    })(x3084))
  }, @list.List([@class.thm("RIGHT_IMP_EXISTS_THM")]))
  let t3077 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative")]))
  let t3076 = @simp.rewrite_tac(@list.List([@determinants.thm("INVERTIBLE_DET_NZ")]))
  let t3071 = @drule.part_match(fn(x3070 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x3070))
  }, @vectors.thm("MATRIX_INVERTIBLE"))
  let t3086 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x3075 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3074 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3072 : @kernel.Term) -> @tactics.Tactic raise {
        @tactics.mp_tac(t3071(x3072))
      })((fn(x3073 : @tactics.Goal) -> @kernel.Term {
        x3073.1
      })(x3074))
    })(x3075)(x3075)
  }), t3076), t3077), t3085])
  let t3066 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, (s : (Cart[Real, N]) -> Bool)) → (∃ g : (Cart[Real, N]) -> Cart[Real, N], linear(g) && o((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x), g) == I && o(g, f'(x)) == I)"), x3063 => @tactics.mp_tac(x3063))
  let t3062 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3061 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t4842 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) && (r : Bool)) == ((p → q) && (p → r))"))])), t3061), t3062), t3066), t3086), t3087), t3088), t3089), t3090), t3091), t3095), t3158), t3162), t3165), t3170), t3185), t3190), t3520), t3525), t3609), t3614), t3700), t3701), @tactics.disch_tac), t3708), @tactics.ants_tac), t3710), t3712), @tactics.strip_tac), t3713), t3717), t3733), t3734), t3757), t3758), t3759), t3761), @tactics.strip_tac), t3762), t3763), t3764), t3768), t3769), t3770), t3771), t3772), t3773), t3817), t3818), t3962), t3966), t3967), t3968), t3969), t3970), t3985), t3989), t4021), t4025), t4047), t4051), t4073), t4077), t4082), t4083), t4087), t4104), t4108), t4189), t4193), t4265), t4269), t4313), t4317), t4347), t4348), t4351), t4355), t4462), t4463), t4510), t4519), @tactics.ants_tac), t4521), t4522), t4526), @tactics.strip_tac), t4530), t4538), t4539), t4549), t4550), t4575), t4579), t4580), t4584), t4604), t4609), t4744), t4752), t4753), t4761), t4771), t4772), t4773), t4779), t4780), t4781), t4782), t4783), t4784), t4785), t4786), t4787), t4788), t4789), t4790), t4791), t4798), t4799), t4805), t4813), t4814), t4821), @tactics.ants_tac), t4822), t4823), t4824), t4825), t4827), t4828), t4829), t4830), t4831), t4832), t4833), t4840), t4841)
  thm_store.set("INVERSE_FUNCTION_THEOREM", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ a : Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, open(s) && IN(a, s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), at(x)) && !(det(matrix(f'(x))) == real_of_num(0))) → (∃ t : (Cart[Real, N]) -> Bool, ∃ u : (Cart[Real, N]) -> Bool, ∃ g : (Cart[Real, N]) -> Cart[Real, N], ∃ g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], open(t) && IN(a, t) && SUBSET(t, s) && open(u) && IN(f(a), u) && homeomorphism((t, u), (f, g)) && (∀ x : Cart[Real, N], IN(x, t) → has_derivative(f, f'(x), at(x)) && o(f'(x), g'(f(x))) == I && o(g'(f(x)), f'(x)) == I) && (∀ y : Cart[Real, N], IN(y, u) → has_derivative(g, g'(y), at(y)) && o(f'(g(y)), g'(y)) == I && o(g'(y), f'(g(y))) == I))"), t4842))
}

///|
/// JACOBIAN_SIGN_INVARIANCE
fn step_159() -> Unit raise {
  let t5372 = @simp.simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_WITHIN"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t5371 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @class.thm("ETA_AX")]))
  let t5370 = @tactics.try_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_LIFT_POW")))
  let t5369 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_CMUL"))
  let t5368 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_SUB"))
  let t5367 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_SUB"), @vectors.thm("LIFT_CMUL")]))
  let t5366 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t5365 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @vectors.thm("DROP_VEC"), @equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("LIFT_DROP")]))
  let t5364 = @tactics.match_mp_tac(@topology.thm("LIM_CONTINUOUS_SELF_WITHIN"))
  let t5363 = @tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.real_arith_tac, @tactics.all_tac]))
  let t5362 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t5361 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t5360 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t5359 = @simp.simp_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (x : Real) → inv(x) * (real_of_num(3) * pow(x, 2) - real_of_num(2) * pow(x, 3)) == real_of_num(3) * x - real_of_num(2) * pow(x, 2)"))]))
  let t5358 = @simp.rewrite_tac(@list.List([@cart.thm("PASTECART_IN_PCROSS"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("DROP_VEC")]))
  let t5357 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_WITHIN"), @cart.thm("FORALL_PASTECART"), @vectors.thm("LIFT_EQ")]))
  let t5356 = @tactics.exists_tac(@term_syntax.parse_term("(y : Cart[Real, Finite_sum[Unit, N]]) => lift(real_of_num(3) * drop(fstcart(y)) - real_of_num(2) * pow(drop(fstcart(y)), 2))"))
  let t5355 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_EVENTUALLY"))
  let t5354 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_VMUL"))
  let t5352 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t5348 = @simp.simp_tac(@list.List([@vectors.thm("LINEAR_FSTCART"), @topology.thm("LINEAR_CONTINUOUS_WITHIN")]))
  let t5347 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_LIFT_NORM_COMPOSE"))
  let t5346 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @vectors.thm("NORM_0"), @vectors.thm("LIFT_NUM")]))
  let t5345 = @tactics.match_mp_tac(@topology.thm("LIM_CONTINUOUS_SELF_WITHIN"))
  let t5344 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_CMUL"))
  let t5349 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")])), t5344), t5345), t5346), t5347), t5348)
  let t5343 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_1"), @realax.thm("REAL_MUL_SYM"), @realax.thm("REAL_LE_REFL")]))
  let t5342 = @simp.simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @realarith.thm("REAL_MUL_RID"), @vectors.thm("NORM_EQ_0")]))
  let t5341 = @simp.rewrite_tac(@list.List([@cart.thm("SNDCART_PASTECART"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t5340 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t5339 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DELETE"), @sets.thm("IN_UNIV"), @cart.thm("FSTCART_PASTECART")]))
  let t5338 = @simp.rewrite_tac(@list.List([@cart.thm("FORALL_IN_PCROSS"), @sets.thm("IN_INTER"), @theorems.thm("IMP_CONJ")]))
  let t5337 = @simp.asm_rewrite_tac(@list.List([@cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_DELETE"), @sets.thm("IN_UNIV")]))
  let t5336 = @simp.simp_tac(@list.List([@topology.thm("OPEN_PCROSS"), @topology.thm("OPEN_UNIV"), @topology.thm("OPEN_DELETE")]))
  let t5335 = @tactics.exists_tac(@term_syntax.parse_term("(PCROSS : ((Cart[Real, Unit]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, Finite_sum[Unit, N]]) -> Bool)(UNIV, (DELETE : ((Cart[Real, N]) -> Bool, Cart[Real, N], Cart[Real, N]) -> Bool)((UNIV : (Cart[Real, N]) -> Bool), (vec : (Num) -> Cart[Real, N])(0)))"))
  let t5350 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_WITHIN_TOPOLOGICAL")])), t5335), t5336), t5337), t5338), t5339), t5340), t5341), t5342), t5343), t5349])
  let t5334 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_NEG")]))
  let t5333 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, Finite_sum[Unit, N]]) => abs((r : Real)) * norm(fstcart(x))"))
  let t5332 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_COMPARISON"))
  let t5331 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(real_of_num(1) - (a : Real) - real_of_num(1), (x : Cart[Real, N])) == -op_pct(a, x)"))]))
  let t5351 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct((a : Real) * ((x : Real) * (y : Real)), (z : Cart[Real, N])) - op_pct(x * y, z) == op_pct(a - real_of_num(1), op_pct(x, op_pct(y, z)))"))])), t5331), t5332), t5333), t5334), @tactics.conj_tac), t5350), @tactics.all_tac])
  let t5330 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_ADD"))
  let t5353 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (b : Cart[Real, N]) - (c : Cart[Real, N]) == b - c + a"))])), t5330), @tactics.conj_tac), t5351), t5352])
  let t5326 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t5323 = @calc_rat.real_field(@term_syntax.parse_term("!((y : Real) == real_of_num(0)) → inv(y) * (real_of_num(3) * pow(y, 2) - real_of_num(2) * pow(y, 3)) == y * (real_of_num(3) - real_of_num(2) * y)"))
  let t5324 = @calc_rat.real_field(@term_syntax.parse_term("!((y : Real) == real_of_num(0)) → inv(y) * (y * (z : Real)) == z"))
  let t5327 = @tactics.then_tac(@simp.simp_tac(@list.List([@meson.meson(@list.List([@vectors.thm("DROP_EQ"), @vectors.thm("DROP_VEC")]), @term_syntax.parse_term("(drop((x : Cart[Real, Unit])) == real_of_num(0)) == (x == vec(0))")), t5324, t5323])), t5326)
  let t5328 = @list.List([@simp.simp_tac(@list.List([@cart.thm("FORALL_IN_PCROSS"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("DROP_VEC"), @real.thm("REAL_LT_IMP_NZ"), @cart.thm("FSTCART_PASTECART")])), t5327])
  let t5329 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ z : Cart[Real, Finite_sum[Unit, N]], IN(z, PCROSS(interval((vec(0), vec(1))), DELETE(UNIV, vec(0)))) → !(drop(fstcart(z)) == real_of_num(0))"), x5320 => @tactics.mp_tac(x5320)), t5328)
  let t5319 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_LDISTRIB"), @vectors.thm("VECTOR_MUL_ASSOC"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t5318 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_ASSOC")), @vectors.thm("VECTOR_ADD_SUB")]))
  let t5317 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t5316 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LID"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t5315 = @tactics.first_assum(fn(x5313 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_5 = x5313
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@vectors.thm("LINEAR_CMUL"))(th_5)]))
  })
  let t5312 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t5311 = @tactics.match_mp_tac(@topology.thm("LIM_SUB"))
  let t5307 = @simp.asm_rewrite_tac(@list.List([@cart.thm("SNDCART_PASTECART"), @vectors.thm("NORM_EQ_0")]))
  let t5306 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_LIFT_NORM_COMPOSE"), @vectors.thm("LINEAR_SNDCART"), @topology.thm("LINEAR_CONTINUOUS_WITHIN")]))
  let t5305 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@topology.thm("CONTINUOUS_AT_WITHIN_INV")))
  let t5304 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LINEAR_SNDCART"), @topology.thm("LINEAR_CONTINUOUS_WITHIN")]))
  let t5303 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_MUL"))
  let t5302 = @simp.rewrite_tac(@list.List([@cart.thm("SNDCART_PASTECART")]))
  let t5301 = @tactics.match_mp_tac(@topology.thm("LIM_CONTINUOUS_SELF_WITHIN"))
  let t5300 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("LIM_NULL"))]))
  let t5299 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_CMUL"))
  let t5298 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_NULL_NEG"), @equal.gsym(@vectors.thm("VECTOR_SUB_LDISTRIB"))]))
  let t5297 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) - (x : Cart[Real, N]) - (a - (y : Cart[Real, N])) == -(x - y)"))]))
  let t5291 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("LIM_TRANSFORM")))
  let t5293 = @tactics.first_x_assum(fn(x5292 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t5291(x5292))
  })
  let t5290 = @simp.rewrite_tac(@list.List([]))
  let t5289 = @simp.once_rewrite_tac(@list.List([@topology.thm("LIM_NULL")]))
  let t5288 = @simp.asm_rewrite_tac(@list.List([]))
  let t5287 = @tactics.match_mp_tac(@topology.thm("LIM_LINEAR"))
  let t5286 = @tactics.first_assum(fn(x5284 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x5284
    @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@vectors.thm("LINEAR_CMUL"))(th_4))]))
  })
  let t5283 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_NULL_NEG"), @equal.gsym(@topology.thm("LIM_NULL"))]))
  let t5282 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct((c : Real), (x : Cart[Real, N]) - (y : Cart[Real, N]) - (z : Cart[Real, N])) - (op_pct(c, x - y) - (d : Cart[Real, N])) == -(op_pct(c, z) - d)"))]))
  let t5281 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIM_TRANSFORM")))
  let t5280 = @simp.gen_rewrite_tac(fn(x5277 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5278 = @equal.rand_conv(x5277)
    fn(x5279 : @kernel.Term) -> @kernel.Thm raise {
      s5278(x5279)
    }
  }, @list.List([@topology.thm("LIM_NULL")]))
  let t5275 = @equal.gsym(@topology.thm("LIM_NULL_NORM"))
  let t5276 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_MUL")), t5275]))
  let t5274 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_1"), @equal.gsym(@real.thm("REAL_ABS_INV"))]))
  let t5273 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t5294 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x5270 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5271 = @equal.land_conv(x5270)
    fn(x5272 : @kernel.Term) -> @kernel.Thm raise {
      s5271(x5272)
    }
  }, @list.List([@topology.thm("LIM_NULL_NORM")])), t5273), t5274), t5276), t5280), t5281), t5282), t5283), t5286), t5287), t5288), t5289), t5290), t5293)
  let t5267 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_EQ_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t5266 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((y : Real) == real_of_num(0)) → (x : Real) * y * inv(y) == x")))
  let t5265 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_1"))]))
  let t5264 = @list.List([@tactics.all_tac, @tactics.conv_tac(@vectors.vector_arith)])
  let t5263 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC")]))
  let t5268 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")])), t5263), @tactics.binop_tac), t5264), t5265), t5266), t5267)
  let t5262 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO")]))
  let t5261 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("VECTOR_ADD_RID")]))
  let t5258 = @drule.match_mp(@vectors.thm("LINEAR_0"))
  let t5260 = @tactics.first_assum(fn(x5259 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(t5258(x5259))
  })
  let t5269 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL")])), t5260), t5261), t5262), t5268])
  let t5254 = @simp.asm_rewrite_tac(@list.List([]))
  let t5253 = @class.asm_cases_tac(@term_syntax.parse_term("(g : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N])((y : Cart[Real, Finite_sum[Unit, N]])) == (a : Cart[Real, N])"))
  let t5252 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, Finite_sum[Unit, N]])"))
  let t5295 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@metric.thm("ALWAYS_EVENTUALLY")), t5252), t5253), t5254), t5269), t5294])
  let t5251 = @simp.rewrite_tac(@list.List([]))
  let t5248 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("LIM_TRANSFORM_EVENTUALLY")))
  let t5245 = @term_syntax.parse_term("(y : Cart[Real, Finite_sum[Unit, N]]) => op_pct(inv(norm(fstcart(y))), (f : (Cart[Real, N]) -> Cart[Real, N])((g : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N])(y)) - f((a : Cart[Real, N])) - (f' : (Cart[Real, N]) -> Cart[Real, N])(g(y) - a))")
  let t5250 = @tactics.disch_then(fn(x5249 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5247 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x5246 : @kernel.Thm) => @bool.spec(t5245, x5246))(x5247))
    })(t5248(x5249))
  })
  let t5241 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO")]))
  let t5238 = @drule.match_mp(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@topology.thm("LIM_MUL")))
  let t5240 = @tactics.disch_then(fn(x5239 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t5238(x5239))
  })
  let t5234 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t5231 = @drule.match_mp(@topology.thm("LIM_NORM"))
  let t5233 = @tactics.disch_then(fn(x5232 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t5231(x5232))
  })
  let t5296 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("LIM_NULL"))])), t5233), t5234), t5240), t5241), t5250), t5251), @tactics.ants_tac), t5295)])
  let t5227 = @simp.rewrite_tac(@list.List([]))
  let t5225 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("LIM_TRANSFORM")))
  let t5222 = @term_syntax.parse_term("(y : Cart[Real, Finite_sum[Unit, N]]) => op_pct(inv(drop(fstcart(y))), (g : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N])(y) - (a : Cart[Real, N])) - op_pct((c : Real), op_pct(inv(norm((x : Cart[Real, N]))), x))")
  let t5308 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x5226 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5224 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x5223 : @kernel.Thm) => @bool.spec(t5222, x5223))(x5224))
    })(t5225(x5226))
  }), t5227), @tactics.ants_tac), t5296), t5297), t5298), t5299), t5300), t5301), t5302), t5303), t5304), t5305), t5306), t5307)
  let t5212 = @simp.simp_tac(@list.List([@vectors.thm("LINEAR_FSTCART"), @topology.thm("LINEAR_CONTINUOUS_WITHIN")]))
  let t5211 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_LIFT_NORM_COMPOSE"))
  let t5210 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @vectors.thm("NORM_0"), @vectors.thm("LIFT_NUM")]))
  let t5209 = @tactics.match_mp_tac(@topology.thm("LIM_CONTINUOUS_SELF_WITHIN"))
  let t5208 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_CMUL"))
  let t5213 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")])), t5208), t5209), t5210), t5211), t5212)
  let t5207 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_1"), @realax.thm("REAL_MUL_SYM"), @realax.thm("REAL_LE_REFL")]))
  let t5206 = @simp.simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @realarith.thm("REAL_MUL_RID"), @vectors.thm("NORM_EQ_0")]))
  let t5205 = @simp.rewrite_tac(@list.List([@cart.thm("SNDCART_PASTECART"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t5204 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t5203 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DELETE"), @sets.thm("IN_UNIV"), @cart.thm("FSTCART_PASTECART")]))
  let t5202 = @simp.rewrite_tac(@list.List([@cart.thm("FORALL_IN_PCROSS"), @sets.thm("IN_INTER"), @theorems.thm("IMP_CONJ")]))
  let t5201 = @simp.asm_rewrite_tac(@list.List([@cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_DELETE"), @sets.thm("IN_UNIV")]))
  let t5200 = @simp.simp_tac(@list.List([@topology.thm("OPEN_PCROSS"), @topology.thm("OPEN_UNIV"), @topology.thm("OPEN_DELETE")]))
  let t5199 = @tactics.exists_tac(@term_syntax.parse_term("(PCROSS : ((Cart[Real, Unit]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, Finite_sum[Unit, N]]) -> Bool)(UNIV, (DELETE : ((Cart[Real, N]) -> Bool, Cart[Real, N], Cart[Real, N]) -> Bool)((UNIV : (Cart[Real, N]) -> Bool), (vec : (Num) -> Cart[Real, N])(0)))"))
  let t5214 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_WITHIN_TOPOLOGICAL")])), t5199), t5200), t5201), t5202), t5203), t5204), t5205), t5206), t5207), t5213])
  let t5198 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_NEG")]))
  let t5197 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, Finite_sum[Unit, N]]) => abs((c : Real)) * norm(fstcart(x))"))
  let t5215 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("LIM_NULL_COMPARISON")), t5197), t5198), @tactics.conj_tac), t5214)
  let t5196 = @tactics.conv_tac(@vectors.vector_arith)
  let t5195 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5194 = @simp.simp_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @real.thm("REAL_MUL_RINV"), @real.thm("REAL_LT_IMP_NZ")]))
  let t5193 = @simp.rewrite_tac(@list.List([@cart.thm("FORALL_IN_PCROSS"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("DROP_VEC"), @theorems.thm("IMP_CONJ")]))
  let t5192 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t5191 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t5190 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_WITHIN")]))
  let t5189 = @tactics.match_mp_tac(@topology.thm("LIM_EVENTUALLY"))
  let t5216 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("LIM_NULL_SUB")), @tactics.conj_tac), t5189), t5190), t5191), t5192), t5193), t5194), t5195), t5196), t5215])
  let t5188 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_ADD"))
  let t5187 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(g' : Cart[Real, N]) - (a' : Cart[Real, N]) - (n : Cart[Real, N]) - ((g : Cart[Real, N]) - (a : Cart[Real, N])) == g' - g - (a' - a) + -n"))]))
  let t5186 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_LDISTRIB"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t5217 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIM_TRANSFORM"))), t5186), t5187), t5188), @tactics.conj_tac), t5216)
  let t5185 = @simp.simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_WITHIN"), @vectors.thm("LINEAR_FSTCART")]))
  let t5184 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @class.thm("ETA_AX")]))
  let t5218 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("LIM_CONTINUOUS_SELF_WITHIN")), t5184), t5185), t5217])
  let t5183 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @trivia.thm("o_DEF"), @vectors.thm("LIFT_NUM"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("LIFT_DROP")]))
  let t5180 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("LIM_MUL")))
  let t5176 = @term_syntax.parse_term("real_of_num(0)")
  let t5177 = @list.List([@term_syntax.parse_term("(y : Cart[Real, Finite_sum[Unit, N]]) => drop(fstcart(y))"), t5176])
  let t5182 = @tactics.first_assum(fn(x5181 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5179 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x5178 : @kernel.Thm) => @bool.ispecl(t5177, x5178))(x5179))
    })(t5180(x5181))
  })
  let t5309 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@topology.thm("LIM_NULL")])), t5182), t5183), @tactics.ants_tac), t5218), t5308])
  let t5172 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), @metric.thm("EVENTUALLY_TRUE")]))
  let t5171 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("VECTOR_ADD_RID")]))
  let t5168 = @drule.match_mp(@vectors.thm("LINEAR_0"))
  let t5170 = @tactics.first_assum(fn(x5169 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(t5168(x5169))
  })
  let t5164 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL")]))
  let t5163 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF")]))
  let t5162 = @tactics.disch_then(fn(x5160 : @kernel.Thm) -> @tactics.Tactic {
    let th_3 = x5160
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th_3))
  })
  let t5156 = @simp.rewrite_rule(@list.List([@theorems.thm("CONJ_ASSOC")]))(@topology.thm("LIM_COMPOSE_AT"))
  let t5157 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(t5156))
  let t5152 = @term_syntax.parse_term("(g : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N])")
  let t5153 = @list.List([@term_syntax.parse_term("(within : (Net[Cart[Real, Finite_sum[Unit, N]]], (Cart[Real, Finite_sum[Unit, N]]) -> Bool) -> Net[Cart[Real, Finite_sum[Unit, N]]])((at : (Cart[Real, Finite_sum[Unit, N]]) -> Net[Cart[Real, Finite_sum[Unit, N]]])((pastecart : (Cart[Real, Unit], Cart[Real, N]) -> Cart[Real, Finite_sum[Unit, N]])((vec : (Num) -> Cart[Real, Unit])(0), (x : Cart[Real, N]))), (PCROSS : ((Cart[Real, Unit]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, Finite_sum[Unit, N]]) -> Bool)((interval : ((Cart[Real, Unit], Cart[Real, Unit]), Cart[Real, Unit]) -> Bool)(((vec : (Num) -> Cart[Real, Unit])(0), (vec : (Num) -> Cart[Real, Unit])(1))), (DELETE : ((Cart[Real, N]) -> Bool, Cart[Real, N], Cart[Real, N]) -> Bool)((UNIV : (Cart[Real, N]) -> Bool), (vec : (Num) -> Cart[Real, N])(0))))"), t5152])
  let t5159 = @tactics.first_x_assum(fn(x5158 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5155 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x5154 : @kernel.Thm) => @bool.ispecl(t5153, x5154))(x5155))
    })(t5157(x5158))
  })
  let t5310 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5159), t5162), t5163), t5164), t5170), t5171), t5172), @tactics.ants_tac), t5309), @tactics.all_tac])
  let t5148 = @tactics.subgoal_then(@term_syntax.parse_term("∀ g : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N], ∀ c : Real, op_minus_minus_gt((y : Cart[Real, Finite_sum[Unit, N]]) => op_pct(inv(drop(fstcart(y))), g(y) - (a : Cart[Real, N])) - op_pct(c, op_pct(inv(norm(sndcart(y))), sndcart(y))), vec(0), within(at(pastecart(vec(0), (x : Cart[Real, N]))), PCROSS(interval((vec(0), vec(1))), DELETE(UNIV, vec(0))))) → op_minus_minus_gt((y : Cart[Real, Finite_sum[Unit, N]]) => op_pct(inv(drop(fstcart(y))), (f : (Cart[Real, N]) -> Cart[Real, N])(g(y)) - f(a)), op_pct(c, (f' : (Cart[Real, N]) -> Cart[Real, N])(op_pct(inv(norm(x)), x))), within(at(pastecart(vec(0), x)), PCROSS(interval((vec(0), vec(1))), DELETE(UNIV, vec(0)))))"), x5145 => @tactics.assume_tac(x5145))
  let t5144 = @simp.gen_rewrite_tac(fn(x5141 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5142 = @equal.land_conv(x5141)
    fn(x5143 : @kernel.Term) -> @kernel.Thm raise {
      s5142(x5143)
    }
  }, @list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) == op_pct(real_of_num(1), x) - op_pct(real_of_num(0), x)"))]))
  let t5140 = @tactics.disch_then(fn(x5138 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x5138
    @simp.once_rewrite_tac(@list.List([th_2]))
  })
  let t5137 = @tactics.mp_tac(@vectors.vector_arith(@term_syntax.parse_term("∀ k : Real, ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], op_pct(k, (f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]) + x + y)) - op_pct(k, f(a + x)) == op_pct(k, f(a + x + y) - f(a)) - op_pct(k, f(a + x) - f(a))")))
  let t5135 = @simp.simp_tac(@list.List([@vectors.thm("LIFT_SUB"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_SUB"), @topology.thm("CONTINUOUS_CONST"), @topology.thm("LINEAR_CONTINUOUS_WITHIN"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t5134 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t5133 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @vectors.thm("DROP_VEC")]))
  let t5132 = @tactics.match_mp_tac(@topology.thm("LIM_CONTINUOUS_SELF_WITHIN"))
  let t5130 = @tactics.match_mp_tac(@topology.thm("LIM_NORM"))
  let t5129 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t5128 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@topology.thm("LIM_INV")))
  let t5131 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subst1_tac(@equal.gsym(@real.thm("REAL_INV_1"))), t5128), t5129), t5130])
  let t5127 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t5126 = @tactics.match_mp_tac(@topology.thm("LIM_MUL"))
  let t5125 = @simp.gen_rewrite_tac(fn(x5122 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5123 = @equal.land_conv(x5122)
    fn(x5124 : @kernel.Term) -> @kernel.Thm raise {
      s5123(x5124)
    }
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_LID"))]))
  let t5121 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")]))
  let t5120 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t5119 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_CMUL"))]))
  let t5118 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL"), @trivia.thm("o_DEF")]))
  let t5117 = @tactics.match_mp_tac(@topology.thm("LIM_VMUL"))
  let t5136 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC")])), t5117), t5118), t5119), t5120), t5121), t5125), t5126), t5127), @tactics.conj_tac), t5131), t5132), t5133), t5134), t5135), @tactics.all_tac])
  let t5116 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_CMUL"), @realax.thm("real_div")]))
  let t5115 = @tactics.match_mp_tac(@topology.thm("LIM_MUL"))
  let t5113 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_EQ_0"), @calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && real_of_num(0) < (r : Real) → x / r * (r / x) == real_of_num(1)"))]))
  let t5112 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RCANCEL"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t5111 = @simp.gen_rewrite_tac(fn(x5108 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5109 = @equal.land_conv(x5108)
    fn(x5110 : @kernel.Term) -> @kernel.Thm raise {
      s5109(x5110)
    }
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_LID"))]))
  let t5114 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x5106 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x5106
    @simp.rewrite_tac(@list.List([@drule.match_mp(@vectors.thm("LINEAR_CMUL"))(th_1)]))
  }), t5111), t5112), t5113), @tactics.all_tac])
  let t5105 = @tactics.subgoal_then(@term_syntax.parse_term("(f' : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])) == op_pct(norm(x) / (r : Real), f'(op_pct(r / norm(x), x)))"), x5102 => @tactics.subst1_tac(x5102))
  let t5101 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct((a : Real) * (b : Real), (x : Cart[Real, N]) - (y : Cart[Real, N])) == op_pct(a, op_pct(b, x) - op_pct(b, y))"))]))
  let t5100 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) * ((x : Real) * ((y : Real) * (z : Real))) == n * (y * z) * x"))]))
  let t5099 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("LIM_NULL")), @realax.thm("real_div"), @real.thm("REAL_INV_MUL")]))
  let t5098 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5097 = @simp.rewrite_tac(@list.List([thm_store.get("has_derivative_at")]))
  let t5373 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  }), t5097), t5098), t5099), t5100), t5101), t5105), t5114), t5115), t5116), @tactics.conj_tac), t5136), t5137), t5140), t5144), t5148), t5310), t5311), @tactics.conj_tac), t5312), t5315), t5316), t5317), t5318), t5319), t5329), t5353), t5354), t5355), t5356), t5357), t5358), t5359), t5360), t5361), t5362), t5363), t5364), t5365), t5366), t5367), t5368), @tactics.conj_tac), t5369), t5370), t5371), t5372)
  let t5091 = @simp.asm_rewrite_tac(@list.List([]))
  let t5090 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_EQ")), @vectors.thm("LIFT_NUM"), @vectors.thm("LIFT_DROP")]))
  let t5089 = @simp.asm_rewrite_tac(@list.List([]))
  let t5088 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("DROP_VEC")])))
  let t5087 = @tactics.try_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N])")))
  let t5086 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t5085 = @simp.asm_rewrite_tac(@list.List([]))
  let t5084 = @tactics.exists_tac(@term_syntax.parse_term("ball(((a : Cart[Real, N]), real_of_num(2) * (r : Real)))"))
  let t5083 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("∀ s : (_) -> Bool, IN((x : _), s) && SUBSET(s, (t : (_) -> Bool)) → IN(x, t)")))
  let t5082 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t5081 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t5080 = @tactics.match_mp_tac(@meson.meson(@list.List([thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_AT"), thm_store.get("differentiable")]), @term_syntax.parse_term("∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], has_derivative((f : (Cart[Real, N]) -> Cart[Real, N]), f'((x : Cart[Real, N])), at(x)) && !(det(matrix(f'(x))) == real_of_num(0)) → continuous(f, at(x))")))
  let t5079 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t5078 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_WITHIN"))
  let t5076 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_EQ_0"), @cart.thm("SNDCART_PASTECART")]))
  let t5075 = @simp.simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_WITHIN"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t5074 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST"), @class.thm("ETA_AX")]))
  let t5073 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_SUB"), @vectors.thm("LIFT_CMUL"), @vectors.thm("LIFT_DROP")]))
  let t5071 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_SUB"))
  let t5070 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@topology.thm("CONTINUOUS_AT_WITHIN_INV")))
  let t5069 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_MUL"))
  let t5072 = @tactics.then_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ADD")), t5069), t5070), t5071), @tactics.conj_tac)
  let t5068 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_LIFT_NORM_COMPOSE"))
  let t5077 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_LIFT_POW")), t5068), t5072), t5073)), t5074), t5075), t5076), @tactics.all_tac]))
  let t5067 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_WITHIN_COMPOSE"))
  let t5066 = @simp.gen_rewrite_tac(fn(x5063 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5064 = @equal.land_conv(x5063)
    fn(x5065 : @kernel.Term) -> @kernel.Thm raise {
      s5064(x5065)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t5062 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_SUB"))
  let t5060 = @simp.simp_tac(@list.List([@class.thm("ETA_AX"), @topology.thm("CONTINUOUS_CONST"), @topology.thm("LINEAR_CONTINUOUS_WITHIN"), @vectors.thm("LINEAR_FSTCART"), @topology.thm("CONTINUOUS_SUB")]))
  let t5058 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @vectors.thm("LIFT_SUB")]))
  let t5059 = @tactics.repeat_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_MUL")), @tactics.conj_tac), t5058))
  let t5057 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL"), @vectors.thm("LIFT_SUB"), @vectors.thm("LIFT_DROP"), @realarith.thm("REAL_SUB_0")]))
  let t5056 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_EQ")), @vectors.thm("LIFT_DROP"), @vectors.thm("LIFT_NUM")]))
  let t5055 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_0")]))
  let t5054 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @cart.thm("FSTCART_PASTECART"), @real.thm("REAL_LT_IMP_NZ")]))
  let t5053 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@topology.thm("CONTINUOUS_AT_WITHIN_INV")))
  let t5052 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), @topology.thm("CONTINUOUS_LIFT_NORM_COMPOSE"), @vectors.thm("LINEAR_SNDCART"), @topology.thm("LINEAR_CONTINUOUS_WITHIN")]))
  let t5051 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_MUL"))
  let t5061 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div"), @vectors.thm("LIFT_CMUL")])), t5051), t5052), t5053), t5054), t5055), t5056), t5057), t5059), t5060), @tactics.all_tac])
  let t5050 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t5049 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_MUL"))
  let t5048 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t5047 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_SUB"))
  let t5046 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @vectors.thm("VECTOR_SUB_REFL")]))
  let t5092 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("LIM_CONTINUOUS_SELF_WITHIN")), t5046), t5047), t5048), t5049), t5050), @tactics.conj_tac), t5061), t5062), @tactics.conj_tac), t5066), t5067), t5077), t5078), t5079), t5080), t5081), t5082), t5083), t5084), t5085), t5086), t5087), t5088), t5089), t5090), t5091)
  let t5044 = @term_syntax.parse_term("!((x : Cart[Real, N]) == vec(0))")
  let t5045 = @tactics.map_every(x5041 => @tactics.undisch_tac(x5041), @list.List([@term_syntax.parse_term("real_of_num(0) < (r : Real)"), t5044]))
  let t5039 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t5040 = @tactics.spec_tac(@term_syntax.parse_term("(b : Cart[Real, N])"), t5039)
  let t5037 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t5038 = @tactics.spec_tac(@term_syntax.parse_term("(a : Cart[Real, N]) - (b : Cart[Real, N])"), t5037)
  let t5035 = @term_syntax.parse_term("(f' : (Cart[Real, N]) -> Cart[Real, N])")
  let t5036 = @tactics.spec_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((b : Cart[Real, N]))"), t5035)
  let t5034 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t5033 = @tactics.subgoal_then(@term_syntax.parse_term("has_derivative((f : (Cart[Real, N]) -> Cart[Real, N]), (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((b : Cart[Real, N])), at(b))"), x5030 => @tactics.mp_tac(x5030))
  let t5029 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + op_pct(real_of_num(1) - (x : Real), (b : Cart[Real, N]) - a) == b + op_pct(x, a - b)"))]))
  let t5028 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(3) * pow(real_of_num(1) - (t : Real), 2) - real_of_num(2) * pow(real_of_num(1) - t, 3) == real_of_num(1) - (real_of_num(3) * pow(t, 2) - real_of_num(2) * pow(t, 3))"))]))
  let t5027 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (x : Real)) * ((real_of_num(1) - (real_of_num(1) - x)) * (r : Real)) == x * ((real_of_num(1) - x) * r)"))]))
  let t5024 = @list.List([@meson.meson_tac(@list.List([@real.thm("REAL_LT_01")])), @tactics.all_tac])
  let t5023 = @simp.simp_tac(@list.List([@real.thm("REAL_LT_IMP_NE"), @realarith.thm("REAL_SUB_0"), @realarith.thm("REAL_SUB_LT"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (x : Real) < real_of_num(1)) == (real_of_num(0) < x)"))]))
  let t5025 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("DROP_SUB"), @vectors.thm("DROP_VEC"), @cart.thm("PASTECART_IN_PCROSS"), @cart.thm("PASTECART_INJ"), @topology.thm("IN_INTERVAL_1"), @equal.gsym(@vectors.thm("DROP_EQ")), @topology.thm("EVENTUALLY_WITHIN"), @cart.thm("FORALL_PASTECART"), @trivia.thm("o_DEF"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")])), t5023), @tactics.conj_tac), t5024)
  let t5022 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_SUB"), @topology.thm("CONTINUOUS_CONST"), @topology.thm("LINEAR_CONTINUOUS_WITHIN"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t5021 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_PASTECART"))
  let t5020 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @vectors.thm("VECTOR_SUB_REFL"), @cart.thm("SNDCART_PASTECART")]))
  let t5026 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("LIM_CONTINUOUS_SELF_WITHIN")), t5020), t5021), t5022), t5025])
  let t5019 = @simp.rewrite_tac(@list.List([]))
  let t5017 = @term_syntax.parse_term("(pastecart : (Cart[Real, Unit], Cart[Real, N]) -> Cart[Real, Finite_sum[Unit, N]])((vec : (Num) -> Cart[Real, Unit])(0), (x : Cart[Real, N]))")
  let t5018 = @tactics.map_every(x5014 => @tactics.exists_tac(x5014), @list.List([@term_syntax.parse_term("(PCROSS : ((Cart[Real, Unit]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, Finite_sum[Unit, N]]) -> Bool)(interval((vec(0), vec(1))), (DELETE : ((Cart[Real, N]) -> Bool, Cart[Real, N], Cart[Real, N]) -> Bool)((UNIV : (Cart[Real, N]) -> Bool), (vec : (Num) -> Cart[Real, N])(0)))"), t5017]))
  let t5013 = @tactics.match_mp_tac(@topology.thm("LIM_COMPOSE_WITHIN"))
  let t5011 = @simp.rewrite_tac(@list.List([@trivia.thm("o_ASSOC")]))
  let t5010 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (x - (y : Cart[Real, N])) == y"))]))
  let t5009 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t5012 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @trivia.thm("I_DEF"), @class.thm("FUN_EQ_THM"), @cart.thm("FORALL_PASTECART")])), t5009), t5010), t5011])
  let t5008 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, N]]) => pastecart(vec(1) - fstcart(z), sndcart(z))"))
  let t5093 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([@trivia.thm("I_O_ID")]), @term_syntax.parse_term("∀ g : (_) -> _, o(g, g) == I && op_minus_minus_gt(o((f : (_) -> Cart[Real, _]), o(g, g)), (l : Cart[Real, _]), (net : Net[_])) → op_minus_minus_gt(f, l, net)"))), t5008), @tactics.conj_tac), t5012), t5013), t5018), t5019), @tactics.conj_tac), t5026), t5027), t5028), t5029), t5033), t5034), t5036), t5038), t5040), t5045), t5092])
  let t5007 = @simp.asm_rewrite_tac(@list.List([]))
  let t5094 = @tactics.thenl(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(t : Cart[Real, Unit]) == vec(1)")), t5007), t5093)
  let t5005 = @term_syntax.parse_term("!((x : Cart[Real, N]) == vec(0))")
  let t5006 = @tactics.map_every(x5002 => @tactics.undisch_tac(x5002), @list.List([@term_syntax.parse_term("real_of_num(0) < (r : Real)"), t5005]))
  let t5000 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t5001 = @tactics.spec_tac(@term_syntax.parse_term("(a : Cart[Real, N])"), t5000)
  let t4998 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t4999 = @tactics.spec_tac(@term_syntax.parse_term("(b : Cart[Real, N]) - (a : Cart[Real, N])"), t4998)
  let t4996 = @term_syntax.parse_term("(f' : (Cart[Real, N]) -> Cart[Real, N])")
  let t4997 = @tactics.spec_tac(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]))"), t4996)
  let t4995 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t5095 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("has_derivative((f : (Cart[Real, N]) -> Cart[Real, N]), (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])), at(a))"), x4992 => @tactics.mp_tac(x4992)), t4995), t4997), t4999), t5001), t5006), t5094])
  let t4991 = @simp.asm_rewrite_tac(@list.List([]))
  let t4990 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Cart[Real, Unit]) == vec(0)"))
  let t4989 = @simp.gen_rewrite_tac(fn(x4988 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4988
  }, @list.List([@topology.thm("LIM_NULL")]))
  let t4986 = @simp.simp_tac(@list.List([@cart.thm("PASTECART_IN_PCROSS"), @cart.thm("FSTCART_PASTECART"), @real.thm("REAL_LT_IMP_NE"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("DROP_VEC"), @equal.gsym(@vectors.thm("DROP_EQ"))]))
  let t4985 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01"), @cart.thm("FORALL_PASTECART")]))
  let t4987 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)")), t4985), t4986), @tactics.all_tac])
  let t4984 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_WITHIN"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t4983 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, N]]) => op_pct(norm(sndcart(z)) / (drop(fstcart(z)) * ((real_of_num(1) - drop(fstcart(z))) * (r : Real))), (f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]) + op_pct(real_of_num(3) * pow(drop(fstcart(z)), 2) - real_of_num(2) * pow(drop(fstcart(z)), 3), (b : Cart[Real, N]) - a) + op_pct(drop(fstcart(z)) * ((real_of_num(1) - drop(fstcart(z))) * r), op_pct(inv(norm(sndcart(z))), sndcart(z)))) - f(a + op_pct(real_of_num(3) * pow(drop(fstcart(z)), 2) - real_of_num(2) * pow(drop(fstcart(z)), 3), b - a)))"))
  let t4982 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_EVENTUALLY"))
  let t4981 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DELETE"), @sets.thm("IN_UNIV")]))
  let t4979 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t4980 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : Cart[Real, Unit])"), t4979]))
  let t4978 = @simp.rewrite_tac(@list.List([@cart.thm("FORALL_PASTECART"), @cart.thm("PASTECART_IN_PCROSS")]))
  let t4977 = @list.List([@simp.rewrite_tac(@list.List([@topology.thm("CLOSURE_PCROSS"), @topology.thm("CLOSURE_INTERVAL"), @topology.thm("UNIT_INTERVAL_NONEMPTY"), @cart.thm("SUBSET_PCROSS"), @sets.thm("SUBSET_REFL"), @topology.thm("CLOSURE_SUBSET")])), @tactics.all_tac])
  let t4976 = @tactics.exists_tac(@term_syntax.parse_term("(PCROSS : ((Cart[Real, Unit]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, Finite_sum[Unit, N]]) -> Bool)(interval((vec(0), vec(1))), (DELETE : ((Cart[Real, N]) -> Bool, Cart[Real, N], Cart[Real, N]) -> Bool)((UNIV : (Cart[Real, N]) -> Bool), (vec : (Num) -> Cart[Real, N])(0)))"))
  let t4975 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_INTERMEDIATE_CLOSURE"))
  let t4973 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_INV_EQ_0"), @vectors.thm("NORM_EQ_0"), @realarith.thm("REAL_ENTIRE")]))
  let t4972 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) + (y : Cart[Real, N]) == x) == (y == vec(0))"))]))
  let t4970 = @tactics.disch_then(x4967 => @tactics.subst1_tac(x4967))
  let t4966 = @meson.asm_meson_tac(@list.List([]))
  let t4971 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.first_x_assum(@tactics.match_mp_tac)), t4966), t4970])
  let t4965 = @tactics.first_x_assum(fn(x4953 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4953
    let t4959 = @drule.part_match(fn(x4958 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@kernel.rand(x4958))
    }, th)
    fn(x4964 : @tactics.Goal) -> @tactics.Goalstate raise {
      (fn(x4963 : @tactics.Goal) -> @tactics.Tactic raise {
        (fn(x4961 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x4960 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t4959(x4960))
          })(@kernel.rand(x4961))
        })((fn(x4962 : @tactics.Goal) -> @kernel.Term {
          x4962.1
        })(x4963))
      })(x4964)(x4964)
    }
  })
  let t4952 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_EQ_0"), @real.thm("REAL_LT_IMP_NZ"), @realarith.thm("REAL_SUB_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t4951 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_DIV_EQ_0"), @realarith.thm("REAL_ENTIRE")]))
  let t4949 = @meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_0")]))
  let t4948 = @simp.simp_tac(@list.List([@theorems.thm("IMP_CONJ"), @vectors.thm("MATRIX_INVERTIBLE"), @class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))
  let t4947 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("has_derivative"), @sets.thm("SUBSET"), @determinants.thm("INVERTIBLE_DET_NZ")])), @tactics.all_tac])
  let t4950 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("linear((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((b : Cart[Real, N]))) && invertible(matrix(f'(b)))"), x4944 => @tactics.mp_tac(x4944)), t4947), t4948), t4949), @tactics.all_tac])
  let t4943 = @simp.asm_rewrite_tac(@list.List([]))
  let t4942 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(1)"))
  let t4940 = @meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_0")]))
  let t4939 = @simp.simp_tac(@list.List([@theorems.thm("IMP_CONJ"), @vectors.thm("MATRIX_INVERTIBLE"), @class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))
  let t4938 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("has_derivative"), @determinants.thm("INVERTIBLE_DET_NZ")])), @tactics.all_tac])
  let t4941 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("linear((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]))) && invertible(matrix(f'(a)))"), x4935 => @tactics.mp_tac(x4935)), t4938), t4939), t4940), @tactics.all_tac])
  let t4934 = @simp.asm_rewrite_tac(@list.List([]))
  let t4933 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(0)"))
  let t4931 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t4932 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : Real)"), t4931]))
  let t4930 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_LIFT"), @vectors.thm("LIFT_DROP"), @equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("DROP_VEC")]))
  let t4929 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @sets.thm("IN_UNIV"), @sets.thm("IN_DELETE"), @vectors.thm("DROP_VEC")]))
  let t4928 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t4974 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("FORALL_IN_PCROSS")])), t4928), t4929), t4930), t4932), @tactics.strip_tac), t4933), t4934), t4941), t4942), t4943), t4950), t4951), t4952), t4965), @tactics.ants_tac), t4971), t4972), t4973), @calc_rat.asm_real_arith_tac)])
  let t4925 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t4926 = @tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x4924 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4918 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4919 = @equal.land_conv(x4918)
      fn(x4920 : @kernel.Term) -> @kernel.Thm raise {
        s4919(x4920)
      }
    })((fn(x4921 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4922 = @equal.once_depth_conv(x4921)
      fn(x4923 : @kernel.Term) -> @kernel.Thm raise {
        s4922(x4923)
      }
    })(x4924))
  }, @list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) && (r : Bool)) == ((p → q) && (p → r))"))])), t4925), @tactics.strip_tac)
  let t4915 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_POS"), @real.thm("REAL_POW_LE"), @realarith.thm("REAL_SUB_LE")]))
  let t4914 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t4916 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * pow((t : Real), 3) - real_of_num(3) * pow(t, 2) + real_of_num(1) == pow(real_of_num(1) - t, 2) + real_of_num(2) * (t * pow(real_of_num(1) - t, 2))"))])), t4914), @tactics.conj_tac), t4915)
  let t4913 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t4912 = @tactics.match_mp_tac(@real.thm("REAL_POW_MONO_INV"))
  let t4911 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LE")]))
  let t4910 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4917 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_MUL2")), t4910), t4911), t4912), t4913), @calc_rat.asm_real_arith_tac), t4916])
  let t4909 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(y : Real) <= (x : Real) && real_of_num(0) <= y - x + real_of_num(1) → abs(x - y) <= real_of_num(1)")))
  let t4908 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t4907 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t4906 = @simp.rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((a : Cart[Real, N]), (b : Cart[Real, N]))) == real_of_num(1) * norm(b - a)"))]))
  let t4905 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @equal.gsym(@topology.thm("IN_BALL"))]))
  let t4903 = @term_syntax.parse_term("distance(((a : Cart[Real, N]), (b : Cart[Real, N])))")
  let t4904 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t4903)
  let t4901 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL2"))
  let t4902 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x4898 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4899 = @equal.rand_conv(x4898)
    fn(x4900 : @kernel.Term) -> @kernel.Thm raise {
      s4899(x4900)
    }
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))])), t4901), @calc_rat.asm_real_arith_tac)])
  let t4897 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_ABS_MUL"), @realax.thm("REAL_MUL_ASSOC"), @real.thm("REAL_LT_RMUL_EQ"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (r : Real) → ((x : Real) * abs(r) < r) == (x * r < real_of_num(1) * r)"))]))
  let t4896 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @vectors.thm("NORM_EQ_0"), @realarith.thm("REAL_MUL_RID")]))
  let t4895 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t4894 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("norm((x : Cart[Real, N])) <= (r : Real) && norm((y : Cart[Real, N])) < r → distance(((a : Cart[Real, N]), a + x + y)) < real_of_num(2) * r && distance((a, a + x)) < real_of_num(2) * r")))
  let t4893 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL")]))
  let t4927 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t4893), t4894), t4895), t4896), t4897), @tactics.conj_tac), t4902), t4904), t4905), t4906), t4907), t4908), t4909), @tactics.conj_tac), t4917), t4926])
  let t4892 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ t : Real, !(x == vec(0)) && real_of_num(0) <= t && t <= real_of_num(1) && !(t == real_of_num(0)) && !(t == real_of_num(1)) → IN((a : Cart[Real, N]) + op_pct(real_of_num(3) * pow(t, 2) - real_of_num(2) * pow(t, 3), (b : Cart[Real, N]) - a) + op_pct(t * ((real_of_num(1) - t) * (r : Real)), op_pct(inv(norm(x)), x)), ball((a, real_of_num(2) * r))) && IN(a + op_pct(real_of_num(3) * pow(t, 2) - real_of_num(2) * pow(t, 3), b - a), ball((a, real_of_num(2) * r)))"), x4889 => @tactics.mp_tac(x4889))
  let t4888 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @vectors.thm("VEC_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t4887 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, N]]) => if fstcart(z) == vec(0) { (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N]), sndcart(z)) } else { if fstcart(z) == vec(1) { f'((b : Cart[Real, N]), sndcart(z)) } else { op_pct(norm(sndcart(z)) / (drop(fstcart(z)) * ((real_of_num(1) - drop(fstcart(z))) * (r : Real))), (f : (Cart[Real, N]) -> Cart[Real, N])(a + op_pct(real_of_num(3) * pow(drop(fstcart(z)), 2) - real_of_num(2) * pow(drop(fstcart(z)), 3), b - a) + op_pct(drop(fstcart(z)) * ((real_of_num(1) - drop(fstcart(z))) * r), op_pct(inv(norm(sndcart(z))), sndcart(z)))) - f(a + op_pct(real_of_num(3) * pow(drop(fstcart(z)), 2) - real_of_num(2) * pow(drop(fstcart(z)), 3), b - a))) } }"))
  let t4886 = @simp.simp_tac(@list.List([@paths.thm("HOMOTOPIC_WITH_EUCLIDEAN_ALT")]))
  let t4885 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("has_derivative"), @sets.thm("SUBSET")])), @tactics.all_tac])
  let t4884 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t4883 = @tactics.match_mp_tac(@degree.thm("HOMOTOPIC_LINEAR_MAPS_IMP"))
  let t4882 = @tactics.conv_tac(@equal.sym_conv)
  let t4881 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Cart[Real, N])"))
  let t4879 = @tactics.match_mp_tac(@topology.thm("SUBSET_BALL"))
  let t4878 = @simp.asm_rewrite_tac(@list.List([]))
  let t4877 = @term_syntax.parse_term("ball(((a : Cart[Real, N]), real_of_num(2) * (r : Real)))")
  let t4880 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t4877), t4878), t4879), @calc_rat.asm_real_arith_tac), @tactics.disch_tac])
  let t4876 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t4873 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @topology.thm("CENTRE_IN_BALL")]))
  let t4874 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("ball(((a : Cart[Real, N]), (r : Real)))")), t4873)
  let t4872 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t4871 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t4870 = @tactics.exists_tac(@term_syntax.parse_term("(r : Real) / real_of_num(2)"))
  let t4869 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Real)"))(@tactics.strip_assume_tac))
  let t4868 = @simp.asm_rewrite_tac(@list.List([]))
  let t4864 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t4867 = @tactics.disch_then(fn(x4866 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4865 : @kernel.Thm) => @bool.spec(t4864, x4865))(x4866))
  })
  let t4860 = @simp.asm_rewrite_tac(@list.List([]))
  let t4859 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"), @topology.thm("OPEN_CONTAINS_BALL")))
  let t4858 = @simp.rewrite_tac(@list.List([@topology.thm("homeomorphism")]))
  let t4854 = @term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t4855 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])")
  let t4856 = @term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)")
  let t4857 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"), t4856, t4855, t4854]))
  let t4853 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t4850 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t4851 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t4852 = @term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t4875 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t4852, t4851, t4850]), thm_store.get("INVERSE_FUNCTION_THEOREM"))), t4853), t4857), t4858), @tactics.strip_tac), t4859), t4860), t4867), t4868), t4869), t4870), t4871), t4872), t4874])
  let t4849 = @tactics.subgoal_then(@term_syntax.parse_term("∃ r : Real, real_of_num(0) < r && SUBSET(ball(((a : Cart[Real, N]), real_of_num(2) * r)), (s : (Cart[Real, N]) -> Bool)) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, ball((a, real_of_num(2) * r))) && IN(y, ball((a, real_of_num(2) * r))) → ((f : (Cart[Real, N]) -> Cart[Real, N])(x) == f(y)) == (x == y))"), @tactics.strip_assume_tac)
  let t4848 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, N])"))
  let t4847 = @simp.asm_simp_tac(@list.List([@topology.thm("OPEN_IN_OPEN_EQ")]))
  let t4846 = @tactics.match_mp_tac(@topology.thm("LOCALLY_CONSTANT_IMP_CONSTANT"))
  let t4845 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_SGN_EQ")]))
  let t4844 = @tactics.match_mp_tac(@meson.meson(@list.List([@real.thm("REAL_SGN_CASES")]), @term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) → !(real_sgn((f : (_) -> Real)(x)) == real_of_num(0))) && (∃ c : Real, ∀ x : _, IN(x, s) → real_sgn(f(x)) == c) → (∀ x : _, IN(x, s) → real_sgn(f(x)) == real_of_num(1)) || (∀ x : _, IN(x, s) → real_sgn(f(x)) == -real_of_num(1))")))
  let t4843 = @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@realax.thm("real_gt")]))(@real.thm("REAL_SGN_EQ")))]))
  let t5374 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4843), t4844), t4845), t4846), t4847), t4848), @tactics.disch_tac), t4849), t4875), t4876), @tactics.conj_tac), t4880), t4881), @tactics.disch_tac), t4882), t4883), t4884), @tactics.conj_tac), t4885), t4886), t4887), t4888), t4892), t4927), @tactics.conj_tac), t4974), t4975), t4976), @tactics.conj_tac), t4977), t4978), t4980), t4981), @tactics.strip_tac), t4982), t4983), t4984), @tactics.conj_tac), t4987), t4989), t4990), t4991), t5095), t5373)
  thm_store.set("JACOBIAN_SIGN_INVARIANCE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, open(s) && connected(s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), at(x)) && !(det(matrix(f'(x))) == real_of_num(0))) → (∀ x : Cart[Real, N], IN(x, s) → real_of_num(0) < det(matrix(f'(x)))) || (∀ x : Cart[Real, N], IN(x, s) → det(matrix(f'(x))) < real_of_num(0))"), t5374))
}

///|
/// HAS_DERIVATIVE_LOCALLY_INJECTIVE
fn step_160() -> Unit raise {
  let t5493 = @simp.rewrite_tac(@list.List([@vectors.thm("ONORM_NEG")]))
  let t5492 = @simp.gen_rewrite_tac(fn(x5491 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5485 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5486 = @equal.land_conv(x5485)
      fn(x5487 : @kernel.Term) -> @kernel.Thm raise {
        s5486(x5487)
      }
    })((fn(x5488 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5489 = @equal.once_depth_conv(x5488)
      fn(x5490 : @kernel.Term) -> @kernel.Thm raise {
        s5489(x5490)
      }
    })(x5491))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_NEG_SUB"))]))
  let t5484 = @tactics.subgoal_then(@term_syntax.parse_term("onorm((w : Cart[Real, M]) => (f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((a : Cart[Real, M]), w) - f'((u : Cart[Real, M]), w)) == onorm((w : Cart[Real, M]) => f'(u, w) - f'(a, w))"), fn(x5482 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x5482
    @simp.asm_simp_tac(@list.List([th_3, @realarith.thm("REAL_LT_IMP_LE")]))
  })
  let t5481 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t5480 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_rat.real_arith(@term_syntax.parse_term("inv(real_of_num(2)) * (x : Real) == real_of_num(1) * x * inv(real_of_num(2))"))]))
  let t5479 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_RDIV_EQ"))]))
  let t5478 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t5477 = @simp.asm_simp_tac(@list.List([@vectors.thm("ONORM_COMPOSE")]))
  let t5476 = @tactics.exists_tac(@term_syntax.parse_term("onorm((g' : (Cart[Real, N]) -> Cart[Real, M])) * onorm((w : Cart[Real, M]) => (f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((a : Cart[Real, M]), w) - f'((u : Cart[Real, M]), w))"))
  let t5475 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5473 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative"), @sets.thm("SUBSET"), @topology.thm("CENTRE_IN_BALL")]))
  let t5472 = @simp.once_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5474 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("LINEAR_COMPOSE_SUB")), t5472), t5473), @tactics.all_tac])
  let t5471 = @tactics.subgoal_then(@term_syntax.parse_term("linear((w : Cart[Real, M]) => (f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((a : Cart[Real, M]), w) - f'((u : Cart[Real, M]), w))"), x5468 => @tactics.assume_tac(x5468))
  let t5466 = @meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_SUB")]))
  let t5467 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM")])), t5466), @tactics.all_tac])
  let t5465 = @tactics.subgoal_then(@term_syntax.parse_term("((w : Cart[Real, M]) => w - (g' : (Cart[Real, N]) -> Cart[Real, M])((f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])((u : Cart[Real, M]), w))) == o(g', (w : Cart[Real, M]) => f'((a : Cart[Real, M]), w) - f'(u, w))"), x5462 => @tactics.subst1_tac(x5462))
  let t5460 = @meson.asm_meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_LINEAR"), @sets.thm("SUBSET"), thm_store.get("HAS_DERIVATIVE_AT_WITHIN")]))
  let t5459 = @simp.once_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5458 = @tactics.match_mp_tac(thm_store.get("DIFF_CHAIN_WITHIN"))
  let t5457 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t5456 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CONST")]))
  let t5455 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_SUB"))
  let t5454 = @simp.gen_rewrite_tac(fn(x5453 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5447 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5448 = @equal.rator_conv(x5447)
      fn(x5449 : @kernel.Term) -> @kernel.Thm raise {
        s5448(x5449)
      }
    })((fn(x5450 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5451 = @equal.binder_conv(x5450)
      fn(x5452 : @kernel.Term) -> @kernel.Thm raise {
        s5451(x5452)
      }
    })(x5453))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_RZERO"))]))
  let t5446 = @tactics.first_assum(fn(x5444 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x5444
    @simp.rewrite_tac(@list.List([@drule.match_mp(@vectors.thm("LINEAR_SUB"))(th_2)]))
  })
  let t5443 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_ID")]))
  let t5442 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_SUB"))
  let t5461 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("ph"), t5442), t5443), t5446), t5454), t5455), t5456), t5457), t5458), t5459), t5460), @tactics.all_tac])
  let t5441 = @simp.rewrite_tac(@list.List([]))
  let t5440 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, M])"))
  let t5439 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, M]) => (v : Cart[Real, M]) => v - (g' : (Cart[Real, N]) -> Cart[Real, M])((f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(x, v))"))
  let t5438 = @simp.rewrite_tac(@list.List([@convex.thm("CONVEX_BALL"), @topology.thm("OPEN_BALL")]))
  let t5437 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_BOUND"))
  let t5436 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t5435 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t5434 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : Cart[Real, M], ∀ v : Cart[Real, M], IN(u, ball(((a : Cart[Real, M]), (d : Real)))) && IN(v, ball((a, d))) → norm((ph : (Cart[Real, M]) -> Cart[Real, M])(u) - ph(v)) <= norm(u - v) / real_of_num(2)"), fn(x5432 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x5432
    @simp.asm_simp_tac(@list.List([th_1]))
  })
  let t5430 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO"), @equal.gsym(@vectors.thm("NORM_LE_0"))]))
  let t5429 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_EQ"))]))
  let t5428 = @tactics.first_assum(fn(x5426 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5426
    @simp.rewrite_tac(@list.List([@drule.match_mp(@vectors.thm("LINEAR_0"))(th)]))
  })
  let t5425 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL")]))
  let t5431 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("ph"), t5425), t5428), t5429), t5430), @calc_rat.real_arith_tac)])
  let t5424 = @tactics.subgoal_then(@term_syntax.parse_term("norm((ph : (Cart[Real, M]) -> Cart[Real, M])((x' : Cart[Real, M])) - ph((x : Cart[Real, M]))) <= norm(x' - x) / real_of_num(2)"), x5421 => @tactics.mp_tac(x5421))
  let t5420 = @simp.abbrev_tac(@term_syntax.parse_term("(ph : (Cart[Real, M]) -> Cart[Real, M]) == ((w : Cart[Real, M]) => w - (g' : (Cart[Real, N]) -> Cart[Real, M])((f : (Cart[Real, M]) -> Cart[Real, N])(w) - f((x : Cart[Real, M]))))"))
  let t5418 = @term_syntax.parse_term("(x' : Cart[Real, M])")
  let t5419 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, M])"), t5418]))
  let t5417 = @simp.asm_simp_tac(@list.List([@topology.thm("OPEN_BALL"), @topology.thm("CENTRE_IN_BALL")]))
  let t5416 = @tactics.exists_tac(@term_syntax.parse_term("ball(((a : Cart[Real, M]), (d : Real)))"))
  let t5414 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_TRANS")]))
  let t5413 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_MIN"), @topology.thm("IN_BALL")]))
  let t5412 = @tactics.exists_tac(@term_syntax.parse_term("min((d1 : Real), (d2 : Real))"))
  let t5409 = @term_syntax.parse_term("(d2 : Real)")
  let t5411 = @tactics.disch_then((x5410 : @kernel.Thm) => @tactics.x_choose_tac(t5409, x5410))
  let t5408 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @topology.thm("IN_BALL")]))
  let t5407 = @simp.asm_rewrite_tac(@list.List([]))
  let t5403 = @term_syntax.parse_term("(a : Cart[Real, M])")
  let t5406 = @tactics.disch_then(fn(x5405 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5404 : @kernel.Thm) => @bool.spec(t5403, x5404))(x5405))
  })
  let t5397 = @simp.gen_rewrite_rule(fn(x5396 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x5396
  }, @list.List([@topology.thm("OPEN_CONTAINS_BALL")]))
  let t5399 = @tactics.first_x_assum(fn(x5398 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t5397(x5398))
  })
  let t5392 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d1 : Real)"))(@tactics.strip_assume_tac))
  let t5391 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t5390 = @simp.expand_tac("k")
  let t5387 = @term_syntax.parse_term("(k : Real)")
  let t5415 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x5389 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5388 : @kernel.Thm) => @bool.spec(t5387, x5388))(x5389))
  }), t5390), t5391), t5392), t5399), t5406), t5407), t5408), t5411), t5412), t5413), t5414), @tactics.all_tac])
  let t5383 = @tactics.subgoal_then(@term_syntax.parse_term("∃ d : Real, real_of_num(0) < d && SUBSET(ball(((a : Cart[Real, M]), d)), (s : (Cart[Real, M]) -> Bool)) && (∀ x : Cart[Real, M], IN(x, ball((a, d))) → onorm((v : Cart[Real, M]) => (f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N])(x, v) - f'(a, v)) < (k : Real))"), @tactics.strip_assume_tac)
  let t5382 = @simp.abbrev_tac(@term_syntax.parse_term("(k : Real) == real_of_num(1) / onorm((g' : (Cart[Real, N]) -> Cart[Real, M])) / real_of_num(2)"))
  let t5380 = @meson.asm_meson_tac(@list.List([@vectors.thm("VEC_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t5381 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("ONORM_POS_LT")])), t5380), @tactics.all_tac])
  let t5379 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < onorm((g' : (Cart[Real, N]) -> Cart[Real, M]))"), x5376 => @tactics.assume_tac(x5376))
  let t5375 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5494 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")])), t5375), t5379), t5381), t5382), t5383), t5415), t5416), t5417), t5419), @tactics.strip_tac), t5420), t5424), t5431), t5434), t5435), t5436), t5437), t5438), t5439), @tactics.conj_tac), t5440), @tactics.disch_tac), t5441), t5461), t5465), t5467), t5471), t5474), t5475), t5476), t5477), t5478), t5479), t5480), t5481), t5484), t5492), t5493)
  thm_store.set("HAS_DERIVATIVE_LOCALLY_INJECTIVE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ f' : (Cart[Real, M], Cart[Real, M]) -> Cart[Real, N], ∀ g' : (Cart[Real, N]) -> Cart[Real, M], ∀ s : (Cart[Real, M]) -> Bool, ∀ a : Cart[Real, M], IN(a, s) && open(s) && linear(g') && o(g', f'(a)) == I && (∀ x : Cart[Real, M], IN(x, s) → has_derivative(f, f'(x), at(x))) && (∀ e : Real, real_of_num(0) < e → (∃ d : Real, real_of_num(0) < d && (∀ x : Cart[Real, M], distance((a, x)) < d → onorm((v : Cart[Real, M]) => f'(x, v) - f'(a, v)) < e))) → (∃ t : (Cart[Real, M]) -> Bool, IN(a, t) && open(t) && (∀ x : Cart[Real, M], ∀ x' : Cart[Real, M], IN(x, t) && IN(x', t) && f(x') == f(x) → x' == x))"), t5494))
}

///|
/// INVERSE_FUNCTION_THEOREM_C1_POINTWISE
fn step_161() -> Unit raise {
  let t5633 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_I")]))
  let t5634 = @tactics.then_tac(@tactics.disch_then(fn(x5632 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x5632))
  }), t5633)
  let t5628 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5635 = @tactics.thenl(@tactics.ants_tac, @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("homeomorphism"), thm_store.get("has_derivative")]))), t5628), t5634]))
  let t5622 = @drule.part_match(fn(x5621 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x5621))
  }, @vectors.thm("MATRIX_COMPOSE"))
  let t5617 = @tactics.match_mp_tac(@vectors.thm("MATRIX_INV_UNIQUE_LEFT"))
  let t5615 = @tactics.disch_then(fn(x5614 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x5614))
  })
  let t5610 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5616 = @tactics.thenl(@tactics.ants_tac, @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("homeomorphism"), thm_store.get("has_derivative")]))), t5610), t5615]))
  let t5604 = @drule.part_match(fn(x5603 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x5603))
  }, @simp.rewrite_rule(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM")]))(@vectors.thm("MATRIX_WORKS")))
  let t5597 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t5596 = @simp.asm_rewrite_tac(@list.List([]))
  let t5595 = @tactics.exists_tac(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"))
  let t5594 = @simp.rewrite_rule(@list.List([@theorems.thm("CONJ_ASSOC")]))(@topology.thm("LIM_TRANSFORM_WITHIN_OPEN"))
  let t5598 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(t5594)), t5595), t5596), t5597), @tactics.strip_tac)
  let t5599 = @list.List([@tactics.conv_tac(@equal.sym_conv), t5598])
  let t5592 = @drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("op_minus_minus_gt((x : (_) -> Cart[Real, _]), (l : Cart[Real, _]), (net : Net[_])) → (m : Cart[Real, _]) == l && (op_minus_minus_gt(x, l, net) → op_minus_minus_gt((y : (_) -> Cart[Real, _]), l, net)) → op_minus_minus_gt(y, m, net)")))
  let t5636 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x5593 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t5592(x5593))
  }), @tactics.conj_tac), t5599), fn(x5609 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5608 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5606 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5605 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t5604(x5605))
        })(@kernel.rand(x5606))
      })((fn(x5607 : @tactics.Goal) -> @kernel.Term {
        x5607.1
      })(x5608))
    })(x5609)(x5609)
  }), t5616), @tactics.ap_thm_tac), @tactics.ap_term_tac), t5617), fn(x5627 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5626 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5624 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5623 : @kernel.Term) -> @tactics.Tactic raise {
          @tactics.mp_tac(t5622(x5623))
        })(@equal.lhand(x5624))
      })((fn(x5625 : @tactics.Goal) -> @kernel.Term {
        x5625.1
      })(x5626))
    })(x5627)(x5627)
  }), t5635)
  let t5589 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5588 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("homeomorphism")])))
  let t5587 = @simp.rewrite_tac(@list.List([thm_store.get("differentiable")]))
  let t5586 = @tactics.match_mp_tac(thm_store.get("DIFFERENTIABLE_IMP_CONTINUOUS_AT"))
  let t5590 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("CONTINUOUS_AT"))])), t5586), t5587), t5588), t5589)
  let t5585 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5591 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("homeomorphism")]))), t5585), t5590])
  let t5637 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(x : Cart[Real, N]) == (g : (Cart[Real, N]) -> Cart[Real, N])((f : (Cart[Real, N]) -> Cart[Real, N])(x))"), fn(x5580 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x5580
    @simp.gen_rewrite_tac(fn(x5582 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5583 = @equal.land_conv(x5582)
      fn(x5584 : @kernel.Term) -> @kernel.Thm raise {
        s5583(x5584)
      }
    }, @list.List([th_1]))
  }), t5591), t5636])
  let t5579 = @simp.simp_tac(@list.List([@metric.thm("EVENTUALLY_TRUE")]))
  let t5578 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t5577 = @tactics.match_mp_tac(@topology.thm("LIM_COMPOSE_AT"))
  let t5575 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5576 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("homeomorphism")]))), t5575), @tactics.all_tac])
  let t5574 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_THM"), @theorems.thm("CONJ_ASSOC")]))
  let t5573 = @tactics.exists_tac(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)"))
  let t5572 = @tactics.exists_tac(@term_syntax.parse_term("o((z : Cart[Real, N]) => (g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((f : (Cart[Real, N]) -> Cart[Real, N])(z), (h : Cart[Real, N])), (g : (Cart[Real, N]) -> Cart[Real, N]))"))
  let t5571 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_WITHIN_OPEN"))
  let t5570 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Cart[Real, N])"))
  let t5638 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_FORALL")), t5570), @tactics.disch_tac), t5571), t5572), t5573), t5574), @tactics.conj_tac), t5576), t5577), t5578), t5579), @tactics.conj_tac), t5637)
  let t5569 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative")]))
  let t5568 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM")]))(@vectors.thm("MATRIX_WORKS")))
  let t5566 = @tactics.conv_tac(@equal.sym_conv)
  let t5565 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t5564 = @simp.asm_rewrite_tac(@list.List([]))
  let t5563 = @tactics.exists_tac(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"))
  let t5562 = @simp.rewrite_rule(@list.List([@theorems.thm("CONJ_ASSOC")]))(@topology.thm("LIM_TRANSFORM_WITHIN_OPEN"))
  let t5567 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(t5562)), t5563), t5564), t5565), @tactics.strip_tac), t5566)])
  let t5561 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(m : Cart[Real, _]) == (l : Cart[Real, _]) && (op_minus_minus_gt((x : (_) -> Cart[Real, _]), l, (net : Net[_])) → op_minus_minus_gt((y : (_) -> Cart[Real, _]), l, net)) → op_minus_minus_gt(x, l, net) → op_minus_minus_gt(y, m, net)")))
  let t5560 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Cart[Real, N])"))
  let t5559 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t5558 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t5557 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(r : Bool) && ((p : Bool) → (q : Bool)) → p → q && r")))
  let t5639 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x5554 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5554
    let t5556 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.match_mp_tac(@topology.thm("LIM_MATRIX_INV")), t5556)
  }), t5557), @tactics.conj_tac), t5558), t5559), t5560), t5561), @tactics.conj_tac), t5567), t5568), t5569), t5638])
  let t5552 = @term_syntax.parse_term("∀ h : Cart[Real, N], op_minus_minus_gt((y : Cart[Real, N]) => matrix_vector_mul(matrix_inv(matrix((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(y))), h), matrix_vector_mul(matrix_inv(matrix(f'((x : Cart[Real, N])))), h), at(x))")
  let t5553 = @tactics.trans_tac(@class.taut(@term_syntax.parse_term("∀ q : Bool, ((p : Bool) → q) && (q → (r : Bool)) → p → r")))(t5552)
  let t5551 = @tactics.disch_then(@tactics.conjuncts_then2(x5545 => @tactics.assume_tac(x5545), x5548 => @tactics.mp_tac(x5548)))
  let t5544 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t5543 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t5542 = @simp.asm_rewrite_tac(@list.List([]))
  let t5538 = @term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t5539 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])")
  let t5540 = @term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)")
  let t5541 = @tactics.map_every(fn(x5535 : @kernel.Term) -> @tactics.Tactic raise {
    let t = x5535
    let t5537 = @tactics.x_gen_tac(t)
    @tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t5537)
  }, @list.List([@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"), t5540, t5539, t5538]))
  let t5534 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t5531 = @term_syntax.parse_term("(s' : (Cart[Real, N]) -> Bool)")
  let t5532 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t5533 = @term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t5640 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t5533, t5532, t5531]), thm_store.get("INVERSE_FUNCTION_THEOREM"))), @tactics.ants_tac), t5534), t5541), @tactics.strip_tac), t5542), @tactics.conj_tac), t5543), t5544), t5551), t5553), @tactics.conj_tac), t5639)
  let t5528 = @simp.asm_rewrite_tac(@list.List([]))
  let t5524 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t5527 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x5526 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5525 : @kernel.Thm) => @bool.spec(t5524, x5525))(x5526))
  }))
  let t5520 = @simp.asm_rewrite_tac(@list.List([]))
  let t5519 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, N]) == (a : Cart[Real, N])"))
  let t5518 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t5517 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_INTER"), @topology.thm("OPEN_INTER"), @sets.thm("INTER_SUBSET")]))
  let t5516 = @tactics.exists_tac(@term_syntax.parse_term("INTER((s : (Cart[Real, N]) -> Bool), (u : (Cart[Real, N]) -> Bool))"))
  let t5515 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)"))
  let t5514 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_LIFT"), @sets.thm("IN_DELETE"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t5513 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_NZ")), @topology.thm("EVENTUALLY_AT_TOPOLOGICAL")]))
  let t5509 = @term_syntax.parse_term("abs(det(matrix((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])))))")
  let t5512 = @tactics.disch_then(fn(x5511 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5510 : @kernel.Thm) => @bool.spec(t5509, x5510))(x5511))
  })
  let t5529 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("tendsto")])), t5512), t5513), t5514), t5515), @tactics.strip_tac), t5516), t5517), t5518), @tactics.strip_tac), t5519), t5520), t5527), t5528), @calc_rat.real_arith_tac)
  let t5505 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_WORKS")]))
  let t5504 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("has_derivative")])))
  let t5503 = @simp.asm_rewrite_tac(@list.List([]))
  let t5502 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"))
  let t5501 = @tactics.exists_tac(@term_syntax.parse_term("(a : Cart[Real, N]) => (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(a, (h : Cart[Real, N]))"))
  let t5500 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_WITHIN_OPEN"))
  let t5530 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(h : Cart[Real, N])")), t5500), t5501), t5502), t5503), t5504), t5505), t5529])
  let t5499 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("LIM_MATRIX_COMPONENTWISE"))]))
  let t5497 = @term_syntax.parse_term("at((a : Cart[Real, N]))")
  let t5498 = @term_syntax.parse_term("matrix((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])))")
  let t5641 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N]) => matrix((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x))"), t5498, t5497]), @topology.thm("LIM_LIFT_DET"))), t5499), @tactics.ants_tac), t5530), t5640])
  let t5496 = @tactics.subgoal_then(@term_syntax.parse_term("∃ s' : (Cart[Real, N]) -> Bool, IN((a : Cart[Real, N]), s') && SUBSET(s', (s : (Cart[Real, N]) -> Bool)) && open(s') && (∀ x : Cart[Real, N], IN(x, s') → !(det(matrix((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x))) == real_of_num(0)))"), @tactics.strip_assume_tac)
  let t5495 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5642 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_AT")])), t5495), t5496), t5641)
  thm_store.set("INVERSE_FUNCTION_THEOREM_C1_POINTWISE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ a : Cart[Real, N], open(s) && IN(a, s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), at(x))) && !(det(matrix(f'(a))) == real_of_num(0)) && (∀ h : Cart[Real, N], continuous((x : Cart[Real, N]) => f'(x, h), at(a))) → (∃ t : (Cart[Real, N]) -> Bool, ∃ u : (Cart[Real, N]) -> Bool, ∃ g : (Cart[Real, N]) -> Cart[Real, N], ∃ g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], open(t) && IN(a, t) && SUBSET(t, s) && open(u) && IN(f(a), u) && homeomorphism((t, u), (f, g)) && (∀ x : Cart[Real, N], IN(x, t) → has_derivative(f, f'(x), at(x)) && o(f'(x), g'(f(x))) == I && o(g'(f(x)), f'(x)) == I) && (∀ y : Cart[Real, N], IN(y, u) → has_derivative(g, g'(y), at(y)) && o(f'(g(y)), g'(y)) == I && o(g'(y), f'(g(y))) == I) && (∀ x : Cart[Real, N], IN(x, t) && (∀ h : Cart[Real, N], continuous((y : Cart[Real, N]) => f'(y, h), at(x))) → (∀ h : Cart[Real, N], continuous((z : Cart[Real, N]) => g'(z, h), at(f(x))))))"), t5642))
}

///|
/// INVERSE_FUNCTION_C1
fn step_162() -> Unit raise {
  let t5650 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5649 = @simp.asm_rewrite_tac(@list.List([]))
  let t5648 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), @tactics.gen_tac))
  let t5647 = @simp.asm_simp_tac(@list.List([]))
  let t5643 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t5644 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t5645 = @term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t5646 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t5645, t5644, t5643]), thm_store.get("INVERSE_FUNCTION_THEOREM_C1_POINTWISE")))
  let t5651 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5646), t5647), t5648), @tactics.strip_tac), t5649), t5650)
  thm_store.set("INVERSE_FUNCTION_C1", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ a : Cart[Real, N], open(s) && IN(a, s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), at(x)) && (∀ h : Cart[Real, N], continuous((y : Cart[Real, N]) => f'(y, h), at(x)))) && !(det(matrix(f'(a))) == real_of_num(0)) → (∃ t : (Cart[Real, N]) -> Bool, ∃ u : (Cart[Real, N]) -> Bool, ∃ g : (Cart[Real, N]) -> Cart[Real, N], ∃ g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], open(t) && IN(a, t) && SUBSET(t, s) && open(u) && IN(f(a), u) && homeomorphism((t, u), (f, g)) && (∀ x : Cart[Real, N], IN(x, t) → has_derivative(f, f'(x), at(x)) && o(f'(x), g'(f(x))) == I && o(g'(f(x)), f'(x)) == I) && (∀ y : Cart[Real, N], IN(y, u) → has_derivative(g, g'(y), at(y)) && o(f'(g(y)), g'(y)) == I && o(g'(y), f'(g(y))) == I) && (∀ x : Cart[Real, N], IN(x, t) → (∀ h : Cart[Real, N], continuous((z : Cart[Real, N]) => g'(z, h), at(f(x))))))"), t5651))
}

///|
/// INVERSE_FUNCTION_THEOREM_GLOBAL
fn step_163() -> Unit raise {
  let t5711 = @simp.asm_simp_tac(@list.List([]))
  let t5709 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t5710 = @tactics.map_every(x5706 => @tactics.exists_tac(x5706), @list.List([@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))"), t5709]))
  let t5705 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_INVERSE_STRONG"))
  let t5704 = @simp.asm_rewrite_tac(@list.List([]))
  let t5703 = @tactics.x_gen_tac(@term_syntax.parse_term("(g' : (Cart[Real, N]) -> Cart[Real, N])"))
  let t5702 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t5701 = @simp.asm_simp_tac(@list.List([@determinants.thm("INVERTIBLE_DET_NZ")]))
  let t5700 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("has_derivative")])), @tactics.all_tac])
  let t5699 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))"), @vectors.thm("MATRIX_INVERTIBLE")))
  let t5698 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t5696 = @simp.asm_simp_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t5697 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t5696])
  let t5695 = @tactics.subgoal_then(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool) == IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"), x5692 => @tactics.subst1_tac(x5692))
  let t5691 = @simp.simp_tac(@list.List([@topology.thm("HOMEOMORPHISM"), @sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t5712 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("SKOLEM_THM")), @class.thm("RIGHT_EXISTS_IMP_THM")])), t5691), @tactics.strip_tac), t5695), t5697), t5698), @tactics.disch_tac), t5699), @tactics.ants_tac), t5700), t5701), t5702), t5703), @tactics.strip_tac), t5704), t5705), t5710), t5711)
  let t5690 = @sets.set_tac(@list.List([]))
  let t5713 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("HOMEOMORPHISM"), @sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")])), t5690), t5712])
  let t5689 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : _, (P : Bool) && (Q : (_) -> Bool)(x) → (R : (_) -> Bool)(x)) && (P → (∃ x : _, Q(x))) → P → (∃ x : _, P && Q(x) && R(x))")))
  let t5686 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"))
  let t5687 = @tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t5686)
  let t5685 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5682 = @drule.match_mp(@metric.thm("CLOSED_IN_IMP_SUBSET"))
  let t5684 = @tactics.disch_then(fn(x5683 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t5682(x5683))
  })
  let t5678 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSED_IN_REFL")]))
  let t5674 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t5677 = @tactics.first_assum(fn(x5676 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5675 : @kernel.Thm) => @bool.spec(t5674, x5675))(x5676))
  })
  let t5670 = @tactics.match_mp_tac(@topology.thm("OPEN_SUBSET"))
  let t5669 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5668 = @simp.rewrite_tac(@list.List([@topology.thm("HOMEOMORPHISM")]))
  let t5667 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t5666 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), @tactics.gen_tac))
  let t5665 = @simp.asm_rewrite_tac(@list.List([]))
  let t5661 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t5662 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t5663 = @term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t5664 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t5663, t5662, t5661]), thm_store.get("INVERSE_FUNCTION_THEOREM")))
  let t5688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, N])")), @tactics.disch_tac), t5664), t5665), t5666), t5667), t5668), t5669), t5670), t5677), t5678), t5684), t5685), t5687])
  let t5660 = @simp.asm_simp_tac(@list.List([@paths.thm("CONNECTED_OPEN_PATH_CONNECTED"), @topology.thm("OPEN_IN_OPEN_EQ")]))
  let t5657 = @term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)")
  let t5658 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t5659 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t5658, t5657]), @paths.thm("CLOSED_LOCAL_HOMEOMORPHISM_GLOBAL")))
  let t5656 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("DIFFERENTIABLE_IMP_OPEN_MAP")])), @tactics.all_tac])
  let t5655 = @tactics.subgoal_then(@term_syntax.parse_term("open(IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (s : (Cart[Real, N]) -> Bool)))"), x5652 => @tactics.assume_tac(x5652))
  let t5714 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5655), t5656), t5659), t5660), @tactics.ants_tac), t5688), t5689), @tactics.conj_tac), t5713)
  thm_store.set("INVERSE_FUNCTION_THEOREM_GLOBAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, open(s) && connected(s) && simply_connected(t) && (s == {} → t == {}) && (∀ c : (Cart[Real, N]) -> Bool, closed_in(subtopology(euclidean, s), c) → closed_in(subtopology(euclidean, t), IMAGE(f, c))) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), at(x)) && !(det(matrix(f'(x))) == real_of_num(0))) → (∃ g : (Cart[Real, N]) -> Cart[Real, N], ∃ g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], homeomorphism((s, t), (f, g)) && (∀ y : Cart[Real, N], IN(y, t) → has_derivative(g, g'(y), at(y)) && o(f'(g(y)), g'(y)) == I && o(g'(y), f'(g(y))) == I) && (∀ x : Cart[Real, N], IN(x, s) → o(f'(x), g'(f(x))) == I && o(g'(f(x)), f'(x)) == I))"), t5714))
}

///|
/// INVERSE_FUNCTION_THEOREM_SUBSPACE
fn step_164() -> Unit raise {
  let t6023 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t6022 = @simp.asm_simp_tac(@list.List([@vectors.thm("SUBSPACE_MUL")]))
  let t6021 = @tactics.match_mp_tac(@vectors.thm("SUBSPACE_ADD"))
  let t6020 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t6018 = @simp.asm_simp_tac(@list.List([]))
  let t6017 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t6019 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("HOMEOMORPHISM")]))), t6017), t6018])
  let t6016 = @tactics.subgoal_then(@term_syntax.parse_term("IN((f : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])), (u : (Cart[Real, N]) -> Bool)) && (∀ w : Cart[Real, N], IN(w, u) → IN((g : (Cart[Real, N]) -> Cart[Real, N])(w), (p : (Cart[Real, N]) -> Bool)) == IN(w, p))"), @tactics.strip_assume_tac)
  let t6015 = @simp.asm_rewrite_tac(@list.List([]))
  let t6014 = @tactics.match_mp_tac(@vectors.thm("SUBSPACE_SUB"))
  let t6013 = @simp.asm_rewrite_tac(@list.List([]))
  let t6012 = @tactics.match_mp_tac(@vectors.thm("SUBSPACE_MUL"))
  let t6011 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Real)"))
  let t6010 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_LIFT"), @vectors.thm("LIFT_DROP")]))
  let t6024 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@metric.thm("EVENTUALLY_MONO"))), t6010), t6011), @tactics.disch_tac), t6012), t6013), t6014), t6015), t6016), t6019), @tactics.conj_tac), t6020), t6021), t6022), t6023)
  let t6007 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t6008 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("HOMEOMORPHISM")]))), t6007)
  let t6006 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_ON_ID")]))
  let t6005 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_VMUL"))
  let t6004 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t6003 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_ADD"))
  let t6002 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_UNIV")]))
  let t6009 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_PREIMAGE")), t6002), t6003), t6004), t6005), t6006), t6008])
  let t6001 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_ADD_RID")]))
  let t6000 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_DELETE"), @vectors.thm("DROP_VEC"), @vectors.thm("VECTOR_MUL_LID")]))
  let t5999 = @tactics.exists_tac(@term_syntax.parse_term("{(r : Cart[Real, Unit]) | IN(r, UNIV) && IN((f : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])) + op_pct(drop(r), (z : Cart[Real, N])), (u : (Cart[Real, N]) -> Bool))}"))
  let t6025 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_TOPOLOGICAL")])), t5999), t6000), t6001), @tactics.conj_tac), t6009), t6024])
  let t5998 = @tactics.subgoal_then(@term_syntax.parse_term("eventually((r : Cart[Real, Unit]) => IN((f : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])) + op_pct(drop(r), (z : Cart[Real, N])), (u : (Cart[Real, N]) -> Bool)), at(vec(0)))"), x5995 => @tactics.mp_tac(x5995))
  let t5994 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSED_SUBSPACE"), @topology.thm("TRIVIAL_LIMIT_AT")]))
  let t5992 = @simp.rewrite_rule(@list.List([@theorems.thm("CONJ_ASSOC")]))(@topology.thm("LIM_IN_CLOSED_SET"))
  let t5993 = @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(t5992))
  let t5988 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t5991 = @tactics.disch_then(fn(x5990 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5989 : @kernel.Thm) => @bool.spec(t5988, x5989))(x5990))
  })
  let t5981 = @drule.match_mp(thm_store.get("GATEAUX_DERIVATIVE"))
  let t5984 = @tactics.disch_then(fn(x5983 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5982 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(t5981(x5982))
    })(@bool.conjunct1(x5983))
  })
  let t5977 = @simp.asm_simp_tac(@list.List([]))
  let t5973 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t5976 = @tactics.disch_then(fn(x5975 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5974 : @kernel.Thm) => @bool.spec(t5973, x5974))(x5975))
  })
  let t5968 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t5969 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("homeomorphism")])), t5968])
  let t5967 = @tactics.subgoal_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool) == IMAGE((h : (Cart[Real, N]) -> Cart[Real, N]), (t : (Cart[Real, N]) -> Bool))"), x5964 => @tactics.subst1_tac(x5964))
  let t5963 = @tactics.remove_then("+", x5960 => @tactics.mp_tac(x5960))
  let t5959 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([@topology.thm("CLOSEST_POINT_SELF"), @vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("VECTOR_ADD_RID")]))])
  let t5958 = @tactics.subgoal_then(@term_syntax.parse_term("IN((g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((f : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])), (z : Cart[Real, N])), (p : (Cart[Real, N]) -> Bool))"), x5955 => @tactics.mp_tac(x5955))
  let t5954 = @simp.rewrite_tac(@list.List([]))
  let t5953 = @simp.expand_tac("h'")
  let t5952 = @simp.asm_simp_tac(@list.List([]))
  let t5951 = @tactics.disch_then(fn(x5949 : @kernel.Thm) -> @tactics.Tactic {
    let th_1 = x5949
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th_1))
  })
  let t5948 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t5947 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t5946 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @theorems.thm("AND_FORALL_THM"), @trivia.thm("I_THM")]))
  let t5945 = @tactics.disch_then(fn(x5944 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@bool.conjunct2(x5944))
  })
  let t5940 = @simp.asm_rewrite_tac(@list.List([]))
  let t5936 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t5939 = @tactics.remove_then("*", fn(x5938 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5937 : @kernel.Thm) => @bool.spec(t5936, x5937))(x5938))
  })
  let t5932 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t5931 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t5929 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_INTER")]))
  let t5928 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t5927 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("SUBSET(INTER((p : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool)), (s : (Cart[Real, N]) -> Bool))")))
  let t5925 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_INTER")]))
  let t5922 = @simp.gen_rewrite_rule(fn(x5921 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x5921
  }, @list.List([@topology.thm("HOMEOMORPHISM")]))
  let t5924 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x5923 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t5922(x5923))
  }))
  let t5917 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t5915 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ_ALT")]))
  let t5916 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("homeomorphism")])), t5915])
  let t5914 = @tactics.subgoal_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool) == IMAGE((h : (Cart[Real, N]) -> Cart[Real, N]), (t : (Cart[Real, N]) -> Bool))"), x5911 => @tactics.subst1_tac(x5911))
  let t5926 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_AT_WITHIN")]))), t5914), t5916), t5917), t5924), t5925)])
  let t5910 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t5907 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5908 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("homeomorphism")])), t5907])
  let t5906 = @simp.asm_rewrite_tac(@list.List([]))
  let t5905 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))
  let t5904 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("∀ f : (_) -> _, (∀ x : _, IN(x, (p : (_) -> Bool)) → (h : (_) -> _)(x) == f(x)) && IMAGE(h, (t : (_) -> Bool)) == (u : (_) -> Bool) && SUBSET(IMAGE(f, INTER(t, p)), p) && (∀ x : _, IN(x, t) → IN(h(x), p) == IN(x, p)) → IMAGE(h, INTER(p, t)) == INTER(p, u)")))
  let t5903 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_INTER"), @sets.thm("INTER_SUBSET")]))
  let t5901 = @drule.match_mp(@meson.meson(@list.List([@topology.thm("HOMEOMORPHISM_EQ"), @topology.thm("HOMEOMORPHISM_OF_SUBSETS")]), @term_syntax.parse_term("homeomorphism(((t : (Cart[Real, _]) -> Bool), (u : (Cart[Real, _]) -> Bool)), ((f' : (Cart[Real, _]) -> Cart[Real, _]), (g : (Cart[Real, _]) -> Cart[Real, _]))) → (∀ x : Cart[Real, _], IN(x, (t' : (Cart[Real, _]) -> Bool)) → f'(x) == (f : (Cart[Real, _]) -> Cart[Real, _])(x)) && SUBSET(t', t) && SUBSET((u' : (Cart[Real, _]) -> Bool), u) && IMAGE(f', t') == u' → homeomorphism((t', u'), (f, g))")))
  let t5909 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x5902 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t5901(x5902))
  }), t5903), t5904), t5905), t5906), @tactics.conj_tac), t5908), @tactics.disch_tac])
  let t5900 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t5898 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5896 = @simp.simp_tac(@list.List([@topology.thm("CLOSEST_POINT_SELF"), @vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("VECTOR_ADD_RID")]))
  let t5895 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSED_SUBSPACE"), @vectors.thm("SUBSPACE_IMP_NONEMPTY")]))
  let t5893 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t5894 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Cart[Real, N]) -> Bool)"), t5893]), @topology.thm("CLOSEST_POINT_IN_SET")))
  let t5892 = @simp.asm_rewrite_tac(@list.List([]))
  let t5890 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5891 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("SUBSPACE_SUB")), t5890))
  let t5897 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) == (f : (Cart[Real, N]) -> Cart[Real, N])(closest_point((p : (Cart[Real, N]) -> Bool), x)) + (x - closest_point(p, x)) - (f(closest_point(p, x)) - closest_point(p, x))")))), t5891), t5892), t5894), t5895), t5896])
  let t5889 = @simp.rewrite_tac(@list.List([]))
  let t5888 = @simp.expand_tac("h")
  let t5899 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])")), @tactics.disch_tac), t5888), t5889), @tactics.eq_tac), t5897), t5898), @tactics.all_tac])
  let t5887 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, (t : (Cart[Real, N]) -> Bool)) → IN((h : (Cart[Real, N]) -> Cart[Real, N])(x), (p : (Cart[Real, N]) -> Bool)) == IN(x, p)"), x5884 => @tactics.assume_tac(x5884))
  let t5883 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.strip_tac])
  let t5882 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t5880 = @tactics.conv_tac(@vectors.vector_arith)
  let t5879 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5878 = @simp.simp_tac(@list.List([@topology.thm("CLOSEST_POINT_SELF")]))
  let t5881 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t5878), t5879), t5880), @tactics.all_tac])
  let t5877 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, (p : (Cart[Real, N]) -> Bool)) → (h : (Cart[Real, N]) -> Cart[Real, N])(x) == (f : (Cart[Real, N]) -> Cart[Real, N])(x)"), x5874 => @tactics.assume_tac(x5874))
  let t5872 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5873 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : (Cart[Real, N]) -> Bool)"), @topology.thm("CLOSEST_POINT_SELF"))), t5872), @tactics.disch_tac])
  let t5871 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t5870 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.disch_tac])
  let t5869 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t5866 = @drule.match_mp(@metric.thm("OPEN_IN_IMP_SUBSET"))
  let t5868 = @tactics.first_assum(fn(x5867 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t5866(x5867))
  })
  let t5862 = @simp.asm_simp_tac(@list.List([@topology.thm("OPEN_IN_OPEN_INTER"), @sets.thm("IN_INTER")]))
  let t5858 = @term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t5859 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])")
  let t5860 = @term_syntax.parse_term("INTER((p : (Cart[Real, N]) -> Bool), (u : (Cart[Real, N]) -> Bool))")
  let t5861 = @tactics.map_every(x5855 => @tactics.exists_tac(x5855), @list.List([@term_syntax.parse_term("INTER((p : (Cart[Real, N]) -> Bool), (t : (Cart[Real, N]) -> Bool))"), t5860, t5859, t5858]))
  let t5854 = @tactics.disch_then(@tactics.conjuncts_then2(x5847 => @tactics.label_tac("*", x5847), x5851 => @tactics.label_tac("+", x5851)))
  let t5845 = @tactics.replicate_tac(6, @tactics.disch_then(@tactics.conjuncts_then2(x5839 => @tactics.assume_tac(x5839), x5842 => @tactics.mp_tac(x5842))))
  let t5835 = @term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t5836 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])")
  let t5837 = @term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)")
  let t5838 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"), t5837, t5836, t5835]))
  let t6026 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])), t5838), t5845), t5854), t5861), t5862), t5868), t5869), @tactics.conj_tac), t5870), t5871), @tactics.conj_tac), t5873), t5877), t5881), t5882), @tactics.conj_tac), t5883), t5887), t5899), t5900), @tactics.conj_tac), t5909), t5910), @tactics.conj_tac), t5926), t5927), t5928), t5929), t5931), t5932), @tactics.strip_tac), t5939), t5940), t5945), t5946), t5947), t5948), t5951), t5952), t5953), t5954), t5958), t5959), t5963), t5967), t5969), t5976), t5977), t5984), t5991), t5993), t5994), t5998), t6025)
  let t5832 = @tactics.conv_tac(@vectors.vector_arith)
  let t5831 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL"), @vectors.thm("VECTOR_ADD_RID")]))
  let t5830 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSEST_POINT_SELF"), @topology.thm("CLOSEST_POINT_IN_SET"), @topology.thm("CLOSED_SUBSPACE"), @vectors.thm("SUBSPACE_IMP_NONEMPTY")]))
  let t5829 = @simp.asm_simp_tac(@list.List([@convex.thm("LINEAR_CLOSEST_POINT"), @vectors.thm("LINEAR_ADD"), @vectors.thm("LINEAR_SUB")]))
  let t5828 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, N]) + ((y : Cart[Real, N]) - closest_point((p : (Cart[Real, N]) -> Bool), y))"))
  let t5827 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(w : Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t5826 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSEST_POINT_IN_SET"), @topology.thm("CLOSED_SUBSPACE"), @vectors.thm("SUBSPACE_IMP_NONEMPTY")]))
  let t5822 = @term_syntax.parse_term("closest_point((p : (Cart[Real, N]) -> Bool), (y : Cart[Real, N]))")
  let t5825 = @tactics.disch_then(fn(x5824 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5823 : @kernel.Thm) => @bool.spec(t5822, x5823))(x5824))
  })
  let t5815 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("IMAGE((f : (_) -> _), (s : (_) -> Bool)) == (t : (_) -> Bool) → (∀ y : _, IN(y, t) → (∃ x : _, IN(x, s) && f(x) == y))")))
  let t5818 = @tactics.disch_then(fn(x5817 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5816 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(t5815(x5816))
    })(@bool.conjunct2(x5817))
  })
  let t5811 = @simp.asm_rewrite_tac(@list.List([]))
  let t5807 = @term_syntax.parse_term("closest_point((p : (Cart[Real, N]) -> Bool), (x : Cart[Real, N]))")
  let t5810 = @tactics.first_x_assum(fn(x5809 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5808 : @kernel.Thm) => @bool.spec(t5807, x5808))(x5809))
  })
  let t5803 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t5801 = @tactics.disch_then(x5798 => @tactics.subst1_tac(x5798))
  let t5797 = @simp.asm_simp_tac(@list.List([thm_store.get("has_derivative")]))
  let t5793 = @term_syntax.parse_term("closest_point((p : (Cart[Real, N]) -> Bool), (x : Cart[Real, N]))")
  let t5796 = @tactics.first_x_assum(fn(x5795 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5794 : @kernel.Thm) => @bool.spec(t5793, x5794))(x5795))
  })
  let t5789 = @simp.asm_simp_tac(@list.List([@convex.thm("LINEAR_CLOSEST_POINT"), @class.thm("ETA_AX")]))
  let t5788 = @tactics.match_mp_tac(@vectors.thm("LINEAR_COMPOSE"))
  let t5787 = @simp.gen_rewrite_tac(fn(x5784 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5785 = @equal.rand_conv(x5784)
    fn(x5786 : @kernel.Term) -> @kernel.Thm raise {
      s5785(x5786)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t5783 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_COMPOSE_SUB"), @vectors.thm("LINEAR_ID"), @convex.thm("LINEAR_CLOSEST_POINT"), @class.thm("ETA_AX")]))
  let t5802 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("LINEAR_COMPOSE_ADD")), t5783), t5787), t5788), t5789), t5796), t5797), t5801])
  let t5782 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("LINEAR_SURJECTIVE_RIGHT_INVERSE_EQ"))]))
  let t5777 = @drule.part_match(fn(x5776 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x5776))
  }, @vectors.thm("MATRIX_INVERTIBLE_RIGHT"))
  let t5833 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@determinants.thm("INVERTIBLE_DET_NZ"))])), fn(x5781 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5780 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5778 : @kernel.Term) -> @tactics.Tactic raise {
        @tactics.mp_tac(t5777(x5778))
      })((fn(x5779 : @tactics.Goal) -> @kernel.Term {
        x5779.1
      })(x5780))
    })(x5781)(x5781)
  }), t5782), @tactics.ants_tac), t5802), t5803), t5810), t5811), t5818), t5825), t5826), t5827), t5828), t5829), t5830), t5831), t5832)
  let t5772 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSEST_POINT_IN_SET"), @topology.thm("CLOSED_SUBSPACE"), @vectors.thm("SUBSPACE_IMP_NONEMPTY")]))
  let t5771 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("FORALL_IN_GSPEC")]))
  let t5770 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(thm_store.get("HAS_DERIVATIVE_WITHIN_SUBSET")))
  let t5769 = @tactics.disch_then(fn(x5768 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@bool.conjunct1(x5768))
  })
  let t5764 = @simp.asm_rewrite_tac(@list.List([]))
  let t5760 = @term_syntax.parse_term("closest_point((p : (Cart[Real, N]) -> Bool), (x : Cart[Real, N]))")
  let t5763 = @tactics.first_x_assum(fn(x5762 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5761 : @kernel.Thm) => @bool.spec(t5760, x5761))(x5762))
  })
  let t5756 = @tactics.disch_then(@tactics.match_mp_tac)
  let t5755 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_OPEN"), @sets.thm("IN_ELIM_THM")]))
  let t5754 = @simp.asm_simp_tac(@list.List([@trivia.thm("o_DEF"), thm_store.get("HAS_DERIVATIVE_LINEAR"), @convex.thm("LINEAR_CLOSEST_POINT")]))
  let t5748 = @term_syntax.parse_term("{(x : Cart[Real, N]) | IN(closest_point((p : (Cart[Real, N]) -> Bool), x), (s : (Cart[Real, N]) -> Bool))}")
  let t5749 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t5750 = @term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(closest_point((p : (Cart[Real, N]) -> Bool), (x : Cart[Real, N])))")
  let t5751 = @term_syntax.parse_term("closest_point((p : (Cart[Real, N]) -> Bool))")
  let t5752 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])")
  let t5753 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("closest_point((p : (Cart[Real, N]) -> Bool))"), t5752, t5751, t5750, t5749, t5748]), thm_store.get("DIFF_CHAIN_WITHIN")))
  let t5746 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_ID"), @convex.thm("LINEAR_CLOSEST_POINT"), @class.thm("ETA_AX")]))
  let t5745 = @tactics.match_mp_tac(@vectors.thm("LINEAR_COMPOSE_SUB"))
  let t5747 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_LINEAR")), t5745), t5746)])
  let t5834 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_ADD")), @tactics.conj_tac), t5747), t5753), t5754), t5755), t5756), t5763), t5764), t5769), t5770), t5771), t5772), t5833])
  let t5744 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t5742 = @meson.asm_meson_tac(@list.List([@metric.thm("OPEN_IN_IMP_SUBSET"), @sets.thm("SUBSET")]))
  let t5741 = @tactics.match_mp_tac(@topology.thm("CLOSEST_POINT_SELF"))
  let t5743 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("closest_point((p : (Cart[Real, N]) -> Bool), (a : Cart[Real, N])) == a"), fn(x5739 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5739
    @simp.asm_rewrite_tac(@list.List([th]))
  }), t5741), t5742), @tactics.disch_tac])
  let t5738 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t5736 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM")])), @tactics.disch_tac)
  let t5735 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSED_SUBSPACE"), @vectors.thm("SUBSPACE_IMP_NONEMPTY")]))
  let t5734 = @tactics.match_mp_tac(@topology.thm("CLOSEST_POINT_IN_SET"))
  let t5733 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_UNIV")]))
  let t5732 = @simp.asm_simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_ON"), @convex.thm("LINEAR_CLOSEST_POINT")]))
  let t5731 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5730 = @tactics.exists_tac(@term_syntax.parse_term("(p : (Cart[Real, N]) -> Bool)"))
  let t5729 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_IN_PREIMAGE_GEN"))
  let t5728 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@metric.thm("SUBTOPOLOGY_UNIV"))]))
  let t5737 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("OPEN_IN")])), t5728), t5729), t5730), t5731), t5732), t5733), @tactics.gen_tac), t5734), t5735), t5736])
  let t5727 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t5726 = @simp.rewrite_tac(@list.List([]))
  let t6027 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x5725 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x5725))
  })), t5726), t5727), @tactics.conj_tac), t5737), t5738), @tactics.conj_tac), t5743), t5744), @tactics.disch_tac), @tactics.conj_tac), t5834), t6026])
  let t5721 = @simp.rewrite_tac(@list.List([]))
  let t5717 = @term_syntax.parse_term("{(x : Cart[Real, N]) | IN(x, UNIV) && IN(closest_point((p : (Cart[Real, N]) -> Bool), x), (s : (Cart[Real, N]) -> Bool))}")
  let t5718 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t5719 = @term_syntax.parse_term("(h' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t5720 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(h : (Cart[Real, N]) -> Cart[Real, N])"), t5719, t5718, t5717]), thm_store.get("INVERSE_FUNCTION_THEOREM")))
  let t5715 = @term_syntax.parse_term("(h' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]) == ((x : Cart[Real, N]) => (h : Cart[Real, N]) => (f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(closest_point((p : (Cart[Real, N]) -> Bool), x), closest_point(p, h)) + (h - closest_point(p, h)))")
  let t5716 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(h : (Cart[Real, N]) -> Cart[Real, N]) == ((x : Cart[Real, N]) => (f : (Cart[Real, N]) -> Cart[Real, N])(closest_point((p : (Cart[Real, N]) -> Bool), x)) + (x - closest_point(p, x)))"), t5715]))
  let t6028 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5716), t5720), t5721), @tactics.ants_tac), t6027)
  thm_store.set("INVERSE_FUNCTION_THEOREM_SUBSPACE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ p : (Cart[Real, N]) -> Bool, ∀ a : Cart[Real, N], subspace(p) && open_in(subtopology(euclidean, p), s) && SUBSET(IMAGE(f, s), p) && IN(a, s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), within(at(x), p)) && IMAGE(f'(x), p) == p) → (∃ t : (Cart[Real, N]) -> Bool, ∃ u : (Cart[Real, N]) -> Bool, ∃ g : (Cart[Real, N]) -> Cart[Real, N], ∃ g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], open_in(subtopology(euclidean, p), t) && IN(a, t) && SUBSET(t, s) && open_in(subtopology(euclidean, p), u) && IN(f(a), u) && homeomorphism((t, u), (f, g)) && (∀ x : Cart[Real, N], IN(x, t) → has_derivative(f, f'(x), within(at(x), p)) && (∀ h : Cart[Real, N], IN(h, p) → f'(x, g'(f(x), h)) == h && g'(f(x), f'(x, h)) == h)) && (∀ y : Cart[Real, N], IN(y, u) → has_derivative(g, g'(y), within(at(y), p)) && (∀ h : Cart[Real, N], IN(h, p) → f'(g(y), g'(y, h)) == h && g'(y, f'(g(y), h)) == h)))"), t6028))
}

///|
/// INVERSE_FUNCTION_THEOREM_AFFINE
fn step_165() -> Unit raise {
  let t6352 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CONST"), thm_store.get("HAS_DERIVATIVE_ID")]))
  let t6351 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_ADD"))
  let t6350 = @simp.gen_rewrite_tac(fn(x6349 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6343 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6344 = @equal.land_conv(x6343)
      fn(x6345 : @kernel.Term) -> @kernel.Thm raise {
        s6344(x6345)
      }
    })((fn(x6346 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6347 = @equal.abs_conv(x6346)
      fn(x6348 : @kernel.Term) -> @kernel.Thm raise {
        s6347(x6348)
      }
    })(x6349))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_LID"))]))
  let t6341 = @simp.rewrite_tac(@list.List([@trivia.thm("I_DEF")]))
  let t6340 = @simp.asm_simp_tac(@list.List([@trivia.thm("I_DEF"), @vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) + (a + (x : Cart[Real, N])) == x"))]))
  let t6339 = @tactics.match_mp_tac(thm_store.get("DIFF_CHAIN_WITHIN"))
  let t6342 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x6336 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6337 = @equal.land_conv(x6336)
    fn(x6338 : @kernel.Term) -> @kernel.Thm raise {
      s6337(x6338)
    }
  }, @list.List([@equal.sym(@bool.conjunct2(@bool.spec_all(@trivia.thm("I_O_ID"))))])), t6339), t6340), t6341])
  let t6353 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DIFF_CHAIN_WITHIN")), @tactics.conj_tac), t6342), t6350), t6351), t6352)
  let t6328 = @simp.gen_rewrite_tac(fn(x6325 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6326 = @equal.land_conv(x6325)
    fn(x6327 : @kernel.Term) -> @kernel.Thm raise {
      s6326(x6327)
    }
  }, @list.List([@equal.sym(@bool.conjunct1(@bool.spec_all(@trivia.thm("I_O_ID"))))]))
  let t6329 = @tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])")), @tactics.disch_tac), t6328)
  let t6323 = @simp.gen_rewrite_tac(fn(x6320 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6321 = @equal.land_conv(x6320)
    fn(x6322 : @kernel.Term) -> @kernel.Thm raise {
      s6321(x6322)
    }
  }, @list.List([@equal.sym(@bool.conjunct1(@bool.spec_all(@trivia.thm("I_O_ID"))))]))
  let t6319 = @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (-a + (x : Cart[Real, N])) == x"))
  let t6324 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @class.thm("ETA_AX"), t6319])), t6323])
  let t6318 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N]) == o((x : Cart[Real, N]) => (a : Cart[Real, N]) + x, o(o((x : Cart[Real, N]) => -a + x, o(f, (x : Cart[Real, N]) => a + x)), (x : Cart[Real, N]) => -a + x))"), x6315 => @tactics.subst1_tac(x6315))
  let t6330 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])")), @tactics.disch_tac), t6318), t6324)
  let t6314 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) + (x : Cart[Real, N]) == x - a"))]))
  let t6313 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IMAGE_ID"), @vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) + (a + (x : Cart[Real, N])) == x"))]))
  let t6312 = @simp.gen_rewrite_tac(fn(x6311 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6305 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6306 = @equal.rand_conv(x6305)
      fn(x6307 : @kernel.Term) -> @kernel.Thm raise {
        s6306(x6307)
      }
    })((fn(x6308 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6309 = @equal.top_depth_conv(x6308)
      fn(x6310 : @kernel.Term) -> @kernel.Thm raise {
        s6309(x6310)
      }
    })(x6311))
  }, @list.List([@trivia.thm("o_DEF")]))
  let t6304 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o"))]))
  let t6303 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_ADD"), @topology.thm("CONTINUOUS_ON_ID"), @topology.thm("CONTINUOUS_ON_CONST")]))
  let t6302 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t6301 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_ADD"), @topology.thm("CONTINUOUS_ON_ID"), @topology.thm("CONTINUOUS_ON_CONST")]))
  let t6300 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t6299 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (a : Cart[Real, N]) == -a + x"))]))
  let t6296 = @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (-a + (x : Cart[Real, N])) == x"))
  let t6297 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @class.thm("ETA_AX"), t6296])), @tactics.all_tac])
  let t6298 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N]) == o((x : Cart[Real, N]) => (a : Cart[Real, N]) + x, o(o((x : Cart[Real, N]) => -a + x, o(f, (x : Cart[Real, N]) => a + x)), (x : Cart[Real, N]) => -a + x))"), x6293 => @tactics.subst1_tac(x6293)), t6297), @tactics.all_tac])
  let t6292 = @simp.simp_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) - (a : Cart[Real, N]) == (y : Cart[Real, N])) == (x == a + y)"))]))
  let t6291 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) + (x : Cart[Real, N]) == x - a"))]))
  let t6290 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @trivia.thm("o_THM"), @vectors.thm("IN_TRANSLATION_GALOIS"), @vectors.thm("VECTOR_ADD_SUB"), @vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) + (a + (x : Cart[Real, N])) == x"))]))
  let t6289 = @simp.rewrite_tac(@list.List([@topology.thm("HOMEOMORPHISM")]))
  let t6287 = @simp.gen_rewrite_rule(fn(x6286 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6286
  }, @list.List([@topology.thm("HOMEOMORPHISM")]))
  let t6331 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x6288 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6287(x6288))
  }), t6289), t6290), t6291), t6292), @tactics.strip_tac), @tactics.conj_tac), t6298), t6299), t6300), t6301), t6302), t6303), t6304), t6312), t6313), t6314)
  let t6332 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - (a : Cart[Real, N]) == -a + x"))]))
  let t6281 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_IN_TRANSLATION_EQ")]))
  let t6280 = @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (-a + (x : Cart[Real, N])) == x"))
  let t6282 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @sets.thm("IMAGE_ID"), t6280])), t6281])
  let t6333 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(p : (Cart[Real, N]) -> Bool) == IMAGE((x : Cart[Real, N]) => (a : Cart[Real, N]) + x, IMAGE((x : Cart[Real, N]) => -a + x, p))"), x6277 => @tactics.subst1_tac(x6277)), t6282)
  let t6334 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("TRANSLATION_SUBSET_GALOIS_LEFT")]))
  let t6275 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_IN_TRANSLATION_EQ")]))
  let t6274 = @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (-a + (x : Cart[Real, N])) == x"))
  let t6276 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @sets.thm("IMAGE_ID"), t6274])), t6275])
  let t6335 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(p : (Cart[Real, N]) -> Bool) == IMAGE((x : Cart[Real, N]) => (a : Cart[Real, N]) + x, IMAGE((x : Cart[Real, N]) => -a + x, p))"), x6271 => @tactics.subst1_tac(x6271)), t6276), t6334, t6333, t6332, t6331, t6330, t6329])
  let t6270 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6269 = @simp.asm_simp_tac(@list.List([]))
  let t6268 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("IN_TRANSLATION_GALOIS"), @sets.thm("FORALL_IN_IMAGE"), @trivia.thm("o_THM"), @vectors.thm("VECTOR_SUB_REFL"), @vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) + (a + (x : Cart[Real, N])) == x"))]))
  let t6264 = @term_syntax.parse_term("o((g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]), (x : Cart[Real, N]) => -(a : Cart[Real, N]) + x)")
  let t6265 = @term_syntax.parse_term("o((x : Cart[Real, N]) => (a : Cart[Real, N]) + x, o((g : (Cart[Real, N]) -> Cart[Real, N]), (x : Cart[Real, N]) => -a + x))")
  let t6266 = @term_syntax.parse_term("IMAGE((x : Cart[Real, N]) => (a : Cart[Real, N]) + x, (u : (Cart[Real, N]) -> Bool))")
  let t6267 = @tactics.map_every(x6261 => @tactics.exists_tac(x6261), @list.List([@term_syntax.parse_term("IMAGE((x : Cart[Real, N]) => (a : Cart[Real, N]) + x, (t : (Cart[Real, N]) -> Bool))"), t6266, t6265, t6264]))
  let t6257 = @term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t6258 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])")
  let t6259 = @term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)")
  let t6260 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"), t6259, t6258, t6257]))
  let t6255 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @trivia.thm("o_THM"), @vectors.thm("VECTOR_ADD_RID")]))
  let t6250 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CONST"), thm_store.get("HAS_DERIVATIVE_ID")]))
  let t6249 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_ADD"))
  let t6248 = @simp.gen_rewrite_tac(fn(x6247 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6241 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6242 = @equal.land_conv(x6241)
      fn(x6243 : @kernel.Term) -> @kernel.Thm raise {
        s6242(x6243)
      }
    })((fn(x6244 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6245 = @equal.abs_conv(x6244)
      fn(x6246 : @kernel.Term) -> @kernel.Thm raise {
        s6245(x6246)
      }
    })(x6247))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_LID"))]))
  let t6239 = @simp.rewrite_tac(@list.List([@trivia.thm("I_DEF")]))
  let t6237 = @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (-a + (x : Cart[Real, N])) == x"))
  let t6238 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @sets.thm("IMAGE_ID"), @trivia.thm("I_DEF"), t6237]))
  let t6236 = @tactics.match_mp_tac(thm_store.get("DIFF_CHAIN_WITHIN"))
  let t6240 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x6233 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6234 = @equal.land_conv(x6233)
    fn(x6235 : @kernel.Term) -> @kernel.Thm raise {
      s6234(x6235)
    }
  }, @list.List([@equal.sym(@bool.conjunct2(@bool.spec_all(@trivia.thm("I_O_ID"))))])), t6236), t6238), t6239])
  let t6232 = @tactics.match_mp_tac(thm_store.get("DIFF_CHAIN_WITHIN"))
  let t6231 = @simp.gen_rewrite_tac(fn(x6228 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6229 = @equal.land_conv(x6228)
    fn(x6230 : @kernel.Term) -> @kernel.Thm raise {
      s6229(x6230)
    }
  }, @list.List([@equal.sym(@bool.conjunct1(@bool.spec_all(@trivia.thm("I_O_ID"))))]))
  let t6227 = @simp.asm_rewrite_tac(@list.List([]))
  let t6226 = @simp.asm_rewrite_tac(@list.List([]))
  let t6222 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t6225 = @tactics.first_x_assum(fn(x6224 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6223 : @kernel.Thm) => @bool.spec(t6222, x6223))(x6224))
  })
  let t6218 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t6251 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @trivia.thm("o_THM"), @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (-a + (x : Cart[Real, N])) == x"))])), t6218), @tactics.disch_tac), t6225), t6226), @tactics.strip_tac), t6227), t6231), t6232), @tactics.conj_tac), t6240), t6248), t6249), t6250)
  let t6252 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("IN_TRANSLATION_GALOIS"), @vectors.vector_arith(@term_syntax.parse_term("vec(0) - -(a : Cart[Real, N]) == a"))]))
  let t6216 = @vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (-a + (x : Cart[Real, N])) == x"))
  let t6217 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @equal.gsym(@sets.thm("IMAGE_o")), @sets.thm("IMAGE_ID"), @sets.thm("SUBSET_REFL"), t6216]))
  let t6215 = @tactics.match_mp_tac(@sets.thm("IMAGE_SUBSET"))
  let t6214 = @simp.asm_rewrite_tac(@list.List([]))
  let t6212 = @term_syntax.parse_term("IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))")
  let t6213 = @tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t6212)
  let t6211 = @tactics.match_mp_tac(@sets.thm("IMAGE_SUBSET"))
  let t6253 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IMAGE_o")])), t6211), t6213), t6214), t6215), t6217)
  let t6210 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @metric.thm("OPEN_IN_IMP_SUBSET")]))
  let t6209 = @tactics.match_mp_tac(@convex.thm("AFFINE_DIFFS_SUBSPACE"))
  let t6208 = @equal.gsym(@sets.thm("SIMPLE_IMAGE"))
  let t6254 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("-(a : Cart[Real, N]) + (x : Cart[Real, N]) == x - a")), t6208])), t6209), t6210), t6253, t6252, t6251])
  let t6256 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6254), t6255])
  let t6207 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_IN_TRANSLATION_EQ")]))
  let t6199 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)")
  let t6200 = @term_syntax.parse_term("IMAGE((x : Cart[Real, N]) => -(a : Cart[Real, N]) + x, (p : (Cart[Real, N]) -> Bool))")
  let t6201 = @term_syntax.parse_term("IMAGE((x : Cart[Real, N]) => -(a : Cart[Real, N]) + x, (s : (Cart[Real, N]) -> Bool))")
  let t6202 = @term_syntax.parse_term("o((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]), (x : Cart[Real, N]) => (a : Cart[Real, N]) + x)")
  let t6203 = @list.List([@term_syntax.parse_term("o((x : Cart[Real, N]) => -(a : Cart[Real, N]) + x, o((f : (Cart[Real, N]) -> Cart[Real, N]), (x : Cart[Real, N]) => a + x))"), t6202, t6201, t6200, t6199])
  let t6206 = @tactics.first_x_assum(fn(x6205 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6204 : @kernel.Thm) => @bool.ispecl(t6203, x6204))(x6205))
  })
  let t6354 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6206), t6207), @tactics.ants_tac), t6256), t6260), @tactics.strip_tac), t6267), t6268), t6269), t6270), t6335), t6353)
  let t6195 = @meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))
  let t6194 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_OPEN_IN")])), @tactics.all_tac])
  let t6193 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("HAS_DERIVATIVE_WITHIN_OPEN_IN")]))])
  let t6192 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("homeomorphism")])), @tactics.all_tac])
  let t6191 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (t : (Cart[Real, N]) -> Bool)) == (u : (Cart[Real, N]) -> Bool)"), x6188 => @tactics.subst1_tac(x6188))
  let t6187 = @simp.asm_simp_tac(@list.List([]))
  let t6181 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t6182 = @term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)")
  let t6183 = @term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))")
  let t6184 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])")
  let t6185 = @term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N]))")
  let t6186 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t6185, t6184, t6183, t6182, t6181]), thm_store.get("HAS_DERIVATIVE_INVERSE_WITHIN")))
  let t6180 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t6178 = @simp.asm_simp_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t6179 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("homeomorphism")])), t6178])
  let t6177 = @tactics.subgoal_then(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool) == IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (t : (Cart[Real, N]) -> Bool))"), x6174 => @tactics.subst1_tac(x6174))
  let t6173 = @simp.asm_simp_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @trivia.thm("o_THM"), @sets.thm("SUBSET")]))
  let t6172 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")])))
  let t6169 = @simp.gen_rewrite_rule(fn(x6168 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6168
  }, @list.List([@topology.thm("HOMEOMORPHISM")]))
  let t6171 = @tactics.first_assum(fn(x6170 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6169(x6170))
  })
  let t6164 = @tactics.exists_tac(@term_syntax.parse_term("o((g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]), (g : (Cart[Real, N]) -> Cart[Real, N]))"))
  let t6163 = @tactics.x_gen_tac(@term_syntax.parse_term("(g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])"))
  let t6162 = @simp.rewrite_tac(@list.List([@class.thm("SKOLEM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t6160 = @simp.gen_rewrite_tac(fn(x6159 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6153 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6154 = @equal.land_conv(x6153)
      fn(x6155 : @kernel.Term) -> @kernel.Thm raise {
        s6154(x6155)
      }
    })((fn(x6156 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6157 = @equal.once_depth_conv(x6156)
      fn(x6158 : @kernel.Term) -> @kernel.Thm raise {
        s6157(x6158)
      }
    })(x6159))
  }, @list.List([@class.thm("RIGHT_IMP_EXISTS_THM")]))
  let t6152 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative"), @sets.thm("SUBSET")]))
  let t6151 = @simp.rewrite_tac(@list.List([@determinants.thm("INVERTIBLE_DET_NZ")]))
  let t6146 = @drule.part_match(fn(x6145 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x6145))
  }, @vectors.thm("MATRIX_INVERTIBLE"))
  let t6161 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x6150 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x6149 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x6147 : @kernel.Term) -> @tactics.Tactic raise {
        @tactics.mp_tac(t6146(x6147))
      })((fn(x6148 : @tactics.Goal) -> @kernel.Term {
        x6148.1
      })(x6149))
    })(x6150)(x6150)
  }), t6151), t6152), t6160])
  let t6141 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, N], IN(x, (t : (Cart[Real, N]) -> Bool)) → (∃ g : (Cart[Real, N]) -> Cart[Real, N], linear(g) && o((f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(x), g) == I && o(g, f'(x)) == I)"), x6138 => @tactics.mp_tac(x6138))
  let t6137 = @simp.asm_rewrite_tac(@list.List([]))
  let t6136 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t6134 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x6128 => @tactics.assume_tac(x6128), x6131 => @tactics.mp_tac(x6131))))
  let t6127 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t6126 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"))
  let t6125 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t6124 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : (Cart[Real, N]) -> Bool)"))
  let t6123 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t6122 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"))
  let t6121 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t6117 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t6116 = @simp.asm_rewrite_tac(@list.List([]))
  let t6115 = @tactics.match_mp_tac(@vectors.thm("SUBSPACE_SUB"))
  let t6114 = @simp.asm_rewrite_tac(@list.List([]))
  let t6113 = @tactics.match_mp_tac(@vectors.thm("SUBSPACE_MUL"))
  let t6112 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Real)"))
  let t6111 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_LIFT"), @vectors.thm("LIFT_DROP"), @sets.thm("IN_ELIM_THM")]))
  let t6118 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@metric.thm("EVENTUALLY_MONO"))), t6111), t6112), @tactics.disch_tac), t6113), t6114), t6115), t6116), t6117)
  let t6110 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_ON_ID")]))
  let t6109 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_VMUL"))
  let t6108 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t6107 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_ADD"))
  let t6106 = @simp.asm_simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @vectors.thm("SUBSPACE_ADD"), @vectors.thm("SUBSPACE_MUL")]))
  let t6105 = @simp.asm_rewrite_tac(@list.List([]))
  let t6104 = @tactics.exists_tac(@term_syntax.parse_term("(p : (Cart[Real, N]) -> Bool)"))
  let t6103 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_OPEN_IN_PREIMAGE_GEN"))
  let t6102 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x)} == {(x : _) | IN(x, UNIV) && P(x)}"))]))
  let t6101 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@metric.thm("SUBTOPOLOGY_UNIV"))]))
  let t6100 = @simp.once_rewrite_tac(@list.List([@topology.thm("OPEN_IN")]))
  let t6099 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_RID")]))
  let t6098 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @vectors.thm("DROP_VEC"), @vectors.thm("VECTOR_MUL_LZERO")]))
  let t6119 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("EVENTUALLY_IN_OPEN")), t6098), t6099), t6100), t6101), t6102), t6103), t6104), t6105), t6106), t6107), t6108), t6109), t6110), t6118])
  let t6097 = @tactics.subgoal_then(@term_syntax.parse_term("eventually((r : Cart[Real, Unit]) => IN(r, {(q : Cart[Real, Unit]) | IN((x : Cart[Real, N]) + op_pct(drop(q), (z : Cart[Real, N])), (s : (Cart[Real, N]) -> Bool))}), at(vec(0)))"), x6094 => @tactics.mp_tac(x6094))
  let t6093 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSED_SUBSPACE"), @topology.thm("TRIVIAL_LIMIT_AT")]))
  let t6091 = @simp.rewrite_rule(@list.List([@theorems.thm("CONJ_ASSOC")]))(@topology.thm("LIM_IN_CLOSED_SET"))
  let t6092 = @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(t6091))
  let t6090 = @simp.asm_simp_tac(@list.List([@vectors.thm("SUBSPACE_ADD"), @vectors.thm("SUBSPACE_MUL"), @sets.thm("UNIV_GSPEC"), @topology.thm("WITHIN_UNIV")]))
  let t6089 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t6088 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : Cart[Real, N]), (p : (Cart[Real, N]) -> Bool))"), x6085 => @tactics.assume_tac(x6085))
  let t6082 = @drule.match_mp(@metric.thm("OPEN_IN_IMP_SUBSET"))
  let t6084 = @tactics.first_assum(fn(x6083 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t6082(x6083))
  })
  let t6076 = @drule.match_mp(thm_store.get("GATEAUX_DERIVATIVE_WITHIN"))
  let t6073 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t6078 = @tactics.first_assum(fn(x6077 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x6075 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x6074 : @kernel.Thm) => @bool.spec(t6073, x6074))(x6075))
    })(t6076(x6077))
  })
  let t6069 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, N])"))
  let t6068 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t6066 = @meson.meson_tac(@list.List([]))
  let t6065 = @simp.asm_rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))
  let t6063 = @drule.match_mp(@vectors.thm("MATRIX_INVERTIBLE_LEFT"))
  let t6067 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x6064 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6063(x6064))
  }), t6065), t6066)])
  let t6059 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t6056 = @simp.rewrite_rule(@list.List([thm_store.get("has_derivative")]))
  let t6058 = @tactics.first_assum(fn(x6057 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x6055 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.assume_tac(@bool.conjunct1(x6055))
    })(t6056(x6057))
  })
  let t6051 = @tactics.match_mp_tac(@vectors.thm("LINEAR_INJECTIVE_IMP_SURJECTIVE_ON"))
  let t6050 = @simp.asm_rewrite_tac(@list.List([]))
  let t6049 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@determinants.thm("INVERTIBLE_DET_NZ"))]))
  let t6045 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t6048 = @tactics.first_x_assum(fn(x6047 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6046 : @kernel.Thm) => @bool.spec(t6045, x6046))(x6047))
  })
  let t6120 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])")), @tactics.disch_tac), t6048), t6049), @tactics.strip_tac), t6050), t6051), t6058), t6059), @tactics.conj_tac), t6067), t6068), t6069), @tactics.disch_tac), t6078), t6084), t6088), t6089), t6090), t6092), t6093), t6097), t6119), @tactics.all_tac])
  let t6041 = @simp.asm_rewrite_tac(@list.List([]))
  let t6036 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t6037 = @term_syntax.parse_term("(p : (Cart[Real, N]) -> Bool)")
  let t6038 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t6039 = @term_syntax.parse_term("(f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])")
  let t6040 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t6039, t6038, t6037, t6036]), thm_store.get("INVERSE_FUNCTION_THEOREM_SUBSPACE")))
  let t6355 = @tactics.thenl(fn(x6035 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x6029 : @tactics.Goal) -> @tactics.Tactic raise {
      let (_, w) = x6029
      let t6031 = @term_syntax.parse_term("(affine : ((Cart[Real, N]) -> Bool) -> Bool)")
      @tactics.subgoal_then(@basics.subst(@list.List([(@term_syntax.parse_term("(subspace : ((Cart[Real, N]) -> Bool) -> Bool)"), t6031)]), w), x6032 => @tactics.assume_tac(x6032))
    })(x6035)(x6035)
  }, @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6040), t6041), @tactics.ants_tac), t6120), t6121), t6122), t6123), t6124), t6125), t6126), t6127), t6134), t6136), t6137), t6141), t6161), t6162), t6163), @tactics.disch_tac), t6164), t6171), t6172), t6173), @tactics.strip_tac), t6177), t6179), t6180), @tactics.disch_tac), t6186), t6187), t6191), t6192), @tactics.ants_tac), t6193), @tactics.conj_tac), t6194), t6195), t6354]))
  thm_store.set("INVERSE_FUNCTION_THEOREM_AFFINE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, ∀ p : (Cart[Real, N]) -> Bool, ∀ a : Cart[Real, N], affine(p) && open_in(subtopology(euclidean, p), s) && SUBSET(IMAGE(f, s), p) && IN(a, s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(f, f'(x), within(at(x), p)) && !(det(matrix(f'(x))) == real_of_num(0))) → (∃ t : (Cart[Real, N]) -> Bool, ∃ u : (Cart[Real, N]) -> Bool, ∃ g : (Cart[Real, N]) -> Cart[Real, N], ∃ g' : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], open_in(subtopology(euclidean, p), t) && IN(a, t) && SUBSET(t, s) && open_in(subtopology(euclidean, p), u) && IN(f(a), u) && homeomorphism((t, u), (f, g)) && (∀ x : Cart[Real, N], IN(x, t) → has_derivative(f, f'(x), within(at(x), p)) && o(f'(x), g'(f(x))) == I && o(g'(f(x)), f'(x)) == I) && (∀ y : Cart[Real, N], IN(y, u) → has_derivative(g, g'(y), within(at(y), p)) && o(f'(g(y)), g'(y)) == I && o(g'(y), f'(g(y))) == I))"), t6355))
}

///|
/// Multivariate/derivatives.ml:5146
fn step_166() -> Unit {
  @printer.parse_as_infix("has_vector_derivative", (12L, "right"))
}

///|
/// has_vector_derivative
fn step_167() -> Unit raise {
  thm_store.set("has_vector_derivative", @pair.new_definition(@term_syntax.parse_term("(has_vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, _], Cart[Real, _], Net[Cart[Real, Unit]]) -> Bool)((f : (Cart[Real, Unit]) -> Cart[Real, _]), (f' : Cart[Real, _]), (net : Net[Cart[Real, Unit]])) == has_derivative(f, (x : Cart[Real, Unit]) => op_pct(drop(x), f'), net)")))
}

///|
/// vector_derivative
fn step_168() -> Unit raise {
  thm_store.set("vector_derivative", @pair.new_definition(@term_syntax.parse_term("(vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, N], Net[Cart[Real, Unit]]) -> Cart[Real, N])((f : (Cart[Real, Unit]) -> Cart[Real, N]), (net : Net[Cart[Real, Unit]])) == select((f' : Cart[Real, N]) => has_vector_derivative(f, f', net))")))
}

///|
/// VECTOR_DERIVATIVE_WORKS
fn step_169() -> Unit raise {
  let t6369 = @simp.asm_rewrite_tac(@list.List([]))
  let t6368 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("has_derivative")])))
  let t6367 = @tactics.match_mp_tac(@vectors.thm("LINEAR_FROM_REALS"))
  let t6366 = @simp.rewrite_tac(@list.List([thm_store.get("jacobian")]))
  let t6365 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t6364 = @tactics.first_assum(x6361 => @tactics.mp_tac(x6361))
  let t6360 = @tactics.exists_tac(@term_syntax.parse_term("column(1, jacobian((f : (Cart[Real, Unit]) -> Cart[Real, N]), (net : Net[Cart[Real, Unit]])))"))
  let t6359 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("FRECHET_DERIVATIVE_WORKS"), thm_store.get("differentiable")]))])
  let t6358 = @simp.simp_tac(@list.List([thm_store.get("FRECHET_DERIVATIVE_WORKS"), thm_store.get("has_vector_derivative")]))
  let t6357 = @tactics.conv_tac(@equal.rand_conv(@class.select_conv))
  let t6356 = @simp.rewrite_tac(@list.List([thm_store.get("vector_derivative")]))
  let t6370 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6356), t6357), t6358), @tactics.eq_tac), t6359), @tactics.disch_tac), t6360), t6364), t6365), @tactics.ap_thm_tac), @tactics.ap_term_tac), t6366), t6367), t6368), t6369)
  thm_store.set("VECTOR_DERIVATIVE_WORKS", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, Unit]], ∀ f : (Cart[Real, Unit]) -> Cart[Real, N], differentiable(f, net) == has_vector_derivative(f, vector_derivative(f, net), net)"), t6370))
}

///|
/// VECTOR_DIFFERENTIABLE
fn step_170() -> Unit raise {
  let t6371 = @meson.meson_tac(@list.List([thm_store.get("differentiable"), thm_store.get("has_vector_derivative"), thm_store.get("VECTOR_DERIVATIVE_WORKS")]))
  thm_store.set("VECTOR_DIFFERENTIABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ net : Net[Cart[Real, Unit]], differentiable(f, net) == (∃ f' : Cart[Real, _], has_vector_derivative(f, f', net))"), t6371))
}

///|
/// HAS_VECTOR_DERIVATIVE_IMP_DIFFERENTIABLE
fn step_171() -> Unit raise {
  let t6372 = @meson.meson_tac(@list.List([thm_store.get("VECTOR_DIFFERENTIABLE")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_IMP_DIFFERENTIABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, _], ∀ net : Net[Cart[Real, Unit]], has_vector_derivative(f, f', net) → differentiable(f, net)"), t6372))
}

///|
/// VECTOR_DERIVATIVE_UNIQUE_AT
fn step_172() -> Unit raise {
  let t6387 = @simp.simp_tac(@list.List([@vectors.thm("VEC_COMPONENT"), @cart.thm("DIMINDEX_1"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_MUL_LID")]))
  let t6383 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(1)")
  let t6386 = @tactics.disch_then(fn(x6385 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6384 : @kernel.Thm) => @bool.spec(t6383, x6384))(x6385))
  })
  let t6379 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t6378 = @simp.asm_simp_tac(@list.List([@cart.thm("DIMINDEX_1"), @arith.thm("LE_ANTISYM"), @vectors.thm("drop")]))
  let t6374 = @term_syntax.parse_term("(x : Cart[Real, Unit])")
  let t6375 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => op_pct(drop(x), (f'' : Cart[Real, N]))")
  let t6376 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => op_pct(drop(x), (f' : Cart[Real, N]))")
  let t6377 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, N])"), t6376, t6375, t6374]), thm_store.get("FRECHET_DERIVATIVE_UNIQUE_AT")))
  let t6373 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6388 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative"), @vectors.thm("drop")])), t6373), t6377), t6378), t6379), t6386), t6387)
  thm_store.set("VECTOR_DERIVATIVE_UNIQUE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ x : Cart[Real, Unit], ∀ f' : Cart[Real, N], ∀ f'' : Cart[Real, N], has_vector_derivative(f, f', at(x)) && has_vector_derivative(f, f'', at(x)) → f' == f''"), t6388))
}

///|
/// VECTOR_DERIVATIVE_AT
fn step_173() -> Unit raise {
  let t6397 = @meson.asm_meson_tac(@list.List([]))
  let t6396 = @tactics.conv_tac(@class.select_conv)
  let t6395 = @simp.asm_rewrite_tac(@list.List([thm_store.get("vector_derivative")]))
  let t6393 = @term_syntax.parse_term("(x : Cart[Real, Unit])")
  let t6394 = @tactics.map_every(x6390 => @tactics.exists_tac(x6390), @list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, N])"), t6393]))
  let t6389 = @tactics.match_mp_tac(thm_store.get("VECTOR_DERIVATIVE_UNIQUE_AT"))
  let t6398 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6389), t6394), t6395), t6396), t6397)
  thm_store.set("VECTOR_DERIVATIVE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, N], ∀ x : Cart[Real, Unit], has_vector_derivative(f, f', at(x)) → vector_derivative(f, at(x)) == f'"), t6398))
}

///|
/// HAS_VECTOR_DERIVATIVE_COMPONENTWISE_WITHIN
fn step_174() -> Unit raise {
  let t6404 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("LIFT_CMUL")]))
  let t6403 = @simp.gen_rewrite_tac(fn(x6400 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6401 = @equal.land_conv(x6400)
    fn(x6402 : @kernel.Term) -> @kernel.Thm raise {
      s6401(x6402)
    }
  }, @list.List([thm_store.get("HAS_DERIVATIVE_COMPONENTWISE_WITHIN")]))
  let t6399 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative")]))
  let t6405 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6399), t6403), t6404)
  thm_store.set("HAS_VECTOR_DERIVATIVE_COMPONENTWISE_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, N], ∀ a : Cart[Real, Unit], ∀ s : (Cart[Real, Unit]) -> Bool, (has_vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, N], Cart[Real, N], Net[Cart[Real, Unit]]) -> Bool)(f, f', (within : (Net[Cart[Real, Unit]], (Cart[Real, Unit]) -> Bool) -> Net[Cart[Real, Unit]])((at : (Cart[Real, Unit]) -> Net[Cart[Real, Unit]])(a), s)) == (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (has_vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, Unit], Cart[Real, Unit], Net[Cart[Real, Unit]]) -> Bool)((x : Cart[Real, Unit]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f(x), i)), lift((op_dollar : (Cart[Real, N], Num) -> Real)(f', i)), (within : (Net[Cart[Real, Unit]], (Cart[Real, Unit]) -> Bool) -> Net[Cart[Real, Unit]])((at : (Cart[Real, Unit]) -> Net[Cart[Real, Unit]])(a), s)))"), t6405))
}

///|
/// HAS_VECTOR_DERIVATIVE_COMPONENTWISE_AT
fn step_175() -> Unit raise {
  let t6411 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("LIFT_CMUL")]))
  let t6410 = @simp.gen_rewrite_tac(fn(x6407 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6408 = @equal.land_conv(x6407)
    fn(x6409 : @kernel.Term) -> @kernel.Thm raise {
      s6408(x6409)
    }
  }, @list.List([thm_store.get("HAS_DERIVATIVE_COMPONENTWISE_AT")]))
  let t6406 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative")]))
  let t6412 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6406), t6410), t6411)
  thm_store.set("HAS_VECTOR_DERIVATIVE_COMPONENTWISE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, N], ∀ a : Cart[Real, Unit], (has_vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, N], Cart[Real, N], Net[Cart[Real, Unit]]) -> Bool)(f, f', (at : (Cart[Real, Unit]) -> Net[Cart[Real, Unit]])(a)) == (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (has_vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, Unit], Cart[Real, Unit], Net[Cart[Real, Unit]]) -> Bool)((x : Cart[Real, Unit]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f(x), i)), lift((op_dollar : (Cart[Real, N], Num) -> Real)(f', i)), (at : (Cart[Real, Unit]) -> Net[Cart[Real, Unit]])(a)))"), t6412))
}

///|
/// HAS_VECTOR_DERIVATIVE_LIFT_COMPONENT_WITHIN
fn step_176() -> Unit raise {
  let t6413 = @meson.meson_tac(@list.List([thm_store.get("HAS_VECTOR_DERIVATIVE_COMPONENTWISE_WITHIN")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_LIFT_COMPONENT_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, N], ∀ a : Cart[Real, Unit], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ i : Num, (has_vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, N], Cart[Real, N], Net[Cart[Real, Unit]]) -> Bool)(f, f', (within : (Net[Cart[Real, Unit]], (Cart[Real, Unit]) -> Bool) -> Net[Cart[Real, Unit]])((at : (Cart[Real, Unit]) -> Net[Cart[Real, Unit]])(a), s)) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (has_vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, Unit], Cart[Real, Unit], Net[Cart[Real, Unit]]) -> Bool)((x : Cart[Real, Unit]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f(x), i)), lift((op_dollar : (Cart[Real, N], Num) -> Real)(f', i)), (within : (Net[Cart[Real, Unit]], (Cart[Real, Unit]) -> Bool) -> Net[Cart[Real, Unit]])((at : (Cart[Real, Unit]) -> Net[Cart[Real, Unit]])(a), s))"), t6413))
}

///|
/// HAS_VECTOR_DERIVATIVE_LIFT_COMPONENT_AT
fn step_177() -> Unit raise {
  let t6414 = @meson.meson_tac(@list.List([thm_store.get("HAS_VECTOR_DERIVATIVE_COMPONENTWISE_AT")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_LIFT_COMPONENT_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, N], ∀ a : Cart[Real, Unit], ∀ i : Num, (has_vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, N], Cart[Real, N], Net[Cart[Real, Unit]]) -> Bool)(f, f', (at : (Cart[Real, Unit]) -> Net[Cart[Real, Unit]])(a)) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (has_vector_derivative : ((Cart[Real, Unit]) -> Cart[Real, Unit], Cart[Real, Unit], Net[Cart[Real, Unit]]) -> Bool)((x : Cart[Real, Unit]) => lift((op_dollar : (Cart[Real, N], Num) -> Real)(f(x), i)), lift((op_dollar : (Cart[Real, N], Num) -> Real)(f', i)), (at : (Cart[Real, Unit]) -> Net[Cart[Real, Unit]])(a))"), t6414))
}

///|
/// HAS_VECTOR_DERIVATIVE_WITHIN_1D
fn step_178() -> Unit raise {
  let t6443 = @tactics.conv_tac(@vectors.vector_arith)
  let t6442 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6441 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t6440 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t6439 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @vectors.thm("DROP_SUB"), @vectors.thm("DROP_EQ"), @realax.thm("REAL_MUL_LINV"), @realarith.thm("REAL_SUB_0")]))
  let t6438 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_LDISTRIB"), @vectors.thm("VECTOR_SUB_LDISTRIB")]))
  let t6437 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DIST_NZ")), @vectors.thm("VECTOR_SUB_EQ")]))
  let t6436 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_WITHIN")]))
  let t6435 = @tactics.match_mp_tac(@topology.thm("LIM_EVENTUALLY"))
  let t6434 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_EQ"))
  let t6433 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("LIM_NULL_NORM"))]))
  let t6431 = @equal.gsym(@vectors.thm("NORM_MUL"))
  let t6432 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_1")), t6431]))
  let t6430 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_1"), @equal.gsym(@real.thm("REAL_ABS_INV"))]))
  let t6429 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t6428 = @simp.gen_rewrite_tac(fn(x6425 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6426 = @equal.land_conv(x6425)
    fn(x6427 : @kernel.Term) -> @kernel.Thm raise {
      s6426(x6427)
    }
  }, @list.List([@topology.thm("LIM_NULL_NORM")]))
  let t6424 = @simp.gen_rewrite_tac(fn(x6423 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6417 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6418 = @equal.rand_conv(x6417)
      fn(x6419 : @kernel.Term) -> @kernel.Thm raise {
        s6418(x6419)
      }
    })((fn(x6420 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6421 = @equal.once_depth_conv(x6420)
      fn(x6422 : @kernel.Term) -> @kernel.Thm raise {
        s6421(x6422)
      }
    })(x6423))
  }, @list.List([@topology.thm("LIM_NULL")]))
  let t6416 = @simp.simp_tac(@list.List([@vectors.thm("LINEAR_VMUL_DROP"), @vectors.thm("LINEAR_ID")]))
  let t6415 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative"), thm_store.get("has_derivative_within")]))
  let t6444 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6415), t6416), t6424), t6428), t6429), t6430), t6432), t6433), t6434), t6435), t6436), t6437), t6438), t6439), t6440), t6441), t6442), t6443)
  thm_store.set("HAS_VECTOR_DERIVATIVE_WITHIN_1D", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ x : Cart[Real, Unit], has_vector_derivative(f, (f' : Cart[Real, N]), within(at(x), s)) == op_minus_minus_gt((y : Cart[Real, Unit]) => op_pct(inv(drop(y - x)), f(y) - f(x)), f', within(at(x), s))"), t6444))
}

///|
/// HAS_VECTOR_DERIVATIVE_AT_1D
fn step_179() -> Unit raise {
  let t6445 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_VECTOR_DERIVATIVE_WITHIN_1D")]))
  let t6446 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("WITHIN_UNIV"))])), t6445)
  thm_store.set("HAS_VECTOR_DERIVATIVE_AT_1D", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ x : Cart[Real, Unit], has_vector_derivative(f, (f' : Cart[Real, N]), at(x)) == op_minus_minus_gt((y : Cart[Real, Unit]) => op_pct(inv(drop(y - x)), f(y) - f(x)), f', at(x))"), t6446))
}

///|
/// VECTOR_DERIVATIVE_UNIQUE_WITHIN
fn step_180() -> Unit raise {
  let t6447 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_VECTOR_DERIVATIVE_WITHIN_1D"), @topology.thm("LIM_UNIQUE")]))
  thm_store.set("VECTOR_DERIVATIVE_UNIQUE_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ x : Cart[Real, Unit], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ f' : Cart[Real, N], ∀ f'' : Cart[Real, N], !trivial_limit(within(at(x), s)) && has_vector_derivative(f, f', within(at(x), s)) && has_vector_derivative(f, f'', within(at(x), s)) → f' == f''"), t6447))
}

///|
/// VECTOR_DERIVATIVE_UNIQUE_WITHIN_CLOSED_INTERVAL
fn step_181() -> Unit raise {
  let t6453 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_REFL")]))
  let t6452 = @simp.asm_rewrite_tac(@list.List([@topology.thm("TRIVIAL_LIMIT_WITHIN"), @convex.thm("LIMIT_POINT_OF_INTERVAL")]))
  let t6451 = @tactics.disch_then(@tactics.match_mp_tac)
  let t6448 = @term_syntax.parse_term("interval([((a : Cart[Real, Unit]), (b : Cart[Real, Unit]))])")
  let t6449 = @term_syntax.parse_term("(x : Cart[Real, Unit])")
  let t6450 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, N])"), t6449, t6448]), thm_store.get("VECTOR_DERIVATIVE_UNIQUE_WITHIN")))
  let t6454 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6450), t6451), t6452), t6453)
  thm_store.set("VECTOR_DERIVATIVE_UNIQUE_WITHIN_CLOSED_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ a : Cart[Real, Unit], ∀ b : Cart[Real, Unit], ∀ x : Cart[Real, Unit], ∀ f' : Cart[Real, N], ∀ f'' : Cart[Real, N], drop(a) < drop(b) && IN(x, interval([(a, b)])) && has_vector_derivative(f, f', within(at(x), interval([(a, b)]))) && has_vector_derivative(f, f'', within(at(x), interval([(a, b)]))) → f' == f''"), t6454))
}

///|
/// VECTOR_DERIVATIVE_WITHIN_CLOSED_INTERVAL
fn step_182() -> Unit raise {
  let t6455 = @meson.asm_meson_tac(@list.List([thm_store.get("VECTOR_DERIVATIVE_UNIQUE_WITHIN_CLOSED_INTERVAL"), thm_store.get("VECTOR_DERIVATIVE_WORKS"), thm_store.get("differentiable"), thm_store.get("has_vector_derivative")]))
  thm_store.set("VECTOR_DERIVATIVE_WITHIN_CLOSED_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, N], ∀ x : Cart[Real, Unit], ∀ a : Cart[Real, Unit], ∀ b : Cart[Real, Unit], drop(a) < drop(b) && IN(x, interval([(a, b)])) && has_vector_derivative(f, f', within(at(x), interval([(a, b)]))) → vector_derivative(f, within(at(x), interval([(a, b)]))) == f'"), t6455))
}

///|
/// HAS_VECTOR_DERIVATIVE_WITHIN_SUBSET
fn step_183() -> Unit raise {
  let t6456 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative"), thm_store.get("HAS_DERIVATIVE_WITHIN_SUBSET")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_WITHIN_SUBSET", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ t : (Cart[Real, Unit]) -> Bool, ∀ x : Cart[Real, Unit], has_vector_derivative(f, (f' : Cart[Real, _]), within(at(x), s)) && SUBSET(t, s) → has_vector_derivative(f, f', within(at(x), t))"), t6456))
}

///|
/// HAS_VECTOR_DERIVATIVE_CONST
fn step_184() -> Unit raise {
  let t6457 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), thm_store.get("HAS_DERIVATIVE_CONST")]))
  let t6458 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative")])), t6457)
  thm_store.set("HAS_VECTOR_DERIVATIVE_CONST", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, _], ∀ net : Net[Cart[Real, Unit]], has_vector_derivative((x : Cart[Real, Unit]) => c, vec(0), net)"), t6458))
}

///|
/// VECTOR_DERIVATIVE_CONST_AT
fn step_185() -> Unit raise {
  let t6460 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_VECTOR_DERIVATIVE_CONST")]))
  let t6459 = @tactics.match_mp_tac(thm_store.get("VECTOR_DERIVATIVE_AT"))
  let t6461 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6459), t6460)
  thm_store.set("VECTOR_DERIVATIVE_CONST_AT", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, N], ∀ a : Cart[Real, Unit], vector_derivative((x : Cart[Real, Unit]) => c, at(a)) == vec(0)"), t6461))
}

///|
/// HAS_VECTOR_DERIVATIVE_ID
fn step_186() -> Unit raise {
  let t6465 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("DROP_CMUL"), @vectors.thm("DROP_VEC")]))
  let t6464 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => op_pct(drop(x), vec(1))) == ((x : Cart[Real, Unit]) => x)"), fn(x6462 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6462
    @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_ID"), th]))
  })
  let t6466 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative")])), t6464), t6465), @calc_rat.real_arith_tac)
  thm_store.set("HAS_VECTOR_DERIVATIVE_ID", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, Unit]], has_vector_derivative((x : Cart[Real, Unit]) => x, vec(1), net)"), t6466))
}

///|
/// HAS_VECTOR_DERIVATIVE_CMUL
fn step_187() -> Unit raise {
  let t6468 = @simp.simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CMUL")]))
  let t6467 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct((a : Real), op_pct((b : Real), (x : Cart[Real, _]))) == op_pct(b, op_pct(a, x))"))]))
  let t6469 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("has_vector_derivative")])), t6467), t6468)
  thm_store.set("HAS_VECTOR_DERIVATIVE_CMUL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, _], ∀ net : Net[Cart[Real, Unit]], ∀ c : Real, has_vector_derivative(f, f', net) → has_vector_derivative((x : Cart[Real, Unit]) => op_pct(c, f(x)), op_pct(c, f'), net)"), t6469))
}

///|
/// HAS_VECTOR_DERIVATIVE_CMUL_EQ
fn step_188() -> Unit raise {
  let t6490 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @vectors.thm("VECTOR_MUL_LID"), @class.thm("ETA_AX")]))
  let t6485 = @term_syntax.parse_term("(c : Real)")
  let t6488 = @tactics.disch_then(fn(x6487 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6486 : @kernel.Thm) => @bool.spec(t6485, x6486))(x6487))
  })
  let t6479 = @term_syntax.parse_term("inv((c : Real))")
  let t6489 = @list.List([@tactics.disch_then(fn(x6481 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6480 : @kernel.Thm) => @bool.spec(t6479, x6480))(x6481))
  }), t6488])
  let t6473 = @drule.match_mp(thm_store.get("HAS_VECTOR_DERIVATIVE_CMUL"))
  let t6475 = @tactics.disch_then(fn(x6474 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6473(x6474))
  })
  let t6491 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t6475), t6489), t6490)
  thm_store.set("HAS_VECTOR_DERIVATIVE_CMUL_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, _], ∀ net : Net[Cart[Real, Unit]], ∀ c : Real, !(c == real_of_num(0)) → has_vector_derivative((x : Cart[Real, Unit]) => op_pct(c, f(x)), op_pct(c, f'), net) == has_vector_derivative(f, f', net)"), t6491))
}

///|
/// HAS_VECTOR_DERIVATIVE_NEG
fn step_189() -> Unit raise {
  let t6492 = @simp.simp_tac(@list.List([thm_store.get("has_vector_derivative"), @vectors.thm("VECTOR_MUL_RNEG"), thm_store.get("HAS_DERIVATIVE_NEG")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, _], ∀ net : Net[Cart[Real, Unit]], has_vector_derivative(f, f', net) → has_vector_derivative((x : Cart[Real, Unit]) => -f(x), -f', net)"), t6492))
}

///|
/// HAS_VECTOR_DERIVATIVE_NEG_EQ
fn step_190() -> Unit raise {
  let t6493 = @simp.simp_tac(@list.List([thm_store.get("has_vector_derivative"), thm_store.get("HAS_DERIVATIVE_NEG_EQ"), @vectors.thm("VECTOR_MUL_RNEG")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_NEG_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, _], ∀ net : Net[Cart[Real, Unit]], has_vector_derivative((x : Cart[Real, Unit]) => -f(x), -f', net) == has_vector_derivative(f, f', net)"), t6493))
}

///|
/// HAS_VECTOR_DERIVATIVE_ADD
fn step_191() -> Unit raise {
  let t6494 = @simp.simp_tac(@list.List([thm_store.get("has_vector_derivative"), @vectors.thm("VECTOR_ADD_LDISTRIB"), thm_store.get("HAS_DERIVATIVE_ADD")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, _], ∀ g : (Cart[Real, Unit]) -> Cart[Real, _], ∀ g' : Cart[Real, _], ∀ net : Net[Cart[Real, Unit]], has_vector_derivative(f, f', net) && has_vector_derivative(g, g', net) → has_vector_derivative((x : Cart[Real, Unit]) => f(x) + g(x), f' + g', net)"), t6494))
}

///|
/// HAS_VECTOR_DERIVATIVE_SUB
fn step_192() -> Unit raise {
  let t6495 = @simp.simp_tac(@list.List([thm_store.get("has_vector_derivative"), @vectors.thm("VECTOR_SUB_LDISTRIB"), thm_store.get("HAS_DERIVATIVE_SUB")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_SUB", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, _], ∀ g : (Cart[Real, Unit]) -> Cart[Real, _], ∀ g' : Cart[Real, _], ∀ net : Net[Cart[Real, Unit]], has_vector_derivative(f, f', net) && has_vector_derivative(g, g', net) → has_vector_derivative((x : Cart[Real, Unit]) => f(x) - g(x), f' - g', net)"), t6495))
}

///|
/// HAS_VECTOR_DERIVATIVE_BILINEAR_WITHIN
fn step_193() -> Unit raise {
  let t6504 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_LDISTRIB")]))
  let t6503 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.thm("bilinear"), @vectors.thm("linear")])))
  let t6500 = @drule.match_mp(thm_store.get("HAS_DERIVATIVE_BILINEAR_WITHIN"))
  let t6502 = @tactics.first_assum(fn(x6501 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6500(x6501))
  })
  let t6496 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative")]))
  let t6505 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6496), @tactics.disch_tac), t6502), t6503), t6504)
  thm_store.set("HAS_VECTOR_DERIVATIVE_BILINEAR_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ h : (Cart[Real, M], Cart[Real, N]) -> Cart[Real, P], ∀ f : (Cart[Real, Unit]) -> Cart[Real, M], ∀ g : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, M], ∀ g' : Cart[Real, N], ∀ x : Cart[Real, Unit], ∀ s : (Cart[Real, Unit]) -> Bool, has_vector_derivative(f, f', within(at(x), s)) && has_vector_derivative(g, g', within(at(x), s)) && bilinear(h) → has_vector_derivative((x : Cart[Real, Unit]) => h(f(x), g(x)), h(f(x), g') + h(f', g(x)), within(at(x), s))"), t6505))
}

///|
/// HAS_VECTOR_DERIVATIVE_BILINEAR_AT
fn step_194() -> Unit raise {
  let t6514 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_LDISTRIB")]))
  let t6513 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.thm("bilinear"), @vectors.thm("linear")])))
  let t6510 = @drule.match_mp(thm_store.get("HAS_DERIVATIVE_BILINEAR_AT"))
  let t6512 = @tactics.first_assum(fn(x6511 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6510(x6511))
  })
  let t6506 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative")]))
  let t6515 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6506), @tactics.disch_tac), t6512), t6513), t6514)
  thm_store.set("HAS_VECTOR_DERIVATIVE_BILINEAR_AT", @tactics.prove(@term_syntax.parse_term("∀ h : (Cart[Real, M], Cart[Real, N]) -> Cart[Real, P], ∀ f : (Cart[Real, Unit]) -> Cart[Real, M], ∀ g : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, M], ∀ g' : Cart[Real, N], ∀ x : Cart[Real, Unit], has_vector_derivative(f, f', at(x)) && has_vector_derivative(g, g', at(x)) && bilinear(h) → has_vector_derivative((x : Cart[Real, Unit]) => h(f(x), g(x)), h(f(x), g') + h(f', g(x)), at(x))"), t6515))
}

///|
/// HAS_VECTOR_DERIVATIVE_AT_WITHIN
fn step_195() -> Unit raise {
  let t6516 = @simp.simp_tac(@list.List([thm_store.get("has_vector_derivative"), thm_store.get("HAS_DERIVATIVE_AT_WITHIN")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_AT_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ x : Cart[Real, Unit], ∀ s : (Cart[Real, Unit]) -> Bool, has_vector_derivative(f, (f' : Cart[Real, _]), at(x)) → has_vector_derivative(f, f', within(at(x), s))"), t6516))
}

///|
/// HAS_VECTOR_DERIVATIVE_TRANSFORM_WITHIN
fn step_196() -> Unit raise {
  let t6517 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative"), thm_store.get("HAS_DERIVATIVE_TRANSFORM_WITHIN")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_TRANSFORM_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, _], ∀ g : (Cart[Real, Unit]) -> Cart[Real, _], ∀ x : Cart[Real, Unit], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ d : Real, real_of_num(0) < d && IN(x, s) && (∀ x' : Cart[Real, Unit], IN(x', s) && distance((x', x)) < d → f(x') == g(x')) && has_vector_derivative(f, f', within(at(x), s)) → has_vector_derivative(g, f', within(at(x), s))"), t6517))
}

///|
/// HAS_VECTOR_DERIVATIVE_TRANSFORM_AT
fn step_197() -> Unit raise {
  let t6518 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative"), thm_store.get("HAS_DERIVATIVE_TRANSFORM_AT")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_TRANSFORM_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, _], ∀ g : (Cart[Real, Unit]) -> Cart[Real, _], ∀ x : Cart[Real, Unit], ∀ d : Real, real_of_num(0) < d && (∀ x' : Cart[Real, Unit], distance((x', x)) < d → f(x') == g(x')) && has_vector_derivative(f, f', at(x)) → has_vector_derivative(g, f', at(x))"), t6518))
}

///|
/// HAS_VECTOR_DERIVATIVE_TRANSFORM_WITHIN_OPEN
fn step_198() -> Unit raise {
  let t6519 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative"), thm_store.get("HAS_DERIVATIVE_TRANSFORM_WITHIN_OPEN")]))
  thm_store.set("HAS_VECTOR_DERIVATIVE_TRANSFORM_WITHIN_OPEN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, _], ∀ g : (Cart[Real, Unit]) -> Cart[Real, _], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ x : Cart[Real, Unit], open(s) && IN(x, s) && (∀ y : Cart[Real, Unit], IN(y, s) → f(y) == g(y)) && has_vector_derivative(f, (f' : Cart[Real, _]), at(x)) → has_vector_derivative(g, f', at(x))"), t6519))
}

///|
/// VECTOR_DIFF_CHAIN_AT
fn step_199() -> Unit raise {
  let t6527 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("DROP_CMUL"), @equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t6524 = @drule.match_mp(thm_store.get("DIFF_CHAIN_AT"))
  let t6526 = @tactics.disch_then(fn(x6525 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6524(x6525))
  })
  let t6520 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative")]))
  let t6528 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6520), t6526), t6527)
  thm_store.set("VECTOR_DIFF_CHAIN_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, Unit], ∀ g : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, Unit], ∀ g' : Cart[Real, _], ∀ x : Cart[Real, Unit], has_vector_derivative(f, f', at(x)) && has_vector_derivative(g, g', at(f(x))) → has_vector_derivative(o(g, f), op_pct(drop(f'), g'), at(x))"), t6528))
}

///|
/// VECTOR_DIFF_CHAIN_WITHIN
fn step_200() -> Unit raise {
  let t6536 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("DROP_CMUL"), @equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t6533 = @drule.match_mp(thm_store.get("DIFF_CHAIN_WITHIN"))
  let t6535 = @tactics.disch_then(fn(x6534 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6533(x6534))
  })
  let t6529 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative")]))
  let t6537 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6529), t6535), t6536)
  thm_store.set("VECTOR_DIFF_CHAIN_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, Unit], ∀ g : (Cart[Real, Unit]) -> Cart[Real, _], ∀ f' : Cart[Real, Unit], ∀ g' : Cart[Real, _], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ x : Cart[Real, Unit], has_vector_derivative(f, f', within(at(x), s)) && has_vector_derivative(g, g', within(at(f(x)), IMAGE(f, s))) → has_vector_derivative(o(g, f), op_pct(drop(f'), g'), within(at(x), s))"), t6537))
}

///|
/// VECTOR_DIFFERENTIABLE_BOUND
fn step_201() -> Unit raise {
  let t6558 = @tactics.hyp_tac(@simp.rewrite_tac, "x y")(@list.List([]))
  let t6559 = @tactics.then_tac(@tactics.disch_then(@tactics.match_mp_tac), t6558)
  let t6557 = @tactics.hyp_tac(@simp.simp_tac, "x0 bound")(@list.List([@real.thm("REAL_LE_RMUL"), @vectors.thm("NORM_POS_LE")]))
  let t6556 = @simp.gen_rewrite_tac(fn(x6553 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6554 = @equal.land_conv(x6553)
    fn(x6555 : @kernel.Term) -> @kernel.Thm raise {
      s6554(x6555)
    }
  }, @list.List([@realax.thm("REAL_MUL_SYM")]))
  let t6552 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @equal.gsym(@vectors.thm("NORM_1"))]))
  let t6551 = @theorems.fix_tac("[h]")
  let t6550 = @tactics.remove_then("onorm_le", @tactics.match_mp_tac)
  let t6546 = @drule.match_mp(@vectors.thm("ONORM"))
  let t6547 = @simp.rewrite_rule(@list.List([]))
  let t6549 = @theorems.hyp_tac("lin -> _ onorm_le", fn(x6548 : @kernel.Thm) -> @kernel.Thm raise {
    t6547(t6546(x6548))
  })
  let t6545 = @list.List([@simp.rewrite_tac(@list.List([@vectors.thm("linear"), @vectors.thm("DROP_ADD"), @vectors.thm("DROP_CMUL"), @vectors.thm("VECTOR_MUL_ASSOC"), @vectors.thm("VECTOR_ADD_RDISTRIB")])), @tactics.all_tac])
  let t6544 = @metric.claim_tac("lin", @term_syntax.parse_term("linear((h : Cart[Real, Unit]) => op_pct(drop(h), (f' : (Cart[Real, Unit]) -> Cart[Real, N])((x0 : Cart[Real, Unit]))))"))
  let t6543 = @theorems.intro_tac("forall[x0]; x0")
  let t6542 = @tactics.hyp_tac(@simp.rewrite_tac, "cvx diff")(@list.List([]))
  let t6560 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.hyp_tac("diff", @simp.rewrite_rule(@list.List([thm_store.get("has_vector_derivative")]))), t6542), t6543), t6544), t6545), t6549), t6550), t6551), t6552), t6556), t6557), t6559])
  let t6538 = @term_syntax.parse_term("(B : Real)")
  let t6539 = @term_syntax.parse_term("(s : (Cart[Real, Unit]) -> Bool)")
  let t6540 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => (h : Cart[Real, Unit]) => op_pct(drop(h), (f' : (Cart[Real, Unit]) -> Cart[Real, N])(x))")
  let t6541 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, N])"), t6540, t6539, t6538]), thm_store.get("DIFFERENTIABLE_BOUND")))
  let t6561 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall f f' s B; cvx diff bound; forall x y; x y"), t6541), @tactics.ants_tac), t6560)
  thm_store.set("VECTOR_DIFFERENTIABLE_BOUND", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : (Cart[Real, Unit]) -> Cart[Real, N], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ B : Real, convex(s) && (∀ x : Cart[Real, Unit], IN(x, s) → has_vector_derivative(f, f'(x), within(at(x), s))) && (∀ x : Cart[Real, Unit], IN(x, s) → norm(f'(x)) <= B) → (∀ x : Cart[Real, Unit], ∀ y : Cart[Real, Unit], IN(x, s) && IN(y, s) → norm(f(x) - f(y)) <= B * norm(x - y))"), t6561))
}

///|
/// HAS_BOUNDED_VECTOR_DERIVATIVE_IMP_LIPSCHITZ
fn step_202() -> Unit raise {
  let t6574 = @meson.asm_meson_tac(@list.List([]))
  let t6573 = @tactics.match_mp_tac(thm_store.get("VECTOR_DIFFERENTIABLE_BOUND"))
  let t6572 = @simp.asm_rewrite_tac(@list.List([]))
  let t6571 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t6570 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : Real)"))
  let t6569 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t6566 = @simp.gen_rewrite_rule(fn(x6565 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6565
  }, @list.List([@topology.thm("BOUNDED_POS")]))
  let t6568 = @tactics.first_x_assum(fn(x6567 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6566(x6567))
  })
  let t6575 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6568), t6569), t6570), t6571), @tactics.strip_tac), t6572), t6573), t6574)
  thm_store.set("HAS_BOUNDED_VECTOR_DERIVATIVE_IMP_LIPSCHITZ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : (Cart[Real, Unit]) -> Cart[Real, N], ∀ s : (Cart[Real, Unit]) -> Bool, (∀ x : Cart[Real, Unit], IN(x, s) → has_vector_derivative(f, f'(x), within(at(x), s))) && convex(s) && bounded(IMAGE(f', s)) → (∃ B : Real, real_of_num(0) < B && (∀ x : Cart[Real, Unit], ∀ y : Cart[Real, Unit], IN(x, s) && IN(y, s) → norm(f(x) - f(y)) <= B * norm(x - y)))"), t6575))
}

///|
/// RESTRICTION_HAS_DERIVATIVE
fn step_203() -> Unit raise {
  let t6591 = @simp.simp_tac(@list.List([@sets.thm("RESTRICTION")]))
  let t6590 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t6588 = @term_syntax.parse_term("real_of_num(1)")
  let t6589 = @tactics.map_every(x6585 => @tactics.exists_tac(x6585), @list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, N])"), t6588]))
  let t6584 = @tactics.match_mp_tac(thm_store.get("HAS_VECTOR_DERIVATIVE_TRANSFORM_WITHIN"))
  let t6592 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("hp"), t6584), t6589), t6590), t6591)
  let t6583 = @simp.simp_tac(@list.List([@sets.thm("RESTRICTION")]))
  let t6582 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t6580 = @term_syntax.parse_term("real_of_num(1)")
  let t6581 = @tactics.map_every(x6577 => @tactics.exists_tac(x6577), @list.List([@term_syntax.parse_term("RESTRICTION((s : (Cart[Real, Unit]) -> Bool), (f : (Cart[Real, Unit]) -> Cart[Real, N]))"), t6580]))
  let t6576 = @tactics.match_mp_tac(thm_store.get("HAS_VECTOR_DERIVATIVE_TRANSFORM_WITHIN"))
  let t6593 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("hp"), t6576), t6581), t6582), t6583), t6592])
  let t6594 = @tactics.thenl(@tactics.then_tac(@theorems.intro_tac("forall f f' s x; x"), @tactics.eq_tac), t6593)
  thm_store.set("RESTRICTION_HAS_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, N], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ x : Cart[Real, Unit], IN(x, s) → has_vector_derivative(RESTRICTION(s, f), f', within(at(x), s)) == has_vector_derivative(f, f', within(at(x), s))"), t6594))
}

///|
/// BAIRE1_VECTOR_DERIVATIVE
fn step_204() -> Unit raise {
  let t6612 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP"), @realax.thm("REAL_MUL_LID")]))
  let t6611 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @vectors.thm("VECTOR_MUL_COMPONENT"), @cart.thm("CART_EQ"), @vectors.thm("FORALL_1"), @cart.thm("DIMINDEX_1"), @vectors.thm("DROP_BASIS")]))
  let t6610 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP"), @vectors.thm("matrix")]))
  let t6609 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t6608 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("BAIRE_EQ")))
  let t6607 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_1"), @vectors.thm("FORALL_1")]))
  let t6606 = @tactics.disch_then(fn(x6604 : @kernel.Thm) -> @tactics.Tactic {
    let th = x6604
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t6603 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t6600 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool) → (s : Bool)) == (p && q → r → s)"))]))(thm_store.get("BAIRE1_PARTIAL_DERIVATIVES")))
  let t6602 = @tactics.disch_then(fn(x6601 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6600(x6601))
  })
  let t6596 = @simp.rewrite_tac(@list.List([thm_store.get("has_vector_derivative")]))
  let t6595 = @simp.once_rewrite_tac(@list.List([@topology.thm("BAIRE_COMPONENTWISE")]))
  let t6613 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6595), t6596), t6602), t6603), @tactics.gen_tac), t6606), t6607), t6608), t6609), @tactics.disch_tac), t6610), t6611), t6612)
  thm_store.set("BAIRE1_VECTOR_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : (Cart[Real, Unit]) -> Cart[Real, N], ∀ s : (Cart[Real, Unit]) -> Bool, (∀ x : Cart[Real, Unit], IN(x, s) → has_vector_derivative(f, f'(x), at(x))) && open(s) → baire(1, s, f')"), t6613))
}

///|
/// VECTOR_DERIVATIVE_INCREASING_WITHIN
fn step_205() -> Unit raise {
  let t6626 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_INV_EQ"), @realarith.thm("REAL_SUB_LE")]))
  let t6625 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t6623 = @simp.simp_tac(@list.List([@real.thm("REAL_INV_NEG"), @calc_int.thm("REAL_MUL_LNEG"), @calc_int.thm("REAL_MUL_RNEG"), @calc_int.thm("REAL_NEG_NEG")]))
  let t6624 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NEG_SUB"))])), t6623)])
  let t6622 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("drop((a : Cart[Real, Unit])) <= drop((b : Cart[Real, Unit])) || drop(b) <= drop(a)")))
  let t6621 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Cart[Real, Unit])"))
  let t6620 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01"), @vectors.thm("DROP_CMUL"), @vectors.thm("DROP_SUB")]))
  let t6619 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t6618 = @simp.asm_rewrite_tac(@list.List([@topology.thm("TRIVIAL_LIMIT_WITHIN"), @topology.thm("EVENTUALLY_WITHIN")]))
  let t6615 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIM_DROP_LBOUND")))
  let t6617 = @tactics.first_x_assum(fn(x6616 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6615(x6616))
  })
  let t6614 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6627 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("HAS_VECTOR_DERIVATIVE_WITHIN_1D")])), t6614), t6617), t6618), t6619), t6620), t6621), @tactics.strip_tac), t6622), t6624), t6625), t6626)
  thm_store.set("VECTOR_DERIVATIVE_INCREASING_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, Unit], ∀ f' : Cart[Real, Unit], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ a : Cart[Real, Unit], (∀ x : Cart[Real, Unit], ∀ y : Cart[Real, Unit], IN(x, s) && IN(y, s) && drop(x) <= drop(y) → drop(f(x)) <= drop(f(y))) && IN(a, s) && limit_point_of(a, s) && has_vector_derivative(f, f', within(at(a), s)) → real_of_num(0) <= drop(f')"), t6627))
}

///|
/// NORM_VECTOR_DERIVATIVES_LE_WITHIN
fn step_206() -> Unit raise {
  let t6643 = @simp.simp_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("LIFT_DROP"), @real.thm("REAL_LE_LMUL"), @real.thm("REAL_ABS_POS")]))
  let t6640 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@metric.thm("EVENTUALLY_MONO")))
  let t6642 = @tactics.first_x_assum(fn(x6641 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6640(x6641))
  })
  let t6639 = @simp.asm_simp_tac(@list.List([@topology.thm("TRIVIAL_LIMIT_WITHIN"), @topology.thm("LIM_NORM")]))
  let t6637 = @term_syntax.parse_term("(y : Cart[Real, Unit]) => lift(norm(op_pct(inv(drop(y - (x : Cart[Real, Unit]))), (g : (Cart[Real, Unit]) -> Cart[Real, N])(y) - g(x))))")
  let t6638 = @tactics.map_every(x6634 => @tactics.exists_tac(x6634), @list.List([@term_syntax.parse_term("(y : Cart[Real, Unit]) => lift(norm(op_pct(inv(drop(y - (x : Cart[Real, Unit]))), (f : (Cart[Real, Unit]) -> Cart[Real, M])(y) - f(x))))"), t6637]))
  let t6633 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("within(at((x : Cart[Real, Unit])), (s : (Cart[Real, Unit]) -> Bool))"), @topology.thm("LIM_DROP_LE")))
  let t6632 = @simp.gen_rewrite_tac(fn(x6629 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6630 = @equal.binop_conv(x6629)
    fn(x6631 : @kernel.Term) -> @kernel.Thm raise {
      s6630(x6631)
    }
  }, @list.List([@equal.gsym(@vectors.thm("LIFT_DROP"))]))
  let t6628 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6644 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("HAS_VECTOR_DERIVATIVE_WITHIN_1D")])), t6628), t6632), t6633), t6638), t6639), t6642), t6643)
  thm_store.set("NORM_VECTOR_DERIVATIVES_LE_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, M], ∀ g : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, M], ∀ g' : Cart[Real, N], ∀ x : Cart[Real, Unit], ∀ s : (Cart[Real, Unit]) -> Bool, limit_point_of(x, s) && has_vector_derivative(f, f', within(at(x), s)) && has_vector_derivative(g, g', within(at(x), s)) && eventually((y : Cart[Real, Unit]) => norm(f(y) - f(x)) <= norm(g(y) - g(x)), within(at(x), s)) → norm(f') <= norm(g')"), t6644))
}

///|
/// NORM_VECTOR_DERIVATIVES_LE_AT
fn step_207() -> Unit raise {
  let t6653 = @simp.asm_rewrite_tac(@list.List([@topology.thm("LIMPT_OF_UNIV"), @topology.thm("WITHIN_UNIV")]))
  let t6649 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t6650 = @term_syntax.parse_term("(x : Cart[Real, Unit])")
  let t6651 = @term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, N])")
  let t6652 = @tactics.map_every(x6646 => @tactics.exists_tac(x6646), @list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, M])"), t6651, t6650, t6649]))
  let t6645 = @tactics.match_mp_tac(thm_store.get("NORM_VECTOR_DERIVATIVES_LE_WITHIN"))
  let t6654 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6645), t6652), t6653)
  thm_store.set("NORM_VECTOR_DERIVATIVES_LE_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, M], ∀ g : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, M], ∀ g' : Cart[Real, N], ∀ x : Cart[Real, Unit], has_vector_derivative(f, f', at(x)) && has_vector_derivative(g, g', at(x)) && eventually((y : Cart[Real, Unit]) => norm(f(y) - f(x)) <= norm(g(y) - g(x)), at(x)) → norm(f') <= norm(g')"), t6654))
}

///|
/// CONVEX_ON_DERIVATIVE_SECANT_IMP
fn step_208() -> Unit raise {
  let t6782 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV2_EQ"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")])), @calc_rat.asm_real_arith_tac)
  let t6781 = @tactics.match_mp_tac(@real.thm("REAL_DIV_LMUL"))
  let t6780 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t6779 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t6778 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_INV_MUL"), @realax.thm("REAL_MUL_ASSOC")]))
  let t6777 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6776 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL")]))
  let t6775 = @tactics.disch_then(x6772 => @tactics.subst1_tac(x6772))
  let t6771 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_CMUL")), @trivia.thm("o_THM"), @vectors.thm("LIFT_EQ")]))
  let t6766 = @term_syntax.parse_term("(y : Cart[Real, N]) - (x : Cart[Real, N])")
  let t6767 = @list.List([@term_syntax.parse_term("(u : Real)"), t6766])
  let t6770 = @tactics.disch_then(fn(x6769 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6768 : @kernel.Thm) => @bool.specl(t6767, x6768))(x6769))
  })
  let t6760 = @drule.match_mp(@vectors.thm("LINEAR_CMUL"))
  let t6762 = @tactics.first_assum(fn(x6761 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6760(x6761))
  })
  let t6756 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(real_of_num(1) - (u : Real), (x : Cart[Real, N])) + op_pct(u, (y : Cart[Real, N])) - x == op_pct(u, y - x)"))]))
  let t6783 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("z"), t6756), t6762), t6770), t6771), t6775), t6776), t6777), t6778), @tactics.ap_thm_tac), @tactics.ap_term_tac), t6779), t6780), t6781), @calc_rat.asm_real_arith_tac), t6782])
  let t6755 = @tactics.subgoal_then(@term_syntax.parse_term("(f' : (Cart[Real, N]) -> Real)((z : Cart[Real, N]) - (x : Cart[Real, N])) / norm(z - x) == f'((y : Cart[Real, N]) - x) / norm(y - x)"), x6752 => @tactics.subst1_tac(x6752))
  let t6749 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(z : Real) <= (y : Real) / (n : Real) && abs(z - (d : Real)) < (e : Real) / n → d <= (y + e) / n")))
  let t6751 = @tactics.disch_then(fn(x6750 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6749(x6750))
  })
  let t6745 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t6744 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("inv((y : Real)) * ((z : Real) - ((x : Real) + (d : Real))) == (z - x) / y - d / y"))]))
  let t6743 = @simp.asm_rewrite_tac(@list.List([@topology.thm("open_segment"), @sets.thm("IN_DIFF"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t6737 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t6738 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t6739 = @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t6738, t6737])
  let t6742 = @tactics.disch_then(fn(x6741 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6740 : @kernel.Thm) => @bool.specl(t6739, x6740))(x6741))
  })
  let t6731 = @simp.gen_rewrite_rule(fn(x6730 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6730
  }, @list.List([@convex.thm("CONVEX_ON_LEFT_SECANT")]))
  let t6733 = @tactics.first_assum(fn(x6732 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6731(x6732))
  })
  let t6725 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t6724 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("NORM_MUL"), @vectors.vector_arith(@term_syntax.parse_term("op_pct(real_of_num(1) - (u : Real), (x : Cart[Real, N])) + op_pct(u, (y : Cart[Real, N])) - x == op_pct(u, y - x)"))]))
  let t6723 = @simp.expand_tac("z")
  let t6726 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("DIST_POS_LT")])), t6723), t6724), t6725), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t6722 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t6721 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"), x6718 => @tactics.assume_tac(x6718))
  let t6714 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t6717 = @tactics.disch_then(fn(x6716 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6715 : @kernel.Thm) => @bool.spec(t6714, x6715))(x6716))
  })
  let t6710 = @simp.simp_tac(@list.List([@topology.thm("open_segment"), @sets.thm("IN_DIFF"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @class.thm("DE_MORGAN_THM")]))
  let t6709 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("IN_SEGMENT")])), @tactics.all_tac])
  let t6708 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : Cart[Real, N]), segment(((x : Cart[Real, N]), (y : Cart[Real, N]))))"), x6705 => @tactics.mp_tac(x6705))
  let t6704 = @simp.abbrev_tac(@term_syntax.parse_term("(z : Cart[Real, N]) == op_pct(real_of_num(1) - (u : Real), (x : Cart[Real, N])) + op_pct(u, (y : Cart[Real, N]))"))
  let t6702 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t6701 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @vectors.thm("NORM_POS_LT"), @misc.thm("REAL_HALF"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t6700 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_MIN"), @real.thm("REAL_MIN_LT")]))
  let t6703 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("u"), t6700), t6701), t6702), @tactics.all_tac])
  let t6699 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (u : Real) && u < real_of_num(1)"), @tactics.strip_assume_tac)
  let t6698 = @simp.abbrev_tac(@term_syntax.parse_term("(u : Real) == min(real_of_num(1) / real_of_num(2), (d : Real) / real_of_num(2) / norm((y : Cart[Real, N]) - (x : Cart[Real, N])))"))
  let t6696 = @tactics.conjuncts_then2(x6690 => @tactics.assume_tac(x6690), x6693 => @tactics.mp_tac(x6693))
  let t6697 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(t6696))
  let t6689 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @misc.thm("REAL_HALF"), @vectors.thm("NORM_POS_LT"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t6685 = @term_syntax.parse_term("(e : Real) / real_of_num(2) / norm((y : Cart[Real, N]) - (x : Cart[Real, N]))")
  let t6688 = @tactics.first_x_assum(fn(x6687 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6686 : @kernel.Thm) => @bool.spec(t6685, x6686))(x6687))
  })
  let t6681 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t6680 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Real) == (f' : (Cart[Real, N]) -> Real)((y : Cart[Real, N]) - (x : Cart[Real, N])) - ((f : (Cart[Real, N]) -> Real)(y) - f(x))"))
  let t6678 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_SUB_REFL"), @realax.thm("REAL_LE_REFL"), @vectors.thm("VECTOR_SUB_REFL")]))
  let t6677 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @vectors.thm("VECTOR_SUB_REFL"), @equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("DROP_VEC"), @vectors.thm("LIFT_DROP")]))
  let t6675 = @drule.match_mp(@vectors.thm("LINEAR_0"))
  let t6679 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x6676 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6675(x6676))
  }), t6677), t6678), @tactics.all_tac])
  let t6671 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Real, N]) == (x : Cart[Real, N])"))
  let t6668 = @equal.gsym(@vectors.thm("LIFT_CMUL"))
  let t6669 = @equal.gsym(@vectors.thm("LIFT_SUB"))
  let t6670 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_ADD")), t6669, t6668, @vectors.thm("NORM_LIFT")]))
  let t6667 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_WITHIN"), @vectors.thm("DIST_0"), @trivia.thm("o_THM")]))
  let t6664 = @simp.gen_rewrite_rule(fn(x6663 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6663
  }, @list.List([thm_store.get("has_derivative_within")]))
  let t6666 = @tactics.first_x_assum(fn(x6665 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6664(x6665))
  })
  let t6659 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @topology.thm("ENDS_IN_SEGMENT")])), @tactics.all_tac])
  let t6658 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool)) && IN((y : Cart[Real, N]), s)"), x6655 => @tactics.assume_tac(x6655))
  let t6784 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6658), t6659), t6666), t6667), t6670), @tactics.strip_tac), t6671), t6679), t6680), t6681), @list.List([@tactics.all_tac, @calc_rat.asm_real_arith_tac])), t6688), t6689), t6697), t6698), t6699), t6703), t6704), t6708), t6709), t6710), @tactics.strip_tac), t6717), t6721), t6722), @tactics.ants_tac), t6726), t6733), t6742), t6743), t6744), t6745), t6751), t6755), t6783)
  thm_store.set("CONVEX_ON_DERIVATIVE_SECANT_IMP", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Real, ∀ f' : (Cart[Real, N]) -> Real, ∀ s : (Cart[Real, N]) -> Bool, ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], convex_on(f, s) && SUBSET(segment([(x, y)]), s) && has_derivative(o(lift, f), o(lift, f'), within(at(x), s)) → f'(y - x) <= f(y) - f(x)"), t6784))
}

///|
/// CONVEX_ON_SECANT_DERIVATIVE_IMP
fn step_209() -> Unit raise {
  let t6809 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative")]))
  let t6808 = @simp.rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6807 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))(@vectors.thm("LINEAR_NEG")))
  let t6805 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t6806 = @tactics.spec_tac(@term_syntax.parse_term("(y : Cart[Real, N]) - (x : Cart[Real, N])"), t6805)
  let t6804 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_NEG")]))
  let t6803 = @simp.gen_rewrite_tac(fn(x6802 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6802
  }, @list.List([@equal.gsym(@vectors.thm("LIFT_EQ"))]))
  let t6801 = @simp.gen_rewrite_tac(fn(x6800 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6794 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6795 = @equal.land_conv(x6794)
      fn(x6796 : @kernel.Term) -> @kernel.Thm raise {
        s6795(x6796)
      }
    })((fn(x6797 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6798 = @equal.rand_conv(x6797)
      fn(x6799 : @kernel.Term) -> @kernel.Thm raise {
        s6798(x6799)
      }
    })(x6800))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_NEG_SUB"))]))
  let t6793 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(f' : Real) == -(f'' : Real) → f' <= (x : Real) - (y : Real) → y - x <= f''")))
  let t6792 = @simp.once_rewrite_tac(@list.List([@topology.thm("SEGMENT_SYM")]))
  let t6791 = @simp.asm_rewrite_tac(@list.List([]))
  let t6786 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t6787 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t6788 = @term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)")
  let t6789 = @term_syntax.parse_term("(f' : (Cart[Real, N]) -> Real)")
  let t6790 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Real)"), t6789, t6788, t6787, t6786]), thm_store.get("CONVEX_ON_DERIVATIVE_SECANT_IMP")))
  let t6785 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6810 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@topology.thm("SEGMENT_SYM")])), t6785), t6790), t6791), t6792), t6793), t6801), t6803), t6804), t6806), t6807), t6808), t6809)
  thm_store.set("CONVEX_ON_SECANT_DERIVATIVE_IMP", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Real, ∀ f' : (Cart[Real, N]) -> Real, ∀ s : (Cart[Real, N]) -> Bool, ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], convex_on(f, s) && SUBSET(segment([(x, y)]), s) && has_derivative(o(lift, f), o(lift, f'), within(at(y), s)) → f(y) - f(x) <= f'(y - x)"), t6810))
}

///|
/// CONVEX_ON_DERIVATIVES_IMP
fn step_210() -> Unit raise {
  let t6811 = @meson.asm_meson_tac(@list.List([thm_store.get("CONVEX_ON_DERIVATIVE_SECANT_IMP"), thm_store.get("CONVEX_ON_SECANT_DERIVATIVE_IMP"), @topology.thm("SEGMENT_SYM"), @realax.thm("REAL_LE_TRANS")]))
  thm_store.set("CONVEX_ON_DERIVATIVES_IMP", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Real, ∀ f_x : (Cart[Real, N]) -> Real, ∀ f_y : (Cart[Real, N]) -> Real, ∀ s : (Cart[Real, N]) -> Bool, ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], convex_on(f, s) && SUBSET(segment([(x, y)]), s) && has_derivative(o(lift, f), o(lift, f_x), within(at(x), s)) && has_derivative(o(lift, f), o(lift, f_y), within(at(y), s)) → f_x(y - x) <= f_y(y - x)"), t6811))
}

///|
/// CONVEX_ON_DERIVATIVE_SECANT, CONVEX_ON_DERIVATIVES
fn step_211() -> Unit raise {
  let t6958 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (w : Real) - (v : Real)"), fn(x6956 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x6956
    @simp.simp_tac(@list.List([th_2, @real.thm("REAL_LE_LMUL_EQ")]))
  })
  let t6955 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t6954 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Real) == (w : Real)"))
  let t6953 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(real_of_num(1) - (v : Real), (a : Cart[Real, N])) + op_pct(v, (b : Cart[Real, N])) - (op_pct(real_of_num(1) - (w : Real), a) + op_pct(w, b)) == op_pct(v - w, b - a)"))]))
  let t6948 = @term_syntax.parse_term("op_pct(real_of_num(1) - (w : Real), (a : Cart[Real, N])) + op_pct(w, (b : Cart[Real, N]))")
  let t6949 = @list.List([@term_syntax.parse_term("op_pct(real_of_num(1) - (v : Real), (a : Cart[Real, N])) + op_pct(v, (b : Cart[Real, N]))"), t6948])
  let t6952 = @tactics.first_x_assum(fn(x6951 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6950 : @kernel.Thm) => @bool.specl(t6949, x6950))(x6951))
  })
  let t6944 = @tactics.repeat_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])))
  let t6943 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (u : Real)) * (u * (x : Real)) == u * ((real_of_num(1) - u) * x)"))]))
  let t6942 = @simp.asm_rewrite_tac(@list.List([]))
  let t6941 = @tactics.repeat_tac(@tactics.disch_tac)
  let t6939 = @equal.gsym(@vectors.thm("LIFT_CMUL"))
  let t6940 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_THM"), @equal.gsym(@vectors.thm("LIFT_NEG")), t6939, @vectors.thm("LIFT_EQ")]))
  let t6936 = @drule.match_mp(@vectors.thm("LINEAR_CMUL"))
  let t6938 = @tactics.disch_then(@tactics.conjuncts_then(fn(x6937 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6936(x6937))
  }))
  let t6932 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("has_derivative")])), @tactics.all_tac])
  let t6931 = @tactics.subgoal_then(@term_syntax.parse_term("linear(o(lift, (f' : (Cart[Real, N], Cart[Real, N]) -> Real)(op_pct(real_of_num(1) - (v : Real), (a : Cart[Real, N])) + op_pct(v, (b : Cart[Real, N]))))) && linear(o(lift, f'(op_pct(real_of_num(1) - (w : Real), a) + op_pct(w, b))))"), x6928 => @tactics.mp_tac(x6928))
  let t6926 = @simp.asm_rewrite_tac(@list.List([]))
  let t6924 = @simp.gen_rewrite_rule(fn(x6923 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6923
  }, @list.List([@convex.thm("CONVEX_ALT")]))
  let t6927 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.first_x_assum(fn(x6925 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6924(x6925))
  })), t6926), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t6922 = @tactics.subgoal_then(@term_syntax.parse_term("IN(op_pct(real_of_num(1) - (v : Real), (a : Cart[Real, N])) + op_pct(v, (b : Cart[Real, N])), (s : (Cart[Real, N]) -> Bool)) && IN(op_pct(real_of_num(1) - (w : Real), a) + op_pct(w, b), s)"), @tactics.strip_assume_tac)
  let t6921 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(f1 : Real) <= (f2 : Real) && ((xa : Real) <= (xb : Real) → (a : Real) <= (b : Real)) → xa == f1 → xb == f2 → a <= b")))
  let t6917 = @term_syntax.parse_term("op_star(real_of_num(1) - (u : Real))")
  let t6911 = @term_syntax.parse_term("op_star((u : Real))")
  let t6920 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x6913 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6912 : @kernel.Thm) => @equal.ap_term(t6911, x6912))(x6913))
  }, fn(x6919 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6918 : @kernel.Thm) => @equal.ap_term(t6917, x6918))(x6919))
  }))
  let t6907 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t6906 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) && (c : Bool) → (d : Bool)) == (b → a → c → d)"))]))
  let t6905 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, x6902 => @tactics.mp_tac(x6902)))
  let t6900 = @term_syntax.parse_term("(v : Real)")
  let t6901 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(w : Real)"), t6900]))
  let t6899 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @theorems.thm("RIGHT_IMP_FORALL_THM")]))
  let t6898 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(-(u : Real), (a : Cart[Real, N])) + op_pct(u, (b : Cart[Real, N])) == op_pct(u, b - a)"))]))
  let t6897 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_SUB"), @vectors.thm("DROP_VEC"), @vectors.thm("LIFT_DROP")]))
  let t6896 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_SUB")), @vectors.thm("LIFT_EQ")]))
  let t6895 = @simp.rewrite_tac(@list.List([@vectors.thm("EXISTS_LIFT"), @vectors.thm("LIFT_DROP"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("DROP_VEC")]))
  let t6959 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_ADD_LID")])), t6895), t6896), t6897), t6898), t6899), t6901), t6905), t6906), @tactics.strip_tac), t6907), t6920), t6921), @tactics.conj_tac), @list.List([@tactics.all_tac, @calc_rat.real_arith_tac])), t6922), t6927), t6931), t6932), t6938), t6940), t6941), t6942), t6943), t6944), t6952), t6953), t6954), t6955), t6958), @calc_rat.asm_real_arith_tac)
  let t6891 = @simp.asm_rewrite_tac(@list.List([]))
  let t6890 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")])))
  let t6887 = @simp.gen_rewrite_rule(fn(x6886 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6886
  }, @list.List([@convex.thm("CONVEX_ALT")]))
  let t6889 = @tactics.first_assum(fn(x6888 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6887(x6888))
  })
  let t6884 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")])), @tactics.gen_tac), @tactics.disch_tac)
  let t6885 = @list.List([@tactics.first_x_assum(@tactics.match_mp_tac), t6884])
  let t6883 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"))
  let t6892 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_WITHIN_SUBSET")), t6883), @tactics.conj_tac), t6885), t6889), t6890), t6891), @calc_rat.asm_real_arith_tac)
  let t6882 = @simp.rewrite_tac(@list.List([@vectors.thm("linear"), @vectors.thm("DROP_ADD"), @vectors.thm("DROP_CMUL")]))
  let t6881 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_LINEAR"))
  let t6879 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_CONST")]))
  let t6878 = @tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_ADD"))
  let t6877 = @vectors.vector_arith(@term_syntax.parse_term("op_pct(-(u : Real), (a : Cart[Real, N])) == vec(0) + op_pct(-u, a)"))
  let t6880 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(real_of_num(1) - (a : Real), (x : Cart[Real, N])) == x + op_pct(-a, x)")), t6877])), t6878), t6879), @tactics.all_tac])
  let t6893 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("HAS_DERIVATIVE_ADD")), @tactics.conj_tac), t6880), t6881), t6882), @vectors.vector_arith_tac), t6892])
  let t6876 = @simp.rewrite_tac(@list.List([]))
  let t6875 = @tactics.match_mp_tac(thm_store.get("DIFF_CHAIN_WITHIN"))
  let t6894 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_ASSOC")])), t6875), t6876), @tactics.conj_tac), t6893)
  let t6960 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(v : Cart[Real, Unit])"))), @tactics.disch_tac), t6894), t6959])
  let t6874 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a1 : Bool) && (a2 : Bool)) && ((b1 : Bool) → (b2 : Bool) → (c : Bool)) → (a1 → b1) → (a2 → b2) → c")))
  let t6873 = @simp.asm_simp_tac(@list.List([@vectors.thm("DROP_VEC"), @vectors.thm("VECTOR_MUL_LZERO"), @real.thm("REAL_SUB_RZERO"), @realarith.thm("REAL_LT_IMP_LE"), @vectors.thm("VECTOR_ADD_RID"), @vectors.thm("VECTOR_MUL_LID"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t6872 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @trivia.thm("o_THM")]))
  let t6871 = @tactics.disch_then(fn(x6866 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x6866
    let t6869 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(1)")
    let t6870 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("lift((u : Real))"), t6869]), th_1))
    let t6868 = @term_syntax.parse_term("lift((u : Real))")
    @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(0)"), t6868]), th_1)), t6870)
  })
  let t6864 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => o(lift, o((f' : (Cart[Real, N], Cart[Real, N]) -> Real)(op_pct(real_of_num(1) - drop(x), (a : Cart[Real, N])) + op_pct(drop(x), (b : Cart[Real, N]))), (u : Cart[Real, Unit]) => op_pct(-drop(u), a) + op_pct(drop(u), b)))")
  let t6865 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o(lift, o((f : (Cart[Real, N]) -> Real), (u : Cart[Real, Unit]) => op_pct(real_of_num(1) - drop(u), (a : Cart[Real, N])) + op_pct(drop(u), (b : Cart[Real, N]))))"), t6864]), thm_store.get("MVT_VERY_SIMPLE")))
  let t6863 = @list.List([@simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_LE")])), @tactics.all_tac])
  let t6862 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (u : Real) && u < real_of_num(1)"), @tactics.strip_assume_tac)
  let t6861 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_SUB_REFL"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_MUL_LID"), @realax.thm("REAL_LE_REFL"), @calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_MUL_LID"), @vectors.thm("VECTOR_ADD_LID"), @realax.thm("REAL_ADD_LID")]))
  let t6860 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Real) == real_of_num(1)"))
  let t6859 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_MUL_LID"), @realax.thm("REAL_LE_REFL"), @calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_MUL_LID"), @vectors.thm("VECTOR_ADD_RID"), @calc_int.thm("REAL_ADD_RID")]))
  let t6858 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Real) == real_of_num(0)"))
  let t6857 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6856 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Real)"))
  let t6855 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_UNWIND_THM2"), @realarith.thm("REAL_SUB_LE")]))
  let t6854 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @calc_rat.real_arith(@term_syntax.parse_term("((u : Real) + (v : Real) == real_of_num(1)) == (u == real_of_num(1) - v)"))]))
  let t6853 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool) && (e : Bool)) == (e && a && b && c && d)"))]))
  let t6852 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t6850 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t6851 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Cart[Real, N])"), t6850]))
  let t6849 = @simp.rewrite_tac(@list.List([@convex.thm("convex_on")]))
  let t6846 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative")]))
  let t6845 = @simp.rewrite_tac(@list.List([@equal.gsym(@trivia.thm("I_DEF")), @trivia.thm("I_O_ID")]))
  let t6844 = @simp.rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6843 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))(@vectors.thm("LINEAR_NEG")))
  let t6841 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t6842 = @tactics.spec_tac(@term_syntax.parse_term("(y : Cart[Real, N]) - (x : Cart[Real, N])"), t6841)
  let t6840 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_NEG")]))
  let t6839 = @simp.gen_rewrite_tac(fn(x6838 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6838
  }, @list.List([@equal.gsym(@vectors.thm("LIFT_EQ"))]))
  let t6837 = @simp.gen_rewrite_tac(fn(x6836 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6830 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6831 = @equal.land_conv(x6830)
      fn(x6832 : @kernel.Term) -> @kernel.Thm raise {
        s6831(x6832)
      }
    })((fn(x6833 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6834 = @equal.rand_conv(x6833)
      fn(x6835 : @kernel.Term) -> @kernel.Thm raise {
        s6834(x6835)
      }
    })(x6836))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_NEG_SUB"))]))
  let t6829 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(f''' : Real) == -(f'' : Real) → f''' <= (x : Real) - (y : Real) → (f' : Real) <= y - x → f' <= f''")))
  let t6828 = @simp.asm_rewrite_tac(@list.List([]))
  let t6827 = @tactics.first_x_assum(fn(x6822 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6822
    let t6825 = @term_syntax.parse_term("(x : Cart[Real, N])")
    let t6826 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, N])"), t6825]), th))
    let t6824 = @term_syntax.parse_term("(y : Cart[Real, N])")
    @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t6824]), th)), t6826)
  })
  let t6821 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t6847 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t6821]))), @tactics.strip_tac), t6827), t6828), t6829), t6837), t6839), t6840), t6842), t6843), t6844), t6845), t6846)
  let t6820 = @meson.asm_meson_tac(@list.List([@convex.thm("CONVEX_CONTAINS_SEGMENT")]))
  let t6819 = @simp.asm_simp_tac(@list.List([@class.thm("ETA_AX")]))
  let t6818 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"))
  let t6817 = @tactics.match_mp_tac(thm_store.get("CONVEX_ON_DERIVATIVE_SECANT_IMP"))
  let t6848 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6817), t6818), t6819), t6820), t6847, @tactics.all_tac])
  let t6816 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6815 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) && (b → (c : Bool)) && (c → a) → a == b && a == c")))
  let t6814 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) → (b : Bool)) && (a → (c : Bool))) == (a → b && c)"))]))
  let t6813 = @tactics.repeat_tac(@tactics.gen_tac)
  let t6961 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])), t6813), t6814), @tactics.strip_tac), t6815), t6816), t6848), @tactics.disch_tac), t6849), t6851), t6852), t6853), t6854), t6855), t6856), t6857), t6858), t6859), t6860), t6861), t6862), t6863), t6865), t6871), t6872), t6873), t6874), @tactics.conj_tac), t6960)
  let t6962 = (@term_syntax.parse_term("(∀ f : (Cart[Real, N]) -> Real, ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Real, ∀ s : (Cart[Real, N]) -> Bool, convex(s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(o(lift, f), o(lift, f'(x)), within(at(x), s))) → convex_on(f, s) == (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, s) && IN(y, s) → f'(x, y - x) <= f(y) - f(x))) && (∀ f : (Cart[Real, N]) -> Real, ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Real, ∀ s : (Cart[Real, N]) -> Bool, convex(s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(o(lift, f), o(lift, f'(x)), within(at(x), s))) → convex_on(f, s) == (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, s) && IN(y, s) → f'(x, y - x) <= f'(y, y - x)))"), t6961)
  let (convex_on_derivative_secant, convex_on_derivatives) = @bool.conj_pair((fn(x6812 : (@kernel.Term, @tactics.Tactic)) -> @kernel.Thm raise {
    @tactics.prove(x6812.0, x6812.1)
  })(t6962))
  thm_store.set("CONVEX_ON_DERIVATIVE_SECANT", convex_on_derivative_secant)
  thm_store.set("CONVEX_ON_DERIVATIVES", convex_on_derivatives)
}

///|
/// CONVEX_ON_SECANT_DERIVATIVE
fn step_212() -> Unit raise {
  let t7001 = @meson.asm_meson_tac(@list.List([thm_store.get("has_derivative")]))
  let t7000 = @simp.rewrite_tac(@list.List([@equal.gsym(@trivia.thm("I_DEF")), @trivia.thm("I_O_ID")]))
  let t6999 = @simp.rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6998 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))(@vectors.thm("LINEAR_NEG")))
  let t6996 = @term_syntax.parse_term("(z : Cart[Real, N])")
  let t6997 = @tactics.spec_tac(@term_syntax.parse_term("(x : Cart[Real, N]) - (y : Cart[Real, N])"), t6996)
  let t6995 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_NEG")]))
  let t6994 = @simp.gen_rewrite_tac(fn(x6993 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6993
  }, @list.List([@equal.gsym(@vectors.thm("LIFT_EQ"))]))
  let t6992 = @simp.gen_rewrite_tac(fn(x6991 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6985 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6986 = @equal.land_conv(x6985)
      fn(x6987 : @kernel.Term) -> @kernel.Thm raise {
        s6986(x6987)
      }
    })((fn(x6988 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6989 = @equal.rand_conv(x6988)
      fn(x6990 : @kernel.Term) -> @kernel.Thm raise {
        s6989(x6990)
      }
    })(x6991))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_NEG_SUB"))]))
  let t6984 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(f' : Real) == -(f'' : Real) → (f' <= (y : Real) - (x : Real)) == (x - y <= f'')")))
  let t6983 = @simp.asm_rewrite_tac(@list.List([]))
  let t6981 = @term_syntax.parse_term("IN((y : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))")
  let t6982 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("IN((x : Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))"), t6981]))
  let t6980 = @simp.rewrite_tac(@list.List([]))
  let t6979 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t6978 = @simp.gen_rewrite_tac(fn(x6977 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6977
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t6976 = @simp.rewrite_tac(@list.List([]))
  let t6975 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t6974 = @simp.gen_rewrite_tac(fn(x6973 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6973
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t6972 = @simp.gen_rewrite_tac(fn(x6969 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6970 = @equal.rand_conv(x6969)
    fn(x6971 : @kernel.Term) -> @kernel.Thm raise {
      s6970(x6971)
    }
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t6966 = @drule.match_mp(thm_store.get("CONVEX_ON_DERIVATIVE_SECANT"))
  let t6968 = @tactics.first_assum(fn(x6967 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(t6966(x6967))
  })
  let t7002 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t6968), t6972), @tactics.ap_term_tac), t6974), t6975), t6976), @tactics.ap_term_tac), t6978), t6979), t6980), t6982), t6983), t6984), t6992), t6994), t6995), t6997), t6998), t6999), t7000), t7001)
  thm_store.set("CONVEX_ON_SECANT_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Real, ∀ f' : (Cart[Real, N], Cart[Real, N]) -> Real, ∀ s : (Cart[Real, N]) -> Bool, convex(s) && (∀ x : Cart[Real, N], IN(x, s) → has_derivative(o(lift, f), o(lift, f'(x)), within(at(x), s))) → convex_on(f, s) == (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, s) && IN(y, s) → f(y) - f(x) <= f'(y, y - x))"), t7002))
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
}
