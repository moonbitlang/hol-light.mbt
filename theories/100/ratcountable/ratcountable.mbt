// Translated from upstream 100/ratcountable.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/ratcountable")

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
/// `rational`
pub fn rational() -> @kernel.Thm {
  thm_store.get("rational")
}

///|
/// countable
fn step_3() -> Unit raise {
  thm_store.set("countable", @pair.new_definition(@term_syntax.parse_term("(countable : ((_) -> Bool) -> Bool)((s : (_) -> Bool)) == (op_lt_eq_us_c : ((_) -> Bool, (Num) -> Bool) -> Bool)(s, UNIV)")))
}

///|
/// `countable`
pub fn countable() -> @kernel.Thm {
  thm_store.get("countable")
}

///|
/// COUNTABLE_RATIONALS
fn step_4() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([@card.card_mul_absorb_le(), @card.card_le_refl(), @sets.num_infinite()]))
  let t15 = @meson.meson_tac(@list.List([]))
  let t14 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), rational()]))
  let t13 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t12 = @tactics.exists_tac(@term_syntax.parse_term("GABS((f : ((Num, Num)) -> Real) => ∀ p : Num, ∀ q : Num, GEQ(f((p, q)), real_of_num(p) / real_of_num(q)))"))
  let t17 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.le_c_v1(), @pair.exists_pair_thm(), @card.mul_c(), @sets.in_univ()])), t12), t13), t14), t15), t16])
  let t10 = @term_syntax.parse_term("(op_star_us_c : ((Num) -> Bool, (Num) -> Bool, (Num, Num)) -> Bool)((UNIV : (Num) -> Bool), (UNIV : (Num) -> Bool))")
  let t11 = @tactics.trans_tac(@card.card_le_trans())(t10)
  let t9 = @simp.rewrite_tac(@list.List([@sets.num_infinite()]))
  let t8 = @tactics.match_mp_tac(@card.card_mul_absorb_le())
  let t6 = @meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == (a : Real) → x == a || x == -a"))]))
  let t5 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), rational(), @sets.in_univ(), @pair.pair_eq()]))
  let t4 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t3 = @tactics.exists_tac(@term_syntax.parse_term("GABS((f : ((Real, Num)) -> Real) => ∀ x : Real, ∀ b : Num, GEQ(f((x, b)), if b == 0 { x } else { -x }))"))
  let t7 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.le_c_v1(), @pair.exists_pair_thm(), @card.mul_c()])), t3), t4), t5), t6), @tactics.all_tac])
  let t1 = @term_syntax.parse_term("(op_star_us_c : ((Real) -> Bool, (Num) -> Bool, (Real, Num)) -> Bool)({(x : Real) | ∃ p : Num, ∃ q : Num, x == real_of_num(p) / real_of_num(q)}, (UNIV : (Num) -> Bool))")
  let t2 = @tactics.trans_tac(@card.card_le_trans())(t1)
  let t18 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([countable()])), t2), @tactics.conj_tac), t7), t8), t9), t11), @tactics.conj_tac), t17)
  thm_store.set("COUNTABLE_RATIONALS", @tactics.prove(@term_syntax.parse_term("countable({(x : Real) | rational(x)})"), t18))
}

///|
/// `COUNTABLE_RATIONALS`
pub fn countable_rationals() -> @kernel.Thm {
  thm_store.get("COUNTABLE_RATIONALS")
}

///|
/// denumerable
fn step_5() -> Unit raise {
  thm_store.set("denumerable", @pair.new_definition(@term_syntax.parse_term("(denumerable : ((_) -> Bool) -> Bool)((s : (_) -> Bool)) == (op_eq_us_c : ((_) -> Bool, (Num) -> Bool) -> Bool)(s, UNIV)")))
}

///|
/// `denumerable`
pub fn denumerable() -> @kernel.Thm {
  thm_store.get("denumerable")
}

///|
/// DENUMERABLE_RATIONALS
fn step_6() -> Unit raise {
  let t29 = @simp.rewrite_tac(@list.List([@real.real_div_1(), @calc_int.real_abs_num(), @calc_num.arith_eq()]))
  let t27 = @term_syntax.parse_term("1")
  let t28 = @tactics.map_every(fn(x24 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s25 = @tactics.exists_tac(x24)
    fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s25(x26)
    }
  }, @list.List([@term_syntax.parse_term("(p : Num)"), t27]))
  let t23 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t22 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @sets.in_univ(), @realax.real_of_num_eq(), rational()]))
  let t21 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num"))
  let t20 = @simp.rewrite_tac(@list.List([@sets.le_c()]))
  let t19 = @simp.rewrite_tac(@list.List([@equal.gsym(countable()), countable_rationals()]))
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([denumerable(), @equal.gsym(@card.card_le_antisym())])), t19), t20), t21), t22), t23), t28), t29)
  thm_store.set("DENUMERABLE_RATIONALS", @tactics.prove(@term_syntax.parse_term("denumerable({(x : Real) | rational(x)})"), t30))
}

///|
/// `DENUMERABLE_RATIONALS`
pub fn denumerable_rationals() -> @kernel.Thm {
  thm_store.get("DENUMERABLE_RATIONALS")
}

///|
/// DENUMERABLE_RATIONALS_EXPAND
fn step_7() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([]))
  let t35 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t34 = @simp.rewrite_tac(@list.List([@sets.in_univ(), @sets.in_elim_thm()]))
  let t33 = @simp.rewrite_tac(@list.List([@sets.eq_c()]))
  let t32 = @simp.once_rewrite_tac(@list.List([@card.card_eq_sym()]))
  let t31 = @simp.rewrite_tac(@list.List([denumerable()]))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(denumerable_rationals()), t31), t32), t33), t34), t35), t36)
  thm_store.set("DENUMERABLE_RATIONALS_EXPAND", @tactics.prove(@term_syntax.parse_term("∃ rat : (Num) -> Real, (∀ n : Num, rational(rat(n))) && (∀ x : Real, rational(x) → existsunique((n : Num) => x == rat(n)))"), t37))
}

///|
/// `DENUMERABLE_RATIONALS_EXPAND`
pub fn denumerable_rationals_expand() -> @kernel.Thm {
  thm_store.get("DENUMERABLE_RATIONALS_EXPAND")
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
