// Translated from upstream Tutorial/Sets_and_functions.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Tutorial/Sets_and_functions")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// SURJECTIVE_IFF_RIGHT_INVERSE
fn step_1() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_DEF"), @trivia.thm("I_DEF")])), t1)
  thm_store.set("SURJECTIVE_IFF_RIGHT_INVERSE", @tactics.prove(@term_syntax.parse_term("(∀ y : _, ∃ x : _, (g : (_) -> _)(x) == y) == (∃ f : (_) -> _, o(g, f) == I)"), t2))
}

///|
/// INJECTIVE_IFF_LEFT_INVERSE
fn step_2() -> Unit raise {
  let lemma = @meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : A, ∀ x' : A, (f : (A) -> B)(x) == f(x') → x == x') == (∀ y : B, ∃ u : A, ∀ x : A, f(x) == y → u == x)"))
  let t3 = @meson.meson_tac(@list.List([]))
  let t4 = @tactics.then_tac(@simp.rewrite_tac(@list.List([lemma, @class.thm("FUN_EQ_THM"), @trivia.thm("o_DEF"), @trivia.thm("I_DEF")])), t3)
  thm_store.set("INJECTIVE_IFF_LEFT_INVERSE", @tactics.prove(@term_syntax.parse_term("(∀ x : _, ∀ y : _, (f : (_) -> _)(x) == f(y) → x == y) == (∃ g : (_) -> _, o(g, f) == I)"), t4))
}

///|
/// cantor
fn step_3() -> Unit raise {
  thm_store.set("cantor", @pair.new_definition(@term_syntax.parse_term("(cantor : ((Num, Num)) -> Num)(((x : Num), (y : Num))) == DIV(EXP(x + y, 2) + (3 * x + y), 2)")))
}

///|
/// CANTOR_LEMMA_LEMMA
fn step_4() -> Unit raise {
  let t10 = @simp.asm_simp_tac(@list.List([@arith.thm("EXP_2"), @arith.thm("LE_MULT2")]))
  let t9 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) <= (b : Num) && (c : Num) <= (d : Num) → a + c <= b + (d + (e : Num))")))
  let t8 = @tactics.exists_tac(@term_syntax.parse_term("EXP((x : Num) + ((y : Num) + 1), 2) + (x + (y + 1))"))
  let t7 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t6 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) + 2 <= (y : Num) → DIV(x, 2) < DIV(y, 2)")))
  let t5 = @simp.rewrite_tac(@list.List([thm_store.get("cantor"), @int.arith_rule(@term_syntax.parse_term("3 * (x : Num) + (y : Num) == x + y + 2 * x"))]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Num) + (y : Num) < (z : Num)) == (x + (y + 1) <= z)"))])), @tactics.disch_tac), t5), t6), t7), t8), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t9), t10)
  thm_store.set("CANTOR_LEMMA_LEMMA", @tactics.prove(@term_syntax.parse_term("(x : Num) + (y : Num) < (x' : Num) + (y' : Num) → cantor((x, y)) < cantor((x', y'))"), t11))
}

///|
/// CANTOR_LEMMA
fn step_5() -> Unit raise {
  let t12 = @meson.meson_tac(@list.List([@arith.thm("LT_CASES"), @arith.thm("LT_REFL"), thm_store.get("CANTOR_LEMMA_LEMMA")]))
  thm_store.set("CANTOR_LEMMA", @tactics.prove(@term_syntax.parse_term("cantor(((x : Num), (y : Num))) == cantor(((x' : Num), (y' : Num))) → x + y == x' + y'"), t12))
}

///|
/// CANTOR_INJ
fn step_6() -> Unit raise {
  let t23 = @tactics.pop_assum(fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s21 = @tactics.mp_tac(x20)
    fn(x22 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s21(x22)
    }
  })
  let t19 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("DIV((a : Num) + ((b : Num) + 2 * (x : Num)), 2) == DIV(a + b, 2) + x"))]))
  let t18 = @simp.asm_rewrite_tac(@list.List([thm_store.get("cantor"), @int.arith_rule(@term_syntax.parse_term("3 * (x : Num) + (y : Num) == x + y + 2 * x"))]))
  let t17 = @tactics.disch_then(fn(x14 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x14
    let t16 = @tactics.assume_tac(@drule.match_mp(thm_store.get("CANTOR_LEMMA"))(th))
    @tactics.then_tac(@tactics.mp_tac(th), t16)
  })
  let t13 = @tactics.repeat_tac(@tactics.gen_tac)
  let t24 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @pair.thm("PAIR_EQ")])), t13), t17), t18), t19), t23), @int.arith_tac)
  thm_store.set("CANTOR_INJ", @tactics.prove(@term_syntax.parse_term("∀ w : (Num, Num), ∀ z : (Num, Num), cantor(w) == cantor(z) → w == z"), t24))
}

///|
/// CANTOR_THM
fn step_7() -> Unit raise {
  let t32 = @meson.meson_tac(@list.List([]))
  let t28 = @term_syntax.parse_term("(x : A) => !(g : (A, A) -> Bool)(x, x)")
  let t31 = @tactics.first_assum(fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x25 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s26 = @tactics.mp_tac(x25)
      fn(x27 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s26(x27)
      }
    })(((x29 : @kernel.Thm) => @bool.spec(t28, x29))(x30))
  })
  let t33 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("INJECTIVE_IFF_LEFT_INVERSE"), @class.thm("FUN_EQ_THM"), @trivia.thm("I_DEF"), @trivia.thm("o_DEF")])), @tactics.strip_tac), t31), t32)
  thm_store.set("CANTOR_THM", @tactics.prove(@term_syntax.parse_term("!(∃ f : ((A) -> Bool) -> A, ∀ x : (A) -> Bool, ∀ y : (A) -> Bool, f(x) == f(y) → x == y)"), t33))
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
