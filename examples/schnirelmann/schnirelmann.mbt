// Translated from upstream Examples/schnirelmann.ml; edit this file directly.

///|
/// Examples/schnirelmann.ml:7
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// count
fn step_2() -> Unit raise {
  count_c.set(@pair.new_definition(@term_syntax.parse_term("(count : ((Num) -> Bool, Num) -> Num)((s : (Num) -> Bool), (n : Num)) == CARD(INTER(s, op_dot_dot(1, n)))")))
}

///|
let count_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("count")

///|
/// `count`
pub fn count() -> @kernel.Thm {
  count_c.get()
}

///|
/// schnirelmann
fn step_3() -> Unit raise {
  schnirelmann_c.set(@pair.new_definition(@term_syntax.parse_term("(schnirelmann : ((Num) -> Bool) -> Real)((s : (Num) -> Bool)) == inf({real_of_num(count(s, (n : Num))) / real_of_num(n) | 1 <= n})")))
}

///|
let schnirelmann_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("schnirelmann")

///|
/// `schnirelmann`
pub fn schnirelmann() -> @kernel.Thm {
  schnirelmann_c.get()
}

///|
/// COUNT_BOUND
fn step_4() -> Unit raise {
  let t7 = @sets.set_tac(@list.List([]))
  let t6 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t5 = @tactics.match_mp_tac(@sets.card_subset())
  let t4 = @simp.gen_rewrite_tac(fn(x1 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2 = @equal.rand_conv(x1)
    fn(x3 : @kernel.Term) -> @kernel.Thm raise {
      s2(x3)
    }
  }, @list.List([@equal.gsym(@iterate.card_numseg_1())]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([count()]))), t4), t5), t6), t7)
  count_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, count(s, (n : Num)) <= n"), t8))
}

///|
let count_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COUNT_BOUND")

///|
/// `COUNT_BOUND`
pub fn count_bound() -> @kernel.Thm {
  count_bound_c.get()
}

///|
/// COUNT_UNIV
fn step_5() -> Unit raise {
  let t9 = @simp.rewrite_tac(@list.List([count(), @sets.inter_univ(), @iterate.card_numseg_1()]))
  count_univ_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, count(UNIV, n) == n"), t9))
}

///|
let count_univ_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COUNT_UNIV")

///|
/// `COUNT_UNIV`
pub fn count_univ() -> @kernel.Thm {
  count_univ_c.get()
}

///|
/// COUNT_MONO
fn step_6() -> Unit raise {
  let t13 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t12 = @simp.asm_simp_tac(@list.List([@sets.finite_inter(), @iterate.finite_numseg()]))
  let t11 = @tactics.match_mp_tac(@sets.card_subset())
  let t10 = @simp.rewrite_tac(@list.List([count()]))
  let t14 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t10), t11), t12), t13)
  count_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, ∀ n : Num, SUBSET(s, t) → count(s, n) <= count(t, n)"), t14))
}

///|
let count_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COUNT_MONO")

///|
/// `COUNT_MONO`
pub fn count_mono() -> @kernel.Thm {
  count_mono_c.get()
}

///|
/// COUNT_INSENSITIVE
fn step_7() -> Unit raise {
  let t17 = @meson.asm_meson_tac(@list.List([]))
  let t16 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @iterate.in_numseg()]))
  let t15 = @simp.rewrite_tac(@list.List([count()]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t15), @tactics.ap_term_tac), t16), t17)
  count_insensitive_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, ∀ n : Num, (∀ m : Num, 1 <= m → IN(m, s) == IN(m, t)) → count(s, n) == count(t, n)"), t18))
}

///|
let count_insensitive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COUNT_INSENSITIVE")

///|
/// `COUNT_INSENSITIVE`
pub fn count_insensitive() -> @kernel.Thm {
  count_insensitive_c.get()
}

///|
let schnirelmann_ubound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_UBOUND")

///|
/// `SCHNIRELMANN_UBOUND`
pub fn schnirelmann_ubound() -> @kernel.Thm {
  schnirelmann_ubound_c.get()
}

///|
let schnirelmann_lbound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_LBOUND")

///|
/// `SCHNIRELMANN_LBOUND`
pub fn schnirelmann_lbound() -> @kernel.Thm {
  schnirelmann_lbound_c.get()
}

///|
/// SCHNIRELMANN_UBOUND, SCHNIRELMANN_LBOUND
fn step_8() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([]))
  let t23 = @simp.simp_tac(@list.List([@real.real_le_div(), @realarith.real_pos()]))
  let t22 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t25 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@sets.set_tac(@list.List([@arith.le_refl()])), @tactics.all_tac])), t22), t23), t24])
  let t20 = @equal.gsym(schnirelmann())
  let t21 = @simp.simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, {(f : (_) -> _)((x : _)) | (P : (_) -> Bool)(x)}) → (Q : (_) -> Bool)(x)) == (∀ x : _, P(x) → Q(f(x)))")), t20]))
  let t26 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("{real_of_num(count((s : (Num) -> Bool), (n : Num))) / real_of_num(n) | 1 <= n}"), @sets.inf_v1())), t21), @tactics.ants_tac), t25)
  let t27 = (@term_syntax.parse_term("(∀ n : Num, 1 <= n → schnirelmann((s : (Num) -> Bool)) <= real_of_num(count(s, n)) / real_of_num(n)) && (∀ b : Real, (∀ n : Num, 1 <= n → b <= real_of_num(count(s, n)) / real_of_num(n)) → b <= schnirelmann(s))"), t26)
  let (schnirelmann_ubound, schnirelmann_lbound) = @bool.conj_pair((fn(x19 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x19.0, x19.1)
  })(t27))
  schnirelmann_ubound_c.set(schnirelmann_ubound)
  schnirelmann_lbound_c.set(schnirelmann_lbound)
}

///|
/// SCHNIRELMANN_UBOUND_MUL
fn step_9() -> Unit raise {
  let t30 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_of_num_lt(), @arith.le_1(), schnirelmann_ubound()]))
  let t29 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_rzero(), @realarith.real_pos()]))
  let t28 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) == 0 || 1 <= n")))
  let t31 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t28), t29), t30)
  schnirelmann_ubound_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : (Num) -> Bool, schnirelmann(s) * real_of_num(n) <= real_of_num(count(s, n))"), t31))
}

///|
let schnirelmann_ubound_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_UBOUND_MUL")

///|
/// `SCHNIRELMANN_UBOUND_MUL`
pub fn schnirelmann_ubound_mul() -> @kernel.Thm {
  schnirelmann_ubound_mul_c.get()
}

///|
/// SCHNIRELMANN_BOUNDS
fn step_10() -> Unit raise {
  let t35 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @realax.real_of_num_le(), count_bound()]))
  let t34 = @simp.simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, {(f : (_) -> _)((x : _)) | (P : (_) -> Bool)(x)}) → (Q : (_) -> Bool)(x)) == (∀ x : _, P(x) → Q(f(x)))")), @real.real_le_div(), @realarith.real_pos(), @real.real_le_ldiv_eq(), @real.real_of_num_lt(), @arith.le_1()]))
  let t33 = @list.List([@sets.set_tac(@list.List([@arith.le_refl()])), @tactics.all_tac])
  let t32 = @tactics.match_mp_tac(@sets.real_inf_bounds())
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([schnirelmann()]))), t32), @tactics.conj_tac), t33), t34), t35)
  schnirelmann_bounds_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, real_of_num(0) <= schnirelmann(s) && schnirelmann(s) <= real_of_num(1)"), t36))
}

///|
let schnirelmann_bounds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_BOUNDS")

///|
/// `SCHNIRELMANN_BOUNDS`
pub fn schnirelmann_bounds() -> @kernel.Thm {
  schnirelmann_bounds_c.get()
}

///|
/// SCHNIRELMANN_MONO
fn step_11() -> Unit raise {
  let t43 = @simp.asm_simp_tac(@list.List([@realax.real_of_num_le(), count_mono()]))
  let t42 = @simp.asm_simp_tac(@list.List([@real.real_le_div2_eq(), @real.real_of_num_lt(), @arith.le_1()]))
  let t41 = @simp.asm_simp_tac(@list.List([schnirelmann_ubound()]))
  let t40 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(count((s : (Num) -> Bool), (n : Num))) / real_of_num(n)"))
  let t39 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t38 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t37 = @tactics.match_mp_tac(schnirelmann_lbound())
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t37), t38), @tactics.disch_tac), t39), t40), t41), t42), t43)
  schnirelmann_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, SUBSET(s, t) → schnirelmann(s) <= schnirelmann(t)"), t44))
}

///|
let schnirelmann_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_MONO")

///|
/// `SCHNIRELMANN_MONO`
pub fn schnirelmann_mono() -> @kernel.Thm {
  schnirelmann_mono_c.get()
}

///|
/// SCHNIRELMANN_INSENSITIVE
fn step_12() -> Unit raise {
  let t51 = @simp.simp_tac(@list.List([schnirelmann()]))
  let t48 = @drule.match_mp(count_insensitive())
  let t50 = @tactics.disch_then(fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s46 = @tactics.mp_tac(x45)
      fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s46(x47)
      }
    })(t48(x49))
  })
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t50), t51)
  schnirelmann_insensitive_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, (∀ n : Num, 1 <= n → IN(n, s) == IN(n, t)) → schnirelmann(s) == schnirelmann(t)"), t52))
}

///|
let schnirelmann_insensitive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_INSENSITIVE")

///|
/// `SCHNIRELMANN_INSENSITIVE`
pub fn schnirelmann_insensitive() -> @kernel.Thm {
  schnirelmann_insensitive_c.get()
}

///|
/// SCHNIRELMANN_SENSITIVE
fn step_13() -> Unit raise {
  let t65 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → ((x : Num) <= k - 1) == (x <= k && !(x == k))"))]))
  let t64 = @simp.rewrite_tac(@list.List([@sets.subset(), @iterate.in_numseg(), @sets.in_inter()]))
  let t63 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t62 = @tactics.match_mp_tac(@sets.card_subset())
  let t61 = @simp.gen_rewrite_tac(fn(x58 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s59 = @equal.rand_conv(x58)
    fn(x60 : @kernel.Term) -> @kernel.Thm raise {
      s59(x60)
    }
  }, @list.List([@equal.gsym(@iterate.card_numseg_1())]))
  let t57 = @simp.asm_simp_tac(@list.List([@real.real_of_num_sub(), @realax.real_of_num_le(), count()]))
  let t56 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(1) - real_of_num(1) / x == (x - real_of_num(1)) / x")), @realax.real_of_num_le(), @real.real_le_div2_eq(), @real.real_of_num_lt(), @arith.le_1()]))
  let t55 = @simp.asm_simp_tac(@list.List([schnirelmann_ubound()]))
  let t54 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(count((s : (Num) -> Bool), (k : Num))) / real_of_num(k)"))
  let t53 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t66 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t53), t54), t55), t56), t57), t61), t62), t63), t64), t65)
  schnirelmann_sensitive_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ k : Num, 1 <= k && !IN(k, s) → schnirelmann(s) <= real_of_num(1) - real_of_num(1) / real_of_num(k)"), t66))
}

///|
let schnirelmann_sensitive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_SENSITIVE")

///|
/// `SCHNIRELMANN_SENSITIVE`
pub fn schnirelmann_sensitive() -> @kernel.Thm {
  schnirelmann_sensitive_c.get()
}

///|
/// SCHNIRELMANN_SENSITIVE_1
fn step_14() -> Unit raise {
  let t70 = @simp.asm_rewrite_tac(@list.List([@arith.le_refl()]))
  let t69 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(s : (Num) -> Bool)"), schnirelmann_bounds()))
  let t67 = @term_syntax.parse_term("1")
  let t68 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(s : (Num) -> Bool)"), t67]), schnirelmann_sensitive()))
  let t71 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t68), t69), t70), @calc_rat.real_arith_tac)
  schnirelmann_sensitive_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, !IN(1, s) → schnirelmann(s) == real_of_num(0)"), t71))
}

///|
let schnirelmann_sensitive_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_SENSITIVE_1")

///|
/// `SCHNIRELMANN_SENSITIVE_1`
pub fn schnirelmann_sensitive_1() -> @kernel.Thm {
  schnirelmann_sensitive_1_c.get()
}

///|
/// SCHNIRELMANN_UNIV
fn step_15() -> Unit raise {
  let t73 = @simp.simp_tac(@list.List([count_univ(), @real.real_div_refl(), @realax.real_of_num_eq(), @arith.le_1(), @realax.real_le_refl()]))
  let t72 = @tactics.match_mp_tac(schnirelmann_lbound())
  let t74 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym()), schnirelmann_bounds()])), t72), t73)
  schnirelmann_univ_c.set(@tactics.prove(@term_syntax.parse_term("schnirelmann(UNIV) == real_of_num(1)"), t74))
}

///|
let schnirelmann_univ_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_UNIV")

///|
/// `SCHNIRELMANN_UNIV`
pub fn schnirelmann_univ() -> @kernel.Thm {
  schnirelmann_univ_c.get()
}

///|
/// SCHNIRELMANN_EQ_1
fn step_16() -> Unit raise {
  let t93 = @simp.asm_rewrite_tac(@list.List([@sets.in_univ()]))
  let t92 = @tactics.match_mp_tac(schnirelmann_insensitive())
  let t91 = @simp.gen_rewrite_tac(fn(x88 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s89 = @equal.rand_conv(x88)
    fn(x90 : @kernel.Term) -> @kernel.Thm raise {
      s89(x90)
    }
  }, @list.List([@equal.gsym(schnirelmann_univ())]))
  let t94 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t91), t92), t93)
  let t87 = @simp.asm_simp_tac(@list.List([@real.real_lt_div(), @real.real_of_num_lt(), @arith.le_1(), @calc_num.arith()]))
  let t86 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → (s : Real) <= real_of_num(1) - x → !(s == real_of_num(1))")))
  let t83 = @drule.match_mp(schnirelmann_sensitive())
  let t85 = @tactics.first_assum(fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x80 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s81 = @tactics.mp_tac(x80)
      fn(x82 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s81(x82)
      }
    })(t83(x84))
  })
  let t79 = @tactics.disch_then(@tactics.choose_then(fn(x76 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s77 = @tactics.assume_tac(x76)
    fn(x78 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s77(x78)
    }
  }))
  let t75 = @simp.rewrite_tac(@list.List([@sets.extension(), @class.not_forall_thm(), @sets.in_univ(), @class.not_imp()]))
  let t95 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())])), t75), t79), t85), t86), t87), t94])
  let t96 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t95)
  schnirelmann_eq_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, (schnirelmann(s) == real_of_num(1)) == (∀ n : Num, 1 <= n → IN(n, s))"), t96))
}

///|
let schnirelmann_eq_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_EQ_1")

///|
/// `SCHNIRELMANN_EQ_1`
pub fn schnirelmann_eq_1() -> @kernel.Thm {
  schnirelmann_eq_1_c.get()
}

///|
/// Examples/schnirelmann.ml:136
fn step_17() -> Unit raise {
  @printer.parse_as_infix("+++", (16L, "right"))
}

///|
/// sumset
fn step_18() -> Unit raise {
  sumset_c.set(@pair.new_definition(@term_syntax.parse_term("(op_plus_plus_plus : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((s : (Num) -> Bool), (t : (Num) -> Bool)) == {(x : Num) + (y : Num) | IN(x, s) && IN(y, t)}")))
}

///|
let sumset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sumset")

///|
/// `sumset`
pub fn sumset() -> @kernel.Thm {
  sumset_c.get()
}

///|
/// SUMSET_0
fn step_19() -> Unit raise {
  let t97 = @meson.meson_tac(@list.List([@arith.add_clauses()]))
  let t98 = @tactics.then_tac(@simp.simp_tac(@list.List([sumset(), @sets.in_elim_thm()])), t97)
  sumset_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, IN(0, s) && IN(0, t) → IN(0, op_plus_plus_plus(s, t))"), t98))
}

///|
let sumset_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUMSET_0")

///|
/// `SUMSET_0`
pub fn sumset_0() -> @kernel.Thm {
  sumset_0_c.get()
}

///|
/// SUMSET_SUPERSET_LZERO
fn step_20() -> Unit raise {
  let t106 = @simp.asm_rewrite_tac(@list.List([@arith.add_clauses()]))
  let t104 = @term_syntax.parse_term("(n : Num)")
  let t105 = @tactics.map_every(fn(x101 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s102 = @tactics.exists_tac(x101)
    fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s102(x103)
    }
  }, @list.List([@term_syntax.parse_term("0"), t104]))
  let t100 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t99 = @simp.rewrite_tac(@list.List([@sets.subset(), sumset(), @sets.in_elim_thm()]))
  let t107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t99), t100), @tactics.disch_tac), t105), t106)
  sumset_superset_lzero_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, IN(0, s) → SUBSET(t, op_plus_plus_plus(s, t))"), t107))
}

///|
let sumset_superset_lzero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUMSET_SUPERSET_LZERO")

///|
/// `SUMSET_SUPERSET_LZERO`
pub fn sumset_superset_lzero() -> @kernel.Thm {
  sumset_superset_lzero_c.get()
}

///|
/// SUMSET_SUPERSET_RZERO
fn step_21() -> Unit raise {
  let t115 = @simp.asm_rewrite_tac(@list.List([@arith.add_clauses()]))
  let t113 = @term_syntax.parse_term("0")
  let t114 = @tactics.map_every(fn(x110 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s111 = @tactics.exists_tac(x110)
    fn(x112 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s111(x112)
    }
  }, @list.List([@term_syntax.parse_term("(n : Num)"), t113]))
  let t109 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t108 = @simp.rewrite_tac(@list.List([@sets.subset(), sumset(), @sets.in_elim_thm()]))
  let t116 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t108), t109), @tactics.disch_tac), t114), t115)
  sumset_superset_rzero_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, IN(0, t) → SUBSET(s, op_plus_plus_plus(s, t))"), t116))
}

///|
let sumset_superset_rzero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUMSET_SUPERSET_RZERO")

///|
/// `SUMSET_SUPERSET_RZERO`
pub fn sumset_superset_rzero() -> @kernel.Thm {
  sumset_superset_rzero_c.get()
}

///|
/// SUMSET_SYM
fn step_22() -> Unit raise {
  let t117 = @meson.meson_tac(@list.List([@arith.add_sym()]))
  let t118 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), sumset()])), t117)
  sumset_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, op_plus_plus_plus(s, t) == op_plus_plus_plus(t, s)"), t118))
}

///|
let sumset_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUMSET_SYM")

///|
/// `SUMSET_SYM`
pub fn sumset_sym() -> @kernel.Thm {
  sumset_sym_c.get()
}

///|
/// SUMSET_ASSOC
fn step_23() -> Unit raise {
  let t119 = @meson.meson_tac(@list.List([@arith.add_assoc()]))
  let t120 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), sumset()])), t119)
  sumset_assoc_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, ∀ u : (Num) -> Bool, op_plus_plus_plus(s, op_plus_plus_plus(t, u)) == op_plus_plus_plus(op_plus_plus_plus(s, t), u)"), t120))
}

///|
let sumset_assoc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUMSET_ASSOC")

///|
/// `SUMSET_ASSOC`
pub fn sumset_assoc() -> @kernel.Thm {
  sumset_assoc_c.get()
}

///|
/// NEUTRAL_SUMSET
fn step_24() -> Unit raise {
  let t132 = @meson.meson_tac(@list.List([@arith.add_clauses()]))
  let t130 = @simp.rewrite_tac(@list.List([@sets.in_sing()]))
  let t127 = @term_syntax.parse_term("{0}")
  let t131 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s125 = @tactics.mp_tac(x124)
      fn(x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s125(x126)
      }
    })(((x128 : @kernel.Thm) => @bool.spec(t127, x128))(x129))
  }), t130), @tactics.all_tac])
  let t123 = @simp.rewrite_tac(@list.List([sumset(), @sets.in_elim_thm(), @sets.extension(), @sets.in_sing()]))
  let t122 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (Num) -> Bool)"))
  let t121 = @tactics.match_mp_tac(@class.select_unique())
  let t133 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.neutral()])), t121), t122), t123), @tactics.eq_tac), t131), t132)
  neutral_sumset_c.set(@tactics.prove(@term_syntax.parse_term("neutral(op_plus_plus_plus) == {0}"), t133))
}

///|
let neutral_sumset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEUTRAL_SUMSET")

///|
/// `NEUTRAL_SUMSET`
pub fn neutral_sumset() -> @kernel.Thm {
  neutral_sumset_c.get()
}

///|
/// MONOIDAL_SUMSET
fn step_25() -> Unit raise {
  let t136 = @meson.meson_tac(@list.List([@arith.add_clauses()]))
  let t135 = @simp.rewrite_tac(@list.List([@sets.extension(), sumset(), @sets.in_elim_thm(), @sets.in_sing()]))
  let t134 = @simp.rewrite_tac(@list.List([@bool.eqt_intro(@bool.spec_all(sumset_sym()))]))
  let t137 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.monoidal(), neutral_sumset(), sumset_assoc()])), t134), t135), t136)
  monoidal_sumset_c.set(@tactics.prove(@term_syntax.parse_term("monoidal(op_plus_plus_plus)"), t137))
}

///|
let monoidal_sumset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONOIDAL_SUMSET")

///|
/// `MONOIDAL_SUMSET`
pub fn monoidal_sumset() -> @kernel.Thm {
  monoidal_sumset_c.get()
}

///|
/// SUMSET_0_ITER
fn step_26() -> Unit raise {
  let t140 = @simp.simp_tac(@list.List([@sets.in_insert(), sumset_0()]))
  let t139 = @simp.simp_tac(@list.List([@iterate.iterate_clauses(), monoidal_sumset(), neutral_sumset(), @sets.in_sing()]))
  let t138 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t141 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))), t138), t139), t140)
  sumset_0_iter_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (_, Num) -> Bool, ∀ s : (_) -> Bool, FINITE(s) && (∀ k : _, IN(k, s) → IN(0, a(k))) → IN(0, iterate(op_plus_plus_plus, s, a))"), t141))
}

///|
let sumset_0_iter_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUMSET_0_ITER")

///|
/// `SUMSET_0_ITER`
pub fn sumset_0_iter() -> @kernel.Thm {
  sumset_0_iter_c.get()
}

///|
/// SCHNIRELMAN_LEMMA
fn step_27() -> Unit raise {
  let t192 = @simp.asm_rewrite_tac(@list.List([]))
  let t190 = @term_syntax.parse_term("(b : Num)")
  let t191 = @tactics.map_every(fn(x187 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s188 = @tactics.exists_tac(x187)
    fn(x189 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s188(x189)
    }
  }, @list.List([@term_syntax.parse_term("(a : Num)"), t190]))
  let t184 = @term_syntax.parse_term("(b : Num)")
  let t186 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s182 = @tactics.assume_tac(x181)
    fn(x183 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s182(x183)
    }
  }, (x185 : @kernel.Thm) => @tactics.x_choose_tac(t184, x185)))
  let t180 = @simp.rewrite_tac(@list.List([sumset(), @sets.in_elim_thm()]))
  let t179 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Num)"))
  let t178 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.not_in_empty(), @sets.in_inter(), @sets.in_image(), @iterate.in_numseg(), @class.not_forall_thm(), @theorems.left_imp_exists_thm()]))
  let t177 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))
  let t176 = @simp.rewrite_tac(@list.List([]))
  let t193 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!IN((n : Num), op_plus_plus_plus((s : (Num) -> Bool), (t : (Num) -> Bool)))")), t176), t177), t178), t179), t180), t186), t191), t192), @int.asm_arith_tac)
  let t175 = @meson.asm_meson_tac(@list.List([]))
  let t174 = @simp.asm_simp_tac(@list.List([@sets.extension(), @sets.in_inter(), @iterate.in_numseg(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → ((x : Num) <= n - 1) == (x <= n && !(x == n))"))]))
  let t173 = @simp.rewrite_tac(@list.List([count()]))
  let t171 = @simp.simp_tac(@list.List([@sets.finite_inter(), @iterate.finite_numseg(), @sets.in_inter(), @iterate.in_numseg()]))
  let t170 = @tactics.match_mp_tac(@sets.card_image_inj())
  let t172 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([count()])), t170), t171), @int.arith_tac), @tactics.all_tac])
  let t169 = @tactics.subgoal_then(@term_syntax.parse_term("CARD(IMAGE((b : Num) => (n : Num) - b, INTER((t : (Num) -> Bool), op_dot_dot(1, n - 1)))) == count(t, n - 1)"), fn(x166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s167 = @tactics.subst1_tac(x166)
    fn(x168 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s167(x168)
    }
  })
  let t163 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(s : Num) + (t : Num) >= (n : Num) → (a : Num) == s && (b : Num) == t → n <= a + b")))
  let t165 = @tactics.first_x_assum(fn(x164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t163(x164))
  })
  let t162 = @simp.asm_rewrite_tac(@list.List([]))
  let t161 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) && n <= (x : Num) → n - 1 < x")))
  let t160 = @simp.rewrite_tac(@list.List([@iterate.card_numseg_1()]))
  let t158 = @simp.simp_tac(@list.List([@iterate.finite_numseg(), @sets.in_inter(), @iterate.in_numseg()]))
  let t157 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_union(), @sets.forall_in_image(), @theorems.forall_and_thm(), @class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t159 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.card_subset()), t157), t158), @int.arith_tac), @tactics.all_tac])
  let t156 = @tactics.exists_tac(@term_syntax.parse_term("CARD(op_dot_dot(1, (n : Num) - 1))"))
  let t155 = @tactics.match_mp_tac(@arith.let_trans())
  let t154 = @simp.simp_tac(@list.List([@sets.finite_image(), @sets.finite_inter(), @iterate.finite_numseg(), @arith.gt()]))
  let t194 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.card_union_overlap()), t154), t155), t156), @tactics.conj_tac), t159), t160), t161), t162), t165), t169), t172), t173), @tactics.conj_tac), @tactics.ap_term_tac), t174), t175), t193])
  let t153 = @tactics.subgoal_then(@term_syntax.parse_term("!(INTER(INTER((s : (Num) -> Bool), op_dot_dot(1, (n : Num) - 1)), IMAGE((b : Num) => n - b, INTER((t : (Num) -> Bool), op_dot_dot(1, n - 1)))) == {})"), fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s151 = @tactics.mp_tac(x150)
    fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s151(x152)
    }
  })
  let t149 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t148 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t147 = @list.List([@meson.asm_meson_tac(@list.List([sumset_superset_lzero(), @sets.subset()])), @tactics.all_tac])
  let t146 = @class.asm_cases_tac(@term_syntax.parse_term("IN((n : Num), (t : (Num) -> Bool))"))
  let t145 = @list.List([@meson.asm_meson_tac(@list.List([sumset_superset_rzero(), @sets.subset()])), @tactics.all_tac])
  let t144 = @class.asm_cases_tac(@term_syntax.parse_term("IN((n : Num), (s : (Num) -> Bool))"))
  let t143 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(p : Bool) → false) → p")))
  let t142 = @tactics.repeat_tac(@tactics.strip_tac)
  let t195 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_inter()])), t142), t143), @tactics.disch_tac), t144), t145), t146), t147), t148), t149), t153), t194)
  schnirelman_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, ∀ n : Num, IN(0, INTER(s, t)) && count(s, n) + count(t, n) >= n → IN(n, op_plus_plus_plus(s, t))"), t195))
}

///|
let schnirelman_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMAN_LEMMA")

///|
/// `SCHNIRELMAN_LEMMA`
pub fn schnirelman_lemma() -> @kernel.Thm {
  schnirelman_lemma_c.get()
}

///|
/// SCHNIRELMANN_THEOREM
fn step_28() -> Unit raise {
  let t215 = @tactics.match_mp_tac(schnirelmann_ubound())
  let t212 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (b : Real) >= real_of_num(1) → a <= (x : Real) && b <= (y : Real) → real_of_num(1) <= x + y")))
  let t214 = @tactics.first_x_assum(fn(x213 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t212(x213))
  })
  let t211 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t210 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_add_rdistrib()]))
  let t209 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_of_num_lt(), @arith.le_1()]))
  let t208 = @simp.gen_rewrite_tac(fn(x205 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s206 = @equal.land_conv(x205)
    fn(x207 : @kernel.Term) -> @kernel.Thm raise {
      s206(x207)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t203 = @equal.gsym(@realax.real_of_num_add())
  let t204 = @simp.rewrite_tac(@list.List([@arith.ge(), @equal.gsym(@realax.real_of_num_le()), t203]))
  let t202 = @simp.asm_rewrite_tac(@list.List([@sets.in_inter()]))
  let t201 = @tactics.match_mp_tac(schnirelman_lemma())
  let t200 = @list.List([@meson.asm_meson_tac(@list.List([sumset_superset_lzero(), @sets.subset(), @sets.in_inter()])), @tactics.all_tac])
  let t199 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t198 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t197 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_univ()]))
  let t196 = @tactics.repeat_tac(@tactics.strip_tac)
  let t216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_inter()])), t196), t197), t198), t199), t200), t201), t202), t204), t208), t209), t210), t211), t214), @tactics.conj_tac), t215), @int.asm_arith_tac)
  schnirelmann_theorem_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, IN(0, INTER(s, t)) && schnirelmann(s) + schnirelmann(t) >= real_of_num(1) → op_plus_plus_plus(s, t) == UNIV"), t216))
}

///|
let schnirelmann_theorem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_THEOREM")

///|
/// `SCHNIRELMANN_THEOREM`
pub fn schnirelmann_theorem() -> @kernel.Thm {
  schnirelmann_theorem_c.get()
}

///|
/// SCHNIRELMANN_THEOREM_2
fn step_29() -> Unit raise {
  let t218 = @simp.asm_rewrite_tac(@list.List([@sets.in_inter()]))
  let t217 = @tactics.match_mp_tac(schnirelmann_theorem())
  let t219 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t217), t218), @calc_rat.asm_real_arith_tac)
  schnirelmann_theorem_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, IN(0, s) && schnirelmann(s) >= real_of_num(1) / real_of_num(2) → op_plus_plus_plus(s, s) == UNIV"), t219))
}

///|
let schnirelmann_theorem_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_THEOREM_2")

///|
/// `SCHNIRELMANN_THEOREM_2`
pub fn schnirelmann_theorem_2() -> @kernel.Thm {
  schnirelmann_theorem_2_c.get()
}

///|
/// ENUMERATION_LEMMA
fn step_30() -> Unit raise {
  let t261 = @tactics.first_x_assum(fn(x258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x258
    let t260 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(j : Num)"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(i : Num)"), th)), t260)
  })
  let t257 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_simp_tac(@list.List([]))))
  let t256 = @simp.asm_rewrite_tac(@list.List([]))
  let t251 = @term_syntax.parse_term("(j : Num)")
  let t252 = @list.List([@term_syntax.parse_term("(i : Num)"), t251])
  let t255 = @tactics.first_x_assum(fn(x254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x248 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s249 = @tactics.mp_tac(x248)
      fn(x250 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s249(x250)
      }
    })(((x253 : @kernel.Thm) => @bool.specl(t252, x253))(x254))
  })
  let t246 = @term_syntax.parse_term("(j : Num)")
  let t247 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t246]))
  let t244 = @meson.asm_meson_tac(@list.List([]))
  let t243 = @simp.asm_rewrite_tac(@list.List([@sets.in_image(), @iterate.in_numseg()]))
  let t242 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t245 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t242), t243), t244), @tactics.all_tac])
  let t241 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, 1 <= k && k <= (n : Num) → 1 <= (f : (Num) -> Num)(k) && f(k) <= (p : Num)"), fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s239 = @tactics.assume_tac(x238)
    fn(x240 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s239(x240)
    }
  })
  let t237 = @list.List([@meson.meson_tac(@list.List([@arith.le_lt()])), @tactics.all_tac])
  let t236 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) && a → a && b")))
  let t234 = @meson.meson_tac(@list.List([]))
  let t235 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @iterate.in_numseg()])), t234), @tactics.all_tac])
  let t233 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) + 1 && !(n + 1 <= n)"))]))
  let t232 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if 1 <= i { if i <= (n : Num) { (f : (Num) -> Num)(i) } else { (p : Num) + 1 } } else { 0 }"))
  let t231 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f : (Num) -> Num)"))(@tactics.strip_assume_tac))
  let t230 = @simp.asm_rewrite_tac(@list.List([@arith.not_le(), @iterate.in_numseg()]))
  let t225 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t226 = @list.List([@term_syntax.parse_term("(n : Num)"), t225])
  let t229 = @tactics.disch_then(fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x222 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s223 = @tactics.mp_tac(x222)
      fn(x224 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s223(x224)
      }
    })(((x227 : @kernel.Thm) => @bool.specl(t226, x227))(x228))
  })
  let t221 = @simp.rewrite_tac(@list.List([@arith.le_trans(), @arith.le_antisym()]))
  let t220 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(op_lt_eq : (Num, Num) -> Bool)"), @iterate.topological_sort()))
  let t262 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t220), t221), t229), t230), t231), t232), t233), @tactics.conj_tac), t235), t236), @tactics.conj_tac), t237), t241), t245), t247), @tactics.strip_tac), t255), t256), t257), t261), @int.asm_arith_tac)
  enumeration_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : (Num) -> Bool, ∀ p : Num, HAS_SIZE(s, n) && (∀ k : Num, IN(k, s) → 1 <= k && k <= p) → (∃ a : (Num) -> Num, a(0) == 0 && a(n + 1) == p + 1 && s == IMAGE(a, op_dot_dot(1, n)) && (∀ j : Num, ∀ k : Num, j <= n && k <= n + 1 && j < k → a(j) < a(k)) && (∀ j : Num, ∀ k : Num, j <= n && k <= n + 1 && j <= k → a(j) <= a(k)))"), t262))
}

///|
let enumeration_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ENUMERATION_LEMMA")

///|
/// `ENUMERATION_LEMMA`
pub fn enumeration_lemma() -> @kernel.Thm {
  enumeration_lemma_c.get()
}

///|
/// CARD_INTER_0_1
fn step_31() -> Unit raise {
  let t268 = @simp.simp_tac(@list.List([@sets.card_clauses(), @sets.finite_inter(), @iterate.finite_numseg(), @sets.in_inter(), @calc_num.arith(), @iterate.in_numseg(), @equal.gsym(@real.real_of_num_suc())]))
  let t267 = @simp.asm_rewrite_tac(@list.List([@sets.extension(), @sets.in_insert(), @iterate.in_numseg()]))
  let t269 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("IN((a : _), (s : (_) -> Bool)) && (t : (_) -> Bool) == INSERT(a, (u : (_) -> Bool)) → INTER(s, t) == INSERT(a, INTER(s, u))"))), t267), @int.arith_tac), t268])
  let t266 = @tactics.subgoal_then(@term_syntax.parse_term("INTER((s : (Num) -> Bool), op_dot_dot(0, (n : Num))) == INSERT(0, INTER(s, op_dot_dot(1, n)))"), fn(x263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s264 = @tactics.subst1_tac(x263)
    fn(x265 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s264(x265)
    }
  })
  let t270 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t266), t269)
  card_inter_0_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : (Num) -> Bool, IN(0, s) → CARD(INTER(s, op_dot_dot(0, n))) == SUC(CARD(INTER(s, op_dot_dot(1, n))))"), t270))
}

///|
let card_inter_0_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARD_INTER_0_1")

///|
/// `CARD_INTER_0_1`
pub fn card_inter_0_1() -> @kernel.Thm {
  card_inter_0_1_c.get()
}

///|
/// SCHNIRELMANN_SUMSET
fn step_32() -> Unit raise {
  let t443 = @simp.rewrite_tac(@list.List([schnirelmann_bounds()]))
  let t442 = @simp.rewrite_tac(@list.List([@realarith.real_sub_le(), schnirelmann_ubound_mul(), @equal.gsym(count())]))
  let t441 = @simp.expand_tac("A")
  let t440 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t439 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (t : Real)) * ((s : Real) * (n : Real)) <= (real_of_num(1) - t) * (a : Real) → (s + t - s * t) * n <= t * (n - a) + a")))
  let t438 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) + real_of_num(1) - ((a : Real) + real_of_num(1)) == n - a"))]))
  let t437 = @simp.rewrite_tac(@list.List([@arith.sub_0(), @equal.gsym(@realax.real_of_num_add()), @realarith.real_mul_rid()]))
  let t436 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(real_of_num(0) - (a : Real) + (b : Real)) == a - b")), @iterate.sum_const_numseg()]))
  let t435 = @simp.rewrite_tac(@list.List([@iterate.sum_neg(), @iterate.sum_add_numseg(), @iterate.sum_diffs(), @arith.le_0()]))
  let t434 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (b : Real) - (c : Real) == -(b - a + c)"))]))
  let t433 = @simp.rewrite_tac(@list.List([@iterate.sum_lmul()]))
  let t431 = @simp.asm_simp_tac(@list.List([@real.real_of_num_sub(), @arith.lt_imp_le(), @int.arith_rule(@term_syntax.parse_term("(a : Num) < (b : Num) → 1 <= b - a")), @realax.real_le_refl()]))
  let t430 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @int.asm_arith_tac), @tactics.all_tac])
  let t429 = @tactics.subgoal_then(@term_syntax.parse_term("(a : (Num) -> Num)((i : Num)) < a(i + 1)"), fn(x426 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s427 = @tactics.assume_tac(x426)
    fn(x428 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s427(x428)
    }
  })
  let t425 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t424 = @tactics.match_mp_tac(@iterate.sum_le_numseg())
  let t432 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_le_radd()])), t424), t425), @tactics.strip_tac), t429), t430), t431)])
  let t423 = @tactics.exists_tac(@term_syntax.parse_term("sum(op_dot_dot(0, (A : Num)), (i : Num) => schnirelmann((t : (Num) -> Bool)) * (real_of_num((a : (Num) -> Num)(i + 1)) - real_of_num(a(i)) - real_of_num(1))) + real_of_num(A)"))
  let t422 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t421 = @simp.rewrite_tac(@list.List([@realax.real_add_assoc(), @real.real_le_radd()]))
  let t420 = @simp.rewrite_tac(@list.List([@arith.sub_0(), @equal.gsym(@realax.real_of_num_add()), @realarith.real_mul_rid()]))
  let t419 = @simp.rewrite_tac(@list.List([@iterate.sum_add_numseg(), @iterate.sum_const_numseg()]))
  let t417 = @simp.simp_tac(@list.List([@equal.gsym(count()), schnirelmann_ubound_mul(), @real.real_le_radd()]))
  let t416 = @simp.asm_simp_tac(@list.List([card_inter_0_1(), sumset_0(), @equal.gsym(@real.real_of_num_suc())]))
  let t415 = @simp.rewrite_tac(@list.List([]))
  let t418 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_le_numseg()), t415), t416), t417)])
  let t414 = @tactics.exists_tac(@term_syntax.parse_term("sum(op_dot_dot(0, (A : Num)), (i : Num) => schnirelmann((t : (Num) -> Bool)) * real_of_num((a : (Num) -> Num)(i + 1) - a(i) - 1) + real_of_num(1))"))
  let t413 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t412 = @simp.simp_tac(@list.List([@iterate.real_of_num_sum(), @sets.finite_inter(), @iterate.finite_numseg()]))
  let t411 = @simp.simp_tac(@list.List([@arith.eq_add_lcancel(), @sets.card_image_inj(), @sets.finite_inter(), @iterate.finite_numseg()]))
  let t410 = @simp.rewrite_tac(@list.List([@trivia.o_def()]))
  let t409 = @tactics.disch_then(fn(x406 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s407 = @tactics.subst1_tac(x406)
    fn(x408 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s407(x408)
    }
  })
  let t404 = @simp.simp_tac(@list.List([@sets.card_clauses()]))
  let t403 = @simp.asm_rewrite_tac(@list.List([@sets.inter_aci()]))
  let t398 = @term_syntax.parse_term("(j : Num)")
  let t399 = @list.List([@term_syntax.parse_term("(i : Num)"), t398])
  let t402 = @tactics.remove_then("*", fn(x401 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s396 = @tactics.mp_tac(x395)
      fn(x397 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s396(x397)
      }
    })(((x400 : @kernel.Thm) => @bool.specl(t399, x400))(x401))
  })
  let t393 = @term_syntax.parse_term("(j : Num)")
  let t394 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t393]))
  let t405 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.finite_numseg()])), t394), @tactics.strip_tac), t402), t403), t404), @tactics.all_tac])
  let t392 = @simp.rewrite_tac(@list.List([]))
  let t385 = @drule.part_match(fn(x384 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x384))
  }, @iterate.nsum_image_nonzero())
  let t380 = @tactics.disch_then(fn(x377 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s378 = @tactics.subst1_tac(x377)
    fn(x379 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s378(x379)
    }
  })
  let t375 = @meson.asm_meson_tac(@list.List([]))
  let t374 = @simp.asm_rewrite_tac(@list.List([]))
  let t373 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t372 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t376 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t372), @tactics.disch_tac), t373), t374), t375), @tactics.all_tac])
  let t370 = @list.List([@tactics.then_tac(@tactics.conj_tac, @tactics.first_x_assum(@tactics.match_mp_tac)), @tactics.all_tac])
  let t369 = @tactics.subgoal_then(@term_syntax.parse_term("(a : (Num) -> Num)((i : Num)) < a(i + 1) && a((j : Num)) < a(j + 1)"), @tactics.strip_assume_tac)
  let t367 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t365 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((i : Num) == (j : Num)) → i + 1 <= j || j + 1 <= i")))
  let t368 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.first_x_assum(fn(x366 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.disj_cases_tac(t365(x366))
  }), @list.List([@tactics.disj1_tac, @tactics.disj2_tac])), t367), @int.asm_arith_tac), @tactics.all_tac])
  let t364 = @tactics.subgoal_then(@term_syntax.parse_term("(a : (Num) -> Num)((i : Num) + 1) <= a((j : Num)) || a(j + 1) <= a(i)"), fn(x361 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s362 = @tactics.mp_tac(x361)
    fn(x363 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s362(x363)
    }
  })
  let t360 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@iterate.in_numseg(), @sets.in_inter()])))
  let t359 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(l : Num)"))(@tactics.strip_assume_tac))
  let t358 = @simp.rewrite_tac(@list.List([@sets.in_image()]))
  let t357 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t356 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(INTER(IMAGE((f : (_) -> _), (s : (_) -> Bool)), (t : (_) -> Bool)) == {}) == (∀ x : _, IN(x, s) → !IN(f(x), t))"))]))
  let t355 = @term_syntax.parse_term("(j : Num)")
  let t371 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t355])), @tactics.strip_tac), t356), t357), @tactics.disch_tac), t358), t359), t360), t364), t368), t369), t370), @int.asm_arith_tac), @tactics.all_tac])
  let t354 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, IN(i, op_dot_dot(0, (A : Num))) && IN(j, op_dot_dot(0, A)) && !(i == j) → INTER(IMAGE((b : Num) => (a : (Num) -> Num)(i) + b, INTER((t : (Num) -> Bool), op_dot_dot(0, a(i + 1) - a(i) - 1))), IMAGE((b : Num) => a(j) + b, INTER(t, op_dot_dot(0, a(j + 1) - a(j) - 1)))) == {}"), fn(x351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s352 = ((x350 : @kernel.Thm) => @tactics.label_tac("*", x350))(x351)
    fn(x353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s352(x353)
    }
  })
  let t349 = @simp.simp_tac(@list.List([@sets.finite_image(), @iterate.finite_numseg(), @sets.finite_inter()]))
  let t348 = @simp.rewrite_tac(@list.List([@sets.forall_in_image(), @theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t341 = @drule.part_match(fn(x340 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x340))
  }, @iterate.card_unions())
  let t332 = @term_syntax.parse_term("(k : Num) + 1")
  let t335 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x334 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x329 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s330 = @tactics.mp_tac(x329)
      fn(x331 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s330(x331)
      }
    })(((x333 : @kernel.Thm) => @bool.spec(t332, x333))(x334))
  }))
  let t328 = @simp.asm_rewrite_tac(@list.List([@arith.le_refl()]))
  let t327 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == (A : Num)"))
  let t326 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @int.asm_arith_tac), @tactics.all_tac])
  let t325 = @simp.asm_rewrite_tac(@list.List([]))
  let t324 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : (Num) -> Num)((k : Num)) < a(k + 1) && a(k + 1) <= (n : Num) + 1 && (l : Num) <= a(k + 1) - a(k) - 1 → a(k) + l <= n")))
  let t323 = @simp.rewrite_tac(@list.List([@iterate.in_numseg(), @arith.le_0()]))
  let t321 = @meson.asm_meson_tac(@list.List([]))
  let t322 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([sumset(), @sets.in_elim_thm()])), t321), @tactics.all_tac])
  let t320 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@iterate.in_numseg()])))
  let t319 = @tactics.repeat_tac(@tactics.strip_tac)
  let t318 = @simp.rewrite_tac(@list.List([@sets.in_inter()]))
  let t317 = @tactics.x_gen_tac(@term_syntax.parse_term("(l : Num)"))
  let t316 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t315 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()]))
  let t314 = @simp.simp_tac(@list.List([@sets.finite_inter(), @iterate.finite_numseg(), @sets.unions_subset(), @sets.forall_in_image()]))
  let t313 = @tactics.match_mp_tac(@sets.card_subset())
  let t336 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), t313), t314), t315), t316), @tactics.disch_tac), t317), t318), t319), t320), t322), t323), t324), t325), @tactics.conj_tac), t326), t327), t328), t335), @int.asm_arith_tac)])
  let t312 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(CARD(UNIONS(IMAGE((i : Num) => IMAGE((b : Num) => (a : (Num) -> Num)(i) + b, INTER((t : (Num) -> Bool), op_dot_dot(0, a(i + 1) - a(i) - 1))), op_dot_dot(0, (A : Num))))))"))
  let t311 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t310 = @simp.rewrite_tac(@list.List([@real.real_le_sub_ladd()]))
  let t309 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.asm_simp_tac(@list.List([card_inter_0_1(), sumset_0(), @equal.gsym(@real.real_of_num_suc())])), @calc_rat.real_arith_tac)])
  let t308 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(CARD(INTER(op_plus_plus_plus((s : (Num) -> Bool), (t : (Num) -> Bool)), op_dot_dot(0, (n : Num))))) - real_of_num(1)"))
  let t307 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t305 = @meson.asm_meson_tac(@list.List([]))
  let t304 = @simp.rewrite_tac(@list.List([@sets.in_image(), @iterate.in_numseg()]))
  let t303 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(d : Bool) → ((a : Bool) && (b : Bool) && (c : Bool)) == d → a && c")))
  let t302 = @simp.asm_rewrite_tac(@list.List([@arith.le_0(), @sets.in_inter(), @iterate.in_numseg()]))
  let t301 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(k : Num) == 0 || 1 <= k")))
  let t297 = @term_syntax.parse_term("(a : (Num) -> Num)((k : Num))")
  let t300 = @tactics.disch_then(fn(x299 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s295 = @tactics.mp_tac(x294)
      fn(x296 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s295(x296)
      }
    })(((x298 : @kernel.Thm) => @bool.spec(t297, x298))(x299))
  })
  let t291 = @simp.gen_rewrite_rule(fn(x290 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x290
  }, @list.List([@sets.extension()]))
  let t293 = @tactics.first_x_assum(fn(x292 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s288 = @tactics.mp_tac(x287)
      fn(x289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s288(x289)
      }
    })(t291(x292))
  })
  let t306 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t293), t300), t301), t302), t303), t304), t305), @tactics.all_tac])
  let t286 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k <= (A : Num) → IN((a : (Num) -> Num)(k), (s : (Num) -> Bool)) && a(k) <= (n : Num)"), fn(x283 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s284 = @tactics.assume_tac(x283)
    fn(x285 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s284(x285)
    }
  })
  let t282 = @simp.abbrev_tac(@term_syntax.parse_term("(A : Num) == CARD(INTER((s : (Num) -> Bool), op_dot_dot(1, (n : Num))))"))
  let t281 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : (Num) -> Num)"))(@tactics.strip_assume_tac))
  let t280 = @simp.simp_tac(@list.List([@sets.in_inter(), @iterate.in_numseg()]))
  let t279 = @simp.simp_tac(@list.List([count(), @sets.has_size(), @sets.finite_inter(), @iterate.finite_numseg()]))
  let t276 = @term_syntax.parse_term("(n : Num)")
  let t277 = @term_syntax.parse_term("INTER((s : (Num) -> Bool), op_dot_dot(1, (n : Num)))")
  let t278 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("count((s : (Num) -> Bool), (n : Num))"), t277, t276]), enumeration_lemma()))
  let t275 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_of_num_lt(), @arith.le_1()]))
  let t274 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t273 = @tactics.match_mp_tac(schnirelmann_lbound())
  let t272 = @simp.rewrite_tac(@list.List([@realax.real_ge()]))
  let t271 = @tactics.repeat_tac(@tactics.strip_tac)
  let t444 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_inter()])), t271), t272), t273), t274), @tactics.strip_tac), t275), t278), t279), t280), t281), t282), t286), t306), t307), t308), @tactics.conj_tac), t309), t310), t311), t312), @tactics.conj_tac), t336), fn(x347 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x346 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x344 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x343 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x342 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s338 = @tactics.mp_tac(x337)
              fn(x339 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s338(x339)
              }
            })(t341(x342))
          })(@kernel.rand(x343))
        })(@kernel.rand(x344))
      })((fn(x345 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x345.1
      })(x346))
    })(x347)(x347)
  }), t348), t349), t354), t371), @tactics.ants_tac), t376), t380), fn(x391 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x390 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x388 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x387 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x386 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x381 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s382 = @tactics.mp_tac(x381)
              fn(x383 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s382(x383)
              }
            })(t385(x386))
          })(@kernel.rand(x387))
        })(@kernel.rand(x388))
      })((fn(x389 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x389.1
      })(x390))
    })(x391)(x391)
  }), t392), @tactics.ants_tac), t405), t409), t410), t411), t412), t413), t414), @tactics.conj_tac), t418), t419), t420), t421), t422), t423), @tactics.conj_tac), t432), t433), t434), t435), t436), t437), t438), t439), t440), t441), t442), t443)
  schnirelmann_sumset_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, IN(0, INTER(s, t)) → schnirelmann(op_plus_plus_plus(s, t)) >= schnirelmann(s) + schnirelmann(t) - schnirelmann(s) * schnirelmann(t)"), t444))
}

///|
let schnirelmann_sumset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_SUMSET")

///|
/// `SCHNIRELMANN_SUMSET`
pub fn schnirelmann_sumset() -> @kernel.Thm {
  schnirelmann_sumset_c.get()
}

///|
/// SCHNIRELMANN_SUMSET_GEN
fn step_33() -> Unit raise {
  let t465 = @simp.asm_simp_tac(@list.List([@sets.in_inter(), @sets.in_insert(), sumset_0_iter()]))
  let t464 = @tactics.match_mp_tac(schnirelmann_sumset())
  let t466 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (real_of_num(1) - (s : Real)) * (real_of_num(1) - (t : Real)) <= (u : Real)) == (u >= s + t - s * t)"))])), t464), t465)
  let t463 = @simp.asm_rewrite_tac(@list.List([@realarith.real_sub_le(), schnirelmann_bounds()]))
  let t462 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t467 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → real_of_num(1) - b <= real_of_num(1) - a"))), t462), t463), @calc_rat.asm_real_arith_tac), t466])
  let t461 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) - (real_of_num(1) - schnirelmann((a : (A, Num) -> Bool)((k : A)))) * (real_of_num(1) - schnirelmann(iterate(op_plus_plus_plus, (s : (A) -> Bool), a)))"))
  let t460 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t459 = @simp.asm_simp_tac(@list.List([@iterate.iterate_clauses(), monoidal_sumset()]))
  let t458 = @list.List([@meson.asm_meson_tac(@list.List([@sets.in_insert()])), @tactics.disch_tac])
  let t457 = @tactics.first_assum(fn(x456 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x449 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s450 = @tactics.mp_tac(x449)
      fn(x451 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s450(x451)
      }
    })(((x455 : @kernel.Thm) => @lib.check(fn(x454 : @kernel.Thm) -> Bool raise {
      (fn(x452 : @kernel.Term) -> Bool raise {
        @basics.is_imp(x452)
      })((fn(x453 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x453)
      })(x454))
    }, x455))(x456))
  })
  let t447 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t448 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k : A)"), t447]))
  let t446 = @simp.simp_tac(@list.List([@iterate.product_clauses(), @realax.real_ge(), @real.real_sub_refl(), schnirelmann_bounds()]))
  let t445 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t468 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))), t445), t446), t448), @tactics.strip_tac), @tactics.disch_tac), t457), @tactics.ants_tac), t458), t459), t460), t461), @tactics.conj_tac), t467)
  schnirelmann_sumset_gen_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (A, Num) -> Bool, ∀ s : (A) -> Bool, FINITE(s) && (∀ i : A, IN(i, s) → IN(0, a(i))) → schnirelmann(iterate(op_plus_plus_plus, s, a)) >= real_of_num(1) - product(s, (i : A) => real_of_num(1) - schnirelmann(a(i)))"), t468))
}

///|
let schnirelmann_sumset_gen_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_SUMSET_GEN")

///|
/// `SCHNIRELMANN_SUMSET_GEN`
pub fn schnirelmann_sumset_gen() -> @kernel.Thm {
  schnirelmann_sumset_gen_c.get()
}

///|
/// SCHNIRELMANN_SUMSET_POW
fn step_34() -> Unit raise {
  let t471 = @simp.asm_simp_tac(@list.List([@products.product_const()]))
  let t469 = @term_syntax.parse_term("(i : (A) -> Bool)")
  let t470 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : A) => (s : (Num) -> Bool)"), t469]), schnirelmann_sumset_gen()))
  let t472 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t470), t471)
  schnirelmann_sumset_pow_c.set(@tactics.prove(@term_syntax.parse_term("∀ i : (A) -> Bool, ∀ s : (Num) -> Bool, FINITE(i) && IN(0, s) → schnirelmann(iterate(op_plus_plus_plus, i, (k : A) => s)) >= real_of_num(1) - pow(real_of_num(1) - schnirelmann(s), CARD(i))"), t472))
}

///|
let schnirelmann_sumset_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_SUMSET_POW")

///|
/// `SCHNIRELMANN_SUMSET_POW`
pub fn schnirelmann_sumset_pow() -> @kernel.Thm {
  schnirelmann_sumset_pow_c.get()
}

///|
/// SCHNIRELMANN
fn step_35() -> Unit raise {
  let t518 = @simp.asm_rewrite_tac(@list.List([]))
  let t517 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < real_of_num(1) / real_of_num(2) → (y : Real) >= real_of_num(1) - a → (x : Real) >= real_of_num(1) - a → x + y >= real_of_num(1)")))
  let t516 = @simp.asm_simp_tac(@list.List([]))
  let t514 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t515 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(k : (A) -> Bool)"), t514]), schnirelmann_sumset_pow()))
  let t512 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t513 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(j : (A) -> Bool)"), t512]), schnirelmann_sumset_pow()))
  let t511 = @simp.asm_simp_tac(@list.List([sumset_0_iter(), @sets.in_inter()]))
  let t510 = @tactics.match_mp_tac(schnirelmann_theorem())
  let t509 = @simp.asm_simp_tac(@list.List([monoidal_sumset(), @iterate.iterate_union()]))
  let t508 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@sets.disjoint()), @sets.has_size()])))
  let t506 = @simp.asm_rewrite_tac(@list.List([@sets.has_size()]))
  let t505 = @tactics.match_mp_tac(@sets.has_size_diff())
  let t504 = @simp.gen_rewrite_tac(fn(x501 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s502 = @equal.rand_conv(x501)
    fn(x503 : @kernel.Term) -> @kernel.Thm raise {
      s502(x503)
    }
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) == 2 * n - n"))]))
  let t500 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t499 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) && (a && b && c → (d : Bool)) → a && b && c && d")))
  let t498 = @tactics.exists_tac(@term_syntax.parse_term("DIFF((i : (A) -> Bool), (j : (A) -> Bool))"))
  let t497 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : (A) -> Bool)"))
  let t496 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t495 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) <= 2 * n"))]))
  let t493 = @drule.match_mp(@sets.choose_subset())
  let t490 = @term_syntax.parse_term("(n : Num)")
  let t507 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x494 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x492 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x487 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s488 = @tactics.mp_tac(x487)
        fn(x489 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s488(x489)
        }
      })(((x491 : @kernel.Thm) => @bool.spec(t490, x491))(x492))
    })(t493(x494))
  }), t495), t496), t497), @tactics.strip_tac), t498), t499), @tactics.conj_tac), t500), @tactics.strip_tac), t504), t505), t506), @tactics.all_tac])
  let t484 = @tactics.conjuncts_then2(fn(x481 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s482 = @tactics.subst1_tac(x481)
    fn(x483 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s482(x483)
    }
  }, @tactics.strip_assume_tac)
  let t485 = @tactics.repeat_tcl(@tactics.choose_then)(t484)
  let t486 = @tactics.subgoal_then(@term_syntax.parse_term("∃ j : (A) -> Bool, ∃ k : (A) -> Bool, (i : (A) -> Bool) == UNION(j, k) && INTER(j, k) == {} && HAS_SIZE(j, (n : Num)) && HAS_SIZE(k, n)"), t485)
  let t480 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : (A) -> Bool)"))
  let t479 = @tactics.exists_tac(@term_syntax.parse_term("2 * (n : Num)"))
  let t476 = @term_syntax.parse_term("(n : Num)")
  let t478 = @tactics.disch_then((x477 : @kernel.Thm) => @tactics.x_choose_tac(t476, x477))
  let t474 = @term_syntax.parse_term("real_of_num(1) / real_of_num(2)")
  let t475 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("real_of_num(1) - schnirelmann((s : (Num) -> Bool))"), t474]), @real.real_arch_pow_inv()))
  let t473 = @simp.rewrite_tac(@list.List([@sets.has_size()]))
  let t519 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t473), t475), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t478), t479), t480), @tactics.strip_tac), t486), t507), t508), t509), t510), t511), t513), t515), t516), t517), t518)
  schnirelmann_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, IN(0, s) && schnirelmann(s) > real_of_num(0) → (∃ k : Num, ∀ i : (A) -> Bool, HAS_SIZE(i, k) → iterate(op_plus_plus_plus, i, (a : A) => s) == UNIV)"), t519))
}

///|
let schnirelmann_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN")

///|
/// `SCHNIRELMANN`
pub fn schnirelmann_v1() -> @kernel.Thm {
  schnirelmann_v1_c.get()
}

///|
/// SCHNIRELMANN_DIRECT
fn step_36() -> Unit raise {
  let t593 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")), @iterate.in_numseg()]))
  let t592 = @tactics.match_mp_tac(@iterate.nsum_eq())
  let t591 = @simp.gen_rewrite_tac(fn(x588 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s589 = @equal.rand_conv(x588)
    fn(x590 : @kernel.Term) -> @kernel.Thm raise {
      s589(x590)
    }
  }, @list.List([@arith.add_sym()]))
  let t587 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 == SUC((m : Num)) || 1 <= m"))]))
  let t586 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")), @iterate.in_numseg()])), @tactics.all_tac])
  let t585 = @simp.asm_simp_tac(@list.List([@arith.le_suc(), @arith.le(), @iterate.nsum_clauses_numseg()]))
  let t583 = @term_syntax.parse_term("(i : Num) => if i == SUC((m : Num)) { (x : Num) } else { (f : (Num) -> Num)(i) }")
  let t584 = @tactics.map_every(fn(x580 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s581 = @tactics.exists_tac(x580)
    fn(x582 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s581(x582)
    }
  }, @list.List([@term_syntax.parse_term("SUC((m : Num))"), t583]))
  let t578 = @term_syntax.parse_term("(f : (Num) -> Num)")
  let t579 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(m : Num)"), t578]))
  let t577 = @simp.asm_rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t573 = @term_syntax.parse_term("(y : Num)")
  let t576 = @tactics.first_x_assum(fn(x575 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s571 = @tactics.mp_tac(x570)
      fn(x572 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s571(x572)
      }
    })(((x574 : @kernel.Thm) => @bool.spec(t573, x574))(x575))
  })
  let t569 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(y : Num)"))(@tactics.strip_assume_tac))
  let t568 = @list.List([@meson.asm_meson_tac(@list.List([@iterate.in_numseg(), @int.arith_rule(@term_syntax.parse_term("(x : Num) <= (k : Num) → x <= SUC(k)"))])), @tactics.all_tac])
  let t567 = @simp.asm_rewrite_tac(@list.List([@arith.add_clauses()]))
  let t566 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == 0"))
  let t565 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Num)"))(fn(x562 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s563 = @tactics.mp_tac(x562)
    fn(x564 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s563(x564)
    }
  }))
  let t561 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t560 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_insert()]))
  let t559 = @simp.once_rewrite_tac(@list.List([sumset()]))
  let t558 = @simp.rewrite_tac(@list.List([@iterate.in_numseg(), @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)"))]))
  let t556 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(1 <= (i : Num) && i <= 0)"))]))
  let t555 = @simp.simp_tac(@list.List([@iterate.nsum_clauses_numseg(), @sets.card_clauses(), @sets.empty_subset(), @sets.finite_rules(), @iterate.in_numseg(), @arith.le_refl(), @calc_num.arith()]))
  let t554 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t553 = @tactics.disch_then(fn(x550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s551 = @tactics.subst1_tac(x550)
    fn(x552 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s551(x552)
    }
  })
  let t557 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([neutral_sumset(), @sets.in_sing()])), @tactics.gen_tac), t553), t554), t555), t556), @tactics.all_tac])
  let t549 = @simp.simp_tac(@list.List([@iterate.iterate_clauses(), monoidal_sumset(), @iterate.finite_numseg()]))
  let t548 = @simp.simp_tac(@list.List([@iterate.numseg_clauses(), @calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((k : Num))"))]))
  let t547 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t544 = @term_syntax.parse_term("(k : Num)")
  let t545 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t544)
  let t543 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t542 = @simp.rewrite_tac(@list.List([@sets.extension(), @iterate.has_size_numseg_1(), @sets.in_univ()]))
  let t538 = @term_syntax.parse_term("op_dot_dot(1, (k : Num))")
  let t541 = @tactics.disch_then(fn(x540 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x535 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s536 = @tactics.mp_tac(x535)
      fn(x537 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s536(x537)
      }
    })(((x539 : @kernel.Thm) => @bool.spec(t538, x539))(x540))
  })
  let t534 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t533 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t531 = @simp.simp_tac(@list.List([@sets.in_insert(), @arith.le_1()]))
  let t530 = @tactics.match_mp_tac(schnirelmann_insensitive())
  let t529 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t528 = @tactics.pop_assum(fn(x525 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s526 = @tactics.mp_tac(x525)
    fn(x527 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s526(x527)
    }
  })
  let t524 = @simp.rewrite_tac(@list.List([@sets.in_insert()]))
  let t532 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(schnirelmann_v1()), t524), t528), t529), @tactics.ap_thm_tac), @tactics.ap_term_tac), t530), t531), @tactics.all_tac])
  let t523 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, ∀ i : (Num) -> Bool, HAS_SIZE(i, k) → iterate(op_plus_plus_plus, i, (a : Num) => INSERT(0, (s : (Num) -> Bool))) == UNIV"), fn(x520 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s521 = @tactics.mp_tac(x520)
    fn(x522 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s521(x522)
    }
  })
  let t594 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t523), t532), t533), t534), t541), t542), t543), t545), t547), @nums.induct_tac), t548), t549), t557), t558), t559), t560), t561), t565), t566), t567), t568), t569), t576), t577), t579), @tactics.strip_tac), t584), t585), @tactics.conj_tac), t586), t587), t591), @tactics.ap_term_tac), t592), t593)
  schnirelmann_direct_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, schnirelmann(s) > real_of_num(0) → (∃ k : Num, ∀ n : Num, ∃ m : Num, ∃ f : (Num) -> Num, m <= k && (∀ i : Num, IN(i, op_dot_dot(1, m)) → IN(f(i), s)) && n == nsum(op_dot_dot(1, m), f))"), t594))
}

///|
let schnirelmann_direct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCHNIRELMANN_DIRECT")

///|
/// `SCHNIRELMANN_DIRECT`
pub fn schnirelmann_direct() -> @kernel.Thm {
  schnirelmann_direct_c.get()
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
}
