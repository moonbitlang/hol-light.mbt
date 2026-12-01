// Translated from upstream Rqe/simplify.ml; edit this file directly.

///|
/// PSIMPLIFY1_CONV
fn step_1() -> Unit raise {
  let nt = @term_syntax.parse_term("!true")
  let t = @term_syntax.parse_term("true")
  let f = @term_syntax.parse_term("false")
  let nf = @term_syntax.parse_term("!false")
  psimplify1_conv_c.set(fn(x1 : @kernel.Term) -> @kernel.Thm raise {
    let fm = x1
    try {
      let fm_p = if (fm == nt) {
        f
      } else {
        if (fm == nf) {
          t
        } else {
          if @basics.is_conj(fm) {
            let (l, r) = @basics.dest_conj(fm)
            if ((l == f) || (r == f)) {
              f
            } else {
              if (l == t) {
                r
              } else {
                if (r == t) {
                  l
                } else {
                  fm
                }
              }
            }
          } else {
            if @basics.is_disj(fm) {
              let (l_1, r_1) = @basics.dest_disj(fm)
              if ((l_1 == t) || (r_1 == t)) {
                t
              } else {
                if (l_1 == f) {
                  r_1
                } else {
                  if (r_1 == f) {
                    l_1
                  } else {
                    fm
                  }
                }
              }
            } else {
              if @basics.is_imp(fm) {
                let (l_2, r_2) = @basics.dest_imp(fm)
                if (l_2 == f) {
                  t
                } else {
                  if (r_2 == t) {
                    t
                  } else {
                    if (l_2 == t) {
                      r_2
                    } else {
                      if (r_2 == f) {
                        @bool.mk_neg(l_2)
                      } else {
                        fm
                      }
                    }
                  }
                }
              } else {
                if @bool.is_iff(fm) {
                  let (l_3, r_3) = @basic.dest_beq(fm)
                  if (l_3 == f) {
                    @bool.mk_neg(r_3)
                  } else {
                    if (l_3 == t) {
                      r_3
                    } else {
                      if (r_3 == t) {
                        l_3
                      } else {
                        if (r_3 == f) {
                          @bool.mk_neg(l_3)
                        } else {
                          fm
                        }
                      }
                    }
                  }
                } else {
                  raise Failure("PSIMPLIFY: 0")
                }
              }
            }
          }
        }
      }
      let fm_p_p = @basics.mk_eq(fm, fm_p)
      @tactics.prove(fm_p_p, @simp.rewrite_tac(@list.List([])))
    } catch {
      _ => @kernel.refl(fm)
    }
  })
}

///|
let psimplify1_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("PSIMPLIFY1_CONV")

///|
/// `PSIMPLIFY1_CONV`
pub fn psimplify1_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (psimplify1_conv_c.get())(x)
}

///|
/// `SIMPLIFY1_CONV`
pub fn simplify1_conv(x2 : @kernel.Term) -> @kernel.Thm raise {
  let fm = x2
  if (@basics.is_forall(fm) || @basics.is_exists(fm)) {
    let (x, p) = @basics.dest_forall(fm)
    if @lib.mem(x, @kernel.frees(p)) {
      @kernel.refl(fm)
    } else {
      let t3 = @simp.rewrite_tac(@list.List([]))
      @tactics.prove(@basics.mk_eq(fm, p), t3)
    }
  } else {
    psimplify1_conv(fm)
  }
}

///|
let simplify_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("SIMPLIFY_CONV")

///|
/// `SIMPLIFY_CONV`
pub fn simplify_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (simplify_conv_c.get())(x)
}

///|
/// SIMPLIFY_CONV
fn step_2() -> Unit raise {
  let not_tm = @term_syntax.parse_term("op_tilde")
  let ex_tm = @term_syntax.parse_term("(op_q : ((_) -> Bool) -> Bool)")
  fn simplify_conv_rec(x4 : @kernel.Term) -> @kernel.Thm raise {
    let fm = x4
    if @basics.is_neg(fm) {
      let thm1 = simplify_conv_rec(@basics.dest_neg(fm))
      let thm2 = @equal.ap_term(not_tm, thm1)
      let (_, r) = @kernel.dest_eq(@kernel.concl(thm2))
      let thm3 = simplify1_conv(r)
      @kernel.trans(thm2, thm3)
    } else {
      if (@basics.is_conj(fm) || (@basics.is_disj(fm) || (@basics.is_imp(fm) || @bool.is_iff(fm)))) {
        let (op, l_1, r_1) = @rqe_lib.get_binop(fm)
        let l_thm = simplify_conv_rec(l_1)
        let r_thm = simplify_conv_rec(r_1)
        let a_thm = @lib.curry(fn(x5 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
          @kernel.mk_comb_rule(x5.0, x5.1)
        }, @equal.ap_term(op, l_thm), r_thm)
        let (_, ar) = @kernel.dest_eq(@kernel.concl(a_thm))
        let thm = simplify1_conv(ar)
        @kernel.trans(a_thm, thm)
      } else {
        if (@basics.is_forall(fm) || @basics.is_exists(fm)) {
          let (x, bod) = @rqe_lib.dest_quant(fm)
          let bod_thm = simplify_conv_rec(bod)
          let lam_thm = @kernel.abs_rule(x, bod_thm)
          let q_thm = @equal.ap_term(ex_tm, lam_thm)
          let (_, r_2) = @kernel.dest_eq(@kernel.concl(q_thm))
          let thm_1 = simplify1_conv(r_2)
          @kernel.trans(q_thm, thm_1)
        } else {
          @kernel.refl(fm)
        }
      }
    }
  }
  let simplify_conv = simplify_conv_rec
  simplify_conv_c.set(simplify_conv)
}

///|
/// `REAL_LEAF_CONV`
pub fn real_leaf_conv(x6 : @kernel.Term) -> @kernel.Thm raise {
  let fm = x6
  let (op, _, _) = @rqe_lib.get_binop(fm)
  if (op == @rqe_real.rlt()) {
    @calc_rat.real_rat_lt_conv(fm)
  } else {
    if (op == @rqe_real.rgt()) {
      @calc_rat.real_rat_gt_conv(fm)
    } else {
      if (op == @rqe_real.rle()) {
        @calc_rat.real_rat_le_conv(fm)
      } else {
        if (op == @rqe_real.rge()) {
          @calc_rat.real_rat_ge_conv(fm)
        } else {
          if (op == @rqe_real.req()) {
            @calc_rat.real_rat_eq_conv(fm)
          } else {
            raise Failure("REAL_LEAF_CONV")
          }
        }
      }
    }
  }
}

///|
/// EVALC_CONV
fn step_3() -> Unit raise {
  evalc_conv_c.set(@equal.depth_conv(real_leaf_conv))
}

///|
let evalc_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("EVALC_CONV")

///|
/// `EVALC_CONV`
pub fn evalc_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (evalc_conv_c.get())(x)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
}
