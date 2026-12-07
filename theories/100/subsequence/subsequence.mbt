// Translated from upstream 100/subsequence.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/subsequence")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// lemma
fn step_1() -> Unit raise {
  let t10 = @sets.set_tac(@list.List([]))
  let t9 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @sets.thm("IN_ELIM_THM")]))
  let t8 = @simp.gen_rewrite_tac(fn(x5 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6 = @equal.rand_conv(x5)
    fn(x7 : @kernel.Term) -> @kernel.Thm raise {
      s6(x7)
    }
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t4 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t3 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE")]))
  let t2 = @simp.gen_rewrite_tac(fn(x1 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1
  }, @list.List([@sets.thm("EXTENSION")]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2), @tactics.gen_tac), t3), t4), t8), t9), t10)
  thm_store.set("lemma", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> _, ∀ s : (_) -> Bool, s == UNIONS(IMAGE((a : _) => {(x : _) | IN(x, s) && f(x) == a}, IMAGE(f, s)))"), t11))
}

///|
/// PIGEONHOLE_LEMMA
fn step_2() -> Unit raise {
  let t68 = @sets.set_tac(@list.List([]))
  let t67 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t66 = @simp.asm_rewrite_tac(@list.List([]))
  let t62 = @term_syntax.parse_term("(n : Num)")
  let t65 = @tactics.disch_then(fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s60 = @tactics.mp_tac(x59)
      fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s60(x61)
      }
    })(((x63 : @kernel.Thm) => @bool.spec(t62, x63))(x64))
  })
  let t58 = @simp.asm_rewrite_tac(@list.List([]))
  let t57 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("{(y : A) | IN(y, (s : (A) -> Bool)) && (f : (A) -> B)(y) == f((x : A))}"), @sets.thm("CHOOSE_SUBSET")))
  let t56 = @simp.rewrite_tac(@list.List([]))
  let t55 = @tactics.first_x_assum(fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s48 = @tactics.mp_tac(x47)
      fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s48(x49)
      }
    })(((x53 : @kernel.Thm) => @lib.check(fn(x52 : @kernel.Thm) -> Bool {
      (fn(x50 : @kernel.Term) -> Bool {
        @basics.is_neg(x50)
      })((fn(x51 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x51)
      })(x52))
    }, x53))(x54))
  })
  let t46 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= (x : Num)) → x <= n - 1")))
  let t44 = @simp.asm_simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t43 = @tactics.exists_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t45 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_SUBSET")), t43), t44), @tactics.all_tac])
  let t42 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b")))
  let t41 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t40 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t39 = @simp.asm_simp_tac(@list.List([@sets.thm("HAS_SIZE"), @sets.thm("FINITE_IMAGE")]))
  let t38 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@sets.set_rule(@term_syntax.parse_term("{(t : (_) -> _)((x : _)) | IN(x, (s : (_) -> Bool))} == IMAGE(t, s)"))]))(@sets.thm("CARD_UNIONS_LE")))
  let t37 = @simp.gen_rewrite_tac(fn(x34 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s35 = @equal.rand_conv(x34)
    fn(x36 : @kernel.Term) -> @kernel.Thm raise {
      s35(x36)
    }
  }, @list.List([@arith.thm("MULT_SYM")]))
  let t33 = @simp.rewrite_tac(@list.List([@arith.thm("NOT_LT")]))
  let t32 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t31 = @tactics.disch_then(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x21
    @simp.gen_rewrite_tac(fn(x30 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x23 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s24 = @equal.land_conv(x23)
        fn(x25 : @kernel.Term) -> @kernel.Thm raise {
          s24(x25)
        }
      })(((x29 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x26 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s27 = @equal.rand_conv(x26)
        fn(x28 : @kernel.Term) -> @kernel.Thm raise {
          s27(x28)
        }
      }, x29))(x30))
    }, @list.List([th]))
  })
  let t19 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t20 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> B)"), t19]), thm_store.get("lemma")))
  let t18 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s13 = @tactics.assume_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  }, fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s16 = @tactics.mp_tac(x15)
    fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s16(x17)
    }
  }))
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t18), t20), t31), t32), t33), @tactics.strip_tac), t37), t38), t39), t40), t41), @tactics.disch_tac), t42), @tactics.conj_tac), t45), @tactics.disch_tac), t46), @tactics.disch_tac), t55), t56), t57), t58), t65), t66), t67), t68)
  thm_store.set("PIGEONHOLE_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ n : Num, FINITE(s) && (n - 1) * CARD(IMAGE(f, s)) < CARD(s) → (∃ t : (A) -> Bool, ∃ a : B, SUBSET(t, s) && HAS_SIZE(t, n) && (∀ x : A, IN(x, t) → f(x) == a))"), t69))
}

///|
/// mono_on
fn step_3() -> Unit raise {
  thm_store.set("mono_on", @define.define_(@term_syntax.parse_term("(mono_on : ((Num) -> Real, (Real, Real) -> Bool, (Num) -> Bool) -> Bool)((f : (Num) -> Real), (r : (Real, Real) -> Bool), (s : (Num) -> Bool)) == (∀ i : Num, ∀ j : Num, IN(i, s) && IN(j, s) && i <= j → r(f(i), f(j)))")))
}

///|
/// MONO_ON_SUBSET
fn step_4() -> Unit raise {
  let t70 = @meson.meson_tac(@list.List([]))
  let t71 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("mono_on"), @sets.thm("SUBSET")])), t70)
  thm_store.set("MONO_ON_SUBSET", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, SUBSET(t, s) && mono_on((f : (Num) -> Real), (r : (Real, Real) -> Bool), s) → mono_on(f, r, t)"), t71))
}

///|
/// ERDOS_SZEKERES
fn step_5() -> Unit raise {
  let t187 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_REFL"), @realax.thm("REAL_LE_TRANS"), @realarith.thm("REAL_LT_IMP_LE"), @arith.thm("NOT_LE"), @arith.thm("LT_REFL"), @arith.thm("LE_TRANS")]))
  let t186 = @simp.rewrite_tac(@list.List([thm_store.get("mono_on"), @sets.thm("IN_INSERT")]))
  let t185 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("mono_on")])))
  let t181 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_INSERT"), @arith.thm("LE_REFL"), @arith.thm("LT_IMP_LE"), @arith.thm("LE_TRANS")]))
  let t182 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t180 = @meson.asm_meson_tac(@list.List([@arith.thm("NOT_LT")]))
  let t183 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE_CLAUSES"), @equal.gsym(@arith.thm("ADD1"))])), t180)
  let t184 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t183, @tactics.all_tac, t182, t181])
  let t179 = @tactics.repeat_tac(@tactics.conj_tac)
  let t178 = @tactics.exists_tac(@term_syntax.parse_term("INSERT((i : Num), (s : (Num) -> Bool))"))
  let t177 = @simp.rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM")]))
  let t175 = @equal.gsym(@realarith.thm("REAL_NOT_LT"))
  let t176 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((k : Num) + 1 <= k)")), t175]))
  let t170 = @term_syntax.parse_term("(k : Num) + 1")
  let t174 = @tactics.disch_then(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x172 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s168 = @tactics.mp_tac(x167)
        fn(x169 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s168(x169)
        }
      })(((x171 : @kernel.Thm) => @bool.spec(t170, x171))(x172))
    })(@bool.conjunct2(x173))
  })
  let t166 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("SUBSET")])), @tactics.all_tac])
  let t163 = @tactics.x_choose_then(@term_syntax.parse_term("(s : (Num) -> Bool)"))(@tactics.strip_assume_tac)
  let t165 = @tactics.disch_then(fn(x164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t163(@bool.conjunct1(x164))
  })
  let t162 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("SUBSET")])), @tactics.all_tac])
  let t161 = @tactics.remove_then("*", fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x158
    let t160 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(j : Num)"), th_2))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(i : Num)"), th_2)), t160)
  })
  let t157 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t156 = @simp.rewrite_tac(@list.List([@arith.thm("LE_LT"), @realax.thm("real_ge")]))
  let t154 = @term_syntax.parse_term("(j : Num)")
  let t155 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t154]))
  let t153 = @simp.asm_rewrite_tac(@list.List([thm_store.get("mono_on")]))
  let t152 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(@tactics.strip_assume_tac))
  let t151 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : (Num) -> Bool)"))
  let t150 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t148 = @meson.asm_meson_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t147 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t146 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t145 = @tactics.match_mp_tac(@sets.thm("CARD_SUBSET"))
  let t144 = @simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_LCANCEL")]))
  let t143 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("CARD_NUMSEG_1")])), @int.arith_tac)])
  let t142 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) * CARD(op_dot_dot(1, (m : Num)))"))
  let t141 = @tactics.match_mp_tac(@arith.thm("LET_TRANS"))
  let t140 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("CARD_NUMSEG_1"), @arith.thm("ADD_SUB")]))
  let t149 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PIGEONHOLE_LEMMA")), t140), t141), t142), @tactics.conj_tac), t143), t144), @tactics.disj2_tac), t145), t146), t147), t148), @tactics.all_tac])
  let t139 = @tactics.subgoal_then(@term_syntax.parse_term("∃ s : (Num) -> Bool, ∃ k : Num, SUBSET(s, op_dot_dot(1, (m : Num) * (n : Num) + 1)) && HAS_SIZE(s, n + 1) && (∀ i : Num, IN(i, s) → (t : (Num) -> Num)(i) == k)"), fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s137 = @tactics.mp_tac(x136)
    fn(x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s137(x138)
    }
  })
  let t134 = @simp.simp_tac(@list.List([thm_store.get("mono_on"), @sets.thm("IN_SING"), @realax.thm("REAL_LE_REFL")]))
  let t133 = @simp.simp_tac(@list.List([@sets.thm("FINITE_RULES"), @sets.thm("CARD_CLAUSES"), @sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH")]))
  let t132 = @simp.asm_simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_SING"), @arith.thm("LE_REFL"), @sets.thm("HAS_SIZE"), @sets.thm("FINITE_INSERT")]))
  let t131 = @tactics.exists_tac(@term_syntax.parse_term("INSERT((i : Num), EMPTY)"))
  let t130 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t129 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((m : Num) + 1 <= (n : Num)) → n <= m"))]))])
  let t124 = @term_syntax.parse_term("1")
  let t128 = @tactics.disch_then(fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s122 = @tactics.mp_tac(x121)
        fn(x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s122(x123)
        }
      })(((x125 : @kernel.Thm) => @bool.spec(t124, x125))(x126))
    })(@bool.conjunct2(x127))
  })
  let t120 = @simp.asm_rewrite_tac(@list.List([]))
  let t119 = @tactics.disch_then(fn(x117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_1 = x117
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th_1))
  })
  let t116 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t135 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x113
    let t115 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
    @tactics.then_tac(@tactics.mp_tac(th), t115)
  }), t116), t119), t120), t128), @tactics.strip_tac), @tactics.conj_tac), t129), t130), t131), t132), t133), t134), @tactics.all_tac])
  let t112 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, IN(i, op_dot_dot(1, (m : Num) * (n : Num) + 1)) → 1 <= (t : (Num) -> Num)(i) && t(i) <= m"), fn(x109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s110 = @tactics.assume_tac(x109)
    fn(x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s110(x111)
    }
  })
  let t107 = @meson.asm_meson_tac(@list.List([@sets.thm("HAS_SIZE"), thm_store.get("MONO_ON_SUBSET"), @sets.thm("SUBSET_TRANS")]))
  let t106 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(s : (Num) -> Bool)"), @sets.thm("CHOOSE_SUBSET")))
  let t103 = @tactics.x_choose_then(@term_syntax.parse_term("(s : (Num) -> Bool)"))(@tactics.strip_assume_tac)
  let t105 = @tactics.disch_then(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t103(@bool.conjunct1(x104))
  })
  let t102 = @simp.asm_rewrite_tac(@list.List([]))
  let t98 = @term_syntax.parse_term("(i : Num)")
  let t101 = @tactics.first_x_assum(fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s96 = @tactics.mp_tac(x95)
      fn(x97 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s96(x97)
      }
    })(((x99 : @kernel.Thm) => @bool.spec(t98, x99))(x100))
  })
  let t108 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(@tactics.strip_assume_tac)), t101), t102), t105), t106), t107), @tactics.all_tac])
  let t94 = @class.asm_cases_tac(@term_syntax.parse_term("∃ i : Num, IN(i, op_dot_dot(1, (m : Num) * (n : Num) + 1)) && m + 1 <= (t : (Num) -> Num)(i)"))
  let t91 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : (Num) -> Num)"))(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s89 = ((x87 : @kernel.Thm) => @tactics.label_tac("*", x87))(x88)
    fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s89(x90)
    }
  }))
  let t92 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("RIGHT_IMP_EXISTS_THM"), @class.thm("SKOLEM_THM")])), t91)
  let t84 = @meson.asm_meson_tac(@list.List([@sets.thm("CARD_SUBSET"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("HAS_SIZE")]))
  let t85 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("CARD(op_dot_dot(1, (m : Num) * (n : Num) + 1))")), t84)
  let t83 = @simp.simp_tac(@list.List([thm_store.get("mono_on"), @sets.thm("IN_SING"), @realax.thm("REAL_LE_REFL")]))
  let t82 = @simp.simp_tac(@list.List([@sets.thm("FINITE_RULES"), @sets.thm("CARD_CLAUSES"), @sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH")]))
  let t81 = @simp.asm_simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_SING"), @arith.thm("LE_REFL"), @sets.thm("HAS_SIZE"), @sets.thm("FINITE_INSERT")]))
  let t80 = @term_syntax.parse_term("INSERT((i : Num), EMPTY)")
  let t86 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x77 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s78 = @tactics.exists_tac(x77)
    fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s78(x79)
    }
  }, @list.List([@term_syntax.parse_term("1"), t80])), t81), t82), t83), t85])
  let t76 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("num_MAX"))]))
  let t93 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t76), @tactics.conj_tac), t86), t92])
  let t75 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, IN(i, op_dot_dot(1, (m : Num) * (n : Num) + 1)) → (∃ k : Num, (∃ s : (Num) -> Bool, SUBSET(s, op_dot_dot(1, m * n + 1)) && HAS_SIZE(s, k) && mono_on((f : (Num) -> Real), op_lt_eq, s) && IN(i, s) && (∀ j : Num, IN(j, s) → i <= j)) && (∀ l : Num, (∃ s : (Num) -> Bool, SUBSET(s, op_dot_dot(1, m * n + 1)) && HAS_SIZE(s, l) && mono_on(f, op_lt_eq, s) && IN(i, s) && (∀ j : Num, IN(j, s) → i <= j)) → l <= k))"), fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s73 = @tactics.mp_tac(x72)
    fn(x74 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s73(x74)
    }
  })
  let t188 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t75), t93), t94), t108), t112), t135), @tactics.disj2_tac), t139), t149), t150), t151), t152), t153), t155), t156), @tactics.strip_tac), t157), t161), @tactics.ants_tac), t162), t165), @tactics.ants_tac), t166), t174), t176), t177), @tactics.disch_tac), t178), t179), t184), t185), t186), t187)
  thm_store.set("ERDOS_SZEKERES", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, (∃ s : (Num) -> Bool, SUBSET(s, op_dot_dot(1, m * n + 1)) && HAS_SIZE(s, m + 1) && mono_on(f, op_lt_eq, s)) || (∃ s : (Num) -> Bool, SUBSET(s, op_dot_dot(1, m * n + 1)) && HAS_SIZE(s, n + 1) && mono_on(f, op_gt_eq, s))"), t188))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
}
