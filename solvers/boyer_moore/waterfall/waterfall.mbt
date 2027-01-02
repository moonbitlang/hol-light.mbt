// Translated from upstream Boyer_Moore/waterfall.ml; edit this file directly.

///|
/// `proves`
pub fn proves(x1 : @kernel.Thm, x2 : @kernel.Term) -> Bool {
  let th = x1
  let tm = x2
  let (hyp, concl) = @kernel.dest_thm(th)
  (@list.List::is_empty(hyp) && (concl == tm))
}

///|
/// `fproves`
pub fn fproves(x3 : @kernel.Thm, x4 : @kernel.Term) -> Bool raise {
  let th = x3
  let tm = x4
  let (hyp, concl) = @kernel.dest_thm(th)
  (@list.List::is_empty(@lib.subtract(hyp, @list.List([@term_syntax.parse_term("_FALSITY_")]))) && (concl == tm))
}

///|
/// `apply_proof`
pub fn[TA] apply_proof(x5 : (@list.List[@kernel.Thm]) -> TA raise, x6 : @list.List[@kernel.Term], x7 : @list.List[@kernel.Thm]) -> TA raise {
  let f = x5
  let tms = x6
  let ths = x7
  try {
    if @lib.itlist(fn(x8 : (@kernel.Term, @kernel.Thm), x9 : Bool) -> Bool raise {
      let (tm, th) = x8
      let b = x9
      (fproves(th, tm) && b)
    }, @lib.list_combine(tms, ths), true) {
      f(ths)
    } else {
      raise Failure("")
    }
  } catch {
    Failure(_) => raise Failure("apply_proof")
    e => raise e
  }
}

///|
/// `apply_fproof`
pub fn[TA] apply_fproof(x10 : String, x11 : (@list.List[@kernel.Thm]) -> TA raise, x12 : @list.List[@kernel.Term], x13 : @list.List[@kernel.Thm]) -> TA raise {
  let s = x10
  let f = x11
  let tms = x12
  let ths = x13
  try {
    if @lib.itlist(fn(x14 : (@kernel.Term, @kernel.Thm), x15 : Bool) -> Bool raise {
      let (tm, th) = x14
      let b = x15
      (fproves(th, tm) && b)
    }, @lib.list_combine(tms, ths), true) {
      f(ths)
    } else {
      raise Failure("")
    }
  } catch {
    Failure(_) => raise Failure(("apply_fproof: " + s))
    e => raise e
  }
}

///|
/// proof_printing
fn step_1() -> Unit {
  proof_printing_c.set(Ref::{ val: false })
}

///|
let proof_printing_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("proof_printing")

///|
/// `proof_printing`
pub fn proof_printing() -> Ref[Bool] {
  proof_printing_c.get()
}

///|
/// `proof_printer`
pub fn proof_printer(x16 : Bool) -> Bool {
  let state = x16
  let old_state = proof_printing().val
  {
    proof_printing().val = state
    ()
  }
  old_state
}

///|
/// proof_print_depth
fn step_2() -> Unit {
  proof_print_depth_c.set(Ref::{ val: 0L })
}

///|
let proof_print_depth_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("proof_print_depth")

///|
/// `proof_print_depth`
pub fn proof_print_depth() -> Ref[Int64] {
  proof_print_depth_c.get()
}

///|
/// `inc_print_depth`
pub fn[TA] inc_print_depth(x17 : TA) -> TA {
  let x = x17
  {
    proof_print_depth().val = (proof_print_depth().val + 1L)
    ()
  }
  x
}

///|
/// `dec_print_depth`
pub fn[TA] dec_print_depth(x18 : TA) -> TA {
  let x = x18
  if (proof_print_depth().val < 1L) {
    {
      proof_print_depth().val = 0L
      ()
    }
    x
  } else {
    {
      proof_print_depth().val = (proof_print_depth().val - 1L)
      ()
    }
    x
  }
}

///|
/// `proof_print_term`
pub fn proof_print_term(x19 : @kernel.Term) -> @kernel.Term raise {
  let tm = x19
  if proof_printing().val {
    @pp.std_formatter.print_string(@lib.implode(@lib.replicate(" ", @lib.int64_to_int(proof_print_depth().val))))
    @printer.print_term(tm)
    {
      @pp.std_formatter.print_newline()
    }
    tm
  } else {
    tm
  }
}

///|
/// `proof_print_thm`
pub fn proof_print_thm(x20 : @kernel.Thm) -> Unit raise {
  let thm = x20
  if proof_printing().val {
    @printer.print_thm(thm)
    {
      @pp.std_formatter.print_newline()
    }
    {
      @pp.std_formatter.print_newline()
    }
  } else {
    ()
  }
}

///|
/// `proof_print_tmi`
pub fn proof_print_tmi(x21 : @kernel.Term, x22 : Bool) -> ((@kernel.Term, Bool)) raise {
  let (tm, i) = (x21, x22)
  if proof_printing().val {
    ignore(proof_print_term(tm))
    @pp.std_formatter.print_string(" (")
    @pp.std_formatter.print_string(Bool::to_string(i))
    @pp.std_formatter.print_string(")")
    (tm, i)
  } else {
    (tm, i)
  }
}

///|
/// `proof_print_newline`
pub fn[TA] proof_print_newline(x23 : TA) -> TA {
  let x = x23
  if proof_printing().val {
    {
      @pp.std_formatter.print_newline()
    }
    x
  } else {
    x
  }
}

///|
/// `proof_print_string`
pub fn[TA] proof_print_string(x24 : String, x25 : TA) -> TA {
  let s = x24
  let x = x25
  if proof_printing().val {
    @pp.std_formatter.print_string(s)
    x
  } else {
    x
  }
}

///|
/// `proof_print_string_l`
pub fn[TA] proof_print_string_l(x26 : String, x27 : TA) -> TA {
  let s = x26
  let x = x27
  if proof_printing().val {
    @pp.std_formatter.print_string(s)
    {
      @pp.std_formatter.print_newline()
    }
    x
  } else {
    x
  }
}

///|
/// `clause_tree`
pub(all) enum ClauseTree {
  Clause((@kernel.Term, Bool))
  Clause_proved(@kernel.Thm)
  Clause_split(@list.List[ClauseTree], (@list.List[@kernel.Thm]) -> @kernel.Thm raise)
}

///|
/// `proof_print_clausetree`
pub fn proof_print_clausetree(x28 : ClauseTree) -> Unit raise {
  let cl = x28
  if proof_printing().val {
    proof_print_string_l("Clause tree:", ())
    match cl {
      ClauseTree::Clause((tm, _)) => {
        @printer.print_term(tm)
        {
          @pp.std_formatter.print_newline()
        }
      }
      ClauseTree::Clause_proved(thm) => {
        @printer.print_thm(thm)
        {
          @pp.std_formatter.print_newline()
        }
      }
      ClauseTree::Clause_split(tlist, _) => {
        @pp.std_formatter.print_string("Split -> ")
        @pp.std_formatter.print_string(Int64::to_string(Int::to_int64(tlist.length())))
        {
          @pp.std_formatter.print_newline()
        }
        let _ = tlist.map(proof_print_clausetree)
        ()
      }
    }
  } else {
    ()
  }
}

///|
/// `nth_tail`
pub fn[TA] nth_tail(x29 : Int64, x30 : @list.List[TA]) -> @list.List[TA] raise {
  let n = x29
  let l = x30
  if (n > Int::to_int64(l.length())) {
    @list.List([])
  } else {
    repeattl_l(l, n)
  }
}

///|
fn[TB] repeattl_l(x31 : @list.List[TB], x32 : Int64) -> @list.List[TB] raise {
  let l_1 = x31
  let i = x32
  if (i == 0L) {
    l_1
  } else {
    @lib.tl(repeattl_l(l_1, (i - 1L)))
  }
}

///|
/// `waterfall`
pub fn waterfall(x33 : @list.List[((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise], x34 : (@kernel.Term, Bool)) -> ClauseTree raise {
  let heuristics = x33
  let tmi = x34
  {
    @environment.bm_steps().val = @support.hashi(fn(x35 : Int64) -> Int64 {
      (1L + x35)
    }, @environment.bm_steps().val)
    ()
  }
  fn flow_on_down(x36 : @list.List[((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise], x37 : (@kernel.Term, Bool)) -> ClauseTree raise {
    let rest_of_heuristics = x36
    let tmi_1 = x37
    if @support.is_f(tmi_1.0) {
      raise Failure("cannot prove")
    } else {
      if @list.List::is_empty(rest_of_heuristics) {
        ClauseTree::Clause(tmi_1)
      } else {
        try {
          let (tms, f) = @lib.hd(rest_of_heuristics)(tmi_1)
          if @list.List::is_empty(tms) {
            proof_print_string("Proven:", ())
            proof_print_thm(f(@list.List([])))
            ClauseTree::Clause_proved(f(@list.List([])))
          } else {
            if @list.List::is_empty(@lib.tl(tms)) {
              ClauseTree::Clause_split(@list.List([waterfall(heuristics, @lib.hd(tms))]), f)
            } else {
              ClauseTree::Clause_split((fn(x41 : @list.List[(@kernel.Term, Bool)]) -> @list.List[ClauseTree] raise {
                dec_print_depth(((x40 : @list.List[(@kernel.Term, Bool)]) => x40.map(fn(x39 : (@kernel.Term, Bool)) -> ClauseTree raise {
                  ((x38 : (@kernel.Term, Bool)) => waterfall(heuristics, x38))(proof_print_newline(x39))
                }))(x41))
              })(inc_print_depth(tms)), f)
            }
          }
        } catch {
          Failure(s) => {
            if (s == "cannot prove") {
              raise Failure(s)
            } else {
              flow_on_down(@lib.tl(rest_of_heuristics), tmi_1)
            }
          }
          e => raise e
        }
      }
    }
  }
  flow_on_down(heuristics, proof_print_tmi(tmi.0, tmi.1))
}

///|
/// Remove the first binding for `key`, sharing the remaining tail (or the
/// original list when `key` is absent).
fn[A : Eq, B] remove_assoc(
  key : A,
  l : @list.List[(A, B)],
) -> @list.List[(A, B)] {
  let prefix = []
  for cur = l; cur is More(p, tail=t); cur = t {
    if p.0 == key {
      let mut acc = t
      for i = prefix.length() - 1; i >= 0; i = i - 1 {
        acc = acc.prepend(prefix[i])
      }
      return acc
    }
    prefix.push(p)
  }
  l
}

///|
/// `filtered_waterfall`
pub fn filtered_waterfall(x42 : @list.List[((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise], x43 : @list.List[(@kernel.Term, Int64)], x44 : (@kernel.Term, Bool)) -> ClauseTree raise {
  let heuristics = x42
  let warehouse = x43
  let tmi = x44
  {
    @environment.bm_steps().val = @support.hashi(fn(x45 : Int64) -> Int64 {
      (1L + x45)
    }, @environment.bm_steps().val)
    ()
  }
  if (@environment.max_var_depth(tmi.0) > 12L) {
    @lib.warn(true, "Reached maximum depth!")
    ClauseTree::Clause(tmi)
  } else {
    let heurn = try {
      @lib.assoc(tmi.0, warehouse)
    } catch {
      Failure(_) => 0L
      e => raise e
    }
    let warehouse_1 = if (heurn > 0L) {
      proof_print_string(("Warehouse kicking in! Skipping " + (Int64::to_string(heurn) + " heuristic(s)")), ())
      proof_print_newline(())
      remove_assoc(tmi.0, warehouse)
    } else {
      warehouse
    }
    fn flow_on_down(x46 : @list.List[((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise], x47 : (@kernel.Term, Bool), x48 : Int64) -> ClauseTree raise {
      let rest_of_heuristics = x46
      let tmi_1 = x47
      let it = x48
      if @support.is_f(tmi_1.0) {
        raise Failure("cannot prove")
      } else {
        let rest_of_heuristics_1 = nth_tail(heurn, rest_of_heuristics)
        if @list.List::is_empty(rest_of_heuristics_1) {
          ClauseTree::Clause(tmi_1)
        } else {
          try {
            let (tms, f) = @lib.hd(rest_of_heuristics_1)(tmi_1)
            if @list.List::is_empty(tms) {
              proof_print_string("Proven:", ())
              proof_print_thm(f(@list.List([])))
              ClauseTree::Clause_proved(f(@list.List([])))
            } else {
              if @list.List::is_empty(@lib.tl(tms)) {
                ClauseTree::Clause_split(@list.List([filtered_waterfall(heuristics, warehouse_1.prepend((tmi_1.0, it)), @lib.hd(tms))]), f)
              } else {
                proof_print_string((Int64::to_string(Int::to_int64(tms.length())) + " new clauses"), ())
                proof_print_newline(())
                ClauseTree::Clause_split((fn(x52 : @list.List[(@kernel.Term, Bool)]) -> @list.List[ClauseTree] raise {
                  dec_print_depth(((x51 : @list.List[(@kernel.Term, Bool)]) => x51.map(fn(x50 : (@kernel.Term, Bool)) -> ClauseTree raise {
                    ((x49 : (@kernel.Term, Bool)) => filtered_waterfall(heuristics, warehouse_1.prepend((tmi_1.0, it)), x49))(proof_print_newline(x50))
                  }))(x52))
                })(inc_print_depth(tms)), f)
              }
            }
          } catch {
            Failure(s) => {
              if (s == "cannot prove") {
                raise Failure(s)
              } else {
                let t53 = (it + 1L)
                flow_on_down(@lib.tl(rest_of_heuristics_1), tmi_1, t53)
              }
            }
            e => raise e
          }
        }
      }
    }
    flow_on_down(heuristics, @support.hashi(proof_print_term, tmi), 1L)
  }
}

///|
/// `fringe_of_clause_tree`
pub fn fringe_of_clause_tree(x54 : ClauseTree) -> @list.List[(@kernel.Term, Bool)] raise {
  let tree = x54
  match tree {
    ClauseTree::Clause(tmi) => @list.List([tmi])
    ClauseTree::Clause_proved(_) => @list.List([])
    ClauseTree::Clause_split(trees, _) => trees.map(fringe_of_clause_tree).flatten()
  }
}

///|
/// `prove_clause_tree`
pub fn prove_clause_tree(x55 : ClauseTree, x56 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let tree = x55
  let ths = x56
  try {
    let _ = (x57 : @list.List[ClauseTree], x58 : @list.List[@kernel.Thm]) => prove_clause_trees_l(x57, x58)
    let prove_clause_tree_p = (x59 : ClauseTree, x60 : @list.List[@kernel.Thm]) => prove_clause_tree_p_l(x59, x60)
    match prove_clause_tree_p(tree, ths) {
      (th_3, Empty) => th_3
      _ => raise @lib.MatchFailure("tscript.ml:344")
    }
  } catch {
    Failure(_) => raise Failure("prove_clause_tree")
    e => raise e
  }
}

///|
fn prove_clause_trees_l(x57 : @list.List[ClauseTree], x58 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm], @list.List[@kernel.Thm])) raise {
  let prove_clause_trees = (x57 : @list.List[ClauseTree], x58 : @list.List[@kernel.Thm]) => prove_clause_trees_l(x57, x58)
  let prove_clause_tree_p = (x59 : ClauseTree, x60 : @list.List[@kernel.Thm]) => prove_clause_tree_p_l(x59, x60)
  let trees = x57
  let ths_1 = x58
  if @list.List::is_empty(trees) {
    (@list.List([]), ths_1)
  } else {
    let (th, ths_p) = prove_clause_tree_p(@lib.hd(trees), ths_1)
    let (thl, ths_p_p) = prove_clause_trees(@lib.tl(trees), ths_p)
    (thl.prepend(th), ths_p_p)
  }
}

///|
fn prove_clause_tree_p_l(x59 : ClauseTree, x60 : @list.List[@kernel.Thm]) -> ((@kernel.Thm, @list.List[@kernel.Thm])) raise {
  let prove_clause_trees = (x57 : @list.List[ClauseTree], x58 : @list.List[@kernel.Thm]) => prove_clause_trees_l(x57, x58)
  let tree_1 = x59
  let ths_2 = x60
  match tree_1 {
    ClauseTree::Clause((tm, _)) => {
      let th_1 = @lib.hd(ths_2)
      if fproves(th_1, tm) {
        (th_1, @lib.tl(ths_2))
      } else {
        raise Failure("prove_clause_tree")
      }
    }
    ClauseTree::Clause_proved(th_2) => (th_2, ths_2)
    ClauseTree::Clause_split(trees_1, f) => {
      let (thl_1, ths_p_1) = prove_clause_trees(trees_1, ths_2)
      (f(thl_1), ths_p_1)
    }
  }
}

///|
/// `fprove_clause_tree`
pub fn fprove_clause_tree(x61 : ClauseTree, x62 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let tree = x61
  let ths = x62
  try {
    let _ = (x63 : @list.List[ClauseTree], x64 : @list.List[@kernel.Thm]) => prove_clause_trees_l_1(x63, x64)
    let prove_clause_tree_p = (x65 : ClauseTree, x66 : @list.List[@kernel.Thm]) => prove_clause_tree_p_l_1(x65, x66)
    match prove_clause_tree_p(tree, ths) {
      (th_3, Empty) => th_3
      _ => raise @lib.MatchFailure("tscript.ml:366")
    }
  } catch {
    Failure(s) => raise Failure(("fprove_clause_tree: " + s))
    e => raise e
  }
}

///|
fn prove_clause_trees_l_1(x63 : @list.List[ClauseTree], x64 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm], @list.List[@kernel.Thm])) raise {
  let prove_clause_trees = (x63 : @list.List[ClauseTree], x64 : @list.List[@kernel.Thm]) => prove_clause_trees_l_1(x63, x64)
  let prove_clause_tree_p = (x65 : ClauseTree, x66 : @list.List[@kernel.Thm]) => prove_clause_tree_p_l_1(x65, x66)
  let trees = x63
  let ths_1 = x64
  if @list.List::is_empty(trees) {
    (@list.List([]), ths_1)
  } else {
    let (th, ths_p) = prove_clause_tree_p(@lib.hd(trees), ths_1)
    let (thl, ths_p_p) = prove_clause_trees(@lib.tl(trees), ths_p)
    (thl.prepend(th), ths_p_p)
  }
}

///|
fn prove_clause_tree_p_l_1(x65 : ClauseTree, x66 : @list.List[@kernel.Thm]) -> ((@kernel.Thm, @list.List[@kernel.Thm])) raise {
  let prove_clause_trees = (x63 : @list.List[ClauseTree], x64 : @list.List[@kernel.Thm]) => prove_clause_trees_l_1(x63, x64)
  let tree_1 = x65
  let ths_2 = x66
  match tree_1 {
    ClauseTree::Clause((tm, _)) => {
      let th_1 = @lib.hd(ths_2)
      if fproves(th_1, tm) {
        (th_1, @lib.tl(ths_2))
      } else {
        raise Failure("fprove_clause_tree")
      }
    }
    ClauseTree::Clause_proved(th_2) => (th_2, ths_2)
    ClauseTree::Clause_split(trees_1, f) => {
      let (thl_1, ths_p_1) = prove_clause_trees(trees_1, ths_2)
      (f(thl_1), ths_p_1)
    }
  }
}

///|
/// `inst_of`
pub fn inst_of(x67 : @kernel.Term, x68 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  let tm = x67
  let patt = x68
  try {
    let (_, tm_bind, ty_bind) = @drule.term_match(@list.List([]), patt, tm)
    let (insts, vars) = tm_bind.unzip()
    let f : (@kernel.Thm) -> @kernel.Thm raise = fn(x75 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x72 : @kernel.Thm) -> @kernel.Thm raise {
        ((x70 : @kernel.Thm) => @bool.specl(insts, x70))(((x71 : @kernel.Thm) => @bool.genl(vars, x71))(x72))
      })((fn(x74 : @kernel.Thm) -> @kernel.Thm {
        ((x73 : @kernel.Thm) => @kernel.inst_type(ty_bind, x73))(x74)
      })(x75))
    }
    fn(x76 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x76
      apply_fproof("inst_of", fn(x77 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
        f(@lib.hd(x77))
      }, @list.List([patt]), @list.List([th]))
    }
  } catch {
    Failure(_) => raise Failure("inst_of")
    e => raise e
  }
}

///|
/// `inst_tree`
pub(all) enum InstTree {
  No_insts((@kernel.Term, Int64))
  Insts((@kernel.Term, Int64, @list.List[(InstTree, (@kernel.Thm) -> @kernel.Thm raise)]))
}

///|
/// `insert_into_inst_tree`
pub fn insert_into_inst_tree(x78 : (@kernel.Term, Int64), x79 : InstTree) -> InstTree raise {
  let (tm, n) = x78
  let tree = x79
  match tree {
    InstTree::No_insts((tm_p, n_p)) => {
      try {
        let f : (@kernel.Thm) -> @kernel.Thm raise = inst_of(tm_p, tm)
        InstTree::Insts((tm, n, @list.List([(InstTree::No_insts((tm_p, n_p)), f)])))
      } catch {
        Failure(_) => {
          try {
            let f_1 : (@kernel.Thm) -> @kernel.Thm raise = inst_of(tm, tm_p)
            InstTree::Insts((tm_p, n_p, @list.List([(InstTree::No_insts((tm, n)), f_1)])))
          } catch {
            Failure(_) => raise Failure("insert_into_inst_tree")
            e => raise e
          }
        }
        e => raise e
      }
    }
    InstTree::Insts((tm_p_1, n_p_1, insts)) => {
      try {
        let f_2 : (@kernel.Thm) -> @kernel.Thm raise = inst_of(tm_p_1, tm)
        InstTree::Insts((tm, n, @list.List([(InstTree::Insts((tm_p_1, n_p_1, insts)), f_2)])))
      } catch {
        Failure(_) => {
          try {
            let f_3 : (@kernel.Thm) -> @kernel.Thm raise = inst_of(tm, tm_p_1)
            try {
              InstTree::Insts((tm_p_1, n_p_1, insert_into_inst_trees((tm, n, f_3), insts)))
            } catch {
              Failure(_) => InstTree::Insts((tm_p_1, n_p_1, insts.prepend((InstTree::No_insts((tm, n)), f_3))))
              e => raise e
            }
          } catch {
            Failure(_) => raise Failure("insert_into_inst_tree")
            e => raise e
          }
        }
        e => raise e
      }
    }
  }
}

///|
/// `insert_into_inst_trees`
pub fn insert_into_inst_trees(x80 : (@kernel.Term, Int64, (@kernel.Thm) -> @kernel.Thm raise), x81 : @list.List[(InstTree, (@kernel.Thm) -> @kernel.Thm raise)]) -> @list.List[(InstTree, (@kernel.Thm) -> @kernel.Thm raise)] raise {
  let (tm_1, n_1, f_4) = x80
  let insts_1 = x81
  let (not_instl_1, instl_1) = instances_l((tm_1, n_1), insts_1)
  if @list.List::is_empty(instl_1) {
    try {
      let t91 = insts_1.unzip()
      (fn(x88 : (@list.List[InstTree], @list.List[(@kernel.Thm) -> @kernel.Thm raise])) -> @list.List[(InstTree, (@kernel.Thm) -> @kernel.Thm raise)] raise {
        @support.lcombinep(x88.0, x88.1)
      })(((x90 : (@list.List[InstTree], @list.List[(@kernel.Thm) -> @kernel.Thm raise])) => @support.hashi((x89 : @list.List[InstTree]) => insert_into_inst_trees_p_l((tm_1, n_1), x89), x90))(t91))
    } catch {
      Failure(_) => insts_1.prepend((InstTree::No_insts((tm_1, n_1)), f_4))
      e => raise e
    }
  } else {
    not_instl_1.prepend((InstTree::Insts((tm_1, n_1, instl_1)), f_4))
  }
}

///|
fn[TA, TB] instances_l(x82 : (@kernel.Term, TB), x83 : @list.List[(InstTree, TA)]) -> ((@list.List[(InstTree, TA)], @list.List[(InstTree, (@kernel.Thm) -> @kernel.Thm raise)])) raise {
  let (tm_2, n_2) = x82
  let insts_2 = x83
  if @list.List::is_empty(insts_2) {
    (@list.List([]), @list.List([]))
  } else {
    let (not_instl, instl) = instances_l((tm_2, n_2), @lib.tl(insts_2))
    let (h, f_5) = @lib.hd(insts_2)
    let (tm_p_4, _) = match h {
      InstTree::No_insts((tm_p_2, n_p_2)) => (tm_p_2, n_p_2)
      InstTree::Insts((tm_p_3, n_p_3, _)) => (tm_p_3, n_p_3)
    }
    try {
      let f_p : (@kernel.Thm) -> @kernel.Thm raise = inst_of(tm_p_4, tm_2)
      (not_instl, instl.prepend((h, f_p)))
    } catch {
      Failure(_) => (not_instl.prepend((h, f_5)), instl)
      e => raise e
    }
  }
}

///|
fn insert_into_inst_trees_p_l(x84 : (@kernel.Term, Int64), x85 : @list.List[InstTree]) -> @list.List[InstTree] raise {
  let (tm_3, n_3) = x84
  let trees = x85
  if @list.List::is_empty(trees) {
    raise Failure("insert_into_inst_trees'")
  } else {
    try {
      let t86 = @lib.tl(trees)
      t86.prepend(insert_into_inst_tree((tm_3, n_3), @lib.hd(trees)))
    } catch {
      Failure(_) => {
        let t87 = insert_into_inst_trees_p_l((tm_3, n_3), @lib.tl(trees))
        t87.prepend(@lib.hd(trees))
      }
      e => raise e
    }
  }
}

///|
/// `mk_inst_trees`
pub fn mk_inst_trees(x92 : @list.List[(@kernel.Term, Int64)]) -> @list.List[InstTree] raise {
  let tmnl = x92
  fn mk_inst_trees_p(x93 : @list.List[(InstTree, (@kernel.Thm) -> @kernel.Thm raise)], x94 : @list.List[(@kernel.Term, Int64)]) -> @list.List[(InstTree, (@kernel.Thm) -> @kernel.Thm raise)] raise {
    let insts = x93
    let tmnl_1 = x94
    if @list.List::is_empty(tmnl_1) {
      insts
    } else {
      let (tm, n) = @lib.hd(tmnl_1)
      let t96 = @lib.tl(tmnl_1)
      mk_inst_trees_p(insert_into_inst_trees((tm, n, fn(x95 : @kernel.Thm) -> @kernel.Thm {
        x95
      }), insts), t96)
    }
  }
  mk_inst_trees_p(@list.List([]), tmnl).map(fn(x97 : (InstTree, (@kernel.Thm) -> @kernel.Thm raise)) -> InstTree {
    x97.0
  })
}

///|
/// `roots_of_inst_trees`
pub fn roots_of_inst_trees(x98 : @list.List[InstTree]) -> @list.List[@kernel.Term] raise {
  let trees = x98
  if @list.List::is_empty(trees) {
    @list.List([])
  } else {
    let tm_2 = match @lib.hd(trees) {
      InstTree::No_insts((tm, _)) => tm
      InstTree::Insts((tm_1, _, _)) => tm_1
    }
    roots_of_inst_trees(@lib.tl(trees)).prepend(tm_2)
  }
}

///|
/// `prove_inst_tree`
pub fn prove_inst_tree(x99 : InstTree, x100 : @kernel.Thm) -> @list.List[(@kernel.Thm, Int64)] raise {
  let tree = x99
  let th = x100
  match tree {
    InstTree::No_insts((tm, n)) => {
      if fproves(th, tm) {
        @list.List([(th, n)])
      } else {
        raise Failure("prove_inst_tree")
      }
    }
    InstTree::Insts((tm_1, n_1, insts)) => {
      if fproves(th, tm_1) {
        insts.map(fn(x101 : (InstTree, (@kernel.Thm) -> @kernel.Thm raise)) -> @list.List[(@kernel.Thm, Int64)] raise {
          let (tr, f) = x101
          prove_inst_tree(tr, f(th))
        }).flatten().prepend((th, n_1))
      } else {
        raise Failure("prove_inst_tree")
      }
    }
  }
}

///|
/// `prove_inst_trees`
pub fn prove_inst_trees(x102 : @list.List[InstTree], x103 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
  let trees = x102
  let ths = x103
  try {
    @support.sort_on_snd(@support.lcombinep(trees, ths).map((x105 : (InstTree, @kernel.Thm)) => @lib.uncurry(prove_inst_tree, x105)).flatten()).map(fn(x104 : (@kernel.Thm, Int64)) -> @kernel.Thm {
      x104.0
    })
  } catch {
    Failure(_) => raise Failure("prove_inst_trees")
    e => raise e
  }
}

///|
/// `prove_pool`
pub fn prove_pool(x106 : (@kernel.Term) -> @kernel.Thm raise, x107 : @list.List[@kernel.Term]) -> @list.List[@kernel.Thm] raise {
  let conv = x106
  let tml = x107
  let tmnl = @support.number_list(tml)
  let trees = mk_inst_trees(tmnl)
  let most_gen_terms = roots_of_inst_trees(trees)
  let ths = most_gen_terms.map(conv)
  prove_inst_trees(trees, ths)
}

///|
/// `WATERFALL`
pub fn waterfall_v1(x108 : @list.List[((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise], x109 : ((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise, x110 : (@kernel.Term, Bool)) -> @kernel.Thm raise {
  let heuristics = x108
  let induction = x109
  let (tm, _ as ind) = x110
  let conv : (@kernel.Term) -> @kernel.Thm raise = fn(x111 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x111
    proof_print_string("Doing induction on:", ())
    {
      @environment.bm_steps().val = @support.hash(fn(x112 : Int64) -> Int64 {
        (1L + x112)
      }, fn(x113 : Int64) -> Int64 {
        (1L + x113)
      }, @environment.bm_steps().val)
      ()
    }
    ignore(proof_print_term(tm_1))
    let _ = proof_print_newline(())
    let (tmil, proof) = induction((tm_1, false))
    dec_print_depth(proof(inc_print_depth(tmil).map((x114 : (@kernel.Term, Bool)) => waterfall_v1(heuristics, induction, x114))))
  }
  let _ = proof_print_newline(())
  let tree = waterfall(heuristics, (tm, ind))
  let tmil_1 = fringe_of_clause_tree(tree)
  let thl = prove_pool(conv, tmil_1.map(fn(x115 : (@kernel.Term, Bool)) -> @kernel.Term {
    x115.0
  }))
  prove_clause_tree(tree, thl)
}

///|
/// `FILTERED_WATERFALL`
pub fn filtered_waterfall_v1(x116 : @list.List[((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise], x117 : ((@kernel.Term, Bool)) -> (@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise, x118 : @list.List[(@kernel.Term, Int64)], x119 : (@kernel.Term, Bool)) -> @kernel.Thm raise {
  let heuristics = x116
  let induction = x117
  let warehouse = x118
  let (tm, _ as ind) = x119
  let conv : (@kernel.Term) -> @kernel.Thm raise = fn(x120 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x120
    let constr_check = (@environment.max_var_depth(tm_1) > 12L)
    if constr_check {
      let _ = @lib.warn(true, "Reached maximum depth!")
      raise Failure("cannot prove")
    } else {
      let heurn = try {
        @lib.assoc(tm_1, warehouse)
      } catch {
        Failure(_) => 0L
        e => raise e
      }
      let warehouse_1 = if (heurn > 0L) {
        remove_assoc(tm_1, warehouse)
      } else {
        warehouse
      }
      if (heurn > Int::to_int64(heuristics.length())) {
        @lib.warn(true, "Induction loop detected.")
        raise Failure("cannot prove")
      } else {
        proof_print_string("Doing induction on:", ())
      }
      {
        @environment.bm_steps().val = @support.hash(fn(x121 : Int64) -> Int64 {
          (1L + x121)
        }, fn(x122 : Int64) -> Int64 {
          (1L + x122)
        }, @environment.bm_steps().val)
        ()
      }
      ignore(proof_print_term(tm_1))
      let _ = proof_print_newline(())
      let (tmil, proof) = induction((tm_1, false))
      let t125 = inc_print_depth(tmil)
      let t123 = warehouse_1.prepend((tm_1, (Int::to_int64(heuristics.length()) + 1L)))
      dec_print_depth(proof(t125.map((x124 : (@kernel.Term, Bool)) => filtered_waterfall_v1(heuristics, induction, t123, x124))))
    }
  }
  let _ = proof_print_newline(())
  let tree = filtered_waterfall(heuristics, @list.List([]), (tm, ind))
  let tmil_1 = fringe_of_clause_tree(tree)
  let thl = prove_pool(conv, tmil_1.map(fn(x126 : (@kernel.Term, Bool)) -> @kernel.Term {
    x126.0
  }))
  prove_clause_tree(tree, thl)
}

///|
/// `conjuncts_heuristic`
pub fn conjuncts_heuristic(x127 : @kernel.Term, x128 : Bool) -> ((@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise)) raise {
  let (tm, _ as i) = (x127, x128)
  let tms = @support.conj_list(tm)
  if (Int::to_int64(tms.length()) == 1L) {
    raise Failure("conjuncts_heuristic")
  } else {
    (tms.map(fn(x129 : @kernel.Term) -> (@kernel.Term, Bool) {
      let tm_1 = x129
      (tm_1, i)
    }), (x130 : @list.List[@kernel.Thm]) => apply_fproof("conjuncts_heuristic", @environment.list_conj, tms, x130))
  }
}

///|
/// `refl_heuristic`
pub fn refl_heuristic(x131 : @kernel.Term, x132 : Bool) -> ((@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise)) raise {
  let (tm, _) = (x131, x132)
  try {
    let t133 = @equal.rhs(tm)
    if (@equal.lhs(tm) == t133) {
      (@list.List([]), (x135 : @list.List[@kernel.Thm]) => apply_fproof("refl_heuristic", fn(x134 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
        let _ = x134
        @kernel.refl(@equal.lhs(tm))
      }, @list.List([]), x135))
    } else {
      raise Failure("")
    }
  } catch {
    Failure(_) => raise Failure("refl_heuristic")
    e => raise e
  }
}

///|
/// `clausal_form_heuristic`
pub fn clausal_form_heuristic(x136 : @kernel.Term, x137 : Bool) -> ((@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise)) raise {
  let (tm, _ as i) = (x136, x137)
  try {
    let is_atom : (@kernel.Term) -> Bool raise = fn(x138 : @kernel.Term) -> Bool raise {
      let tm_1 = x138
      (!@clausal_form.has_boolean_args_and_result(tm_1) || (@kernel.is_var(tm_1) || @kernel.is_const(tm_1)))
    }
    let is_literal : (@kernel.Term) -> Bool raise = fn(x139 : @kernel.Term) -> Bool raise {
      let tm_2 = x139
      (is_atom(tm_2) || (@basics.is_neg(tm_2) && (try {
        is_atom(@kernel.rand(tm_2))
      } catch {
        Failure(_) => false
        e => raise e
      })))
    }
    let is_clause : (@kernel.Term) -> Bool raise = fn(x140 : @kernel.Term) -> Bool raise {
      let tm_3 = x140
      @support.disj_list(tm_3).all(is_literal)
    }
    if (@support.conj_list(tm).all(is_clause) && (!@basics.free_in(@term_syntax.parse_term("true"), tm) && !@basics.free_in(@term_syntax.parse_term("false"), tm))) {
      if @basics.is_conj(tm) {
        let tms_1 = @support.conj_list(tm)
        proof_print_string_l(result_string_l(tms_1), ())
        (tms_1.map(fn(x143 : @kernel.Term) -> (@kernel.Term, Bool) {
          let tm_4 = x143
          (tm_4, i)
        }), (x144 : @list.List[@kernel.Thm]) => apply_fproof("clausal_form_heuristic", @environment.list_conj, tms_1, x144))
      } else {
        raise Failure("")
      }
    } else {
      let th = @clausal_form.clausal_form_conv(tm)
      let tm_p = @equal.rhs(@kernel.concl(th))
      if @support.is_t(tm_p) {
        proof_print_string_l("-> Clausal Form Heuristic", ())
        (@list.List([]), (x146 : @list.List[@kernel.Thm]) => apply_fproof("clausal_form_heuristic", fn(_ : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          @bool.eqt_elim(th)
        }, @list.List([]), x146))
      } else {
        let tms_2 = @support.conj_list(tm_p)
        proof_print_string_l(result_string_l(tms_2), ())
        let t148 = @equal.sym(th)
        (tms_2.map(fn(x147 : @kernel.Term) -> (@kernel.Term, Bool) {
          let tm_5 = x147
          (tm_5, i)
        }), (x151 : @list.List[@kernel.Thm]) => apply_fproof("clausal_form_heuristic", fn(x150 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          ((x149 : @kernel.Thm) => @kernel.eq_mp(t148, x149))(@environment.list_conj(x150))
        }, tms_2, x151))
      }
    }
  } catch {
    Failure(_) => raise Failure("clausal_form_heuristic")
    e => raise e
  }
}

///|
fn[TA] result_string_l(x141 : @list.List[TA]) -> String {
  let tms = x141
  let s = Int::to_int64(tms.length())
  let plural = if (s == 1L) {
    ""
  } else {
    "s"
  }
  let t142 = (" clause" + (plural + ")"))
  ("-> Clausal Form Heuristic (" + (Int64::to_string(s) + t142))
}

///|
/// `meson_heuristic`
pub fn meson_heuristic(x152 : @list.List[@kernel.Thm], x153 : (@kernel.Term, Bool)) -> ((@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise)) raise {
  let l = x152
  let (tm, _) = x153
  try {
    let meth = @meson.meson(l.concat(@environment.rewrite_rules(())), tm)
    (@list.List([]), (x155 : @list.List[@kernel.Thm]) => apply_fproof("meson_heuristic", fn(x154 : @list.List[@kernel.Thm]) -> @kernel.Thm {
      let _ = x154
      meth
    }, @list.List([]), x155))
  } catch {
    Failure(_) => raise Failure("meson_heuristic")
    e => raise e
  }
}

///|
/// `taut_heuristic`
pub fn taut_heuristic(x156 : @kernel.Term, x157 : Bool) -> ((@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise)) raise {
  let (tm, _) = (x156, x157)
  try {
    let tautthm = @class.taut(tm)
    proof_print_string_l("-> Tautology Heuristic", ())
    (@list.List([]), (x159 : @list.List[@kernel.Thm]) => apply_fproof("taut_heuristic", fn(x158 : @list.List[@kernel.Thm]) -> @kernel.Thm {
      let _ = x158
      tautthm
    }, @list.List([]), x159))
  } catch {
    Failure(_) => raise Failure("taut_heuristic")
    e => raise e
  }
}

///|
/// `setify_heuristic`
pub fn setify_heuristic(x160 : @kernel.Term, x161 : Bool) -> ((@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise)) raise {
  let (tm, _ as i) = (x160, x161)
  try {
    if !@basics.is_disj(tm) {
      raise Failure("")
    } else {
      let tms = @support.disj_list(tm)
      let tms_p = @lib.setify(tms)
      let tm_p = @bool.list_mk_disj(tms_p)
      let t162 = Int::to_int64(tms_p.length())
      if (Int::to_int64(tms.length()) == t162) {
        raise Failure("")
      } else {
        let th = @class.taut(@bool.mk_imp(tm_p, tm))
        proof_print_string_l("-> Setify Heuristic", ())
        (@list.List([(tm_p, i)]), (x165 : @list.List[@kernel.Thm]) => apply_fproof("setify_heuristic", fn(x164 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
          ((x163 : @kernel.Thm) => @bool.mp(th, x163))(@lib.hd(x164))
        }, @list.List([tm_p]), x165))
      }
    }
  } catch {
    Failure(_) => raise Failure("setify_heuristic")
    e => raise e
  }
}

///|
fn load_steps() -> Unit {
  step_1()
  step_2()
}
