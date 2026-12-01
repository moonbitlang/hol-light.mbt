// Translated from upstream GL/completeness.ml; edit this file directly.

///|
/// CONJLIST
fn step_1() -> Unit raise {
  let t1 = @term_syntax.parse_term("(CONJLIST : (List[Form]) -> Form)(NIL) == True && (∀ p : Form, ∀ X : List[Form], CONJLIST(CONS(p, X)) == (if X == NIL { p } else { op_amp_amp(p, CONJLIST(X)) }))")
  conjlist_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t1))
}

///|
let conjlist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST")

///|
/// `CONJLIST`
pub fn conjlist() -> @kernel.Thm {
  conjlist_c.get()
}

///|
/// CONJLIST_IMP_MEM
fn step_2() -> Unit raise {
  let t10 = @simp.asm_simp_tac(@list.List([]))
  let t11 = @list.List([@tactics.match_accept_tac(@gl.gl_and_right_th()), t10])
  let t9 = @tactics.exists_tac(@term_syntax.parse_term("CONJLIST((t : List[Form]))"))
  let t8 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t12 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.cond_cases_tac, @list.List([@meson.asm_meson_tac(@list.List([@lists.mem()])), @tactics.all_tac])), t8), t9), @tactics.conj_tac), t11)
  let t7 = @simp.rewrite_tac(@list.List([@gl.gl_imp_refl_th(), @gl.gl_and_left_th()]))
  let t13 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x6 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s4 = @tactics.subst_all_tac(x3)
      fn(x5 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s4(x5)
      }
    })(@equal.gsym(x6))
  }), @class.cond_cases_tac), t7), t12])
  let t2 = @simp.rewrite_tac(@list.List([@lists.mem(), conjlist()]))
  let t14 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t2), @tactics.strip_tac), t13)
  conjlist_imp_mem_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ X : List[Form], MEM(p, X) → op_bar_minus_minus(op_minus_minus_gt(CONJLIST(X), p))"), t14))
}

///|
let conjlist_imp_mem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST_IMP_MEM")

///|
/// `CONJLIST_IMP_MEM`
pub fn conjlist_imp_mem() -> @kernel.Thm {
  conjlist_imp_mem_c.get()
}

///|
/// CONJLIST_MONO
fn step_3() -> Unit raise {
  let t21 = @meson.asm_meson_tac(@list.List([]))
  let t22 = @tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t21)
  let t23 = @list.List([@meson.asm_meson_tac(@list.List([conjlist_imp_mem()])), t22])
  let t20 = @tactics.match_mp_tac(@gl.gl_and_intro())
  let t18 = @meson.meson_tac(@list.List([conjlist_imp_mem()]))
  let t17 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t19 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(@tactics.subst_var_tac), t17), t18), @tactics.all_tac])
  let t16 = @list.List([@meson.meson_tac(@list.List([@gl.gl_add_assum(), @gl.gl_truth_th()])), @tactics.all_tac])
  let t15 = @simp.rewrite_tac(@list.List([@lists.mem(), conjlist()]))
  let t24 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t15), t16), @class.cond_cases_tac), t19), @tactics.disch_tac), t20), @tactics.conj_tac), t23)
  conjlist_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ Y : List[Form], (∀ p : Form, MEM(p, Y) → MEM(p, X)) → op_bar_minus_minus(op_minus_minus_gt(CONJLIST(X), CONJLIST(Y)))"), t24))
}

///|
let conjlist_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST_MONO")

///|
/// `CONJLIST_MONO`
pub fn conjlist_mono() -> @kernel.Thm {
  conjlist_mono_c.get()
}

///|
/// CONJLIST_CONS
fn step_4() -> Unit raise {
  let t33 = @tactics.match_accept_tac(@gl.gl_and_rigth_true_th())
  let t32 = @simp.once_rewrite_tac(@list.List([@gl.gl_iff_sym()]))
  let t31 = @simp.rewrite_tac(@list.List([conjlist()]))
  let t30 = @tactics.pop_assum(fn(x27 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s28 = @tactics.subst1_tac(x27)
    fn(x29 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s28(x29)
    }
  })
  let t26 = @simp.rewrite_tac(@list.List([@gl.gl_iff_refl_th()]))
  let t25 = @simp.rewrite_tac(@list.List([conjlist()]))
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t25), @class.cond_cases_tac), t26), t30), t31), t32), t33)
  conjlist_cons_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ X : List[Form], op_bar_minus_minus(op_lt_minus_gt(CONJLIST(CONS(p, X)), op_amp_amp(p, CONJLIST(X))))"), t34))
}

///|
let conjlist_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST_CONS")

///|
/// `CONJLIST_CONS`
pub fn conjlist_cons() -> @kernel.Thm {
  conjlist_cons_c.get()
}

///|
/// CONJLIST_IMP_HEAD
fn step_5() -> Unit raise {
  let t36 = @simp.rewrite_tac(@list.List([@gl.gl_and_left_th()]))
  let t37 = @list.List([@simp.asm_rewrite_tac(@list.List([@gl.gl_imp_refl_th()])), t36])
  let t35 = @simp.rewrite_tac(@list.List([conjlist()]))
  let t38 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t35), @class.cond_cases_tac), t37)
  conjlist_imp_head_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ X : List[Form], op_bar_minus_minus(op_minus_minus_gt(CONJLIST(CONS(p, X)), p))"), t38))
}

///|
let conjlist_imp_head_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST_IMP_HEAD")

///|
/// `CONJLIST_IMP_HEAD`
pub fn conjlist_imp_head() -> @kernel.Thm {
  conjlist_imp_head_c.get()
}

///|
/// CONJLIST_IMP_TAIL
fn step_6() -> Unit raise {
  let t40 = @simp.rewrite_tac(@list.List([@gl.gl_and_right_th()]))
  let t41 = @list.List([@simp.asm_rewrite_tac(@list.List([conjlist(), @gl.gl_imp_clauses()])), t40])
  let t39 = @simp.rewrite_tac(@list.List([conjlist()]))
  let t42 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t39), @class.cond_cases_tac), t41)
  conjlist_imp_tail_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ X : List[Form], op_bar_minus_minus(op_minus_minus_gt(CONJLIST(CONS(p, X)), CONJLIST(X)))"), t42))
}

///|
let conjlist_imp_tail_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST_IMP_TAIL")

///|
/// `CONJLIST_IMP_TAIL`
pub fn conjlist_imp_tail() -> @kernel.Thm {
  conjlist_imp_tail_c.get()
}

///|
/// HEAD_TAIL_IMP_CONJLIST
fn step_7() -> Unit raise {
  let t44 = @simp.asm_simp_tac(@list.List([@gl.gl_and_intro()]))
  let t45 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t44])
  let t43 = @simp.rewrite_tac(@list.List([conjlist()]))
  let t46 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall p h t; ph pt"), t43), @class.cond_cases_tac), t45)
  head_tail_imp_conjlist_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ h : Form, ∀ t : List[Form], op_bar_minus_minus(op_minus_minus_gt(p, h)) && op_bar_minus_minus(op_minus_minus_gt(p, CONJLIST(t))) → op_bar_minus_minus(op_minus_minus_gt(p, CONJLIST(CONS(h, t))))"), t46))
}

///|
let head_tail_imp_conjlist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HEAD_TAIL_IMP_CONJLIST")

///|
/// `HEAD_TAIL_IMP_CONJLIST`
pub fn head_tail_imp_conjlist() -> @kernel.Thm {
  head_tail_imp_conjlist_c.get()
}

///|
/// IMP_CONJLIST
fn step_8() -> Unit raise {
  let t56 = @simp.asm_simp_tac(@list.List([]))
  let t55 = @tactics.match_mp_tac(head_tail_imp_conjlist())
  let t54 = @list.List([@simp.rewrite_tac(@list.List([conjlist(), @gl.gl_imp_clauses()])), @tactics.all_tac])
  let t53 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t51 = @simp.asm_simp_tac(@list.List([conjlist_imp_mem()]))
  let t50 = @tactics.exists_tac(@term_syntax.parse_term("CONJLIST((X : List[Form]))"))
  let t49 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t52 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t49), t50), t51), @tactics.all_tac])
  let t57 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("(∀ X : List[Form], ∀ q : Form, op_bar_minus_minus(op_minus_minus_gt((p : Form), CONJLIST(X))) && MEM(q, X) → op_bar_minus_minus(op_minus_minus_gt(p, q))) && (∀ X : List[Form], (∀ q : Form, MEM(q, X) → op_bar_minus_minus(op_minus_minus_gt(p, q))) → op_bar_minus_minus(op_minus_minus_gt(p, CONJLIST(X))))"), fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x47
    @meson.meson_tac(@list.List([th]))
  })), @tactics.conj_tac), t52), @lists.list_induct_tac), t53), t54), @tactics.disch_tac), t55), t56)
  imp_conjlist_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ X : List[Form], op_bar_minus_minus(op_minus_minus_gt(p, CONJLIST(X))) == (∀ q : Form, MEM(q, X) → op_bar_minus_minus(op_minus_minus_gt(p, q)))"), t57))
}

///|
let imp_conjlist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMP_CONJLIST")

///|
/// `IMP_CONJLIST`
pub fn imp_conjlist() -> @kernel.Thm {
  imp_conjlist_c.get()
}

///|
/// CONJLIST_IMP_SUBLIST
fn step_9() -> Unit raise {
  let t58 = @meson.meson_tac(@list.List([conjlist_imp_mem()]))
  let t59 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.sublist(), imp_conjlist()])), t58)
  conjlist_imp_sublist_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ Y : List[Form], SUBLIST(Y, X) → op_bar_minus_minus(op_minus_minus_gt(CONJLIST(X), CONJLIST(Y)))"), t59))
}

///|
let conjlist_imp_sublist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST_IMP_SUBLIST")

///|
/// `CONJLIST_IMP_SUBLIST`
pub fn conjlist_imp_sublist() -> @kernel.Thm {
  conjlist_imp_sublist_c.get()
}

///|
/// CONJLIST_IMP
fn step_10() -> Unit raise {
  let t80 = @meson.meson_tac(@list.List([conjlist_cons(), @gl.gl_iff_imp2()]))
  let t76 = @simp.asm_rewrite_tac(@list.List([@lists.mem()]))
  let t72 = @term_syntax.parse_term("(p : Form)")
  let t75 = @tactics.first_x_assum(fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s70 = @tactics.mp_tac(x69)
      fn(x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s70(x71)
      }
    })(((x73 : @kernel.Thm) => @bool.spec(t72, x73))(x74))
  })
  let t68 = @theorems.intro_tac("forall p; p")
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t68), t75), t76)
  let t67 = @meson.meson_tac(@list.List([conjlist_imp_mem(), @gl.gl_imp_trans()]))
  let t66 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t64 = @term_syntax.parse_term("(h : Form)")
  let t78 = @list.List([@tactics.then_tac(@tactics.then_tac(@theorems.hyp_tac("hp: +", (x65 : @kernel.Thm) => @bool.spec(t64, x65)), t66), t67), t77])
  let t79 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_and_intro()), @tactics.conj_tac), t78), @tactics.all_tac])
  let t63 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp((h : Form), CONJLIST((t : List[Form])))"))
  let t62 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t61 = @theorems.intro_tac("hp")
  let t60 = @list.List([@simp.rewrite_tac(@list.List([conjlist(), @gl.gl_imp_clauses()])), @tactics.all_tac])
  let t81 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t60), t61), t62), t63), @tactics.conj_tac), t79), t80)
  conjlist_imp_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Form], ∀ m : List[Form], (∀ p : Form, MEM(p, m) → (∃ q : Form, MEM(q, l) && op_bar_minus_minus(op_minus_minus_gt(q, p)))) → op_bar_minus_minus(op_minus_minus_gt(CONJLIST(l), CONJLIST(m)))"), t81))
}

///|
let conjlist_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST_IMP")

///|
/// `CONJLIST_IMP`
pub fn conjlist_imp() -> @kernel.Thm {
  conjlist_imp_c.get()
}

///|
/// CONJLIST_APPEND
fn step_11() -> Unit raise {
  let t99 = @tactics.match_accept_tac(conjlist_cons())
  let t98 = @simp.once_rewrite_tac(@list.List([@gl.gl_iff_sym()]))
  let t97 = @simp.rewrite_tac(@list.List([@gl.gl_iff_refl_th()]))
  let t96 = @tactics.match_mp_tac(@gl.gl_and_subst_th())
  let t95 = @list.List([@meson.meson_tac(@list.List([@gl.gl_and_assoc_th(), @gl.gl_iff_sym()])), @tactics.all_tac])
  let t94 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_amp_amp((h : Form), CONJLIST((t : List[Form]))), CONJLIST((m : List[Form])))"))
  let t93 = @tactics.match_mp_tac(@gl.gl_iff_trans())
  let t91 = @simp.asm_rewrite_tac(@list.List([@gl.gl_iff_refl_th()]))
  let t92 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_and_subst_th()), t91), @tactics.all_tac])
  let t90 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp((h : Form), op_amp_amp(CONJLIST((t : List[Form])), CONJLIST((m : List[Form]))))"))
  let t89 = @tactics.match_mp_tac(@gl.gl_iff_trans())
  let t88 = @simp.rewrite_tac(@list.List([conjlist_cons()]))
  let t87 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp((h : Form), CONJLIST(APPEND((t : List[Form]), (m : List[Form]))))"))
  let t86 = @tactics.match_mp_tac(@gl.gl_iff_trans())
  let t84 = @tactics.match_accept_tac(@gl.gl_and_left_true_th())
  let t83 = @simp.once_rewrite_tac(@list.List([@gl.gl_iff_sym()]))
  let t85 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([conjlist()])), t83), t84), @tactics.all_tac])
  let t82 = @simp.rewrite_tac(@list.List([@lists.append()]))
  let t100 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.fix_tac("m"), @lists.list_induct_tac), t82), t85), t86), t87), t88), t89), t90), @tactics.conj_tac), t92), t93), t94), @tactics.conj_tac), t95), t96), t97), t98), t99)
  conjlist_append_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Form], ∀ m : List[Form], op_bar_minus_minus(op_lt_minus_gt(CONJLIST(APPEND(l, m)), op_amp_amp(CONJLIST(l), CONJLIST(m))))"), t100))
}

///|
let conjlist_append_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST_APPEND")

///|
/// `CONJLIST_APPEND`
pub fn conjlist_append() -> @kernel.Thm {
  conjlist_append_c.get()
}

///|
/// FALSE_NOT_CONJLIST
fn step_12() -> Unit raise {
  let t106 = @tactics.pop_assum(fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s104 = @tactics.match_accept_tac(x103)
    fn(x105 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s104(x105)
    }
  })
  let t102 = @tactics.match_mp_tac(conjlist_imp_mem())
  let t101 = @simp.rewrite_tac(@list.List([@gl.gl_not_def()]))
  let t107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall X; X"), t101), t102), t106)
  false_not_conjlist_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], MEM(False, X) → op_bar_minus_minus(Not(CONJLIST(X)))"), t107))
}

///|
let false_not_conjlist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FALSE_NOT_CONJLIST")

///|
/// `FALSE_NOT_CONJLIST`
pub fn false_not_conjlist() -> @kernel.Thm {
  false_not_conjlist_c.get()
}

///|
/// CONJLIST_MAP_BOX
fn step_13() -> Unit raise {
  let t125 = @tactics.match_accept_tac(conjlist_cons())
  let t124 = @simp.once_rewrite_tac(@list.List([@gl.gl_iff_sym()]))
  let t123 = @tactics.match_mp_tac(@gl.gl_necessitation())
  let t122 = @tactics.match_mp_tac(@gl.gl_box_iff())
  let t121 = @list.List([@meson.meson_tac(@list.List([@gl.gl_box_and_th(), @gl.gl_box_and_inv_th(), @gl.gl_imp_antisym()])), @tactics.all_tac])
  let t120 = @tactics.exists_tac(@term_syntax.parse_term("Box(op_amp_amp((h : Form), CONJLIST((t : List[Form]))))"))
  let t119 = @tactics.match_mp_tac(@gl.gl_iff_trans())
  let t117 = @meson.asm_meson_tac(@list.List([@gl.gl_and_left_th(), @gl.gl_and_right_th(), @gl.gl_iff_imp1(), @gl.gl_iff_imp2(), @gl.gl_imp_trans()]))
  let t116 = @tactics.match_mp_tac(@gl.gl_and_intro())
  let t118 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_imp_antisym()), @tactics.conj_tac), t116), t117), @tactics.all_tac])
  let t115 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(Box((h : Form)), Box(CONJLIST((t : List[Form]))))"))
  let t114 = @tactics.match_mp_tac(@gl.gl_iff_trans())
  let t113 = @list.List([@tactics.match_accept_tac(conjlist_cons()), @tactics.all_tac])
  let t112 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(Box((h : Form)), CONJLIST(MAP(Box, (t : List[Form]))))"))
  let t111 = @tactics.match_mp_tac(@gl.gl_iff_trans())
  let t110 = @simp.rewrite_tac(@list.List([@lists.map()]))
  let t109 = @simp.simp_tac(@list.List([@gl.gl_add_assum(), @gl.gl_truth_th(), @gl.gl_necessitation()]))
  let t108 = @tactics.match_mp_tac(@gl.gl_imp_antisym())
  let t126 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@lists.list_induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([conjlist(), @lists.map(), @gl.gl_iff_refl_th()])), t108), t109), @tactics.all_tac])), t110), t111), t112), @tactics.conj_tac), t113), t114), t115), @tactics.conj_tac), t118), t119), t120), @tactics.conj_tac), t121), t122), t123), t124), t125)
  conjlist_map_box_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Form], op_bar_minus_minus(op_lt_minus_gt(CONJLIST(MAP(Box, l)), Box(CONJLIST(l))))"), t126))
}

///|
let conjlist_map_box_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJLIST_MAP_BOX")

///|
/// `CONJLIST_MAP_BOX`
pub fn conjlist_map_box() -> @kernel.Thm {
  conjlist_map_box_c.get()
}

///|
/// CONSISTENT
fn step_14() -> Unit raise {
  consistent_c.set(@pair.new_definition(@term_syntax.parse_term("(CONSISTENT : (List[Form]) -> Bool)((l : List[Form])) == !op_bar_minus_minus(Not(CONJLIST(l)))")))
}

///|
let consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONSISTENT")

///|
/// `CONSISTENT`
pub fn consistent() -> @kernel.Thm {
  consistent_c.get()
}

///|
/// CONSISTENT_SING
fn step_15() -> Unit raise {
  let t127 = @simp.rewrite_tac(@list.List([consistent(), conjlist()]))
  consistent_sing_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, CONSISTENT([p]) == !op_bar_minus_minus(Not(p))"), t127))
}

///|
let consistent_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONSISTENT_SING")

///|
/// `CONSISTENT_SING`
pub fn consistent_sing() -> @kernel.Thm {
  consistent_sing_c.get()
}

///|
/// CONSISTENT_LEMMA
fn step_16() -> Unit raise {
  let t132 = @meson.meson_tac(@list.List([@gl.gl_nc_th()]))
  let t131 = @meson.asm_meson_tac(@list.List([conjlist_imp_mem(), @gl.gl_imp_trans(), @gl.gl_and_pair_th()]))
  let t133 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_and_intro()), t131), t132])
  let t130 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp((p : Form), Not(p))"))
  let t129 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t128 = @simp.rewrite_tac(@list.List([@gl.gl_not_def()]))
  let t134 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t128), t129), t130), @tactics.conj_tac), t133)
  consistent_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ p : Form, MEM(p, X) && MEM(Not(p), X) → op_bar_minus_minus(Not(CONJLIST(X)))"), t134))
}

///|
let consistent_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONSISTENT_LEMMA")

///|
/// `CONSISTENT_LEMMA`
pub fn consistent_lemma() -> @kernel.Thm {
  consistent_lemma_c.get()
}

///|
/// CONSISTENT_SUBLIST
fn step_17() -> Unit raise {
  let t143 = @simp.asm_simp_tac(@list.List([conjlist_imp_sublist()]))
  let t142 = @simp.asm_rewrite_tac(@list.List([]))
  let t141 = @tactics.exists_tac(@term_syntax.parse_term("CONJLIST((Y : List[Form]))"))
  let t140 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t139 = @theorems.intro_tac("inc sub")
  let t138 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus(op_minus_minus_gt(CONJLIST((Y : List[Form])), False)) && SUBLIST(Y, (X : List[Form])) → op_bar_minus_minus(op_minus_minus_gt(CONJLIST(X), False))"), fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x136
    @meson.asm_meson_tac(@list.List([th, @gl.gl_not_def()]))
  })
  let t135 = @simp.rewrite_tac(@list.List([consistent()]))
  let t144 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t135), t138), t139), t140), t141), t142), t143)
  consistent_sublist_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ Y : List[Form], CONSISTENT(X) && SUBLIST(Y, X) → CONSISTENT(Y)"), t144))
}

///|
let consistent_sublist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONSISTENT_SUBLIST")

///|
/// `CONSISTENT_SUBLIST`
pub fn consistent_sublist() -> @kernel.Thm {
  consistent_sublist_c.get()
}

///|
/// CONSISTENT_CONS
fn step_18() -> Unit raise {
  let t150 = @tactics.match_accept_tac(@gl.gl_de_morgan_and_th())
  let t149 = @tactics.match_accept_tac(conjlist_cons())
  let t151 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_not_subst()), t149), t150])
  let t148 = @tactics.exists_tac(@term_syntax.parse_term("Not(op_amp_amp((h : Form), CONJLIST((t : List[Form]))))"))
  let t147 = @tactics.match_mp_tac(@gl.gl_iff_trans())
  let t146 = @tactics.match_mp_tac(@gl.gl_iff())
  let t145 = @simp.rewrite_tac(@list.List([consistent()]))
  let t152 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t145), @tactics.ap_term_tac), t146), t147), t148), @tactics.conj_tac), t151)
  consistent_cons_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : Form, ∀ t : List[Form], CONSISTENT(CONS(h, t)) == !op_bar_minus_minus(op_bar_bar(Not(h), Not(CONJLIST(t))))"), t152))
}

///|
let consistent_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONSISTENT_CONS")

///|
/// `CONSISTENT_CONS`
pub fn consistent_cons() -> @kernel.Thm {
  consistent_cons_c.get()
}

///|
/// CONSISTENT_NC
fn step_19() -> Unit raise {
  let t158 = @simp.asm_simp_tac(@list.List([conjlist_imp_mem()]))
  let t157 = @tactics.match_mp_tac(@gl.gl_and_intro())
  let t156 = @simp.rewrite_tac(@list.List([@gl.gl_nc_th()]))
  let t155 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp((p : Form), Not(p))"))
  let t154 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t153 = @simp.rewrite_tac(@list.List([consistent(), @gl.gl_not_def()]))
  let t159 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall X p; p np"), t153), t154), t155), t156), t157), t158)
  consistent_nc_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ p : Form, MEM(p, X) && MEM(Not(p), X) → !CONSISTENT(X)"), t159))
}

///|
let consistent_nc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONSISTENT_NC")

///|
/// `CONSISTENT_NC`
pub fn consistent_nc() -> @kernel.Thm {
  consistent_nc_c.get()
}

///|
/// CONSISTENT_EM
fn step_20() -> Unit raise {
  let t177 = @tactics.match_accept_tac(@gl.gl_axiom_addimp())
  let t176 = @tactics.match_accept_tac(@gl.gl_imp_refl_th())
  let t178 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_add_assum()), t176), t177])
  let t175 = @simp.rewrite_tac(@list.List([@gl.gl_disj_imp()]))
  let t179 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_imp_swap()), t175), @tactics.conj_tac), t178)
  let t173 = @tactics.match_accept_tac(@gl.gl_axiom_addimp())
  let t172 = @tactics.match_accept_tac(@gl.gl_ex_falso_th())
  let t171 = @tactics.match_mp_tac(@gl.gl_add_assum())
  let t170 = @simp.rewrite_tac(@list.List([@gl.gl_nc_th()]))
  let t169 = @tactics.exists_tac(@term_syntax.parse_term("False"))
  let t168 = @tactics.match_mp_tac(@gl.gl_frege())
  let t167 = @tactics.match_mp_tac(@gl.gl_shunt())
  let t174 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_imp_swap()), t167), t168), t169), t170), t171), t172), t173])
  let t166 = @simp.rewrite_tac(@list.List([@gl.gl_disj_imp()]))
  let t180 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_imp_swap()), t166), @tactics.conj_tac), t174), t179])
  let t165 = @simp.rewrite_tac(@list.List([@gl.gl_disj_imp()]))
  let t164 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus(op_minus_minus_gt(op_bar_bar(Not((h : Form)), Not(CONJLIST((t : List[Form])))), op_minus_minus_gt(op_bar_bar(Not(Not(h)), Not(CONJLIST(t))), Not(CONJLIST(t)))))"), fn(x162 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x162
    @meson.meson_tac(@list.List([th, @gl.gl_modusponens()]))
  })
  let t161 = @simp.rewrite_tac(@list.List([consistent()]))
  let t160 = @simp.rewrite_tac(@list.List([consistent_cons()]))
  let t181 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t160), t161), t164), t165), @tactics.conj_tac), t180)
  consistent_em_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : Form, ∀ t : List[Form], CONSISTENT(t) → CONSISTENT(CONS(h, t)) || CONSISTENT(CONS(Not(h), t))"), t181))
}

///|
let consistent_em_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONSISTENT_EM")

///|
/// `CONSISTENT_EM`
pub fn consistent_em() -> @kernel.Thm {
  consistent_em_c.get()
}

///|
/// FALSE_IMP_NOT_CONSISTENT
fn step_21() -> Unit raise {
  let t182 = @simp.simp_tac(@list.List([consistent(), false_not_conjlist()]))
  false_imp_not_consistent_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], MEM(False, X) → !CONSISTENT(X)"), t182))
}

///|
let false_imp_not_consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FALSE_IMP_NOT_CONSISTENT")

///|
/// `FALSE_IMP_NOT_CONSISTENT`
pub fn false_imp_not_consistent() -> @kernel.Thm {
  false_imp_not_consistent_c.get()
}

///|
/// MAXIMAL_CONSISTENT
fn step_22() -> Unit raise {
  maximal_consistent_c.set(@pair.new_definition(@term_syntax.parse_term("(MAXIMAL_CONSISTENT : (Form, List[Form]) -> Bool)((p : Form), (X : List[Form])) == (CONSISTENT(X) && NOREPETITION(X) && (∀ q : Form, SUBFORMULA(q, p) → MEM(q, X) || MEM(Not(q), X)))")))
}

///|
let maximal_consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAXIMAL_CONSISTENT")

///|
/// `MAXIMAL_CONSISTENT`
pub fn maximal_consistent() -> @kernel.Thm {
  maximal_consistent_c.get()
}

///|
/// MAXIMAL_CONSISTENT_LEMMA
fn step_23() -> Unit raise {
  let t198 = @simp.asm_rewrite_tac(@list.List([consistent(), @gl.gl_not_def()]))
  let t197 = @tactics.subgoal_then(@term_syntax.parse_term("!CONSISTENT((X : List[Form]))"), fn(x195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x195
    @meson.asm_meson_tac(@list.List([th, maximal_consistent()]))
  })
  let t194 = @list.List([@meson.asm_meson_tac(@list.List([@gl.gl_imp_trans(), @gl.gl_nc_th()])), @tactics.all_tac])
  let t193 = @theorems.claim_tac("rmk3", @term_syntax.parse_term("op_bar_minus_minus(op_minus_minus_gt(CONJLIST((X : List[Form])), False))"))
  let t190 = @meson.asm_meson_tac(@list.List([conjlist_imp_mem()]))
  let t191 = @list.List([@meson.asm_meson_tac(@list.List([conjlist_mono(), @gl.gl_imp_trans()])), t190])
  let t192 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_and_intro()), @tactics.conj_tac), t191), @tactics.all_tac])
  let t189 = @theorems.claim_tac("rmk2", @term_syntax.parse_term("op_bar_minus_minus(op_minus_minus_gt(CONJLIST((X : List[Form])), op_amp_amp((b : Form), Not(b))))"))
  let t188 = @list.List([@meson.asm_meson_tac(@list.List([maximal_consistent()])), @tactics.all_tac])
  let t187 = @theorems.claim_tac("rmk", @term_syntax.parse_term("MEM(Not((b : Form)), (X : List[Form]))"))
  let t186 = @class.refute_then(fn(x183 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s184 = @tactics.assume_tac(x183)
    fn(x185 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s184(x185)
    }
  })
  let t199 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall p X A b; mconst subl b Ab"), t186), t187), t188), t189), t192), t193), t194), t197), t198)
  maximal_consistent_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ X : List[Form], ∀ A : List[Form], ∀ b : Form, MAXIMAL_CONSISTENT(p, X) && (∀ q : Form, MEM(q, A) → MEM(q, X)) && SUBFORMULA(b, p) && op_bar_minus_minus(op_minus_minus_gt(CONJLIST(A), b)) → MEM(b, X)"), t199))
}

///|
let maximal_consistent_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAXIMAL_CONSISTENT_LEMMA")

///|
/// `MAXIMAL_CONSISTENT_LEMMA`
pub fn maximal_consistent_lemma() -> @kernel.Thm {
  maximal_consistent_lemma_c.get()
}

///|
/// MAXIMAL_CONSISTENT_MEM_NOT
fn step_24() -> Unit raise {
  let t200 = @meson.meson_tac(@list.List([consistent_nc()]))
  let t201 = @tactics.then_tac(@simp.rewrite_tac(@list.List([maximal_consistent()])), t200)
  maximal_consistent_mem_not_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ p : Form, ∀ q : Form, MAXIMAL_CONSISTENT(p, X) && SUBFORMULA(q, p) → MEM(Not(q), X) == !MEM(q, X)"), t201))
}

///|
let maximal_consistent_mem_not_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAXIMAL_CONSISTENT_MEM_NOT")

///|
/// `MAXIMAL_CONSISTENT_MEM_NOT`
pub fn maximal_consistent_mem_not() -> @kernel.Thm {
  maximal_consistent_mem_not_c.get()
}

///|
/// MAXIMAL_CONSISTENT_MEM_CASES
fn step_25() -> Unit raise {
  let t202 = @meson.meson_tac(@list.List([consistent_nc()]))
  let t203 = @tactics.then_tac(@simp.rewrite_tac(@list.List([maximal_consistent()])), t202)
  maximal_consistent_mem_cases_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ p : Form, ∀ q : Form, MAXIMAL_CONSISTENT(p, X) && SUBFORMULA(q, p) → MEM(q, X) || MEM(Not(q), X)"), t203))
}

///|
let maximal_consistent_mem_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAXIMAL_CONSISTENT_MEM_CASES")

///|
/// `MAXIMAL_CONSISTENT_MEM_CASES`
pub fn maximal_consistent_mem_cases() -> @kernel.Thm {
  maximal_consistent_mem_cases_c.get()
}

///|
/// MAXIMAL_CONSISTENT_SUBFORMULA_MEM_EQ_DERIVABLE
fn step_26() -> Unit raise {
  let t218 = @simp.asm_simp_tac(@list.List([@gl.gl_and_intro(), conjlist_imp_mem()]))
  let t217 = @simp.rewrite_tac(@list.List([@gl.gl_nc_th()]))
  let t216 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp((q : Form), Not(q))"))
  let t215 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t214 = @simp.rewrite_tac(@list.List([@gl.gl_not_def()]))
  let t213 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus(Not(CONJLIST((w : List[Form]))))"), fn(x211 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x211
    @meson.asm_meson_tac(@list.List([th]))
  })
  let t209 = @theorems.intro_tac("deriv")
  let t210 = @list.List([@meson.asm_meson_tac(@list.List([])), t209])
  let t208 = @theorems.claim_tac("nq", @term_syntax.parse_term("MEM(Not((q : Form)), (w : List[Form]))"))
  let t207 = @simp.asm_simp_tac(@list.List([conjlist_imp_mem()]))
  let t206 = @misc.label_asm_cases_tac("q", @term_syntax.parse_term("MEM((q : Form), (w : List[Form]))"))
  let t205 = @theorems.intro_tac("(w em) sub")
  let t204 = @simp.rewrite_tac(@list.List([maximal_consistent(), consistent()]))
  let t219 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t204), t205), t206), t207), t208), t210), t213), t214), t215), t216), t217), t218)
  maximal_consistent_subformula_mem_eq_derivable_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ w : List[Form], ∀ q : Form, MAXIMAL_CONSISTENT(p, w) && SUBFORMULA(q, p) → MEM(q, w) == op_bar_minus_minus(op_minus_minus_gt(CONJLIST(w), q))"), t219))
}

///|
let maximal_consistent_subformula_mem_eq_derivable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAXIMAL_CONSISTENT_SUBFORMULA_MEM_EQ_DERIVABLE")

///|
/// `MAXIMAL_CONSISTENT_SUBFORMULA_MEM_EQ_DERIVABLE`
pub fn maximal_consistent_subformula_mem_eq_derivable() -> @kernel.Thm {
  maximal_consistent_subformula_mem_eq_derivable_c.get()
}

///|
/// MAXIMAL_CONSISTENT_SUBFORMULA_MEM_NEG_EQ_DERIVABLE
fn step_27() -> Unit raise {
  let t234 = @simp.asm_simp_tac(@list.List([@gl.gl_and_intro(), conjlist_imp_mem()]))
  let t233 = @simp.rewrite_tac(@list.List([@gl.gl_nc_th()]))
  let t232 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp((q : Form), Not(q))"))
  let t231 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t230 = @simp.rewrite_tac(@list.List([@gl.gl_not_def()]))
  let t229 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus(Not(CONJLIST((w : List[Form]))))"), fn(x227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x227
    @meson.asm_meson_tac(@list.List([th]))
  })
  let t225 = @theorems.intro_tac("deriv")
  let t226 = @list.List([@meson.asm_meson_tac(@list.List([])), t225])
  let t224 = @theorems.claim_tac("nq", @term_syntax.parse_term("MEM((q : Form), (w : List[Form]))"))
  let t223 = @simp.asm_simp_tac(@list.List([conjlist_imp_mem()]))
  let t222 = @misc.label_asm_cases_tac("q", @term_syntax.parse_term("MEM(Not((q : Form)), (w : List[Form]))"))
  let t221 = @theorems.intro_tac("(w em) sub")
  let t220 = @simp.rewrite_tac(@list.List([maximal_consistent(), consistent()]))
  let t235 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t220), t221), t222), t223), t224), t226), t229), t230), t231), t232), t233), t234)
  maximal_consistent_subformula_mem_neg_eq_derivable_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ w : List[Form], ∀ q : Form, MAXIMAL_CONSISTENT(p, w) && SUBFORMULA(q, p) → MEM(Not(q), w) == op_bar_minus_minus(op_minus_minus_gt(CONJLIST(w), Not(q)))"), t235))
}

///|
let maximal_consistent_subformula_mem_neg_eq_derivable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAXIMAL_CONSISTENT_SUBFORMULA_MEM_NEG_EQ_DERIVABLE")

///|
/// `MAXIMAL_CONSISTENT_SUBFORMULA_MEM_NEG_EQ_DERIVABLE`
pub fn maximal_consistent_subformula_mem_neg_eq_derivable() -> @kernel.Thm {
  maximal_consistent_subformula_mem_neg_eq_derivable_c.get()
}

///|
/// GL/completeness.ml:283
fn step_28() -> Unit raise {
  @printer.parse_as_infix("SUBSENTENCE", @printer.get_infix_status("SUBFORMULA"))
}

///|
let subsentence_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBSENTENCE_RULES")

///|
/// `SUBSENTENCE_RULES`
pub fn subsentence_rules() -> @kernel.Thm {
  subsentence_rules_c.get()
}

///|
let subsentence_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBSENTENCE_INDUCT")

///|
/// `SUBSENTENCE_INDUCT`
pub fn subsentence_induct() -> @kernel.Thm {
  subsentence_induct_c.get()
}

///|
let subsentence_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBSENTENCE_CASES")

///|
/// `SUBSENTENCE_CASES`
pub fn subsentence_cases() -> @kernel.Thm {
  subsentence_cases_c.get()
}

///|
/// SUBSENTENCE_RULES, SUBSENTENCE_INDUCT, SUBSENTENCE_CASES
fn step_29() -> Unit raise {
  let (subsentence_rules, subsentence_induct, subsentence_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ p : Form, ∀ q : Form, SUBFORMULA(p, q) → (SUBSENTENCE : (Form, Form) -> Bool)(p, q)) && (∀ p : Form, ∀ q : Form, SUBFORMULA(p, q) → SUBSENTENCE(Not(p), q))"))
  subsentence_rules_c.set(subsentence_rules)
  subsentence_induct_c.set(subsentence_induct)
  subsentence_cases_c.set(subsentence_cases)
}

///|
/// GL_STANDARD_FRAME
fn step_30() -> Unit raise {
  gl_standard_frame_c.set(@pair.new_definition(@term_syntax.parse_term("(GL_STANDARD_FRAME : (Form, ((List[Form]) -> Bool, (List[Form], List[Form]) -> Bool)) -> Bool)((p : Form), ((W : (List[Form]) -> Bool), (R : (List[Form], List[Form]) -> Bool))) == (W == {(w : List[Form]) | MAXIMAL_CONSISTENT(p, w) && (∀ q : Form, MEM(q, w) → SUBSENTENCE(q, p))} && ITF((W, R)) && (∀ q : Form, ∀ w : List[Form], SUBFORMULA(Box(q), p) && IN(w, W) → MEM(Box(q), w) == (∀ x : List[Form], R(w, x) → MEM(q, x))))")))
}

///|
let gl_standard_frame_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STANDARD_FRAME")

///|
/// `GL_STANDARD_FRAME`
pub fn gl_standard_frame() -> @kernel.Thm {
  gl_standard_frame_c.get()
}

///|
/// SUBFORMULA_IMP_SUBSENTENCE
fn step_31() -> Unit raise {
  let t236 = @simp.rewrite_tac(@list.List([subsentence_rules()]))
  subformula_imp_subsentence_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, SUBFORMULA(p, q) → SUBSENTENCE(p, q)"), t236))
}

///|
let subformula_imp_subsentence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBFORMULA_IMP_SUBSENTENCE")

///|
/// `SUBFORMULA_IMP_SUBSENTENCE`
pub fn subformula_imp_subsentence() -> @kernel.Thm {
  subformula_imp_subsentence_c.get()
}

///|
/// SUBFORMULA_IMP_NEG_SUBSENTENCE
fn step_32() -> Unit raise {
  let t237 = @simp.rewrite_tac(@list.List([subsentence_rules()]))
  subformula_imp_neg_subsentence_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, SUBFORMULA(p, q) → SUBSENTENCE(Not(p), q)"), t237))
}

///|
let subformula_imp_neg_subsentence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBFORMULA_IMP_NEG_SUBSENTENCE")

///|
/// `SUBFORMULA_IMP_NEG_SUBSENTENCE`
pub fn subformula_imp_neg_subsentence() -> @kernel.Thm {
  subformula_imp_neg_subsentence_c.get()
}

///|
/// GL_STANDARD_MODEL
fn step_33() -> Unit raise {
  gl_standard_model_c.set(@pair.new_definition(@term_syntax.parse_term("(GL_STANDARD_MODEL : (Form, ((List[Form]) -> Bool, (List[Form], List[Form]) -> Bool), (List[Char], List[Form]) -> Bool) -> Bool)((p : Form), ((W : (List[Form]) -> Bool), (R : (List[Form], List[Form]) -> Bool)), (V : (List[Char], List[Form]) -> Bool)) == (GL_STANDARD_FRAME(p, (W, R)) && (∀ a : List[Char], ∀ w : List[Form], IN(w, W) → V(a, w) == (MEM(Atom(a), w) && SUBFORMULA(Atom(a), p))))")))
}

///|
let gl_standard_model_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STANDARD_MODEL")

///|
/// `GL_STANDARD_MODEL`
pub fn gl_standard_model() -> @kernel.Thm {
  gl_standard_model_c.get()
}

///|
/// GL_truth_lemma
fn step_34() -> Unit raise {
  let t458 = @simp.rewrite_tac(@list.List([]))
  let t457 = @tactics.disch_then(fn(x456 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x453 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s454 = @tactics.subst1_tac(x453)
      fn(x455 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s454(x455)
      }
    })(@equal.gsym(x456))
  })
  let t452 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t449 = @term_syntax.parse_term("(w' : List[Form])")
  let t451 = @theorems.hyp_tac("a: +", (x450 : @kernel.Thm) => @bool.spec(t449, x450))
  let t446 = @kernel.assume_rule(@term_syntax.parse_term("SUBFORMULA((a : Form), (p : Form))"))
  let t448 = @theorems.hyp_tac("a", fn(x447 : @kernel.Thm) -> @kernel.Thm raise {
    @drule.match_mp(x447)(t446)
  })
  let t445 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t441 = @term_syntax.parse_term("(w' : List[Form])")
  let t444 = @tactics.remove_then("3", fn(x443 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x438 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s439 = @tactics.mp_tac(x438)
      fn(x440 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s439(x440)
      }
    })(((x442 : @kernel.Thm) => @bool.spec(t441, x442))(x443))
  })
  let t437 = @theorems.intro_tac("forall[w']; w'")
  let t436 = @tactics.disch_then(fn(x433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s434 = @tactics.subst1_tac(x433)
    fn(x435 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s434(x435)
    }
  })
  let t432 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t427 = @term_syntax.parse_term("(w : List[Form])")
  let t428 = @list.List([@term_syntax.parse_term("(a : Form)"), t427])
  let t431 = @tactics.remove_then("1", fn(x430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x424 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s425 = @tactics.mp_tac(x424)
      fn(x426 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s425(x426)
      }
    })(((x429 : @kernel.Thm) => @bool.specl(t428, x429))(x430))
  })
  let t423 = @theorems.intro_tac("3")
  let t421 = @meson.asm_meson_tac(@list.List([]))
  let t420 = @simp.asm_rewrite_tac(@list.List([]))
  let t419 = @tactics.disch_then(@tactics.match_mp_tac)
  let t418 = @simp.asm_rewrite_tac(@list.List([]))
  let t417 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t412 = @term_syntax.parse_term("(w : List[Form])")
  let t413 = @list.List([@term_syntax.parse_term("(a : Form)"), t412])
  let t416 = @tactics.remove_then("1", fn(x415 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x409 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s410 = @tactics.mp_tac(x409)
      fn(x411 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s410(x411)
      }
    })(((x414 : @kernel.Thm) => @bool.specl(t413, x414))(x415))
  })
  let t408 = @tactics.disch_then(fn(x407 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s405 = @tactics.subst1_tac(x404)
      fn(x406 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s405(x406)
      }
    })(@equal.gsym(x407))
  })
  let t403 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t400 = @term_syntax.parse_term("(w' : List[Form])")
  let t402 = @theorems.hyp_tac("a: +", (x401 : @kernel.Thm) => @bool.spec(t400, x401))
  let t397 = @kernel.assume_rule(@term_syntax.parse_term("SUBFORMULA((a : Form), (p : Form))"))
  let t399 = @theorems.hyp_tac("a", fn(x398 : @kernel.Thm) -> @kernel.Thm raise {
    @drule.match_mp(x398)(t397)
  })
  let t422 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("boxa; forall w'; (maxw' subw') r"), t399), t402), @tactics.ants_tac), t403), t408), t416), @tactics.ants_tac), t417), t418), t419), t420), t421), @tactics.all_tac])
  let t396 = @theorems.hyp_tac("itf", @simp.rewrite_rule(@list.List([@gl.itf(), @sets.in_elim_thm()])))
  let t394 = @simp.asm_rewrite_tac(@list.List([@modal.subformula_inversion(), @modal.subformula_refl()]))
  let t393 = @tactics.exists_tac(@term_syntax.parse_term("Box((a : Form))"))
  let t395 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@modal.subformula_trans()), t393), t394), @tactics.all_tac])
  let t392 = @theorems.claim_tac("suba", @term_syntax.parse_term("SUBFORMULA((a : Form), (p : Form))"))
  let t391 = @simp.rewrite_tac(@list.List([@modal.holds(), @sets.in_elim_thm()]))
  let t459 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall a; a; sub; forall w; w"), t391), t392), t395), t396), @tactics.eq_tac), t422), t423), t431), @tactics.ants_tac), t432), t436), t437), t444), @tactics.ants_tac), t445), t448), t451), @tactics.ants_tac), t452), t457), t458)
  let t390 = @meson.asm_meson_tac(@list.List([@gl.gl_nc_th(), @gl.gl_imp_trans(), @gl.gl_and_intro(), @gl.gl_ex_falso_th(), @gl.gl_imp_swap(), @gl.gl_shunt()]))
  let t388 = @meson.asm_meson_tac(@list.List([@gl.gl_imp_swap(), @gl.gl_add_assum()]))
  let t389 = @list.List([@meson.asm_meson_tac(@list.List([maximal_consistent_mem_cases()])), t388, @tactics.all_tac])
  let t387 = @theorems.claim_tac("hq2 | hq2", @term_syntax.parse_term("op_bar_minus_minus(op_minus_minus_gt(CONJLIST((w : List[Form])), (q2 : Form))) || op_bar_minus_minus(op_minus_minus_gt(CONJLIST(w), Not(q2)))"))
  let t385 = @meson.asm_meson_tac(@list.List([@gl.gl_imp_swap(), @gl.gl_add_assum()]))
  let t386 = @list.List([@meson.asm_meson_tac(@list.List([maximal_consistent_mem_cases()])), t385, @tactics.all_tac])
  let t384 = @theorems.claim_tac("hq1 | hq1", @term_syntax.parse_term("op_bar_minus_minus(op_minus_minus_gt(CONJLIST((w : List[Form])), (q1 : Form))) || op_bar_minus_minus(op_minus_minus_gt(CONJLIST(w), Not(q1)))"))
  let t383 = @list.List([@meson.asm_meson_tac(@list.List([maximal_consistent_subformula_mem_neg_eq_derivable()])), @tactics.all_tac])
  let t382 = @theorems.claim_tac("rmk'", @term_syntax.parse_term("∀ q : Form, SUBFORMULA(q, (p : Form)) → MEM(Not(q), (w : List[Form])) == op_bar_minus_minus(op_minus_minus_gt(CONJLIST(w), Not(q)))"))
  let t380 = @meson.meson_tac(@list.List([@gl.gl_iff_def_th(), @gl.gl_iff_imp2()]))
  let t381 = @list.List([@tactics.match_mp_tac(@gl.gl_and_intro()), t380])
  let t379 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((q1 : Form), (q2 : Form)), op_minus_minus_gt(q2, q1))"))
  let t378 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t377 = @theorems.intro_tac("iff")
  let t376 = @list.List([@meson.meson_tac(@list.List([@gl.gl_frege(), @gl.gl_add_assum(), @gl.gl_modusponens_th(), @gl.gl_axiom_iffimp1(), @gl.gl_axiom_iffimp2()])), @tactics.all_tac])
  let t375 = @tactics.remove_then("sub", fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t460 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([])), t375), @tactics.eq_tac), t376), t377), t378), t379), @tactics.conj_tac), t381), t382), t383), t384), t386), t387), t389), t390)
  let t373 = @meson.asm_meson_tac(@list.List([conjlist_imp_mem(), @gl.gl_imp_trans(), @gl.gl_and_left_th()]))
  let t372 = @simp.rewrite_tac(@list.List([@gl.gl_and_right_th()]))
  let t371 = @tactics.match_mp_tac(@gl.gl_and_intro())
  let t370 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([@gl.gl_nc_th(), @gl.gl_imp_trans(), @gl.gl_ex_falso_th()]))])
  let t369 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp((q1 : Form), Not(q1))"))
  let t368 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t367 = @tactics.match_mp_tac(@gl.gl_shunt())
  let t365 = @meson.asm_meson_tac(@list.List([conjlist_imp_mem(), @gl.gl_imp_swap(), @gl.gl_add_assum()]))
  let t366 = @list.List([@meson.asm_meson_tac(@list.List([maximal_consistent_mem_cases()])), t365, @tactics.all_tac])
  let t364 = @theorems.claim_tac("hq1 | hq1", @term_syntax.parse_term("MEM((q1 : Form), (w : List[Form])) || MEM(Not(q1), w)"))
  let t362 = @theorems.intro_tac("imp")
  let t363 = @list.List([@meson.asm_meson_tac(@list.List([@gl.gl_frege(), conjlist_imp_mem()])), t362])
  let t461 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_simp_tac(@list.List([])), @tactics.eq_tac), t363), t364), t366), t367), t368), t369), @tactics.conj_tac), t370), t371), t372), t373)
  let t361 = @meson.asm_meson_tac(@list.List([conjlist_imp_mem(), @gl.gl_axiom_not(), @gl.gl_iff_imp1(), @gl.gl_imp_trans()]))
  let t360 = @tactics.match_mp_tac(@gl.gl_imp_swap())
  let t359 = @simp.rewrite_tac(@list.List([@gl.gl_disj_imp()]))
  let t358 = @tactics.match_mp_tac(@gl.gl_imp_swap())
  let t357 = @simp.asm_simp_tac(@list.List([conjlist_imp_mem()]))
  let t356 = @tactics.exists_tac(@term_syntax.parse_term("op_bar_bar((q1 : Form), (q2 : Form))"))
  let t355 = @tactics.match_mp_tac(@gl.gl_frege())
  let t353 = @simp.rewrite_tac(@list.List([]))
  let t352 = @meson.asm_meson_tac(@list.List([maximal_consistent(), consistent()]))
  let t354 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@gl.gl_not_def())])), t352), t353])
  let t351 = @tactics.subgoal_then(@term_syntax.parse_term("!op_bar_minus_minus(op_minus_minus_gt(CONJLIST((w : List[Form])), False))"), fn(x348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s349 = @tactics.mp_tac(x348)
    fn(x350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s349(x350)
    }
  })
  let t345 = @class.refute_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t346 = @simp.asm_rewrite_tac(@list.List([]))
  let t347 = @list.List([@meson.asm_meson_tac(@list.List([maximal_consistent_mem_cases()])), t346, t345])
  let t343 = @theorems.claim_tac("hq2 | hq2", @term_syntax.parse_term("MEM((q2 : Form), (w : List[Form])) || MEM(Not(q2), w)"))
  let t341 = @simp.asm_rewrite_tac(@list.List([]))
  let t342 = @list.List([@meson.asm_meson_tac(@list.List([maximal_consistent_mem_cases()])), t341, @tactics.all_tac])
  let t340 = @theorems.claim_tac("hq1 | hq1", @term_syntax.parse_term("MEM((q1 : Form), (w : List[Form])) || MEM(Not(q1), w)"))
  let t339 = @list.List([@simp.asm_simp_tac(@list.List([conjlist_imp_mem()])), @tactics.all_tac])
  let t338 = @theorems.claim_tac("wq1q2", @term_syntax.parse_term("op_bar_minus_minus(op_minus_minus_gt(CONJLIST((w : List[Form])), op_bar_bar((q1 : Form), (q2 : Form))))"))
  let t337 = @meson.asm_meson_tac(@list.List([@gl.gl_or_left_th(), @gl.gl_or_right_th(), @gl.gl_imp_trans()]))
  let t462 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.eq_tac, @list.List([@theorems.intro_tac("q1q2"), t337])), t338), t339), t340), t342), t343), t347), t351), t354), t355), t356), t357), t358), t359), @tactics.conj_tac), t360), t361)
  let t336 = @meson.asm_meson_tac(@list.List([maximal_consistent_subformula_mem_eq_derivable(), @gl.gl_and_intro(), @gl.gl_and_left_th(), @gl.gl_and_right_th(), @gl.gl_imp_trans()]))
  let t463 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([])), t336), t462, t461, t460, t459])
  let t334 = @list.List([@meson.asm_meson_tac(@list.List([maximal_consistent_subformula_mem_eq_derivable()])), @tactics.all_tac])
  let t333 = @theorems.claim_tac("rmk", @term_syntax.parse_term("∀ q : Form, SUBFORMULA(q, (p : Form)) → MEM(q, (w : List[Form])) == op_bar_minus_minus(op_minus_minus_gt(CONJLIST(w), q))"))
  let t332 = @tactics.disch_then(fn(x331 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s329 = @tactics.subst1_tac(x328)
      fn(x330 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s329(x330)
      }
    })(@equal.gsym(x331))
  })
  let t327 = @tactics.disch_then(fn(x326 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s324 = @tactics.subst1_tac(x323)
      fn(x325 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s324(x325)
      }
    })(@equal.gsym(x326))
  })
  let t322 = @tactics.hyp_tac(@simp.rewrite_tac, "w")(@list.List([]))
  let t316 = @term_syntax.parse_term("(w : List[Form])")
  let t319 = @tactics.disch_then(fn(x318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s314 = @tactics.mp_tac(x313)
      fn(x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s314(x315)
      }
    })(((x317 : @kernel.Thm) => @bool.spec(t316, x317))(x318))
  })
  let t320 = @tactics.then_tac(@theorems.intro_tac("sub2 +"), t319)
  let t321 = @list.List([@meson.asm_meson_tac(@list.List([@modal.subformula_trans(), @modal.subformula_inversion(), @modal.subformula_refl()])), t320])
  let t312 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(P : Bool) && (P && (Q : Bool) → (R : Bool)) → (P → Q) → R")))
  let t311 = @tactics.remove_then("q2", fn(x308 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s309 = @tactics.mp_tac(x308)
    fn(x310 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s309(x310)
    }
  })
  let t302 = @term_syntax.parse_term("(w : List[Form])")
  let t305 = @tactics.disch_then(fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x299 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s300 = @tactics.mp_tac(x299)
      fn(x301 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s300(x301)
      }
    })(((x303 : @kernel.Thm) => @bool.spec(t302, x303))(x304))
  })
  let t306 = @tactics.then_tac(@theorems.intro_tac("sub1 +"), t305)
  let t307 = @list.List([@meson.asm_meson_tac(@list.List([@modal.subformula_trans(), @modal.subformula_inversion(), @modal.subformula_refl()])), t306])
  let t298 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(P : Bool) && (P && (Q : Bool) → (R : Bool)) → (P → Q) → R")))
  let t297 = @tactics.remove_then("q1", fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s295 = @tactics.mp_tac(x294)
    fn(x296 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s295(x296)
    }
  })
  let t335 = @tactics.try_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall[q1] [q2]; q1 q2; sub; forall w; w"), t297), t298), @tactics.conj_tac), t307), t311), t312), @tactics.conj_tac), t321), t322), t327), t332), t333), t334))
  let t293 = @tactics.repeat_tac(@tactics.conj_tac)
  let t289 = @meson.asm_meson_tac(@list.List([maximal_consistent_mem_not()]))
  let t288 = @simp.asm_rewrite_tac(@list.List([]))
  let t285 = @term_syntax.parse_term("(w : List[Form])")
  let t290 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.remove_then("q", fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s283 = @tactics.mp_tac(x282)
      fn(x284 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s283(x284)
      }
    })(((x286 : @kernel.Thm) => @bool.spec(t285, x286))(x287))
  }), @tactics.ants_tac), t288), t289)
  let t291 = @list.List([@tactics.hyp_tac(@meson.meson_tac, "w sub1 q")(@list.List([maximal_consistent_mem_not()])), t290])
  let t280 = @theorems.intro_tac("sub1 q")
  let t281 = @list.List([@meson.asm_meson_tac(@list.List([@modal.subformula_trans(), @modal.subformula_inversion(), @modal.subformula_refl()])), t280])
  let t279 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(P : Bool) && (P && (Q : Bool) → (R : Bool)) → (P → Q) → R")))
  let t278 = @tactics.remove_then("q", fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s276 = @tactics.mp_tac(x275)
    fn(x277 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s276(x277)
    }
  })
  let t292 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall[q/a]; q; sub; forall w; w"), t278), t279), @tactics.conj_tac), t281), @tactics.eq_tac), t291), @tactics.all_tac])
  let t274 = @list.List([@simp.asm_simp_tac(@list.List([])), @tactics.all_tac])
  let t272 = @tactics.match_accept_tac(@gl.gl_not_true_th())
  let t271 = @tactics.match_mp_tac(@gl.gl_iff_imp1())
  let t270 = @simp.asm_simp_tac(@list.List([conjlist_imp_mem()]))
  let t269 = @tactics.exists_tac(@term_syntax.parse_term("Not(True)"))
  let t268 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t267 = @simp.rewrite_tac(@list.List([@gl.gl_not_def()]))
  let t266 = @simp.rewrite_tac(@list.List([consistent()]))
  let t265 = @tactics.remove_then("cons", fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s263 = @tactics.mp_tac(x262)
    fn(x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s263(x264)
    }
  })
  let t261 = @class.refute_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t259 = @simp.asm_rewrite_tac(@list.List([]))
  let t256 = @kernel.assume_rule(@term_syntax.parse_term("SUBFORMULA(True, (p : Form))"))
  let t258 = @theorems.hyp_tac("mem: t | nt", fn(x257 : @kernel.Thm) -> @kernel.Thm raise {
    @drule.match_mp(x257)(t256)
  })
  let t255 = @theorems.intro_tac("p; forall w; (cons (norep mem)) subf")
  let t273 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([maximal_consistent()])), t255), t258), t259), t261), t265), t266), t267), t268), t269), t270), t271), t272), @tactics.all_tac])
  let t253 = @meson.asm_meson_tac(@list.List([false_imp_not_consistent()]))
  let t252 = @theorems.hyp_tac("w -> cons memq", @simp.rewrite_rule(@list.List([maximal_consistent()])))
  let t254 = @list.List([@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("sub; forall w; w"), t252), t253), @tactics.all_tac])
  let t251 = @simp.rewrite_tac(@list.List([@modal.holds()]))
  let t250 = @tactics.match_mp_tac(@modal.form_induct())
  let t248 = @term_syntax.parse_term("(q : Form)")
  let t249 = @tactics.spec_tac(@term_syntax.parse_term("(q : Form)"), t248)
  let t247 = @theorems.hyp_tac("val", @simp.rewrite_rule(@list.List([@sets.forall_in_gspec()])))
  let t246 = @theorems.hyp_tac("1", @simp.rewrite_rule(@list.List([@sets.in_elim_thm()])))
  let t245 = @tactics.remove_then("q", fn(x242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s243 = @tactics.mp_tac(x242)
    fn(x244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s243(x244)
    }
  })
  let t241 = @simp.rewrite_tac(@list.List([@sets.forall_in_gspec()]))
  let t240 = @tactics.remove_then("W", @tactics.subst_var_tac)
  let t239 = @theorems.intro_tac("np ((W itf 1) val) q")
  let t238 = @simp.rewrite_tac(@list.List([gl_standard_model(), gl_standard_frame(), subsentence_cases()]))
  let t464 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t238), t239), t240), t241), t245), t246), t247), t249), t250), t251), @tactics.conj_tac), t254), @tactics.conj_tac), t273), @tactics.conj_tac), t274), @tactics.conj_tac), t292), t293), t335), t463)
  gl_truth_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ W : (List[Form]) -> Bool, ∀ R : (List[Form], List[Form]) -> Bool, ∀ p : Form, ∀ V : (List[Char], List[Form]) -> Bool, ∀ q : Form, !op_bar_minus_minus(p) && GL_STANDARD_MODEL(p, (W, R), V) && SUBFORMULA(q, p) → (∀ w : List[Form], IN(w, W) → MEM(q, w) == holds((W, R), V, q, w))"), t464))
}

///|
let gl_truth_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_truth_lemma")

///|
/// `GL_truth_lemma`
pub fn gl_truth_lemma() -> @kernel.Thm {
  gl_truth_lemma_c.get()
}

///|
/// EXTEND_MAXIMAL_CONSISTENT
fn step_35() -> Unit raise {
  let t554 = @meson.meson_tac(@list.List([]))
  let t553 = @simp.rewrite_tac(@list.List([@misc.sublist(), @lists.mem()]))
  let t552 = @tactics.remove_then("sub", fn(x549 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s550 = @tactics.mp_tac(x549)
    fn(x551 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s550(x551)
    }
  })
  let t548 = @simp.asm_rewrite_tac(@list.List([]))
  let t547 = @tactics.exists_tac(@term_syntax.parse_term("(M : List[Form])"))
  let t546 = @theorems.intro_tac("@M. max sub")
  let t544 = @meson.asm_meson_tac(@list.List([@misc.sublist(), subsentence_rules()]))
  let t543 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t542 = @list.List([@meson.asm_meson_tac(@list.List([consistent_em()])), @tactics.all_tac])
  let t545 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@misc.norepetition_clauses()])), @tactics.conj_tac), t542), t543), t544), @tactics.all_tac])
  let t538 = @term_syntax.parse_term("CONS(Not((h : Form)), (X : List[Form]))")
  let t541 = @tactics.remove_then("hpind", fn(x540 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x535 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s536 = @tactics.mp_tac(x535)
      fn(x537 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s536(x537)
      }
    })(((x539 : @kernel.Thm) => @bool.spec(t538, x539))(x540))
  })
  let t533 = @meson.meson_tac(@list.List([]))
  let t532 = @simp.rewrite_tac(@list.List([@misc.sublist(), @lists.mem()]))
  let t531 = @tactics.remove_then("sub", fn(x528 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s529 = @tactics.mp_tac(x528)
    fn(x530 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s529(x530)
    }
  })
  let t527 = @simp.asm_rewrite_tac(@list.List([]))
  let t526 = @tactics.exists_tac(@term_syntax.parse_term("(M : List[Form])"))
  let t525 = @theorems.intro_tac("@M. max sub")
  let t523 = @meson.asm_meson_tac(@list.List([@misc.sublist(), subformula_imp_subsentence()]))
  let t522 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t524 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@misc.norepetition_clauses(), @lists.mem()])), @tactics.conj_tac), t522), t523), @tactics.all_tac])
  let t519 = @term_syntax.parse_term("CONS((h : Form), (X : List[Form]))")
  let t534 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.remove_then("hpind", fn(x521 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s517 = @tactics.mp_tac(x516)
      fn(x518 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s517(x518)
      }
    })(((x520 : @kernel.Thm) => @bool.spec(t519, x520))(x521))
  }), @tactics.ants_tac), t524), t525), t526), t527), t531), t532), t533), @tactics.all_tac])
  let t515 = @misc.label_asm_cases_tac("consh", @term_syntax.parse_term("CONSISTENT(CONS((h : Form), (X : List[Form])))"))
  let t513 = @meson.asm_meson_tac(@list.List([]))
  let t510 = @term_syntax.parse_term("(X : List[Form])")
  let t514 = @list.List([@tactics.then_tac(@tactics.remove_then("hpind", fn(x512 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s508 = @tactics.mp_tac(x507)
      fn(x509 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s508(x509)
      }
    })(((x511 : @kernel.Thm) => @bool.spec(t510, x511))(x512))
  }), t513), @tactics.all_tac])
  let t506 = @misc.label_asm_cases_tac("nhmemX", @term_syntax.parse_term("MEM(Not((h : Form)), (X : List[Form]))"))
  let t504 = @meson.asm_meson_tac(@list.List([]))
  let t501 = @term_syntax.parse_term("(X : List[Form])")
  let t505 = @list.List([@tactics.then_tac(@tactics.remove_then("hpind", fn(x503 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x498 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s499 = @tactics.mp_tac(x498)
      fn(x500 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s499(x500)
      }
    })(((x502 : @kernel.Thm) => @bool.spec(t501, x502))(x503))
  }), t504), @tactics.all_tac])
  let t497 = @misc.label_asm_cases_tac("hmemX", @term_syntax.parse_term("MEM((h : Form), (X : List[Form]))"))
  let t496 = @theorems.intro_tac("forall X; cons uniq qmem qmem' subf")
  let t495 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t494 = @tactics.pop_assum(fn(x491 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s492 = ((x490 : @kernel.Thm) => @tactics.label_tac("hpind", x490))(x491)
    fn(x493 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s492(x493)
    }
  })
  let t488 = @simp.asm_rewrite_tac(@list.List([@misc.sublist_refl(), maximal_consistent()]))
  let t487 = @tactics.exists_tac(@term_syntax.parse_term("(X : List[Form])"))
  let t486 = @theorems.intro_tac("forall X; X uniq max subf")
  let t489 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@lists.mem()])), t486), t487), t488), @tactics.all_tac])
  let t484 = @meson.asm_meson_tac(@list.List([@misc.sublist_trans()]))
  let t483 = @simp.asm_rewrite_tac(@list.List([]))
  let t482 = @tactics.exists_tac(@term_syntax.parse_term("(M : List[Form])"))
  let t481 = @theorems.intro_tac("@M. max sub")
  let t479 = @meson.asm_meson_tac(@list.List([@misc.sublist()]))
  let t478 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t477 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t480 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([consistent_sublist()])), @tactics.all_tac])), @tactics.conj_tac), t477), @tactics.conj_tac), t478), t479), @tactics.all_tac])
  let t473 = @term_syntax.parse_term("(X : List[Form])")
  let t474 = @list.List([@term_syntax.parse_term("(L' : List[Form])"), t473])
  let t476 = @theorems.hyp_tac("P: +", (x475 : @kernel.Thm) => @bool.specl(t474, x475))
  let t471 = @bool.spec(@term_syntax.parse_term("(p : Form)"), @modal.subformula_list())
  let t472 = @theorems.destruct_tac("@L'. uniq L'")(t471)
  let t469 = @bool.ispec(@term_syntax.parse_term("(X' : List[Form])"), @misc.exists_norepetition())
  let t470 = @theorems.destruct_tac("@X. uniq sub1 sub2")(t469)
  let t485 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall[X']; cons' subf'"), t470), t472), t476), @tactics.ants_tac), t480), t481), t482), t483), t484)])
  let t555 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("∀ L : List[Form], ∀ X : List[Form], CONSISTENT(X) && NOREPETITION(X) && (∀ q : Form, MEM(q, X) → SUBSENTENCE(q, (p : Form))) && (∀ q : Form, MEM(q, L) → SUBFORMULA(q, p)) && (∀ q : Form, SUBFORMULA(q, p) → MEM(q, L) || MEM(q, X) || MEM(Not(q), X)) → (∃ M : List[Form], MAXIMAL_CONSISTENT(p, M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p)) && SUBLIST(X, M))"), fn(x466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s467 = ((x465 : @kernel.Thm) => @tactics.label_tac("P", x465))(x466)
    fn(x468 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s467(x468)
    }
  })), t485), @lists.list_induct_tac), t489), t494), t495), t496), t497), t505), t506), t514), t515), t534), t541), @tactics.ants_tac), t545), t546), t547), t548), t552), t553), t554)
  extend_maximal_consistent_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ X : List[Form], CONSISTENT(X) && (∀ q : Form, MEM(q, X) → SUBSENTENCE(q, p)) → (∃ M : List[Form], MAXIMAL_CONSISTENT(p, M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p)) && SUBLIST(X, M))"), t555))
}

///|
let extend_maximal_consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EXTEND_MAXIMAL_CONSISTENT")

///|
/// `EXTEND_MAXIMAL_CONSISTENT`
pub fn extend_maximal_consistent() -> @kernel.Thm {
  extend_maximal_consistent_c.get()
}

///|
/// NONEMPTY_MAXIMAL_CONSISTENT
fn step_36() -> Unit raise {
  let t566 = @meson.asm_meson_tac(@list.List([@misc.sublist(), @lists.mem()]))
  let t565 = @simp.asm_rewrite_tac(@list.List([]))
  let t564 = @tactics.exists_tac(@term_syntax.parse_term("(M : List[Form])"))
  let t562 = @meson.meson_tac(@list.List([subformula_imp_neg_subsentence(), @modal.subformula_refl()]))
  let t561 = @tactics.first_x_assum(@tactics.subst_var_tac)
  let t560 = @tactics.repeat_tac(@tactics.strip_tac)
  let t559 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t558 = @meson.asm_meson_tac(@list.List([@gl.gl_doubleneg_cl()]))
  let t563 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([consistent_sing()])), t558), @tactics.all_tac])), @tactics.gen_tac), t559), t560), t561), t562), @tactics.all_tac])
  let t556 = @term_syntax.parse_term("[Not((p : Form))]")
  let t557 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Form)"), t556]), extend_maximal_consistent()))
  let t567 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall p; p"), t557), @tactics.ants_tac), t563), @tactics.strip_tac), t564), t565), t566)
  nonempty_maximal_consistent_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, !op_bar_minus_minus(p) → (∃ M : List[Form], MAXIMAL_CONSISTENT(p, M) && MEM(Not(p), M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p)))"), t567))
}

///|
let nonempty_maximal_consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NONEMPTY_MAXIMAL_CONSISTENT")

///|
/// `NONEMPTY_MAXIMAL_CONSISTENT`
pub fn nonempty_maximal_consistent() -> @kernel.Thm {
  nonempty_maximal_consistent_c.get()
}

///|
/// GL_STANDARD_REL
fn step_37() -> Unit raise {
  gl_standard_rel_c.set(@pair.new_definition(@term_syntax.parse_term("(GL_STANDARD_REL : (Form, List[Form], List[Form]) -> Bool)((p : Form), (w : List[Form]), (x : List[Form])) == (MAXIMAL_CONSISTENT(p, w) && (∀ q : Form, MEM(q, w) → SUBSENTENCE(q, p)) && MAXIMAL_CONSISTENT(p, x) && (∀ q : Form, MEM(q, x) → SUBSENTENCE(q, p)) && (∀ B : Form, MEM(Box(B), w) → MEM(Box(B), x) && MEM(B, x)) && (∃ E : Form, MEM(Box(E), x) && MEM(Not(Box(E)), w)))")))
}

///|
let gl_standard_rel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STANDARD_REL")

///|
/// `GL_STANDARD_REL`
pub fn gl_standard_rel() -> @kernel.Thm {
  gl_standard_rel_c.get()
}

///|
/// ITF_MAXIMAL_CONSISTENT
fn step_38() -> Unit raise {
  let t609 = @meson.asm_meson_tac(@list.List([]))
  let t608 = @simp.asm_rewrite_tac(@list.List([]))
  let t607 = @theorems.intro_tac("forall x y z; (x1 x2) (y1 y2) (z1 z2) +")
  let t606 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), gl_standard_rel()]))
  let t604 = @meson.asm_meson_tac(@list.List([]))
  let t603 = @tactics.match_mp_tac(consistent_nc())
  let t602 = @tactics.subgoal_then(@term_syntax.parse_term("!CONSISTENT((M : List[Form]))"), fn(x600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x600
    @meson.asm_meson_tac(@list.List([th, maximal_consistent()]))
  })
  let t599 = @theorems.intro_tac("_ (@E. E1 E2)")
  let t598 = @simp.asm_rewrite_tac(@list.List([]))
  let t597 = @theorems.intro_tac("forall M; M sub")
  let t605 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.forall_in_gspec(), gl_standard_rel()])), t597), t598), t599), t602), t603), t604), @tactics.all_tac])
  let t595 = @simp.asm_rewrite_tac(@list.List([]))
  let t594 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), maximal_consistent()]))
  let t592 = @simp.rewrite_tac(@list.List([@modal.finite_subformula()]))
  let t591 = @tactics.match_mp_tac(@sets.finite_image())
  let t590 = @simp.rewrite_tac(@list.List([@sets.finite_union(), @modal.finite_subformula()]))
  let t588 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t587 = @tactics.match_mp_tac(@sets.fun_in_image())
  let t586 = @simp.asm_rewrite_tac(@list.List([]))
  let t585 = @tactics.disch_then(@tactics.struct_cases_tac)
  let t584 = @simp.gen_rewrite_tac(fn(x581 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s582 = @equal.land_conv(x581)
    fn(x583 : @kernel.Term) -> @kernel.Thm raise {
      s582(x583)
    }
  }, @list.List([subsentence_cases()]))
  let t580 = @simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm(), subsentence_rules()]))
  let t589 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.subset_antisym_eq()), @sets.subset(), @sets.forall_in_union(), @sets.forall_in_gspec(), @sets.forall_in_image()])), t580), @tactics.gen_tac), t584), t585), t586), @tactics.disj2_tac), t587), t588), @tactics.all_tac])
  let t579 = @tactics.subgoal_then(@term_syntax.parse_term("{(q : Form) | SUBSENTENCE(q, (p : Form))} == UNION({(q : Form) | SUBFORMULA(q, p)}, IMAGE(Not, {(q : Form) | SUBFORMULA(q, p)}))"), fn(x576 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s577 = @tactics.subst1_tac(x576)
    fn(x578 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s577(x578)
    }
  })
  let t575 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t593 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@misc.finite_norepetition()), t575), t579), t589), t590), t591), t592), @tactics.all_tac])
  let t573 = @tactics.exists_tac(@term_syntax.parse_term("{(l : List[Form]) | NOREPETITION(l) && (∀ q : Form, MEM(q, l) → IN(q, {(q : Form) | SUBSENTENCE(q, (p : Form))}))}"))
  let t596 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t573), @tactics.conj_tac), t593), t594), @tactics.gen_tac), @tactics.strip_tac), t595), @tactics.all_tac])
  let t571 = @meson.meson_tac(@list.List([]))
  let t572 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([gl_standard_rel(), @sets.in_elim_thm()])), t571), @tactics.all_tac])
  let t569 = @meson.asm_meson_tac(@list.List([nonempty_maximal_consistent()]))
  let t570 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty()), @sets.in_elim_thm()])), t569), @tactics.all_tac])
  let t568 = @simp.rewrite_tac(@list.List([@gl.itf()]))
  let t610 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall p; p"), t568), @tactics.conj_tac), t570), @tactics.conj_tac), t572), @tactics.conj_tac), t596), @tactics.conj_tac), t605), t606), t607), t608), t609)
  itf_maximal_consistent_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, !op_bar_minus_minus(p) → ITF(({(M : List[Form]) | MAXIMAL_CONSISTENT(p, M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p))}, GL_STANDARD_REL(p)))"), t610))
}

///|
let itf_maximal_consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ITF_MAXIMAL_CONSISTENT")

///|
/// `ITF_MAXIMAL_CONSISTENT`
pub fn itf_maximal_consistent() -> @kernel.Thm {
  itf_maximal_consistent_c.get()
}

///|
/// ACCESSIBILITY_LEMMA
fn step_39() -> Unit raise {
  let t631 = @tactics.pop_assum(fn(x629 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x629
    @meson.meson_tac(@list.List([th_1]))
  })
  let t627 = @meson.meson_tac(@list.List([]))
  let t625 = @ind_types.injectivity("form")
  let t626 = @simp.rewrite_tac(@list.List([@lists.mem(), @ind_types.distinctness("form"), t625]))
  let t623 = @ind_types.cases("form")
  let t624 = @tactics.struct_cases_tac(@bool.spec(@term_syntax.parse_term("(h : Form)"), t623))
  let t628 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x620 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s621 = @tactics.mp_tac(x620)
    fn(x622 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s621(x622)
    }
  }), t624), t626), t627), @tactics.all_tac])
  let t619 = @tactics.subgoal_then(@term_syntax.parse_term("!MEM((p : Form), match (h : Form) { Box(c) => [Box(c)]; _any => NIL })"), fn(x617 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x617
    @simp.asm_rewrite_tac(@list.List([th]))
  })
  let t615 = @meson.meson_tac(@list.List([]))
  let t614 = @simp.asm_rewrite_tac(@list.List([@lists.mem()]))
  let t616 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(@tactics.choose_then(@tactics.subst_var_tac)), t614), t615), @tactics.all_tac])
  let t613 = @class.asm_cases_tac(@term_syntax.parse_term("∃ c : Form, (h : Form) == Box(c)"))
  let t612 = @simp.rewrite_tac(@list.List([@lists.mem_append()]))
  let t611 = @simp.rewrite_tac(@list.List([@lists.mem(), @misc.flatmap()]))
  let t632 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t611), t612), t613), t616), t619), t628), t631)
  let mem_flatmap_lemma = @tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ l : List[Form], MEM(p, FLATMAP((x : Form) => match x { Box(c) => [Box(c)]; _any => NIL }, l)) == (∃ q : Form, p == Box(q) && MEM(p, l))"), t632)
  let t653 = @tactics.match_accept_tac(@gl.gl_dot_box())
  let t652 = @simp.rewrite_tac(@list.List([conjlist(), @lists.not_cons_nil()]))
  let t651 = @simp.rewrite_tac(@list.List([@ind_types.distinctness("form"), @lists.map(), @gl.gl_imp_refl_th()]))
  let t649 = @ind_types.cases("form")
  let t650 = @tactics.struct_cases_tac(@bool.spec(@term_syntax.parse_term("(h : Form)"), t649))
  let t648 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t646 = @list.List([@tactics.match_accept_tac(@gl.gl_and_left_th()), @tactics.all_tac])
  let t645 = @tactics.exists_tac(@term_syntax.parse_term("CONJLIST(match (h : Form) { Box(c) => [Box(c)]; _any => NIL })"))
  let t644 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t643 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@gl.gl_imp_trans(), @gl.gl_and_right_th()]))])
  let t642 = @tactics.match_mp_tac(@gl.gl_and_intro())
  let t640 = @tactics.match_accept_tac(conjlist_append())
  let t641 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.match_mp_tac(@gl.gl_iff_imp2()), t640)])
  let t639 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(CONJLIST(MAP(Box, match (h : Form) { Box(c) => [c, Box(c)]; _any => NIL })), CONJLIST(MAP(Box, FLATMAP((x : Form) => match x { Box(c) => [c, Box(c)]; _any => NIL }, (t : List[Form])))))"))
  let t638 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t636 = @tactics.match_accept_tac(conjlist_append())
  let t637 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_iff_imp1()), t636), @tactics.all_tac])
  let t635 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(CONJLIST(match (h : Form) { Box(c) => [Box(c)]; _any => NIL }), CONJLIST(FLATMAP((x : Form) => match x { Box(c) => [Box(c)]; _any => NIL }, (t : List[Form]))))"))
  let t634 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t633 = @simp.rewrite_tac(@list.List([@misc.flatmap(), @lists.map_append()]))
  let t654 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@lists.list_induct_tac, @list.List([@simp.rewrite_tac(@list.List([@misc.flatmap(), @lists.map(), @gl.gl_imp_refl_th()])), @tactics.all_tac])), t633), t634), t635), @tactics.conj_tac), t637), t638), t639), @tactics.conj_tac), t641), t642), @tactics.conj_tac), t643), t644), t645), @tactics.conj_tac), t646), t648), t650), t651), t652), t653)
  let conjlist_flatmap_dot_box_lemma = @tactics.prove(@term_syntax.parse_term("∀ w : List[Form], op_bar_minus_minus(op_minus_minus_gt(CONJLIST(FLATMAP((x : Form) => match x { Box(c) => [Box(c)]; _any => NIL }, w)), CONJLIST(MAP(Box, FLATMAP((x : Form) => match x { Box(c) => [c, Box(c)]; _any => NIL }, w)))))"), t654)
  let t777 = @meson.asm_meson_tac(@list.List([@modal.subformula_trans(), @modal.subformula_inversion(), @modal.subformula_refl()]))
  let t776 = @simp.asm_rewrite_tac(@list.List([]))
  let t775 = @tactics.exists_tac(@term_syntax.parse_term("Box((q : Form))"))
  let t774 = @tactics.match_mp_tac(@modal.subformula_trans())
  let t773 = @theorems.intro_tac("_")
  let t772 = @simp.simp_tac(@list.List([]))
  let t771 = @impconv.imp_rewrite_tac(@list.List([@equal.gsym(maximal_consistent_mem_not())]))
  let t770 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t767 = @simp.rewrite_rule(@list.List([@misc.sublist()]))
  let t765 = @term_syntax.parse_term("Not((q : Form))")
  let t769 = @theorems.hyp_tac("subl: +", fn(x768 : @kernel.Thm) -> @kernel.Thm raise {
    ((x766 : @kernel.Thm) => @bool.spec(t765, x766))(t767(x768))
  })
  let t763 = @meson.asm_meson_tac(@list.List([maximal_consistent_mem_not()]))
  let t761 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t762 = @list.List([@tactics.then_tac(@tactics.remove_then("subl", @tactics.match_mp_tac), t761), @tactics.all_tac])
  let t760 = @theorems.hyp_tac("subl", @simp.rewrite_rule(@list.List([@misc.sublist()])))
  let t759 = @tactics.exists_tac(@term_syntax.parse_term("(q : Form)"))
  let t756 = @simp.asm_rewrite_tac(@list.List([@lists.mem()]))
  let t755 = @tactics.exists_tac(@term_syntax.parse_term("Box((B : Form))"))
  let t754 = @simp.rewrite_tac(@list.List([@misc.mem_flatmap()]))
  let t757 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.disj2_tac), t754), t755), t756)
  let t753 = @simp.asm_rewrite_tac(@list.List([@lists.mem()]))
  let t752 = @tactics.exists_tac(@term_syntax.parse_term("Box((B : Form))"))
  let t758 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @simp.rewrite_tac(@list.List([@misc.mem_flatmap()]))), t752), t753), t757])
  let t750 = @ind_types.injectivity("form")
  let t751 = @simp.rewrite_tac(@list.List([@lists.mem(), @ind_types.distinctness("form"), t750]))
  let t749 = @tactics.remove_then("subl", @tactics.match_mp_tac)
  let t748 = @theorems.hyp_tac("subl", @simp.rewrite_rule(@list.List([@misc.sublist()])))
  let t764 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall B; B"), t748), @tactics.conj_tac), t749), t751), t758), @tactics.all_tac])), t759), t760), @tactics.conj_tac), t762), t763), @tactics.all_tac])
  let t747 = @simp.asm_rewrite_tac(@list.List([gl_standard_rel(), @class.not_imp()]))
  let t746 = @tactics.exists_tac(@term_syntax.parse_term("(X : List[Form])"))
  let t745 = @theorems.intro_tac("@X. maxX subX subl")
  let t741 = @tactics.hyp_tac(@meson.meson_tac, "subw")(@list.List([]))
  let t742 = @tactics.then_tac(@tactics.pop_assum(fn(x738 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s739 = @tactics.mp_tac(x738)
    fn(x740 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s739(x740)
    }
  }), t741)
  let t737 = @meson.meson_tac(@list.List([@modal.subformula_inversion(), @modal.subformula_refl()]))
  let t736 = @simp.asm_rewrite_tac(@list.List([]))
  let t734 = @term_syntax.parse_term("Box((a : Form))")
  let t735 = @tactics.trans_tac(@modal.subformula_trans())(t734)
  let t733 = @theorems.hyp_tac("rmk", @simp.rewrite_rule(@list.List([subsentence_cases(), @ind_types.distinctness("form")])))
  let t731 = @tactics.hyp_tac(@meson.meson_tac, "subw")(@list.List([]))
  let t732 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x728 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s729 = @tactics.mp_tac(x728)
    fn(x730 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s729(x730)
    }
  }), t731), @tactics.all_tac])
  let t727 = @theorems.claim_tac("rmk", @term_syntax.parse_term("SUBSENTENCE(Box((a : Form)), (p : Form))"))
  let t743 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(subformula_imp_subsentence()), t727), t732), t733), t735), t736), t737), t742])
  let t726 = @tactics.first_x_assum(@tactics.subst_var_tac)
  let t725 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t723 = @ind_types.cases("form")
  let t724 = @tactics.struct_cases_tac(@bool.spec(@term_syntax.parse_term("(y : Form)"), t723))
  let t719 = @simp.rewrite_rule(@list.List([@misc.mem_flatmap()]))
  let t720 = @theorems.destruct_tac("@y. +")
  let t722 = @tactics.pop_assum(fn(x721 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t720(t719(x721))
  })
  let t716 = @simp.asm_rewrite_tac(@list.List([]))
  let t717 = @tactics.then_tac(@tactics.match_mp_tac(subformula_imp_subsentence()), t716)
  let t715 = @tactics.hyp_tac(@meson.meson_tac, "boxq")(@list.List([@modal.subformula_trans(), @modal.subformula_inversion(), @modal.subformula_refl()]))
  let t714 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm1()]))
  let t718 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(subformula_imp_neg_subsentence()), t714), t715), t717, @tactics.all_tac])
  let t713 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.subst_var_tac))
  let t744 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@lists.mem()])), @tactics.gen_tac), @tactics.strip_tac), t713), t718), t722), t724), t725), @tactics.strip_tac), t726), t743), @tactics.all_tac])
  let t711 = @term_syntax.parse_term("CONS(Not((q : Form)), CONS(Box(q), FLATMAP((x : Form) => match x { Box(c) => [c, Box(c)]; _any => NIL }, (w : List[Form]))))")
  let t712 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Form)"), t711]), extend_maximal_consistent()))
  let t709 = @tactics.pop_assum(fn(x706 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s707 = @tactics.match_accept_tac(x706)
    fn(x708 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s707(x708)
    }
  })
  let t705 = @theorems.hyp_tac("incons", @simp.rewrite_rule(@list.List([@lists.not_cons_nil()])))
  let t704 = @theorems.hyp_tac("incons", @simp.once_rewrite_rule(@list.List([conjlist()])))
  let t703 = @theorems.hyp_tac("incons", @simp.rewrite_rule(@list.List([consistent()])))
  let t702 = @tactics.pop_assum(@tactics.match_mp_tac)
  let t697 = @meson.meson_tac(@list.List([@gl.gl_contrapos_eq(), conjlist_cons(), @gl.gl_and_comm_th(), @gl.gl_iff_imp2(), @gl.gl_iff_imp1(), @gl.gl_imp_trans()]))
  let t698 = @list.List([@meson.meson_tac(@list.List([@gl.gl_axiom_not(), @gl.gl_iff_imp2()])), t697])
  let t696 = @tactics.exists_tac(@term_syntax.parse_term("Not(CONJLIST(CONS((x : Form), (l : List[Form]))))"))
  let t699 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@gl.gl_imp_trans()), t696), @tactics.conj_tac), t698)
  let t700 = @list.List([@meson.asm_meson_tac(@list.List([@gl.gl_shunt(), @gl.gl_not_def()])), t699])
  let t695 = @tactics.exists_tac(@term_syntax.parse_term("op_minus_minus_gt(CONJLIST(CONS((x : Form), (l : List[Form]))), False)"))
  let t694 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t693 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@gl.gl_contrapos_eq())]))
  let t692 = @tactics.match_mp_tac(@gl.gl_shunt())
  let t691 = @tactics.match_mp_tac(@gl.gl_imp_box())
  let t690 = @list.List([@meson.meson_tac(@list.List([conjlist_map_box(), @gl.gl_iff_imp1()])), @tactics.all_tac])
  let t689 = @tactics.exists_tac(@term_syntax.parse_term("Box(CONJLIST((l : List[Form])))"))
  let t688 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t701 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t688), t689), @tactics.conj_tac), t690), t691), t692), t693), t694), t695), @tactics.conj_tac), t700), @tactics.all_tac])
  let t687 = @theorems.claim_tac("XIMP", @term_syntax.parse_term("∀ x : Form, ∀ y : Form, ∀ l : List[Form], op_bar_minus_minus(Not(op_amp_amp(Not(y), CONJLIST(CONS(x, l))))) → op_bar_minus_minus(op_minus_minus_gt(CONJLIST(MAP(Box, l)), Box(op_minus_minus_gt(x, y))))"))
  let t686 = @list.List([@simp.rewrite_tac(@list.List([conjlist_flatmap_dot_box_lemma])), @tactics.all_tac])
  let t685 = @tactics.exists_tac(@term_syntax.parse_term("CONJLIST(MAP(Box, FLATMAP((x : Form) => match x { Box(c) => [c, Box(c)]; _any => NIL }, (w : List[Form]))))"))
  let t684 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t683 = @simp.rewrite_tac(@list.List([@gl.gl_axiom_lob()]))
  let t682 = @tactics.exists_tac(@term_syntax.parse_term("Box(op_minus_minus_gt(Box((q : Form)), q))"))
  let t681 = @tactics.match_mp_tac(@gl.gl_imp_trans())
  let t679 = @meson.meson_tac(@list.List([]))
  let t680 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([mem_flatmap_lemma]))), t679), @tactics.all_tac])
  let t678 = @simp.asm_rewrite_tac(@list.List([]))
  let t676 = @term_syntax.parse_term("FLATMAP((x : Form) => match x { Box(c) => [Box(c)]; _any => NIL }, (w : List[Form]))")
  let t677 = @tactics.map_every(fn(x673 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s674 = @tactics.exists_tac(x673)
    fn(x675 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s674(x675)
    }
  }, @list.List([@term_syntax.parse_term("(p : Form)"), t676]))
  let t672 = @tactics.match_mp_tac(maximal_consistent_lemma())
  let t671 = @theorems.intro_tac("incons")
  let t670 = @simp.rewrite_tac(@list.List([consistent(), @class.contrapos_thm()]))
  let t710 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.remove_then("contra", fn(x667 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s668 = @tactics.mp_tac(x667)
    fn(x669 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s668(x669)
    }
  }), t670), t671), t672), t677), t678), @tactics.conj_tac), t680), t681), t682), t683), t684), t685), @tactics.conj_tac), t686), t687), t701), t702), t703), t704), t705), t709), @tactics.all_tac])
  let t666 = @theorems.claim_tac("consistent_X", @term_syntax.parse_term("CONSISTENT(CONS(Not((q : Form)), CONS(Box(q), FLATMAP((x : Form) => match x { Box(c) => [c, Box(c)]; _any => NIL }, (w : List[Form])))))"))
  let t665 = @simp.rewrite_tac(@list.List([@class.not_forall_thm()]))
  let t664 = @tactics.remove_then("rrr", fn(x661 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s662 = @tactics.mp_tac(x661)
    fn(x663 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s662(x663)
    }
  })
  let t660 = @class.refute_then(fn(x657 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s658 = ((x656 : @kernel.Thm) => @tactics.label_tac("contra", x656))(x657)
    fn(x659 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s658(x659)
    }
  })
  let t655 = @theorems.intro_tac("p maxM subM maxw subw notp boxq rrr")
  let t778 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t655), t660), t664), t665), t666), t710), t712), @tactics.ants_tac), t744), t745), t746), t747), @tactics.conj_tac), t764), t769), t770), t771), t772), t773), t774), t775), t776), t777)
  accessibility_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ M : List[Form], ∀ w : List[Form], ∀ q : Form, !op_bar_minus_minus(p) && MAXIMAL_CONSISTENT(p, M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p)) && MAXIMAL_CONSISTENT(p, w) && (∀ q : Form, MEM(q, w) → SUBSENTENCE(q, p)) && MEM(Not(p), M) && SUBFORMULA(Box(q), p) && (∀ x : List[Form], GL_STANDARD_REL(p, w, x) → MEM(q, x)) → MEM(Box(q), w)"), t778))
}

///|
let accessibility_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ACCESSIBILITY_LEMMA")

///|
/// `ACCESSIBILITY_LEMMA`
pub fn accessibility_lemma() -> @kernel.Thm {
  accessibility_lemma_c.get()
}

///|
/// GL_COUNTERMODEL
fn step_40() -> Unit raise {
  let t812 = @meson.asm_meson_tac(@list.List([maximal_consistent(), consistent_nc()]))
  let t811 = @tactics.disch_then(fn(x810 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x807 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s808 = @tactics.subst1_tac(x807)
      fn(x809 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s808(x809)
      }
    })(@equal.gsym(x810))
  })
  let t806 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()])), @tactics.all_tac])
  let t802 = @term_syntax.parse_term("(M : List[Form])")
  let t805 = @tactics.disch_then(fn(x804 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x799 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s800 = @tactics.mp_tac(x799)
      fn(x801 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s800(x801)
      }
    })(((x803 : @kernel.Thm) => @bool.spec(t802, x803))(x804))
  })
  let t797 = @simp.asm_rewrite_tac(@list.List([]))
  let t795 = @term_syntax.parse_term("(M : List[Form])")
  let t796 = @tactics.map_every(fn(x792 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s793 = @tactics.exists_tac(x792)
    fn(x794 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s793(x794)
    }
  }, @list.List([@term_syntax.parse_term("(p : Form)"), t795]))
  let t791 = @tactics.match_mp_tac(accessibility_lemma())
  let t790 = @theorems.intro_tac("hp")
  let t788 = @simp.simp_tac(@list.List([]))
  let t789 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([gl_standard_rel()])), t788), @tactics.all_tac])
  let t787 = @theorems.intro_tac("forall q w; boxq w subf")
  let t786 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t785 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t784 = @simp.asm_simp_tac(@list.List([itf_maximal_consistent()]))
  let t798 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@modal.subformula_refl(), gl_standard_model(), gl_standard_frame()])), t784), t785), @tactics.conj_tac), t786), t787), @tactics.eq_tac), t789), t790), t791), t796), t797), @tactics.all_tac])
  let t779 = @term_syntax.parse_term("(p : Form)")
  let t780 = @term_syntax.parse_term("(a : List[Char]) => (w : List[Form]) => SUBFORMULA(Atom(a), (p : Form)) && MEM(Atom(a), w)")
  let t781 = @term_syntax.parse_term("(p : Form)")
  let t782 = @term_syntax.parse_term("GL_STANDARD_REL((p : Form))")
  let t783 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(M : List[Form]) | MAXIMAL_CONSISTENT((p : Form), M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p))}"), t782, t781, t780, t779]), gl_truth_lemma()))
  let t813 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t783), @tactics.ants_tac), t798), t805), @tactics.ants_tac), t806), t811), t812)
  gl_countermodel_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : List[Form], ∀ p : Form, !op_bar_minus_minus(p) && MAXIMAL_CONSISTENT(p, M) && MEM(Not(p), M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p)) → !holds(({(M : List[Form]) | MAXIMAL_CONSISTENT(p, M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p))}, GL_STANDARD_REL(p)), (a : List[Char]) => (w : List[Form]) => SUBFORMULA(Atom(a), p) && MEM(Atom(a), w), p, M)"), t813))
}

///|
let gl_countermodel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_COUNTERMODEL")

///|
/// `GL_COUNTERMODEL`
pub fn gl_countermodel() -> @kernel.Thm {
  gl_countermodel_c.get()
}

///|
/// GL_COUNTERMODEL_ALT
fn step_41() -> Unit raise {
  let t822 = @simp.asm_rewrite_tac(@list.List([]))
  let t821 = @tactics.match_mp_tac(gl_countermodel())
  let t820 = @simp.asm_rewrite_tac(@list.List([]))
  let t819 = @tactics.exists_tac(@term_syntax.parse_term("(M : List[Form])"))
  let t816 = @kernel.assume_rule(@term_syntax.parse_term("!op_bar_minus_minus((p : Form))"))
  let t817 = @drule.match_mp(nonempty_maximal_consistent())(t816)
  let t818 = @theorems.destruct_tac("@M. max mem subf")(t817)
  let t815 = @tactics.exists_tac(@term_syntax.parse_term("(a : List[Char]) => (w : List[Form]) => SUBFORMULA(Atom(a), (p : Form)) && MEM(Atom(a), w)"))
  let t814 = @simp.rewrite_tac(@list.List([@modal.holds_in(), @class.not_forall_thm(), @class.not_imp(), @sets.in_elim_thm()]))
  let t823 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall p; p"), t814), t815), t818), t819), t820), t821), t822)
  gl_countermodel_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, !op_bar_minus_minus(p) → !holds_in(({(M : List[Form]) | MAXIMAL_CONSISTENT(p, M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p))}, GL_STANDARD_REL(p)), p)"), t823))
}

///|
let gl_countermodel_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_COUNTERMODEL_ALT")

///|
/// `GL_COUNTERMODEL_ALT`
pub fn gl_countermodel_alt() -> @kernel.Thm {
  gl_countermodel_alt_c.get()
}

///|
/// COMPLETENESS_THEOREM
fn step_42() -> Unit raise {
  let t832 = @simp.asm_rewrite_tac(@list.List([]))
  let t831 = @tactics.match_mp_tac(gl_countermodel_alt())
  let t829 = @simp.asm_rewrite_tac(@list.List([]))
  let t830 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(itf_maximal_consistent()), t829), @tactics.all_tac])
  let t828 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t827 = @tactics.exists_tac(@term_syntax.parse_term("({(M : List[Form]) | MAXIMAL_CONSISTENT((p : Form), M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p))}, GL_STANDARD_REL(p))"))
  let t826 = @simp.rewrite_tac(@list.List([@modal.valid(), @class.not_forall_thm()]))
  let t825 = @theorems.intro_tac("p")
  let t833 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x824 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x824
  }, @list.List([@equal.gsym(@class.contrapos_thm())]))), t825), t826), t827), t828), @tactics.conj_tac), t830), t831), t832)
  completeness_theorem_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, (op_bar_eq : ((((List[Form]) -> Bool, (List[Form], List[Form]) -> Bool)) -> Bool, Form) -> Bool)((ITF : (((List[Form]) -> Bool, (List[Form], List[Form]) -> Bool)) -> Bool), p) → op_bar_minus_minus(p)"), t833))
}

///|
let completeness_theorem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPLETENESS_THEOREM")

///|
/// `COMPLETENESS_THEOREM`
pub fn completeness_theorem() -> @kernel.Thm {
  completeness_theorem_c.get()
}

///|
/// COMPLETENESS_THEOREM_GEN
fn step_43() -> Unit raise {
  let t880 = @meson.asm_meson_tac(@list.List([]))
  let t878 = @meson.asm_meson_tac(@list.List([@gl.itf()]))
  let t877 = @simp.rewrite_tac(@list.List([@sets.exists_in_image()]))
  let t879 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t877), t878), @tactics.all_tac])
  let t876 = @list.List([@tactics.hyp_tac(@meson.meson_tac, "inj")(@list.List([])), @tactics.all_tac])
  let t875 = @simp.asm_simp_tac(@list.List([@sets.fun_in_image()]))
  let t874 = @tactics.first_x_assum(@tactics.subst_var_tac)
  let t873 = @tactics.repeat_tac(@tactics.gen_tac)
  let t872 = @tactics.remove_then("w1", fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t870 = @simp.asm_rewrite_tac(@list.List([@modal.bisimimulation()]))
  let t869 = @tactics.exists_tac(@term_syntax.parse_term("(w1 : List[Form]) => (w2 : A) => IN(w1, (W1 : (List[Form]) -> Bool)) && w2 == (f : (List[Form]) -> A)(w1)"))
  let t868 = @simp.rewrite_tac(@list.List([@modal.bisimilar()]))
  let t866 = @tactics.hyp_tac(@meson.meson_tac, " trans inj")(@list.List([]))
  let t865 = @theorems.hyp_tac("itf1: _ _ _ _ trans", @simp.rewrite_rule(@list.List([@gl.itf()])))
  let t864 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm(), @sets.forall_in_image()]))
  let t862 = @tactics.hyp_tac(@meson.meson_tac, " irrefl inj")(@list.List([]))
  let t861 = @theorems.hyp_tac("itf1: _ _ _ irrefl _", @simp.rewrite_rule(@list.List([@gl.itf()])))
  let t863 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.forall_in_image()])), t861), t862), @tactics.all_tac])
  let t860 = @list.List([@meson.asm_meson_tac(@list.List([@gl.itf(), @sets.finite_image()])), @tactics.all_tac])
  let t859 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t858 = @list.List([@tactics.hyp_tac(@sets.set_tac, "w1")(@list.List([])), @tactics.all_tac])
  let t867 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@gl.itf()])), @tactics.conj_tac), t858), @tactics.conj_tac), t859), @tactics.conj_tac), t860), @tactics.conj_tac), t863), t864), t865), t866), @tactics.all_tac])
  let t854 = @term_syntax.parse_term("(f : (List[Form]) -> A)((w1 : List[Form]))")
  let t855 = @term_syntax.parse_term("(a : List[Char]) => (w : A) => ∃ x : List[Form], w == (f : (List[Form]) -> A)(x) && (V1 : (List[Char], List[Form]) -> Bool)(a, x)")
  let t856 = @term_syntax.parse_term("(x : A) => (y : A) => ∃ a : List[Form], ∃ b : List[Form], IN(a, (W1 : (List[Form]) -> Bool)) && IN(b, W1) && x == (f : (List[Form]) -> A)(a) && y == f(b) && (R1 : (List[Form], List[Form]) -> Bool)(a, b)")
  let t857 = @tactics.map_every(fn(x851 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s852 = @tactics.exists_tac(x851)
    fn(x853 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s852(x853)
    }
  }, @list.List([@term_syntax.parse_term("IMAGE((f : (List[Form]) -> A), (W1 : (List[Form]) -> Bool))"), t856, t855, t854]))
  let t848 = @simp.rewrite_tac(@list.List([@sets.le_c(), @sets.in_univ()]))
  let t847 = @simp.asm_simp_tac(@list.List([@card.countable_list(), @modal.countable_form()]))
  let t845 = @equal.gsym(@card.countable_alt())
  let t846 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@card.infinite_card_le()), t845]))
  let t844 = @term_syntax.parse_term("(UNIV : (Num) -> Bool)")
  let t849 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@card.card_le_trans())(t844), t846), t847), t848])
  let t850 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(op_lt_eq_us_c : ((List[Form]) -> Bool, (A) -> Bool) -> Bool)(UNIV, (UNIV : (A) -> Bool))"), fn(x841 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s842 = @tactics.mp_tac(x841)
    fn(x843 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s842(x843)
    }
  }), t849), @tactics.all_tac])
  let t840 = @theorems.claim_tac("@f. inj", @term_syntax.parse_term("∃ f : (List[Form]) -> A, ∀ x : List[Form], ∀ y : List[Form], f(x) == f(y) → x == y"))
  let t839 = @theorems.intro_tac("itf1 w1")
  let t838 = @tactics.repeat_tac(@tactics.gen_tac)
  let t837 = @tactics.match_mp_tac(@modal.bisimilar_valid())
  let t836 = @theorems.intro_tac("A")
  let t881 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(INFINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) → (∀ p : Form, (op_bar_eq : ((((A) -> Bool, (A, A) -> Bool)) -> Bool, Form) -> Bool)((ITF : (((A) -> Bool, (A, A) -> Bool)) -> Bool), p) → (op_bar_eq : ((((List[Form]) -> Bool, (List[Form], List[Form]) -> Bool)) -> Bool, Form) -> Bool)((ITF : (((List[Form]) -> Bool, (List[Form], List[Form]) -> Bool)) -> Bool), p))"), fn(x834 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x834
    @meson.meson_tac(@list.List([th, completeness_theorem()]))
  }), t836), t837), t838), t839), t840), t850), t857), @tactics.conj_tac), t867), t868), t869), t870), t872), t873), @tactics.strip_tac), t874), t875), @tactics.conj_tac), t876), @tactics.conj_tac), t879), t880)
  completeness_theorem_gen_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, (INFINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) && (op_bar_eq : ((((A) -> Bool, (A, A) -> Bool)) -> Bool, Form) -> Bool)((ITF : (((A) -> Bool, (A, A) -> Bool)) -> Bool), p) → op_bar_minus_minus(p)"), t881))
}

///|
let completeness_theorem_gen_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPLETENESS_THEOREM_GEN")

///|
/// `COMPLETENESS_THEOREM_GEN`
pub fn completeness_theorem_gen() -> @kernel.Thm {
  completeness_theorem_gen_c.get()
}

///|
/// GL_TAC
fn step_44() -> Unit raise {
  let t883 = @meson.meson_tac(@list.List([]))
  let t882 = @simp.rewrite_tac(@list.List([@modal.valid(), @pair.forall_pair_thm(), @modal.holds_in(), @modal.holds(), @gl.itf(), @equal.gsym(@sets.member_not_empty())]))
  gl_tac_c.set(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(completeness_theorem()), t882), t883))
}

///|
let gl_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("GL_TAC")

///|
/// `GL_TAC`
pub fn gl_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (gl_tac_c.get())(x)
}

///|
/// `GL_RULE`
pub fn gl_rule(x884 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x884
  @tactics.prove(tm, @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), gl_tac))
}

///|
/// GL/completeness.ml:907
fn step_45() -> Unit raise {
  ignore(gl_rule(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(op_minus_minus_gt(op_amp_amp(p, op_amp_amp(q, r)), op_amp_amp(p, r)))")))
}

///|
/// GL/completeness.ml:908
fn step_46() -> Unit raise {
  ignore(gl_rule(@term_syntax.parse_term("∀ p : Form, op_bar_minus_minus(op_minus_minus_gt(Box(p), Box(Box(p))))")))
}

///|
/// GL/completeness.ml:909
fn step_47() -> Unit raise {
  ignore(gl_rule(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_minus_minus(op_minus_minus_gt(op_amp_amp(Box(op_minus_minus_gt(p, q)), Box(p)), Box(q)))")))
}

///|
/// GL/completeness.ml:914
fn step_48() -> Unit raise {
  ignore(gl_rule(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_minus_minus(op_minus_minus_gt(Box(op_lt_minus_gt(p, q)), op_lt_minus_gt(Box(p), Box(q))))")))
}

///|
/// SET_OF_LIST_EQ_IMP_MEM
fn step_49() -> Unit raise {
  let t886 = @meson.meson_tac(@list.List([]))
  let t885 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_set_of_list())]))
  let t887 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t885), t886)
  set_of_list_eq_imp_mem_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], ∀ m : List[A], ∀ x : A, set_of_list(l) == set_of_list(m) && MEM(x, l) → MEM(x, m)"), t887))
}

///|
let set_of_list_eq_imp_mem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_EQ_IMP_MEM")

///|
/// `SET_OF_LIST_EQ_IMP_MEM`
pub fn set_of_list_eq_imp_mem() -> @kernel.Thm {
  set_of_list_eq_imp_mem_c.get()
}

///|
/// SET_OF_LIST_EQ_CONJLIST
fn step_50() -> Unit raise {
  let t892 = @meson.asm_meson_tac(@list.List([set_of_list_eq_imp_mem()]))
  let t891 = @simp.rewrite_tac(@list.List([@gl.gl_imp_refl_th()]))
  let t890 = @tactics.exists_tac(@term_syntax.parse_term("(p : Form)"))
  let t889 = @theorems.intro_tac("forall p; p")
  let t888 = @tactics.match_mp_tac(conjlist_imp())
  let t893 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t888), t889), t890), t891), t892)
  set_of_list_eq_conjlist_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ Y : List[Form], set_of_list(X) == set_of_list(Y) → op_bar_minus_minus(op_minus_minus_gt(CONJLIST(X), CONJLIST(Y)))"), t893))
}

///|
let set_of_list_eq_conjlist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_EQ_CONJLIST")

///|
/// `SET_OF_LIST_EQ_CONJLIST`
pub fn set_of_list_eq_conjlist() -> @kernel.Thm {
  set_of_list_eq_conjlist_c.get()
}

///|
/// SET_OF_LIST_EQ_CONJLIST_EQ
fn step_51() -> Unit raise {
  let t894 = @meson.meson_tac(@list.List([set_of_list_eq_conjlist()]))
  let t895 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@gl.gl_iff_def()])), t894)
  set_of_list_eq_conjlist_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ Y : List[Form], set_of_list(X) == set_of_list(Y) → op_bar_minus_minus(op_lt_minus_gt(CONJLIST(X), CONJLIST(Y)))"), t895))
}

///|
let set_of_list_eq_conjlist_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_EQ_CONJLIST_EQ")

///|
/// `SET_OF_LIST_EQ_CONJLIST_EQ`
pub fn set_of_list_eq_conjlist_eq() -> @kernel.Thm {
  set_of_list_eq_conjlist_eq_c.get()
}

///|
/// SET_OF_LIST_EQ_CONSISTENT
fn step_52() -> Unit raise {
  let t907 = @simp.asm_rewrite_tac(@list.List([]))
  let t906 = @tactics.match_mp_tac(set_of_list_eq_conjlist())
  let t905 = @tactics.match_mp_tac(@gl.gl_contrapos())
  let t904 = @simp.asm_rewrite_tac(@list.List([]))
  let t903 = @tactics.exists_tac(@term_syntax.parse_term("Not(CONJLIST((Y : List[Form])))"))
  let t902 = @tactics.match_mp_tac(@gl.gl_modusponens())
  let t901 = @simp.rewrite_tac(@list.List([]))
  let t900 = @tactics.remove_then("hp", fn(x897 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s898 = @tactics.mp_tac(x897)
    fn(x899 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s898(x899)
    }
  })
  let t896 = @theorems.intro_tac("forall X Y; eq hp; p")
  let t908 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([consistent()])), t896), t900), t901), t902), t903), t904), t905), t906), t907)
  set_of_list_eq_consistent_c.set(@tactics.prove(@term_syntax.parse_term("∀ X : List[Form], ∀ Y : List[Form], set_of_list(X) == set_of_list(Y) && CONSISTENT(X) → CONSISTENT(Y)"), t908))
}

///|
let set_of_list_eq_consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_EQ_CONSISTENT")

///|
/// `SET_OF_LIST_EQ_CONSISTENT`
pub fn set_of_list_eq_consistent() -> @kernel.Thm {
  set_of_list_eq_consistent_c.get()
}

///|
/// SET_OF_LIST_EQ_MAXIMAL_CONSISTENT
fn step_53() -> Unit raise {
  let t910 = @meson.asm_meson_tac(@list.List([set_of_list_eq_imp_mem()]))
  let t911 = @simp.asm_rewrite_tac(@list.List([]))
  let t912 = @list.List([@meson.asm_meson_tac(@list.List([set_of_list_eq_consistent()])), t911, t910])
  let t909 = @tactics.repeat_tac(@tactics.strip_tac)
  let t913 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([maximal_consistent()])), t909), t912)
  set_of_list_eq_maximal_consistent_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ X : List[Form], ∀ Y : List[Form], set_of_list(X) == set_of_list(Y) && NOREPETITION(Y) && MAXIMAL_CONSISTENT(p, X) → MAXIMAL_CONSISTENT(p, Y)"), t913))
}

///|
let set_of_list_eq_maximal_consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_EQ_MAXIMAL_CONSISTENT")

///|
/// `SET_OF_LIST_EQ_MAXIMAL_CONSISTENT`
pub fn set_of_list_eq_maximal_consistent() -> @kernel.Thm {
  set_of_list_eq_maximal_consistent_c.get()
}

///|
/// SET_OF_LIST_EQ_GL_STANDARD_REL
fn step_54() -> Unit raise {
  let t920 = @meson.asm_meson_tac(@list.List([set_of_list_eq_imp_mem()]))
  let t918 = @meson.asm_meson_tac(@list.List([]))
  let t919 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(set_of_list_eq_maximal_consistent()), t918), @tactics.all_tac])
  let t917 = @list.List([@meson.asm_meson_tac(@list.List([set_of_list_eq_imp_mem()])), @tactics.all_tac])
  let t915 = @meson.asm_meson_tac(@list.List([]))
  let t916 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(set_of_list_eq_maximal_consistent()), t915), @tactics.all_tac])
  let t914 = @simp.rewrite_tac(@list.List([gl_standard_rel()]))
  let t921 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t914), @tactics.strip_tac), @tactics.conj_tac), t916), @tactics.conj_tac), t917), @tactics.conj_tac), t919), t920)
  set_of_list_eq_gl_standard_rel_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ u1 : List[Form], ∀ u2 : List[Form], ∀ w1 : List[Form], ∀ w2 : List[Form], set_of_list(u1) == set_of_list(w1) && NOREPETITION(w1) && set_of_list(u2) == set_of_list(w2) && NOREPETITION(w2) && GL_STANDARD_REL(p, u1, u2) → GL_STANDARD_REL(p, w1, w2)"), t921))
}

///|
let set_of_list_eq_gl_standard_rel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_EQ_GL_STANDARD_REL")

///|
/// `SET_OF_LIST_EQ_GL_STANDARD_REL`
pub fn set_of_list_eq_gl_standard_rel() -> @kernel.Thm {
  set_of_list_eq_gl_standard_rel_c.get()
}

///|
let gl_stdworlds_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STDWORLDS_RULES")

///|
/// `GL_STDWORLDS_RULES`
pub fn gl_stdworlds_rules() -> @kernel.Thm {
  gl_stdworlds_rules_c.get()
}

///|
let gl_stdworlds_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STDWORLDS_INDUCT")

///|
/// `GL_STDWORLDS_INDUCT`
pub fn gl_stdworlds_induct() -> @kernel.Thm {
  gl_stdworlds_induct_c.get()
}

///|
let gl_stdworlds_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STDWORLDS_CASES")

///|
/// `GL_STDWORLDS_CASES`
pub fn gl_stdworlds_cases() -> @kernel.Thm {
  gl_stdworlds_cases_c.get()
}

///|
/// GL_STDWORLDS_RULES, GL_STDWORLDS_INDUCT, GL_STDWORLDS_CASES
fn step_55() -> Unit raise {
  let (gl_stdworlds_rules, gl_stdworlds_induct, gl_stdworlds_cases) = @sets.new_inductive_set(@term_syntax.parse_term("∀ M : List[Form], MAXIMAL_CONSISTENT((p : Form), M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p)) → IN(set_of_list(M), (GL_STDWORLDS : (Form, (Form) -> Bool) -> Bool)(p))"))
  gl_stdworlds_rules_c.set(gl_stdworlds_rules)
  gl_stdworlds_induct_c.set(gl_stdworlds_induct)
  gl_stdworlds_cases_c.set(gl_stdworlds_cases)
}

///|
let gl_stdrel_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STDREL_RULES")

///|
/// `GL_STDREL_RULES`
pub fn gl_stdrel_rules() -> @kernel.Thm {
  gl_stdrel_rules_c.get()
}

///|
let gl_stdrel_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STDREL_INDUCT")

///|
/// `GL_STDREL_INDUCT`
pub fn gl_stdrel_induct() -> @kernel.Thm {
  gl_stdrel_induct_c.get()
}

///|
let gl_stdrel_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STDREL_CASES")

///|
/// `GL_STDREL_CASES`
pub fn gl_stdrel_cases() -> @kernel.Thm {
  gl_stdrel_cases_c.get()
}

///|
/// GL_STDREL_RULES, GL_STDREL_INDUCT, GL_STDREL_CASES
fn step_56() -> Unit raise {
  let (gl_stdrel_rules, gl_stdrel_induct, gl_stdrel_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("∀ w1 : List[Form], ∀ w2 : List[Form], GL_STANDARD_REL((p : Form), w1, w2) → (GL_STDREL : (Form, (Form) -> Bool, (Form) -> Bool) -> Bool)(p, set_of_list(w1), set_of_list(w2))"))
  gl_stdrel_rules_c.set(gl_stdrel_rules)
  gl_stdrel_induct_c.set(gl_stdrel_induct)
  gl_stdrel_cases_c.set(gl_stdrel_cases)
}

///|
/// GL_STDREL_IMP_GL_STDWORLDS
fn step_57() -> Unit raise {
  let t925 = @simp.asm_rewrite_tac(@list.List([]))
  let t924 = @tactics.match_mp_tac(gl_stdworlds_rules())
  let t923 = @tactics.repeat_tac(@tactics.strip_tac)
  let t922 = @simp.rewrite_tac(@list.List([gl_standard_rel()]))
  let t926 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(gl_stdrel_induct())), t922), t923), t924), t925)
  gl_stdrel_imp_gl_stdworlds_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ w1 : (Form) -> Bool, ∀ w2 : (Form) -> Bool, GL_STDREL(p, w1, w2) → IN(w1, GL_STDWORLDS(p)) && IN(w2, GL_STDWORLDS(p))"), t926))
}

///|
let gl_stdrel_imp_gl_stdworlds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_STDREL_IMP_GL_STDWORLDS")

///|
/// `GL_STDREL_IMP_GL_STDWORLDS`
pub fn gl_stdrel_imp_gl_stdworlds() -> @kernel.Thm {
  gl_stdrel_imp_gl_stdworlds_c.get()
}

///|
/// BISIMIMULATION_SET_OF_LIST
fn step_58() -> Unit raise {
  let t963 = @meson.asm_meson_tac(@list.List([gl_standard_rel()]))
  let t962 = @simp.simp_tac(@list.List([@sets.extension(), @sets.in_set_of_list(), @sets.mem_list_of_set(), @sets.finite_set_of_list()]))
  let t961 = @simp.simp_tac(@list.List([@misc.norepetition_list_of_set(), @sets.finite_set_of_list()]))
  let t960 = @tactics.exists_tac(@term_syntax.parse_term("(y2 : List[Form])"))
  let t959 = @tactics.match_mp_tac(set_of_list_eq_maximal_consistent())
  let t958 = @list.List([@meson.asm_meson_tac(@list.List([gl_stdrel_imp_gl_stdworlds()])), @tactics.all_tac])
  let t956 = @meson.asm_meson_tac(@list.List([maximal_consistent()]))
  let t955 = @simp.simp_tac(@list.List([@sets.extension(), @sets.in_set_of_list(), @sets.mem_list_of_set(), @sets.finite_set_of_list()]))
  let t954 = @simp.simp_tac(@list.List([@misc.norepetition_list_of_set(), @sets.finite_set_of_list()]))
  let t953 = @simp.asm_rewrite_tac(@list.List([]))
  let t952 = @tactics.exists_tac(@term_syntax.parse_term("(y2 : List[Form])"))
  let t951 = @tactics.exists_tac(@term_syntax.parse_term("(x2 : List[Form])"))
  let t957 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(set_of_list_eq_gl_standard_rel()), t951), t952), t953), t954), t955), t956), @tactics.all_tac])
  let t949 = @simp.asm_rewrite_tac(@list.List([]))
  let t950 = @list.List([@tactics.then_tac(@theorems.hyp_tac("x2y2 -> hp", @simp.rewrite_rule(@list.List([gl_standard_rel()]))), t949), @tactics.all_tac])
  let t948 = @simp.simp_tac(@list.List([@sets.mem_list_of_set(), @sets.finite_set_of_list(), @sets.in_set_of_list()]))
  let t947 = @simp.simp_tac(@list.List([@sets.set_of_list_of_set(), @sets.finite_set_of_list()]))
  let t946 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.subst_var_tac))
  let t945 = @theorems.hyp_tac("w2u2 -> @x2 y2. x2 y2 x2y2", @simp.rewrite_rule(@list.List([gl_stdrel_cases()])))
  let t944 = @simp.rewrite_tac(@list.List([@theorems.conj_aci()]))
  let t943 = @tactics.exists_tac(@term_syntax.parse_term("list_of_set((u2 : (Form) -> Bool))"))
  let t942 = @theorems.intro_tac("forall[u2]; w2u2")
  let t940 = @simp.asm_rewrite_tac(@list.List([]))
  let t939 = @tactics.match_mp_tac(gl_stdrel_rules())
  let t938 = @tactics.first_x_assum(@tactics.subst_var_tac)
  let t936 = @simp.asm_rewrite_tac(@list.List([]))
  let t937 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(gl_stdworlds_rules()), t936), @tactics.all_tac])
  let t934 = @simp.asm_rewrite_tac(@list.List([]))
  let t935 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(gl_stdworlds_rules()), t934), @tactics.all_tac])
  let t933 = @simp.asm_rewrite_tac(@list.List([]))
  let t932 = @theorems.hyp_tac("w1u1 -> hp", @simp.rewrite_rule(@list.List([gl_standard_rel()])))
  let t931 = @tactics.exists_tac(@term_syntax.parse_term("set_of_list((u1 : List[Form]))"))
  let t941 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall[u1]; w1u1"), t931), t932), t933), @tactics.conj_tac), t935), @tactics.conj_tac), t937), t938), t939), t940), @tactics.all_tac])
  let t929 = @simp.rewrite_tac(@list.List([@sets.in_set_of_list()]))
  let t930 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.first_x_assum(@tactics.subst_var_tac)), t929), @tactics.all_tac])
  let t928 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t927 = @tactics.repeat_tac(@tactics.gen_tac)
  let t964 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@modal.bisimimulation()]))), t927), @tactics.strip_tac), t928), @tactics.conj_tac), t930), @tactics.conj_tac), t941), t942), t943), t944), t945), t946), t947), t948), @tactics.conj_tac), t950), @tactics.conj_tac), t957), @tactics.conj_tac), t958), t959), t960), t961), t962), t963)
  bisimimulation_set_of_list_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, BISIMIMULATION(({(M : List[Form]) | MAXIMAL_CONSISTENT(p, M) && (∀ q : Form, MEM(q, M) → SUBSENTENCE(q, p))}, GL_STANDARD_REL(p), (a : List[Char]) => (w : List[Form]) => SUBFORMULA(Atom(a), p) && MEM(Atom(a), w)), (GL_STDWORLDS(p), GL_STDREL(p), (a : List[Char]) => (w : (Form) -> Bool) => SUBFORMULA(Atom(a), p) && IN(Atom(a), w)), (w1 : List[Form]) => (w2 : (Form) -> Bool) => MAXIMAL_CONSISTENT(p, w1) && (∀ q : Form, MEM(q, w1) → SUBSENTENCE(q, p)) && IN(w2, GL_STDWORLDS(p)) && set_of_list(w1) == w2)"), t964))
}

///|
let bisimimulation_set_of_list_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BISIMIMULATION_SET_OF_LIST")

///|
/// `BISIMIMULATION_SET_OF_LIST`
pub fn bisimimulation_set_of_list() -> @kernel.Thm {
  bisimimulation_set_of_list_c.get()
}

///|
/// GL_COUNTERMODEL_FINITE_SETS
fn step_59() -> Unit raise {
  let t993 = @simp.asm_rewrite_tac(@list.List([]))
  let t992 = @tactics.match_mp_tac(gl_stdworlds_rules())
  let t991 = @simp.asm_rewrite_tac(@list.List([bisimimulation_set_of_list()]))
  let t990 = @tactics.exists_tac(@term_syntax.parse_term("(w1 : List[Form]) => (w2 : (Form) -> Bool) => MAXIMAL_CONSISTENT((p : Form), w1) && (∀ q : Form, MEM(q, w1) → SUBSENTENCE(q, p)) && IN(w2, GL_STDWORLDS(p)) && set_of_list(w1) == w2"))
  let t989 = @tactics.match_mp_tac(@modal.bisimimulation_holds())
  let t988 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(p : Bool) == (q : Bool) → !p → !q")))
  let t987 = @tactics.remove_then("hp", fn(x984 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s985 = @tactics.mp_tac(x984)
    fn(x986 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s985(x986)
    }
  })
  let t982 = @simp.asm_rewrite_tac(@list.List([]))
  let t983 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(gl_stdworlds_rules()), t982), @tactics.all_tac])
  let t981 = @tactics.exists_tac(@term_syntax.parse_term("set_of_list((M : List[Form]))"))
  let t980 = @tactics.exists_tac(@term_syntax.parse_term("(a : List[Char]) => (w : (Form) -> Bool) => SUBFORMULA(Atom(a), (p : Form)) && IN(Atom(a), w)"))
  let t973 = @drule.match_mp(gl_countermodel())
  let t979 = @tactics.assum_list(fn(x978 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x976 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x974 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x970 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          let s971 = ((x969 : @kernel.Thm) => @tactics.label_tac("hp", x969))(x970)
          fn(x972 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
            s971(x972)
          }
        })(t973(x974))
      })(((x975 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x975))(x976))
    })((fn(x977 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
      @lib.rev(x977)
    })(x978))
  })
  let t968 = @simp.rewrite_tac(@list.List([@modal.holds_in(), @class.not_forall_thm(), @class.not_imp()]))
  let t965 = @kernel.assume_rule(@term_syntax.parse_term("!op_bar_minus_minus((p : Form))"))
  let t966 = @drule.match_mp(nonempty_maximal_consistent())(t965)
  let t967 = @theorems.destruct_tac("@M. max mem subf")(t966)
  let t994 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("forall p; p"), t967), t968), t979), t980), t981), @tactics.conj_tac), t983), t987), t988), t989), t990), t991), t992), t993)
  gl_countermodel_finite_sets_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, !op_bar_minus_minus(p) → !holds_in((GL_STDWORLDS(p), GL_STDREL(p)), p)"), t994))
}

///|
let gl_countermodel_finite_sets_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_COUNTERMODEL_FINITE_SETS")

///|
/// `GL_COUNTERMODEL_FINITE_SETS`
pub fn gl_countermodel_finite_sets() -> @kernel.Thm {
  gl_countermodel_finite_sets_c.get()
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
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
}
