// Translated from upstream Probability/random_variables.ml; edit this file directly.

///|
/// random_variable
fn step_1() -> Unit raise {
  random_variable_c.set(@pair.new_definition(@term_syntax.parse_term("(random_variable : (Prob_space[A], (A) -> Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real)) == (∀ a : Real, IN({(x : A) | IN(x, prob_carrier(p)) && X(x) <= a}, prob_events(p)))")))
}

///|
let random_variable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("random_variable")

///|
/// `random_variable`
pub fn random_variable() -> @kernel.Thm {
  random_variable_c.get()
}

///|
/// RANDOM_VARIABLE_CONST
fn step_2() -> Unit raise {
  let t15 = @simp.rewrite_tac(@list.List([@probability_measure.prob_empty_in_events()]))
  let t14 = @meson.asm_meson_tac(@list.List([]))
  let t16 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.not_in_empty(), @class.not_exists_thm()])), t14), t15])
  let t17 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (c : Real) <= (a : Real)} == {}"), fn(x11 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s12 = @tactics.subst1_tac(x11)
    fn(x13 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s12(x13)
    }
  }), t16)
  let t9 = @simp.rewrite_tac(@list.List([@probability_measure.prob_carrier_in_events()]))
  let t8 = @meson.asm_meson_tac(@list.List([]))
  let t10 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()])), t8), t9])
  let t18 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (c : Real) <= (a : Real)} == prob_carrier(p)"), fn(x5 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s6 = @tactics.subst1_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  }), t10), t17])
  let t4 = @class.asm_cases_tac(@term_syntax.parse_term("(c : Real) <= (a : Real)"))
  let t3 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t2 = @tactics.try_tac(@tactics.beta_tac)
  let t1 = @simp.rewrite_tac(@list.List([random_variable()]))
  let t19 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), t2), t3), t4), t18)
  random_variable_const_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ c : Real, random_variable(p, (x : A) => c)"), t19))
}

///|
let random_variable_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RANDOM_VARIABLE_CONST")

///|
/// `RANDOM_VARIABLE_CONST`
pub fn random_variable_const() -> @kernel.Thm {
  random_variable_const_c.get()
}

///|
/// indicator_fn
fn step_3() -> Unit raise {
  indicator_fn_c.set(@pair.new_definition(@term_syntax.parse_term("(indicator_fn : ((A) -> Bool, A) -> Real)((a : (A) -> Bool), (x : A)) == (if IN(x, a) { real_of_num(1) } else { real_of_num(0) })")))
}

///|
let indicator_fn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("indicator_fn")

///|
/// `indicator_fn`
pub fn indicator_fn() -> @kernel.Thm {
  indicator_fn_c.get()
}

///|
/// RV_PREIMAGE_LT_EQ_UNIONS
fn step_4() -> Unit raise {
  let t37 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_lt_inv_eq()])), @calc_rat.real_arith_tac), @calc_rat.asm_real_arith_tac])
  let t36 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv(real_of_num((n : Num)) + real_of_num(1))"), fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s34 = @tactics.mp_tac(x33)
    fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s34(x35)
    }
  })
  let t32 = @simp.asm_rewrite_tac(@list.List([]))
  let t38 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(@tactics.strip_assume_tac)), t32), t36), t37)
  let t30 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le(), @realax.real_of_num_add()]))
  let t31 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv2()), t30), @int.asm_arith_tac), @calc_rat.asm_real_arith_tac])
  let t29 = @tactics.subgoal_then(@term_syntax.parse_term("inv(real_of_num((n : Num)) + real_of_num(1)) <= inv(real_of_num(n))"), fn(x26 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s27 = @tactics.mp_tac(x26)
    fn(x28 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s27(x28)
    }
  })
  let t25 = @simp.asm_rewrite_tac(@list.List([]))
  let t24 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t23 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(@tactics.strip_assume_tac))
  let t22 = @simp.asm_rewrite_tac(@list.List([@realarith.real_sub_lt()]))
  let t39 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(a : Real) - (X : (A) -> Real)((y : A))"), @real.real_arch_inv()))), t22), t23), t24), t25), t29), t31), t38])
  let t21 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t20 = @simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.extension(), @sets.in_elim_thm(), @sets.in_univ()]))
  let t40 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t20), t21), @tactics.eq_tac), t39)
  rv_preimage_lt_eq_unions_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, {(x : A) | IN(x, prob_carrier(p)) && X(x) < a} == UNIONS({{(x : A) | IN(x, prob_carrier(p)) && X(x) <= a - inv(real_of_num((n : Num)) + real_of_num(1))} | IN(n, UNIV)})"), t40))
}

///|
let rv_preimage_lt_eq_unions_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RV_PREIMAGE_LT_EQ_UNIONS")

///|
/// `RV_PREIMAGE_LT_EQ_UNIONS`
pub fn rv_preimage_lt_eq_unions() -> @kernel.Thm {
  rv_preimage_lt_eq_unions_c.get()
}

///|
/// RV_PREIMAGE_LE
fn step_5() -> Unit raise {
  let t41 = @simp.simp_tac(@list.List([random_variable()]))
  rv_preimage_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, random_variable(p, X) → IN({(x : A) | IN(x, prob_carrier(p)) && X(x) <= a}, prob_events(p))"), t41))
}

///|
let rv_preimage_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RV_PREIMAGE_LE")

///|
/// `RV_PREIMAGE_LE`
pub fn rv_preimage_le() -> @kernel.Thm {
  rv_preimage_le_c.get()
}

///|
/// RV_PREIMAGE_LT
fn step_6() -> Unit raise {
  let t59 = @simp.rewrite_tac(@list.List([@card.num_countable()]))
  let t58 = @tactics.match_mp_tac(@card.countable_image())
  let t60 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.simple_image()])), t58), t59)
  let t57 = @simp.rewrite_tac(@list.List([]))
  let t53 = @term_syntax.parse_term("(a : Real) - inv(real_of_num((n : Num)) + real_of_num(1))")
  let t56 = @tactics.disch_then(fn(x55 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x50 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s51 = @tactics.mp_tac(x50)
      fn(x52 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s51(x52)
      }
    })(((x54 : @kernel.Thm) => @bool.spec(t53, x54))(x55))
  })
  let t47 = @simp.rewrite_rule(@list.List([random_variable()]))
  let t49 = @tactics.first_x_assum(fn(x48 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s45 = @tactics.mp_tac(x44)
      fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s45(x46)
      }
    })(t47(x48))
  })
  let t61 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_gspec(), @sets.in_univ()])), @tactics.gen_tac), t49), t56), t57), t60])
  let t43 = @tactics.match_mp_tac(@probability_measure.prob_countable_union_in_events())
  let t42 = @simp.rewrite_tac(@list.List([rv_preimage_lt_eq_unions()]))
  let t62 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t42), t43), @tactics.conj_tac), t61)
  rv_preimage_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, random_variable(p, X) → IN({(x : A) | IN(x, prob_carrier(p)) && X(x) < a}, prob_events(p))"), t62))
}

///|
let rv_preimage_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RV_PREIMAGE_LT")

///|
/// `RV_PREIMAGE_LT`
pub fn rv_preimage_lt() -> @kernel.Thm {
  rv_preimage_lt_c.get()
}

///|
/// RV_PREIMAGE_GE
fn step_7() -> Unit raise {
  let t70 = @simp.asm_simp_tac(@list.List([rv_preimage_lt()]))
  let t71 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_compl_in_events()), t70)
  let t69 = @simp.asm_rewrite_tac(@list.List([]))
  let t68 = @class.asm_cases_tac(@term_syntax.parse_term("IN((y : A), prob_carrier((p : Prob_space[A])))"))
  let t67 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t72 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_diff(), @sets.in_elim_thm()])), t67), t68), t69), @calc_rat.real_arith_tac), t71])
  let t66 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) >= (a : Real)} == DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) < a})"), fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s64 = @tactics.subst1_tac(x63)
    fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s64(x65)
    }
  })
  let t73 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t66), t72)
  rv_preimage_ge_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, random_variable(p, X) → IN({(x : A) | IN(x, prob_carrier(p)) && X(x) >= a}, prob_events(p))"), t73))
}

///|
let rv_preimage_ge_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RV_PREIMAGE_GE")

///|
/// `RV_PREIMAGE_GE`
pub fn rv_preimage_ge() -> @kernel.Thm {
  rv_preimage_ge_c.get()
}

///|
/// RV_PREIMAGE_GT
fn step_8() -> Unit raise {
  let t81 = @simp.asm_simp_tac(@list.List([rv_preimage_le()]))
  let t82 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_compl_in_events()), t81)
  let t80 = @simp.asm_rewrite_tac(@list.List([]))
  let t79 = @class.asm_cases_tac(@term_syntax.parse_term("IN((y : A), prob_carrier((p : Prob_space[A])))"))
  let t78 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t83 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_diff(), @sets.in_elim_thm()])), t78), t79), t80), @calc_rat.real_arith_tac), t82])
  let t77 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) > (a : Real)} == DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) <= a})"), fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s75 = @tactics.subst1_tac(x74)
    fn(x76 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s75(x76)
    }
  })
  let t84 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t77), t83)
  rv_preimage_gt_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, random_variable(p, X) → IN({(x : A) | IN(x, prob_carrier(p)) && X(x) > a}, prob_events(p))"), t84))
}

///|
let rv_preimage_gt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RV_PREIMAGE_GT")

///|
/// `RV_PREIMAGE_GT`
pub fn rv_preimage_gt() -> @kernel.Thm {
  rv_preimage_gt_c.get()
}

///|
/// RV_PREIMAGE_REAL_INTERVAL
fn step_9() -> Unit raise {
  let t92 = @simp.asm_simp_tac(@list.List([rv_preimage_gt(), rv_preimage_lt()]))
  let t93 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_inter_in_events()), t92)
  let t91 = @simp.asm_rewrite_tac(@list.List([]))
  let t90 = @class.asm_cases_tac(@term_syntax.parse_term("IN((y : A), prob_carrier((p : Prob_space[A])))"))
  let t89 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t94 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.in_elim_thm(), @misc.in_real_interval()])), t89), t90), t91), @calc_rat.real_arith_tac), t93])
  let t88 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && IN((X : (A) -> Real)(x), real_interval(((a : Real), (b : Real))))} == INTER({(x : A) | IN(x, prob_carrier(p)) && X(x) > a}, {(x : A) | IN(x, prob_carrier(p)) && X(x) < b})"), fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s86 = @tactics.subst1_tac(x85)
    fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s86(x87)
    }
  })
  let t95 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t88), t94)
  rv_preimage_real_interval_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, random_variable(p, X) → IN({(x : A) | IN(x, prob_carrier(p)) && IN(X(x), real_interval((a, b)))}, prob_events(p))"), t95))
}

///|
let rv_preimage_real_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RV_PREIMAGE_REAL_INTERVAL")

///|
/// `RV_PREIMAGE_REAL_INTERVAL`
pub fn rv_preimage_real_interval() -> @kernel.Thm {
  rv_preimage_real_interval_c.get()
}

///|
/// REAL_OPEN_COUNTABLE_UNION_REAL_INTERVAL
fn step_10() -> Unit raise {
  let t132 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.image_o()), @trivia.o_def(), @vectors.lift_drop(), @sets.image_id()]))
  let t131 = @simp.asm_rewrite_tac(@list.List([]))
  let t133 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.image_unions())])), t131), t132)
  let t129 = @meson.meson_tac(@list.List([]))
  let t128 = @simp.rewrite_tac(@list.List([@topology.image_drop_interval(), @equal.gsym(@sets.image_o()), @trivia.o_def(), @vectors.lift_drop(), @sets.image_id()]))
  let t126 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((j : (Cart[Real, Unit]) -> Bool), IMAGE(lift, (s : (Real) -> Bool))) → SUBSET(IMAGE(drop, j), IMAGE(drop, IMAGE(lift, s)))")))
  let t130 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s124 = @tactics.mp_tac(x123)
      fn(x125 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s124(x125)
      }
    })(t126(x127))
  }), t128), t129])
  let t122 = @simp.rewrite_tac(@list.List([@topology.image_drop_interval()]))
  let t120 = @tactics.x_choose_then(@term_syntax.parse_term("(b : Cart[Real, Unit])"))(fn(x117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s118 = @tactics.subst_all_tac(x117)
    fn(x119 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s118(x119)
    }
  })
  let t121 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s115 = @tactics.assume_tac(x114)
    fn(x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s115(x116)
    }
  }, @tactics.x_choose_then(@term_syntax.parse_term("(a : Cart[Real, Unit])"))(t120)))
  let t113 = @simp.asm_rewrite_tac(@list.List([]))
  let t109 = @term_syntax.parse_term("(j : (Cart[Real, Unit]) -> Bool)")
  let t112 = @tactics.first_x_assum(fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s107 = @tactics.mp_tac(x106)
      fn(x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s107(x108)
      }
    })(((x110 : @kernel.Thm) => @bool.spec(t109, x110))(x111))
  })
  let t105 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : (Cart[Real, Unit]) -> Bool)"))
  let t134 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.forall_in_image()])), t105), @tactics.disch_tac), t112), t113), t121), t122), @tactics.conj_tac), t130), t133])
  let t104 = @simp.asm_simp_tac(@list.List([@card.countable_image()]))
  let t103 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE(IMAGE(drop), (D : ((Cart[Real, Unit]) -> Bool) -> Bool))"))
  let t102 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(D : ((Cart[Real, Unit]) -> Bool) -> Bool)"))(@tactics.strip_assume_tac))
  let t99 = @drule.match_mp(@topology.open_countable_union_open_intervals())
  let t101 = @tactics.first_assum(fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s97 = @tactics.mp_tac(x96)
      fn(x98 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s97(x98)
      }
    })(t99(x100))
  })
  let t135 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realanalysis.real_open()]))), @tactics.disch_tac), t101), t102), t103), t104), @tactics.conj_tac), t134)
  real_open_countable_union_real_interval_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Real) -> Bool, real_open(s) → (∃ D : ((Real) -> Bool) -> Bool, COUNTABLE(D) && (∀ i : (Real) -> Bool, IN(i, D) → SUBSET(i, s) && (∃ a : Real, ∃ b : Real, i == real_interval((a, b)))) && UNIONS(D) == s)"), t135))
}

///|
let real_open_countable_union_real_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_OPEN_COUNTABLE_UNION_REAL_INTERVAL")

///|
/// `REAL_OPEN_COUNTABLE_UNION_REAL_INTERVAL`
pub fn real_open_countable_union_real_interval() -> @kernel.Thm {
  real_open_countable_union_real_interval_c.get()
}

///|
/// RV_PREIMAGE_REAL_OPEN
fn step_11() -> Unit raise {
  let t176 = @simp.asm_simp_tac(@list.List([rv_preimage_real_interval()]))
  let t174 = @tactics.x_choose_then(@term_syntax.parse_term("(b : Real)"))(fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s172 = @tactics.subst1_tac(x171)
    fn(x173 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s172(x173)
    }
  })
  let t175 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : Real)"))(t174))
  let t170 = @tactics.disch_then(fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s167 = @tactics.mp_tac(x166)
      fn(x168 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s167(x168)
      }
    })(@bool.conjunct2(x169))
  })
  let t165 = @simp.asm_rewrite_tac(@list.List([]))
  let t161 = @term_syntax.parse_term("(i : (Real) -> Bool)")
  let t164 = @tactics.first_x_assum(fn(x163 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s159 = @tactics.mp_tac(x158)
      fn(x160 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s159(x160)
      }
    })(((x162 : @kernel.Thm) => @bool.spec(t161, x162))(x163))
  })
  let t157 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : (Real) -> Bool)"))
  let t156 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()]))
  let t155 = @simp.asm_simp_tac(@list.List([@card.countable_image()]))
  let t154 = @tactics.match_mp_tac(@probability_measure.prob_countable_union_in_events())
  let t152 = @sets.set_tac(@list.List([]))
  let t153 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.unions_image(), @sets.unions_gspec(), @sets.extension(), @sets.in_elim_thm()])), t152), @tactics.all_tac])
  let t151 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && IN((X : (A) -> Real)(x), UNIONS((D : ((Real) -> Bool) -> Bool)))} == UNIONS(IMAGE((i : (Real) -> Bool) => {(x : A) | IN(x, prob_carrier(p)) && IN(X(x), i)}, D))"), fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s149 = @tactics.subst1_tac(x148)
    fn(x150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s149(x150)
    }
  })
  let t147 = @tactics.first_x_assum(fn(x146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s144 = @tactics.subst1_tac(x143)
      fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s144(x145)
      }
    })(@equal.sym(x146))
  })
  let t142 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(D : ((Real) -> Bool) -> Bool)"))(@tactics.strip_assume_tac))
  let t139 = @drule.match_mp(real_open_countable_union_real_interval())
  let t141 = @tactics.first_assum(fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s137 = @tactics.mp_tac(x136)
      fn(x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s137(x138)
      }
    })(t139(x140))
  })
  let t177 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t141), t142), t147), t151), t153), t154), t155), t156), t157), @tactics.disch_tac), t164), t165), t170), t175), t176)
  rv_preimage_real_open_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ t : (Real) -> Bool, random_variable(p, X) && real_open(t) → IN({(x : A) | IN(x, prob_carrier(p)) && IN(X(x), t)}, prob_events(p))"), t177))
}

///|
let rv_preimage_real_open_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RV_PREIMAGE_REAL_OPEN")

///|
/// `RV_PREIMAGE_REAL_OPEN`
pub fn rv_preimage_real_open() -> @kernel.Thm {
  rv_preimage_real_open_c.get()
}

///|
/// RANDOM_VARIABLE_PREIMAGE_BOREL_IN
fn step_12() -> Unit raise {
  let t213 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t212 = @simp.rewrite_tac(@list.List([@equal.gsym(@metric.real_closed_in()), @metric.real_closed_halfspace_le()]))
  let t214 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@metric.closed_imp_borel_in()), t212), t213])
  let t208 = @term_syntax.parse_term("{(y : Real) | y <= (a : Real)}")
  let t211 = @tactics.first_x_assum(fn(x210 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s206 = @tactics.mp_tac(x205)
      fn(x207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s206(x207)
      }
    })(((x209 : @kernel.Thm) => @bool.spec(t208, x209))(x210))
  })
  let t204 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t215 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.rewrite_tac(@list.List([random_variable()]))), t204), t211), @tactics.ants_tac), t214)
  let t198 = @simp.asm_simp_tac(@list.List([]))
  let t197 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()]))
  let t196 = @simp.asm_simp_tac(@list.List([@card.countable_image()]))
  let t199 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_countable_union_in_events()), t196), t197), t198)
  let t195 = @sets.set_tac(@list.List([]))
  let t200 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.unions_image(), @sets.unions_gspec(), @sets.extension(), @sets.in_elim_thm()])), t195), t199])
  let t194 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && IN((X : (A) -> Real)(x), UNIONS((u : ((Real) -> Bool) -> Bool)))} == UNIONS(IMAGE((s : (Real) -> Bool) => {(x : A) | IN(x, prob_carrier(p)) && IN(X(x), s)}, u))"), fn(x191 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s192 = @tactics.subst1_tac(x191)
    fn(x193 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s192(x193)
    }
  })
  let t201 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(u : ((Real) -> Bool) -> Bool)")), @tactics.strip_tac), t194), t200)
  let t188 = @simp.asm_rewrite_tac(@list.List([]))
  let t189 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_compl_in_events()), t188)
  let t187 = @sets.set_tac(@list.List([]))
  let t190 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_diff(), @sets.in_univ(), @sets.in_elim_thm()])), t187), t189])
  let t186 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && IN((X : (A) -> Real)(x), DIFF(UNIV, (s : (Real) -> Bool)))} == DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && IN(X(x), s)})"), fn(x183 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s184 = @tactics.subst1_tac(x183)
    fn(x185 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s184(x185)
    }
  })
  let t182 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (Real) -> Bool)"))
  let t202 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.topspace_euclideanreal()])), t182), @tactics.disch_tac), t186), t190)
  let t181 = @simp.asm_rewrite_tac(@list.List([]))
  let t180 = @tactics.match_mp_tac(rv_preimage_real_open())
  let t179 = @tactics.repeat_tac(@tactics.strip_tac)
  let t203 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@metric.real_open_in())])), t179), t180), t181), t202, t201])
  let t178 = @tactics.repeat_tac(@tactics.conj_tac)
  let t216 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@metric.borel_in_induct())), t178), t203), t215])
  let t217 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t216)
  random_variable_preimage_borel_in_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, random_variable(p, X) == (∀ b : (Real) -> Bool, borel_in(euclideanreal, b) → IN({(x : A) | IN(x, prob_carrier(p)) && IN(X(x), b)}, prob_events(p)))"), t217))
}

///|
let random_variable_preimage_borel_in_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RANDOM_VARIABLE_PREIMAGE_BOREL_IN")

///|
/// `RANDOM_VARIABLE_PREIMAGE_BOREL_IN`
pub fn random_variable_preimage_borel_in() -> @kernel.Thm {
  random_variable_preimage_borel_in_c.get()
}

///|
/// RANDOM_VARIABLE_BOREL_MEASURABLE_COMPOSE
fn step_13() -> Unit raise {
  let t242 = @simp.asm_rewrite_tac(@list.List([]))
  let t241 = @tactics.disch_then(@tactics.match_mp_tac)
  let t240 = @simp.rewrite_tac(@list.List([random_variable_preimage_borel_in()]))
  let t243 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("random_variable((p : Prob_space[A]), (X : (A) -> Real))")), t240), t241), t242)
  let t244 = @list.List([@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_univ()])), t243])
  let t239 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && IN((g : (Real) -> Real)((X : (A) -> Real)(x)), (b : (Real) -> Bool))} == {(x : A) | IN(x, prob_carrier(p)) && IN(X(x), {(y : Real) | IN(y, UNIV) && IN(g(y), b)})}"), fn(x236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s237 = @tactics.subst1_tac(x236)
    fn(x238 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s237(x238)
    }
  })
  let t235 = @simp.asm_rewrite_tac(@list.List([]))
  let t231 = @term_syntax.parse_term("(b : (Real) -> Bool)")
  let t234 = @tactics.first_x_assum(fn(x233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s229 = @tactics.mp_tac(x228)
      fn(x230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s229(x230)
      }
    })(((x232 : @kernel.Thm) => @bool.spec(t231, x232))(x233))
  })
  let t227 = @simp.rewrite_tac(@list.List([@metric.topspace_euclideanreal()]))
  let t224 = @simp.gen_rewrite_rule(fn(x223 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x223
  }, @list.List([@metric.borel_measurable_map()]))
  let t226 = @tactics.first_x_assum(fn(x225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x220 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s221 = @tactics.mp_tac(x220)
      fn(x222 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s221(x222)
      }
    })(t224(x225))
  })
  let t219 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : (Real) -> Bool)"))
  let t218 = @simp.rewrite_tac(@list.List([random_variable_preimage_borel_in()]))
  let t245 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t218), t219), @tactics.disch_tac), t226), t227), @tactics.strip_tac), t234), t235), @tactics.disch_tac), t239), t244)
  random_variable_borel_measurable_compose_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ g : (Real) -> Real, random_variable(p, X) && borel_measurable_map((euclideanreal, euclideanreal), g) → random_variable(p, (x : A) => g(X(x)))"), t245))
}

///|
let random_variable_borel_measurable_compose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RANDOM_VARIABLE_BOREL_MEASURABLE_COMPOSE")

///|
/// `RANDOM_VARIABLE_BOREL_MEASURABLE_COMPOSE`
pub fn random_variable_borel_measurable_compose() -> @kernel.Thm {
  random_variable_borel_measurable_compose_c.get()
}

///|
/// RANDOM_VARIABLE_CONTINUOUS_MAP_COMPOSE
fn step_14() -> Unit raise {
  let t247 = @simp.asm_simp_tac(@list.List([@metric.continuous_imp_borel_measurable_map()]))
  let t246 = @tactics.match_mp_tac(random_variable_borel_measurable_compose())
  let t248 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t246), t247)
  random_variable_continuous_map_compose_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ g : (Real) -> Real, random_variable(p, X) && continuous_map((euclideanreal, euclideanreal), g) → random_variable(p, (x : A) => g(X(x)))"), t248))
}

///|
let random_variable_continuous_map_compose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RANDOM_VARIABLE_CONTINUOUS_MAP_COMPOSE")

///|
/// `RANDOM_VARIABLE_CONTINUOUS_MAP_COMPOSE`
pub fn random_variable_continuous_map_compose() -> @kernel.Thm {
  random_variable_continuous_map_compose_c.get()
}

///|
/// RANDOM_VARIABLE_GT_SUFFICIENT
fn step_15() -> Unit raise {
  let t258 = @simp.asm_simp_tac(@list.List([]))
  let t259 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_compl_in_events()), t258)
  let t257 = @simp.asm_rewrite_tac(@list.List([]))
  let t256 = @class.asm_cases_tac(@term_syntax.parse_term("IN((y : A), prob_carrier((p : Prob_space[A])))"))
  let t255 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t260 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_diff(), @sets.in_elim_thm()])), t255), t256), t257), @calc_rat.real_arith_tac), t259])
  let t254 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (a : Real)} == DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) > a})"), fn(x251 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s252 = @tactics.subst1_tac(x251)
    fn(x253 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s252(x253)
    }
  })
  let t250 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t249 = @simp.rewrite_tac(@list.List([random_variable()]))
  let t261 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t249), t250), t254), t260)
  random_variable_gt_sufficient_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, (∀ a : Real, IN({(x : A) | IN(x, prob_carrier(p)) && X(x) > a}, prob_events(p))) → random_variable(p, X)"), t261))
}

///|
let random_variable_gt_sufficient_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RANDOM_VARIABLE_GT_SUFFICIENT")

///|
/// `RANDOM_VARIABLE_GT_SUFFICIENT`
pub fn random_variable_gt_sufficient() -> @kernel.Thm {
  random_variable_gt_sufficient_c.get()
}

///|
/// RV_LIMIT_GT_EQ
fn step_16() -> Unit raise {
  let t354 = @simp.rewrite_tac(@list.List([@real.real_lt_inv_eq()]))
  let t355 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < inv(real_of_num((j : Num)) + real_of_num(1)) → (a : Real) + inv(real_of_num(j) + real_of_num(1)) <= (L : Real) → L > a"))), t354), @calc_rat.real_arith_tac)
  let t353 = @simp.asm_rewrite_tac(@list.List([]))
  let t349 = @term_syntax.parse_term("(n : Num)")
  let t352 = @tactics.first_x_assum(fn(x351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x346 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s347 = @tactics.mp_tac(x346)
      fn(x348 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s347(x348)
      }
    })(((x350 : @kernel.Thm) => @bool.spec(t349, x350))(x351))
  })
  let t345 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t344 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t343 = @simp.rewrite_tac(@list.List([@metric.eventually_sequentially()]))
  let t342 = @simp.asm_simp_tac(@list.List([@metric.trivial_limit_sequentially()]))
  let t341 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (X : (Num, A) -> Real)(n, (y : A))"))
  let t356 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @realanalysis.reallim_lbound())), t341), t342), t343), t344), t345), @tactics.disch_tac), @tactics.beta_tac), t352), t353), @calc_rat.real_arith_tac), t355])
  let t340 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Real) + inv(real_of_num((j : Num)) + real_of_num(1)) <= (L : (A) -> Real)((y : A))"), fn(x337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s338 = @tactics.mp_tac(x337)
    fn(x339 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s338(x339)
    }
  })
  let t336 = @simp.asm_rewrite_tac(@list.List([]))
  let t334 = @simp.simp_tac(@list.List([]))
  let t333 = @simp.rewrite_tac(@list.List([@arith.le_refl()]))
  let t330 = @term_syntax.parse_term("(N : Num)")
  let t335 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x332 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s328 = @tactics.mp_tac(x327)
      fn(x329 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s328(x329)
      }
    })(((x331 : @kernel.Thm) => @bool.spec(t330, x331))(x332))
  }), t333), t334), @tactics.all_tac])
  let t326 = @tactics.subgoal_then(@term_syntax.parse_term("IN((y : A), prob_carrier((p : Prob_space[A])))"), fn(x323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s324 = @tactics.assume_tac(x323)
    fn(x325 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s324(x325)
    }
  })
  let t322 = @tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s320 = @tactics.assume_tac(x319)
    fn(x321 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s320(x321)
    }
  })
  let t357 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(t322)), t326), t335), t336), t340), t356)
  let t318 = @simp.asm_rewrite_tac(@list.List([]))
  let t314 = @term_syntax.parse_term("(n : Num)")
  let t317 = @tactics.remove_then("ev", fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x311 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s312 = @tactics.mp_tac(x311)
      fn(x313 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s312(x313)
      }
    })(((x315 : @kernel.Thm) => @bool.spec(t314, x315))(x316))
  })
  let t310 = @simp.asm_rewrite_tac(@list.List([]))
  let t309 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t307 = @term_syntax.parse_term("(N : Num)")
  let t308 = @tactics.map_every(fn(x304 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s305 = @tactics.exists_tac(x304)
    fn(x306 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s305(x306)
    }
  }, @list.List([@term_syntax.parse_term("(j : Num)"), t307]))
  let t303 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x300 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s301 = ((x299 : @kernel.Thm) => @tactics.label_tac("ev", x299))(x300)
    fn(x302 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s301(x302)
    }
  }))
  let t298 = @simp.asm_rewrite_tac(@list.List([]))
  let t294 = @term_syntax.parse_term("(L : (A) -> Real)((y : A)) - ((a : Real) + inv(real_of_num((j : Num)) + real_of_num(1)))")
  let t297 = @tactics.remove_then("lim", fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s292 = @tactics.mp_tac(x291)
      fn(x293 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s292(x293)
      }
    })(((x295 : @kernel.Thm) => @bool.spec(t294, x295))(x296))
  })
  let t288 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le(), @realax.real_of_num_add()]))
  let t289 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv2()), t288), @int.asm_arith_tac), @calc_rat.asm_real_arith_tac])
  let t290 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("inv(real_of_num((j : Num)) + real_of_num(1)) <= inv(real_of_num(j))"), fn(x285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s286 = @tactics.mp_tac(x285)
    fn(x287 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s286(x287)
    }
  }), t289), @tactics.all_tac])
  let t284 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (L : (A) -> Real)((y : A)) - ((a : Real) + inv(real_of_num((j : Num)) + real_of_num(1)))"), fn(x281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s282 = @tactics.assume_tac(x281)
    fn(x283 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s282(x283)
    }
  })
  let t280 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.real_arch_inv())])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t279 = @tactics.subgoal_then(@term_syntax.parse_term("∃ j : Num, !(j == 0) && real_of_num(0) < inv(real_of_num(j)) && inv(real_of_num(j)) < (L : (A) -> Real)((y : A)) - (a : Real)"), @tactics.strip_assume_tac)
  let t278 = @tactics.disch_then(fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s276 = ((x274 : @kernel.Thm) => @tactics.label_tac("lim", x274))(x275)
    fn(x277 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s276(x277)
    }
  })
  let t273 = @simp.rewrite_tac(@list.List([@realanalysis.reallim_sequentially()]))
  let t272 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t269 = @term_syntax.parse_term("(y : A)")
  let t358 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_assum(fn(x271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x266 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s267 = @tactics.mp_tac(x266)
      fn(x268 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s267(x268)
      }
    })(((x270 : @kernel.Thm) => @bool.ispec(t269, x270))(x271))
  })), @tactics.ants_tac), t272), t273), @tactics.beta_tac), t278), t279), t280), t284), t290), t297), t298), t303), t308), t309), @tactics.disch_tac), t310), t317), t318), @calc_rat.real_arith_tac), t357])
  let t265 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t264 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.unions_gspec(), @sets.inters_gspec(), @misc.in_from()]))
  let t263 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t262 = @simp.rewrite_tac(@list.List([@sets.extension()]))
  let t359 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t262), t263), t264), t265), @tactics.eq_tac), t358)
  rv_limit_gt_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (Num, A) -> Real, ∀ L : (A) -> Real, ∀ a : Real, (∀ x : A, IN(x, prob_carrier(p)) → op_minus_minus_minus_gt((n : Num) => X(n, x), L(x), sequentially)) → {(x : A) | IN(x, prob_carrier(p)) && L(x) > a} == UNIONS({INTERS({{(x : A) | IN(x, prob_carrier(p)) && X((n : Num), x) >= a + inv(real_of_num(j) + real_of_num(1))} | IN(n, from(N))}) | j : Num, N : Num | true})"), t359))
}

///|
let rv_limit_gt_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RV_LIMIT_GT_EQ")

///|
/// `RV_LIMIT_GT_EQ`
pub fn rv_limit_gt_eq() -> @kernel.Thm {
  rv_limit_gt_eq_c.get()
}

///|
/// RANDOM_VARIABLE_LIMIT
fn step_17() -> Unit raise {
  let t395 = @simp.rewrite_tac(@list.List([]))
  let t394 = @tactics.exists_tac(@term_syntax.parse_term("((j : Num), (N : Num))"))
  let t393 = @simp.asm_rewrite_tac(@list.List([]))
  let t392 = @tactics.repeat_tac(@tactics.strip_tac)
  let t396 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.in_image(), @sets.in_univ()])), t392), t393), t394), t395)
  let t391 = @simp.rewrite_tac(@list.List([@card.num_countable()]))
  let t390 = @tactics.match_mp_tac(@card.countable_cross())
  let t389 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.cross_univ())]))
  let t397 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@card.countable_image()), t389), t390), t391), t396])
  let t388 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE(GABS((f : ((Num, Num), A) -> Bool) => ∀ j : Num, ∀ N : Num, GEQ(f((j, N)), INTERS({{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (Num, A) -> Real)((n : Num), x) >= (a : Real) + inv(real_of_num(j) + real_of_num(1))} | IN(n, from(N))}))), UNIV)"))
  let t398 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@card.countable_subset()), t388), @tactics.conj_tac), t397)
  let t384 = @simp.rewrite_tac(@list.List([@arith.le_refl()]))
  let t382 = @term_syntax.parse_term("(N : Num)")
  let t383 = @tactics.map_every(fn(x379 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s380 = @tactics.exists_tac(x379)
    fn(x381 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s380(x381)
    }
  }, @list.List([@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (Num, A) -> Real)((N : Num), x) >= (a : Real) + inv(real_of_num((j : Num)) + real_of_num(1))}"), t382]))
  let t385 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty()), @sets.in_elim_thm(), @misc.in_from()])), t383), t384)
  let t376 = @meson.asm_meson_tac(@list.List([]))
  let t375 = @simp.asm_rewrite_tac(@list.List([]))
  let t374 = @tactics.repeat_tac(@tactics.strip_tac)
  let t377 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.in_image(), @sets.in_univ()])), t374), t375), t376)
  let t373 = @simp.rewrite_tac(@list.List([@card.num_countable()]))
  let t378 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@card.countable_image()), t373), t377])
  let t372 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((n : Num) => {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (Num, A) -> Real)(n, x) >= (a : Real) + inv(real_of_num((j : Num)) + real_of_num(1))}, UNIV)"))
  let t386 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@card.countable_subset()), t372), @tactics.conj_tac), t378)
  let t371 = @simp.asm_rewrite_tac(@list.List([]))
  let t370 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t369 = @tactics.match_mp_tac(rv_preimage_ge())
  let t368 = @tactics.repeat_tac(@tactics.strip_tac)
  let t387 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_gspec(), @misc.in_from()])), t368), t369), t370), t371), t386, t385])
  let t367 = @tactics.repeat_tac(@tactics.conj_tac)
  let t366 = @tactics.match_mp_tac(@probability_measure.prob_countable_inters_in_events())
  let t365 = @simp.asm_rewrite_tac(@list.List([]))
  let t364 = @tactics.repeat_tac(@tactics.strip_tac)
  let t399 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()])), t364), t365), t366), t367), t387), t398])
  let t363 = @tactics.match_mp_tac(@probability_measure.prob_countable_union_in_events())
  let t362 = @simp.asm_simp_tac(@list.List([rv_limit_gt_eq()]))
  let t361 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t360 = @tactics.match_mp_tac(random_variable_gt_sufficient())
  let t400 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t360), t361), t362), t363), @tactics.conj_tac), t399)
  random_variable_limit_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (Num, A) -> Real, ∀ L : (A) -> Real, (∀ n : Num, random_variable(p, X(n))) && (∀ x : A, IN(x, prob_carrier(p)) → op_minus_minus_minus_gt((n : Num) => X(n, x), L(x), sequentially)) → random_variable(p, L)"), t400))
}

///|
let random_variable_limit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RANDOM_VARIABLE_LIMIT")

///|
/// `RANDOM_VARIABLE_LIMIT`
pub fn random_variable_limit() -> @kernel.Thm {
  random_variable_limit_c.get()
}

///|
/// RANDOM_VARIABLE_NEG
fn step_18() -> Unit raise {
  let t408 = @simp.rewrite_tac(@list.List([@metric.continuous_map_id()]))
  let t407 = @tactics.match_mp_tac(@metric.continuous_map_real_neg())
  let t406 = @simp.asm_rewrite_tac(@list.List([]))
  let t405 = @tactics.disch_then(@tactics.match_mp_tac)
  let t404 = @simp.rewrite_tac(@list.List([]))
  let t401 = @term_syntax.parse_term("(y : Real) => -y")
  let t402 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t403 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t402, t401]), random_variable_continuous_map_compose()))
  let t409 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t403), t404), t405), t406), t407), t408)
  random_variable_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, random_variable(p, X) → random_variable(p, (x : A) => -X(x))"), t409))
}

///|
let random_variable_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RANDOM_VARIABLE_NEG")

///|
/// `RANDOM_VARIABLE_NEG`
pub fn random_variable_neg() -> @kernel.Thm {
  random_variable_neg_c.get()
}

///|
/// RANDOM_VARIABLE_SCALE
fn step_19() -> Unit raise {
  let t417 = @simp.rewrite_tac(@list.List([@metric.continuous_map_id()]))
  let t416 = @tactics.match_mp_tac(@metric.continuous_map_real_lmul())
  let t415 = @simp.asm_rewrite_tac(@list.List([]))
  let t414 = @tactics.disch_then(@tactics.match_mp_tac)
  let t413 = @simp.rewrite_tac(@list.List([]))
  let t410 = @term_syntax.parse_term("(y : Real) => (c : Real) * y")
  let t411 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t412 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t411, t410]), random_variable_continuous_map_compose()))
  let t418 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t412), t413), t414), t415), t416), t417)
  random_variable_scale_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ c : Real, random_variable(p, X) && real_of_num(0) < c → random_variable(p, (x : A) => c * X(x))"), t418))
}

///|
let random_variable_scale_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RANDOM_VARIABLE_SCALE")

///|
/// `RANDOM_VARIABLE_SCALE`
pub fn random_variable_scale() -> @kernel.Thm {
  random_variable_scale_c.get()
}

///|
/// PROB_INDEXED_UNION_IN_EVENTS
fn step_20() -> Unit raise {
  let t422 = @simp.rewrite_tac(@list.List([@card.num_countable()]))
  let t421 = @tactics.match_mp_tac(@card.countable_image())
  let t423 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.simple_image()])), t421), t422)
  let t420 = @meson.asm_meson_tac(@list.List([]))
  let t424 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.in_univ()])), t420), t423])
  let t419 = @tactics.match_mp_tac(@probability_measure.prob_countable_union_in_events())
  let t425 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t419), @tactics.conj_tac), t424)
  prob_indexed_union_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, (∀ n : Num, IN(A(n), prob_events(p))) → IN(UNIONS({A((n : Num)) | IN(n, UNIV)}), prob_events(p))"), t425))
}

///|
let prob_indexed_union_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_INDEXED_UNION_IN_EVENTS")

///|
/// `PROB_INDEXED_UNION_IN_EVENTS`
pub fn prob_indexed_union_in_events() -> @kernel.Thm {
  prob_indexed_union_in_events_c.get()
}

///|
/// PROB_INDEXED_INTER_IN_EVENTS
fn step_21() -> Unit raise {
  let t431 = @meson.meson_tac(@list.List([]))
  let t432 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.not_in_empty(), @sets.in_univ()])), t431)
  let t430 = @simp.rewrite_tac(@list.List([@card.num_countable()]))
  let t429 = @tactics.match_mp_tac(@card.countable_image())
  let t433 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.simple_image()])), t429), t430)
  let t428 = @meson.asm_meson_tac(@list.List([]))
  let t434 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.in_univ()])), t428), t433, t432])
  let t427 = @tactics.repeat_tac(@tactics.conj_tac)
  let t426 = @tactics.match_mp_tac(@probability_measure.prob_countable_inters_in_events())
  let t435 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t426), t427), t434)
  prob_indexed_inter_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, (∀ n : Num, IN(A(n), prob_events(p))) → IN(INTERS({A((n : Num)) | IN(n, UNIV)}), prob_events(p))"), t435))
}

///|
let prob_indexed_inter_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_INDEXED_INTER_IN_EVENTS")

///|
/// `PROB_INDEXED_INTER_IN_EVENTS`
pub fn prob_indexed_inter_in_events() -> @kernel.Thm {
  prob_indexed_inter_in_events_c.get()
}

///|
/// PROB_FINITE_INDEXED_UNION_IN_EVENTS
fn step_22() -> Unit raise {
  let t446 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t447 = @tactics.then_tac(@tactics.match_mp_tac(@sets.finite_image()), t446)
  let t443 = @simp.gen_rewrite_rule(fn(x442 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x442
  }, @list.List([@iterate.in_numseg()]))
  let t445 = @tactics.first_x_assum(fn(x444 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s440 = @tactics.mp_tac(x439)
      fn(x441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s440(x441)
      }
    })(t443(x444))
  })
  let t438 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t437 = @tactics.repeat_tac(@tactics.strip_tac)
  let t448 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()])), t437), t438), t445), @int.arith_tac), t447])
  let t436 = @tactics.match_mp_tac(@probability_measure.prob_finite_union_in_events())
  let t449 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t436), @tactics.conj_tac), t448)
  prob_finite_indexed_union_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, ∀ n : Num, (∀ i : Num, i <= n → IN(A(i), prob_events(p))) → IN(UNIONS(IMAGE(A, op_dot_dot(0, n))), prob_events(p))"), t449))
}

///|
let prob_finite_indexed_union_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_FINITE_INDEXED_UNION_IN_EVENTS")

///|
/// `PROB_FINITE_INDEXED_UNION_IN_EVENTS`
pub fn prob_finite_indexed_union_in_events() -> @kernel.Thm {
  prob_finite_indexed_union_in_events_c.get()
}

///|
/// PROB_FINITE_SUBADDITIVE
fn step_23() -> Unit raise {
  let t466 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t465 = @tactics.repeat_tac(@tactics.strip_tac)
  let t464 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t467 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= (c : Real) → (a : Real) + b <= c + a"))), t464), t465), t466), @int.asm_arith_tac)
  let t459 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t460 = @tactics.then_tac(@tactics.match_mp_tac(@sets.finite_image()), t459)
  let t458 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t457 = @tactics.repeat_tac(@tactics.strip_tac)
  let t461 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image(), @iterate.in_numseg()])), t457), t458), @int.asm_arith_tac), t460])
  let t462 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_finite_union_in_events()), @tactics.conj_tac), t461)
  let t463 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @int.arith_tac), t462])
  let t468 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_subadditive()), @tactics.conj_tac), t463), t467])
  let t456 = @tactics.exists_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), (A : (Num, A) -> Bool)(SUC((n : Num)))) + prob(p, UNIONS(IMAGE(A, op_dot_dot(0, n))))"))
  let t455 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t454 = @tactics.try_tac(@tactics.beta_tac)
  let t453 = @simp.rewrite_tac(@list.List([@sets.image_clauses(), @sets.unions_insert()]))
  let t452 = @simp.rewrite_tac(@list.List([@iterate.numseg_clauses(), @int.arith_rule(@term_syntax.parse_term("0 <= SUC((n : Num))"))]))
  let t469 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.rewrite_tac(@list.List([@iterate.sum_clauses_numseg(), @int.arith_rule(@term_syntax.parse_term("0 <= SUC((n : Num))"))]))), t452), t453), t454), t455), t456), @tactics.conj_tac), t468)
  let t451 = @tactics.try_tac(@tactics.beta_tac)
  let t450 = @simp.rewrite_tac(@list.List([@iterate.sum_sing(), @sets.union_empty()]))
  let t470 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.image_clauses(), @sets.unions_insert(), @sets.unions_0()])), t450), t451), @tactics.disch_tac), @calc_rat.real_arith_tac), t469])
  let t471 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t470)
  prob_finite_subadditive_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, ∀ n : Num, (∀ i : Num, i <= n → IN(A(i), prob_events(p))) → prob(p, UNIONS(IMAGE(A, op_dot_dot(0, n)))) <= sum(op_dot_dot(0, n), (i : Num) => prob(p, A(i)))"), t471))
}

///|
let prob_finite_subadditive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_FINITE_SUBADDITIVE")

///|
/// `PROB_FINITE_SUBADDITIVE`
pub fn prob_finite_subadditive() -> @kernel.Thm {
  prob_finite_subadditive_c.get()
}

///|
/// INCREASING_MONO
fn step_24() -> Unit raise {
  let t474 = @meson.asm_meson_tac(@list.List([]))
  let t473 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac])
  let t475 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @tactics.conj_tac), t473), t474])
  let t472 = @tactics.exists_tac(@term_syntax.parse_term("(A : (Num, A) -> Bool)((n : Num))"))
  let t476 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.subset_trans()), t472), @tactics.conj_tac), t475)
  let t477 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.subset_refl()])), t476])
  let t478 = @tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == SUC((n : Num))"))), t477)
  let t479 = @list.List([@simp.simp_tac(@list.List([@arith.le(), @sets.subset_refl()])), t478])
  let t480 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t479)
  increasing_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Num, A) -> Bool, ∀ m : Num, ∀ n : Num, (∀ k : Num, SUBSET(A(k), A(SUC(k)))) && m <= n → SUBSET(A(m), A(n))"), t480))
}

///|
let increasing_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INCREASING_MONO")

///|
/// `INCREASING_MONO`
pub fn increasing_mono() -> @kernel.Thm {
  increasing_mono_c.get()
}

///|
/// INCREASING_UNION_DECOMP
fn step_25() -> Unit raise {
  let t502 = @simp.asm_rewrite_tac(@list.List([]))
  let t501 = @tactics.exists_tac(@term_syntax.parse_term("SUC((n : Num))"))
  let t500 = @simp.rewrite_tac(@list.List([@sets.in_diff()]))
  let t503 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x497 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s498 = @tactics.mp_tac(x497)
    fn(x499 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s498(x499)
    }
  })), t500), @tactics.strip_tac), t501), t502)
  let t496 = @simp.asm_rewrite_tac(@list.List([]))
  let t504 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t496), t503])
  let t505 = @tactics.thenl(@tactics.disch_then(@tactics.disj_cases_tac), t504)
  let t491 = @simp.asm_rewrite_tac(@list.List([]))
  let t490 = @simp.rewrite_tac(@list.List([@sets.in_diff()]))
  let t492 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))), t490), t491)
  let t489 = @simp.asm_rewrite_tac(@list.List([]))
  let t493 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t489), t492])
  let t494 = @tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (A : (Num, A) -> Bool)((n : Num)))"))), t493)
  let t488 = @simp.asm_rewrite_tac(@list.List([]))
  let t495 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.disj1_tac), t488), t494])
  let t486 = @term_syntax.parse_term("(n : Num)")
  let t487 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t486)
  let t506 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x483 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s484 = @tactics.mp_tac(x483)
    fn(x485 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s484(x485)
    }
  })), t487), @nums.induct_tac), t495), t505])
  let t482 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t481 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_union(), @sets.unions_gspec(), @sets.in_elim_thm(), @sets.in_univ()]))
  let t507 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t481), t482), @tactics.eq_tac), t506)
  increasing_union_decomp_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Num, A) -> Bool, (∀ n : Num, SUBSET(A(n), A(SUC(n)))) → UNIONS({A((n : Num)) | IN(n, UNIV)}) == UNION(A(0), UNIONS({DIFF(A(SUC((n : Num))), A(n)) | IN(n, UNIV)}))"), t507))
}

///|
let increasing_union_decomp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INCREASING_UNION_DECOMP")

///|
/// `INCREASING_UNION_DECOMP`
pub fn increasing_union_decomp() -> @kernel.Thm {
  increasing_union_decomp_c.get()
}

///|
/// INCREASING_A0_DISJOINT_DIFFS
fn step_26() -> Unit raise {
  let t520 = @meson.asm_meson_tac(@list.List([]))
  let t521 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.subset()]))), t520)
  let t518 = @simp.rewrite_tac(@list.List([@arith.le_0()]))
  let t519 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t518])
  let t522 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(increasing_mono()), @tactics.conj_tac), t519), t521])
  let t517 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((A : (Num, A) -> Bool)(0), A((n : Num)))"), fn(x514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s515 = @tactics.assume_tac(x514)
    fn(x516 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s515(x516)
    }
  })
  let t513 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t512 = @simp.rewrite_tac(@list.List([@class.not_exists_thm(), @class.de_morgan_thm()]))
  let t511 = @simp.asm_rewrite_tac(@list.List([]))
  let t510 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (A : (Num, A) -> Bool)(0))"))
  let t509 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t508 = @simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.not_in_empty(), @sets.unions_gspec(), @sets.in_elim_thm(), @sets.in_univ(), @sets.in_diff()]))
  let t523 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t508), t509), t510), t511), t512), t513), @tactics.disj2_tac), t517), t522)
  increasing_a0_disjoint_diffs_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Num, A) -> Bool, (∀ n : Num, SUBSET(A(n), A(SUC(n)))) → DISJOINT(A(0), UNIONS({DIFF(A(SUC((n : Num))), A(n)) | IN(n, UNIV)}))"), t523))
}

///|
let increasing_a0_disjoint_diffs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INCREASING_A0_DISJOINT_DIFFS")

///|
/// `INCREASING_A0_DISJOINT_DIFFS`
pub fn increasing_a0_disjoint_diffs() -> @kernel.Thm {
  increasing_a0_disjoint_diffs_c.get()
}

///|
/// PROB_CONTINUITY_FROM_BELOW
fn step_27() -> Unit raise {
  let t635 = @simp.asm_rewrite_tac(@list.List([]))
  let t634 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - (a : Real) - (b : Real) == x - (a + b)"))]))
  let t633 = @tactics.first_assum(fn(x632 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s626 = @tactics.subst1_tac(x625)
      fn(x627 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s626(x627)
      }
    })(((x631 : @kernel.Thm) => @lib.check(fn(x630 : @kernel.Thm) -> Bool {
      (fn(x628 : @kernel.Term) -> Bool {
        @basics.is_eq(x628)
      })((fn(x629 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x629)
      })(x630))
    }, x631))(x632))
  })
  let t624 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t620 = @term_syntax.parse_term("(m : Num)")
  let t623 = @tactics.first_x_assum(fn(x622 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x617 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s618 = @tactics.mp_tac(x617)
      fn(x619 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s618(x619)
      }
    })(((x621 : @kernel.Thm) => @bool.spec(t620, x621))(x622))
  })
  let t616 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - 1")), @int.asm_arith_tac), @tactics.all_tac])
  let t614 = @tactics.choose_then(@tactics.strip_assume_tac)
  let t615 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, (n : Num) == SUC(m) && (N0 : Num) <= m"), t614)
  let t613 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t612 = @tactics.exists_tac(@term_syntax.parse_term("SUC((N0 : Num))"))
  let t609 = @term_syntax.parse_term("(N0 : Num)")
  let t611 = @tactics.disch_then((x610 : @kernel.Thm) => @tactics.x_choose_tac(t609, x610))
  let t608 = @simp.asm_rewrite_tac(@list.List([]))
  let t604 = @term_syntax.parse_term("(e : Real)")
  let t607 = @tactics.disch_then(fn(x606 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x601 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s602 = @tactics.mp_tac(x601)
      fn(x603 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s602(x603)
      }
    })(((x605 : @kernel.Thm) => @bool.spec(t604, x605))(x606))
  })
  let t600 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums(), @misc.from_0(), @sets.inter_univ(), @realanalysis.reallim_sequentially()]))
  let t599 = @simp.asm_rewrite_tac(@list.List([]))
  let t597 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t598 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t597]), @probability_measure.prob_countably_additive()))
  let t596 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t595 = @simp.rewrite_tac(@list.List([@realanalysis.reallim_sequentially()]))
  let t592 = @simp.rewrite_tac(@list.List([@arith.add1(), @iterate.sum_diffs_alt(), @arith.le_0()]))
  let t591 = @simp.asm_rewrite_tac(@list.List([]))
  let t590 = @tactics.match_mp_tac(@probability_measure.prob_diff_subset())
  let t589 = @simp.rewrite_tac(@list.List([]))
  let t593 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("B")), t589), t590), t591), t592])
  let t594 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(n)) == prob(p, (A : (Num, A) -> Bool)(SUC(n))) - prob(p, A(n))"), fn(x587 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x587
    @simp.rewrite_tac(@list.List([th]))
  })), t593), @tactics.all_tac])
  let t586 = @tactics.subgoal_then(@term_syntax.parse_term("∀ N : Num, sum(op_dot_dot(0, N), (n : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(n))) == prob(p, (A : (Num, A) -> Bool)(SUC(N))) - prob(p, A(0))"), fn(x583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s584 = @tactics.assume_tac(x583)
    fn(x585 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s584(x585)
    }
  })
  let t581 = @simp.asm_rewrite_tac(@list.List([]))
  let t580 = @tactics.match_mp_tac(increasing_a0_disjoint_diffs())
  let t579 = @simp.rewrite_tac(@list.List([]))
  let t578 = @simp.expand_tac("B")
  let t577 = @simp.asm_rewrite_tac(@list.List([]))
  let t576 = @tactics.match_mp_tac(@probability_measure.prob_additive())
  let t574 = @simp.asm_rewrite_tac(@list.List([]))
  let t573 = @tactics.match_mp_tac(increasing_union_decomp())
  let t572 = @simp.rewrite_tac(@list.List([]))
  let t575 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("B"), t572), t573), t574), @tactics.all_tac])
  let t582 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("UNIONS({(A : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == UNION(A(0), UNIONS({(B : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))"), fn(x569 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s570 = @tactics.subst1_tac(x569)
    fn(x571 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s570(x571)
    }
  }), t575), t576), t577), t578), t579), t580), t581), @tactics.all_tac])
  let t568 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), UNIONS({(A : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})) == prob(p, A(0)) + prob(p, UNIONS({(B : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))"), fn(x565 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s566 = @tactics.assume_tac(x565)
    fn(x567 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s566(x567)
    }
  })
  let t563 = @simp.asm_rewrite_tac(@list.List([]))
  let t564 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_indexed_union_in_events()), t563), @tactics.all_tac])
  let t562 = @tactics.subgoal_then(@term_syntax.parse_term("IN(UNIONS({(B : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}), prob_events((p : Prob_space[A])))"), fn(x559 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s560 = @tactics.assume_tac(x559)
    fn(x561 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s560(x561)
    }
  })
  let t553 = @meson.meson_tac(@list.List([]))
  let t554 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset()])), t553)
  let t552 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac])
  let t555 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(increasing_mono()), @tactics.conj_tac), t552), t554])
  let t556 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET((A : (Num, A) -> Bool)(SUC((j : Num))), A((i : Num)))"), fn(x549 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s550 = @tactics.mp_tac(x549)
    fn(x551 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s550(x551)
    }
  }), t555)
  let t546 = @meson.meson_tac(@list.List([]))
  let t547 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset()])), t546)
  let t545 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac])
  let t548 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(increasing_mono()), @tactics.conj_tac), t545), t547])
  let t557 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET((A : (Num, A) -> Bool)(SUC((i : Num))), A((j : Num)))"), fn(x542 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s543 = @tactics.mp_tac(x542)
    fn(x544 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s543(x544)
    }
  }), t548), t556])
  let t541 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (j : Num)"))
  let t540 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t539 = @simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.not_in_empty(), @sets.in_diff()]))
  let t538 = @tactics.repeat_tac(@tactics.gen_tac)
  let t537 = @simp.rewrite_tac(@list.List([]))
  let t558 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("B"), t537), t538), @tactics.disch_tac), t539), t540), t541), t557), @tactics.all_tac])
  let t536 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, !(i == j) → DISJOINT((B : (Num, A) -> Bool)(i), B(j))"), fn(x533 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s534 = @tactics.assume_tac(x533)
    fn(x535 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s534(x535)
    }
  })
  let t531 = @simp.asm_rewrite_tac(@list.List([]))
  let t530 = @tactics.match_mp_tac(@probability_measure.prob_diff_in_events())
  let t529 = @simp.rewrite_tac(@list.List([]))
  let t532 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("B")), t529), t530), t531), @tactics.all_tac])
  let t528 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN((B : (Num, A) -> Bool)(n), prob_events((p : Prob_space[A])))"), fn(x525 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s526 = @tactics.assume_tac(x525)
    fn(x527 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s526(x527)
    }
  })
  let t524 = @simp.abbrev_tac(@term_syntax.parse_term("(B : (Num, A) -> Bool) == ((n : Num) => DIFF((A : (Num, A) -> Bool)(SUC(n)), A(n)))"))
  let t636 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t524), t528), t532), t536), t558), t562), t564), t568), t582), t586), t594), t595), t596), @tactics.disch_tac), t598), t599), t600), t607), t608), t611), t612), t613), @tactics.disch_tac), t615), t616), t623), @tactics.ants_tac), t624), t633), t634), t635)
  prob_continuity_from_below_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, (∀ n : Num, IN(A(n), prob_events(p))) && (∀ n : Num, SUBSET(A(n), A(SUC(n)))) → op_minus_minus_minus_gt((n : Num) => prob(p, A(n)), prob(p, UNIONS({A((n : Num)) | IN(n, UNIV)})), sequentially)"), t636))
}

///|
let prob_continuity_from_below_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_CONTINUITY_FROM_BELOW")

///|
/// `PROB_CONTINUITY_FROM_BELOW`
pub fn prob_continuity_from_below() -> @kernel.Thm {
  prob_continuity_from_below_c.get()
}

///|
/// PROB_CONTINUITY_FROM_ABOVE
fn step_28() -> Unit raise {
  let t774 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (x : Real) - (a - (y : Real)) == -(x - y)")), @calc_int.real_abs_neg()]))
  let t773 = @simp.asm_rewrite_tac(@list.List([]))
  let t769 = @term_syntax.parse_term("(n : Num)")
  let t772 = @tactics.first_x_assum(fn(x771 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x766 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s767 = @tactics.mp_tac(x766)
      fn(x768 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s767(x768)
      }
    })(((x770 : @kernel.Thm) => @bool.spec(t769, x770))(x771))
  })
  let t765 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t764 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t761 = @term_syntax.parse_term("(N : Num)")
  let t763 = @tactics.disch_then((x762 : @kernel.Thm) => @tactics.x_choose_tac(t761, x762))
  let t760 = @simp.asm_rewrite_tac(@list.List([]))
  let t756 = @term_syntax.parse_term("(e : Real)")
  let t759 = @tactics.disch_then(fn(x758 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x753 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s754 = @tactics.mp_tac(x753)
      fn(x755 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s754(x755)
      }
    })(((x757 : @kernel.Thm) => @bool.spec(t756, x757))(x758))
  })
  let t752 = @simp.rewrite_tac(@list.List([@realanalysis.reallim_sequentially()]))
  let t751 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t749 = @term_syntax.parse_term("(C : (Num, A) -> Bool)")
  let t750 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t749]), prob_continuity_from_below()))
  let t748 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t747 = @simp.rewrite_tac(@list.List([@realanalysis.reallim_sequentially()]))
  let t743 = @simp.asm_rewrite_tac(@list.List([]))
  let t744 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_diff_subset()), t743)
  let t738 = @simp.asm_rewrite_tac(@list.List([]))
  let t739 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_diff()])), t738)
  let t737 = @simp.rewrite_tac(@list.List([]))
  let t740 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(m : Num)")), t737), t739])
  let t736 = @tactics.exists_tac(@term_syntax.parse_term("DIFF((A : (Num, A) -> Bool)(0), A((m : Num)))"))
  let t735 = @tactics.first_x_assum(fn(x733 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x733
    @tactics.subst_all_tac(th)
  })
  let t731 = @tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x725 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s726 = @tactics.assume_tac(x725)
    fn(x727 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s726(x727)
    }
  }), fn(x728 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s729 = @tactics.assume_tac(x728)
    fn(x730 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s729(x730)
    }
  })
  let t732 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(S : (A) -> Bool)"))(t731))
  let t724 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t722 = @simp.gen_rewrite_rule(fn(x721 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x721
  }, @list.List([@class.not_forall_thm()]))
  let t741 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x723 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x718 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s719 = @tactics.mp_tac(x718)
      fn(x720 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s719(x720)
      }
    })(t722(x723))
  })), t724), t732), t735), t736), @tactics.conj_tac), t740)
  let t716 = @simp.asm_rewrite_tac(@list.List([]))
  let t715 = @simp.rewrite_tac(@list.List([]))
  let t717 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(m : Num)")), t715), t716])
  let t714 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t713 = @tactics.exists_tac(@term_syntax.parse_term("(A : (Num, A) -> Bool)((m : Num))"))
  let t712 = @simp.rewrite_tac(@list.List([@class.not_forall_thm()]))
  let t711 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t710 = @simp.rewrite_tac(@list.List([@sets.in_diff()]))
  let t709 = @tactics.first_x_assum(fn(x706 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s707 = @tactics.subst_all_tac(x706)
    fn(x708 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s707(x708)
    }
  })
  let t705 = @tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x699 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s700 = @tactics.assume_tac(x699)
    fn(x701 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s700(x701)
    }
  }), fn(x702 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s703 = @tactics.mp_tac(x702)
    fn(x704 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s703(x704)
    }
  })
  let t742 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(S : (A) -> Bool)"))(t705)), t709), t710), @tactics.strip_tac), @tactics.conj_tac), t711), t712), t713), t714), @tactics.conj_tac), t717), t741])
  let t698 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_diff(), @sets.in_inters(), @sets.in_elim_thm(), @sets.in_univ()]))
  let t697 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t696 = @simp.rewrite_tac(@list.List([@sets.extension()]))
  let t695 = @simp.rewrite_tac(@list.List([]))
  let t745 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("C"), t695), t696), t697), t698), @tactics.eq_tac), t742), t744])
  let t746 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("UNIONS({(C : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == DIFF((A : (Num, A) -> Bool)(0), INTERS({A((n : Num)) | IN(n, UNIV)}))"), fn(x692 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s693 = @tactics.subst1_tac(x692)
    fn(x694 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s693(x694)
    }
  }), t745), @tactics.all_tac])
  let t691 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), UNIONS({(C : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})) == prob(p, (A : (Num, A) -> Bool)(0)) - prob(p, INTERS({A((n : Num)) | IN(n, UNIV)}))"), fn(x688 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s689 = @tactics.assume_tac(x688)
    fn(x690 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s689(x690)
    }
  })
  let t686 = @simp.asm_rewrite_tac(@list.List([]))
  let t685 = @tactics.match_mp_tac(@probability_measure.prob_diff_subset())
  let t684 = @simp.rewrite_tac(@list.List([]))
  let t687 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("C")), t684), t685), t686), @tactics.all_tac])
  let t683 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, prob((p : Prob_space[A]), (C : (Num, A) -> Bool)(n)) == prob(p, (A : (Num, A) -> Bool)(0)) - prob(p, A(n))"), fn(x680 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s681 = @tactics.assume_tac(x680)
    fn(x682 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s681(x682)
    }
  })
  let t678 = @simp.asm_rewrite_tac(@list.List([]))
  let t679 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_indexed_inter_in_events()), t678), @tactics.all_tac])
  let t677 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTERS({(A : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}), prob_events((p : Prob_space[A])))"), fn(x674 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s675 = @tactics.assume_tac(x674)
    fn(x676 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s675(x676)
    }
  })
  let t671 = @simp.simp_tac(@list.List([]))
  let t670 = @simp.rewrite_tac(@list.List([]))
  let t672 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t670), t671])
  let t666 = @term_syntax.parse_term("(A : (Num, A) -> Bool)(0)")
  let t669 = @tactics.first_x_assum(fn(x668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x663 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s664 = @tactics.mp_tac(x663)
      fn(x665 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s664(x665)
      }
    })(((x667 : @kernel.Thm) => @bool.spec(t666, x667))(x668))
  })
  let t673 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_inters(), @sets.in_elim_thm(), @sets.in_univ()])), @tactics.gen_tac), @tactics.disch_tac), t669), @tactics.ants_tac), t672), @tactics.all_tac])
  let t662 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(INTERS({(A : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}), A(0))"), fn(x659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s660 = @tactics.assume_tac(x659)
    fn(x661 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s660(x661)
    }
  })
  let t657 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t656 = @simp.rewrite_tac(@list.List([]))
  let t658 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("C")), t656), t657), @tactics.all_tac])
  let t655 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, SUBSET((C : (Num, A) -> Bool)(n), C(SUC(n)))"), fn(x652 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s653 = @tactics.assume_tac(x652)
    fn(x654 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s653(x654)
    }
  })
  let t650 = @simp.asm_rewrite_tac(@list.List([]))
  let t649 = @tactics.match_mp_tac(@probability_measure.prob_diff_in_events())
  let t648 = @simp.rewrite_tac(@list.List([]))
  let t651 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("C")), t648), t649), t650), @tactics.all_tac])
  let t647 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN((C : (Num, A) -> Bool)(n), prob_events((p : Prob_space[A])))"), fn(x644 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s645 = @tactics.assume_tac(x644)
    fn(x646 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s645(x646)
    }
  })
  let t642 = @meson.asm_meson_tac(@list.List([@sets.subset_trans()]))
  let t643 = @list.List([@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@sets.subset_refl()]))), t642), @tactics.all_tac])
  let t641 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, SUBSET((A : (Num, A) -> Bool)(n), A(0))"), fn(x638 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s639 = @tactics.assume_tac(x638)
    fn(x640 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s639(x640)
    }
  })
  let t637 = @simp.abbrev_tac(@term_syntax.parse_term("(C : (Num, A) -> Bool) == ((n : Num) => DIFF((A : (Num, A) -> Bool)(0), A(n)))"))
  let t775 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t637), t641), t643), t647), t651), t655), t658), t662), t673), t677), t679), t683), t687), t691), t746), t747), t748), @tactics.disch_tac), t750), @tactics.ants_tac), t751), t752), t759), t760), t763), t764), t765), @tactics.disch_tac), t772), t773), t774)
  prob_continuity_from_above_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, (∀ n : Num, IN(A(n), prob_events(p))) && (∀ n : Num, SUBSET(A(SUC(n)), A(n))) → op_minus_minus_minus_gt((n : Num) => prob(p, A(n)), prob(p, INTERS({A((n : Num)) | IN(n, UNIV)})), sequentially)"), t775))
}

///|
let prob_continuity_from_above_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_CONTINUITY_FROM_ABOVE")

///|
/// `PROB_CONTINUITY_FROM_ABOVE`
pub fn prob_continuity_from_above() -> @kernel.Thm {
  prob_continuity_from_above_c.get()
}

///|
/// distribution
fn step_29() -> Unit raise {
  distribution_c.set(@pair.new_definition(@term_syntax.parse_term("(distribution : (Prob_space[A], (A) -> Real, (Real) -> Bool) -> Real)((p : Prob_space[A]), (X : (A) -> Real), (b : (Real) -> Bool)) == prob(p, {(x : A) | IN(x, prob_carrier(p)) && IN(X(x), b)})")))
}

///|
let distribution_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("distribution")

///|
/// `distribution`
pub fn distribution() -> @kernel.Thm {
  distribution_c.get()
}

///|
/// DISTRIBUTION_IN_EVENTS
fn step_30() -> Unit raise {
  let t780 = @simp.asm_rewrite_tac(@list.List([]))
  let t779 = @tactics.first_assum(fn(x776 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x776
    let t778 = @simp.rewrite_rule(@list.List([random_variable_preimage_borel_in()]))(th)
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(b : (Real) -> Bool)"), t778))
  })
  let t781 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t779), t780)
  distribution_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ b : (Real) -> Bool, random_variable(p, X) && borel_in(euclideanreal, b) → IN({(x : A) | IN(x, prob_carrier(p)) && IN(X(x), b)}, prob_events(p))"), t781))
}

///|
let distribution_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DISTRIBUTION_IN_EVENTS")

///|
/// `DISTRIBUTION_IN_EVENTS`
pub fn distribution_in_events() -> @kernel.Thm {
  distribution_in_events_c.get()
}

///|
/// DISTRIBUTION_POS
fn step_31() -> Unit raise {
  let t785 = @simp.asm_rewrite_tac(@list.List([]))
  let t784 = @tactics.match_mp_tac(distribution_in_events())
  let t783 = @tactics.match_mp_tac(@probability_measure.prob_positive())
  let t782 = @simp.rewrite_tac(@list.List([distribution()]))
  let t786 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t782), t783), t784), t785)
  distribution_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ b : (Real) -> Bool, random_variable(p, X) && borel_in(euclideanreal, b) → real_of_num(0) <= distribution(p, X, b)"), t786))
}

///|
let distribution_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DISTRIBUTION_POS")

///|
/// `DISTRIBUTION_POS`
pub fn distribution_pos() -> @kernel.Thm {
  distribution_pos_c.get()
}

///|
/// DISTRIBUTION_LE_1
fn step_32() -> Unit raise {
  let t790 = @simp.asm_rewrite_tac(@list.List([]))
  let t789 = @tactics.match_mp_tac(distribution_in_events())
  let t788 = @tactics.match_mp_tac(@probability_measure.prob_le_1())
  let t787 = @simp.rewrite_tac(@list.List([distribution()]))
  let t791 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t787), t788), t789), t790)
  distribution_le_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ b : (Real) -> Bool, random_variable(p, X) && borel_in(euclideanreal, b) → distribution(p, X, b) <= real_of_num(1)"), t791))
}

///|
let distribution_le_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DISTRIBUTION_LE_1")

///|
/// `DISTRIBUTION_LE_1`
pub fn distribution_le_1() -> @kernel.Thm {
  distribution_le_1_c.get()
}

///|
/// DISTRIBUTION_UNIV
fn step_33() -> Unit raise {
  let t797 = @simp.rewrite_tac(@list.List([@probability_measure.prob_space()]))
  let t798 = @list.List([@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()])), t797])
  let t796 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A])))} == prob_carrier(p)"), fn(x793 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s794 = @tactics.subst1_tac(x793)
    fn(x795 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s794(x795)
    }
  })
  let t792 = @simp.rewrite_tac(@list.List([distribution(), @sets.in_univ()]))
  let t799 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t792), t796), t798)
  distribution_univ_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, distribution(p, X, UNIV) == real_of_num(1)"), t799))
}

///|
let distribution_univ_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DISTRIBUTION_UNIV")

///|
/// `DISTRIBUTION_UNIV`
pub fn distribution_univ() -> @kernel.Thm {
  distribution_univ_c.get()
}

///|
/// DISTRIBUTION_EMPTY
fn step_34() -> Unit raise {
  let t800 = @simp.rewrite_tac(@list.List([distribution(), @sets.not_in_empty(), @sets.empty_gspec(), @probability_measure.prob_empty()]))
  let t801 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t800)
  distribution_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, distribution(p, X, {}) == real_of_num(0)"), t801))
}

///|
let distribution_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DISTRIBUTION_EMPTY")

///|
/// `DISTRIBUTION_EMPTY`
pub fn distribution_empty() -> @kernel.Thm {
  distribution_empty_c.get()
}

///|
/// DISTRIBUTION_MONO
fn step_35() -> Unit raise {
  let t807 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t808 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()])), t807)
  let t806 = @simp.asm_rewrite_tac(@list.List([]))
  let t809 = @tactics.then_tac(@tactics.match_mp_tac(distribution_in_events()), t806)
  let t805 = @simp.asm_rewrite_tac(@list.List([]))
  let t810 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(distribution_in_events()), t805), t809, t808])
  let t804 = @tactics.repeat_tac(@tactics.conj_tac)
  let t803 = @tactics.match_mp_tac(@probability_measure.prob_mono())
  let t802 = @simp.rewrite_tac(@list.List([distribution()]))
  let t811 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t802), t803), t804), t810)
  distribution_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ b : (Real) -> Bool, ∀ c : (Real) -> Bool, random_variable(p, X) && borel_in(euclideanreal, b) && borel_in(euclideanreal, c) && SUBSET(b, c) → distribution(p, X, b) <= distribution(p, X, c)"), t811))
}

///|
let distribution_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DISTRIBUTION_MONO")

///|
/// `DISTRIBUTION_MONO`
pub fn distribution_mono() -> @kernel.Thm {
  distribution_mono_c.get()
}

///|
/// DISTRIBUTION_COUNTABLY_ADDITIVE
fn step_36() -> Unit raise {
  let t836 = @simp.rewrite_tac(@list.List([]))
  let t834 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t833 = @simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.not_in_empty()]))
  let t832 = @simp.asm_rewrite_tac(@list.List([]))
  let t827 = @term_syntax.parse_term("(j : Num)")
  let t828 = @list.List([@term_syntax.parse_term("(i : Num)"), t827])
  let t831 = @tactics.first_x_assum(fn(x830 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x824 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s825 = @tactics.mp_tac(x824)
      fn(x826 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s825(x826)
      }
    })(((x829 : @kernel.Thm) => @bool.specl(t828, x829))(x830))
  })
  let t823 = @simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.in_elim_thm(), @sets.not_in_empty()]))
  let t822 = @term_syntax.parse_term("(j : Num)")
  let t835 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t822])), @tactics.disch_tac), t823), t831), t832), t833), t834)
  let t821 = @simp.asm_rewrite_tac(@list.List([]))
  let t837 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(distribution_in_events())), t821), t835])), t836])
  let t819 = @term_syntax.parse_term("(n : Num) => {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && IN((X : (A) -> Real)(x), (B : (Num, Real) -> Bool)(n))}")
  let t820 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t819]), @probability_measure.prob_countably_additive()))
  let t817 = @sets.set_tac(@list.List([]))
  let t818 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.extension(), @sets.in_elim_thm()])), t817), @tactics.all_tac])
  let t816 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && IN((X : (A) -> Real)(x), UNIONS({(B : (Num, Real) -> Bool)((n : Num)) | IN(n, UNIV)}))} == UNIONS({{(x : A) | IN(x, prob_carrier(p)) && IN(X(x), B((n : Num)))} | IN(n, UNIV)})"), fn(x813 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s814 = @tactics.subst1_tac(x813)
    fn(x815 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s814(x815)
    }
  })
  let t812 = @simp.rewrite_tac(@list.List([distribution()]))
  let t838 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t812), t816), t818), t820), @tactics.beta_tac), @tactics.ants_tac), t837)
  distribution_countably_additive_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ B : (Num, Real) -> Bool, random_variable(p, X) && (∀ n : Num, borel_in(euclideanreal, B(n))) && (∀ i : Num, ∀ j : Num, !(i == j) → DISJOINT(B(i), B(j))) → real_sums((n : Num) => distribution(p, X, B(n)), distribution(p, X, UNIONS({B((n : Num)) | IN(n, UNIV)})), from(0))"), t838))
}

///|
let distribution_countably_additive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DISTRIBUTION_COUNTABLY_ADDITIVE")

///|
/// `DISTRIBUTION_COUNTABLY_ADDITIVE`
pub fn distribution_countably_additive() -> @kernel.Thm {
  distribution_countably_additive_c.get()
}

///|
/// JOINT_RECTANGLE_IN_EVENTS
fn step_37() -> Unit raise {
  let t853 = @meson.meson_tac(@list.List([]))
  let t852 = @simp.rewrite_tac(@list.List([random_variable()]))
  let t851 = @tactics.first_x_assum(fn(x846 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x846
    let t850 = @tactics.first_x_assum(fn(x848 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let th2 = x848
      @tactics.mp_tac(th2)
    })
    @tactics.then_tac(@tactics.mp_tac(th), t850)
  })
  let t845 = @tactics.match_mp_tac(@probability_measure.prob_inter_in_events())
  let t843 = @meson.meson_tac(@list.List([]))
  let t844 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.in_elim_thm()])), t843), @tactics.all_tac])
  let t842 = @tactics.subgoal_then(@term_syntax.parse_term("{(w : A) | IN(w, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(w) <= (a : Real) && (Y : (A) -> Real)(w) <= (b : Real)} == INTER({(w : A) | IN(w, prob_carrier(p)) && X(w) <= a}, {(w : A) | IN(w, prob_carrier(p)) && Y(w) <= b})"), fn(x839 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s840 = @tactics.subst1_tac(x839)
    fn(x841 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s840(x841)
    }
  })
  let t854 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t842), t844), t845), @tactics.conj_tac), t851), t852), t853)
  joint_rectangle_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Y : (A) -> Real, ∀ a : Real, ∀ b : Real, random_variable(p, X) && random_variable(p, Y) → IN({(w : A) | IN(w, prob_carrier(p)) && X(w) <= a && Y(w) <= b}, prob_events(p))"), t854))
}

///|
let joint_rectangle_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JOINT_RECTANGLE_IN_EVENTS")

///|
/// `JOINT_RECTANGLE_IN_EVENTS`
pub fn joint_rectangle_in_events() -> @kernel.Thm {
  joint_rectangle_in_events_c.get()
}

///|
/// joint_distribution_fn
fn step_38() -> Unit raise {
  joint_distribution_fn_c.set(@pair.new_definition(@term_syntax.parse_term("(joint_distribution_fn : (Prob_space[A], (A) -> Real, (A) -> Real, Real, Real) -> Real)((p : Prob_space[A]), (X : (A) -> Real), (Y : (A) -> Real), (a : Real), (b : Real)) == prob(p, {(w : A) | IN(w, prob_carrier(p)) && X(w) <= a && Y(w) <= b})")))
}

///|
let joint_distribution_fn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("joint_distribution_fn")

///|
/// `joint_distribution_fn`
pub fn joint_distribution_fn() -> @kernel.Thm {
  joint_distribution_fn_c.get()
}

///|
/// JOINT_DISTRIBUTION_SYM
fn step_39() -> Unit raise {
  let t857 = @meson.meson_tac(@list.List([]))
  let t856 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()]))
  let t855 = @simp.rewrite_tac(@list.List([joint_distribution_fn()]))
  let t858 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t855), @tactics.ap_term_tac), t856), t857)
  joint_distribution_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Y : (A) -> Real, ∀ a : Real, ∀ b : Real, joint_distribution_fn(p, X, Y, a, b) == joint_distribution_fn(p, Y, X, b, a)"), t858))
}

///|
let joint_distribution_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JOINT_DISTRIBUTION_SYM")

///|
/// `JOINT_DISTRIBUTION_SYM`
pub fn joint_distribution_sym() -> @kernel.Thm {
  joint_distribution_sym_c.get()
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
}
