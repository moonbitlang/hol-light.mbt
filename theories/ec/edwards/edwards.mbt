// Translated from upstream EC/edwards.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("EC/edwards")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// edwards_point
fn step_1() -> Unit raise {
  thm_store.set("edwards_point", @define.define_(@term_syntax.parse_term("(edwards_point : (Ring[A], (A, A)) -> Bool)((f : Ring[A]), ((x : A), (y : A))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)))")))
}

///|
/// edwards_curve
fn step_2() -> Unit raise {
  thm_store.set("edwards_curve", @define.define_(@term_syntax.parse_term("(edwards_curve : ((Ring[A], A, A), (A, A)) -> Bool)(((f : Ring[A]), (a : A), (d : A)), ((x : A), (y : A))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && ring_add(f, ring_mul(f, a, ring_pow(f, x, 2)), ring_pow(f, y, 2)) == ring_add(f, ring_1(f), ring_mul(f, d, ring_mul(f, ring_pow(f, x, 2), ring_pow(f, y, 2)))))")))
}

///|
/// edwards_nonsingular
fn step_3() -> Unit raise {
  thm_store.set("edwards_nonsingular", @define.define_(@term_syntax.parse_term("(edwards_nonsingular : ((Ring[A], A, A)) -> Bool)(((f : Ring[A]), (a : A), (d : A))) == ((∃ b : A, IN(b, ring_carrier(f)) && ring_pow(f, b, 2) == a) && (d == ring_0(f) || !(∃ c : A, IN(c, ring_carrier(f)) && ring_pow(f, c, 2) == d)))")))
}

///|
/// edwards_0
fn step_4() -> Unit raise {
  thm_store.set("edwards_0", @define.define_(@term_syntax.parse_term("(edwards_0 : ((Ring[A], A, A)) -> (A, A))(((f : Ring[A]), (a : A), (d : A))) == (ring_0(f), ring_1(f))")))
}

///|
/// edwards_neg
fn step_5() -> Unit raise {
  thm_store.set("edwards_neg", @define.define_(@term_syntax.parse_term("(edwards_neg : ((Ring[A], A, A), (A, A)) -> (A, A))(((f : Ring[A]), (a : A), (d : A)), ((x : A), (y : A))) == (ring_neg(f, x), y)")))
}

///|
/// edwards_add
fn step_6() -> Unit raise {
  thm_store.set("edwards_add", @define.define_(@term_syntax.parse_term("(edwards_add : ((Ring[A], A, A), (A, A), (A, A)) -> (A, A))(((f : Ring[A]), (a : A), (d : A)), ((x1 : A), (y1 : A)), ((x2 : A), (y2 : A))) == (ring_div(f, ring_add(f, ring_mul(f, x1, y2), ring_mul(f, y1, x2)), ring_add(f, ring_1(f), ring_mul(f, d, ring_mul(f, x1, ring_mul(f, y1, ring_mul(f, x2, y2)))))), ring_div(f, ring_sub(f, ring_mul(f, y1, y2), ring_mul(f, a, ring_mul(f, x1, x2))), ring_sub(f, ring_1(f), ring_mul(f, d, ring_mul(f, x1, ring_mul(f, y1, ring_mul(f, x2, y2)))))))")))
}

///|
/// edwards_group
fn step_7() -> Unit raise {
  thm_store.set("edwards_group", @define.define_(@term_syntax.parse_term("(edwards_group : ((Ring[A], A, A)) -> Group[(A, A)])(((f : Ring[A]), (a : A), (d : A))) == group((edwards_curve((f, a, d)), edwards_0((f, a, d)), edwards_neg((f, a, d)), edwards_add((f, a, d))))")))
}

///|
/// EDWARDS_NONSINGULAR_ALT
fn step_8() -> Unit raise {
  let t5 = @simp.asm_rewrite_tac(@list.List([]))
  let t4 = @list.List([@ringtheory.field_tac, @tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.ap_term_tac), @tactics.abs_tac)])
  let t3 = @simp.asm_rewrite_tac(@list.List([]))
  let t2 = @class.asm_cases_tac(@term_syntax.parse_term("(d : A) == ring_0((f : Ring[A]))"))
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_nonsingular")]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), @tactics.ap_term_tac), t2), t3), t4), @tactics.eq_tac), @tactics.strip_tac), t5), @ringtheory.field_tac)
  thm_store.set("EDWARDS_NONSINGULAR_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) → edwards_nonsingular((f, a, d)) == ((∃ b : A, IN(b, ring_carrier(f)) && ring_pow(f, b, 2) == a) && !(∃ c : A, IN(c, ring_carrier(f)) && !(c == ring_0(f)) && ring_pow(f, c, 2) == d))"), t6))
}

///|
/// FINITE_EDWARDS_CURVE
fn step_9() -> Unit raise {
  let t11 = @simp.simp_tac(@list.List([thm_store.get("edwards_curve"), @sets.thm("IN")]))
  let t10 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_curve"), @sets.thm("SUBSET"), @pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_PAIR_THM")]))
  let t9 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_PRODUCT")]))
  let t8 = @tactics.exists_tac(@term_syntax.parse_term("{((x : A), (y : A)) | IN(x, ring_carrier((f : Ring[A]))) && IN(y, ring_carrier(f))}"))
  let t7 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7), t8), t9), t10), t11)
  thm_store.set("FINITE_EDWARDS_CURVE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, field(f) && FINITE(ring_carrier(f)) → FINITE(edwards_curve((f, a, d)))"), t12))
}

///|
/// CARD_BOUND_EDWARDS_CURVE
fn step_10() -> Unit raise {
  let t47 = @simp.asm_simp_tac(@list.List([@ringtheory.thm("RING_INV")]))
  let t42 = @term_syntax.parse_term("ring_inv((f : Ring[A]), (x : A))")
  let t46 = @tactics.disch_then(fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x39 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s40 = @tactics.mp_tac(x39)
        fn(x41 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s40(x41)
        }
      })(((x43 : @kernel.Thm) => @bool.spec(t42, x43))(x44))
    })(@bool.conjunct2(x45))
  })
  let t38 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM"), @class.thm("RIGHT_OR_FORALL_THM")]))
  let t35 = @simp.gen_rewrite_rule(fn(x34 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x34
  }, @list.List([thm_store.get("edwards_nonsingular")]))
  let t37 = @tactics.first_x_assum(fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s32 = @tactics.mp_tac(x31)
      fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s32(x33)
      }
    })(t35(x36))
  })
  let t30 = @tactics.first_x_assum(fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x25 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s26 = @tactics.mp_tac(x25)
        fn(x27 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s26(x27)
        }
      })(@equal.sym(x28))
    })(@equal.sym(x29))
  })
  let t24 = @simp.asm_rewrite_tac(@list.List([]))
  let t23 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t22 = @simp.gen_rewrite_tac(fn(x19 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s20 = @equal.land_conv(x19)
    fn(x21 : @kernel.Term) -> @kernel.Thm raise {
      s20(x21)
    }
  }, @list.List([@sets.thm("IN")]))
  let t17 = @term_syntax.parse_term("(y : A)")
  let t18 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t17]))
  let t16 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_PAIR_THM")]))
  let t15 = @simp.asm_simp_tac(@list.List([@misc.thm("FINITE_QUADRATIC_CURVE"), @ringtheory.thm("FIELD_IMP_INTEGRAL_DOMAIN")]))
  let t14 = @tactics.exists_tac(@term_syntax.parse_term("{((x : A), (y : A)) | IN(x, ring_carrier((f : Ring[A]))) && IN(y, ring_carrier(f)) && ring_pow(f, y, 2) == ring_div(f, ring_sub(f, ring_1(f), ring_mul(f, (a : A), ring_pow(f, x, 2))), ring_sub(f, ring_1(f), ring_mul(f, (d : A), ring_pow(f, x, 2))))}"))
  let t13 = @tactics.match_mp_tac(@meson.meson(@list.List([@sets.thm("FINITE_SUBSET"), @sets.thm("CARD_SUBSET"), @arith.thm("LE_TRANS")]), @term_syntax.parse_term("∀ s : (_) -> Bool, SUBSET((t : (_) -> Bool), s) && FINITE(s) && CARD(s) <= (n : Num) → CARD(t) <= n")))
  let t48 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t13), t14), t15), t16), t18), t22), t23), @tactics.strip_tac), t24), t30), t37), t38), t46), t47), @ringtheory.field_tac)
  thm_store.set("CARD_BOUND_EDWARDS_CURVE", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, field(f) && FINITE(ring_carrier(f)) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) → CARD(edwards_curve((f, a, d))) <= 2 * CARD(ring_carrier(f))"), t48))
}

///|
/// EDWARDS_NONSINGULAR_DENOMINATORS
fn step_11() -> Unit raise {
  let t69 = @simp.asm_simp_tac(@list.List([@ringtheory.thm("RING_INV"), @ringtheory.thm("RING_MUL")]))
  let t68 = @tactics.exists_tac(@term_syntax.parse_term("ring_inv((f : Ring[A]), ring_mul(f, (e : A), ring_mul(f, (x1 : A), (x2 : A))))"))
  let t67 = @tactics.exists_tac(@term_syntax.parse_term("ring_inv((f : Ring[A]), ring_mul(f, (x1 : A), (y2 : A)))"))
  let t66 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("∀ a : _, ∀ b : _, (P : (_) -> Bool)(a) || P(b) → (∃ x : _, P(x))")))
  let t65 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s59 = @tactics.assume_tac(x58)
    fn(x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s59(x60)
    }
  }, fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s62 = @tactics.subst_all_tac(x61)
      fn(x63 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s62(x63)
      }
    })(@equal.sym(x64))
  }))
  let t57 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : A)"))
  let t56 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((p : Bool) && !(q : Bool)) == (p → q)")), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t55 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_NONSINGULAR_ALT")]))
  let t54 = @tactics.undisch_tac(@term_syntax.parse_term("edwards_nonsingular(((f : Ring[A]), (a : A), (d : A)))"))
  let t53 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x50 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s51 = @tactics.assume_tac(x50)
    fn(x52 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s51(x52)
    }
  }))
  let t49 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_curve"), @equal.gsym(@class.thm("DE_MORGAN_THM"))]))
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t49), t53), @tactics.disch_tac), t54), t55), t56), t57), t65), t66), t67), t68), t69), @ringtheory.field_tac)
  thm_store.set("EDWARDS_NONSINGULAR_DENOMINATORS", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x1 : A, ∀ y1 : A, ∀ x2 : A, ∀ y2 : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), (x1, y1)) && edwards_curve((f, a, d), (x2, y2)) → !(ring_add(f, ring_1(f), ring_mul(f, d, ring_mul(f, x1, ring_mul(f, y1, ring_mul(f, x2, y2))))) == ring_0(f)) && !(ring_sub(f, ring_1(f), ring_mul(f, d, ring_mul(f, x1, ring_mul(f, y1, ring_mul(f, x2, y2))))) == ring_0(f))"), t70))
}

///|
/// EDWARDS_NONSINGULAR_DENOMINATORS_POINTS
fn step_12() -> Unit raise {
  let t79 = @simp.gen_rewrite_rule((x78 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x75 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s76 = @equal.binder_conv(x75)
    fn(x77 : @kernel.Term) -> @kernel.Thm raise {
      s76(x77)
    }
  }, x78), @list.List([@pair.thm("FORALL_UNPAIR_THM")]))(thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS"))
  thm_store.set("EDWARDS_NONSINGULAR_DENOMINATORS_POINTS", @simp.gen_rewrite_rule((x74 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(4, fn(x71 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s72 = @equal.binder_conv(x71)
    fn(x73 : @kernel.Term) -> @kernel.Thm raise {
      s72(x73)
    }
  }, x74), @list.List([@pair.thm("FORALL_UNPAIR_THM")]))(t79))
}

///|
/// EDWARDS_CURVE_IMP_POINT
fn step_13() -> Unit raise {
  let t80 = @simp.simp_tac(@list.List([thm_store.get("edwards_curve"), thm_store.get("edwards_point")]))
  let t81 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM")])), t80)
  thm_store.set("EDWARDS_CURVE_IMP_POINT", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ d : _, ∀ p : (_, _), edwards_curve((f, a, d), p) → edwards_point(f, p)"), t81))
}

///|
/// EDWARDS_POINT_NEG
fn step_14() -> Unit raise {
  let t82 = @simp.simp_tac(@list.List([thm_store.get("edwards_neg"), thm_store.get("edwards_point"), @ringtheory.thm("RING_NEG")]))
  let t83 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM")])), t82)
  thm_store.set("EDWARDS_POINT_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), edwards_point(f, p) → edwards_point(f, edwards_neg((f, a, d), p))"), t83))
}

///|
/// EDWARDS_POINT_ADD
fn step_15() -> Unit raise {
  let t87 = @tactics.repeat_tac(@tactics.strip_tac)
  let t86 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_point")]))))
  let t85 = @tactics.repeat_tac(@tactics.strip_tac)
  let t84 = @simp.simp_tac(@list.List([thm_store.get("edwards_add"), thm_store.get("edwards_point"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  let t88 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM")])), t84), t85), t86), t87), @ringtheory.ring_carrier_tac)
  thm_store.set("EDWARDS_POINT_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), ∀ q : (A, A), IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_point(f, p) && edwards_point(f, q) → edwards_point(f, edwards_add((f, a, d), p, q))"), t88))
}

///|
/// EDWARDS_CURVE_0
fn step_16() -> Unit raise {
  let t90 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t89 = @tactics.repeat_tac(@tactics.strip_tac)
  let t91 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("edwards_curve"), thm_store.get("edwards_0")])), t89), t90), @ringtheory.ring_tac)
  thm_store.set("EDWARDS_CURVE_0", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) → edwards_curve((f, a, d), edwards_0((f, a, d)))"), t91))
}

///|
/// EDWARDS_CURVE_NEG
fn step_17() -> Unit raise {
  let t93 = @tactics.conv_tac(@ringtheory.integral_domain_rule)
  let t92 = @tactics.repeat_tac(@tactics.gen_tac)
  let t94 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @ringtheory.thm("RING_NEG"), thm_store.get("edwards_curve"), thm_store.get("edwards_neg")])), t92), t93)
  thm_store.set("EDWARDS_CURVE_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), integral_domain(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_curve((f, a, d), p) → edwards_curve((f, a, d), edwards_neg((f, a, d), p))"), t94))
}

///|
/// EDWARDS_CURVE_ADD
fn step_18() -> Unit raise {
  let t116 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t115 = @tactics.repeat_tac(@tactics.strip_tac)
  let t112 = @simp.gen_rewrite_rule(fn(x111 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x111
  }, @list.List([thm_store.get("edwards_nonsingular")]))
  let t114 = @tactics.first_x_assum(fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      @tactics.all_tac
    })(t112(x113))
  })
  let t109 = @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t102 = @term_syntax.parse_term("(y2 : A)")
  let t103 = @term_syntax.parse_term("(x2 : A)")
  let t104 = @term_syntax.parse_term("(y1 : A)")
  let t105 = @term_syntax.parse_term("(x1 : A)")
  let t106 = @term_syntax.parse_term("(d : A)")
  let t107 = @term_syntax.parse_term("(a : A)")
  let t108 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t107, t106, t105, t104, t103, t102]), thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS")))
  let t95 = @term_syntax.parse_term("(y2 : A)")
  let t96 = @term_syntax.parse_term("(x2 : A)")
  let t97 = @term_syntax.parse_term("(y1 : A)")
  let t98 = @term_syntax.parse_term("(x1 : A)")
  let t99 = @term_syntax.parse_term("(d : A)")
  let t100 = @term_syntax.parse_term("(a : A)")
  let t101 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t100, t99, t98, t97, t96, t95]))
  let t118 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("edwards_curve"), thm_store.get("edwards_add"), @pair.thm("PAIR_EQ")])), t101), @tactics.strip_tac), t108), t109), t114), t115), t116), fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x117.0, x117.1)
  }), @ringtheory.ring_tac)
  thm_store.set("EDWARDS_CURVE_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), ∀ q : (A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), p) && edwards_curve((f, a, d), q) → edwards_curve((f, a, d), edwards_add((f, a, d), p, q))"), t118))
}

///|
/// EDWARDS_ADD_LID
fn step_19() -> Unit raise {
  let t120 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t119 = @tactics.repeat_tac(@tactics.strip_tac)
  let t121 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("edwards_curve"), thm_store.get("edwards_add"), thm_store.get("edwards_0"), @pair.thm("PAIR_EQ")])), t119), t120), @ringtheory.field_tac)
  thm_store.set("EDWARDS_ADD_LID", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_curve((f, a, d), p) → edwards_add((f, a, d), edwards_0((f, a, d)), p) == p"), t121))
}

///|
/// EDWARDS_ADD_LNEG
fn step_20() -> Unit raise {
  let t139 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t138 = @tactics.repeat_tac(@tactics.strip_tac)
  let t135 = @simp.gen_rewrite_rule(fn(x134 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x134
  }, @list.List([thm_store.get("edwards_nonsingular")]))
  let t137 = @tactics.first_x_assum(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      @tactics.all_tac
    })(t135(x136))
  })
  let t132 = @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_curve"), thm_store.get("edwards_neg")]))
  let t127 = @term_syntax.parse_term("((x : A), (y : A))")
  let t128 = @term_syntax.parse_term("edwards_neg(((f : Ring[A]), (a : A), (d : A)), ((x : A), (y : A)))")
  let t129 = @term_syntax.parse_term("(d : A)")
  let t130 = @term_syntax.parse_term("(a : A)")
  let t131 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t130, t129, t128, t127]), thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS_POINTS")))
  let t122 = @term_syntax.parse_term("(y : A)")
  let t123 = @term_syntax.parse_term("(x : A)")
  let t124 = @term_syntax.parse_term("(d : A)")
  let t125 = @term_syntax.parse_term("(a : A)")
  let t126 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t125, t124, t123, t122]))
  let t140 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("edwards_curve"), thm_store.get("edwards_add"), thm_store.get("edwards_neg"), thm_store.get("edwards_0"), @pair.thm("PAIR_EQ")])), t126), @tactics.strip_tac), t131), t132), t137), @tactics.ants_tac), t138), t139), @ringtheory.field_tac)
  thm_store.set("EDWARDS_ADD_LNEG", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), p) → edwards_add((f, a, d), edwards_neg((f, a, d), p), p) == edwards_0((f, a, d))"), t140))
}

///|
/// EDWARDS_ADD_SYM
fn step_21() -> Unit raise {
  let t169 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t168 = @tactics.repeat_tac(@tactics.strip_tac)
  let t165 = @simp.gen_rewrite_rule(fn(x164 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x164
  }, @list.List([thm_store.get("edwards_nonsingular")]))
  let t167 = @tactics.first_x_assum(fn(x166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      @tactics.all_tac
    })(t165(x166))
  })
  let t162 = @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t155 = @term_syntax.parse_term("(y1 : A)")
  let t156 = @term_syntax.parse_term("(x1 : A)")
  let t157 = @term_syntax.parse_term("(y2 : A)")
  let t158 = @term_syntax.parse_term("(x2 : A)")
  let t159 = @term_syntax.parse_term("(d : A)")
  let t160 = @term_syntax.parse_term("(a : A)")
  let t161 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t160, t159, t158, t157, t156, t155]), thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS")))
  let t148 = @term_syntax.parse_term("(y2 : A)")
  let t149 = @term_syntax.parse_term("(x2 : A)")
  let t150 = @term_syntax.parse_term("(y1 : A)")
  let t151 = @term_syntax.parse_term("(x1 : A)")
  let t152 = @term_syntax.parse_term("(d : A)")
  let t153 = @term_syntax.parse_term("(a : A)")
  let t154 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t153, t152, t151, t150, t149, t148]), thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS")))
  let t141 = @term_syntax.parse_term("(y2 : A)")
  let t142 = @term_syntax.parse_term("(x2 : A)")
  let t143 = @term_syntax.parse_term("(y1 : A)")
  let t144 = @term_syntax.parse_term("(x1 : A)")
  let t145 = @term_syntax.parse_term("(d : A)")
  let t146 = @term_syntax.parse_term("(a : A)")
  let t147 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t146, t145, t144, t143, t142, t141]))
  let t171 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("edwards_curve"), thm_store.get("edwards_add"), @pair.thm("PAIR_EQ")])), t147), @tactics.strip_tac), t154), t161), t162), t167), t168), t169), fn(x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x170.0, x170.1)
  }), @ringtheory.ring_tac)
  thm_store.set("EDWARDS_ADD_SYM", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), ∀ q : (A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), p) && edwards_curve((f, a, d), q) → edwards_add((f, a, d), p, q) == edwards_add((f, a, d), q, p)"), t171))
}

///|
/// EDWARDS_ADD_ASSOC
fn step_22() -> Unit raise {
  let lemma = @tactics.prove(@term_syntax.parse_term("field((f : Ring[_])) && IN((x1 : _), ring_carrier(f)) && IN((y1 : _), ring_carrier(f)) && IN((x2 : _), ring_carrier(f)) && IN((y2 : _), ring_carrier(f)) && !(y1 == ring_0(f) || y2 == ring_0(f)) && ring_mul(f, x1, y2) == ring_mul(f, x2, y1) → ring_div(f, x1, y1) == ring_div(f, x2, y2)"), @ringtheory.field_tac)
  let t236 = @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t231 = @term_syntax.parse_term("((x3 : A), (y3 : A))")
  let t232 = @term_syntax.parse_term("((x2 : A), (y2 : A))")
  let t233 = @term_syntax.parse_term("(d : A)")
  let t234 = @term_syntax.parse_term("(a : A)")
  let t235 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t234, t233, t232, t231]), thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS_POINTS")))
  let t226 = @term_syntax.parse_term("((x2 : A), (y2 : A))")
  let t227 = @term_syntax.parse_term("((x1 : A), (y1 : A))")
  let t228 = @term_syntax.parse_term("(d : A)")
  let t229 = @term_syntax.parse_term("(a : A)")
  let t230 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t229, t228, t227, t226]), thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS_POINTS")))
  let t223 = @meson.asm_meson_tac(@list.List([@prime.thm("DIVIDES_REFL")]))
  let t222 = @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t221 = @tactics.try_tac(@tactics.match_mp_tac(thm_store.get("EDWARDS_CURVE_ADD")))
  let t220 = @tactics.repeat_tac(@tactics.conj_tac)
  let t219 = @simp.asm_rewrite_tac(@list.List([]))
  let t218 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("edwards_add"))]))
  let t217 = @tactics.thenl(@tactics.ants_tac, @list.List([@tactics.all_tac, @tactics.disch_then(fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x213 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s214 = @tactics.accept_tac(x213)
      fn(x215 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s214(x215)
      }
    })(@bool.conjunct2(x216))
  })]))
  let t208 = @drule.part_match(fn(x207 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x207))
  }, thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS"))
  let t224 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")])), @tactics.conj_tac), fn(x212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x209 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
          let s205 = @tactics.mp_tac(x204)
          fn(x206 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
            s205(x206)
          }
        })(t208(x209))
      })((fn(x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x210.1
      })(x211))
    })(x212)(x212)
  }), t217), t218), t219), t220), t221), t222), t223)
  let t203 = @meson.asm_meson_tac(@list.List([@prime.thm("DIVIDES_REFL")]))
  let t202 = @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t201 = @tactics.try_tac(@tactics.match_mp_tac(thm_store.get("EDWARDS_CURVE_ADD")))
  let t200 = @tactics.repeat_tac(@tactics.conj_tac)
  let t199 = @simp.asm_rewrite_tac(@list.List([]))
  let t198 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("edwards_add"))]))
  let t197 = @tactics.thenl(@tactics.ants_tac, @list.List([@tactics.all_tac, @tactics.disch_then(fn(x196 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s194 = @tactics.accept_tac(x193)
      fn(x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s194(x195)
      }
    })(@bool.conjunct1(x196))
  })]))
  let t188 = @drule.part_match(fn(x187 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x187))
  }, thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS"))
  let t225 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")])), @tactics.conj_tac), fn(x192 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x191 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x189 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
          let s185 = @tactics.mp_tac(x184)
          fn(x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
            s185(x186)
          }
        })(t188(x189))
      })((fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x190.1
      })(x191))
    })(x192)(x192)
  }), t197), t198), t199), t200), t201), t202), t203), @tactics.all_tac, t224, @tactics.all_tac])
  let t183 = @tactics.replicate_tac(4, @tactics.thenl(@tactics.conj_tac, @list.List([@ringtheory.ring_carrier_tac, @tactics.all_tac])))
  let t182 = @simp.asm_rewrite_tac(@list.List([]))
  let t181 = @tactics.match_mp_tac(lemma)
  let t172 = @term_syntax.parse_term("(y3 : A)")
  let t173 = @term_syntax.parse_term("(x3 : A)")
  let t174 = @term_syntax.parse_term("(y2 : A)")
  let t175 = @term_syntax.parse_term("(x2 : A)")
  let t176 = @term_syntax.parse_term("(y1 : A)")
  let t177 = @term_syntax.parse_term("(x1 : A)")
  let t178 = @term_syntax.parse_term("(d : A)")
  let t179 = @term_syntax.parse_term("(a : A)")
  let t180 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t179, t178, t177, t176, t175, t174, t173, t172]))
  let t238 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("edwards_curve"), thm_store.get("edwards_add"), @pair.thm("PAIR_EQ")])), t180), @tactics.strip_tac), @tactics.conj_tac), t181), t182), t183), @tactics.conj_tac), t225), t230), t235), t236), @tactics.strip_tac), @tactics.strip_tac), fn(x237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x237.0, x237.1)
  }), @ringtheory.ring_tac)
  thm_store.set("EDWARDS_ADD_ASSOC", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), ∀ q : (A, A), ∀ r : (A, A), field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && edwards_curve((f, a, d), p) && edwards_curve((f, a, d), q) && edwards_curve((f, a, d), r) → edwards_add((f, a, d), p, edwards_add((f, a, d), q, r)) == edwards_add((f, a, d), edwards_add((f, a, d), p, q), r)"), t238))
}

///|
/// EDWARDS_GROUP
fn step_23() -> Unit raise {
  let t248 = @meson.asm_meson_tac(@list.List([thm_store.get("EDWARDS_ADD_LNEG"), thm_store.get("EDWARDS_ADD_SYM"), thm_store.get("EDWARDS_CURVE_NEG"), @ringtheory.thm("FIELD_IMP_INTEGRAL_DOMAIN")]))
  let t249 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t248)
  let t247 = @meson.asm_meson_tac(@list.List([thm_store.get("EDWARDS_ADD_LID"), thm_store.get("EDWARDS_ADD_SYM"), thm_store.get("EDWARDS_CURVE_0")]))
  let t250 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t247)
  let t246 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_ADD_ASSOC")]))
  let t251 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t246)
  let t245 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_CURVE_ADD")]))
  let t252 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t245)
  let t244 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_CURVE_NEG"), @ringtheory.thm("FIELD_IMP_INTEGRAL_DOMAIN")]))
  let t253 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t244)
  let t243 = @simp.rewrite_tac(@list.List([@ringtheory.thm("RING_0"), @ringtheory.thm("RING_1")]))
  let t242 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_curve"), thm_store.get("edwards_0")]))
  let t254 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t242), t243), @ringtheory.ring_tac), t253, t252, t251, t250, t249])
  let t241 = @tactics.repeat_tac(@tactics.conj_tac)
  let t240 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_group"), @equal.gsym(@bool.conjunct2(@grouptheory.thm("group_tybij")))]))
  let t239 = @simp.rewrite_tac(@list.List([@grouptheory.thm("group_carrier"), @grouptheory.thm("group_id"), @grouptheory.thm("group_inv"), @grouptheory.thm("group_mul"), @equal.gsym(@pair.thm("PAIR_EQ"))]))
  let t255 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t239), t240), t241), t254)
  thm_store.set("EDWARDS_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) → group_carrier(edwards_group((f, a, d))) == edwards_curve((f, a, d)) && group_id(edwards_group((f, a, d))) == edwards_0((f, a, d)) && group_inv(edwards_group((f, a, d))) == edwards_neg((f, a, d)) && group_mul(edwards_group((f, a, d))) == edwards_add((f, a, d))"), t255))
}

///|
/// ABELIAN_EDWARDS_GROUP
fn step_24() -> Unit raise {
  let t258 = @meson.asm_meson_tac(@list.List([thm_store.get("EDWARDS_ADD_SYM")]))
  let t257 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t256 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("abelian_group"), thm_store.get("EDWARDS_GROUP")]))
  let t259 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t256), t257), t258)
  thm_store.set("ABELIAN_EDWARDS_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, field(f) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) → abelian_group(edwards_group((f, a, d)))"), t259))
}

///|
/// EDWARDS_GROUP_ELEMENT_ORDER_EQ_2
fn step_25() -> Unit raise {
  let t266 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t265 = @simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("edwards_0"), thm_store.get("edwards_neg"), @pair.thm("PAIR_EQ"), @sets.thm("IN")]))
  let t264 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_GROUP"), @theorems.thm("IMP_CONJ")]))
  let t263 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_EQ_2_ALT")]))
  let t262 = @tactics.repeat_tac(@tactics.disch_tac)
  let t261 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t260 = @simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")]))
  let t267 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.replicate_tac(3, @tactics.gen_tac), t260), t261), t262), t263), t264), t265), t266), @ringtheory.field_tac)
  thm_store.set("EDWARDS_GROUP_ELEMENT_ORDER_EQ_2", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ p : (A, A), field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && IN(p, group_carrier(edwards_group((f, a, d)))) → (group_element_order(edwards_group((f, a, d)), p) == 2) == (p == (ring_0(f), ring_neg(f, ring_1(f))))"), t267))
}

///|
/// EDWARDS_GROUP_ELEMENT_ORDER_EQ_4_EQUIV
fn step_26() -> Unit raise {
  let t287 = @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t280 = @term_syntax.parse_term("(y : A)")
  let t281 = @term_syntax.parse_term("(x : A)")
  let t282 = @term_syntax.parse_term("(y : A)")
  let t283 = @term_syntax.parse_term("(x : A)")
  let t284 = @term_syntax.parse_term("(d : A)")
  let t285 = @term_syntax.parse_term("(a : A)")
  let t286 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t285, t284, t283, t282, t281, t280]), thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS")))
  let t278 = @term_syntax.parse_term("(y : A)")
  let t279 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t278]))
  let t277 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_curve"), thm_store.get("edwards_add"), @pair.thm("PAIR_EQ")]))
  let t276 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t275 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_GROUP")]))
  let t274 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("GROUP_POW_2"), @pair.thm("FORALL_PAIR_THM")]))
  let t273 = @tactics.repeat_tac(@tactics.disch_tac)
  let t272 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t271 = @simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")]))
  let t270 = @tactics.replicate_tac(3, @tactics.gen_tac)
  let t269 = @simp.simp_tac(@list.List([thm_store.get("EDWARDS_GROUP_ELEMENT_ORDER_EQ_2"), @grouptheory.thm("GROUP_POW")]))
  let t268 = @simp.simp_tac(@list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_EQ_MUL"), @prime.thm("DIVIDES_2"), @calc_num.thm("ARITH_EQ"), @calc_num.thm("ARITH_EVEN")]))
  let t288 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("4 == 2 * 2"))])), t268), t269), t270), t271), t272), t273), t274), t275), t276), t277), t279), @tactics.strip_tac), t286), t287), @ringtheory.field_tac)
  thm_store.set("EDWARDS_GROUP_ELEMENT_ORDER_EQ_4_EQUIV", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x : A, ∀ y : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && IN((x, y), group_carrier(edwards_group((f, a, d)))) → (group_element_order(edwards_group((f, a, d)), (x, y)) == 4) == (ring_mul(f, a, ring_pow(f, x, 2)) == ring_1(f) && y == ring_0(f))"), t288))
}

///|
/// EDWARDS_GROUP_ELEMENT_ORDER_EQ_4
fn step_27() -> Unit raise {
  let t308 = @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t301 = @term_syntax.parse_term("(y : A)")
  let t302 = @term_syntax.parse_term("(x : A)")
  let t303 = @term_syntax.parse_term("(y : A)")
  let t304 = @term_syntax.parse_term("(x : A)")
  let t305 = @term_syntax.parse_term("(d : A)")
  let t306 = @term_syntax.parse_term("(a : A)")
  let t307 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t306, t305, t304, t303, t302, t301]), thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS")))
  let t299 = @term_syntax.parse_term("(y : A)")
  let t300 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t299]))
  let t298 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_curve"), thm_store.get("edwards_add"), @pair.thm("PAIR_EQ")]))
  let t297 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t296 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_GROUP")]))
  let t295 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("GROUP_POW_2"), @pair.thm("FORALL_PAIR_THM")]))
  let t294 = @tactics.repeat_tac(@tactics.disch_tac)
  let t293 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t292 = @simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")]))
  let t291 = @tactics.replicate_tac(4, @tactics.gen_tac)
  let t290 = @simp.simp_tac(@list.List([thm_store.get("EDWARDS_GROUP_ELEMENT_ORDER_EQ_2"), @grouptheory.thm("GROUP_POW")]))
  let t289 = @simp.simp_tac(@list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_EQ_MUL"), @prime.thm("DIVIDES_2"), @calc_num.thm("ARITH_EQ"), @calc_num.thm("ARITH_EVEN")]))
  let t309 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("4 == 2 * 2"))])), t289), t290), t291), t292), t293), t294), t295), t296), t297), t298), t300), @tactics.strip_tac), t307), t308), @ringtheory.field_tac)
  thm_store.set("EDWARDS_GROUP_ELEMENT_ORDER_EQ_4", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ a' : A, ∀ p : (A, A), field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && IN(a', ring_carrier(f)) && ring_mul(f, a, ring_pow(f, a', 2)) == ring_1(f) && edwards_nonsingular((f, a, d)) && IN(p, group_carrier(edwards_group((f, a, d)))) → (group_element_order(edwards_group((f, a, d)), p) == 4) == (p == (a', ring_0(f)) || p == (ring_neg(f, a'), ring_0(f)))"), t309))
}

///|
/// EDWARDS_GROUP_ELEMENT_ORDER_EQ_8_EQUIV
fn step_28() -> Unit raise {
  let t334 = @simp.asm_rewrite_tac(@list.List([thm_store.get("edwards_curve")]))
  let t327 = @term_syntax.parse_term("(y : A)")
  let t328 = @term_syntax.parse_term("(x : A)")
  let t329 = @term_syntax.parse_term("(y : A)")
  let t330 = @term_syntax.parse_term("(x : A)")
  let t331 = @term_syntax.parse_term("(d : A)")
  let t332 = @term_syntax.parse_term("(a : A)")
  let t333 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t332, t331, t330, t329, t328, t327]), thm_store.get("EDWARDS_NONSINGULAR_DENOMINATORS")))
  let t325 = @term_syntax.parse_term("(y : A)")
  let t326 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t325]))
  let t324 = @simp.rewrite_tac(@list.List([thm_store.get("edwards_curve"), thm_store.get("edwards_add"), @pair.thm("PAIR_EQ")]))
  let t323 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t322 = @simp.asm_simp_tac(@list.List([thm_store.get("EDWARDS_GROUP")]))
  let t321 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("GROUP_POW_2"), @pair.thm("FORALL_PAIR_THM")]))
  let t320 = @tactics.repeat_tac(@tactics.disch_tac)
  let t319 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t318 = @simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT2")]))
  let t317 = @tactics.replicate_tac(3, @tactics.gen_tac)
  let t315 = @simp.gen_rewrite_rule((x314 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x311 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s312 = @equal.binder_conv(x311)
    fn(x313 : @kernel.Term) -> @kernel.Thm raise {
      s312(x313)
    }
  }, x314), @list.List([@pair.thm("FORALL_UNPAIR_THM")]))(thm_store.get("EDWARDS_GROUP_ELEMENT_ORDER_EQ_4_EQUIV"))
  let t316 = @simp.simp_tac(@list.List([@grouptheory.thm("GROUP_POW"), @simp.rewrite_rule(@list.List([@pair.thm("PAIR")]))(t315)]))
  let t310 = @simp.simp_tac(@list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_EQ_MUL"), @prime.thm("DIVIDES_2"), @calc_num.thm("ARITH_EQ"), @calc_num.thm("ARITH_EVEN")]))
  let t335 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("8 == 2 * 4"))])), t310), t316), t317), t318), t319), t320), t321), t322), t323), t324), t326), @tactics.strip_tac), t333), t334), @ringtheory.field_tac)
  thm_store.set("EDWARDS_GROUP_ELEMENT_ORDER_EQ_8_EQUIV", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ d : A, ∀ x : A, ∀ y : A, field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(d, ring_carrier(f)) && edwards_nonsingular((f, a, d)) && IN((x, y), group_carrier(edwards_group((f, a, d)))) → (group_element_order(edwards_group((f, a, d)), (x, y)) == 8) == (ring_mul(f, a, ring_pow(f, x, 2)) == ring_pow(f, y, 2) && ring_mul(f, ring_of_num(f, 4), ring_mul(f, ring_pow(f, a, 2), ring_pow(f, x, 4))) == ring_pow(f, ring_add(f, ring_1(f), ring_mul(f, a, ring_mul(f, d, ring_pow(f, x, 4)))), 2))"), t335))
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
}
