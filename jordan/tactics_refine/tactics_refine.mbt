// Translated from upstream Jordan/tactics_refine.ml; edit this file directly.

///|
/// labels_flag
fn step_1() -> Unit raise {
  labels_flag_c.set(Ref::{ val: false })
}

///|
let labels_flag_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("labels_flag")

///|
/// `labels_flag`
pub fn labels_flag() -> Ref[Bool] {
  labels_flag_c.get()
}

///|
/// LABEL_ALL_TAC
fn step_2() -> Unit raise {
  let mk_label : (@list.List[String]) -> String raise = fn(x1 : @list.List[String]) -> String raise {
    let avoid = x1
    fn mk_one_label(x2 : Int64, x3 : @list.List[String]) -> String raise {
      let i = x2
      let avoid_1 = x3
      let label = ("Z-" + Int64::to_string(i))
      if !@lib.mem(label, avoid_1) {
        label
      } else {
        mk_one_label((i + 1L), avoid_1)
      }
    }
    mk_one_label(0L, avoid)
  }
  label_all_tac_c.set(fn(x11 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let (asl_1, w) = x11
    let aslp = Ref::{ val: asl_1 }
    let i12 = Ref::{ val: 0L }
    let n13 = (Int::to_int64(@lib.length(asl_1)) - 1L)
    while true {
      if (i12.val <= n13) {
        ()
      } else {
        break
      }
      let i_2 = i12.val
      {
        aslp.val = ((x4, x5) => update_label_l(mk_label, x4, x5))(i_2, aslp.val)
        ()
      }
      i12.val = (i12.val + 1L)
      ()
    }
    @tactics.all_tac((aslp.val, w))
  })
}

///|
let label_all_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("LABEL_ALL_TAC")

///|
/// `LABEL_ALL_TAC`
pub fn label_all_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (label_all_tac_c.get())(x)
}

///|
fn[TB] f_at_i_l(x6 : (TB) -> TB raise, x7 : Int64, x8 : @list.List[TB]) -> @list.List[TB] raise {
  let f = x6
  let j = x7
  match x8 {
    Empty => @list.List([])
    More(a, tail=b) => {
      if (j == 0L) {
        b.prepend(f(a))
      } else {
        f_at_i_l(f, (j - 1L), b).prepend(a)
      }
    }
  }
}

///|
fn[TA] update_label_l(mk_label : (@list.List[String]) -> String raise, x4 : Int64, x5 : @list.List[(String, TA)]) -> @list.List[(String, TA)] raise {
  let i_1 = x4
  let asl = x5
  let avoid_2 = @lib.map(fn(x9 : (String, TA)) -> String raise {
    x9.0
  }, asl)
  let current = @lib.el(@lib.int64_to_int(i_1), avoid_2)
  let new_label = mk_label(avoid_2)
  if (Int::to_int64(@lib.string_length(current)) > 0L) {
    asl
  } else {
    f_at_i_l(fn(x10 : (String, TA)) -> (String, TA) raise {
      let (_, y) = x10
      (new_label, y)
    }, i_1, asl)
  }
}

///|
/// EVERY_STEP_TAC
fn step_3() -> Unit raise {
  every_step_tac_c.set(Ref::{ val: @tactics.all_tac })
}

///|
let every_step_tac_c : @lib.Cell[Ref[@tactics.Tactic]] = @lib.Cell::new("EVERY_STEP_TAC")

///|
/// `EVERY_STEP_TAC`
pub fn every_step_tac() -> Ref[@tactics.Tactic] {
  every_step_tac_c.get()
}

///|
/// `e`
pub fn e(x14 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) -> @tactics.Goalstack raise {
  let tac = x14
  @tactics.refine(@tactics.by(@tactics.valid(if labels_flag().val {
    @tactics.then_tac(@tactics.then_tac(tac, every_step_tac().val), label_all_tac)
  } else {
    tac
  })))
}

///|
/// `has_stv`
pub fn has_stv(x15 : @kernel.Term) -> Bool raise {
  let t = x15
  let typ = @kernel.type_vars_in_term(t)
  @lib.can((x17 : @list.List[@kernel.HolType]) => @lib.find(fn(x16 : @kernel.HolType) -> Bool raise {
    let ty = x16
    (@kernel.is_vartype(ty) && (@lib.ocaml_string_get(@kernel.dest_vartype(ty), 0) == '?'))
  }, x17), typ)
}

///|
/// `prove_by_refinement`
pub fn prove_by_refinement_v1(x18 : @kernel.Term, x19 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise]) -> @kernel.Thm raise {
  let (t, _ as tacl) = (x18, x19)
  if (Int::to_int64(@lib.length(@kernel.frees(t))) > 0L) {
    raise Failure("prove_by_refinement: free vars")
  } else {
    if has_stv(t) {
      raise Failure("prove_by_refinement: has stv")
    } else {
      let gstate = @tactics.mk_goalstate((@list.List([]), t))
      let (_, sgs, just) = @lib.rev_itlist(fn(x20 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise, x21 : ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        let tac = x20
        let gs = x21
        @tactics.by(if labels_flag().val {
          @tactics.then_tac(@tactics.then_tac(tac, every_step_tac().val), label_all_tac)
        } else {
          tac
        })(gs)
      }, tacl, gstate)
      let th = if @list.List::is_empty(sgs) {
        just(@tactics.null_inst, @list.List([]))
      } else {
        raise Failure("BY_REFINEMENT_PROOF: Unsolved goals")
      }
      let t_p = @kernel.concl(th)
      if (t_p == t) {
        th
      } else {
        try {
          @kernel.eq_mp(@equal.alpha_rule(t_p, t), th)
        } catch {
          Failure(_) => raise Failure("prove_by_refinement: generated wrong theorem")
          e => raise e
        }
      }
    }
  }
}

///|
/// saved_thm
fn step_4() -> Unit raise {
  saved_thm_c.set(Ref::{ val: @lib.hashtbl_create(300) })
}

///|
let saved_thm_c : @lib.Cell[Ref[@lib.OHashtbl[@kernel.Term, @kernel.Thm]]] = @lib.Cell::new("saved_thm")

///|
/// `saved_thm`
pub fn saved_thm() -> Ref[@lib.OHashtbl[@kernel.Term, @kernel.Thm]] {
  saved_thm_c.get()
}

///|
/// `save_thm`
pub fn save_thm(x22 : @kernel.Thm) -> Unit raise {
  let thm = x22
  let t23 = @kernel.concl(thm)
  @lib.hashtbl_add(saved_thm().val, t23, thm)
}

///|
/// `mem_thm`
pub fn mem_thm(x24 : @kernel.Term) -> Bool raise {
  let tm = x24
  @lib.hashtbl_mem(saved_thm().val, tm)
}

///|
/// `remove_thm`
pub fn remove_thm(x25 : @kernel.Term) -> Unit raise {
  let tm = x25
  @lib.hashtbl_remove(saved_thm().val, tm)
}

///|
/// `find_thm`
pub fn find_thm(x26 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x26
  @lib.hashtbl_find(saved_thm().val, tm)
}

///|
/// old_prove
fn step_5() -> Unit raise {
  old_prove_c.set(fn(x27 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x27.0, x27.1)
  })
}

///|
let old_prove_c : @lib.Cell[((@kernel.Term, @tactics.Tactic)) -> @kernel.Thm raise] = @lib.Cell::new("old_prove")

///|
/// `old_prove`
pub fn old_prove(x : (@kernel.Term, @tactics.Tactic)) -> @kernel.Thm raise {
  (old_prove_c.get())(x)
}

///|
/// old_prove_by_refinement
fn step_6() -> Unit raise {
  old_prove_by_refinement_c.set(fn(x28 : (@kernel.Term, @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise])) -> @kernel.Thm raise {
    prove_by_refinement_v1(x28.0, x28.1)
  })
}

///|
let old_prove_by_refinement_c : @lib.Cell[((@kernel.Term, @list.List[@tactics.Tactic])) -> @kernel.Thm raise] = @lib.Cell::new("old_prove_by_refinement")

///|
/// `old_prove_by_refinement`
pub fn old_prove_by_refinement(x : (@kernel.Term, @list.List[@tactics.Tactic])) -> @kernel.Thm raise {
  (old_prove_by_refinement_c.get())(x)
}

///|
/// fast_load
fn step_7() -> Unit raise {
  fast_load_c.set(Ref::{ val: true })
}

///|
let fast_load_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("fast_load")

///|
/// `fast_load`
pub fn fast_load() -> Ref[Bool] {
  fast_load_c.get()
}

///|
/// `set_fast_load`
pub fn set_fast_load(x29 : String) -> Unit raise {
  let file_name = x29
  {
    fast_load().val = true
    ()
  }
  load_thm(file_name)
}

///|
/// `set_slow_load`
pub fn set_slow_load(x30 : Unit) -> Unit raise {
  let _ = x30
  {
    fast_load().val = false
    ()
  }
}

///|
/// `prove`
pub fn prove(x31 : @kernel.Term, x32 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) -> @kernel.Thm raise {
  let (x, tac) = (x31, x32)
  if fast_load().val {
    try {
      find_thm(x)
    } catch {
      failure => old_prove((x, tac))
    }
  } else {
    let t = old_prove((x, tac))
    save_thm(t)
    t
  }
}

///|
/// `prove_by_refinement`
pub fn prove_by_refinement(x33 : @kernel.Term, x34 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise]) -> @kernel.Thm raise {
  let (x, tacl) = (x33, x34)
  if fast_load().val {
    try {
      find_thm(x)
    } catch {
      failure => old_prove_by_refinement((x, tacl))
    }
  } else {
    let t = old_prove_by_refinement((x, tacl))
    save_thm(t)
    t
  }
}

///|
/// Jordan/tactics_refine.ml:105
fn step_8() -> Unit raise {
  if false {
    set_fast_load("thm.dump")
  } else {
    {
      fast_load().val = false
      ()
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
}
