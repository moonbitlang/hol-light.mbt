// Translated from upstream 100/cantor.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/cantor")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// CANTOR_THM_INJ
fn step_1() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([]))
  let t6 = @term_syntax.parse_term("(x : A) => !(g : (A, A) -> Bool)(x, x)")
  let t9 = @tactics.disch_then(fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s4 = @tactics.mp_tac(x3)
      fn(x5 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s4(x5)
      }
    })(((x7 : @kernel.Thm) => @bool.spec(t6, x7))(x8))
  })
  let t1 = @term_syntax.parse_term("(g : (A, A) -> Bool)")
  let t2 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : ((A) -> Bool) -> A)"), t1]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("INJECTIVE_LEFT_INVERSE"), @class.thm("NOT_EXISTS_THM")])), t2), t9), t10)
  thm_store.set("CANTOR_THM_INJ", @tactics.prove(@term_syntax.parse_term("!(∃ f : ((A) -> Bool) -> A, ∀ x : (A) -> Bool, ∀ y : (A) -> Bool, f(x) == f(y) → x == y)"), t11))
}

///|
/// CANTOR_THM_SURJ
fn step_2() -> Unit raise {
  let t21 = @meson.meson_tac(@list.List([]))
  let t17 = @term_syntax.parse_term("(x : A) => !(g : (A, A) -> Bool)(x, x)")
  let t20 = @tactics.disch_then(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x14 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s15 = @tactics.mp_tac(x14)
      fn(x16 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s15(x16)
      }
    })(((x18 : @kernel.Thm) => @bool.spec(t17, x18))(x19))
  })
  let t12 = @term_syntax.parse_term("(f : ((A) -> Bool) -> A)")
  let t13 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(g : (A, A) -> Bool)"), t12]))
  let t22 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SURJECTIVE_RIGHT_INVERSE"), @class.thm("NOT_EXISTS_THM")])), t13), t20), t21)
  thm_store.set("CANTOR_THM_SURJ", @tactics.prove(@term_syntax.parse_term("!(∃ f : (A, A) -> Bool, ∀ s : (A) -> Bool, ∃ x : A, f(x) == s)"), t22))
}

///|
/// CANTOR
fn step_3() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([]))
  let t35 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @class.thm("FUN_EQ_THM")]))
  let t31 = @term_syntax.parse_term("(x : A) => (s : (A) -> Bool)(x) && !(g : (A, A) -> Bool)(x, x)")
  let t34 = @tactics.disch_then(fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s29 = @tactics.mp_tac(x28)
      fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s29(x30)
      }
    })(((x32 : @kernel.Thm) => @bool.spec(t31, x32))(x33))
  })
  let t27 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : (A, A) -> Bool)"))
  let t26 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("LE_C"), @sets.thm("IN_ELIM_THM"), @sets.thm("SURJECTIVE_RIGHT_INVERSE")])), t26), t27), t34), t35), t36)
  let t25 = @meson.meson_tac(@list.List([]))
  let t24 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @sets.thm("IN_ELIM_THM"), @sets.thm("SUBSET"), @sets.thm("IN")]))
  let t23 = @tactics.exists_tac(@term_syntax.parse_term("(op_eq : (A, A) -> Bool)"))
  let t38 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("le_c")])), t23), t24), t25), t37])
  let t39 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.thm("lt_c")]))), @tactics.conj_tac), t38)
  thm_store.set("CANTOR#v1", @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, op_lt_us_c(s, {(t : (A) -> Bool) | SUBSET(t, s)})"), t39))
}

///|
/// CANTOR_THM_INJ'
fn step_4() -> Unit raise {
  let t48 = @meson.asm_meson_tac(@list.List([]))
  let t47 = @simp.asm_rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t46 = @tactics.first_x_assum(fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s43 = @tactics.subst_all_tac(x42)
      fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s43(x44)
      }
    })(@equal.sym(x45))
  })
  let t40 = @simp.rewrite_rule(@list.List([@class.thm("NOT_EXISTS_THM")]))(thm_store.get("CANTOR_THM_SURJ"))
  let t41 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(g : (A, A) -> Bool)"), t40))
  let t49 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.abbrev_tac(@term_syntax.parse_term("(g : (A, A) -> Bool) == ((a : A) => {(b : A) | ∀ s : (A) -> Bool, (f : ((A) -> Bool) -> A)(s) == a → IN(b, s)})"))), t41), t46), t47), t48)
  thm_store.set("CANTOR_THM_INJ'", @tactics.prove(@term_syntax.parse_term("!(∃ f : ((A) -> Bool) -> A, ∀ x : (A) -> Bool, ∀ y : (A) -> Bool, f(x) == f(y) → x == y)"), t49))
}

///|
/// CANTOR_LAWVERE
fn step_5() -> Unit raise {
  let t52 = @meson.asm_meson_tac(@list.List([]))
  let t51 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("FUN_EQ_THM")])))
  let t50 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (A) -> B) == ((a : A) => (n : (B) -> B)((h : (A, A) -> B)(a, a)))"))
  let t53 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t50), t51), t52)
  thm_store.set("CANTOR_LAWVERE", @tactics.prove(@term_syntax.parse_term("∀ h : (A, A) -> B, (∀ f : (A) -> B, ∃ x : A, h(x) == f) → (∀ n : (B) -> B, ∃ x : B, n(x) == x)"), t53))
}

///|
/// CANTOR
fn step_6() -> Unit raise {
  let t66 = @meson.meson_tac(@list.List([]))
  let t62 = @term_syntax.parse_term("op_tilde")
  let t65 = @tactics.disch_then(fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s60 = @tactics.mp_tac(x59)
      fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s60(x61)
      }
    })(((x63 : @kernel.Thm) => @bool.spec(t62, x63))(x64))
  })
  let t57 = @drule.match_mp(thm_store.get("CANTOR_LAWVERE"))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s55 = @tactics.mp_tac(x54)
      fn(x56 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s55(x56)
      }
    })(t57(x58))
  })), t65), t66)
  thm_store.set("CANTOR", @tactics.prove(@term_syntax.parse_term("∀ f : (A, A) -> Bool, !(∀ s : (A) -> Bool, ∃ x : A, f(x) == s)"), t67))
}

///|
/// CANTOR_TAYLOR
fn step_7() -> Unit raise {
  let t71 = @meson.asm_meson_tac(@list.List([]))
  let t70 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t68 = @simp.rewrite_rule(@list.List([@class.thm("NOT_EXISTS_THM")]))(thm_store.get("CANTOR"))
  let t69 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(a : A) => {(b : A) | ∀ s : (A) -> Bool, (f : ((A) -> Bool) -> A)(s) == a → IN(b, s)}"), t68))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t69), t70), t71)
  thm_store.set("CANTOR_TAYLOR", @tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> A, !(∀ x : (A) -> Bool, ∀ y : (A) -> Bool, f(x) == f(y) → x == y)"), t72))
}

///|
/// SURJECTIVE_COMPOSE
fn step_8() -> Unit raise {
  let t73 = @meson.meson_tac(@list.List([@trivia.thm("o_THM")]))
  thm_store.set("SURJECTIVE_COMPOSE", @tactics.prove(@term_syntax.parse_term("(∀ y : _, ∃ x : _, (f : (_) -> _)(x) == y) && (∀ z : _, ∃ y : _, (g : (_) -> _)(y) == z) → (∀ z : _, ∃ x : _, o(g, f, x) == z)"), t73))
}

///|
/// INJECTIVE_SURJECTIVE_PREIMAGE
fn step_9() -> Unit raise {
  let t76 = @meson.asm_meson_tac(@list.List([]))
  let t75 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE")]))
  let t74 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((f : (A) -> B), (t : (A) -> Bool))"))
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t74), t75), t76)
  thm_store.set("INJECTIVE_SURJECTIVE_PREIMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, (∀ x : A, ∀ y : A, f(x) == f(y) → x == y) → (∀ t : (A) -> Bool, ∃ s : (B) -> Bool, {(x : A) | IN(f(x), s)} == t)"), t77))
}

///|
/// CANTOR_JOHNSTONE
fn step_10() -> Unit raise {
  let t84 = @simp.asm_rewrite_tac(@list.List([]))
  let t83 = @tactics.match_mp_tac(thm_store.get("INJECTIVE_SURJECTIVE_PREIMAGE"))
  let t82 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SURJECTIVE_IMAGE")]))
  let t81 = @tactics.match_mp_tac(thm_store.get("SURJECTIVE_COMPOSE"))
  let t80 = @simp.rewrite_tac(@list.List([]))
  let t78 = @simp.rewrite_rule(@list.List([@class.thm("NOT_EXISTS_THM")]))(thm_store.get("CANTOR"))
  let t79 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("o(IMAGE((f : (B, S) -> Bool)), (s : (S) -> Bool) => {(x : B) | IN((i : (B) -> S)(x), s)})"), t78))
  let t85 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t79), t80), t81), t82), t83), t84)
  thm_store.set("CANTOR_JOHNSTONE", @tactics.prove(@term_syntax.parse_term("∀ i : (B) -> S, ∀ f : (B, S) -> Bool, !((∀ x : B, ∀ y : B, i(x) == i(y) → x == y) && (∀ s : (S) -> Bool, ∃ z : B, f(z) == s))"), t85))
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
}
