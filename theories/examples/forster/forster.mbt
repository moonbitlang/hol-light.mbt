// Translated from upstream Examples/forster.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/forster")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Examples/forster.ml:1
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// FORSTER_PUZZLE
fn step_2() -> Unit raise {
  let t28 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_ANTISYM"), @arith.thm("LT_SUC_LE")]))
  let t27 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LT_CASES"), @arith.thm("LT_ANTISYM"), @arith.thm("LT_REFL")])), @tactics.all_tac])
  let t26 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ((f : (Num) -> Num)(m) < f(n)) == (m < n)"), (x23 : @kernel.Thm) => @tactics.assume_tac(x23))
  let t21 = @meson.asm_meson_tac(@list.List([@arith.thm("LT"), @arith.thm("LT_TRANS")]))
  let t22 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t21), @tactics.all_tac])
  let t20 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → (f : (Num) -> Num)(m) < f(n)"), (x17 : @kernel.Thm) => @tactics.assume_tac(x17))
  let t16 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LET_TRANS")])), @tactics.all_tac])
  let t15 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (f : (Num) -> Num)(n) < f(SUC(n))"), (x12 : @kernel.Thm) => @tactics.assume_tac(x12))
  let t11 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LT")])), @tactics.all_tac])
  let t10 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, n <= (f : (Num) -> Num)(n)"), (x7 : @kernel.Thm) => @tactics.assume_tac(x7))
  let t5 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_0"), @arith.thm("LE_SUC_LT"), @arith.thm("LET_TRANS")]))
  let t6 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.thm("LT")]))), @nums.induct_tac), t5), @tactics.all_tac])
  let t4 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, (f : (Num) -> Num)(m) < n → m <= f(m)"), (x1 : @kernel.Thm) => @tactics.assume_tac(x1))
  let t29 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("GT"), @equal.gsym(@arith.thm("ADD1"))])), @tactics.strip_tac), t4), t6), t10), t11), t15), t16), t20), t22), t26), t27), t28)
  thm_store.set("FORSTER_PUZZLE#v1", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, (f : (Num) -> Num)(n + 1) > f(f(n))) → (∀ n : Num, f(n) == n)"), t29))
}

///|
/// FORSTER_PUZZLE
fn step_3() -> Unit raise {
  let t52 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_ANTISYM"), @arith.thm("LT_CASES"), @arith.thm("LT_ANTISYM"), @arith.thm("LT_REFL"), @arith.thm("LT_SUC_LE")]))
  let t50 = @meson.asm_meson_tac(@list.List([@arith.thm("LT"), @arith.thm("LT_TRANS")]))
  let t51 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t50), @tactics.all_tac])
  let t49 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → (f : (Num) -> Num)(m) < f(n)"), (x46 : @kernel.Thm) => @tactics.assume_tac(x46))
  let t45 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LET_TRANS")])), @tactics.all_tac])
  let t44 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (f : (Num) -> Num)(n) < f(SUC(n))"), (x41 : @kernel.Thm) => @tactics.assume_tac(x41))
  let t40 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LT")])), @tactics.all_tac])
  let t39 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, n <= (f : (Num) -> Num)(n)"), (x36 : @kernel.Thm) => @tactics.assume_tac(x36))
  let t34 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_0"), @arith.thm("LE_SUC_LT"), @arith.thm("LET_TRANS")]))
  let t35 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.thm("LT")]))), @nums.induct_tac), t34), @tactics.all_tac])
  let t33 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, (f : (Num) -> Num)(m) < n → m <= f(m)"), (x30 : @kernel.Thm) => @tactics.assume_tac(x30))
  let t53 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("GT"), @equal.gsym(@arith.thm("ADD1"))])), @tactics.strip_tac), t33), t35), t39), t40), t44), t45), t49), t51), t52)
  thm_store.set("FORSTER_PUZZLE#v2", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, (f : (Num) -> Num)(n + 1) > f(f(n))) → (∀ n : Num, f(n) == n)"), t53))
}

///|
/// FORSTER_PUZZLE
fn step_4() -> Unit raise {
  let t72 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_SUC_LE"), @arith.thm("NOT_LT"), @arith.thm("ADD_CLAUSES")]))
  let t71 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.thm("LE_ANTISYM"))]))
  let t69 = @meson.asm_meson_tac(@list.List([@arith.thm("LE"), @arith.thm("LE_REFL"), @arith.thm("LT_IMP_LE"), @arith.thm("LE_TRANS")]))
  let t70 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t69), @tactics.all_tac])
  let t68 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → (f : (Num) -> Num)(m) <= f(n)"), (x65 : @kernel.Thm) => @tactics.assume_tac(x65))
  let t64 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LET_TRANS"), @arith.thm("LE_TRANS"), @arith.thm("ADD_CLAUSES")])), @tactics.all_tac])
  let t63 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (f : (Num) -> Num)(n) < f(SUC(n))"), (x60 : @kernel.Thm) => @tactics.assume_tac(x60))
  let t58 = @meson.asm_meson_tac(@list.List([@arith.thm("LET_TRANS"), @arith.thm("SUB_ADD")]))
  let t59 = @list.List([@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.thm("LE_0"), @arith.thm("ADD_CLAUSES"), @arith.thm("LE_SUC_LT")]))), t58), @tactics.all_tac])
  let t57 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= (f : (Num) -> Num)(n + m)"), (x54 : @kernel.Thm) => @tactics.assume_tac(x54))
  let t73 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("GT"), @equal.gsym(@arith.thm("ADD1"))])), @tactics.strip_tac), t57), t59), t63), t64), t68), t70), t71), t72)
  thm_store.set("FORSTER_PUZZLE#v3", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, (f : (Num) -> Num)(n + 1) > f(f(n))) → (∀ n : Num, f(n) == n)"), t73))
}

///|
/// FORSTER_PUZZLE
fn step_5() -> Unit raise {
  let t93 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_SUC_LE"), @arith.thm("NOT_LT"), @arith.thm("ADD_CLAUSES")]))
  let t92 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.thm("LE_ANTISYM"))]))
  let t90 = @meson.asm_meson_tac(@list.List([@arith.thm("LE"), @arith.thm("LE_REFL"), @arith.thm("LT_IMP_LE"), @arith.thm("LE_TRANS")]))
  let t91 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t90), @tactics.all_tac])
  let t89 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → (f : (Num) -> Num)(m) <= f(n)"), (x86 : @kernel.Thm) => @tactics.assume_tac(x86))
  let t85 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("NOT_LE")])), @tactics.all_tac])
  let t84 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (f : (Num) -> Num)(n) < f(SUC(n))"), (x81 : @kernel.Thm) => @tactics.assume_tac(x81))
  let t79 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_SUC_LT"), @arith.thm("LET_TRANS"), @arith.thm("LE_REFL"), @arith.thm("LT_IMP_LE"), @arith.thm("LE_TRANS")]))
  let t78 = @simp.rewrite_tac(@list.List([@arith.thm("LE"), @nums.thm("NOT_SUC")]))
  let t80 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.thm("LE_0")]))), @nums.induct_tac), t78), t79), @tactics.all_tac])
  let t77 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → m <= (f : (Num) -> Num)(n)"), (x74 : @kernel.Thm) => @tactics.assume_tac(x74))
  let t94 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("GT"), @equal.gsym(@arith.thm("ADD1"))])), @tactics.strip_tac), t77), t80), t84), t85), t89), t91), t92), t93)
  thm_store.set("FORSTER_PUZZLE#v4", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, (f : (Num) -> Num)(n + 1) > f(f(n))) → (∀ n : Num, f(n) == n)"), t94))
}

///|
/// FORSTER_PUZZLE
fn step_6() -> Unit raise {
  let t111 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_ANTISYM"), @arith.thm("ADD_CLAUSES"), @arith.thm("LT_SUC_LE")]))
  let t110 = @list.List([@tactics.then_tac(@nums.induct_tac, @meson.asm_meson_tac(@list.List([@arith.thm("LT_LE"), @arith.thm("LE_0"), @arith.thm("LTE_TRANS"), @arith.thm("LE_SUC_LT")]))), @tactics.all_tac])
  let t109 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (f : (Num) -> Num)(m) < f(n) → m < n"), (x106 : @kernel.Thm) => @tactics.assume_tac(x106))
  let t105 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LET_TRANS"), @arith.thm("LE_TRANS"), @arith.thm("ADD_CLAUSES")])), @tactics.all_tac])
  let t104 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (f : (Num) -> Num)(n) < f(SUC(n))"), (x101 : @kernel.Thm) => @tactics.assume_tac(x101))
  let t99 = @meson.asm_meson_tac(@list.List([@arith.thm("LET_TRANS"), @arith.thm("SUB_ADD")]))
  let t100 = @list.List([@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.thm("LE_0"), @arith.thm("ADD_CLAUSES"), @arith.thm("LE_SUC_LT")]))), t99), @tactics.all_tac])
  let t98 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= (f : (Num) -> Num)(n + m)"), (x95 : @kernel.Thm) => @tactics.assume_tac(x95))
  let t112 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("GT"), @equal.gsym(@arith.thm("ADD1"))])), @tactics.strip_tac), t98), t100), t104), t105), t109), t110), t111)
  thm_store.set("FORSTER_PUZZLE", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, (f : (Num) -> Num)(n + 1) > f(f(n))) → (∀ n : Num, f(n) == n)"), t112))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
}
