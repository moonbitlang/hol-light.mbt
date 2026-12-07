// Translated from upstream Rqe/signs.ml; edit this file directly.

///|
/// `xterm_lt`
pub fn xterm_lt(x1 : @kernel.Term, x2 : @kernel.Term) -> Bool raise {
  let t1 = x1
  let t2 = x2
  try {
    let (n1, _) = @kernel.dest_var(t1)
    let (n2, _) = @kernel.dest_var(t2)
    let i1 = @lib.string_sub(n1, 2, @lib.int64_to_int((Int::to_int64(@lib.string_length(n1)) - 2L)))
    let i2 = @lib.string_sub(n2, 2, @lib.int64_to_int((Int::to_int64(@lib.string_length(n2)) - 2L)))
    let x1_1 = @lib.int64_of_string(i1)
    let x2_1 = @lib.int64_of_string(i2)
    (x1_1 < x2_1)
  } catch {
    _ => raise Failure("xterm_lt: not an xvar?")
  }
}

///|
/// FINDSIGN
fn step_1() -> Unit raise {
  let p_tm = @term_syntax.parse_term("(p : Real)")
  let c_tm = @term_syntax.parse_term("(c : Real)")
  let t5 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @realax.thm("REAL_MUL_LID")]))
  let t6 = @tactics.then_tac(@tactics.disch_then(fn(x3 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x3
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th))
  }), t5)
  let fth = @tactics.prove(@term_syntax.parse_term("(r : (Real, Real) -> Bool)((a : Real) * ((b : Real) * (p : Real)), real_of_num(0)) → a * b == real_of_num(1) → r(p, real_of_num(0))"), t6)
  fn findsign_1(x7 : @list.List[@kernel.Term], x8 : @list.List[@kernel.Thm], x9 : @kernel.Term) -> @kernel.Thm raise {
    let vars = x7
    let sgns = x8
    let p = x9
    try {
      try {
        @poly_ext.sign_const(p)
      } catch {
        Failure(_) => {
          let mth = @poly_ext.monic_conv(vars)(p)
          let p_p = @kernel.rand(@kernel.concl(mth))
          let pth = @lib.find(fn(x10 : @kernel.Thm) -> Bool raise {
            let th_1 = x10
            (@equal.lhand(@kernel.concl(th_1)) == p_p)
          }, sgns)
          let c = @equal.lhand(@equal.lhand(@kernel.concl(mth)))
          let t11 = @calc_int.rat_of_term(c)
          let c_p = @calc_int.term_of_rat(@num.div_num(@num.num_of_int64(1L), t11))
          let sth = @poly_ext.sign_const(c_p)
          let rel_c = @lib.funpow(2, @kernel.rator, @kernel.concl(sth))
          let rel_p = @lib.funpow(2, @kernel.rator, @kernel.concl(pth))
          let th1 = if (rel_p == @rqe_real.req()) {
            if (rel_c == @rqe_real.rgt()) {
              @signs_thms.thm("pth_0g")
            } else {
              @signs_thms.thm("pth_0l")
            }
          } else {
            if (rel_p == @rqe_real.rgt()) {
              if (rel_c == @rqe_real.rgt()) {
                @signs_thms.thm("pth_gg")
              } else {
                @signs_thms.thm("pth_gl")
              }
            } else {
              if (rel_p == @rqe_real.rlt()) {
                if (rel_c == @rqe_real.rgt()) {
                  @signs_thms.thm("pth_lg")
                } else {
                  @signs_thms.thm("pth_ll")
                }
              } else {
                if (rel_p == @rqe_real.rneq()) {
                  if (rel_c == @rqe_real.rgt()) {
                    @signs_thms.thm("pth_nzg")
                  } else {
                    @signs_thms.thm("pth_nzl")
                  }
                } else {
                  raise Failure("FINDSIGN")
                }
              }
            }
          }
          let th2 = @bool.mp(@bool.mp(@kernel.inst_rule(@list.List([(p_p, p_tm), (c_p, c_tm)]), th1), pth), sth)
          let t14 = @kernel.concl(th2)
          let t12 = @equal.sym(mth)
          let th3 = @kernel.eq_mp(@equal.land_conv(@equal.rand_conv(fn(_ : @kernel.Term) -> @kernel.Thm {
            t12
          }))(t14), th2)
          let th4 = @drule.match_mp(fth)(th3)
          @bool.mp(th4, @bool.eqt_elim(@calc_rat.real_rat_reduce_conv(@equal.lhand(@kernel.concl(th4)))))
        }
        e => raise e
      }
    } catch {
      Failure(_) => raise Failure("FINDSIGN")
      e => raise e
    }
  }
  findsign_c.set(fn(x15 : @list.List[@kernel.Term]) -> ((@list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise) {
    fn(x16 : @list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) {
      fn(x17 : @kernel.Term) -> @kernel.Thm raise {
        findsign_1(x15, x16, x17)
      }
    }
  })
}

///|
let findsign_c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("FINDSIGN")

///|
/// `FINDSIGN`
pub fn findsign(x : @list.List[@kernel.Term]) -> ((@list.List[@kernel.Thm]) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (findsign_c.get())(x)
}

///|
/// `ASSERTSIGN`
pub fn assertsign(x18 : @list.List[@kernel.Term], x19 : @list.List[@kernel.Thm], x20 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let vars = x18
  let sgns = x19
  let sgn_thm = x20
  let (op, l, _) = @rqe_lib.get_binop(@kernel.concl(sgn_thm))
  let p_thm = @poly_ext.monic_conv(vars)(l)
  let (_, pl, pr) = @rqe_lib.get_binop(@kernel.concl(p_thm))
  let (c, _) = @basics.dest_binop(@rqe_real.rm(), pl)
  let c_thm = @poly_ext.sign_const(c)
  let (c_op, _, _) = @rqe_lib.get_binop(@kernel.concl(c_thm))
  let sgn_thm_p = if ((c_op == @rqe_real.rlt()) && (op == @rqe_real.rlt())) {
    @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem01"), c_thm, sgn_thm, p_thm]))
  } else {
    if ((c_op == @rqe_real.rgt()) && (op == @rqe_real.rlt())) {
      @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem02"), c_thm, sgn_thm, p_thm]))
    } else {
      if ((c_op == @rqe_real.rlt()) && (op == @rqe_real.rgt())) {
        @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem03"), c_thm, sgn_thm, p_thm]))
      } else {
        if ((c_op == @rqe_real.rgt()) && (op == @rqe_real.rgt())) {
          @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem04"), c_thm, sgn_thm, p_thm]))
        } else {
          if ((c_op == @rqe_real.rlt()) && (op == @rqe_real.req())) {
            @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem05"), c_thm, sgn_thm, p_thm]))
          } else {
            if ((c_op == @rqe_real.rgt()) && (op == @rqe_real.req())) {
              @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem06"), c_thm, sgn_thm, p_thm]))
            } else {
              if ((c_op == @rqe_real.rlt()) && (op == @rqe_real.rneq())) {
                @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem07"), c_thm, sgn_thm, p_thm]))
              } else {
                if ((c_op == @rqe_real.rgt()) && (op == @rqe_real.rneq())) {
                  @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem08"), c_thm, sgn_thm, p_thm]))
                } else {
                  raise Failure("ASSERTSIGN : 0")
                }
              }
            }
          }
        }
      }
    }
  }
  try {
    let sgn_thm_p_p = @lib.find(fn(x21 : @kernel.Thm) -> Bool raise {
      let th = x21
      (@equal.lhand(@kernel.concl(th)) == pr)
    }, sgns)
    let (op1, _, _) = @rqe_lib.get_binop(@kernel.concl(sgn_thm_p))
    let (op2, _, _) = @rqe_lib.get_binop(@kernel.concl(sgn_thm_p_p))
    let t22 = @kernel.concl(sgn_thm_p_p)
    if (@kernel.concl(sgn_thm_p) == t22) {
      sgns
    } else {
      if ((op2 == @rqe_real.rneq()) && ((op1 == @rqe_real.rlt()) || (op1 == @rqe_real.rgt()))) {
        (@lib.remove(fn(x23 : @kernel.Thm) -> Bool {
          (sgn_thm_p_p == x23)
        }, sgns).1).prepend(sgn_thm_p)
      } else {
        raise Failure("ASSERTSIGN : 1")
      }
    }
  } catch {
    Failure("find") => sgns.prepend(sgn_thm_p)
    e => raise e
  }
}

///|
/// `SPLIT_ZERO`
pub fn[TA] split_zero(x24 : @list.List[@kernel.Term], x25 : @list.List[@kernel.Thm], x26 : @kernel.Term, x27 : (@list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise, x28 : (@list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise, x29 : TA) -> @kernel.Thm raise {
  let vars = x24
  let sgns = x25
  let p = x26
  let cont_z = x27
  let cont_n = x28
  let ex_thms = x29
  try {
    let sgn_thm = findsign(vars)(sgns)(p)
    let (op, _, _) = @rqe_lib.get_binop(@kernel.concl(sgn_thm))
    (if (op == @rqe_real.req()) {
      cont_z
    } else {
      cont_n
    })(sgns)(ex_thms)
  } catch {
    Failure("FINDSIGN") => {
      let eq_tm = @basics.mk_eq(p, @rqe_real.rzero())
      let neq_tm = @basic.mk_neq(p, @rqe_real.rzero())
      let or_thm = @bool.ispec(p, @signs_thms.thm("signs_lem002"))
      let z_thm = cont_z(assertsign(vars, sgns, @kernel.assume_rule(eq_tm)))(ex_thms)
      let z_thm_p = @bool.disch(eq_tm, z_thm)
      let nz_thm = cont_n(assertsign(vars, sgns, @kernel.assume_rule(neq_tm)))(ex_thms)
      let nz_thm_p = @bool.disch(neq_tm, nz_thm)
      let ret = @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem003"), or_thm, z_thm_p, nz_thm_p]))
      let (ldj, rdj) = @basics.dest_disj(@kernel.concl(ret))
      let (lcj, rcj) = @basics.dest_conj(ldj)
      let (a, _) = @basics.dest_binop(@rqe_real.req(), lcj)
      let (p_1, p1) = @basic.dest_beq(rcj)
      let (_, rcj_1) = @basics.dest_conj(rdj)
      let p2 = @equal.rhs(rcj_1)
      let pull_thm = @bool.ispecl(@list.List([a, p_1, p1, p2]), @signs_thms.thm("PULL_CASES_THM"))
      let ret_p = @rqe_tactics_ext.match_eq_mp(pull_thm, ret)
      ret_p
    }
    e => raise e
  }
}

///|
/// `SPLIT_SIGN`
pub fn[TA] split_sign(x30 : @list.List[@kernel.Term], x31 : @list.List[@kernel.Thm], x32 : @kernel.Term, x33 : (@list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise, x34 : (@list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise, x35 : TA) -> @kernel.Thm raise {
  let vars = x30
  let sgns = x31
  let p = x32
  let cont_p = x33
  let cont_n = x34
  let ex_thms = x35
  let sgn_thm = try {
    findsign(vars)(sgns)(p)
  } catch {
    Failure("FINDSIGN") => raise Failure("SPLIT_SIGN: no sign -- should have sign assumption by now")
    e => raise e
  }
  let gt_tm = @basics.mk_binop(@rqe_real.rgt(), p, @rqe_real.rzero())
  let lt_tm = @basics.mk_binop(@rqe_real.rlt(), p, @rqe_real.rzero())
  let (op, _, _) = @rqe_lib.get_binop(@kernel.concl(sgn_thm))
  if (op == @rqe_real.rgt()) {
    cont_p(sgns)(ex_thms)
  } else {
    if (op == @rqe_real.rlt()) {
      cont_n(sgns)(ex_thms)
    } else {
      if (op == @rqe_real.req()) {
        raise Failure("SPLIT_SIGN: lead coef is 0")
      } else {
        if (op == @rqe_real.rneq()) {
          let or_thm = @drule.match_mp(@signs_thms.thm("signs_lem0002"))(sgn_thm)
          let lt_sgns = assertsign(vars, sgns, @kernel.assume_rule(lt_tm))
          let lt_thm = cont_n(lt_sgns)(ex_thms)
          let lt_thm_p = @bool.disch(lt_tm, lt_thm)
          let gt_sgns = assertsign(vars, sgns, @kernel.assume_rule(gt_tm))
          let gt_thm = cont_p(gt_sgns)(ex_thms)
          let gt_thm_p = @bool.disch(gt_tm, gt_thm)
          let ret = @rqe_tactics_ext.match_mpl(@list.List([@signs_thms.thm("signs_lem0003"), or_thm, gt_thm_p, lt_thm_p]))
          let (ldj, rdj) = @basics.dest_disj(@kernel.concl(ret))
          let (lcj, rcj) = @basics.dest_conj(ldj)
          let (a, _) = @basics.dest_binop(@rqe_real.rgt(), lcj)
          let (p_1, p1) = @basic.dest_beq(rcj)
          let (_, rcj_1) = @basics.dest_conj(rdj)
          let p2 = @equal.rhs(rcj_1)
          let pull_thm = @bool.ispecl(@list.List([a, p_1, p1, p2]), @signs_thms.thm("PULL_CASES_THM_NZ"))
          let ret_p = @rqe_tactics_ext.match_eq_mp(@drule.match_mp(pull_thm)(sgn_thm), ret)
          ret_p
        } else {
          raise Failure("SPLIT_SIGN: unknown op")
        }
      }
    }
  }
}

///|
fn load_steps() -> Unit raise {
  step_1()
}
