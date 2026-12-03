// Translated from upstream Boyer_Moore/irrelevance.ml; edit this file directly.

///|
/// DISJ_IMP
fn step_1() -> Unit raise {
  let pth = @class.taut(@term_syntax.parse_term("∀ t1 : Bool, ∀ t2 : Bool, t1 || t2 → !t1 → t2"))
  disj_imp_c.set(fn(x1 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x1
    try {
      let (a, b) = @basics.dest_disj(@kernel.concl(th))
      @bool.mp(@bool.specl(@list.List([a, b]), pth), th)
    } catch {
      Failure(_) => raise Failure("DISJ_IMP")
      e => raise e
    }
  })
}

///|
let disj_imp_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("DISJ_IMP")

///|
/// `DISJ_IMP`
pub fn disj_imp(x : @kernel.Thm) -> @kernel.Thm raise {
  (disj_imp_c.get())(x)
}

///|
/// IMP_ELIM
fn step_2() -> Unit raise {
  let pth = @class.taut(@term_syntax.parse_term("∀ t1 : Bool, ∀ t2 : Bool, (t1 → t2) → !t1 || t2"))
  imp_elim_c.set(fn(x2 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x2
    try {
      let (a, b) = @basics.dest_imp(@kernel.concl(th))
      @bool.mp(@bool.specl(@list.List([a, b]), pth), th)
    } catch {
      Failure(_) => raise Failure("IMP_ELIM")
      e => raise e
    }
  })
}

///|
let imp_elim_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("IMP_ELIM")

///|
/// `IMP_ELIM`
pub fn imp_elim(x : @kernel.Thm) -> @kernel.Thm raise {
  (imp_elim_c.get())(x)
}

///|
/// `partition_literals`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] partition_literals(x3 : @list.List[(@kernel.Term, TA)]) -> @list.List[@list.List[(@kernel.Term, TA)]] raise {
  let tmnl = x3
  @lib.map(@support.sort_on_snd, repeated_merge_l(@lib.map(fn(x14 : (@kernel.Term, TA)) -> @list.List[(@kernel.Term, TA)] {
    let tmn = x14
    @list.List([tmn])
  }, tmnl)))
}

///|
fn[TB] merge_partitions_l(x4 : @list.List[(@kernel.Term, TB)], x5 : @list.List[@list.List[(@kernel.Term, TB)]]) -> @list.List[@list.List[(@kernel.Term, TB)]] raise {
  let partition = x4
  let partitions = x5
  if @list.List::is_empty(partitions) {
    raise Failure("merge_partitions")
  } else {
    match partitions {
      More(h, tail=t) => {
        let t12 = (fn(x9 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] {
          @kernel.freesl(x9)
        })(((x11 : @list.List[(@kernel.Term, TB)]) => @lib.map(fn(x10 : (@kernel.Term, TB)) -> @kernel.Term {
          x10.0
        }, x11))(h))
        if @list.List::is_empty(@lib.intersect((fn(x6 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] {
          @kernel.freesl(x6)
        })(((x8 : @list.List[(@kernel.Term, TB)]) => @lib.map(fn(x7 : (@kernel.Term, TB)) -> @kernel.Term {
          x7.0
        }, x8))(partition)), t12)) {
          merge_partitions_l(partition, t).prepend(h)
        } else {
          t.prepend(partition.concat(h))
        }
      }
      _ => raise @lib.MatchFailure("tscript.ml:56")
    }
  }
}

///|
fn[TB] repeated_merge_l(x13 : @list.List[@list.List[(@kernel.Term, TB)]]) -> @list.List[@list.List[(@kernel.Term, TB)]] raise {
  let partitions_1 = x13
  if @list.List::is_empty(partitions_1) {
    @list.List([])
  } else {
    match partitions_1 {
      More(h_1, tail=t_1) => {
        try {
          repeated_merge_l(merge_partitions_l(h_1, t_1))
        } catch {
          Failure(_) => repeated_merge_l(t_1).prepend(h_1)
          e => raise e
        }
      }
      _ => raise @lib.MatchFailure("tscript.ml:64")
    }
  }
}

///|
/// `contains_recursive_fun`
pub fn contains_recursive_fun(x15 : @list.List[@kernel.Term]) -> Bool raise {
  let tml = x15
  let consts = @lib.flat(@lib.mapfilter((x17 : @kernel.Term) => @basics.find_terms(fn(x16 : @kernel.Term) -> Bool {
    @kernel.is_const(x16)
  }, x17), tml))
  let names = @lib.setify(@lib.map(fn(x19 : @kernel.Term) -> String raise {
    (fn(x18 : (String, @kernel.HolType)) -> String {
      x18.0
    })(@kernel.dest_const(x19))
  }, consts))
  @lib.exists(fn(x20 : String) -> Bool raise {
    let name = x20
    !(try {
      ((fn(x21 : (Int64, @list.List[(String, @kernel.Thm)])) -> Int64 {
        x21.0
      })(@environment.get_def(name)) == 0L)
    } catch {
      Failure(_) => true
      e => raise e
    })
  }, names)
}

///|
/// `is_singleton_rec_app`
pub fn is_singleton_rec_app(x22 : @list.List[@kernel.Term]) -> Bool raise {
  let tml = x22
  try {
    match tml {
      More(tm, tail=Empty) => {
        let tm_p = if @basics.is_neg(tm) {
          @kernel.rand(tm)
        } else {
          tm
        }
        let (f, args) = @basics.strip_comb(tm_p)
        let name = @kernel.dest_const(f).0
        (!(((fn(x23 : (Int64, @list.List[(String, @kernel.Thm)])) -> Int64 {
          x23.0
        })(@environment.get_def(name)) == 0L)) && (@lib.forall(fn(x24 : @kernel.Term) -> Bool {
          @kernel.is_var(x24)
        }, args) && @support.distinct(args)))
      }
      _ => false
    }
  } catch {
    Failure(_) => false
    e => raise e
  }
}

///|
/// `merge_numbered_lists`
pub fn[TA, TB : Eq + @lib.OCompare + @lib.OHash] merge_numbered_lists(x25 : @list.List[(TA, TB)], x26 : @list.List[(TA, TB)]) -> @list.List[(TA, TB)] raise {
  let xnl1 = x25
  let xnl2 = x26
  if @list.List::is_empty(xnl1) {
    xnl2
  } else {
    if @list.List::is_empty(xnl2) {
      xnl1
    } else {
      match xnl1 {
        More((x1, n1), tail=t1) => {
          match xnl2 {
            More((x2, n2), tail=t2) => {
              if (@lib.compare(n1, n2) < 0) {
                merge_numbered_lists(t1, xnl2).prepend((x1, n1))
              } else {
                merge_numbered_lists(xnl1, t2).prepend((x2, n2))
              }
            }
            _ => raise @lib.MatchFailure("tscript.ml:115")
          }
        }
        _ => raise @lib.MatchFailure("tscript.ml:114")
      }
    }
  }
}

///|
/// `find_irrelevant_literals`
pub fn find_irrelevant_literals(x27 : @kernel.Term) -> ((@list.List[(@kernel.Term, Int64)], @list.List[(@kernel.Term, Int64)])) raise {
  let tm = x27
  let tmnll = partition_literals(@support.number_list(@support.disj_list(tm)))
  let (irrels, rels) = @lib.partition(can_be_falsified_l, tmnll)
  let t30 = @lib.itlist(merge_numbered_lists, rels, @list.List([]))
  (@lib.itlist(merge_numbered_lists, irrels, @list.List([])), t30)
}

///|
fn[TA] can_be_falsified_l(x28 : @list.List[(@kernel.Term, TA)]) -> Bool raise {
  let tmnl = x28
  let tml = @lib.map(fn(x29 : (@kernel.Term, TA)) -> @kernel.Term {
    x29.0
  }, tmnl)
  (!contains_recursive_fun(tml) || is_singleton_rec_app(tml))
}

///|
/// `DISJ_UNDISCH`
pub fn disj_undisch(x31 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x31
  try {
    @bool.undisch(disj_imp(th))
  } catch {
    Failure(_) => raise Failure("DISJ_UNDISCH")
    e => raise e
  }
}

///|
/// `DISJ_DISCH`
pub fn disj_disch(x32 : @kernel.Term, x33 : @kernel.Thm) -> @kernel.Thm raise {
  let tm = x32
  let th = x33
  try {
    let t34 = imp_elim(@bool.disch(@bool.mk_neg(tm), th))
    @equal.conv_rule(@equal.rator_conv(@equal.rand_conv(@simp.rewr_conv(@clausal_form.not_not_norm()))), t34)
  } catch {
    Failure(_) => raise Failure("DISJ_DISCH")
    e => raise e
  }
}

///|
/// `BUILD_DISJ`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] build_disj(x35 : (@list.List[(@kernel.Term, TA)], @list.List[(@kernel.Term, TA)]), x36 : @kernel.Thm) -> @kernel.Thm raise {
  let (outs, ins) = x35
  let inth = x36
  try {
    let last_in = @lib.last(ins).1
    let (under_outs, over_outs) = @lib.partition(fn(x42 : (@kernel.Term, TA)) -> Bool {
      let (_, n) = x42
      (@lib.compare(n, last_in) > 0)
    }, outs)
    let over_ins = @lib.butlast(ins)
    let th1 = @lib.funpow(@lib.length(over_ins), disj_undisch, inth)
    let th2 = try {
      @bool.disj1(th1, @bool.list_mk_disj(@lib.map(fn(x43 : (@kernel.Term, TA)) -> @kernel.Term {
        x43.0
      }, under_outs)))
    } catch {
      Failure(_) => th1
      e => raise e
    }
    let t44 = @lib.rev(over_ins)
    rebuild_l(@lib.rev(over_outs), t44, th2)
  } catch {
    Failure(_) => raise Failure("BUILD_DISJ")
    e => raise e
  }
}

///|
fn[TB : Eq + @lib.OCompare + @lib.OHash] rebuild_l(x37 : @list.List[(@kernel.Term, TB)], x38 : @list.List[(@kernel.Term, TB)], x39 : @kernel.Thm) -> @kernel.Thm raise {
  let rev_outs = x37
  let rev_ins = x38
  let th = x39
  if @list.List::is_empty(rev_ins) {
    if @list.List::is_empty(rev_outs) {
      th
    } else {
      let t40 = @bool.disj2(@lib.hd(rev_outs).0, th)
      rebuild_l(@lib.tl(rev_outs), rev_ins, t40)
    }
  } else {
    if @list.List::is_empty(rev_outs) {
      let t41 = disj_disch(@lib.hd(rev_ins).0, th)
      rebuild_l(rev_outs, @lib.tl(rev_ins), t41)
    } else {
      match rev_ins {
        More(inh, tail=int) => {
          match rev_outs {
            More(outh, tail=outt) => {
              if (@lib.compare(inh.1, outh.1) > 0) {
                rebuild_l(rev_outs, int, disj_disch(inh.0, th))
              } else {
                rebuild_l(outt, rev_ins, @bool.disj2(outh.0, th))
              }
            }
            _ => raise @lib.MatchFailure("tscript.ml:212")
          }
        }
        _ => raise @lib.MatchFailure("tscript.ml:211")
      }
    }
  }
}

///|
/// `irrelevance_heuristic`
pub fn irrelevance_heuristic(x45 : @kernel.Term, x46 : Bool) -> ((@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise)) raise {
  let (tm, _ as ind) = (x45, x46)
  let (outs, ins) = find_irrelevant_literals(tm)
  if @list.List::is_empty(ins) {
    raise Failure("cannot prove")
  } else {
    if @list.List::is_empty(outs) {
      raise Failure("irrelevance_heuristic")
    } else {
      let tm_p = @bool.list_mk_disj(@lib.map(fn(x47 : (@kernel.Term, Int64)) -> @kernel.Term {
        x47.0
      }, ins))
      let proof : (@kernel.Thm) -> @kernel.Thm raise = (x48 : @kernel.Thm) => build_disj((outs, ins), x48)
      @waterfall.proof_print_string_l("-> Irrelevance Heuristic", ())
      (@list.List([(tm_p, ind)]), (x50 : @list.List[@kernel.Thm]) => @waterfall.apply_fproof("irrelevance_heuristic", fn(x49 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
        proof(@lib.hd(x49))
      }, @list.List([tm_p]), x50))
    }
  }
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
