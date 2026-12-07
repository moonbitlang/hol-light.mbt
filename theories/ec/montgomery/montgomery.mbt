// Translated from upstream EC/montgomery.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("EC/montgomery")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// montgomery_point
fn step_1() -> Unit raise {
  thm_store.set("montgomery_point", @define.define_(@term_syntax.parse_term("(montgomery_point : (Ring[A], Option[(A, A)]) -> Bool)((f : Ring[A]), NONE) == true && montgomery_point(f, SOME(((x : A), (y : A)))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)))")))
}

///|
/// montgomery_curve
fn step_2() -> Unit raise {
  thm_store.set("montgomery_curve", @define.define_(@term_syntax.parse_term("(montgomery_curve : ((Ring[A], A, A), Option[(A, A)]) -> Bool)(((f : Ring[A]), (a : A), (b : A)), NONE) == true && montgomery_curve((f, a, b), SOME(((x : A), (y : A)))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && ring_mul(f, b, ring_pow(f, y, 2)) == ring_add(f, ring_pow(f, x, 3), ring_add(f, ring_mul(f, a, ring_pow(f, x, 2)), x)))")))
}

///|
/// montgomery_nonsingular
fn step_3() -> Unit raise {
  thm_store.set("montgomery_nonsingular", @define.define_(@term_syntax.parse_term("(montgomery_nonsingular : ((Ring[A], A, A)) -> Bool)(((f : Ring[A]), (a : A), (b : A))) == (!(b == ring_0(f)) && !(ring_pow(f, a, 2) == ring_of_num(f, 4)))")))
}

///|
/// montgomery_neg
fn step_4() -> Unit raise {
  thm_store.set("montgomery_neg", @define.define_(@term_syntax.parse_term("(montgomery_neg : ((Ring[A], A, A), Option[(A, A)]) -> Option[(A, A)])(((f : Ring[A]), (a : A), (b : A)), NONE) == NONE && montgomery_neg((f, a, b), SOME(((x : A), (y : A)))) == SOME((x, ring_neg(f, y)))")))
}

///|
/// montgomery_add
fn step_5() -> Unit raise {
  thm_store.set("montgomery_add", @define.define_(@term_syntax.parse_term("(∀ y : Option[(A, A)], (montgomery_add : ((Ring[A], A, A), Option[(A, A)], Option[(A, A)]) -> Option[(A, A)])(((f : Ring[A]), (a : A), (b : A)), NONE, y) == y) && (∀ x : Option[(A, A)], montgomery_add((f, a, b), x, NONE) == x) && (∀ x1 : A, ∀ y1 : A, ∀ x2 : A, ∀ y2 : A, montgomery_add((f, a, b), SOME((x1, y1)), SOME((x2, y2))) == (if x1 == x2 { if y1 == y2 && !(y1 == ring_0(f)) { LET((l : A) => LET_END(LET((x3 : A) => LET_END(LET((y3 : A) => LET_END(SOME((x3, y3))), ring_sub(f, ring_mul(f, l, ring_sub(f, x1, x3)), y1))), ring_sub(f, ring_sub(f, ring_mul(f, b, ring_pow(f, l, 2)), a), ring_mul(f, ring_of_num(f, 2), x1)))), ring_div(f, ring_add(f, ring_mul(f, ring_of_num(f, 3), ring_pow(f, x1, 2)), ring_add(f, ring_mul(f, ring_of_num(f, 2), ring_mul(f, a, x1)), ring_of_num(f, 1))), ring_mul(f, ring_of_num(f, 2), ring_mul(f, b, y1)))) } else { NONE } } else { LET((l : A) => LET_END(LET((x3 : A) => LET_END(LET((y3 : A) => LET_END(SOME((x3, y3))), ring_sub(f, ring_mul(f, l, ring_sub(f, x1, x3)), y1))), ring_sub(f, ring_sub(f, ring_mul(f, b, ring_pow(f, l, 2)), a), ring_add(f, x1, x2)))), ring_div(f, ring_sub(f, y2, y1), ring_sub(f, x2, x1))) }))")))
}

///|
/// montgomery_group
fn step_6() -> Unit raise {
  thm_store.set("montgomery_group", @define.define_(@term_syntax.parse_term("(montgomery_group : ((Ring[A], A, A)) -> Group[Option[(A, A)]])(((f : Ring[A]), (a : A), (b : A))) == group((montgomery_curve((f, a, b)), NONE, montgomery_neg((f, a, b)), montgomery_add((f, a, b))))")))
}

///|
/// FINITE_MONTGOMERY_CURVE
fn step_7() -> Unit raise {
  let t5 = @simp.simp_tac(@list.List([thm_store.get("montgomery_curve"), @sets.thm("IN")]))
  let t4 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_curve"), @sets.thm("SUBSET"), @ind_types.thm("FORALL_OPTION_THM"), @sets.thm("IN_UNION"), @sets.thm("IN_SING"), @sets.thm("IN_IMAGE"), @ind_types.thm("option_INJ"), @pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_PAIR_THM"), @theorems.thm("UNWIND_THM1")]))
  let t3 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_UNION"), @sets.thm("FINITE_IMAGE"), @sets.thm("FINITE_SING"), @sets.thm("FINITE_PRODUCT")]))
  let t2 = @tactics.exists_tac(@term_syntax.parse_term("UNION(IMAGE(SOME, {((x : A), (y : A)) | IN(x, ring_carrier((f : Ring[A]))) && IN(y, ring_carrier(f))}), {NONE})"))
  let t1 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), t2), t3), t4), t5)
  thm_store.set("FINITE_MONTGOMERY_CURVE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && FINITE(ring_carrier(f)) → FINITE(montgomery_curve((f, a, b)))"), t6))
}

///|
/// CARD_BOUND_MONTGOMERY_CURVE
fn step_8() -> Unit raise {
  let t22 = @simp.asm_simp_tac(@list.List([@ringtheory.thm("FIELD_IMP_INTEGRAL_DOMAIN")]))
  let t21 = @tactics.match_mp_tac(@misc.thm("FINITE_QUADRATIC_CURVE"))
  let t20 = @tactics.match_mp_tac(@sets.thm("FINITE_CARD_LE_IMAGE"))
  let t19 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_SING"), @sets.thm("CARD_SING"), @arith.thm("LE_REFL")]))
  let t17 = @tactics.match_mp_tac(@sets.thm("FINITE_CARD_LE_UNION"))
  let t16 = @simp.asm_rewrite_tac(@list.List([]))
  let t15 = @simp.asm_rewrite_tac(@list.List([thm_store.get("montgomery_curve")]))
  let t14 = @simp.gen_rewrite_tac(fn(x11 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s12 = @equal.land_conv(x11)
    fn(x13 : @kernel.Term) -> @kernel.Thm raise {
      s12(x13)
    }
  }, @list.List([@sets.thm("IN")]))
  let t10 = @tactics.repeat_tac(@tactics.gen_tac)
  let t9 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT"), @sets.thm("IN_CROSS")]))
  let t18 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("montgomery_curve"), @sets.thm("SUBSET"), @ind_types.thm("FORALL_OPTION_THM"), @sets.thm("IN_UNION"), @sets.thm("IN_SING"), @sets.thm("IN_IMAGE"), @ind_types.thm("option_INJ"), @pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_PAIR_THM"), @theorems.thm("UNWIND_THM1")])), t9), t10), t14), t15), @tactics.strip_tac), t16), @ringtheory.field_tac), t17])
  let t8 = @tactics.exists_tac(@term_syntax.parse_term("UNION(IMAGE(SOME, {((x : A), (y : A)) | IN(x, ring_carrier((f : Ring[A]))) && IN(y, ring_carrier(f)) && ring_pow(f, y, 2) == ring_div(f, ring_add(f, ring_pow(f, x, 3), ring_add(f, ring_mul(f, (a : A), ring_pow(f, x, 2)), x)), (b : A))}), {NONE})"))
  let t7 = @tactics.match_mp_tac(@meson.meson(@list.List([@sets.thm("FINITE_SUBSET"), @sets.thm("CARD_SUBSET"), @arith.thm("LE_TRANS")]), @term_syntax.parse_term("∀ s : (_) -> Bool, SUBSET((t : (_) -> Bool), s) && FINITE(s) && CARD(s) <= (n : Num) → CARD(t) <= n")))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7), t8), @tactics.conj_tac), t18), t19), t20), t21), t22)
  thm_store.set("CARD_BOUND_MONTGOMERY_CURVE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && FINITE(ring_carrier(f)) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) → CARD(montgomery_curve((f, a, b))) <= 2 * CARD(ring_carrier(f)) + 1"), t23))
}

///|
/// montgomery_strongly_nonsingular
fn step_9() -> Unit raise {
  thm_store.set("montgomery_strongly_nonsingular", @define.define_(@term_syntax.parse_term("(montgomery_strongly_nonsingular : ((Ring[A], A, A)) -> Bool)(((f : Ring[A]), (a : A), (b : A))) == (!(b == ring_0(f)) && !(∃ z : A, IN(z, ring_carrier(f)) && ring_pow(f, z, 2) == ring_sub(f, ring_pow(f, a, 2), ring_of_num(f, 4))))")))
}

///|
/// MONTGOMERY_STRONGLY_NONSINGULAR
fn step_10() -> Unit raise {
  let t51 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t50 = @tactics.repeat_tac(@tactics.strip_tac)
  let t47 = @tactics.exists_tac(@term_syntax.parse_term("ring_add((f : Ring[A]), ring_mul(f, ring_of_num(f, 2), (x : A)), (a : A))"))
  let t48 = @tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : A)"))(@tactics.strip_assume_tac)), t47)
  let t46 = @tactics.exists_tac(@term_syntax.parse_term("ring_div((f : Ring[A]), ring_sub(f, (z : A), (a : A)), ring_of_num(f, 2))"))
  let t49 = @list.List([@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : A)"))(@tactics.strip_assume_tac)), t46), t48])
  let t45 = @class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) == !(p && !q)"))
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("NOT_EXISTS_THM")), thm_store.get("montgomery_curve"), t45])), @tactics.ap_term_tac), @tactics.eq_tac), t49), t50), t51), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  let t42 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t41 = @tactics.repeat_tac(@tactics.strip_tac)
  let t40 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t36 = @term_syntax.parse_term("ring_1((f : Ring[A]))")
  let t39 = @tactics.disch_then(fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s34 = @tactics.mp_tac(x33)
      fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s34(x35)
      }
    })(((x37 : @kernel.Thm) => @bool.spec(t36, x37))(x38))
  })
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s31 = @tactics.subst1_tac(x30)
    fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s31(x32)
    }
  }), t39), t40), t41), t42), @ringtheory.field_tac)
  let t29 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t44 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t29), @ringtheory.field_tac), t43])
  let t53 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(p : Bool) → (q : Bool)) && (p → !q) → !p == q"))), @tactics.conj_tac), t44), t52])
  let t28 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_curve")]))
  let t27 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM"), @theorems.thm("FORALL_UNWIND_THM2")]))
  let t26 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM"), @class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) == (r : Bool)) == ((r → p → q) && (q → p → r))"))]))
  let t25 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_strongly_nonsingular")]))
  let t24 = @tactics.repeat_tac(@tactics.strip_tac)
  let t54 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")])), t24), t25), t26), t27), t28), @tactics.binop_tac), t53)
  thm_store.set("MONTGOMERY_STRONGLY_NONSINGULAR", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) → montgomery_strongly_nonsingular((f, a, b)) == (∀ x : A, ∀ y : A, montgomery_curve((f, a, b), SOME((x, y))) → (y == ring_0(f)) == (x == ring_0(f)))"), t54))
}

///|
/// MONTGOMERY_STRONGLY_NONSINGULAR_IMP_NONSINGULAR
fn step_11() -> Unit raise {
  let t64 = @simp.asm_rewrite_tac(@list.List([@ringtheory.thm("RING_0")]))
  let t60 = @term_syntax.parse_term("ring_0((f : Ring[A]))")
  let t63 = @tactics.first_x_assum(fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s58 = @tactics.mp_tac(x57)
      fn(x59 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s58(x59)
      }
    })(((x61 : @kernel.Thm) => @bool.spec(t60, x61))(x62))
  })
  let t56 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t55 = @tactics.repeat_tac(@tactics.gen_tac)
  let t65 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("montgomery_strongly_nonsingular"), thm_store.get("montgomery_nonsingular")])), t55), t56), @tactics.strip_tac), t63), t64), @ringtheory.ring_tac)
  thm_store.set("MONTGOMERY_STRONGLY_NONSINGULAR_IMP_NONSINGULAR", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_strongly_nonsingular((f, a, b)) → montgomery_nonsingular((f, a, b))"), t65))
}

///|
/// MONTGOMERY_CURVE_IMP_POINT
fn step_12() -> Unit raise {
  let t66 = @simp.simp_tac(@list.List([thm_store.get("montgomery_curve"), thm_store.get("montgomery_point")]))
  let t67 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")])), t66)
  thm_store.set("MONTGOMERY_CURVE_IMP_POINT", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ b : _, ∀ p : Option[(_, _)], montgomery_curve((f, a, b), p) → montgomery_point(f, p)"), t67))
}

///|
/// MONTGOMERY_POINT_NEG
fn step_13() -> Unit raise {
  let t68 = @simp.simp_tac(@list.List([thm_store.get("montgomery_neg"), thm_store.get("montgomery_point"), @ringtheory.thm("RING_NEG")]))
  let t69 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")])), t68)
  thm_store.set("MONTGOMERY_POINT_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], montgomery_point(f, p) → montgomery_point(f, montgomery_neg((f, a, b), p))"), t69))
}

///|
/// MONTGOMERY_POINT_ADD
fn step_14() -> Unit raise {
  let t73 = @tactics.repeat_tac(@tactics.strip_tac)
  let t72 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("montgomery_point")]))))
  let t71 = @tactics.repeat_tac(@tactics.strip_tac)
  let t70 = @simp.simp_tac(@list.List([thm_store.get("montgomery_add"), thm_store.get("montgomery_point"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  let t74 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")])), t70), t71), t72), t73), @ringtheory.ring_carrier_tac)
  thm_store.set("MONTGOMERY_POINT_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_point(f, p) && montgomery_point(f, q) → montgomery_point(f, montgomery_add((f, a, b), p, q))"), t74))
}

///|
/// MONTGOMERY_CURVE_0
fn step_15() -> Unit raise {
  let t75 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_curve")]))
  thm_store.set("MONTGOMERY_CURVE_0", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, montgomery_curve((f, a, b), NONE)"), t75))
}

///|
/// MONTGOMERY_CURVE_NEG
fn step_16() -> Unit raise {
  let t77 = @tactics.conv_tac(@ringtheory.integral_domain_rule)
  let t76 = @tactics.repeat_tac(@tactics.gen_tac)
  let t78 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM"), @ringtheory.thm("RING_NEG"), thm_store.get("montgomery_curve"), thm_store.get("montgomery_neg")])), t76), t77)
  thm_store.set("MONTGOMERY_CURVE_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], integral_domain(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_curve((f, a, b), p) → montgomery_curve((f, a, b), montgomery_neg((f, a, b), p))"), t78))
}

///|
/// MONTGOMERY_CURVE_ADD
fn step_17() -> Unit raise {
  let t103 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t102 = @tactics.repeat_tac(@tactics.strip_tac)
  let t101 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_curve")]))
  let t100 = @tactics.repeat_tac(@pair.let_tac)
  let t99 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s97 = @tactics.subst_all_tac(x96)
    fn(x98 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s97(x98)
    }
  }))
  let t95 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s93 = @tactics.assume_tac(x92)
    fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s93(x94)
    }
  })))
  let t91 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.disj_cases_then(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s89 = @tactics.assume_tac(x88)
    fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s89(x90)
    }
  })))
  let t87 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("DE_MORGAN_THM")])))
  let t86 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t82 = @term_syntax.parse_term("(y2 : A)")
  let t83 = @term_syntax.parse_term("(x2 : A)")
  let t84 = @term_syntax.parse_term("(y1 : A)")
  let t85 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t84, t83, t82]))
  let t81 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("DE_MORGAN_THM"))]))
  let t80 = @simp.simp_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM"), @ringtheory.thm("RING_ADD"), thm_store.get("montgomery_nonsingular"), thm_store.get("montgomery_curve"), thm_store.get("montgomery_add")]))
  let t79 = @tactics.replicate_tac(3, @tactics.gen_tac)
  let t104 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")])), t79), t80), t81), t85), t86), t87), t91), t95), t99), t100), t101), t102), t103), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("MONTGOMERY_CURVE_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && !(ring_char(f) == 2) && montgomery_nonsingular((f, a, b)) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_curve((f, a, b), p) && montgomery_curve((f, a, b), q) → montgomery_curve((f, a, b), montgomery_add((f, a, b), p, q))"), t104))
}

///|
/// MONTGOMERY_ADD_LNEG
fn step_18() -> Unit raise {
  let t122 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t121 = @tactics.repeat_tac(@tactics.strip_tac)
  let t120 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT")]))
  let t119 = @tactics.repeat_tac(@pair.let_tac)
  let t118 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s116 = @tactics.assume_tac(x115)
    fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s116(x117)
    }
  })))
  let t114 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.disj_cases_then(fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s112 = @tactics.assume_tac(x111)
    fn(x113 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s112(x113)
    }
  })))
  let t110 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("DE_MORGAN_THM")])))
  let t109 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t107 = @term_syntax.parse_term("(y : A)")
  let t108 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t107]))
  let t106 = @simp.simp_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM"), @ringtheory.thm("RING_ADD"), thm_store.get("montgomery_curve"), thm_store.get("montgomery_neg"), thm_store.get("montgomery_add")]))
  let t105 = @tactics.replicate_tac(3, @tactics.gen_tac)
  let t123 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")])), t105), t106), t108), t109), t110), t114), t118), t119), t120), t121), t122), @ringtheory.field_tac)
  thm_store.set("MONTGOMERY_ADD_LNEG", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_curve((f, a, b), p) → montgomery_add((f, a, b), montgomery_neg((f, a, b), p), p) == NONE"), t123))
}

///|
/// MONTGOMERY_ADD_SYM
fn step_19() -> Unit raise {
  let t146 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t145 = @tactics.repeat_tac(@tactics.strip_tac)
  let t144 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT"), @ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t143 = @tactics.repeat_tac(@pair.let_tac)
  let t142 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s140 = @tactics.subst_all_tac(x139)
    fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s140(x141)
    }
  }))
  let t138 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s136 = @tactics.assume_tac(x135)
    fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s136(x137)
    }
  })))
  let t134 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.disj_cases_then(fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s132 = @tactics.assume_tac(x131)
    fn(x133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s132(x133)
    }
  })))
  let t130 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("DE_MORGAN_THM")])))
  let t129 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t125 = @term_syntax.parse_term("(y2 : A)")
  let t126 = @term_syntax.parse_term("(x2 : A)")
  let t127 = @term_syntax.parse_term("(y1 : A)")
  let t128 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t127, t126, t125]))
  let t124 = @simp.simp_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM"), @ringtheory.thm("RING_ADD"), thm_store.get("montgomery_curve"), thm_store.get("montgomery_add")]))
  let t147 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.replicate_tac(3, @tactics.gen_tac), t124), t128), t129), t130), t134), t138), t142), t143), t144), t145), t146), @ringtheory.field_tac)
  thm_store.set("MONTGOMERY_ADD_SYM", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_curve((f, a, b), p) && montgomery_curve((f, a, b), q) → montgomery_add((f, a, b), p, q) == montgomery_add((f, a, b), q, p)"), t147))
}

///|
/// MONTGOMERY_ADD_ASSOC
fn step_20() -> Unit raise {
  let t148 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_curve"), thm_store.get("montgomery_neg"), @ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t149 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("montgomery_nonsingular")])), t148), @ringtheory.field_tac)
  let assoclemma = @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ x1 : A, ∀ y1 : A, ∀ x2 : A, ∀ y2 : A, field(f) && montgomery_nonsingular((f, a, b)) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_curve((f, a, b), SOME((x1, y1))) && montgomery_curve((f, a, b), SOME((x2, y2))) → (!(SOME((x2, y2)) == SOME((x1, y1))) && !(SOME((x2, y2)) == montgomery_neg((f, a, b), SOME((x1, y1))))) == !(x1 == x2)"), t149)
  let t215 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("montgomery_nonsingular")])))
  let t214 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t213 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s207 = @tactics.subst_all_tac(x206)
        fn(x208 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s207(x208)
        }
      })(@equal.sym(x209))
    })(((x211 : @kernel.Thm) => @lib.check(fn(x210 : @kernel.Thm) -> Bool raise {
      let th = x210
      (@basics.is_eq(@kernel.concl(th)) && (@kernel.is_var(@equal.lhand(@kernel.concl(th))) && @kernel.is_var(@kernel.rand(@kernel.concl(th)))))
    }, x211))(x212))
  }))
  let t205 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s203 = @tactics.assume_tac(x202)
    fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s203(x204)
    }
  })))
  let t201 = @tactics.repeat_tac(@tactics.strip_tac)
  let t200 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT"), @ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t199 = @tactics.repeat_tac(@pair.let_tac)
  let t198 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t197 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac))
  let t196 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_curve"), thm_store.get("montgomery_add"), thm_store.get("montgomery_neg")]))
  let t195 = @tactics.repeat_tac(@tactics.strip_tac)
  let t194 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT"), @ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t193 = @tactics.repeat_tac(@pair.let_tac)
  let t192 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t191 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac))
  let t190 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_curve"), thm_store.get("montgomery_add"), thm_store.get("montgomery_neg")]))
  let t187 = @simp.asm_rewrite_tac(@list.List([thm_store.get("montgomery_add")]))
  let t186 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_curve")]))
  let t185 = @tactics.repeat_tac(@tactics.gen_tac)
  let t184 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_DISTINCT")]))
  let t183 = @simp.asm_simp_tac(@list.List([assoclemma, @class.thm("DE_MORGAN_THM")]))
  let t178 = @term_syntax.parse_term("(y3 : A)")
  let t179 = @term_syntax.parse_term("(x3 : A)")
  let t180 = @term_syntax.parse_term("(y2 : A)")
  let t181 = @term_syntax.parse_term("(x2 : A)")
  let t182 = @term_syntax.parse_term("(y1 : A)")
  let t188 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t182, t181, t180, t179, t178])), t183), t184), t185), t186), @tactics.strip_tac), @tactics.strip_tac), t187)
  let t177 = @tactics.repeat_tac(@tactics.conj_tac)
  let t175 = @term_syntax.parse_term("(y3 : A)")
  let t176 = @tactics.try_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x3 : A)"), t175])))
  let t174 = @tactics.repeat_tac(@tactics.conj_tac)
  let t172 = @term_syntax.parse_term("(y2 : A)")
  let t173 = @tactics.try_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x2 : A)"), t172])))
  let t171 = @tactics.repeat_tac(@tactics.conj_tac)
  let t169 = @term_syntax.parse_term("(y1 : A)")
  let t170 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t169]))
  let t189 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t170), t171), t173), t174), t176), t177), t188])
  let t168 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t167 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t164 = @lib.chop_list(2, @bool.conjuncts_rule(thm_store.get("montgomery_add"))).0
  let t165 = t164.prepend(@bool.conjunct1(thm_store.get("montgomery_neg")))
  let t166 = @simp.rewrite_tac(t165.prepend(@bool.conjunct1(thm_store.get("montgomery_curve"))))
  let t163 = @simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")]))
  let t161 = @term_syntax.parse_term("(NONE : Option[(A, A)])")
  let t162 = @tactics.map_every(fn(x158 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s159 = @tactics.exists_tac(x158)
    fn(x160 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s159(x160)
    }
  }, @list.List([@term_syntax.parse_term("montgomery_neg(((f : Ring[A]), (a : A), (b : A)))"), t161]))
  let t157 = @tactics.match_mp_tac(@misc.thm("ASSOCIATIVITY_LEMMA"))
  let t156 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("RIGHT_IMP_FORALL_THM")]))
  let t155 = @tactics.repeat_tac(@tactics.disch_tac)
  let t153 = @term_syntax.parse_term("(b : A)")
  let t154 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : A)"), t153]))
  let t152 = @tactics.repeat_tac(@tactics.disch_tac)
  let t151 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : Ring[A])"))
  let t150 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")])), t150), t151), t152), t154), t155), t156), t157), t162), t163), t166), t167), @tactics.conj_tac), t168), t189), t190), t191), t192), t193), t194), t195), t196), t197), t198), t199), t200), t201), t205), t213), t214), t215), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("MONTGOMERY_ADD_ASSOC", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], ∀ r : Option[(A, A)], field(f) && !(ring_char(f) == 2) && montgomery_nonsingular((f, a, b)) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_curve((f, a, b), p) && montgomery_curve((f, a, b), q) && montgomery_curve((f, a, b), r) → montgomery_add((f, a, b), p, montgomery_add((f, a, b), q, r)) == montgomery_add((f, a, b), montgomery_add((f, a, b), p, q), r)"), t216))
}

///|
/// MONTGOMERY_GROUP
fn step_21() -> Unit raise {
  let t224 = @simp.asm_simp_tac(@list.List([thm_store.get("MONTGOMERY_CURVE_NEG"), @ringtheory.thm("FIELD_IMP_INTEGRAL_DOMAIN")]))
  let t225 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MONTGOMERY_ADD_SYM")), t224)
  let t226 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("MONTGOMERY_ADD_LNEG")])), t225])
  let t223 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(x : _) == (a : _) && x == (y : _) → x == a && y == a")))
  let t227 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), @tactics.gen_tac), @tactics.strip_tac), t223), @tactics.conj_tac), t226)
  let t228 = @simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM"), thm_store.get("montgomery_add")]))
  let t222 = @simp.asm_simp_tac(@list.List([thm_store.get("MONTGOMERY_ADD_ASSOC")]))
  let t229 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t222)
  let t221 = @simp.asm_simp_tac(@list.List([thm_store.get("MONTGOMERY_CURVE_ADD")]))
  let t230 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t221)
  let t220 = @simp.asm_simp_tac(@list.List([thm_store.get("MONTGOMERY_CURVE_NEG"), @ringtheory.thm("FIELD_IMP_INTEGRAL_DOMAIN")]))
  let t231 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t220)
  let t232 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("IN"), thm_store.get("montgomery_curve")])), t231, t230, t229, t228, t227])
  let t219 = @tactics.repeat_tac(@tactics.conj_tac)
  let t218 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_group"), @equal.gsym(@bool.conjunct2(@grouptheory.thm("group_tybij")))]))
  let t217 = @simp.rewrite_tac(@list.List([@grouptheory.thm("group_carrier"), @grouptheory.thm("group_id"), @grouptheory.thm("group_inv"), @grouptheory.thm("group_mul"), @equal.gsym(@pair.thm("PAIR_EQ"))]))
  let t233 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t217), t218), t219), t232)
  thm_store.set("MONTGOMERY_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → group_carrier(montgomery_group((f, a, b))) == montgomery_curve((f, a, b)) && group_id(montgomery_group((f, a, b))) == NONE && group_inv(montgomery_group((f, a, b))) == montgomery_neg((f, a, b)) && group_mul(montgomery_group((f, a, b))) == montgomery_add((f, a, b))"), t233))
}

///|
/// ABELIAN_MONTGOMERY_GROUP
fn step_22() -> Unit raise {
  let t236 = @meson.asm_meson_tac(@list.List([thm_store.get("MONTGOMERY_ADD_SYM")]))
  let t235 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t234 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("abelian_group"), thm_store.get("MONTGOMERY_GROUP")]))
  let t237 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t234), t235), t236)
  thm_store.set("ABELIAN_MONTGOMERY_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → abelian_group(montgomery_group((f, a, b)))"), t237))
}

///|
/// GROUP_POW_MONTGOMERY_TORSION
fn step_23() -> Unit raise {
  let t240 = @simp.asm_rewrite_tac(@list.List([thm_store.get("montgomery_add")]))
  let t239 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("group_pow"), @arith.thm("EVEN"), thm_store.get("MONTGOMERY_GROUP"), @class.thm("COND_SWAP")]))
  let t238 = @tactics.repeat_tac(@tactics.gen_tac)
  let t241 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")])), t238), @tactics.strip_tac), @nums.induct_tac), t239), @class.cond_cases_tac), t240)
  thm_store.set("GROUP_POW_MONTGOMERY_TORSION", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ P : _, ∀ n : Num, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → group_pow(montgomery_group((f, a, b)), SOME((ring_0(f), ring_0(f))), n) == (if EVEN(n) { NONE } else { SOME((ring_0(f), ring_0(f))) })"), t241))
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
}
