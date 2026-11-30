// Translated from upstream Rqe/rol.ml; edit this file directly.

///|
/// real_ordered_list
fn step_1() -> Unit raise {
  let t1 = @term_syntax.parse_term("(real_ordered_list : (List[Real]) -> Bool)(NIL) == true && real_ordered_list(CONS((h : Real), (t : List[Real]))) == (real_ordered_list(t) && (t == NIL || h < HD(t)))")
  real_ordered_list_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t1))
}

///|
let real_ordered_list_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_ordered_list")

///|
/// `real_ordered_list`
pub fn real_ordered_list() -> @kernel.Thm {
  real_ordered_list_c.get()
}

///|
/// ROL_EMPTY
fn step_2() -> Unit raise {
  rol_empty_c.set(@bool.eqt_elim(@bool.conjunct1(real_ordered_list())))
}

///|
let rol_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_EMPTY")

///|
/// `ROL_EMPTY`
pub fn rol_empty() -> @kernel.Thm {
  rol_empty_c.get()
}

///|
/// ROL_SING
fn step_3() -> Unit raise {
  let t2 = @list.List([@simp.rewrite_tac(@list.List([real_ordered_list()]))])
  rol_sing_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, real_ordered_list([x])"), t2))
}

///|
let rol_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_SING")

///|
/// `ROL_SING`
pub fn rol_sing() -> @kernel.Thm {
  rol_sing_c.get()
}

///|
/// ROL_TAIL
fn step_4() -> Unit raise {
  let t3 = @tactics.then_tac(@lists.list_induct_tac, @meson.meson_tac(@list.List([real_ordered_list(), @lists.tl()])))
  rol_tail_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Real], !(l == NIL) && real_ordered_list(l) → real_ordered_list(TL(l))"), t3))
}

///|
let rol_tail_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_TAIL")

///|
/// `ROL_TAIL`
pub fn rol_tail() -> @kernel.Thm {
  rol_tail_c.get()
}

///|
/// EL_CONS
fn step_5() -> Unit raise {
  let t4 = @list.List([@meson.meson_tac(@list.List([@lists.tl(), @lists.el()]))])
  el_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : _, ∀ h : _, ∀ n : Num, EL(n, (t : List[_])) == EL(SUC(n), CONS(h, t))"), t4))
}

///|
let el_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EL_CONS")

///|
/// `EL_CONS`
pub fn el_cons() -> @kernel.Thm {
  el_cons_c.get()
}

///|
/// NOT_ROL
fn step_6() -> Unit raise {
  let t12 = @tactics.then_tac(@tactics.pop_assum(fn(x9 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s10 = @tactics.mp_tac(x9)
    fn(x11 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s10(x11)
    }
  }), @calc_rat.real_arith_tac)
  let t13 = @simp.rewrite_tac(@list.List([@lists.el(), @lists.hd(), @lists.tl(), @realax.real_ge()]))
  let t14 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("0"))
  let t15 = @meson.asm_meson_tac(@list.List([el_cons()]))
  let t16 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("SUC((n : Num))"))
  let t17 = @tactics.pop_assum(fn(x5 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x5
    @tactics.pop_assum(fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x7
      @tactics.mp_tac(@drule.match_mp(y)(x))
    })
  })
  let t18 = @simp.rewrite_tac(@list.List([real_ordered_list(), @class.de_morgan_thm()]))
  let t19 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([real_ordered_list()])), t18, @tactics.strip_tac, t17, @tactics.strip_tac, t16, t15, t14, t13, t12])
  not_rol_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[Real], !real_ordered_list(l) → (∃ n : Num, EL(n, l) >= EL(SUC(n), l))"), t19))
}

///|
let not_rol_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOT_ROL")

///|
/// `NOT_ROL`
pub fn not_rol() -> @kernel.Thm {
  not_rol_c.get()
}

///|
/// ROL_CONS
fn step_7() -> Unit raise {
  let t20 = @tactics.repeat_tac(@tactics.strip_tac)
  let t21 = @list.List([@simp.rewrite_tac(@list.List([real_ordered_list()])), t20])
  rol_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h : Real, ∀ t : List[Real], real_ordered_list(CONS(h, t)) → real_ordered_list(t)"), t21))
}

///|
let rol_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_CONS")

///|
/// `ROL_CONS`
pub fn rol_cons() -> @kernel.Thm {
  rol_cons_c.get()
}

///|
/// ROL_CONS_CONS
fn step_8() -> Unit raise {
  let t23 = @simp.asm_rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.hd()]))
  let t24 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t23)
  let t25 = @simp.rewrite_tac(@list.List([real_ordered_list()]))
  let t26 = @meson.asm_meson_tac(@list.List([@lists.hd()]))
  let t27 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil()]))
  let t28 = @meson.asm_meson_tac(@list.List([@lists.hd()]))
  let t29 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil()]))
  let t22 = @simp.asm_rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.hd()]))
  let t30 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t22)
  let t31 = @simp.rewrite_tac(@list.List([real_ordered_list()]))
  let t32 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac, t31, t30, t29, t28, t27, t26, t25, t24])
  rol_cons_cons_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h : _, ∀ t : List[Real], real_ordered_list(CONS((h1 : Real), CONS((h2 : Real), t))) == (real_ordered_list(CONS(h2, t)) && h1 < h2)"), t32))
}

///|
let rol_cons_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_CONS_CONS")

///|
/// `ROL_CONS_CONS`
pub fn rol_cons_cons() -> @kernel.Thm {
  rol_cons_cons_c.get()
}

///|
/// ROL_APPEND
fn step_9() -> Unit raise {
  let t42 = @meson.asm_meson_tac(@list.List([rol_cons_cons()]))
  let t43 = @simp.rewrite_tac(@list.List([@lists.append()]))
  let t44 = @tactics.pop_assum(fn(x39 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s40 = @tactics.subst1_tac(x39)
    fn(x41 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s40(x41)
    }
  })
  let t45 = @tactics.use_then("Z-4", fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s37 = @tactics.mp_tac(x36)
    fn(x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s37(x38)
    }
  })
  let t46 = @meson.asm_meson_tac(@list.List([]))
  let t47 = @simp.asm_rewrite_tac(@list.List([rol_cons_cons()]))
  let t48 = @simp.rewrite_tac(@list.List([@list_rewrites.not_nil()]))
  let t49 = @tactics.pop_assum(fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s34 = @tactics.mp_tac(x33)
    fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s34(x35)
    }
  })
  let t50 = @meson.asm_meson_tac(@list.List([real_ordered_list()]))
  let t51 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t52 = @simp.asm_rewrite_tac(@list.List([]))
  let t53 = @meson.asm_meson_tac(@list.List([]))
  let t54 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_ordered_list((t : List[Real])) && real_ordered_list((l2 : List[Real]))"))
  let t55 = @meson.asm_meson_tac(@list.List([rol_cons()]))
  let t56 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_ordered_list(APPEND((t : List[Real]), (l2 : List[Real])))"))
  let t57 = @simp.rewrite_tac(@list.List([@lists.append()]))
  let t58 = @list.List([@lists.list_induct_tac, @meson.meson_tac(@list.List([@lists.append(), real_ordered_list()])), @tactics.gen_tac, t57, @tactics.strip_tac, t56, t55, @tactics.strip_tac, t54, t53, @tactics.strip_tac, t52, t51, t50, t49, t48, @tactics.strip_tac, t47, @tactics.conj_tac, t46, @rqe_tactics_ext.label_all_tac, t45, t44, t43, t42])
  rol_append_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l1 : List[Real], ∀ l2 : List[Real], real_ordered_list(APPEND(l1, l2)) → real_ordered_list(l1) && real_ordered_list(l2)"), t58))
}

///|
let rol_append_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_APPEND")

///|
/// `ROL_APPEND`
pub fn rol_append() -> @kernel.Thm {
  rol_append_c.get()
}

///|
/// ROL_CONS_CONS_LT
fn step_10() -> Unit raise {
  let t59 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil(), @lists.hd()]))
  let t60 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t59)
  let t61 = @list.List([@simp.rewrite_tac(@list.List([real_ordered_list()])), t60])
  rol_cons_cons_lt_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h1 : Real, ∀ h2 : Real, ∀ t : List[Real], real_ordered_list(CONS(h1, CONS(h2, t))) → h1 < h2"), t61))
}

///|
let rol_cons_cons_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_CONS_CONS_LT")

///|
/// `ROL_CONS_CONS_LT`
pub fn rol_cons_cons_lt() -> @kernel.Thm {
  rol_cons_cons_lt_c.get()
}

///|
/// ROL_INSERT_THM
fn step_11() -> Unit raise {
  let t78 = @meson.asm_meson_tac(@list.List([rol_cons_cons()]))
  let t79 = @tactics.first_assum(fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s76 = @tactics.match_accept_tac(x75)
    fn(x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s76(x77)
    }
  })
  let t80 = @simp.rewrite_tac(@list.List([rol_cons_cons()]))
  let t81 = @simp.rewrite_tac(@list.List([@lists.append()]))
  let t82 = @tactics.use_then("Z-3", fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s72 = @tactics.subst1_tac(x71)
      fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s72(x73)
      }
    })(@equal.gsym(x74))
  })
  let t83 = @simp.asm_rewrite_tac(@list.List([]))
  let t84 = @tactics.first_assum(fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s69 = @tactics.match_accept_tac(x68)
    fn(x70 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s69(x70)
    }
  })
  let t85 = @meson.asm_meson_tac(@list.List([@rqe_list.last_cons(), @lists.not_cons_nil()]))
  let t86 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil()]))
  let t87 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil()]))
  let t88 = @tactics.first_assum(fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s66 = @tactics.match_accept_tac(x65)
    fn(x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s66(x67)
    }
  })
  let t89 = @meson.asm_meson_tac(@list.List([rol_cons()]))
  let t90 = @tactics.repeat_tac(@tactics.strip_tac)
  let t91 = @tactics.first_assum(@tactics.match_mp_tac)
  let t92 = @rqe_tactics_ext.rewrite_assums(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) → (r : Bool)) == (p && q → r)"))]))
  let t93 = @rqe_tactics_ext.claim(@term_syntax.parse_term("real_ordered_list(APPEND((t : List[Real]), CONS((x : Real), (l2 : List[Real]))))"))
  let t94 = @tactics.repeat_tac(@tactics.strip_tac)
  let t95 = @simp.asm_rewrite_tac(@list.List([]))
  let t96 = @simp.rewrite_tac(@list.List([@list_rewrites.not_nil()]))
  let t97 = @tactics.pop_assum(fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s63 = @tactics.mp_tac(x62)
    fn(x64 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s63(x64)
    }
  })
  let t98 = @simp.asm_rewrite_tac(@list.List([rol_cons_cons(), real_ordered_list()]))
  let t99 = @tactics.repeat_tac(@tactics.strip_tac)
  let t100 = @simp.asm_rewrite_tac(@list.List([@lists.append(), @rqe_list.last_sing(), @lists.not_cons_nil()]))
  let t101 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t102 = @list.List([@tactics.gen_tac, @lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.append()])), t101, t100, t99, t98, t97, t96, @tactics.strip_tac, t95, t94, t93, t92, t91, t90, t89, t88, t87, t86, t85, t84, t83, @rqe_tactics_ext.label_all_tac, t82, t81, @tactics.strip_tac, t80, @tactics.strip_tac, t79, t78])
  rol_insert_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ l1 : List[Real], ∀ l2 : List[Real], real_ordered_list(l1) && real_ordered_list(l2) && !(l1 == NIL) && !(l2 == NIL) && LAST(l1) < x && x < HD(l2) → real_ordered_list(APPEND(l1, CONS(x, l2)))"), t102))
}

///|
let rol_insert_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_INSERT_THM")

///|
/// `ROL_INSERT_THM`
pub fn rol_insert_thm() -> @kernel.Thm {
  rol_insert_thm_c.get()
}

///|
/// ROL_INSERT_FRONT_THM
fn step_12() -> Unit raise {
  let t103 = @meson.asm_meson_tac(@list.List([rol_cons_cons(), @lists.hd()]))
  let t104 = @simp.asm_rewrite_tac(@list.List([]))
  let t105 = @tactics.repeat_tac(@tactics.strip_tac)
  let t106 = @list.List([@simp.rewrite_tac(@list.List([@list_rewrites.not_nil(), @basic.and_imp_thm()])), t105, t104, t103])
  rol_insert_front_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ l : List[Real], real_ordered_list(l) && !(l == NIL) && x < HD(l) → real_ordered_list(CONS(x, l))"), t106))
}

///|
let rol_insert_front_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_INSERT_FRONT_THM")

///|
/// `ROL_INSERT_FRONT_THM`
pub fn rol_insert_front_thm() -> @kernel.Thm {
  rol_insert_front_thm_c.get()
}

///|
/// ROL_CONS_CONS_DELETE
fn step_13() -> Unit raise {
  let t108 = @meson.asm_meson_tac(@list.List([@realarith.real_lt_trans()]))
  let t109 = @rqe_tactics_ext.rewrite_assums(@list.List([@lists.hd()]))
  let t110 = @meson.asm_meson_tac(@list.List([@lists.not_cons_nil()]))
  let t107 = @simp.asm_rewrite_tac(@list.List([]))
  let t111 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t107)
  let t112 = @list.List([@simp.rewrite_tac(@list.List([real_ordered_list()])), t111, t110, t109, t108])
  rol_cons_cons_delete_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ h1 : Real, ∀ h2 : Real, ∀ t : List[Real], real_ordered_list(CONS(h1, CONS(h2, t))) → real_ordered_list(CONS(h1, t))"), t112))
}

///|
let rol_cons_cons_delete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_CONS_CONS_DELETE")

///|
/// `ROL_CONS_CONS_DELETE`
pub fn rol_cons_cons_delete() -> @kernel.Thm {
  rol_cons_cons_delete_c.get()
}

///|
/// LAST_CONS_LT
fn step_14() -> Unit raise {
  let t113 = @meson.asm_meson_tac(@list.List([@rqe_list.last_cons(), rol_cons_cons_delete(), @rqe_list.last_cons_cons()]))
  let t114 = @meson.asm_meson_tac(@list.List([@lists.last(), rol_cons_cons(), @realarith.real_lt_trans()]))
  let t115 = @simp.asm_rewrite_tac(@list.List([@lists.last()]))
  let t116 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t117 = @meson.asm_meson_tac(@list.List([rol_cons_cons_delete()]))
  let t118 = @tactics.first_assum(@tactics.match_mp_tac)
  let t119 = @tactics.repeat_tac(@tactics.strip_tac)
  let t120 = @tactics.repeat_tac(@tactics.strip_tac)
  let t121 = @list.List([@tactics.gen_tac, @lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.last()])), t120, t119, t118, @tactics.conj_tac, t117, t116, t115, t114, t113])
  last_cons_lt_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ t : List[Real], ∀ h : Real, real_ordered_list(CONS(h, t)) && LAST(CONS(h, t)) < x → h < x"), t121))
}

///|
let last_cons_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAST_CONS_LT")

///|
/// `LAST_CONS_LT`
pub fn last_cons_lt() -> @kernel.Thm {
  last_cons_lt_c.get()
}

///|
/// ROL_INSERT_BACK_THM
fn step_15() -> Unit raise {
  let t129 = @meson.asm_meson_tac(@list.List([rol_cons_cons()]))
  let t130 = @simp.asm_rewrite_tac(@list.List([@rqe_list.hd_append()]))
  let t131 = @rqe_tactics_ext.use_iassum(2L)(fn(x126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s127 = @tactics.mp_tac(x126)
    fn(x128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s127(x128)
    }
  })
  let t132 = @rqe_tactics_ext.rewrite_assums(@list.List([@list_rewrites.not_nil()]))
  let t133 = @tactics.first_assum(fn(x123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s124 = @tactics.match_accept_tac(x123)
    fn(x125 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s124(x125)
    }
  })
  let t134 = @tactics.repeat_tac(@tactics.strip_tac)
  let t135 = @simp.rewrite_tac(@list.List([real_ordered_list()]))
  let t136 = @simp.rewrite_tac(@list.List([@lists.append()]))
  let t137 = @meson.asm_meson_tac(@list.List([@rqe_list.last_cons()]))
  let t138 = @meson.asm_meson_tac(@list.List([]))
  let t139 = @meson.asm_meson_tac(@list.List([rol_cons()]))
  let t140 = @tactics.repeat_tac(@tactics.strip_tac)
  let t141 = @meson.asm_meson_tac(@list.List([@lists.last(), @class.cond_clauses()]))
  let t142 = @simp.asm_rewrite_tac(@list.List([@lists.append(), rol_cons_cons(), rol_sing()]))
  let t143 = @rqe_tactics_ext.cases_on(@term_syntax.parse_term("(t : List[_]) == NIL"))
  let t144 = @list.List([@tactics.strip_tac, @lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.append(), rol_sing()])), @rqe_tactics_ext.label_all_tac, @tactics.strip_tac, t143, t142, t141, (x122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @rqe_tactics_ext.prove_assum_antecedent_tac(0L, x122), t140, t139, t138, t137, t136, t135, t134, t133, @tactics.disj2_tac, t132, @rqe_tactics_ext.label_all_tac, t131, @tactics.strip_tac, t130, t129])
  rol_insert_back_thm_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ l : List[Real], real_ordered_list(l) && !(l == NIL) && LAST(l) < x → real_ordered_list(APPEND(l, [x]))"), t144))
}

///|
let rol_insert_back_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_INSERT_BACK_THM")

///|
/// `ROL_INSERT_BACK_THM`
pub fn rol_insert_back_thm() -> @kernel.Thm {
  rol_insert_back_thm_c.get()
}

///|
/// `CHOP_REAL_LIST`
pub fn chop_real_list(x145 : Int64, x146 : @kernel.Term) -> @kernel.Thm raise {
  let n = x145
  let l = x146
  let l_p = @basics.dest_list(l)
  let (l1_p, l2_p) = @lib.chop_list(@lib.int64_to_int(n), l_p)
  let t147 = @lists.mk_list(l2_p, @rqe_real.real_ty())
  let (l1, l2) = (@lists.mk_list(l1_p, @rqe_real.real_ty()), t147)
  let tm = @basics.mk_binop(@rqe_real.rappend(), l1, l2)
  @equal.gsym(@simp.rewrite_conv(@list.List([@lists.append()]))(tm))
}

///|
/// `ROL_CHOP_LT`
pub fn rol_chop_lt(x148 : Int64, x149 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x148
  let thm = x149
  let t150 = @drule.match_mp(rol_cons())
  let thm_p = @lib.funpow(@lib.int64_to_int((n - 1L)), t150, thm)
  @bool.conjunct2(@simp.pure_rewrite_rule(@list.List([rol_cons_cons()]))(thm_p))
}

///|
/// t1
fn step_16() -> Unit raise {
  let t151 = @list.List([@simp.rewrite_tac(@list.List([@lists.hd(), real_ordered_list()])), @calc_rat.real_arith_tac])
  t1_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("real_ordered_list([real_of_num(1), real_of_num(2), real_of_num(3), real_of_num(4)])"), t151))
}

///|
let t1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("t1")

///|
/// `t1`
pub fn t1() -> @kernel.Thm {
  t1_c.get()
}

///|
/// `ROL_CHOP_LIST`
pub fn rol_chop_list(x152 : Int64, x153 : @kernel.Thm) -> ((@kernel.Thm, @kernel.Thm, @kernel.Thm)) raise {
  let n = x152
  let thm = x153
  let (_, l) = @kernel.dest_comb(@kernel.concl(thm))
  let lthm = chop_real_list(n, l)
  let thm_p = @simp.rewrite_rule(@list.List([lthm]))(thm)
  let thm_p_p = @drule.match_mp(rol_append())(thm_p)
  match @bool.conjuncts_rule(thm_p_p) {
    More(lthm_1, tail=More(rthm, tail=Empty)) => {
      let lt_thm = rol_chop_lt(n, thm)
      (lthm_1, rthm, lt_thm)
    }
    _ => raise @lib.MatchFailure("tscript.ml:301")
  }
}

///|
/// lem1
fn step_17() -> Unit raise {
  let t154 = @meson.meson_tac(@list.List([]))
  lem1_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ e : Real, ∀ x : Real, ∀ l : List[Real], e < x && LAST(l) == e → LAST(l) < x"), t154))
}

///|
let lem1_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem1")

///|
/// `lem1`
pub fn lem1_v1() -> @kernel.Thm {
  lem1_v1_c.get()
}

///|
/// `ROL_INSERT_MIDDLE`
pub fn rol_insert_middle(x155 : @kernel.Thm, x156 : @kernel.Thm) -> @kernel.Thm raise {
  let place_thm = x155
  let rol_thm = x156
  match @bool.conjuncts_rule(place_thm) {
    More(pl1, tail=More(pl2, tail=Empty)) => {
      let list = @kernel.dest_comb(@kernel.concl(rol_thm)).1
      let (ltl, ltr) = @basics.dest_conj(@kernel.concl(place_thm))
      let (x1, x4) = @basics.dest_binop(@rqe_real.rlt(), ltl)
      let (_, x2) = @basics.dest_binop(@rqe_real.rlt(), ltr)
      let n = (Int::to_int64(@lib.index(x1, @basics.dest_list(list))) + 1L)
      let (new_x, slot) = (x4, n)
      let (lthm, rthm, lt_thm) = rol_chop_list(slot, rol_thm)
      let llist = @kernel.dest_comb(@kernel.concl(lthm)).1
      let hllist = @lib.hd(@basics.dest_list(llist))
      let tllist = @rqe_real.mk_rlist(@lib.tl(@basics.dest_list(llist)))
      let rlist = @kernel.dest_comb(@kernel.concl(rthm)).1
      let hrlist = @lib.hd(@basics.dest_list(rlist))
      let trlist = @rqe_real.mk_rlist(@lib.tl(@basics.dest_list(rlist)))
      let gthm = @simp.rewrite_rule(@list.List([@basic.and_imp_thm()]))(rol_insert_thm())
      let a1 = lthm
      let a2 = rthm
      let a3 = @bool.ispecl(@list.List([hllist, tllist]), @lists.not_cons_nil())
      let a4 = @bool.ispecl(@list.List([hrlist, trlist]), @lists.not_cons_nil())
      let (l, r) = @basics.dest_binop(@rqe_real.rlt(), @kernel.concl(pl1))
      let t157 = @simp.rewrite_tac(@list.List([@lists.last(), @class.cond_clauses(), @lists.not_cons_nil()]))
      let a5_aux = @tactics.prove(@basics.mk_eq(@kernel.mk_comb(@rqe_real.rlast(), llist), l), t157)
      let a5 = @rqe_tactics_ext.match_mpl(@list.List([@bool.ispecl(@list.List([l, r, llist]), @simp.rewrite_rule(@list.List([@basic.and_imp_thm()]))(lem1_v1())), pl1, a5_aux]))
      let a6_aux = @bool.ispecl(@list.List([trlist, hrlist]), @bool.gen_all(@lists.hd()))
      let a6 = @equal.conv_rule(@equal.rand_conv(@simp.once_rewrite_conv(@list.List([@equal.gsym(a6_aux)]))), pl2)
      let thm = @rqe_tactics_ext.match_mpl(@list.List([gthm, a1, a2, a3, a4, a5, a6]))
      @simp.rewrite_rule(@list.List([@lists.append()]))(thm)
    }
    _ => raise @lib.MatchFailure("tscript.ml:327")
  }
}

///|
/// `ROL_INSERT_FRONT`
pub fn rol_insert_front(x158 : @kernel.Thm, x159 : @kernel.Thm) -> @kernel.Thm raise {
  let place_thm = x158
  let rol_thm = x159
  let (_, rlist) = @kernel.dest_comb(@kernel.concl(rol_thm))
  let t160 = @rqe_real.mk_rlist(@lib.tl(@basics.dest_list(rlist)))
  let (h, t) = (@lib.hd(@basics.dest_list(rlist)), t160)
  let imp_thm = @bool.ispecl(@list.List([h, t]), @equal.gsym(rol_cons_cons()))
  let t161 = @bool.eq_imp_rule(imp_thm).0
  let imp_thm_p = @simp.rewrite_rule(@list.List([@basic.and_imp_thm()]))(t161)
  @rqe_tactics_ext.match_mpl(@list.List([imp_thm_p, rol_thm, place_thm]))
}

///|
/// `ROL_INSERT_BACK`
pub fn rol_insert_back(x162 : @kernel.Thm, x163 : @kernel.Thm) -> @kernel.Thm raise {
  let place_thm = x162
  let rol_thm = x163
  let (_, rlist) = @kernel.dest_comb(@kernel.concl(rol_thm))
  let rlist_p = @basics.dest_list(rlist)
  let t164 = @rqe_real.mk_rlist(@lib.tl(rlist_p))
  let (h, t) = (@lib.hd(rlist_p), t164)
  let lst = @lib.last(rlist_p)
  let (b, x) = @basics.dest_binop(@rqe_real.rlt(), @kernel.concl(place_thm))
  let t165 = @bool.ispecl(@list.List([x, rlist]), rol_insert_back_thm())
  let imp_thm = @simp.rewrite_rule(@list.List([@basic.and_imp_thm()]))(t165)
  let a1 = rol_thm
  let a2 = @bool.ispecl(@list.List([h, t]), @lists.not_cons_nil())
  let t166 = @simp.rewrite_tac(@list.List([@lists.last(), @class.cond_clauses(), @lists.not_cons_nil()]))
  let a3_aux = @tactics.prove(@basics.mk_eq(@kernel.mk_comb(@rqe_real.rlast(), rlist), lst), t166)
  let a3 = @rqe_tactics_ext.match_mpl(@list.List([@bool.ispecl(@list.List([lst, x, rlist]), @simp.rewrite_rule(@list.List([@basic.and_imp_thm()]))(lem1_v1())), place_thm, a3_aux]))
  let t167 = @rqe_tactics_ext.match_mpl(@list.List([imp_thm, a1, a2, a3]))
  @simp.rewrite_rule(@list.List([@lists.append()]))(t167)
}

///|
/// `ROL_INSERT`
pub fn rol_insert(x168 : @kernel.Thm, x169 : @kernel.Thm) -> @kernel.Thm raise {
  let place_thm = x168
  let rol_thm = x169
  let place_thm_p = @simp.rewrite_rule(@list.List([@realax.real_gt()]))(place_thm)
  if @basics.is_conj(@kernel.concl(place_thm_p)) {
    rol_insert_middle(place_thm_p, rol_thm)
  } else {
    let (_, rlist) = @kernel.dest_comb(@kernel.concl(rol_thm))
    let rlist_p = @basics.dest_list(rlist)
    let h = @lib.hd(rlist_p)
    let (l, r) = @basics.dest_binop(@rqe_real.rlt(), @kernel.concl(place_thm_p))
    if (r == h) {
      rol_insert_front(place_thm_p, rol_thm)
    } else {
      rol_insert_back(place_thm_p, rol_thm)
    }
  }
}

///|
/// `rol_thms`
pub fn rol_thms(x170 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let rol_thm = x170
  let thm = @simp.rewrite_rule(@list.List([real_ordered_list(), @lists.not_cons_nil(), @lists.hd()]))(rol_thm)
  @lib.rev(@bool.conjuncts_rule(thm))
}

///|
/// lem
fn step_18() -> Unit raise {
  let t171 = @meson.meson_tac(@list.List([]))
  lem_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : _, ∃ y : _, y == x"), t171))
}

///|
let lem_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem")

///|
/// `lem`
pub fn lem_v1() -> @kernel.Thm {
  lem_v1_c.get()
}

///|
/// `interleave`
pub fn[TA] interleave(x172 : @list.List[TA], x173 : @list.List[TA]) -> @list.List[TA] raise {
  let l1 = x172
  let l2 = x173
  match l1 {
    Empty => l2
    More(h, tail=t) => {
      match l2 {
        Empty => l1
        More(h1, tail=t1_1) => (interleave(t, t1_1).prepend(h1)).prepend(h)
      }
    }
  }
}

///|
/// lem0
fn step_19() -> Unit raise {
  let t174 = @meson.meson_tac(@list.List([]))
  lem0_v1_c.set(@tactics.prove(@term_syntax.parse_term("∃ x : Real, true"), t174))
}

///|
let lem0_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem0")

///|
/// `lem0`
pub fn lem0_v1() -> @kernel.Thm {
  lem0_v1_c.get()
}

///|
/// lem1
fn step_20() -> Unit raise {
  let t175 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x : Real) + real_of_num(1)"))
  let t176 = @meson.meson_tac(@list.List([]))
  let t177 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(x : Real) - real_of_num(1)"))
  let t178 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t177, @calc_rat.real_arith_tac, t176, t175, @calc_rat.real_arith_tac])
  lem1_v2_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, (∃ y : Real, y < x) && (∃ y : Real, y == x) && (∃ y : Real, x < y)"), t178))
}

///|
let lem1_v2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem1")

///|
/// `lem1`
pub fn lem1_v2() -> @kernel.Thm {
  lem1_v2_c.get()
}

///|
/// `rol_nonempty_thms`
pub fn rol_nonempty_thms(x179 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let rol_thm = x179
  let pts = @basics.dest_list(@kernel.dest_comb(@kernel.concl(rol_thm)).1)
  if (Int::to_int64(@lib.length(pts)) == 0L) {
    @list.List([lem0_v1()])
  } else {
    if (Int::to_int64(@lib.length(pts)) == 1L) {
      @bool.conjuncts_rule(@bool.ispec(@lib.hd(pts), lem1_v2()))
    } else {
      let rthms = rol_thms(rol_thm)
      let pt_thms = @lib.map(fn(x182 : @kernel.Term) -> @kernel.Thm raise {
        (fn(x180 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x181 : @kernel.Thm) -> @kernel.Thm raise {
            @bool.ispec(x180, x181)
          }
        })(x182)(lem_v1())
      }, pts)
      let left_thm = @bool.ispec(@lib.hd(pts), @rqe_real.real_gt_exists())
      let right_thm = @bool.ispec(@lib.last(pts), @rqe_real.real_lt_exists())
      let int_thms = @lib.map(@drule.match_mp(@rqe_real.real_dense()), rthms)
      let thms = interleave(pt_thms, int_thms)
      (thms.prepend(left_thm)).concat(@list.List([right_thm]))
    }
  }
}

///|
/// lem0
fn step_21() -> Unit raise {
  let t183 = @list.List([@simp.rewrite_tac(@list.List([real_ordered_list()]))])
  lem0_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("real_ordered_list(NIL)"), t183))
}

///|
let lem0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem0")

///|
/// `lem0`
pub fn lem0() -> @kernel.Thm {
  lem0_c.get()
}

///|
/// lem1
fn step_22() -> Unit raise {
  let t184 = @list.List([@simp.rewrite_tac(@list.List([real_ordered_list(), @lists.not_cons_nil(), @lists.hd()]))])
  lem1_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x < y → real_ordered_list([x, y])"), t184))
}

///|
let lem1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem1")

///|
/// `lem1`
pub fn lem1() -> @kernel.Thm {
  lem1_c.get()
}

///|
/// lem2
fn step_23() -> Unit raise {
  let t185 = @list.List([@meson.asm_meson_tac(@list.List([real_ordered_list(), @lists.not_cons_nil(), @lists.hd(), @lists.tl()]))])
  lem2_v1_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x < y → real_ordered_list(CONS(y, (t : List[Real]))) → real_ordered_list(CONS(x, CONS(y, t)))"), t185))
}

///|
let lem2_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem2")

///|
/// `lem2`
pub fn lem2_v1() -> @kernel.Thm {
  lem2_v1_c.get()
}

///|
/// `mk_rol`
pub fn mk_rol(x186 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let ord_thms = x186
  match ord_thms {
    Empty => lem0()
    More(x, tail=Empty) => @drule.match_mp(lem1())(x)
    More(h1, tail=More(h2, tail=rest)) => {
      let t189 = @lib.last(ord_thms)
      let t190 = @drule.match_mp(lem1())(t189)
      @lib.itlist(fn(x187 : @kernel.Thm, x188 : @kernel.Thm) -> @kernel.Thm raise {
        let x_1 = x187
        let y = x188
        @rqe_tactics_ext.match_mpl(@list.List([lem2_v1(), x_1, y]))
      }, @lib.butlast(ord_thms), t190)
    }
  }
}

///|
/// real_nil
fn step_24() -> Unit raise {
  real_nil_c.set(@term_syntax.parse_term("(NIL : List[Real])"))
}

///|
let real_nil_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("real_nil")

///|
/// `real_nil`
pub fn real_nil() -> @kernel.Term {
  real_nil_c.get()
}

///|
/// ROL_NIL
fn step_25() -> Unit raise {
  let t191 = @simp.rewrite_tac(@list.List([real_ordered_list()]))
  rol_nil_c.set(@tactics.prove(@term_syntax.parse_term("real_ordered_list(NIL)"), t191))
}

///|
let rol_nil_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROL_NIL")

///|
/// `ROL_NIL`
pub fn rol_nil() -> @kernel.Thm {
  rol_nil_c.get()
}

///|
/// `ROL_REMOVE`
pub fn rol_remove(x192 : @kernel.Term, x193 : @kernel.Thm) -> @kernel.Thm raise {
  let x = x192
  let rol_thm = x193
  let list = @basics.dest_list(@kernel.dest_comb(@kernel.concl(rol_thm)).1)
  if (Int::to_int64(@lib.length(list)) == 0L) {
    raise Failure("ROL_REMOVE: 0")
  } else {
    if (Int::to_int64(@lib.length(list)) == 1L) {
      if (x == @lib.hd(list)) {
        rol_nil()
      } else {
        raise Failure("ROL_REMOVE: Not an elem")
      }
    } else {
      if (Int::to_int64(@lib.length(list)) == 2L) {
        match list {
          More(l, tail=More(r, tail=Empty)) => {
            if (l == x) {
              @bool.ispec(r, rol_sing())
            } else {
              if (r == x) {
                @bool.ispec(l, rol_sing())
              } else {
                raise Failure("ROL_REMOVE: Not an elem")
              }
            }
          }
          _ => raise @lib.MatchFailure("tscript.ml:543")
        }
      } else {
        let ord_thms = rol_thms(rol_thm)
        let partition_fun : (@kernel.Thm) -> Bool raise = fn(x194 : @kernel.Thm) -> Bool raise {
          let thm = x194
          let (l_1, r_1) = @basics.dest_binop(@rqe_real.rlt(), @kernel.concl(thm))
          (!((x == l_1)) && !((x == r_1)))
        }
        let (ord_thms_p, elim_thms) = @lib.partition(partition_fun, ord_thms)
        if (Int::to_int64(@lib.length(elim_thms)) == 1L) {
          mk_rol(ord_thms_p)
        } else {
          match elim_thms {
            More(xy_thm, tail=More(yz_thm, tail=Empty)) => {
              let t195 = @bool.conj(xy_thm, yz_thm)
              let connect_thm = @drule.match_mp(@realarith.real_lt_trans())(t195)
              fn insert(x196 : @kernel.Thm, x197 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
                let xz_thm = x196
                let thms = x197
                match thms {
                  Empty => @list.List([connect_thm])
                  More(h, tail=t) => {
                    let (l_2, r_2) = @basics.dest_binop(@rqe_real.rlt(), @kernel.concl(h))
                    let (l1, r1) = @basics.dest_binop(@rqe_real.rlt(), @kernel.concl(xz_thm))
                    if (r1 == l_2) {
                      (t.prepend(h)).prepend(xz_thm)
                    } else {
                      insert(xz_thm, t).prepend(h)
                    }
                  }
                }
              }
              let ord_thms_p_p = insert(connect_thm, ord_thms_p)
              mk_rol(ord_thms_p_p)
            }
            _ => raise @lib.MatchFailure("tscript.ml:554")
          }
        }
      }
    }
  }
}

///|
/// lem
fn step_26() -> Unit raise {
  lem_c.set(@tactics.prove(@term_syntax.parse_term("∀ y : Real, ∀ x : Real, x < y || x == y || y < x"), @calc_rat.real_arith_tac))
}

///|
let lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem")

///|
/// `lem`
pub fn lem() -> @kernel.Thm {
  lem_c.get()
}

///|
/// lem2
fn step_27() -> Unit raise {
  lem2_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, y < z → (y < x) == (y < x && x < z || x == z || z < x)"), @calc_rat.real_arith_tac))
}

///|
let lem2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem2")

///|
/// `lem2`
pub fn lem2() -> @kernel.Thm {
  lem2_c.get()
}

///|
/// `ROL_COVERS`
pub fn rol_covers(x198 : @kernel.Thm) -> @kernel.Thm raise {
  let rol_thm = x198
  let pts = @basics.dest_list(@kernel.dest_comb(@kernel.concl(rol_thm)).1)
  if (Int::to_int64(@lib.length(pts)) == 1L) {
    @bool.ispec(@lib.hd(pts), lem())
  } else {
    let thms = rol_thms(rol_thm)
    let thms_p = @lib.map(@drule.match_mp(lem2()), thms)
    let base = @bool.ispec(@lib.hd(pts), lem())
    @lib.itlist(fn(x199 : @kernel.Thm, x200 : @kernel.Thm) -> @kernel.Thm raise {
      let x = x199
      let y = x200
      @simp.once_rewrite_rule(@list.List([@drule.match_mp(lem2())(x)]))(y)
    }, @lib.rev(thms), base)
  }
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
}
