// Translated from upstream Minisat/minisat_prove.ml; edit this file directly.

///|
/// sat_debugging
fn step_1() -> Unit raise {
  sat_debugging_c.set(Ref::{ val: false })
}

///|
let sat_debugging_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("sat_debugging")

///|
/// `sat_debugging`
pub fn sat_debugging() -> Ref[Bool] {
  sat_debugging_c.get()
}

///|
/// GCONJUNCTS
fn step_2() -> Unit raise {
  let t3 = @term_syntax.parse_term("(!((p : Bool) → (q : Bool)) → p) && (!(p → q) → !q) && (!(p || q) → !p) && (!(p || q) → !q) && (p && q → p) && (p && q → q) && (!!p → p)")
  gconjuncts_c.set(match (fn(x2 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
    ((x1 : @list.List[@kernel.Thm]) => @lib.map(@bool.undisch_all, x1))(@bool.conjuncts_rule(x2))
  })(@class.taut(t3)) {
    More(pth_ni1, tail=More(pth_ni2, tail=More(pth_no1, tail=More(pth_no2, tail=More(pth_an1, tail=More(pth_an2, tail=More(pth_nn, tail=Empty))))))) => {
      let p_tm = @kernel.concl(pth_an1)
      let q_tm = @kernel.concl(pth_an2)
      fn gconjuncts_1(x4 : @kernel.Thm, x5 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
        let th = x4
        let acc = x5
        match @kernel.concl(th) {
          @kernel.Term::Comb(@kernel.Term::Const("~", _), @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("==>", _), p), q)) => {
            let t6 = gconjuncts_1(@bool.prove_hyp(th, @kernel.inst_rule(@list.List([(p, p_tm), (q, q_tm)]), pth_ni2)), acc)
            gconjuncts_1(@bool.prove_hyp(th, @kernel.inst_rule(@list.List([(p, p_tm), (q, q_tm)]), pth_ni1)), t6)
          }
          @kernel.Term::Comb(@kernel.Term::Const("~", _), @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("\\/", _), p_1), q_1)) => {
            let t7 = gconjuncts_1(@bool.prove_hyp(th, @kernel.inst_rule(@list.List([(p_1, p_tm), (q_1, q_tm)]), pth_no2)), acc)
            gconjuncts_1(@bool.prove_hyp(th, @kernel.inst_rule(@list.List([(p_1, p_tm), (q_1, q_tm)]), pth_no1)), t7)
          }
          @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), p_2), q_2) => {
            let t8 = gconjuncts_1(@bool.prove_hyp(th, @kernel.inst_rule(@list.List([(p_2, p_tm), (q_2, q_tm)]), pth_an2)), acc)
            gconjuncts_1(@bool.prove_hyp(th, @kernel.inst_rule(@list.List([(p_2, p_tm), (q_2, q_tm)]), pth_an1)), t8)
          }
          @kernel.Term::Comb(@kernel.Term::Const("~", _), @kernel.Term::Comb(@kernel.Term::Const("~", _), p_3)) => gconjuncts_1(@bool.prove_hyp(th, @kernel.inst_rule(@list.List([(p_3, p_tm)]), pth_nn)), acc)
          _ => acc.prepend(th)
        }
      }
      fn(x9 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
        let th_1 = x9
        gconjuncts_1(th_1, @list.List([]))
      }
    }
    _ => raise @lib.MatchFailure("tscript.ml:30")
  })
}

///|
let gconjuncts_c : @lib.Cell[(@kernel.Thm) -> @list.List[@kernel.Thm] raise] = @lib.Cell::new("GCONJUNCTS")

///|
/// `GCONJUNCTS`
pub fn gconjuncts(x : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  (gconjuncts_c.get())(x)
}

///|
/// `propvar`
pub fn propvar(x10 : Int64) -> @kernel.Term raise {
  let i = x10
  @kernel.mk_var(("x" + Int64::to_string(i)), @kernel.bool_ty)
}

///|
/// `localdefs`
pub fn localdefs(x11 : @kernel.Term, x12 : (Int64, @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> ((Int64, @kernel.Term, @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) raise {
  let tm = x11
  let (n, defs, lfn) = x12
  if @basics.is_neg(tm) {
    let (n1, v1, defs1, lfn1) = localdefs(@kernel.rand(tm), (n, defs, lfn))
    let tm_p = @bool.mk_neg(v1)
    try {
      (n1, @lib.apply(defs1, tm_p), defs1, lfn1)
    } catch {
      Failure(_) => {
        let n2 = (n1 + 1L)
        let v2 = propvar(n2)
        let t13 = @lib.update(v2, tm, lfn1)
        (n2, v2, @lib.update(tm_p, v2, defs1), t13)
      }
      e => raise e
    }
  } else {
    if (@basics.is_conj(tm) || (@basics.is_disj(tm) || (@basics.is_imp(tm) || @bool.is_iff(tm)))) {
      let (n1_1, v1_1, defs1_1, lfn1_1) = localdefs(@equal.lhand(tm), (n, defs, lfn))
      let (n2_1, v2_1, defs2, lfn2) = localdefs(@kernel.rand(tm), (n1_1, defs1_1, lfn1_1))
      let tm_p_1 = @kernel.mk_comb(@kernel.mk_comb(@kernel.rator(@kernel.rator(tm)), v1_1), v2_1)
      try {
        (n2_1, @lib.apply(defs2, tm_p_1), defs2, lfn2)
      } catch {
        Failure(_) => {
          let n3 = (n2_1 + 1L)
          let v3 = propvar(n3)
          let t14 = @lib.update(v3, tm, lfn2)
          (n3, v3, @lib.update(tm_p_1, v3, defs2), t14)
        }
        e => raise e
      }
    } else {
      try {
        (n, @lib.apply(defs, tm), defs, lfn)
      } catch {
        Failure(_) => {
          let n1_2 = (n + 1L)
          let v1_2 = propvar(n1_2)
          let t15 = @lib.update(v1_2, tm, lfn)
          (n1_2, v1_2, @lib.update(tm, v1_2, defs), t15)
        }
        e => raise e
      }
    }
  }
}

///|
/// `transvar`
pub fn transvar(x16 : Int64, x17 : @kernel.Term, x18 : @lib.Func[@kernel.Term, @kernel.Term], x19 : @lib.Func[@kernel.Term, @kernel.Term]) -> ((Int64, @kernel.Term, @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) raise {
  let (n, tm, vdefs, lfn) = (x16, x17, x18, x19)
  if @basics.is_neg(tm) {
    let (n1, tm1, vdefs1, lfn1) = transvar(n, @kernel.rand(tm), vdefs, lfn)
    (n1, @kernel.mk_comb(@kernel.rator(tm), tm1), vdefs1, lfn1)
  } else {
    if (@basics.is_conj(tm) || (@basics.is_disj(tm) || (@basics.is_imp(tm) || @bool.is_iff(tm)))) {
      let (n1_1, tm1_1, vdefs1_1, lfn1_1) = transvar(n, @equal.lhand(tm), vdefs, lfn)
      let (n2, tm2, vdefs2, lfn2) = transvar(n1_1, @kernel.rand(tm), vdefs1_1, lfn1_1)
      (n2, @kernel.mk_comb(@kernel.mk_comb(@kernel.rator(@kernel.rator(tm)), tm1_1), tm2), vdefs2, lfn2)
    } else {
      try {
        (n, @lib.apply(vdefs, tm), vdefs, lfn)
      } catch {
        Failure(_) => {
          let n1_2 = (n + 1L)
          let v1 = propvar(n1_2)
          let t20 = @lib.update(v1, tm, lfn)
          (n1_2, v1, @lib.update(tm, v1, vdefs), t20)
        }
        e => raise e
      }
    }
  }
}

///|
/// exploit_conjunctive_structure
fn step_3() -> Unit raise {
  exploit_conjunctive_structure_c.set(Ref::{ val: true })
}

///|
let exploit_conjunctive_structure_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("exploit_conjunctive_structure")

///|
/// `exploit_conjunctive_structure`
pub fn exploit_conjunctive_structure() -> Ref[Bool] {
  exploit_conjunctive_structure_c.get()
}

///|
/// `is_literal`
pub fn is_literal(x21 : @kernel.Term) -> Bool raise {
  let tm = x21
  (@kernel.is_var(tm) || (@basics.is_neg(tm) && @kernel.is_var(@kernel.rand(tm))))
}

///|
/// `is_clausal`
pub fn is_clausal(x22 : @kernel.Term) -> Bool raise {
  let tm = x22
  let djs = @basics.disjuncts(tm)
  (@lib.forall(is_literal, djs) && (@bool.list_mk_disj(djs) == tm))
}

///|
/// definitionalize
fn step_4() -> Unit raise {
  let pth = @class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!p || q)"))
  let ptm = @kernel.rand(@kernel.concl(pth))
  let p_tm = @kernel.rand(@equal.lhand(ptm))
  let q_tm = @kernel.rand(ptm)
  let transform_imp : (@kernel.Thm) -> @kernel.Thm raise = fn(x23 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x23
    let (ip, q) = @kernel.dest_comb(@kernel.concl(th))
    let p = @kernel.rand(ip)
    @kernel.eq_mp(@kernel.inst_rule(@list.List([(p, p_tm), (q, q_tm)]), pth), th)
  }
  let pth_1 = @bool.undisch(@class.taut(@term_syntax.parse_term("(p : Bool) == (q : Bool) → p || !q")))
  let ptm_1 = @kernel.concl(pth_1)
  let p_tm_1 = @equal.lhand(ptm_1)
  let q_tm_1 = @kernel.rand(@kernel.rand(ptm_1))
  let transform_iff_1 : (@kernel.Thm) -> @kernel.Thm raise = fn(x24 : @kernel.Thm) -> @kernel.Thm raise {
    let th_1 = x24
    let (ip_1, q_1) = @kernel.dest_comb(@kernel.concl(th_1))
    let p_1 = @kernel.rand(ip_1)
    @bool.prove_hyp(th_1, @kernel.inst_rule(@list.List([(p_1, p_tm_1), (q_1, q_tm_1)]), pth_1))
  }
  let pth_2 = @bool.undisch(@class.taut(@term_syntax.parse_term("(p : Bool) == (q : Bool) → !p || q")))
  let ptm_2 = @kernel.concl(pth_2)
  let p_tm_2 = @kernel.rand(@equal.lhand(ptm_2))
  let q_tm_2 = @kernel.rand(ptm_2)
  let transform_iff_2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x25 : @kernel.Thm) -> @kernel.Thm raise {
    let th_2 = x25
    let (ip_2, q_2) = @kernel.dest_comb(@kernel.concl(th_2))
    let p_2 = @kernel.rand(ip_2)
    @bool.prove_hyp(th_2, @kernel.inst_rule(@list.List([(p_2, p_tm_2), (q_2, q_tm_2)]), pth_2))
  }
  let definitionalize_1 : (@kernel.Thm) -> (((Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise) raise = fn(x26 : @kernel.Thm) -> (((Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise) raise {
    let th_3 = x26
    fn(x27 : (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise {
      let (n, tops, defs, lfn) = x27
      let t = @kernel.concl(th_3)
      if is_clausal(t) {
        let (n_p, v, defs_p, lfn_p) = transvar(n, t, defs, lfn)
        (n_p, tops.prepend((v, th_3)), defs_p, lfn_p)
      } else {
        if @basics.is_neg(t) {
          let (n1, v1, defs1, lfn1) = localdefs(@kernel.rand(t), (n, defs, lfn))
          (n1, tops.prepend((@bool.mk_neg(v1), th_3)), defs1, lfn1)
        } else {
          if @basics.is_disj(t) {
            let (n1_1, v1_1, defs1_1, lfn1_1) = localdefs(@equal.lhand(t), (n, defs, lfn))
            let (n2, v2, defs2, lfn2) = localdefs(@kernel.rand(t), (n1_1, defs1_1, lfn1_1))
            (n2, tops.prepend((@bool.mk_disj(v1_1, v2), th_3)), defs2, lfn2)
          } else {
            if @basics.is_imp(t) {
              let (n1_2, v1_2, defs1_2, lfn1_2) = localdefs(@equal.lhand(t), (n, defs, lfn))
              let (n2_1, v2_1, defs2_1, lfn2_1) = localdefs(@kernel.rand(t), (n1_2, defs1_2, lfn1_2))
              let t28 = transform_imp(th_3)
              (n2_1, tops.prepend((@bool.mk_disj(@bool.mk_neg(v1_2), v2_1), t28)), defs2_1, lfn2_1)
            } else {
              if @bool.is_iff(t) {
                let (n1_3, v1_3, defs1_3, lfn1_3) = localdefs(@equal.lhand(t), (n, defs, lfn))
                let (n2_2, v2_2, defs2_2, lfn2_2) = localdefs(@kernel.rand(t), (n1_3, defs1_3, lfn1_3))
                let t30 = transform_iff_2(th_3)
                let t31 = tops.prepend((@bool.mk_disj(@bool.mk_neg(v1_3), v2_2), t30))
                let t29 = transform_iff_1(th_3)
                (n2_2, t31.prepend((@bool.mk_disj(v1_3, @bool.mk_neg(v2_2)), t29)), defs2_2, lfn2_2)
              } else {
                let (n_p_1, v_1, defs_p_1, lfn_p_1) = localdefs(t, (n, defs, lfn))
                (n_p_1, tops.prepend((v_1, th_3)), defs_p_1, lfn_p_1)
              }
            }
          }
        }
      }
    }
  }
  definitionalize_c.set(definitionalize_1)
}

///|
let definitionalize_c : @lib.Cell[(@kernel.Thm) -> (((Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise) raise] = @lib.Cell::new("definitionalize")

///|
/// `definitionalize`
pub fn definitionalize(x : @kernel.Thm) -> (((Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise) raise {
  (definitionalize_c.get())(x)
}

///|
/// `exception Sat_counterexample`
pub(all) suberror Sat_counterexample {
  Sat_counterexample(@kernel.Thm)
}

///|
/// `CLEANUP`
pub fn cleanup(x32 : String, x33 : String) -> Unit raise {
  let fname = x32
  let solvername = x33
  let delete : (String) -> Unit raise = fn(x34 : String) -> Unit raise {
    let fname_1 = x34
    try {
      @lib.sys_remove(fname_1)
    } catch {
      @lib.SysError(_) => ()
      e => raise e
    }
  }
  delete(fname)
  delete((fname + ".cnf"))
  delete((fname + ("." + solvername)))
  delete((fname + ("." + (solvername + ".proof"))))
  delete((fname + ("." + (solvername + ".stats"))))
  if (solvername == "zchaff") {
    delete(@lib.filename_concat(@lib.temp_path.val, "resolve_trace"))
    delete(@lib.filename_concat(@lib.temp_path.val, "zc2mso_trace"))
  } else {
    ()
  }
}

///|
/// `GEN_SAT_PROVE`
pub fn gen_sat_prove(x35 : @sat_solvers.SatSolver, x36 : String) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  let solver = x35
  let solvername = x36
  let false_tm = @term_syntax.parse_term("false")
  let presimp_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x38 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s39 = @equal.depth_conv(x38)
    fn(x40 : @kernel.Term) -> @kernel.Thm raise {
      s39(x40)
    }
  }, @list.List([@class.not_clauses(), @theorems.and_clauses(), @theorems.or_clauses(), @theorems.imp_clauses(), @theorems.eq_clauses()]))
  let p_tm = @term_syntax.parse_term("(p : Bool)")
  let q_tm = @term_syntax.parse_term("(q : Bool)")
  let pth_triv = @class.taut(@term_syntax.parse_term("(!(p : Bool) == false) == p"))
  let pth_main = @bool.undisch_all(@class.taut(@term_syntax.parse_term("!(p : Bool) == (q : Bool) → (q → false) → p")))
  let triv_rule : (@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x41 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let p = x41
    fn(x42 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x42
      @kernel.eq_mp(@kernel.inst_rule(@list.List([(p, p_tm)]), pth_triv), th)
    }
  }
  let main_rule : (@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise = fn(x43 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise {
    let p_1 = x43
    fn(x44 : @kernel.Term) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
      let q = x44
      fn(x45 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        let sth = x45
        fn(x46 : @kernel.Thm) -> @kernel.Thm raise {
          let th_1 = x46
          let t47 = @kernel.inst_rule(@list.List([(p_1, p_tm), (q, q_tm)]), pth_main)
          @lib.itlist(@bool.prove_hyp, @list.List([sth, @bool.disch_all(th_1)]), t47)
        }
      }
    }
  }
  let invoke_minisat : (@lib.Func[@kernel.Term, @kernel.Term]) -> ((@omap.T[@kernel.Term, @kernel.Thm]) -> ((@kernel.Term) -> ((@kernel.Term) -> ((FixedArray[@kernel.Term]) -> ((Int64) -> @kernel.Thm raise) raise) raise) raise) raise) raise = fn(x48 : @lib.Func[@kernel.Term, @kernel.Term]) -> ((@omap.T[@kernel.Term, @kernel.Thm]) -> ((@kernel.Term) -> ((@kernel.Term) -> ((FixedArray[@kernel.Term]) -> ((Int64) -> @kernel.Thm raise) raise) raise) raise) raise) raise {
    let lfn = x48
    fn(x49 : @omap.T[@kernel.Term, @kernel.Thm]) -> ((@kernel.Term) -> ((@kernel.Term) -> ((FixedArray[@kernel.Term]) -> ((Int64) -> @kernel.Thm raise) raise) raise) raise) raise {
      let mcth = x49
      fn(x50 : @kernel.Term) -> ((@kernel.Term) -> ((FixedArray[@kernel.Term]) -> ((Int64) -> @kernel.Thm raise) raise) raise) raise {
        let stm = x50
        fn(x51 : @kernel.Term) -> ((FixedArray[@kernel.Term]) -> ((Int64) -> @kernel.Thm raise) raise) raise {
          let t = x51
          fn(x52 : FixedArray[@kernel.Term]) -> ((Int64) -> @kernel.Thm raise) raise {
            let rcv = x52
            fn(x53 : Int64) -> @kernel.Thm raise {
              let vc = x53
              let nr = Int::to_int64(@lib.array_length(rcv))
              let res = match @sat_tools.invokesat(solver, None, t, Some(vc)) {
                Some(model) => {
                  let model2 = @lib.mapfilter(fn(x54 : @kernel.Term) -> @kernel.Term raise {
                    let l = x54
                    let x = @lib.hd(@kernel.frees(l))
                    let y = @lib.apply(lfn, x)
                    if @kernel.is_var(y) {
                      @kernel.vsubst(@list.List([(y, x)]), l)
                    } else {
                      @lib.failure()
                    }
                  }, model)
                  @sat_tools.satcheck(model2, stm)
                }
                None => {
                  let t55 = ("." + (solvername + ".proof"))
                  match @minisat_parse.parseminisatproof(nr, (@dimacs_tools.tmp_name().val + t55), vc, rcv) {
                    Some((cl, sk, scl, srl, cc)) => @minisat_resolve.unsatproveresolve(lfn, mcth, (cl, sk, srl))
                    None => @bool.undisch(@class.taut(@bool.mk_imp(stm, false_tm)))
                  }
                }
              }
              res
            }
          }
        }
      }
    }
  }
  let prop_prove : (@kernel.Term) -> @kernel.Thm raise = fn(x56 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x56
    let sth_1 = presimp_conv(@bool.mk_neg(tm))
    let stm_1 = @kernel.rand(@kernel.concl(sth_1))
    if (stm_1 == false_tm) {
      triv_rule(tm)(sth_1)
    } else {
      let th_2 = @kernel.assume_rule(stm_1)
      let ths = if exploit_conjunctive_structure().val {
        gconjuncts(th_2)
      } else {
        @list.List([th_2])
      }
      let (n, tops, defs, lfn_1) = @lib.itlist(fn(x57 : @kernel.Thm, x58 : (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise {
        let s59 = definitionalize(x57)
        s59(x58)
      }, ths, ((-1L), @list.List([]), @lib.undefined(), @lib.undefined()))
      let defg = @lib.foldl(fn(x60 : @list.List[(@kernel.Term, @kernel.Term)], x61 : @kernel.Term, x62 : @kernel.Term) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
        let a = x60
        let t_1 = x61
        let nv = x62
        a.prepend((t_1, nv))
      }, @list.List([]), defs)
      let mdefs = @lib.filter(fn(x63 : (@kernel.Term, @kernel.Term)) -> Bool raise {
        let (r, _) = x63
        !@kernel.is_var(r)
      }, defg)
      let eqs = @lib.map(fn(x64 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        let (r_1, l_1) = x64
        @bool.mk_iff(l_1, r_1)
      }, mdefs)
      let clausify : (@kernel.Term) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @list.List[(@kernel.Term, @kernel.Thm)] raise) raise = fn(x65 : @kernel.Term) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @list.List[(@kernel.Term, @kernel.Thm)] raise) raise {
        let eq = x65
        fn(x66 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @list.List[(@kernel.Term, @kernel.Thm)] raise {
          let cls = x66
          let fvs = @kernel.frees(eq)
          let eth = @equal.thenc(@canon.nnfc_conv, @canon.cnf_conv)(eq)
          let tth = @kernel.inst_rule(@lib.map(fn(x67 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
            let v = x67
            (@lib.apply(lfn_1, v), v)
          }, fvs), eth)
          let xth = @bool.add_assum(stm_1, @kernel.eq_mp(tth, @kernel.refl(@lib.apply(lfn_1, @equal.lhand(eq)))))
          let t68 = @bool.conjuncts_rule(xth)
          @lib.zip(@basics.conjuncts(@kernel.rand(@kernel.concl(eth))), t68).concat(cls)
        }
      }
      let all_clauses = @lib.itlist(fn(x69 : @kernel.Term, x70 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @list.List[(@kernel.Term, @kernel.Thm)] raise {
        let s71 = clausify(x69)
        s71(x70)
      }, eqs, tops)
      let mcth_1 = @lib.itlist(fn(x72 : (@kernel.Term, @kernel.Thm), x73 : @omap.T[@kernel.Term, @kernel.Thm]) -> @omap.T[@kernel.Term, @kernel.Thm] raise {
        let (c, th_3) = x72
        let m = x73
        @sat_common_tools.add(c, th_3, m)
      }, all_clauses, @sat_common_tools.empty())
      let vc_1 = (n + 1L)
      let rcv_1 = @lib.array_of_list(@lib.map(fn(x74 : (@kernel.Term, @kernel.Thm)) -> @kernel.Term raise {
        x74.0
      }, all_clauses))
      let ntdcnf = @bool.list_mk_conj(@lib.map(fn(x75 : (@kernel.Term, @kernel.Thm)) -> @kernel.Term raise {
        x75.0
      }, all_clauses))
      let th_4 = invoke_minisat(lfn_1)(mcth_1)(stm_1)(ntdcnf)(rcv_1)(vc_1)
      if !(sat_debugging().val) {
        cleanup(@dimacs_tools.tmp_name().val, solvername)
      } else {
        ()
      }
      if @basics.is_imp(@kernel.concl(th_4)) {
        let t76 = @equal.sym(sth_1)
        raise Sat_counterexample::Sat_counterexample(@kernel.eq_mp(@equal.ap_term(@kernel.rator(@kernel.concl(th_4)), t76), th_4))
      } else {
        main_rule(tm)(stm_1)(sth_1)(th_4)
      }
    }
  }
  fn(x77 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x77
    if (@kernel.type_of(tm_1) != @kernel.bool_ty) {
      raise Failure("GEN_SAT_PROVE")
    } else {
      let pats = @lib.filter(fn(x80 : @kernel.Term) -> Bool raise {
        (fn(x78 : Bool) -> Bool raise {
          !x78
        })((fn(x79 : @kernel.Term) -> Bool raise {
          @kernel.is_var(x79)
        })(x80))
      }, @basics.atoms(tm_1))
      let bvs = @lib.map(fn(x83 : @kernel.Term) -> @kernel.Term raise {
        (fn(x81 : @kernel.HolType) -> @kernel.Term raise {
          @basics.genvar(x81)
        })((fn(x82 : @kernel.Term) -> @kernel.HolType raise {
          @kernel.type_of(x82)
        })(x83))
      }, pats)
      let tm_p = @basics.subst(@lib.zip(bvs, pats), tm_1)
      try {
        let th_p = prop_prove(tm_p)
        let th_5 = @kernel.inst_rule(@lib.zip(pats, bvs), th_p)
        if (@kernel.concl(th_5) == tm_1) {
          th_5
        } else {
          raise Failure("GEN_ZSAT_PROVE")
        }
      } catch {
        Sat_counterexample::Sat_counterexample(cth) => raise Sat_counterexample::Sat_counterexample(@kernel.inst_rule(@lib.zip(pats, bvs), cth))
        e => raise e
      }
    }
  }
}

///|
/// SAT_PROVE
fn step_5() -> Unit raise {
  sat_prove_c.set(gen_sat_prove(@sat_solvers.minisatp(), "minisatp"))
}

///|
let sat_prove_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("SAT_PROVE")

///|
/// `SAT_PROVE`
pub fn sat_prove(x : @kernel.Term) -> @kernel.Thm raise {
  (sat_prove_c.get())(x)
}

///|
/// ZSAT_PROVE
fn step_6() -> Unit raise {
  zsat_prove_c.set(gen_sat_prove(@sat_solvers.zchaff(), "zchaff"))
}

///|
let zsat_prove_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("ZSAT_PROVE")

///|
/// `ZSAT_PROVE`
pub fn zsat_prove(x : @kernel.Term) -> @kernel.Thm raise {
  (zsat_prove_c.get())(x)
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
