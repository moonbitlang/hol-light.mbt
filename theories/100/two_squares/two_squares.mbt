// Translated from upstream 100/two_squares.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/two_squares")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// 100/two_squares.ml:7
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// involution
fn step_2() -> Unit raise {
  thm_store.set("involution", @pair.new_definition(@term_syntax.parse_term("(involution : ((_) -> _, (_) -> Bool) -> Bool)((f : (_) -> _), (s : (_) -> Bool)) == (∀ x : _, IN(x, s) → IN(f(x), s) && f(f(x)) == x)")))
}

///|
/// INVOLUTION_IMAGE
fn step_3() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("involution"), @sets.thm("EXTENSION"), @sets.thm("IN_IMAGE")])), t1)
  thm_store.set("INVOLUTION_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> _, ∀ s : (_) -> Bool, involution(f, s) → IMAGE(f, s) == s"), t2))
}

///|
/// INVOLUTION_DELETE
fn step_4() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([]))
  let t4 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("involution"), @sets.thm("IN_DELETE")])), t3)
  thm_store.set("INVOLUTION_DELETE", @tactics.prove(@term_syntax.parse_term("involution((f : (_) -> _), (s : (_) -> Bool)) && IN((a : _), s) && f(a) == a → involution(f, DELETE(s, a))"), t4))
}

///|
/// INVOLUTION_STEPDOWN
fn step_5() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([]))
  let t6 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("involution"), @sets.thm("IN_DIFF"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")])), t5)
  thm_store.set("INVOLUTION_STEPDOWN", @tactics.prove(@term_syntax.parse_term("involution((f : (_) -> _), (s : (_) -> Bool)) && IN((a : _), s) → involution(f, DIFF(s, INSERT(a, INSERT(f(a), EMPTY))))"), t6))
}

///|
/// INVOLUTION_NOFIXES
fn step_6() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([]))
  let t8 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("involution"), @sets.thm("IN_ELIM_THM")])), t7)
  thm_store.set("INVOLUTION_NOFIXES", @tactics.prove(@term_syntax.parse_term("involution((f : (_) -> _), (s : (_) -> Bool)) → involution(f, {(x : _) | IN(x, s) && !(f(x) == x)})"), t8))
}

///|
/// INVOLUTION_SUBSET
fn step_7() -> Unit raise {
  let t9 = @meson.meson_tac(@list.List([]))
  let t10 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("involution"), @sets.thm("SUBSET")])), t9)
  thm_store.set("INVOLUTION_SUBSET", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> _, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, involution(f, s) && (∀ x : _, IN(x, t) → IN(f(x), t)) && SUBSET(t, s) → involution(f, t)"), t10))
}

///|
/// INVOLUTION_EVEN
fn step_8() -> Unit raise {
  let t11 = @meson.meson_tac(@list.List([@sets.thm("INVOLUTION_EVEN_NOFIXPOINTS")]))
  let t12 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("involution")])), t11)
  thm_store.set("INVOLUTION_EVEN", @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) && involution((f : (A) -> A), s) && (∀ x : A, IN(x, s) → !(f(x) == x)) → EVEN(CARD(s))"), t12))
}

///|
/// INVOLUTION_FIX_ODD
fn step_9() -> Unit raise {
  let t22 = @meson.asm_meson_tac(@list.List([]))
  let t21 = @simp.asm_simp_tac(@list.List([thm_store.get("INVOLUTION_DELETE"), @sets.thm("FINITE_DELETE"), @sets.thm("IN_DELETE")]))
  let t20 = @tactics.match_mp_tac(thm_store.get("INVOLUTION_EVEN"))
  let t19 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_DELETE"), @sets.thm("IN_DELETE"), @arith.thm("ODD"), @arith.thm("NOT_ODD")]))
  let t17 = @meson.asm_meson_tac(@list.List([]))
  let t18 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_INSERT"), @sets.thm("IN_DELETE")])), t17), @tactics.all_tac])
  let t16 = @tactics.subgoal_then(@term_syntax.parse_term("(s : (A) -> Bool) == INSERT((a : A), DELETE(s, a))"), fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s14 = @tactics.subst1_tac(x13)
    fn(x15 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s14(x15)
    }
  })
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@bool.thm("EXISTS_UNIQUE_DEF")])), @tactics.strip_tac), t16), t18), t19), t20), t21), t22)
  thm_store.set("INVOLUTION_FIX_ODD", @tactics.prove(@term_syntax.parse_term("FINITE((s : (A) -> Bool)) && involution((f : (A) -> A), s) && existsunique((a : A) => IN(a, s) && f(a) == a) → ODD(CARD(s))"), t23))
}

///|
/// INVOLUTION_ODD
fn step_10() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([thm_store.get("INVOLUTION_EVEN")]))
  let t25 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_EVEN"))])), t24)
  thm_store.set("INVOLUTION_ODD", @tactics.prove(@term_syntax.parse_term("∀ n : _, ∀ s : (_) -> Bool, FINITE(s) && involution((f : (_) -> _), s) && ODD(CARD(s)) → (∃ a : _, IN(a, s) && f(a) == a)"), t25))
}

///|
/// INVOLUTION_FIX_FIX
fn step_11() -> Unit raise {
  let t29 = @simp.asm_rewrite_tac(@list.List([]))
  let t28 = @tactics.match_mp_tac(thm_store.get("INVOLUTION_FIX_ODD"))
  let t27 = @simp.asm_rewrite_tac(@list.List([]))
  let t26 = @tactics.match_mp_tac(thm_store.get("INVOLUTION_ODD"))
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t26), t27), t28), t29)
  thm_store.set("INVOLUTION_FIX_FIX", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> _, ∀ g : (_) -> _, ∀ s : (_) -> Bool, FINITE(s) && involution(f, s) && involution(g, s) && existsunique((x : _) => IN(x, s) && f(x) == x) → (∃ x : _, IN(x, s) && g(x) == x)"), t30))
}

///|
/// zset
fn step_12() -> Unit raise {
  thm_store.set("zset", @pair.new_definition(@term_syntax.parse_term("(zset : (Num, (Num, Num, Num)) -> Bool)((a : Num)) == {((x : Num), (y : Num), (z : Num)) | EXP(x, 2) + 4 * (y * z) == a}")))
}

///|
/// zag
fn step_13() -> Unit raise {
  thm_store.set("zag", @pair.new_definition(@term_syntax.parse_term("(zag : ((Num, Num, Num)) -> (Num, Num, Num))(((x : Num), (y : Num), (z : Num))) == (if x + z < y { (x + 2 * z, z, y - (x + z)) } else { if x < 2 * y { (2 * y - x, y, x + z - y) } else { (x - 2 * y, x + z - y, y) } })")))
}

///|
/// tag
fn step_14() -> Unit raise {
  thm_store.set("tag", @pair.new_definition(@term_syntax.parse_term("(tag : ((Num, Num, Num)) -> (Num, Num, Num))(((x : Num), (y : Num), (z : Num))) == (x, z, y)")))
}

///|
/// ZAG_INVOLUTION_GENERAL
fn step_15() -> Unit raise {
  let t40 = @tactics.pop_assum_list(fn(x39 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x35 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s36 = @tactics.mp_tac(x35)
      fn(x37 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s36(x37)
      }
    })(((x38 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x38))(x39))
  })
  let t34 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t33 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t32 = @simp.rewrite_tac(@list.List([thm_store.get("zag")]))
  let t31 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t41 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("zag")])), t31), t32), t33), t34), t40), @int.arith_tac)
  thm_store.set("ZAG_INVOLUTION_GENERAL", @tactics.prove(@term_syntax.parse_term("0 < (x : Num) && 0 < (y : Num) && 0 < (z : Num) → zag(zag((x, y, z))) == (x, y, z)"), t41))
}

///|
/// IN_TRIPLE
fn step_16() -> Unit raise {
  let t42 = @meson.meson_tac(@list.List([]))
  let t43 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @pair.thm("PAIR_EQ")])), t42)
  thm_store.set("IN_TRIPLE", @tactics.prove(@term_syntax.parse_term("IN(((a : _), (b : _), (c : _)), {((x : _), (y : _), (z : _)) | (P : (_, _, _) -> Bool)(x, y, z)}) == P(a, b, c)"), t43))
}

///|
/// PRIME_SQUARE
fn step_17() -> Unit raise {
  let t58 = @simp.asm_simp_tac(@list.List([@arith.thm("EQ_MULT_LCANCEL")]))
  let t57 = @simp.gen_rewrite_tac(fn(x56 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x50 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s51 = @equal.rand_conv(x50)
      fn(x52 : @kernel.Term) -> @kernel.Thm raise {
        s51(x52)
      }
    })((fn(x53 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s54 = @equal.land_conv(x53)
      fn(x55 : @kernel.Term) -> @kernel.Thm raise {
        s54(x55)
      }
    })(x56))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) == n * 1"))]))
  let t49 = @simp.asm_simp_tac(@list.List([@prime.thm("DIVIDES_LMUL"), @prime.thm("DIVIDES_REFL")]))
  let t48 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t47 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t46 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t45 = @simp.rewrite_tac(@list.List([@int.thm("prime"), @class.thm("NOT_FORALL_THM"), @class.thm("DE_MORGAN_THM")]))
  let t44 = @simp.asm_rewrite_tac(@list.List([@prime.thm("PRIME_0"), @arith.thm("MULT_CLAUSES")]))
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))), t44), t45), t46), t47), @tactics.disj2_tac), t48), t49), t57), t58)
  thm_store.set("PRIME_SQUARE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, !prime(n * n)"), t59))
}

///|
/// PRIME_4X
fn step_18() -> Unit raise {
  let t67 = @tactics.pop_assum(fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s65 = @tactics.mp_tac(x64)
    fn(x66 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s65(x66)
    }
  })
  let t63 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t62 = @simp.asm_simp_tac(@list.List([@equal.gsym(@arith.thm("MULT_ASSOC")), @prime.thm("DIVIDES_RMUL"), @prime.thm("DIVIDES_REFL"), @calc_num.thm("ARITH_EQ")]))
  let t61 = @tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("2 * 2"))))
  let t60 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@int.thm("prime"), @class.thm("NOT_FORALL_THM"), @class.thm("DE_MORGAN_THM")]))), @tactics.disj2_tac), t60), t61), t62), t63), t67), @int.arith_tac)
  thm_store.set("PRIME_4X", @tactics.prove(@term_syntax.parse_term("∀ n : Num, !prime(4 * n)"), t68))
}

///|
/// PRIME_XYZ_NONZERO
fn step_19() -> Unit raise {
  let t74 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_2"), @arith.thm("MULT_CLAUSES"), @arith.thm("ADD_CLAUSES"), thm_store.get("PRIME_SQUARE"), thm_store.get("PRIME_4X")]))
  let t73 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x70 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s71 = @tactics.subst1_tac(x70)
    fn(x72 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s71(x72)
    }
  }))
  let t69 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM"), @int.arith_rule(@term_syntax.parse_term("!(0 < (x : Num)) == (x == 0)"))]))
  let t75 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@class.contrapos_conv), t69), t73), t74)
  thm_store.set("PRIME_XYZ_NONZERO", @tactics.prove(@term_syntax.parse_term("prime(EXP((x : Num), 2) + 4 * ((y : Num) * (z : Num))) → 0 < x && 0 < y && 0 < z"), t75))
}

///|
/// ZAG_INVOLUTION
fn step_20() -> Unit raise {
  let t93 = @meson.asm_meson_tac(@list.List([thm_store.get("PRIME_XYZ_NONZERO")]))
  let t94 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ZAG_INVOLUTION_GENERAL")), t93)
  let t89 = @equal.gsym(@int.thm("INT_OF_NUM_SUB"))
  let t90 = @equal.gsym(@int.thm("INT_OF_NUM_MUL"))
  let t91 = @equal.gsym(@int.thm("INT_OF_NUM_ADD"))
  let t92 = @simp.asm_simp_tac(@list.List([@equal.gsym(@int.thm("INT_OF_NUM_EQ")), t91, @arith.thm("EXP_2"), t90, t89, @arith.thm("LT_IMP_LE")]))
  let t88 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("NOT_LT")])))
  let t87 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IN_TRIPLE")]))
  let t86 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t95 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("zag")])), t86), t87), t88), t92), @int.int_arith_tac), t94])
  let t85 = @tactics.disch_then(fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x81 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s82 = @tactics.subst_all_tac(x81)
      fn(x83 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s82(x83)
      }
    })(@equal.sym(x84))
  })
  let t80 = @simp.rewrite_tac(@list.List([thm_store.get("zset"), thm_store.get("IN_TRIPLE")]))
  let t77 = @term_syntax.parse_term("(z : Num)")
  let t78 = @term_syntax.parse_term("(y : Num)")
  let t79 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Num)"), t78, t77]))
  let t76 = @simp.rewrite_tac(@list.List([thm_store.get("involution"), @pair.thm("FORALL_PAIR_THM")]))
  let t96 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t76), t79), t80), t85), @tactics.conj_tac), t95)
  thm_store.set("ZAG_INVOLUTION", @tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) → involution(zag, zset(p))"), t96))
}

///|
/// TAG_INVOLUTION
fn step_21() -> Unit raise {
  let t98 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_AC")]))
  let t97 = @simp.rewrite_tac(@list.List([thm_store.get("IN_TRIPLE")]))
  let t99 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("involution"), thm_store.get("tag"), thm_store.get("zset"), @pair.thm("FORALL_PAIR_THM")])), t97), t98)
  thm_store.set("TAG_INVOLUTION", @tactics.prove(@term_syntax.parse_term("∀ a : Num, involution(tag, zset(a))"), t99))
}

///|
/// ZAG_LEMMA
fn step_22() -> Unit raise {
  let t106 = @tactics.pop_assum_list(fn(x105 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s102 = @tactics.mp_tac(x101)
      fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s102(x103)
      }
    })(((x104 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x104))(x105))
  })
  let t100 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_simp_tac(@list.List([@pair.thm("PAIR_EQ")]))))
  let t107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("zag"), @int.thm("INT_POW_2")])), t100), t106), @int.arith_tac)
  thm_store.set("ZAG_LEMMA", @tactics.prove(@term_syntax.parse_term("zag(((x : Num), (y : Num), (z : Num))) == (x, y, z) → y == x"), t107))
}

///|
/// ZSET_BOUND
fn step_23() -> Unit raise {
  let t123 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < (a : Num) → 1 <= 4 * a"))]))
  let t122 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_MULT_RCANCEL")]))
  let t121 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((y : Num) <= 4 * ((a : Num) * y)) == (1 * y <= 4 * a * y)"))]))
  let t120 = @list.List([@simp.gen_rewrite_tac(fn(x119 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x113 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s114 = @equal.rand_conv(x113)
      fn(x115 : @kernel.Term) -> @kernel.Thm raise {
        s114(x115)
      }
    })((fn(x116 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s117 = @equal.rand_conv(x116)
      fn(x118 : @kernel.Term) -> @kernel.Thm raise {
        s117(x118)
      }
    })(x119))
  }, @list.List([@arith.thm("MULT_SYM")])), @tactics.all_tac])
  let t124 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(y : Num) <= (z : Num) → y <= (x : Num) + z")))), t120), t121), t122), t123)
  let t125 = @list.List([@meson.meson_tac(@list.List([@arith.thm("EXP_2"), @arith.thm("LE_SQUARE_REFL"), @int.arith_rule(@term_syntax.parse_term("(a : Num) <= (b : Num) → a <= b + (c : Num)"))])), t124])
  let t112 = @tactics.first_x_assum(fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s109 = @tactics.subst1_tac(x108)
      fn(x110 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s109(x110)
      }
    })(@equal.sym(x111))
  })
  let t126 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t112), @tactics.conj_tac), t125)
  thm_store.set("ZSET_BOUND", @tactics.prove(@term_syntax.parse_term("0 < (y : Num) && 0 < (z : Num) && EXP((x : Num), 2) + 4 * (y * z) == (p : Num) → x <= p && y <= p && z <= p"), t126))
}

///|
/// ZSET_FINITE
fn step_24() -> Unit raise {
  let t155 = @meson.asm_meson_tac(@list.List([thm_store.get("ZSET_BOUND"), thm_store.get("PRIME_XYZ_NONZERO")]))
  let t154 = @simp.rewrite_tac(@list.List([]))
  let t152 = @term_syntax.parse_term("(z : Num)")
  let t153 = @tactics.map_every(fn(x149 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s150 = @tactics.exists_tac(x149)
    fn(x151 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s150(x151)
    }
  }, @list.List([@term_syntax.parse_term("(y : Num)"), t152]))
  let t148 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t147 = @simp.asm_rewrite_tac(@list.List([]))
  let t144 = @term_syntax.parse_term("(z : Num)")
  let t145 = @term_syntax.parse_term("(y : Num)")
  let t146 = @tactics.map_every(fn(x141 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s142 = @tactics.exists_tac(x141)
    fn(x143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s142(x143)
    }
  }, @list.List([@term_syntax.parse_term("(x : Num)"), t145, t144]))
  let t140 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Num) < (p : Num) + 1) == (x <= p)")), @pair.thm("PAIR_EQ")]))
  let t139 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @pair.thm("EXISTS_PAIR_THM"), @pair.thm("PAIR_EQ")]))
  let t136 = @term_syntax.parse_term("(z : Num)")
  let t137 = @term_syntax.parse_term("(y : Num)")
  let t138 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Num)"), t137, t136]))
  let t135 = @simp.rewrite_tac(@list.List([thm_store.get("zset"), @sets.thm("SUBSET"), @pair.thm("FORALL_PAIR_THM"), thm_store.get("IN_TRIPLE")]))
  let t134 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) → (c : Bool)) == (b → a → c)"))]))(@sets.thm("FINITE_SUBSET")))
  let t133 = @tactics.disch_then(fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x128
    let t131 = @drule.match_mp(@sets.thm("FINITE_PRODUCT"))
    @tactics.mp_tac(@lib.funpow(2, fn(x132 : @kernel.Thm) -> @kernel.Thm raise {
      t131(((x130 : @kernel.Thm) => @bool.conj(th, x130))(x132))
    }, th))
  })
  let t127 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Num) + 1"), @sets.thm("FINITE_NUMSEG_LT")))
  let t156 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t127), t133), t134), t135), t138), t139), t140), @tactics.disch_tac), t146), t147), t148), t153), t154), t155)
  thm_store.set("ZSET_FINITE", @tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) → FINITE(zset(p))"), t156))
}

///|
/// SUM_OF_TWO_SQUARES
fn step_25() -> Unit raise {
  let t226 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES")]))
  let t225 = @simp.asm_rewrite_tac(@list.List([]))
  let t224 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == 1"))
  let t223 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("ADD_CLAUSES")]))
  let t222 = @tactics.undisch_tac(@term_syntax.parse_term("4 * (k : Num) + 1 == (x : Num) * (4 * (z : Num) + x)"))
  let t221 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((z : Num) == 0)")), @int.arith_tac)])
  let t220 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Num) == 0"))
  let t219 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t227 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("4 * (z : Num) + (x : Num) == 1")), t219), t220), t221), t222), t223), t224), t225), t226), @int.arith_tac)
  let t218 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("ADD_EQ_0"), @calc_num.thm("ARITH_EQ")]))
  let t228 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("4 * (k : Num) + 1 == (x : Num) * (4 * (z : Num) + x)")), t218), t227])
  let t217 = @simp.asm_simp_tac(@list.List([@arith.thm("EQ_MULT_LCANCEL")]))
  let t229 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) == a * (b : Num)) == (a * b == a * 1)"))])), t217), @tactics.strip_tac), t228)
  let t216 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @pair.thm("PAIR_EQ")]))
  let t230 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("4 * (k : Num) + 1 == 1 * (4 * (z : Num) + 1)")), t216), @int.arith_tac), t229])
  let t215 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s210 = @tactics.subst_all_tac(x209)
    fn(x211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s210(x211)
    }
  }, fn(x212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s213 = @tactics.mp_tac(x212)
    fn(x214 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s213(x214)
    }
  }))
  let t208 = @simp.simp_tac(@list.List([@prime.thm("DIVIDES_RMUL"), @prime.thm("DIVIDES_REFL")]))
  let t204 = @term_syntax.parse_term("(x : Num)")
  let t207 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s199 = @tactics.assume_tac(x198)
    fn(x200 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s199(x200)
    }
  }, fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x201 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s202 = @tactics.mp_tac(x201)
      fn(x203 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s202(x203)
      }
    })(((x205 : @kernel.Thm) => @bool.spec(t204, x205))(x206))
  }))
  let t197 = @simp.rewrite_tac(@list.List([@int.thm("prime")]))
  let t196 = @simp.asm_rewrite_tac(@list.List([]))
  let t195 = @tactics.undisch_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t194 = @tactics.disch_then(fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s191 = @tactics.assume_tac(x190)
      fn(x192 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s191(x192)
      }
    })(@equal.sym(x193))
  })
  let t189 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_2"), @int.arith_rule(@term_syntax.parse_term("(x : Num) * x + 4 * (x * (z : Num)) == x * (4 * z + x)"))]))
  let t188 = @tactics.undisch_tac(@term_syntax.parse_term("EXP((x : Num), 2) + 4 * (x * (z : Num)) == 4 * (k : Num) + 1"))
  let t185 = @drule.match_mp(thm_store.get("ZAG_LEMMA"))
  let t187 = @tactics.first_assum(fn(x186 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s183 = @tactics.subst_all_tac(x182)
      fn(x184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s183(x184)
      }
    })(t185(x186))
  })
  let t181 = @simp.rewrite_tac(@list.List([thm_store.get("zset"), thm_store.get("IN_TRIPLE")]))
  let t179 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @int.arith_rule(@term_syntax.parse_term("!(1 + (k : Num) < 1)")), @pair.thm("PAIR_EQ")]))
  let t178 = @simp.rewrite_tac(@list.List([thm_store.get("zset"), thm_store.get("zag"), thm_store.get("IN_TRIPLE"), @calc_num.thm("ARITH")]))
  let t180 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x174 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s175 = @tactics.subst1_tac(x174)
      fn(x176 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s175(x176)
      }
    })(@equal.sym(x177))
  }), t178), t179), @int.arith_tac)])
  let t171 = @term_syntax.parse_term("(z : Num)")
  let t172 = @term_syntax.parse_term("(y : Num)")
  let t173 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Num)"), t172, t171]))
  let t170 = @simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM")]))
  let t169 = @tactics.exists_tac(@term_syntax.parse_term("(1, 1, (k : Num))"))
  let t168 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_UNIQUE_ALT")]))
  let t167 = @simp.asm_simp_tac(@list.List([thm_store.get("ZAG_INVOLUTION"), thm_store.get("TAG_INVOLUTION"), thm_store.get("ZSET_FINITE")]))
  let t166 = @tactics.exists_tac(@term_syntax.parse_term("zag"))
  let t165 = @tactics.match_mp_tac(thm_store.get("INVOLUTION_FIX_FIX"))
  let t163 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("4 * ((x : Num) * (y : Num)) == 2 * x * (2 * y)"))]))
  let t162 = @simp.rewrite_tac(@list.List([thm_store.get("zset"), thm_store.get("IN_TRIPLE"), @arith.thm("EXP_2")]))
  let t164 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @pair.thm("FORALL_PAIR_THM"), thm_store.get("tag"), @pair.thm("PAIR_EQ")])), t162), t163)])
  let t161 = @tactics.subgoal_then(@term_syntax.parse_term("∃ t : (Num, Num, Num), IN(t, zset((p : Num))) && tag(t) == t"), fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s159 = @tactics.mp_tac(x158)
    fn(x160 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s159(x160)
    }
  })
  let t157 = @tactics.repeat_tac(@tactics.strip_tac)
  let t231 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([])), t157), t161), t164), t165), t166), t167), t168), t169), t170), t173), @tactics.eq_tac), t180), t181), @tactics.strip_tac), t187), t188), t189), t194), t195), t196), t197), t207), t208), t215), t230)
  thm_store.set("SUM_OF_TWO_SQUARES", @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ k : Num, prime(p) && p == 4 * k + 1 → (∃ x : Num, ∃ y : Num, p == EXP(x, 2) + EXP(y, 2))"), t231))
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
