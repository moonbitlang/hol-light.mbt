// Translated from upstream Cadical/cnf.ml; edit this file directly.

///|
/// exploit_conjunctive_structure
fn step_1() -> Unit raise {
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
    _ => raise @lib.MatchFailure("tscript.ml:14")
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
/// `is_atom`
pub fn is_atom(x21 : @kernel.Term) -> Bool raise {
  let tm = x21
  match tm {
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), l), r) | @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("\\/", _), l), r) | @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("==>", _), l), r) | @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("=", @kernel.HolType::Tyapp("fun", More(@kernel.HolType::Tyapp("bool", Empty), tail=More(_, tail=Empty)))), l), r) => false
    @kernel.Term::Comb(@kernel.Term::Const("~", _), l_1) => false
    _ => true
  }
}

///|
/// `is_literal`
pub fn is_literal(x22 : @kernel.Term) -> Bool raise {
  let tm = x22
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("~", _), t) => is_atom(t)
    _ => is_atom(tm)
  }
}

///|
/// `is_clausal`
pub fn is_clausal(x23 : @kernel.Term) -> Bool raise {
  let tm = x23
  match tm {
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("\\/", _), l), r) => (is_literal(l) && is_clausal(r))
    _ => is_literal(tm)
  }
}

///|
/// `is_strictcnf`
pub fn is_strictcnf(x24 : @kernel.Term) -> Bool raise {
  let tm = x24
  match tm {
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), l), r) => (is_clausal(l) && is_strictcnf(r))
    _ => is_clausal(tm)
  }
}

///|
/// definitionalize
fn step_3() -> Unit raise {
  let pth = @class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) == (!p || q)"))
  let ptm = @kernel.rand(@kernel.concl(pth))
  let p_tm = @kernel.rand(@equal.lhand(ptm))
  let q_tm = @kernel.rand(ptm)
  let transform_imp : (@kernel.Thm) -> @kernel.Thm raise = fn(x25 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x25
    let (ip, q) = @kernel.dest_comb(@kernel.concl(th))
    let p = @kernel.rand(ip)
    @kernel.eq_mp(@kernel.inst_rule(@list.List([(p, p_tm), (q, q_tm)]), pth), th)
  }
  let pth_1 = @bool.undisch(@class.taut(@term_syntax.parse_term("(p : Bool) == (q : Bool) → p || !q")))
  let ptm_1 = @kernel.concl(pth_1)
  let p_tm_1 = @equal.lhand(ptm_1)
  let q_tm_1 = @kernel.rand(@kernel.rand(ptm_1))
  let transform_iff_1 : (@kernel.Thm) -> @kernel.Thm raise = fn(x26 : @kernel.Thm) -> @kernel.Thm raise {
    let th_1 = x26
    let (ip_1, q_1) = @kernel.dest_comb(@kernel.concl(th_1))
    let p_1 = @kernel.rand(ip_1)
    @bool.prove_hyp(th_1, @kernel.inst_rule(@list.List([(p_1, p_tm_1), (q_1, q_tm_1)]), pth_1))
  }
  let pth_2 = @bool.undisch(@class.taut(@term_syntax.parse_term("(p : Bool) == (q : Bool) → !p || q")))
  let ptm_2 = @kernel.concl(pth_2)
  let p_tm_2 = @kernel.rand(@equal.lhand(ptm_2))
  let q_tm_2 = @kernel.rand(ptm_2)
  let transform_iff_2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x27 : @kernel.Thm) -> @kernel.Thm raise {
    let th_2 = x27
    let (ip_2, q_2) = @kernel.dest_comb(@kernel.concl(th_2))
    let p_2 = @kernel.rand(ip_2)
    @bool.prove_hyp(th_2, @kernel.inst_rule(@list.List([(p_2, p_tm_2), (q_2, q_tm_2)]), pth_2))
  }
  let definitionalize_1 : (@kernel.Thm) -> (((Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise) raise = fn(x28 : @kernel.Thm) -> (((Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise) raise {
    let th_3 = x28
    fn(x29 : (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise {
      let (n, tops, defs, lfn) = x29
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
              let t30 = transform_imp(th_3)
              (n2_1, tops.prepend((@bool.mk_disj(@bool.mk_neg(v1_2), v2_1), t30)), defs2_1, lfn2_1)
            } else {
              if @bool.is_iff(t) {
                let (n1_3, v1_3, defs1_3, lfn1_3) = localdefs(@equal.lhand(t), (n, defs, lfn))
                let (n2_2, v2_2, defs2_2, lfn2_2) = localdefs(@kernel.rand(t), (n1_3, defs1_3, lfn1_3))
                let t32 = transform_iff_2(th_3)
                let t33 = tops.prepend((@bool.mk_disj(@bool.mk_neg(v1_3), v2_2), t32))
                let t31 = transform_iff_1(th_3)
                (n2_2, t33.prepend((@bool.mk_disj(v1_3, @bool.mk_neg(v2_2)), t31)), defs2_2, lfn2_2)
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
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
}
