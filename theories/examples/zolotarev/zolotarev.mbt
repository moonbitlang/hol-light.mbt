// Translated from upstream Examples/zolotarev.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/zolotarev")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// zolotarev
fn step_1() -> Unit raise {
  thm_store.set("zolotarev", @pair.new_definition(@term_syntax.parse_term("(zolotarev : ((Num, Num), Num) -> Num)(((a : Num), (n : Num))) == ((m : Num) => if m < n { MOD(a * m, n) } else { m })")))
}

///|
/// PERMUTES_ZOLOTAREV
fn step_2() -> Unit raise {
  let t7 = @meson.asm_meson_tac(@list.List([@int.number_rule(@term_syntax.parse_term("coprime(((a : Num), (n : Num))) && op_eq_eq(a * (x : Num), a * (y : Num), mod(n)) → op_eq_eq(x, y, mod(n))"))]))
  let t6 = @simp.asm_rewrite_tac(@list.List([]))
  let t5 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t4 = @tactics.match_mp_tac(@pocklington.thm("CONG_IMP_EQ"))
  let t3 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2 = @simp.simp_tac(@list.List([thm_store.get("zolotarev"), @sets.thm("IN_ELIM_THM"), @arith.thm("MOD_LT_EQ_LT"), @equal.gsym(@int.thm("CONG"))]))
  let t1 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM"), @sets.thm("FORALL_IN_GSPEC")]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@permutations.thm("PERMUTES_FINITE_INJECTIVE"), @sets.thm("FINITE_NUMSEG_LT")])), t1), t2), t3), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4), t5), t6), t7)
  thm_store.set("PERMUTES_ZOLOTAREV", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutes(zolotarev((a, n)), {(m : Num) | m < n})"), t8))
}

///|
/// PERMUTES_ZOLOTAREV_ALT
fn step_3() -> Unit raise {
  let t15 = @simp.rewrite_tac(@list.List([thm_store.get("zolotarev")]))
  let t14 = @simp.simp_tac(@list.List([@theorems.thm("IMP_CONJ"), @int.arith_rule(@term_syntax.parse_term("!(0 < (m : Num)) == (m == 0)"))]))
  let t13 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM")]))
  let t12 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t11 = @simp.asm_simp_tac(@list.List([thm_store.get("PERMUTES_ZOLOTAREV")]))
  let t10 = @tactics.exists_tac(@term_syntax.parse_term("{(m : Num) | m < (n : Num)}"))
  let t9 = @tactics.match_mp_tac(@permutations.thm("PERMUTES_SUPERSET"))
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9), t10), t11), t12), t13), t14), t15), @int.arith_tac)
  thm_store.set("PERMUTES_ZOLOTAREV_ALT", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutes(zolotarev((a, n)), {(m : Num) | 0 < m && m < n})"), t16))
}

///|
/// PERMUTATION_ZOLOTAREV
fn step_4() -> Unit raise {
  let t19 = @simp.asm_simp_tac(@list.List([thm_store.get("PERMUTES_ZOLOTAREV"), @sets.thm("FINITE_NUMSEG_LT")]))
  let t18 = @tactics.exists_tac(@term_syntax.parse_term("{(m : Num) | m < (n : Num)}"))
  let t17 = @simp.rewrite_tac(@list.List([@permutations.thm("PERMUTATION_PERMUTES")]))
  let t20 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t17), t18), t19)
  thm_store.set("PERMUTATION_ZOLOTAREV", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutation(zolotarev((a, n)))"), t20))
}

///|
/// ZOLATAREV_MOD
fn step_5() -> Unit raise {
  let t21 = @meson.meson_tac(@list.List([@arith.thm("MOD_MULT_MOD2"), @arith.thm("MOD_MOD_REFL")]))
  let t22 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("zolotarev")])), t21)
  thm_store.set("ZOLATAREV_MOD", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, zolotarev((MOD(a, n), n)) == zolotarev((a, n))"), t22))
}

///|
/// ZOLOTAREV_CONG
fn step_6() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([@int.thm("CONG"), thm_store.get("ZOLATAREV_MOD")]))
  thm_store.set("ZOLOTAREV_CONG", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ n : Num, op_eq_eq(a, b, mod(n)) → zolotarev((a, n)) == zolotarev((b, n))"), t23))
}

///|
/// zolotarevu
fn step_7() -> Unit raise {
  thm_store.set("zolotarevu", @pair.new_definition(@term_syntax.parse_term("(zolotarevu : ((Num, Num), Num) -> Num)(((a : Num), (n : Num))) == ((m : Num) => if coprime((m, n)) && m < n { MOD(a * m, n) } else { m })")))
}

///|
/// PERMUTES_ZOLOTAREVU
fn step_8() -> Unit raise {
  let t33 = @meson.asm_meson_tac(@list.List([@int.number_rule(@term_syntax.parse_term("coprime(((a : Num), (n : Num))) && op_eq_eq(a * (x : Num), a * (y : Num), mod(n)) → op_eq_eq(x, y, mod(n))"))]))
  let t32 = @simp.asm_rewrite_tac(@list.List([]))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t30 = @tactics.match_mp_tac(@pocklington.thm("CONG_IMP_EQ"))
  let t29 = @list.List([@meson.asm_meson_tac(@list.List([])), @int.asm_arith_tac, @tactics.all_tac])
  let t28 = @tactics.repeat_tac(@tactics.strip_tac)
  let t27 = @simp.simp_tac(@list.List([@int.thm("COPRIME_LMOD"), @prime.thm("COPRIME_LMUL")]))
  let t26 = @simp.simp_tac(@list.List([thm_store.get("zolotarevu"), @sets.thm("IN_ELIM_THM"), @arith.thm("MOD_LT_EQ_LT"), @equal.gsym(@int.thm("CONG"))]))
  let t25 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM"), @sets.thm("FORALL_IN_GSPEC")]))
  let t24 = @simp.simp_tac(@list.List([@permutations.thm("PERMUTES_FINITE_INJECTIVE"), @sets.thm("FINITE_RESTRICT"), @sets.thm("FINITE_NUMSEG_LT")]))
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == {(x : _) | IN(x, {(y : _) | Q(y)}) && P(x)}"))])), t24), t25), t26), t27), t28), t29), t30), t31), t32), t33)
  thm_store.set("PERMUTES_ZOLOTAREVU", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutes(zolotarevu((a, n)), {(m : Num) | coprime((m, n)) && m < n})"), t34))
}

///|
/// PERMUTATION_ZOLOTAREVU
fn step_9() -> Unit raise {
  let t39 = @simp.asm_simp_tac(@list.List([thm_store.get("PERMUTES_ZOLOTAREVU"), @sets.thm("IN_ELIM_THM")]))
  let t38 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t37 = @simp.simp_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT"), @sets.thm("FINITE_RESTRICT")]))
  let t36 = @tactics.exists_tac(@term_syntax.parse_term("{(m : Num) | IN(m, {(m : Num) | m < (n : Num)}) && coprime((m, n))}"))
  let t35 = @simp.rewrite_tac(@list.List([@permutations.thm("PERMUTATION_PERMUTES")]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t35), t36), t37), t38), t39)
  thm_store.set("PERMUTATION_ZOLOTAREVU", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutation(zolotarevu((a, n)))"), t40))
}

///|
/// ZOLATAREVU_MOD
fn step_10() -> Unit raise {
  let t41 = @meson.meson_tac(@list.List([@arith.thm("MOD_MULT_MOD2"), @arith.thm("MOD_MOD_REFL")]))
  let t42 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("zolotarevu")])), t41)
  thm_store.set("ZOLATAREVU_MOD", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, zolotarevu((MOD(a, n), n)) == zolotarevu((a, n))"), t42))
}

///|
/// ZOLOTAREVU_PRIMITIVE
fn step_11() -> Unit raise {
  let t85 = @sets.set_tac(@list.List([]))
  let t86 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@pocklington.thm("PRIMITIVE_ROOT_IMAGE")])), t85)
  let t84 = @simp.rewrite_tac(@list.List([@int.thm("CONG"), @arith.thm("ADD_SYM")]))
  let t83 = @simp.asm_simp_tac(@list.List([@pocklington.thm("ORDER_DIVIDES_EXPDIFF"), @int.thm("CONG_RMOD"), @pocklington.thm("CONG_REFL")]))
  let t81 = @equal.gsym(@int.thm("CONG"))
  let t82 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("EXP_ADD")), t81]))
  let t80 = @simp.rewrite_tac(@list.List([@arith.thm("MOD_MULT_MOD2")]))
  let t79 = @simp.rewrite_tac(@list.List([@arith.thm("MOD_MOD_REFL")]))
  let t78 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.thm("MOD_MULT_MOD2"))]))
  let t77 = @simp.asm_rewrite_tac(@list.List([@int.thm("COPRIME_RMOD"), @prime.thm("COPRIME_REXP")]))
  let t87 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@prime.thm("COPRIME_SYM")])), t77), t78), t79), t80), t82), t83), t84)
  let t76 = @meson.meson_tac(@list.List([@pocklington.thm("CONG_IMP_EQ")]))
  let t88 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("CONG")), @pocklington.thm("CONG_ADD_RCANCEL_EQ")])), t76)
  let t75 = @meson.meson_tac(@list.List([@pocklington.thm("CONG_IMP_EQ")]))
  let t74 = @simp.asm_simp_tac(@list.List([@pocklington.thm("ORDER_DIVIDES_EXPDIFF")]))
  let t89 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("CONG"))])), t74), t75), @int.arith_tac, t88, t87, t86])
  let t73 = @tactics.repeat_tac(@tactics.conj_tac)
  let t72 = @simp.asm_simp_tac(@list.List([thm_store.get("zolotarevu"), @arith.thm("MOD_LT_EQ")]))
  let t71 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("IMP_CONJ")]))
  let t70 = @simp.simp_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT"), @permutations.thm("PERMUTES_FINITE_INJECTIVE")]))
  let t68 = @term_syntax.parse_term("{(i : Num) | i < phi((n : Num))}")
  let t69 = @tactics.map_every(fn(x65 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s66 = @tactics.exists_tac(x65)
    fn(x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s66(x67)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num) => MOD(EXP((g : Num), i), (n : Num))"), t68]))
  let t64 = @tactics.match_mp_tac(@permutations.thm("EVENPERM_TRANSFER"))
  let t62 = @simp.asm_simp_tac(@list.List([@equal.gsym(@arith.thm("NOT_EVEN")), @pocklington.thm("EVEN_PHI"), @pocklington.thm("PHI_EQ_0")]))
  let t63 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@permutations.thm("EVENPERM_CYCLIC_N")])), t62)])
  let t60 = @term_syntax.parse_term("evenperm((i : Num) => if i < phi((n : Num)) { MOD(i + (k : Num), phi(n)) } else { i })")
  let t61 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t60)
  let t59 = @simp.asm_simp_tac(@list.List([@primitive.thm("QUADRATIC_RESIDUE_MODULO_PRIMITIVE_POWER")]))
  let t58 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@pocklington.thm("ORDER_EQ_0"), @prime.thm("COPRIME_SYM"), @pocklington.thm("PHI_EQ_0")]))])
  let t57 = @class.asm_cases_tac(@term_syntax.parse_term("coprime(((n : Num), (g : Num)))"))
  let t56 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("CONG")), thm_store.get("ZOLATAREVU_MOD")]))
  let t55 = @tactics.disch_then(fn(x52 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s53 = @tactics.subst_all_tac(x52)
    fn(x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s53(x54)
    }
  })
  let t51 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ZOLATAREVU_MOD"))]))
  let t50 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t49 = @simp.asm_rewrite_tac(@list.List([@int.thm("CONG"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t46 = @term_syntax.parse_term("(a : Num)")
  let t47 = @term_syntax.parse_term("(g : Num)")
  let t48 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t47, t46]), @pocklington.thm("PRIMITIVE_ROOT_SURJECTIVE_ALT")))
  let t45 = @tactics.repeat_tac(@tactics.strip_tac)
  let t44 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t43 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t90 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t43), t44), t45), t48), t49), t50), t51), t55), t56), t57), t58), t59), t61), @tactics.conj_tac), t63), t64), t69), t70), t71), t72), t73), t89)
  thm_store.set("ZOLOTAREVU_PRIMITIVE", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, 3 <= n && coprime((a, n)) && (∃ g : Num, order(n, g) == phi(n)) → evenperm(zolotarevu((a, n))) == (∃ x : Num, op_eq_eq(EXP(x, 2), a, mod(n)))"), t90))
}

///|
/// ZOLATAREV_EQ_ZOLATAREVU
fn step_12() -> Unit raise {
  let t105 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("MOD_0")]))
  let t102 = @drule.match_mp(@int.thm("DIVIDES_LE_STRONG"))
  let t104 = @tactics.first_x_assum(fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s100 = @tactics.mp_tac(x99)
      fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s100(x101)
      }
    })(t102(x103))
  })
  let t98 = @simp.asm_rewrite_tac(@list.List([]))
  let t97 = @simp.rewrite_tac(@list.List([@class.thm("COND_SWAP")]))
  let t96 = @simp.asm_simp_tac(@list.List([@prime.thm("PRIME_COPRIME_EQ")]))
  let t95 = @simp.once_rewrite_tac(@list.List([@prime.thm("COPRIME_SYM")]))
  let t94 = @simp.asm_rewrite_tac(@list.List([]))
  let t93 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) < (p : Num)"))
  let t92 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t91 = @simp.rewrite_tac(@list.List([thm_store.get("zolotarev"), thm_store.get("zolotarevu"), @class.thm("FUN_EQ_THM")]))
  let t106 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t91), t92), t93), t94), t95), t96), t97), @class.cond_cases_tac), t98), t104), @tactics.strip_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t105)
  thm_store.set("ZOLATAREV_EQ_ZOLATAREVU", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ p : Num, prime(p) → zolotarev((a, p)) == zolotarevu((a, p))"), t106))
}

///|
/// ZOLOTAREV_1
fn step_13() -> Unit raise {
  let t109 = @meson.meson_tac(@list.List([]))
  let t108 = @simp.simp_tac(@list.List([thm_store.get("zolotarev"), @int.arith_rule(@term_syntax.parse_term("((m : Num) < 1) == (m == 0)")), @arith.thm("MULT_CLAUSES"), @arith.thm("MOD_0")]))
  let t107 = @tactics.repeat_tac(@tactics.gen_tac)
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("I_DEF")])), t107), t108), t109)
  thm_store.set("ZOLOTAREV_1", @tactics.prove(@term_syntax.parse_term("∀ a : Num, zolotarev((a, 1)) == I"), t110))
}

///|
/// JACOBI_EQ_ZOLOTAREV_PRIMEPOW
fn step_14() -> Unit raise {
  let t204 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_MULT_LCANCEL"), @arith.thm("EXP")]))
  let t203 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t202 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE")]))
  let t199 = @simp.gen_rewrite_rule(fn(x198 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x198
  }, @list.List([@int.thm("divides")]))
  let t201 = @tactics.first_x_assum(fn(x200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s196 = @tactics.mp_tac(x195)
      fn(x197 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s196(x197)
      }
    })(t199(x200))
  })
  let t194 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) → !p → (q : Bool)")))
  let t193 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t205 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)")), t193), t194), t201), t202), t203), t204)
  let t192 = @meson.meson_tac(@list.List([@arith.thm("MOD_MULT2"), @arith.thm("MULT_AC")]))
  let t191 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LT_MULT_LCANCEL"), @arith.thm("EXP")]))
  let t206 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t191), t192), t205])
  let t190 = @simp.simp_tac(@list.List([@prime.thm("DIVIDES_RMUL"), @prime.thm("DIVIDES_REFL"), thm_store.get("zolotarev"), @sets.thm("IN_ELIM_THM")]))
  let t189 = @simp.asm_simp_tac(@list.List([@arith.thm("EQ_MULT_LCANCEL")]))
  let t188 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT"), thm_store.get("PERMUTES_ZOLOTAREV"), @prime.thm("COPRIME_REXP")]))
  let t187 = @tactics.exists_tac(@term_syntax.parse_term("{(i : Num) | i < EXP((p : Num), (k : Num))}"))
  let t186 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num) => (p : Num) * x"))
  let t207 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@permutations.thm("SIGN_TRANSFER")), t186), t187), t188), t189), t190), @tactics.conj_tac), t206)
  let t183 = @meson.asm_meson_tac(@list.List([@prime.thm("ODD_PRIME")]))
  let t184 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@primitive.thm("PRIMITIVE_ROOT_EXISTS")])), t183)
  let t182 = @simp.rewrite_tac(@list.List([@class.thm("COND_ID")]))
  let t181 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t180 = @simp.rewrite_tac(@list.List([@arith.thm("LE_EXP"), @nums.thm("NOT_SUC"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((k : Num))"))]))
  let t179 = @list.List([@meson.asm_meson_tac(@list.List([@prime.thm("ODD_PRIME"), @arith.thm("EXP_1")])), @tactics.all_tac])
  let t178 = @term_syntax.parse_term("EXP((p : Num), 1)")
  let t185 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@arith.thm("LE_TRANS"))(t178), @tactics.conj_tac), t179), t180), t181), t182), t184])
  let t177 = @simp.asm_rewrite_tac(@list.List([@prime.thm("COPRIME_REXP")]))
  let t176 = @tactics.match_mp_tac(thm_store.get("ZOLOTAREVU_PRIMITIVE"))
  let t174 = @tactics.disch_then(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x170 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s171 = @tactics.subst1_tac(x170)
      fn(x172 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s171(x172)
      }
    })(@equal.sym(x173))
  })
  let t175 = @list.List([@meson.asm_meson_tac(@list.List([@prime.thm("COPRIME_SYM")])), t174])
  let t169 = @simp.asm_rewrite_tac(@list.List([@nums.thm("NOT_SUC")]))
  let t166 = @term_syntax.parse_term("SUC((k : Num))")
  let t167 = @term_syntax.parse_term("(a : Num)")
  let t168 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Num)"), t167, t166]), @primitive.thm("QUADRATIC_RESIDUE_MODULO_ODD_POWER")))
  let t165 = @simp.rewrite_tac(@list.List([@permutations.thm("sign"), @int.thm("int_neg_th"), @int.thm("int_of_num_th")]))
  let t164 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t162 = @equal.gsym(@prime.thm("PRIME_COPRIME_EQ"))
  let t163 = @simp.asm_simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@prime.thm("COPRIME_SYM")]))(t162)]))
  let t161 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("COND_SWAP"))]))
  let t208 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@jacobi.thm("JACOBI_PRIME")])), t161), t163), t164), t165), @tactics.ap_thm_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t168), t169), @tactics.ants_tac), t175), t176), t177), @tactics.conj_tac), t185), t207])
  let t159 = @tactics.disch_then(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s157 = @tactics.subst1_tac(x156)
    fn(x158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s157(x158)
    }
  })
  let t155 = @meson.asm_meson_tac(@list.List([@prime.thm("COPRIME_REXP"), @int.thm("COPRIME_LMOD"), @nums.thm("NOT_SUC"), @prime.thm("COPRIME_LMUL")]))
  let t153 = @equal.gsym(@prime.thm("PRIME_COPRIME_EQ"))
  let t154 = @simp.asm_simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@prime.thm("COPRIME_SYM")]))(t153)]))
  let t152 = @simp.gen_rewrite_tac(fn(x151 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x151
  }, @list.List([@class.taut(@term_syntax.parse_term("((p : Bool) == (q : Bool)) == (!p == !q)"))]))
  let t150 = @simp.asm_rewrite_tac(@list.List([]))
  let t149 = @simp.rewrite_tac(@list.List([thm_store.get("zolotarev")]))
  let t148 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t147 = @simp.asm_simp_tac(@list.List([@class.thm("ETA_AX"), thm_store.get("PERMUTATION_ZOLOTAREV"), @prime.thm("COPRIME_REXP")]))
  let t160 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@permutations.thm("PERMUTATION_RESTRICT")), t147), t148), t149), @class.cond_cases_tac), t150), t152), t154), t155), t159])
  let t146 = @simp.asm_simp_tac(@list.List([thm_store.get("PERMUTATION_ZOLOTAREVU"), @prime.thm("COPRIME_REXP")]))
  let t140 = @drule.part_match(fn(x139 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x139))
  }, @permutations.thm("SIGN_COMPOSE"))
  let t134 = @simp.asm_simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@prime.thm("COPRIME_SYM")]))(@prime.thm("PRIME_COPRIME_EQ"))]))
  let t133 = @simp.asm_rewrite_tac(@list.List([@prime.thm("COPRIME_REXP"), @nums.thm("NOT_SUC"), @prime.thm("COPRIME_LMUL")]))
  let t132 = @simp.asm_rewrite_tac(@list.List([@int.thm("COPRIME_LMOD"), @arith.thm("MOD_LT_EQ"), @arith.thm("EXP_EQ_0")]))
  let t131 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < EXP((p : Num), SUC((k : Num)))"))
  let t130 = @class.asm_cases_tac(@term_syntax.parse_term("divides((p : Num), (i : Num))"))
  let t129 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t135 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), thm_store.get("zolotarev"), thm_store.get("zolotarevu")])), t129), t130), t131), t132), t133), t134), @tactics.all_tac])
  let t128 = @tactics.subgoal_then(@term_syntax.parse_term("zolotarev(((a : Num), EXP((p : Num), SUC((k : Num))))) == o(zolotarevu((a, EXP(p, SUC(k)))), (i : Num) => if divides(p, i) { zolotarev((a, EXP(p, SUC(k))), i) } else { i })"), fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s126 = @tactics.subst1_tac(x125)
    fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s126(x127)
    }
  })
  let t124 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.thm("EXP")))]))
  let t123 = @tactics.disch_then(fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s120 = @tactics.subst1_tac(x119)
      fn(x121 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s120(x121)
      }
    })(@equal.sym(x122))
  })
  let t118 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t117 = @simp.rewrite_tac(@list.List([@arith.thm("EXP"), thm_store.get("ZOLOTAREV_1"), @realax.thm("real_pow"), @permutations.thm("SIGN_I")]))
  let t116 = @tactics.match_mp_tac(@nums.thm("num_INDUCTION"))
  let t115 = @simp.rewrite_tac(@list.List([@jacobi.thm("JACOBI_REXP"), @int.thm("int_pow_th")]))
  let t114 = @simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))
  let t113 = @simp.asm_rewrite_tac(@list.List([@prime.thm("PRIME_0")]))
  let t112 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t111 = @tactics.repeat_tac(@tactics.gen_tac)
  let t209 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")])), t111), t112), t113), @tactics.strip_tac), t114), t115), t116), t117), t118), t123), t124), t128), t135), fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x144 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x142 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x141 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s137 = @tactics.mp_tac(x136)
            fn(x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s137(x138)
            }
          })(t140(x141))
        })(@equal.lhand(x142))
      })((fn(x143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x143.1
      })(x144))
    })(x145)(x145)
  }), t146), @tactics.ants_tac), t160), @tactics.binop_tac), t208)
  thm_store.set("JACOBI_EQ_ZOLOTAREV_PRIMEPOW", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ p : Num, ∀ k : Num, prime(p) && ODD(p) && coprime((a, p)) → real_of_int(jacobi((a, EXP(p, k)))) == sign(zolotarev((a, EXP(p, k))))"), t209))
}

///|
/// JACOBI_EQ_ZOLOTAREV
fn step_15() -> Unit raise {
  let t271 = @meson.meson_tac(@list.List([]))
  let t270 = @simp.asm_simp_tac(@list.List([@int.thm("CONG"), @arith.thm("MOD_LT")]))
  let t269 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @pair.thm("PAIR_EQ"), @sets.thm("IN_ELIM_THM")]))
  let t268 = @tactics.disch_then(fn(x267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x264 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s265 = @tactics.mp_tac(x264)
      fn(x266 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s265(x266)
      }
    })(@bool.conjunct1(x267))
  })
  let t263 = @simp.asm_rewrite_tac(@list.List([@bool.thm("EXISTS_UNIQUE_DEF")]))
  let t259 = @term_syntax.parse_term("(j : Num)")
  let t260 = @term_syntax.parse_term("(i : Num)")
  let t261 = @term_syntax.parse_term("(n : Num)")
  let t262 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(m : Num)"), t261, t260, t259]), @pocklington.thm("CHINESE_REMAINDER_UNIQUE")))
  let t258 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) → !p → (q : Bool)")))
  let t257 = @simp.asm_rewrite_tac(@list.List([thm_store.get("zolotarev"), @arith.thm("MOD_LT_EQ"), @pair.thm("PAIR_EQ")]))
  let t256 = @simp.asm_rewrite_tac(@list.List([]))
  let t255 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (m : Num) && (j : Num) < (n : Num)"))
  let t253 = @term_syntax.parse_term("(j : Num)")
  let t254 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t253]))
  let t272 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM")])), t254), t255), t256), t257), t258), t262), t263), t268), t269), t270), t271)
  let t252 = @meson.meson_tac(@list.List([@arith.thm("MOD_MULT_MOD2"), @arith.thm("MOD_MOD_REFL")]))
  let t251 = @simp.rewrite_tac(@list.List([@arith.thm("MOD_MOD"), @simp.once_rewrite_rule(@list.List([@arith.thm("MULT_SYM")]))(@arith.thm("MOD_MOD"))]))
  let t250 = @simp.asm_rewrite_tac(@list.List([thm_store.get("zolotarev"), @arith.thm("MOD_LT_EQ"), @pair.thm("PAIR_EQ")]))
  let t273 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t250), t251), t252)
  let t249 = @simp.asm_simp_tac(@list.List([@pocklington.thm("CONG_CHINESE")]))
  let t248 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) * (n : Num)"))
  let t247 = @tactics.match_mp_tac(@pocklington.thm("CONG_IMP_EQ"))
  let t246 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @equal.gsym(@int.thm("CONG"))]))
  let t245 = @term_syntax.parse_term("(j : Num)")
  let t274 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t245])), t246), @tactics.strip_tac), t247), t248), t249), t273, t272])
  let t244 = @tactics.repeat_tac(@tactics.conj_tac)
  let t243 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_THM"), @arith.thm("MOD_LT_EQ"), @sets.thm("IN_ELIM_THM"), @pair.thm("PAIR_EQ")]))
  let t242 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT"), thm_store.get("PERMUTES_ZOLOTAREV"), @prime.thm("COPRIME_RMUL")]))
  let t241 = @tactics.exists_tac(@term_syntax.parse_term("{(i : Num) | i < (m : Num) * (n : Num)}"))
  let t240 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (MOD(i, (m : Num)), MOD(i, (n : Num)))"))
  let t239 = @tactics.match_mp_tac(@permutations.thm("SIGN_TRANSFER"))
  let t237 = @simp.asm_rewrite_tac(@list.List([@sets.thm("CARD_NUMSEG_LT"), @equal.gsym(@arith.thm("NOT_ODD"))]))
  let t236 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_POW_ONE"), @calc_int.thm("REAL_POW_NEG")]))
  let t235 = @simp.rewrite_tac(@list.List([@permutations.thm("sign")]))
  let t238 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@permutations.thm("SIGN_CARTESIAN_PRODUCT"), thm_store.get("PERMUTES_ZOLOTAREV"), @sets.thm("FINITE_NUMSEG_LT"), @class.thm("ETA_AX")])), @tactics.binop_tac), t235), @class.cond_cases_tac), t236), t237), @tactics.all_tac])
  let t233 = @term_syntax.parse_term("sign(GABS((f : ((Num, Num)) -> (Num, Num)) => ∀ i : Num, ∀ j : Num, GEQ(f((i, j)), if IN(i, {(i : Num) | i < (m : Num)}) && IN(j, {(j : Num) | j < (n : Num)}) { (zolotarev(((a : Num), m), i), zolotarev((a, n), j)) } else { (i, j) })))")
  let t234 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t233)
  let t232 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s230 = @tactics.subst1_tac(x229)
    fn(x231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s230(x231)
    }
  }))
  let t228 = @simp.rewrite_tac(@list.List([@jacobi.thm("JACOBI_RMUL"), @int.thm("int_mul_th")]))
  let t227 = @simp.asm_rewrite_tac(@list.List([]))
  let t226 = @tactics.disch_then(fn(x224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x224
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t223 = @simp.rewrite_tac(@list.List([@arith.thm("ODD_MULT"), @prime.thm("COPRIME_RMUL")]))
  let t222 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t221 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t220 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t219 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t217 = @term_syntax.parse_term("(n : Num)")
  let t218 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(m : Num)"), t217]))
  let t215 = @simp.asm_simp_tac(@list.List([thm_store.get("JACOBI_EQ_ZOLOTAREV_PRIMEPOW")]))
  let t214 = @simp.rewrite_tac(@list.List([@jacobi.thm("JACOBI_1"), thm_store.get("ZOLOTAREV_1"), @arith.thm("EXP"), @int.thm("int_of_num_th"), @permutations.thm("SIGN_I")]))
  let t213 = @simp.asm_simp_tac(@list.List([@arith.thm("ODD_EXP"), @prime.thm("COPRIME_REXP")]))
  let t212 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t211 = @term_syntax.parse_term("(k : Num)")
  let t216 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t211])), t212), t213), t214), t215)])
  let t210 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t275 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@prime.thm("INDUCT_COPRIME_ALT"))), t210), @tactics.conj_tac), t216), t218), t219), t220), t221), t222), t223), t226), t227), @tactics.strip_tac), t228), t232), t234), @tactics.conj_tac), t238), t239), t240), t241), t242), t243), t244), t274)
  thm_store.set("JACOBI_EQ_ZOLOTAREV", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, ODD(n) && coprime((a, n)) → real_of_int(jacobi((a, n))) == sign(zolotarev((a, n)))"), t275))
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
}
