// Translated from upstream Rqe/rqe_list.ml; edit this file directly.

///|
/// aacons_tm
fn step_1() -> Unit raise {
  aacons_tm_c.set(@term_syntax.parse_term("(CONS : (A, List[A]) -> List[A])"))
}

///|
let aacons_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("aacons_tm")

///|
/// `aacons_tm`
pub fn aacons_tm() -> @kernel.Term {
  aacons_tm_c.get()
}

///|
/// `HD_CONV`
pub fn hd_conv(x1 : (@kernel.Term) -> @kernel.Thm raise, x2 : @kernel.Term) -> @kernel.Thm raise {
  let conv = x1
  let tm = x2
  match @basics.dest_list(tm) {
    More(h, tail=rest) => {
      let ty = @kernel.type_of(h)
      let thm = conv(h)
      let thm2 = @kernel.refl(@lists.mk_list(rest, ty))
      let cs = @kernel.inst(@list.List([(ty, @kernel.aty)]), aacons_tm())
      @kernel.mk_comb_rule(@equal.ap_term(cs, thm), thm2)
    }
    _ => raise @lib.MatchFailure("tscript.ml:4")
  }
}

///|
/// `TL_CONV`
pub fn tl_conv(x3 : (@kernel.Term) -> @kernel.Thm raise, x4 : @kernel.Term) -> @kernel.Thm raise {
  let conv = x3
  let tm = x4
  match @basics.dest_list(tm) {
    More(h, tail=t) => {
      let lty = @kernel.type_of(h)
      let cs = @kernel.inst(@list.List([(lty, @kernel.aty)]), aacons_tm())
      let t5 = @lists.list_conv(conv, @lists.mk_list(t, lty))
      @kernel.mk_comb_rule(@equal.ap_term(cs, @kernel.refl(h)), t5)
    }
    _ => raise @lib.MatchFailure("tscript.ml:13")
  }
}

///|
/// `EL_CONV`
pub fn el_conv(x6 : (@kernel.Term) -> @kernel.Thm raise, x7 : Int64, x8 : @kernel.Term) -> @kernel.Thm raise {
  let conv = x6
  let i = x7
  let tm = x8
  if (i == 0L) {
    hd_conv(conv, tm)
  } else {
    match @basics.dest_list(tm) {
      More(h, tail=t) => {
        let lty = @kernel.type_of(h)
        let cs = @kernel.inst(@list.List([(lty, @kernel.aty)]), aacons_tm())
        let t9 = @lists.mk_list(t, lty)
        let t10 = el_conv(conv, (i - 1L), t9)
        @kernel.mk_comb_rule(@equal.ap_term(cs, @kernel.refl(h)), t10)
      }
      _ => raise @lib.MatchFailure("tscript.ml:22")
    }
  }
}

///|
/// NOT_CONS
fn step_2() -> Unit raise {
  let t11 = @list.List([@meson.meson_tac(@list.List([@lists.list_cases()]))])
  not_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[A], !(∃ h : A, ∃ t : List[A], l == CONS(h, t)) → l == NIL"), t11))
}

///|
let not_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOT_CONS")

///|
/// `NOT_CONS`
pub fn not_cons() -> @kernel.Thm {
  not_cons_c.get()
}

///|
/// REMOVE
fn step_3() -> Unit raise {
  let t12 = @term_syntax.parse_term("(REMOVE : (A, List[A]) -> List[A])((x : A), NIL) == NIL && REMOVE(x, CONS((h : A), (t : List[A]))) == LET((rest : List[A]) => LET_END(if x == h { rest } else { CONS(h, rest) }), REMOVE(x, t))")
  remove_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t12))
}

///|
let remove_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REMOVE")

///|
/// `REMOVE`
pub fn remove() -> @kernel.Thm {
  remove_c.get()
}

///|
/// CHOP_LIST
fn step_4() -> Unit raise {
  let t13 = @term_syntax.parse_term("(CHOP_LIST : (Num, List[_]) -> (List[_], List[_]))(0, (l : List[_])) == (NIL, l) && CHOP_LIST(SUC((n : Num)), l) == LET(GABS((f : ((List[_], List[_])) -> (List[_], List[_])) => ∀ a : List[_], ∀ b : List[_], GEQ(f((a, b)), LET_END((CONS(HD(l), a), b)))), CHOP_LIST(n, TL(l)))")
  chop_list_c.set(@recursion.new_recursive_definition(@nums.num_recursion())(t13))
}

///|
let chop_list_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CHOP_LIST")

///|
/// `CHOP_LIST`
pub fn chop_list() -> @kernel.Thm {
  chop_list_c.get()
}

///|
/// REM_NIL
fn step_5() -> Unit raise {
  let t14 = @meson.meson_tac(@list.List([remove()]))
  rem_nil_c.set(@tactics.prove(@term_syntax.parse_term("REMOVE((x : _), NIL) == NIL"), t14))
}

///|
let rem_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REM_NIL")

///|
/// `REM_NIL`
pub fn rem_nil() -> @kernel.Thm {
  rem_nil_c.get()
}

///|
/// REM_FALSE
fn step_6() -> Unit raise {
  let t15 = @meson.asm_meson_tac(@list.List([@lists.mem()]))
  let t16 = @simp.asm_rewrite_tac(@list.List([remove(), @pair.let_def(), @pair.let_end_def()]))
  let t17 = @meson.asm_meson_tac(@list.List([]))
  let t18 = @simp.asm_rewrite_tac(@list.List([remove(), @pair.let_def(), @pair.let_end_def()]))
  let t19 = @simp.asm_rewrite_tac(@list.List([]))
  let t20 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(x : _) == (h : _)"))
  let t21 = @list.List([@tactics.strip_tac, @lists.list_induct_tac, @meson.asm_meson_tac(@list.List([@lists.mem(), rem_nil()])), t20, t19, t18, t17, t16, t15])
  rem_false_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : _, ∀ l : List[_], !MEM(x, REMOVE(x, l))"), t21))
}

///|
let rem_false_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REM_FALSE")

///|
/// `REM_FALSE`
pub fn rem_false() -> @kernel.Thm {
  rem_false_c.get()
}

///|
/// MEM_REMOVE
fn step_7() -> Unit raise {
  let t22 = @meson.asm_meson_tac(@list.List([@lists.mem()]))
  let t23 = @simp.asm_rewrite_tac(@list.List([remove(), @pair.let_def(), @pair.let_end_def()]))
  let t24 = @simp.asm_rewrite_tac(@list.List([remove(), @pair.let_def(), @pair.let_end_def()]))
  let t25 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(y : _) == (z : _)"))
  let t26 = @list.List([@rqe_tactics_ext.repeat_n(3L, @tactics.strip_tac), t25, t24, t23, t22])
  mem_remove_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : _, ∀ y : _, ∀ z : _, ∀ l : List[_], MEM(x, REMOVE(y, l)) → MEM(x, REMOVE(y, CONS(z, l)))"), t26))
}

///|
let mem_remove_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MEM_REMOVE")

///|
/// `MEM_REMOVE`
pub fn mem_remove() -> @kernel.Thm {
  mem_remove_c.get()
}

///|
/// REM_NEQ
fn step_8() -> Unit raise {
  let t33 = @tactics.first_assum(fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s31 = @tactics.match_accept_tac(x30)
    fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s31(x32)
    }
  })
  let t34 = @tactics.match_mp_tac(mem_remove())
  let t35 = @meson.asm_meson_tac(@list.List([]))
  let t36 = @rqe_tactics_ext.claim(@term_syntax.parse_term("MEM((x : _), REMOVE((x1 : _), (t : List[_])))"))
  let t37 = @meson.asm_meson_tac(@list.List([@lists.mem()]))
  let t38 = @rqe_tactics_ext.claim(@term_syntax.parse_term("MEM((x : _), (t : List[_]))"))
  let t39 = @simp.asm_rewrite_tac(@list.List([remove(), @pair.let_def(), @pair.let_end_def(), @class.cond_clauses(), @lists.mem()]))
  let t40 = @tactics.pop_assum(fn(x27 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s28 = @tactics.subst1_tac(x27)
    fn(x29 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s28(x29)
    }
  })
  let t41 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(x : _) == (h : _)"))
  let t42 = @meson.meson_tac(@list.List([@lists.mem()]))
  let t43 = @list.List([@tactics.then_tac(@tactics.strip_tac, @tactics.strip_tac), @lists.list_induct_tac, t42, t41, t40, @tactics.strip_tac, t39, @tactics.strip_tac, t38, t37, @tactics.strip_tac, t36, t35, @tactics.strip_tac, t34, t33])
  rem_neq_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : _, ∀ x1 : _, ∀ l : List[_], MEM(x, l) && !(x == x1) → MEM(x, REMOVE(x1, l))"), t43))
}

///|
let rem_neq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REM_NEQ")

///|
/// `REM_NEQ`
pub fn rem_neq() -> @kernel.Thm {
  rem_neq_c.get()
}

///|
/// LAST_SING
fn step_9() -> Unit raise {
  let t44 = @list.List([@meson.meson_tac(@list.List([@lists.last()]))])
  last_sing_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h : _, LAST([h]) == h"), t44))
}

///|
let last_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_SING")

///|
/// `LAST_SING`
pub fn last_sing() -> @kernel.Thm {
  last_sing_c.get()
}

///|
/// LAST_CONS
fn step_10() -> Unit raise {
  let t45 = @list.List([@meson.asm_meson_tac(@list.List([@lists.last()]))])
  last_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h : _, ∀ t : List[_], !(t == NIL) → LAST(CONS(h, t)) == LAST(t)"), t45))
}

///|
let last_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_CONS")

///|
/// `LAST_CONS`
pub fn last_cons() -> @kernel.Thm {
  last_cons_c.get()
}

///|
/// LAST_CONS_CONS
fn step_11() -> Unit raise {
  let t46 = @meson.meson_tac(@list.List([@lists.last(), @lists.not_cons_nil(), @class.cond_clauses()]))
  let t47 = @list.List([@simp.rewrite_tac(@list.List([@lists.last(), @lists.not_cons_nil()])), t46])
  last_cons_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h1 : _, ∀ h2 : _, ∀ t : List[_], !(t == NIL) → LAST(CONS(h1, CONS(h2, t))) == LAST(CONS(h1, t))"), t47))
}

///|
let last_cons_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_CONS_CONS")

///|
/// `LAST_CONS_CONS`
pub fn last_cons_cons() -> @kernel.Thm {
  last_cons_cons_c.get()
}

///|
/// HD_APPEND
fn step_12() -> Unit raise {
  let t48 = @list.List([@meson.asm_meson_tac(@list.List([@lists.hd(), @lists.append()]))])
  hd_append_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h : _, ∀ t : List[_], ∀ l : List[_], HD(APPEND(CONS(h, t), l)) == h"), t48))
}

///|
let hd_append_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HD_APPEND")

///|
/// `HD_APPEND`
pub fn hd_append() -> @kernel.Thm {
  hd_append_c.get()
}

///|
/// LENGTH_0
fn step_13() -> Unit raise {
  let t49 = @meson.asm_meson_tac(@list.List([@lists.length(), @lists.not_cons_nil(), @int.arith_rule(@term_syntax.parse_term("!(0 == SUC((n : Num)))"))]))
  let t50 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.length()])), t49])
  length_0_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[_], (LENGTH(l) == 0) == (l == NIL)"), t50))
}

///|
let length_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_0")

///|
/// `LENGTH_0`
pub fn length_0() -> @kernel.Thm {
  length_0_c.get()
}

///|
/// LENGTH_1
fn step_14() -> Unit raise {
  let t54 = @meson.asm_meson_tac(@list.List([@lists.length(), @arith.one()]))
  let t55 = @meson.asm_meson_tac(@list.List([]))
  let t56 = @simp.asm_rewrite_tac(@list.List([]))
  let t57 = @meson.asm_meson_tac(@list.List([length_0()]))
  let t58 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t59 = @tactics.then_tac(@tactics.pop_assum(fn(x51 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s52 = @tactics.mp_tac(x51)
    fn(x53 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s52(x53)
    }
  }), @int.arith_tac)
  let t60 = @rqe_tactics_ext.claim(@term_syntax.parse_term("LENGTH((t : List[_])) == 0"))
  let t61 = @simp.rewrite_tac(@list.List([@lists.length()]))
  let t62 = @simp.rewrite_tac(@list.List([@lists.length(), @int.arith_rule(@term_syntax.parse_term("!(0 == 1)"))]))
  let t63 = @meson.meson_tac(@list.List([@lists.not_cons_nil()]))
  let t64 = @list.List([@lists.list_induct_tac, @tactics.eq_tac, @meson.meson_tac(@list.List([@lists.length(), @int.arith_rule(@term_syntax.parse_term("!(1 == 0)"))])), t63, @tactics.eq_tac, t62, t61, @tactics.strip_tac, t60, t59, @tactics.strip_tac, t58, t57, @tactics.strip_tac, t56, t55, @tactics.strip_tac, t54])
  length_1_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[_], (LENGTH(l) == 1) == (∃ x : _, l == [x])"), t64))
}

///|
let length_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_1")

///|
/// `LENGTH_1`
pub fn length_1() -> @kernel.Thm {
  length_1_c.get()
}

///|
/// LIST_TRI
fn step_15() -> Unit raise {
  let t68 = @meson.asm_meson_tac(@list.List([]))
  let t69 = @meson.asm_meson_tac(@list.List([]))
  let t70 = @tactics.disj_cases_tac(@bool.ispec(@term_syntax.parse_term("(t : List[A])"), @lists.list_cases()))
  let t71 = @tactics.then_tac(@tactics.pop_assum(fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s66 = @tactics.mp_tac(x65)
    fn(x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s66(x67)
    }
  }), @tactics.strip_tac)
  let t72 = @simp.asm_rewrite_tac(@list.List([]))
  let t73 = @list.List([@tactics.strip_tac, @tactics.disj_cases_tac(@bool.ispec(@term_syntax.parse_term("(p : List[A])"), @lists.list_cases())), t72, t71, t70, t69, t68])
  list_tri_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[A], p == NIL || (∃ x : A, p == [x]) || (∃ x : A, ∃ y : A, ∃ t : List[A], p == CONS(x, CONS(y, t)))"), t73))
}

///|
let list_tri_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIST_TRI")

///|
/// `LIST_TRI`
pub fn list_tri() -> @kernel.Thm {
  list_tri_c.get()
}

///|
/// LENGTH_PAIR
fn step_16() -> Unit raise {
  let t77 = @simp.asm_rewrite_tac(@list.List([@lists.length()]))
  let t78 = @meson.asm_meson_tac(@list.List([@arith.lt_refl()]))
  let t79 = @simp.rewrite_tac(@list.List([@lists.length()]))
  let t80 = @tactics.pop_assum(fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s75 = @tactics.subst1_tac(x74)
    fn(x76 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s75(x76)
    }
  })
  let t81 = @rqe_tactics_ext.claim(@term_syntax.parse_term("2 < LENGTH((p : List[_]))"))
  let t82 = @meson.asm_meson_tac(@list.List([]))
  let t83 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(p : List[_]) == CONS((h : _), CONS((h' : _), CONS((h'' : _), (t'' : List[_]))))"))
  let t84 = @meson.asm_meson_tac(@list.List([]))
  let t85 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(h' : A)"))
  let t86 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(h : A)"))
  let t87 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(t' : List[A])"), @lists.list_cases()))
  let t88 = @meson.asm_meson_tac(@list.List([length_1(), @int.arith_rule(@term_syntax.parse_term("!(1 == 2)"))]))
  let t89 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(t : List[A])"), @lists.list_cases()))
  let t90 = @meson.asm_meson_tac(@list.List([length_0(), @int.arith_rule(@term_syntax.parse_term("!(2 == 0)"))]))
  let t91 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : List[A])"), @lists.list_cases()))
  let t92 = @list.List([@tactics.then_tac(@tactics.strip_tac, @tactics.eq_tac), @tactics.strip_tac, t91, @tactics.strip_tac, t90, t89, @tactics.strip_tac, t88, t87, @tactics.strip_tac, t86, t85, t84, t83, t82, @tactics.strip_tac, t81, t80, t79, @int.arith_tac, t78, @tactics.strip_tac, t77, @int.arith_tac])
  length_pair_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[A], (LENGTH(p) == 2) == (∃ h : A, ∃ t : A, p == [h, t])"), t92))
}

///|
let length_pair_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_PAIR")

///|
/// `LENGTH_PAIR`
pub fn length_pair() -> @kernel.Thm {
  length_pair_c.get()
}

///|
/// LENGTH_SING
fn step_17() -> Unit raise {
  let t96 = @simp.asm_rewrite_tac(@list.List([@lists.length()]))
  let t97 = @simp.asm_rewrite_tac(@list.List([]))
  let t98 = @simp.rewrite_tac(@list.List([@lists.length()]))
  let t99 = @tactics.pop_assum(fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s94 = @tactics.subst1_tac(x93)
    fn(x95 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s94(x95)
    }
  })
  let t100 = @rqe_tactics_ext.claim(@term_syntax.parse_term("1 < LENGTH((p : List[_]))"))
  let t101 = @meson.asm_meson_tac(@list.List([]))
  let t102 = @rqe_tactics_ext.claim(@term_syntax.parse_term("(p : List[_]) == CONS((h : _), CONS((h' : _), (t' : List[_])))"))
  let t103 = @meson.asm_meson_tac(@list.List([]))
  let t104 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(h : A)"))
  let t105 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(t : List[A])"), @lists.list_cases()))
  let t106 = @meson.asm_meson_tac(@list.List([length_0(), @int.arith_rule(@term_syntax.parse_term("!(1 == 0)"))]))
  let t107 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : List[A])"), @lists.list_cases()))
  let t108 = @list.List([@tactics.then_tac(@tactics.strip_tac, @tactics.eq_tac), @tactics.strip_tac, t107, @tactics.strip_tac, t106, t105, @tactics.strip_tac, t104, t103, t102, t101, @tactics.strip_tac, t100, t99, t98, @int.arith_tac, t97, @int.arith_tac, @tactics.strip_tac, t96, @int.arith_tac])
  length_sing_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[A], (LENGTH(p) == 1) == (∃ h : A, p == [h])"), t108))
}

///|
let length_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_SING")

///|
/// `LENGTH_SING`
pub fn length_sing() -> @kernel.Thm {
  length_sing_c.get()
}

///|
/// TL_NIL
fn step_18() -> Unit raise {
  let t109 = @meson.asm_meson_tac(@list_rewrites.list_rewrites().val)
  let t110 = @meson.asm_meson_tac(@list_rewrites.list_rewrites().val)
  let t111 = @simp.asm_rewrite_tac(@list.List([@lists.tl()]))
  let t112 = @meson.asm_meson_tac(@list.List([@lists.list_cases()]))
  let t113 = @rqe_tactics_ext.claim(@term_syntax.parse_term("∃ h : _, ∃ t : List[_], (l : List[_]) == CONS(h, t)"))
  let t114 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t113, t112, @tactics.strip_tac, t111, t110, t109])
  tl_nil_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[_], !(l == NIL) → (TL(l) == NIL) == (∃ x : _, l == [x])"), t114))
}

///|
let tl_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TL_NIL")

///|
/// `TL_NIL`
pub fn tl_nil() -> @kernel.Thm {
  tl_nil_c.get()
}

///|
/// LAST_TL
fn step_19() -> Unit raise {
  let t115 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil()]))
  let t116 = @simp.rewrite_tac(@list.List([@lists.tl(), @lists.last()]))
  let t117 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([])), t116, t115])
  last_tl_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[_], !(l == NIL) && !(TL(l) == NIL) → LAST(TL(l)) == LAST(l)"), t117))
}

///|
let last_tl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_TL")

///|
/// `LAST_TL`
pub fn last_tl() -> @kernel.Thm {
  last_tl_c.get()
}

///|
/// LENGTH_TL
fn step_20() -> Unit raise {
  let t118 = @tactics.repeat_tac(@tactics.strip_tac)
  let t119 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([])), t118, @list_rewrites.list_simp_tac, @rewrites.num_simp_tac])
  length_tl_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[_], !(l == NIL) && !(TL(l) == NIL) → LENGTH(TL(l)) == PRE(LENGTH(l))"), t119))
}

///|
let length_tl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_TL")

///|
/// `LENGTH_TL`
pub fn length_tl() -> @kernel.Thm {
  length_tl_c.get()
}

///|
/// LENGTH_NZ
fn step_21() -> Unit raise {
  let t120 = @simp.rewrite_tac(@list.List([@lists.length()]))
  let t121 = @tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([])))
  let t122 = @simp.rewrite_tac(@list.List([@lists.length(), @lists.not_cons_nil(), @arith.lt_refl(), @list_rewrites.not_nil()]))
  let t123 = @meson.asm_meson_tac(@list.List([@lists.length(), @lists.not_cons_nil(), @arith.lt_refl()]))
  let t124 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac, t123, t122, t121, t120, @int.arith_tac])
  length_nz_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : List[_], (0 < LENGTH(p)) == !(p == NIL)"), t124))
}

///|
let length_nz_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_NZ")

///|
/// `LENGTH_NZ`
pub fn length_nz() -> @kernel.Thm {
  length_nz_c.get()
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
}
