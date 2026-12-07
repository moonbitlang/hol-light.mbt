// Translated from upstream Rqe/list_rewrites.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Rqe/list_rewrites")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// NOT_NIL
fn step_1() -> Unit raise {
  let t1 = @meson.asm_meson_tac(@list.List([@lists.thm("NOT_CONS_NIL")]))
  let t2 = @meson.meson_tac(@list.List([@lists.thm("list_CASES")]))
  let t3 = @list.List([@tactics.then_tac(@tactics.strip_tac, @tactics.eq_tac), t2, @tactics.strip_tac, t1])
  thm_store.set("NOT_NIL", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[A], !(l == NIL) == (∃ h : A, ∃ t : List[A], l == CONS(h, t))"), t3))
}

///|
/// LIST_REWRITES
fn step_2() -> Unit {
  list_rewrites_c.set(Ref::{ val: @list.List([@lists.thm("NOT_CONS_NIL"), @lists.thm("HD"), @lists.thm("TL"), @lists.thm("CONS_11"), @lists.thm("LENGTH"), @lists.thm("LAST"), @lists.thm("list_CASES"), thm_store.get("NOT_NIL")]) })
}

///|
let list_rewrites_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("LIST_REWRITES")

///|
/// `LIST_REWRITES`
pub fn list_rewrites() -> Ref[@list.List[@kernel.Thm]] {
  list_rewrites_c.get()
}

///|
/// LIST_SIMP_TAC
fn step_3() -> Unit raise {
  list_simp_tac_c.set(@simp.rewrite_tac(list_rewrites().val))
}

///|
let list_simp_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("LIST_SIMP_TAC")

///|
/// `LIST_SIMP_TAC`
pub fn list_simp_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (list_simp_tac_c.get())(x)
}

///|
/// `extend_list_rewrites`
pub fn extend_list_rewrites(x4 : @list.List[@kernel.Thm]) -> Unit {
  let l = x4
  {
    list_rewrites().val = (list_rewrites().val).concat(l)
    ()
  }
}

///|
/// Rqe/list_rewrites.ml:36
fn step_4() -> Unit {
  let t5 = @rewrites.basic_rewrites().val
  {
    @rewrites.basic_rewrites().val = (list_rewrites().val).concat(t5)
    ()
  }
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
}
