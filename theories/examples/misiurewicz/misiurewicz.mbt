// Translated from upstream Examples/misiurewicz.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/misiurewicz")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// HAS_COMPLEX_DERIVATIVE_CEXP_COMPOSE
fn step_1() -> Unit raise {
  let t13 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t12 = @simp.gen_rewrite_tac(fn(x11 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6 = @equal.rator_conv(x5)
      fn(x7 : @kernel.Term) -> @kernel.Thm raise {
        s6(x7)
      }
    })((fn(x8 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s9 = @equal.land_conv(x8)
      fn(x10 : @kernel.Term) -> @kernel.Thm raise {
        s9(x10)
      }
    })(x11))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t4 = @simp.asm_rewrite_tac(@list.List([]))
  let t3 = @tactics.match_mp_tac(@canal.thm("COMPLEX_DIFF_CHAIN_AT"))
  let t2 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_SYM")]))
  let t1 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t14 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), t2), t3), t4), t12), @canal.complex_diff_tac), t13)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CEXP_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ z : Cart[Real, 2], has_complex_derivative(f, (f' : Cart[Real, 2]), at(z)) → has_complex_derivative((w : Cart[Real, 2]) => cexp(f(w)), f' * cexp(f(z)), at(z))"), t14))
}

///|
/// COMPLEX_DIFFERENTIABLE_CEXP_COMPOSE
fn step_2() -> Unit raise {
  let t15 = @meson.meson_tac(@list.List([@canal.thm("complex_differentiable"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP_COMPOSE")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_CEXP_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ z : Cart[Real, 2], complex_differentiable(f, at(z)) → complex_differentiable((w : Cart[Real, 2]) => cexp(f(w)), at(z))"), t15))
}

///|
/// COMPLEX_DERIVATIVE_CEXP_COMPOSE
fn step_3() -> Unit raise {
  let t18 = @simp.asm_rewrite_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_DIFFERENTIABLE")]))
  let t17 = @tactics.match_mp_tac(thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP_COMPOSE"))
  let t16 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_DERIVATIVE"))
  let t19 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t16), t17), t18)
  thm_store.set("COMPLEX_DERIVATIVE_CEXP_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ z : Cart[Real, 2], complex_differentiable(f, at(z)) → complex_derivative((w : Cart[Real, 2]) => cexp(f(w)), z) == complex_derivative(f, z) * cexp(f(z))"), t19))
}

///|
/// COMPLEX_DIFFERENTIABLE_ITER_CEXP
fn step_4() -> Unit raise {
  let t29 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_DIFFERENTIABLE_CEXP_COMPOSE")]))
  let t28 = @simp.asm_simp_tac(@list.List([@iter.thm("ITER"), @canal.thm("COMPLEX_DIFFERENTIABLE_ID")]))
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x27 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    ((x23 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x20 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s21 = @equal.binder_conv(x20)
      fn(x22 : @kernel.Term) -> @kernel.Thm raise {
        s21(x22)
      }
    }, x23))((fn(x24 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s25 = @equal.land_conv(x24)
      fn(x26 : @kernel.Term) -> @kernel.Thm raise {
        s25(x26)
      }
    })(x27))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))])), @nums.induct_tac), t28), t29)
  thm_store.set("COMPLEX_DIFFERENTIABLE_ITER_CEXP", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], complex_differentiable(ITER(n, cexp), at(z))"), t30))
}

///|
/// CONTINUOUS_ITER_CEXP
fn step_5() -> Unit raise {
  let t31 = @simp.simp_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_IMP_CONTINUOUS_AT"), thm_store.get("COMPLEX_DIFFERENTIABLE_ITER_CEXP")]))
  thm_store.set("CONTINUOUS_ITER_CEXP", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], continuous(ITER(n, cexp), at(z))"), t31))
}

///|
/// HOLOMORPHIC_ON_ITER_CEXP
fn step_6() -> Unit raise {
  let t32 = @simp.simp_tac(@list.List([@canal.thm("HOLOMORPHIC_ON_DIFFERENTIABLE"), @canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_ITER_CEXP")]))
  thm_store.set("HOLOMORPHIC_ON_ITER_CEXP", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : (Cart[Real, 2]) -> Bool, holomorphic_on(ITER(n, cexp), s)"), t32))
}

///|
/// CONTINUOUS_ON_ITER_CEXP
fn step_7() -> Unit raise {
  let t33 = @simp.simp_tac(@list.List([@canal.thm("HOLOMORPHIC_ON_IMP_CONTINUOUS_ON"), thm_store.get("HOLOMORPHIC_ON_ITER_CEXP")]))
  thm_store.set("CONTINUOUS_ON_ITER_CEXP", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : (Cart[Real, 2]) -> Bool, continuous_on(ITER(n, cexp), s)"), t33))
}

///|
/// LEMMA_1
fn step_8() -> Unit raise {
  let t62 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ"), @transcendentals.thm("REAL_EXP_POS_LT"), @transcendentals.thm("REAL_ABS_SIN_BOUND_LE")]))
  let t61 = @simp.rewrite_tac(@list.List([@transcendentals.thm("IM_CEXP"), @transcendentals.thm("NORM_CEXP"), @real.thm("REAL_ABS_MUL"), @transcendentals.thm("REAL_ABS_EXP")]))
  let t60 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t59 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t56 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t57 = @tactics.spec_tac(@term_syntax.parse_term("ITER((n : Num), cexp, (z : Cart[Real, 2]))"), t56)
  let t55 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @real.thm("REAL_LE_RMUL"), @vectors.thm("NORM_POS_LE"), @arith.thm("LE_1")]))
  let t53 = @term_syntax.parse_term("abs(Im(ITER((n : Num), cexp, (z : Cart[Real, 2])))) * norm(cexp(ITER(n, cexp, z)))")
  let t54 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t53)
  let t52 = @simp.asm_rewrite_tac(@list.List([@iter.thm("ITER_POINTLESS"), @trivia.thm("I_DEF"), @trivia.thm("o_DEF"), @canal.thm("COMPLEX_DERIVATIVE_ID"), @complexes.thm("COMPLEX_MUL_LID"), @complexes.thm("COMPLEX_NORM_GE_RE_IM")]))
  let t51 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t50 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_DERIVATIVE_CEXP_COMPOSE"), thm_store.get("COMPLEX_DIFFERENTIABLE_ITER_CEXP"), @class.thm("ETA_AX")]))
  let t49 = @simp.rewrite_tac(@list.List([@iter.thm("ITER")]))
  let t48 = @simp.gen_rewrite_tac(fn(x47 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x43 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x37 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s38 = @equal.rand_conv(x37)
        fn(x39 : @kernel.Term) -> @kernel.Thm raise {
          s38(x39)
        }
      })((fn(x40 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s41 = @equal.rand_conv(x40)
        fn(x42 : @kernel.Term) -> @kernel.Thm raise {
          s41(x42)
        }
      })(x43))
    })((fn(x44 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s45 = @equal.land_conv(x44)
      fn(x46 : @kernel.Term) -> @kernel.Thm raise {
        s45(x46)
      }
    })(x47))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t36 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t34 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t63 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@iter.thm("ITER"), @calc_num.thm("ARITH")]))), t34), t36), t48), t49), t50), t51), t52), t54), t55), t57), t59), @tactics.gen_tac), t60), t61), t62)
  thm_store.set("LEMMA_1", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], 1 <= n → abs(Im(ITER(n, cexp, z))) <= norm(complex_derivative(ITER(n, cexp), z))"), t63))
}

///|
/// LEMMA_2a
fn step_9() -> Unit raise {
  let t82 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_LE_X"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) + (l : Real) + (real_of_num(1) - l) <= (e : Real) * real_of_num(2) / real_of_num(2)) == (real_of_num(1) + x <= e)"))]))
  let t81 = @simp.simp_tac(@list.List([@transcendentals.thm("REAL_EXP_ADD"), @transcendentals.thm("EXP_LOG"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t78 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(z : Real) - (l : Real) == (x : Real) → z == x + l")))
  let t80 = @tactics.first_assum(fn(x79 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s76 = @tactics.subst1_tac(x75)
      fn(x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s76(x77)
      }
    })(t78(x79))
  })
  let t74 = @simp.abbrev_tac(@term_syntax.parse_term("(x : Real) == Re((z : Cart[Real, 2])) - log(real_of_num(2))"))
  let t72 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t71 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_PI3")]))
  let t70 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@realax.thm("REAL_LE_TRANS")))
  let t69 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("COS_ABS")]))
  let t67 = @term_syntax.parse_term("abs(Im((z : Cart[Real, 2])))")
  let t68 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pi / real_of_num(3)"), t67]), @transcendentals.thm("COS_MONO_LE_EQ")))
  let t73 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_LE_LMUL_EQ"), @transcendentals.thm("REAL_EXP_POS_LT")])), t68), t69), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t70), t71), t72)])
  let t65 = @term_syntax.parse_term("exp(Re((z : Cart[Real, 2]))) / real_of_num(2)")
  let t66 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t65)
  let t64 = @simp.rewrite_tac(@list.List([@transcendentals.thm("RE_CEXP"), @realax.thm("real_ge")]))
  let t83 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t64), t66), @tactics.conj_tac), t73), t74), t80), t81), t82)
  thm_store.set("LEMMA_2a", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Im(z)) <= pi / real_of_num(3) → Re(cexp(z)) >= Re(z) + (real_of_num(1) - log(real_of_num(2)))"), t83))
}

///|
/// LEMMA_2b
fn step_10() -> Unit raise {
  let t220 = @simp.rewrite_tac(@list.List([@arith.thm("LE_ADD")]))
  let t219 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t218 = @simp.rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t215 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(m : Real) * (a : Real) <= (b : Real) → (c : Real) >= real_of_num(2) * b → real_of_num(2) * m * a <= c")))
  let t217 = @tactics.first_x_assum(fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t215(x216))
  })
  let t214 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @realax.thm("real_pow"), @realax.thm("REAL_MUL_LID"), @realax.thm("REAL_LE_REFL")]))
  let t212 = @term_syntax.parse_term("(m : Num)")
  let t213 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t212)
  let t209 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(p : Real) < (x : Real) → x <= (a : Real) → a <= p → false")))
  let t211 = @tactics.first_x_assum(fn(x210 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t209(x210))
  })
  let t205 = @term_syntax.parse_term("(N : Num) + (d : Num)")
  let t208 = @tactics.disch_then(fn(x207 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s203 = @tactics.mp_tac(x202)
      fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s203(x204)
      }
    })(((x206 : @kernel.Thm) => @bool.spec(t205, x206))(x207))
  })
  let t199 = @term_syntax.parse_term("(d : Num)")
  let t201 = @tactics.disch_then((x200 : @kernel.Thm) => @tactics.x_choose_tac(t199, x200))
  let t198 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t197 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ")]))
  let t195 = @term_syntax.parse_term("pi / real_of_num(3) / abs(Im(ITER((N : Num), cexp, (z : Cart[Real, 2]))))")
  let t196 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num(2)"), t195]), @real.thm("REAL_ARCH_POW")))
  let t194 = @tactics.undisch_tac(@term_syntax.parse_term("∀ n : Num, abs(Im(ITER(n, cexp, (z : Cart[Real, 2])))) <= pi / real_of_num(3)"))
  let t192 = @simp.asm_rewrite_tac(@list.List([]))
  let t191 = @tactics.match_mp_tac(thm_store.get("LEMMA_2a"))
  let t190 = @simp.rewrite_tac(@list.List([@iter.thm("ITER")]))
  let t187 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(z : Real) + (m : Real) * (l : Real) <= (n : Real) → (s : Real) >= n + l → z + (m + real_of_num(1)) * l <= s")))
  let t189 = @tactics.first_x_assum(fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t187(x188))
  })
  let t185 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t186 = @list.List([@simp.rewrite_tac(@list.List([@iter.thm("ITER"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_LE_REFL")])), t185])
  let t183 = @term_syntax.parse_term("(m : Num)")
  let t184 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t183)
  let t181 = @tactics.mp_tac(@cauchy.thm("LOG2_APPROX_32"))
  let t180 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t179 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t182 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")])), t179), t180), t181), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t177 = @term_syntax.parse_term("Re((z : Cart[Real, 2])) + real_of_num((n : Num)) * (real_of_num(1) - log(real_of_num(2)))")
  let t178 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t177)
  let t175 = @term_syntax.parse_term("Re((z : Cart[Real, 2])) + real_of_num((N : Num)) * (real_of_num(1) - log(real_of_num(2)))")
  let t176 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t175)
  let t174 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_MONO_LE")]))
  let t172 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(5)"))
  let t173 = @simp.once_rewrite_tac(@list.List([@equal.sym(@drule.match_mp(@transcendentals.thm("EXP_LOG"))(t172))]))
  let t171 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t170 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t169 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(5) * (b : Real) <= (u : Real) * (v : Real) → (x : Real) >= real_of_num(2) / real_of_num(5) * u * v → x >= real_of_num(2) * b")))
  let t165 = @term_syntax.parse_term("(n : Num)")
  let t168 = @tactics.remove_then("*", fn(x167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x162 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s163 = @tactics.mp_tac(x162)
      fn(x164 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s163(x164)
      }
    })(((x166 : @kernel.Thm) => @bool.spec(t165, x166))(x167))
  })
  let t161 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t160 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t159 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t155 = @term_syntax.parse_term("log(real_of_num(5)) - Re((z : Cart[Real, 2]))")
  let t158 = @tactics.disch_then(fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x152 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s153 = @tactics.mp_tac(x152)
      fn(x154 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s153(x154)
      }
    })(((x156 : @kernel.Thm) => @bool.spec(t155, x156))(x157))
  })
  let t151 = @list.List([@tactics.then_tac(@tactics.mp_tac(@cauchy.thm("LOG2_APPROX_32")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t193 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("real_of_num(1) - log(real_of_num(2))"), @real.thm("REAL_ARCH"))), @tactics.ants_tac), t151), t158), t159), t160), @tactics.disch_tac), t161), @tactics.disch_tac), t168), t169), t170), t171), t173), t174), t176), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t178), @tactics.conj_tac), t182), t184), @nums.induct_tac), t186), t189), t190), t191), t192), @tactics.all_tac])
  let t150 = @tactics.subgoal_then(@term_syntax.parse_term("∃ N : Num, ∀ n : Num, N <= n → abs(Im(ITER(n + 1, cexp, (z : Cart[Real, 2])))) >= real_of_num(2) * abs(Im(ITER(n, cexp, z)))"), @tactics.choose_tac)
  let t148 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t147 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_NZ")), @transcendentals.thm("REAL_EXP_POS_LT")]))
  let t146 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), @tactics.conj_tac))
  let t145 = @simp.simp_tac(@list.List([@arith.thm("ADD1"), @realax.thm("real_ge"), @real.thm("REAL_NOT_LE"), @calc_int.thm("REAL_ABS_NUM")]))
  let t144 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t140 = @term_syntax.parse_term("(n : Num)")
  let t143 = @tactics.remove_then("*", fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s138 = @tactics.mp_tac(x137)
      fn(x139 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s138(x139)
      }
    })(((x141 : @kernel.Thm) => @bool.spec(t140, x141))(x142))
  })
  let t136 = @list.List([@meson.asm_meson_tac(@list.List([@iter.thm("ITER"), @complexes.thm("real")])), @tactics.all_tac])
  let t149 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_NZ"))])), @nums.induct_tac), t136), t143), t144), t145), @tactics.disch_tac), t146), t147), t148), @tactics.all_tac])
  let t135 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num(0) < abs(Im(ITER(n, cexp, (z : Cart[Real, 2]))))"), fn(x132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s133 = @tactics.assume_tac(x132)
    fn(x134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s133(x134)
    }
  })
  let t130 = @tactics.mp_tac(@transcendentals.thm("PI_APPROX_32"))
  let t129 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE2"))
  let t128 = @list.List([@tactics.all_tac, @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)])
  let t126 = @term_syntax.parse_term("pow(real_of_num(16) / real_of_num(5), 2)")
  let t127 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t126)
  let t125 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LE2"), @calc_rat.real_arith(@term_syntax.parse_term("(pow(pi / real_of_num(3), 2) <= (a : Real)) == (pow(pi, 2) <= real_of_num(9) * a)"))]))
  let t123 = @term_syntax.parse_term("pow(pi / real_of_num(3), 2)")
  let t124 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t123)
  let t122 = @simp.asm_rewrite_tac(@list.List([]))
  let t121 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t120 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @calc_rat.real_arith(@term_syntax.parse_term("(pow((x : Real), 3) / real_of_num(2) <= (a : Real) * x) == (x * pow(x, 2) <= x * (real_of_num(2) * a))"))]))
  let t119 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(e : Real) <= (real_of_num(1) - (a : Real)) * (x : Real) → abs(sin(x) - x / real_of_num(1)) <= e → a * x <= sin(x)")))
  let t113 = @equal.gsym(@complexes.thm("CX_NEG"))
  let t114 = @equal.gsym(@complexes.thm("CX_ADD"))
  let t115 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t116 = @equal.gsym(@complexes.thm("CX_MUL"))
  let t117 = @equal.gsym(@complexes.thm("CX_POW"))
  let t118 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_DIV")), t117, t116, t115, t114, t113, @complexes.thm("COMPLEX_NORM_CX"), @realax.thm("REAL_MUL_LID")]))
  let t112 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_POW_1")]))
  let t111 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_CX"), @calc_int.thm("REAL_ABS_NUM"), @transcendentals.thm("REAL_EXP_0"), @equal.gsym(@transcendentals.thm("CX_SIN"))]))
  let t110 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t109 = @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_SING_NUMSEG")]))
  let t107 = @term_syntax.parse_term("Cx((x : Real))")
  let t108 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("0"), t107]), @transcendentals.thm("TAYLOR_CSIN")))
  let t106 = @tactics.repeat_tac(@tactics.strip_tac)
  let t105 = @simp.simp_tac(@list.List([@realax.thm("real_abs"), @transcendentals.thm("SIN_POS_PI_LE"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= pi / real_of_num(3) → x <= pi"))]))
  let t104 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_NEG"), @calc_int.thm("REAL_ABS_NEG")]))
  let t103 = @tactics.match_mp_tac(@meson.meson(@list.List([@realarith.thm("REAL_LE_NEGTOTAL")]), @term_syntax.parse_term("(∀ x : Real, (P : (Real) -> Bool)(-x) == P(x)) && (∀ x : Real, real_of_num(0) <= x → P(x)) → (∀ x : Real, P(x))")))
  let t101 = @term_syntax.parse_term("(x : Real)")
  let t102 = @tactics.spec_tac(@term_syntax.parse_term("Im(ITER((n : Num), cexp, (z : Cart[Real, 2])))"), t101)
  let t97 = @term_syntax.parse_term("(n : Num)")
  let t100 = @tactics.first_x_assum(fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s95 = @tactics.mp_tac(x94)
      fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s95(x96)
      }
    })(((x98 : @kernel.Thm) => @bool.spec(t97, x98))(x99))
  })
  let t93 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ"), @transcendentals.thm("REAL_EXP_POS_LT")]))
  let t92 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((e : Real) * (x : Real) >= (y : Real) * e * (z : Real)) == (e * (y * z) <= e * x)"))]))
  let t91 = @simp.rewrite_tac(@list.List([@iter.thm("ITER"), @equal.gsym(@arith.thm("ADD1")), @transcendentals.thm("IM_CEXP"), @transcendentals.thm("REAL_ABS_EXP"), @real.thm("REAL_ABS_MUL")]))
  let t131 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t91), t92), t93), t100), t102), t103), t104), t105), t106), t108), t109), t110), t111), t112), t118), t119), t120), t121), t122), t124), t125), t127), @tactics.conj_tac), t128), t129), t130), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t90 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, abs(Im(ITER(n + 1, cexp, (z : Cart[Real, 2])))) >= real_of_num(2) / real_of_num(5) * exp(Re(ITER(n, cexp, z))) * abs(Im(ITER(n, cexp, z)))"), fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s88 = ((x86 : @kernel.Thm) => @tactics.label_tac("*", x86))(x87)
    fn(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s88(x89)
    }
  })
  let t85 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt"), @realarith.thm("REAL_NOT_LT")]))
  let t84 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ n : _, (P : (_) -> Bool)(n)) == ((∀ n : _, !P(n)) → false)"))]))
  let t221 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t84), t85), @tactics.disch_tac), t90), t131), t135), t149), t150), t193), t194), t196), t197), t198), t201), t208), t211), t213), @nums.induct_tac), t214), t217), t218), t219), t220)
  thm_store.set("LEMMA_2b", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !real(z) → (∃ n : Num, abs(Im(ITER(n, cexp, z))) > pi / real_of_num(3))"), t221))
}

///|
/// LEMMA_3
fn step_11() -> Unit raise {
  let t396 = @meson.asm_meson_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(a : Cart[Real, 2]) * (b : Cart[Real, 2]) == Cx(real_of_num(1)) → !(a == Cx(real_of_num(0)))"))]))
  let t395 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ"), @complexes.thm("COMPLEX_NORM_NZ"), @realax.thm("REAL_MUL_LID")]))
  let t394 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) * ((r : Real) / (s : Real)) == r * n / s"))]))
  let t393 = @simp.asm_simp_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_NORM_MUL")), @complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM")]))
  let t392 = @tactics.exists_tac(@term_syntax.parse_term("norm(complex_derivative((f : (Cart[Real, 2]) -> Cart[Real, 2]), (z : Cart[Real, 2])))"))
  let t391 = @tactics.match_mp_tac(@real.thm("REAL_LE_LCANCEL_IMP"))
  let t390 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t387 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((t : (_) -> Bool), IMAGE((f : (_) -> _), (s : (_) -> Bool))) → (∀ x : _, IN(x, s) → (P : (_) -> Bool)(f(x))) → (∀ x : _, IN(x, t) → P(x))")))
  let t389 = @tactics.first_assum(fn(x388 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t387(x388))
  })
  let t386 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("SUBSET")])), @tactics.all_tac])
  let t385 = @simp.rewrite_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_DIFFERENTIABLE")]))
  let t384 = @simp.asm_simp_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_WITHIN_OPEN"), @topology.thm("OPEN_BALL"), @canal.thm("COMPLEX_DIFFERENTIABLE_WITHIN_OPEN")]))
  let t381 = @simp.gen_rewrite_rule(fn(x380 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x380
  }, @list.List([@canal.thm("HOLOMORPHIC_ON_DIFFERENTIABLE")]))
  let t383 = @tactics.first_assum(fn(x382 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x377 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s378 = @tactics.mp_tac(x377)
      fn(x379 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s378(x379)
      }
    })(t381(x382))
  })
  let t375 = @meson.asm_meson_tac(@list.List([@topology.thm("IN_BALL"), @vectors.thm("dist"), @vectors.thm("DIST_SYM"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t374 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ"), @real.thm("REAL_LT_DIV")]))
  let t373 = @simp.gen_rewrite_tac(fn(x370 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s371 = @equal.rand_conv(x370)
    fn(x372 : @kernel.Term) -> @kernel.Thm raise {
      s371(x372)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) / (s : Real) * (r : Real) == r / s * t"))]))
  let t369 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("(s : Real) <= (t : Real) → norm((w : Cart[Real, 2]) - (b : Cart[Real, 2])) <= s → distance((b, w)) <= t")))
  let t368 = @simp.asm_simp_tac(@list.List([@topology.thm("CENTRE_IN_BALL"), @topology.thm("IN_CBALL")]))
  let t364 = @term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2]))")
  let t365 = @list.List([@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])((b : Cart[Real, 2]))"), t364])
  let t376 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x367 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x361 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s362 = @tactics.mp_tac(x361)
      fn(x363 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s362(x363)
      }
    })(((x366 : @kernel.Thm) => @bool.specl(t365, x366))(x367))
  }), t368), t369), t373), t374), t375)])
  let t360 = @simp.rewrite_tac(@list.List([@convex.thm("CONVEX_BALL")]))
  let t356 = @term_syntax.parse_term("(r : Real) / (s : Real)")
  let t357 = @term_syntax.parse_term("ball(((f : (Cart[Real, 2]) -> Cart[Real, 2])((b : Cart[Real, 2])), (t : Real)))")
  let t358 = @term_syntax.parse_term("complex_derivative((g : (Cart[Real, 2]) -> Cart[Real, 2]))")
  let t359 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, 2])"), t358, t357, t356]), @canal.thm("COMPLEX_MVT")))
  let t355 = @tactics.repeat_tac(@tactics.strip_tac)
  let t353 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t354 = @tactics.spec_tac(@term_syntax.parse_term("(z : (Num) -> Cart[Real, 2])((nn : Num))"), t353)
  let t352 = @tactics.x_gen_tac(@term_syntax.parse_term("(nn : Num)"))
  let t351 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t350 = @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM"), @theorems.thm("IMP_IMP")]))
  let t349 = @tactics.undisch_tac(@term_syntax.parse_term("∀ n : Num, IN((z : (Num) -> Cart[Real, 2])(n), ball(((b : Cart[Real, 2]), (r : Real))))"))
  let t348 = @tactics.undisch_tac(@term_syntax.parse_term("∀ n : Num, IN((f : (Cart[Real, 2]) -> Cart[Real, 2])((z : (Num) -> Cart[Real, 2])(n)), ball((f((b : Cart[Real, 2])), (t : Real))))"))
  let t344 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_RMUL_EQ"), @real.thm("REAL_LT_LDIV_EQ"), @realax.thm("REAL_MUL_LID")]))
  let t343 = @simp.gen_rewrite_tac(fn(x340 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s341 = @equal.rand_conv(x340)
    fn(x342 : @kernel.Term) -> @kernel.Thm raise {
      s341(x342)
    }
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t339 = @simp.rewrite_tac(@list.List([@topology.thm("SUBSET_BALLS"), @vectors.thm("DIST_REFL"), @realax.thm("REAL_ADD_LID")]))
  let t337 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("IN((x : _), (s : (_) -> Bool)) → SUBSET(s, (t : (_) -> Bool)) → IN(x, t)")))
  let t345 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t337(x338))
  }), t339), @tactics.disj1_tac), t343), t344)
  let t334 = @simp.asm_simp_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_IMP_CONTINUOUS_AT")]))
  let t333 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t332 = @tactics.disch_then(@tactics.match_mp_tac)
  let t331 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t330 = @term_syntax.parse_term("sequentially")
  let t335 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])"), t330]), @topology.thm("LIM_CONTINUOUS_FUNCTION"))), t331), t332), t333), t334)
  let t329 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t328 = @tactics.match_mp_tac(@topology.thm("LIM_SUBSEQUENCE"))
  let t336 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_ASSOC")])), t328), t329), t335])
  let t327 = @simp.rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t326 = @tactics.exists_tac(@term_syntax.parse_term("o((f : (Cart[Real, 2]) -> Cart[Real, 2]), o((z : (Num) -> Cart[Real, 2]), (r : (Num) -> Num)))"))
  let t346 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @topology.thm("LIM_UNIQUE"))), t326), t327), @tactics.conj_tac), t336), t345])
  let t325 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t324 = @simp.rewrite_tac(@list.List([]))
  let t321 = @simp.gen_rewrite_rule(fn(x318 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s319 = @equal.rand_conv(x318)
    fn(x320 : @kernel.Term) -> @kernel.Thm raise {
      s319(x320)
    }
  }, @list.List([@sets.thm("IN_IMAGE")]))
  let t323 = @tactics.first_x_assum(fn(x322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x315 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s316 = @tactics.mp_tac(x315)
      fn(x317 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s316(x317)
      }
    })(t321(x322))
  })
  let t313 = @term_syntax.parse_term("(r : (Num) -> Num)")
  let t314 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(w : Cart[Real, 2])"), t313]))
  let t312 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t308 = @term_syntax.parse_term("(z : (Num) -> Cart[Real, 2])")
  let t311 = @tactics.disch_then(fn(x310 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x305 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s306 = @tactics.mp_tac(x305)
      fn(x307 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s306(x307)
      }
    })(((x309 : @kernel.Thm) => @bool.spec(t308, x309))(x310))
  })
  let t304 = @simp.rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL")]))
  let t347 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("cball(((b : Cart[Real, 2]), (t : Real) / (s : Real) * (r : Real)))"), @topology.thm("compact"))), t304), t311), t312), t314), @tactics.strip_tac), t323), t324), t325), @tactics.conj_tac), t346)])
  let t303 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN((z : (Num) -> Cart[Real, 2])(n), cball(((b : Cart[Real, 2]), (t : Real) / (s : Real) * (r : Real))))"), fn(x300 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s301 = @tactics.assume_tac(x300)
    fn(x302 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s301(x302)
    }
  })
  let t299 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : (Num) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t298 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t297 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t296 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX"), @theorems.thm("LEFT_AND_EXISTS_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t295 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("FUN_EQ_THM"))]))
  let t294 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_INTER"), @class.thm("SKOLEM_THM"), @theorems.thm("FORALL_AND_THM")]))
  let t292 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSURE_SEQUENTIAL")]))
  let t291 = @simp.asm_rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @realax.thm("REAL_LE_REFL")]))
  let t290 = @simp.asm_simp_tac(@list.List([@topology.thm("CLOSURE_BALL")]))
  let t293 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (t : (_) -> Bool)) → INTER(t, s) == s"))])), t290), t291), t292])
  let t289 = @tactics.subgoal_then(@term_syntax.parse_term("IN((c : Cart[Real, 2]), closure(INTER(IMAGE((f : (Cart[Real, 2]) -> Cart[Real, 2]), ball(((b : Cart[Real, 2]), (r : Real)))), ball((f(b), (t : Real))))))"), fn(x286 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s287 = @tactics.mp_tac(x286)
    fn(x288 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s287(x288)
    }
  })
  let t284 = @simp.asm_rewrite_tac(@list.List([@topology.thm("CENTRE_IN_BALL")]))
  let t281 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("!IN((y : _), IMAGE((f : (_) -> _), (s : (_) -> Bool))) → IN((x : _), s) → !(f(x) == y)")))
  let t283 = @tactics.first_x_assum(fn(x282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t281(x282))
  })
  let t280 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DIST_NZ"))]))
  let t285 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("t"), t280), t283), t284), @tactics.all_tac])
  let t279 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (t : Real)"), fn(x276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s277 = @tactics.assume_tac(x276)
    fn(x278 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s277(x278)
    }
  })
  let t275 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)")))
  let t274 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@real.thm("REAL_NOT_LE")])))
  let t273 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("SUBSET_BALL"), @sets.thm("SUBSET_TRANS")])), @tactics.all_tac])
  let t272 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Real) <= (t : Real)"))
  let t271 = @simp.abbrev_tac(@term_syntax.parse_term("(t : Real) == distance(((f : (Cart[Real, 2]) -> Cart[Real, 2])((b : Cart[Real, 2])), (c : Cart[Real, 2])))"))
  let t267 = @equal.gsym(@sets.thm("SUBSET"))
  let t268 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("IN_BALL")), @real.thm("REAL_NOT_LE"), t267]))
  let t269 = @tactics.then_tac(@simp.gen_rewrite_tac(fn(x266 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x262 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x256 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s257 = @equal.land_conv(x256)
        fn(x258 : @kernel.Term) -> @kernel.Thm raise {
          s257(x258)
        }
      })((fn(x259 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s260 = @equal.rand_conv(x259)
        fn(x261 : @kernel.Term) -> @kernel.Thm raise {
          s260(x261)
        }
      })(x262))
    })((fn(x263 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s264 = @equal.binder_conv(x263)
      fn(x265 : @kernel.Term) -> @kernel.Thm raise {
        s264(x265)
      }
    })(x266))
  }, @list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))])), t268)
  let t255 = @simp.asm_simp_tac(@list.List([@canal.thm("HOLOMORPHIC_ON_DIFFERENTIABLE"), @canal.thm("HOLOMORPHIC_ON_IMP_CONTINUOUS_ON"), @canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN")]))
  let t254 = @simp.rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL")]))
  let t253 = @tactics.match_mp_tac(@topology.thm("COMPACT_CONTINUOUS_IMAGE"))
  let t252 = @tactics.match_mp_tac(@topology.thm("COMPACT_IMP_BOUNDED"))
  let t251 = @simp.simp_tac(@list.List([@sets.thm("IMAGE_SUBSET"), @topology.thm("BALL_SUBSET_CBALL")]))
  let t250 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((f : (Cart[Real, 2]) -> Cart[Real, 2]), cball(((b : Cart[Real, 2]), (r : Real))))"))
  let t249 = @tactics.match_mp_tac(@topology.thm("BOUNDED_SUBSET"))
  let t248 = @simp.rewrite_tac(@list.List([@topology.thm("NOT_BOUNDED_UNIV")]))
  let t244 = @term_syntax.parse_term("(bounded : ((Cart[Real, 2]) -> Bool) -> Bool)")
  let t247 = @tactics.disch_then(fn(x246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s242 = @tactics.mp_tac(x241)
      fn(x243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s242(x243)
      }
    })(((x245 : @kernel.Thm) => @equal.ap_term(t244, x245))(x246))
  })
  let t270 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(DIFF(UNIV, (s : (_) -> Bool)) == {}) == (s == UNIV)"))])), t247), t248), t249), t250), t251), t252), t253), t254), t255), t269])
  let t240 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@topology.thm("OPEN_CLOSED")), @sets.thm("IN_DIFF"), @sets.thm("IN_UNIV")]))
  let t238 = @term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])((b : Cart[Real, 2]))")
  let t239 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("DIFF(UNIV, IMAGE((f : (Cart[Real, 2]) -> Cart[Real, 2]), ball(((b : Cart[Real, 2]), (r : Real)))))"), t238]), @topology.thm("CLOSEST_POINT_EXISTS")))
  let t237 = @simp.abbrev_tac(@term_syntax.parse_term("(c : Cart[Real, 2]) == closest_point(DIFF(UNIV, IMAGE((f : (Cart[Real, 2]) -> Cart[Real, 2]), ball(((b : Cart[Real, 2]), (r : Real))))), f(b))"))
  let t235 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s233 = @tactics.assume_tac(x232)
    fn(x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s233(x234)
    }
  }, @tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)))
  let t236 = @list.List([@simp.asm_simp_tac(@list.List([@canal.thm("HOLOMORPHIC_ON_DIFFERENTIABLE"), @canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN")])), t235])
  let t231 = @simp.asm_rewrite_tac(@list.List([@sets.thm("INJECTIVE_ON_ALT"), @topology.thm("OPEN_BALL")]))
  let t229 = @term_syntax.parse_term("ball(((b : Cart[Real, 2]), (r : Real)))")
  let t230 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])"), t229]), @cauchy.thm("HOLOMORPHIC_ON_INVERSE")))
  let t228 = @tactics.repeat_tac(@tactics.strip_tac)
  let t227 = @simp.rewrite_tac(@list.List([@sets.thm("INJECTIVE_ON_ALT")]))
  let t225 = @term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])")
  let t226 = @tactics.spec_tac(@term_syntax.parse_term("ITER((n : Num), cexp)"), t225)
  let t224 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(n : Num)"), thm_store.get("COMPLEX_DIFFERENTIABLE_ITER_CEXP")))
  let t223 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("BALL_EQ_EMPTY"), @sets.thm("EMPTY_SUBSET")])), @tactics.all_tac])
  let t222 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) <= real_of_num(0) || real_of_num(0) < s")))
  let t397 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t222), t223), t224), t226), t227), t228), t230), t231), @tactics.ants_tac), t236), t237), t239), t240), @tactics.ants_tac), t270), t271), @tactics.strip_tac), t272), t273), t274), t275), t279), t285), t289), t293), t294), t295), t296), t297), t298), t299), t303), t347), t348), t349), t350), t351), t352), t354), t355), t359), t360), @tactics.ants_tac), t376), t383), t384), t385), @tactics.disch_tac), @tactics.conj_tac), t386), t389), t390), @tactics.disch_tac), t391), t392), t393), t394), t395), t396)
  thm_store.set("LEMMA_3", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ b : Cart[Real, 2], ∀ r : Real, ∀ s : Real, real_of_num(0) < r && (∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], IN(w, ball((b, r))) && IN(z, ball((b, r))) && ITER(n, cexp, w) == ITER(n, cexp, z) → w == z) && (∀ z : Cart[Real, 2], IN(z, ball((b, r))) → s <= r * norm(complex_derivative(ITER(n, cexp), z))) → SUBSET(ball((ITER(n, cexp, b), s)), IMAGE(ITER(n, cexp), ball((b, r))))"), t397))
}

///|
/// LEMMA_4
fn step_12() -> Unit raise {
  let t659 = @simp.simp_tac(@list.List([@complexes.thm("IM_DEF"), @vectors.thm("BASIS_COMPONENT"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t658 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_SUB"), @complexes.thm("COMPLEX_CMUL"), @complexes.thm("IM_MUL_CX")]))
  let t657 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])))
  let t655 = @term_syntax.parse_term("(b : Cart[Real, 2])")
  let t656 = @tactics.map_every(fn(x652 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s653 = @tactics.exists_tac(x652)
    fn(x654 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s653(x654)
    }
  }, @list.List([@term_syntax.parse_term("(a : Cart[Real, 2])"), t655]))
  let t651 = @tactics.disch_then(fn(x650 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x650))
  })
  let t649 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Cart[Real, 2])"))
  let t648 = @tactics.disch_then(fn(x647 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x647))
  })
  let t646 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, 2])"))
  let t645 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t643 = @vectors.norm_arith(@term_syntax.parse_term("distance(((w : Cart[Real, 2]), w + (x : Cart[Real, 2]))) == norm(x) && distance((w, w - x)) == norm(x)"))
  let t644 = @simp.simp_tac(@list.List([@topology.thm("IN_BALL"), @vectors.thm("NORM_MUL"), @vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @transcendentals.thm("PI_POS"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < pi → abs(pi / real_of_num(2)) * real_of_num(1) < pi")), t643]))
  let t642 = @tactics.disch_then(fn(x639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x639
    let t641 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(w : Cart[Real, 2]) + op_pct(pi / real_of_num(2), basis(2))"), th_1))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(w : Cart[Real, 2]) - op_pct(pi / real_of_num(2), basis(2))"), th_1)), t641)
  })
  let t638 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t660 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(w : Cart[Real, 2]) == ITER((r : (Num) -> Num)((n : Num)), cexp, (z : Cart[Real, 2]))")), t638), t642), t644), t645), t646), t648), t649), t651), t656), t657), t658), t659), @calc_rat.real_arith_tac)
  let t637 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t636 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ")]))
  let t633 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("pi < (x : Real) → x <= (y : Real) → pi <= y")))
  let t635 = @tactics.first_x_assum(fn(x634 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t633(x634))
  })
  let t632 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t661 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t632])), @tactics.disch_tac), t635), t636), t637), t660])
  let t631 = @simp.asm_rewrite_tac(@list.List([]))
  let t627 = @term_syntax.parse_term("pi")
  let t628 = @term_syntax.parse_term("(r : Real)")
  let t629 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t630 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(r : (Num) -> Num)((n : Num))"), t629, t628, t627]), thm_store.get("LEMMA_3")))
  let t626 = @tactics.exists_tac(@term_syntax.parse_term("(r : (Num) -> Num)((n : Num))"))
  let t623 = @term_syntax.parse_term("(n : Num)")
  let t625 = @tactics.disch_then((x624 : @kernel.Thm) => @tactics.x_choose_tac(t623, x624))
  let t622 = @simp.asm_simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(@real.thm("REAL_LT_LDIV_EQ"))]))
  let t621 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_APPROX_32")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t619 = @term_syntax.parse_term("pi / (r : Real)")
  let t620 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pi / real_of_num(3)"), t619]), @real.thm("REAL_ARCH_POW")))
  let t618 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Real)"))
  let t617 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t613 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t616 = @tactics.disch_then(fn(x615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x610 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s611 = @tactics.mp_tac(x610)
      fn(x612 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s611(x612)
      }
    })(((x614 : @kernel.Thm) => @bool.spec(t613, x614))(x615))
  })
  let t607 = @simp.gen_rewrite_rule(fn(x606 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x606
  }, @list.List([@topology.thm("OPEN_CONTAINS_BALL")]))
  let t609 = @tactics.first_x_assum(fn(x608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x603 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s604 = @tactics.mp_tac(x603)
      fn(x605 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s604(x605)
      }
    })(t607(x608))
  })
  let t600 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t602 = @tactics.disch_then((x601 : @kernel.Thm) => @tactics.x_choose_tac(t600, x601))
  let t597 = @simp.gen_rewrite_rule(fn(x596 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x596
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t599 = @tactics.first_x_assum(fn(x598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x593 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s594 = @tactics.mp_tac(x593)
      fn(x595 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s594(x595)
      }
    })(t597(x598))
  })
  let t591 = @tactics.mp_tac(@transcendentals.thm("PI_APPROX_32"))
  let t590 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t589 = @tactics.disch_then(@tactics.match_mp_tac)
  let t585 = @term_syntax.parse_term("SUC((n : Num))")
  let t583 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("DISJOINT(IMAGE((f : (_) -> _), (s : (_) -> Bool)), (t : (_) -> Bool)) → (∀ P : (_) -> Bool, (∀ z : _, !IN(z, t) → P(z)) → (∀ z : _, IN(z, s) → P(f(z))))")))
  let t588 = @tactics.first_x_assum(fn(x587 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x584 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x580 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s581 = @tactics.mp_tac(x580)
        fn(x582 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s581(x582)
        }
      })(t583(x584))
    })(((x586 : @kernel.Thm) => @bool.spec(t585, x586))(x587))
  })
  let t578 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t579 = @tactics.spec_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"), t578)
  let t577 = @tactics.undisch_tac(@term_syntax.parse_term("IN((z : Cart[Real, 2]), (v : (Cart[Real, 2]) -> Bool))"))
  let t576 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@realax.thm("REAL_LE_TRANS")))
  let t575 = @simp.asm_simp_tac(@list.List([@iter.thm("ITER_ADD"), @arith.thm("SUB_ADD"), @arith.thm("LT_IMP_LE")]))
  let t574 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) < (n : Num) → 1 <= n - m"))]))
  let t568 = @drule.part_match(fn(x567 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x567))
  }, thm_store.get("LEMMA_1"))
  let t563 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real) / real_of_num(3)) == (real_of_num(0) < x)")), @transcendentals.thm("PI_POS"), @real.thm("REAL_POW_LE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t562 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t561 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @complexes.thm("COMPLEX_NORM_MUL")]))
  let t559 = @simp.simp_tac(@list.List([@canal.thm("COMPLEX_DERIVATIVE_CHAIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_ITER_CEXP")]))
  let t558 = @simp.asm_simp_tac(@list.List([@arith.thm("SUB_ADD"), @arith.thm("LT_IMP_LE")]))
  let t560 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @iter.thm("ITER_ADD")])), t558), t559])
  let t557 = @tactics.subgoal_then(@term_syntax.parse_term("ITER((r : (Num) -> Num)(SUC((n : Num))), cexp) == o(ITER(r(SUC(n)) - r(n), cexp), ITER(r(n), cexp))"), fn(x554 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s555 = @tactics.subst1_tac(x554)
    fn(x556 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s555(x556)
    }
  })
  let t552 = @tactics.mp_tac(@transcendentals.thm("PI_APPROX_32"))
  let t551 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t547 = @term_syntax.parse_term("0")
  let t545 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("DISJOINT(IMAGE((f : (_) -> _), (s : (_) -> Bool)), (t : (_) -> Bool)) → (∀ z : _, !IN(z, t) → (P : (_) -> Bool)(z)) → (∀ z : _, IN(z, s) → P(f(z)))")))
  let t550 = @tactics.first_x_assum(fn(x549 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.match_mp_tac(t545(x546))
    })(((x548 : @kernel.Thm) => @bool.spec(t547, x548))(x549))
  })
  let t543 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t544 = @tactics.spec_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"), t543)
  let t542 = @tactics.undisch_tac(@term_syntax.parse_term("IN((z : Cart[Real, 2]), (v : (Cart[Real, 2]) -> Bool))"))
  let t541 = @simp.asm_simp_tac(@list.List([@realax.thm("real_pow"), @arith.thm("LE_1"), thm_store.get("LEMMA_1")]))
  let t540 = @term_syntax.parse_term("abs(Im(ITER((r : (Num) -> Num)(0), cexp, (z : Cart[Real, 2]))))")
  let t553 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t540), t541), t542), t544), t550), t551), t552), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t592 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))), @tactics.disch_tac), t553), t557), t560), t561), t562), t563), fn(x573 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x572 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x570 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x569 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x564 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s565 = @tactics.mp_tac(x564)
            fn(x566 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s565(x566)
            }
          })(t568(x569))
        })(@kernel.rand(x570))
      })((fn(x571 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x571.1
      })(x572))
    })(x573)(x573)
  }), t574), t575), t576), t577), t579), t588), t589), t590), t591), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t539 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], IN(z, (v : (Cart[Real, 2]) -> Bool)) → pow(pi / real_of_num(3), n) <= norm(complex_derivative(ITER((r : (Num) -> Num)(n), cexp), z))"), fn(x536 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s537 = @tactics.assume_tac(x536)
    fn(x538 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s537(x538)
    }
  })
  let t534 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_TRANS")]))
  let t535 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("TRANSITIVE_STEPWISE_LT")), t534), @tactics.all_tac])
  let t533 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → (r : (Num) -> Num)(m) < r(n)"), fn(x530 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s531 = @tactics.assume_tac(x530)
    fn(x532 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s531(x532)
    }
  })
  let t528 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) < (n : Num) → 0 < n"))]))
  let t527 = @tactics.match_mp_tac(@arith.thm("DEPENDENT_CHOICE"))
  let t529 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])), t527), t528), @tactics.all_tac])
  let t526 = @tactics.subgoal_then(@term_syntax.parse_term("∃ r : (Num) -> Num, ((∀ n : Num, 0 < r(n)) && (∀ n : Num, DISJOINT(IMAGE(ITER(r(n), cexp), (v : (Cart[Real, 2]) -> Bool)), {(z : Cart[Real, 2]) | abs(Im(z)) <= pi / real_of_num(3)}))) && (∀ n : Num, r(n) < r(SUC(n)))"), @tactics.strip_assume_tac)
  let t525 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("INJECTIVE_ON_ALT")])))
  let t523 = @simp.asm_rewrite_tac(@list.List([]))
  let t522 = @tactics.match_mp_tac(@floor.thm("REAL_ABS_INTEGER_LEMMA"))
  let t521 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(1) <= real_of_num(2) * x")))
  let t520 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ"), @transcendentals.thm("PI_POS")]))
  let t519 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(pi <= real_of_num(2) * ((x : Real) * pi)) == (pi * real_of_num(1) <= pi * (real_of_num(2) * x))"))]))
  let t518 = @simp.simp_tac(@list.List([@real.thm("REAL_ABS_MUL"), @transcendentals.thm("REAL_ABS_PI"), @calc_int.thm("REAL_ABS_NUM")]))
  let t517 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t515 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t514 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Real) == real_of_num(0)"))
  let t513 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @real.thm("REAL_ADD_SUB"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t512 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Real)"))(@tactics.strip_assume_tac))
  let t509 = @simp.gen_rewrite_rule(fn(x508 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x508
  }, @list.List([@transcendentals.thm("CEXP_EQ")]))
  let t511 = @tactics.first_x_assum(fn(x510 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x505 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s506 = @tactics.mp_tac(x505)
      fn(x507 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s506(x507)
      }
    })(t509(x510))
  })
  let t504 = @simp.asm_rewrite_tac(@list.List([]))
  let t499 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t500 = @list.List([@term_syntax.parse_term("(w : Cart[Real, 2])"), t499])
  let t503 = @tactics.first_x_assum(fn(x502 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x496 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s497 = @tactics.mp_tac(x496)
      fn(x498 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s497(x498)
      }
    })(((x501 : @kernel.Thm) => @bool.specl(t500, x501))(x502))
  })
  let t495 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t494 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t493 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t492 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t491 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t490 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM")]))
  let t489 = @tactics.disch_then(fn(x486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x486
    let t488 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), t488)
  })
  let t485 = @simp.rewrite_tac(@list.List([]))
  let t482 = @drule.match_mp(@class.taut(@term_syntax.parse_term("((p : Bool) → (r : Bool)) → (!p → (q : Bool) → r) → q → r")))
  let t484 = @tactics.first_x_assum(fn(x483 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t482(x483))
  })
  let t481 = @simp.simp_tac(@list.List([@iter.thm("ITER")]))
  let t480 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t478 = @simp.gen_rewrite_rule(fn(x477 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x477
  }, @list.List([@class.thm("NOT_FORALL_THM")]))
  let t524 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x479 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x474 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s475 = @tactics.mp_tac(x474)
      fn(x476 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s475(x476)
      }
    })(t478(x479))
  }), t480), @nums.induct_tac), t481), t484), t485), @tactics.disch_tac), t489), t490), t491), t492), t493), t494), t495), @tactics.strip_tac), t503), t504), t511), t512), t513), t514), t515), t517), t518), t519), t520), t521), t522), t523)])
  let t473 = @class.asm_cases_tac(@term_syntax.parse_term("∀ n : Num, ∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], IN(w, (v : (Cart[Real, 2]) -> Bool)) && IN(z, v) && ITER(n, cexp, w) == ITER(n, cexp, z) → w == z"))
  let t469 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("PI_NZ"), @floor.thm("FLOOR"), @calc_rat.real_field(@term_syntax.parse_term("!(pi == real_of_num(0)) → (x : Real) * pi / pi == x"))]))
  let t468 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 2])"))
  let t470 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t468), @tactics.strip_tac), t469)
  let t465 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ"), @real.thm("REAL_ADD_RDISTRIB"), @real.thm("REAL_DIV_RMUL"), @transcendentals.thm("PI_POS"), @real.thm("REAL_LT_IMP_NZ"), @complexes.thm("IM_ADD"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @real.thm("REAL_LE_LADD")]))
  let t464 = @simp.rewrite_tac(@list.List([@floor.thm("FLOOR")]))
  let t463 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + real_of_num(1) <= (y : Real) && y < floor(y) + real_of_num(1) → x <= floor(y)")))
  let t466 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac]))), t463), t464), t465), @calc_rat.asm_real_arith_tac)
  let t462 = @simp.simp_tac(@list.List([@canal.thm("HOLOMORPHIC_ON_DIFFERENTIABLE"), thm_store.get("COMPLEX_DIFFERENTIABLE_ITER_CEXP"), @canal.thm("HOLOMORPHIC_ON_IMP_CONTINUOUS_ON"), @canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN")]))
  let t461 = @simp.asm_rewrite_tac(@list.List([]))
  let t467 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONNECTED_CONTINUOUS_IMAGE")), t461), t462), t466])
  let t471 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@floor.thm("FLOOR")])), @tactics.conj_tac), t467), t470])
  let t458 = @equal.gsym(@real.thm("REAL_LE_RDIV_EQ"))
  let t459 = @equal.gsym(@real.thm("REAL_LE_LDIV_EQ"))
  let t460 = @simp.simp_tac(@list.List([@transcendentals.thm("PI_POS"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)")), @real.thm("REAL_LT_MUL"), t459, t458]))
  let t457 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @equal.gsym(@complexes.thm("IM_DEF")), @sets.thm("EXISTS_IN_IMAGE")]))
  let t452 = @term_syntax.parse_term("2")
  let t453 = @term_syntax.parse_term("floor(Im(ITER((n : Num), cexp, (w : Cart[Real, 2]))) / pi) * pi")
  let t454 = @term_syntax.parse_term("ITER((n : Num), cexp, (w : Cart[Real, 2]))")
  let t455 = @term_syntax.parse_term("ITER((n : Num), cexp, (z : Cart[Real, 2]))")
  let t456 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE(ITER((n : Num), cexp), (v : (Cart[Real, 2]) -> Bool))"), t455, t454, t453, t452]), @topology.thm("CONNECTED_IVT_COMPONENT")))
  let t451 = @tactics.repeat_tac(@tactics.strip_tac)
  let t450 = @simp.simp_tac(@list.List([@realax.thm("real_abs"), @realarith.thm("REAL_SUB_LE")]))
  let t448 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t449 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(w : Cart[Real, 2])"), t448]))
  let t447 = @list.List([@meson.meson_tac(@list.List([@real.thm("REAL_ABS_SUB")])), @tactics.all_tac])
  let t446 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_LE_TOTAL")]))
  let t445 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, 2]) => (z : Cart[Real, 2]) => Im(ITER((n : Num), cexp, z)) <= Im(ITER(n, cexp, w))"))
  let t444 = @tactics.match_mp_tac(@theorems.thm("WLOG_RELATION"))
  let t443 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t442 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t472 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t442), t443), t444), t445), t446), @tactics.conj_tac), t447), t449), t450), t451), t456), t457), t460), @tactics.ants_tac), t471)])
  let t441 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, ∃ w : Cart[Real, 2], ∃ z : Cart[Real, 2], IN(w, (v : (Cart[Real, 2]) -> Bool)) && IN(z, v) && pi <= abs(Im(ITER(n, cexp, w)) - Im(ITER(n, cexp, z)))"), fn(x438 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s439 = @tactics.mp_tac(x438)
    fn(x440 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s439(x440)
    }
  })
  let t434 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t433 = @simp.asm_simp_tac(@list.List([@complexes.thm("real"), @sets.thm("IN_ELIM_THM")]))
  let t432 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : Cart[Real, 2], real(x) → IN(x, (t : (Cart[Real, 2]) -> Bool))) && IN((z : _), (s : (_) -> Bool)) → real((f : (_) -> Cart[Real, 2])(z)) → !DISJOINT(IMAGE(f, s), t)")))
  let t428 = @term_syntax.parse_term("(d : Num)")
  let t431 = @tactics.first_x_assum(fn(x430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x425 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s426 = @tactics.mp_tac(x425)
      fn(x427 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s426(x427)
      }
    })(((x429 : @kernel.Thm) => @bool.spec(t428, x429))(x430))
  })
  let t424 = @tactics.disch_then(fn(x421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s422 = @tactics.subst1_tac(x421)
    fn(x423 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s422(x423)
    }
  })
  let t420 = @term_syntax.parse_term("(d : Num)")
  let t435 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(q : Num)"), t420])), t424), t431), t432), t433), t434), @calc_rat.real_arith_tac)
  let t418 = @simp.asm_simp_tac(@list.List([@iter.thm("ITER"), @transcendentals.thm("REAL_EXP")]))
  let t417 = @simp.simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @transcendentals.thm("PI_NZ")]))
  let t414 = @drule.match_mp(@transcendentals.thm("SIN_INTEGER_PI"))
  let t416 = @tactics.first_assum(fn(x415 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x411 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s412 = @tactics.mp_tac(x411)
      fn(x413 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s412(x413)
      }
    })(t414(x415))
  })
  let t419 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @iter.thm("ITER"), @complexes.thm("real"), @transcendentals.thm("IM_CEXP"), @realarith.thm("REAL_ENTIRE")])), @tactics.disj2_tac), t416), t417), t418])
  let t436 = @list.List([@tactics.thenl(@tactics.then_tac(@nums.induct_tac, @simp.once_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")]))), t419), t435])
  let t410 = @tactics.subgoal_then(@term_syntax.parse_term("∀ d : Num, real(ITER((n : Num) + SUC(d), cexp, (z : Cart[Real, 2])))"), fn(x407 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s408 = @tactics.assume_tac(x407)
    fn(x409 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s408(x409)
    }
  })
  let t406 = @simp.rewrite_tac(@list.List([@arith.thm("LT_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t437 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), t406), t410), t436)])
  let t405 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, ∃ z : Cart[Real, 2], IN(z, (v : (Cart[Real, 2]) -> Bool)) && integer(Im(ITER(n, cexp, z)) / pi)"), @tactics.strip_assume_tac)
  let t402 = @simp.asm_rewrite_tac(@list.List([@arith.thm("NOT_LE")]))
  let t401 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t400 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t399 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(0, (N : Num))"))
  let t403 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_SUBSET")), t399), t400), t401), t402)
  let t404 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(p : Bool) → p) → p"))), @tactics.disch_tac), t403])
  let t398 = @tactics.subgoal_then(@term_syntax.parse_term("∃ N : Num, ∀ n : Num, N < n → !DISJOINT(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), {(z : Cart[Real, 2]) | abs(Im(z)) <= pi / real_of_num(3)})"), @tactics.strip_assume_tac)
  let t662 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t398), t404), t405), t437), t441), t472), t473), t524), t525), t526), t529), t533), t535), t539), t592), t599), t602), t609), t616), t617), t618), @tactics.strip_tac), t620), @tactics.ants_tac), t621), t622), t625), t626), t630), t631), @tactics.ants_tac), t661)
  thm_store.set("LEMMA_4", @tactics.prove(@term_syntax.parse_term("∀ v : (Cart[Real, 2]) -> Bool, !(v == {}) && open(v) && connected(v) → FINITE({(n : Num) | DISJOINT(IMAGE(ITER(n, cexp), v), {(z : Cart[Real, 2]) | abs(Im(z)) <= pi / real_of_num(3)})})"), t662))
}

///|
/// LEMMA_5
fn step_13() -> Unit raise {
  let t944 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t945 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @int.asm_arith_tac), t944])
  let t943 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(p : Bool) && (r : Bool) → (!p && !(q : Bool) → !r) → q")))
  let t942 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(DIFF((s : (_) -> Bool), (t : (_) -> Bool)) == {}) == SUBSET(s, t)"))]))
  let t941 = @simp.asm_simp_tac(@list.List([@topology.thm("CONNECTED_CONTINUOUS_IMAGE"), thm_store.get("CONTINUOUS_ON_ITER_CEXP")]))
  let t940 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool)")
  let t946 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE(ITER(SUC((n : Num) + (m : Num)), cexp), (v : (Cart[Real, 2]) -> Bool))"), t940]), @topology.thm("CONNECTED_INTER_FRONTIER")))), t941), t942), t943), @tactics.conj_tac), t945)
  let t939 = @tactics.mp_tac(@cauchy.thm("LOG2_APPROX_32"))
  let t936 = @drule.match_mp(thm_store.get("LEMMA_2a"))
  let t938 = @tactics.first_x_assum(fn(x937 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x933 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s934 = @tactics.mp_tac(x933)
      fn(x935 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s934(x935)
      }
    })(t936(x937))
  })
  let t932 = @tactics.repeat_tac(@tactics.strip_tac)
  let t931 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t930 = @tactics.map_every(fn(x927 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s928 = @simp.expand_tac(x927)
    fn(x929 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s928(x929)
    }
  }, @list.List(["h", "s"]))
  let t924 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((u : (_) -> Bool), INTER((w : (_) -> Bool), INTER((h : (_) -> Bool), (s : (_) -> Bool)))) → (∀ x : _, IN(x, h) && IN(x, s) → IN((f : (_) -> _)(x), h)) → SUBSET(IMAGE(f, u), h)")))
  let t926 = @tactics.first_x_assum(fn(x925 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t924(x925))
  })
  let t947 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER_POINTLESS"), @sets.thm("IMAGE_o")])), t926), t930), t931), t932), t938), t939), @calc_rat.asm_real_arith_tac), t946])
  let t923 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t922 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @int.asm_arith_tac), @tactics.disch_tac])
  let t921 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t920 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @sets.thm("SUBSET_INTER")]))
  let t919 = @list.List([@simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @iter.thm("ITER_POINTLESS"), @sets.thm("SUBSET_INTER")])), @tactics.all_tac])
  let t918 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t917 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, SUBSET(IMAGE(ITER((n : Num) + m, cexp), (v : (Cart[Real, 2]) -> Bool)), INTER((w : (Cart[Real, 2]) -> Bool), INTER((h : (Cart[Real, 2]) -> Bool), (s : (Cart[Real, 2]) -> Bool))))"), fn(x914 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s915 = @tactics.mp_tac(x914)
    fn(x916 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s915(x916)
    }
  })
  let t912 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t911 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t909 = @equal.gsym(@iter.thm("ITER_ADD"))
  let t910 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.thm("ADD_SYM")]))(t909)]))
  let t908 = @simp.gen_rewrite_tac(fn(x907 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x903 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x899 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x893 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s894 = @equal.rand_conv(x893)
          fn(x895 : @kernel.Term) -> @kernel.Thm raise {
            s894(x895)
          }
        })((fn(x896 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s897 = @equal.rand_conv(x896)
          fn(x898 : @kernel.Term) -> @kernel.Thm raise {
            s897(x898)
          }
        })(x899))
      })((fn(x900 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s901 = @equal.land_conv(x900)
        fn(x902 : @kernel.Term) -> @kernel.Thm raise {
          s901(x902)
        }
      })(x903))
    })((fn(x904 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s905 = @equal.land_conv(x904)
      fn(x906 : @kernel.Term) -> @kernel.Thm raise {
        s905(x906)
      }
    })(x907))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t892 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t891 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t890 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) > (y : Real)) == !(x <= y)"))]))
  let t889 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t888 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("LEMMA_2b")))
  let t887 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t913 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∃ z : Cart[Real, 2], IN(z, IMAGE(ITER((n : Num), cexp), (v : (Cart[Real, 2]) -> Bool)))"), @tactics.strip_assume_tac), t887), t888), @tactics.ants_tac), t889), t890), t891), t892), t908), t910), t911), t912])
  let t886 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, !SUBSET(IMAGE(ITER((n : Num) + m, cexp), (v : (Cart[Real, 2]) -> Bool)), (s : (Cart[Real, 2]) -> Bool))"), fn(x883 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s884 = @tactics.mp_tac(x883)
    fn(x885 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s884(x885)
    }
  })
  let t882 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(DIFF((s : (_) -> Bool), (t : (_) -> Bool)) == {}) == SUBSET(s, t)"))]))
  let t881 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t880 = @simp.asm_simp_tac(@list.List([@topology.thm("CONNECTED_CONTINUOUS_IMAGE"), thm_store.get("CONTINUOUS_ON_ITER_CEXP"), @class.thm("NOT_IMP")]))
  let t878 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool)")
  let t879 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE(ITER((n : Num), cexp), (v : (Cart[Real, 2]) -> Bool))"), t878]), @topology.thm("CONNECTED_INTER_FRONTIER")))
  let t877 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((m : Num) <= (n : Num)) → n <= m")))
  let t876 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_INTER")]))
  let t875 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t874 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t873 = @simp.pure_once_rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t871 = @sets.set_tac(@list.List([]))
  let t870 = @simp.asm_simp_tac(@list.List([@sets.thm("INFINITE_DIFF_FINITE")]))
  let t869 = @tactics.exists_tac(@term_syntax.parse_term("DIFF({(n : Num) | SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), (h : (Cart[Real, 2]) -> Bool))}, {(n : Num) | !SUBSET(IMAGE(ITER(n, cexp), v), (w : (Cart[Real, 2]) -> Bool))})"))
  let t868 = @tactics.match_mp_tac(@sets.thm("INFINITE_SUPERSET"))
  let t867 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @equal.gsym(@sets.thm("INFINITE"))]))
  let t865 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@sets.thm("FINITE_SUBSET")))
  let t872 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x866 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x862 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s863 = @tactics.mp_tac(x862)
      fn(x864 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s863(x864)
      }
    })(t865(x866))
  }), t867), t868), t869), t870), t871), @tactics.all_tac])
  let t861 = @tactics.subgoal_then(@term_syntax.parse_term("!SUBSET({(n : Num) | SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), INTER((w : (Cart[Real, 2]) -> Bool), (h : (Cart[Real, 2]) -> Bool)))}, op_dot_dot(0, (N : Num)))"), fn(x858 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s859 = @tactics.mp_tac(x858)
    fn(x860 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s859(x860)
    }
  })
  let t856 = @meson.meson_tac(@list.List([]))
  let t855 = @simp.rewrite_tac(@list.List([@sets.thm("DISJOINT"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNION")]))
  let t854 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((N : Num) + 1 <= (n : Num)) == !(n <= N)")), @class.thm("CONTRAPOS_THM")]))
  let t853 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x850 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x850
    let t852 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(N : Num) + 1")), t852)
  }))
  let t849 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("LEMMA_4")])), @tactics.all_tac])
  let t848 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_UNION")]))
  let t847 = @term_syntax.parse_term("UNION({(n : Num) | !SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), (w : (Cart[Real, 2]) -> Bool))}, {(n : Num) | DISJOINT(IMAGE(ITER(n, cexp), v), (s : (Cart[Real, 2]) -> Bool))})")
  let t857 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => n"), t847]), @misc.thm("UPPER_BOUND_FINITE_SET"))), t848), @tactics.ants_tac), t849), t853), t854), t855), t856), @tactics.all_tac])
  let t846 = @tactics.subgoal_then(@term_syntax.parse_term("∃ N : Num, (∀ n : Num, N <= n → !(INTER(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), (s : (Cart[Real, 2]) -> Bool)) == {})) && (∀ n : Num, N <= n → SUBSET(IMAGE(ITER(n, cexp), v), (w : (Cart[Real, 2]) -> Bool)))"), @tactics.strip_assume_tac)
  let t844 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t837 = @drule.part_match(@equal.lhand, @topology.thm("FRONTIER_INTER_SUBSET"))
  let t833 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})"))]))
  let t832 = @simp.expand_tac("w")
  let t831 = @simp.rewrite_tac(@list.List([@topology.thm("FRONTIER_COMPLEMENT")]))
  let t830 = @simp.asm_simp_tac(@list.List([@topology.thm("CONNECTED_CONTINUOUS_IMAGE"), thm_store.get("CONTINUOUS_ON_ITER_CEXP")]))
  let t827 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("CONNECTED_INTER_FRONTIER")))
  let t829 = @tactics.disch_then(fn(x828 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x824 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s825 = @tactics.mp_tac(x824)
      fn(x826 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s825(x826)
      }
    })(t827(x828))
  })
  let t823 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(!(INTER((s : (_) -> Bool), DIFF(UNIV, (t : (_) -> Bool))) == {}) && !(DIFF(s, DIFF(UNIV, t)) == {}) → false) → !SUBSET(s, t) → DISJOINT(s, t)")))
  let t822 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t821 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t820 = @simp.gen_rewrite_tac(fn(x819 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x819
  }, @list.List([@sets.thm("SUBSET")]))
  let t817 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("FINITE_SUBSET")))
  let t845 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x818 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t817(x818))
  }), t820), t821), t822), t823), t829), t830), t831), t832), t833), fn(x843 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x842 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x840 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x839 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x838 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x834 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
              let s835 = @tactics.mp_tac(x834)
              fn(x836 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s835(x836)
              }
            })(t837(x838))
          })(@kernel.rand(x839))
        })(@equal.lhand(x840))
      })((fn(x841 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x841.1
      })(x842))
    })(x843)(x843)
  }), t844), @tactics.all_tac])
  let t816 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(n : Num) | !SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), (w : (Cart[Real, 2]) -> Bool))})"), fn(x813 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s814 = @tactics.assume_tac(x813)
    fn(x815 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s814(x815)
    }
  })
  let t807 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t804 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ z : Cart[Real, 2], (Q : (Cart[Real, 2]) -> Bool)(z) → (P : (Cart[Real, 2]) -> Bool)(z)) → DISJOINT((t : (Cart[Real, 2]) -> Bool), {(z : Cart[Real, 2]) | P(cexp(z))}) → DISJOINT(IMAGE(cexp, t), {(z : Cart[Real, 2]) | Q(z)})")))
  let t805 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1")), @iter.thm("ITER_POINTLESS"), @sets.thm("IMAGE_o")])), t804)
  let t806 = @list.List([@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) → IN(x, (t : (_) -> Bool))) → DISJOINT((u : (_) -> Bool), t) → DISJOINT(u, s)"))), t805])
  let t803 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t802 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t808 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (s' : (_) -> Bool)) && SUBSET((t : (_) -> Bool), (t' : (_) -> Bool)) → SUBSET(UNION(s, t), UNION(s', t'))"))), @tactics.conj_tac), t802), t803), t806), t807), @calc_rat.real_arith_tac)
  let t801 = @simp.asm_simp_tac(@list.List([@topology.thm("CONNECTED_CONTINUOUS_IMAGE"), thm_store.get("CONTINUOUS_ON_ITER_CEXP")]))
  let t800 = @simp.asm_rewrite_tac(@list.List([@topology.thm("FRONTIER_COMPLEMENT")]))
  let t797 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("CONNECTED_INTER_FRONTIER")))
  let t799 = @tactics.disch_then(fn(x798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x794 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s795 = @tactics.mp_tac(x794)
      fn(x796 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s795(x796)
      }
    })(t797(x798))
  })
  let t793 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("!(!(INTER((s : (_) -> Bool), DIFF(UNIV, (t : (_) -> Bool))) == {}) && !(DIFF(s, DIFF(UNIV, t)) == {})) → SUBSET(s, t) || DISJOINT(s, t)")))
  let t809 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.gen_tac), t793), t799), t800), t801), t808])
  let t792 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("((∀ n : _, SUBSET((f : (_, _) -> Bool)(n), (s : (_) -> Bool)) || DISJOINT(f(n), s)) && (∀ n : _, SUBSET(f(n), (t : (_) -> Bool)) || DISJOINT(f(n), t))) && SUBSET(UNION({(n : _) | DISJOINT(f(n), s)}, {(n : _) | DISJOINT(f(n), t)}), (u : (_) -> Bool)) → SUBSET({(n : _) | DISJOINT(f(n), INTER(s, t))}, u)")))
  let t791 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})"))]))
  let t810 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("w"), t791), t792), @tactics.conj_tac), t809)
  let t790 = @sets.set_tac(@list.List([]))
  let t789 = @simp.asm_simp_tac(@list.List([thm_store.get("LEMMA_4"), @sets.thm("FINITE_IMAGE")]))
  let t788 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((n : Num) => n - 1, {(n : Num) | DISJOINT(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), {(z : Cart[Real, 2]) | abs(Im(z)) <= pi / real_of_num(3)})})"))
  let t787 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t786 = @simp.gen_rewrite_tac(fn(x785 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x781 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x777 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x773 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x767 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s768 = @equal.rand_conv(x767)
            fn(x769 : @kernel.Term) -> @kernel.Thm raise {
              s768(x769)
            }
          })((fn(x770 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s771 = @equal.rand_conv(x770)
            fn(x772 : @kernel.Term) -> @kernel.Thm raise {
              s771(x772)
            }
          })(x773))
        })((fn(x774 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s775 = @equal.abs_conv(x774)
          fn(x776 : @kernel.Term) -> @kernel.Thm raise {
            s775(x776)
          }
        })(x777))
      })((fn(x778 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s779 = @equal.binder_conv(x778)
        fn(x780 : @kernel.Term) -> @kernel.Thm raise {
          s779(x780)
        }
      })(x781))
    })((fn(x782 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s783 = @equal.rand_conv(x782)
      fn(x784 : @kernel.Term) -> @kernel.Thm raise {
        s783(x784)
      }
    })(x785))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) == n + 1 - 1"))]))
  let t811 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@sets.thm("FINITE_UNION"), thm_store.get("LEMMA_4")])), t786), t787), t788), t789), t790), t810])
  let t766 = @tactics.exists_tac(@term_syntax.parse_term("UNION({(n : Num) | DISJOINT(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), {(z : Cart[Real, 2]) | abs(Im(z)) <= pi / real_of_num(3)})}, {(n : Num) | DISJOINT(IMAGE(ITER(n + 1, cexp), v), {(z : Cart[Real, 2]) | abs(Im(z)) <= pi / real_of_num(3)})})"))
  let t812 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_SUBSET")), t766), @tactics.conj_tac), t811), @tactics.all_tac])
  let t765 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(n : Num) | DISJOINT(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), (w : (Cart[Real, 2]) -> Bool))})"), fn(x762 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s763 = @tactics.assume_tac(x762)
    fn(x764 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s763(x764)
    }
  })
  let t760 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t759 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(@topology.thm("CLOSURE_SUBSET")))
  let t758 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t757 = @simp.rewrite_tac(@list.List([@topology.thm("CLOSED_CLOSURE"), @transcendentals.thm("CONTINUOUS_ON_CEXP")]))
  let t756 = @tactics.match_mp_tac(@topology.thm("FORALL_IN_CLOSURE"))
  let t755 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t754 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET(IMAGE((f : (_) -> _), (s : (_) -> Bool)), (t : (_) -> Bool)) && SUBSET(IMAGE(f, (u : (_) -> Bool)), (v : (_) -> Bool)) → SUBSET(IMAGE(f, INTER(s, u)), INTER(t, v))")))
  let t753 = @simp.rewrite_tac(@list.List([@topology.thm("FRONTIER_CLOSURES"), @real.thm("REAL_NOT_LE"), @sets.set_rule(@term_syntax.parse_term("DIFF(UNIV, {(x : _) | (P : (_) -> Bool)(x)}) == {(x : _) | !P(x)}"))]))
  let t752 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET(IMAGE((f : (_) -> _), (u : (_) -> Bool)), (t : (_) -> Bool)) → INTER(IMAGE(f, (s : (_) -> Bool)), t) == {} → INTER(s, u) == {}")))
  let t751 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_POINTLESS"), @sets.thm("IMAGE_o")]))
  let t747 = @term_syntax.parse_term("SUC((n : Num))")
  let t750 = @tactics.first_x_assum(fn(x749 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x744 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s745 = @tactics.mp_tac(x744)
      fn(x746 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s745(x746)
      }
    })(((x748 : @kernel.Thm) => @bool.spec(t747, x748))(x749))
  })
  let t761 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t750), t751), t752), t753), t754), @tactics.conj_tac), t755), t756), t757), @tactics.gen_tac), t758), @tactics.disch_tac), t759), t760), @tactics.all_tac])
  let t743 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, INTER(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), frontier({(z : Cart[Real, 2]) | abs(Im(cexp(z))) <= real_of_num(2) * pi})) == {}"), fn(x740 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s741 = @tactics.assume_tac(x740)
    fn(x742 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s741(x742)
    }
  })
  let t738 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_NEG"), @transcendentals.thm("SIN_NPI"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_NEG_0")]))
  let t734 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == (a : Real) → x == a || x == -a")))
  let t735 = @tactics.disj_cases_then(fn(x731 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s732 = @tactics.subst1_tac(x731)
    fn(x733 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s732(x733)
    }
  })
  let t737 = @tactics.disch_then(fn(x736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t735(t734(x736))
  })
  let t730 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @complexes.thm("real"), @transcendentals.thm("IM_CEXP")]))
  let t729 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, (t : (_) -> Bool)) → real((f : (_) -> Cart[Real, 2])(x))) → INTER(IMAGE(f, (s : (_) -> Bool)), real) == {} → INTER(s, t) == {}")))
  let t728 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_POINTLESS"), @sets.thm("IMAGE_o")]))
  let t724 = @term_syntax.parse_term("SUC((n : Num))")
  let t727 = @tactics.first_x_assum(fn(x726 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x721 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s722 = @tactics.mp_tac(x721)
      fn(x723 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s722(x723)
      }
    })(((x725 : @kernel.Thm) => @bool.spec(t724, x725))(x726))
  })
  let t720 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t719 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("IM_DEF"))]))
  let t739 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("IM_DEF"), @convex.thm("FRONTIER_STRIP_COMPONENT_LE")])), t719), t720), t727), t728), t729), t730), @tactics.gen_tac), t737), t738), @tactics.all_tac])
  let t718 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, INTER(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), frontier({(z : Cart[Real, 2]) | abs(Im(z)) <= real_of_num(2) * pi})) == {}"), fn(x715 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s716 = @tactics.assume_tac(x715)
    fn(x717 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s716(x717)
    }
  })
  let t711 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t710 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LE"))
  let t709 = @tactics.subst1_tac(@equal.sym(@real.thm("SQRT_1")))
  let t708 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t712 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), t708), t709), t710), t711)
  let t706 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_MONO_LE")])), @calc_rat.asm_real_arith_tac)
  let t705 = @tactics.mp_tac(@transcendentals.thm("E_APPROX_32"))
  let t704 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE2"))
  let t707 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_N")])), t704), t705), @calc_rat.real_arith_tac), t706])
  let t703 = @term_syntax.parse_term("exp(real_of_num(4) * real_of_num(1))")
  let t713 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t703), @tactics.conj_tac), t707), t712])
  let t702 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (x : Real) && x * real_of_num(1) <= x * (s : Real) → a <= x * s")))
  let t701 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_APPROX_32")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t700 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("pi < real_of_num(4) && pow(real_of_num(2), 4) <= (x : Real) * (y : Real) → real_of_num(2) * pi < x * (y / real_of_num(2))")))
  let t698 = @simp.simp_tac(@list.List([@real.thm("REAL_ABS_REFL"), @real.thm("REAL_LE_DIV"), @real.thm("SQRT_POS_LE"), @realarith.thm("REAL_POS")]))
  let t697 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_NEG"), @transcendentals.thm("SIN_PI3"), @calc_int.thm("REAL_ABS_NEG")]))
  let t694 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == (a : Real) → x == a || x == -a")))
  let t695 = @tactics.disj_cases_then(fn(x691 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s692 = @tactics.subst1_tac(x691)
    fn(x693 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s692(x693)
    }
  })
  let t699 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x696 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t695(t694(x696))
  }), t697), t698), @tactics.all_tac])
  let t690 = @tactics.subgoal_then(@term_syntax.parse_term("abs(sin(Im((z : Cart[Real, 2])))) == sqrt(real_of_num(3)) / real_of_num(2)"), fn(x687 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s688 = @tactics.subst1_tac(x687)
    fn(x689 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s688(x689)
    }
  })
  let t686 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE"), @real.thm("REAL_ABS_MUL"), @transcendentals.thm("REAL_ABS_EXP")]))
  let t685 = @tactics.disch_then(fn(x684 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x681 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s682 = @tactics.mp_tac(x681)
      fn(x683 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s682(x683)
      }
    })(@bool.conjunct2(x684))
  })
  let t680 = @simp.rewrite_tac(@list.List([@transcendentals.thm("IM_CEXP"), @realax.thm("real_gt")]))
  let t679 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t678 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t677 = @tactics.map_every(fn(x674 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s675 = @simp.expand_tac(x674)
    fn(x676 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s675(x676)
    }
  }, @list.List(["h", "w"]))
  let t673 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) && IN(x, (u : (_) -> Bool)) → !IN(x, (t : (_) -> Bool))) → DISJOINT(s, INTER(t, u))")))
  let t672 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("IM_DEF"))]))
  let t671 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_DEF"), @convex.thm("FRONTIER_STRIP_COMPONENT_LE")]))
  let t714 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("s"), t671), t672), t673), t677), t678), t679), t680), @tactics.strip_tac), t685), t686), t690), t699), t700), @tactics.conj_tac), t701), t702), @tactics.conj_tac), t713), @tactics.all_tac])
  let t670 = @tactics.subgoal_then(@term_syntax.parse_term("DISJOINT(frontier((s : (Cart[Real, 2]) -> Bool)), INTER((w : (Cart[Real, 2]) -> Bool), (h : (Cart[Real, 2]) -> Bool)))"), fn(x667 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s668 = @tactics.assume_tac(x667)
    fn(x669 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s668(x669)
    }
  })
  let t664 = @term_syntax.parse_term("(w : (Cart[Real, 2]) -> Bool) == {(z : Cart[Real, 2]) | abs(Im(z)) <= real_of_num(2) * pi && abs(Im(cexp(z))) <= real_of_num(2) * pi}")
  let t665 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool) == {(z : Cart[Real, 2]) | abs(Im(z)) <= pi / real_of_num(3)}")
  let t666 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(h : (Cart[Real, 2]) -> Bool) == {(z : Cart[Real, 2]) | Re(z) > real_of_num(4)}"), t665, t664]))
  let t663 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("NOT_FORALL_THM"))]))
  let t948 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t663), @tactics.disch_tac), t666), t670), t714), t718), t739), t743), t761), t765), t812), t816), t845), t846), t857), t861), t872), t873), t874), t875), t876), @tactics.strip_tac), t877), @tactics.disch_tac), t879), t880), @tactics.conj_tac), t881), t882), @tactics.disch_tac), t886), t913), t917), t918), @nums.induct_tac), t919), t920), t921), @tactics.conj_tac), t922), t923), @tactics.conj_tac), t947)
  thm_store.set("LEMMA_5", @tactics.prove(@term_syntax.parse_term("∀ v : (Cart[Real, 2]) -> Bool, !(v == {}) && open(v) && connected(v) && INFINITE({(n : Num) | SUBSET(IMAGE(ITER(n, cexp), v), {(z : Cart[Real, 2]) | Re(z) > real_of_num(4)})}) → (∃ n : Num, !(INTER(IMAGE(ITER(n, cexp), v), real) == {}))"), t948))
}

///|
/// LEMMA_6
fn step_14() -> Unit raise {
  let t970 = @simp.rewrite_tac(@list.List([@transcendentals.thm("NORM_CEXP"), @transcendentals.thm("REAL_EXP_MONO_LE")]))
  let t969 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @canal.thm("COMPLEX_IN_CBALL_0"), @realax.thm("real_gt"), @realarith.thm("REAL_NOT_LT")]))
  let t966 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("INTER(IMAGE((f : (_) -> _), (s : (_) -> Bool)), (t : (_) -> Bool)) == {} → (∀ x : _, !IN(x, (u : (_) -> Bool)) → IN(f(x), t)) → SUBSET(s, u)")))
  let t968 = @tactics.first_x_assum(fn(x967 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t966(x967))
  })
  let t965 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@iter.thm("ITER_POINTLESS"), @sets.thm("IMAGE_o")])))
  let t964 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD1"), @sets.thm("IN_ELIM_THM")]))
  let t963 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t962 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t961 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t959 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t958 = @simp.rewrite_tac(@list.List([]))
  let t957 = @tactics.match_mp_tac(@nums.thm("num_INDUCTION"))
  let t956 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("IN_ELIM_THM")]))
  let t955 = @simp.gen_rewrite_tac(fn(x954 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x954
  }, @list.List([@sets.thm("SUBSET")]))
  let t953 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_IMAGE")]))
  let t952 = @tactics.exists_tac(@term_syntax.parse_term("INSERT(0, IMAGE((n : Num) => n + 1, {(n : Num) | SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), {(z : Cart[Real, 2]) | Re(z) > real_of_num(4)})}))"))
  let t951 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t950 = @simp.asm_rewrite_tac(@list.List([@sets.thm("INFINITE")]))
  let t949 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(v : (Cart[Real, 2]) -> Bool)"), thm_store.get("LEMMA_5")))
  let t971 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t949), t950), @tactics.disch_tac), t951), t952), t953), t955), t956), t957), t958), t959), t961), @tactics.disch_tac), @tactics.disj2_tac), t962), t963), t964), t965), t968), t969), t970)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ v : (Cart[Real, 2]) -> Bool, !(v == {}) && open(v) && connected(v) && (∀ n : Num, INTER(IMAGE(ITER(n, cexp), v), real) == {}) → FINITE({(n : Num) | INTER(IMAGE(ITER(n, cexp), v), cball((Cx(real_of_num(0)), exp(real_of_num(4))))) == {}})"), t971)
  let t1288 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@topology.thm("IN_BALL")])))
  let t1287 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL")]))])
  let t1286 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1285 = @simp.rewrite_tac(@list.List([@vectors.thm("dist")]))
  let t1284 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1283 = @simp.once_rewrite_tac(@list.List([@vectors.thm("DIST_SYM")]))
  let t1282 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL")]))
  let t1279 = @simp.gen_rewrite_rule(fn(x1278 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1278
  }, @list.List([@sets.thm("SUBSET")]))
  let t1281 = @tactics.first_x_assum(fn(x1280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1279(x1280))
  })
  let t1276 = @equal.gsym(@iter.thm("ITER_ADD"))
  let t1277 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.thm("ADD_SYM")]))(t1276)]))
  let t1275 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 2])"))
  let t1274 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t1273 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1272 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @sets.set_rule(@term_syntax.parse_term("DISJOINT((s : (_) -> Bool), (t : (_) -> Bool)) == (∀ x : _, IN(x, s) → IN(x, DIFF(UNIV, t)))"))]))
  let t1289 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_DIFF")])), t1272), t1273), t1274), @tactics.disch_tac), t1275), @tactics.disch_tac), t1277), t1281), t1282), t1283), t1284), t1285), t1286), @tactics.conj_tac), t1287), t1288), @calc_rat.asm_real_arith_tac)
  let t1271 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_REFL")]))
  let t1270 = @simp.rewrite_tac(@list.List([@arith.thm("EQ_ADD_RCANCEL")]))
  let t1269 = @tactics.match_mp_tac(@arith.thm("WLOG_LT"))
  let t1268 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @iterate.thm("IN_NUMSEG"), @sets.thm("IN_DIFF"), @arith.thm("LE_0"), @arith.thm("NOT_LE")]))
  let t1267 = @simp.simp_tac(@list.List([@sets.thm("INFINITE_DIFF_FINITE"), @sets.thm("num_INFINITE"), @iterate.thm("FINITE_NUMSEG")]))
  let t1290 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("INFINITE_IMAGE")), t1267), t1268), t1269), t1270), t1271), t1289])
  let t1266 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((n : Num) => (r : (Num) -> Num)(n) + (k : Num), DIFF(UNIV, op_dot_dot(0, (N : Num))))"))
  let t1291 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("INFINITE_SUPERSET")), t1266), @tactics.conj_tac), t1290)
  let t1263 = @list.List([@calc_rat.asm_real_arith_tac, @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("INFINITE"))]))])
  let t1262 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t1261 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @convex.thm("CONNECTED_BALL"), @topology.thm("BALL_EQ_EMPTY")]))
  let t1264 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("ball(((w : Cart[Real, 2]), min((b : Real), (c : Real))))"), thm_store.get("LEMMA_4"))), t1261), t1262), @tactics.conj_tac), t1263)
  let t1258 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1259 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("SUBSET_BALLS"), @vectors.thm("DIST_REFL")])), @calc_rat.real_arith_tac), t1258])
  let t1257 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(ball(((w : Cart[Real, 2]), min((b : Real), (c : Real)))), ball((w, c)))"), fn(x1254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1255 = @tactics.mp_tac(x1254)
    fn(x1256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1255(x1256)
    }
  })
  let t1260 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac, @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")])), t1257), t1259)])
  let t1253 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1252 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t1251 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @convex.thm("CONNECTED_BALL"), @topology.thm("BALL_EQ_EMPTY")]))
  let t1265 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("ball(((w : Cart[Real, 2]), min((b : Real), (c : Real))))"), thm_store.get("LEMMA_5"))), t1251), t1252), t1253), t1260), t1264])
  let t1250 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : Real)"))(@tactics.strip_assume_tac))
  let t1249 = @simp.asm_rewrite_tac(@list.List([]))
  let t1245 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1248 = @tactics.disch_then(fn(x1247 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1243 = @tactics.mp_tac(x1242)
      fn(x1244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1243(x1244)
      }
    })(((x1246 : @kernel.Thm) => @bool.spec(t1245, x1246))(x1247))
  })
  let t1239 = @simp.gen_rewrite_rule(fn(x1238 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1238
  }, @list.List([@topology.thm("OPEN_CONTAINS_BALL")]))
  let t1241 = @tactics.first_x_assum(fn(x1240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1235 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1236 = @tactics.mp_tac(x1235)
      fn(x1237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1236(x1237)
      }
    })(t1239(x1240))
  })
  let t1233 = @term_syntax.parse_term("(N : Num)")
  let t1234 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(b : Real)"), t1233]))
  let t1232 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t1228 = @term_syntax.parse_term("(d : Real)")
  let t1231 = @tactics.first_x_assum(fn(x1230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1226 = @tactics.mp_tac(x1225)
      fn(x1227 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1226(x1227)
      }
    })(((x1229 : @kernel.Thm) => @bool.spec(t1228, x1229))(x1230))
  })
  let t1224 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t1223 = @simp.asm_rewrite_tac(@list.List([]))
  let t1218 = @term_syntax.parse_term("(e : Real)")
  let t1219 = @list.List([@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2]))"), t1218])
  let t1222 = @tactics.disch_then(fn(x1221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1215 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1216 = @tactics.mp_tac(x1215)
      fn(x1217 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1216(x1217)
      }
    })(((x1220 : @kernel.Thm) => @bool.specl(t1219, x1220))(x1221))
  })
  let t1214 = @simp.rewrite_tac(@list.List([@topology.thm("continuous_on"), @sets.thm("IN_UNIV")]))
  let t1212 = @term_syntax.parse_term("(UNIV : (Cart[Real, 2]) -> Bool)")
  let t1213 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num)"), t1212]), thm_store.get("CONTINUOUS_ON_ITER_CEXP")))
  let t1211 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e : Real)"))(@tactics.strip_assume_tac))
  let t1209 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("closed")), @complexes.thm("IM_DEF"), @convex.thm("CLOSED_STRIP_COMPONENT_LE")]))
  let t1208 = @simp.expand_tac("s")
  let t1207 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_DEF"), @topology.thm("OPEN_HALFSPACE_COMPONENT_GT")]))
  let t1210 = @tactics.thenl(@tactics.ants_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t1207), t1208), t1209), @tactics.all_tac]))
  let t1204 = @drule.match_mp(@meson.meson(@list.List([@topology.thm("OPEN_CONTAINS_BALL")]), @term_syntax.parse_term("IN(ITER((n : Num), (f : (Cart[Real, _]) -> Cart[Real, _]), (x : Cart[Real, _])), (s : (Cart[Real, _]) -> Bool)) → open(s) → (∃ e : Real, real_of_num(0) < e && SUBSET(ball((ITER(n, f, x), e)), s))")))
  let t1206 = @tactics.first_assum(fn(x1205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1201 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1202 = @tactics.mp_tac(x1201)
      fn(x1203 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1202(x1203)
      }
    })(t1204(x1205))
  })
  let t1198 = @simp.rewrite_rule(@list.List([@sets.thm("IN_UNION")]))
  let t1200 = @tactics.first_x_assum(fn(x1199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.disj_cases_tac(t1198(x1199))
  })
  let t1196 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("RE_CEXP"), @transcendentals.thm("COS_0"), @realarith.thm("REAL_MUL_RID"), @transcendentals.thm("REAL_EXP_LE_X")]))
  let t1195 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@complexes.thm("real")])))
  let t1194 = @simp.asm_rewrite_tac(@list.List([]))
  let t1193 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(g : Real) + (n : Real) <= Re((x : Cart[Real, 2])) && real_of_num(1) + Re(x) <= Re(cexp(x)) → g + (n + real_of_num(1)) <= Re(cexp(x))")))
  let t1192 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("REAL_EXP"), @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t1191 = @simp.asm_rewrite_tac(@list.List([@iter.thm("ITER"), @calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_LE_REFL")]))
  let t1189 = @term_syntax.parse_term("(n : Num)")
  let t1190 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t1189)
  let t1188 = @tactics.exists_tac(@term_syntax.parse_term("real(ITER((n : Num), cexp, (g : (Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2]))))"))
  let t1187 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("∀ p : Bool, p && (q : Bool) → q")))
  let t1186 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + (n : Real) <= (y : Real) → real_of_num(5) - x <= n → y > real_of_num(4)")))
  let t1185 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1184 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1183 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(5) - Re((g : (Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2])))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t1182 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1181 = @simp.expand_tac("h")
  let t1179 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt"), @real.thm("REAL_NOT_LE"), @sets.thm("IN_ELIM_THM")]))
  let t1176 = @drule.match_mp(thm_store.get("LEMMA_2b"))
  let t1178 = @tactics.first_assum(fn(x1177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1174 = @tactics.mp_tac(x1173)
      fn(x1175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1174(x1175)
      }
    })(t1176(x1177))
  })
  let t1180 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @simp.expand_tac("s")), t1178), t1179)])
  let t1172 = @class.asm_cases_tac(@term_syntax.parse_term("real((g : (Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2])))"))
  let t1197 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNIV"), @theorems.thm("EXISTS_OR_THM")])), t1172), t1180), @tactics.disj1_tac), t1181), t1182), t1183), t1184), t1185), t1186), t1187), t1188), t1190), @nums.induct_tac), t1191), t1192), t1193), t1194), t1195), t1196), @tactics.all_tac])
  let t1171 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, IN(ITER(k, cexp, (g : (Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2]))), UNION((h : (Cart[Real, 2]) -> Bool), DIFF(UNIV, (s : (Cart[Real, 2]) -> Bool))))"), @tactics.strip_assume_tac)
  let t1170 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1169 = @simp.asm_rewrite_tac(@list.List([]))
  let t1165 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1168 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x1167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1162 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1163 = @tactics.mp_tac(x1162)
      fn(x1164 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1163(x1164)
      }
    })(((x1166 : @kernel.Thm) => @bool.spec(t1165, x1166))(x1167))
  }))
  let t1159 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1161 = @tactics.disch_then((x1160 : @kernel.Thm) => @tactics.x_choose_tac(t1159, x1160))
  let t1157 = @simp.gen_rewrite_rule(fn(x1156 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1156
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t1292 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1154 = @tactics.mp_tac(x1153)
      fn(x1155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1154(x1155)
      }
    })(t1157(x1158))
  }), t1161), t1168), t1169), t1170), t1171), t1197), t1200), t1206), t1210), t1211), t1213), t1214), t1222), t1223), t1224), t1231), t1232), t1234), @tactics.strip_tac), t1241), t1248), t1249), t1250), t1265), t1291)
  let t1150 = @simp.once_rewrite_tac(@list.List([@vectors.thm("DIST_SYM")]))
  let t1149 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1148 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("distance(((y : Cart[Real, 2]), (x : Cart[Real, 2]))) < (e : Real) / real_of_num(2) → norm((z : Cart[Real, 2]) - y) < e / real_of_num(2) → norm(z - x) < e")))
  let t1147 = @tactics.disch_then(fn(x1144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1144
    let t1146 = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th_1)), t1146)
  })
  let t1143 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MIN")]))
  let t1142 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 2])"))
  let t1141 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1140 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1139 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1138 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t1137 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1136 = @simp.asm_rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL"), @misc.thm("REAL_HALF"), @arith.thm("GE"), @real.thm("REAL_LT_MIN"), @topology.thm("IN_CBALL")]))
  let t1131 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t1132 = @list.List([@term_syntax.parse_term("cball(((w : Cart[Real, 2]), (b : Real)))"), t1131])
  let t1135 = @tactics.first_x_assum(fn(x1134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1129 = @tactics.mp_tac(x1128)
      fn(x1130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1129(x1130)
      }
    })(((x1133 : @kernel.Thm) => @bool.specl(t1132, x1133))(x1134))
  })
  let t1127 = @tactics.exists_tac(@term_syntax.parse_term("min((b : Real), (d : Real) / real_of_num(2))"))
  let t1126 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : Real)"))(@tactics.strip_assume_tac))
  let t1125 = @simp.asm_rewrite_tac(@list.List([]))
  let t1121 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1124 = @tactics.disch_then(fn(x1123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1119 = @tactics.mp_tac(x1118)
      fn(x1120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1119(x1120)
      }
    })(((x1122 : @kernel.Thm) => @bool.spec(t1121, x1122))(x1123))
  })
  let t1115 = @simp.gen_rewrite_rule(fn(x1114 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1114
  }, @list.List([@topology.thm("OPEN_CONTAINS_CBALL")]))
  let t1117 = @tactics.first_x_assum(fn(x1116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1112 = @tactics.mp_tac(x1111)
      fn(x1113 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1112(x1113)
      }
    })(t1115(x1116))
  })
  let t1110 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t1109 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t1105 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t1108 = @tactics.disch_then(fn(x1107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1102 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1103 = @tactics.mp_tac(x1102)
      fn(x1104 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1103(x1104)
      }
    })(((x1106 : @kernel.Thm) => @bool.spec(t1105, x1106))(x1107))
  })
  let t1100 = @simp.rewrite_tac(@list.List([@topology.thm("continuous_at")]))
  let t1101 = @list.List([@meson.asm_meson_tac(@list.List([@topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_AT"), @canal.thm("HOLOMORPHIC_ON_IMP_CONTINUOUS_ON")])), t1100])
  let t1099 = @tactics.subgoal_then(@term_syntax.parse_term("continuous((g : (Cart[Real, 2]) -> Cart[Real, 2]), at((w : Cart[Real, 2])))"), fn(x1096 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1097 = @tactics.mp_tac(x1096)
    fn(x1098 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1097(x1098)
    }
  })
  let t1094 = @term_syntax.parse_term("(e : Real)")
  let t1095 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(w : Cart[Real, 2])"), t1094]))
  let t1093 = @simp.asm_rewrite_tac(@list.List([]))
  let t1092 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, 2])"))
  let t1151 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t1092), @tactics.strip_tac), t1093), t1095), @tactics.strip_tac), t1099), t1101), t1108), t1109), t1110), t1117), t1124), t1125), t1126), t1127), t1135), t1136), t1137), t1138), t1139), t1140), t1141), t1142), t1143), t1147), t1148), t1149), t1150), @calc_rat.asm_real_arith_tac)
  let t1089 = @simp.simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t1088 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_UNWIND_THM2"), @real.thm("REAL_NOT_LE")]))
  let t1087 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!(((p : Bool) && (q : Bool)) && (r : Bool)) == (p → q → !r)"))]))
  let t1086 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, 2])"))
  let t1085 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1084 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t1083 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM"), @class.thm("NOT_EXISTS_THM")]))
  let t1082 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_LZERO"), @vectors.thm("NORM_NEG")]))
  let t1081 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL"), @topology.thm("IN_CBALL"), @class.thm("CONTRAPOS_THM")]))
  let t1080 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_INTER"), @sets.thm("IN_IMAGE"), @sets.thm("NOT_IN_EMPTY")]))
  let t1079 = @simp.expand_tac("d")
  let t1078 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(M : Num) + ((N : Num) + 1) >= N && (M + (N + 1) <= (r : (Num) -> Num)(M + (N + 1)) → !(r(M + (N + 1)) <= M))"))]))
  let t1075 = @drule.match_mp(@misc.thm("MONOTONE_BIGGER"))
  let t1077 = @tactics.first_assum(fn(x1076 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1072 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1073 = @tactics.assume_tac(x1072)
      fn(x1074 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1073(x1074)
      }
    })(t1075(x1076))
  })
  let t1071 = @tactics.disch_then(fn(x1062 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1062
    let t1070 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : (Num) -> Num)((M : Num) + ((N : Num) + 1))"), th))
    let t1067 = @term_syntax.parse_term("(M : Num) + ((N : Num) + 1)")
    @tactics.then_tac(@tactics.disch_then(fn(x1069 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1064 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1065 = @tactics.mp_tac(x1064)
        fn(x1066 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1065(x1066)
        }
      })(((x1068 : @kernel.Thm) => @bool.spec(t1067, x1068))(x1069))
    }), t1070)
  })
  let t1061 = @tactics.x_gen_tac(@term_syntax.parse_term("(M : Num)"))
  let t1060 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @sets.thm("FORALL_IN_GSPEC")]))
  let t1058 = @drule.match_mp(@misc.thm("UPPER_BOUND_FINITE_SET"))
  let t1055 = @term_syntax.parse_term("(n : Num) => n")
  let t1090 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1059 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1057 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1052 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1053 = @tactics.mp_tac(x1052)
        fn(x1054 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1053(x1054)
        }
      })(((x1056 : @kernel.Thm) => @bool.ispec(t1055, x1056))(x1057))
    })(t1058(x1059))
  }), t1060), t1061), t1071), t1077), t1078), t1079), t1080), t1081), t1082), t1083), t1084), t1085), t1086), t1087), t1088), t1089)
  let t1051 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1050 = @term_syntax.parse_term("(b : Real)")
  let t1091 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(w : Cart[Real, 2])"), t1050]), @topology.thm("BALL_SUBSET_CBALL"))), t1051), t1090])
  let t1049 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t1048 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @convex.thm("CONNECTED_BALL"), @topology.thm("BALL_EQ_EMPTY")]))
  let t1047 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("ball(((w : Cart[Real, 2]), (b : Real)))"), lemma))
  let t1046 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t1045 = @simp.asm_rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL"), @class.thm("NOT_EXISTS_THM")]))
  let t1040 = @term_syntax.parse_term("exp(real_of_num(4))")
  let t1041 = @list.List([@term_syntax.parse_term("cball(((w : Cart[Real, 2]), (b : Real)))"), t1040])
  let t1044 = @tactics.disch_then(fn(x1043 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1037 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1038 = @tactics.mp_tac(x1037)
      fn(x1039 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1038(x1039)
      }
    })(((x1042 : @kernel.Thm) => @bool.specl(t1041, x1042))(x1043))
  })
  let t1036 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : Real)"))(@tactics.strip_assume_tac))
  let t1035 = @simp.asm_rewrite_tac(@list.List([]))
  let t1031 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1034 = @tactics.disch_then(fn(x1033 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1028 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1029 = @tactics.mp_tac(x1028)
      fn(x1030 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1029(x1030)
      }
    })(((x1032 : @kernel.Thm) => @bool.spec(t1031, x1032))(x1033))
  })
  let t1025 = @simp.gen_rewrite_rule(fn(x1024 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1024
  }, @list.List([@topology.thm("OPEN_CONTAINS_CBALL")]))
  let t1027 = @tactics.first_x_assum(fn(x1026 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1021 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1022 = @tactics.mp_tac(x1021)
      fn(x1023 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1022(x1023)
      }
    })(t1025(x1026))
  })
  let t1018 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1020 = @tactics.disch_then((x1019 : @kernel.Thm) => @tactics.x_choose_tac(t1018, x1019))
  let t1015 = @simp.gen_rewrite_rule(fn(x1014 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1014
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t1017 = @tactics.first_x_assum(fn(x1016 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1011 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1012 = @tactics.mp_tac(x1011)
      fn(x1013 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1012(x1013)
      }
    })(t1015(x1016))
  })
  let t1152 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(q : Bool) → (p : Bool) && q → (r : Bool)"))), t1017), t1020), t1027), t1034), t1035), t1036), t1044), t1045), t1046), t1047), t1048), t1049), @tactics.ants_tac), t1091), t1151])
  let t1010 = @tactics.disch_then(@tactics.disj_cases_then(fn(x1007 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1008 = @tactics.mp_tac(x1007)
    fn(x1009 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1008(x1009)
    }
  }))
  let t1004 = @simp.asm_rewrite_tac(@list.List([]))
  let t1003 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x997 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s998 = @tactics.assume_tac(x997)
    fn(x999 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s998(x999)
    }
  }, fn(x1000 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1001 = @tactics.mp_tac(x1000)
    fn(x1002 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1001(x1002)
    }
  }))
  let t996 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : (Num) -> Num)"))
  let t995 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1005 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")])), t995), t996), t1003), t1004)
  let t994 = @simp.rewrite_tac(@list.List([@complexes.thm("REAL_CX")]))
  let t993 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(P : (_) -> Bool)((a : _)) && P((b : _)) → INTER(IMAGE((f : (_) -> _), (s : (_) -> Bool)), P) == {} → (∀ x : _, IN(x, s) → !(f(x) == a) && !(f(x) == b))")))
  let t989 = @term_syntax.parse_term("(n : Num)")
  let t992 = @tactics.first_x_assum(fn(x991 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x986 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s987 = @tactics.mp_tac(x986)
      fn(x988 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s987(x988)
      }
    })(((x990 : @kernel.Thm) => @bool.spec(t989, x990))(x991))
  })
  let t985 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t984 = @simp.rewrite_tac(@list.List([thm_store.get("HOLOMORPHIC_ON_ITER_CEXP")]))
  let t983 = @list.List([@tactics.all_tac, @sets.set_tac(@list.List([]))])
  let t982 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_UNIV"), @class.thm("NOT_IMP")]))
  let t1006 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_INJ"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")])), t982), @tactics.conj_tac), t983), t984), t985), t992), t993), t994), t1005])
  let t981 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t977 = @term_syntax.parse_term("Cx(real_of_num(1))")
  let t978 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t979 = @term_syntax.parse_term("(v : (Cart[Real, 2]) -> Bool)")
  let t980 = @term_syntax.parse_term("{ITER((n : Num), cexp) | IN(n, UNIV)}")
  let t1293 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => ITER(n, cexp)"), t980, t979, t978, t977]), @cauchy.thm("MONTEL_OMITTING"))), t981), @tactics.ants_tac), t1006), t1010), t1152), t1292])
  let t976 = @tactics.subgoal_then(@term_syntax.parse_term("∃ g : (Cart[Real, 2]) -> Cart[Real, 2], ∃ r : (Num) -> Num, holomorphic_on(g, (v : (Cart[Real, 2]) -> Bool)) && (∀ m : Num, ∀ n : Num, m < n → r(m) < r(n)) && (∀ x : Cart[Real, 2], IN(x, v) → op_minus_minus_gt((n : Num) => ITER(r(n), cexp, x), g(x), sequentially)) && (∀ x : Cart[Real, 2], ∀ e : Real, IN(x, v) && real_of_num(0) < e → (∃ d : Real, ∃ N : Num, real_of_num(0) < d && (∀ n : Num, ∀ y : Cart[Real, 2], N <= n && IN(y, cball((x, d))) → norm(ITER(r(n), cexp, y) - g(x)) < e)))"), @tactics.strip_assume_tac)
  let t974 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool) == {(z : Cart[Real, 2]) | abs(Im(z)) <= pi / real_of_num(3)}")
  let t975 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(h : (Cart[Real, 2]) -> Bool) == {(z : Cart[Real, 2]) | Re(z) > real_of_num(4)}"), t974]))
  let t973 = @simp.abbrev_tac(@term_syntax.parse_term("(d : (Cart[Real, 2]) -> Bool) == cball((Cx(real_of_num(0)), exp(real_of_num(4))))"))
  let t972 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1294 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("NOT_FORALL_THM"))])), t972), t973), t975), t976), t1293)
  thm_store.set("LEMMA_6", @tactics.prove(@term_syntax.parse_term("∀ v : (Cart[Real, 2]) -> Bool, !(v == {}) && open(v) && connected(v) → (∃ n : Num, !(INTER(IMAGE(ITER(n, cexp), v), real) == {}))"), t1294))
}

///|
/// THEOREM
fn step_15() -> Unit raise {
  let t1789 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t1788 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_0"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * -real_of_num(1) <= real_of_num(0)) == (real_of_num(0) <= x)"))]))
  let t1787 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_PI"), @equal.gsym(@transcendentals.thm("REAL_EXP_0")), @transcendentals.thm("REAL_EXP_MONO_LE")]))
  let t1786 = @tactics.disch_then(fn(x1783 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1784 = @tactics.subst1_tac(x1783)
    fn(x1785 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1784(x1785)
    }
  })
  let t1782 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("COS_ABS"))]))
  let t1781 = @simp.simp_tac(@list.List([@iter.thm("ITER"), @transcendentals.thm("NORM_CEXP"), @transcendentals.thm("RE_CEXP")]))
  let t1779 = @equal.gsym(@real.thm("REAL_NOT_LE"))
  let t1780 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(N : Num) < (n : Num) → N <= SUC(SUC(n))")), t1779, @class.thm("CONTRAPOS_THM")]))
  let t1778 = @tactics.disch_then(fn(x1773 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x1773
    let t1776 = @term_syntax.parse_term("(x : Cart[Real, 2])")
    let t1777 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("SUC(SUC((n : Num)))"), t1776]), th_2))
    let t1775 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 2])"))
    @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), @tactics.disch_tac), t1775), @tactics.disch_tac), t1777)
  })
  let t1772 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @arith.thm("NOT_LT"), @sets.set_rule(@term_syntax.parse_term("(INTER(IMAGE((f : (_) -> _), (s : (_) -> Bool)), (t : (_) -> Bool)) == {}) == (∀ x : _, IN(x, s) → !IN(f(x), t))"))]))
  let t1771 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LT")), @class.thm("CONTRAPOS_THM")]))
  let t1770 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t1769 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1768 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @arith.thm("GE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), @sets.thm("IN_ELIM_THM")]))
  let t1767 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_SUBSET_NUMSEG")]))
  let t1763 = @term_syntax.parse_term("real_of_num(1)")
  let t1766 = @tactics.first_x_assum(fn(x1765 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1760 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1761 = @tactics.mp_tac(x1760)
      fn(x1762 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1761(x1762)
      }
    })(((x1764 : @kernel.Thm) => @bool.spec(t1763, x1764))(x1765))
  })
  let t1758 = @simp.rewrite_tac(@list.List([@sets.thm("INFINITE")]))
  let t1757 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_ID")]))
  let t1756 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_LIFT_ABS_COMPONENT"))
  let t1755 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @complexes.thm("IM_DEF")]))
  let t1754 = @simp.asm_simp_tac(@list.List([@topology.thm("CONNECTED_CONTINUOUS_IMAGE"), thm_store.get("CONTINUOUS_ON_ITER_CEXP")]))
  let t1753 = @tactics.match_mp_tac(@topology.thm("CONNECTED_CONTINUOUS_IMAGE"))
  let t1752 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_POS")), @calc_rat.asm_real_arith_tac)])
  let t1751 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1750 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("drop")), @trivia.thm("o_THM"), @vectors.thm("LIFT_DROP")]))
  let t1749 = @simp.gen_rewrite_tac(fn(x1748 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1742 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1743 = @equal.land_conv(x1742)
      fn(x1744 : @kernel.Term) -> @kernel.Thm raise {
        s1743(x1744)
      }
    })((fn(x1745 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1746 = @equal.rand_conv(x1745)
      fn(x1747 : @kernel.Term) -> @kernel.Thm raise {
        s1746(x1747)
      }
    })(x1748))
  }, @list.List([@sets.thm("EXISTS_IN_IMAGE")]))
  let t1741 = @simp.asm_simp_tac(@list.List([@cart.thm("DIMINDEX_1"), @arith.thm("LE_REFL"), @sets.thm("FUN_IN_IMAGE")]))
  let t1736 = @term_syntax.parse_term("1")
  let t1737 = @term_syntax.parse_term("pi")
  let t1738 = @term_syntax.parse_term("o(lift, o(abs, Im), (b : Cart[Real, 2]))")
  let t1739 = @term_syntax.parse_term("o(lift, o(abs, Im), (a : Cart[Real, 2]))")
  let t1740 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE(o(lift, o(abs, Im)), IMAGE(ITER((n : Num), cexp), (v : (Cart[Real, 2]) -> Bool)))"), t1739, t1738, t1737, t1736]), @topology.thm("CONNECTED_IVT_COMPONENT")))
  let t1734 = @tactics.x_choose_then(@term_syntax.parse_term("(a : Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t1735 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(b : Cart[Real, 2])"))(@tactics.strip_assume_tac), t1734))
  let t1733 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP"), @sets.thm("IN_INTER"), @real.thm("REAL_NOT_LE"), @complexes.thm("real"), @sets.thm("IN_ELIM_THM"), @sets.set_rule(@term_syntax.parse_term("IN((x : Cart[Real, 2]), real) == real(x)"))]))
  let t1732 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY")), @sets.thm("SUBSET"), @sets.thm("DISJOINT"), @sets.thm("IN_ELIM_THM")]))
  let t1731 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1730 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1729 = @simp.gen_rewrite_tac(fn(x1728 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1728
  }, @list.List([@sets.thm("SUBSET")]))
  let t1726 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("INFINITE_SUPERSET")))
  let t1759 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1727 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1726(x1727))
  }), t1729), t1730), t1731), t1732), t1733), t1735), t1740), t1741), t1749), t1750), t1751), @tactics.conj_tac), t1752), t1753), t1754), t1755), t1756), t1757), t1758])
  let t1725 = @tactics.subgoal_then(@term_syntax.parse_term("INFINITE({(n : Num) | !(INTER(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), {(x : Cart[Real, 2]) | abs(Im(x)) == pi}) == {})})"), fn(x1722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1723 = @tactics.mp_tac(x1722)
    fn(x1724 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1723(x1724)
    }
  })
  let t1720 = @sets.set_tac(@list.List([]))
  let t1719 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_o")]))
  let t1718 = @simp.asm_simp_tac(@list.List([@arith.thm("LT_SUC_LE"), @arith.thm("LT_IMP_LE"), @iter.thm("ITER_POINTLESS")]))
  let t1717 = @tactics.disch_then(fn(x1713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1713
    let t1716 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("SUC((k : Num))"), th_1))
    let t1715 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(k : Num)"), th_1))
    @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t1715), t1716)
  })
  let t1712 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @class.thm("CONTRAPOS_THM"), @equal.gsym(@arith.thm("NOT_LT"))]))
  let t1711 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t1710 = @simp.once_rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t1709 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1708 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1707 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})")), @sets.thm("SUBSET_INTER"), @iterate.thm("FINITE_SUBSET_NUMSEG")]))
  let t1706 = @simp.expand_tac("w")
  let t1705 = @simp.rewrite_tac(@list.List([@sets.thm("INFINITE"), @class.thm("CONTRAPOS_THM")]))
  let t1704 = @tactics.undisch_tac(@term_syntax.parse_term("INFINITE({(n : Num) | !SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), (w : (Cart[Real, 2]) -> Bool))})"))
  let t1703 = @simp.asm_rewrite_tac(@list.List([]))
  let t1702 = @tactics.match_mp_tac(@sets.thm("INFINITE_DIFF_FINITE"))
  let t1721 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && !(Q : (_) -> Bool)(x)} == DIFF({(x : _) | P(x)}, {(x : _) | Q(x)})"))])), t1702), t1703), t1704), t1705), t1706), t1707), t1708), t1709), t1710), t1711), t1712), t1717), t1718), t1719), t1720), @tactics.all_tac])
  let t1701 = @tactics.subgoal_then(@term_syntax.parse_term("INFINITE({(n : Num) | !SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), {(z : Cart[Real, 2]) | abs(Im(z)) <= real_of_num(2) * pi}) && !DISJOINT(IMAGE(ITER(n, cexp), v), real)})"), fn(x1698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1699 = @tactics.assume_tac(x1698)
    fn(x1700 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1699(x1700)
    }
  })
  let t1694 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1693 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LE"))
  let t1692 = @tactics.subst1_tac(@equal.sym(@real.thm("SQRT_1")))
  let t1691 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t1695 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), t1691), t1692), t1693), t1694)
  let t1689 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_MONO_LE")])), @calc_rat.asm_real_arith_tac)
  let t1688 = @tactics.mp_tac(@transcendentals.thm("E_APPROX_32"))
  let t1687 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE2"))
  let t1690 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_N")])), t1687), t1688), @calc_rat.real_arith_tac), t1689])
  let t1686 = @term_syntax.parse_term("exp(real_of_num(4) * real_of_num(1))")
  let t1696 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t1686), @tactics.conj_tac), t1690), t1695])
  let t1685 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (x : Real) && x * real_of_num(1) <= x * (s : Real) → a <= x * s")))
  let t1684 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_APPROX_32")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1683 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("pi < real_of_num(4) && pow(real_of_num(2), 4) <= (x : Real) * (y : Real) → real_of_num(2) * pi < x * (y / real_of_num(2))")))
  let t1681 = @simp.simp_tac(@list.List([@real.thm("REAL_ABS_REFL"), @real.thm("REAL_LE_DIV"), @real.thm("SQRT_POS_LE"), @realarith.thm("REAL_POS")]))
  let t1680 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_NEG"), @transcendentals.thm("SIN_PI3"), @calc_int.thm("REAL_ABS_NEG")]))
  let t1677 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == (a : Real) → x == a || x == -a")))
  let t1678 = @tactics.disj_cases_then(fn(x1674 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1675 = @tactics.subst1_tac(x1674)
    fn(x1676 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1675(x1676)
    }
  })
  let t1682 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1679 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t1678(t1677(x1679))
  }), t1680), t1681), @tactics.all_tac])
  let t1673 = @tactics.subgoal_then(@term_syntax.parse_term("abs(sin(Im((z : Cart[Real, 2])))) == sqrt(real_of_num(3)) / real_of_num(2)"), fn(x1670 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1671 = @tactics.subst1_tac(x1670)
    fn(x1672 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1671(x1672)
    }
  })
  let t1669 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE"), @real.thm("REAL_ABS_MUL"), @transcendentals.thm("REAL_ABS_EXP")]))
  let t1668 = @tactics.disch_then(fn(x1667 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1664 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1665 = @tactics.mp_tac(x1664)
      fn(x1666 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1665(x1666)
      }
    })(@bool.conjunct2(x1667))
  })
  let t1663 = @simp.rewrite_tac(@list.List([@transcendentals.thm("IM_CEXP"), @realax.thm("real_gt")]))
  let t1662 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t1661 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1660 = @tactics.map_every(fn(x1657 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1658 = @simp.expand_tac(x1657)
    fn(x1659 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1658(x1659)
    }
  }, @list.List(["h", "w"]))
  let t1656 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) && IN(x, (u : (_) -> Bool)) → !IN(x, (t : (_) -> Bool))) → DISJOINT(s, INTER(t, u))")))
  let t1655 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("IM_DEF"))]))
  let t1654 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_DEF"), @convex.thm("FRONTIER_STRIP_COMPONENT_LE")]))
  let t1653 = @simp.expand_tac("s")
  let t1652 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t1651 = @tactics.subgoal_then(@term_syntax.parse_term("DISJOINT(frontier((s : (Cart[Real, 2]) -> Bool)), INTER((w : (Cart[Real, 2]) -> Bool), (h : (Cart[Real, 2]) -> Bool)))"), fn(x1648 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1649 = @tactics.assume_tac(x1648)
    fn(x1650 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1649(x1650)
    }
  })
  let t1646 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1645 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t1644 = @simp.simp_tac(@list.List([@complexes.thm("real"), @sets.thm("IN_ELIM_THM"), @sets.thm("SUBSET")]))
  let t1643 = @simp.expand_tac("s")
  let t1641 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("!DISJOINT((s : (Cart[Real, 2]) -> Bool), real) → SUBSET({(x : Cart[Real, 2]) | real(x)}, (t : (Cart[Real, 2]) -> Bool)) → !(INTER(s, t) == {})")))
  let t1647 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1642 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1641(x1642))
  }), t1643), t1644), t1645), @calc_rat.real_arith_tac), t1646, @tactics.all_tac])
  let t1640 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1639 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t1638 = @simp.asm_simp_tac(@list.List([@topology.thm("CONNECTED_CONTINUOUS_IMAGE"), thm_store.get("CONTINUOUS_ON_ITER_CEXP")]))
  let t1636 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool)")
  let t1637 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE(ITER((n : Num), cexp), (v : (Cart[Real, 2]) -> Bool))"), t1636]), @topology.thm("CONNECTED_INTER_FRONTIER")))
  let t1635 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1634 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1633 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1632 = @simp.gen_rewrite_tac(fn(x1631 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1631
  }, @list.List([@sets.thm("SUBSET")]))
  let t1629 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("INFINITE_SUPERSET")))
  let t1697 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1630 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1629(x1630))
  }), t1632), t1633), t1634), t1635), t1637), t1638), t1639), t1640), t1647), t1651), t1652), t1653), t1654), t1655), t1656), t1660), t1661), t1662), t1663), @tactics.strip_tac), t1668), t1669), t1673), t1682), t1683), @tactics.conj_tac), t1684), t1685), @tactics.conj_tac), t1696), @tactics.all_tac])
  let t1628 = @tactics.subgoal_then(@term_syntax.parse_term("INFINITE({(n : Num) | !SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), (w : (Cart[Real, 2]) -> Bool))})"), fn(x1625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1626 = @tactics.assume_tac(x1625)
    fn(x1627 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1626(x1627)
    }
  })
  let t1621 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1619 = @equal.gsym(@realarith.thm("REAL_NOT_LT"))
  let t1620 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) + ((N : Num) + 1) <= N)")), @sets.thm("IMAGE_o"), t1619]))
  let t1618 = @simp.once_rewrite_tac(@list.List([@iter.thm("ITER_ADD_POINTLESS")]))
  let t1617 = @simp.rewrite_tac(@list.List([]))
  let t1613 = @term_syntax.parse_term("(n : Num) + ((N : Num) + 1)")
  let t1616 = @tactics.disch_then(fn(x1615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1610 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1611 = @tactics.mp_tac(x1610)
      fn(x1612 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1611(x1612)
      }
    })(((x1614 : @kernel.Thm) => @bool.spec(t1613, x1614))(x1615))
  })
  let t1607 = @term_syntax.parse_term("(n : Num)")
  let t1609 = @tactics.disch_then((x1608 : @kernel.Thm) => @tactics.x_choose_tac(t1607, x1608))
  let t1606 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt"), @sets.thm("IN_ELIM_THM"), @sets.thm("SUBSET")]))
  let t1605 = @simp.expand_tac("s")
  let t1603 = @drule.match_mp(thm_store.get("LEMMA_2b"))
  let t1622 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1601 = @tactics.mp_tac(x1600)
      fn(x1602 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1601(x1602)
      }
    })(t1603(x1604))
  }), t1605), t1606), t1609), t1616), t1617), t1618), t1620), t1621)
  let t1599 = @meson.asm_meson_tac(@list.List([]))
  let t1598 = @simp.asm_rewrite_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_CONST")]))
  let t1596 = @term_syntax.parse_term("IMAGE(ITER((n : Num), cexp), (v : (Cart[Real, 2]) -> Bool))")
  let t1597 = @tactics.map_every(fn(x1593 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1594 = @tactics.exists_tac(x1593)
    fn(x1595 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1594(x1595)
    }
  }, @list.List([@term_syntax.parse_term("(z : Cart[Real, 2]) => (c : Cart[Real, 2])"), t1596]))
  let t1592 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_TRANSFORM_WITHIN_OPEN"))
  let t1591 = @simp.rewrite_tac(@list.List([@transcendentals.thm("HAS_COMPLEX_DERIVATIVE_CEXP")]))
  let t1589 = @term_syntax.parse_term("(x : Cart[Real, 2])")
  let t1590 = @tactics.map_every(fn(x1586 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1587 = @tactics.exists_tac(x1586)
    fn(x1588 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1587(x1588)
    }
  }, @list.List([@term_syntax.parse_term("cexp"), t1589]))
  let t1585 = @tactics.match_mp_tac(@canal.thm("COMPLEX_DERIVATIVE_UNIQUE_AT"))
  let t1584 = @simp.rewrite_tac(@list.List([]))
  let t1583 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(x : Cart[Real, 2])"), @transcendentals.thm("CEXP_NZ")))
  let t1582 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t1581 = @tactics.subgoal_then(@term_syntax.parse_term("∃ x : Cart[Real, 2], IN(x, IMAGE(ITER((n : Num), cexp), (v : (Cart[Real, 2]) -> Bool)))"), @tactics.strip_assume_tac)
  let t1578 = @term_syntax.parse_term("(c : Cart[Real, 2])")
  let t1580 = @tactics.disch_then((x1579 : @kernel.Thm) => @tactics.x_choose_tac(t1578, x1579))
  let t1577 = @simp.asm_simp_tac(@list.List([@topology.thm("CONNECTED_CONTINUOUS_IMAGE"), thm_store.get("CONTINUOUS_ON_ITER_CEXP")]))
  let t1576 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_REFL"), @transcendentals.thm("HOLOMORPHIC_ON_CEXP")]))
  let t1575 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE(ITER((n : Num), cexp), (v : (Cart[Real, 2]) -> Bool))"))
  let t1574 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM"), @theorems.thm("IMP_IMP")]))(@cauchy.thm("OPEN_MAPPING_THM")))
  let t1573 = @simp.asm_rewrite_tac(@list.List([@iter.thm("ITER_POINTLESS"), @sets.thm("IMAGE_I"), @sets.thm("IMAGE_o")]))
  let t1571 = @term_syntax.parse_term("(n : Num)")
  let t1572 = @tactics.spec_tac(@term_syntax.parse_term("(N : Num) + 1"), t1571)
  let t1570 = @simp.asm_rewrite_tac(@list.List([@topology.thm("INTERIOR_EQ")]))
  let t1569 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("interior(IMAGE((f : (_) -> Cart[Real, _]), (s : (_) -> Bool))) == IMAGE(f, s) && !(s == {}) → !SUBSET(interior(IMAGE(f, s)), {})")))
  let t1568 = @simp.rewrite_tac(@list.List([@complexes.thm("INTERIOR_REAL")]))
  let t1565 = @drule.match_mp(@topology.thm("SUBSET_INTERIOR"))
  let t1567 = @tactics.disch_then(fn(x1566 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1562 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1563 = @tactics.mp_tac(x1562)
      fn(x1564 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1563(x1564)
      }
    })(t1565(x1566))
  })
  let t1623 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("!SUBSET((s : (_) -> Bool), (t : (_) -> Bool)) → (∃ z : _, IN(z, s) && !t(z))"))), t1567), t1568), t1569), t1570), t1572), @nums.induct_tac), t1573), t1574), t1575), t1576), t1577), t1580), t1581), t1582), t1583), t1584), t1585), t1590), t1591), t1592), t1597), t1598), t1599), t1622])
  let t1561 = @tactics.subgoal_then(@term_syntax.parse_term("∃ z : Cart[Real, 2], IN(z, IMAGE(ITER((N : Num) + 1, cexp), (v : (Cart[Real, 2]) -> Bool))) && !real(z)"), @tactics.strip_assume_tac)
  let t1560 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t1559 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @sets.thm("FORALL_IN_GSPEC")]))
  let t1556 = @drule.match_mp(@misc.thm("UPPER_BOUND_FINITE_SET"))
  let t1553 = @term_syntax.parse_term("(n : Num) => n")
  let t1558 = @tactics.disch_then(fn(x1557 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1555 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1551 = @tactics.mp_tac(x1550)
        fn(x1552 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1551(x1552)
        }
      })(((x1554 : @kernel.Thm) => @bool.ispec(t1553, x1554))(x1555))
    })(t1556(x1557))
  })
  let t1549 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_UNION"), @sets.thm("INFINITE")]))
  let t1548 = @tactics.match_mp_tac(@sets.thm("INFINITE_DIFF_FINITE"))
  let t1624 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x) && (R : (_) -> Bool)(x)} == DIFF({(x : _) | R(x)}, UNION({(x : _) | !P(x)}, {(x : _) | !Q(x)}))"))])), t1548), t1549), t1558), t1559), t1560), t1561), t1623), @tactics.all_tac])
  let t1547 = @tactics.subgoal_then(@term_syntax.parse_term("INFINITE({(n : Num) | SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), (h : (Cart[Real, 2]) -> Bool)) && !DISJOINT(IMAGE(ITER(n, cexp), v), real) && !SUBSET(IMAGE(ITER(n, cexp), v), (s : (Cart[Real, 2]) -> Bool))})"), fn(x1544 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1545 = @tactics.assume_tac(x1544)
    fn(x1546 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1545(x1546)
    }
  })
  let t1542 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP")]))
  let t1541 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : Cart[Real, 2], real(x) → real(cexp(x))) → !(INTER((s : (Cart[Real, 2]) -> Bool), real) == {}) → !(INTER(IMAGE(cexp, s), real) == {})")))
  let t1540 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_o")]))
  let t1539 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t1538 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @iter.thm("ITER_POINTLESS")]))
  let t1537 = @tactics.match_mp_tac(@nums.thm("num_INDUCTION"))
  let t1536 = @simp.rewrite_tac(@list.List([@sets.thm("DISJOINT")]))
  let t1534 = @term_syntax.parse_term("(∀ d : Num, !(P : (Num) -> Bool)((N : Num) + d)) → (∀ n : Num, P(n) → n <= N)")
  let t1535 = @tactics.match_mp_tac(@meson.meson(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= (N : Num)) → n == N + (n - N)"))]), t1534))
  let t1533 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @sets.thm("SUBSET"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), @sets.thm("IN_ELIM_THM")]))
  let t1532 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(0, (N : Num))"))
  let t1531 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t1530 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x1527 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1528 = ((x1526 : @kernel.Thm) => @tactics.label_tac("*", x1526))(x1527)
    fn(x1529 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1528(x1529)
    }
  }))
  let t1525 = @simp.asm_rewrite_tac(@list.List([]))
  let t1543 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(v : (Cart[Real, 2]) -> Bool)"), thm_store.get("LEMMA_6"))), t1525), t1530), t1531), t1532), t1533), t1535), t1536), t1537), t1538), t1539), t1540), t1541), t1542), @tactics.all_tac])
  let t1524 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(n : Num) | DISJOINT(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), real)})"), fn(x1521 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1522 = @tactics.assume_tac(x1521)
    fn(x1523 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1522(x1523)
    }
  })
  let t1519 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt"), @iter.thm("ITER"), @transcendentals.thm("NORM_CEXP"), @transcendentals.thm("REAL_EXP_MONO_LT")]))
  let t1517 = @equal.gsym(@arith.thm("ADD1"))
  let t1518 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(N : Num) < (n : Num) → SUC(n) >= N")), t1517]))
  let t1516 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1511 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1512 = @list.List([@term_syntax.parse_term("(n : Num) + 1"), t1511])
  let t1515 = @tactics.first_x_assum(fn(x1514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1508 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1509 = @tactics.mp_tac(x1508)
      fn(x1510 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1509(x1510)
      }
    })(((x1513 : @kernel.Thm) => @bool.specl(t1512, x1513))(x1514))
  })
  let t1507 = @simp.expand_tac("h")
  let t1506 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t1505 = @simp.rewrite_tac(@list.List([@arith.thm("NOT_LE")]))
  let t1504 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1503 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t1502 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1501 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @sets.thm("SUBSET"), @iterate.thm("IN_NUMSEG"), @sets.thm("IN_ELIM_THM"), @arith.thm("LE_0")]))
  let t1500 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(0, (N : Num))"))
  let t1499 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t1496 = @term_syntax.parse_term("(N : Num)")
  let t1498 = @tactics.disch_then((x1497 : @kernel.Thm) => @tactics.x_choose_tac(t1496, x1497))
  let t1493 = @term_syntax.parse_term("exp(real_of_num(4))")
  let t1520 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1495 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1490 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1491 = @tactics.mp_tac(x1490)
      fn(x1492 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1491(x1492)
      }
    })(((x1494 : @kernel.Thm) => @bool.spec(t1493, x1494))(x1495))
  }), t1498), t1499), t1500), t1501), t1502), t1503), t1504), t1505), @tactics.disch_tac), t1506), @tactics.disch_tac), t1507), t1515), t1516), t1518), t1519), @tactics.all_tac])
  let t1489 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(n : Num) | !SUBSET(IMAGE(ITER(n, cexp), (v : (Cart[Real, 2]) -> Bool)), (h : (Cart[Real, 2]) -> Bool))})"), fn(x1486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1487 = @tactics.assume_tac(x1486)
    fn(x1488 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1487(x1488)
    }
  })
  let t1483 = @term_syntax.parse_term("(w : (Cart[Real, 2]) -> Bool) == {(z : Cart[Real, 2]) | abs(Im(z)) <= real_of_num(2) * pi && abs(Im(cexp(z))) <= real_of_num(2) * pi}")
  let t1484 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool) == {(z : Cart[Real, 2]) | abs(Im(z)) <= pi / real_of_num(3)}")
  let t1485 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(h : (Cart[Real, 2]) -> Bool) == {(z : Cart[Real, 2]) | Re(z) > real_of_num(4)}"), t1484, t1483]))
  let t1482 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1478 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_LE_X")]))
  let t1477 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) + (y : Real) <= (x : Real) && real_of_num(1) + x <= exp(x) → d + real_of_num(1) + y <= exp(x) * real_of_num(1)")))
  let t1476 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("COS_0"), @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t1475 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@complexes.thm("real")])))
  let t1474 = @simp.asm_simp_tac(@list.List([@arith.thm("ADD_CLAUSES"), @iter.thm("ITER"), @complexes.thm("REAL_CX"), @complexes.thm("RE_CX"), @realax.thm("REAL_ADD_LID"), @realax.thm("REAL_LE_REFL"), @transcendentals.thm("REAL_EXP"), @transcendentals.thm("RE_CEXP")]))
  let t1473 = @tactics.subgoal_then(@term_syntax.parse_term("∀ d : Num, real(ITER((n : Num) + d, cexp, (w : Cart[Real, 2]))) && real_of_num(d) + (x : Real) <= Re(ITER(n + d, cexp, w))"), fn(x1471 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1471
    @meson.meson_tac(@list.List([th]))
  })
  let t1469 = @term_syntax.parse_term("(d : Num)")
  let t1470 = @tactics.spec_tac(@term_syntax.parse_term("(m : Num) + (d : Num)"), t1469)
  let t1468 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) + (n : Num) + (d : Num) == n + (m + d)"))]))
  let t1467 = @list.List([@calc_rat.real_arith_tac, @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @arith.thm("ADD_ASSOC")]))])
  let t1465 = @term_syntax.parse_term("real_of_num((m : Num)) + real_of_num((d : Num)) + (x : Real)")
  let t1466 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t1465)
  let t1464 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(x1461 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1462 = @tactics.subst1_tac(x1461)
    fn(x1463 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1462(x1463)
    }
  }))
  let t1459 = @simp.rewrite_tac(@list.List([@arith.thm("LE_EXISTS")]))
  let t1460 = @list.List([@meson.asm_meson_tac(@list.List([@misc.thm("MONOTONE_BIGGER")])), t1459])
  let t1458 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) + (n : Num) <= (r : (Num) -> Num)(m + n)"), fn(x1455 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1456 = @tactics.mp_tac(x1455)
    fn(x1457 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1456(x1457)
    }
  })
  let t1453 = @term_syntax.parse_term("(m : Num)")
  let t1454 = @tactics.spec_tac(@term_syntax.parse_term("(N : Num) + (M : Num)"), t1453)
  let t1452 = @list.List([@calc_rat.real_arith_tac, @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @arith.thm("ADD_ASSOC")]))])
  let t1450 = @term_syntax.parse_term("real_of_num((N : Num)) + real_of_num((M : Num)) + (x : Real)")
  let t1451 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t1450)
  let t1447 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(g : Real) + (real_of_num(1) - (x : Real)) <= (m : Real) → m + x <= (f : Real) → real_of_num(1) <= abs(f - g)")))
  let t1449 = @tactics.first_x_assum(fn(x1448 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1447(x1448))
  })
  let t1446 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("RE_DEF")), @complexes.thm("RE_SUB"), @realarith.thm("REAL_NOT_LT")]))
  let t1443 = @drule.match_mp(@meson.meson(@list.List([@vectors.thm("COMPONENT_LE_NORM"), @realarith.thm("REAL_LET_TRANS")]), @term_syntax.parse_term("norm((x : Cart[Real, _])) < real_of_num(1) → abs(op_dollar(x, 1)) < real_of_num(1)")))
  let t1445 = @tactics.disch_then(fn(x1444 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1440 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1441 = @tactics.mp_tac(x1440)
      fn(x1442 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1441(x1442)
      }
    })(t1443(x1444))
  })
  let t1439 = @simp.rewrite_tac(@list.List([@arith.thm("LE_ADD"), @vectors.thm("dist")]))
  let t1435 = @term_syntax.parse_term("(N : Num) + ((M : Num) + (n : Num))")
  let t1438 = @tactics.remove_then("*", fn(x1437 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1432 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1433 = @tactics.mp_tac(x1432)
      fn(x1434 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1433(x1434)
      }
    })(((x1436 : @kernel.Thm) => @bool.spec(t1435, x1436))(x1437))
  })
  let t1429 = @term_syntax.parse_term("(M : Num)")
  let t1431 = @tactics.disch_then((x1430 : @kernel.Thm) => @tactics.x_choose_tac(t1429, x1430))
  let t1428 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Re((g : (Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2]))) + (real_of_num(1) - (x : Real))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t1427 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x1424 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1425 = ((x1423 : @kernel.Thm) => @tactics.label_tac("*", x1423))(x1424)
    fn(x1426 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1425(x1426)
    }
  }))
  let t1422 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t1418 = @term_syntax.parse_term("real_of_num(1)")
  let t1421 = @tactics.disch_then(fn(x1420 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1415 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1416 = @tactics.mp_tac(x1415)
      fn(x1417 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1416(x1417)
      }
    })(((x1419 : @kernel.Thm) => @bool.spec(t1418, x1419))(x1420))
  })
  let t1414 = @simp.asm_rewrite_tac(@list.List([@topology.thm("LIM_SEQUENTIALLY")]))
  let t1410 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1413 = @tactics.first_x_assum(fn(x1412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1407 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1408 = @tactics.mp_tac(x1407)
      fn(x1409 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1408(x1409)
      }
    })(((x1411 : @kernel.Thm) => @bool.spec(t1410, x1411))(x1412))
  })
  let t1406 = @tactics.disch_then(fn(x1405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x1405))
  })
  let t1402 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1403 = @term_syntax.parse_term("(x : Real)")
  let t1404 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(n : Num)"), t1403, t1402]))
  let t1401 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t1400 = @simp.rewrite_tac(@list.List([@complexes.thm("EXISTS_REAL"), @sets.thm("IN_IMAGE")]))
  let t1399 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("((P : Bool) && IN((x : Cart[Real, 2]), real)) == (real(x) && P)"))]))
  let t1398 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY")), @sets.thm("IN_INTER")]))
  let t1397 = @simp.asm_rewrite_tac(@list.List([]))
  let t1479 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(v : (Cart[Real, 2]) -> Bool)"), thm_store.get("LEMMA_6"))), t1397), t1398), t1399), t1400), t1401), t1404), t1406), t1413), t1414), t1421), t1422), t1427), t1428), t1431), t1438), t1439), t1445), t1446), t1449), t1451), @tactics.conj_tac), t1452), t1454), @tactics.gen_tac), t1458), t1460), t1464), t1466), @tactics.conj_tac), t1467), t1468), t1470), t1473), @nums.induct_tac), t1474), t1475), t1476), t1477), t1478)
  let t1394 = @meson.asm_meson_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(@topology.thm("BALL_SUBSET_CBALL"))]))
  let t1393 = @simp.rewrite_tac(@list.List([@arith.thm("GE"), @arith.thm("LE_REFL"), @equal.gsym(@real.thm("REAL_NOT_LE"))]))
  let t1390 = @term_syntax.parse_term("(n : Num)")
  let t1395 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x1392 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1387 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1388 = @tactics.mp_tac(x1387)
      fn(x1389 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1388(x1389)
      }
    })(((x1391 : @kernel.Thm) => @bool.spec(t1390, x1391))(x1392))
  })), t1393), t1394)
  let t1386 = @simp.asm_rewrite_tac(@list.List([@topology.thm("SUBSET_BALLS"), @vectors.thm("DIST_REFL")]))
  let t1385 = @term_syntax.parse_term("ball(((z : Cart[Real, 2]), (d : Real)))")
  let t1396 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t1385), t1386), @calc_rat.asm_real_arith_tac), t1395])
  let t1384 = @simp.rewrite_tac(@list.List([@topology.thm("COMPACT_CBALL"), @class.thm("NOT_IMP")]))
  let t1380 = @term_syntax.parse_term("(c : Real)")
  let t1381 = @list.List([@term_syntax.parse_term("cball(((z : Cart[Real, 2]), (d : Real) / real_of_num(2)))"), t1380])
  let t1480 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1383 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1377 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1378 = @tactics.mp_tac(x1377)
      fn(x1379 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1378(x1379)
      }
    })(((x1382 : @kernel.Thm) => @bool.specl(t1381, x1382))(x1383))
  }), t1384), @tactics.conj_tac), t1396), t1479])
  let t1376 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1375 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x1374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1372 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(_ : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        @tactics.all_tac
      })(((x1371 : @kernel.Term) => @lib.check(fn(x1370 : @kernel.Term) -> Bool {
        @basics.is_forall(x1370)
      }, x1371))(x1372))
    })((fn(x1373 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x1373)
    })(x1374))
  }))
  let t1367 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_IMAGE")]))
  let t1368 = @list.List([@meson.asm_meson_tac(@list.List([])), t1367])
  let t1366 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∃ x : Cart[Real, 2], IN(x, IMAGE(ITER((r : (Num) -> Num)(n), cexp), ball(((z : Cart[Real, 2]), (d : Real) / real_of_num(2))))) && norm(x) <= (c : Real)"), fn(x1363 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1364 = @tactics.mp_tac(x1363)
    fn(x1365 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1364(x1365)
    }
  })
  let t1362 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1361 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → (r : (Num) -> Num)(m) < r(n)"), fn(x1358 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1359 = @tactics.mp_tac(x1358)
    fn(x1360 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1359(x1360)
    }
  })
  let t1357 = @simp.abbrev_tac(@term_syntax.parse_term("(r : (Num) -> Num)((n : Num)) == (q : (Num) -> Num)((p : (Num) -> Num)(n))"))
  let t1356 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1350 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1351 = @tactics.assume_tac(x1350)
    fn(x1352 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1351(x1352)
    }
  }, fn(x1353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1354 = @tactics.mp_tac(x1353)
    fn(x1355 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1354(x1355)
    }
  }))
  let t1349 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t1348 = @simp.asm_rewrite_tac(@list.List([]))
  let t1347 = @tactics.exists_tac(@term_syntax.parse_term("(q : (Num) -> Num)"))
  let t1345 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_TRANS")]))
  let t1346 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("TRANSITIVE_STEPWISE_LT")), t1345), @tactics.all_tac])
  let t1344 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → (q : (Num) -> Num)(m) < q(n)"), fn(x1341 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1342 = @tactics.assume_tac(x1341)
    fn(x1343 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1342(x1343)
    }
  })
  let t1339 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) >= (N : Num) + 1 → N < n"))]))
  let t1338 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_IMAGE")]))
  let t1340 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("DEPENDENT_CHOICE")), t1338), t1339), @tactics.all_tac])
  let t1337 = @tactics.subgoal_then(@term_syntax.parse_term("∃ q : (Num) -> Num, (∀ n : Num, ∃ x : Cart[Real, 2], IN(x, IMAGE(ITER(q(n), cexp), ball(((z : Cart[Real, 2]), (d : Real) / real_of_num(2))))) && norm(x) <= (c : Real)) && (∀ n : Num, q(n) < q(SUC(n)))"), @tactics.strip_assume_tac)
  let t1334 = @term_syntax.parse_term("(c : Real)")
  let t1336 = @tactics.disch_then((x1335 : @kernel.Thm) => @tactics.x_choose_tac(t1334, x1335))
  let t1333 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @realarith.thm("REAL_NOT_LT")]))
  let t1332 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @class.thm("NOT_EXISTS_THM"), @class.thm("NOT_IMP")]))
  let t1331 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @convex.thm("CONNECTED_BALL"), @topology.thm("BALL_EQ_EMPTY"), @real.thm("REAL_NOT_LE"), @misc.thm("REAL_HALF"), @topology.thm("BOUNDED_BALL")]))
  let t1327 = @term_syntax.parse_term("ball(((z : Cart[Real, 2]), (d : Real) / real_of_num(2)))")
  let t1330 = @tactics.first_x_assum(fn(x1329 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1325 = @tactics.mp_tac(x1324)
      fn(x1326 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1325(x1326)
      }
    })(((x1328 : @kernel.Thm) => @bool.spec(t1327, x1328))(x1329))
  })
  let t1323 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t1322 = @simp.asm_rewrite_tac(@list.List([]))
  let t1318 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t1321 = @tactics.disch_then(fn(x1320 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1315 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1316 = @tactics.mp_tac(x1315)
      fn(x1317 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1316(x1317)
      }
    })(((x1319 : @kernel.Thm) => @bool.spec(t1318, x1319))(x1320))
  })
  let t1312 = @simp.gen_rewrite_rule(fn(x1311 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1311
  }, @list.List([@topology.thm("OPEN_CONTAINS_BALL")]))
  let t1314 = @tactics.first_assum(fn(x1313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1308 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1309 = @tactics.mp_tac(x1308)
      fn(x1310 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1309(x1310)
      }
    })(t1312(x1313))
  })
  let t1305 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t1307 = @tactics.disch_then((x1306 : @kernel.Thm) => @tactics.x_choose_tac(t1305, x1306))
  let t1302 = @simp.gen_rewrite_rule(fn(x1301 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1301
  }, @list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t1304 = @tactics.first_assum(fn(x1303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1299 = @tactics.mp_tac(x1298)
      fn(x1300 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1299(x1300)
      }
    })(t1302(x1303))
  })
  let t1481 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : (Cart[Real, 2]) -> Bool)")), @tactics.strip_tac), t1304), t1307), t1314), t1321), t1322), t1323), t1330), t1331), t1332), t1333), t1336), t1337), t1340), t1344), t1346), t1347), t1348), t1349), t1356), t1357), t1361), t1362), t1366), t1368), t1375), t1376), t1480)])
  let t1790 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ v : (Cart[Real, 2]) -> Bool, !(open(v) && connected(v) && bounded(v) && !(v == {}) && (∀ c : Real, ∃ N : Num, ∀ n : Num, ∀ x : Cart[Real, 2], n >= N && IN(x, v) → c < norm(ITER(n, cexp, x))))"), fn(x1295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1296 = @tactics.assume_tac(x1295)
    fn(x1297 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1296(x1297)
    }
  }), t1481), t1482), t1485), t1489), t1520), t1524), t1543), t1547), t1624), t1628), t1697), t1701), t1721), t1725), t1759), t1766), t1767), t1768), t1769), t1770), t1771), t1772), t1778), t1780), t1781), t1782), t1786), t1787), t1788), t1789)
  thm_store.set("THEOREM", @tactics.prove(@term_syntax.parse_term("∀ v : (Cart[Real, 2]) -> Bool, open(v) && connected(v) && !(v == {}) → (∃ q : (Num) -> Num, (∀ m : Num, ∀ n : Num, m < n → q(m) < q(n)) && (∀ r : (Num) -> Num, (∀ m : Num, ∀ n : Num, m < n → r(m) < r(n)) && ((∀ x : Cart[Real, 2], IN(x, v) → op_minus_minus_gt((n : Num) => inv(ITER(q(r(n)), cexp, x)), Cx(real_of_num(0)), sequentially)) && (∀ k : (Cart[Real, 2]) -> Bool, ∀ c : Real, compact(k) && SUBSET(k, v) → (∃ N : Num, ∀ n : Num, ∀ x : Cart[Real, 2], n >= N && IN(x, k) → c < norm(ITER(q(r(n)), cexp, x)))) || (∃ g : (Cart[Real, 2]) -> Cart[Real, 2], holomorphic_on(g, v) && (∀ x : Cart[Real, 2], IN(x, v) → op_minus_minus_gt((n : Num) => ITER(q(r(n)), cexp, x), g(x), sequentially)) && (∀ k : (Cart[Real, 2]) -> Bool, ∀ e : Real, compact(k) && SUBSET(k, v) && real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ x : Cart[Real, 2], n >= N && IN(x, k) → norm(ITER(q(r(n)), cexp, x) - g(x)) < e)))) → false))"), t1790))
}

///|
/// STRONG
fn step_16() -> Unit raise {
  let t1867 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1866 = @simp.rewrite_tac(@list.List([@iter.thm("ITER"), @transcendentals.thm("CEXP_NZ")]))
  let t1865 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t1864 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t1863 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) && (r : Bool)) == ((p → q) && (p → r))"))]))
  let t1862 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), thm_store.get("HOLOMORPHIC_ON_ITER_CEXP")]))
  let t1860 = @sets.set_tac(@list.List([]))
  let t1861 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")])), t1860])
  let t1859 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1858 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_IMP"), @class.thm("NOT_FORALL_THM")]))
  let t1853 = @term_syntax.parse_term("(a : Cart[Real, 2])")
  let t1854 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t1855 = @term_syntax.parse_term("(v : (Cart[Real, 2]) -> Bool)")
  let t1856 = @term_syntax.parse_term("{ITER((n : Num), cexp) | IN(n, UNIV)}")
  let t1857 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => ITER((q : (Num) -> Num)(n), cexp)"), t1856, t1855, t1854, t1853]), @cauchy.thm("MONTEL_OMITTING")))
  let t1852 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1846 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1847 = @tactics.assume_tac(x1846)
    fn(x1848 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1847(x1848)
    }
  }, fn(x1849 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1850 = @tactics.mp_tac(x1849)
    fn(x1851 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1850(x1851)
    }
  }))
  let t1845 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : (Num) -> Num)"))
  let t1844 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t1843 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(v : (Cart[Real, 2]) -> Bool)"), thm_store.get("THEOREM")))
  let t1842 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("((∀ x : _, !(P : (_) -> Bool)(x)) → false) → (∃ x : _, P(x))")))
  let t1841 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1837 = @simp.asm_rewrite_tac(@list.List([@topology.thm("SUBSET_BALLS"), @vectors.thm("DIST_REFL")]))
  let t1835 = @term_syntax.parse_term("ball(((b : Cart[Real, 2]), (r : Real)))")
  let t1836 = @tactics.trans_tac(@sets.thm("SUBSET_TRANS"))(t1835)
  let t1834 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (t : (_) -> Bool)) → IN((a : _), IMAGE((f : (_) -> _), s)) → IN(a, IMAGE(f, t))")))
  let t1833 = @list.List([@calc_rat.real_arith_tac, @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))])
  let t1832 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t1831 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_NOT_LE"), @real.thm("REAL_LT_MIN"), @equal.gsym(@vectors.thm("DIST_NZ")), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t1830 = @simp.asm_rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @convex.thm("CONNECTED_BALL"), @topology.thm("BALL_EQ_EMPTY")]))
  let t1825 = @term_syntax.parse_term("(a : Cart[Real, 2])")
  let t1826 = @list.List([@term_syntax.parse_term("ball(((b : Cart[Real, 2]), min((r : Real), min(norm(b), distance((b, (a : Cart[Real, 2])))))))"), t1825])
  let t1829 = @tactics.first_x_assum(fn(x1828 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1822 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1823 = @tactics.mp_tac(x1822)
      fn(x1824 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1823(x1824)
      }
    })(((x1827 : @kernel.Thm) => @bool.specl(t1826, x1827))(x1828))
  })
  let t1821 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Real)"))(@tactics.strip_assume_tac))
  let t1820 = @simp.asm_rewrite_tac(@list.List([]))
  let t1816 = @term_syntax.parse_term("(b : Cart[Real, 2])")
  let t1819 = @tactics.disch_then(fn(x1818 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1813 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1814 = @tactics.mp_tac(x1813)
      fn(x1815 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1814(x1815)
      }
    })(((x1817 : @kernel.Thm) => @bool.spec(t1816, x1817))(x1818))
  })
  let t1810 = @simp.gen_rewrite_rule(fn(x1809 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1809
  }, @list.List([@topology.thm("OPEN_CONTAINS_BALL")]))
  let t1812 = @tactics.first_x_assum(fn(x1811 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1806 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1807 = @tactics.mp_tac(x1806)
      fn(x1808 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1807(x1808)
      }
    })(t1810(x1811))
  })
  let t1805 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t1838 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP"), @class.thm("DE_MORGAN_THM")])), t1805), t1812), t1819), t1820), t1821), t1829), t1830), t1831), t1832), @tactics.ants_tac), t1833), @tactics.gen_tac), t1834), t1836), t1837), @calc_rat.real_arith_tac)
  let t1804 = @meson.asm_meson_tac(@list.List([@topology.thm("FINITE_IMP_NOT_OPEN")]))
  let t1803 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t1801 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@sets.thm("FINITE_SUBSET")))
  let t1839 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1802 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1799 = @tactics.mp_tac(x1798)
      fn(x1800 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1799(x1800)
      }
    })(t1801(x1802))
  }), t1803), t1804), t1838])
  let t1797 = @tactics.subgoal_then(@term_syntax.parse_term("!SUBSET((u : (Cart[Real, 2]) -> Bool), {Cx(real_of_num(0)), (a : Cart[Real, 2])})"), fn(x1794 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1795 = @tactics.mp_tac(x1794)
    fn(x1796 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1795(x1796)
    }
  })
  let t1840 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1797), t1839)])
  let t1868 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ v : (Cart[Real, 2]) -> Bool, ∀ a : Cart[Real, 2], open(v) && !(v == {}) && connected(v) && !IN(Cx(real_of_num(0)), v) && !(a == Cx(real_of_num(0))) → (∃ n : Num, IN(a, IMAGE(ITER(n, cexp), v)))"), fn(x1791 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1792 = @tactics.assume_tac(x1791)
    fn(x1793 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1792(x1793)
    }
  }), t1840), t1841), t1842), @tactics.disch_tac), t1843), t1844), t1845), t1852), t1857), t1858), t1859), @tactics.conj_tac), t1861), t1862), t1863), t1864), @tactics.conj_tac), t1865), @nums.induct_tac), t1866), t1867)
  thm_store.set("STRONG", @tactics.prove(@term_syntax.parse_term("∀ u : (Cart[Real, 2]) -> Bool, ∀ a : Cart[Real, 2], open(u) && !(u == {}) && !(a == Cx(real_of_num(0))) → (∃ n : Num, IN(a, IMAGE(ITER(n, cexp), u)))"), t1868))
}

///|
/// COROLLARY
fn step_17() -> Unit raise {
  let t1891 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1890 = @simp.asm_rewrite_tac(@list.List([]))
  let t1888 = @term_syntax.parse_term("(b : Cart[Real, 2])")
  let t1889 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : (Cart[Real, 2]) -> Bool)"), t1888]), thm_store.get("STRONG")))
  let t1885 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t1883 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("!SUBSET((s : (_) -> Bool), {(z : _)}) → (∃ a : _, IN(a, s) && !(a == z))")))
  let t1886 = @tactics.then_tac(@tactics.disch_then(fn(x1884 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1880 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1881 = @tactics.mp_tac(x1880)
      fn(x1882 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1881(x1882)
      }
    })(t1883(x1884))
  }), t1885)
  let t1879 = @meson.asm_meson_tac(@list.List([@topology.thm("FINITE_IMP_NOT_OPEN")]))
  let t1878 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_SING")]))
  let t1876 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@sets.thm("FINITE_SUBSET")))
  let t1887 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1877 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1873 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1874 = @tactics.mp_tac(x1873)
      fn(x1875 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1874(x1875)
      }
    })(t1876(x1877))
  }), t1878), t1879), t1886])
  let t1872 = @tactics.subgoal_then(@term_syntax.parse_term("!SUBSET((v : (Cart[Real, 2]) -> Bool), {Cx(real_of_num(0))})"), fn(x1869 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1870 = @tactics.mp_tac(x1869)
    fn(x1871 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1870(x1871)
    }
  })
  let t1892 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1872), t1887), t1889), t1890), t1891)
  thm_store.set("COROLLARY", @tactics.prove(@term_syntax.parse_term("∀ u : (Cart[Real, 2]) -> Bool, ∀ v : (Cart[Real, 2]) -> Bool, open(u) && !(u == {}) && open(v) && !(v == {}) → (∃ n : Num, !(INTER(IMAGE(ITER(n, cexp), u), v) == {}))"), t1892))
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
}
