// Translated from upstream Probability/independence.ml; edit this file directly.

///|
/// indep_events
fn step_1() -> Unit raise {
  indep_events_c.set(@pair.new_definition(@term_syntax.parse_term("(indep_events : (Prob_space[A], (A) -> Bool, (A) -> Bool) -> Bool)((p : Prob_space[A]), (a : (A) -> Bool), (b : (A) -> Bool)) == (IN(a, prob_events(p)) && IN(b, prob_events(p)) && prob(p, INTER(a, b)) == prob(p, a) * prob(p, b))")))
}

///|
let indep_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("indep_events")

///|
/// `indep_events`
pub fn indep_events() -> @kernel.Thm {
  indep_events_c.get()
}

///|
/// INDEP_EVENTS_SYM
fn step_2() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([]))
  let t2 = @simp.rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t1 = @simp.rewrite_tac(@list.List([indep_events(), @sets.inter_comm()]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), t2), t3)
  indep_events_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, indep_events(p, a, b) == indep_events(p, b, a)"), t4))
}

///|
let indep_events_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_EVENTS_SYM")

///|
/// `INDEP_EVENTS_SYM`
pub fn indep_events_sym() -> @kernel.Thm {
  indep_events_sym_c.get()
}

///|
/// INDEP_EVENTS_EMPTY
fn step_3() -> Unit raise {
  let t6 = @simp.asm_rewrite_tac(@list.List([@probability_measure.prob_empty_in_events(), @sets.inter_empty(), @probability_measure.prob_empty()]))
  let t5 = @simp.rewrite_tac(@list.List([indep_events()]))
  let t7 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5), t6), @calc_rat.real_arith_tac)
  indep_events_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, IN(a, prob_events(p)) → indep_events(p, a, {})"), t7))
}

///|
let indep_events_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_EVENTS_EMPTY")

///|
/// `INDEP_EVENTS_EMPTY`
pub fn indep_events_empty() -> @kernel.Thm {
  indep_events_empty_c.get()
}

///|
/// INDEP_EVENTS_SPACE
fn step_4() -> Unit raise {
  let t13 = @sets.set_tac(@list.List([]))
  let t12 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t11 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t10]), @probability_measure.prob_event_subset()))
  let t9 = @simp.asm_rewrite_tac(@list.List([@probability_measure.prob_carrier_in_events(), @probability_measure.prob_space(), @realarith.real_mul_rid()]))
  let t8 = @simp.rewrite_tac(@list.List([indep_events()]))
  let t14 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t8), t9), @tactics.ap_term_tac), t11), t12), t13)
  indep_events_space_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, IN(a, prob_events(p)) → indep_events(p, a, prob_carrier(p))"), t14))
}

///|
let indep_events_space_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_EVENTS_SPACE")

///|
/// `INDEP_EVENTS_SPACE`
pub fn indep_events_space() -> @kernel.Thm {
  indep_events_space_c.get()
}

///|
/// INDEP_EVENTS_COMPL
fn step_5() -> Unit raise {
  let t33 = @simp.asm_rewrite_tac(@list.List([]))
  let t32 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_diff()]))
  let t30 = @sets.set_tac(@list.List([]))
  let t29 = @simp.asm_rewrite_tac(@list.List([]))
  let t28 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t31 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t28]), @probability_measure.prob_event_subset())), t29), t30), @tactics.all_tac])
  let t27 = @tactics.subgoal_then(@term_syntax.parse_term("INTER((a : (A) -> Bool), DIFF(prob_carrier((p : Prob_space[A])), (b : (A) -> Bool))) == DIFF(a, b)"), fn(x24 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s25 = @tactics.subst1_tac(x24)
    fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s25(x26)
    }
  })
  let t23 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_compl_in_events(), @probability_measure.prob_compl()]))
  let t22 = @simp.rewrite_tac(@list.List([indep_events()]))
  let t19 = @simp.gen_rewrite_rule(fn(x18 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x18
  }, @list.List([indep_events()]))
  let t21 = @tactics.first_x_assum(fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s16 = @tactics.mp_tac(x15)
      fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s16(x17)
      }
    })(t19(x20))
  })
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t21), @tactics.strip_tac), t22), t23), t27), t31), t32), t33), @calc_rat.real_arith_tac)
  indep_events_compl_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, indep_events(p, a, b) → indep_events(p, a, DIFF(prob_carrier(p), b))"), t34))
}

///|
let indep_events_compl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_EVENTS_COMPL")

///|
/// `INDEP_EVENTS_COMPL`
pub fn indep_events_compl() -> @kernel.Thm {
  indep_events_compl_c.get()
}

///|
/// INDEP_EVENTS_COMPL_BOTH
fn step_6() -> Unit raise {
  let t39 = @simp.asm_rewrite_tac(@list.List([]))
  let t38 = @simp.once_rewrite_tac(@list.List([indep_events_sym()]))
  let t37 = @tactics.match_mp_tac(indep_events_compl())
  let t36 = @simp.once_rewrite_tac(@list.List([indep_events_sym()]))
  let t35 = @tactics.match_mp_tac(indep_events_compl())
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t35), t36), t37), t38), t39)
  indep_events_compl_both_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, indep_events(p, a, b) → indep_events(p, DIFF(prob_carrier(p), a), DIFF(prob_carrier(p), b))"), t40))
}

///|
let indep_events_compl_both_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_EVENTS_COMPL_BOTH")

///|
/// `INDEP_EVENTS_COMPL_BOTH`
pub fn indep_events_compl_both() -> @kernel.Thm {
  indep_events_compl_both_c.get()
}

///|
/// INDEP_EVENTS_PROB_ZERO
fn step_7() -> Unit raise {
  let t47 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_inter_in_events()]))
  let t48 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_positive()), t47)
  let t46 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_inter_in_events(), @sets.inter_subset()]))
  let t44 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t45 = @term_syntax.parse_term("INTER((a : (A) -> Bool), (b : (A) -> Bool))")
  let t49 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t45, t44]), @probability_measure.prob_mono())), t46), t48])
  let t43 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym())]))
  let t42 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_lzero()]))
  let t41 = @simp.rewrite_tac(@list.List([indep_events()]))
  let t50 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t41), t42), t43), @tactics.conj_tac), t49)
  indep_events_prob_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && prob(p, a) == real_of_num(0) → indep_events(p, a, b)"), t50))
}

///|
let indep_events_prob_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_EVENTS_PROB_ZERO")

///|
/// `INDEP_EVENTS_PROB_ZERO`
pub fn indep_events_prob_zero() -> @kernel.Thm {
  indep_events_prob_zero_c.get()
}

///|
/// INDEP_EVENTS_PROB_ONE
fn step_8() -> Unit raise {
  let t85 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.real_arith_tac)
  let t84 = @sets.set_tac(@list.List([]))
  let t83 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_inter_in_events(), @probability_measure.prob_diff_in_events()]))
  let t82 = @tactics.match_mp_tac(@probability_measure.prob_additive())
  let t81 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t86 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(b : (A) -> Bool) == UNION(INTER((a : (A) -> Bool), b), DIFF(b, a))"), fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x72
    @simp.gen_rewrite_tac(fn(x80 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x74 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s75 = @equal.land_conv(x74)
        fn(x76 : @kernel.Term) -> @kernel.Thm raise {
          s75(x76)
        }
      })((fn(x77 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s78 = @equal.rand_conv(x77)
        fn(x79 : @kernel.Term) -> @kernel.Thm raise {
          s78(x79)
        }
      })(x80))
    }, @list.List([th]))
  }), t81), t82), t83), t84), t85])
  let t71 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), (b : (A) -> Bool)) == prob(p, INTER((a : (A) -> Bool), b)) + prob(p, DIFF(b, a))"), fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s69 = @tactics.mp_tac(x68)
    fn(x70 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s69(x70)
    }
  })
  let t64 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_diff_in_events()]))
  let t65 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_positive()), t64)
  let t62 = @sets.set_tac(@list.List([]))
  let t61 = @simp.asm_rewrite_tac(@list.List([]))
  let t60 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t63 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t60]), @probability_measure.prob_event_subset())), t61), t62), @calc_rat.real_arith_tac])
  let t59 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_diff_in_events(), @probability_measure.prob_compl_in_events(), @probability_measure.prob_compl()]))
  let t57 = @term_syntax.parse_term("DIFF(prob_carrier((p : Prob_space[A])), (a : (A) -> Bool))")
  let t58 = @term_syntax.parse_term("DIFF((b : (A) -> Bool), (a : (A) -> Bool))")
  let t66 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t58, t57]), @probability_measure.prob_mono())), t59), @tactics.ants_tac), t63), t65])
  let t67 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym())])), @tactics.conj_tac), t66), @tactics.all_tac])
  let t56 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), DIFF((b : (A) -> Bool), (a : (A) -> Bool))) == real_of_num(0)"), fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s54 = @tactics.assume_tac(x53)
    fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s54(x55)
    }
  })
  let t52 = @simp.asm_rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t51 = @simp.rewrite_tac(@list.List([indep_events()]))
  let t87 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t51), t52), t56), t67), t71), t86)
  indep_events_prob_one_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && prob(p, a) == real_of_num(1) → indep_events(p, a, b)"), t87))
}

///|
let indep_events_prob_one_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_EVENTS_PROB_ONE")

///|
/// `INDEP_EVENTS_PROB_ONE`
pub fn indep_events_prob_one() -> @kernel.Thm {
  indep_events_prob_one_c.get()
}

///|
/// limsup_events
fn step_9() -> Unit raise {
  limsup_events_c.set(@pair.new_definition(@term_syntax.parse_term("(limsup_events : ((Num, A) -> Bool, A) -> Bool)((A : (Num, A) -> Bool)) == INTERS({UNIONS({A((n : Num)) | n >= (m : Num)}) | IN(m, UNIV)})")))
}

///|
let limsup_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("limsup_events")

///|
/// `limsup_events`
pub fn limsup_events() -> @kernel.Thm {
  limsup_events_c.get()
}

///|
/// LIMSUP_EVENTS_ALT
fn step_10() -> Unit raise {
  let t109 = @meson.meson_tac(@list.List([]))
  let t108 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_elim_thm()]))
  let t104 = @term_syntax.parse_term("(m : Num)")
  let t107 = @tactics.first_x_assum(fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s102 = @tactics.mp_tac(x101)
      fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s102(x103)
      }
    })(((x105 : @kernel.Thm) => @bool.spec(t104, x105))(x106))
  })
  let t100 = @simp.asm_rewrite_tac(@list.List([]))
  let t99 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_elim_thm()]))
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(t : (A) -> Bool)"))), t99), @tactics.strip_tac), t100), t107), t108), t109)
  let t98 = @meson.meson_tac(@list.List([]))
  let t96 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_elim_thm()]))
  let t97 = @list.List([@meson.meson_tac(@list.List([])), t96])
  let t92 = @term_syntax.parse_term("UNIONS({(A : (Num, A) -> Bool)((n : Num)) | n >= (m : Num)})")
  let t95 = @tactics.first_x_assum(fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s90 = @tactics.mp_tac(x89)
      fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s90(x91)
      }
    })(((x93 : @kernel.Thm) => @bool.spec(t92, x93))(x94))
  })
  let t111 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))), t95), @tactics.ants_tac), t97), t98), t110])
  let t88 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_univ(), @sets.in_unions()]))
  let t112 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([limsup_events(), @sets.extension(), @sets.in_inters()]))), t88), @tactics.gen_tac), @tactics.eq_tac), t111)
  limsup_events_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Num, A) -> Bool, limsup_events(A) == {(x : A) | ∀ m : Num, ∃ n : Num, n >= m && IN(x, A(n))}"), t112))
}

///|
let limsup_events_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIMSUP_EVENTS_ALT")

///|
/// `LIMSUP_EVENTS_ALT`
pub fn limsup_events_alt() -> @kernel.Thm {
  limsup_events_alt_c.get()
}

///|
/// COND_PROB_SELF
fn step_11() -> Unit raise {
  let t120 = @simp.asm_simp_tac(@list.List([@real.real_lt_imp_nz()]))
  let t119 = @tactics.match_mp_tac(@real.real_div_refl())
  let t118 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t117 = @tactics.subgoal_then(@term_syntax.parse_term("INTER((a : (A) -> Bool), a) == a"), fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s115 = @tactics.subst1_tac(x114)
    fn(x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s115(x116)
    }
  })
  let t113 = @simp.rewrite_tac(@list.List([@probability_measure.cond_prob()]))
  let t121 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t113), t117), t118), t119), t120)
  cond_prob_self_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, IN(a, prob_events(p)) && real_of_num(0) < prob(p, a) → cond_prob(p, a, a) == real_of_num(1)"), t121))
}

///|
let cond_prob_self_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COND_PROB_SELF")

///|
/// `COND_PROB_SELF`
pub fn cond_prob_self() -> @kernel.Thm {
  cond_prob_self_c.get()
}

///|
/// COND_PROB_INTER
fn step_12() -> Unit raise {
  let t125 = @simp.asm_rewrite_tac(@list.List([]))
  let t124 = @tactics.match_mp_tac(@real.real_div_rmul())
  let t123 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t122 = @simp.rewrite_tac(@list.List([@probability_measure.cond_prob()]))
  let t126 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t122), t123), t124), t125)
  cond_prob_inter_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && !(prob(p, b) == real_of_num(0)) → prob(p, INTER(a, b)) == cond_prob(p, a, b) * prob(p, b)"), t126))
}

///|
let cond_prob_inter_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COND_PROB_INTER")

///|
/// `COND_PROB_INTER`
pub fn cond_prob_inter() -> @kernel.Thm {
  cond_prob_inter_c.get()
}

///|
/// INDEP_EVENTS_COND_PROB
fn step_13() -> Unit raise {
  let t139 = @simp.asm_simp_tac(@list.List([@real.real_div_rmul()]))
  let t138 = @simp.asm_rewrite_tac(@list.List([]))
  let t140 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac), t138), t139])
  let t141 = @tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTER((a : (A) -> Bool), (b : (A) -> Bool))) / prob(p, b) * prob(p, b) == prob(p, a) * prob(p, b)"), fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s136 = @tactics.mp_tac(x135)
    fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s136(x137)
    }
  })), t140)
  let t134 = @simp.asm_simp_tac(@list.List([@real.real_mul_rinv(), @realarith.real_mul_rid()]))
  let t142 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.asm_rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))), t134), t141])
  let t133 = @list.List([@simp.asm_simp_tac(@list.List([@real.real_lt_imp_nz()])), @tactics.all_tac])
  let t132 = @tactics.subgoal_then(@term_syntax.parse_term("!(prob((p : Prob_space[A]), (b : (A) -> Bool)) == real_of_num(0))"), fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s130 = @tactics.assume_tac(x129)
    fn(x131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s130(x131)
    }
  })
  let t128 = @simp.asm_rewrite_tac(@list.List([]))
  let t127 = @simp.rewrite_tac(@list.List([indep_events(), @probability_measure.cond_prob()]))
  let t143 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t127), t128), t132), t133), @tactics.eq_tac), t142)
  indep_events_cond_prob_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && real_of_num(0) < prob(p, b) → indep_events(p, a, b) == (cond_prob(p, a, b) == prob(p, a))"), t143))
}

///|
let indep_events_cond_prob_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_EVENTS_COND_PROB")

///|
/// `INDEP_EVENTS_COND_PROB`
pub fn indep_events_cond_prob() -> @kernel.Thm {
  indep_events_cond_prob_c.get()
}

///|
/// LIMSUP_EVENTS_IN_EVENTS
fn step_14() -> Unit raise {
  let t165 = @simp.rewrite_tac(@list.List([]))
  let t163 = @term_syntax.parse_term("0")
  let t164 = @tactics.map_every(fn(x160 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s161 = @tactics.exists_tac(x160)
    fn(x162 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s161(x162)
    }
  }, @list.List([@term_syntax.parse_term("UNIONS({(A : (Num, A) -> Bool)((n : Num)) | n >= 0})"), t163]))
  let t166 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty()), @sets.in_elim_thm(), @sets.in_univ()])), t164), t165)
  let t159 = @simp.rewrite_tac(@list.List([@card.num_countable()]))
  let t158 = @tactics.match_mp_tac(@card.countable_image())
  let t167 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.simple_image()])), t158), t159)
  let t153 = @meson.meson_tac(@list.List([]))
  let t154 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_image(), @sets.in_elim_thm(), @sets.in_univ()])), t153)
  let t152 = @simp.rewrite_tac(@list.List([@card.num_countable()]))
  let t155 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@card.countable_image()), t152), t154])
  let t151 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((A : (Num, A) -> Bool), UNIV)"))
  let t156 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@card.countable_subset()), t151), @tactics.conj_tac), t155)
  let t150 = @meson.asm_meson_tac(@list.List([]))
  let t157 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()])), t150), t156])
  let t149 = @tactics.match_mp_tac(@probability_measure.prob_countable_union_in_events())
  let t148 = @simp.asm_rewrite_tac(@list.List([]))
  let t147 = @tactics.repeat_tac(@tactics.strip_tac)
  let t168 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.in_univ()])), t147), t148), t149), @tactics.conj_tac), t157), t167, t166])
  let t146 = @tactics.repeat_tac(@tactics.conj_tac)
  let t145 = @tactics.match_mp_tac(@probability_measure.prob_countable_inters_in_events())
  let t144 = @simp.rewrite_tac(@list.List([limsup_events()]))
  let t169 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t144), t145), t146), t168)
  limsup_events_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, (∀ n : Num, IN(A(n), prob_events(p))) → IN(limsup_events(A), prob_events(p))"), t169))
}

///|
let limsup_events_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIMSUP_EVENTS_IN_EVENTS")

///|
/// `LIMSUP_EVENTS_IN_EVENTS`
pub fn limsup_events_in_events() -> @kernel.Thm {
  limsup_events_in_events_c.get()
}

///|
/// LIMSUP_SUBSET_TAIL
fn step_15() -> Unit raise {
  let t175 = @simp.rewrite_tac(@list.List([]))
  let t174 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t173 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t172 = @tactics.repeat_tac(@tactics.strip_tac)
  let t171 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_inters(), @sets.in_elim_thm(), @sets.in_univ()]))
  let t170 = @simp.rewrite_tac(@list.List([limsup_events()]))
  let t176 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t170), t171), t172), t173), t174), t175)
  limsup_subset_tail_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Num, A) -> Bool, ∀ m : Num, SUBSET(limsup_events(A), UNIONS({A((n : Num)) | n >= m}))"), t176))
}

///|
let limsup_subset_tail_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIMSUP_SUBSET_TAIL")

///|
/// `LIMSUP_SUBSET_TAIL`
pub fn limsup_subset_tail() -> @kernel.Thm {
  limsup_subset_tail_c.get()
}

///|
/// TAIL_UNION_DECREASING
fn step_16() -> Unit raise {
  let t181 = @simp.asm_rewrite_tac(@list.List([]))
  let t180 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t179 = @tactics.x_gen_tac(@term_syntax.parse_term("(S : (A) -> Bool)"))
  let t178 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t177 = @tactics.match_mp_tac(@sets.subset_unions())
  let t182 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t177), t178), t179), @tactics.strip_tac), t180), t181), @int.asm_arith_tac)
  tail_union_decreasing_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Num, A) -> Bool, ∀ m : Num, SUBSET(UNIONS({A((n : Num)) | n >= SUC(m)}), UNIONS({A((n : Num)) | n >= m}))"), t182))
}

///|
let tail_union_decreasing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAIL_UNION_DECREASING")

///|
/// `TAIL_UNION_DECREASING`
pub fn tail_union_decreasing() -> @kernel.Thm {
  tail_union_decreasing_c.get()
}

///|
/// COUNTABLE_GSPEC_NUM
fn step_17() -> Unit raise {
  let t185 = @simp.rewrite_tac(@list.List([@card.countable_subset_num()]))
  let t184 = @tactics.match_mp_tac(@card.countable_image())
  let t183 = @simp.once_rewrite_tac(@list.List([@sets.simple_image_gen()]))
  let t186 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t183), t184), t185)
  countable_gspec_num_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> B, ∀ P : (Num) -> Bool, COUNTABLE({f((n : Num)) | P(n)})"), t186))
}

///|
let countable_gspec_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COUNTABLE_GSPEC_NUM")

///|
/// `COUNTABLE_GSPEC_NUM`
pub fn countable_gspec_num() -> @kernel.Thm {
  countable_gspec_num_c.get()
}

///|
/// TAIL_UNION_IN_EVENTS
fn step_18() -> Unit raise {
  let t191 = @simp.rewrite_tac(@list.List([@card.countable_subset_num()]))
  let t190 = @tactics.match_mp_tac(@card.countable_image())
  let t189 = @tactics.try_tac(@tactics.beta_tac)
  let t192 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.simple_image_gen()])), t189), t190), t191)
  let t188 = @simp.asm_simp_tac(@list.List([]))
  let t193 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_gspec()])), t188), t192])
  let t187 = @tactics.match_mp_tac(@probability_measure.prob_countable_union_in_events())
  let t194 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t187), @tactics.conj_tac), t193)
  tail_union_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, ∀ m : Num, (∀ n : Num, IN(B(n), prob_events(p))) → IN(UNIONS({B((n : Num)) | n >= m}), prob_events(p))"), t194))
}

///|
let tail_union_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAIL_UNION_IN_EVENTS")

///|
/// `TAIL_UNION_IN_EVENTS`
pub fn tail_union_in_events() -> @kernel.Thm {
  tail_union_in_events_c.get()
}

///|
/// UNIONS_IMAGE_NUMSEG_FULL
fn step_19() -> Unit raise {
  let t198 = @meson.meson_tac(@list.List([@arith.le_refl()]))
  let t197 = @simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.unions_image(), @sets.in_elim_thm(), @iterate.in_numseg(), @sets.in_univ(), @arith.le_0()]))
  let t196 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t199 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x195 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x195
  }, @list.List([@sets.extension()]))), t196), t197), t198)
  unions_image_numseg_full_c.set(@tactics.prove(@term_syntax.parse_term("∀ B : (Num, A) -> Bool, UNIONS({UNIONS(IMAGE(B, op_dot_dot(0, (n : Num)))) | IN(n, UNIV)}) == UNIONS({B((n : Num)) | IN(n, UNIV)})"), t199))
}

///|
let unions_image_numseg_full_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIONS_IMAGE_NUMSEG_FULL")

///|
/// `UNIONS_IMAGE_NUMSEG_FULL`
pub fn unions_image_numseg_full() -> @kernel.Thm {
  unions_image_numseg_full_c.get()
}

///|
/// PROB_FINITE_SUBADDITIVE'
fn step_20() -> Unit raise {
  let t203 = @simp.asm_rewrite_tac(@list.List([]))
  let t200 = @term_syntax.parse_term("(k : Num)")
  let t201 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t202 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t201, t200]), @random_variables.prob_finite_subadditive()))
  let t204 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t202), t203)
  prob_finite_subadditive_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, ∀ k : Num, (∀ i : Num, i <= k → IN(B(i), prob_events(p))) → prob(p, UNIONS(IMAGE(B, op_dot_dot(0, k)))) <= sum(op_dot_dot(0, k), (i : Num) => prob(p, B(i)))"), t204))
}

///|
let prob_finite_subadditive_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_FINITE_SUBADDITIVE'")

///|
/// `PROB_FINITE_SUBADDITIVE'`
pub fn prob_finite_subadditive_p() -> @kernel.Thm {
  prob_finite_subadditive_p_c.get()
}

///|
/// PROB_CONTINUITY_FROM_BELOW'
fn step_21() -> Unit raise {
  let t207 = @simp.asm_rewrite_tac(@list.List([]))
  let t205 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t206 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t205]), @random_variables.prob_continuity_from_below()))
  let t208 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t206), t207)
  prob_continuity_from_below_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, (∀ n : Num, IN(B(n), prob_events(p))) && (∀ n : Num, SUBSET(B(n), B(SUC(n)))) → op_minus_minus_minus_gt((n : Num) => prob(p, B(n)), prob(p, UNIONS({B((n : Num)) | IN(n, UNIV)})), sequentially)"), t208))
}

///|
let prob_continuity_from_below_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_CONTINUITY_FROM_BELOW'")

///|
/// `PROB_CONTINUITY_FROM_BELOW'`
pub fn prob_continuity_from_below_p() -> @kernel.Thm {
  prob_continuity_from_below_p_c.get()
}

///|
/// FINITE_UNION_CONVERGENCE
fn step_22() -> Unit raise {
  let t219 = @simp.simp_tac(@list.List([]))
  let t217 = @simp.rewrite_tac(@list.List([@iterate.subset_numseg()]))
  let t216 = @tactics.match_mp_tac(@sets.image_subset())
  let t218 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.subset_unions())), t216), t217), @int.arith_tac)
  let t215 = @simp.asm_rewrite_tac(@list.List([]))
  let t213 = @term_syntax.parse_term("(n : Num)")
  let t214 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t220 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t214, t213]), @random_variables.prob_finite_indexed_union_in_events()))), t215), t218])), t219])
  let t210 = @term_syntax.parse_term("(n : Num) => UNIONS(IMAGE((B : (Num, A) -> Bool), op_dot_dot(0, n)))")
  let t211 = @bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t210]), prob_continuity_from_below_p())
  let t212 = @tactics.mp_tac(@equal.conv_rule(@equal.depth_conv(@equal.beta_conv), t211))
  let t209 = @simp.once_rewrite_tac(@list.List([@equal.gsym(unions_image_numseg_full())]))
  let t221 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t209), t212), @tactics.ants_tac), t220)
  finite_union_convergence_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, (∀ n : Num, IN(B(n), prob_events(p))) → op_minus_minus_minus_gt((n : Num) => prob(p, UNIONS(IMAGE(B, op_dot_dot(0, n)))), prob(p, UNIONS({B((n : Num)) | IN(n, UNIV)})), sequentially)"), t221))
}

///|
let finite_union_convergence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_UNION_CONVERGENCE")

///|
/// `FINITE_UNION_CONVERGENCE`
pub fn finite_union_convergence() -> @kernel.Thm {
  finite_union_convergence_c.get()
}

///|
/// FINITE_UNION_BOUNDED_BY_INFSUM
fn step_23() -> Unit raise {
  let t236 = @simp.simp_tac(@list.List([]))
  let t235 = @simp.asm_rewrite_tac(@list.List([]))
  let t234 = @simp.asm_rewrite_tac(@list.List([]))
  let t233 = @tactics.match_mp_tac(@probability_measure.prob_positive())
  let t232 = @tactics.repeat_tac(@tactics.strip_tac)
  let t237 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.in_from(), @arith.le_0()])), t232), t233), t234), t235])), t236])
  let t228 = @term_syntax.parse_term("(n : Num)")
  let t229 = @term_syntax.parse_term("from(0)")
  let t230 = @bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i))"), t229, t228]), @realanalysis.real_partial_sums_le_infsum())
  let t231 = @simp.rewrite_rule(@list.List([@misc.from_inter_numseg()]))(t230)
  let t238 = @tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@equal.conv_rule(@equal.depth_conv(@equal.beta_conv), t231)), @tactics.ants_tac), t237)
  let t226 = @simp.simp_tac(@list.List([]))
  let t227 = @list.List([@meson.asm_meson_tac(@list.List([])), t226])
  let t224 = @term_syntax.parse_term("(n : Num)")
  let t225 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t239 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t225, t224]), prob_finite_subadditive_p())), @tactics.ants_tac), t227), t238])
  let t223 = @tactics.exists_tac(@term_syntax.parse_term("sum(op_dot_dot(0, (n : Num)), (i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i)))"))
  let t222 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t240 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t222), t223), @tactics.conj_tac), t239)
  finite_union_bounded_by_infsum_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, ∀ n : Num, (∀ n : Num, IN(B(n), prob_events(p))) && real_summable(from(0), (i : Num) => prob(p, B(i))) → prob(p, UNIONS(IMAGE(B, op_dot_dot(0, n)))) <= real_infsum(from(0), (i : Num) => prob(p, B(i)))"), t240))
}

///|
let finite_union_bounded_by_infsum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_UNION_BOUNDED_BY_INFSUM")

///|
/// `FINITE_UNION_BOUNDED_BY_INFSUM`
pub fn finite_union_bounded_by_infsum() -> @kernel.Thm {
  finite_union_bounded_by_infsum_c.get()
}

///|
/// PROB_COUNTABLE_SUBADDITIVE_INDEXED
fn step_24() -> Unit raise {
  let t254 = @simp.asm_rewrite_tac(@list.List([]))
  let t251 = @term_syntax.parse_term("(n : Num)")
  let t252 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t253 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t252, t251]), finite_union_bounded_by_infsum()))
  let t250 = @tactics.repeat_tac(@tactics.strip_tac)
  let t249 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t255 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.eventually_sequentially()])), t249), t250), t253), t254)
  let t248 = @simp.asm_rewrite_tac(@list.List([]))
  let t247 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t256 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t247]), finite_union_convergence())), t248), t255])
  let t246 = @tactics.disch_then(@tactics.match_mp_tac)
  let t245 = @simp.rewrite_tac(@list.List([@metric.trivial_limit_sequentially()]))
  let t241 = @term_syntax.parse_term("real_infsum(from(0), (i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i)))")
  let t242 = @term_syntax.parse_term("prob((p : Prob_space[A]), UNIONS({(B : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))")
  let t243 = @term_syntax.parse_term("(n : Num) => prob((p : Prob_space[A]), UNIONS(IMAGE((B : (Num, A) -> Bool), op_dot_dot(0, n))))")
  let t244 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sequentially"), t243, t242, t241]), @realanalysis.reallim_ubound()))
  let t257 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t244), t245), t246), @tactics.conj_tac), t256)
  prob_countable_subadditive_indexed_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, (∀ n : Num, IN(B(n), prob_events(p))) && real_summable(from(0), (i : Num) => prob(p, B(i))) → prob(p, UNIONS({B((n : Num)) | IN(n, UNIV)})) <= real_infsum(from(0), (i : Num) => prob(p, B(i)))"), t257))
}

///|
let prob_countable_subadditive_indexed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_COUNTABLE_SUBADDITIVE_INDEXED")

///|
/// `PROB_COUNTABLE_SUBADDITIVE_INDEXED`
pub fn prob_countable_subadditive_indexed() -> @kernel.Thm {
  prob_countable_subadditive_indexed_c.get()
}

///|
/// PROB_COUNTABLE_UNION_ZERO
fn step_25() -> Unit raise {
  let t276 = @simp.asm_rewrite_tac(@list.List([]))
  let t275 = @tactics.match_mp_tac(@random_variables.prob_indexed_union_in_events())
  let t277 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_positive()), t275), t276)
  let t271 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.real_infsum_0()])), @calc_rat.real_arith_tac)
  let t270 = @simp.asm_rewrite_tac(@list.List([]))
  let t272 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), t270), t271])
  let t273 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i))) == ((i : Num) => real_of_num(0))"), fn(x267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s268 = @tactics.subst1_tac(x267)
    fn(x269 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s268(x269)
    }
  }), t272)
  let t265 = @simp.rewrite_tac(@list.List([@realanalysis.real_summable_0()]))
  let t264 = @simp.asm_rewrite_tac(@list.List([]))
  let t266 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), t264), t265])
  let t263 = @tactics.subgoal_then(@term_syntax.parse_term("((i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i))) == ((i : Num) => real_of_num(0))"), fn(x260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s261 = @tactics.subst1_tac(x260)
    fn(x262 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s261(x262)
    }
  })
  let t274 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t263), t266), t273])
  let t259 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t278 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t259]), prob_countable_subadditive_indexed())), @tactics.ants_tac), t274), t277])
  let t258 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym())]))
  let t279 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t258), @tactics.conj_tac), t278)
  prob_countable_union_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, (∀ n : Num, IN(B(n), prob_events(p))) && (∀ n : Num, prob(p, B(n)) == real_of_num(0)) → prob(p, UNIONS({B((n : Num)) | IN(n, UNIV)})) == real_of_num(0)"), t279))
}

///|
let prob_countable_union_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_COUNTABLE_UNION_ZERO")

///|
/// `PROB_COUNTABLE_UNION_ZERO`
pub fn prob_countable_union_zero() -> @kernel.Thm {
  prob_countable_union_zero_c.get()
}

///|
/// PROB_COUNTABLE_INTER_ONE
fn step_26() -> Unit raise {
  let t319 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_compl_in_events()]))
  let t320 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_positive()), t319)
  let t317 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.real_arith_tac)
  let t316 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_compl_in_events()]))
  let t315 = @tactics.match_mp_tac(@random_variables.prob_indexed_union_in_events())
  let t318 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@probability_measure.prob_compl_in_events()])), t315), t316), t317])
  let t313 = @term_syntax.parse_term("UNIONS({DIFF(prob_carrier((p : Prob_space[A])), (B : (Num, A) -> Bool)((n : Num))) | IN(n, UNIV)})")
  let t314 = @term_syntax.parse_term("DIFF(prob_carrier((p : Prob_space[A])), INTERS({(B : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))")
  let t321 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t314, t313]), @probability_measure.prob_mono())), @tactics.ants_tac), t318), t320])
  let t312 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym())]))
  let t310 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_compl_in_events(), @probability_measure.prob_compl()]))
  let t309 = @tactics.disch_then(@tactics.match_mp_tac)
  let t308 = @term_syntax.parse_term("(n : Num) => DIFF(prob_carrier((p : Prob_space[A])), (B : (Num, A) -> Bool)(n))")
  let t311 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t308]), prob_countable_union_zero())), @tactics.beta_tac), t309), t310), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t307 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), UNIONS({DIFF(prob_carrier(p), (B : (Num, A) -> Bool)((n : Num))) | IN(n, UNIV)})) == real_of_num(0)"), fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s305 = @tactics.assume_tac(x304)
    fn(x306 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s305(x306)
    }
  })
  let t302 = @meson.meson_tac(@list.List([@sets.in_diff()]))
  let t303 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_diff(), @sets.in_inters(), @sets.in_unions(), @sets.in_elim_thm(), @sets.in_univ()])), t302), @tactics.all_tac])
  let t322 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET(DIFF(prob_carrier((p : Prob_space[A])), INTERS({(B : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})), UNIONS({DIFF(prob_carrier(p), B((n : Num))) | IN(n, UNIV)}))"), fn(x299 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s300 = @tactics.assume_tac(x299)
    fn(x301 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s300(x301)
    }
  }), t303), t307), t311), t312), @tactics.conj_tac), t321), @calc_rat.real_arith_tac])
  let t298 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), DIFF(prob_carrier(p), INTERS({(B : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))) == real_of_num(0)"), fn(x295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s296 = @tactics.subst1_tac(x295)
    fn(x297 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s296(x297)
    }
  })
  let t293 = @simp.asm_rewrite_tac(@list.List([]))
  let t292 = @tactics.match_mp_tac(@probability_measure.prob_compl())
  let t294 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) == real_of_num(1) - (a : Real) → a == real_of_num(1) - b"))), t292), t293), @tactics.all_tac])
  let t291 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTERS({(B : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})) == real_of_num(1) - prob(p, DIFF(prob_carrier(p), INTERS({B((n : Num)) | IN(n, UNIV)})))"), fn(x288 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s289 = @tactics.subst1_tac(x288)
    fn(x290 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s289(x290)
    }
  })
  let t286 = @meson.meson_tac(@list.List([@card.countable_image(), @card.num_countable()]))
  let t285 = @simp.asm_rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image(), @sets.in_univ()]))
  let t284 = @simp.rewrite_tac(@list.List([@sets.simple_image(), @sets.image_eq_empty(), @sets.univ_not_empty()]))
  let t287 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_countable_inters_in_events()), t284), t285), t286), @tactics.all_tac])
  let t283 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTERS({(B : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}), prob_events((p : Prob_space[A])))"), fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s281 = @tactics.assume_tac(x280)
    fn(x282 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s281(x282)
    }
  })
  let t323 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t283), t287), t291), t294), t298), t322)
  prob_countable_inter_one_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, (∀ n : Num, IN(B(n), prob_events(p))) && (∀ n : Num, prob(p, B(n)) == real_of_num(1)) → prob(p, INTERS({B((n : Num)) | IN(n, UNIV)})) == real_of_num(1)"), t323))
}

///|
let prob_countable_inter_one_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_COUNTABLE_INTER_ONE")

///|
/// `PROB_COUNTABLE_INTER_ONE`
pub fn prob_countable_inter_one() -> @kernel.Thm {
  prob_countable_inter_one_c.get()
}

///|
/// REAL_LE_SEQUENTIALLY
fn step_27() -> Unit raise {
  let t355 = @term_syntax.parse_term("(N : Num)")
  let t358 = @tactics.first_x_assum(fn(x357 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s353 = @tactics.mp_tac(x352)
      fn(x354 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s353(x354)
      }
    })(((x356 : @kernel.Thm) => @bool.spec(t355, x356))(x357))
  })
  let t351 = @simp.rewrite_tac(@list.List([@arith.le_refl()]))
  let t347 = @term_syntax.parse_term("(N : Num)")
  let t350 = @tactics.disch_then(fn(x349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x344 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s345 = @tactics.mp_tac(x344)
      fn(x346 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s345(x346)
      }
    })(((x348 : @kernel.Thm) => @bool.spec(t347, x348))(x349))
  })
  let t343 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s341 = @tactics.mp_tac(x340)
    fn(x342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s341(x342)
    }
  }))
  let t339 = @simp.asm_rewrite_tac(@list.List([]))
  let t335 = @term_syntax.parse_term("(c : Real)")
  let t338 = @tactics.disch_then(fn(x337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x332 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s333 = @tactics.mp_tac(x332)
      fn(x334 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s333(x334)
      }
    })(((x336 : @kernel.Thm) => @bool.spec(t335, x336))(x337))
  })
  let t329 = @simp.gen_rewrite_rule(fn(x328 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x328
  }, @list.List([@realanalysis.reallim_sequentially()]))
  let t331 = @tactics.first_x_assum(fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s326 = @tactics.mp_tac(x325)
      fn(x327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s326(x327)
      }
    })(t329(x330))
  })
  let t324 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_not_lt())]))
  let t359 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t324), @tactics.disch_tac), t331), t338), t339), t343), t350), t351), t358), @calc_rat.real_arith_tac)
  real_le_sequentially_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ f : (Num) -> Real, (∀ n : Num, c <= f(n)) && op_minus_minus_minus_gt(f, real_of_num(0), sequentially) → c <= real_of_num(0)"), t359))
}

///|
let real_le_sequentially_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_LE_SEQUENTIALLY")

///|
/// `REAL_LE_SEQUENTIALLY`
pub fn real_le_sequentially() -> @kernel.Thm {
  real_le_sequentially_c.get()
}

///|
/// UNIONS_GEQ_SHIFT
fn step_28() -> Unit raise {
  let t375 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) + (m : Num)"))
  let t376 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s373 = @tactics.subst1_tac(x372)
    fn(x374 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s373(x374)
    }
  })), t375), @int.arith_tac)
  let t371 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) - (m : Num)"))
  let t370 = @tactics.conjuncts_then2(fn(x364 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s365 = @tactics.assume_tac(x364)
    fn(x366 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s365(x366)
    }
  }, fn(x367 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s368 = @tactics.subst1_tac(x367)
    fn(x369 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s368(x369)
    }
  })
  let t377 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(t370)), t371), @tactics.ap_term_tac), @int.asm_arith_tac), t376])
  let t363 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_univ(), @arith.ge()]))
  let t362 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t361 = @simp.gen_rewrite_tac(fn(x360 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x360
  }, @list.List([@sets.extension()]))
  let t378 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t361), t362), t363), @tactics.eq_tac), t377)
  unions_geq_shift_c.set(@tactics.prove(@term_syntax.parse_term("∀ B : (Num, A) -> Bool, ∀ m : Num, {B((n : Num)) | n >= m} == {B((n : Num) + m) | IN(n, UNIV)}"), t378))
}

///|
let unions_geq_shift_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIONS_GEQ_SHIFT")

///|
/// `UNIONS_GEQ_SHIFT`
pub fn unions_geq_shift() -> @kernel.Thm {
  unions_geq_shift_c.get()
}

///|
/// PROB_TAIL_SUBADDITIVE
fn step_29() -> Unit raise {
  let t422 = @simp.simp_tac(@list.List([]))
  let t420 = @meson.asm_meson_tac(@list.List([]))
  let t414 = @term_syntax.parse_term("0")
  let t415 = @term_syntax.parse_term("(l : Real)")
  let t416 = @term_syntax.parse_term("(i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i))")
  let t417 = @bool.ispecl(@list.List([@term_syntax.parse_term("(m : Num)"), t416, t415, t414]), @realanalysis.real_sums_reindex())
  let t418 = @simp.rewrite_rule(@list.List([@arith.add_clauses()]))(t417)
  let t419 = @tactics.mp_tac(@equal.conv_rule(@equal.depth_conv(@equal.beta_conv), t418))
  let t413 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real)"))
  let t410 = @term_syntax.parse_term("(l : Real)")
  let t412 = @tactics.disch_then((x411 : @kernel.Thm) => @tactics.x_choose_tac(t410, x411))
  let t409 = @simp.rewrite_tac(@list.List([@realanalysis.real_summable()]))
  let t407 = @simp.asm_rewrite_tac(@list.List([]))
  let t406 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t408 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_summable_from_elsewhere()), t406), t407), @tactics.all_tac])
  let t405 = @tactics.subgoal_then(@term_syntax.parse_term("real_summable(from((m : Num)), (i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i)))"), fn(x402 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s403 = @tactics.mp_tac(x402)
    fn(x404 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s403(x404)
    }
  })
  let t421 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.real_summable()])), t405), t408), t409), t412), t413), t419), t420)
  let t423 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.gen_tac, @simp.asm_rewrite_tac(@list.List([]))), t421])), t422])
  let t399 = @term_syntax.parse_term("(n : Num) => (B : (Num, A) -> Bool)(n + (m : Num))")
  let t400 = @bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t399]), prob_countable_subadditive_indexed())
  let t401 = @tactics.mp_tac(@equal.conv_rule(@equal.depth_conv(@equal.beta_conv), t400))
  let t397 = @simp.asm_rewrite_tac(@list.List([]))
  let t396 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t395 = @tactics.match_mp_tac(@realanalysis.real_summable_from_elsewhere())
  let t394 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums_infsum()]))
  let t393 = @tactics.disch_then(fn(x391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x391
    @simp.rewrite_tac(@list.List([th]))
  })
  let t385 = @term_syntax.parse_term("0")
  let t386 = @term_syntax.parse_term("real_infsum(from((m : Num)), (i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i)))")
  let t387 = @term_syntax.parse_term("(i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i))")
  let t388 = @bool.ispecl(@list.List([@term_syntax.parse_term("(m : Num)"), t387, t386, t385]), @realanalysis.real_sums_reindex())
  let t389 = @simp.rewrite_rule(@list.List([@arith.add_clauses()]))(t388)
  let t390 = @tactics.mp_tac(@equal.conv_rule(@equal.depth_conv(@equal.beta_conv), t389))
  let t384 = @tactics.match_mp_tac(@realanalysis.real_infsum_unique())
  let t398 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t384), t390), t393), t394), t395), t396), t397), @tactics.all_tac])
  let t383 = @tactics.subgoal_then(@term_syntax.parse_term("real_infsum(from((m : Num)), (i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i))) == real_infsum(from(0), (i : Num) => prob(p, B(i + m)))"), fn(x380 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s381 = @tactics.subst1_tac(x380)
    fn(x382 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s381(x382)
    }
  })
  let t379 = @simp.once_rewrite_tac(@list.List([unions_geq_shift()]))
  let t424 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t379), t383), t398), t401), @tactics.ants_tac), t423)
  prob_tail_subadditive_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, ∀ m : Num, (∀ n : Num, IN(B(n), prob_events(p))) && real_summable(from(0), (i : Num) => prob(p, B(i))) → prob(p, UNIONS({B((n : Num)) | n >= m})) <= real_infsum(from(m), (i : Num) => prob(p, B(i)))"), t424))
}

///|
let prob_tail_subadditive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_TAIL_SUBADDITIVE")

///|
/// `PROB_TAIL_SUBADDITIVE`
pub fn prob_tail_subadditive() -> @kernel.Thm {
  prob_tail_subadditive_c.get()
}

///|
/// TAIL_INFSUM_TENDS_TO_ZERO
fn step_30() -> Unit raise {
  let t453 = @simp.simp_tac(@list.List([]))
  let t451 = @simp.gen_rewrite_rule(fn(x450 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x450
  }, @list.List([@realanalysis.real_series_from()]))
  let t454 = @tactics.then_tac(@tactics.first_x_assum(fn(x452 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x447 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s448 = @tactics.mp_tac(x447)
      fn(x449 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s448(x449)
      }
    })(t451(x452))
  }), t453)
  let t455 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.reallim_const()])), t454])
  let t446 = @tactics.match_mp_tac(@realanalysis.reallim_sub())
  let t445 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == (L : Real) - L"), fn(x442 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s443 = @tactics.subst1_tac(x442)
    fn(x444 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s443(x444)
    }
  })
  let t440 = @simp.asm_rewrite_tac(@list.List([@arith.lt_0(), @arith.suc_sub1()]))
  let t436 = @term_syntax.parse_term("SUC((n : Num))")
  let t437 = @term_syntax.parse_term("0")
  let t438 = @term_syntax.parse_term("(L : Real)")
  let t439 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t438, t437, t436]), @realanalysis.real_sums_offset()))
  let t441 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@realanalysis.real_infsum_unique())), t439), t440), @tactics.all_tac])
  let t435 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_infsum(from(SUC(n)), (f : (Num) -> Real)) == (L : Real) - sum(op_dot_dot(0, n), f)"), fn(x433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x433
    @simp.rewrite_tac(@list.List([th]))
  })
  let t431 = @simp.asm_rewrite_tac(@list.List([]))
  let t430 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums_infsum()]))
  let t432 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("L"), t430), t431), @tactics.all_tac])
  let t429 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((f : (Num) -> Real), (L : Real), from(0))"), fn(x426 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s427 = @tactics.assume_tac(x426)
    fn(x428 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s427(x428)
    }
  })
  let t425 = @simp.abbrev_tac(@term_syntax.parse_term("(L : Real) == real_infsum(from(0), (f : (Num) -> Real))"))
  let t456 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t425), t429), t432), t435), t441), t445), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t446), @tactics.conj_tac), t455)
  tail_infsum_tends_to_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, (∀ i : Num, real_of_num(0) <= f(i)) && real_summable(from(0), f) → op_minus_minus_minus_gt((n : Num) => real_infsum(from(SUC(n)), f), real_of_num(0), sequentially)"), t456))
}

///|
let tail_infsum_tends_to_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAIL_INFSUM_TENDS_TO_ZERO")

///|
/// `TAIL_INFSUM_TENDS_TO_ZERO`
pub fn tail_infsum_tends_to_zero() -> @kernel.Thm {
  tail_infsum_tends_to_zero_c.get()
}

///|
/// FIRST_BOREL_CANTELLI
fn step_31() -> Unit raise {
  let t481 = @simp.simp_tac(@list.List([]))
  let t480 = @simp.asm_rewrite_tac(@list.List([]))
  let t479 = @simp.asm_rewrite_tac(@list.List([]))
  let t482 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@probability_measure.prob_positive())), t479), t480])), t481])
  let t478 = @bool.ispec(@term_syntax.parse_term("(i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i))"), tail_infsum_tends_to_zero())
  let t483 = @tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@equal.conv_rule(@equal.depth_conv(@equal.beta_conv), t478)), @tactics.ants_tac), t482)
  let t475 = @simp.asm_rewrite_tac(@list.List([]))
  let t473 = @term_syntax.parse_term("SUC((N : Num))")
  let t474 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t476 = @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t474, t473]), prob_tail_subadditive())), t475)
  let t470 = @simp.rewrite_tac(@list.List([limsup_subset_tail()]))
  let t469 = @simp.asm_rewrite_tac(@list.List([]))
  let t471 = @tactics.then_tac(@tactics.match_mp_tac(tail_union_in_events()), t469)
  let t468 = @simp.asm_rewrite_tac(@list.List([]))
  let t472 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(limsup_events_in_events()), t468), t471, t470])
  let t467 = @tactics.repeat_tac(@tactics.conj_tac)
  let t477 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_mono()), t467), t472), t476])
  let t466 = @tactics.exists_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), UNIONS({(B : (Num, A) -> Bool)((n : Num)) | n >= SUC((N : Num))}))"))
  let t465 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t484 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)")), t465), t466), @tactics.conj_tac), t477), t483])
  let t464 = @tactics.disch_then(@tactics.match_mp_tac)
  let t461 = @term_syntax.parse_term("(n : Num) => real_infsum(from(SUC(n)), (i : Num) => prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i)))")
  let t462 = @bool.ispecl(@list.List([@term_syntax.parse_term("prob((p : Prob_space[A]), limsup_events((B : (Num, A) -> Bool)))"), t461]), real_le_sequentially())
  let t463 = @tactics.mp_tac(@equal.conv_rule(@equal.depth_conv(@equal.beta_conv), t462))
  let t459 = @simp.asm_rewrite_tac(@list.List([]))
  let t458 = @tactics.match_mp_tac(limsup_events_in_events())
  let t460 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_positive()), t458), t459), @tactics.all_tac])
  let t457 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= real_of_num(0) → x == real_of_num(0)")))
  let t485 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t457), @tactics.conj_tac), t460), t463), t464), @tactics.conj_tac), t484)
  first_borel_cantelli_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, (∀ n : Num, IN(B(n), prob_events(p))) && real_summable(from(0), (i : Num) => prob(p, B(i))) → prob(p, limsup_events(B)) == real_of_num(0)"), t485))
}

///|
let first_borel_cantelli_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIRST_BOREL_CANTELLI")

///|
/// `FIRST_BOREL_CANTELLI`
pub fn first_borel_cantelli() -> @kernel.Thm {
  first_borel_cantelli_c.get()
}

///|
/// indep_events_seq
fn step_32() -> Unit raise {
  indep_events_seq_c.set(@pair.new_definition(@term_syntax.parse_term("(indep_events_seq : (Prob_space[A], (Num, A) -> Bool) -> Bool)((p : Prob_space[A]), (B : (Num, A) -> Bool)) == ((∀ n : Num, IN(B(n), prob_events(p))) && (∀ S : (Num) -> Bool, FINITE(S) && !(S == {}) → prob(p, INTERS(IMAGE(B, S))) == product(S, (i : Num) => prob(p, B(i)))))")))
}

///|
let indep_events_seq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("indep_events_seq")

///|
/// `indep_events_seq`
pub fn indep_events_seq() -> @kernel.Thm {
  indep_events_seq_c.get()
}

///|
/// INTERS_IMAGE_NUMSEG_SUC
fn step_33() -> Unit raise {
  let t487 = @simp.asm_rewrite_tac(@list.List([@sets.image_clauses(), @sets.inters_insert()]))
  let t486 = @simp.asm_simp_tac(@list.List([@iterate.numseg_clauses(), @int.arith_rule(@term_syntax.parse_term("(m : Num) <= SUC((n : Num)) → m <= SUC(n)"))]))
  let t488 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t486), t487)
  inters_image_numseg_suc_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num, A) -> Bool, ∀ m : Num, ∀ n : Num, m <= SUC(n) → INTERS(IMAGE(f, op_dot_dot(m, SUC(n)))) == INTER(f(SUC(n)), INTERS(IMAGE(f, op_dot_dot(m, n))))"), t488))
}

///|
let inters_image_numseg_suc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERS_IMAGE_NUMSEG_SUC")

///|
/// `INTERS_IMAGE_NUMSEG_SUC`
pub fn inters_image_numseg_suc() -> @kernel.Thm {
  inters_image_numseg_suc_c.get()
}

///|
/// INDEP_COMPL_SINGLE_INTER
fn step_34() -> Unit raise {
  let t543 = @simp.rewrite_tac(@list.List([@real.real_sub_rdistrib(), @realax.real_mul_lid()]))
  let t542 = @simp.asm_simp_tac(@list.List([@iterate.product_clauses()]))
  let t540 = @simp.asm_simp_tac(@list.List([@sets.finite_insert(), @sets.not_insert_empty()]))
  let t537 = @term_syntax.parse_term("INSERT((m : Num), (idx : (Num) -> Bool))")
  let t541 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s535 = @tactics.mp_tac(x534)
      fn(x536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s535(x536)
      }
    })(((x538 : @kernel.Thm) => @bool.spec(t537, x538))(x539))
  }), t540), @tactics.all_tac])
  let t533 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTERS(IMAGE((B : (Num, A) -> Bool), INSERT((m : Num), (idx : (Num) -> Bool))))) == product(INSERT(m, idx), (j : Num) => prob(p, B(j)))"), fn(x530 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s531 = @tactics.subst1_tac(x530)
    fn(x532 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s531(x532)
    }
  })
  let t528 = @simp.asm_rewrite_tac(@list.List([]))
  let t525 = @term_syntax.parse_term("(idx : (Num) -> Bool)")
  let t529 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x527 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x522 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s523 = @tactics.mp_tac(x522)
      fn(x524 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s523(x524)
      }
    })(((x526 : @kernel.Thm) => @bool.spec(t525, x526))(x527))
  }), t528), @tactics.all_tac])
  let t521 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTERS(IMAGE((B : (Num, A) -> Bool), (idx : (Num) -> Bool)))) == product(idx, (j : Num) => prob(p, B(j)))"), fn(x518 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s519 = @tactics.subst1_tac(x518)
    fn(x520 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s519(x520)
    }
  })
  let t516 = @sets.set_tac(@list.List([]))
  let t517 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.image_clauses(), @sets.inters_insert()])), t516), @tactics.all_tac])
  let t515 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(INTERS(IMAGE((B : (Num, A) -> Bool), (idx : (Num) -> Bool))), B((m : Num))) == INTERS(IMAGE(B, INSERT(m, idx)))"), fn(x512 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s513 = @tactics.subst1_tac(x512)
    fn(x514 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s513(x514)
    }
  })
  let t511 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_diff()]))
  let t508 = @sets.set_tac(@list.List([]))
  let t509 = @list.List([@meson.asm_meson_tac(@list.List([@probability_measure.prob_event_subset()])), t508])
  let t510 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET(INTERS(IMAGE((B : (Num, A) -> Bool), (idx : (Num) -> Bool))), prob_carrier((p : Prob_space[A])))"), fn(x505 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s506 = @tactics.mp_tac(x505)
    fn(x507 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s506(x507)
    }
  }), t509), @tactics.all_tac])
  let t504 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(DIFF(prob_carrier((p : Prob_space[A])), (B : (Num, A) -> Bool)((m : Num))), INTERS(IMAGE(B, (idx : (Num) -> Bool)))) == DIFF(INTERS(IMAGE(B, idx)), B(m))"), fn(x501 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s502 = @tactics.subst1_tac(x501)
    fn(x503 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s502(x503)
    }
  })
  let t498 = @simp.asm_simp_tac(@list.List([@card.finite_imp_countable(), @sets.finite_image(), @sets.image_eq_empty()]))
  let t497 = @meson.asm_meson_tac(@list.List([]))
  let t499 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_image()])), t497), t498])
  let t500 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_countable_inters_in_events()), @tactics.conj_tac), t499), @tactics.all_tac])
  let t496 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTERS(IMAGE((B : (Num, A) -> Bool), (idx : (Num) -> Bool))), prob_events((p : Prob_space[A])))"), fn(x493 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s494 = @tactics.assume_tac(x493)
    fn(x495 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s494(x495)
    }
  })
  let t490 = @simp.gen_rewrite_rule(fn(x489 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x489
  }, @list.List([indep_events_seq()]))
  let t492 = @tactics.first_assum(fn(x491 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t490(x491))
  })
  let t544 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t492), t496), t500), t504), t510), t511), t515), t517), t521), t529), t533), t541), t542), t543)
  indep_compl_single_inter_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, ∀ m : Num, ∀ idx : (Num) -> Bool, indep_events_seq(p, B) && FINITE(idx) && !(idx == {}) && !IN(m, idx) → prob(p, INTER(DIFF(prob_carrier(p), B(m)), INTERS(IMAGE(B, idx)))) == (real_of_num(1) - prob(p, B(m))) * product(idx, (j : Num) => prob(p, B(j)))"), t544))
}

///|
let indep_compl_single_inter_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_COMPL_SINGLE_INTER")

///|
/// `INDEP_COMPL_SINGLE_INTER`
pub fn indep_compl_single_inter() -> @kernel.Thm {
  indep_compl_single_inter_c.get()
}

///|
/// INDEP_COMPL_INTERS_NUMSEG_BOTH
fn step_35() -> Unit raise {
  let t793 = @tactics.conv_tac(@calc_rat.real_ring)
  let t792 = @simp.asm_simp_tac(@list.List([@products.product_clauses_numseg()]))
  let t791 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= SUC((n : Num))"), fn(x788 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s789 = @tactics.assume_tac(x788)
    fn(x790 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s789(x790)
    }
  })
  let t787 = @simp.asm_simp_tac(@list.List([@iterate.product_clauses()]))
  let t786 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) < SUC(n))"))])), @tactics.all_tac])
  let t785 = @tactics.subgoal_then(@term_syntax.parse_term("!IN(SUC((n : Num)), (extra : (Num) -> Bool))"), fn(x782 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s783 = @tactics.assume_tac(x782)
    fn(x784 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s783(x784)
    }
  })
  let t779 = @simp.simp_tac(@list.List([]))
  let t777 = @int.arith_rule(@term_syntax.parse_term("(n : Num) < SUC(n)"))
  let t778 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) < (j : Num) → n < j")), t777]))
  let t780 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_insert()])), t778), t779])
  let t776 = @simp.asm_simp_tac(@list.List([@sets.finite_insert(), @sets.not_insert_empty()]))
  let t769 = @term_syntax.parse_term("INSERT(SUC((n : Num)), (extra : (Num) -> Bool))")
  let t770 = @term_syntax.parse_term("(m : Num)")
  let t771 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t772 = @list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t771, t770, t769])
  let t775 = @tactics.remove_then("IH2", fn(x774 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x766 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s767 = @tactics.mp_tac(x766)
      fn(x768 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s767(x768)
      }
    })(((x773 : @kernel.Thm) => @bool.specl(t772, x773))(x774))
  })
  let t765 = @simp.asm_rewrite_tac(@list.List([]))
  let t763 = @sets.set_tac(@list.List([]))
  let t762 = @simp.rewrite_tac(@list.List([@sets.image_clauses(), @sets.inters_insert()]))
  let t761 = @simp.expand_tac("D_n")
  let t764 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("E"), t761), t762), t763), @tactics.all_tac])
  let t781 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("INTER((E : (A) -> Bool), (B : (Num, A) -> Bool)(SUC((n : Num)))) == INTER(INTERS(IMAGE((i : Num) => DIFF(prob_carrier((p : Prob_space[A])), B(i)), op_dot_dot((m : Num), n))), INTERS(IMAGE(B, INSERT(SUC(n), (extra : (Num) -> Bool)))))"), fn(x758 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s759 = @tactics.assume_tac(x758)
    fn(x760 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s759(x760)
    }
  }), t764), t765), t775), t776), @tactics.ants_tac), t780), @tactics.all_tac])
  let t757 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTER((E : (A) -> Bool), (B : (Num, A) -> Bool)(SUC((n : Num))))) == product(op_dot_dot((m : Num), n), (i : Num) => real_of_num(1) - prob(p, B(i))) * product(INSERT(SUC(n), (extra : (Num) -> Bool)), (j : Num) => prob(p, B(j)))"), fn(x754 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s755 = @tactics.subst1_tac(x754)
    fn(x756 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s755(x756)
    }
  })
  let t751 = @simp.simp_tac(@list.List([]))
  let t752 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) < (j : Num) → n < j"))])), t751])
  let t750 = @simp.asm_rewrite_tac(@list.List([]))
  let t743 = @term_syntax.parse_term("(extra : (Num) -> Bool)")
  let t744 = @term_syntax.parse_term("(m : Num)")
  let t745 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t746 = @list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t745, t744, t743])
  let t749 = @tactics.remove_then("IH2", fn(x748 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x740 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s741 = @tactics.mp_tac(x740)
      fn(x742 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s741(x742)
      }
    })(((x747 : @kernel.Thm) => @bool.specl(t746, x747))(x748))
  })
  let t739 = @simp.expand_tac("D_n")
  let t753 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("E"), t739), t749), t750), @tactics.ants_tac), t752), @tactics.all_tac])
  let t738 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), (E : (A) -> Bool)) == product(op_dot_dot((m : Num), (n : Num)), (i : Num) => real_of_num(1) - prob(p, (B : (Num, A) -> Bool)(i))) * product((extra : (Num) -> Bool), (j : Num) => prob(p, B(j)))"), fn(x735 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s736 = @tactics.subst1_tac(x735)
    fn(x737 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s736(x737)
    }
  })
  let t734 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_diff()]))
  let t733 = @simp.asm_rewrite_tac(@list.List([]))
  let t731 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t732 = @list.List([@tactics.then_tac(@simp.expand_tac("E"), t731), @tactics.all_tac])
  let t730 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(INTER(DIFF(prob_carrier((p : Prob_space[A])), (B : (Num, A) -> Bool)(SUC((n : Num)))), (D_n : (A) -> Bool)), INTERS(IMAGE(B, (extra : (Num) -> Bool)))) == DIFF((E : (A) -> Bool), B(SUC(n)))"), fn(x727 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s728 = @tactics.assume_tac(x727)
    fn(x729 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s728(x729)
    }
  })
  let t726 = @list.List([@meson.asm_meson_tac(@list.List([@probability_measure.prob_event_subset()])), @tactics.all_tac])
  let t725 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((E : (A) -> Bool), prob_carrier((p : Prob_space[A])))"), fn(x722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s723 = @tactics.assume_tac(x722)
    fn(x724 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s723(x724)
    }
  })
  let t720 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_inter_in_events()]))
  let t721 = @list.List([@tactics.then_tac(@simp.expand_tac("E"), t720), @tactics.all_tac])
  let t719 = @tactics.subgoal_then(@term_syntax.parse_term("IN((E : (A) -> Bool), prob_events((p : Prob_space[A])))"), fn(x716 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s717 = @tactics.assume_tac(x716)
    fn(x718 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s717(x718)
    }
  })
  let t715 = @simp.abbrev_tac(@term_syntax.parse_term("(E : (A) -> Bool) == INTER((D_n : (A) -> Bool), INTERS(IMAGE((B : (Num, A) -> Bool), (extra : (Num) -> Bool))))"))
  let t712 = @simp.asm_simp_tac(@list.List([@card.finite_imp_countable(), @sets.finite_image(), @sets.image_eq_empty()]))
  let t711 = @meson.asm_meson_tac(@list.List([]))
  let t713 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_image()])), t711), t712])
  let t714 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_countable_inters_in_events()), @tactics.conj_tac), t713), @tactics.all_tac])
  let t710 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTERS(IMAGE((B : (Num, A) -> Bool), (extra : (Num) -> Bool))), prob_events((p : Prob_space[A])))"), fn(x707 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s708 = @tactics.assume_tac(x707)
    fn(x709 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s708(x709)
    }
  })
  let t706 = @list.List([@meson.asm_meson_tac(@list.List([@probability_measure.prob_event_subset()])), @tactics.all_tac])
  let t705 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((D_n : (A) -> Bool), prob_carrier((p : Prob_space[A])))"), fn(x702 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s703 = @tactics.assume_tac(x702)
    fn(x704 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s703(x704)
    }
  })
  let t699 = @simp.asm_simp_tac(@list.List([@sets.finite_image(), @iterate.finite_numseg(), @sets.image_eq_empty(), @card.finite_imp_countable(), @iterate.numseg_empty(), @arith.not_lt(), @arith.le_refl()]))
  let t698 = @meson.asm_meson_tac(@list.List([@probability_measure.prob_compl_in_events()]))
  let t700 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_image(), @iterate.in_numseg()])), t698), t699])
  let t697 = @tactics.match_mp_tac(@probability_measure.prob_countable_inters_in_events())
  let t701 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("D_n"), t697), @tactics.conj_tac), t700), @tactics.all_tac])
  let t696 = @tactics.subgoal_then(@term_syntax.parse_term("IN((D_n : (A) -> Bool), prob_events((p : Prob_space[A])))"), fn(x693 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s694 = @tactics.assume_tac(x693)
    fn(x695 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s694(x695)
    }
  })
  let t692 = @simp.abbrev_tac(@term_syntax.parse_term("(D_n : (A) -> Bool) == INTERS(IMAGE((i : Num) => DIFF(prob_carrier((p : Prob_space[A])), (B : (Num, A) -> Bool)(i)), op_dot_dot((m : Num), (n : Num))))"))
  let t691 = @simp.asm_simp_tac(@list.List([inters_image_numseg_suc()]))
  let t688 = @simp.gen_rewrite_rule(fn(x687 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x687
  }, @list.List([indep_events_seq()]))
  let t690 = @tactics.first_assum(fn(x689 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t688(x689))
  })
  let t794 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= (n : Num)"), fn(x684 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s685 = @tactics.assume_tac(x684)
    fn(x686 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s685(x686)
    }
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t690), t691), t692), t696), t701), t705), t706), t710), t714), t715), t719), t721), t725), t726), t730), t732), t733), t734), t738), t753), t757), t781), t785), t786), t787), t791), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t792), t793)
  let t682 = @simp.asm_rewrite_tac(@list.List([]))
  let t681 = @simp.asm_rewrite_tac(@list.List([]))
  let t678 = @term_syntax.parse_term("SUC((n : Num))")
  let t683 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_x_assum(fn(x680 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x675 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s676 = @tactics.mp_tac(x675)
      fn(x677 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s676(x677)
      }
    })(((x679 : @kernel.Thm) => @bool.spec(t678, x679))(x680))
  })), t681), @int.arith_tac), t682])
  let t674 = @tactics.subgoal_then(@term_syntax.parse_term("!IN(SUC((n : Num)), (extra : (Num) -> Bool))"), fn(x671 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s672 = @tactics.assume_tac(x671)
    fn(x673 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s672(x673)
    }
  })
  let t670 = @simp.asm_rewrite_tac(@list.List([]))
  let t669 = @tactics.match_mp_tac(indep_compl_single_inter())
  let t795 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.image_clauses(), @sets.inters_1(), @products.product_sing_numseg(), @products.product_sing()])), t669), t670), t674), t683), t794])
  let t668 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == SUC((n : Num))"))
  let t796 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t668), t795)
  let t665 = @tactics.conv_tac(@calc_rat.real_ring)
  let t664 = @simp.asm_simp_tac(@list.List([@products.product_clauses_numseg()]))
  let t663 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= SUC((n : Num))"), fn(x660 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s661 = @tactics.assume_tac(x660)
    fn(x662 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s661(x662)
    }
  })
  let t658 = @tactics.disch_then(fn(x656 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x656
    @simp.rewrite_tac(@list.List([th, @products.product_sing()]))
  })
  let t655 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @int.asm_arith_tac), @tactics.all_tac])
  let t654 = @simp.asm_rewrite_tac(@list.List([@sets.finite_sing(), @sets.not_insert_empty(), @sets.in_sing()]))
  let t647 = @term_syntax.parse_term("{SUC((n : Num))}")
  let t648 = @term_syntax.parse_term("(m : Num)")
  let t649 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t650 = @list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t649, t648, t647])
  let t653 = @tactics.remove_then("IH2", fn(x652 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x644 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s645 = @tactics.mp_tac(x644)
      fn(x646 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s645(x646)
      }
    })(((x651 : @kernel.Thm) => @bool.specl(t650, x651))(x652))
  })
  let t642 = @simp.rewrite_tac(@list.List([@sets.image_clauses(), @sets.inters_1()]))
  let t643 = @list.List([@tactics.then_tac(@simp.expand_tac("D_n"), t642), @tactics.all_tac])
  let t659 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("INTER((D_n : (A) -> Bool), (B : (Num, A) -> Bool)(SUC((n : Num)))) == INTER(INTERS(IMAGE((i : Num) => DIFF(prob_carrier((p : Prob_space[A])), B(i)), op_dot_dot((m : Num), n))), INTERS(IMAGE(B, {SUC(n)})))"), fn(x639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s640 = @tactics.subst1_tac(x639)
    fn(x641 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s640(x641)
    }
  }), t643), t653), t654), @tactics.ants_tac), t655), t658), @tactics.all_tac])
  let t638 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTER((D_n : (A) -> Bool), (B : (Num, A) -> Bool)(SUC((n : Num))))) == product(op_dot_dot((m : Num), n), (i : Num) => real_of_num(1) - prob(p, B(i))) * prob(p, B(SUC(n)))"), fn(x635 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s636 = @tactics.subst1_tac(x635)
    fn(x637 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s636(x637)
    }
  })
  let t633 = @simp.asm_rewrite_tac(@list.List([]))
  let t627 = @term_syntax.parse_term("(m : Num)")
  let t628 = @term_syntax.parse_term("(B : (Num, A) -> Bool)")
  let t629 = @list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t628, t627])
  let t632 = @tactics.remove_then("IH1", fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s625 = @tactics.mp_tac(x624)
      fn(x626 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s625(x626)
      }
    })(((x630 : @kernel.Thm) => @bool.specl(t629, x630))(x631))
  })
  let t634 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("D_n"), t632), t633), @tactics.all_tac])
  let t623 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), (D_n : (A) -> Bool)) == product(op_dot_dot((m : Num), (n : Num)), (i : Num) => real_of_num(1) - prob(p, (B : (Num, A) -> Bool)(i)))"), fn(x620 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s621 = @tactics.subst1_tac(x620)
    fn(x622 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s621(x622)
    }
  })
  let t619 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_diff()]))
  let t618 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t617 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(DIFF(prob_carrier((p : Prob_space[A])), (B : (Num, A) -> Bool)(SUC((n : Num)))), (D_n : (A) -> Bool)) == DIFF(D_n, B(SUC(n)))"), fn(x614 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s615 = @tactics.subst1_tac(x614)
    fn(x616 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s615(x616)
    }
  })
  let t613 = @list.List([@meson.asm_meson_tac(@list.List([@probability_measure.prob_event_subset()])), @tactics.all_tac])
  let t612 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((D_n : (A) -> Bool), prob_carrier((p : Prob_space[A])))"), fn(x609 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s610 = @tactics.assume_tac(x609)
    fn(x611 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s610(x611)
    }
  })
  let t606 = @simp.asm_simp_tac(@list.List([@sets.finite_image(), @iterate.finite_numseg(), @sets.image_eq_empty(), @card.finite_imp_countable(), @iterate.numseg_empty(), @arith.not_lt(), @arith.le_refl()]))
  let t605 = @meson.asm_meson_tac(@list.List([@probability_measure.prob_compl_in_events()]))
  let t607 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_image(), @iterate.in_numseg()])), t605), t606])
  let t604 = @tactics.match_mp_tac(@probability_measure.prob_countable_inters_in_events())
  let t608 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("D_n"), t604), @tactics.conj_tac), t607), @tactics.all_tac])
  let t603 = @tactics.subgoal_then(@term_syntax.parse_term("IN((D_n : (A) -> Bool), prob_events((p : Prob_space[A])))"), fn(x600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s601 = @tactics.assume_tac(x600)
    fn(x602 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s601(x602)
    }
  })
  let t599 = @simp.abbrev_tac(@term_syntax.parse_term("(D_n : (A) -> Bool) == INTERS(IMAGE((i : Num) => DIFF(prob_carrier((p : Prob_space[A])), (B : (Num, A) -> Bool)(i)), op_dot_dot((m : Num), (n : Num))))"))
  let t598 = @simp.asm_simp_tac(@list.List([inters_image_numseg_suc()]))
  let t595 = @simp.gen_rewrite_rule(fn(x594 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x594
  }, @list.List([indep_events_seq()]))
  let t597 = @tactics.first_assum(fn(x596 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t595(x596))
  })
  let t666 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= (n : Num)"), fn(x591 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s592 = @tactics.assume_tac(x591)
    fn(x593 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s592(x593)
    }
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t597), t598), t599), t603), t608), t612), t613), t617), t618), t619), t623), t634), t638), t659), t663), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t664), t665)
  let t590 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_compl()]))
  let t587 = @simp.gen_rewrite_rule(fn(x586 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x586
  }, @list.List([indep_events_seq()]))
  let t589 = @tactics.first_assum(fn(x588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t587(x588))
  })
  let t667 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.image_clauses(), @sets.inters_1(), @products.product_sing_numseg(), @products.product_sing()])), t589), t590), t666])
  let t585 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == SUC((n : Num))"))
  let t797 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t585), t667), t796])
  let t798 = @tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(@tactics.conjuncts_then2(fn(x578 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s579 = ((x577 : @kernel.Thm) => @tactics.label_tac("IH1", x577))(x578)
    fn(x580 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s579(x580)
    }
  }, fn(x582 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s583 = ((x581 : @kernel.Thm) => @tactics.label_tac("IH2", x581))(x582)
    fn(x584 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s583(x584)
    }
  })), @tactics.conj_tac), t797)
  let t574 = @simp.asm_rewrite_tac(@list.List([]))
  let t573 = @simp.asm_rewrite_tac(@list.List([]))
  let t570 = @term_syntax.parse_term("0")
  let t575 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_x_assum(fn(x572 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x567 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s568 = @tactics.mp_tac(x567)
      fn(x569 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s568(x569)
      }
    })(((x571 : @kernel.Thm) => @bool.spec(t570, x571))(x572))
  })), t573), @int.arith_tac), t574])
  let t566 = @tactics.subgoal_then(@term_syntax.parse_term("!IN(0, (extra : (Num) -> Bool))"), fn(x563 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s564 = @tactics.assume_tac(x563)
    fn(x565 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s564(x565)
    }
  })
  let t562 = @simp.asm_rewrite_tac(@list.List([]))
  let t561 = @tactics.match_mp_tac(indep_compl_single_inter())
  let t560 = @simp.rewrite_tac(@list.List([@products.product_sing_numseg(), @products.product_sing()]))
  let t559 = @simp.rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.image_clauses(), @sets.inters_1()]))
  let t558 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) == 0"), fn(x555 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s556 = @tactics.subst_all_tac(x555)
    fn(x557 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s556(x557)
    }
  })
  let t576 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t558), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t559), t560), t561), t562), t566), t575)
  let t554 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_compl()]))
  let t551 = @simp.gen_rewrite_rule(fn(x550 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x550
  }, @list.List([indep_events_seq()]))
  let t553 = @tactics.first_assum(fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t551(x552))
  })
  let t549 = @simp.rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.image_clauses(), @sets.inters_1(), @products.product_sing_numseg(), @products.product_sing()]))
  let t548 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) == 0"), fn(x545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s546 = @tactics.subst_all_tac(x545)
    fn(x547 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s546(x547)
    }
  })
  let t799 = @tactics.thenl(@nums.induct_tac, @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t548), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t549), t553), t554), t576])), t798]))
  indep_compl_inters_numseg_both_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, (∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, ∀ m : Num, indep_events_seq(p, B) && m <= n → prob(p, INTERS(IMAGE((i : Num) => DIFF(prob_carrier(p), B(i)), op_dot_dot(m, n)))) == product(op_dot_dot(m, n), (i : Num) => real_of_num(1) - prob(p, B(i)))) && (∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, ∀ m : Num, ∀ extra : (Num) -> Bool, indep_events_seq(p, B) && m <= n && FINITE(extra) && !(extra == {}) && (∀ j : Num, IN(j, extra) → n < j) → prob(p, INTER(INTERS(IMAGE((i : Num) => DIFF(prob_carrier(p), B(i)), op_dot_dot(m, n))), INTERS(IMAGE(B, extra)))) == product(op_dot_dot(m, n), (i : Num) => real_of_num(1) - prob(p, B(i))) * product(extra, (j : Num) => prob(p, B(j))))"), t799))
}

///|
let indep_compl_inters_numseg_both_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_COMPL_INTERS_NUMSEG_BOTH")

///|
/// `INDEP_COMPL_INTERS_NUMSEG_BOTH`
pub fn indep_compl_inters_numseg_both() -> @kernel.Thm {
  indep_compl_inters_numseg_both_c.get()
}

///|
/// INDEP_COMPL_INTERS_NUMSEG
fn step_36() -> Unit raise {
  let t800 = @meson.meson_tac(@list.List([indep_compl_inters_numseg_both()]))
  indep_compl_inters_numseg_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, ∀ m : Num, ∀ n : Num, indep_events_seq(p, B) && m <= n → prob(p, INTERS(IMAGE((i : Num) => DIFF(prob_carrier(p), B(i)), op_dot_dot(m, n)))) == product(op_dot_dot(m, n), (i : Num) => real_of_num(1) - prob(p, B(i)))"), t800))
}

///|
let indep_compl_inters_numseg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_COMPL_INTERS_NUMSEG")

///|
/// `INDEP_COMPL_INTERS_NUMSEG`
pub fn indep_compl_inters_numseg() -> @kernel.Thm {
  indep_compl_inters_numseg_c.get()
}

///|
/// PRODUCT_ONE_MINUS_LE_EXP_NEG
fn step_37() -> Unit raise {
  let t825 = @tactics.disch_then(fn(x823 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x823
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t822 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg(), @iterate.sum_neg()]))
  let t820 = @term_syntax.parse_term("op_dot_dot((m : Num), (n : Num))")
  let t821 = @bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => -(f : (Num) -> Real)(i)"), t820]), @transcendentals.real_exp_sum())
  let t826 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.conv_rule(@equal.depth_conv(@equal.beta_conv), t821)), t822), t825), @calc_rat.asm_real_arith_tac])
  let t819 = @tactics.subgoal_then(@term_syntax.parse_term("product(op_dot_dot((m : Num), (n : Num)), (i : Num) => exp(-(f : (Num) -> Real)(i))) == exp(-sum(op_dot_dot(m, n), f))"), fn(x816 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s817 = @tactics.assume_tac(x816)
    fn(x818 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s817(x818)
    }
  })
  let t814 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-(f : (Num) -> Real)((i : Num))"), @transcendentals.real_exp_le_x())), @calc_rat.real_arith_tac)])
  let t813 = @simp.asm_rewrite_tac(@list.List([]))
  let t809 = @term_syntax.parse_term("(i : Num)")
  let t812 = @tactics.first_x_assum(fn(x811 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x806 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s807 = @tactics.mp_tac(x806)
      fn(x808 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s807(x808)
      }
    })(((x810 : @kernel.Thm) => @bool.spec(t809, x810))(x811))
  })
  let t805 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t815 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@products.product_le_numseg()), t805), @tactics.strip_tac), t812), t813), @tactics.strip_tac), @tactics.conj_tac), t814), @tactics.all_tac])
  let t804 = @tactics.subgoal_then(@term_syntax.parse_term("product(op_dot_dot((m : Num), (n : Num)), (i : Num) => real_of_num(1) - (f : (Num) -> Real)(i)) <= product(op_dot_dot(m, n), (i : Num) => exp(-f(i)))"), fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s802 = @tactics.assume_tac(x801)
    fn(x803 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s802(x803)
    }
  })
  let t827 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t804), t815), t819), t826)
  product_one_minus_le_exp_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → real_of_num(0) <= f(i) && f(i) <= real_of_num(1)) → product(op_dot_dot(m, n), (i : Num) => real_of_num(1) - f(i)) <= exp(-sum(op_dot_dot(m, n), f))"), t827))
}

///|
let product_one_minus_le_exp_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRODUCT_ONE_MINUS_LE_EXP_NEG")

///|
/// `PRODUCT_ONE_MINUS_LE_EXP_NEG`
pub fn product_one_minus_le_exp_neg() -> @kernel.Thm {
  product_one_minus_le_exp_neg_c.get()
}

///|
/// NONNEG_PARTIAL_SUMS_UNBOUNDED
fn step_38() -> Unit raise {
  let t849 = @meson.meson_tac(@list.List([]))
  let t847 = @simp.asm_rewrite_tac(@list.List([]))
  let t846 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → (a : Real) <= a + x")))
  let t845 = @simp.rewrite_tac(@list.List([@iterate.sum_clauses_numseg(), @arith.le_0()]))
  let t848 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.gen_tac), t845), t846), t847)
  let t843 = @simp.asm_rewrite_tac(@list.List([]))
  let t842 = @simp.asm_rewrite_tac(@list.List([]))
  let t844 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_pos_le_numseg()), t842), t843])
  let t841 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x < (M : Real) → abs(x) <= abs(M)")))
  let t840 = @tactics.exists_tac(@term_syntax.parse_term("abs((M : Real))"))
  let t850 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.real_bounded(), @sets.forall_in_image(), @sets.in_univ()])), t840), @tactics.gen_tac), t841), @tactics.conj_tac), t844), t848])), t849])
  let t839 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num) => sum(op_dot_dot(0, n), (f : (Num) -> Real))"), @realanalysis.convergent_real_bounded_monotone()))
  let t838 = @simp.rewrite_tac(@list.List([@realanalysis.real_summable(), @realanalysis.real_sums(), @misc.from_inter_numseg()]))
  let t837 = @tactics.undisch_tac(@term_syntax.parse_term("!real_summable(from(0), (f : (Num) -> Real))"))
  let t836 = @simp.rewrite_tac(@list.List([@real.real_not_le()]))
  let t834 = @simp.gen_rewrite_rule(fn(x833 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x833
  }, @list.List([@class.not_exists_thm()]))
  let t851 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x835 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x830 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s831 = @tactics.mp_tac(x830)
      fn(x832 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s831(x832)
      }
    })(t834(x835))
  }), t836), @tactics.disch_tac), t837), t838), t839), @tactics.ants_tac), t850)
  let t852 = @list.List([@meson.asm_meson_tac(@list.List([])), t851])
  let t829 = @class.asm_cases_tac(@term_syntax.parse_term("∃ N : Num, (M : Real) <= sum(op_dot_dot(0, N), (f : (Num) -> Real))"))
  let t828 = @tactics.x_gen_tac(@term_syntax.parse_term("(M : Real)"))
  let t853 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t828), t829), t852)
  nonneg_partial_sums_unbounded_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, (∀ i : Num, real_of_num(0) <= f(i)) && !real_summable(from(0), f) → (∀ M : Real, ∃ N : Num, M <= sum(op_dot_dot(0, N), f))"), t853))
}

///|
let nonneg_partial_sums_unbounded_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NONNEG_PARTIAL_SUMS_UNBOUNDED")

///|
/// `NONNEG_PARTIAL_SUMS_UNBOUNDED`
pub fn nonneg_partial_sums_unbounded() -> @kernel.Thm {
  nonneg_partial_sums_unbounded_c.get()
}

///|
/// PRODUCT_ONE_MINUS_TENDS_TO_ZERO
fn step_39() -> Unit raise {
  let t930 = @simp.asm_simp_tac(@list.List([@transcendentals.exp_log()]))
  let t929 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.real_exp_mono_lt()])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t928 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-sum(op_dot_dot((m : Num), (n : Num)), (f : (Num) -> Real))) < exp(log((e : Real)))"), fn(x925 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s926 = @tactics.mp_tac(x925)
    fn(x927 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s926(x927)
    }
  })
  let t919 = @meson.asm_meson_tac(@list.List([]))
  let t920 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_diff(), @iterate.in_numseg()])), t919)
  let t921 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @iterate.in_numseg()])), @int.arith_tac), t920])
  let t918 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t922 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_subset_simple()), t918), @tactics.conj_tac), t921), @tactics.all_tac])
  let t917 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot((m : Num) + 1, (n : Num)), (f : (Num) -> Real)) <= sum(op_dot_dot(m, n), f)"), fn(x914 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s915 = @tactics.assume_tac(x914)
    fn(x916 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s915(x916)
    }
  })
  let t913 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(m : Num) <= (n : Num)")), @int.arith_tac), @tactics.all_tac])
  let t910 = @term_syntax.parse_term("(n : Num)")
  let t911 = @term_syntax.parse_term("(m : Num)")
  let t912 = @term_syntax.parse_term("0")
  let t923 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t912, t911, t910]), @iterate.sum_combine_r())), @tactics.ants_tac), t913), @tactics.disch_tac), t917), t922), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t909 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(0, (n : Num)), (f : (Num) -> Real)) <= sum(op_dot_dot(0, (m : Num)), f) + sum(op_dot_dot(m, n), f)"), fn(x906 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s907 = @tactics.assume_tac(x906)
    fn(x908 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s907(x908)
    }
  })
  let t902 = @meson.asm_meson_tac(@list.List([]))
  let t903 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_diff(), @iterate.in_numseg()])), t902)
  let t901 = @tactics.undisch_tac(@term_syntax.parse_term("(N0 : Num) <= (n : Num)"))
  let t904 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @iterate.in_numseg()])), t901), @int.arith_tac), t903])
  let t900 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t905 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_subset_simple()), t900), @tactics.conj_tac), t904), @tactics.all_tac])
  let t924 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(0, (N0 : Num)), (f : (Num) -> Real)) <= sum(op_dot_dot(0, (n : Num)), f)"), fn(x897 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s898 = @tactics.assume_tac(x897)
    fn(x899 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s898(x899)
    }
  }), t905), t909), t923), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t896 = @tactics.subgoal_then(@term_syntax.parse_term("-log((e : Real)) < sum(op_dot_dot((m : Num), (n : Num)), (f : (Num) -> Real))"), fn(x893 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s894 = @tactics.assume_tac(x893)
    fn(x895 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s894(x895)
    }
  })
  let t891 = @simp.asm_rewrite_tac(@list.List([]))
  let t890 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t892 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(product_one_minus_le_exp_neg()), t890), @tactics.strip_tac), t891), @tactics.all_tac])
  let t889 = @tactics.exists_tac(@term_syntax.parse_term("exp(-sum(op_dot_dot((m : Num), (n : Num)), (f : (Num) -> Real)))"))
  let t888 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t887 = @simp.asm_rewrite_tac(@list.List([]))
  let t885 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= real_of_num(1) → real_of_num(0) <= real_of_num(1) - x"))]))
  let t886 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@products.product_pos_le_numseg()), @tactics.beta_tac), t885), @tactics.all_tac])
  let t884 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= product(op_dot_dot((m : Num), (n : Num)), (i : Num) => real_of_num(1) - (f : (Num) -> Real)(i))"), fn(x881 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s882 = @tactics.assume_tac(x881)
    fn(x883 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s882(x883)
    }
  })
  let t880 = @simp.rewrite_tac(@list.List([@real.real_sub_rzero(), @realax.real_abs()]))
  let t879 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(N0 : Num) + (m : Num) <= (n : Num)")), @int.arith_tac), @tactics.all_tac])
  let t878 = @tactics.subgoal_then(@term_syntax.parse_term("(N0 : Num) <= (n : Num)"), fn(x875 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s876 = @tactics.assume_tac(x875)
    fn(x877 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s876(x877)
    }
  })
  let t874 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(N0 : Num) + (m : Num) <= (n : Num)")), @int.arith_tac), @tactics.all_tac])
  let t873 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= (n : Num)"), fn(x870 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s871 = @tactics.assume_tac(x870)
    fn(x872 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s871(x872)
    }
  })
  let t869 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t868 = @tactics.exists_tac(@term_syntax.parse_term("(N0 : Num) + (m : Num)"))
  let t865 = @term_syntax.parse_term("(N0 : Num)")
  let t867 = @tactics.disch_then((x866 : @kernel.Thm) => @tactics.x_choose_tac(t865, x866))
  let t861 = @term_syntax.parse_term("-log((e : Real)) + (sum(op_dot_dot(0, (m : Num)), (f : (Num) -> Real)) + real_of_num(1))")
  let t864 = @tactics.disch_then(fn(x863 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x858 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s859 = @tactics.mp_tac(x858)
      fn(x860 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s859(x860)
      }
    })(((x862 : @kernel.Thm) => @bool.spec(t861, x862))(x863))
  })
  let t857 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t856 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(f : (Num) -> Real)"), nonneg_partial_sums_unbounded()))
  let t855 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t854 = @simp.rewrite_tac(@list.List([@realanalysis.reallim_sequentially()]))
  let t931 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t854), t855), @tactics.disch_tac), t856), @tactics.ants_tac), t857), t864), t867), t868), t869), @tactics.disch_tac), t873), t874), t878), t879), t880), t884), t886), t887), t888), t889), @tactics.conj_tac), t892), t896), t924), t928), t929), t930), @calc_rat.real_arith_tac)
  product_one_minus_tends_to_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, (∀ i : Num, real_of_num(0) <= f(i) && f(i) <= real_of_num(1)) && !real_summable(from(0), f) → op_minus_minus_minus_gt((n : Num) => product(op_dot_dot(m, n), (i : Num) => real_of_num(1) - f(i)), real_of_num(0), sequentially)"), t931))
}

///|
let product_one_minus_tends_to_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRODUCT_ONE_MINUS_TENDS_TO_ZERO")

///|
/// `PRODUCT_ONE_MINUS_TENDS_TO_ZERO`
pub fn product_one_minus_tends_to_zero() -> @kernel.Thm {
  product_one_minus_tends_to_zero_c.get()
}

///|
/// TAIL_UNION_PROB_ONE
fn step_40() -> Unit raise {
  let t990 = @simp.asm_rewrite_tac(@list.List([]))
  let t987 = @simp.asm_rewrite_tac(@list.List([]))
  let t988 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_le_1()), t987)
  let t986 = @simp.asm_rewrite_tac(@list.List([]))
  let t989 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_positive()), t986), t988])
  let t991 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.conj_tac), t989), t990])
  let t992 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(product_one_minus_tends_to_zero()), @tactics.conj_tac), t991)
  let t983 = @simp.asm_rewrite_tac(@list.List([]))
  let t982 = @tactics.match_mp_tac(@probability_measure.prob_compl_in_events())
  let t981 = @tactics.match_mp_tac(@probability_measure.prob_le_1())
  let t980 = @simp.rewrite_tac(@list.List([@iterate.product_clauses()]))
  let t979 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.numseg_empty()])), @int.asm_arith_tac), @tactics.all_tac])
  let t984 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot((m : Num), (n : Num)) == {}"), fn(x976 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s977 = @tactics.subst1_tac(x976)
    fn(x978 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s977(x978)
    }
  }), t979), t980), t981), t982), t983)
  let t974 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([indep_compl_inters_numseg()])), @calc_rat.real_arith_tac)
  let t970 = @meson.meson_tac(@list.List([@arith.le_trans()]))
  let t971 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_diff(), @sets.in_inters(), @sets.forall_in_image(), @iterate.in_numseg(), @sets.in_unions(), @sets.in_elim_thm(), @arith.ge()])), t970)
  let t967 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t966 = @tactics.match_mp_tac(@sets.finite_image())
  let t968 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@card.finite_imp_countable()), t966), t967)
  let t965 = @simp.asm_rewrite_tac(@list.List([]))
  let t964 = @tactics.match_mp_tac(@probability_measure.prob_compl_in_events())
  let t963 = @tactics.repeat_tac(@tactics.strip_tac)
  let t969 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image(), @iterate.in_numseg()])), t963), t964), t965), t968])
  let t962 = @simp.asm_rewrite_tac(@list.List([]))
  let t961 = @simp.rewrite_tac(@list.List([@sets.image_eq_empty(), @iterate.numseg_empty(), @arith.not_lt()]))
  let t972 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_countable_inters_in_events()), t961), t962), @tactics.conj_tac), t969)
  let t960 = @simp.asm_rewrite_tac(@list.List([]))
  let t973 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_compl_in_events()), t960), t972, t971])
  let t959 = @tactics.repeat_tac(@tactics.conj_tac)
  let t975 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_mono()), t959), t973), t974])
  let t958 = @tactics.exists_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), INTERS(IMAGE((i : Num) => DIFF(prob_carrier(p), (B : (Num, A) -> Bool)(i)), op_dot_dot((m : Num), (n : Num)))))"))
  let t985 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t958), @tactics.conj_tac), t975), t984])
  let t957 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) <= (n : Num)"))
  let t993 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))), t957), t985), t992])), @calc_rat.real_arith_tac])
  let t955 = @term_syntax.parse_term("(n : Num) => product(op_dot_dot((m : Num), n), (i : Num) => real_of_num(1) - prob((p : Prob_space[A]), (B : (Num, A) -> Bool)(i)))")
  let t956 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("prob((p : Prob_space[A]), DIFF(prob_carrier(p), UNIONS({(B : (Num, A) -> Bool)((n : Num)) | n >= (m : Num)})))"), t955]), real_le_sequentially()))
  let t953 = @simp.asm_rewrite_tac(@list.List([]))
  let t952 = @tactics.match_mp_tac(@probability_measure.prob_compl_in_events())
  let t954 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_positive()), t952), t953), @tactics.all_tac])
  let t951 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= real_of_num(0) → x == real_of_num(0)")))
  let t949 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (x : Real) == real_of_num(0)) == (x == real_of_num(1))"))]))
  let t950 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.first_x_assum(fn(x946 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x946
    let t948 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_compl()]))
    @tactics.then_tac(@tactics.mp_tac(th), t948)
  }), t949)])
  let t945 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), DIFF(prob_carrier(p), UNIONS({(B : (Num, A) -> Bool)((n : Num)) | n >= (m : Num)}))) == real_of_num(0)"), fn(x942 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s943 = @tactics.assume_tac(x942)
    fn(x944 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s943(x944)
    }
  })
  let t940 = @simp.asm_rewrite_tac(@list.List([]))
  let t941 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(tail_union_in_events()), t940), @tactics.all_tac])
  let t939 = @tactics.subgoal_then(@term_syntax.parse_term("IN(UNIONS({(B : (Num, A) -> Bool)((n : Num)) | n >= (m : Num)}), prob_events((p : Prob_space[A])))"), fn(x936 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s937 = @tactics.assume_tac(x936)
    fn(x938 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s937(x938)
    }
  })
  let t933 = @simp.gen_rewrite_rule(fn(x932 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x932
  }, @list.List([indep_events_seq()]))
  let t935 = @tactics.first_assum(fn(x934 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t933(x934))
  })
  let t994 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t935), t939), t941), t945), t950), t951), @tactics.conj_tac), t954), t956), @tactics.ants_tac), t993)
  tail_union_prob_one_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, ∀ m : Num, indep_events_seq(p, B) && !real_summable(from(0), (i : Num) => prob(p, B(i))) → prob(p, UNIONS({B((n : Num)) | n >= m})) == real_of_num(1)"), t994))
}

///|
let tail_union_prob_one_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAIL_UNION_PROB_ONE")

///|
/// `TAIL_UNION_PROB_ONE`
pub fn tail_union_prob_one() -> @kernel.Thm {
  tail_union_prob_one_c.get()
}

///|
/// SECOND_BOREL_CANTELLI
fn step_41() -> Unit raise {
  let t1022 = @tactics.disch_then(fn(x1021 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1018 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1019 = @tactics.accept_tac(x1018)
      fn(x1020 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1019(x1020)
      }
    })(@equal.gsym(x1021))
  })
  let t1017 = @simp.asm_rewrite_tac(@list.List([@metric.trivial_limit_sequentially(), @realanalysis.reallim_const()]))
  let t1013 = @term_syntax.parse_term("prob((p : Prob_space[A]), limsup_events((B : (Num, A) -> Bool)))")
  let t1014 = @term_syntax.parse_term("real_of_num(1)")
  let t1015 = @term_syntax.parse_term("(m : Num) => real_of_num(1)")
  let t1016 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sequentially"), t1015, t1014, t1013]), @realanalysis.reallim_unique()))
  let t1011 = @simp.asm_rewrite_tac(@list.List([indep_events_seq()]))
  let t1010 = @tactics.match_mp_tac(tail_union_prob_one())
  let t1012 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), @tactics.gen_tac), t1010), t1011), @tactics.all_tac])
  let t1009 = @tactics.subgoal_then(@term_syntax.parse_term("((m : Num) => prob((p : Prob_space[A]), UNIONS({(B : (Num, A) -> Bool)((n : Num)) | n >= m}))) == ((m : Num) => real_of_num(1))"), fn(x1006 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1007 = @tactics.subst1_tac(x1006)
    fn(x1008 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1007(x1008)
    }
  })
  let t1005 = @simp.rewrite_tac(@list.List([@equal.gsym(limsup_events())]))
  let t1003 = @simp.rewrite_tac(@list.List([tail_union_decreasing()]))
  let t1002 = @simp.asm_rewrite_tac(@list.List([]))
  let t1004 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(tail_union_in_events())), t1002), t1003])), @tactics.all_tac])
  let t999 = @term_syntax.parse_term("(m : Num) => UNIONS({(B : (Num, A) -> Bool)((n : Num)) | n >= m})")
  let t1000 = @bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t999]), @random_variables.prob_continuity_from_above())
  let t1001 = @tactics.mp_tac(@equal.conv_rule(@equal.depth_conv(@equal.beta_conv), t1000))
  let t996 = @simp.gen_rewrite_rule(fn(x995 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x995
  }, @list.List([indep_events_seq()]))
  let t998 = @tactics.first_assum(fn(x997 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t996(x997))
  })
  let t1023 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t998), t1001), @tactics.ants_tac), t1004), t1005), t1009), t1012), @tactics.disch_tac), t1016), t1017), t1022)
  second_borel_cantelli_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ B : (Num, A) -> Bool, indep_events_seq(p, B) && !real_summable(from(0), (i : Num) => prob(p, B(i))) → prob(p, limsup_events(B)) == real_of_num(1)"), t1023))
}

///|
let second_borel_cantelli_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SECOND_BOREL_CANTELLI")

///|
/// `SECOND_BOREL_CANTELLI`
pub fn second_borel_cantelli() -> @kernel.Thm {
  second_borel_cantelli_c.get()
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
}
