// Translated from upstream GL/misc.ml; edit this file directly.

///|
/// `THEN_GTCL`
pub fn then_gtcl(x1 : ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise, x2 : ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise, x3 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise, x4 : @kernel.Thm) -> @tactics.Tactic raise {
  let _ as ttcl1 = x1
  let _ as ttcl2 = x2
  let ttac = x3
  let th = x4
  let t6 = ttcl2(ttac)(th)
  @tactics.then_tac(ttcl1(ttac)(th), t6)
}

///|
/// `ORELSE_GTCL`
pub fn orelse_gtcl(x7 : ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise, x8 : ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise, x9 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise, x10 : @kernel.Thm) -> @tactics.Tactic raise {
  let _ as ttcl1 = x7
  let _ as ttcl2 = x8
  let ttac = x9
  let th = x10
  let t12 = ttcl2(ttac)(th)
  @tactics.orelse_tac(ttcl1(ttac)(th), t12)
}

///|
/// `REPEAT_GTCL`
pub fn repeat_gtcl(x13 : ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> ((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise, x14 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise, x15 : @kernel.Thm, x16 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let _ as ttcl = x13
  let ttac = x14
  let th = x15
  let g = x16
  try {
    ttcl(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      fn(x20 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        ((x17 : @kernel.Thm, x18 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => repeat_gtcl(ttcl, ttac, x17, x18))(x19, x20)
      }
    })(th)(g)
  } catch {
    Failure(_) => ttac(th)(g)
    e => raise e
  }
}

///|
/// `LABEL_ASM_CASES_TAC`
pub fn label_asm_cases_tac(x21 : String, x22 : @kernel.Term) -> @tactics.Tactic raise {
  let s = x21
  let tm = x22
  let t28 = @tactics.pop_assum(fn(x25 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s26 = ((x24 : @kernel.Thm) => @tactics.label_tac(s, x24))(x25)
    fn(x27 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s26(x27)
    }
  })
  @tactics.then_tac(@class.asm_cases_tac(tm), t28)
}

///|
/// FLATMAP
fn step_1() -> Unit raise {
  let t29 = @term_syntax.parse_term("(∀ f : (A) -> List[B], (FLATMAP : ((A) -> List[B], List[A]) -> List[B])(f, NIL) == NIL) && (∀ f : (A) -> List[B], ∀ h : A, ∀ t : List[A], FLATMAP(f, CONS(h, t)) == APPEND(f(h), FLATMAP(f, t)))")
  flatmap_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t29))
}

///|
let flatmap_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLATMAP")

///|
/// `FLATMAP`
pub fn flatmap() -> @kernel.Thm {
  flatmap_c.get()
}

///|
/// MEM_FLATMAP
fn step_2() -> Unit raise {
  let t31 = @meson.meson_tac(@list.List([]))
  let t30 = @simp.asm_rewrite_tac(@list.List([flatmap(), @lists.mem(), @lists.mem_append()]))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @lists.list_induct_tac), t30), t31)
  mem_flatmap_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : B, ∀ f : (A) -> List[B], ∀ l : List[A], MEM(x, FLATMAP(f, l)) == (∃ y : A, MEM(y, l) && MEM(x, f(y)))"), t32))
}

///|
let mem_flatmap_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MEM_FLATMAP")

///|
/// `MEM_FLATMAP`
pub fn mem_flatmap() -> @kernel.Thm {
  mem_flatmap_c.get()
}

///|
/// LISTDIFF
fn step_3() -> Unit raise {
  listdiff_c.set(@pair.new_definition(@term_syntax.parse_term("(LISTDIFF : (List[A], List[A]) -> List[A])((l : List[A]), (m : List[A])) == FILTER((x : A) => !MEM(x, m), l)")))
}

///|
let listdiff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LISTDIFF")

///|
/// `LISTDIFF`
pub fn listdiff() -> @kernel.Thm {
  listdiff_c.get()
}

///|
/// MEM_LISTDIFF
fn step_4() -> Unit raise {
  let t33 = @meson.meson_tac(@list.List([]))
  let t34 = @tactics.then_tac(@simp.rewrite_tac(@list.List([listdiff(), @lists.mem_filter()])), t33)
  mem_listdiff_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : A, ∀ l : List[A], ∀ m : List[A], MEM(x, LISTDIFF(l, m)) == (MEM(x, l) && !MEM(x, m))"), t34))
}

///|
let mem_listdiff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MEM_LISTDIFF")

///|
/// `MEM_LISTDIFF`
pub fn mem_listdiff() -> @kernel.Thm {
  mem_listdiff_c.get()
}

///|
/// GL/misc.ml:53
fn step_5() -> Unit raise {
  @printer.parse_as_infix("SUBLIST", @printer.get_infix_status("SUBSET"))
}

///|
/// SUBLIST
fn step_6() -> Unit raise {
  sublist_c.set(@pair.new_definition(@term_syntax.parse_term("(SUBLIST : (List[A], List[A]) -> Bool)((l : List[A]), (m : List[A])) == (∀ x : A, MEM(x, l) → MEM(x, m))")))
}

///|
let sublist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBLIST")

///|
/// `SUBLIST`
pub fn sublist() -> @kernel.Thm {
  sublist_c.get()
}

///|
/// NIL_NOT_MEM
fn step_7() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([]))
  let t35 = @simp.rewrite_tac(@list.List([@lists.mem(), @lists.not_cons_nil()]))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.struct_cases_tac(@bool.spec(@term_syntax.parse_term("(l : List[A])"), @lists.list_cases()))), t35), t36)
  nil_not_mem_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], (l == NIL) == (∀ x : A, !MEM(x, l))"), t37))
}

///|
let nil_not_mem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NIL_NOT_MEM")

///|
/// `NIL_NOT_MEM`
pub fn nil_not_mem() -> @kernel.Thm {
  nil_not_mem_c.get()
}

///|
/// SUBLIST_NIL
fn step_8() -> Unit raise {
  let t38 = @simp.rewrite_tac(@list.List([sublist(), @lists.mem(), nil_not_mem()]))
  sublist_nil_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], SUBLIST(l, NIL) == (l == NIL)"), t38))
}

///|
let sublist_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBLIST_NIL")

///|
/// `SUBLIST_NIL`
pub fn sublist_nil() -> @kernel.Thm {
  sublist_nil_c.get()
}

///|
/// NIL_SUBLIST
fn step_9() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([sublist(), @lists.mem()]))
  nil_sublist_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], SUBLIST(NIL, l)"), t39))
}

///|
let nil_sublist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NIL_SUBLIST")

///|
/// `NIL_SUBLIST`
pub fn nil_sublist() -> @kernel.Thm {
  nil_sublist_c.get()
}

///|
/// SUBLIST_REFL
fn step_10() -> Unit raise {
  let t40 = @simp.rewrite_tac(@list.List([sublist()]))
  sublist_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], SUBLIST(l, l)"), t40))
}

///|
let sublist_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBLIST_REFL")

///|
/// `SUBLIST_REFL`
pub fn sublist_refl() -> @kernel.Thm {
  sublist_refl_c.get()
}

///|
/// CONS_SUBLIST
fn step_11() -> Unit raise {
  let t41 = @meson.meson_tac(@list.List([]))
  let t42 = @tactics.then_tac(@simp.rewrite_tac(@list.List([sublist(), @lists.mem()])), t41)
  cons_sublist_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : A, ∀ t : List[A], ∀ l : List[A], SUBLIST(CONS(h, t), l) == (MEM(h, l) && SUBLIST(t, l))"), t42))
}

///|
let cons_sublist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONS_SUBLIST")

///|
/// `CONS_SUBLIST`
pub fn cons_sublist() -> @kernel.Thm {
  cons_sublist_c.get()
}

///|
/// SUBLIST_TRANS
fn step_12() -> Unit raise {
  let t43 = @meson.meson_tac(@list.List([]))
  let t44 = @tactics.then_tac(@simp.rewrite_tac(@list.List([sublist()])), t43)
  sublist_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[_], ∀ m : List[_], ∀ n : List[_], SUBLIST(l, m) && SUBLIST(m, n) → SUBLIST(l, n)"), t44))
}

///|
let sublist_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBLIST_TRANS")

///|
/// `SUBLIST_TRANS`
pub fn sublist_trans() -> @kernel.Thm {
  sublist_trans_c.get()
}

///|
/// LISTDIFF_SUBLIST
fn step_13() -> Unit raise {
  let t45 = @meson.meson_tac(@list.List([]))
  let t46 = @tactics.then_tac(@simp.rewrite_tac(@list.List([sublist(), mem_listdiff()])), t45)
  listdiff_sublist_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], ∀ m : List[A], SUBLIST(LISTDIFF(m, l), m)"), t46))
}

///|
let listdiff_sublist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LISTDIFF_SUBLIST")

///|
/// `LISTDIFF_SUBLIST`
pub fn listdiff_sublist() -> @kernel.Thm {
  listdiff_sublist_c.get()
}

///|
/// NOREPETITION
fn step_14() -> Unit raise {
  norepetition_c.set(@pair.new_definition(@term_syntax.parse_term("(NOREPETITION : (List[A]) -> Bool)((l : List[A])) == PAIRWISE((x : A) => (y : A) => !(x == y), l)")))
}

///|
let norepetition_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOREPETITION")

///|
/// `NOREPETITION`
pub fn norepetition() -> @kernel.Thm {
  norepetition_c.get()
}

///|
/// NOREPETITION_CLAUSES
fn step_15() -> Unit raise {
  let t47 = @meson.meson_tac(@list.List([]))
  let t48 = @tactics.then_tac(@simp.rewrite_tac(@list.List([norepetition(), @lists.pairwise(), @equal.gsym(@lists.all_mem())])), t47)
  norepetition_clauses_c.set(@tactics.prove(@term_syntax.parse_term("(NOREPETITION : (List[_]) -> Bool)((NIL : List[_])) && (∀ h : A, ∀ t : List[A], NOREPETITION(CONS(h, t)) == (!MEM(h, t) && NOREPETITION(t)))"), t48))
}

///|
let norepetition_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOREPETITION_CLAUSES")

///|
/// `NOREPETITION_CLAUSES`
pub fn norepetition_clauses() -> @kernel.Thm {
  norepetition_clauses_c.get()
}

///|
/// NOREPETITION_LIST_OF_SET
fn step_16() -> Unit raise {
  let t51 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@sets.finite_has_size())]))
  let t50 = @simp.asm_simp_tac(@list.List([@sets.set_of_list_of_set(), @sets.length_list_of_set()]))
  let t49 = @simp.rewrite_tac(@list.List([norepetition(), @equal.gsym(@sets.has_size_set_of_list())]))
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall s; s"), t49), t50), t51)
  norepetition_list_of_set_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → NOREPETITION(list_of_set(s))"), t52))
}

///|
let norepetition_list_of_set_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOREPETITION_LIST_OF_SET")

///|
/// `NOREPETITION_LIST_OF_SET`
pub fn norepetition_list_of_set() -> @kernel.Thm {
  norepetition_list_of_set_c.get()
}

///|
/// EXISTS_NOREPETITION
fn step_17() -> Unit raise {
  let t55 = @simp.simp_tac(@list.List([@sets.mem_list_of_set(), @sets.finite_set_of_list(), @sets.in_set_of_list()]))
  let t54 = @simp.rewrite_tac(@list.List([sublist()]))
  let t53 = @simp.simp_tac(@list.List([norepetition_list_of_set(), @sets.finite_set_of_list()]))
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.exists_tac(@term_syntax.parse_term("list_of_set(set_of_list((l : List[A])))"))), t53), t54), t55)
  exists_norepetition_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], ∃ m : List[A], NOREPETITION(m) && SUBLIST(l, m) && SUBLIST(m, l)"), t56))
}

///|
let exists_norepetition_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EXISTS_NOREPETITION")

///|
/// `EXISTS_NOREPETITION`
pub fn exists_norepetition() -> @kernel.Thm {
  exists_norepetition_c.get()
}

///|
/// NOREPETION_FILTER
fn step_18() -> Unit raise {
  let t57 = @simp.asm_simp_tac(@list.List([norepetition_clauses(), @lists.filter(), @class.cond_elim_thm(), @lists.mem_filter()]))
  let t58 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t57)
  norepetion_filter_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (A) -> Bool, ∀ l : List[A], NOREPETITION(l) → NOREPETITION(FILTER(P, l))"), t58))
}

///|
let norepetion_filter_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOREPETION_FILTER")

///|
/// `NOREPETION_FILTER`
pub fn norepetion_filter() -> @kernel.Thm {
  norepetion_filter_c.get()
}

///|
/// DELETE_HAS_SIZE
fn step_19() -> Unit raise {
  let t67 = @meson.asm_meson_tac(@list.List([@sets.member_not_empty()]))
  let t66 = @simp.asm_simp_tac(@list.List([@sets.card_eq_0()]))
  let t65 = @tactics.subgoal_then(@term_syntax.parse_term("!(CARD((s : (A) -> Bool)) == 0)"), fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x63
    @tactics.then_tac(@tactics.mp_tac(th), @int.arith_tac)
  })
  let t62 = @simp.asm_rewrite_tac(@list.List([]))
  let t61 = @simp.asm_simp_tac(@list.List([@sets.card_delete()]))
  let t60 = @class.asm_cases_tac(@term_syntax.parse_term("FINITE((s : (A) -> Bool))"))
  let t59 = @simp.rewrite_tac(@list.List([@sets.has_size(), @sets.finite_delete()]))
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t59), t60), t61), @class.cond_cases_tac), t62), t65), t66), t67)
  delete_has_size_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ a : A, ∀ n : Num, HAS_SIZE(DELETE(s, a), n) == (IN(a, s) && HAS_SIZE(s, SUC(n)) || !IN(a, s) && HAS_SIZE(s, n))"), t68))
}

///|
let delete_has_size_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DELETE_HAS_SIZE")

///|
/// `DELETE_HAS_SIZE`
pub fn delete_has_size() -> @kernel.Thm {
  delete_has_size_c.get()
}

///|
/// HAS_SIZE_LENGTH_EQ
fn step_20() -> Unit raise {
  let t102 = @simp.asm_simp_tac(@list.List([@sets.has_size_cross()]))
  let t103 = @list.List([@simp.simp_tac(@list.List([@pair.forall_pair_thm(), @pair.uncurry_def(), @lists.cons_11(), @pair.pair_eq()])), t102])
  let t101 = @tactics.match_mp_tac(@sets.has_size_image_inj())
  let t99 = @meson.meson_tac(@list.List([]))
  let t98 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @pair.uncurry_def(), @lists.length(), @nums.suc_inj(), @lists.mem()]))
  let t97 = @simp.rewrite_tac(@list.List([@sets.forall_in_cross(), @theorems.imp_conj(), @theorems.right_forall_imp_thm(), @sets.forall_in_gspec()]))
  let t95 = @meson.meson_tac(@list.List([]))
  let t94 = @simp.rewrite_tac(@list.List([@sets.in_image(), @pair.exists_pair_thm(), @pair.uncurry_def(), @ind_types.injectivity("list"), @sets.in_cross(), @sets.in_elim_thm()]))
  let t93 = @simp.rewrite_tac(@list.List([@lists.length(), @nums.not_suc(), @nums.suc_inj(), @lists.mem()]))
  let t92 = @ind_types.cases("list")
  let t96 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.struct_cases_tac(@bool.ispec(@term_syntax.parse_term("(l : List[A])"), t92))), t93), t94), t95), @tactics.all_tac])
  let t100 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.subset_antisym_eq()), @sets.subset(), @sets.forall_in_gspec(), @sets.forall_in_image()])), @tactics.conj_tac), t96), t97), t98), t99), @tactics.all_tac])
  let t91 = @tactics.subgoal_then(@term_syntax.parse_term("{(l : List[A]) | LENGTH(l) == SUC((n : Num)) && (∀ x : A, MEM(x, l) → IN(x, (s : (A) -> Bool)))} == IMAGE(UNCURRY(CONS), CROSS(s, {(l : List[A]) | LENGTH(l) == n && (∀ x : A, MEM(x, l) → IN(x, s))}))"), fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s89 = @tactics.subst1_tac(x88)
    fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s89(x90)
    }
  })
  let t87 = @list.List([@simp.rewrite_tac(@list.List([@arith.exp()])), @tactics.all_tac])
  let t86 = @tactics.subgoal_then(@term_syntax.parse_term("EXP((m : Num), SUC((n : Num))) == m * EXP(m, n)"), fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s84 = @tactics.subst1_tac(x83)
    fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s84(x85)
    }
  })
  let t81 = @meson.meson_tac(@list.List([@lists.mem()]))
  let t80 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_sing(), @sets.in_elim_thm()]))
  let t79 = @simp.rewrite_tac(@list.List([@sets.not_in_empty(), @lists.length_eq_nil()]))
  let t77 = @term_syntax.parse_term("({} : (List[A]) -> Bool)")
  let t78 = @tactics.map_every(fn(x74 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s75 = @tactics.exists_tac(x74)
    fn(x76 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s75(x76)
    }
  }, @list.List([@term_syntax.parse_term("(NIL : List[A])"), t77]))
  let t73 = @simp.rewrite_tac(@list.List([@sets.has_size_clauses()]))
  let t72 = @list.List([@simp.rewrite_tac(@list.List([@arith.exp(), @arith.one()])), @tactics.all_tac])
  let t82 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("EXP((m : Num), 0) == SUC(0)"), fn(x70 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x70
    @simp.rewrite_tac(@list.List([th]))
  }), t72), t73), t78), t79), t80), t81), @tactics.all_tac])
  let t69 = @theorems.intro_tac("s")
  let t104 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.fix_tac("s m"), @nums.induct_tac), t69), t82), t86), t87), t91), t100), t101), @tactics.conj_tac), t103)
  has_size_length_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) → HAS_SIZE({(l : List[A]) | LENGTH(l) == n && (∀ x : A, MEM(x, l) → IN(x, s))}, EXP(m, n))"), t104))
}

///|
let has_size_length_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_SIZE_LENGTH_EQ")

///|
/// `HAS_SIZE_LENGTH_EQ`
pub fn has_size_length_eq() -> @kernel.Thm {
  has_size_length_eq_c.get()
}

///|
/// FINITE_LENGTH_EQ
fn step_21() -> Unit raise {
  let t105 = @meson.meson_tac(@list.List([@sets.has_size(), has_size_length_eq()]))
  finite_length_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ n : Num, FINITE(s) → FINITE({(l : List[A]) | LENGTH(l) == n && (∀ x : A, MEM(x, l) → IN(x, s))})"), t105))
}

///|
let finite_length_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_LENGTH_EQ")

///|
/// `FINITE_LENGTH_EQ`
pub fn finite_length_eq() -> @kernel.Thm {
  finite_length_eq_c.get()
}

///|
/// FINITE_LENGTH_LE
fn step_22() -> Unit raise {
  let t111 = @meson.asm_meson_tac(@list.List([]))
  let t110 = @simp.rewrite_tac(@list.List([@iterate.in_numseg(), @sets.in_elim_thm(), @arith.le_0()]))
  let t109 = @tactics.repeat_tac(@tactics.strip_tac)
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_gspec(), @sets.in_unions(), @sets.exists_in_image()])), t109), t110), t111)
  let t108 = @simp.asm_simp_tac(@list.List([@sets.finite_image(), @iterate.finite_numseg(), finite_length_eq()]))
  let t113 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.finite_unions(), @sets.forall_in_image()])), t108), t112])
  let t107 = @tactics.exists_tac(@term_syntax.parse_term("UNIONS(IMAGE((k : Num) => {(l : List[A]) | LENGTH(l) == k && (∀ x : A, MEM(x, l) → IN(x, (s : (A) -> Bool)))}, op_dot_dot(0, (n : Num))))"))
  let t106 = @tactics.match_mp_tac(@sets.finite_subset())
  let t114 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t106), t107), @tactics.conj_tac), t113)
  finite_length_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ n : Num, FINITE(s) → FINITE({(l : List[A]) | LENGTH(l) <= n && (∀ x : A, MEM(x, l) → IN(x, s))})"), t114))
}

///|
let finite_length_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_LENGTH_LE")

///|
/// `FINITE_LENGTH_LE`
pub fn finite_length_le() -> @kernel.Thm {
  finite_length_le_c.get()
}

///|
/// LENGTH_NOREPETITION
fn step_23() -> Unit raise {
  let t123 = @meson.asm_meson_tac(@list.List([]))
  let t122 = @simp.asm_simp_tac(@list.List([delete_has_size(), @sets.in_delete()]))
  let t121 = @tactics.exists_tac(@term_syntax.parse_term("DELETE((s : (A) -> Bool), (h : A))"))
  let t120 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t119 = @simp.rewrite_tac(@list.List([@lists.mem(), norepetition_clauses(), @arith.le_suc()]))
  let t118 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t116 = @simp.rewrite_tac(@list.List([@lists.length(), @arith.le_0()]))
  let t115 = @meson.meson_tac(@list.List([nil_not_mem(), @sets.not_in_empty()]))
  let t124 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.has_size_clauses(), @arith.le(), @lists.length_eq_nil()])), t115), @tactics.all_tac])), @lists.list_induct_tac), t116), t118), @tactics.gen_tac), t119), @tactics.strip_tac), t120), t121), t122), t123)
  length_norepetition_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ l : List[A], ∀ s : (A) -> Bool, HAS_SIZE(s, n) && (∀ x : A, MEM(x, l) → IN(x, s)) && NOREPETITION(l) → LENGTH(l) <= n"), t124))
}

///|
let length_norepetition_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_NOREPETITION")

///|
/// `LENGTH_NOREPETITION`
pub fn length_norepetition() -> @kernel.Thm {
  length_norepetition_c.get()
}

///|
/// FINITE_NOREPETITION
fn step_24() -> Unit raise {
  let t129 = @meson.asm_meson_tac(@list.List([length_norepetition(), @sets.finite_has_size()]))
  let t128 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t127 = @list.List([@simp.asm_simp_tac(@list.List([finite_length_le()])), @tactics.all_tac])
  let t126 = @tactics.exists_tac(@term_syntax.parse_term("{(l : List[A]) | LENGTH(l) <= CARD((s : (A) -> Bool)) && (∀ x : A, MEM(x, l) → IN(x, s))}"))
  let t125 = @tactics.match_mp_tac(@sets.finite_subset())
  let t130 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t125), t126), @tactics.conj_tac), t127), t128), t129)
  finite_norepetition_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ n : _, FINITE(s) → FINITE({(l : List[A]) | NOREPETITION(l) && (∀ x : A, MEM(x, l) → IN(x, s))})"), t130))
}

///|
let finite_norepetition_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_NOREPETITION")

///|
/// `FINITE_NOREPETITION`
pub fn finite_norepetition() -> @kernel.Thm {
  finite_norepetition_c.get()
}

///|
/// FINITE_CHAR
fn step_25() -> Unit raise {
  let t147 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.cross_univ()), @sets.finite_cross_eq(), @sets.finite_bool()]))
  let t146 = @tactics.match_mp_tac(@sets.finite_image())
  let t144 = @simp.asm_rewrite_tac(@list.List([]))
  let t143 = @tactics.exists_tac(@term_syntax.parse_term("((b0 : Bool), (b1 : Bool), (b2 : Bool), (b3 : Bool), (b4 : Bool), (b5 : Bool), (b6 : Bool), (b7 : Bool))"))
  let t140 = @ind_types.cases("char")
  let t141 = @bool.spec(@term_syntax.parse_term("(c : Char)"), t140)
  let t142 = @theorems.destruct_tac("@b0 b1 b2 b3 b4 b5 b6 b7. c")(t141)
  let t139 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Char)"))
  let t145 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_univ(), @sets.in_image()])), t139), t142), t143), t144), @tactics.all_tac])
  let t138 = @term_syntax.parse_term("UNIV == IMAGE(GABS((f : ((Bool, Bool, Bool, Bool, Bool, Bool, Bool, Bool)) -> Char) => ∀ b0 : Bool, ∀ b1 : Bool, ∀ b2 : Bool, ∀ b3 : Bool, ∀ b4 : Bool, ∀ b5 : Bool, ∀ b6 : Bool, ∀ b7 : Bool, GEQ(f((b0, b1, b2, b3, b4, b5, b6, b7)), ASCII(b0, b1, b2, b3, b4, b5, b6, b7))), UNIV)")
  let t148 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl((fn(x131 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x132 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s133 = @tactics.subgoal_then(x131, x132)
      fn(x134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s133(x134)
      }
    }
  })(t138)(fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s136 = @tactics.subst1_tac(x135)
    fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s136(x137)
    }
  }), t145), t146), t147)
  finite_char_v1_c.set(@tactics.prove(@term_syntax.parse_term("(FINITE : ((Char) -> Bool) -> Bool)((UNIV : (Char) -> Bool))"), t148))
}

///|
let finite_char_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_CHAR")

///|
/// `FINITE_CHAR`
pub fn finite_char_v1() -> @kernel.Thm {
  finite_char_v1_c.get()
}

///|
/// HAS_SIZE_CHAR
fn step_26() -> Unit raise {
  let t168 = @meson.meson_tac(@list.List([@sets.has_size_cross(), @sets.has_size_bool()]))
  let t166 = @equal.gsym(@sets.cross_univ())
  let t167 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_num.num_reduce_conv(@term_syntax.parse_term("2 * (2 * (2 * (2 * (2 * (2 * (2 * 2))))))"))), t166]))
  let t165 = @list.List([@simp.rewrite_tac(@list.List([@sets.in_univ(), @pair.forall_pair_thm(), @ind_types.injectivity("char"), @pair.pair_eq()])), @tactics.all_tac])
  let t164 = @tactics.match_mp_tac(@sets.has_size_image_inj())
  let t162 = @simp.asm_rewrite_tac(@list.List([]))
  let t161 = @tactics.exists_tac(@term_syntax.parse_term("((b0 : Bool), (b1 : Bool), (b2 : Bool), (b3 : Bool), (b4 : Bool), (b5 : Bool), (b6 : Bool), (b7 : Bool))"))
  let t158 = @ind_types.cases("char")
  let t159 = @bool.spec(@term_syntax.parse_term("(c : Char)"), t158)
  let t160 = @theorems.destruct_tac("@b0 b1 b2 b3 b4 b5 b6 b7. c")(t159)
  let t157 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Char)"))
  let t163 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_univ(), @sets.in_image()])), t157), t160), t161), t162), @tactics.all_tac])
  let t156 = @term_syntax.parse_term("UNIV == IMAGE(GABS((f : ((Bool, Bool, Bool, Bool, Bool, Bool, Bool, Bool)) -> Char) => ∀ b0 : Bool, ∀ b1 : Bool, ∀ b2 : Bool, ∀ b3 : Bool, ∀ b4 : Bool, ∀ b5 : Bool, ∀ b6 : Bool, ∀ b7 : Bool, GEQ(f((b0, b1, b2, b3, b4, b5, b6, b7)), ASCII(b0, b1, b2, b3, b4, b5, b6, b7))), UNIV)")
  let t169 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl((fn(x149 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x150 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s151 = @tactics.subgoal_then(x149, x150)
      fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s151(x152)
      }
    }
  })(t156)(fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s154 = @tactics.subst1_tac(x153)
    fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s154(x155)
    }
  }), t163), t164), @tactics.conj_tac), t165), t167), t168)
  has_size_char_c.set(@tactics.prove(@term_syntax.parse_term("(HAS_SIZE : ((Char) -> Bool, Num) -> Bool)((UNIV : (Char) -> Bool), 256)"), t169))
}

///|
let has_size_char_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_SIZE_CHAR")

///|
/// `HAS_SIZE_CHAR`
pub fn has_size_char() -> @kernel.Thm {
  has_size_char_c.get()
}

///|
/// FINITE_CHAR
fn step_27() -> Unit raise {
  let t170 = @meson.meson_tac(@list.List([has_size_char(), @sets.has_size()]))
  finite_char_c.set(@tactics.prove(@term_syntax.parse_term("(FINITE : ((Char) -> Bool) -> Bool)((UNIV : (Char) -> Bool))"), t170))
}

///|
let finite_char_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_CHAR")

///|
/// `FINITE_CHAR`
pub fn finite_char() -> @kernel.Thm {
  finite_char_c.get()
}

///|
/// COUNTABLE_CHAR
fn step_28() -> Unit raise {
  let t171 = @simp.simp_tac(@list.List([finite_char(), @card.finite_imp_countable()]))
  countable_char_c.set(@tactics.prove(@term_syntax.parse_term("(COUNTABLE : ((Char) -> Bool) -> Bool)((UNIV : (Char) -> Bool))"), t171))
}

///|
let countable_char_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COUNTABLE_CHAR")

///|
/// `COUNTABLE_CHAR`
pub fn countable_char() -> @kernel.Thm {
  countable_char_c.get()
}

///|
/// COUNTABLE_STRING
fn step_29() -> Unit raise {
  let t172 = @simp.simp_tac(@list.List([countable_char(), @card.countable_list()]))
  countable_string_c.set(@tactics.prove(@term_syntax.parse_term("(COUNTABLE : ((List[Char]) -> Bool) -> Bool)((UNIV : (List[Char]) -> Bool))"), t172))
}

///|
let countable_string_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COUNTABLE_STRING")

///|
/// `COUNTABLE_STRING`
pub fn countable_string() -> @kernel.Thm {
  countable_string_c.get()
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
}
