// Translated from upstream Logic/trs.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Logic/trs")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// TRS_RULES, TRS_INDUCT, TRS_CASES
fn step_1() -> Unit raise {
  let (trs_rules, trs_induct, trs_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ i : (Num) -> Term, ∀ l : Term, ∀ r : Term, IN((l, r), (rws : ((Term, Term)) -> Bool)) → (TRS : (((Term, Term)) -> Bool, Term, Term) -> Bool)(rws, termsubst(i, l), termsubst(i, r))) && (∀ s : Term, ∀ t : Term, ∀ f : Num, ∀ largs : List[Term], ∀ rargs : List[Term], TRS(rws, s, t) → TRS(rws, Fn(f, APPEND(largs, CONS(s, rargs))), Fn(f, APPEND(largs, CONS(t, rargs)))))"))
  thm_store.set("TRS_RULES", trs_rules)
  thm_store.set("TRS_INDUCT", trs_induct)
  thm_store.set("TRS_CASES", trs_cases)
}

///|
/// CONVERGENT_MODIFY_LEMMA
fn step_2() -> Unit raise {
  let t64 = @meson.asm_meson_tac(@list.List([@rstc.thm("RTC_CASES_R")]))
  let t63 = @tactics.subgoal_then(@term_syntax.parse_term("(z : A) == (y : A)"), (x60 : @kernel.Thm) => @tactics.subst_all_tac(x60))
  let t59 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : A)"))(@tactics.strip_assume_tac))
  let t58 = @list.List([@meson.asm_meson_tac(@list.List([@rstc.thm("RTC_CASES_R"), @rstc.thm("TC_RTC_CASES_R")])), @tactics.all_tac])
  let t57 = @simp.asm_rewrite_tac(@list.List([]))
  let t51 = @term_syntax.parse_term("(v : A)")
  let t52 = @term_syntax.parse_term("(y : A)")
  let t53 = @list.List([@term_syntax.parse_term("(x : A)"), t52, t51])
  let t56 = @tactics.disch_then(fn(x55 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x48 : @kernel.Thm) => @tactics.mp_tac(x48))(((x54 : @kernel.Thm) => @bool.specl(t53, x54))(x55))
  })
  let t45 = @simp.gen_rewrite_rule(fn(x44 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x44
  }, @list.List([@reduct.thm("CR")]))
  let t47 = @tactics.first_assum(fn(x46 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x41 : @kernel.Thm) => @tactics.mp_tac(x41))(t45(x46))
  })
  let t40 = @simp.asm_rewrite_tac(@list.List([]))
  let t35 = @term_syntax.parse_term("(v : A)")
  let t36 = @list.List([@term_syntax.parse_term("(x : A)"), t35])
  let t39 = @tactics.first_x_assum(fn(x38 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x32 : @kernel.Thm) => @tactics.mp_tac(x32))(((x37 : @kernel.Thm) => @bool.specl(t36, x37))(x38))
  })
  let t29 = @term_syntax.parse_term("(v : A)")
  let t31 = @tactics.disch_then((x30 : @kernel.Thm) => @tactics.x_choose_tac(t29, x30))
  let t28 = @simp.asm_rewrite_tac(@list.List([]))
  let t23 = @term_syntax.parse_term("(u : A)")
  let t24 = @list.List([@term_syntax.parse_term("(x : A)"), t23])
  let t27 = @tactics.disch_then(fn(x26 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x20 : @kernel.Thm) => @tactics.mp_tac(x20))(((x25 : @kernel.Thm) => @bool.specl(t24, x25))(x26))
  })
  let t19 = @tactics.undisch_tac(@term_syntax.parse_term("∀ x : A, ∀ y : A, (R : (A, A) -> Bool)(x, y) → (∃ y' : A, (S : (A, A) -> Bool)(x, y'))"))
  let t18 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : A)"))(@tactics.strip_assume_tac))
  let t17 = @simp.rewrite_tac(@list.List([@rstc.thm("RTC_REFL")]))
  let t16 = @tactics.disch_then(@tactics.disj_cases_then2((x10 : @kernel.Thm) => @tactics.subst1_tac(x10), (x13 : @kernel.Thm) => @tactics.mp_tac(x13)))
  let t9 = @simp.gen_rewrite_tac(fn(x6 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s7 = @equal.land_conv(x6)
    fn(x8 : @kernel.Term) -> @kernel.Thm raise {
      s7(x8)
    }
  }, @list.List([@rstc.thm("RTC_CASES_R")]))
  let t5 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t4 = @tactics.first_assum(@tactics.match_mp_tac)
  let t3 = @simp.rewrite_tac(@list.List([@reduct.thm("NORMAL"), @class.thm("NOT_EXISTS_THM")]))
  let t2 = @simp.rewrite_tac(@list.List([@reduct.thm("SN_NOETHERIAN")]))
  let t1 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@reduct.thm("SN_TC"))]))
  let t65 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), t2), @tactics.strip_tac), @tactics.gen_tac), t3), @tactics.disch_tac), t4), t5), @tactics.disch_tac), t9), t16), t17), t18), t19), t27), t28), t31), t39), t40), @tactics.disch_tac), t47), t56), t57), @tactics.ants_tac), t58), t59), t63), t64)
  thm_store.set("CONVERGENT_MODIFY_LEMMA#v1", @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, SN(R) && CR(RTC(R)) && (∀ x : A, ∀ y : A, S(x, y) → TC(R, x, y)) && (∀ x : A, ∀ y : A, R(x, y) → (∃ y' : A, S(x, y'))) → (∀ y : A, NORMAL(R, y) → (∀ x : A, RTC(R, x, y) → RTC(S, x, y)))"), t65))
}

///|
/// CONVERGENT_MODIFY
fn step_3() -> Unit raise {
  let t110 = @meson.asm_meson_tac(@list.List([@rstc.thm("RTC_TRANS")]))
  let t109 = @simp.asm_rewrite_tac(@list.List([]))
  let t107 = @term_syntax.parse_term("(S : (A, A) -> Bool)")
  let t108 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(R : (A, A) -> Bool)"), t107]), thm_store.get("CONVERGENT_MODIFY_LEMMA#v1")))
  let t106 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : A)"))(@tactics.strip_assume_tac))
  let t102 = @term_syntax.parse_term("(z0 : A)")
  let t105 = @tactics.disch_then(fn(x104 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x99 : @kernel.Thm) => @tactics.mp_tac(x99))(((x103 : @kernel.Thm) => @bool.spec(t102, x103))(x104))
  })
  let t98 = @simp.rewrite_tac(@list.List([@reduct.thm("WN")]))
  let t96 = @kernel.assume_rule(@term_syntax.parse_term("SN((R : (A, A) -> Bool))"))
  let t97 = @tactics.mp_tac(@drule.match_mp(@reduct.thm("SN_WN"))(t96))
  let t95 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z0 : A)"))(@tactics.strip_assume_tac))
  let t94 = @list.List([@meson.asm_meson_tac(@list.List([@rstc.thm("RTC_INC_TC")])), @tactics.all_tac])
  let t88 = @term_syntax.parse_term("(y2 : A)")
  let t89 = @term_syntax.parse_term("(y1 : A)")
  let t90 = @list.List([@term_syntax.parse_term("(x : A)"), t89, t88])
  let t93 = @tactics.disch_then(fn(x92 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x85 : @kernel.Thm) => @tactics.mp_tac(x85))(((x91 : @kernel.Thm) => @bool.specl(t90, x91))(x92))
  })
  let t82 = @simp.gen_rewrite_rule(fn(x81 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x81
  }, @list.List([@reduct.thm("CR")]))
  let t84 = @tactics.first_assum(fn(x83 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x78 : @kernel.Thm) => @tactics.mp_tac(x78))(t82(x83))
  })
  let t75 = @term_syntax.parse_term("(y2 : A)")
  let t76 = @term_syntax.parse_term("(y1 : A)")
  let t77 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t76, t75]))
  let t74 = @simp.asm_rewrite_tac(@list.List([@reduct.thm("WCR")]))
  let t73 = @tactics.match_mp_tac(@reduct.thm("NEWMAN_LEMMA"))
  let t71 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@reduct.thm("SN_WF"))]))
  let t70 = @simp.rewrite_tac(@list.List([@equal.gsym(@rstc.thm("TC_INV")), @rstc.thm("WF_TC")]))
  let t69 = @simp.asm_rewrite_tac(@list.List([@rstc.thm("INV")]))
  let t68 = @tactics.exists_tac(@term_syntax.parse_term("INV(TC((R : (A, A) -> Bool)))"))
  let t67 = @tactics.match_mp_tac(@wf.thm("WF_SUBSET"))
  let t72 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@reduct.thm("SN_WF")])), t67), t68), t69), t70), t71), @tactics.all_tac])
  let t66 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b")))
  let t111 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t66), @tactics.conj_tac), t72), @tactics.disch_tac), t73), t74), t77), @tactics.strip_tac), t84), t93), @tactics.ants_tac), t94), t95), t97), t98), t105), t106), t108), t109), t110)
  thm_store.set("CONVERGENT_MODIFY", @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, SN(R) && CR(RTC(R)) && (∀ x : A, ∀ y : A, S(x, y) → TC(R, x, y)) && (∀ x : A, ∀ y : A, R(x, y) → (∃ y' : A, S(x, y'))) → SN(S) && CR(RTC(S))"), t111))
}

///|
/// EQUIVALENT_JOINABLE_MODIFY
fn step_4() -> Unit raise {
  let t160 = @meson.asm_meson_tac(@list.List([@rstc.thm("RTC_TRANS")]))
  let t159 = @simp.asm_rewrite_tac(@list.List([]))
  let t155 = @term_syntax.parse_term("(w : A)")
  let t158 = @tactics.disch_then(fn(x157 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x152 : @kernel.Thm) => @tactics.mp_tac(x152))(((x156 : @kernel.Thm) => @bool.spec(t155, x156))(x157))
  })
  let t151 = @simp.asm_rewrite_tac(@list.List([]))
  let t149 = @term_syntax.parse_term("(S : (A, A) -> Bool)")
  let t150 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(R : (A, A) -> Bool)"), t149]), thm_store.get("CONVERGENT_MODIFY_LEMMA#v1")))
  let t148 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(w : A)"))(@tactics.strip_assume_tac))
  let t144 = @term_syntax.parse_term("(z : A)")
  let t147 = @tactics.disch_then(fn(x146 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x141 : @kernel.Thm) => @tactics.mp_tac(x141))(((x145 : @kernel.Thm) => @bool.spec(t144, x145))(x146))
  })
  let t140 = @simp.rewrite_tac(@list.List([@reduct.thm("WN")]))
  let t138 = @drule.match_mp(@reduct.thm("SN_WN"))
  let t161 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x139 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x135 : @kernel.Thm) => @tactics.mp_tac(x135))(t138(x139))
  }), t140), t147), t148), t150), t151), t158), t159), t160)
  let t134 = @simp.asm_rewrite_tac(@list.List([]))
  let t133 = @tactics.match_mp_tac(@rstc.thm("TC_MONO"))
  let t132 = @simp.gen_rewrite_tac(fn(x131 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x127 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      ((x123 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x120 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s121 = @equal.binder_conv(x120)
        fn(x122 : @kernel.Term) -> @kernel.Thm raise {
          s121(x122)
        }
      }, x123))((fn(x124 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s125 = @equal.rand_conv(x124)
        fn(x126 : @kernel.Term) -> @kernel.Thm raise {
          s125(x126)
        }
      })(x127))
    })((fn(x128 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s129 = @equal.once_depth_conv(x128)
      fn(x130 : @kernel.Term) -> @kernel.Thm raise {
        s129(x130)
      }
    })(x131))
  }, @list.List([@equal.gsym(@rstc.thm("TC_IDEMP"))]))
  let t119 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, ∀ y : A, TC((S : (A, A) -> Bool), x, y) → TC((R : (A, A) -> Bool), x, y)"), fn(x117 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x117
    @meson.asm_meson_tac(@list.List([th_1]))
  })
  let t116 = @simp.rewrite_tac(@list.List([@rstc.thm("RTC"), @rstc.thm("RC_CASES")]))
  let t162 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, ∀ y : A, RTC((S : (A, A) -> Bool), x, y) → RTC((R : (A, A) -> Bool), x, y)"), fn(x114 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x114
    @meson.asm_meson_tac(@list.List([th]))
  }), t116), t119), t132), t133), t134), t161])
  let t113 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : A)"))(@tactics.strip_assume_tac))
  let t112 = @simp.rewrite_tac(@list.List([@reduct.thm("JOINABLE")]))
  let t163 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t112), @tactics.eq_tac), t113), t162)
  thm_store.set("EQUIVALENT_JOINABLE_MODIFY", @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, SN(R) && CR(RTC(R)) && (∀ x : A, ∀ y : A, S(x, y) → TC(R, x, y)) && (∀ x : A, ∀ y : A, R(x, y) → (∃ y' : A, S(x, y'))) → (∀ x : A, ∀ y : A, JOINABLE(S, x, y) == JOINABLE(R, x, y))"), t163))
}

///|
/// EQUIVALENT_RSTC_MODIFY
fn step_5() -> Unit raise {
  let t171 = @simp.asm_simp_tac(@list.List([]))
  let t170 = @simp.asm_rewrite_tac(@list.List([]))
  let t169 = @simp.asm_simp_tac(@list.List([@reduct.thm("CR_RSTC_JOINABLE")]))
  let t167 = @term_syntax.parse_term("(S : (A, A) -> Bool)")
  let t168 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(R : (A, A) -> Bool)"), t167]), thm_store.get("EQUIVALENT_JOINABLE_MODIFY")))
  let t166 = @simp.asm_rewrite_tac(@list.List([]))
  let t164 = @term_syntax.parse_term("(S : (A, A) -> Bool)")
  let t165 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(R : (A, A) -> Bool)"), t164]), thm_store.get("CONVERGENT_MODIFY")))
  let t172 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t165), t166), t168), t169), t170), t171)
  thm_store.set("EQUIVALENT_RSTC_MODIFY", @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, SN(R) && CR(RTC(R)) && (∀ x : A, ∀ y : A, S(x, y) → TC(R, x, y)) && (∀ x : A, ∀ y : A, R(x, y) → (∃ y' : A, S(x, y'))) → (∀ x : A, ∀ y : A, RSTC(S, x, y) == RSTC(R, x, y))"), t172))
}

///|
/// EQUIVALENT_MODIFY
fn step_6() -> Unit raise {
  let t177 = @simp.asm_rewrite_tac(@list.List([]))
  let t175 = @tactics.match_mp_tac(thm_store.get("EQUIVALENT_RSTC_MODIFY"))
  let t174 = @tactics.exists_tac(@term_syntax.parse_term("(R : (A, A) -> Bool)"))
  let t176 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CONVERGENT_MODIFY")), t174), t175])
  let t173 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t178 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t173), @tactics.conj_tac), t176), t177)
  thm_store.set("EQUIVALENT_MODIFY", @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, SN(R) && CR(RTC(R)) && (∀ x : A, ∀ y : A, S(x, y) → TC(R, x, y)) && (∀ x : A, ∀ y : A, R(x, y) → (∃ y' : A, S(x, y'))) → SN(S) && CR(RTC(S)) && (∀ x : A, ∀ y : A, RSTC(S, x, y) == RSTC(R, x, y))"), t178))
}

///|
/// EQUIVALENT_MODIFY_RIGHT
fn step_7() -> Unit raise {
  let t195 = @meson.asm_meson_tac(@list.List([]))
  let t196 = @meson.asm_meson_tac(@list.List([]))
  let t194 = @simp.asm_rewrite_tac(@list.List([]))
  let t193 = @tactics.exists_tac(@term_syntax.parse_term("(u : A)"))
  let t192 = @simp.gen_rewrite_tac(fn(x191 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x191
  }, @list.List([@rstc.thm("TC_RTC_CASES_R")]))
  let t190 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : A)"))(@tactics.strip_assume_tac))
  let t187 = @kernel.assume_rule(@term_syntax.parse_term("(S' : (A, A) -> Bool)((x : A), (y : A))"))
  let t197 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x189 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x184 : @kernel.Thm) => @tactics.mp_tac(x184))((fn(x188 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x188)(t187)
    })(x189))
  }), t190), t192), t193), t194)
  let t183 = @simp.asm_rewrite_tac(@list.List([]))
  let t198 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@rstc.thm("TC_INC")), t183), t197, t196, t195])
  let t181 = @term_syntax.parse_term("(y : A)")
  let t182 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t181]))
  let t180 = @simp.asm_rewrite_tac(@list.List([]))
  let t179 = @tactics.match_mp_tac(thm_store.get("EQUIVALENT_MODIFY"))
  let t199 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t179), t180), @tactics.conj_tac), t182), @tactics.strip_tac), t198)
  thm_store.set("EQUIVALENT_MODIFY_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, ∀ S' : (A, A) -> Bool, SN((x : A) => (y : A) => R(x, y) || S(x, y)) && CR(RTC((x : A) => (y : A) => R(x, y) || S(x, y))) && (∀ s : A, ∀ t : A, S(s, t) → (∃ t' : A, S'(s, t'))) && (∀ s : A, ∀ t : A, S'(s, t) → (∃ u : A, S(s, u) && RTC((x : A) => (y : A) => R(x, y) || S(x, y), u, t))) → SN((x : A) => (y : A) => R(x, y) || S'(x, y)) && CR(RTC((x : A) => (y : A) => R(x, y) || S'(x, y))) && (∀ x : A, ∀ y : A, RSTC((x : A) => (y : A) => R(x, y) || S'(x, y), x, y) == RSTC((x : A) => (y : A) => R(x, y) || S(x, y), x, y))"), t199))
}

///|
/// CONVERGENT_DELETE_LEFT
fn step_8() -> Unit raise {
  let t205 = @meson.asm_meson_tac(@list.List([]))
  let t204 = @simp.asm_simp_tac(@list.List([@rstc.thm("TC_INC")]))
  let t202 = @term_syntax.parse_term("(y : A)")
  let t203 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t202]))
  let t201 = @simp.asm_rewrite_tac(@list.List([]))
  let t200 = @tactics.match_mp_tac(thm_store.get("EQUIVALENT_MODIFY"))
  let t206 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t200), t201), @tactics.conj_tac), t203), @tactics.disch_tac), t204), t205)
  thm_store.set("CONVERGENT_DELETE_LEFT", @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, SN((x : A) => (y : A) => R(x, y) || S(x, y)) && CR(RTC((x : A) => (y : A) => R(x, y) || S(x, y))) && (∀ x : A, ∀ y : A, S(x, y) → (∃ z : A, R(x, z))) → SN(R) && CR(RTC(R)) && (∀ x : A, ∀ y : A, RSTC(R, x, y) == RSTC((x : A) => (y : A) => R(x, y) || S(x, y), x, y))"), t206))
}

///|
/// CONVERGENT_MODIFY_LEMMA
fn step_9() -> Unit raise {
  let t427 = @simp.simp_tac(@list.List([]))
  let t426 = @tactics.match_mp_tac(@rstc.thm("RTC_MONO"))
  let t424 = @term_syntax.parse_term("(s : A)")
  let t425 = @tactics.map_every(fn(x422 : @kernel.Term) -> (@tactics.Tactic) {
    let s_6 = x422
    @tactics.spec_tac(s_6, s_6)
  }, @list.List([@term_syntax.parse_term("(s' : A)"), t424]))
  let t421 = @tactics.undisch_tac(@term_syntax.parse_term("RTC((R : (A, A) -> Bool), (s : A), (s' : A))"))
  let t420 = @simp.asm_rewrite_tac(@list.List([]))
  let t419 = @tactics.exists_tac(@term_syntax.parse_term("(s' : A)"))
  let t418 = @simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES")]))
  let t417 = @simp.asm_rewrite_tac(@list.List([]))
  let t415 = @meson.meson_tac(@list.List([]))
  let t414 = @simp.rewrite_tac(@list.List([]))
  let t411 = @simp.gen_rewrite_rule(fn(x410 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x410
  }, @list.List([@reduct.thm("NORMAL")]))
  let t413 = @tactics.first_assum(fn(x412 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x407 : @kernel.Thm) => @tactics.mp_tac(x407))(t411(x412))
  })
  let t406 = @simp.asm_rewrite_tac(@list.List([]))
  let t405 = @class.asm_cases_tac(@term_syntax.parse_term("(z : A) == (t : A)"))
  let t404 = @simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES_R")]))
  let t416 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("RTC((x : A) => (y : A) => (R : (A, A) -> Bool)(x, y) || (S : (A, A) -> Bool)(x, y), (t : A), (z : A))")), t404), t405), t406), t413), t414), t415), @tactics.all_tac])
  let t403 = @tactics.subgoal_then(@term_syntax.parse_term("(z : A) == (t : A)"), (x400 : @kernel.Thm) => @tactics.subst_all_tac(x400))
  let t399 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : A)"))(@tactics.strip_assume_tac))
  let t396 = @simp.asm_rewrite_tac(@list.List([]))
  let t395 = @tactics.exists_tac(@term_syntax.parse_term("(u : A)"))
  let t397 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES_R")])), @tactics.disj2_tac), t395), t396)
  let t394 = @simp.simp_tac(@list.List([]))
  let t393 = @tactics.match_mp_tac(@rstc.thm("RTC_MONO"))
  let t391 = @term_syntax.parse_term("(s : A)")
  let t392 = @tactics.map_every(fn(x389 : @kernel.Term) -> (@tactics.Tactic) {
    let s_5 = x389
    @tactics.spec_tac(s_5, s_5)
  }, @list.List([@term_syntax.parse_term("(s' : A)"), t391]))
  let t398 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("RTC((R : (A, A) -> Bool), (s : A), (s' : A))")), t392), t393), t394), t397])), @tactics.all_tac])
  let t383 = @term_syntax.parse_term("(t : A)")
  let t384 = @term_syntax.parse_term("(s' : A)")
  let t385 = @list.List([@term_syntax.parse_term("(s : A)"), t384, t383])
  let t388 = @tactics.disch_then(fn(x387 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x380 : @kernel.Thm) => @tactics.mp_tac(x380))(((x386 : @kernel.Thm) => @bool.specl(t385, x386))(x387))
  })
  let t377 = @simp.gen_rewrite_rule(fn(x376 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x376
  }, @list.List([@reduct.thm("CR")]))
  let t379 = @tactics.first_assum(fn(x378 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x373 : @kernel.Thm) => @tactics.mp_tac(x373))(t377(x378))
  })
  let t371 = @simp.simp_tac(@list.List([]))
  let t370 = @tactics.match_mp_tac(@rstc.thm("RTC_MONO"))
  let t368 = @term_syntax.parse_term("(s : A)")
  let t369 = @tactics.map_every(fn(x366 : @kernel.Term) -> (@tactics.Tactic) {
    let s_4 = x366
    @tactics.spec_tac(s_4, s_4)
  }, @list.List([@term_syntax.parse_term("(s' : A)"), t368]))
  let t365 = @tactics.undisch_tac(@term_syntax.parse_term("RTC((R : (A, A) -> Bool), (s : A), (s' : A))"))
  let t364 = @simp.asm_rewrite_tac(@list.List([]))
  let t372 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@rstc.thm("RTC_NE_IMP_TC")), t364), t365), t369), t370), t371), @tactics.all_tac])
  let t360 = @term_syntax.parse_term("(s' : A)")
  let t363 = @tactics.first_assum(fn(x362 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x357 : @kernel.Thm) => @tactics.mp_tac(x357))(((x361 : @kernel.Thm) => @bool.spec(t360, x361))(x362))
  })
  let t355 = @simp.simp_tac(@list.List([]))
  let t354 = @tactics.match_mp_tac(@rstc.thm("RTC_MONO"))
  let t352 = @term_syntax.parse_term("(u : A)")
  let t353 = @tactics.map_every(fn(x350 : @kernel.Term) -> (@tactics.Tactic) {
    let s_3 = x350
    @tactics.spec_tac(s_3, s_3)
  }, @list.List([@term_syntax.parse_term("(u' : A)"), t352]))
  let t349 = @tactics.undisch_tac(@term_syntax.parse_term("RTC((R : (A, A) -> Bool), (u : A), (u' : A))"))
  let t348 = @simp.asm_rewrite_tac(@list.List([]))
  let t347 = @tactics.undisch_then(@term_syntax.parse_term("(s' : A) == (s : A)"), (x344 : @kernel.Thm) => @tactics.subst_all_tac(x344))
  let t343 = @tactics.exists_tac(@term_syntax.parse_term("(u' : A)"))
  let t342 = @simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES_L")]))
  let t341 = @simp.asm_rewrite_tac(@list.List([]))
  let t340 = @tactics.exists_tac(@term_syntax.parse_term("(u : A)"))
  let t339 = @simp.once_rewrite_tac(@list.List([@rstc.thm("TC_RTC_CASES_R")]))
  let t338 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) → !a → (b : Bool)")))
  let t337 = @simp.rewrite_tac(@list.List([@rstc.thm("INV")]))
  let t333 = @term_syntax.parse_term("(s : A)")
  let t336 = @tactics.disch_then(fn(x335 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x330 : @kernel.Thm) => @tactics.mp_tac(x330))(((x334 : @kernel.Thm) => @bool.spec(t333, x334))(x335))
  })
  let t327 = @drule.match_mp(@wf.thm("WF_REFL"))
  let t329 = @tactics.first_assum(fn(x328 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x324 : @kernel.Thm) => @tactics.mp_tac(x324))(t327(x328))
  })
  let t356 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@reduct.thm("SN_NOETHERIAN")), @reduct.thm("SN_WF")]))), t329), t336), t337), t338), t339), t340), t341), t342), @tactics.disj2_tac), t343), t347), t348), t349), t353), t354), t355), @tactics.all_tac])
  let t323 = @class.asm_cases_tac(@term_syntax.parse_term("(s' : A) == (s : A)"))
  let t321 = @simp.simp_tac(@list.List([]))
  let t320 = @tactics.match_mp_tac(@rstc.thm("RTC_MONO"))
  let t318 = @term_syntax.parse_term("(s : A)")
  let t319 = @tactics.map_every(fn(x316 : @kernel.Term) -> (@tactics.Tactic) {
    let s_2 = x316
    @tactics.spec_tac(s_2, s_2)
  }, @list.List([@term_syntax.parse_term("(s' : A)"), t318]))
  let t315 = @tactics.undisch_tac(@term_syntax.parse_term("RTC((R : (A, A) -> Bool), (s : A), (s' : A))"))
  let t314 = @simp.asm_rewrite_tac(@list.List([]))
  let t313 = @tactics.exists_tac(@term_syntax.parse_term("(s' : A)"))
  let t312 = @simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES_L")]))
  let t311 = @simp.asm_rewrite_tac(@list.List([]))
  let t310 = @tactics.exists_tac(@term_syntax.parse_term("(u' : A)"))
  let t309 = @simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES")]))
  let t308 = @simp.asm_rewrite_tac(@list.List([]))
  let t306 = @meson.meson_tac(@list.List([]))
  let t305 = @simp.rewrite_tac(@list.List([]))
  let t302 = @simp.gen_rewrite_rule(fn(x301 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x301
  }, @list.List([@reduct.thm("NORMAL")]))
  let t304 = @tactics.first_assum(fn(x303 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x298 : @kernel.Thm) => @tactics.mp_tac(x298))(t302(x303))
  })
  let t297 = @simp.asm_rewrite_tac(@list.List([]))
  let t296 = @class.asm_cases_tac(@term_syntax.parse_term("(z : A) == (t : A)"))
  let t295 = @simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES_R")]))
  let t307 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("RTC((x : A) => (y : A) => (R : (A, A) -> Bool)(x, y) || (S : (A, A) -> Bool)(x, y), (t : A), (z : A))")), t295), t296), t297), t304), t305), t306), @tactics.all_tac])
  let t294 = @tactics.subgoal_then(@term_syntax.parse_term("(z : A) == (t : A)"), (x291 : @kernel.Thm) => @tactics.subst_all_tac(x291))
  let t290 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : A)"))(@tactics.strip_assume_tac))
  let t288 = @simp.asm_rewrite_tac(@list.List([]))
  let t287 = @tactics.exists_tac(@term_syntax.parse_term("(u : A)"))
  let t286 = @simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES_R")]))
  let t285 = @simp.simp_tac(@list.List([]))
  let t284 = @tactics.match_mp_tac(@rstc.thm("RTC_MONO"))
  let t282 = @term_syntax.parse_term("(u : A)")
  let t283 = @tactics.map_every(fn(x280 : @kernel.Term) -> (@tactics.Tactic) {
    let s_1 = x280
    @tactics.spec_tac(s_1, s_1)
  }, @list.List([@term_syntax.parse_term("(u' : A)"), t282]))
  let t279 = @tactics.undisch_tac(@term_syntax.parse_term("RTC((R : (A, A) -> Bool), (u : A), (u' : A))"))
  let t278 = @simp.asm_rewrite_tac(@list.List([]))
  let t277 = @tactics.exists_tac(@term_syntax.parse_term("(u : A)"))
  let t289 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES_R")])), @tactics.disj2_tac), t277), t278), t279), t283), t284), t285), @tactics.all_tac])), t286), @tactics.disj2_tac), t287), t288), @tactics.all_tac])
  let t271 = @term_syntax.parse_term("(t : A)")
  let t272 = @term_syntax.parse_term("(u' : A)")
  let t273 = @list.List([@term_syntax.parse_term("(s : A)"), t272, t271])
  let t276 = @tactics.disch_then(fn(x275 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x268 : @kernel.Thm) => @tactics.mp_tac(x268))(((x274 : @kernel.Thm) => @bool.specl(t273, x274))(x275))
  })
  let t265 = @simp.gen_rewrite_rule(fn(x264 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x264
  }, @list.List([@reduct.thm("CR")]))
  let t267 = @tactics.first_assum(fn(x266 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x261 : @kernel.Thm) => @tactics.mp_tac(x261))(t265(x266))
  })
  let t259 = @simp.simp_tac(@list.List([]))
  let t258 = @tactics.match_mp_tac(@rstc.thm("RTC_MONO"))
  let t256 = @term_syntax.parse_term("(u : A)")
  let t257 = @tactics.map_every(fn(x254 : @kernel.Term) -> (@tactics.Tactic) {
    let s = x254
    @tactics.spec_tac(s, s)
  }, @list.List([@term_syntax.parse_term("(u' : A)"), t256]))
  let t253 = @tactics.undisch_tac(@term_syntax.parse_term("RTC((R : (A, A) -> Bool), (u : A), (u' : A))"))
  let t252 = @simp.asm_rewrite_tac(@list.List([]))
  let t251 = @tactics.exists_tac(@term_syntax.parse_term("(u : A)"))
  let t260 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@rstc.thm("TC_RTC_CASES_R")])), t251), t252), t253), t257), t258), t259), @tactics.all_tac])
  let t248 = @term_syntax.parse_term("(u' : A)")
  let t322 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_assum(fn(x250 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x245 : @kernel.Thm) => @tactics.mp_tac(x245))(((x249 : @kernel.Thm) => @bool.spec(t248, x249))(x250))
  }), @tactics.ants_tac), t260), t267), t276), @tactics.ants_tac), t289), t290), t294), t307), t308), @tactics.disch_tac), t309), @tactics.disj2_tac), t310), t311), t312), @tactics.disj2_tac), t313), t314), t315), t319), t320), t321), @tactics.all_tac])
  let t243 = @term_syntax.parse_term("(u' : A)")
  let t244 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(s' : A)"), t243]))
  let t242 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t241 = @simp.asm_rewrite_tac(@list.List([]))
  let t236 = @term_syntax.parse_term("(u : A)")
  let t237 = @list.List([@term_syntax.parse_term("(s : A)"), t236])
  let t240 = @tactics.first_x_assum(fn(x239 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x233 : @kernel.Thm) => @tactics.mp_tac(x233))(((x238 : @kernel.Thm) => @bool.specl(t237, x238))(x239))
  })
  let t231 = @simp.asm_rewrite_tac(@list.List([]))
  let t230 = @tactics.exists_tac(@term_syntax.parse_term("(u : A)"))
  let t229 = @simp.once_rewrite_tac(@list.List([@rstc.thm("RTC_CASES_R")]))
  let t228 = @simp.asm_rewrite_tac(@list.List([]))
  let t226 = @simp.asm_rewrite_tac(@list.List([]))
  let t227 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@rstc.thm("TC_CASES_R")])), t226), @tactics.all_tac])
  let t232 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.first_assum(fn(x224 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x224
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(u : A)"), th)), @tactics.ants_tac)
  }), t227), t228), @tactics.disch_tac), t229), @tactics.disj2_tac), t230), t231), @tactics.all_tac])
  let t223 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : A)"))(@tactics.strip_assume_tac))
  let t222 = @simp.rewrite_tac(@list.List([@rstc.thm("RTC_REFL")]))
  let t221 = @tactics.disch_then(@tactics.disj_cases_then2((x215 : @kernel.Thm) => @tactics.subst1_tac(x215), (x218 : @kernel.Thm) => @tactics.mp_tac(x218)))
  let t214 = @simp.gen_rewrite_tac(fn(x211 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s212 = @equal.land_conv(x211)
    fn(x213 : @kernel.Term) -> @kernel.Thm raise {
      s212(x213)
    }
  }, @list.List([@rstc.thm("RTC_CASES_R")]))
  let t210 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : A)"))
  let t209 = @tactics.first_assum(@tactics.match_mp_tac)
  let t208 = @simp.rewrite_tac(@list.List([@reduct.thm("SN_NOETHERIAN")]))
  let t207 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@reduct.thm("SN_TC"))]))
  let t428 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t207), t208), @tactics.strip_tac), t209), t210), @tactics.disch_tac), t214), t221), t222), t223), t232), t240), t241), t242), t244), @tactics.strip_tac), t322), t323), t356), t363), @tactics.ants_tac), t372), t379), t388), @tactics.ants_tac), t398), t399), t403), t416), t417), @tactics.disch_tac), t418), @tactics.disj2_tac), t419), t420), t421), t425), t426), t427)
  thm_store.set("CONVERGENT_MODIFY_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, ∀ S' : (A, A) -> Bool, ∀ t : A, SN((x : A) => (y : A) => R(x, y) || S(x, y) || S'(x, y)) && CR(RTC((x : A) => (y : A) => R(x, y) || S(x, y))) && (∀ s : A, ∀ t : A, S(s, t) → (∃ s' : A, ∃ t' : A, RTC(R, s, s') && RTC(R, t, t') && (S'(s', t') || S'(t', s')))) && NORMAL((x : A) => (y : A) => R(x, y) || S(x, y), t) → (∀ s : A, RTC((x : A) => (y : A) => R(x, y) || S(x, y), s, t) → RTC((x : A) => (y : A) => R(x, y) || S'(x, y), s, t))"), t428))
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
}
