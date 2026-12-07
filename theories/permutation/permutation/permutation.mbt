// Translated from upstream Permutation/permutation.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Permutation/permutation")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// REVPERM
fn step_1() -> Unit raise {
  thm_store.set("REVPERM", @define.define_(@term_syntax.parse_term("(REVPERM : (Num) -> List[Num])(0) == NIL && REVPERM(SUC((n : Num))) == CONS(n, REVPERM(n))")))
}

///|
/// MEM_REVPERM
fn step_2() -> Unit raise {
  let t1 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("REVPERM"), @lists.thm("MEM"), @arith.thm("LT")])))
  thm_store.set("MEM_REVPERM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, MEM(m, REVPERM(n)) == (m < n)"), t1))
}

///|
/// LIST_UNIQ_REVPERM
fn step_3() -> Unit raise {
  let t2 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("REVPERM"), @morelist.thm("LIST_UNIQ"), thm_store.get("MEM_REVPERM")]))), @int.arith_tac)
  thm_store.set("LIST_UNIQ_REVPERM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, LIST_UNIQ(REVPERM(n))"), t2))
}

///|
/// DELETE1_REVPERM
fn step_4() -> Unit raise {
  let t3 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("REVPERM"), @morelist.thm("DELETE1"), @lists.thm("MEM")])))
  thm_store.set("DELETE1_REVPERM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, DELETE1(n, REVPERM(SUC(n))) == REVPERM(n)"), t3))
}

///|
/// COUNT_REVPERM
fn step_5() -> Unit raise {
  let t4 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("REVPERM"), @morelist.thm("COUNT")]))), @int.arith_tac)
  thm_store.set("COUNT_REVPERM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ i : Num, COUNT(i, REVPERM(n)) == (if i < n { 1 } else { 0 })"), t4))
}

///|
/// SET_OF_LIST_REVPERM
fn step_6() -> Unit raise {
  let t5 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("REVPERM"), @sets.thm("set_of_list"), @arith.thm("LT"), @sets.thm("EMPTY_GSPEC"), @sets.thm("EXTENSION"), @sets.thm("IN_INSERT"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")])))
  thm_store.set("SET_OF_LIST_REVPERM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, set_of_list(REVPERM(n)) == {(m : Num) | m < n}"), t5))
}

///|
/// PERMUTATION
fn step_7() -> Unit raise {
  thm_store.set("PERMUTATION", @pair.new_definition(@term_syntax.parse_term("∀ l : List[Num], (PERMUTATION : (List[Num]) -> Bool)(l) == PERMUTED(REVPERM(LENGTH(l)), l)")))
}

///|
/// PERMUTATION_NIL
fn step_8() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([thm_store.get("PERMUTATION"), @lists.thm("LENGTH"), thm_store.get("REVPERM"), @permuted.thm("PERMUTED_RULES")]))
  thm_store.set("PERMUTATION_NIL", @tactics.prove(@term_syntax.parse_term("PERMUTATION(NIL)"), t6))
}

///|
/// PERMUTATION_LIST_UNIQ
fn step_9() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([thm_store.get("PERMUTATION"), @permuted.thm("PERMUTED_LIST_UNIQ"), thm_store.get("LIST_UNIQ_REVPERM")]))
  thm_store.set("PERMUTATION_LIST_UNIQ", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) → LIST_UNIQ(l)"), t7))
}

///|
/// PERMUTATION_MEM
fn step_10() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([thm_store.get("MEM_REVPERM"), @permuted.thm("PERMUTED_MEM")]))
  let t9 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("PERMUTATION")])), t8)
  thm_store.set("PERMUTATION_MEM", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) → (∀ i : Num, MEM(i, l) == (i < LENGTH(l)))"), t9))
}

///|
/// PERMUTATION_COUNT
fn step_11() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([]))
  let t11 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("PERMUTATION"), @permuted.thm("PERMUTED_COUNT"), thm_store.get("COUNT_REVPERM")])), t10)
  thm_store.set("PERMUTATION_COUNT", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) == (∀ x : Num, COUNT(x, l) == (if x < LENGTH(l) { 1 } else { 0 }))"), t11))
}

///|
/// LIST_UNIQ_PERMUTED_SET_OF_LIST
fn step_12() -> Unit raise {
  let t15 = @meson.meson_tac(@list.List([]))
  let t14 = @simp.asm_rewrite_tac(@list.List([]))
  let t13 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_SET_OF_LIST"), @permuted.thm("PERMUTED_COUNT"), @morelist.thm("MEM_COUNT")]))
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@morelist.thm("LIST_UNIQ_COUNT")])), t12), t13), t14), t15)
  thm_store.set("LIST_UNIQ_PERMUTED_SET_OF_LIST", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[_], ∀ l2 : List[_], LIST_UNIQ(l1) && LIST_UNIQ(l2) → PERMUTED(l1, l2) == (set_of_list(l1) == set_of_list(l2))"), t16))
}

///|
/// PERMUTED_LENGTH_MEM
fn step_13() -> Unit raise {
  let t18 = @meson.asm_meson_tac(@list.List([@morelist.thm("LIST_UNIQ_CARD_LENGTH"), thm_store.get("LIST_UNIQ_PERMUTED_SET_OF_LIST")]))
  let t17 = @equal.gsym(@sets.thm("EXTENSION"))
  let t19 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IN_SET_OF_LIST")), t17])), t18)
  thm_store.set("PERMUTED_LENGTH_MEM", @tactics.prove(@term_syntax.parse_term("∀ l : List[A], ∀ l' : List[A], LIST_UNIQ(l) && LENGTH(l) == LENGTH(l') && (∀ x : A, MEM(x, l) == MEM(x, l')) → PERMUTED(l, l')"), t19))
}

///|
/// PERMUTATION_SET_OF_LIST
fn step_14() -> Unit raise {
  let t27 = @simp.asm_simp_tac(@list.List([thm_store.get("SET_OF_LIST_REVPERM"), thm_store.get("LIST_UNIQ_REVPERM"), thm_store.get("LIST_UNIQ_PERMUTED_SET_OF_LIST")]))
  let t26 = @simp.rewrite_tac(@list.List([@sets.thm("CARD_NUMSEG_LT")]))
  let t25 = @tactics.first_x_assum(fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s23 = @tactics.subst1_tac(x22)
    fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s23(x24)
    }
  })
  let t28 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@morelist.thm("LIST_UNIQ_CARD_LENGTH")])), t25), t26), t27])
  let t21 = @morelist.assert_tac(@term_syntax.parse_term("LIST_UNIQ((l : List[Num]))"))
  let t29 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("PERMUTATION")])), t21), t28)
  let t20 = @meson.asm_meson_tac(@list.List([thm_store.get("LIST_UNIQ_PERMUTED_SET_OF_LIST"), thm_store.get("PERMUTATION"), @permuted.thm("PERMUTED_LIST_UNIQ"), thm_store.get("LIST_UNIQ_REVPERM")]))
  let t30 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("SET_OF_LIST_REVPERM"))])), t20), t29])
  let t31 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), @tactics.disch_tac), t30)
  thm_store.set("PERMUTATION_SET_OF_LIST", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) == (set_of_list(l) == {(n : Num) | n < LENGTH(l)})"), t31))
}

///|
/// MEM_PERMUTATION
fn step_15() -> Unit raise {
  let t35 = @simp.asm_simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SET_OF_LIST")]))
  let t34 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_SET_OF_LIST"), @sets.thm("CARD_NUMSEG_LT"), @morelist.thm("CARD_LENGTH")]))
  let t33 = @tactics.match_mp_tac(@equal.gsym(@sets.thm("CARD_SUBSET_LE")))
  let t32 = @simp.rewrite_tac(@list.List([thm_store.get("PERMUTATION_SET_OF_LIST")]))
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t32), t33), t34), t35)
  thm_store.set("MEM_PERMUTATION", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], (∀ n : Num, n < LENGTH(l) → MEM(n, l)) → PERMUTATION(l)"), t36))
}

///|
/// LIST_UNIQ_MEM_PERMUTATION
fn step_16() -> Unit raise {
  let t39 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SET_OF_LIST"), @sets.thm("CARD_NUMSEG_LT"), @arith.thm("LE_REFL")]))
  let t38 = @tactics.match_mp_tac(@sets.thm("CARD_SUBSET_LE"))
  let t37 = @tactics.repeat_tac(@tactics.strip_tac)
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@morelist.thm("LIST_UNIQ_CARD_LENGTH"), thm_store.get("PERMUTATION_SET_OF_LIST")])), t37), t38), t39)
  thm_store.set("LIST_UNIQ_MEM_PERMUTATION", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], LIST_UNIQ(l) && (∀ n : Num, MEM(n, l) → n < LENGTH(l)) → PERMUTATION(l)"), t40))
}

///|
/// PERMUTATION_UNIQ_LT
fn step_17() -> Unit raise {
  let t41 = @meson.meson_tac(@list.List([thm_store.get("PERMUTATION_LIST_UNIQ"), thm_store.get("PERMUTATION_MEM"), thm_store.get("LIST_UNIQ_MEM_PERMUTATION")]))
  thm_store.set("PERMUTATION_UNIQ_LT", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], PERMUTATION(l) == (LIST_UNIQ(l) && (∀ n : Num, MEM(n, l) → n < LENGTH(l)))"), t41))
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
