// Translated from upstream 100/ratcountable.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/ratcountable")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// 100/ratcountable.ml:7
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// rational
fn step_2() -> Unit raise {
  thm_store.set("rational", @pair.new_definition(@term_syntax.parse_term("(rational : (Real) -> Bool)((r : Real)) == (∃ p : Num, ∃ q : Num, !(q == 0) && abs(r) == real_of_num(p) / real_of_num(q))")))
}

///|
/// countable
fn step_3() -> Unit raise {
  thm_store.set("countable", @pair.new_definition(@term_syntax.parse_term("(countable : ((_) -> Bool) -> Bool)((s : (_) -> Bool)) == (op_lt_eq_us_c : ((_) -> Bool, (Num) -> Bool) -> Bool)(s, UNIV)")))
}

///|
/// COUNTABLE_RATIONALS
fn step_4() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([@card.thm("CARD_MUL_ABSORB_LE"), @card.thm("CARD_LE_REFL"), @sets.thm("num_INFINITE")]))
  let t15 = @meson.meson_tac(@list.List([]))
  let t14 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("rational")]))
  let t13 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t12 = @tactics.exists_tac(@term_syntax.parse_term("GABS((f : ((Num, Num)) -> Real) => ∀ p : Num, ∀ q : Num, GEQ(f((p, q)), real_of_num(p) / real_of_num(q)))"))
  let t17 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("LE_C"), @pair.thm("EXISTS_PAIR_THM"), @card.thm("mul_c"), @sets.thm("IN_UNIV")])), t12), t13), t14), t15), t16])
  let t10 = @term_syntax.parse_term("(op_star_us_c : ((Num) -> Bool, (Num) -> Bool, (Num, Num)) -> Bool)((UNIV : (Num) -> Bool), (UNIV : (Num) -> Bool))")
  let t11 = @tactics.trans_tac(@card.thm("CARD_LE_TRANS"))(t10)
  let t9 = @simp.rewrite_tac(@list.List([@sets.thm("num_INFINITE")]))
  let t8 = @tactics.match_mp_tac(@card.thm("CARD_MUL_ABSORB_LE"))
  let t6 = @meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == (a : Real) → x == a || x == -a"))]))
  let t5 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("rational"), @sets.thm("IN_UNIV"), @pair.thm("PAIR_EQ")]))
  let t4 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t3 = @tactics.exists_tac(@term_syntax.parse_term("GABS((f : ((Real, Num)) -> Real) => ∀ x : Real, ∀ b : Num, GEQ(f((x, b)), if b == 0 { x } else { -x }))"))
  let t7 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("LE_C"), @pair.thm("EXISTS_PAIR_THM"), @card.thm("mul_c")])), t3), t4), t5), t6), @tactics.all_tac])
  let t1 = @term_syntax.parse_term("(op_star_us_c : ((Real) -> Bool, (Num) -> Bool, (Real, Num)) -> Bool)({(x : Real) | ∃ p : Num, ∃ q : Num, x == real_of_num(p) / real_of_num(q)}, (UNIV : (Num) -> Bool))")
  let t2 = @tactics.trans_tac(@card.thm("CARD_LE_TRANS"))(t1)
  let t18 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("countable")])), t2), @tactics.conj_tac), t7), t8), t9), t11), @tactics.conj_tac), t17)
  thm_store.set("COUNTABLE_RATIONALS", @tactics.prove(@term_syntax.parse_term("countable({(x : Real) | rational(x)})"), t18))
}

///|
/// denumerable
fn step_5() -> Unit raise {
  thm_store.set("denumerable", @pair.new_definition(@term_syntax.parse_term("(denumerable : ((_) -> Bool) -> Bool)((s : (_) -> Bool)) == (op_eq_us_c : ((_) -> Bool, (Num) -> Bool) -> Bool)(s, UNIV)")))
}

///|
/// DENUMERABLE_RATIONALS
fn step_6() -> Unit raise {
  let t29 = @simp.rewrite_tac(@list.List([@real.thm("REAL_DIV_1"), @calc_int.thm("REAL_ABS_NUM"), @calc_num.thm("ARITH_EQ")]))
  let t27 = @term_syntax.parse_term("1")
  let t28 = @tactics.map_every(fn(x24 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s25 = @tactics.exists_tac(x24)
    fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s25(x26)
    }
  }, @list.List([@term_syntax.parse_term("(p : Num)"), t27]))
  let t23 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t22 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV"), @realax.thm("REAL_OF_NUM_EQ"), thm_store.get("rational")]))
  let t21 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num"))
  let t20 = @simp.rewrite_tac(@list.List([@sets.thm("le_c")]))
  let t19 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("countable")), thm_store.get("COUNTABLE_RATIONALS")]))
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("denumerable"), @equal.gsym(@card.thm("CARD_LE_ANTISYM"))])), t19), t20), t21), t22), t23), t28), t29)
  thm_store.set("DENUMERABLE_RATIONALS", @tactics.prove(@term_syntax.parse_term("denumerable({(x : Real) | rational(x)})"), t30))
}

///|
/// DENUMERABLE_RATIONALS_EXPAND
fn step_7() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([]))
  let t35 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t34 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM")]))
  let t33 = @simp.rewrite_tac(@list.List([@sets.thm("eq_c")]))
  let t32 = @simp.once_rewrite_tac(@list.List([@card.thm("CARD_EQ_SYM")]))
  let t31 = @simp.rewrite_tac(@list.List([thm_store.get("denumerable")]))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("DENUMERABLE_RATIONALS")), t31), t32), t33), t34), t35), t36)
  thm_store.set("DENUMERABLE_RATIONALS_EXPAND", @tactics.prove(@term_syntax.parse_term("∃ rat : (Num) -> Real, (∀ n : Num, rational(rat(n))) && (∀ x : Real, rational(x) → existsunique((n : Num) => x == rat(n)))"), t37))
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
}
