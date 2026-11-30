// Translated from upstream Cadical/cadical.ml; edit this file directly.

///|
/// cadical_debugging
fn step_1() -> Unit raise {
  cadical_debugging_c.set(Ref::{ val: false })
}

///|
let cadical_debugging_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("cadical_debugging")

///|
/// `cadical_debugging`
pub fn cadical_debugging() -> Ref[Bool] {
  cadical_debugging_c.get()
}

///|
/// `CADICAL_REFUTE_GEN`
pub fn cadical_refute_gen(x1 : (Int64) -> @kernel.Term raise, x2 : @kernel.Term) -> @kernel.Thm raise {
  let amap = x1
  let tm = x2
  let cnfname = @lib.temp_file("cadicalhol", ".cnf")
  let lratname = @lib.temp_file("cadicalhol", ".lrat")
  let pratname = @lib.temp_file("cadicalhol", ".prat")
  let logname = @lib.temp_file("cadicalhol", ".log")
  let _ = @dimacs.dimacs_of_hol(cnfname, tm)
  let command = ("(cadical --no-binary --lrat " + (cnfname + (" " + (pratname + ("; " + ("lrat-trim -a " + (pratname + (" " + (lratname + ("; " + ("rm -f " + (pratname + (") >" + logname)))))))))))))
  let _ = Int::to_int64(@lib.sys_command(command))
  let res = @ldrup.lrat_refute_gen(amap, cnfname, lratname)
  let _ = if cadical_debugging().val {
    1L
  } else {
    Int::to_int64(@lib.sys_command(("rm -f " + (cnfname + (" " + (lratname + (" " + logname)))))))
  }
  res
}

///|
/// CADICAL_REFUTE
fn step_2() -> Unit raise {
  let false_tm = @term_syntax.parse_term("false")
  cadical_refute_c.set(fn(x3 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x3
    let aar = @lib.array_of_list(@basics.atoms(tm).prepend(false_tm))
    let th = cadical_refute_gen(fn(x4 : Int64) -> @kernel.Term raise {
      @lib.array_get(aar, @lib.int64_to_int(x4))
    }, tm)
    if ((@kernel.hyp(th) == @list.List([tm])) && (@kernel.concl(th) == false_tm)) {
      th
    } else {
      raise Failure("CADICAL_REFUTE: Sanity check failure")
    }
  })
}

///|
let cadical_refute_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("CADICAL_REFUTE")

///|
/// `CADICAL_REFUTE`
pub fn cadical_refute(x : @kernel.Term) -> @kernel.Thm raise {
  (cadical_refute_c.get())(x)
}

///|
/// CADICAL_PROVE
fn step_3() -> Unit raise {
  let false_tm = @term_syntax.parse_term("false")
  let p_tm = @term_syntax.parse_term("(p : Bool)")
  let q_tm = @term_syntax.parse_term("(q : Bool)")
  let pth_triv = @class.taut(@term_syntax.parse_term("(!(p : Bool) == false) == p"))
  let pth_main = @bool.undisch_all(@class.taut(@term_syntax.parse_term("!(p : Bool) == (q : Bool) → (q → false) → p")))
  let presimp_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x5 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s6 = @equal.depth_conv(x5)
    fn(x7 : @kernel.Term) -> @kernel.Thm raise {
      s6(x7)
    }
  }, @list.List([@class.not_clauses(), @theorems.and_clauses(), @theorems.or_clauses(), @theorems.imp_clauses(), @theorems.eq_clauses()]))
  let triv_rule : (@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x8 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let p = x8
    fn(x9 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x9
      @kernel.eq_mp(@kernel.inst_rule(@list.List([(p, p_tm)]), pth_triv), th)
    }
  }
  let main_rule : (@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise = fn(x10 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise {
    let p_1 = x10
    fn(x11 : @kernel.Term) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
      let q = x11
      fn(x12 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        let sth = x12
        fn(x13 : @kernel.Thm) -> @kernel.Thm raise {
          let th_1 = x13
          let t14 = @kernel.inst_rule(@list.List([(p_1, p_tm), (q, q_tm)]), pth_main)
          @lib.itlist(@bool.prove_hyp, @list.List([sth, @bool.disch_all(th_1)]), t14)
        }
      }
    }
  }
  cadical_prove_c.set(fn(x15 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x15
    if (@basics.is_neg(tm) && @cnf.is_strictcnf(@kernel.rand(tm))) {
      @bool.not_intro(@bool.disch_all(cadical_refute(@kernel.rand(tm))))
    } else {
      if (@basics.is_imp(tm) && ((@kernel.rand(tm) == false_tm) && @cnf.is_strictcnf(@equal.lhand(tm)))) {
        @bool.disch_all(cadical_refute(@equal.lhand(tm)))
      } else {
        let sth_1 = presimp_conv(@bool.mk_neg(tm))
        let stm = @kernel.rand(@kernel.concl(sth_1))
        if (stm == false_tm) {
          triv_rule(tm)(sth_1)
        } else {
          let th_2 = @kernel.assume_rule(stm)
          let ths = if @cnf.exploit_conjunctive_structure().val {
            @cnf.gconjuncts(th_2)
          } else {
            @list.List([th_2])
          }
          let (n, tops, defs, lfn) = @lib.itlist(fn(x16 : @kernel.Thm, x17 : (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term])) -> (Int64, @list.List[(@kernel.Term, @kernel.Thm)], @lib.Func[@kernel.Term, @kernel.Term], @lib.Func[@kernel.Term, @kernel.Term]) raise {
            let s18 = @cnf.definitionalize(x16)
            s18(x17)
          }, ths, ((-1L), @list.List([]), @lib.undefined(), @lib.undefined()))
          let defg = @lib.foldl(fn(x19 : @list.List[(@kernel.Term, @kernel.Term)], x20 : @kernel.Term, x21 : @kernel.Term) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
            let a = x19
            let t = x20
            let nv = x21
            a.prepend((t, nv))
          }, @list.List([]), defs)
          let mdefs = @lib.filter(fn(x22 : (@kernel.Term, @kernel.Term)) -> Bool raise {
            let (r, _) = x22
            !@cnf.is_atom(r)
          }, defg)
          let eqs = @lib.map(fn(x23 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            let (r_1, l) = x23
            @bool.mk_iff(l, r_1)
          }, mdefs)
          let clausify : (@kernel.Term) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @list.List[(@kernel.Term, @kernel.Thm)] raise) raise = fn(x24 : @kernel.Term) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @list.List[(@kernel.Term, @kernel.Thm)] raise) raise {
            let eq = x24
            fn(x25 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @list.List[(@kernel.Term, @kernel.Thm)] raise {
              let cls = x25
              let fvs = @kernel.frees(eq)
              let eth = @equal.thenc(@canon.nnfc_conv, @canon.cnf_conv)(eq)
              let tth = @kernel.inst_rule(@lib.map(fn(x26 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
                let v = x26
                (@lib.apply(lfn, v), v)
              }, fvs), eth)
              let xth = @bool.add_assum(stm, @kernel.eq_mp(tth, @kernel.refl(@lib.apply(lfn, @equal.lhand(eq)))))
              let t27 = @bool.conjuncts_rule(xth)
              @lib.zip(@basics.conjuncts(@kernel.rand(@kernel.concl(eth))), t27).concat(cls)
            }
          }
          let all_clauses = @lib.itlist(fn(x28 : @kernel.Term, x29 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @list.List[(@kernel.Term, @kernel.Thm)] raise {
            let s30 = clausify(x28)
            s30(x29)
          }, eqs, tops)
          let ntdcnf = @bool.list_mk_conj(@lib.map(fn(x31 : (@kernel.Term, @kernel.Thm)) -> @kernel.Term raise {
            x31.0
          }, all_clauses))
          let expat = @lib.map((x32 : @kernel.Term) => @lib.apply(lfn, x32), @basics.atoms(ntdcnf))
          let rar = @lib.array_of_list(expat.prepend(false_tm))
          let cth = cadical_refute_gen(fn(x33 : Int64) -> @kernel.Term raise {
            @lib.array_get(rar, @lib.int64_to_int(x33))
          }, ntdcnf)
          let dth = @bool.prove_hyp(@lib.end_itlist(@bool.conj, @lib.map(fn(x34 : (@kernel.Term, @kernel.Thm)) -> @kernel.Thm raise {
            x34.1
          }, all_clauses)), cth)
          let fth = main_rule(tm)(stm)(sth_1)(dth)
          if ((@kernel.concl(fth) == tm) && @list.List::is_empty(@kernel.hyp(fth))) {
            fth
          } else {
            raise Failure("CADICAL_PROVE: Sanity check")
          }
        }
      }
    }
  })
}

///|
let cadical_prove_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("CADICAL_PROVE")

///|
/// `CADICAL_PROVE`
pub fn cadical_prove(x : @kernel.Term) -> @kernel.Thm raise {
  (cadical_prove_c.get())(x)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
}
