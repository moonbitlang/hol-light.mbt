// Translated from upstream Permutation/permuted.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Permutation/permuted")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Permutation/permuted.ml:13
fn step_1() -> Unit {
  @printer.parse_as_infix("PERMUTED", (12L, "right"))
}

///|
/// PERMUTED_RULES, PERMUTED_INDUCT, PERMUTED_CASES
fn step_2() -> Unit raise {
  let (permuted_rules, permuted_induct, permuted_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(PERMUTED : (List[_], List[_]) -> Bool)(NIL, NIL) && (∀ h : _, ∀ t1 : List[_], ∀ t2 : List[_], PERMUTED(t1, t2) → PERMUTED(CONS(h, t1), CONS(h, t2))) && (∀ l1 : List[_], ∀ l2 : List[_], ∀ l3 : List[_], PERMUTED(l1, l2) && PERMUTED(l2, l3) → PERMUTED(l1, l3)) && (∀ x : _, ∀ y : _, ∀ t : List[_], PERMUTED(CONS(x, CONS(y, t)), CONS(y, CONS(x, t))))"))
  thm_store.set("PERMUTED_RULES", permuted_rules)
  thm_store.set("PERMUTED_INDUCT", permuted_induct)
  thm_store.set("PERMUTED_CASES", permuted_cases)
}

///|
/// PERMUTED_INDUCT_STRONG
fn step_3() -> Unit raise {
  thm_store.set("PERMUTED_INDUCT_STRONG", @ind_defs.derive_strong_induction((thm_store.get("PERMUTED_RULES"), thm_store.get("PERMUTED_INDUCT"))))
}

///|
/// PERMUTED_RFL
fn step_4() -> Unit raise {
  let t1 = @tactics.then_tac(@lists.list_induct_tac, @simp.asm_simp_tac(@list.List([thm_store.get("PERMUTED_RULES")])))
  thm_store.set("PERMUTED_RFL", @tactics.prove(@term_syntax.parse_term("∀ l : List[_], PERMUTED(l, l)"), t1))
}

///|
/// PERMUTED_SYM
fn step_5() -> Unit raise {
  let t3 = @meson.asm_meson_tac(@list.List([thm_store.get("PERMUTED_RULES")]))
  let t2 = @tactics.match_mp_tac(thm_store.get("PERMUTED_INDUCT"))
  let t4 = @tactics.then_tac(@tactics.then_tac(@morelist.suffice_tac(@list.List([]), @term_syntax.parse_term("∀ xs : List[A], ∀ l2 : List[A], PERMUTED(xs, l2) → PERMUTED(l2, xs)")), t2), t3)
  thm_store.set("PERMUTED_SYM", @tactics.prove(@term_syntax.parse_term("∀ xs : List[A], ∀ l2 : List[A], PERMUTED(xs, l2) == PERMUTED(l2, xs)"), t4))
}

///|
/// PERMUTED_TRS
fn step_6() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([thm_store.get("PERMUTED_RULES")]))
  thm_store.set("PERMUTED_TRS", @tactics.prove(@term_syntax.parse_term("∀ xs : List[_], ∀ l2 : List[_], ∀ l3 : List[_], PERMUTED(xs, l2) && PERMUTED(l2, l3) → PERMUTED(xs, l3)"), t5))
}

///|
/// `PERMUTED_TRS_TAC`
pub fn permuted_trs_tac(x6 : @kernel.Term) -> @tactics.Tactic raise {
  let tm = x6
  let t8 = @tactics.exists_tac(tm)
  @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERMUTED_TRS")), t8), @tactics.conj_tac)
}

///|
/// PERMUTED_TAIL_IMP
fn step_7() -> Unit raise {
  let t9 = @simp.simp_tac(@list.List([thm_store.get("PERMUTED_RULES")]))
  thm_store.set("PERMUTED_TAIL_IMP", @tactics.prove(@term_syntax.parse_term("∀ h : _, ∀ t1 : List[_], ∀ t2 : List[_], PERMUTED(t1, t2) → PERMUTED(CONS(h, t1), CONS(h, t2))"), t9))
}

///|
/// PERMUTED_MAP
fn step_8() -> Unit raise {
  let t10 = @simp.rewrite_tac(@list.List([@lists.thm("MAP"), thm_store.get("PERMUTED_RULES")]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("PERMUTED_INDUCT"))), t10)
  thm_store.set("PERMUTED_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> _, ∀ l1 : List[_], ∀ l2 : List[_], PERMUTED(l1, l2) → PERMUTED(MAP(f, l1), MAP(f, l2))"), t11))
}

///|
/// PERMUTED_LENGTH
fn step_9() -> Unit raise {
  let t13 = @simp.asm_rewrite_tac(@list.List([@lists.thm("LENGTH")]))
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t14 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERMUTED_INDUCT")), t12), t13)
  thm_store.set("PERMUTED_LENGTH", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[_], ∀ l2 : List[_], PERMUTED(l1, l2) → LENGTH(l1) == LENGTH(l2)"), t14))
}

///|
/// PERMUTED_SWAP_HEAD
fn step_10() -> Unit raise {
  let t15 = @simp.rewrite_tac(@list.List([thm_store.get("PERMUTED_RULES")]))
  thm_store.set("PERMUTED_SWAP_HEAD", @tactics.prove(@term_syntax.parse_term("∀ a : _, ∀ b : _, ∀ l : List[_], PERMUTED(CONS(a, CONS(b, l)), CONS(b, CONS(a, l)))"), t15))
}

///|
/// PERMUTED_MEM
fn step_11() -> Unit raise {
  let t19 = @meson.meson_tac(@list.List([]))
  let t18 = @simp.asm_rewrite_tac(@list.List([]))
  let t17 = @tactics.repeat_tac(@tactics.strip_tac)
  let t16 = @simp.rewrite_tac(@list.List([@lists.thm("MEM")]))
  let t20 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("PERMUTED_INDUCT"))), t16), t17), t18), t19)
  thm_store.set("PERMUTED_MEM", @tactics.prove(@term_syntax.parse_term("∀ a : A, ∀ l1 : List[A], ∀ l2 : List[A], PERMUTED(l1, l2) → MEM(a, l1) == MEM(a, l2)"), t20))
}

///|
/// PERMUTED_ALL
fn step_12() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([]))
  let t23 = @simp.asm_simp_tac(@list.List([]))
  let t22 = @tactics.repeat_tac(@tactics.strip_tac)
  let t21 = @simp.rewrite_tac(@list.List([@lists.thm("ALL")]))
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("PERMUTED_INDUCT"))), t21), t22), t23), t24)
  thm_store.set("PERMUTED_ALL", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ xs : List[_], ∀ ys : List[_], PERMUTED(xs, ys) → ALL(P, xs) == ALL(P, ys)"), t25))
}

///|
/// PERMUTED_NIL_EQ_NIL
fn step_13() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([thm_store.get("PERMUTED_LENGTH"), @lists.thm("LENGTH"), @nums.thm("NOT_SUC")]))
  let t26 = @simp.asm_rewrite_tac(@list.List([@lists.thm("NOT_CONS_NIL"), thm_store.get("PERMUTED_RFL")]))
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@morelist.suffice_tac(@list.List([thm_store.get("PERMUTED_SYM")]), @term_syntax.parse_term("∀ l : List[A], PERMUTED(NIL, l) == (l == NIL)")), @morelist.list_cases_tac), t26), t27)
  thm_store.set("PERMUTED_NIL_EQ_NIL", @tactics.prove(@term_syntax.parse_term("(∀ l : List[A], PERMUTED(NIL, l) == (l == NIL)) && (∀ l : List[A], PERMUTED(l, NIL) == (l == NIL))"), t28))
}

///|
/// PERMUTED_SINGLETON
fn step_14() -> Unit raise {
  let t30 = @simp.simp_tac(@list.List([thm_store.get("PERMUTED_NIL_EQ_NIL"), @lists.thm("LENGTH"), @lists.thm("NOT_CONS_NIL"), @lists.thm("CONS_11"), @nums.thm("SUC_INJ"), @equal.gsym(@lists.thm("LENGTH_EQ_NIL"))]))
  let t29 = @tactics.match_mp_tac(thm_store.get("PERMUTED_INDUCT"))
  let t31 = @tactics.then_tac(@tactics.then_tac(@morelist.suffice_tac(@list.List([thm_store.get("PERMUTED_LENGTH"), thm_store.get("PERMUTED_RFL")]), @term_syntax.parse_term("∀ l1 : List[A], ∀ l2 : List[A], PERMUTED(l1, l2) → LENGTH(l1) == LENGTH(l2) && (∀ x : A, (l1 == [x]) == (l2 == [x]))")), t29), t30)
  thm_store.set("PERMUTED_SINGLETON", @tactics.prove(@term_syntax.parse_term("(∀ x : A, ∀ l : List[A], PERMUTED([x], l) == (l == [x])) && (∀ x : A, ∀ l : List[A], PERMUTED(l, [x]) == (l == [x]))"), t31))
}

///|
/// PERMUTED_CONS_DELETE1
fn step_15() -> Unit raise {
  let t33 = @meson.asm_meson_tac(@list.List([thm_store.get("PERMUTED_RFL"), thm_store.get("PERMUTED_TAIL_IMP"), thm_store.get("PERMUTED_SWAP_HEAD"), thm_store.get("PERMUTED_TRS")]))
  let t32 = @simp.rewrite_tac(@list.List([@lists.thm("MEM"), @morelist.thm("DELETE1")]))
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t32), @class.cond_cases_tac), t33)
  thm_store.set("PERMUTED_CONS_DELETE1", @tactics.prove(@term_syntax.parse_term("∀ a : A, ∀ l : List[A], MEM(a, l) → PERMUTED(l, CONS(a, DELETE1(a, l)))"), t34))
}

///|
/// PERMUTED_COUNT
fn step_16() -> Unit raise {
  let iff_expand = @meson.meson(@list.List([]), @term_syntax.parse_term("((p : Bool) == (q : Bool)) == ((p → q) && (q → p))"))
  let t61 = @meson.asm_meson_tac(@list.List([thm_store.get("PERMUTED_CONS_DELETE1"), thm_store.get("PERMUTED_SYM"), thm_store.get("PERMUTED_TRS")]))
  let t57 = @term_syntax.parse_term("(x : A)")
  let t60 = @tactics.first_x_assum(fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s55 = @tactics.mp_tac(x54)
      fn(x56 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s55(x56)
      }
    })(((x58 : @kernel.Thm) => @bool.spec(t57, x58))(x59))
  })
  let t53 = @simp.asm_rewrite_tac(@list.List([@morelist.thm("COUNT_DELETE1")]))
  let t52 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t62 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERMUTED_TAIL_IMP")), t52), t53), @tactics.gen_tac), t60), @int.arith_tac), t61])
  let t51 = @morelist.assert_tac(@term_syntax.parse_term("PERMUTED(CONS((h : A), (t : List[A])), CONS(h, DELETE1(h, (l2 : List[A]))))"))
  let t49 = @simp.rewrite_tac(@list.List([@morelist.thm("MEM_COUNT")]))
  let t46 = @term_syntax.parse_term("(h : A)")
  let t50 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x48 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x43 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s44 = @tactics.mp_tac(x43)
      fn(x45 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s44(x45)
      }
    })(((x47 : @kernel.Thm) => @bool.spec(t46, x47))(x48))
  }), t49), @int.arith_tac), @tactics.all_tac])
  let t42 = @morelist.assert_tac(@term_syntax.parse_term("MEM((h : A), (l2 : List[A]))"))
  let t41 = @tactics.repeat_tac(@tactics.strip_tac)
  let t39 = @meson.meson_tac(@list.List([@nums.thm("NOT_SUC")]))
  let t40 = @list.List([@tactics.then_tac(@tactics.then_tac(@morelist.list_cases_tac, @simp.rewrite_tac(@list.List([@morelist.thm("COUNT"), @lists.thm("NOT_CONS_NIL")]))), t39), @tactics.all_tac])
  let t38 = @simp.rewrite_tac(@list.List([@morelist.thm("COUNT"), thm_store.get("PERMUTED_NIL_EQ_NIL")]))
  let t36 = @meson.asm_meson_tac(@list.List([]))
  let t35 = @simp.rewrite_tac(@list.List([@morelist.thm("COUNT")]))
  let t37 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERMUTED_INDUCT")), t35), t36), @tactics.all_tac])
  let t63 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([iff_expand, @theorems.thm("FORALL_AND_THM")])), @tactics.conj_tac), t37), @lists.list_induct_tac), t38), t40), t41), t42), t50), t51), t62)
  thm_store.set("PERMUTED_COUNT", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[A], ∀ l2 : List[A], PERMUTED(l1, l2) == (∀ x : A, COUNT(x, l1) == COUNT(x, l2))"), t63))
}

///|
/// PERMUTED_TAIL
fn step_17() -> Unit raise {
  let t65 = @meson.meson_tac(@list.List([@nums.thm("SUC_INJ")]))
  let t64 = @simp.rewrite_tac(@list.List([thm_store.get("PERMUTED_COUNT"), @morelist.thm("COUNT")]))
  let t66 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t64), t65)
  thm_store.set("PERMUTED_TAIL", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ t1 : List[_], ∀ t2 : List[_], PERMUTED(CONS(x, t1), CONS(x, t2)) == PERMUTED(t1, t2)"), t66))
}

///|
/// PERMUTED_DELETE1_L
fn step_18() -> Unit raise {
  let t67 = @meson.meson_tac(@list.List([thm_store.get("PERMUTED_MEM"), @lists.thm("MEM"), thm_store.get("PERMUTED_TAIL"), thm_store.get("PERMUTED_CONS_DELETE1"), thm_store.get("PERMUTED_SYM"), thm_store.get("PERMUTED_TRS")]))
  thm_store.set("PERMUTED_DELETE1_L", @tactics.prove(@term_syntax.parse_term("∀ h : A, ∀ t : List[A], ∀ l : List[A], PERMUTED(CONS(h, t), l) == (MEM(h, l) && PERMUTED(t, DELETE1(h, l)))"), t67))
}

///|
/// PERMUTED_DELETE1_R
fn step_19() -> Unit raise {
  let t68 = @meson.meson_tac(@list.List([thm_store.get("PERMUTED_SYM"), thm_store.get("PERMUTED_DELETE1_L")]))
  thm_store.set("PERMUTED_DELETE1_R", @tactics.prove(@term_syntax.parse_term("∀ h : A, ∀ t : List[A], ∀ l : List[A], PERMUTED(l, CONS(h, t)) == (MEM(h, l) && PERMUTED(DELETE1(h, l), t))"), t68))
}

///|
/// PERMUTED_LIST_UNIQ
fn step_20() -> Unit raise {
  let t69 = @simp.simp_tac(@list.List([thm_store.get("PERMUTED_COUNT"), @morelist.thm("LIST_UNIQ_COUNT"), @morelist.thm("MEM_COUNT")]))
  thm_store.set("PERMUTED_LIST_UNIQ", @tactics.prove(@term_syntax.parse_term("∀ xs : List[_], ∀ ys : List[_], PERMUTED(xs, ys) → LIST_UNIQ(xs) == LIST_UNIQ(ys)"), t69))
}

///|
/// PERMUTED_IMP_PAIRWISE
fn step_21() -> Unit raise {
  let t72 = @meson.meson_tac(@list.List([thm_store.get("PERMUTED_ALL")]))
  let t71 = @simp.asm_simp_tac(@list.List([@lists.thm("PAIRWISE"), @lists.thm("ALL")]))
  let t70 = @tactics.match_mp_tac(thm_store.get("PERMUTED_INDUCT_STRONG"))
  let t73 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")])), @tactics.gen_tac), @tactics.disch_tac), t70), t71), t72)
  thm_store.set("PERMUTED_IMP_PAIRWISE", @tactics.prove(@term_syntax.parse_term("∀ P : (A, A) -> Bool, ∀ l : List[A], ∀ l' : List[A], (∀ x : A, ∀ y : A, P(x, y) → P(y, x)) && PERMUTED(l, l') && PAIRWISE(P, l) → PAIRWISE(P, l')"), t73))
}

///|
/// PERMUTED_PAIRWISE
fn step_22() -> Unit raise {
  let t74 = @meson.meson_tac(@list.List([thm_store.get("PERMUTED_IMP_PAIRWISE"), thm_store.get("PERMUTED_SYM")]))
  thm_store.set("PERMUTED_PAIRWISE", @tactics.prove(@term_syntax.parse_term("∀ P : (A, A) -> Bool, ∀ l : _, ∀ l : List[A], (∀ x : A, ∀ y : A, P(x, y) → P(y, x)) && PERMUTED(l, (l' : List[A])) → PAIRWISE(P, l) == PAIRWISE(P, l')"), t74))
}

///|
/// PERMUTED_APPEND_SWAP
fn step_23() -> Unit raise {
  let t75 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("PERMUTED_COUNT"), @morelist.thm("COUNT_APPEND")])), @int.arith_tac)
  thm_store.set("PERMUTED_APPEND_SWAP", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[_], ∀ l2 : List[_], PERMUTED(APPEND(l1, l2), APPEND(l2, l1))"), t75))
}

///|
/// PERMUTED_APPEND_LCANCEL
fn step_24() -> Unit raise {
  let t76 = @tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([@lists.thm("APPEND"), thm_store.get("PERMUTED_TAIL")])))
  thm_store.set("PERMUTED_APPEND_LCANCEL", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[A], ∀ l2 : List[A], ∀ l3 : List[A], PERMUTED(APPEND(l1, l2), APPEND(l1, l3)) == PERMUTED(l2, l3)"), t76))
}

///|
/// PERMUTED_APPEND_RCANCEL
fn step_25() -> Unit raise {
  let t77 = @meson.meson_tac(@list.List([thm_store.get("PERMUTED_APPEND_SWAP"), thm_store.get("PERMUTED_APPEND_LCANCEL"), thm_store.get("PERMUTED_TRS"), thm_store.get("PERMUTED_SYM")]))
  thm_store.set("PERMUTED_APPEND_RCANCEL", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[A], ∀ l2 : List[A], ∀ l3 : List[A], PERMUTED(APPEND(l1, l3), APPEND(l2, l3)) == PERMUTED(l1, l2)"), t77))
}

///|
/// PERMUTED_APPEND_CONG
fn step_26() -> Unit raise {
  let t78 = @meson.meson_tac(@list.List([thm_store.get("PERMUTED_APPEND_LCANCEL"), thm_store.get("PERMUTED_APPEND_RCANCEL"), thm_store.get("PERMUTED_TRS")]))
  thm_store.set("PERMUTED_APPEND_CONG", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[_], ∀ l1' : List[_], ∀ l2 : List[_], ∀ l2' : List[_], PERMUTED(l1, l1') && PERMUTED(l2, l2') → PERMUTED(APPEND(l1, l2), APPEND(l1', l2'))"), t78))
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
}
