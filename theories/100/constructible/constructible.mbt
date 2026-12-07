// Translated from upstream 100/constructible.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/constructible")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// 100/constructible.ml:15
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// STEP_LEMMA
fn step_2() -> Unit raise {
  let t69 = @tactics.conv_tac(@calc_rat.real_ring)
  let t68 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x67 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s59 = @tactics.mp_tac(x58)
      fn(x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s59(x60)
      }
    })(((x66 : @kernel.Thm) => @lib.check(fn(x65 : @kernel.Thm) -> Bool {
      (fn(x63 : @kernel.Term) -> Bool {
        (fn(x61 : Bool) -> Bool {
          !x61
        })((fn(x62 : @kernel.Term) -> Bool {
          @basics.is_forall(x62)
        })(x63))
      })((fn(x64 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x64)
      })(x65))
    }, x66))(x67))
  }))
  let t57 = @simp.asm_simp_tac(@list.List([]))
  let t56 = @tactics.exists_tac(@term_syntax.parse_term("-((a : Real) + real_of_num(2) * (u : Real))"))
  let t52 = @tactics.repeat_tac(@tactics.conj_tac)
  let t53 = @tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t52)
  let t54 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.first_assum(fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s50 = @tactics.match_accept_tac(x49)
    fn(x51 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s50(x51)
    }
  }), t53))
  let t48 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow((x : Real), 3) == x * (x * x)")), @realarith.thm("REAL_POW_2")]))
  let t47 = @tactics.map_every(fn(x44 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s45 = @simp.expand_tac(x44)
    fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s45(x46)
    }
  }, @list.List(["A", "B"]))
  let t43 = @simp.asm_rewrite_tac(@list.List([]))
  let t42 = @tactics.first_assum(@tactics.match_mp_tac)
  let t41 = @tactics.first_assum(@tactics.match_mp_tac)
  let t40 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t39 = @tactics.disch_then(fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s37 = @tactics.subst1_tac(x36)
    fn(x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s37(x38)
    }
  })
  let t35 = @simp.asm_rewrite_tac(@list.List([]))
  let t32 = @drule.match_mp(@calc_rat.real_field(@term_syntax.parse_term("(A : Real) + (B : Real) * (s : Real) == real_of_num(0) → !(B == real_of_num(0)) → s == -A / B")))
  let t34 = @tactics.first_x_assum(fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s30 = @tactics.mp_tac(x29)
      fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s30(x31)
      }
    })(t32(x33))
  })
  let t28 = @simp.rewrite_tac(@list.List([]))
  let t27 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t55 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!(P : (Real) -> Bool)((s : Real))")), t27), @tactics.disch_tac), t28), t34), t35), t39), t40), t41), @tactics.conj_tac), t42), t43), t47), t48), t54), @tactics.all_tac])
  let t26 = @tactics.subgoal_then(@term_syntax.parse_term("(B : Real) == real_of_num(0)"), fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s24 = @tactics.assume_tac(x23)
    fn(x25 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s24(x25)
    }
  })
  let t22 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t21 = @class.asm_cases_tac(@term_syntax.parse_term("(P : (Real) -> Bool)((s : Real))"))
  let t19 = @tactics.conv_tac(@calc_rat.real_ring)
  let t20 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s16 = @tactics.mp_tac(x15)
      fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s16(x17)
      }
    })(@equal.sym(x18))
  })), t19), @tactics.all_tac])
  let t14 = @tactics.subgoal_then(@term_syntax.parse_term("(A : Real) + (B : Real) * (s : Real) == real_of_num(0)"), fn(x11 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s12 = @tactics.assume_tac(x11)
    fn(x13 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s12(x13)
    }
  })
  let t9 = @term_syntax.parse_term("(B : Real) == pow((s : Real), 2) * pow((v : Real), 3) + (real_of_num(2) * ((a : Real) * ((u : Real) * v)) + (real_of_num(3) * (pow(u, 2) * v) + (b : Real) * v))")
  let t10 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(A : Real) == (a : Real) * (pow((s : Real), 2) * pow((v : Real), 2)) + (real_of_num(3) * (pow(s, 2) * ((u : Real) * pow(v, 2))) + (a * pow(u, 2) + (pow(u, 3) + ((b : Real) * u + (c : Real)))))"), t9]))
  let t8 = @tactics.first_x_assum(fn(x5 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s6 = @tactics.subst_all_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  })
  let t3 = @meson.meson_tac(@list.List([]))
  let t4 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_RID")])), t3), @tactics.all_tac])
  let t2 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Real) * (s : Real) == real_of_num(0)"))
  let t1 = @tactics.repeat_tac(@tactics.gen_tac)
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1), t2), t4), @tactics.strip_tac), t8), t10), t14), t20), t21), t22), t26), t55), t56), t57), t68), t69)
  thm_store.set("STEP_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ P : (Real) -> Bool, (∀ n : Num, P(real_of_num(n))) && (∀ x : Real, P(x) → P(-x)) && (∀ x : Real, P(x) && !(x == real_of_num(0)) → P(inv(x))) && (∀ x : Real, ∀ y : Real, P(x) && P(y) → P(x + y)) && (∀ x : Real, ∀ y : Real, P(x) && P(y) → P(x * y)) → (∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ z : Real, ∀ u : Real, ∀ v : Real, ∀ s : Real, P(a) && P(b) && P(c) && pow(z, 3) + (a * pow(z, 2) + (b * z + c)) == real_of_num(0) && P(u) && P(v) && P(s * s) && z == u + v * s → (∃ w : Real, P(w) && pow(w, 3) + (a * pow(w, 2) + (b * w + c)) == real_of_num(0)))"), t70))
}

///|
/// STEP_LEMMA_SQRT
fn step_3() -> Unit raise {
  let t78 = @meson.asm_meson_tac(@list.List([@real.thm("SQRT_POW_2"), @realarith.thm("REAL_POW_2")]))
  let t77 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t76 = @tactics.repeat_tac(@tactics.strip_tac)
  let t74 = @drule.match_mp(thm_store.get("STEP_LEMMA"))
  let t79 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s72 = @tactics.assume_tac(x71)
      fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s72(x73)
      }
    })(t74(x75))
  })), t76), t77), t78)
  thm_store.set("STEP_LEMMA_SQRT", @tactics.prove(@term_syntax.parse_term("∀ P : (Real) -> Bool, (∀ n : Num, P(real_of_num(n))) && (∀ x : Real, P(x) → P(-x)) && (∀ x : Real, P(x) && !(x == real_of_num(0)) → P(inv(x))) && (∀ x : Real, ∀ y : Real, P(x) && P(y) → P(x + y)) && (∀ x : Real, ∀ y : Real, P(x) && P(y) → P(x * y)) → (∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ z : Real, ∀ u : Real, ∀ v : Real, ∀ s : Real, P(a) && P(b) && P(c) && pow(z, 3) + (a * pow(z, 2) + (b * z + c)) == real_of_num(0) && P(u) && P(v) && P(s) && real_of_num(0) <= s && z == u + v * sqrt(s) → (∃ w : Real, P(w) && pow(w, 3) + (a * pow(w, 2) + (b * w + c)) == real_of_num(0)))"), t79))
}

///|
/// radical_RULES, radical_INDUCT, radical_CASES
fn step_4() -> Unit raise {
  let (radical_rules, radical_induct, radical_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ x : Real, rational(x) → (radical : (Real) -> Bool)(x)) && (∀ x : Real, radical(x) → radical(-x)) && (∀ x : Real, radical(x) && !(x == real_of_num(0)) → radical(inv(x))) && (∀ x : Real, ∀ y : Real, radical(x) && radical(y) → radical(x + y)) && (∀ x : Real, ∀ y : Real, radical(x) && radical(y) → radical(x * y)) && (∀ x : Real, radical(x) && real_of_num(0) <= x → radical(sqrt(x)))"))
  thm_store.set("radical_RULES", radical_rules)
  thm_store.set("radical_INDUCT", radical_induct)
  thm_store.set("radical_CASES", radical_cases)
}

///|
/// RADICAL_RULES
fn step_5() -> Unit raise {
  let t80 = @simp.asm_simp_tac(@list.List([thm_store.get("radical_RULES"), @realax.thm("real_pow"), @floor.thm("RATIONAL_NUM")]))
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@realax.thm("real_div"), @realax.thm("real_sub"), thm_store.get("radical_RULES"), @floor.thm("RATIONAL_NUM")])), @tactics.gen_tac), @nums.induct_tac), t80)
  thm_store.set("RADICAL_RULES", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, radical(real_of_num(n))) && (∀ x : Real, rational(x) → radical(x)) && (∀ x : Real, radical(x) → radical(-x)) && (∀ x : Real, radical(x) && !(x == real_of_num(0)) → radical(inv(x))) && (∀ x : Real, ∀ y : Real, radical(x) && radical(y) → radical(x + y)) && (∀ x : Real, ∀ y : Real, radical(x) && radical(y) → radical(x - y)) && (∀ x : Real, ∀ y : Real, radical(x) && radical(y) → radical(x * y)) && (∀ x : Real, ∀ y : Real, radical(x) && radical(y) && !(y == real_of_num(0)) → radical(x / y)) && (∀ x : Real, ∀ n : Num, radical(x) → radical(pow(x, n))) && (∀ x : Real, radical(x) && real_of_num(0) <= x → radical(sqrt(x)))"), t81))
}

///|
/// RADICAL_TAC
fn step_6() -> Unit raise {
  let t82 = @tactics.repeat_tac(@tactics.conj_tac)
  let t83 = @tactics.then_tac(@tactics.map_first(@tactics.match_mp_tac, @lib.tl(@lib.tl(@bool.conjuncts_rule(thm_store.get("RADICAL_RULES"))))), t82)
  radical_tac_c.set(@tactics.repeat_tac(@tactics.orelse_tac(@tactics.match_accept_tac(@bool.conjunct1(thm_store.get("RADICAL_RULES"))), t83)))
}

///|
let radical_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("RADICAL_TAC")

///|
/// `RADICAL_TAC`
pub fn radical_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (radical_tac_c.get())(x)
}

///|
/// expression_INDUCT, expression_RECURSION
fn step_7() -> Unit raise {
  let (expression_induct, expression_recursion) = @ind_types.define_type("enum Expression { Constant(Real); Negation(Expression); Inverse(Expression); Addition(Expression, Expression); Multiplication(Expression, Expression); Sqrt(Expression) }")
  thm_store.set("expression_INDUCT", expression_induct)
  thm_store.set("expression_RECURSION", expression_recursion)
}

///|
/// value
fn step_8() -> Unit raise {
  thm_store.set("value", @define.define_(@term_syntax.parse_term("(value : (Expression) -> Real)(Constant((x : Real))) == x && value(Negation((e : Expression))) == -value(e) && value(Inverse(e)) == inv(value(e)) && value(Addition((e1 : Expression), (e2 : Expression))) == value(e1) + value(e2) && value(Multiplication(e1, e2)) == value(e1) * value(e2) && value(Sqrt(e)) == sqrt(value(e))")))
}

///|
/// wellformed
fn step_9() -> Unit raise {
  thm_store.set("wellformed", @define.define_(@term_syntax.parse_term("(wellformed : (Expression) -> Bool)(Constant((x : Real))) == rational(x) && wellformed(Negation((e : Expression))) == wellformed(e) && wellformed(Inverse(e)) == (!(value(e) == real_of_num(0)) && wellformed(e)) && wellformed(Addition((e1 : Expression), (e2 : Expression))) == (wellformed(e1) && wellformed(e2)) && wellformed(Multiplication(e1, e2)) == (wellformed(e1) && wellformed(e2)) && wellformed(Sqrt(e)) == (real_of_num(0) <= value(e) && wellformed(e))")))
}

///|
/// radicals
fn step_10() -> Unit raise {
  thm_store.set("radicals", @define.define_(@term_syntax.parse_term("(radicals : (Expression, Expression) -> Bool)(Constant((x : Real))) == {} && radicals(Negation((e : Expression))) == radicals(e) && radicals(Inverse(e)) == radicals(e) && radicals(Addition((e1 : Expression), (e2 : Expression))) == UNION(radicals(e1), radicals(e2)) && radicals(Multiplication(e1, e2)) == UNION(radicals(e1), radicals(e2)) && radicals(Sqrt(e)) == INSERT(e, radicals(e))")))
}

///|
/// FINITE_RADICALS
fn step_11() -> Unit raise {
  let t84 = @simp.simp_tac(@list.List([thm_store.get("radicals"), @sets.thm("FINITE_RULES"), @sets.thm("FINITE_UNION")]))
  let t85 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("expression_INDUCT")), t84)
  thm_store.set("FINITE_RADICALS", @tactics.prove(@term_syntax.parse_term("∀ e : Expression, FINITE(radicals(e))"), t85))
}

///|
/// WELLFORMED_RADICALS
fn step_12() -> Unit raise {
  let t87 = @meson.meson_tac(@list.List([]))
  let t86 = @simp.rewrite_tac(@list.List([thm_store.get("radicals"), thm_store.get("wellformed"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_UNION"), @sets.thm("IN_INSERT")]))
  let t88 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("expression_INDUCT")), t86), t87)
  thm_store.set("WELLFORMED_RADICALS", @tactics.prove(@term_syntax.parse_term("∀ e : Expression, wellformed(e) → (∀ r : Expression, IN(r, radicals(e)) → real_of_num(0) <= value(r))"), t88))
}

///|
/// RADICALS_WELLFORMED
fn step_13() -> Unit raise {
  let t90 = @meson.meson_tac(@list.List([]))
  let t89 = @simp.rewrite_tac(@list.List([thm_store.get("radicals"), thm_store.get("wellformed"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_UNION"), @sets.thm("IN_INSERT")]))
  let t91 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("expression_INDUCT")), t89), t90)
  thm_store.set("RADICALS_WELLFORMED", @tactics.prove(@term_syntax.parse_term("∀ e : Expression, wellformed(e) → (∀ r : Expression, IN(r, radicals(e)) → wellformed(r))"), t91))
}

///|
/// RADICALS_SUBSET
fn step_14() -> Unit raise {
  let t93 = @meson.meson_tac(@list.List([]))
  let t92 = @simp.rewrite_tac(@list.List([thm_store.get("radicals"), @sets.thm("IN_UNION"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_INSERT"), @sets.thm("SUBSET")]))
  let t94 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("expression_INDUCT")), t92), t93)
  thm_store.set("RADICALS_SUBSET", @tactics.prove(@term_syntax.parse_term("∀ e : Expression, ∀ r : Expression, IN(r, radicals(e)) → SUBSET(radicals(r), radicals(e))"), t94))
}

///|
/// RADICAL_EXPRESSION
fn step_15() -> Unit raise {
  let t108 = @simp.simp_tac(@list.List([thm_store.get("radical_RULES")]))
  let t107 = @simp.rewrite_tac(@list.List([thm_store.get("value"), thm_store.get("wellformed")]))
  let t106 = @tactics.match_mp_tac(thm_store.get("expression_INDUCT"))
  let t105 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("EXISTS_REFL")]))
  let t104 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t103 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t109 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])), t103), t104), t105), t106), t107), t108)
  let t102 = @meson.asm_meson_tac(@list.List([thm_store.get("value"), thm_store.get("wellformed")]))
  let t101 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s99 = @tactics.subst_all_tac(x98)
    fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s99(x100)
    }
  }))
  let t97 = @tactics.repeat_tac(@tactics.strip_tac)
  let t110 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("radical_INDUCT")), t97), t101), t102), t109])
  let t95 = @term_syntax.parse_term("(x : Real)")
  let t96 = @tactics.spec_tac(@term_syntax.parse_term("(x : Real)"), t95)
  let t111 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t96), t110)
  thm_store.set("RADICAL_EXPRESSION", @tactics.prove(@term_syntax.parse_term("∀ x : Real, radical(x) == (∃ e : Expression, wellformed(e) && x == value(e))"), t111))
}

///|
/// LT_MAX
fn step_16() -> Unit raise {
  thm_store.set("LT_MAX", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ c : Num, (a < MAX(b, c)) == (a < b || a < c)"), @int.arith_tac))
}

///|
/// depth
fn step_17() -> Unit raise {
  thm_store.set("depth", @define.define_(@term_syntax.parse_term("(depth : (Expression) -> Num)(Constant((x : Real))) == 0 && depth(Negation((e : Expression))) == depth(e) && depth(Inverse(e)) == depth(e) && depth(Addition((e1 : Expression), (e2 : Expression))) == MAX(depth(e1), depth(e2)) && depth(Multiplication(e1, e2)) == MAX(depth(e1), depth(e2)) && depth(Sqrt(e)) == 1 + depth(e)")))
}

///|
/// IN_RADICALS_SMALLER
fn step_18() -> Unit raise {
  let t114 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(s : Num) == (a : Num) || s < a → s < 1 + a"))]))
  let t113 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_INSERT"), thm_store.get("LT_MAX")]))
  let t112 = @simp.rewrite_tac(@list.List([thm_store.get("radicals"), thm_store.get("depth")]))
  let t115 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("expression_INDUCT")), t112), t113), t114)
  thm_store.set("IN_RADICALS_SMALLER", @tactics.prove(@term_syntax.parse_term("∀ r : Expression, ∀ s : Expression, IN(s, radicals(r)) → depth(s) < depth(r)"), t115))
}

///|
/// NOT_IN_OWN_RADICALS
fn step_19() -> Unit raise {
  let t116 = @meson.meson_tac(@list.List([thm_store.get("IN_RADICALS_SMALLER"), @arith.thm("LT_REFL")]))
  thm_store.set("NOT_IN_OWN_RADICALS", @tactics.prove(@term_syntax.parse_term("∀ r : Expression, !IN(r, radicals(r))"), t116))
}

///|
/// RADICALS_EMPTY_RATIONAL
fn step_20() -> Unit raise {
  let t123 = @simp.asm_simp_tac(@list.List([@floor.thm("RATIONAL_CLOSED")]))
  let t122 = @tactics.disch_then(fn(x120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x120
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t119 = @tactics.repeat_tac(@tactics.gen_tac)
  let t118 = @tactics.repeat_tac(@tactics.conj_tac)
  let t117 = @simp.rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("value"), thm_store.get("radicals"), @sets.thm("EMPTY_UNION"), @sets.thm("NOT_INSERT_EMPTY")]))
  let t124 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("expression_INDUCT")), t117), t118), t119), t122), t123)
  thm_store.set("RADICALS_EMPTY_RATIONAL", @tactics.prove(@term_syntax.parse_term("∀ e : Expression, wellformed(e) && radicals(e) == {} → rational(value(e))"), t124))
}

///|
/// FINITE_MAX
fn step_21() -> Unit raise {
  let t130 = @meson.meson_tac(@list.List([@arith.thm("LE_CASES"), @arith.thm("LE_REFL"), @arith.thm("LE_TRANS")]))
  let t129 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_OR_DISTRIB"), @theorems.thm("EXISTS_OR_THM"), @theorems.thm("UNWIND_THM2")]))
  let t128 = @simp.asm_simp_tac(@list.List([@sets.thm("NOT_IN_EMPTY"), @theorems.thm("UNWIND_THM2"), @arith.thm("LE_REFL")]))
  let t127 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (Num) -> Bool) == {}"))
  let t126 = @tactics.repeat_tac(@tactics.gen_tac)
  let t125 = @simp.rewrite_tac(@list.List([@sets.thm("NOT_INSERT_EMPTY"), @sets.thm("IN_INSERT")]))
  let t131 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")), t125), t126), t127), t128), t129), t130)
  thm_store.set("FINITE_MAX", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, FINITE(s) → !(s == {}) → (∃ b : Num, IN(b, s) && (∀ a : Num, IN(a, s) → a <= b))"), t131))
}

///|
/// RADICAL_TOP
fn step_22() -> Unit raise {
  let t135 = @meson.meson_tac(@list.List([thm_store.get("IN_RADICALS_SMALLER"), @arith.thm("NOT_LT")]))
  let t134 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_IMAGE"), @sets.thm("FORALL_IN_IMAGE")]))
  let t133 = @simp.asm_simp_tac(@list.List([@sets.thm("IMAGE_EQ_EMPTY"), @sets.thm("FINITE_IMAGE"), thm_store.get("FINITE_RADICALS")]))
  let t132 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("IMAGE(depth, radicals((e : Expression)))"), thm_store.get("FINITE_MAX")))
  let t136 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t132), t133), t134), t135)
  thm_store.set("RADICAL_TOP", @tactics.prove(@term_syntax.parse_term("∀ e : Expression, !(radicals(e) == {}) → (∃ r : Expression, IN(r, radicals(e)) && (∀ s : Expression, IN(s, radicals(e)) → !IN(r, radicals(s))))"), t136))
}

///|
/// RADICAL_CANONICAL_TRIVIAL
fn step_23() -> Unit raise {
  let t151 = @sets.set_tac(@list.List([]))
  let t150 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : Expression)"), thm_store.get("NOT_IN_OWN_RADICALS")))
  let t149 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((r : Expression), radicals((e : Expression)))"))
  let t148 = @simp.rewrite_tac(@list.List([@floor.thm("RATIONAL_NUM"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID")]))
  let t147 = @simp.asm_rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("value"), thm_store.get("radicals")]))
  let t146 = @term_syntax.parse_term("Constant(real_of_num(0))")
  let t152 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.map_every(fn(x143 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s144 = @tactics.exists_tac(x143)
    fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s144(x145)
    }
  }, @list.List([@term_syntax.parse_term("(e : Expression)"), t146]))), t147), t148), t149), t150), t151)
  let t142 = @sets.set_tac(@list.List([]))
  let t141 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), @tactics.gen_tac))
  let t153 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x139
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th))
  }), t141), t142), t152])
  let t138 = @simp.asm_simp_tac(@list.List([]))
  let t137 = @class.asm_cases_tac(@term_syntax.parse_term("IN((r : Expression), radicals((e : Expression)))"))
  let t154 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t137), t138), t153)
  thm_store.set("RADICAL_CANONICAL_TRIVIAL", @tactics.prove(@term_syntax.parse_term("∀ e : Expression, ∀ r : Expression, (IN(r, radicals(e)) → (∃ a : Expression, ∃ b : Expression, wellformed(a) && wellformed(b) && value(e) == value(a) + value(b) * sqrt(value(r)) && SUBSET(radicals(a), DELETE(radicals(e), r)) && SUBSET(radicals(b), DELETE(radicals(e), r)) && SUBSET(radicals(r), DELETE(radicals(e), r)))) → wellformed(e) → (∃ a : Expression, ∃ b : Expression, wellformed(a) && wellformed(b) && value(e) == value(a) + value(b) * sqrt(value(r)) && SUBSET(radicals(a), DELETE(UNION(radicals(e), radicals(r)), r)) && SUBSET(radicals(b), DELETE(UNION(radicals(e), radicals(r)), r)) && SUBSET(radicals(r), DELETE(UNION(radicals(e), radicals(r)), r)))"), t154))
}

///|
/// RADICAL_CANONICAL
fn step_24() -> Unit raise {
  let t344 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t343 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : Expression)"), thm_store.get("NOT_IN_OWN_RADICALS")))
  let t342 = @simp.rewrite_tac(@list.List([thm_store.get("radicals"), @floor.thm("RATIONAL_NUM")]))
  let t341 = @simp.rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("value"), @realax.thm("REAL_ADD_LID"), @realax.thm("REAL_MUL_LID")]))
  let t339 = @term_syntax.parse_term("Constant(real_of_num(1))")
  let t340 = @tactics.map_every(fn(x336 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s337 = @tactics.exists_tac(x336)
    fn(x338 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s337(x338)
    }
  }, @list.List([@term_syntax.parse_term("Constant(real_of_num(0))"), t339]))
  let t335 = @tactics.repeat_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  }))
  let t333 = @tactics.disch_then(fn(x331 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_6 = x331
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th_6))
  })
  let t330 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t345 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))])), t330), t333), t335), t340), t341), t342), t343), t344)
  let t329 = @sets.set_tac(@list.List([]))
  let t328 = @tactics.repeat_tac(@tactics.pop_assum(fn(x325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s326 = @tactics.mp_tac(x325)
    fn(x327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s326(x327)
    }
  }))
  let t323 = @term_syntax.parse_term("(r : Expression)")
  let t324 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(e2 : Expression)"), t323]), thm_store.get("RADICALS_SUBSET")))
  let t321 = @term_syntax.parse_term("(r : Expression)")
  let t322 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(e1 : Expression)"), t321]), thm_store.get("RADICALS_SUBSET")))
  let t320 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : Expression)"), thm_store.get("NOT_IN_OWN_RADICALS")))
  let t318 = @tactics.conv_tac(@calc_rat.real_ring)
  let t316 = @drule.match_mp(@real.thm("SQRT_POW_2"))
  let t319 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x317 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s314 = @tactics.mp_tac(x313)
      fn(x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s314(x315)
      }
    })(t316(x317))
  }), t318), @tactics.all_tac])
  let t312 = @simp.asm_rewrite_tac(@list.List([thm_store.get("value"), thm_store.get("wellformed"), thm_store.get("radicals")]))
  let t310 = @term_syntax.parse_term("Addition(Multiplication((a1 : Expression), (b2 : Expression)), Multiplication((a2 : Expression), (b1 : Expression)))")
  let t311 = @tactics.map_every(fn(x307 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s308 = @tactics.exists_tac(x307)
    fn(x309 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s308(x309)
    }
  }, @list.List([@term_syntax.parse_term("Addition(Multiplication((a1 : Expression), (a2 : Expression)), Multiplication(Multiplication((b1 : Expression), (b2 : Expression)), (r : Expression)))"), t310]))
  let t303 = @term_syntax.parse_term("(b2 : Expression)")
  let t304 = @term_syntax.parse_term("(a2 : Expression)")
  let t305 = @term_syntax.parse_term("(b1 : Expression)")
  let t306 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a1 : Expression)"), t305, t304, t303]))
  let t302 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t301 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t300 = @tactics.disch_then(fn(x298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_5 = x298
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th_5))
  })
  let t297 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t296 = @simp.asm_rewrite_tac(@list.List([]))
  let t293 = @drule.match_mp(thm_store.get("RADICAL_CANONICAL_TRIVIAL"))
  let t295 = @tactics.disch_then(@tactics.conjuncts_then(fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x290 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s291 = @tactics.mp_tac(x290)
      fn(x292 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s291(x292)
      }
    })(t293(x294))
  }))
  let t289 = @simp.asm_rewrite_tac(@list.List([]))
  let t288 = @tactics.disch_then(fn(x282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_4 = x282
    let t287 = @tactics.mp_tac(th_4)
    @tactics.then_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s285 = @tactics.mp_tac(x284)
      fn(x286 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s285(x286)
      }
    }, @tactics.strip_assume_tac)), t287)
  })
  let t281 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t346 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))])), t281), t288), t289), t295), t296), t297), t300), t301), t302), t306), @tactics.strip_tac), t311), t312), @tactics.conj_tac), t319), t320), t322), t324), t328), t329)
  let t280 = @sets.set_tac(@list.List([]))
  let t279 = @tactics.repeat_tac(@tactics.pop_assum(fn(x276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s277 = @tactics.mp_tac(x276)
    fn(x278 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s277(x278)
    }
  }))
  let t274 = @term_syntax.parse_term("(r : Expression)")
  let t275 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(e2 : Expression)"), t274]), thm_store.get("RADICALS_SUBSET")))
  let t272 = @term_syntax.parse_term("(r : Expression)")
  let t273 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(e1 : Expression)"), t272]), thm_store.get("RADICALS_SUBSET")))
  let t271 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : Expression)"), thm_store.get("NOT_IN_OWN_RADICALS")))
  let t270 = @simp.asm_rewrite_tac(@list.List([thm_store.get("value"), thm_store.get("wellformed"), thm_store.get("radicals")]))
  let t268 = @term_syntax.parse_term("Addition((b1 : Expression), (b2 : Expression))")
  let t269 = @tactics.map_every(fn(x265 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s266 = @tactics.exists_tac(x265)
    fn(x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s266(x267)
    }
  }, @list.List([@term_syntax.parse_term("Addition((a1 : Expression), (a2 : Expression))"), t268]))
  let t261 = @term_syntax.parse_term("(b2 : Expression)")
  let t262 = @term_syntax.parse_term("(a2 : Expression)")
  let t263 = @term_syntax.parse_term("(b1 : Expression)")
  let t264 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a1 : Expression)"), t263, t262, t261]))
  let t260 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t259 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t258 = @tactics.disch_then(fn(x256 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_3 = x256
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th_3))
  })
  let t255 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t254 = @simp.asm_rewrite_tac(@list.List([]))
  let t251 = @drule.match_mp(thm_store.get("RADICAL_CANONICAL_TRIVIAL"))
  let t253 = @tactics.disch_then(@tactics.conjuncts_then(fn(x252 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x248 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s249 = @tactics.mp_tac(x248)
      fn(x250 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s249(x250)
      }
    })(t251(x252))
  }))
  let t247 = @simp.asm_rewrite_tac(@list.List([]))
  let t246 = @tactics.disch_then(fn(x240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_2 = x240
    let t245 = @tactics.mp_tac(th_2)
    @tactics.then_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s243 = @tactics.mp_tac(x242)
      fn(x244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s243(x244)
      }
    }, @tactics.strip_assume_tac)), t245)
  })
  let t239 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t347 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))])), t239), t246), t247), t253), t254), t255), t258), t259), t260), t264), @tactics.strip_tac), t269), t270), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t271), t273), t275), t279), t280)
  let t238 = @tactics.conv_tac(@calc_rat.real_field)
  let t235 = @drule.match_mp(@real.thm("SQRT_POW_2"))
  let t237 = @tactics.first_assum(fn(x236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s233 = @tactics.mp_tac(x232)
      fn(x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s233(x234)
      }
    })(t235(x236))
  })
  let t231 = @simp.asm_rewrite_tac(@list.List([]))
  let t230 = @tactics.undisch_tac(@term_syntax.parse_term("!(value((e1 : Expression)) == real_of_num(0))"))
  let t229 = @tactics.undisch_tac(@term_syntax.parse_term("!(value((b : Expression)) * sqrt(value((r : Expression))) == value((a : Expression)))"))
  let t228 = @simp.asm_rewrite_tac(@list.List([thm_store.get("value"), thm_store.get("wellformed"), thm_store.get("radicals"), @sets.thm("UNION_SUBSET")]))
  let t226 = @term_syntax.parse_term("Multiplication(Negation((b : Expression)), Inverse(Addition(Multiplication((a : Expression), a), Multiplication(Multiplication(b, b), Negation((r : Expression))))))")
  let t227 = @tactics.map_every(fn(x223 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s224 = @tactics.exists_tac(x223)
    fn(x225 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s224(x225)
    }
  }, @list.List([@term_syntax.parse_term("Multiplication((a : Expression), Inverse(Addition(Multiplication(a, a), Multiplication(Multiplication((b : Expression), b), Negation((r : Expression))))))"), t226]))
  let t219 = @sets.set_tac(@list.List([]))
  let t220 = @tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s217 = @tactics.mp_tac(x216)
    fn(x218 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s217(x218)
    }
  })), t219)
  let t215 = @tactics.conv_tac(@calc_rat.real_field)
  let t221 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!(value((a : Expression)) + value(a) == real_of_num(0))")), t215), t220])
  let t214 = @simp.rewrite_tac(@list.List([@floor.thm("RATIONAL_NUM"), @sets.thm("EMPTY_SUBSET"), @theorems.thm("CONJ_ASSOC")]))
  let t213 = @simp.asm_rewrite_tac(@list.List([thm_store.get("value"), thm_store.get("radicals"), thm_store.get("wellformed")]))
  let t211 = @term_syntax.parse_term("Constant(real_of_num(0))")
  let t212 = @tactics.map_every(fn(x208 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s209 = @tactics.exists_tac(x208)
    fn(x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s209(x210)
    }
  }, @list.List([@term_syntax.parse_term("Inverse(Multiplication(Constant(real_of_num(2)), (a : Expression)))"), t211]))
  let t207 = @tactics.first_x_assum(fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s205 = @tactics.subst_all_tac(x204)
    fn(x206 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s205(x206)
    }
  })
  let t222 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.strip_tac), t207), t212), t213), t214), @tactics.conj_tac), t221), @tactics.all_tac])
  let t203 = @class.asm_cases_tac(@term_syntax.parse_term("value((b : Expression)) * sqrt(value((r : Expression))) == value((a : Expression))"))
  let t201 = @term_syntax.parse_term("(b : Expression)")
  let t202 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Expression)"), t201]))
  let t200 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t348 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_1 = x198
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th_1))
  }), t200), t202), t203), t222), @tactics.strip_tac), t227), t228), t229), t230), t231), t237), t238)
  let t197 = @simp.asm_rewrite_tac(@list.List([thm_store.get("value"), thm_store.get("wellformed"), thm_store.get("radicals")]))
  let t195 = @term_syntax.parse_term("Negation((b : Expression))")
  let t196 = @tactics.map_every(fn(x192 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s193 = @tactics.exists_tac(x192)
    fn(x194 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s193(x194)
    }
  }, @list.List([@term_syntax.parse_term("Negation((a : Expression))"), t195]))
  let t190 = @term_syntax.parse_term("(b : Expression)")
  let t191 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Expression)"), t190]))
  let t189 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t349 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x187
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  }), t189), t191), @tactics.strip_tac), t196), t197), @calc_rat.real_arith_tac), t348, t347, t346, t345])
  let t186 = @tactics.try_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(e2 : Expression)")))
  let t185 = @tactics.x_gen_tac(@term_syntax.parse_term("(e1 : Expression)"))
  let t184 = @tactics.repeat_tac(@tactics.conj_tac)
  let t183 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("IN_UNION")]))
  let t182 = @simp.rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("radicals"), thm_store.get("value"), @sets.thm("NOT_IN_EMPTY")]))
  let t181 = @tactics.match_mp_tac(thm_store.get("expression_INDUCT"))
  let t179 = @term_syntax.parse_term("(e : Expression)")
  let t180 = @tactics.spec_tac(@term_syntax.parse_term("(e : Expression)"), t179)
  let t178 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), thm_store.get("wellformed"), thm_store.get("value"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t176 = @term_syntax.parse_term("IN((r : Expression), radicals((e : Expression)))")
  let t177 = @tactics.map_every(fn(x173 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s174 = @tactics.undisch_tac(x173)
    fn(x175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s174(x175)
    }
  }, @list.List([@term_syntax.parse_term("wellformed((e : Expression))"), t176]))
  let t172 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("WELLFORMED_RADICALS"), thm_store.get("RADICALS_WELLFORMED")])), @tactics.all_tac])
  let t171 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= value((r : Expression)) && wellformed(r)"), @tactics.strip_assume_tac)
  let t170 = @simp.asm_rewrite_tac(@list.List([]))
  let t169 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x163 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s164 = @tactics.assume_tac(x163)
    fn(x165 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s164(x165)
    }
  }, fn(x166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s167 = @tactics.mp_tac(x166)
    fn(x168 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s167(x168)
    }
  }))
  let t162 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Expression)"))
  let t161 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t158 = @drule.match_mp(thm_store.get("RADICAL_TOP"))
  let t160 = @tactics.first_x_assum(fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s156 = @tactics.mp_tac(x155)
      fn(x157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s156(x157)
      }
    })(t158(x159))
  })
  let t350 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t160), t161), t162), t169), t170), t171), t172), t177), t178), t180), t181), t182), t183), t184), t185), t186), t349)
  thm_store.set("RADICAL_CANONICAL", @tactics.prove(@term_syntax.parse_term("∀ e : Expression, wellformed(e) && !(radicals(e) == {}) → (∃ r : Expression, IN(r, radicals(e)) && (∃ a : Expression, ∃ b : Expression, wellformed(Addition(a, Multiplication(b, Sqrt(r)))) && value(e) == value(Addition(a, Multiplication(b, Sqrt(r)))) && SUBSET(radicals(a), DELETE(radicals(e), r)) && SUBSET(radicals(b), DELETE(radicals(e), r)) && SUBSET(radicals(r), DELETE(radicals(e), r))))"), t350))
}

///|
/// CUBIC_ROOT_STEP
fn step_25() -> Unit raise {
  let t429 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t428 = @simp.asm_simp_tac(@list.List([]))
  let t427 = @tactics.x_gen_tac(@term_syntax.parse_term("(e' : Expression)"))
  let t426 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t425 = @tactics.disch_then(@tactics.choose_then(@tactics.conjuncts_then2(fn(x419 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s420 = @tactics.mp_tac(x419)
    fn(x421 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s420(x421)
    }
  }, fn(x422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s423 = @tactics.assume_tac(x422)
    fn(x424 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s423(x424)
    }
  })))
  let t417 = @meson.asm_meson_tac(@list.List([]))
  let t416 = @simp.asm_rewrite_tac(@list.List([thm_store.get("value")]))
  let t415 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("wellformed")])))
  let t413 = @simp.asm_rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("radicals"), @sets.thm("EMPTY_SUBSET"), thm_store.get("value")]))
  let t414 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("Constant((c : Real))")), t413), @tactics.all_tac])
  let t411 = @simp.asm_rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("radicals"), @sets.thm("EMPTY_SUBSET"), thm_store.get("value")]))
  let t412 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("Constant((b : Real))")), t411), @tactics.all_tac])
  let t410 = @simp.asm_rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("radicals"), @sets.thm("EMPTY_SUBSET"), thm_store.get("value")]))
  let t418 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("Constant((a : Real))")), t410), @tactics.all_tac])), @tactics.conj_tac), t412), @tactics.conj_tac), t414), t415), t416), t417), @tactics.all_tac])
  let t400 = @term_syntax.parse_term("value((r : Expression))")
  let t401 = @term_syntax.parse_term("value((ev : Expression))")
  let t402 = @term_syntax.parse_term("value((eu : Expression))")
  let t403 = @term_syntax.parse_term("value((e : Expression))")
  let t404 = @term_syntax.parse_term("(c : Real)")
  let t405 = @term_syntax.parse_term("(b : Real)")
  let t406 = @list.List([@term_syntax.parse_term("(a : Real)"), t405, t404, t403, t402, t401, t400])
  let t409 = @tactics.disch_then(fn(x408 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x397 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s398 = @tactics.mp_tac(x397)
      fn(x399 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s398(x399)
      }
    })(((x407 : @kernel.Thm) => @bool.specl(t406, x407))(x408))
  })
  let t390 = @simp.asm_rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("radicals"), thm_store.get("value"), @sets.thm("UNION_SUBSET")]))
  let t389 = @tactics.exists_tac(@term_syntax.parse_term("Multiplication((ex : Expression), (ey : Expression))"))
  let t387 = @tactics.x_choose_then(@term_syntax.parse_term("(ey : Expression)"))(@tactics.strip_assume_tac)
  let t388 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(ex : Expression)"))(@tactics.strip_assume_tac), t387))
  let t386 = @term_syntax.parse_term("(y : Real)")
  let t391 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t386])), t388), t389), t390)
  let t385 = @simp.asm_rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("radicals"), thm_store.get("value"), @sets.thm("UNION_SUBSET")]))
  let t384 = @tactics.exists_tac(@term_syntax.parse_term("Addition((ex : Expression), (ey : Expression))"))
  let t382 = @tactics.x_choose_then(@term_syntax.parse_term("(ey : Expression)"))(@tactics.strip_assume_tac)
  let t383 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(ex : Expression)"))(@tactics.strip_assume_tac), t382))
  let t381 = @term_syntax.parse_term("(y : Real)")
  let t392 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t381])), t383), t384), t385)
  let t380 = @simp.asm_rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("radicals"), thm_store.get("value")]))
  let t379 = @tactics.exists_tac(@term_syntax.parse_term("Inverse((ex : Expression))"))
  let t378 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(ex : Expression)"))(@tactics.strip_assume_tac))
  let t377 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x371 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s372 = @tactics.mp_tac(x371)
    fn(x373 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s372(x373)
    }
  }, fn(x374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s375 = @tactics.assume_tac(x374)
    fn(x376 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s375(x376)
    }
  }))
  let t393 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t377), t378), t379), t380)
  let t370 = @simp.asm_rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("radicals"), thm_store.get("value")]))
  let t369 = @tactics.exists_tac(@term_syntax.parse_term("Negation((ex : Expression))"))
  let t368 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(ex : Expression)"))(@tactics.strip_assume_tac))
  let t394 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t368), t369), t370)
  let t367 = @simp.rewrite_tac(@list.List([thm_store.get("wellformed"), thm_store.get("radicals"), @floor.thm("RATIONAL_NUM"), thm_store.get("value"), @sets.thm("EMPTY_SUBSET")]))
  let t366 = @tactics.exists_tac(@term_syntax.parse_term("Constant(real_of_num((n : Num)))"))
  let t395 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t366), t367), t394, t393, t392, t391])
  let t396 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t395), @tactics.all_tac])
  let t365 = @simp.rewrite_tac(@list.List([]))
  let t364 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) => ∃ ex : Expression, wellformed(ex) && SUBSET(radicals(ex), DELETE(radicals((e : Expression)), (r : Expression))) && value(ex) == x"), thm_store.get("STEP_LEMMA_SQRT")))
  let t362 = @term_syntax.parse_term("(ev : Expression)")
  let t363 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(eu : Expression)"), t362]))
  let t361 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t359 = @tactics.conjuncts_then2(fn(x353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s354 = @tactics.assume_tac(x353)
    fn(x355 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s354(x355)
    }
  }, fn(x356 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s357 = @tactics.mp_tac(x356)
    fn(x358 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s357(x358)
    }
  })
  let t360 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Expression)"))(t359))
  let t352 = @simp.asm_rewrite_tac(@list.List([]))
  let t351 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(e : Expression)"), thm_store.get("RADICAL_CANONICAL")))
  let t430 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t351), t352), t360), t361), t363), @tactics.strip_tac), t364), t365), @tactics.ants_tac), t396), t409), @tactics.ants_tac), t418), t425), t426), t427), t428), t429)
  thm_store.set("CUBIC_ROOT_STEP", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, rational(a) && rational(b) && rational(c) → (∀ e : Expression, wellformed(e) && !(radicals(e) == {}) && pow(value(e), 3) + (a * pow(value(e), 2) + (b * value(e) + c)) == real_of_num(0) → (∃ e' : Expression, wellformed(e') && PSUBSET(radicals(e'), radicals(e)) && pow(value(e'), 3) + (a * pow(value(e'), 2) + (b * value(e') + c)) == real_of_num(0)))"), t430))
}

///|
/// CUBIC_ROOT_RADICAL_INDUCT
fn step_26() -> Unit raise {
  let t459 = @simp.asm_rewrite_tac(@list.List([]))
  let t458 = @tactics.exists_tac(@term_syntax.parse_term("(e' : Expression)"))
  let t460 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.match_mp_tac), t458), t459)
  let t457 = @simp.asm_rewrite_tac(@list.List([thm_store.get("FINITE_RADICALS")]))
  let t456 = @tactics.match_mp_tac(@sets.thm("CARD_PSUBSET"))
  let t461 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("CARD(radicals((e : Expression))) == (n : Num)")))])), t456), t457), t460])
  let t452 = @term_syntax.parse_term("CARD(radicals((e' : Expression)))")
  let t455 = @tactics.first_x_assum(fn(x454 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x449 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s450 = @tactics.mp_tac(x449)
      fn(x451 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s450(x451)
      }
    })(((x453 : @kernel.Thm) => @bool.spec(t452, x453))(x454))
  })
  let t448 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e' : Expression)"))(@tactics.strip_assume_tac))
  let t447 = @simp.asm_rewrite_tac(@list.List([]))
  let t443 = @term_syntax.parse_term("(e : Expression)")
  let t446 = @tactics.disch_then(fn(x445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x440 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s441 = @tactics.mp_tac(x440)
      fn(x442 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s441(x442)
      }
    })(((x444 : @kernel.Thm) => @bool.spec(t443, x444))(x445))
  })
  let t439 = @simp.asm_rewrite_tac(@list.List([]))
  let t436 = @term_syntax.parse_term("(c : Real)")
  let t437 = @term_syntax.parse_term("(b : Real)")
  let t438 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t437, t436]), thm_store.get("CUBIC_ROOT_STEP")))
  let t435 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("RADICALS_EMPTY_RATIONAL")])), @tactics.all_tac])
  let t434 = @class.asm_cases_tac(@term_syntax.parse_term("radicals((e : Expression)) == {}"))
  let t433 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Expression)"))
  let t432 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t431 = @tactics.match_mp_tac(@arith.thm("num_WF"))
  let t462 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t431), t432), @tactics.disch_tac), t433), @tactics.strip_tac), t434), t435), t438), t439), t446), t447), t448), t455), @tactics.ants_tac), t461)
  thm_store.set("CUBIC_ROOT_RADICAL_INDUCT", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, rational(a) && rational(b) && rational(c) → (∀ n : Num, ∀ e : Expression, wellformed(e) && CARD(radicals(e)) == n && pow(value(e), 3) + (a * pow(value(e), 2) + (b * value(e) + c)) == real_of_num(0) → (∃ x : Real, rational(x) && pow(x, 3) + (a * pow(x, 2) + (b * x + c)) == real_of_num(0)))"), t462))
}

///|
/// CUBIC_ROOT_RATIONAL
fn step_27() -> Unit raise {
  let t474 = @meson.asm_meson_tac(@list.List([]))
  let t472 = @term_syntax.parse_term("(e : Expression)")
  let t473 = @tactics.map_every(fn(x469 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s470 = @tactics.exists_tac(x469)
    fn(x471 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s470(x471)
    }
  }, @list.List([@term_syntax.parse_term("CARD(radicals((e : Expression)))"), t472]))
  let t468 = @tactics.disch_then(@tactics.match_mp_tac)
  let t467 = @simp.asm_rewrite_tac(@list.List([]))
  let t464 = @term_syntax.parse_term("(c : Real)")
  let t465 = @term_syntax.parse_term("(b : Real)")
  let t466 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t465, t464]), thm_store.get("CUBIC_ROOT_RADICAL_INDUCT")))
  let t463 = @tactics.repeat_tac(@tactics.strip_tac)
  let t475 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RADICAL_EXPRESSION")])), t463), t466), t467), t468), t473), t474)
  thm_store.set("CUBIC_ROOT_RATIONAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, rational(a) && rational(b) && rational(c) && (∃ x : Real, radical(x) && pow(x, 3) + (a * pow(x, 2) + (b * x + c)) == real_of_num(0)) → (∃ x : Real, rational(x) && pow(x, 3) + (a * pow(x, 2) + (b * x + c)) == real_of_num(0))"), t475))
}

///|
/// 100/constructible.ml:503
fn step_28() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// RATIONAL_LOWEST_LEMMA
fn step_29() -> Unit raise {
  let t533 = @tactics.conv_tac(@grobner.num_ring)
  let t532 = @simp.simp_tac(@list.List([]))
  let t531 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), @tactics.gen_tac))
  let t527 = @term_syntax.parse_term("(p' : Num)")
  let t530 = @tactics.disch_then(fn(x529 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x524 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s525 = @tactics.mp_tac(x524)
      fn(x526 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s525(x526)
      }
    })(((x528 : @kernel.Thm) => @bool.spec(t527, x528))(x529))
  })
  let t523 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((d : Num) == 0) && !(d == 1) → 1 < d"))]))
  let t522 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LT_MULT_RCANCEL")]))
  let t521 = @simp.gen_rewrite_tac((x520 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x517 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s518 = @equal.land_conv(x517)
    fn(x519 : @kernel.Term) -> @kernel.Thm raise {
      s518(x519)
    }
  }, x520), @list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) < (b : Num)) == (1 * a < b)"))]))
  let t516 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("MULT_EQ_0"), @class.thm("DE_MORGAN_THM")])))
  let t512 = @term_syntax.parse_term("(q' : Num)")
  let t515 = @tactics.first_x_assum(fn(x514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x509 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s510 = @tactics.mp_tac(x509)
      fn(x511 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s510(x511)
      }
    })(((x513 : @kernel.Thm) => @bool.spec(t512, x513))(x514))
  })
  let t507 = @tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(q' : Num)"))(fn(x501 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s502 = @tactics.subst_all_tac(x501)
    fn(x503 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s502(x503)
    }
  }), fn(x504 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s505 = @tactics.assume_tac(x504)
    fn(x506 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s505(x506)
    }
  })
  let t508 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(p' : Num)"))(fn(x498 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s499 = @tactics.subst_all_tac(x498)
    fn(x500 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s499(x500)
    }
  }), t507))
  let t497 = @simp.rewrite_tac(@list.List([@int.thm("divides")]))
  let t496 = @simp.asm_rewrite_tac(@list.List([@prime.thm("DIVIDES_ZERO")]))
  let t495 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 0"))
  let t494 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(x491 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s492 = @tactics.mp_tac(x491)
    fn(x493 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s492(x493)
    }
  }))
  let t490 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t487 = @simp.gen_rewrite_rule(fn(x484 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s485 = @equal.rand_conv(x484)
    fn(x486 : @kernel.Term) -> @kernel.Thm raise {
      s485(x486)
    }
  }, @list.List([@int.thm("coprime")]))
  let t489 = @tactics.first_x_assum(fn(x488 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x481 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s482 = @tactics.mp_tac(x481)
      fn(x483 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s482(x483)
      }
    })(t487(x488))
  })
  let t480 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t479 = @class.asm_cases_tac(@term_syntax.parse_term("coprime(((p : Num), (q : Num)))"))
  let t478 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t477 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Num)"))
  let t476 = @tactics.match_mp_tac(@arith.thm("num_WF"))
  let t534 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")])), t476), t477), @tactics.disch_tac), t478), @tactics.disch_tac), t479), t480), t489), t490), t494), t495), t496), t497), t508), t515), t516), t521), t522), t523), t530), t531), t532), t533)
  thm_store.set("RATIONAL_LOWEST_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ q : Num, !(q == 0) → (∃ p' : Num, ∃ q' : Num, !(q' == 0) && coprime((p', q')) && p * q' == p' * q)"), t534))
}

///|
/// 100/constructible.ml:526
fn step_30() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// RATIONAL_LOWEST
fn step_31() -> Unit raise {
  let t543 = @tactics.conv_tac(@calc_rat.real_field)
  let t542 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t541 = @simp.simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t540 = @tactics.undisch_tac(@term_syntax.parse_term("!((q : Num) == 0)"))
  let t539 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), @tactics.gen_tac))
  let t538 = @simp.asm_rewrite_tac(@list.List([]))
  let t536 = @term_syntax.parse_term("(q : Num)")
  let t537 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Num)"), t536]), thm_store.get("RATIONAL_LOWEST_LEMMA")))
  let t535 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t544 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@floor.thm("RATIONAL_ALT")]))), @tactics.eq_tac), t535), @tactics.strip_tac), t537), t538), t539), t540), t541), t542), t543)
  thm_store.set("RATIONAL_LOWEST", @tactics.prove(@term_syntax.parse_term("∀ x : Real, rational(x) == (∃ p : Num, ∃ q : Num, !(q == 0) && coprime((p, q)) && abs(x) == real_of_num(p) / real_of_num(q))"), t544))
}

///|
/// RATIONAL_ROOT_INTEGER
fn step_32() -> Unit raise {
  let t616 = @meson.meson_tac(@list.List([@int.thm("divides"), @prime.thm("DIVIDES_REFL")]))
  let t615 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_1"), @calc_int.thm("REAL_ABS_NUM"), @realax.thm("REAL_OF_NUM_EQ"), @equal.gsym(@theorems.thm("EXISTS_REFL"))]))
  let t614 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Num) == 1"))
  let t610 = @term_syntax.parse_term("(q : Num)")
  let t613 = @tactics.disch_then(fn(x612 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s608 = @tactics.mp_tac(x607)
      fn(x609 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s608(x609)
      }
    })(((x611 : @kernel.Thm) => @bool.spec(t610, x611))(x612))
  })
  let t606 = @simp.rewrite_tac(@list.List([@int.thm("coprime")]))
  let t603 = @drule.match_mp(@prime.thm("COPRIME_EXP"))
  let t600 = @term_syntax.parse_term("3")
  let t605 = @tactics.disch_then(fn(x604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x602 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x597 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s598 = @tactics.mp_tac(x597)
        fn(x599 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s598(x599)
        }
      })(((x601 : @kernel.Thm) => @bool.spec(t600, x601))(x602))
    })(t603(x604))
  })
  let t594 = @simp.gen_rewrite_rule(fn(x593 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x593
  }, @list.List([@prime.thm("COPRIME_SYM")]))
  let t596 = @tactics.first_assum(fn(x595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x590 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s591 = @tactics.mp_tac(x590)
      fn(x592 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s591(x592)
      }
    })(t594(x595))
  })
  let t589 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_OF_NUM_POW"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t588 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POW"), @calc_int.thm("REAL_ABS_NUM"), @realax.thm("REAL_OF_NUM_MUL")]))
  let t587 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @calc_int.thm("REAL_ABS_NEG")]))
  let t583 = @term_syntax.parse_term("real_abs")
  let t586 = @tactics.disch_then(fn(x585 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x580 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s581 = @tactics.mp_tac(x580)
      fn(x582 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s581(x582)
      }
    })(((x584 : @kernel.Thm) => @equal.ap_term(t583, x584))(x585))
  })
  let t577 = @term_syntax.parse_term("(i : Num)")
  let t579 = @tactics.disch_then((x578 : @kernel.Thm) => @tactics.x_choose_tac(t577, x578))
  let t576 = @simp.rewrite_tac(@list.List([@int.thm("integer")]))
  let t565 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((q : Real) == real_of_num(0)) → (pow((p : Real) / q, 3) + ((a : Real) * pow(p / q, 2) + ((b : Real) * (p / q) + (c : Real))) == real_of_num(0)) == (pow(p, 3) == q * -(a * pow(p, 2) + (b * (p * q) + c * pow(q, 2)))) && (pow(-(p / q), 3) + (a * pow(-(p / q), 2) + (b * -(p / q) + c)) == real_of_num(0)) == (pow(p, 3) == q * (a * pow(p, 2) - b * (p * q) + c * pow(q, 2)))"))]))
  let t564 = @tactics.first_x_assum(fn(x563 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x556 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s557 = @tactics.mp_tac(x556)
      fn(x558 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s557(x558)
      }
    })(((x562 : @kernel.Thm) => @lib.check(fn(x561 : @kernel.Thm) -> Bool {
      (fn(x559 : @kernel.Term) -> Bool {
        @basics.is_eq(x559)
      })((fn(x560 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x560)
      })(x561))
    }, x562))(x563))
  })
  let t555 = @tactics.disch_then(@tactics.disj_cases_then(fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s553 = @tactics.subst_all_tac(x552)
    fn(x554 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s553(x554)
    }
  }))
  let t549 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == (a : Real) → x == a || x == -a")))
  let t551 = @tactics.first_x_assum(fn(x550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s547 = @tactics.mp_tac(x546)
      fn(x548 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s547(x548)
      }
    })(t549(x550))
  })
  let t545 = @tactics.repeat_tac(@tactics.strip_tac)
  let t617 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RATIONAL_LOWEST"), @equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))])), t545), t551), t555), t564), t565), fn(x575 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x566 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x566
      let t573 = @simp.asm_rewrite_tac(@list.List([@floor.thm("INTEGER_CLOSED")]))
      let t572 = @tactics.repeat_tac(@tactics.conj_tac)
      let t574 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.map_first(@tactics.match_mp_tac, @lib.tl(@bool.conjuncts_rule(@floor.thm("INTEGER_CLOSED")))), t572)), t573), @tactics.all_tac])
      let t568 = @kernel.rand(@kernel.rand(@equal.lhand(w)))
      @tactics.thenl(@tactics.subgoal_then(@kernel.mk_comb(@term_syntax.parse_term("integer"), t568), fn(x569 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s570 = @tactics.mp_tac(x569)
        fn(x571 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s570(x571)
        }
      }), t574)
    })(x575)(x575)
  }), t576), t579), t586), t587), t588), t589), t596), t605), t606), t613), t614), t615), t616)
  thm_store.set("RATIONAL_ROOT_INTEGER", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ x : Real, integer(a) && integer(b) && integer(c) && rational(x) && pow(x, 3) + (a * pow(x, 2) + (b * x + c)) == real_of_num(0) → integer(x)"), t617))
}

///|
/// CUBIC_ROOT_INTEGER
fn step_33() -> Unit raise {
  let t622 = @meson.asm_meson_tac(@list.List([thm_store.get("RATIONAL_ROOT_INTEGER")]))
  let t621 = @simp.asm_simp_tac(@list.List([@floor.thm("RATIONAL_INTEGER")]))
  let t618 = @term_syntax.parse_term("(c : Real)")
  let t619 = @term_syntax.parse_term("(b : Real)")
  let t620 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t619, t618]), thm_store.get("CUBIC_ROOT_RATIONAL")))
  let t623 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t620), t621), t622)
  thm_store.set("CUBIC_ROOT_INTEGER", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, integer(a) && integer(b) && integer(c) && (∃ x : Real, radical(x) && pow(x, 3) + (a * pow(x, 2) + (b * x + c)) == real_of_num(0)) → (∃ x : Real, integer(x) && pow(x, 3) + (a * pow(x, 2) + (b * x + c)) == real_of_num(0))"), t623))
}

///|
/// length
fn step_34() -> Unit raise {
  thm_store.set("length", @pair.new_definition(@term_syntax.parse_term("(length : ((Cart[Real, 2], Cart[Real, 2])) -> Real)(((a : Cart[Real, 2]), (b : Cart[Real, 2]))) == norm(b - a)")))
}

///|
/// parallel
fn step_35() -> Unit raise {
  thm_store.set("parallel", @pair.new_definition(@term_syntax.parse_term("(parallel : ((Cart[Real, 2], Cart[Real, 2]), (Cart[Real, 2], Cart[Real, 2])) -> Bool)(((a : Cart[Real, 2]), (b : Cart[Real, 2])), ((c : Cart[Real, 2]), (d : Cart[Real, 2]))) == ((op_dollar(a, 1) - op_dollar(b, 1)) * (op_dollar(c, 2) - op_dollar(d, 2)) == (op_dollar(a, 2) - op_dollar(b, 2)) * (op_dollar(c, 1) - op_dollar(d, 1)))")))
}

///|
/// collinear3
fn step_36() -> Unit raise {
  thm_store.set("collinear3", @pair.new_definition(@term_syntax.parse_term("(collinear3 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]) -> Bool)((a : Cart[Real, 2]), (b : Cart[Real, 2]), (c : Cart[Real, 2])) == parallel((a, b), (a, c))")))
}

///|
/// is_intersection
fn step_37() -> Unit raise {
  thm_store.set("is_intersection", @pair.new_definition(@term_syntax.parse_term("(is_intersection : (Cart[Real, 2], (Cart[Real, 2], Cart[Real, 2]), (Cart[Real, 2], Cart[Real, 2])) -> Bool)((p : Cart[Real, 2]), ((a : Cart[Real, 2]), (b : Cart[Real, 2])), ((c : Cart[Real, 2]), (d : Cart[Real, 2]))) == (collinear3(a, p, b) && collinear3(c, p, d))")))
}

///|
/// on_circle
fn step_38() -> Unit raise {
  thm_store.set("on_circle", @pair.new_definition(@term_syntax.parse_term("(on_circle : (Cart[Real, 2], (Cart[Real, 2], Cart[Real, 2])) -> Bool)((x : Cart[Real, 2]), ((centre : Cart[Real, 2]), (pt : Cart[Real, 2]))) == (length((centre, x)) == length((centre, pt)))")))
}

///|
/// SQRT_CASES_LEMMA
fn step_39() -> Unit raise {
  let t634 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), @calc_int.thm("REAL_POW_NEG"), @calc_num.thm("ARITH")]))
  let t632 = @bool.gen_all(@real.thm("POW_2_SQRT"))
  let t633 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-(y : Real)"), t632))
  let t630 = @bool.gen_all(@real.thm("POW_2_SQRT"))
  let t631 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : Real)"), t630))
  let t629 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @realarith.thm("REAL_LE_SQUARE")]))
  let t628 = @tactics.disch_then(fn(x627 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s625 = @tactics.subst1_tac(x624)
      fn(x626 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s625(x626)
      }
    })(@equal.sym(x627))
  })
  let t635 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t628), t629), t631), t633), t634), @calc_rat.real_arith_tac)
  thm_store.set("SQRT_CASES_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, pow(y, 2) == x → real_of_num(0) <= x && (sqrt(x) == y || sqrt(x) == -y)"), t635))
}

///|
/// RADICAL_LINEAR_EQUATION
fn step_40() -> Unit raise {
  let t643 = @tactics.conv_tac(@calc_rat.real_field)
  let t642 = @tactics.repeat_tac(@tactics.pop_assum(fn(x639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s640 = @tactics.mp_tac(x639)
    fn(x641 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s640(x641)
    }
  }))
  let t638 = @tactics.subgoal_then(@term_syntax.parse_term("!((a : Real) == real_of_num(0)) && (x : Real) == -(b : Real) / a"), fn(x636 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x636
    @simp.asm_simp_tac(@list.List([th, thm_store.get("RADICAL_RULES")]))
  })
  let t644 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t638), t642), t643)
  thm_store.set("RADICAL_LINEAR_EQUATION", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, radical(a) && radical(b) && !(a == real_of_num(0) && b == real_of_num(0)) && a * x + b == real_of_num(0) → radical(x)"), t644))
}

///|
/// RADICAL_SIMULTANEOUS_LINEAR_EQUATION
fn step_41() -> Unit raise {
  let t650 = @simp.asm_simp_tac(@list.List([thm_store.get("RADICAL_RULES")]))
  let t649 = @tactics.conv_tac(@calc_rat.real_field)
  let t651 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x646 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s647 = @tactics.mp_tac(x646)
    fn(x648 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s647(x648)
    }
  })), t649), t650])
  let t645 = @tactics.subgoal_then(@term_syntax.parse_term("!((a : Real) * (e : Real) - (b : Real) * (d : Real) == real_of_num(0)) && (x : Real) == (e * (c : Real) - b * (f : Real)) / (a * e - b * d) && (y : Real) == (a * f - d * c) / (a * e - b * d)"), @tactics.strip_assume_tac)
  let t652 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t645), t651)
  thm_store.set("RADICAL_SIMULTANEOUS_LINEAR_EQUATION", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ d : Real, ∀ e : Real, ∀ f : Real, ∀ x : Real, radical(a) && radical(b) && radical(c) && radical(d) && radical(e) && radical(f) && !(a * e == b * d && a * f == c * d && e * c == b * f) && a * x + b * (y : Real) == c && d * x + e * y == f → radical(x) && radical(y)"), t652))
}

///|
/// RADICAL_QUADRATIC_EQUATION
fn step_42() -> Unit raise {
  let t674 = @simp.asm_rewrite_tac(@list.List([]))
  let t673 = @simp.asm_rewrite_tac(@list.List([]))
  let t672 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) + sqrt(pow(b, 2) - real_of_num(4) * ((a : Real) * (c : Real)))"))
  let t675 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.strip_tac, @list.List([@tactics.exists_tac(@term_syntax.parse_term("(b : Real) - sqrt(pow(b, 2) - real_of_num(4) * ((a : Real) * (c : Real)))")), t672])), t673), radical_tac), t674)
  let t671 = @tactics.conv_tac(@calc_rat.real_ring)
  let t670 = @tactics.first_x_assum(fn(x669 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x666 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s667 = @tactics.mp_tac(x666)
      fn(x668 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s667(x668)
      }
    })(@equal.sym(x669))
  })
  let t665 = @tactics.match_mp_tac(thm_store.get("SQRT_CASES_LEMMA"))
  let t664 = @simp.rewrite_tac(@list.List([@real.thm("REAL_EQ_NEG2")]))
  let t676 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_sub"), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + ((b : Real) + (c : Real)) == real_of_num(0)) == (c == -(a + b))"))])), t664), t665), t670), t671), t675])
  let t663 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= pow((b : Real), 2) - real_of_num(4) * ((a : Real) * (c : Real)) && (real_of_num(2) * a * (x : Real) + (b - sqrt(pow(b, 2) - real_of_num(4) * (a * c))) == real_of_num(0) || real_of_num(2) * a * x + (b + sqrt(pow(b, 2) - real_of_num(4) * (a * c))) == real_of_num(0))"), fn(x660 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s661 = @tactics.mp_tac(x660)
    fn(x662 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s661(x662)
    }
  })
  let t659 = @simp.asm_simp_tac(@list.List([thm_store.get("RADICAL_RULES"), @realarith.thm("REAL_ENTIRE"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t658 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * (a : Real)"))
  let t657 = @tactics.match_mp_tac(thm_store.get("RADICAL_LINEAR_EQUATION"))
  let t655 = @meson.meson_tac(@list.List([thm_store.get("RADICAL_LINEAR_EQUATION")]))
  let t656 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_ADD_LID")])), t655), @tactics.all_tac])
  let t654 = @simp.asm_rewrite_tac(@list.List([]))
  let t653 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) == real_of_num(0)"))
  let t677 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t653), t654), t656), @tactics.strip_tac), t657), t658), t659), t663), t676)
  thm_store.set("RADICAL_QUADRATIC_EQUATION", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ x : Real, radical(a) && radical(b) && radical(c) && a * pow(x, 2) + (b * x + c) == real_of_num(0) && !(a == real_of_num(0) && b == real_of_num(0) && c == real_of_num(0)) → radical(x)"), t677))
}

///|
/// RADICAL_SIMULTANEOUS_LINEAR_QUADRATIC
fn step_43() -> Unit raise {
  let t694 = @tactics.conv_tac(@calc_rat.real_ring)
  let t693 = @tactics.repeat_tac(@tactics.pop_assum(fn(x690 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s691 = @tactics.mp_tac(x690)
    fn(x692 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s691(x692)
    }
  }))
  let t689 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SOS_EQ_0")]))
  let t687 = @tactics.conv_tac(@calc_rat.real_ring)
  let t688 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x684 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s685 = @tactics.mp_tac(x684)
    fn(x686 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s685(x686)
    }
  })), t687), @tactics.all_tac])
  let t695 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.replicate_tac(3, @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(radical_tac, @simp.asm_rewrite_tac(@list.List([]))), @tactics.all_tac]))), @tactics.conj_tac), t688), t689), t693), t694)
  let t681 = @tactics.exists_tac(@term_syntax.parse_term("pow((a : Real), 2) * pow((d : Real), 2) + (pow((b : Real), 2) * pow(d, 2) + (pow((f : Real), 2) - (c : Real) * pow(d, 2) - real_of_num(2) * (a * (d * f))))"))
  let t682 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * ((a : Real) * ((d : Real) * (e : Real))) - real_of_num(2) * ((b : Real) * pow(d, 2)) - real_of_num(2) * ((f : Real) * e)")), t681)
  let t680 = @tactics.exists_tac(@term_syntax.parse_term("pow((b : Real), 2) * pow((e : Real), 2) + (pow((a : Real), 2) * pow(e, 2) + (pow((f : Real), 2) - (c : Real) * pow(e, 2) - real_of_num(2) * (b * (e * f))))"))
  let t683 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * ((b : Real) * ((d : Real) * (e : Real))) - real_of_num(2) * ((a : Real) * pow(e, 2)) - real_of_num(2) * (d * (f : Real))")), t680), t682])
  let t679 = @tactics.disch_then(@tactics.match_mp_tac)
  let t678 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pow((d : Real), 2) + pow((e : Real), 2)"), thm_store.get("RADICAL_QUADRATIC_EQUATION")))
  let t696 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t678), t679), t683), t695)
  thm_store.set("RADICAL_SIMULTANEOUS_LINEAR_QUADRATIC", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ d : Real, ∀ e : Real, ∀ f : Real, ∀ x : Real, radical(a) && radical(b) && radical(c) && radical(d) && radical(e) && radical(f) && !(d == real_of_num(0) && e == real_of_num(0) && f == real_of_num(0)) && pow(x - a, 2) + pow((y : Real) - b, 2) == c && d * x + e * y == f → radical(x) && radical(y)"), t696))
}

///|
/// RADICAL_SIMULTANEOUS_QUADRATIC_QUADRATIC
fn step_44() -> Unit raise {
  let t713 = @tactics.conv_tac(@calc_rat.real_ring)
  let t712 = @tactics.repeat_tac(@tactics.pop_assum(fn(x709 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s710 = @tactics.mp_tac(x709)
    fn(x711 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s710(x711)
    }
  }))
  let t708 = @tactics.replicate_tac(3, @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(radical_tac, @simp.asm_rewrite_tac(@list.List([]))), @tactics.all_tac])))
  let t707 = @simp.asm_rewrite_tac(@list.List([]))
  let t701 = @term_syntax.parse_term("pow((d : Real), 2) - pow((a : Real), 2) + (pow((e : Real), 2) - pow((b : Real), 2) + ((c : Real) - (f : Real)))")
  let t702 = @term_syntax.parse_term("real_of_num(2) * ((e : Real) - (b : Real))")
  let t703 = @term_syntax.parse_term("real_of_num(2) * ((d : Real) - (a : Real))")
  let t704 = @term_syntax.parse_term("(c : Real)")
  let t705 = @term_syntax.parse_term("(b : Real)")
  let t706 = @tactics.map_every(fn(x698 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s699 = @tactics.exists_tac(x698)
    fn(x700 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s699(x700)
    }
  }, @list.List([@term_syntax.parse_term("(a : Real)"), t705, t704, t703, t702, t701]))
  let t697 = @tactics.match_mp_tac(thm_store.get("RADICAL_SIMULTANEOUS_LINEAR_QUADRATIC"))
  let t714 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t697), t706), t707), t708), t712), t713)
  thm_store.set("RADICAL_SIMULTANEOUS_QUADRATIC_QUADRATIC", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ d : Real, ∀ e : Real, ∀ f : Real, ∀ x : Real, radical(a) && radical(b) && radical(c) && radical(d) && radical(e) && radical(f) && !(a == d && b == e && c == f) && pow(x - a, 2) + pow((y : Real) - b, 2) == c && pow(x - d, 2) + pow(y - e, 2) == f → radical(x) && radical(y)"), t714))
}

///|
/// constructible_RULES, constructible_INDUCT, constructible_CASES
fn step_45() -> Unit raise {
  let (constructible_rules, constructible_induct, constructible_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ x : Cart[Real, 2], rational(op_dollar(x, 1)) && rational(op_dollar(x, 2)) → (constructible : (Cart[Real, 2]) -> Bool)(x)) && (∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ d : Cart[Real, 2], ∀ x : Cart[Real, 2], constructible(a) && constructible(b) && constructible(c) && constructible(d) && !parallel((a, b), (c, d)) && is_intersection(x, (a, b), (c, d)) → constructible(x)) && (∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ d : Cart[Real, 2], ∀ e : Cart[Real, 2], ∀ x : Cart[Real, 2], constructible(a) && constructible(b) && constructible(c) && constructible(d) && constructible(e) && !(a == b) && collinear3(a, x, b) && length((c, x)) == length((d, e)) → constructible(x)) && (∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ d : Cart[Real, 2], ∀ e : Cart[Real, 2], ∀ f : Cart[Real, 2], ∀ x : Cart[Real, 2], constructible(a) && constructible(b) && constructible(c) && constructible(d) && constructible(e) && constructible(f) && !(a == d && length((b, c)) == length((e, f))) && length((a, x)) == length((b, c)) && length((d, x)) == length((e, f)) → constructible(x))"))
  thm_store.set("constructible_RULES", constructible_rules)
  thm_store.set("constructible_INDUCT", constructible_induct)
  thm_store.set("constructible_CASES", constructible_cases)
}

///|
/// RADICAL_LINE_LINE_INTERSECTION
fn step_46() -> Unit raise {
  let t731 = @tactics.conv_tac(@calc_rat.real_ring)
  let t730 = @tactics.repeat_tac(@tactics.pop_assum(fn(x727 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s728 = @tactics.mp_tac(x727)
    fn(x729 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s728(x729)
    }
  }))
  let t726 = @tactics.replicate_tac(6, @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(radical_tac, @simp.asm_rewrite_tac(@list.List([]))), @tactics.all_tac])))
  let t720 = @term_syntax.parse_term("op_dollar((c : Cart[Real, 2]), 2) * (op_dollar(c, 1) - op_dollar((d : Cart[Real, 2]), 1)) - op_dollar(c, 1) * (op_dollar(c, 2) - op_dollar(d, 2))")
  let t721 = @term_syntax.parse_term("op_dollar((c : Cart[Real, 2]), 1) - op_dollar((d : Cart[Real, 2]), 1)")
  let t722 = @term_syntax.parse_term("op_dollar((d : Cart[Real, 2]), 2) - op_dollar((c : Cart[Real, 2]), 2)")
  let t723 = @term_syntax.parse_term("op_dollar((a : Cart[Real, 2]), 2) * (op_dollar(a, 1) - op_dollar((b : Cart[Real, 2]), 1)) - op_dollar(a, 1) * (op_dollar(a, 2) - op_dollar(b, 2))")
  let t724 = @term_syntax.parse_term("op_dollar((a : Cart[Real, 2]), 1) - op_dollar((b : Cart[Real, 2]), 1)")
  let t725 = @tactics.map_every(fn(x717 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s718 = @tactics.exists_tac(x717)
    fn(x719 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s718(x719)
    }
  }, @list.List([@term_syntax.parse_term("op_dollar((b : Cart[Real, 2]), 2) - op_dollar((a : Cart[Real, 2]), 2)"), t724, t723, t722, t721, t720]))
  let t716 = @tactics.match_mp_tac(thm_store.get("RADICAL_SIMULTANEOUS_LINEAR_EQUATION"))
  let t715 = @simp.rewrite_tac(@list.List([thm_store.get("parallel"), thm_store.get("collinear3"), thm_store.get("is_intersection")]))
  let t732 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t715), @tactics.strip_tac), t716), t725), t726), t730), t731)
  thm_store.set("RADICAL_LINE_LINE_INTERSECTION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ d : Cart[Real, 2], ∀ x : Cart[Real, 2], radical(op_dollar(a, 1)) && radical(op_dollar(a, 2)) && radical(op_dollar(b, 1)) && radical(op_dollar(b, 2)) && radical(op_dollar(c, 1)) && radical(op_dollar(c, 2)) && radical(op_dollar(d, 1)) && radical(op_dollar(d, 2)) && !parallel((a, b), (c, d)) && is_intersection(x, (a, b), (c, d)) → radical(op_dollar(x, 1)) && radical(op_dollar(x, 2))"), t732))
}

///|
/// RADICAL_LINE_CIRCLE_INTERSECTION
fn step_47() -> Unit raise {
  let t750 = @tactics.conv_tac(@calc_rat.real_ring)
  let t749 = @tactics.repeat_tac(@tactics.pop_assum(fn(x746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s747 = @tactics.mp_tac(x746)
    fn(x748 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s747(x748)
    }
  }))
  let t745 = @tactics.replicate_tac(6, @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(radical_tac, @simp.asm_rewrite_tac(@list.List([]))), @tactics.all_tac])))
  let t739 = @term_syntax.parse_term("op_dollar((a : Cart[Real, 2]), 2) * (op_dollar(a, 1) - op_dollar((b : Cart[Real, 2]), 1)) - op_dollar(a, 1) * (op_dollar(a, 2) - op_dollar(b, 2))")
  let t740 = @term_syntax.parse_term("op_dollar((a : Cart[Real, 2]), 1) - op_dollar((b : Cart[Real, 2]), 1)")
  let t741 = @term_syntax.parse_term("op_dollar((b : Cart[Real, 2]), 2) - op_dollar((a : Cart[Real, 2]), 2)")
  let t742 = @term_syntax.parse_term("pow(op_dollar((e : Cart[Real, 2]), 1) - op_dollar((d : Cart[Real, 2]), 1), 2) + pow(op_dollar(e, 2) - op_dollar(d, 2), 2)")
  let t743 = @term_syntax.parse_term("op_dollar((c : Cart[Real, 2]), 2)")
  let t744 = @tactics.map_every(fn(x736 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s737 = @tactics.exists_tac(x736)
    fn(x738 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s737(x738)
    }
  }, @list.List([@term_syntax.parse_term("op_dollar((c : Cart[Real, 2]), 1)"), t743, t742, t741, t740, t739]))
  let t735 = @tactics.match_mp_tac(thm_store.get("RADICAL_SIMULTANEOUS_LINEAR_QUADRATIC"))
  let t734 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("dot"), @vectors.thm("SUM_2"), @cart.thm("DIMINDEX_2"), @vectors.thm("VECTOR_SUB_COMPONENT"), @equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t733 = @simp.rewrite_tac(@list.List([thm_store.get("length"), @vectors.thm("NORM_EQ"), thm_store.get("collinear3"), thm_store.get("parallel")]))
  let t751 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t733), t734), @tactics.strip_tac), t735), t744), t745), t749), t750)
  thm_store.set("RADICAL_LINE_CIRCLE_INTERSECTION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ d : Cart[Real, 2], ∀ e : Cart[Real, 2], ∀ x : Cart[Real, 2], radical(op_dollar(a, 1)) && radical(op_dollar(a, 2)) && radical(op_dollar(b, 1)) && radical(op_dollar(b, 2)) && radical(op_dollar(c, 1)) && radical(op_dollar(c, 2)) && radical(op_dollar(d, 1)) && radical(op_dollar(d, 2)) && radical(op_dollar(e, 1)) && radical(op_dollar(e, 2)) && !(a == b) && collinear3(a, x, b) && length((c, x)) == length((d, e)) → radical(op_dollar(x, 1)) && radical(op_dollar(x, 2))"), t751))
}

///|
/// RADICAL_CIRCLE_CIRCLE_INTERSECTION
fn step_48() -> Unit raise {
  let t769 = @tactics.conv_tac(@calc_rat.real_ring)
  let t768 = @tactics.repeat_tac(@tactics.pop_assum(fn(x765 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s766 = @tactics.mp_tac(x765)
    fn(x767 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s766(x767)
    }
  }))
  let t764 = @tactics.replicate_tac(6, @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(radical_tac, @simp.asm_rewrite_tac(@list.List([]))), @tactics.all_tac])))
  let t758 = @term_syntax.parse_term("pow(op_dollar((f : Cart[Real, 2]), 1) - op_dollar((e : Cart[Real, 2]), 1), 2) + pow(op_dollar(f, 2) - op_dollar(e, 2), 2)")
  let t759 = @term_syntax.parse_term("op_dollar((d : Cart[Real, 2]), 2)")
  let t760 = @term_syntax.parse_term("op_dollar((d : Cart[Real, 2]), 1)")
  let t761 = @term_syntax.parse_term("pow(op_dollar((c : Cart[Real, 2]), 1) - op_dollar((b : Cart[Real, 2]), 1), 2) + pow(op_dollar(c, 2) - op_dollar(b, 2), 2)")
  let t762 = @term_syntax.parse_term("op_dollar((a : Cart[Real, 2]), 2)")
  let t763 = @tactics.map_every(fn(x755 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s756 = @tactics.exists_tac(x755)
    fn(x757 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s756(x757)
    }
  }, @list.List([@term_syntax.parse_term("op_dollar((a : Cart[Real, 2]), 1)"), t762, t761, t760, t759, t758]))
  let t754 = @tactics.match_mp_tac(thm_store.get("RADICAL_SIMULTANEOUS_QUADRATIC_QUADRATIC"))
  let t753 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("dot"), @vectors.thm("SUM_2"), @cart.thm("DIMINDEX_2"), @vectors.thm("VECTOR_SUB_COMPONENT"), @equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t752 = @simp.rewrite_tac(@list.List([thm_store.get("length"), @vectors.thm("NORM_EQ"), thm_store.get("collinear3"), thm_store.get("parallel")]))
  let t770 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t752), t753), @tactics.strip_tac), t754), t763), t764), t768), t769)
  thm_store.set("RADICAL_CIRCLE_CIRCLE_INTERSECTION", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ d : Cart[Real, 2], ∀ e : Cart[Real, 2], ∀ f : Cart[Real, 2], ∀ x : Cart[Real, 2], radical(op_dollar(a, 1)) && radical(op_dollar(a, 2)) && radical(op_dollar(b, 1)) && radical(op_dollar(b, 2)) && radical(op_dollar(c, 1)) && radical(op_dollar(c, 2)) && radical(op_dollar(d, 1)) && radical(op_dollar(d, 2)) && radical(op_dollar(e, 1)) && radical(op_dollar(e, 2)) && radical(op_dollar(f, 1)) && radical(op_dollar(f, 2)) && length((a, x)) == length((b, c)) && length((d, x)) == length((e, f)) && !(a == d && length((b, c)) == length((e, f))) → radical(op_dollar(x, 1)) && radical(op_dollar(x, 2))"), t770))
}

///|
/// CONSTRUCTIBLE_RADICAL
fn step_49() -> Unit raise {
  let t775 = @meson.asm_meson_tac(@list.List([]))
  let t776 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RADICAL_CIRCLE_CIRCLE_INTERSECTION")), t775)
  let t774 = @meson.asm_meson_tac(@list.List([]))
  let t777 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RADICAL_LINE_CIRCLE_INTERSECTION")), t774)
  let t773 = @meson.asm_meson_tac(@list.List([]))
  let t778 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RADICAL_LINE_LINE_INTERSECTION")), t773)
  let t779 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("RADICAL_RULES")])), t778, t777, t776])
  let t772 = @tactics.repeat_tac(@tactics.gen_tac)
  let t771 = @tactics.repeat_tac(@tactics.conj_tac)
  let t780 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("constructible_INDUCT")), t771), t772), @tactics.strip_tac), t779)
  thm_store.set("CONSTRUCTIBLE_RADICAL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], constructible(x) → radical(op_dollar(x, 1)) && radical(op_dollar(x, 2))"), t780))
}

///|
/// DOUBLE_THE_CUBE_ALGEBRA
fn step_50() -> Unit raise {
  let t806 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("3")), @arith.thm("EXP_MONO_LE"), @nums.thm("NOT_SUC")]))
  let t805 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("EXP((n : Num), 3) <= EXP(1, 3) || EXP(2, 3) <= EXP(n, 3) → !(EXP(n, 3) == 2)")))
  let t804 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @calc_int.thm("REAL_OF_NUM_POW"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t800 = @simp.rewrite_rule(@list.List([@int.thm("integer")]))
  let t801 = @tactics.choose_then(fn(x797 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s798 = @tactics.subst1_tac(x797)
    fn(x799 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s798(x799)
    }
  })
  let t803 = @tactics.first_x_assum(fn(x802 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t801(t800(x802))
  })
  let t796 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POW")]))
  let t792 = @term_syntax.parse_term("real_abs")
  let t795 = @tactics.first_x_assum(fn(x794 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x789 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s790 = @tactics.mp_tac(x789)
      fn(x791 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s790(x791)
      }
    })(((x793 : @kernel.Thm) => @equal.ap_term(t792, x793))(x794))
  })
  let t788 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t786 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t785 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_sub")), @realarith.thm("REAL_SUB_0")]))
  let t784 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_ADD_LID")]))
  let t783 = @simp.simp_tac(@list.List([@floor.thm("INTEGER_CLOSED"), @class.thm("NOT_IMP")]))
  let t781 = @term_syntax.parse_term("-real_of_num(2)")
  let t782 = @term_syntax.parse_term("real_of_num(0)")
  let t807 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num(0)"), t782, t781]), thm_store.get("CUBIC_ROOT_INTEGER")))), t783), t784), t785), @tactics.conj_tac), t786), t788), @tactics.strip_tac), t795), t796), t803), t804), t805), t806), @int.arith_tac)
  thm_store.set("DOUBLE_THE_CUBE_ALGEBRA", @tactics.prove(@term_syntax.parse_term("!(∃ x : Real, radical(x) && pow(x, 3) == real_of_num(2))"), t807))
}

///|
/// DOUBLE_THE_CUBE
fn step_51() -> Unit raise {
  let t815 = @meson.asm_meson_tac(@list.List([thm_store.get("DOUBLE_THE_CUBE_ALGEBRA")]))
  let t814 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_2"), thm_store.get("RADICAL_RULES")]))
  let t811 = @drule.match_mp(thm_store.get("CONSTRUCTIBLE_RADICAL"))
  let t813 = @tactics.disch_then(fn(x812 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x808 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s809 = @tactics.mp_tac(x808)
      fn(x810 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s809(x810)
      }
    })(t811(x812))
  })
  let t816 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t813), t814), t815)
  thm_store.set("DOUBLE_THE_CUBE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, pow(x, 3) == real_of_num(2) → !constructible(vector([x, real_of_num(0)]))"), t816))
}

///|
/// COS_TRIPLE
fn step_52() -> Unit raise {
  let t818 = @tactics.conv_tac(@calc_rat.real_ring)
  let t817 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @transcendentals.thm("SIN_CIRCLE")))
  let t819 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(3) * (x : Real) == x + (x + x)")), @transcendentals.thm("SIN_ADD"), @transcendentals.thm("COS_ADD")]))), t817), t818)
  thm_store.set("COS_TRIPLE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(real_of_num(3) * x) == real_of_num(4) * pow(cos(x), 3) - real_of_num(3) * cos(x)"), t819))
}

///|
/// COS_PI3
fn step_53() -> Unit raise {
  let t830 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t829 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pi / real_of_num(3)"), @transcendentals.thm("COS_POS_PI")))
  let t828 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x822 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s823 = @tactics.accept_tac(x822)
    fn(x824 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s823(x824)
    }
  }, fn(x825 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s826 = @tactics.mp_tac(x825)
    fn(x827 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s826(x827)
    }
  }))
  let t821 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("(-real_of_num(1) == real_of_num(4) * pow((c : Real), 3) - real_of_num(3) * c) == (c == real_of_num(1) / real_of_num(2) || c == -real_of_num(1))"))]))
  let t820 = @simp.simp_tac(@list.List([@real.thm("REAL_DIV_LMUL"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH"), @transcendentals.thm("COS_PI")]))
  let t831 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pi / real_of_num(3)"), thm_store.get("COS_TRIPLE"))), t820), t821), t828), t829), t830), @calc_rat.real_arith_tac)
  thm_store.set("COS_PI3", @tactics.prove(@term_syntax.parse_term("cos(pi / real_of_num(3)) == real_of_num(1) / real_of_num(2)"), t831))
}

///|
/// TRISECT_60_DEGREES_ALGEBRA
fn step_54() -> Unit raise {
  let t865 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @realax.thm("REAL_OF_NUM_MUL"), @calc_int.thm("REAL_OF_NUM_POW"), @calc_int.thm("REAL_ABS_NUM"), @realax.thm("REAL_OF_NUM_EQ"), @arith.thm("MULT_EQ_1")]))
  let t864 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow(real_of_num(2) + (m : Real), 2) - real_of_num(3) == pow(m, 2) + (real_of_num(4) * m + real_of_num(1))"))]))
  let t863 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t862 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t860 = @int.arith_rule(@term_syntax.parse_term("(n : Num) == 0 || n == 1 || n == 2 + (n - 2)"))
  let t861 = @tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x857 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s858 = @tactics.subst1_tac(x857)
    fn(x859 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s858(x859)
    }
  })(t860)
  let t853 = @simp.rewrite_rule(@list.List([@int.thm("integer")]))
  let t854 = @tactics.choose_then(fn(x850 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s851 = @tactics.subst1_tac(x850)
    fn(x852 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s851(x852)
    }
  })
  let t856 = @tactics.first_x_assum(fn(x855 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t854(t853(x855))
  })
  let t849 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW2_ABS"))]))
  let t848 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @calc_int.thm("REAL_ABS_NUM")]))
  let t844 = @term_syntax.parse_term("real_abs")
  let t847 = @tactics.first_x_assum(fn(x846 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x841 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s842 = @tactics.mp_tac(x841)
      fn(x843 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s842(x843)
      }
    })(((x845 : @kernel.Thm) => @equal.ap_term(t844, x845))(x846))
  })
  let t840 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t838 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(pow((x : Real), 3) - real_of_num(3) * x - real_of_num(1) == real_of_num(0)) == (x * (pow(x, 2) - real_of_num(3)) == real_of_num(1))"))]))
  let t837 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t836 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID"), @calc_int.thm("REAL_MUL_LNEG"), @equal.gsym(@realax.thm("real_sub"))]))
  let t835 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_ASSOC")]))
  let t834 = @simp.simp_tac(@list.List([@floor.thm("INTEGER_CLOSED"), @class.thm("NOT_IMP")]))
  let t832 = @term_syntax.parse_term("-real_of_num(1)")
  let t833 = @term_syntax.parse_term("-real_of_num(3)")
  let t866 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num(0)"), t833, t832]), thm_store.get("CUBIC_ROOT_INTEGER")))), t834), t835), t836), @tactics.conj_tac), t837), t838), t840), @tactics.strip_tac), t847), t848), t849), t856), t861), t862), t863), t864), t865), @int.arith_tac)
  thm_store.set("TRISECT_60_DEGREES_ALGEBRA", @tactics.prove(@term_syntax.parse_term("!(∃ x : Real, radical(x) && pow(x, 3) - real_of_num(3) * x - real_of_num(1) == real_of_num(0))"), t866))
}

///|
/// TRISECT_60_DEGREES
fn step_55() -> Unit raise {
  let t881 = @meson.asm_meson_tac(@list.List([thm_store.get("TRISECT_60_DEGREES_ALGEBRA"), thm_store.get("RADICAL_RULES")]))
  let t880 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) / real_of_num(2) == real_of_num(4) * pow((c : Real), 3) - real_of_num(3) * c) == (pow(real_of_num(2) * c, 3) - real_of_num(3) * (real_of_num(2) * c) - real_of_num(1) == real_of_num(0))"))]))
  let t879 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(3) * ((x : Real) / real_of_num(9)) == x / real_of_num(3)")), thm_store.get("COS_PI3")]))
  let t878 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pi / real_of_num(9)"), thm_store.get("COS_TRIPLE")))
  let t877 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_2")]))
  let t876 = @tactics.disch_then(fn(x875 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x872 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s873 = @tactics.mp_tac(x872)
      fn(x874 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s873(x874)
      }
    })(@bool.conjunct1(x875))
  })
  let t870 = @drule.match_mp(thm_store.get("CONSTRUCTIBLE_RADICAL"))
  let t882 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x871 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x867 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s868 = @tactics.mp_tac(x867)
      fn(x869 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s868(x869)
      }
    })(t870(x871))
  })), t876), t877), @tactics.disch_tac), t878), t879), t880), t881)
  thm_store.set("TRISECT_60_DEGREES", @tactics.prove(@term_syntax.parse_term("∀ y : Real, !constructible(vector([cos(pi / real_of_num(9)), y]))"), t882))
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
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
}
