// Translated from upstream Examples/pseudoprime.ml; edit this file directly.

///|
/// CARD_SUBSET_HALF_LEMMA
fn step_1() -> Unit raise {
  let t12 = @meson.asm_meson_tac(@list.List([@sets.finite_subset()]))
  let t13 = @tactics.then_tac(@tactics.match_mp_tac(@sets.card_image_inj()), t12)
  let t11 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t14 = @tactics.then_tac(@tactics.match_mp_tac(@sets.card_union_eq()), t11)
  let t10 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t9 = @simp.asm_simp_tac(@list.List([@sets.finite_diff()]))
  let t15 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.card_subset()), t9), t10), t14, t13])
  let t8 = @tactics.repeat_tac(@tactics.conj_tac)
  let t7 = @simp.asm_rewrite_tac(@list.List([]))
  let t5 = @term_syntax.parse_term("(t : (A) -> Bool)")
  let t6 = @tactics.map_every(fn(x2 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3 = @tactics.exists_tac(x2)
    fn(x4 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3(x4)
    }
  }, @list.List([@term_syntax.parse_term("(f : (A) -> A)"), t5]))
  let t1 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ f : (A) -> A, ∀ t : (A) -> Bool, CARD(t) <= (n : Num) && CARD(IMAGE(f, (s : (A) -> Bool))) <= CARD(DIFF(t, s)) && CARD(DIFF(t, s)) + CARD(s) == CARD(t) && CARD(IMAGE(f, s)) == CARD(s) → 2 * CARD(s) <= n")))
  let t16 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), t6), t7), t8), t15)
  card_subset_half_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ n : Num, FINITE(t) && CARD(t) <= n && SUBSET(s, t) && SUBSET(IMAGE(f, s), DIFF(t, s)) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) → 2 * CARD(s) <= n"), t16))
}

///|
let card_subset_half_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARD_SUBSET_HALF_LEMMA")

///|
/// `CARD_SUBSET_HALF_LEMMA`
pub fn card_subset_half_lemma() -> @kernel.Thm {
  card_subset_half_lemma_c.get()
}

///|
/// fermat_pseudoprime
fn step_2() -> Unit raise {
  fermat_pseudoprime_c.set(@pair.new_definition(@term_syntax.parse_term("(fermat_pseudoprime : (Num, Num) -> Bool)((a : Num), (n : Num)) == op_eq_eq(EXP(a, n - 1), 1, mod(n))")))
}

///|
let fermat_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("fermat_pseudoprime")

///|
/// `fermat_pseudoprime`
pub fn fermat_pseudoprime() -> @kernel.Thm {
  fermat_pseudoprime_c.get()
}

///|
/// carmichael_number
fn step_3() -> Unit raise {
  carmichael_number_c.set(@pair.new_definition(@term_syntax.parse_term("(carmichael_number : (Num) -> Bool)((n : Num)) == (2 <= n && !prime(n) && (∀ a : Num, coprime((a, n)) → fermat_pseudoprime(a, n)))")))
}

///|
let carmichael_number_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("carmichael_number")

///|
/// `carmichael_number`
pub fn carmichael_number() -> @kernel.Thm {
  carmichael_number_c.get()
}

///|
let carmichael_number_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARMICHAEL_NUMBER")

///|
/// `CARMICHAEL_NUMBER`
pub fn carmichael_number_v1() -> @kernel.Thm {
  carmichael_number_v1_c.get()
}

///|
let carmichael_number_korselt_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARMICHAEL_NUMBER_KORSELT_ALT")

///|
/// `CARMICHAEL_NUMBER_KORSELT_ALT`
pub fn carmichael_number_korselt_alt() -> @kernel.Thm {
  carmichael_number_korselt_alt_c.get()
}

///|
/// CARMICHAEL_NUMBER, CARMICHAEL_NUMBER_KORSELT_ALT
fn step_4() -> Unit raise {
  let t231 = @meson.asm_meson_tac(@list.List([@prime.prime_coprime_eq(), @prime.coprime_sym()]))
  let t230 = @simp.asm_simp_tac(@list.List([@prime.prime_divexp_eq()]))
  let t229 = @simp.expand_tac("b")
  let t232 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.number_rule(@term_syntax.parse_term("divides((p : Num), (a : Num)) && divides(p, (b : Num)) → op_eq_eq(b, a, mod(p))"))), t229), t230), t231)
  let t228 = @simp.asm_simp_tac(@list.List([@pocklington.fermat_little_prime()]))
  let t227 = @tactics.match_mp_tac(@pocklington.cong_exp_1())
  let t226 = @tactics.repeat_tac(@tactics.strip_tac)
  let t225 = @simp.simp_tac(@list.List([@int.divides(), @theorems.left_imp_exists_thm(), @equal.gsym(@arith.exp_exp())]))
  let t224 = @tactics.undisch_tac(@term_syntax.parse_term("divides((p : Num) - 1, (n : Num) - 1)"))
  let t223 = @tactics.match_mp_tac(@int.number_rule(@term_syntax.parse_term("op_eq_eq((b : Num), 1, mod((n : Num))) → op_eq_eq((a : Num) * b, a, mod(n))")))
  let t221 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → SUC(n - 1) == n"))]))
  let t222 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.exp()))])), t221), @tactics.all_tac])
  let t233 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(b : Num) == (a : Num) * EXP(a, (n : Num) - 1)"), fn(x218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s219 = @tactics.subst1_tac(x218)
    fn(x220 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s219(x220)
    }
  }), t222), t223), t224), t225), t226), t227), t228), t232])
  let t217 = @class.asm_cases_tac(@term_syntax.parse_term("coprime(((a : Num), (p : Num)))"))
  let t216 = @simp.asm_rewrite_tac(@list.List([]))
  let t212 = @term_syntax.parse_term("(p : Num)")
  let t215 = @tactics.first_x_assum(fn(x214 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s210 = @tactics.mp_tac(x209)
      fn(x211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s210(x211)
      }
    })(((x213 : @kernel.Thm) => @bool.spec(t212, x213))(x214))
  })
  let t208 = @simp.asm_rewrite_tac(@list.List([@arith.exp_1()]))
  let t206 = @tactics.match_mp_tac(@prime.divides_exp_le_imp())
  let t205 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@prime.divides_trans()))
  let t204 = @simp.gen_rewrite_tac(fn(x203 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x199 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x193 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s194 = @equal.rand_conv(x193)
        fn(x195 : @kernel.Term) -> @kernel.Thm raise {
          s194(x195)
        }
      })((fn(x196 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s197 = @equal.rand_conv(x196)
        fn(x198 : @kernel.Term) -> @kernel.Thm raise {
          s197(x198)
        }
      })(x199))
    })((fn(x200 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s201 = @equal.land_conv(x200)
      fn(x202 : @kernel.Term) -> @kernel.Thm raise {
        s201(x202)
      }
    })(x203))
  }, @list.List([@equal.gsym(@arith.exp_1())]))
  let t192 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((dk : Bool) → (d2 : Bool)) && (dk → (d : Bool)) → (d → !d2 && (p : Bool)) → dk → (q : Bool)")))
  let t191 = @simp.asm_rewrite_tac(@list.List([]))
  let t188 = @term_syntax.parse_term("(p : Num)")
  let t207 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x185 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s186 = @tactics.mp_tac(x185)
      fn(x187 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s186(x187)
      }
    })(((x189 : @kernel.Thm) => @bool.spec(t188, x189))(x190))
  }), t191), t192), t204), @tactics.conj_tac), t205), t206), @int.asm_arith_tac)])
  let t184 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 1"))
  let t183 = @simp.asm_rewrite_tac(@list.List([@arith.exp(), @pocklington.cong_mod_1()]))
  let t182 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t180 = @term_syntax.parse_term("(k : Num)")
  let t181 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t180]))
  let t179 = @list.List([@meson.asm_meson_tac(@list.List([@prime.divides_lmul2(), @prime.divides_rmul2(), @pocklington.cong_chinese()])), @tactics.all_tac])
  let t178 = @simp.asm_rewrite_tac(@list.List([@prime.divides_zero()]))
  let t177 = @tactics.match_mp_tac(@prime.induct_coprime_alt())
  let t176 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, divides(m, (n : Num)) → op_eq_eq((b : Num), (a : Num), mod(m))"), fn(x174 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x174
    @meson.meson_tac(@list.List([th, @prime.divides_refl()]))
  })
  let t173 = @simp.abbrev_tac(@term_syntax.parse_term("(b : Num) == EXP((a : Num), (n : Num))"))
  let t234 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(a : Num)")), t173), t176), t177), t178), @tactics.conj_tac), t179), t181), @tactics.disch_tac), t182), t183), t184), t207), t208), @tactics.disch_tac), t215), t216), @tactics.strip_tac), t217), t233)
  let t172 = @simp.asm_rewrite_tac(@list.List([@prime.primepow_divides_index(), @int.arith_rule(@term_syntax.parse_term("(k : Num) - 1 <= k"))]))
  let t171 = @simp.asm_simp_tac(@list.List([@prime.divides_exp_le(), @prime.prime_ge_2(), @arith.exp_eq_1()]))
  let t168 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("op_eq_eq((p : Num) * (m : Num), 1, mod((q : Num))) → divides(q, p) → q == 1")))
  let t170 = @tactics.disch_then(fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s166 = @tactics.mp_tac(x165)
      fn(x167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s166(x167)
      }
    })(t168(x169))
  })
  let t164 = @simp.expand_tac("n")
  let t163 = @tactics.disch_then(fn(x162 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s160 = @tactics.subst1_tac(x159)
      fn(x161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s160(x161)
      }
    })(@equal.sym(x162))
  })
  let t158 = @simp.asm_rewrite_tac(@list.List([]))
  let t156 = @term_syntax.parse_term("(n : Num)")
  let t157 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("EXP((p : Num), (k : Num) - 1)"), t156]), @pocklington.cong_1_divides_eq()))
  let t155 = @simp.rewrite_tac(@list.List([]))
  let t154 = @tactics.match_mp_tac(@theorems.mono_and())
  let t151 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("divides((a : Num) * (b : Num), (c : Num)) → divides(a, c) && divides(b, c)")))
  let t153 = @tactics.disch_then(fn(x152 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s149 = @tactics.mp_tac(x148)
      fn(x150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s149(x150)
      }
    })(t151(x152))
  })
  let t147 = @simp.asm_simp_tac(@list.List([@pocklington.phi_primepow_alt()]))
  let t145 = @simp.asm_rewrite_tac(@list.List([]))
  let t146 = @list.List([@meson.asm_meson_tac(@list.List([@pocklington.order_cong()])), t145])
  let t144 = @tactics.subgoal_then(@term_syntax.parse_term("order(EXP((p : Num), (k : Num)), (t : Num)) == order(EXP(p, k), (g : Num))"), fn(x141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s142 = @tactics.subst1_tac(x141)
    fn(x143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s142(x143)
    }
  })
  let t140 = @simp.asm_rewrite_tac(@list.List([@pocklington.order_divides()]))
  let t136 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("op_eq_eq((a : Num), 1, mod((n : Num) * (m : Num))) → op_eq_eq(a, 1, mod(n))")))
  let t138 = @tactics.disch_then(fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s134 = @tactics.mp_tac(x133)
      fn(x135 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s134(x135)
      }
    })(t136(x137))
  })
  let t131 = @meson.asm_meson_tac(@list.List([@int.number_rule(@term_syntax.parse_term("op_eq_eq((t : Num), 1, mod((m : Num))) → coprime((t, m))"))]))
  let t130 = @meson.meson_tac(@list.List([@prime.coprime_sym()]))
  let t129 = @simp.asm_rewrite_tac(@list.List([@prime.coprime_lexp()]))
  let t126 = @drule.match_mp(@pocklington.cong_coprime())
  let t128 = @tactics.disch_then(fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s124 = @tactics.mp_tac(x123)
      fn(x125 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s124(x125)
      }
    })(t126(x127))
  })
  let t132 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.undisch_tac(@term_syntax.parse_term("op_eq_eq((t : Num), (g : Num), mod(EXP((p : Num), (k : Num))))"))), t128), t129), t130), t131])
  let t139 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@prime.coprime_rmul(), @prime.coprime_rexp()])), @tactics.conj_tac), t132), t138])
  let t122 = @simp.expand_tac("n")
  let t118 = @term_syntax.parse_term("(t : Num)")
  let t121 = @tactics.first_x_assum(fn(x120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s116 = @tactics.mp_tac(x115)
      fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s116(x117)
      }
    })(((x119 : @kernel.Thm) => @bool.spec(t118, x119))(x120))
  })
  let t114 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Num)"))
  let t113 = @simp.asm_rewrite_tac(@list.List([@prime.coprime_lexp(), @theorems.left_imp_exists_thm()]))
  let t109 = @term_syntax.parse_term("1")
  let t110 = @term_syntax.parse_term("(g : Num)")
  let t111 = @term_syntax.parse_term("(m : Num)")
  let t112 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("EXP((p : Num), (k : Num))"), t111, t110, t109]), @pocklington.chinese_remainder_usual()))
  let t108 = @simp.asm_rewrite_tac(@list.List([]))
  let t107 = @simp.rewrite_tac(@list.List([@arith.exp_eq_0(), @prime.coprime_lexp(), @calc_num.arith_eq()]))
  let t104 = @drule.match_mp(@pocklington.primitive_root_imp_coprime())
  let t106 = @tactics.first_assum(fn(x105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s102 = @tactics.mp_tac(x101)
      fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s102(x103)
      }
    })(t104(x105))
  })
  let t98 = @term_syntax.parse_term("(g : Num)")
  let t100 = @tactics.disch_then((x99 : @kernel.Thm) => @tactics.x_choose_tac(t98, x99))
  let t97 = @list.List([@meson.asm_meson_tac(@list.List([@prime.odd_prime()])), @tactics.all_tac])
  let t96 = @tactics.mp_tac(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("EXP((p : Num), (k : Num))"), @primitive.primitive_root_exists())).1)
  let t94 = @simp.asm_rewrite_tac(@list.List([]))
  let t93 = @simp.rewrite_tac(@list.List([@prime.index_eq_0()]))
  let t95 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("k"), t93), t94), @tactics.all_tac])
  let t92 = @tactics.subgoal_then(@term_syntax.parse_term("!((k : Num) == 0)"), fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s90 = @tactics.assume_tac(x89)
    fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s90(x91)
    }
  })
  let t88 = @simp.abbrev_tac(@term_syntax.parse_term("(k : Num) == index((p : Num), (n : Num))"))
  let t87 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t86 = @simp.asm_rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t84 = @term_syntax.parse_term("(p : Num)")
  let t85 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t84]), @prime.index_decomposition_prime()))
  let t83 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_1()])), @tactics.all_tac])
  let t82 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 1"))
  let t81 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_0()])), @tactics.all_tac])
  let t80 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t79 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@prime.divides_trans(), @prime.divides_2(), @arith.not_odd()]))])
  let t78 = @class.asm_cases_tac(@term_syntax.parse_term("ODD((p : Num))"))
  let t77 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t75 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_2()])), @int.asm_arith_tac])
  let t74 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 2"))
  let t71 = @drule.match_mp(@int.divides_le_strong())
  let t73 = @tactics.disch_then(fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s69 = @tactics.mp_tac(x68)
      fn(x70 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s69(x70)
      }
    })(t71(x72))
  })
  let t67 = @simp.rewrite_tac(@list.List([@pocklington.cong_refl(), @arith.le_refl(), @pocklington.cong_0_divides(), @arith.sub_refl(), @class.not_imp()]))
  let t62 = @term_syntax.parse_term("1")
  let t63 = @list.List([@term_syntax.parse_term("1"), t62])
  let t66 = @tactics.disch_then(fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s60 = @tactics.mp_tac(x59)
      fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s60(x61)
      }
    })(((x64 : @kernel.Thm) => @bool.specl(t63, x64))(x65))
  })
  let t56 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@pocklington.cong_sub()))
  let t58 = @tactics.disch_then(fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s54 = @tactics.mp_tac(x53)
      fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s54(x55)
      }
    })(t56(x57))
  })
  let t52 = @simp.asm_simp_tac(@list.List([@pocklington.cong_exp_1(), @pocklington.cong_minus1_squared()]))
  let t51 = @tactics.match_mp_tac(@meson.meson(@list.List([@pocklington.cong_trans(), @pocklington.cong_sym()]), @term_syntax.parse_term("op_eq_eq((x : Num), 1, mod((n : Num))) && !op_eq_eq((y : Num), 1, mod(n)) → !op_eq_eq(x, y, mod(n))")))
  let t49 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_exp())]))
  let t50 = @list.List([@meson.asm_meson_tac(@list.List([@arith.even_exists()])), t49])
  let t47 = @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s45 = @tactics.subst1_tac(x44)
    fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s45(x46)
    }
  })
  let t48 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, EXP((n : Num) - 1, n) == EXP(n - 1, 2 * m)"), t47)
  let t42 = @int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → SUC(n - 1) == n"))
  let t43 = @simp.asm_simp_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.exp())), t42]))
  let t39 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("op_eq_eq(EXP((a : Num), (k : Num)), 1, mod((n : Num))) → op_eq_eq(a * EXP(a, k), a, mod(n))")))
  let t41 = @tactics.disch_then(fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s37 = @tactics.mp_tac(x36)
      fn(x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s37(x38)
      }
    })(t39(x40))
  })
  let t34 = @simp.rewrite_tac(@list.List([fermat_pseudoprime()]))
  let t35 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@prime.coprime_minus1()), @int.asm_arith_tac), t34])
  let t30 = @term_syntax.parse_term("(n : Num) - 1")
  let t33 = @tactics.first_x_assum(fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x27 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s28 = @tactics.mp_tac(x27)
      fn(x29 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s28(x29)
      }
    })(((x31 : @kernel.Thm) => @bool.spec(t30, x31))(x32))
  })
  let t26 = @tactics.repeat_tac(@tactics.strip_tac)
  let t76 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_even())])), t26), t33), @tactics.ants_tac), t35), t41), t43), t48), t50), t51), t52), t58), t66), t67), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t73), t74), t75), @tactics.disch_tac])
  let t235 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q"))), @tactics.conj_tac), t76), t77), @tactics.strip_tac), t78), t79), t80), t81), t82), t83), t85), t86), t87), t88), @tactics.strip_tac), t92), t95), t96), @tactics.ants_tac), t97), t100), t106), t107), t108), @tactics.disch_tac), t112), t113), t114), @tactics.strip_tac), t121), t122), @tactics.ants_tac), t139), t140), t144), t146), t147), t153), t154), t155), t157), t158), t163), t164), t170), t171), t172), @int.arith_tac)
  let t24 = @int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → SUC(n - 1) == n"))
  let t25 = @simp.asm_simp_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.exp())), t24]))
  let t236 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.number_rule(@term_syntax.parse_term("op_eq_eq((a : Num) * (x : Num), a, mod((n : Num))) → coprime((a, n)) → op_eq_eq(x, 1, mod(n))")))), t25), t235, t234])
  let t23 = @simp.asm_rewrite_tac(@list.List([]))
  let t22 = @tactics.repeat_tac(@tactics.conj_tac)
  let t21 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((q : Bool) → (p : Bool)) && (p → (r : Bool)) && (r → q) → p == q && p == r")))
  let t20 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith()]))
  let t19 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t18 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t237 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([carmichael_number(), fermat_pseudoprime(), @theorems.and_forall_thm()])), t18), t19), t20), t21), t22), @tactics.strip_tac), t23), t236)
  let t238 = (@term_syntax.parse_term("(∀ n : Num, carmichael_number(n) == (2 <= n && !prime(n) && (∀ a : Num, op_eq_eq(EXP(a, n), a, mod(n))))) && (∀ n : Num, carmichael_number(n) == (2 <= n && !prime(n) && ODD(n) && (∀ p : Num, prime(p) && divides(p, n) → !divides(EXP(p, 2), n) && divides(p - 1, n - 1))))"), t237)
  let (carmichael_number_1, carmichael_number_korselt_alt) = @bool.conj_pair((fn(x17 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x17.0, x17.1)
  })(t238))
  carmichael_number_v1_c.set(carmichael_number_1)
  carmichael_number_korselt_alt_c.set(carmichael_number_korselt_alt)
}

///|
/// CARMICHAEL_NUMBER_KORSELT
fn step_5() -> Unit raise {
  let t239 = @meson.meson_tac(@list.List([]))
  let t240 = @tactics.then_tac(@simp.rewrite_tac(@list.List([carmichael_number_korselt_alt(), @pocklington.squarefree_prime_divisor()])), t239)
  carmichael_number_korselt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, carmichael_number(n) == (2 <= n && !prime(n) && ODD(n) && squarefree(n) && (∀ p : Num, prime(p) && divides(p, n) → divides(p - 1, n - 1)))"), t240))
}

///|
let carmichael_number_korselt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARMICHAEL_NUMBER_KORSELT")

///|
/// `CARMICHAEL_NUMBER_KORSELT`
pub fn carmichael_number_korselt() -> @kernel.Thm {
  carmichael_number_korselt_c.get()
}

///|
/// CARMICHAEL_NUMBER_IMP_ODD
fn step_6() -> Unit raise {
  let t241 = @simp.simp_tac(@list.List([carmichael_number_korselt()]))
  carmichael_number_imp_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, carmichael_number(n) → ODD(n)"), t241))
}

///|
let carmichael_number_imp_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARMICHAEL_NUMBER_IMP_ODD")

///|
/// `CARMICHAEL_NUMBER_IMP_ODD`
pub fn carmichael_number_imp_odd() -> @kernel.Thm {
  carmichael_number_imp_odd_c.get()
}

///|
/// CARMICHAEL_NUMBER_IMP_SQUAREFREE
fn step_7() -> Unit raise {
  let t242 = @simp.simp_tac(@list.List([carmichael_number_korselt()]))
  carmichael_number_imp_squarefree_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, carmichael_number(n) → squarefree(n)"), t242))
}

///|
let carmichael_number_imp_squarefree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARMICHAEL_NUMBER_IMP_SQUAREFREE")

///|
/// `CARMICHAEL_NUMBER_IMP_SQUAREFREE`
pub fn carmichael_number_imp_squarefree() -> @kernel.Thm {
  carmichael_number_imp_squarefree_c.get()
}

///|
/// CARMICHAEL_NUMBER_IMP_NZ
fn step_8() -> Unit raise {
  let t243 = @meson.meson_tac(@list.List([carmichael_number_imp_odd(), @arith.odd()]))
  carmichael_number_imp_nz_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, carmichael_number(n) → !(n == 0)"), t243))
}

///|
let carmichael_number_imp_nz_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARMICHAEL_NUMBER_IMP_NZ")

///|
/// `CARMICHAEL_NUMBER_IMP_NZ`
pub fn carmichael_number_imp_nz() -> @kernel.Thm {
  carmichael_number_imp_nz_c.get()
}

///|
/// CARMICHAEL_NUMBER_IMP_TRIPLET
fn step_9() -> Unit raise {
  let t332 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t331 = @tactics.match_mp_tac(@prime.prime_ge_2())
  let t330 = @tactics.subgoal_then(@term_syntax.parse_term("2 <= (p : Num) && 2 <= (q : Num)"), fn(x327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s328 = @tactics.mp_tac(x327)
    fn(x329 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s328(x329)
    }
  })
  let t324 = @drule.match_mp(@int.divides_le_strong())
  let t326 = @tactics.disch_then(fn(x325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s322 = @tactics.mp_tac(x321)
      fn(x323 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s322(x323)
      }
    })(t324(x325))
  })
  let t319 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("divides((q : Num), (p : Num) * q + (r : Num)) → divides(q, r)")))
  let t333 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x320 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s317 = @tactics.mp_tac(x316)
      fn(x318 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s317(x318)
      }
    })(t319(x320))
  }), t326), t330), @list.List([@tactics.all_tac, @int.asm_arith_tac])), @tactics.conj_tac), t331), t332)
  let t315 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t314 = @tactics.mp_tac(@prime.prime_imp_nz())
  let t313 = @simp.rewrite_tac(@list.List([@arith.le_mult_lcancel(), @int.arith_rule(@term_syntax.parse_term("(1 <= (q : Num)) == !(q == 0)"))]))
  let t312 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((p : Num) == 0) && p * 1 <= (pq : Num) → pq - 1 == pq - p * 1 + (p - 1)")))
  let t311 = @simp.rewrite_tac(@list.List([@arith.left_sub_distrib()]))
  let t334 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("n"), t311), t312), t313), t314), t315), t333])
  let t310 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) - 1 == (p : Num) * ((q : Num) - 1) + (p - 1)"), fn(x307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s308 = @tactics.subst1_tac(x307)
    fn(x309 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s308(x309)
    }
  })
  let t305 = @tactics.disch_then(fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x301 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s302 = @tactics.mp_tac(x301)
      fn(x303 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s302(x303)
      }
    })(@bool.conjunct2(x304))
  })
  let t306 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t305])
  let t297 = @term_syntax.parse_term("(q : Num)")
  let t300 = @tactics.first_x_assum(fn(x299 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s295 = @tactics.mp_tac(x294)
      fn(x296 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s295(x296)
      }
    })(((x298 : @kernel.Thm) => @bool.spec(t297, x298))(x299))
  })
  let t293 = @tactics.repeat_tac(@tactics.strip_tac)
  let t292 = @simp.rewrite_tac(@list.List([carmichael_number_korselt_alt()]))
  let t290 = @term_syntax.parse_term("(q : Num)")
  let t291 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t290]))
  let t288 = @sets.set_tac(@list.List([]))
  let t289 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.mult_sym()])), t288), @tactics.all_tac])
  let t287 = @simp.rewrite_tac(@list.List([]))
  let t286 = @tactics.match_mp_tac(@arith.wlog_lt())
  let t284 = @term_syntax.parse_term("(p : Num)")
  let t285 = @tactics.map_every(fn(x282 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x282
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(q : Num)"), t284]))
  let t279 = @tactics.pop_assum_list(fn(x278 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x276 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x272 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s273 = @tactics.mp_tac(x272)
        fn(x274 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s273(x274)
        }
      })(((x275 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x275))(x276))
    })((fn(x277 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
      @lib.rev(x277)
    })(x278))
  })
  let t271 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t269 = @simp.gen_rewrite_rule(fn(x268 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x268
  }, @list.List([carmichael_number()]))
  let t280 = @tactics.then_tac(@tactics.first_x_assum(fn(x270 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s266 = @tactics.mp_tac(x265)
      fn(x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s266(x267)
      }
    })(t269(x270))
  }), t271)
  let t263 = @simp.gen_rewrite_rule(fn(x262 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x262
  }, @list.List([carmichael_number()]))
  let t281 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x264 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s260 = @tactics.mp_tac(x259)
      fn(x261 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s260(x261)
      }
    })(t263(x264))
  }), @int.arith_tac), t280, t279])
  let t258 = @simp.asm_simp_tac(@list.List([@pocklington.squarefree_expand_eq(), @iterate.nproduct_clauses(), @sets.finite_insert(), @sets.finite_empty(), @sets.in_insert(), @sets.not_in_empty(), @arith.mult_clauses()]))
  let t255 = @drule.match_mp(carmichael_number_imp_squarefree())
  let t257 = @tactics.first_assum(fn(x256 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x252 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s253 = @tactics.mp_tac(x252)
      fn(x254 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s253(x254)
      }
    })(t255(x256))
  })
  let t249 = @term_syntax.parse_term("(q : Num)")
  let t250 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t249]))
  let t251 = @list.List([@tactics.all_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)")), t250])
  let t248 = @tactics.repeat_tac(@tactics.conj_tac)
  let t247 = @simp.rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t246 = @tactics.conv_tac(@equal.once_depth_conv(@sets.has_size_conv))
  let t245 = @simp.asm_simp_tac(@list.List([@meson.meson(@list.List([@sets.has_size()]), @term_syntax.parse_term("FINITE((s : (_) -> Bool)) → (CARD(s) == (n : Num)) == HAS_SIZE(s, n)")), @prime.finite_special_divisors(), carmichael_number_imp_nz()]))
  let t244 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) >= 3) == (!(n == 0) && !(n == 1) && !(n == 2))"))]))
  let t335 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t244), t245), t246), t247), t248), t251), @tactics.strip_tac), t257), t258), t281), t285), t286), t287), @tactics.conj_tac), t289), t291), @tactics.strip_tac), t292), t293), t300), @tactics.ants_tac), t306), t310), t334)
  carmichael_number_imp_triplet_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, carmichael_number(n) → CARD({(p : Num) | prime(p) && divides(p, n)}) >= 3"), t335))
}

///|
let carmichael_number_imp_triplet_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARMICHAEL_NUMBER_IMP_TRIPLET")

///|
/// `CARMICHAEL_NUMBER_IMP_TRIPLET`
pub fn carmichael_number_imp_triplet() -> @kernel.Thm {
  carmichael_number_imp_triplet_c.get()
}

///|
/// CARMICHAEL_NUMBER_PRIME_FACTOR_CONG_1
fn step_10() -> Unit raise {
  let t364 = @meson.asm_meson_tac(@list.List([@prime.prime_1()]))
  let t363 = @simp.rewrite_tac(@list.List([@int.number_rule(@term_syntax.parse_term("op_eq_eq((n : Num), n + 1, mod((q : Num))) == (q == 1)"))]))
  let t362 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → n - 1 + 1 == n"))]))
  let t359 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("divides((q : Num), (n : Num)) && divides(q, (q' : Num)) && divides(q', (n' : Num)) → op_eq_eq(n' + 1, n + 1, mod(q))")))
  let t361 = @tactics.disch_then(fn(x360 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x356 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s357 = @tactics.mp_tac(x356)
      fn(x358 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s357(x358)
      }
    })(t359(x360))
  })
  let t355 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → !(q : Bool)) == !(p && q)"))]))
  let t354 = @tactics.undisch_tac(@term_syntax.parse_term("divides((p : Num), (n : Num))"))
  let t351 = @drule.match_mp(@pocklington.cong_1_divides())
  let t353 = @tactics.first_x_assum(fn(x352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s349 = @tactics.mp_tac(x348)
      fn(x350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s349(x350)
      }
    })(t351(x352))
  })
  let t347 = @simp.asm_rewrite_tac(@list.List([]))
  let t343 = @term_syntax.parse_term("(q : Num)")
  let t346 = @tactics.first_x_assum(fn(x345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s341 = @tactics.mp_tac(x340)
      fn(x342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s341(x342)
      }
    })(((x344 : @kernel.Thm) => @bool.spec(t343, x344))(x345))
  })
  let t337 = @simp.gen_rewrite_rule(fn(x336 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x336
  }, @list.List([carmichael_number_korselt()]))
  let t339 = @tactics.first_x_assum(fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t337(x338))
  })
  let t365 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t339), t346), t347), t353), t354), t355), t361), t362), t363), t364)
  carmichael_number_prime_factor_cong_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ p : Num, ∀ q : Num, carmichael_number(n) && prime(p) && divides(p, n) && prime(q) && divides(q, n) → !op_eq_eq(q, 1, mod(p))"), t365))
}

///|
let carmichael_number_prime_factor_cong_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARMICHAEL_NUMBER_PRIME_FACTOR_CONG_1")

///|
/// `CARMICHAEL_NUMBER_PRIME_FACTOR_CONG_1`
pub fn carmichael_number_prime_factor_cong_1() -> @kernel.Thm {
  carmichael_number_prime_factor_cong_1_c.get()
}

///|
/// FERMAT_PSEUDOPRIME_IMP_COPRIME
fn step_11() -> Unit raise {
  let t378 = @simp.asm_rewrite_tac(@list.List([]))
  let t377 = @simp.asm_rewrite_tac(@list.List([@prime.coprime_lexp()]))
  let t374 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("op_eq_eq((a : Num), 1, mod((n : Num))) → coprime((a, n))")))
  let t376 = @tactics.disch_then(fn(x375 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x371 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s372 = @tactics.mp_tac(x371)
      fn(x373 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s372(x373)
      }
    })(t374(x375))
  })
  let t370 = @simp.rewrite_tac(@list.List([fermat_pseudoprime()]))
  let t369 = @simp.asm_rewrite_tac(@list.List([@prime.coprime_1()]))
  let t368 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t367 = @simp.rewrite_tac(@list.List([]))
  let t366 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t379 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t366), t367), t368), t369), t370), t376), t377), @tactics.strip_tac), t378), @int.asm_arith_tac)
  fermat_pseudoprime_imp_coprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, fermat_pseudoprime(a, n) → n == 0 || coprime((a, n))"), t379))
}

///|
let fermat_pseudoprime_imp_coprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FERMAT_PSEUDOPRIME_IMP_COPRIME")

///|
/// `FERMAT_PSEUDOPRIME_IMP_COPRIME`
pub fn fermat_pseudoprime_imp_coprime() -> @kernel.Thm {
  fermat_pseudoprime_imp_coprime_c.get()
}

///|
/// PRIME_IMP_FERMAT_PSEUDOPRIME
fn step_12() -> Unit raise {
  let t382 = @meson.asm_meson_tac(@list.List([@prime.prime_coprime_eq(), @prime.coprime_sym()]))
  let t381 = @tactics.match_mp_tac(@pocklington.fermat_little_prime())
  let t380 = @simp.rewrite_tac(@list.List([fermat_pseudoprime()]))
  let t383 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t380), t381), t382)
  prime_imp_fermat_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ a : Num, prime(p) && !divides(p, a) → fermat_pseudoprime(a, p)"), t383))
}

///|
let prime_imp_fermat_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_IMP_FERMAT_PSEUDOPRIME")

///|
/// `PRIME_IMP_FERMAT_PSEUDOPRIME`
pub fn prime_imp_fermat_pseudoprime() -> @kernel.Thm {
  prime_imp_fermat_pseudoprime_c.get()
}

///|
/// PRIME_EQ_FERMAT_PSEUDOPRIME
fn step_13() -> Unit raise {
  let t407 = @simp.asm_rewrite_tac(@list.List([]))
  let t406 = @simp.once_rewrite_tac(@list.List([@prime.coprime_sym()]))
  let t403 = @drule.match_mp(fermat_pseudoprime_imp_coprime())
  let t405 = @tactics.disch_then(fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t403(x404))
  })
  let t402 = @simp.asm_rewrite_tac(@list.List([]))
  let t398 = @term_syntax.parse_term("(a : Num)")
  let t401 = @tactics.first_x_assum(fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s396 = @tactics.mp_tac(x395)
      fn(x397 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s396(x397)
      }
    })(((x399 : @kernel.Thm) => @bool.spec(t398, x399))(x400))
  })
  let t394 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Num)"))
  let t393 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @tactics.all_tac])))
  let t408 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@prime.prime()])), t393), t394), @tactics.strip_tac), t401), t402), t405), t406), t407), @int.asm_arith_tac)
  let t390 = @drule.match_mp(@int.divides_le_strong())
  let t392 = @tactics.disch_then(fn(x391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x387 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s388 = @tactics.mp_tac(x387)
      fn(x389 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s388(x389)
      }
    })(t390(x391))
  })
  let t386 = @simp.asm_rewrite_tac(@list.List([]))
  let t409 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(prime_imp_fermat_pseudoprime()), t386), t392), @int.asm_arith_tac), t408])
  let t385 = @simp.asm_simp_tac(@list.List([@prime.prime_ge_2()]))
  let t384 = @tactics.repeat_tac(@tactics.strip_tac)
  let t410 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t384), t385), t409)
  prime_eq_fermat_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) == (2 <= p && (∀ a : Num, 0 < a && a < p → fermat_pseudoprime(a, p)))"), t410))
}

///|
let prime_eq_fermat_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_EQ_FERMAT_PSEUDOPRIME")

///|
/// `PRIME_EQ_FERMAT_PSEUDOPRIME`
pub fn prime_eq_fermat_pseudoprime() -> @kernel.Thm {
  prime_eq_fermat_pseudoprime_c.get()
}

///|
/// ABSOLUTE_FERMAT_PSEUDOPRIME
fn step_14() -> Unit raise {
  let t418 = @meson.asm_meson_tac(@list.List([prime_imp_fermat_pseudoprime(), @prime.prime_coprime_eq(), @prime.coprime_sym()]))
  let t417 = @simp.asm_rewrite_tac(@list.List([]))
  let t416 = @class.asm_cases_tac(@term_syntax.parse_term("prime((n : Num))"))
  let t415 = @simp.asm_rewrite_tac(@list.List([carmichael_number(), @int.arith_rule(@term_syntax.parse_term("(2 <= (n : Num)) == !(n == 0 || n == 1)"))]))
  let t414 = @list.List([@simp.asm_simp_tac(@list.List([fermat_pseudoprime(), @pocklington.cong_mod_1()])), @tactics.all_tac])
  let t413 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t411 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t412 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([fermat_pseudoprime(), @prime.coprime_0(), @pocklington.cong_mod_0()])), t411), @tactics.all_tac])
  let t419 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))), t412), t413), t414), t415), t416), t417), t418)
  absolute_fermat_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, (∀ a : Num, coprime((a, n)) → fermat_pseudoprime(a, n)) == (n == 0 || n == 1 || prime(n) || carmichael_number(n))"), t419))
}

///|
let absolute_fermat_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABSOLUTE_FERMAT_PSEUDOPRIME")

///|
/// `ABSOLUTE_FERMAT_PSEUDOPRIME`
pub fn absolute_fermat_pseudoprime() -> @kernel.Thm {
  absolute_fermat_pseudoprime_c.get()
}

///|
/// FERMAT_PSEUDOPRIME_BOUND_PHI_ALT
fn step_15() -> Unit raise {
  let t466 = @simp.asm_rewrite_tac(@list.List([]))
  let t463 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("op_eq_eq((a : Num) * (b : Num), 1, mod((n : Num))) → op_eq_eq(a, 1, mod(n)) → op_eq_eq(b, 1, mod(n))")))
  let t465 = @tactics.disch_then(fn(x464 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x460 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s461 = @tactics.mp_tac(x460)
      fn(x462 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s461(x462)
      }
    })(t463(x464))
  })
  let t459 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.cong_v1()), @arith.mult_exp()]))
  let t458 = @simp.rewrite_tac(@list.List([@arith.mod_exp_mod(), @int.cong_v1()]))
  let t457 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([fermat_pseudoprime()])))
  let t456 = @simp.asm_rewrite_tac(@list.List([@arith.mod_lt_eq(), fermat_pseudoprime()]))
  let t455 = @simp.asm_rewrite_tac(@list.List([@int.coprime_lmod(), @prime.coprime_lmul()]))
  let t452 = @drule.match_mp(fermat_pseudoprime_imp_coprime())
  let t454 = @tactics.first_assum(fn(x453 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x449 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s450 = @tactics.mp_tac(x449)
      fn(x451 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s450(x451)
      }
    })(t452(x453))
  })
  let t448 = @simp.asm_rewrite_tac(@list.List([@arith.lt()]))
  let t447 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t446 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Num)"))
  let t442 = @meson.asm_meson_tac(@list.List([@pocklington.cong_mult_rcancel()]))
  let t441 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t440 = @tactics.match_mp_tac(@pocklington.cong_imp_eq())
  let t439 = @tactics.repeat_tac(@tactics.strip_tac)
  let t443 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@int.cong_v1())])), t439), t440), t441), t442)
  let t444 = @meson.asm_meson_tac(@list.List([fermat_pseudoprime_imp_coprime(), @arith.lt()]))
  let t438 = @sets.set_tac(@list.List([]))
  let t437 = @simp.rewrite_tac(@list.List([@sets.finite_numseg_lt()]))
  let t436 = @tactics.exists_tac(@term_syntax.parse_term("{(i : Num) | i < (n : Num)}"))
  let t445 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t436), t437), t438), t444, @tactics.all_tac, t443])
  let t435 = @tactics.repeat_tac(@tactics.conj_tac)
  let t434 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_diff()]))
  let t433 = @simp.simp_tac(@list.List([@pocklington.phi_alt(), @arith.le_refl(), @sets.subset(), @sets.forall_in_image()]))
  let t432 = @tactics.exists_tac(@term_syntax.parse_term("{(a : Num) | coprime((a, (n : Num))) && a < n}"))
  let t431 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num) => MOD(a * (b : Num), (n : Num))"))
  let t430 = @tactics.match_mp_tac(card_subset_half_lemma())
  let t429 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Num)"))
  let t428 = @simp.asm_rewrite_tac(@list.List([carmichael_number(), @class.not_forall_thm(), @class.not_imp(), @theorems.left_imp_exists_thm(), @int.arith_rule(@term_syntax.parse_term("(2 <= (n : Num)) == !(n == 0 || n == 1)"))]))
  let t427 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s422 = @tactics.assume_tac(x421)
    fn(x423 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s422(x423)
    }
  }, fn(x424 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s425 = @tactics.mp_tac(x424)
    fn(x426 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s425(x426)
    }
  })))
  let t420 = @simp.asm_rewrite_tac(@list.List([@arith.lt(), @sets.empty_gspec(), @sets.card_clauses(), @arith.mult_clauses(), @arith.le_0()]))
  let t467 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))), t420), t427), t428), t429), @tactics.strip_tac), t430), t431), t432), t433), t434), t435), t445), t446), t447), t448), @tactics.strip_tac), t454), t455), @tactics.strip_tac), t456), t457), t458), t459), t465), t466)
  fermat_pseudoprime_bound_phi_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 1) && !prime(n) && !carmichael_number(n) → 2 * CARD({(a : Num) | a < n && fermat_pseudoprime(a, n)}) <= phi(n)"), t467))
}

///|
let fermat_pseudoprime_bound_phi_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FERMAT_PSEUDOPRIME_BOUND_PHI_ALT")

///|
/// `FERMAT_PSEUDOPRIME_BOUND_PHI_ALT`
pub fn fermat_pseudoprime_bound_phi_alt() -> @kernel.Thm {
  fermat_pseudoprime_bound_phi_alt_c.get()
}

///|
/// FERMAT_PSEUDOPRIME_BOUND_PHI
fn step_16() -> Unit raise {
  let t468 = @simp.rewrite_tac(@list.List([fermat_pseudoprime_bound_phi_alt()]))
  let t469 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) <= DIV((b : Num), 2)) == (2 * a <= b)"))])), t468)
  fermat_pseudoprime_bound_phi_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 1) && !prime(n) && !carmichael_number(n) → CARD({(a : Num) | a < n && fermat_pseudoprime(a, n)}) <= DIV(phi(n), 2)"), t469))
}

///|
let fermat_pseudoprime_bound_phi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FERMAT_PSEUDOPRIME_BOUND_PHI")

///|
/// `FERMAT_PSEUDOPRIME_BOUND_PHI`
pub fn fermat_pseudoprime_bound_phi() -> @kernel.Thm {
  fermat_pseudoprime_bound_phi_c.get()
}

///|
/// FERMAT_PSEUDOPRIME_BOUND_LT
fn step_17() -> Unit raise {
  let t474 = @simp.asm_rewrite_tac(@list.List([]))
  let t473 = @tactics.match_mp_tac(@pocklington.phi_limit_composite())
  let t472 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(p : Num) < (n : Num) - 1 → 2 * (a : Num) <= p → a < DIV(n, 2)")))
  let t471 = @simp.asm_rewrite_tac(@list.List([]))
  let t470 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), fermat_pseudoprime_bound_phi_alt()))
  let t475 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t470), t471), t472), t473), t474)
  fermat_pseudoprime_bound_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) && !(n == 1) && !prime(n) && !carmichael_number(n) → CARD({(a : Num) | a < n && fermat_pseudoprime(a, n)}) < DIV(n, 2)"), t475))
}

///|
let fermat_pseudoprime_bound_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FERMAT_PSEUDOPRIME_BOUND_LT")

///|
/// `FERMAT_PSEUDOPRIME_BOUND_LT`
pub fn fermat_pseudoprime_bound_lt() -> @kernel.Thm {
  fermat_pseudoprime_bound_lt_c.get()
}

///|
/// MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME
fn step_18() -> Unit raise {
  let t476 = @simp.rewrite_tac(@list.List([@miller_rabin.miller_rabin_imp_fermat_pseudoprime_explicit()]))
  let t477 = @tactics.then_tac(@simp.rewrite_tac(@list.List([fermat_pseudoprime()])), t476)
  miller_rabin_imp_fermat_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ q : Num, miller_rabin_pseudoprime(a, q) && !(q == 2) → fermat_pseudoprime(a, q)"), t477))
}

///|
let miller_rabin_imp_fermat_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME")

///|
/// `MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME`
pub fn miller_rabin_imp_fermat_pseudoprime() -> @kernel.Thm {
  miller_rabin_imp_fermat_pseudoprime_c.get()
}

///|
/// MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME
fn step_19() -> Unit raise {
  let t478 = @simp.rewrite_tac(@list.List([@miller_rabin.miller_rabin_eq_fermat_pseudoprime_explicit()]))
  let t479 = @tactics.then_tac(@simp.rewrite_tac(@list.List([fermat_pseudoprime()])), t478)
  miller_rabin_eq_fermat_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ q : Num, (∃ p : Num, ∃ k : Num, prime(p) && ODD(p) && EXP(p, k) == q) → miller_rabin_pseudoprime(a, q) == fermat_pseudoprime(a, q)"), t479))
}

///|
let miller_rabin_eq_fermat_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME")

///|
/// `MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME`
pub fn miller_rabin_eq_fermat_pseudoprime() -> @kernel.Thm {
  miller_rabin_eq_fermat_pseudoprime_c.get()
}

///|
/// weak_euler_pseudoprime
fn step_20() -> Unit raise {
  weak_euler_pseudoprime_c.set(@pair.new_definition(@term_syntax.parse_term("(weak_euler_pseudoprime : (Num, Num) -> Bool)((a : Num), (n : Num)) == (ODD(n) && (op_eq_eq(pow(int_of_num(a), DIV(n - 1, 2)), int_of_num(1), mod(int_of_num(n))) || op_eq_eq(pow(int_of_num(a), DIV(n - 1, 2)), -int_of_num(1), mod(int_of_num(n)))))")))
}

///|
let weak_euler_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weak_euler_pseudoprime")

///|
/// `weak_euler_pseudoprime`
pub fn weak_euler_pseudoprime() -> @kernel.Thm {
  weak_euler_pseudoprime_c.get()
}

///|
/// WEAK_EULER_IMP_FERMAT_PSEUDOPRIME
fn step_21() -> Unit raise {
  let t497 = @simp.rewrite_tac(@list.List([@arith.suc_sub1(), @int.arith_rule(@term_syntax.parse_term("DIV(2 * (m : Num), 2) == m"))]))
  let t493 = @simp.rewrite_rule(@list.List([@arith.odd_exists()]))
  let t494 = @tactics.choose_then(fn(x490 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s491 = @tactics.subst1_tac(x490)
    fn(x492 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s491(x492)
    }
  })
  let t496 = @tactics.first_x_assum(fn(x495 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t494(t493(x495))
  })
  let t489 = @tactics.match_mp_tac(@int.integer_rule(@term_syntax.parse_term("(x : Int) == (y : Int) → op_eq_eq(x, int_of_num(1), mod((n : Int))) → op_eq_eq(y, int_of_num(1), mod(n))")))
  let t488 = @simp.rewrite_tac(@list.List([@int.num_congruent(), @equal.gsym(@int.int_of_num_pow()), @int.int_pow_pow()]))
  let t487 = @tactics.conv_tac(@int.int_reduce_conv)
  let t484 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((x : Int), (y : Int), mod((m : Int))) → op_eq_eq(pow(x, 2), pow(y, 2), mod(m))")))
  let t486 = @tactics.first_x_assum(fn(x485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x481 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s482 = @tactics.mp_tac(x481)
      fn(x483 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s482(x483)
      }
    })(t484(x485))
  })
  let t480 = @tactics.repeat_tac(@tactics.strip_tac)
  let t498 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([fermat_pseudoprime(), weak_euler_pseudoprime()])), t480), t486), t487), t488), t489), @tactics.ap_term_tac), t496), t497), @int.arith_tac)
  weak_euler_imp_fermat_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, weak_euler_pseudoprime(a, n) → fermat_pseudoprime(a, n)"), t498))
}

///|
let weak_euler_imp_fermat_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEAK_EULER_IMP_FERMAT_PSEUDOPRIME")

///|
/// `WEAK_EULER_IMP_FERMAT_PSEUDOPRIME`
pub fn weak_euler_imp_fermat_pseudoprime() -> @kernel.Thm {
  weak_euler_imp_fermat_pseudoprime_c.get()
}

///|
/// WEAK_EULER_PSEUDOPRIME_IMP_ODD
fn step_22() -> Unit raise {
  let t499 = @simp.simp_tac(@list.List([weak_euler_pseudoprime()]))
  weak_euler_pseudoprime_imp_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, weak_euler_pseudoprime(a, n) → ODD(n)"), t499))
}

///|
let weak_euler_pseudoprime_imp_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEAK_EULER_PSEUDOPRIME_IMP_ODD")

///|
/// `WEAK_EULER_PSEUDOPRIME_IMP_ODD`
pub fn weak_euler_pseudoprime_imp_odd() -> @kernel.Thm {
  weak_euler_pseudoprime_imp_odd_c.get()
}

///|
/// WEAK_EULER_PSEUDOPRIME_IMP_COPRIME
fn step_23() -> Unit raise {
  let t500 = @meson.meson_tac(@list.List([weak_euler_imp_fermat_pseudoprime(), fermat_pseudoprime_imp_coprime(), @arith.odd(), weak_euler_pseudoprime()]))
  weak_euler_pseudoprime_imp_coprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, weak_euler_pseudoprime(a, n) → coprime((a, n))"), t500))
}

///|
let weak_euler_pseudoprime_imp_coprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEAK_EULER_PSEUDOPRIME_IMP_COPRIME")

///|
/// `WEAK_EULER_PSEUDOPRIME_IMP_COPRIME`
pub fn weak_euler_pseudoprime_imp_coprime() -> @kernel.Thm {
  weak_euler_pseudoprime_imp_coprime_c.get()
}

///|
/// PRIME_IMP_WEAK_EULER_PSEUDOPRIME
fn step_24() -> Unit raise {
  let t511 = @meson.asm_meson_tac(@list.List([@int.integer_rule(@term_syntax.parse_term("op_eq_eq((j : Int), (a : Int), mod((p : Int))) → j == (z : Int) → op_eq_eq(a, z, mod(p))"))]))
  let t510 = @simp.asm_simp_tac(@list.List([@prime.prime_coprime_eq()]))
  let t509 = @simp.once_rewrite_tac(@list.List([@prime.coprime_sym()]))
  let t508 = @simp.asm_rewrite_tac(@list.List([@jacobi.jacobi_eq_0()]))
  let t506 = @term_syntax.parse_term("(p : Num)")
  let t507 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t506]), @jacobi.jacobi_euler()))
  let t504 = @term_syntax.parse_term("(p : Num)")
  let t505 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t504]), @jacobi.jacobi_cases()))
  let t502 = @simp.once_rewrite_tac(@list.List([@theorems.disj_sym()]))
  let t503 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_odd()])), t502])
  let t501 = @simp.rewrite_tac(@list.List([weak_euler_pseudoprime()]))
  let t512 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t501), @tactics.conj_tac), t503), t505), t507), t508), t509), t510), t511)
  prime_imp_weak_euler_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ a : Num, prime(p) && !(p == 2) && !divides(p, a) → weak_euler_pseudoprime(a, p)"), t512))
}

///|
let prime_imp_weak_euler_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_IMP_WEAK_EULER_PSEUDOPRIME")

///|
/// `PRIME_IMP_WEAK_EULER_PSEUDOPRIME`
pub fn prime_imp_weak_euler_pseudoprime() -> @kernel.Thm {
  prime_imp_weak_euler_pseudoprime_c.get()
}

///|
/// PRIME_EQ_WEAK_EULER_PSEUDOPRIME
fn step_25() -> Unit raise {
  let t523 = @meson.meson_tac(@list.List([weak_euler_imp_fermat_pseudoprime(), prime_eq_fermat_pseudoprime()]))
  let t520 = @drule.match_mp(@int.divides_le_strong())
  let t522 = @tactics.disch_then(fn(x521 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x517 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s518 = @tactics.mp_tac(x517)
      fn(x519 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s518(x519)
      }
    })(t520(x521))
  })
  let t516 = @simp.asm_rewrite_tac(@list.List([]))
  let t515 = @tactics.match_mp_tac(prime_imp_weak_euler_pseudoprime())
  let t514 = @tactics.repeat_tac(@tactics.strip_tac)
  let t524 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@prime.prime_ge_2()])), t514), t515), t516), t522), @int.asm_arith_tac), t523])
  let t513 = @simp.asm_rewrite_tac(@list.List([@prime.prime_2()]))
  let t525 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 2"))), t513), @tactics.eq_tac), t524)
  prime_eq_weak_euler_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) == (p == 2 || 2 <= p && (∀ a : Num, 0 < a && a < p → weak_euler_pseudoprime(a, p)))"), t525))
}

///|
let prime_eq_weak_euler_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_EQ_WEAK_EULER_PSEUDOPRIME")

///|
/// `PRIME_EQ_WEAK_EULER_PSEUDOPRIME`
pub fn prime_eq_weak_euler_pseudoprime() -> @kernel.Thm {
  prime_eq_weak_euler_pseudoprime_c.get()
}

///|
/// MILLER_RABIN_IMP_WEAK_EULER_PSEUDOPRIME
fn step_26() -> Unit raise {
  let t601 = @simp.rewrite_tac(@list.List([@arith.mult_ac()]))
  let t600 = @simp.rewrite_tac(@list.List([@arith.even_mult(), @calc_num.arith(), @int.int_pow_pow()]))
  let t599 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_pow_pow()), @int.int_pow_neg(), @int.int_pow_one()]))
  let t596 = @drule.match_mp(@integer.int_cong_pow())
  let t593 = @term_syntax.parse_term("2 * EXP(2, (e : Num) - (i : Num) - 2)")
  let t598 = @tactics.first_x_assum(fn(x597 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x590 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s591 = @tactics.mp_tac(x590)
        fn(x592 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s591(x592)
        }
      })(((x594 : @kernel.Thm) => @bool.spec(t593, x594))(x595))
    })(t596(x597))
  })
  let t589 = @simp.rewrite_tac(@list.List([@arith.exp(), @arith.exp_add()]))
  let t588 = @tactics.disch_then(fn(x585 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s586 = @tactics.subst1_tac(x585)
    fn(x587 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s586(x587)
    }
  })
  let t584 = @simp.asm_simp_tac(@list.List([]))
  let t583 = @tactics.match_mp_tac(@theorems.mono_or())
  let t580 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(i : Num) < (e : Num) → e - 1 == SUC(i + (e - i - 2)) || e - 1 == i")))
  let t582 = @tactics.first_assum(fn(x581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x577 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s578 = @tactics.mp_tac(x577)
      fn(x579 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s578(x579)
      }
    })(t580(x581))
  })
  let t575 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(@tactics.strip_assume_tac))
  let t574 = @simp.asm_simp_tac(@list.List([@integer.int_cong_pow_1()]))
  let t573 = @equal.gsym(@int.int_pow_pow())
  let t576 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.mult_sym()]))(t573)]))), t574), t575])
  let t572 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x566 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s567 = @tactics.assume_tac(x566)
    fn(x568 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s567(x568)
    }
  }, fn(x569 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s570 = @tactics.mp_tac(x569)
    fn(x571 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s570(x571)
    }
  }))
  let t564 = @simp.asm_rewrite_tac(@list.List([@arith.not_even(), @prime.divides_2(), @arith.odd_sub()]))
  let t563 = @simp.rewrite_tac(@list.List([@prime.index_eq_0()]))
  let t562 = @simp.expand_tac("e")
  let t561 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((e : Num) == SUC(e - 1)) == !(e == 0)"))]))
  let t560 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.exp()))]))
  let t559 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t558 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(ee : Num) * (m : Num) * 2 + 0 == 2 * ee * m"))]))
  let t557 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t565 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.div_uniq()), t557), t558), t559), @tactics.ap_thm_tac), @tactics.ap_term_tac), t560), @tactics.ap_term_tac), t561), t562), t563), t564), @int.asm_arith_tac), @tactics.all_tac])
  let t556 = @tactics.subgoal_then(@term_syntax.parse_term("DIV(EXP(2, (e : Num)) * (m : Num), 2) == EXP(2, e - 1) * m"), fn(x553 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s554 = @tactics.subst1_tac(x553)
    fn(x555 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s554(x555)
    }
  })
  let t552 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s547 = @tactics.assume_tac(x546)
    fn(x548 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s547(x548)
    }
  }, fn(x549 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s550 = @tactics.mp_tac(x549)
    fn(x551 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s550(x551)
    }
  }))
  let t545 = @simp.simp_tac(@list.List([@arith.div_mult(), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t544 = @tactics.subst1_tac(@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("EXP(2, (e : Num)) * (m : Num) == (n : Num) - 1"))))
  let t543 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t542 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t541 = @simp.rewrite_tac(@list.List([@prime.divides_2(), @arith.not_even(), @theorems.left_imp_exists_thm()]))
  let t540 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Num) == index(2, (n : Num) - 1)"))
  let t539 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith_eq(), @int.arith_rule(@term_syntax.parse_term("((n : Num) - 1 == 0) == (n == 0 || n == 1)"))]))
  let t537 = @term_syntax.parse_term("2")
  let t538 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num) - 1"), t537]), @prime.index_decomposition()))
  let t536 = @simp.rewrite_tac(@list.List([@int.integer_rule(@term_syntax.parse_term("op_eq_eq((x : Int), (n : Int) - (z : Int), mod(n)) == op_eq_eq(x, -z, mod(n))"))]))
  let t535 = @simp.asm_simp_tac(@list.List([@equal.gsym(@int.int_of_num_sub()), @arith.le_1()]))
  let t534 = @simp.rewrite_tac(@list.List([@int.num_congruent(), @equal.gsym(@int.int_of_num_pow())]))
  let t533 = @simp.asm_rewrite_tac(@list.List([@integer.int_cong_mod_1(), @calc_num.arith()]))
  let t532 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t531 = @simp.asm_rewrite_tac(@list.List([@arith.odd()]))
  let t530 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t529 = @simp.asm_rewrite_tac(@list.List([]))
  let t528 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 2"))
  let t527 = @simp.rewrite_tac(@list.List([@miller_rabin.miller_rabin_pseudoprime(), weak_euler_pseudoprime()]))
  let t526 = @term_syntax.parse_term("(n : Num)")
  let t602 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Num)"), t526])), t527), t528), t529), t530), t531), t532), t533), t534), t535), t536), t538), t539), t540), t541), t542), @tactics.strip_tac), t543), t544), t545), t552), t556), t565), t572), t576), t582), t583), t584), t588), t589), t598), t599), t600), t601)
  miller_rabin_imp_weak_euler_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ q : Num, miller_rabin_pseudoprime(a, q) && !(q == 2) → weak_euler_pseudoprime(a, q)"), t602))
}

///|
let miller_rabin_imp_weak_euler_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MILLER_RABIN_IMP_WEAK_EULER_PSEUDOPRIME")

///|
/// `MILLER_RABIN_IMP_WEAK_EULER_PSEUDOPRIME`
pub fn miller_rabin_imp_weak_euler_pseudoprime() -> @kernel.Thm {
  miller_rabin_imp_weak_euler_pseudoprime_c.get()
}

///|
/// MILLER_RABIN_EQ_WEAK_EULER_PSEUDOPRIME
fn step_27() -> Unit raise {
  let t638 = @simp.rewrite_tac(@list.List([@arith.exp(), @arith.mult_clauses()]))
  let t637 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((i : Num) < 1) == (i == 0)")), @theorems.unwind_thm2()]))
  let t636 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("DIV(2 * (n : Num), 2) == n"))]))
  let t635 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t634 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t633 = @simp.simp_tac(@list.List([@prime.index_zero(), @prime.divides_2(), @arith.even_add(), @arith.even_mult(), @calc_num.arith()]))
  let t632 = @simp.simp_tac(@list.List([@prime.index_mul(), @prime.prime_2(), @prime.index_refl(), @calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("!(2 * (n : Num) + 1 == 0)"))]))
  let t631 = @simp.abbrev_tac(@term_syntax.parse_term("(m : Num) == DIV((n : Num), 4)"))
  let t628 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("MOD((n : Num), 4) == 3 → n - 1 == 2 * (2 * DIV(n, 4) + 1)")))
  let t630 = @tactics.disch_then(fn(x629 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s626 = @tactics.subst1_tac(x625)
      fn(x627 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s626(x627)
      }
    })(t628(x629))
  })
  let t623 = @int.integer_rule(@term_syntax.parse_term("divides((n : Int), (x : Int) + int_of_num(1)) == op_eq_eq(x, -int_of_num(1), mod(n))"))
  let t624 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_pow()), t623]))
  let t622 = @simp.rewrite_tac(@list.List([@int.num_divides(), @equal.gsym(@int.int_of_num_add()), @int.num_congruent()]))
  let t621 = @simp.asm_rewrite_tac(@list.List([@pocklington.cong_minus1()]))
  let t620 = @class.asm_cases_tac(@term_syntax.parse_term("ODD((n : Num))"))
  let t619 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t618 = @simp.asm_rewrite_tac(@list.List([]))
  let t617 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t616 = @simp.rewrite_tac(@list.List([weak_euler_pseudoprime(), @miller_rabin.miller_rabin_pseudoprime()]))
  let t639 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.cong_v1()])), t616), t617), t618), t619), t620), t621), t622), t624), t630), t631), t632), t633), t634), t635), t636), t637), t638)
  let t615 = @simp.rewrite_tac(@list.List([weak_euler_imp_fermat_pseudoprime()]))
  let t614 = @simp.asm_simp_tac(@list.List([miller_rabin_eq_fermat_pseudoprime()]))
  let t640 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.eq_tac, @simp.asm_simp_tac(@list.List([miller_rabin_imp_weak_euler_pseudoprime()]))), t614), t615), t639])
  let t613 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s608 = @tactics.assume_tac(x607)
    fn(x609 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s608(x609)
    }
  }, fn(x610 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s611 = @tactics.mp_tac(x610)
    fn(x612 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s611(x612)
    }
  }))
  let t605 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t606 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.cong_v1()])), t605), @tactics.all_tac])
  let t604 = @simp.asm_rewrite_tac(@list.List([]))
  let t603 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 2"))
  let t641 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t603), t604), t606), t613), t640)
  miller_rabin_eq_weak_euler_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, !(n == 2) && (∃ p : Num, ∃ k : Num, prime(p) && ODD(p) && EXP(p, k) == n) || op_eq_eq(n, 3, mod(4)) → miller_rabin_pseudoprime(a, n) == weak_euler_pseudoprime(a, n)"), t641))
}

///|
let miller_rabin_eq_weak_euler_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MILLER_RABIN_EQ_WEAK_EULER_PSEUDOPRIME")

///|
/// `MILLER_RABIN_EQ_WEAK_EULER_PSEUDOPRIME`
pub fn miller_rabin_eq_weak_euler_pseudoprime() -> @kernel.Thm {
  miller_rabin_eq_weak_euler_pseudoprime_c.get()
}

///|
let absolute_weak_euler_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABSOLUTE_WEAK_EULER_PSEUDOPRIME")

///|
/// `ABSOLUTE_WEAK_EULER_PSEUDOPRIME`
pub fn absolute_weak_euler_pseudoprime() -> @kernel.Thm {
  absolute_weak_euler_pseudoprime_c.get()
}

///|
let absolute_weak_euler_pseudoprime_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABSOLUTE_WEAK_EULER_PSEUDOPRIME_ALT")

///|
/// `ABSOLUTE_WEAK_EULER_PSEUDOPRIME_ALT`
pub fn absolute_weak_euler_pseudoprime_alt() -> @kernel.Thm {
  absolute_weak_euler_pseudoprime_alt_c.get()
}

///|
/// ABSOLUTE_WEAK_EULER_PSEUDOPRIME, ABSOLUTE_WEAK_EULER_PSEUDOPRIME_ALT
fn step_28() -> Unit raise {
  let t841 = @meson.asm_meson_tac(@list.List([@prime.divides_prime_prime(), @arith.odd_mult(), @calc_num.num_reduce_conv(@term_syntax.parse_term("ODD(2)")), @prime.prime_2()]))
  let t840 = @simp.rewrite_tac(@list.List([@int.int_of_num_mul(), @arith.mult_clauses(), @equal.gsym(@int.num_divides())]))
  let t837 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq(-(z : Int), (a : Int), mod((p : Int))) && op_eq_eq(a, z, mod(p * (q : Int))) → divides(p, int_of_num(2) * z)")))
  let t839 = @tactics.disch_then(fn(x838 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x834 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s835 = @tactics.mp_tac(x834)
      fn(x836 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s835(x836)
      }
    })(t837(x838))
  })
  let t833 = @simp.asm_rewrite_tac(@list.List([@int.int_pow_neg(), @int.int_pow_one(), @equal.gsym(@arith.not_odd())]))
  let t831 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → !(q : Bool)) == !(p && q)"))]))
  let t830 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("DIV(2 * (r : Num), 2) == r"))]))
  let t829 = @simp.rewrite_tac(@list.List([@arith.suc_sub1(), @equal.gsym(@arith.mult_assoc())]))
  let t828 = @tactics.disch_then(fn(x825 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s826 = @tactics.subst1_tac(x825)
    fn(x827 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s826(x827)
    }
  })
  let t824 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t823 = @simp.rewrite_tac(@list.List([@arith.odd_exists(), @theorems.left_imp_exists_thm()]))
  let t822 = @list.List([@meson.asm_meson_tac(@list.List([@arith.odd_mult()])), @tactics.all_tac])
  let t821 = @tactics.subgoal_then(@term_syntax.parse_term("ODD((p : Num))"), fn(x818 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s819 = @tactics.mp_tac(x818)
    fn(x820 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s819(x820)
    }
  })
  let t832 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.subst1_tac(@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("((p : Num) - 1) * (m : Num) == (n : Num) - 1")))), t821), t822), t823), t824), t828), t829), t830), t831])
  let t817 = @tactics.subgoal_then(@term_syntax.parse_term("DIV((p : Num) - 1, 2) * (m : Num) == DIV((n : Num) - 1, 2)"), fn(x814 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s815 = @tactics.subst1_tac(x814)
    fn(x816 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s815(x816)
    }
  })
  let t813 = @simp.rewrite_tac(@list.List([@int.int_pow_pow()]))
  let t809 = @drule.match_mp(@integer.int_cong_pow())
  let t806 = @term_syntax.parse_term("(m : Num)")
  let t811 = @tactics.disch_then(fn(x810 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x808 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x803 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s804 = @tactics.mp_tac(x803)
        fn(x805 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s804(x805)
        }
      })(((x807 : @kernel.Thm) => @bool.spec(t806, x807))(x808))
    })(t809(x810))
  })
  let t802 = @meson.asm_meson_tac(@list.List([@prime.coprime_0(), @prime.prime_1()]))
  let t801 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.not_lt())]))
  let t800 = @term_syntax.parse_term("(b : Num)")
  let t812 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Num)"), t800]), @int.divides_le())), t801), t802), t811])
  let t798 = @simp.asm_simp_tac(@list.List([@jacobi.jacobi_prime()]))
  let t799 = @list.List([@meson.asm_meson_tac(@list.List([@jacobi.jacobi_cong()])), t798])
  let t797 = @tactics.subgoal_then(@term_syntax.parse_term("jacobi(((a : Num), (p : Num))) == jacobi(((b : Num), p))"), fn(x794 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s795 = @tactics.subst1_tac(x794)
    fn(x796 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s795(x796)
    }
  })
  let t793 = @list.List([@meson.asm_meson_tac(@list.List([@arith.odd_mult(), @calc_num.num_reduce_conv(@term_syntax.parse_term("ODD(2)"))])), @tactics.all_tac])
  let t791 = @term_syntax.parse_term("(p : Num)")
  let t792 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t791]), @jacobi.jacobi_euler()))
  let t789 = @meson.asm_meson_tac(@list.List([@calc_num.num_reduce_conv(@term_syntax.parse_term("!ODD(0) && !ODD(2)")), @arith.odd_mult(), @arith.mult_clauses()]))
  let t788 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((q : Num) <= 2 || 2 == 0) == (q == 0 || q == 1 || q == 2)"))]))
  let t785 = @drule.match_mp(@int.divides_le())
  let t787 = @tactics.disch_then(fn(x786 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x782 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s783 = @tactics.mp_tac(x782)
      fn(x784 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s783(x784)
      }
    })(t785(x786))
  })
  let t781 = @simp.rewrite_tac(@list.List([@int.int_of_num_mul(), @arith.mult_clauses(), @equal.gsym(@int.num_divides())]))
  let t780 = @simp.asm_simp_tac(@list.List([@int.int_of_num_pow(), @equal.gsym(@int.num_congruent()), @pocklington.cong_exp_1()]))
  let t778 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((a : Int), -(z : Int), mod((p : Int) * (q : Int))) → op_eq_eq(a, z, mod(q)) → divides(q, int_of_num(2) * z)")))
  let t790 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x779 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x775 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s776 = @tactics.mp_tac(x775)
      fn(x777 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s776(x777)
      }
    })(t778(x779))
  }), t780), t781), t787), t788), t789)])
  let t774 = @simp.asm_rewrite_tac(@list.List([]))
  let t773 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_mul())]))
  let t772 = @simp.expand_tac("n")
  let t770 = @simp.asm_rewrite_tac(@list.List([weak_euler_pseudoprime(), @class.de_morgan_thm()]))
  let t769 = @tactics.conv_tac(@int.number_rule)
  let t767 = @term_syntax.parse_term("op_eq_eq((a : Num), (b : Num), mod((p : Num)))")
  let t768 = @tactics.map_every(fn(x764 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s765 = @tactics.undisch_tac(x764)
    fn(x766 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s765(x766)
    }
  }, @list.List([@term_syntax.parse_term("coprime(((p : Num), (b : Num)))"), t767]))
  let t763 = @simp.asm_simp_tac(@list.List([@int.number_rule(@term_syntax.parse_term("op_eq_eq((a : Num), 1, mod((q : Num))) → coprime((a, q))"))]))
  let t762 = @simp.rewrite_tac(@list.List([@prime.coprime_rmul()]))
  let t771 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("n"), t762), t763), t768), t769), t770])
  let t758 = @term_syntax.parse_term("(a : Num)")
  let t761 = @tactics.first_x_assum(fn(x760 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x755 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s756 = @tactics.mp_tac(x755)
      fn(x757 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s756(x757)
      }
    })(((x759 : @kernel.Thm) => @bool.spec(t758, x759))(x760))
  })
  let t754 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Num)"))
  let t753 = @simp.asm_rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t749 = @term_syntax.parse_term("1")
  let t750 = @term_syntax.parse_term("(b : Num)")
  let t751 = @term_syntax.parse_term("(q : Num)")
  let t752 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Num)"), t751, t750, t749]), @pocklington.chinese_remainder_usual()))
  let t747 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : Num)"))(@tactics.strip_assume_tac))
  let t748 = @list.List([@meson.asm_meson_tac(@list.List([@prime.odd_prime(), @prime.prime_odd(), carmichael_number_imp_odd(), @arith.odd_mult(), @calc_num.num_odd_conv(@term_syntax.parse_term("ODD(2)"))])), t747])
  let t746 = @tactics.mp_tac(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(p : Num)"), @primitive.quadratic_nonresidue_exists())).1)
  let t745 = @list.List([@meson.asm_meson_tac(@list.List([@pocklington.squarefree_mul()])), @tactics.all_tac])
  let t744 = @tactics.subgoal_then(@term_syntax.parse_term("coprime(((p : Num), (q : Num)))"), fn(x741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s742 = @tactics.assume_tac(x741)
    fn(x743 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s742(x743)
    }
  })
  let t740 = @list.List([@meson.asm_meson_tac(@list.List([@int.divides()])), @tactics.all_tac])
  let t739 = @tactics.subgoal_then(@term_syntax.parse_term("∃ q : Num, (p : Num) * q == (n : Num)"), @tactics.strip_assume_tac)
  let t738 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)")))
  let t736 = @tactics.disch_then(fn(x735 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x732 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s733 = @tactics.assume_tac(x732)
      fn(x734 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s733(x734)
      }
    })(@equal.sym(x735))
  })
  let t731 = @tactics.conv_tac(@int.number_rule)
  let t730 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("DIV((a : Num) * (2 * (b : Num)), 2) == a * b"))]))
  let t729 = @tactics.disch_then(fn(x726 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s727 = @tactics.subst1_tac(x726)
    fn(x728 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s727(x728)
    }
  })
  let t725 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Num)"))(fn(x722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s723 = @tactics.subst1_tac(x722)
    fn(x724 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s723(x724)
    }
  }))
  let t720 = @simp.gen_rewrite_rule(fn(x719 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x719
  }, @list.List([@arith.even_exists()]))
  let t737 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x721 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x716 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s717 = @tactics.mp_tac(x716)
      fn(x718 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s717(x718)
      }
    })(t720(x721))
  }), t725), t729), t730), t731), t736])
  let t715 = @tactics.disj_cases_tac(@bool.spec(@term_syntax.parse_term("(m : Num)"), @arith.even_or_odd()))
  let t714 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x711 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s712 = @tactics.mp_tac(x711)
    fn(x713 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s712(x713)
    }
  }))
  let t710 = @simp.gen_rewrite_tac(fn(x707 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s708 = @equal.land_conv(x707)
    fn(x709 : @kernel.Term) -> @kernel.Thm raise {
      s708(x709)
    }
  }, @list.List([@int.divides()]))
  let t706 = @simp.asm_rewrite_tac(@list.List([]))
  let t705 = @tactics.disch_then(fn(x703 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x703
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t702 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t701 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t700 = @simp.asm_rewrite_tac(@list.List([]))
  let t699 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x693 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s694 = @tactics.assume_tac(x693)
    fn(x695 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s694(x695)
    }
  }, fn(x696 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s697 = @tactics.mp_tac(x696)
    fn(x698 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s697(x698)
    }
  })))
  let t692 = @simp.asm_rewrite_tac(@list.List([]))
  let t689 = @simp.gen_rewrite_rule(fn(x688 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x688
  }, @list.List([carmichael_number_korselt()]))
  let t691 = @tactics.first_x_assum(fn(x690 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x685 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s686 = @tactics.mp_tac(x685)
      fn(x687 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s686(x687)
      }
    })(t689(x690))
  })
  let t684 = @list.List([@meson.asm_meson_tac(@list.List([@arith.odd()])), @tactics.all_tac])
  let t683 = @simp.asm_simp_tac(@list.List([weak_euler_imp_fermat_pseudoprime()]))
  let t682 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), absolute_fermat_pseudoprime()))
  let t680 = @tactics.conv_tac(@int.number_rule)
  let t679 = @simp.asm_rewrite_tac(@list.List([]))
  let t677 = @term_syntax.parse_term("divides((p : Num), (n : Num))")
  let t678 = @tactics.map_every(fn(x674 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s675 = @tactics.undisch_tac(x674)
    fn(x676 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s675(x676)
    }
  }, @list.List([@term_syntax.parse_term("coprime(((a : Num), (n : Num)))"), t677]))
  let t673 = @tactics.match_mp_tac(@pocklington.fermat_little_prime())
  let t672 = @tactics.match_mp_tac(@pocklington.cong_exp_1())
  let t671 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_exp())]))
  let t670 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x667 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s668 = @tactics.subst1_tac(x667)
    fn(x669 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s668(x669)
    }
  }))
  let t666 = @simp.asm_rewrite_tac(@list.List([@int.divides()]))
  let t662 = @term_syntax.parse_term("(p : Num)")
  let t665 = @tactics.first_x_assum(fn(x664 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s660 = @tactics.mp_tac(x659)
      fn(x661 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s660(x661)
      }
    })(((x663 : @kernel.Thm) => @bool.spec(t662, x663))(x664))
  })
  let t658 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t657 = @simp.asm_rewrite_tac(@list.List([]))
  let t656 = @tactics.match_mp_tac(@pocklington.cong_mod_squarefree())
  let t681 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(a : Num)"))), @tactics.strip_tac), t656), t657), t658), @tactics.strip_tac), t665), t666), t670), t671), t672), t673), t678), t679), t680), @tactics.disch_tac])
  let t655 = @list.List([@simp.asm_simp_tac(@list.List([weak_euler_pseudoprime(), @int.int_of_num_pow(), @equal.gsym(@int.num_congruent())])), @tactics.all_tac])
  let t654 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((r : Bool) → (p : Bool)) && ((q : Bool) → r) && (p → q) → p == q && p == r")))
  let t652 = @simp.rewrite_tac(@list.List([@prime.divides_0(), @pocklington.squarefree_1()]))
  let t651 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t653 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([weak_euler_pseudoprime(), @pocklington.cong_mod_1(), @integer.int_cong_mod_1()])), t651), t652), @tactics.all_tac])
  let t650 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t649 = @list.List([@meson.asm_meson_tac(@list.List([@prime.coprime_sym(), @prime.prime_coprime_eq(), prime_imp_weak_euler_pseudoprime(), @calc_num.num_reduce_conv(@term_syntax.parse_term("ODD(2)"))])), @tactics.all_tac])
  let t648 = @simp.asm_rewrite_tac(@list.List([]))
  let t647 = @class.asm_cases_tac(@term_syntax.parse_term("prime((n : Num))"))
  let t645 = @meson.asm_meson_tac(@list.List([weak_euler_pseudoprime_imp_odd(), @prime.coprime_1()]))
  let t646 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t645])
  let t644 = @class.asm_cases_tac(@term_syntax.parse_term("ODD((n : Num))"))
  let t643 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t842 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.and_forall_thm()])), t643), t644), t646), t647), t648), t649), t650), t653), t654), @tactics.conj_tac), t655), @tactics.conj_tac), t681), t682), t683), @tactics.strip_tac), t684), t691), t692), t699), t700), t701), t702), t705), t706), t710), t714), t715), t737), t738), t739), t740), t744), t745), t746), @tactics.ants_tac), t748), t752), t753), t754), @tactics.strip_tac), t761), @tactics.ants_tac), t771), t772), t773), t774), @tactics.conj_tac), t790), t792), @tactics.ants_tac), t793), t797), t799), @class.cond_cases_tac), t812), t813), t817), t832), t833), t839), t840), t841)
  let t843 = (@term_syntax.parse_term("(∀ n : Num, (∀ a : Num, coprime((a, n)) → weak_euler_pseudoprime(a, n)) == (ODD(n) && (prime(n) || squarefree(n) && (∀ p : Num, prime(p) && divides(p, n) → divides(p - 1, DIV(n - 1, 2)))))) && (∀ n : Num, (∀ a : Num, coprime((a, n)) → weak_euler_pseudoprime(a, n)) == (ODD(n) && (prime(n) || (∀ a : Num, coprime((a, n)) → op_eq_eq(EXP(a, DIV(n - 1, 2)), 1, mod(n))))))"), t842)
  let (absolute_weak_euler_pseudoprime, absolute_weak_euler_pseudoprime_alt) = @bool.conj_pair((fn(x642 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x642.0, x642.1)
  })(t843))
  absolute_weak_euler_pseudoprime_c.set(absolute_weak_euler_pseudoprime)
  absolute_weak_euler_pseudoprime_alt_c.set(absolute_weak_euler_pseudoprime_alt)
}

///|
/// WEAK_EULER_PSEUDOPRIME_BOUND_PHI_ALT
fn step_29() -> Unit raise {
  let t896 = @term_syntax.parse_term("op_eq_eq((a : Int) * (b : Int), -int_of_num(1), mod((n : Int))) → op_eq_eq(a, -int_of_num(1), mod(n)) → op_eq_eq(b, int_of_num(1), mod(n))")
  let t897 = @term_syntax.parse_term("op_eq_eq((a : Int) * (b : Int), -int_of_num(1), mod((n : Int))) → op_eq_eq(a, int_of_num(1), mod(n)) → op_eq_eq(b, -int_of_num(1), mod(n))")
  let t898 = @term_syntax.parse_term("op_eq_eq((a : Int) * (b : Int), int_of_num(1), mod((n : Int))) → op_eq_eq(a, -int_of_num(1), mod(n)) → op_eq_eq(b, -int_of_num(1), mod(n))")
  let t899 = @meson.meson_tac(@lib.map(@int.integer_rule, @list.List([@term_syntax.parse_term("op_eq_eq((a : Int) * (b : Int), int_of_num(1), mod((n : Int))) → op_eq_eq(a, int_of_num(1), mod(n)) → op_eq_eq(b, int_of_num(1), mod(n))"), t898, t897, t896])))
  let t895 = @simp.asm_rewrite_tac(@list.List([]))
  let t894 = @class.asm_cases_tac(@term_syntax.parse_term("ODD((n : Num))"))
  let t891 = @simp.gen_rewrite_rule(fn(x888 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s889 = @equal.rand_conv(x888)
    fn(x890 : @kernel.Term) -> @kernel.Thm raise {
      s889(x890)
    }
  }, @list.List([weak_euler_pseudoprime()]))
  let t893 = @tactics.first_x_assum(fn(x892 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s886 = @tactics.mp_tac(x885)
      fn(x887 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s886(x887)
      }
    })(t891(x892))
  })
  let t882 = @simp.gen_rewrite_rule(fn(x881 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x881
  }, @list.List([weak_euler_pseudoprime()]))
  let t884 = @tactics.first_x_assum(fn(x883 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x878 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s879 = @tactics.mp_tac(x878)
      fn(x880 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s879(x880)
      }
    })(t882(x883))
  })
  let t877 = @simp.rewrite_tac(@list.List([@int.int_rem_eq(), @equal.gsym(@int.int_of_num_mul()), @int.int_pow_mul()]))
  let t875 = @equal.gsym(@int.int_rem_eq())
  let t876 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_rem()), @int.int_pow_rem(), t875]))
  let t874 = @simp.asm_rewrite_tac(@list.List([@arith.mod_lt_eq(), weak_euler_pseudoprime()]))
  let t873 = @simp.asm_rewrite_tac(@list.List([@int.coprime_lmod(), @prime.coprime_lmul()]))
  let t870 = @drule.match_mp(weak_euler_pseudoprime_imp_coprime())
  let t872 = @tactics.first_assum(fn(x871 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x867 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s868 = @tactics.mp_tac(x867)
      fn(x869 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s868(x869)
      }
    })(t870(x871))
  })
  let t866 = @simp.asm_rewrite_tac(@list.List([@arith.lt()]))
  let t865 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t864 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Num)"))
  let t860 = @meson.asm_meson_tac(@list.List([@pocklington.cong_mult_rcancel()]))
  let t859 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t858 = @tactics.match_mp_tac(@pocklington.cong_imp_eq())
  let t857 = @tactics.repeat_tac(@tactics.strip_tac)
  let t861 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@int.cong_v1())])), t857), t858), t859), t860)
  let t862 = @meson.asm_meson_tac(@list.List([weak_euler_pseudoprime_imp_coprime(), @arith.lt()]))
  let t856 = @sets.set_tac(@list.List([]))
  let t855 = @simp.rewrite_tac(@list.List([@sets.finite_numseg_lt()]))
  let t854 = @tactics.exists_tac(@term_syntax.parse_term("{(i : Num) | i < (n : Num)}"))
  let t863 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t854), t855), t856), t862, @tactics.all_tac, t861])
  let t853 = @tactics.repeat_tac(@tactics.conj_tac)
  let t852 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_diff()]))
  let t851 = @simp.simp_tac(@list.List([@pocklington.phi_alt(), @arith.le_refl(), @sets.subset(), @sets.forall_in_image()]))
  let t850 = @tactics.exists_tac(@term_syntax.parse_term("{(a : Num) | coprime((a, (n : Num))) && a < n}"))
  let t849 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num) => MOD(a * (b : Num), (n : Num))"))
  let t848 = @tactics.match_mp_tac(card_subset_half_lemma())
  let t847 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Num)"))
  let t846 = @simp.asm_rewrite_tac(@list.List([@class.not_forall_thm(), @class.not_imp(), @theorems.left_imp_exists_thm()]))
  let t845 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), absolute_weak_euler_pseudoprime()))
  let t844 = @simp.asm_rewrite_tac(@list.List([@arith.lt(), @sets.empty_gspec(), @sets.card_clauses(), @arith.mult_clauses(), @arith.le_0()]))
  let t900 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))), t844), @tactics.strip_tac), t845), t846), t847), @tactics.strip_tac), t848), t849), t850), t851), t852), t853), t863), t864), t865), t866), @tactics.strip_tac), t872), t873), @tactics.strip_tac), t874), t876), t877), t884), t893), t894), t895), t899)
  weak_euler_pseudoprime_bound_phi_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !prime(n) && !(squarefree(n) && (∀ p : Num, prime(p) && divides(p, n) → divides(p - 1, DIV(n - 1, 2)))) → 2 * CARD({(a : Num) | a < n && weak_euler_pseudoprime(a, n)}) <= phi(n)"), t900))
}

///|
let weak_euler_pseudoprime_bound_phi_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEAK_EULER_PSEUDOPRIME_BOUND_PHI_ALT")

///|
/// `WEAK_EULER_PSEUDOPRIME_BOUND_PHI_ALT`
pub fn weak_euler_pseudoprime_bound_phi_alt() -> @kernel.Thm {
  weak_euler_pseudoprime_bound_phi_alt_c.get()
}

///|
/// WEAK_EULER_PSEUDOPRIME_BOUND_PHI
fn step_30() -> Unit raise {
  let t901 = @simp.rewrite_tac(@list.List([weak_euler_pseudoprime_bound_phi_alt()]))
  let t902 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) <= DIV((b : Num), 2)) == (2 * a <= b)"))])), t901)
  weak_euler_pseudoprime_bound_phi_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !prime(n) && !(squarefree(n) && (∀ p : Num, prime(p) && divides(p, n) → divides(p - 1, DIV(n - 1, 2)))) → CARD({(a : Num) | a < n && weak_euler_pseudoprime(a, n)}) <= DIV(phi(n), 2)"), t902))
}

///|
let weak_euler_pseudoprime_bound_phi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEAK_EULER_PSEUDOPRIME_BOUND_PHI")

///|
/// `WEAK_EULER_PSEUDOPRIME_BOUND_PHI`
pub fn weak_euler_pseudoprime_bound_phi() -> @kernel.Thm {
  weak_euler_pseudoprime_bound_phi_c.get()
}

///|
/// WEAK_EULER_PSEUDOPRIME_BOUND_LT
fn step_31() -> Unit raise {
  let t907 = @simp.asm_rewrite_tac(@list.List([]))
  let t906 = @tactics.match_mp_tac(@pocklington.phi_limit_composite())
  let t905 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(p : Num) < (n : Num) - 1 → 2 * (a : Num) <= p → a < DIV(n, 2)")))
  let t904 = @simp.asm_rewrite_tac(@list.List([]))
  let t903 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), weak_euler_pseudoprime_bound_phi_alt()))
  let t908 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t903), t904), t905), t906), t907)
  weak_euler_pseudoprime_bound_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) && !(n == 1) && !prime(n) && !(squarefree(n) && (∀ p : Num, prime(p) && divides(p, n) → divides(p - 1, DIV(n - 1, 2)))) → CARD({(a : Num) | a < n && weak_euler_pseudoprime(a, n)}) < DIV(n, 2)"), t908))
}

///|
let weak_euler_pseudoprime_bound_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEAK_EULER_PSEUDOPRIME_BOUND_LT")

///|
/// `WEAK_EULER_PSEUDOPRIME_BOUND_LT`
pub fn weak_euler_pseudoprime_bound_lt() -> @kernel.Thm {
  weak_euler_pseudoprime_bound_lt_c.get()
}

///|
/// euler_jacobi_pseudoprime
fn step_32() -> Unit raise {
  euler_jacobi_pseudoprime_c.set(@pair.new_definition(@term_syntax.parse_term("(euler_jacobi_pseudoprime : (Num, Num) -> Bool)((a : Num), (n : Num)) == (ODD(n) && coprime((a, n)) && op_eq_eq(jacobi((a, n)), pow(int_of_num(a), DIV(n - 1, 2)), mod(int_of_num(n))))")))
}

///|
let euler_jacobi_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("euler_jacobi_pseudoprime")

///|
/// `euler_jacobi_pseudoprime`
pub fn euler_jacobi_pseudoprime() -> @kernel.Thm {
  euler_jacobi_pseudoprime_c.get()
}

///|
/// EULER_JACOBI_PSEUDOPRIME_IMP_COPRIME
fn step_33() -> Unit raise {
  let t909 = @simp.simp_tac(@list.List([euler_jacobi_pseudoprime()]))
  euler_jacobi_pseudoprime_imp_coprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, euler_jacobi_pseudoprime(a, n) → coprime((a, n))"), t909))
}

///|
let euler_jacobi_pseudoprime_imp_coprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULER_JACOBI_PSEUDOPRIME_IMP_COPRIME")

///|
/// `EULER_JACOBI_PSEUDOPRIME_IMP_COPRIME`
pub fn euler_jacobi_pseudoprime_imp_coprime() -> @kernel.Thm {
  euler_jacobi_pseudoprime_imp_coprime_c.get()
}

///|
/// EULER_JACOBI_PSEUDOPRIME_IMP_ODD
fn step_34() -> Unit raise {
  let t910 = @simp.simp_tac(@list.List([euler_jacobi_pseudoprime()]))
  euler_jacobi_pseudoprime_imp_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, euler_jacobi_pseudoprime(a, n) → ODD(n)"), t910))
}

///|
let euler_jacobi_pseudoprime_imp_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULER_JACOBI_PSEUDOPRIME_IMP_ODD")

///|
/// `EULER_JACOBI_PSEUDOPRIME_IMP_ODD`
pub fn euler_jacobi_pseudoprime_imp_odd() -> @kernel.Thm {
  euler_jacobi_pseudoprime_imp_odd_c.get()
}

///|
/// EULER_JACOBI_IMP_WEAK_EULER_PSEUDOPRIME
fn step_35() -> Unit raise {
  let t915 = @simp.asm_simp_tac(@list.List([@integer.int_cong_sym()]))
  let t914 = @simp.rewrite_tac(@list.List([@jacobi.jacobi_eq_0(), @prime.coprime_sym()]))
  let t912 = @term_syntax.parse_term("(n : Num)")
  let t913 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t912]), @jacobi.jacobi_cases()))
  let t911 = @simp.simp_tac(@list.List([weak_euler_pseudoprime(), euler_jacobi_pseudoprime()]))
  let t916 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t911), t913), t914), @tactics.strip_tac), t915)
  euler_jacobi_imp_weak_euler_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, euler_jacobi_pseudoprime(a, n) → weak_euler_pseudoprime(a, n)"), t916))
}

///|
let euler_jacobi_imp_weak_euler_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULER_JACOBI_IMP_WEAK_EULER_PSEUDOPRIME")

///|
/// `EULER_JACOBI_IMP_WEAK_EULER_PSEUDOPRIME`
pub fn euler_jacobi_imp_weak_euler_pseudoprime() -> @kernel.Thm {
  euler_jacobi_imp_weak_euler_pseudoprime_c.get()
}

///|
/// EULER_JACOBI_IMP_FERMAT_PSEUDOPRIME
fn step_36() -> Unit raise {
  let t917 = @meson.meson_tac(@list.List([euler_jacobi_imp_weak_euler_pseudoprime(), weak_euler_imp_fermat_pseudoprime()]))
  euler_jacobi_imp_fermat_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, euler_jacobi_pseudoprime(a, n) → fermat_pseudoprime(a, n)"), t917))
}

///|
let euler_jacobi_imp_fermat_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULER_JACOBI_IMP_FERMAT_PSEUDOPRIME")

///|
/// `EULER_JACOBI_IMP_FERMAT_PSEUDOPRIME`
pub fn euler_jacobi_imp_fermat_pseudoprime() -> @kernel.Thm {
  euler_jacobi_imp_fermat_pseudoprime_c.get()
}

///|
/// PRIME_IMP_EULER_JACOBI_PSEUDOPRIME
fn step_37() -> Unit raise {
  let t918 = @meson.asm_meson_tac(@list.List([@prime.prime_coprime_eq(), @prime.coprime_sym(), @prime.prime_odd()]))
  let t919 = @tactics.then_tac(@simp.simp_tac(@list.List([euler_jacobi_pseudoprime(), @jacobi.jacobi_euler()])), t918)
  prime_imp_euler_jacobi_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ a : Num, prime(p) && !(p == 2) && !divides(p, a) → euler_jacobi_pseudoprime(a, p)"), t919))
}

///|
let prime_imp_euler_jacobi_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_IMP_EULER_JACOBI_PSEUDOPRIME")

///|
/// `PRIME_IMP_EULER_JACOBI_PSEUDOPRIME`
pub fn prime_imp_euler_jacobi_pseudoprime() -> @kernel.Thm {
  prime_imp_euler_jacobi_pseudoprime_c.get()
}

///|
/// PRIME_EQ_EULER_JACOBI_PSEUDOPRIME
fn step_38() -> Unit raise {
  let t930 = @meson.meson_tac(@list.List([euler_jacobi_imp_fermat_pseudoprime(), prime_eq_fermat_pseudoprime()]))
  let t927 = @drule.match_mp(@int.divides_le_strong())
  let t929 = @tactics.disch_then(fn(x928 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x924 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s925 = @tactics.mp_tac(x924)
      fn(x926 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s925(x926)
      }
    })(t927(x928))
  })
  let t923 = @simp.asm_rewrite_tac(@list.List([]))
  let t922 = @tactics.match_mp_tac(prime_imp_euler_jacobi_pseudoprime())
  let t921 = @tactics.repeat_tac(@tactics.strip_tac)
  let t931 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@prime.prime_ge_2()])), t921), t922), t923), t929), @int.asm_arith_tac), t930])
  let t920 = @simp.asm_rewrite_tac(@list.List([@prime.prime_2()]))
  let t932 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 2"))), t920), @tactics.eq_tac), t931)
  prime_eq_euler_jacobi_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) == (p == 2 || 2 <= p && (∀ a : Num, 0 < a && a < p → euler_jacobi_pseudoprime(a, p)))"), t932))
}

///|
let prime_eq_euler_jacobi_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_EQ_EULER_JACOBI_PSEUDOPRIME")

///|
/// `PRIME_EQ_EULER_JACOBI_PSEUDOPRIME`
pub fn prime_eq_euler_jacobi_pseudoprime() -> @kernel.Thm {
  prime_eq_euler_jacobi_pseudoprime_c.get()
}

///|
/// ABSOLUTE_EULER_JACOBI_PSEUDOPRIME
fn step_39() -> Unit raise {
  let t1050 = @meson.asm_meson_tac(@list.List([carmichael_number_imp_odd(), @arith.not_odd(), @arith.odd_mult(), @calc_num.num_odd_conv(@term_syntax.parse_term("ODD(2)"))]))
  let t1049 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (q : Num) && q <= 2) == (q == 1 || q == 2)")), @calc_num.arith_eq()]))
  let t1046 = @drule.match_mp(@int.divides_le_strong())
  let t1048 = @tactics.disch_then(fn(x1047 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1043 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1044 = @tactics.mp_tac(x1043)
      fn(x1045 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1044(x1045)
      }
    })(t1046(x1047))
  })
  let t1042 = @simp.asm_simp_tac(@list.List([@pocklington.cong_exp_1()]))
  let t1040 = @equal.gsym(@int.num_divides())
  let t1041 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.num_congruent()), t1040, @int.int_of_num_pow()]))
  let t1039 = @tactics.conv_tac(@int.int_reduce_conv)
  let t1036 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq(-(a : Int), (y : Int), mod((q : Int))) → op_eq_eq(y, a, mod(q)) → divides(q, a - -a)")))
  let t1038 = @tactics.disch_then(fn(x1037 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1033 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1034 = @tactics.mp_tac(x1033)
      fn(x1035 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1034(x1035)
      }
    })(t1036(x1037))
  })
  let t1032 = @list.List([@meson.asm_meson_tac(@list.List([@pocklington.cong_trans(), @pocklington.cong_sym()])), @tactics.all_tac])
  let t1030 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1031 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_1()])), t1030])
  let t1028 = @tactics.mp_tac(@int.number_rule(@term_syntax.parse_term("coprime(((p : Num), (a : Num))) && op_eq_eq((t : Num), a, mod(p)) && divides(p, t) → p == 1")))
  let t1027 = @simp.asm_simp_tac(@list.List([@jacobi.jacobi_prime()]))
  let t1024 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((x : Int), (y : Int), mod((p : Int) * (q : Int))) → op_eq_eq(x, y, mod(q))")))
  let t1026 = @tactics.disch_then(fn(x1025 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1021 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1022 = @tactics.mp_tac(x1021)
      fn(x1023 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1022(x1023)
      }
    })(t1024(x1025))
  })
  let t1020 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_mul()), @int.int_mul_rid()]))
  let t1019 = @list.List([@meson.asm_meson_tac(@list.List([@jacobi.jacobi_cong(), @jacobi.jacobi_1()])), @tactics.all_tac])
  let t1018 = @tactics.subgoal_then(@term_syntax.parse_term("jacobi(((t : Num), (q : Num))) == int_of_num(1)"), fn(x1015 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1016 = @tactics.subst1_tac(x1015)
    fn(x1017 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1016(x1017)
    }
  })
  let t1014 = @simp.rewrite_tac(@list.List([@jacobi.jacobi_rmul()]))
  let t1013 = @simp.expand_tac("n")
  let t1012 = @tactics.disch_then(fn(x1011 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1010 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1007 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1008 = @tactics.mp_tac(x1007)
        fn(x1009 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1008(x1009)
        }
      })(@lib.last(x1010))
    })(@bool.conjuncts_rule(x1011))
  })
  let t1006 = @simp.rewrite_tac(@list.List([euler_jacobi_pseudoprime()]))
  let t1005 = @list.List([@meson.asm_meson_tac(@list.List([@pocklington.cong_coprime(), @prime.coprime_sym()])), @tactics.all_tac])
  let t1004 = @simp.asm_simp_tac(@list.List([@int.number_rule(@term_syntax.parse_term("op_eq_eq((t : Num), 1, mod((q : Num))) → coprime((t, q))"))]))
  let t1003 = @simp.rewrite_tac(@list.List([@prime.coprime_rmul()]))
  let t1002 = @simp.expand_tac("n")
  let t1001 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Num)"))
  let t1000 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t999 = @simp.asm_rewrite_tac(@list.List([]))
  let t995 = @term_syntax.parse_term("1")
  let t996 = @term_syntax.parse_term("(a : Num)")
  let t997 = @term_syntax.parse_term("(q : Num)")
  let t998 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Num)"), t997, t996, t995]), @pocklington.chinese_remainder_usual()))
  let t993 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : Num)"))(@tactics.strip_assume_tac))
  let t994 = @list.List([@meson.asm_meson_tac(@list.List([@prime.odd_prime(), @prime.prime_odd(), carmichael_number_imp_odd(), @arith.odd_mult(), @calc_num.num_odd_conv(@term_syntax.parse_term("ODD(2)"))])), t993])
  let t992 = @tactics.mp_tac(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(p : Num)"), @primitive.quadratic_nonresidue_exists())).1)
  let t991 = @simp.asm_rewrite_tac(@list.List([]))
  let t986 = @term_syntax.parse_term("(q : Num)")
  let t987 = @list.List([@term_syntax.parse_term("(p : Num)"), t986])
  let t990 = @tactics.disch_then(fn(x989 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x983 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s984 = @tactics.mp_tac(x983)
      fn(x985 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s984(x985)
      }
    })(((x988 : @kernel.Thm) => @bool.specl(t987, x988))(x989))
  })
  let t982 = @simp.rewrite_tac(@list.List([@pocklington.squarefree_coprime()]))
  let t979 = @drule.match_mp(carmichael_number_imp_squarefree())
  let t981 = @tactics.first_assum(fn(x980 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x976 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s977 = @tactics.mp_tac(x976)
      fn(x978 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s977(x978)
      }
    })(t979(x980))
  })
  let t975 = @list.List([@meson.asm_meson_tac(@list.List([@arith.mult_clauses()])), @tactics.disch_tac])
  let t974 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Num) == 1"))
  let t973 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses()]))
  let t972 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Num) == 0"))
  let t971 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Num)"))(fn(x970 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x967 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s968 = @tactics.mp_tac(x967)
      fn(x969 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s968(x969)
      }
    })(@equal.sym(x970))
  }))
  let t964 = @simp.gen_rewrite_rule(fn(x963 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x963
  }, @list.List([@int.divides()]))
  let t966 = @tactics.first_x_assum(fn(x965 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x960 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s961 = @tactics.mp_tac(x960)
      fn(x962 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s961(x962)
      }
    })(t964(x965))
  })
  let t959 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t958 = @simp.asm_rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t957 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @prime.prime_factor()))
  let t955 = @meson.meson_tac(@list.List([euler_jacobi_imp_fermat_pseudoprime()]))
  let t954 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(2 <= (n : Num)) == (!(n == 0) && !(n == 1))"))]))
  let t952 = @simp.gen_rewrite_rule(fn(x949 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s950 = @equal.rand_conv(x949)
    fn(x951 : @kernel.Term) -> @kernel.Thm raise {
      s950(x951)
    }
  }, @list.List([carmichael_number()]))
  let t956 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x953 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x946 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s947 = @tactics.mp_tac(x946)
      fn(x948 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s947(x948)
      }
    })(t952(x953))
  }), t954), t955)])
  let t945 = @class.asm_cases_tac(@term_syntax.parse_term("carmichael_number((n : Num))"))
  let t943 = @meson.meson_tac(@list.List([@prime.coprime_1()]))
  let t944 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([euler_jacobi_pseudoprime(), @calc_num.arith()])), t943), @tactics.all_tac])
  let t942 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t940 = @simp.rewrite_tac(@list.List([@class.not_forall_thm(), @class.not_imp()]))
  let t939 = @meson.asm_meson_tac(@list.List([@calc_num.num_reduce_conv(@term_syntax.parse_term("ODD(2)")), @prime.prime_coprime_eq(), @prime.coprime_sym()]))
  let t938 = @tactics.match_mp_tac(prime_imp_euler_jacobi_pseudoprime())
  let t937 = @tactics.then_tac(@tactics.disch_tac, @tactics.repeat_tac(@tactics.strip_tac))
  let t941 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.eq_tac, @list.List([@meson.meson_tac(@list.List([euler_jacobi_pseudoprime_imp_odd(), @prime.coprime_1()])), t937])), t938), t939), t940])
  let t936 = @simp.asm_rewrite_tac(@list.List([]))
  let t935 = @class.asm_cases_tac(@term_syntax.parse_term("prime((n : Num))"))
  let t933 = @simp.rewrite_tac(@list.List([@integer.int_cong_mod_1(), @prime.coprime_1(), @calc_num.arith()]))
  let t934 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([euler_jacobi_pseudoprime(), @jacobi.jacobi_1()])), t933), @tactics.all_tac])
  let t1051 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))), t934), t935), t936), t941), t942), t944), t945), t956), t957), t958), t959), @tactics.strip_tac), t966), t971), t972), t973), t974), t975), t981), t982), t990), t991), @tactics.disch_tac), t992), @tactics.ants_tac), t994), t998), t999), t1000), t1001), @tactics.strip_tac), t1002), t1003), t1004), @tactics.conj_tac), t1005), t1006), t1012), t1013), t1014), t1018), t1019), t1020), t1026), t1027), t1028), @class.cond_cases_tac), t1031), @class.cond_cases_tac), t1032), t1038), t1039), t1041), t1042), t1048), t1049), t1050)
  absolute_euler_jacobi_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, (∀ a : Num, coprime((a, n)) → euler_jacobi_pseudoprime(a, n)) == (n == 1 || ODD(n) && prime(n))"), t1051))
}

///|
let absolute_euler_jacobi_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABSOLUTE_EULER_JACOBI_PSEUDOPRIME")

///|
/// `ABSOLUTE_EULER_JACOBI_PSEUDOPRIME`
pub fn absolute_euler_jacobi_pseudoprime() -> @kernel.Thm {
  absolute_euler_jacobi_pseudoprime_c.get()
}

///|
/// EULER_JACOBI_PSEUDOPRIME_BOUND_PHI_ALT
fn step_40() -> Unit raise {
  let t1097 = @meson.asm_meson_tac(@list.List([]))
  let t1096 = @simp.asm_rewrite_tac(@list.List([@integer.int_coprime_lpow(), @equal.gsym(@int.num_coprime())]))
  let t1095 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([euler_jacobi_pseudoprime()])))
  let t1092 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((x : Int) * (y : Int), (a : Int) * (b : Int), mod((n : Int))) → op_eq_eq(x, a, mod(n)) && coprime((a, n)) → op_eq_eq(y, b, mod(n))")))
  let t1094 = @tactics.disch_then(fn(x1093 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1089 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1090 = @tactics.mp_tac(x1089)
      fn(x1091 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1090(x1091)
      }
    })(t1092(x1093))
  })
  let t1088 = @simp.rewrite_tac(@list.List([@int.int_rem_eq(), @equal.gsym(@int.int_of_num_mul()), @int.int_pow_mul()]))
  let t1087 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_rem_eq()), @int.int_pow_rem()]))
  let t1086 = @simp.rewrite_tac(@list.List([@jacobi.jacobi_mod(), @equal.gsym(@int.int_of_num_rem()), @jacobi.jacobi_lmul()]))
  let t1085 = @tactics.disch_then(fn(x1084 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1081 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1082 = @tactics.mp_tac(x1081)
      fn(x1083 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1082(x1083)
      }
    })(@bool.conjunct2(x1084))
  })
  let t1080 = @simp.asm_rewrite_tac(@list.List([@arith.mod_lt_eq()]))
  let t1079 = @simp.asm_rewrite_tac(@list.List([euler_jacobi_pseudoprime(), @int.coprime_lmod(), @prime.coprime_lmul()]))
  let t1076 = @drule.match_mp(euler_jacobi_pseudoprime_imp_coprime())
  let t1078 = @tactics.first_assum(fn(x1077 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1073 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1074 = @tactics.mp_tac(x1073)
      fn(x1075 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1074(x1075)
      }
    })(t1076(x1077))
  })
  let t1072 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Num)"))
  let t1068 = @meson.asm_meson_tac(@list.List([@pocklington.cong_mult_rcancel()]))
  let t1067 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t1066 = @tactics.match_mp_tac(@pocklington.cong_imp_eq())
  let t1065 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1069 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@int.cong_v1())])), t1065), t1066), t1067), t1068)
  let t1070 = @meson.asm_meson_tac(@list.List([euler_jacobi_pseudoprime_imp_coprime(), @arith.lt()]))
  let t1064 = @sets.set_tac(@list.List([]))
  let t1063 = @simp.rewrite_tac(@list.List([@sets.finite_numseg_lt()]))
  let t1062 = @tactics.exists_tac(@term_syntax.parse_term("{(i : Num) | i < (n : Num)}"))
  let t1071 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t1062), t1063), t1064), t1070, @tactics.all_tac, t1069])
  let t1061 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1060 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_diff()]))
  let t1059 = @simp.simp_tac(@list.List([@pocklington.phi_alt(), @arith.le_refl(), @sets.subset(), @sets.forall_in_image()]))
  let t1058 = @tactics.exists_tac(@term_syntax.parse_term("{(a : Num) | coprime((a, (n : Num))) && a < n}"))
  let t1057 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num) => MOD(a * (b : Num), (n : Num))"))
  let t1056 = @tactics.match_mp_tac(card_subset_half_lemma())
  let t1055 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : Num)"))(@tactics.strip_assume_tac))
  let t1054 = @simp.asm_rewrite_tac(@list.List([@class.not_forall_thm(), @class.not_imp()]))
  let t1053 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), absolute_euler_jacobi_pseudoprime()))
  let t1052 = @simp.asm_rewrite_tac(@list.List([@arith.lt(), @sets.empty_gspec(), @sets.card_clauses(), @arith.mult_clauses(), @arith.le_0()]))
  let t1098 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))), t1052), @tactics.strip_tac), t1053), t1054), t1055), t1056), t1057), t1058), t1059), t1060), t1061), t1071), t1072), @tactics.strip_tac), t1078), t1079), @tactics.strip_tac), t1080), t1085), t1086), t1087), t1088), t1094), t1095), t1096), t1097)
  euler_jacobi_pseudoprime_bound_phi_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 1) && !prime(n) → 2 * CARD({(a : Num) | a < n && euler_jacobi_pseudoprime(a, n)}) <= phi(n)"), t1098))
}

///|
let euler_jacobi_pseudoprime_bound_phi_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULER_JACOBI_PSEUDOPRIME_BOUND_PHI_ALT")

///|
/// `EULER_JACOBI_PSEUDOPRIME_BOUND_PHI_ALT`
pub fn euler_jacobi_pseudoprime_bound_phi_alt() -> @kernel.Thm {
  euler_jacobi_pseudoprime_bound_phi_alt_c.get()
}

///|
/// EULER_JACOBI_PSEUDOPRIME_BOUND_PHI
fn step_41() -> Unit raise {
  let t1099 = @simp.rewrite_tac(@list.List([euler_jacobi_pseudoprime_bound_phi_alt()]))
  let t1100 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) <= DIV((b : Num), 2)) == (2 * a <= b)"))])), t1099)
  euler_jacobi_pseudoprime_bound_phi_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 1) && !prime(n) → CARD({(a : Num) | a < n && euler_jacobi_pseudoprime(a, n)}) <= DIV(phi(n), 2)"), t1100))
}

///|
let euler_jacobi_pseudoprime_bound_phi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULER_JACOBI_PSEUDOPRIME_BOUND_PHI")

///|
/// `EULER_JACOBI_PSEUDOPRIME_BOUND_PHI`
pub fn euler_jacobi_pseudoprime_bound_phi() -> @kernel.Thm {
  euler_jacobi_pseudoprime_bound_phi_c.get()
}

///|
/// EULER_JACOBI_PSEUDOPRIME_BOUND_LT
fn step_42() -> Unit raise {
  let t1105 = @simp.asm_rewrite_tac(@list.List([]))
  let t1104 = @tactics.match_mp_tac(@pocklington.phi_limit_composite())
  let t1103 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(p : Num) < (n : Num) - 1 → 2 * (a : Num) <= p → a < DIV(n, 2)")))
  let t1102 = @simp.asm_rewrite_tac(@list.List([]))
  let t1101 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), euler_jacobi_pseudoprime_bound_phi_alt()))
  let t1106 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1101), t1102), t1103), t1104), t1105)
  euler_jacobi_pseudoprime_bound_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) && !(n == 1) && !prime(n) → CARD({(a : Num) | a < n && euler_jacobi_pseudoprime(a, n)}) < DIV(n, 2)"), t1106))
}

///|
let euler_jacobi_pseudoprime_bound_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULER_JACOBI_PSEUDOPRIME_BOUND_LT")

///|
/// `EULER_JACOBI_PSEUDOPRIME_BOUND_LT`
pub fn euler_jacobi_pseudoprime_bound_lt() -> @kernel.Thm {
  euler_jacobi_pseudoprime_bound_lt_c.get()
}

///|
/// MILLER_RABIN_IMP_EULER_JACOBI_PSEUDOPRIME
fn step_43() -> Unit raise {
  let t1122 = @tactics.conv_tac(@int.number_rule)
  let t1121 = @tactics.pop_assum(fn(x1118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1119 = @tactics.mp_tac(x1118)
    fn(x1120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1119(x1120)
    }
  })
  let t1117 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1114 = @tactics.mp_tac(x1113)
    fn(x1115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1114(x1115)
    }
  }, fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }))
  let t1111 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1112 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : A)"), t1111]))
  let t1110 = @simp.rewrite_tac(@list.List([@pocklington.cong_refl()]))
  let t1109 = @simp.simp_tac(@list.List([@iterate.nproduct_clauses(), @iterate.nsum_clauses(), @arith.add_clauses(), @arith.mult_clauses()]))
  let t1108 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t1107 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1123 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()])), t1107), @tactics.strip_tac), t1108), t1109), t1110), t1112), t1117), t1121), t1122)
  let lemma0 = @tactics.prove(@term_syntax.parse_term("∀ x : (A) -> Num, ∀ m : Num, ∀ n : Num, ∀ k : (A) -> Bool, divides(n, EXP(m, 2)) && FINITE(k) → op_eq_eq(nproduct(k, (i : A) => m * x(i) + 1), m * nsum(k, x) + 1, mod(n))"), t1123)
  let t1144 = @simp.asm_simp_tac(@list.List([@iterate.finite_numseg(), @iterate.nsum_const(), @iterate.card_numseg_1()]))
  let t1137 = @drule.part_match(fn(x1136 : @kernel.Term) -> @kernel.Term raise {
    (fn(x1135 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@kernel.rator(x1135))
    })(@kernel.rand(x1136))
  }, lemma0)
  let t1131 = @simp.simp_tac(@list.List([@equal.gsym(@products.nproduct_const()), @iterate.finite_numseg()]))
  let t1130 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([@iterate.card_numseg_1()]), @term_syntax.parse_term("EXP((a : Num), (k : Num)) == EXP(a, CARD(op_dot_dot(1, k)))"))]))
  let t1129 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : A)"))
  let t1128 = @simp.asm_rewrite_tac(@list.List([]))
  let t1127 = @tactics.match_mp_tac(@products.cong_nproduct())
  let t1126 = @simp.asm_simp_tac(@list.List([lemma0]))
  let t1125 = @tactics.exists_tac(@term_syntax.parse_term("nproduct((s : (A) -> Bool), (i : A) => (m : Num) * ((k : (A) -> Num)(i) * (x : (A) -> Num)(i)) + 1)"))
  let t1124 = @tactics.match_mp_tac(@pocklington.cong_trans())
  let t1145 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1124), t1125), t1126), t1127), t1128), t1129), @tactics.disch_tac), t1130), t1131), fn(x1143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1140 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x1139 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x1138 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x1132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s1133 = @tactics.mp_tac(x1132)
              fn(x1134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s1133(x1134)
              }
            })(t1137(x1138))
          })(@equal.lhand(x1139))
        })(@kernel.rator(x1140))
      })((fn(x1141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x1141.1
      })(x1142))
    })(x1143)(x1143)
  }), t1144)
  let lemma1 = @tactics.prove(@term_syntax.parse_term("∀ x : (A) -> Num, ∀ k : (A) -> Num, ∀ m : Num, ∀ n : Num, ∀ s : (A) -> Bool, divides(n, EXP(m, 2)) && FINITE(s) → op_eq_eq(nproduct(s, (i : A) => EXP(m * x(i) + 1, k(i))), m * nsum(s, (i : A) => k(i) * x(i)) + 1, mod(n))"), t1145)
  let t1458 = @simp.asm_rewrite_tac(@list.List([@int.int_pow_neg(), @int.int_pow_one(), @equal.gsym(@arith.not_odd())]))
  let t1457 = @simp.once_rewrite_tac(@list.List([@integer.int_cong_sym()]))
  let t1456 = @tactics.match_mp_tac(@integer.int_cong_pow())
  let t1455 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@int.int_pow_pow())]))
  let t1454 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t1453 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @int.arith_rule(@term_syntax.parse_term("(a : Num) * (b : Num) * (m : Num) == b * (a * m)"))]))
  let t1450 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(r : Num) < (e : Num) → e - 1 == r + (e - r - 1)")))
  let t1452 = @tactics.first_assum(fn(x1451 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1447 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1448 = @tactics.subst1_tac(x1447)
      fn(x1449 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1448(x1449)
      }
    })(t1450(x1451))
  })
  let t1444 = @drule.match_mp(@metis.metis(@list.List([@int.int_pow_neg(), @int.int_pow_one()]), @term_syntax.parse_term("EVEN((m : Num)) == EVEN((n : Num)) → pow(-int_of_num(1), m) == pow(-int_of_num(1), n)")))
  let t1446 = @tactics.disch_then(fn(x1445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1441 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1442 = @tactics.subst1_tac(x1441)
      fn(x1443 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1442(x1443)
      }
    })(t1444(x1445))
  })
  let t1440 = @simp.rewrite_tac(@list.List([@prime.divides_2()]))
  let t1437 = @drule.match_mp(@pocklington.cong_divides())
  let t1439 = @tactics.first_assum(fn(x1438 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1434 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1435 = @tactics.mp_tac(x1434)
      fn(x1436 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1435(x1436)
      }
    })(t1437(x1438))
  })
  let t1433 = @simp.asm_simp_tac(@list.List([@equal.gsym(@products.int_pow_nsum()), @prime.finite_special_divisors()]))
  let t1432 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.mult_sym()]))(@int.int_pow_pow())]))
  let t1431 = @simp.asm_simp_tac(@list.List([@jacobi.jacobi_rexp()]))
  let t1430 = @simp.asm_simp_tac(@list.List([@jacobi.jacobi_nproduct_right(), @prime.finite_special_divisors()]))
  let t1429 = @tactics.first_assum(fn(x1412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x1412
    @simp.gen_rewrite_tac(fn(x1428 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x1424 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x1420 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          (fn(x1414 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s1415 = @equal.rator_conv(x1414)
            fn(x1416 : @kernel.Term) -> @kernel.Thm raise {
              s1415(x1416)
            }
          })((fn(x1417 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s1418 = @equal.land_conv(x1417)
            fn(x1419 : @kernel.Term) -> @kernel.Thm raise {
              s1418(x1419)
            }
          })(x1420))
        })((fn(x1421 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s1422 = @equal.rand_conv(x1421)
          fn(x1423 : @kernel.Term) -> @kernel.Thm raise {
            s1422(x1423)
          }
        })(x1424))
      })((fn(x1425 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1426 = @equal.rand_conv(x1425)
        fn(x1427 : @kernel.Term) -> @kernel.Thm raise {
          s1426(x1427)
        }
      })(x1428))
    }, @list.List([@equal.sym(@drule.match_mp(@prime.prime_factorization())(th_2))]))
  })
  let t1410 = @simp.asm_simp_tac(@list.List([@prime.finite_special_divisors(), @prime.prime_factorization()]))
  let t1409 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(r : Num) + 2 <= (r + 1) * 2"))]))
  let t1408 = @simp.simp_tac(@list.List([@arith.exp_exp(), @prime.divides_exp_le(), @arith.le_refl()]))
  let t1403 = @term_syntax.parse_term("{(p : Num) | prime(p) && divides(p, (n : Num))}")
  let t1404 = @term_syntax.parse_term("EXP(2, (r : Num) + 2)")
  let t1405 = @term_syntax.parse_term("EXP(2, (r : Num) + 1)")
  let t1406 = @term_syntax.parse_term("(p : Num) => index(p, (n : Num))")
  let t1407 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(d : (Num) -> Num)"), t1406, t1405, t1404, t1403]), lemma1))
  let t1402 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((r : Num) + 1) == r + 2"))]))
  let t1400 = @equal.gsym(@bool.conjunct2(@arith.exp()))
  let t1401 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.mult_sym()]))(t1400)]))
  let t1399 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n - 1 + 1 == n"))]))
  let t1398 = @tactics.match_mp_tac(@int.number_rule(@term_syntax.parse_term("op_eq_eq((x : Num) + 1, (y : Num) + 1, mod((n : Num))) → op_eq_eq(y, x, mod(n))")))
  let t1397 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(r : Num) < (e : Num) → r + 1 + (e - r - 1) == e"))]))
  let t1396 = @simp.rewrite_tac(@list.List([@arith.exp_eq_0(), @calc_num.arith_eq(), @arith.mult_assoc(), @equal.gsym(@arith.exp_add())]))
  let t1395 = @tactics.exists_tac(@term_syntax.parse_term("EXP(2, (r : Num) + 1)"))
  let t1411 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.number_rule(@term_syntax.parse_term("∀ a : Num, op_eq_eq(a * (x : Num), a * (y : Num), mod(a * (n : Num))) && !(a == 0) → op_eq_eq(x, y, mod(n))"))), t1395), t1396), t1397), t1398), t1399), t1401), t1402), t1407), t1408), t1409), t1410), @tactics.all_tac])
  let t1394 = @tactics.subgoal_then(@term_syntax.parse_term("op_eq_eq(nsum({(p : Num) | prime(p) && divides(p, (n : Num))}, (p : Num) => index(p, n) * (d : (Num) -> Num)(p)), EXP(2, (e : Num) - (r : Num) - 1) * (m : Num), mod(2))"), fn(x1391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1392 = @tactics.assume_tac(x1391)
    fn(x1393 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1392(x1393)
    }
  })
  let t1390 = @simp.rewrite_tac(@list.List([@theorems.forall_and_thm()]))
  let t1389 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) && (r : Bool)) == ((p → q) && (p → r))"))]))
  let t1388 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : (Num) -> Num)"))
  let t1386 = @simp.rewrite_tac(@list.List([@class.right_imp_exists_thm(), @class.skolem_thm(), @theorems.left_imp_exists_thm()]))
  let t1383 = @meson.asm_meson_tac(@list.List([@arith.odd()]))
  let t1382 = @simp.rewrite_tac(@list.List([@arith.exp_eq_0(), @arith.mult_eq_0(), @calc_num.arith_eq()]))
  let t1381 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(2 * (n : Num) <= n) == (n == 0)"))]))
  let t1378 = @drule.match_mp(@int.divides_le())
  let t1380 = @tactics.disch_then(fn(x1379 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1375 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1376 = @tactics.mp_tac(x1375)
      fn(x1377 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1376(x1377)
      }
    })(t1378(x1379))
  })
  let t1374 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@arith.mult_ac(), @prime.divides_refl()]))])
  let t1373 = @simp.simp_tac(@list.List([@arith.div_mult(), @calc_num.arith_eq()]))
  let t1371 = @equal.gsym(@arith.mult_assoc())
  let t1372 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.exp(), t1371]))
  let t1370 = @tactics.subst1_tac(@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("EXP(2, (r : Num) + 1) * (i : Num) == order((p : Num), (a : Num))"))))
  let t1369 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_0()])), @tactics.all_tac])
  let t1368 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(r : Bool) && !(q : Bool) && (p : Bool) → p == (q || r || (s : Bool)) → s")))
  let t1367 = @simp.rewrite_tac(@list.List([@pocklington.order_divides()]))
  let t1366 = @simp.rewrite_tac(@list.List([@pocklington.cong_minus1(), @arith.exp_exp(), @equal.gsym(@int.num_divides())]))
  let t1365 = @simp.asm_rewrite_tac(@list.List([@arith.exp_1(), @int.int_of_num_add(), @int.int_of_num_pow()]))
  let t1362 = @term_syntax.parse_term("EXP((a : Num), DIV(order((p : Num), a), 2))")
  let t1363 = @term_syntax.parse_term("1")
  let t1364 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Num)"), t1363, t1362]), @pocklington.cong_square_1_prime_power()))
  let t1361 = @simp.rewrite_tac(@list.List([@int.integer_rule(@term_syntax.parse_term("op_eq_eq((a : Int), -int_of_num(1), mod((p : Int))) == divides(p, a + int_of_num(1))"))]))
  let t1360 = @tactics.match_mp_tac(@integer.int_cong_pow())
  let t1358 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_pow_pow())]))
  let t1357 = @simp.rewrite_tac(@list.List([@arith.mult_ac()]))
  let t1356 = @simp.simp_tac(@list.List([@arith.div_mult(), @calc_num.arith_eq()]))
  let t1354 = @equal.gsym(@arith.mult_assoc())
  let t1355 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.exp(), t1354]))
  let t1353 = @tactics.subst1_tac(@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("EXP(2, (r : Num) + 1) * (i : Num) == order((p : Num), (a : Num))"))))
  let t1351 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(a : Num) + 1 == (p : Num) → p - 1 == a")))
  let t1359 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1349 = @tactics.subst1_tac(x1348)
      fn(x1350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1349(x1350)
      }
    })(t1351(x1352))
  }), t1353), t1355), t1356), t1357), t1358])
  let t1347 = @tactics.subgoal_then(@term_syntax.parse_term("DIV((p : Num) - 1, 2) == DIV(order(p, (a : Num)), 2) * (q : Num)"), fn(x1344 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1345 = @tactics.subst1_tac(x1344)
    fn(x1346 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1345(x1346)
    }
  })
  let t1342 = @simp.asm_rewrite_tac(@list.List([@arith.odd_mult()]))
  let t1343 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@int.int_pow_neg(), @int.int_pow_one(), @equal.gsym(@arith.not_odd())])), t1342), @tactics.all_tac])
  let t1341 = @tactics.subgoal_then(@term_syntax.parse_term("pow(-int_of_num(1), (i : Num) * (q : Num)) == pow(-int_of_num(1), q)"), fn(x1338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1339 = @tactics.subst1_tac(x1338)
    fn(x1340 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1339(x1340)
    }
  })
  let t1337 = @simp.asm_simp_tac(@list.List([@jacobi.jacobi_euler()]))
  let t1336 = @tactics.exists_tac(@term_syntax.parse_term("pow(int_of_num((a : Num)), DIV((p : Num) - 1, 2))"))
  let t1335 = @tactics.match_mp_tac(@integer.int_cong_trans())
  let t1333 = @meson.asm_meson_tac(@list.List([@int.int_of_num_le(), @prime.odd_prime(), @int.divides(), @arith.odd_mult()]))
  let t1332 = @simp.rewrite_tac(@list.List([@int.int_abs_num(), @int.int_pow_one(), @int.int_le_refl()]))
  let t1331 = @simp.rewrite_tac(@list.List([@jacobi.jacobi_bound(), @int.int_abs_pow(), @int.int_abs_neg()]))
  let t1334 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.int_arith(@term_syntax.parse_term("int_of_num(3) <= (p : Int) && abs((x : Int)) <= int_of_num(1) && abs((y : Int)) <= int_of_num(1) → abs(x - y) < p"))), t1331), t1332), t1333), @tactics.all_tac])
  let t1330 = @tactics.exists_tac(@term_syntax.parse_term("int_of_num((p : Num))"))
  let t1329 = @tactics.match_mp_tac(@integer.int_cong_imp_eq())
  let t1328 = @simp.asm_rewrite_tac(@list.List([@arith.mult_assoc()]))
  let t1327 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) * (q : Num)"))
  let t1326 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_0()])), @tactics.disch_tac])
  let t1323 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(p : Num) - 1 == (d : Num) → !(p == 0) → d + 1 == p")))
  let t1325 = @tactics.disch_then(fn(x1324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1320 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1321 = @tactics.mp_tac(x1320)
      fn(x1322 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1321(x1322)
      }
    })(t1323(x1324))
  })
  let t1319 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Num)"))
  let t1318 = @simp.asm_simp_tac(@list.List([@pocklington.phi_prime(), @int.divides(), @theorems.left_imp_exists_thm()]))
  let t1317 = @term_syntax.parse_term("(p : Num)")
  let t1384 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t1317]), @pocklington.order_divides_phi())), t1318), t1319), t1325), @tactics.ants_tac), t1326), t1327), t1328), t1329), t1330), @tactics.conj_tac), t1334), t1335), t1336), t1337), t1341), t1343), t1347), t1359), t1360), t1361), t1364), t1365), t1366), t1367), t1368), @tactics.conj_tac), t1369), t1370), t1372), t1373), @tactics.conj_tac), t1374), t1380), t1381), t1382), t1383)
  let t1314 = @simp.asm_simp_tac(@list.List([@prime.divides_exp_le(), @arith.le_refl()]))
  let t1313 = @tactics.match_mp_tac(@prime.divides_mul2())
  let t1312 = @tactics.first_x_assum(fn(x1307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1307
    @simp.gen_rewrite_tac(fn(x1309 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1310 = @equal.land_conv(x1309)
      fn(x1311 : @kernel.Term) -> @kernel.Thm raise {
        s1310(x1311)
      }
    }, @list.List([@equal.gsym(th_1)]))
  })
  let t1306 = @simp.asm_rewrite_tac(@list.List([]))
  let t1305 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == (r : Num) + 1"))
  let t1304 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((j : Num) <= (r : Num) + 1) == (j == r + 1 || j <= r)"))]))
  let t1303 = @simp.asm_simp_tac(@list.List([@prime.divides_exp_le(), @arith.le_refl()]))
  let t1302 = @simp.asm_rewrite_tac(@list.List([@prime.coprime_lexp(), @prime.coprime_2()]))
  let t1299 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("divides((e1 : Num) * (m : Num), (e2 : Num) * (n : Num)) → coprime((e1, n)) && coprime((e2, m)) → divides(e1, e2) && divides(m, n)")))
  let t1301 = @tactics.disch_then(fn(x1300 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1297 = @tactics.mp_tac(x1296)
      fn(x1298 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1297(x1298)
      }
    })(t1299(x1300))
  })
  let t1315 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_conj()])), t1301), t1302), t1303), t1304), t1305), t1306), @tactics.strip_tac), t1312), t1313), t1314)
  let t1295 = @simp.asm_simp_tac(@list.List([@equal.gsym(@int.num_divides()), @prime.divides_prime_prime(), @prime.prime_2()]))
  let t1292 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((x : Int), -int_of_num(1), mod((p : Int))) && op_eq_eq(x, int_of_num(1), mod(p)) → divides(p, int_of_num(2))")))
  let t1294 = @tactics.disch_then(fn(x1293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1290 = @tactics.mp_tac(x1289)
      fn(x1291 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1290(x1291)
      }
    })(t1292(x1293))
  })
  let t1288 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → !(q : Bool)) == !(p && q)"))]))
  let t1286 = @int.integer_rule(@term_syntax.parse_term("op_eq_eq((a : Int), -int_of_num(1), mod((n : Int))) → op_eq_eq(pow(a, 2), int_of_num(1), mod(n))"))
  let t1287 = @simp.asm_simp_tac(@list.List([@equal.gsym(@int.num_divides()), t1286]))
  let t1283 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((x : Int), (y : Int), mod((n : Int))) → (∀ p : Int, divides(p, n) → op_eq_eq(x, y, mod(p)))")))
  let t1280 = @term_syntax.parse_term("int_of_num((p : Num))")
  let t1285 = @tactics.first_x_assum(fn(x1284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1277 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1278 = @tactics.mp_tac(x1277)
        fn(x1279 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1278(x1279)
        }
      })(((x1281 : @kernel.Thm) => @bool.spec(t1280, x1281))(x1282))
    })(t1283(x1284))
  })
  let t1276 = @simp.rewrite_tac(@list.List([@int.num_congruent(), @equal.gsym(@int.int_of_num_pow())]))
  let t1275 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @equal.gsym(@arith.exp_2())]))
  let t1274 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) * 2 * (b : Num) == a * b + a * b"))]))
  let t1273 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.exp_1()]))
  let t1316 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@equal.gsym(@pocklington.order_divides())])), t1273), t1274), t1275), t1276), t1285), t1287), t1288), t1294), t1295), t1315])
  let t1385 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("divides(EXP(2, (j : Num)) * (i : Num), EXP(2, (r : Num) + 1) * (m : Num)) && !divides(EXP(2, j) * i, EXP(2, r) * m)"), fn(x1270 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1271 = @tactics.mp_tac(x1270)
    fn(x1272 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1271(x1272)
    }
  }), t1316), t1384])
  let t1269 = @tactics.subgoal_then(@term_syntax.parse_term("(j : Num) == (r : Num) + 1"), fn(x1266 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1267 = @tactics.subst_all_tac(x1266)
    fn(x1268 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1267(x1268)
    }
  })
  let t1265 = @simp.asm_rewrite_tac(@list.List([@pocklington.order_eq_0(), @calc_num.arith_eq(), @prime.divides_2(), @arith.not_even()]))
  let t1264 = @simp.abbrev_tac(@term_syntax.parse_term("(j : Num) == index(2, order((p : Num), (a : Num)))"))
  let t1263 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(fn(x1260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1261 = @tactics.mp_tac(x1260)
    fn(x1262 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1261(x1262)
    }
  }))
  let t1258 = @term_syntax.parse_term("2")
  let t1259 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("order((p : Num), (a : Num))"), t1258]), @prime.index_decomposition()))
  let t1257 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_odd(), @prime.odd_prime(), @int.divides(), @arith.odd_mult(), @calc_num.num_reduce_conv(@term_syntax.parse_term("ODD(2)"))])), @tactics.all_tac])
  let t1256 = @tactics.subgoal_then(@term_syntax.parse_term("ODD((p : Num)) && !(p == 2)"), @tactics.strip_assume_tac)
  let t1255 = @simp.asm_rewrite_tac(@list.List([]))
  let t1252 = @drule.match_mp(@int.number_rule(@term_syntax.parse_term("coprime(((a : Num), (n : Num))) → (∀ p : Num, divides(p, n) → coprime((p, a)))")))
  let t1249 = @term_syntax.parse_term("(p : Num)")
  let t1254 = @tactics.first_assum(fn(x1253 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1251 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1247 = @tactics.mp_tac(x1246)
        fn(x1248 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1247(x1248)
        }
      })(((x1250 : @kernel.Thm) => @bool.spec(t1249, x1250))(x1251))
    })(t1252(x1253))
  })
  let t1387 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)")), @tactics.strip_tac), t1254), t1255), @tactics.disch_tac), t1256), t1257), t1259), t1263), t1264), t1265), @tactics.strip_tac), t1269), t1385), t1386])
  let t1245 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Num, prime(p) && divides(p, (n : Num)) → (∃ d : Num, jacobi(((a : Num), p)) == pow(-int_of_num(1), d) && EXP(2, (r : Num) + 1) * d + 1 == p)"), fn(x1242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1243 = @tactics.mp_tac(x1242)
    fn(x1244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1243(x1244)
    }
  })
  let t1241 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Num)"))(@tactics.strip_assume_tac))
  let t1239 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@int.num_divides())]))
  let t1236 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((x : Int), (y : Int), mod((n : Int))) → divides((p : Int), n) → op_eq_eq(x, y, mod(p))")))
  let t1238 = @tactics.first_x_assum(fn(x1237 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1236(x1237))
  })
  let t1235 = @simp.rewrite_tac(@list.List([@int.num_congruent(), @equal.gsym(@int.int_of_num_pow())]))
  let t1234 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@pocklington.order_divides())]))
  let t1233 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t1232 = @tactics.match_mp_tac(@meson.meson(@list.List([@int.divides(), @arith.odd_mult()]), @term_syntax.parse_term("∀ n : Num, ODD(n) && divides((m : Num), n) → ODD(m)")))
  let t1231 = @list.List([@meson.asm_meson_tac(@list.List([@pocklington.order_divides_phi(), @prime.coprime_sym()])), @tactics.all_tac])
  let t1230 = @simp.asm_simp_tac(@list.List([@equal.gsym(@pocklington.phi_prime())]))
  let t1229 = @list.List([@meson.asm_meson_tac(@list.List([@arith.not_even(), @int.divides(), @arith.even_mult()])), @tactics.all_tac])
  let t1228 = @simp.asm_rewrite_tac(@list.List([@prime.coprime_2(), @prime.divides_2(), @arith.even_sub(), @calc_num.arith()]))
  let t1227 = @tactics.match_mp_tac(@prime.divides_mul())
  let t1226 = @tactics.match_mp_tac(@int.divides_divides_div_imp())
  let t1225 = @simp.rewrite_tac(@list.List([@pocklington.order_divides()]))
  let t1223 = @tactics.then_tac(@tactics.disch_tac, @tactics.disj2_tac)
  let t1224 = @list.List([@meson.asm_meson_tac(@list.List([@int.number_rule(@term_syntax.parse_term("coprime(((a : Num), (n : Num))) && divides((p : Num), n) → coprime((a, p))"))])), t1223])
  let t1222 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t1221 = @simp.asm_simp_tac(@list.List([@primitive.euler_criterion()]))
  let t1220 = @tactics.match_mp_tac(@jacobi.jacobi_eq_1())
  let t1219 = @tactics.match_mp_tac(@meson.meson(@list.List([@int.int_pow_one()]), @term_syntax.parse_term("(x : Int) == int_of_num(1) → pow(x, (n : Num)) == int_of_num(1)")))
  let t1218 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @jacobi.jacobi_rexp()]))
  let t1217 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t1216 = @tactics.match_mp_tac(@products.iproduct_eq_1())
  let t1215 = @simp.asm_simp_tac(@list.List([@jacobi.jacobi_nproduct_right(), @prime.finite_special_divisors()]))
  let t1214 = @tactics.first_assum(fn(x1201 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1201
    @simp.gen_rewrite_tac(fn(x1213 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x1209 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x1203 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s1204 = @equal.land_conv(x1203)
          fn(x1205 : @kernel.Term) -> @kernel.Thm raise {
            s1204(x1205)
          }
        })((fn(x1206 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s1207 = @equal.rand_conv(x1206)
          fn(x1208 : @kernel.Term) -> @kernel.Thm raise {
            s1207(x1208)
          }
        })(x1209))
      })((fn(x1210 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1211 = @equal.rand_conv(x1210)
        fn(x1212 : @kernel.Term) -> @kernel.Thm raise {
          s1211(x1212)
        }
      })(x1213))
    }, @list.List([@equal.sym(@drule.match_mp(@prime.prime_factorization())(th))]))
  })
  let t1200 = @simp.asm_simp_tac(@list.List([@integer.int_cong_pow_1()]))
  let t1199 = @tactics.match_mp_tac(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((a : Int), int_of_num(1), mod((n : Int))) && (j : Int) == int_of_num(1) → op_eq_eq(j, a, mod(n))")))
  let t1198 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_pow_pow())]))
  let t1240 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@arith.mult_sym()])), t1198), t1199), t1200), t1214), t1215), t1216), t1217), t1218), @tactics.strip_tac), t1219), t1220), t1221), t1222), @tactics.conj_tac), t1224), t1225), t1226), t1227), t1228), @tactics.conj_tac), t1229), t1230), @tactics.conj_tac), t1231), t1232), t1233), t1234), t1235), t1238), t1239), @tactics.all_tac])
  let t1197 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x1191 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1192 = @tactics.assume_tac(x1191)
    fn(x1193 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1192(x1193)
    }
  }, fn(x1194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1195 = @tactics.mp_tac(x1194)
    fn(x1196 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1195(x1196)
    }
  }))
  let t1189 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.exp()))]))
  let t1188 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t1187 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(ee : Num) * (m : Num) * 2 + 0 == 2 * ee * m"))]))
  let t1186 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t1190 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.div_uniq()), t1186), t1187), t1188), @tactics.ap_thm_tac), @tactics.ap_term_tac), t1189), @tactics.ap_term_tac), @int.asm_arith_tac), @tactics.all_tac])
  let t1185 = @tactics.subgoal_then(@term_syntax.parse_term("DIV(EXP(2, (e : Num)) * (m : Num), 2) == EXP(2, e - 1) * m"), fn(x1182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1183 = @tactics.subst1_tac(x1182)
    fn(x1184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1183(x1184)
    }
  })
  let t1180 = @simp.asm_rewrite_tac(@list.List([@arith.not_even(), @prime.divides_2(), @arith.odd_sub()]))
  let t1179 = @simp.rewrite_tac(@list.List([@prime.index_eq_0()]))
  let t1181 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("e"), t1179), t1180), @int.asm_arith_tac), @tactics.all_tac])
  let t1178 = @tactics.subgoal_then(@term_syntax.parse_term("!((e : Num) == 0)"), fn(x1175 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1176 = @tactics.assume_tac(x1175)
    fn(x1177 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1176(x1177)
    }
  })
  let t1174 = @simp.simp_tac(@list.List([@arith.div_mult(), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t1173 = @tactics.subst1_tac(@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("EXP(2, (e : Num)) * (m : Num) == (n : Num) - 1"))))
  let t1172 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t1171 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t1170 = @simp.rewrite_tac(@list.List([@prime.divides_2(), @arith.not_even(), @theorems.left_imp_exists_thm()]))
  let t1169 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Num) == index(2, (n : Num) - 1)"))
  let t1168 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith_eq(), @int.arith_rule(@term_syntax.parse_term("((n : Num) - 1 == 0) == (n == 0 || n == 1)"))]))
  let t1166 = @term_syntax.parse_term("2")
  let t1167 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num) - 1"), t1166]), @prime.index_decomposition()))
  let t1165 = @simp.rewrite_tac(@list.List([@int.integer_rule(@term_syntax.parse_term("op_eq_eq((x : Int), (n : Int) - (z : Int), mod(n)) == op_eq_eq(x, -z, mod(n))"))]))
  let t1164 = @simp.asm_simp_tac(@list.List([@equal.gsym(@int.int_of_num_sub()), @arith.le_1()]))
  let t1163 = @simp.rewrite_tac(@list.List([@int.num_congruent(), @equal.gsym(@int.int_of_num_pow())]))
  let t1162 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1157 = @tactics.assume_tac(x1156)
    fn(x1158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1157(x1158)
    }
  }, fn(x1159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1160 = @tactics.mp_tac(x1159)
    fn(x1161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1160(x1161)
    }
  }))
  let t1155 = @simp.asm_rewrite_tac(@list.List([@integer.int_cong_mod_1(), @calc_num.arith()]))
  let t1154 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t1153 = @simp.asm_rewrite_tac(@list.List([@arith.odd()]))
  let t1152 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1151 = @simp.rewrite_tac(@list.List([@miller_rabin.miller_rabin_pseudoprime(), euler_jacobi_pseudoprime()]))
  let t1150 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@miller_rabin.miller_rabin_pseudoprime_imp_coprime()]))])
  let t1149 = @class.asm_cases_tac(@term_syntax.parse_term("coprime(((a : Num), (n : Num)))"))
  let t1148 = @simp.asm_rewrite_tac(@list.List([]))
  let t1147 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 2"))
  let t1146 = @term_syntax.parse_term("(n : Num)")
  let t1459 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Num)"), t1146])), t1147), t1148), t1149), t1150), t1151), t1152), t1153), t1154), t1155), t1162), t1163), t1164), t1165), t1167), t1168), t1169), t1170), t1171), @tactics.strip_tac), t1172), t1173), t1174), t1178), t1181), t1185), t1190), t1197), t1240), t1241), t1245), t1387), t1388), t1389), t1390), @tactics.strip_tac), t1394), t1411), t1429), t1430), t1431), t1432), t1433), t1439), t1440), t1446), t1452), t1453), t1454), t1455), t1456), t1457), t1458)
  miller_rabin_imp_euler_jacobi_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ q : Num, miller_rabin_pseudoprime(a, q) && !(q == 2) → euler_jacobi_pseudoprime(a, q)"), t1459))
}

///|
let miller_rabin_imp_euler_jacobi_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MILLER_RABIN_IMP_EULER_JACOBI_PSEUDOPRIME")

///|
/// `MILLER_RABIN_IMP_EULER_JACOBI_PSEUDOPRIME`
pub fn miller_rabin_imp_euler_jacobi_pseudoprime() -> @kernel.Thm {
  miller_rabin_imp_euler_jacobi_pseudoprime_c.get()
}

///|
/// MILLER_RABIN_EQ_EULER_JACOBI_PSEUDOPRIME
fn step_44() -> Unit raise {
  let t1469 = @simp.asm_simp_tac(@list.List([miller_rabin_imp_euler_jacobi_pseudoprime()]))
  let t1468 = @simp.rewrite_tac(@list.List([euler_jacobi_imp_weak_euler_pseudoprime()]))
  let t1467 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((q : Bool) → (r : Bool)) && ((p : Bool) → q) → p == r → p == q")))
  let t1466 = @simp.asm_rewrite_tac(@list.List([]))
  let t1464 = @term_syntax.parse_term("(n : Num)")
  let t1465 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t1464]), miller_rabin_eq_weak_euler_pseudoprime()))
  let t1462 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1463 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.cong_v1()])), t1462), @tactics.disch_tac])
  let t1461 = @simp.asm_rewrite_tac(@list.List([]))
  let t1460 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 2"))
  let t1470 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1460), t1461), t1463), t1465), t1466), t1467), t1468), t1469)
  miller_rabin_eq_euler_jacobi_pseudoprime_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ n : Num, !(n == 2) && (∃ p : Num, ∃ k : Num, prime(p) && ODD(p) && EXP(p, k) == n) || op_eq_eq(n, 3, mod(4)) → miller_rabin_pseudoprime(a, n) == euler_jacobi_pseudoprime(a, n)"), t1470))
}

///|
let miller_rabin_eq_euler_jacobi_pseudoprime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MILLER_RABIN_EQ_EULER_JACOBI_PSEUDOPRIME")

///|
/// `MILLER_RABIN_EQ_EULER_JACOBI_PSEUDOPRIME`
pub fn miller_rabin_eq_euler_jacobi_pseudoprime() -> @kernel.Thm {
  miller_rabin_eq_euler_jacobi_pseudoprime_c.get()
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
  step_42()
  step_43()
  step_44()
}
