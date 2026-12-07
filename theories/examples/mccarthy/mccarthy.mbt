// Translated from upstream Examples/mccarthy.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/mccarthy")

///|
/// `string_INDUCT`
pub fn string_induct() -> @kernel.Thm {
  thm_store.get("string_INDUCT")
}

///|
/// `string_RECURSION`
pub fn string_recursion() -> @kernel.Thm {
  thm_store.get("string_RECURSION")
}

///|
/// string_INDUCT, string_RECURSION
fn step_1() -> Unit raise {
  let (string_induct, string_recursion) = @ind_types.define_type("enum String { String(List[Int]) }")
  thm_store.set("string_INDUCT", string_induct)
  thm_store.set("string_RECURSION", string_recursion)
}

///|
/// `exp_INDUCT`
pub fn exp_induct() -> @kernel.Thm {
  thm_store.get("exp_INDUCT")
}

///|
/// `exp_RECURSION`
pub fn exp_recursion() -> @kernel.Thm {
  thm_store.get("exp_RECURSION")
}

///|
/// exp_INDUCT, exp_RECURSION
fn step_2() -> Unit raise {
  let (exp_induct, exp_recursion) = @ind_types.define_type("enum Exp { Lit(Num); Var(String); Plus(Exp, Exp) }")
  thm_store.set("exp_INDUCT", exp_induct)
  thm_store.set("exp_RECURSION", exp_recursion)
}

///|
/// E_DEF
fn step_3() -> Unit raise {
  let t1 = @term_syntax.parse_term("(E : (Exp, (List[Char]) -> Num) -> Num)(Lit((n : Num)), (s : (List[Char]) -> Num)) == n && E(Var((v : List[Char])), s) == s(v) && E(Plus((e1 : Exp), (e2 : Exp)), s) == E(e1, s) + E(e2, s)")
  thm_store.set("E_DEF", @recursion.new_recursive_definition(exp_recursion())(t1))
}

///|
/// `E_DEF`
pub fn e_def() -> @kernel.Thm {
  thm_store.get("E_DEF")
}

///|
/// `cell_INDUCT`
pub fn cell_induct() -> @kernel.Thm {
  thm_store.get("cell_INDUCT")
}

///|
/// `cell_RECURSION`
pub fn cell_recursion() -> @kernel.Thm {
  thm_store.get("cell_RECURSION")
}

///|
/// cell_INDUCT, cell_RECURSION
fn step_4() -> Unit raise {
  let (cell_induct, cell_recursion) = @ind_types.define_type("enum Cell { Acc; Reg(Num) }")
  thm_store.set("cell_INDUCT", cell_induct)
  thm_store.set("cell_RECURSION", cell_recursion)
}

///|
/// `inst_INDUCT`
pub fn inst_induct() -> @kernel.Thm {
  thm_store.get("inst_INDUCT")
}

///|
/// `inst_RECURSION`
pub fn inst_recursion() -> @kernel.Thm {
  thm_store.get("inst_RECURSION")
}

///|
/// inst_INDUCT, inst_RECURSION
fn step_5() -> Unit raise {
  let (inst_induct, inst_recursion) = @ind_types.define_type("enum Inst { LI(Num); LOAD(Num); STO(Num); ADD(Num) }")
  thm_store.set("inst_INDUCT", inst_induct)
  thm_store.set("inst_RECURSION", inst_recursion)
}

///|
/// update_def
fn step_6() -> Unit raise {
  thm_store.set("update_def", @pair.new_definition(@term_syntax.parse_term("(update : (_, _, (_) -> _, _) -> _)((x : _), (z : _), (s : (_) -> _), (y : _)) == (if y == x { z } else { s(y) })")))
}

///|
/// `update_def`
pub fn update_def() -> @kernel.Thm {
  thm_store.get("update_def")
}

///|
/// S_DEF
fn step_7() -> Unit raise {
  let t2 = @term_syntax.parse_term("(S : (Inst, (Cell) -> Num, Cell) -> Num)(LI((n : Num)), (s : (Cell) -> Num)) == update(Acc, n, s) && S(LOAD((r : Num)), s) == update(Acc, s(Reg(r)), s) && S(STO(r), s) == update(Reg(r), s(Acc), s) && S(ADD(r), s) == update(Acc, s(Reg(r)) + s(Acc), s)")
  thm_store.set("S_DEF", @recursion.new_recursive_definition(inst_recursion())(t2))
}

///|
/// `S_DEF`
pub fn s_def() -> @kernel.Thm {
  thm_store.get("S_DEF")
}

///|
/// S'_DEF
fn step_8() -> Unit raise {
  let t3 = @term_syntax.parse_term("(S' : (List[Inst], (Cell) -> Num, Cell) -> Num)(NIL, (s : (Cell) -> Num)) == s && S'(CONS((inst : Inst), (rest : List[Inst])), s) == S'(rest, S(inst, s))")
  thm_store.set("S'_DEF", @recursion.new_recursive_definition(@ind_types.list_recursion())(t3))
}

///|
/// `S'_DEF`
pub fn s_p_def() -> @kernel.Thm {
  thm_store.get("S'_DEF")
}

///|
/// C_DEF
fn step_9() -> Unit raise {
  let t4 = @term_syntax.parse_term("(C : (Exp, (List[Char]) -> Num, Num) -> List[Inst])(Lit((n : Num)), (map : (List[Char]) -> Num), (r : Num)) == [LI(n)] && C(Var((v : List[Char])), map, r) == [LOAD(map(v))] && C(Plus((e1 : Exp), (e2 : Exp)), map, r) == APPEND(APPEND(C(e1, map, r), [STO(r)]), APPEND(C(e2, map, r + 1), [ADD(r)]))")
  thm_store.set("C_DEF", @recursion.new_recursive_definition(exp_recursion())(t4))
}

///|
/// `C_DEF`
pub fn c_def() -> @kernel.Thm {
  thm_store.get("C_DEF")
}

///|
/// cellth
fn step_10() -> Unit raise {
  let t5 = @ind_types.injectivity("cell")
  thm_store.set("cellth", @bool.conj(@ind_types.distinctness("cell"), t5))
}

///|
/// `cellth`
pub fn cellth() -> @kernel.Thm {
  thm_store.get("cellth")
}

///|
/// S'_APPEND
fn step_11() -> Unit raise {
  let t6 = @tactics.then_tac(@lists.list_induct_tac, @simp.asm_simp_tac(@list.List([s_p_def(), @lists.append()])))
  thm_store.set("S'_APPEND", @tactics.prove(@term_syntax.parse_term("∀ p1 : List[Inst], ∀ p2 : List[Inst], ∀ s : (Cell) -> Num, S'(APPEND(p1, p2), s) == S'(p2, S'(p1, s))"), t6))
}

///|
/// `S'_APPEND`
pub fn s_p_append() -> @kernel.Thm {
  thm_store.get("S'_APPEND")
}

///|
/// UPDATE_DIFFERENT
fn step_12() -> Unit raise {
  let t7 = @simp.simp_tac(@list.List([update_def()]))
  thm_store.set("UPDATE_DIFFERENT", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ y : _, ∀ z : _, ∀ s : (_) -> _, !(x == y) → update(x, z, s, y) == s(y)"), t7))
}

///|
/// `UPDATE_DIFFERENT`
pub fn update_different() -> @kernel.Thm {
  thm_store.get("UPDATE_DIFFERENT")
}

///|
/// UPDATE_SAME
fn step_13() -> Unit raise {
  let t8 = @simp.simp_tac(@list.List([update_def()]))
  thm_store.set("UPDATE_SAME", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ z : _, ∀ s : (_) -> _, update(x, z, s, x) == z"), t8))
}

///|
/// `UPDATE_SAME`
pub fn update_same() -> @kernel.Thm {
  thm_store.get("UPDATE_SAME")
}

///|
/// CORRECTNESS_THEOREM
fn step_14() -> Unit raise {
  let t10 = @equal.gsym(@class.skolem_thm())
  let t11 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Num) < (y : Num) → x < y + 1 && !(x == y)) && x < x + 1")), cellth(), update_same(), update_different(), t10, @theorems.exists_refl()]))
  let t9 = @simp.rewrite_tac(@list.List([e_def(), s_def(), s_p_def(), update_def(), c_def(), s_p_append()]))
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(exp_induct()), t9), t11)
  thm_store.set("CORRECTNESS_THEOREM", @tactics.prove(@term_syntax.parse_term("∀ e : Exp, ∀ map : (List[Char]) -> Num, ∀ s : (List[Char]) -> Num, ∀ s' : (Cell) -> Num, ∀ r : Num, (∀ v : List[Char], map(v) < r) → (∀ v : List[Char], s(v) == s'(Reg(map(v)))) → S'(C(e, map, r), s', Acc) == E(e, s) && (∀ x : Num, x < r → S'(C(e, map, r), s', Reg(x)) == s'(Reg(x)))"), t12))
}

///|
/// `CORRECTNESS_THEOREM`
pub fn correctness_theorem() -> @kernel.Thm {
  thm_store.get("CORRECTNESS_THEOREM")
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
}
