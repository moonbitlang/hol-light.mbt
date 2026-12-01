// Translated from upstream Rqe/lift_qelim.ml; edit this file directly.

///|
/// ACI_CONJ
fn step_1() -> Unit raise {
  fn build(x1 : @list.List[@kernel.Thm], x2 : @kernel.Term) -> @kernel.Thm raise {
    let ths = x1
    let tm = x2
    if @basics.is_conj(tm) {
      let (l, r) = @basics.dest_conj(tm)
      let t3 = build(ths, r)
      @bool.conj(build(ths, l), t3)
    } else {
      @lib.find(fn(x4 : @kernel.Thm) -> Bool raise {
        let th = x4
        (@kernel.concl(th) == tm)
      }, ths)
    }
  }
  aci_conj_c.set(fn(x5 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let p = x5
    fn(x6 : @kernel.Term) -> @kernel.Thm raise {
      let p_p = x6
      let cjs = @bool.conjuncts_rule(@kernel.assume_rule(p))
      let cjs_p = @bool.conjuncts_rule(@kernel.assume_rule(p_p))
      let th_1 = build(cjs, p_p)
      let th_p = build(cjs_p, p)
      let t7 = @bool.disch_all(th_p)
      @bool.imp_antisym_rule(@bool.disch_all(th_1), t7)
    }
  })
}

///|
let aci_conj_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("ACI_CONJ")

///|
/// `ACI_CONJ`
pub fn aci_conj(x : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (aci_conj_c.get())(x)
}

///|
/// QE_SIMPLIFY_CONV
fn step_2() -> Unit raise {
  let t8 = @simp.rewrite_tac(@list.List([@class.not_forall_thm(), @class.not_imp(), @theorems.conj_assoc()]))
  let t9 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.exists_unique_thm(), @class.de_morgan_thm(), @class.not_exists_thm()])), t8)
  let not_exists_unique_thm = @tactics.prove(@term_syntax.parse_term("!existsunique((x : _) => (P : (_) -> Bool)(x)) == ((∀ x : _, !P(x)) || (∃ x : _, ∃ x' : _, P(x) && P(x') && !(x == x')))"), t9)
  let t10 = @class.taut(@term_syntax.parse_term("!((p : Bool) && (q : Bool) || !p && (r : Bool)) == (p && !q || !p && !r)"))
  let t11 = @class.taut(@term_syntax.parse_term("((p : Bool) == (q : Bool)) == (p && q || !p && !q)"))
  let t12 = @class.taut(@term_syntax.parse_term("!((p : Bool) == (q : Bool)) == (p && !q || !p && q)"))
  let t13 = @class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!p || q)"))
  let t14 = @class.taut(@term_syntax.parse_term("!((p : Bool) → (q : Bool)) == (p && !q)"))
  let t15 = @class.taut(@term_syntax.parse_term("!((p : Bool) || (q : Bool)) == (!p && !q)"))
  let t16 = @class.taut(@term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (!p || !q)"))
  let tauts = @list.List([@class.taut(@term_syntax.parse_term("!!(p : Bool) == p")), t16, t15, t14, t13, @class.not_forall_thm(), @class.not_exists_thm(), @theorems.exists_unique_thm(), not_exists_unique_thm, t12, t11, t10])
  qe_simplify_conv_c.set(@simp.gen_rewrite_conv(fn(x17 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s18 = @equal.top_sweep_conv(x17)
    fn(x19 : @kernel.Term) -> @kernel.Thm raise {
      s18(x19)
    }
  }, tauts))
}

///|
let qe_simplify_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("QE_SIMPLIFY_CONV")

///|
/// `QE_SIMPLIFY_CONV`
pub fn qe_simplify_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (qe_simplify_conv_c.get())(x)
}

///|
/// OR_ASSOC
fn step_3() -> Unit raise {
  or_assoc_c.set(@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) || (c : Bool)) == (a || b || c)")))
}

///|
let or_assoc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OR_ASSOC")

///|
/// `OR_ASSOC`
pub fn or_assoc() -> @kernel.Thm {
  or_assoc_c.get()
}

///|
/// forall_thm
fn step_4() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([]))
  forall_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, (∀ x : _, P(x)) == !(∃ x : _, !P(x))"), t20))
}

///|
let forall_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("forall_thm")

///|
/// `forall_thm`
pub fn forall_thm() -> @kernel.Thm {
  forall_thm_c.get()
}

///|
/// or_exists_conv
fn step_5() -> Unit raise {
  or_exists_conv_c.set(@simp.pure_rewrite_conv(@list.List([@theorems.or_exists_thm()])))
}

///|
let or_exists_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("or_exists_conv")

///|
/// `or_exists_conv`
pub fn or_exists_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (or_exists_conv_c.get())(x)
}

///|
/// triv_exists_conv
fn step_6() -> Unit raise {
  triv_exists_conv_c.set(@simp.rewr_conv(@theorems.exists_simp()))
}

///|
let triv_exists_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("triv_exists_conv")

///|
/// `triv_exists_conv`
pub fn triv_exists_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (triv_exists_conv_c.get())(x)
}

///|
/// push_exists_conv
fn step_7() -> Unit raise {
  push_exists_conv_c.set(@simp.rewr_conv(@theorems.right_exists_and_thm()))
}

///|
let push_exists_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("push_exists_conv")

///|
/// `push_exists_conv`
pub fn push_exists_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (push_exists_conv_c.get())(x)
}

///|
/// not_tm
fn step_8() -> Unit raise {
  not_tm_c.set(@term_syntax.parse_term("op_tilde"))
}

///|
let not_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("not_tm")

///|
/// `not_tm`
pub fn not_tm() -> @kernel.Term {
  not_tm_c.get()
}

///|
/// or_tm
fn step_9() -> Unit raise {
  or_tm_c.set(@term_syntax.parse_term("op_bslash_slash"))
}

///|
let or_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("or_tm")

///|
/// `or_tm`
pub fn or_tm() -> @kernel.Term {
  or_tm_c.get()
}

///|
/// t_tm
fn step_10() -> Unit raise {
  t_tm_c.set(@term_syntax.parse_term("true"))
}

///|
let t_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("t_tm")

///|
/// `t_tm`
pub fn t_tm() -> @kernel.Term {
  t_tm_c.get()
}

///|
/// f_tm
fn step_11() -> Unit raise {
  f_tm_c.set(@term_syntax.parse_term("false"))
}

///|
let f_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("f_tm")

///|
/// `f_tm`
pub fn f_tm() -> @kernel.Term {
  f_tm_c.get()
}

///|
/// `LIFT_QELIM_CONV`
pub fn lift_qelim_conv(x21 : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise, x22 : (@kernel.Term) -> @kernel.Thm raise, x23 : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  let afn_conv = x21
  let nfn_conv = x22
  let qfn_conv = x23
  let qelift_conv = (x25 : @list.List[@kernel.Term], x26 : @kernel.Term) => qelift_conv_l(nfn_conv, afn_conv, qfn_conv, x25, x26)
  let _ = (x30 : @kernel.Term, x31 : @list.List[@kernel.Term], x32 : @kernel.Term) => qelim_l(nfn_conv, afn_conv, qfn_conv, x30, x31, x32)
  fn(x41 : @kernel.Term) -> @kernel.Thm raise {
    let fm_1 = x41
    let t42 = @kernel.frees(fm_1)
    @equal.thenc((x43 : @kernel.Term) => qelift_conv(t42, x43), qe_simplify_conv)(fm_1)
  }
}

///|
fn qelift_conv_l(nfn_conv : (@kernel.Term) -> @kernel.Thm raise, afn_conv : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise, qfn_conv : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise, x25 : @list.List[@kernel.Term], x26 : @kernel.Term) -> @kernel.Thm raise {
  let qelift_conv = (x25 : @list.List[@kernel.Term], x26 : @kernel.Term) => qelift_conv_l(nfn_conv, afn_conv, qfn_conv, x25, x26)
  let qelim = (x30 : @kernel.Term, x31 : @list.List[@kernel.Term], x32 : @kernel.Term) => qelim_l(nfn_conv, afn_conv, qfn_conv, x30, x31, x32)
  let vars = x25
  let fm = x26
  if ((fm == t_tm()) || (fm == f_tm())) {
    @kernel.refl(fm)
  } else {
    if @basics.is_neg(fm) {
      let thm1 = qelift_conv(vars, @basics.dest_neg(fm))
      @kernel.mk_comb_rule(@kernel.refl(not_tm()), thm1)
    } else {
      if (@basics.is_conj(fm) || (@basics.is_disj(fm) || (@basics.is_imp(fm) || @bool.is_iff(fm)))) {
        let (op, p, q) = @rqe_lib.get_binop(fm)
        let thm1_1 = qelift_conv(vars, p)
        let thm2 = qelift_conv(vars, q)
        @kernel.mk_comb_rule(@kernel.mk_comb_rule(@kernel.refl(op), thm1_1), thm2)
      } else {
        if @basics.is_forall(fm) {
          let (x, p_1) = @basics.dest_forall(fm)
          let nex_thm = @equal.beta_rule(@bool.ispec(@kernel.mk_abs(x, p_1), forall_thm()))
          let nex_thm_p = @equal.conv_rule(@equal.land_conv(@equal.rand_conv(@equal.alpha_conv(x))), nex_thm)
          let nex_thm_p_p = @equal.conv_rule(@equal.rand_conv(@equal.rand_conv(@equal.rand_conv(@equal.alpha_conv(x)))), nex_thm_p)
          let elim_thm = qelift_conv(vars, @bool.mk_exists(x, @bool.mk_neg(p_1)))
          @kernel.trans(nex_thm_p_p, @kernel.mk_comb_rule(@kernel.refl(not_tm()), elim_thm))
        } else {
          if @basics.is_exists(fm) {
            let (x_1, p_2) = @basics.dest_exists(fm)
            let thm1_2 = qelift_conv(vars.prepend(x_1), p_2)
            let thm1a = @drule.mk_exists_rule(x_1, thm1_2)
            let thm1b = @simp.pure_rewrite_rule(@list.List([or_assoc()]))(thm1a)
            let thm2_1 = nfn_conv(@equal.rhs(@kernel.concl(thm1_2)))
            let thm2a = @drule.mk_exists_rule(x_1, thm2_1)
            let thm2b = @simp.pure_rewrite_rule(@list.List([or_assoc()]))(thm2a)
            let djs = @basics.disjuncts(@equal.rhs(@kernel.concl(thm2_1)))
            let djthms = @lib.map((x27 : @kernel.Term) => qelim(x_1, vars, x27), djs)
            let thm3 = @lib.end_itlist(fn(x28 : @kernel.Thm, x29 : @kernel.Thm) -> @kernel.Thm raise {
              let thm1_3 = x28
              let thm2_2 = x29
              @kernel.mk_comb_rule(@kernel.mk_comb_rule(@kernel.refl(or_tm()), thm1_3), thm2_2)
            }, djthms)
            let split_ex_thm = @equal.gsym(or_exists_conv(@equal.lhs(@kernel.concl(thm3))))
            let thm3a = @kernel.trans(split_ex_thm, thm3)
            @kernel.trans(@kernel.trans(thm1b, thm2b), thm3a)
          } else {
            afn_conv(vars)(fm)
          }
        }
      }
    }
  }
}

///|
fn qelim_l(_ : (@kernel.Term) -> @kernel.Thm raise, _ : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise, qfn_conv : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise, x30 : @kernel.Term, x31 : @list.List[@kernel.Term], x32 : @kernel.Term) -> @kernel.Thm raise {
  let x_2 = x30
  let vars_1 = x31
  let p_3 = x32
  let cjs = @basics.conjuncts(p_3)
  let (ycjs, ncjs) = @lib.partition(fn(x36 : @kernel.Term) -> Bool raise {
    (fn(x34 : @list.List[@kernel.Term]) -> Bool raise {
      ((x33 : @list.List[@kernel.Term]) => @lib.mem(x_2, x33))(x34)
    })((fn(x35 : @kernel.Term) -> @list.List[@kernel.Term] raise {
      @kernel.frees(x35)
    })(x36))
  }, cjs)
  if @list.List::is_empty(ycjs) {
    triv_exists_conv(@bool.mk_exists(x_2, p_3))
  } else {
    if @list.List::is_empty(ncjs) {
      let t37 = @bool.mk_exists(x_2, p_3)
      qfn_conv(vars_1)(t37)
    } else {
      let t38 = @bool.list_mk_conj(ycjs)
      let t39 = @bool.mk_conj(@bool.list_mk_conj(ncjs), t38)
      let th1 = aci_conj(p_3)(t39)
      let t40 = @drule.mk_exists_rule(x_2, th1)
      let th2 = @equal.conv_rule(@equal.rand_conv(push_exists_conv), t40)
      let (t1, t2) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th2)))
      @kernel.trans(th2, @equal.ap_term(t1, qfn_conv(vars_1)(t2)))
    }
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
}
