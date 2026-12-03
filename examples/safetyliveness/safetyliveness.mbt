// Translated from upstream Examples/safetyliveness.ml; edit this file directly.

///|
/// safety
fn step_1() -> Unit raise {
  safety_c.set(@pair.new_definition(@term_syntax.parse_term("(safety : (((Num) -> S) -> Bool) -> Bool)((p : ((Num) -> S) -> Bool)) == (∀ s : (Num) -> S, !p(s) → (∃ n : Num, ∀ s' : (Num) -> S, (∀ m : Num, m <= n → s(m) == s'(m)) → !p(s')))")))
}

///|
let safety_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("safety")

///|
/// `safety`
pub fn safety() -> @kernel.Thm {
  safety_c.get()
}

///|
/// liveness
fn step_2() -> Unit raise {
  liveness_c.set(@pair.new_definition(@term_syntax.parse_term("(liveness : (((Num) -> S) -> Bool) -> Bool)((p : ((Num) -> S) -> Bool)) == (∀ s : (Num) -> S, ∀ n : Num, ∃ s' : (Num) -> S, (∀ m : Num, m <= n → s(m) == s'(m)) && p(s'))")))
}

///|
let liveness_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("liveness")

///|
/// `liveness`
pub fn liveness() -> @kernel.Thm {
  liveness_c.get()
}

///|
/// SAFETY
fn step_3() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) < (n : Num) → m < SUC(n)"))]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([safety(), @equal.gsym(@arith.lt_suc_le())]))), t1)
  safety_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((Num) -> S) -> Bool, safety(p) == (∀ s : (Num) -> S, !p(s) → (∃ n : Num, ∀ s' : (Num) -> S, (∀ m : Num, m < n → s(m) == s'(m)) → !p(s')))"), t2))
}

///|
let safety_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SAFETY")

///|
/// `SAFETY`
pub fn safety_v1() -> @kernel.Thm {
  safety_v1_c.get()
}

///|
/// LIVENESS
fn step_4() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) < (n : Num) → m < SUC(n)"))]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([liveness(), @equal.gsym(@arith.lt_suc_le())]))), t3)
  liveness_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((Num) -> S) -> Bool, liveness(p) == (∀ s : (Num) -> S, ∀ n : Num, ∃ s' : (Num) -> S, (∀ m : Num, m < n → s(m) == s'(m)) && p(s'))"), t4))
}

///|
let liveness_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIVENESS")

///|
/// `LIVENESS`
pub fn liveness_v1() -> @kernel.Thm {
  liveness_v1_c.get()
}

///|
/// SAFETY_LIVENESS_DECOMPOSITION
fn step_5() -> Unit raise {
  let t18 = @meson.meson_tac(@list.List([]))
  let t17 = @meson.asm_meson_tac(@list.List([]))
  let t16 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t19 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t16), t17), t18])
  let t15 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm(), @theorems.imp_conj(), @class.not_forall_thm()]))
  let t13 = @meson.meson_tac(@list.List([]))
  let t12 = @simp.rewrite_tac(@list.List([safety(), liveness()]))
  let t14 = @list.List([@tactics.then_tac(@simp.expand_tac("Q"), t12), t13])
  let t11 = @simp.rewrite_tac(@list.List([@theorems.conj_assoc()]))
  let t9 = @term_syntax.parse_term("(s : (Num) -> S) => (P : ((Num) -> S) -> Bool)(s) || !(Q : ((Num) -> S) -> Bool)(s)")
  let t10 = @tactics.map_every(fn(x6 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s7 = @tactics.exists_tac(x6)
    fn(x8 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s7(x8)
    }
  }, @list.List([@term_syntax.parse_term("(s : (Num) -> S) => (P : ((Num) -> S) -> Bool)(s) || (Q : ((Num) -> S) -> Bool)(s)"), t9]))
  let t5 = @simp.abbrev_tac(@term_syntax.parse_term("(Q : ((Num) -> S) -> Bool) == ((s : (Num) -> S) => ∀ i : Num, ∃ b : (Num) -> S, (∀ j : Num, j <= i → b(j) == s(j)) && (P : ((Num) -> S) -> Bool)(b))"))
  let t20 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5), t10), t11), @tactics.conj_tac), t14), t15), @tactics.conj_tac), t19)
  safety_liveness_decomposition_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : ((Num) -> S) -> Bool, ∃ S : ((Num) -> S) -> Bool, ∃ L : ((Num) -> S) -> Bool, safety(S) && liveness(L) && (∀ x : (Num) -> S, (S(x) && L(x)) == P(x))"), t20))
}

///|
let safety_liveness_decomposition_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SAFETY_LIVENESS_DECOMPOSITION")

///|
/// `SAFETY_LIVENESS_DECOMPOSITION`
pub fn safety_liveness_decomposition() -> @kernel.Thm {
  safety_liveness_decomposition_c.get()
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
}
