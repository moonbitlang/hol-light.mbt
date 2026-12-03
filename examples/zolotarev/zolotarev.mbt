// Translated from upstream Examples/zolotarev.ml; edit this file directly.

///|
/// zolotarev
fn step_1() -> Unit raise {
  zolotarev_c.set(@pair.new_definition(@term_syntax.parse_term("(zolotarev : ((Num, Num), Num) -> Num)(((a : Num), (n : Num))) == ((m : Num) => if m < n { MOD(a * m, n) } else { m })")))
}

///|
let zolotarev_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("zolotarev")

///|
/// `zolotarev`
pub fn zolotarev() -> @kernel.Thm {
  zolotarev_c.get()
}

///|
/// PERMUTES_ZOLOTAREV
fn step_2() -> Unit raise {
  let t7 = @meson.asm_meson_tac(@list.List([@int.number_rule(@term_syntax.parse_term("coprime(((a : Num), (n : Num))) && op_eq_eq(a * (x : Num), a * (y : Num), mod(n)) → op_eq_eq(x, y, mod(n))"))]))
  let t6 = @simp.asm_rewrite_tac(@list.List([]))
  let t5 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t4 = @tactics.match_mp_tac(@pocklington.cong_imp_eq())
  let t3 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2 = @simp.simp_tac(@list.List([zolotarev(), @sets.in_elim_thm(), @arith.mod_lt_eq_lt(), @equal.gsym(@int.cong_v1())]))
  let t1 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm(), @sets.forall_in_gspec()]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@permutations.permutes_finite_injective(), @sets.finite_numseg_lt()])), t1), t2), t3), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4), t5), t6), t7)
  permutes_zolotarev_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutes(zolotarev((a, n)), {(m : Num) | m < n})"), t8))
}

///|
let permutes_zolotarev_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_ZOLOTAREV")

///|
/// `PERMUTES_ZOLOTAREV`
pub fn permutes_zolotarev() -> @kernel.Thm {
  permutes_zolotarev_c.get()
}

///|
/// PERMUTES_ZOLOTAREV_ALT
fn step_3() -> Unit raise {
  let t15 = @simp.rewrite_tac(@list.List([zolotarev()]))
  let t14 = @simp.simp_tac(@list.List([@theorems.imp_conj(), @int.arith_rule(@term_syntax.parse_term("!(0 < (m : Num)) == (m == 0)"))]))
  let t13 = @simp.rewrite_tac(@list.List([@sets.in_diff(), @sets.in_elim_thm()]))
  let t12 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t11 = @simp.asm_simp_tac(@list.List([permutes_zolotarev()]))
  let t10 = @tactics.exists_tac(@term_syntax.parse_term("{(m : Num) | m < (n : Num)}"))
  let t9 = @tactics.match_mp_tac(@permutations.permutes_superset())
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9), t10), t11), t12), t13), t14), t15), @int.arith_tac)
  permutes_zolotarev_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutes(zolotarev((a, n)), {(m : Num) | 0 < m && m < n})"), t16))
}

///|
let permutes_zolotarev_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_ZOLOTAREV_ALT")

///|
/// `PERMUTES_ZOLOTAREV_ALT`
pub fn permutes_zolotarev_alt() -> @kernel.Thm {
  permutes_zolotarev_alt_c.get()
}

///|
/// PERMUTATION_ZOLOTAREV
fn step_4() -> Unit raise {
  let t19 = @simp.asm_simp_tac(@list.List([permutes_zolotarev(), @sets.finite_numseg_lt()]))
  let t18 = @tactics.exists_tac(@term_syntax.parse_term("{(m : Num) | m < (n : Num)}"))
  let t17 = @simp.rewrite_tac(@list.List([@permutations.permutation_permutes()]))
  let t20 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t17), t18), t19)
  permutation_zolotarev_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutation(zolotarev((a, n)))"), t20))
}

///|
let permutation_zolotarev_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTATION_ZOLOTAREV")

///|
/// `PERMUTATION_ZOLOTAREV`
pub fn permutation_zolotarev() -> @kernel.Thm {
  permutation_zolotarev_c.get()
}

///|
/// ZOLATAREV_MOD
fn step_5() -> Unit raise {
  let t21 = @meson.meson_tac(@list.List([@arith.mod_mult_mod2(), @arith.mod_mod_refl()]))
  let t22 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), zolotarev()])), t21)
  zolatarev_mod_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, zolotarev((MOD(a, n), n)) == zolotarev((a, n))"), t22))
}

///|
let zolatarev_mod_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ZOLATAREV_MOD")

///|
/// `ZOLATAREV_MOD`
pub fn zolatarev_mod() -> @kernel.Thm {
  zolatarev_mod_c.get()
}

///|
/// ZOLOTAREV_CONG
fn step_6() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([@int.cong_v1(), zolatarev_mod()]))
  zolotarev_cong_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ n : Num, op_eq_eq(a, b, mod(n)) → zolotarev((a, n)) == zolotarev((b, n))"), t23))
}

///|
let zolotarev_cong_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ZOLOTAREV_CONG")

///|
/// `ZOLOTAREV_CONG`
pub fn zolotarev_cong() -> @kernel.Thm {
  zolotarev_cong_c.get()
}

///|
/// zolotarevu
fn step_7() -> Unit raise {
  zolotarevu_c.set(@pair.new_definition(@term_syntax.parse_term("(zolotarevu : ((Num, Num), Num) -> Num)(((a : Num), (n : Num))) == ((m : Num) => if coprime((m, n)) && m < n { MOD(a * m, n) } else { m })")))
}

///|
let zolotarevu_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("zolotarevu")

///|
/// `zolotarevu`
pub fn zolotarevu() -> @kernel.Thm {
  zolotarevu_c.get()
}

///|
/// PERMUTES_ZOLOTAREVU
fn step_8() -> Unit raise {
  let t33 = @meson.asm_meson_tac(@list.List([@int.number_rule(@term_syntax.parse_term("coprime(((a : Num), (n : Num))) && op_eq_eq(a * (x : Num), a * (y : Num), mod(n)) → op_eq_eq(x, y, mod(n))"))]))
  let t32 = @simp.asm_rewrite_tac(@list.List([]))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t30 = @tactics.match_mp_tac(@pocklington.cong_imp_eq())
  let t29 = @list.List([@meson.asm_meson_tac(@list.List([])), @int.asm_arith_tac, @tactics.all_tac])
  let t28 = @tactics.repeat_tac(@tactics.strip_tac)
  let t27 = @simp.simp_tac(@list.List([@int.coprime_lmod(), @prime.coprime_lmul()]))
  let t26 = @simp.simp_tac(@list.List([zolotarevu(), @sets.in_elim_thm(), @arith.mod_lt_eq_lt(), @equal.gsym(@int.cong_v1())]))
  let t25 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm(), @sets.forall_in_gspec()]))
  let t24 = @simp.simp_tac(@list.List([@permutations.permutes_finite_injective(), @sets.finite_restrict(), @sets.finite_numseg_lt()]))
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == {(x : _) | IN(x, {(y : _) | Q(y)}) && P(x)}"))])), t24), t25), t26), t27), t28), t29), t30), t31), t32), t33)
  permutes_zolotarevu_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutes(zolotarevu((a, n)), {(m : Num) | coprime((m, n)) && m < n})"), t34))
}

///|
let permutes_zolotarevu_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_ZOLOTAREVU")

///|
/// `PERMUTES_ZOLOTAREVU`
pub fn permutes_zolotarevu() -> @kernel.Thm {
  permutes_zolotarevu_c.get()
}

///|
/// PERMUTATION_ZOLOTAREVU
fn step_9() -> Unit raise {
  let t39 = @simp.asm_simp_tac(@list.List([permutes_zolotarevu(), @sets.in_elim_thm()]))
  let t38 = @simp.once_rewrite_tac(@list.List([@theorems.conj_sym()]))
  let t37 = @simp.simp_tac(@list.List([@sets.finite_numseg_lt(), @sets.finite_restrict()]))
  let t36 = @tactics.exists_tac(@term_syntax.parse_term("{(m : Num) | IN(m, {(m : Num) | m < (n : Num)}) && coprime((m, n))}"))
  let t35 = @simp.rewrite_tac(@list.List([@permutations.permutation_permutes()]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t35), t36), t37), t38), t39)
  permutation_zolotarevu_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, coprime((a, n)) → permutation(zolotarevu((a, n)))"), t40))
}

///|
let permutation_zolotarevu_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTATION_ZOLOTAREVU")

///|
/// `PERMUTATION_ZOLOTAREVU`
pub fn permutation_zolotarevu() -> @kernel.Thm {
  permutation_zolotarevu_c.get()
}

///|
/// ZOLATAREVU_MOD
fn step_10() -> Unit raise {
  let t41 = @meson.meson_tac(@list.List([@arith.mod_mult_mod2(), @arith.mod_mod_refl()]))
  let t42 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), zolotarevu()])), t41)
  zolatarevu_mod_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, zolotarevu((MOD(a, n), n)) == zolotarevu((a, n))"), t42))
}

///|
let zolatarevu_mod_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ZOLATAREVU_MOD")

///|
/// `ZOLATAREVU_MOD`
pub fn zolatarevu_mod() -> @kernel.Thm {
  zolatarevu_mod_c.get()
}

///|
/// ZOLOTAREVU_PRIMITIVE
fn step_11() -> Unit raise {
  let t85 = @sets.set_tac(@list.List([]))
  let t86 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@pocklington.primitive_root_image()])), t85)
  let t84 = @simp.rewrite_tac(@list.List([@int.cong_v1(), @arith.add_sym()]))
  let t83 = @simp.asm_simp_tac(@list.List([@pocklington.order_divides_expdiff(), @int.cong_rmod(), @pocklington.cong_refl()]))
  let t81 = @equal.gsym(@int.cong_v1())
  let t82 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_add()), t81]))
  let t80 = @simp.rewrite_tac(@list.List([@arith.mod_mult_mod2()]))
  let t79 = @simp.rewrite_tac(@list.List([@arith.mod_mod_refl()]))
  let t78 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.mod_mult_mod2())]))
  let t77 = @simp.asm_rewrite_tac(@list.List([@int.coprime_rmod(), @prime.coprime_rexp()]))
  let t87 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@prime.coprime_sym()])), t77), t78), t79), t80), t82), t83), t84)
  let t76 = @meson.meson_tac(@list.List([@pocklington.cong_imp_eq()]))
  let t88 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@int.cong_v1()), @pocklington.cong_add_rcancel_eq()])), t76)
  let t75 = @meson.meson_tac(@list.List([@pocklington.cong_imp_eq()]))
  let t74 = @simp.asm_simp_tac(@list.List([@pocklington.order_divides_expdiff()]))
  let t89 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@int.cong_v1())])), t74), t75), @int.arith_tac, t88, t87, t86])
  let t73 = @tactics.repeat_tac(@tactics.conj_tac)
  let t72 = @simp.asm_simp_tac(@list.List([zolotarevu(), @arith.mod_lt_eq()]))
  let t71 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @theorems.imp_conj()]))
  let t70 = @simp.simp_tac(@list.List([@sets.finite_numseg_lt(), @permutations.permutes_finite_injective()]))
  let t68 = @term_syntax.parse_term("{(i : Num) | i < phi((n : Num))}")
  let t69 = @tactics.map_every(fn(x65 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s66 = @tactics.exists_tac(x65)
    fn(x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s66(x67)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num) => MOD(EXP((g : Num), i), (n : Num))"), t68]))
  let t64 = @tactics.match_mp_tac(@permutations.evenperm_transfer())
  let t62 = @simp.asm_simp_tac(@list.List([@equal.gsym(@arith.not_even()), @pocklington.even_phi(), @pocklington.phi_eq_0()]))
  let t63 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@permutations.evenperm_cyclic_n()])), t62)])
  let t60 = @term_syntax.parse_term("evenperm((i : Num) => if i < phi((n : Num)) { MOD(i + (k : Num), phi(n)) } else { i })")
  let t61 = @tactics.trans_tac(@theorems.eq_trans())(t60)
  let t59 = @simp.asm_simp_tac(@list.List([@primitive.quadratic_residue_modulo_primitive_power()]))
  let t58 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@pocklington.order_eq_0(), @prime.coprime_sym(), @pocklington.phi_eq_0()]))])
  let t57 = @class.asm_cases_tac(@term_syntax.parse_term("coprime(((n : Num), (g : Num)))"))
  let t56 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.cong_v1()), zolatarevu_mod()]))
  let t55 = @tactics.disch_then(fn(x52 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s53 = @tactics.subst_all_tac(x52)
    fn(x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s53(x54)
    }
  })
  let t51 = @simp.once_rewrite_tac(@list.List([@equal.gsym(zolatarevu_mod())]))
  let t50 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t49 = @simp.asm_rewrite_tac(@list.List([@int.cong_v1(), @theorems.left_imp_exists_thm()]))
  let t46 = @term_syntax.parse_term("(a : Num)")
  let t47 = @term_syntax.parse_term("(g : Num)")
  let t48 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t47, t46]), @pocklington.primitive_root_surjective_alt()))
  let t45 = @tactics.repeat_tac(@tactics.strip_tac)
  let t44 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith()]))
  let t43 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t90 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t43), t44), t45), t48), t49), t50), t51), t55), t56), t57), t58), t59), t61), @tactics.conj_tac), t63), t64), t69), t70), t71), t72), t73), t89)
  zolotarevu_primitive_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, 3 <= n && coprime((a, n)) && (∃ g : Num, order(n, g) == phi(n)) → evenperm(zolotarevu((a, n))) == (∃ x : Num, op_eq_eq(EXP(x, 2), a, mod(n)))"), t90))
}

///|
let zolotarevu_primitive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ZOLOTAREVU_PRIMITIVE")

///|
/// `ZOLOTAREVU_PRIMITIVE`
pub fn zolotarevu_primitive() -> @kernel.Thm {
  zolotarevu_primitive_c.get()
}

///|
/// ZOLATAREV_EQ_ZOLATAREVU
fn step_12() -> Unit raise {
  let t105 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), @arith.mod_0()]))
  let t102 = @drule.match_mp(@int.divides_le_strong())
  let t104 = @tactics.first_x_assum(fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s100 = @tactics.mp_tac(x99)
      fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s100(x101)
      }
    })(t102(x103))
  })
  let t98 = @simp.asm_rewrite_tac(@list.List([]))
  let t97 = @simp.rewrite_tac(@list.List([@class.cond_swap()]))
  let t96 = @simp.asm_simp_tac(@list.List([@prime.prime_coprime_eq()]))
  let t95 = @simp.once_rewrite_tac(@list.List([@prime.coprime_sym()]))
  let t94 = @simp.asm_rewrite_tac(@list.List([]))
  let t93 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) < (p : Num)"))
  let t92 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t91 = @simp.rewrite_tac(@list.List([zolotarev(), zolotarevu(), @class.fun_eq_thm()]))
  let t106 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t91), t92), t93), t94), t95), t96), t97), @class.cond_cases_tac), t98), t104), @tactics.strip_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t105)
  zolatarev_eq_zolatarevu_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ p : Num, prime(p) → zolotarev((a, p)) == zolotarevu((a, p))"), t106))
}

///|
let zolatarev_eq_zolatarevu_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ZOLATAREV_EQ_ZOLATAREVU")

///|
/// `ZOLATAREV_EQ_ZOLATAREVU`
pub fn zolatarev_eq_zolatarevu() -> @kernel.Thm {
  zolatarev_eq_zolatarevu_c.get()
}

///|
/// ZOLOTAREV_1
fn step_13() -> Unit raise {
  let t109 = @meson.meson_tac(@list.List([]))
  let t108 = @simp.simp_tac(@list.List([zolotarev(), @int.arith_rule(@term_syntax.parse_term("((m : Num) < 1) == (m == 0)")), @arith.mult_clauses(), @arith.mod_0()]))
  let t107 = @tactics.repeat_tac(@tactics.gen_tac)
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.i_def()])), t107), t108), t109)
  zolotarev_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, zolotarev((a, 1)) == I"), t110))
}

///|
let zolotarev_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ZOLOTAREV_1")

///|
/// `ZOLOTAREV_1`
pub fn zolotarev_1() -> @kernel.Thm {
  zolotarev_1_c.get()
}

///|
/// JACOBI_EQ_ZOLOTAREV_PRIMEPOW
fn step_14() -> Unit raise {
  let t204 = @meson.asm_meson_tac(@list.List([@arith.lt_mult_lcancel(), @arith.exp()]))
  let t203 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t202 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_image()]))
  let t199 = @simp.gen_rewrite_rule(fn(x198 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x198
  }, @list.List([@int.divides()]))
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
  let t192 = @meson.meson_tac(@list.List([@arith.mod_mult2(), @arith.mult_ac()]))
  let t191 = @simp.asm_rewrite_tac(@list.List([@arith.lt_mult_lcancel(), @arith.exp()]))
  let t206 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t191), t192), t205])
  let t190 = @simp.simp_tac(@list.List([@prime.divides_rmul(), @prime.divides_refl(), zolotarev(), @sets.in_elim_thm()]))
  let t189 = @simp.asm_simp_tac(@list.List([@arith.eq_mult_lcancel()]))
  let t188 = @simp.asm_simp_tac(@list.List([@sets.finite_numseg_lt(), permutes_zolotarev(), @prime.coprime_rexp()]))
  let t187 = @tactics.exists_tac(@term_syntax.parse_term("{(i : Num) | i < EXP((p : Num), (k : Num))}"))
  let t186 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num) => (p : Num) * x"))
  let t207 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@permutations.sign_transfer()), t186), t187), t188), t189), t190), @tactics.conj_tac), t206)
  let t183 = @meson.asm_meson_tac(@list.List([@prime.odd_prime()]))
  let t184 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@primitive.primitive_root_exists()])), t183)
  let t182 = @simp.rewrite_tac(@list.List([@class.cond_id()]))
  let t181 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t180 = @simp.rewrite_tac(@list.List([@arith.le_exp(), @nums.not_suc(), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((k : Num))"))]))
  let t179 = @list.List([@meson.asm_meson_tac(@list.List([@prime.odd_prime(), @arith.exp_1()])), @tactics.all_tac])
  let t178 = @term_syntax.parse_term("EXP((p : Num), 1)")
  let t185 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@arith.le_trans())(t178), @tactics.conj_tac), t179), t180), t181), t182), t184])
  let t177 = @simp.asm_rewrite_tac(@list.List([@prime.coprime_rexp()]))
  let t176 = @tactics.match_mp_tac(zolotarevu_primitive())
  let t174 = @tactics.disch_then(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x170 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s171 = @tactics.subst1_tac(x170)
      fn(x172 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s171(x172)
      }
    })(@equal.sym(x173))
  })
  let t175 = @list.List([@meson.asm_meson_tac(@list.List([@prime.coprime_sym()])), t174])
  let t169 = @simp.asm_rewrite_tac(@list.List([@nums.not_suc()]))
  let t166 = @term_syntax.parse_term("SUC((k : Num))")
  let t167 = @term_syntax.parse_term("(a : Num)")
  let t168 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Num)"), t167, t166]), @primitive.quadratic_residue_modulo_odd_power()))
  let t165 = @simp.rewrite_tac(@list.List([@permutations.sign(), @int.int_neg_th(), @int.int_of_num_th()]))
  let t164 = @simp.once_rewrite_tac(@list.List([@class.cond_rand()]))
  let t162 = @equal.gsym(@prime.prime_coprime_eq())
  let t163 = @simp.asm_simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@prime.coprime_sym()]))(t162)]))
  let t161 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.cond_swap())]))
  let t208 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@jacobi.jacobi_prime()])), t161), t163), t164), t165), @tactics.ap_thm_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t168), t169), @tactics.ants_tac), t175), t176), t177), @tactics.conj_tac), t185), t207])
  let t159 = @tactics.disch_then(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s157 = @tactics.subst1_tac(x156)
    fn(x158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s157(x158)
    }
  })
  let t155 = @meson.asm_meson_tac(@list.List([@prime.coprime_rexp(), @int.coprime_lmod(), @nums.not_suc(), @prime.coprime_lmul()]))
  let t153 = @equal.gsym(@prime.prime_coprime_eq())
  let t154 = @simp.asm_simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@prime.coprime_sym()]))(t153)]))
  let t152 = @simp.gen_rewrite_tac(fn(x151 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x151
  }, @list.List([@class.taut(@term_syntax.parse_term("((p : Bool) == (q : Bool)) == (!p == !q)"))]))
  let t150 = @simp.asm_rewrite_tac(@list.List([]))
  let t149 = @simp.rewrite_tac(@list.List([zolotarev()]))
  let t148 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t147 = @simp.asm_simp_tac(@list.List([@class.eta_ax(), permutation_zolotarev(), @prime.coprime_rexp()]))
  let t160 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@permutations.permutation_restrict()), t147), t148), t149), @class.cond_cases_tac), t150), t152), t154), t155), t159])
  let t146 = @simp.asm_simp_tac(@list.List([permutation_zolotarevu(), @prime.coprime_rexp()]))
  let t140 = @drule.part_match(fn(x139 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x139))
  }, @permutations.sign_compose())
  let t134 = @simp.asm_simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@prime.coprime_sym()]))(@prime.prime_coprime_eq())]))
  let t133 = @simp.asm_rewrite_tac(@list.List([@prime.coprime_rexp(), @nums.not_suc(), @prime.coprime_lmul()]))
  let t132 = @simp.asm_rewrite_tac(@list.List([@int.coprime_lmod(), @arith.mod_lt_eq(), @arith.exp_eq_0()]))
  let t131 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < EXP((p : Num), SUC((k : Num)))"))
  let t130 = @class.asm_cases_tac(@term_syntax.parse_term("divides((p : Num), (i : Num))"))
  let t129 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t135 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), zolotarev(), zolotarevu()])), t129), t130), t131), t132), t133), t134), @tactics.all_tac])
  let t128 = @tactics.subgoal_then(@term_syntax.parse_term("zolotarev(((a : Num), EXP((p : Num), SUC((k : Num))))) == o(zolotarevu((a, EXP(p, SUC(k)))), (i : Num) => if divides(p, i) { zolotarev((a, EXP(p, SUC(k))), i) } else { i })"), fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s126 = @tactics.subst1_tac(x125)
    fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s126(x127)
    }
  })
  let t124 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.exp()))]))
  let t123 = @tactics.disch_then(fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s120 = @tactics.subst1_tac(x119)
      fn(x121 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s120(x121)
      }
    })(@equal.sym(x122))
  })
  let t118 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t117 = @simp.rewrite_tac(@list.List([@arith.exp(), zolotarev_1(), @realax.real_pow(), @permutations.sign_i()]))
  let t116 = @tactics.match_mp_tac(@nums.num_induction())
  let t115 = @simp.rewrite_tac(@list.List([@jacobi.jacobi_rexp(), @int.int_pow_th()]))
  let t114 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t113 = @simp.asm_rewrite_tac(@list.List([@prime.prime_0()]))
  let t112 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t111 = @tactics.repeat_tac(@tactics.gen_tac)
  let t209 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()])), t111), t112), t113), @tactics.strip_tac), t114), t115), t116), t117), t118), t123), t124), t128), t135), fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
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
  jacobi_eq_zolotarev_primepow_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ p : Num, ∀ k : Num, prime(p) && ODD(p) && coprime((a, p)) → real_of_int(jacobi((a, EXP(p, k)))) == sign(zolotarev((a, EXP(p, k))))"), t209))
}

///|
let jacobi_eq_zolotarev_primepow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBI_EQ_ZOLOTAREV_PRIMEPOW")

///|
/// `JACOBI_EQ_ZOLOTAREV_PRIMEPOW`
pub fn jacobi_eq_zolotarev_primepow() -> @kernel.Thm {
  jacobi_eq_zolotarev_primepow_c.get()
}

///|
/// JACOBI_EQ_ZOLOTAREV
fn step_15() -> Unit raise {
  let t271 = @meson.meson_tac(@list.List([]))
  let t270 = @simp.asm_simp_tac(@list.List([@int.cong_v1(), @arith.mod_lt()]))
  let t269 = @simp.rewrite_tac(@list.List([@sets.in_image(), @pair.pair_eq(), @sets.in_elim_thm()]))
  let t268 = @tactics.disch_then(fn(x267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x264 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s265 = @tactics.mp_tac(x264)
      fn(x266 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s265(x266)
      }
    })(@bool.conjunct1(x267))
  })
  let t263 = @simp.asm_rewrite_tac(@list.List([@bool.exists_unique_def()]))
  let t259 = @term_syntax.parse_term("(j : Num)")
  let t260 = @term_syntax.parse_term("(i : Num)")
  let t261 = @term_syntax.parse_term("(n : Num)")
  let t262 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(m : Num)"), t261, t260, t259]), @pocklington.chinese_remainder_unique()))
  let t258 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) → !p → (q : Bool)")))
  let t257 = @simp.asm_rewrite_tac(@list.List([zolotarev(), @arith.mod_lt_eq(), @pair.pair_eq()]))
  let t256 = @simp.asm_rewrite_tac(@list.List([]))
  let t255 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (m : Num) && (j : Num) < (n : Num)"))
  let t253 = @term_syntax.parse_term("(j : Num)")
  let t254 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t253]))
  let t272 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm()])), t254), t255), t256), t257), t258), t262), t263), t268), t269), t270), t271)
  let t252 = @meson.meson_tac(@list.List([@arith.mod_mult_mod2(), @arith.mod_mod_refl()]))
  let t251 = @simp.rewrite_tac(@list.List([@arith.mod_mod(), @simp.once_rewrite_rule(@list.List([@arith.mult_sym()]))(@arith.mod_mod())]))
  let t250 = @simp.asm_rewrite_tac(@list.List([zolotarev(), @arith.mod_lt_eq(), @pair.pair_eq()]))
  let t273 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t250), t251), t252)
  let t249 = @simp.asm_simp_tac(@list.List([@pocklington.cong_chinese()]))
  let t248 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) * (n : Num)"))
  let t247 = @tactics.match_mp_tac(@pocklington.cong_imp_eq())
  let t246 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @equal.gsym(@int.cong_v1())]))
  let t245 = @term_syntax.parse_term("(j : Num)")
  let t274 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t245])), t246), @tactics.strip_tac), t247), t248), t249), t273, t272])
  let t244 = @tactics.repeat_tac(@tactics.conj_tac)
  let t243 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm(), @arith.mod_lt_eq(), @sets.in_elim_thm(), @pair.pair_eq()]))
  let t242 = @simp.asm_simp_tac(@list.List([@sets.finite_numseg_lt(), permutes_zolotarev(), @prime.coprime_rmul()]))
  let t241 = @tactics.exists_tac(@term_syntax.parse_term("{(i : Num) | i < (m : Num) * (n : Num)}"))
  let t240 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (MOD(i, (m : Num)), MOD(i, (n : Num)))"))
  let t239 = @tactics.match_mp_tac(@permutations.sign_transfer())
  let t237 = @simp.asm_rewrite_tac(@list.List([@sets.card_numseg_lt(), @equal.gsym(@arith.not_odd())]))
  let t236 = @simp.asm_rewrite_tac(@list.List([@real.real_pow_one(), @calc_int.real_pow_neg()]))
  let t235 = @simp.rewrite_tac(@list.List([@permutations.sign()]))
  let t238 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@permutations.sign_cartesian_product(), permutes_zolotarev(), @sets.finite_numseg_lt(), @class.eta_ax()])), @tactics.binop_tac), t235), @class.cond_cases_tac), t236), t237), @tactics.all_tac])
  let t233 = @term_syntax.parse_term("sign(GABS((f : ((Num, Num)) -> (Num, Num)) => ∀ i : Num, ∀ j : Num, GEQ(f((i, j)), if IN(i, {(i : Num) | i < (m : Num)}) && IN(j, {(j : Num) | j < (n : Num)}) { (zolotarev(((a : Num), m), i), zolotarev((a, n), j)) } else { (i, j) })))")
  let t234 = @tactics.trans_tac(@theorems.eq_trans())(t233)
  let t232 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s230 = @tactics.subst1_tac(x229)
    fn(x231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s230(x231)
    }
  }))
  let t228 = @simp.rewrite_tac(@list.List([@jacobi.jacobi_rmul(), @int.int_mul_th()]))
  let t227 = @simp.asm_rewrite_tac(@list.List([]))
  let t226 = @tactics.disch_then(fn(x224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x224
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t223 = @simp.rewrite_tac(@list.List([@arith.odd_mult(), @prime.coprime_rmul()]))
  let t222 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith()]))
  let t221 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t220 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith()]))
  let t219 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t217 = @term_syntax.parse_term("(n : Num)")
  let t218 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(m : Num)"), t217]))
  let t215 = @simp.asm_simp_tac(@list.List([jacobi_eq_zolotarev_primepow()]))
  let t214 = @simp.rewrite_tac(@list.List([@jacobi.jacobi_1(), zolotarev_1(), @arith.exp(), @int.int_of_num_th(), @permutations.sign_i()]))
  let t213 = @simp.asm_simp_tac(@list.List([@arith.odd_exp(), @prime.coprime_rexp()]))
  let t212 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t211 = @term_syntax.parse_term("(k : Num)")
  let t216 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t211])), t212), t213), t214), t215)])
  let t210 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t275 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@prime.induct_coprime_alt())), t210), @tactics.conj_tac), t216), t218), t219), t220), t221), t222), t223), t226), t227), @tactics.strip_tac), t228), t232), t234), @tactics.conj_tac), t238), t239), t240), t241), t242), t243), t244), t274)
  jacobi_eq_zolotarev_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, ODD(n) && coprime((a, n)) → real_of_int(jacobi((a, n))) == sign(zolotarev((a, n)))"), t275))
}

///|
let jacobi_eq_zolotarev_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBI_EQ_ZOLOTAREV")

///|
/// `JACOBI_EQ_ZOLOTAREV`
pub fn jacobi_eq_zolotarev() -> @kernel.Thm {
  jacobi_eq_zolotarev_c.get()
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
