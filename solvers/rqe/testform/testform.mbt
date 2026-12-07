// Translated from upstream Rqe/testform.ml; edit this file directly.

///|
/// `TESTFORM`
pub fn testform_v1(x1 : @kernel.Term, x2 : @kernel.Thm, x3 : @kernel.Thm, x4 : @kernel.Term) -> @kernel.Thm raise {
  let var_ = x1
  let interpsigns_thm = x2
  let set_thm = x3
  let fm = x4
  let (polys, set, signs) = @defs.dest_interpsigns(interpsigns_thm)
  let polys_p = @basics.dest_list(polys)
  let signs_p = @basics.dest_list(signs)
  if (fm == @lift_qelim.t_tm()) {
    @equal.beta_rule(@bool.ispecl(@list.List([set]), @testform_thms.thm("t_thm")))
  } else {
    if (fm == @lift_qelim.f_tm()) {
      @equal.beta_rule(@bool.ispecl(@list.List([set]), @testform_thms.thm("f_thm")))
    } else {
      if @basics.is_neg(fm) {
        let lam = @kernel.mk_abs(var_, @basics.dest_neg(fm))
        let thm = testform_v1(var_, interpsigns_thm, set_thm, @basics.dest_neg(fm))
        if @basic.is_pos(@kernel.concl(thm)) {
          @drule.match_mp(@equal.beta_rule(@bool.ispecl(@list.List([lam, set]), @testform_thms.thm("neg_thm_p"))))(thm)
        } else {
          if @basics.is_neg(@kernel.concl(thm)) {
            @drule.match_mp(@equal.beta_rule(@bool.ispecl(@list.List([lam, set]), @testform_thms.thm("neg_thm_n"))))(thm)
          } else {
            raise Failure("error")
          }
        }
      } else {
        if @basics.is_conj(fm) {
          let (a, b) = @basics.dest_conj(fm)
          let t5 = @kernel.mk_abs(var_, b)
          let (a_p, b_p) = (@kernel.mk_abs(var_, a), t5)
          let thma = testform_v1(var_, interpsigns_thm, set_thm, a)
          let thmb = testform_v1(var_, interpsigns_thm, set_thm, b)
          if (@basics.is_neg(@kernel.concl(thma)) && @basics.is_neg(@kernel.concl(thmb))) {
            @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p, b_p, set]), @testform_thms.thm("and_thm_nn"))), set_thm, thma, thmb]))
          } else {
            if (@basics.is_neg(@kernel.concl(thma)) && @basic.is_pos(@kernel.concl(thmb))) {
              @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p, b_p, set]), @testform_thms.thm("and_thm_np"))), set_thm, thma, thmb]))
            } else {
              if (@basic.is_pos(@kernel.concl(thma)) && @basics.is_neg(@kernel.concl(thmb))) {
                @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p, b_p, set]), @testform_thms.thm("and_thm_pn"))), set_thm, thma, thmb]))
              } else {
                if (@basic.is_pos(@kernel.concl(thma)) && @basic.is_pos(@kernel.concl(thmb))) {
                  @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p, b_p, set]), @testform_thms.thm("and_thm_pp"))), set_thm, thma, thmb]))
                } else {
                  raise Failure("error")
                }
              }
            }
          }
        } else {
          if @basics.is_disj(fm) {
            let (a_1, b_1) = @basics.dest_disj(fm)
            let t6 = @kernel.mk_abs(var_, b_1)
            let (a_p_1, b_p_1) = (@kernel.mk_abs(var_, a_1), t6)
            let thma_1 = testform_v1(var_, interpsigns_thm, set_thm, a_1)
            let thmb_1 = testform_v1(var_, interpsigns_thm, set_thm, b_1)
            if (@basics.is_neg(@kernel.concl(thma_1)) && @basics.is_neg(@kernel.concl(thmb_1))) {
              @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_1, b_p_1, set]), @testform_thms.thm("or_thm_nn"))), set_thm, thma_1, thmb_1]))
            } else {
              if @basic.is_pos(@kernel.concl(thma_1)) {
                @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_1, b_p_1, set]), @testform_thms.thm("or_thm_p"))), set_thm, thma_1]))
              } else {
                if @basic.is_pos(@kernel.concl(thmb_1)) {
                  @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_1, b_p_1, set]), @testform_thms.thm("or_thm_q"))), set_thm, thmb_1]))
                } else {
                  raise Failure("error")
                }
              }
            }
          } else {
            if @basics.is_imp(fm) {
              let (a_2, b_2) = @basics.dest_imp(fm)
              let t7 = @kernel.mk_abs(var_, b_2)
              let (a_p_2, b_p_2) = (@kernel.mk_abs(var_, a_2), t7)
              let thma_2 = testform_v1(var_, interpsigns_thm, set_thm, a_2)
              let thmb_2 = testform_v1(var_, interpsigns_thm, set_thm, b_2)
              if @basics.is_neg(@kernel.concl(thma_2)) {
                @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_2, b_p_2, set]), @testform_thms.thm("imp_thm_n"))), set_thm, thma_2]))
              } else {
                if (@basic.is_pos(@kernel.concl(thma_2)) && @basics.is_neg(@kernel.concl(thmb_2))) {
                  @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_2, b_p_2, set]), @testform_thms.thm("imp_thm_pn"))), set_thm, thma_2, thmb_2]))
                } else {
                  if (@basic.is_pos(@kernel.concl(thma_2)) && @basic.is_pos(@kernel.concl(thmb_2))) {
                    @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_2, b_p_2, set]), @testform_thms.thm("imp_thm_pp"))), set_thm, thmb_2]))
                  } else {
                    raise Failure("error")
                  }
                }
              }
            } else {
              if @bool.is_iff(fm) {
                let (a_3, b_3) = @kernel.dest_eq(fm)
                let t8 = @kernel.mk_abs(var_, b_3)
                let (a_p_3, b_p_3) = (@kernel.mk_abs(var_, a_3), t8)
                let thma_3 = testform_v1(var_, interpsigns_thm, set_thm, a_3)
                let thmb_3 = testform_v1(var_, interpsigns_thm, set_thm, b_3)
                if (@basics.is_neg(@kernel.concl(thma_3)) && @basics.is_neg(@kernel.concl(thmb_3))) {
                  @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_3, b_p_3, set]), @testform_thms.thm("iff_thm_nn"))), set_thm, thma_3, thmb_3]))
                } else {
                  if (@basics.is_neg(@kernel.concl(thma_3)) && @basic.is_pos(@kernel.concl(thmb_3))) {
                    @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_3, b_p_3, set]), @testform_thms.thm("iff_thm_np"))), set_thm, thma_3, thmb_3]))
                  } else {
                    if (@basic.is_pos(@kernel.concl(thma_3)) && @basics.is_neg(@kernel.concl(thmb_3))) {
                      @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_3, b_p_3, set]), @testform_thms.thm("iff_thm_pn"))), set_thm, thma_3, thmb_3]))
                    } else {
                      if (@basic.is_pos(@kernel.concl(thma_3)) && @basic.is_pos(@kernel.concl(thmb_3))) {
                        @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([a_p_3, b_p_3, set]), @testform_thms.thm("iff_thm_pp"))), set_thm, thma_3, thmb_3]))
                      } else {
                        raise Failure("error")
                      }
                    }
                  }
                }
              } else {
                let (op, p, _) = @rqe_lib.get_binop(fm)
                let lam_1 = @kernel.mk_abs(var_, p)
                let ind = try {
                  Int::to_int64(@lib.index(lam_1, polys_p))
                } catch {
                  Failure("index") => raise Failure("TESTFORM: Poly not present in list")
                  e => raise e
                }
                let _ = @rqe_lib.ith(ind, signs_p)
                let thm_1 = @rqe_lib.ith(ind, @defs.interpsigns_thms(interpsigns_thm))
                let (thm_op, _, _) = @rqe_lib.get_binop(@basics.dest_imp(@basics.dest_forall(@kernel.concl(thm_1)).1).1)
                if (op == @rqe_real.req()) {
                  if (thm_op == @rqe_real.req()) {
                    thm_1
                  } else {
                    if (thm_op == @rqe_real.rlt()) {
                      @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("lt_eq_thm"))), thm_1]))
                    } else {
                      if (thm_op == @rqe_real.rgt()) {
                        @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("gt_eq_thm"))), thm_1]))
                      } else {
                        raise Failure("error")
                      }
                    }
                  }
                } else {
                  if (op == @rqe_real.rlt()) {
                    if (thm_op == @rqe_real.rlt()) {
                      thm_1
                    } else {
                      if (thm_op == @rqe_real.req()) {
                        @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("eq_lt_thm"))), thm_1]))
                      } else {
                        if (thm_op == @rqe_real.rgt()) {
                          @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("gt_lt_thm"))), thm_1]))
                        } else {
                          raise Failure("error")
                        }
                      }
                    }
                  } else {
                    if (op == @rqe_real.rgt()) {
                      if (thm_op == @rqe_real.rgt()) {
                        thm_1
                      } else {
                        if (thm_op == @rqe_real.req()) {
                          @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("eq_gt_thm"))), thm_1]))
                        } else {
                          if (thm_op == @rqe_real.rlt()) {
                            @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("lt_gt_thm"))), thm_1]))
                          } else {
                            raise Failure("error")
                          }
                        }
                      }
                    } else {
                      if (op == @rqe_real.rle()) {
                        if (thm_op == @rqe_real.rlt()) {
                          @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("lt_le_thm"))), thm_1]))
                        } else {
                          if (thm_op == @rqe_real.req()) {
                            @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("eq_le_thm"))), thm_1]))
                          } else {
                            if (thm_op == @rqe_real.rgt()) {
                              @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("gt_le_thm"))), thm_1]))
                            } else {
                              raise Failure("error")
                            }
                          }
                        }
                      } else {
                        if (op == @rqe_real.rge()) {
                          if (thm_op == @rqe_real.rlt()) {
                            @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("lt_ge_thm"))), thm_1]))
                          } else {
                            if (thm_op == @rqe_real.req()) {
                              @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("eq_ge_thm"))), thm_1]))
                            } else {
                              if (thm_op == @rqe_real.rgt()) {
                                @rqe_tactics_ext.match_mpl(@list.List([@equal.beta_rule(@bool.ispecl(@list.List([lam_1, set]), @testform_thms.thm("gt_ge_thm"))), thm_1]))
                              } else {
                                raise Failure("error")
                              }
                            }
                          }
                        } else {
                          raise Failure("error")
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

///|
/// `TESTFORM`
pub fn testform(x9 : @kernel.Term, x10 : @kernel.Thm, x11 : @kernel.Thm, x12 : @kernel.Term) -> @kernel.Thm raise {
  let var_ = x9
  let interpsigns_thm = x10
  let set_thm = x11
  let fm = x12
  let start_time = {
    (@lib.cpu_time.val)()
  }
  let res = testform_v1(var_, interpsigns_thm, set_thm, fm)
  @rqe_lib.op_plus_dot_eq(@timers.testform_timer(), (({
    (@lib.cpu_time.val)()
  }) - start_time))
  res
}

///|
let tvar_c : @lib.Cell[Ref[@kernel.Term]] = @lib.Cell::new("tvar")

///|
/// `tvar`
pub fn tvar() -> Ref[@kernel.Term] {
  tvar_c.get()
}

///|
let tmat_c : @lib.Cell[Ref[@kernel.Thm]] = @lib.Cell::new("tmat")

///|
/// `tmat`
pub fn tmat() -> Ref[@kernel.Thm] {
  tmat_c.get()
}

///|
let tfm_c : @lib.Cell[Ref[@kernel.Term]] = @lib.Cell::new("tfm")

///|
/// `tfm`
pub fn tfm() -> Ref[@kernel.Term] {
  tfm_c.get()
}

///|
/// tvar, tmat, tfm
fn step_1() -> Unit raise {
  let t13 = Ref::{ val: @term_syntax.parse_term("true") }
  let t14 = Ref::{ val: @bool.thm("TRUTH") }
  let (tvar, tmat, tfm) = (Ref::{ val: @term_syntax.parse_term("true") }, t14, t13)
  tvar_c.set(tvar)
  tmat_c.set(tmat)
  tfm_c.set(tfm)
}

///|
/// COMBINE_TESTFORMS
fn step_2() -> Unit raise {
  let lem1 = @class.taut(@term_syntax.parse_term("(true → (a : Bool)) == a"))
  let lem2 = @class.taut(@term_syntax.parse_term("(true && (x : Bool)) == x"))
  let _ = @term_syntax.parse_term("interpmat")
  combine_testforms_v1_c.set(fn(x15 : @kernel.Term) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) {
    let var_ = x15
    fn(x16 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let mat_thm = x16
      fn(x17 : @kernel.Term) -> @kernel.Thm raise {
        let fm = x17
        {
          tvar().val = var_
          ()
        }
        {
          tmat().val = mat_thm
          ()
        }
        {
          tfm().val = fm
          ()
        }
        let t18 = @equal.alpha_conv(var_)
        let mat_thm_p = @equal.conv_rule(@equal.rator_conv(@equal.rand_conv((x19 : @kernel.Term) => @lists.list_conv(t18, x19))), mat_thm)
        let (rol_thm, all2_thm) = @defs.interpmat_thms(mat_thm_p)
        let ord_thms = @rol.rol_nonempty_thms(rol_thm)
        let part_thm = @defs.partition_line_conv(@kernel.dest_comb(@kernel.concl(rol_thm)).1)
        let isigns_thms = @bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@lists.thm("ALL2"), part_thm]))(all2_thm))
        let ex_thms = @lib.map2(fn(x20 : @kernel.Thm, x21 : @kernel.Thm) -> @kernel.Thm raise {
          let x = x20
          let y = x21
          testform(var_, x, y, fm)
        }, isigns_thms, ord_thms)
        if @lib.exists(fn(x22 : @kernel.Thm) -> Bool {
          let x_1 = x22
          @basics.is_forall(@kernel.concl(x_1))
        }, ex_thms) {
          let witness_thm = @lib.find(fn(x23 : @kernel.Thm) -> Bool {
            let x_2 = x23
            @basics.is_forall(@kernel.concl(x_2))
          }, ex_thms)
          let i = try {
            Int::to_int64(@lib.index(witness_thm, ex_thms))
          } catch {
            _ => raise Failure("COMBINE_TESTFORMS: witness not present")
          }
          let ord_thm = @rqe_lib.ith(i, ord_thms)
          let (_, bod) = @basics.dest_exists(@kernel.concl(ord_thm))
          if (bod == @lift_qelim.t_tm()) {
            let thm1 = @bool.ispec(var_, witness_thm)
            let thm2 = @simp.pure_rewrite_rule(@list.List([lem1]))(thm1)
            let exists_thm = @bool.exists_rule(@bool.mk_exists(var_, @kernel.concl(thm2)), var_, thm2)
            @bool.eqt_intro(exists_thm)
          } else {
            let nv = @defs.new_var(@rqe_real.real_ty())
            let ord_thm_p = @equal.conv_rule(@equal.rand_conv(@equal.alpha_conv(nv)), ord_thm)
            let (y_1, bod_1) = @basics.dest_exists(@kernel.concl(ord_thm_p))
            let ass_thm = @kernel.assume_rule(bod_1)
            let thm = @drule.match_mp(witness_thm)(ass_thm)
            let exists_thm_1 = @bool.exists_rule(@bool.mk_exists(y_1, @kernel.concl(thm)), y_1, thm)
            let ret = @bool.choose_rule(nv, ord_thm, exists_thm_1)
            @bool.eqt_intro(ret)
          }
        } else {
          if ((Int::to_int64(@lib.length(ord_thms)) == 1L) && (@basics.dest_exists(@kernel.concl(@lib.hd(ord_thms))).1 == @lift_qelim.t_tm())) {
            let t24 = @bool.eqf_intro(@lib.hd(ex_thms))
            @simp.pure_rewrite_rule(@list.List([lem2]))(t24)
          } else {
            let ex_thms_p = @lib.map(@drule.match_mp(@testform_thms.thm("NOT_EXISTS_CONJ_THM")), ex_thms)
            let len = Int::to_int64(@lib.length(ex_thms_p))
            match @lib.chop_list(@lib.int64_to_int((len - 2L)), ex_thms_p) {
              (first, More(t1, tail=More(t2, tail=Empty))) => {
                let base = @rqe_tactics_ext.match_mpl(@list.List([@testform_thms.thm("testform_itlem"), t1, t2]))
                let ex_thm = @lib.itlist(fn(x25 : @kernel.Thm, x26 : @kernel.Thm) -> @kernel.Thm raise {
                  let x_4 = x25
                  let y_2 = x26
                  @rqe_tactics_ext.match_mpl(@list.List([@testform_thms.thm("testform_itlem"), x_4, y_2]))
                }, first, base)
                let cover_thm = @rol.rol_covers(rol_thm)
                let t27 = @bool.ispec(var_, cover_thm)
                let pre_thm = @drule.match_mp(ex_thm)(t27)
                let gen_thm = @bool.gen(var_, pre_thm)
                let ret_1 = @rqe_tactics_ext.match_eq_mp(@class.thm("FORALL_NOT_THM"), gen_thm)
                @bool.eqf_intro(ret_1)
              }
              _ => raise @lib.MatchFailure("tscript.ml:172")
            }
          }
        }
      }
    }
  })
}

///|
let combine_testforms_v1_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("COMBINE_TESTFORMS")

///|
/// `COMBINE_TESTFORMS`
pub fn combine_testforms_v1(x : @kernel.Term) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (combine_testforms_v1_c.get())(x)
}

///|
/// `COMBINE_TESTFORMS`
pub fn combine_testforms(x28 : @kernel.Term, x29 : @kernel.Thm, x30 : @kernel.Term) -> @kernel.Thm raise {
  let var_ = x28
  let mat_thm = x29
  let fm = x30
  let start_time = {
    (@lib.cpu_time.val)()
  }
  let res = combine_testforms_v1(var_)(mat_thm)(fm)
  @rqe_lib.op_plus_dot_eq(@timers.combine_testforms_timer(), (({
    (@lib.cpu_time.val)()
  }) - start_time))
  res
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
