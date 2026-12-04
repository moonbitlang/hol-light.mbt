// Translated from upstream Permutation/permutation.ml; edit this file directly.

///|
/// REVPERM
fn step_1() -> Unit raise {
  revperm_c.set(@define.define_(@term_syntax.parse_term("(REVPERM : (Num) -> List[Num])(0) == NIL && REVPERM(SUC((n : Num))) == CONS(n, REVPERM(n))")))
}

///|
let revperm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REVPERM")

///|
/// `REVPERM`
pub fn revperm() -> @kernel.Thm {
  revperm_c.get()
}

///|
/// MEM_REVPERM
fn step_2() -> Unit raise {
  let t1 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([revperm(), @lists.mem(), @arith.lt()])))
  mem_revperm_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, MEM(m, REVPERM(n)) == (m < n)"), t1))
}

///|
let mem_revperm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MEM_REVPERM")

///|
/// `MEM_REVPERM`
pub fn mem_revperm() -> @kernel.Thm {
  mem_revperm_c.get()
}

///|
/// LIST_UNIQ_REVPERM
fn step_3() -> Unit raise {
  let t2 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([revperm(), @morelist.list_uniq(), mem_revperm()]))), @int.arith_tac)
  list_uniq_revperm_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, LIST_UNIQ(REVPERM(n))"), t2))
}

///|
let list_uniq_revperm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_UNIQ_REVPERM")

///|
/// `LIST_UNIQ_REVPERM`
pub fn list_uniq_revperm() -> @kernel.Thm {
  list_uniq_revperm_c.get()
}

///|
/// DELETE1_REVPERM
fn step_4() -> Unit raise {
  let t3 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([revperm(), @morelist.delete1(), @lists.mem()])))
  delete1_revperm_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, DELETE1(n, REVPERM(SUC(n))) == REVPERM(n)"), t3))
}

///|
let delete1_revperm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DELETE1_REVPERM")

///|
/// `DELETE1_REVPERM`
pub fn delete1_revperm() -> @kernel.Thm {
  delete1_revperm_c.get()
}

///|
/// COUNT_REVPERM
fn step_5() -> Unit raise {
  let t4 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([revperm(), @morelist.count()]))), @int.arith_tac)
  count_revperm_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ i : Num, COUNT(i, REVPERM(n)) == (if i < n { 1 } else { 0 })"), t4))
}

///|
let count_revperm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COUNT_REVPERM")

///|
/// `COUNT_REVPERM`
pub fn count_revperm() -> @kernel.Thm {
  count_revperm_c.get()
}

///|
/// SET_OF_LIST_REVPERM
fn step_6() -> Unit raise {
  let t5 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([revperm(), @sets.set_of_list(), @arith.lt(), @sets.empty_gspec(), @sets.extension(), @sets.in_insert(), @sets.in_elim_thm(), @sets.not_in_empty()])))
  set_of_list_revperm_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, set_of_list(REVPERM(n)) == {(m : Num) | m < n}"), t5))
}

///|
let set_of_list_revperm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_REVPERM")

///|
/// `SET_OF_LIST_REVPERM`
pub fn set_of_list_revperm() -> @kernel.Thm {
  set_of_list_revperm_c.get()
}

///|
/// PERMUTATION
fn step_7() -> Unit raise {
  permutation_c.set(@pair.new_definition(@term_syntax.parse_term("∀ l : List[Num], (PERMUTATION : (List[Num]) -> Bool)(l) == PERMUTED(REVPERM(LENGTH(l)), l)")))
}

///|
let permutation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTATION")

///|
/// `PERMUTATION`
pub fn permutation() -> @kernel.Thm {
  permutation_c.get()
}

///|
/// PERMUTATION_NIL
fn step_8() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([permutation(), @lists.length(), revperm(), @permuted.permuted_rules()]))
  permutation_nil_c.set(@tactics.prove(@term_syntax.parse_term("PERMUTATION(NIL)"), t6))
}

///|
let permutation_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTATION_NIL")

///|
/// `PERMUTATION_NIL`
pub fn permutation_nil() -> @kernel.Thm {
  permutation_nil_c.get()
}

///|
/// PERMUTATION_LIST_UNIQ
fn step_9() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([permutation(), @permuted.permuted_list_uniq(), list_uniq_revperm()]))
  permutation_list_uniq_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) → LIST_UNIQ(l)"), t7))
}

///|
let permutation_list_uniq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTATION_LIST_UNIQ")

///|
/// `PERMUTATION_LIST_UNIQ`
pub fn permutation_list_uniq() -> @kernel.Thm {
  permutation_list_uniq_c.get()
}

///|
/// PERMUTATION_MEM
fn step_10() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([mem_revperm(), @permuted.permuted_mem()]))
  let t9 = @tactics.then_tac(@simp.rewrite_tac(@list.List([permutation()])), t8)
  permutation_mem_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) → (∀ i : Num, MEM(i, l) == (i < LENGTH(l)))"), t9))
}

///|
let permutation_mem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTATION_MEM")

///|
/// `PERMUTATION_MEM`
pub fn permutation_mem() -> @kernel.Thm {
  permutation_mem_c.get()
}

///|
/// PERMUTATION_COUNT
fn step_11() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([]))
  let t11 = @tactics.then_tac(@simp.rewrite_tac(@list.List([permutation(), @permuted.permuted_count(), count_revperm()])), t10)
  permutation_count_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) == (∀ x : Num, COUNT(x, l) == (if x < LENGTH(l) { 1 } else { 0 }))"), t11))
}

///|
let permutation_count_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTATION_COUNT")

///|
/// `PERMUTATION_COUNT`
pub fn permutation_count() -> @kernel.Thm {
  permutation_count_c.get()
}

///|
/// LIST_UNIQ_PERMUTED_SET_OF_LIST
fn step_12() -> Unit raise {
  let t15 = @meson.meson_tac(@list.List([]))
  let t14 = @simp.asm_rewrite_tac(@list.List([]))
  let t13 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_set_of_list(), @permuted.permuted_count(), @morelist.mem_count()]))
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@morelist.list_uniq_count()])), t12), t13), t14), t15)
  list_uniq_permuted_set_of_list_c.set(@tactics.prove(@term_syntax.parse_term("∀ l1 : List[_], ∀ l2 : List[_], LIST_UNIQ(l1) && LIST_UNIQ(l2) → PERMUTED(l1, l2) == (set_of_list(l1) == set_of_list(l2))"), t16))
}

///|
let list_uniq_permuted_set_of_list_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_UNIQ_PERMUTED_SET_OF_LIST")

///|
/// `LIST_UNIQ_PERMUTED_SET_OF_LIST`
pub fn list_uniq_permuted_set_of_list() -> @kernel.Thm {
  list_uniq_permuted_set_of_list_c.get()
}

///|
/// PERMUTED_LENGTH_MEM
fn step_13() -> Unit raise {
  let t18 = @meson.asm_meson_tac(@list.List([@morelist.list_uniq_card_length(), list_uniq_permuted_set_of_list()]))
  let t17 = @equal.gsym(@sets.extension())
  let t19 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_set_of_list()), t17])), t18)
  permuted_length_mem_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], ∀ l' : List[A], LIST_UNIQ(l) && LENGTH(l) == LENGTH(l') && (∀ x : A, MEM(x, l) == MEM(x, l')) → PERMUTED(l, l')"), t19))
}

///|
let permuted_length_mem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTED_LENGTH_MEM")

///|
/// `PERMUTED_LENGTH_MEM`
pub fn permuted_length_mem() -> @kernel.Thm {
  permuted_length_mem_c.get()
}

///|
/// PERMUTATION_SET_OF_LIST
fn step_14() -> Unit raise {
  let t27 = @simp.asm_simp_tac(@list.List([set_of_list_revperm(), list_uniq_revperm(), list_uniq_permuted_set_of_list()]))
  let t26 = @simp.rewrite_tac(@list.List([@sets.card_numseg_lt()]))
  let t25 = @tactics.first_x_assum(fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s23 = @tactics.subst1_tac(x22)
    fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s23(x24)
    }
  })
  let t28 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@morelist.list_uniq_card_length()])), t25), t26), t27])
  let t21 = @morelist.assert_tac(@term_syntax.parse_term("LIST_UNIQ((l : List[Num]))"))
  let t29 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([permutation()])), t21), t28)
  let t20 = @meson.asm_meson_tac(@list.List([list_uniq_permuted_set_of_list(), permutation(), @permuted.permuted_list_uniq(), list_uniq_revperm()]))
  let t30 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(set_of_list_revperm())])), t20), t29])
  let t31 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), @tactics.disch_tac), t30)
  permutation_set_of_list_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) == (set_of_list(l) == {(n : Num) | n < LENGTH(l)})"), t31))
}

///|
let permutation_set_of_list_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTATION_SET_OF_LIST")

///|
/// `PERMUTATION_SET_OF_LIST`
pub fn permutation_set_of_list() -> @kernel.Thm {
  permutation_set_of_list_c.get()
}

///|
/// MEM_PERMUTATION
fn step_15() -> Unit raise {
  let t35 = @simp.asm_simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.in_set_of_list()]))
  let t34 = @simp.rewrite_tac(@list.List([@sets.finite_set_of_list(), @sets.card_numseg_lt(), @morelist.card_length()]))
  let t33 = @tactics.match_mp_tac(@equal.gsym(@sets.card_subset_le()))
  let t32 = @simp.rewrite_tac(@list.List([permutation_set_of_list()]))
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t32), t33), t34), t35)
  mem_permutation_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], (∀ n : Num, n < LENGTH(l) → MEM(n, l)) → PERMUTATION(l)"), t36))
}

///|
let mem_permutation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MEM_PERMUTATION")

///|
/// `MEM_PERMUTATION`
pub fn mem_permutation() -> @kernel.Thm {
  mem_permutation_c.get()
}

///|
/// LIST_UNIQ_MEM_PERMUTATION
fn step_16() -> Unit raise {
  let t39 = @simp.asm_rewrite_tac(@list.List([@sets.finite_numseg_lt(), @sets.subset(), @sets.in_elim_thm(), @sets.in_set_of_list(), @sets.card_numseg_lt(), @arith.le_refl()]))
  let t38 = @tactics.match_mp_tac(@sets.card_subset_le())
  let t37 = @tactics.repeat_tac(@tactics.strip_tac)
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@morelist.list_uniq_card_length(), permutation_set_of_list()])), t37), t38), t39)
  list_uniq_mem_permutation_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], LIST_UNIQ(l) && (∀ n : Num, MEM(n, l) → n < LENGTH(l)) → PERMUTATION(l)"), t40))
}

///|
let list_uniq_mem_permutation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_UNIQ_MEM_PERMUTATION")

///|
/// `LIST_UNIQ_MEM_PERMUTATION`
pub fn list_uniq_mem_permutation() -> @kernel.Thm {
  list_uniq_mem_permutation_c.get()
}

///|
/// PERMUTATION_UNIQ_LT
fn step_17() -> Unit raise {
  let t41 = @meson.meson_tac(@list.List([permutation_list_uniq(), permutation_mem(), list_uniq_mem_permutation()]))
  permutation_uniq_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) == (LIST_UNIQ(l) && (∀ n : Num, MEM(n, l) → n < LENGTH(l)))"), t41))
}

///|
let permutation_uniq_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTATION_UNIQ_LT")

///|
/// `PERMUTATION_UNIQ_LT`
pub fn permutation_uniq_lt() -> @kernel.Thm {
  permutation_uniq_lt_c.get()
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
}
