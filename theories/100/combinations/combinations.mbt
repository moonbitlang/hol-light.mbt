// Translated from upstream 100/combinations.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/combinations")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// NUMBER_OF_COMBINATIONS
fn step_1() -> Unit raise {
  let t1 = @tactics.match_accept_tac(@binomial.thm("HAS_SIZE_RESTRICTED_POWERSET"))
  thm_store.set("NUMBER_OF_COMBINATIONS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ s : (A) -> Bool, HAS_SIZE(s, n) → HAS_SIZE({(t : (A) -> Bool) | SUBSET(t, s) && HAS_SIZE(t, m)}, binom((n, m)))"), t1))
}

///|
/// NUMBER_OF_COMBINATIONS_EXPLICIT
fn step_2() -> Unit raise {
  let t11 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LE")), @class.thm("COND_SWAP"), @binomial.thm("BINOM"), @arith.thm("MULT_AC")]))
  let t8 = @drule.match_mp(thm_store.get("NUMBER_OF_COMBINATIONS"))
  let t5 = @term_syntax.parse_term("(m : Num)")
  let t10 = @tactics.disch_then(fn(x9 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s3 = @tactics.mp_tac(x2)
        fn(x4 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3(x4)
        }
      })(((x6 : @kernel.Thm) => @bool.spec(t5, x6))(x7))
    })(t8(x9))
  })
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t10), t11)
  thm_store.set("NUMBER_OF_COMBINATIONS_EXPLICIT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ s : (A) -> Bool, HAS_SIZE(s, n) → HAS_SIZE({(t : (A) -> Bool) | SUBSET(t, s) && HAS_SIZE(t, m)}, if n < m { 0 } else { DIV(FACT(n), FACT(m) * FACT(n - m)) })"), t12))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
