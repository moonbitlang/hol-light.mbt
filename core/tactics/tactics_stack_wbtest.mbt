// Regression tests verifying iterative tacticals and `seqapply` in `tactics`
// run in bounded call-stack space on wasm-gc (default stack).

///|
fn balanced_conj_true(depth : Int32) -> Term raise {
  if depth <= 0 {
    @kernel.mk_const("T", @list.List([]))
  } else {
    let sub = balanced_conj_true(depth - 1)
    @bool.mk_conj(sub, sub)
  }
}

///|
fn countdown_tac(steps : Int32) -> Tactic {
  let rem = Ref::{ val: steps, }
  g => {
    if rem.val <= 0 {
      raise Failure("done")
    }
    rem.val = rem.val - 1
    all_tac(g)
  }
}

///|
test "every handles 5000 tactics without stack overflow" {
  let truth = @bool.thm("TRUTH")
  let t = @kernel.mk_const("T", @list.List([]))
  let tacs = @lib.replicate(all_tac, 5000).concat(
    @list.singleton(accept_tac(truth)),
  )
  let th = prove(t, every(tacs))
  assert_eq(@kernel.concl(th), t)
}

///|
test "replicate_tac handles 5000 steps without stack overflow" {
  let truth = @bool.thm("TRUTH")
  let t = @kernel.mk_const("T", @list.List([]))
  let th = prove(t, then_tac(replicate_tac(5000, all_tac), accept_tac(truth)))
  assert_eq(@kernel.concl(th), t)
}

///|
test "first handles 10000 alternatives without stack overflow" {
  let truth = @bool.thm("TRUTH")
  let t = @kernel.mk_const("T", @list.List([]))
  let tacs = @lib.replicate(no_tac, 10000).concat(
    @list.singleton(accept_tac(truth)),
  )
  let th = prove(t, first(tacs))
  assert_eq(@kernel.concl(th), t)
}

///|
test "first preserves empty and last-failure semantics" {
  let t = @kernel.mk_const("T", @list.List([]))
  let empty_tac = first(@list.List([]))
  let empty_err = try {
    ignore(empty_tac((@list.List([]), t)))
    ""
  } catch {
    Failure(msg) => msg
    e => raise e
  }
  assert_eq(empty_err, "end_itlist")
  let last_err = try {
    ignore(
      first(@list.List([no_tac, fail_tac("last_tac_err")]))((@list.List([]), t)),
    )
    ""
  } catch {
    Failure(msg) => msg
    e => raise e
  }
  assert_eq(last_err, "last_tac_err")
}

///|
test "repeat_tac handles 5000 single-subgoal steps without stack overflow" {
  let truth = @bool.thm("TRUTH")
  let t = @kernel.mk_const("T", @list.List([]))
  let th = prove(
    t,
    then_tac(repeat_tac(countdown_tac(5000)), accept_tac(truth)),
  )
  assert_eq(@kernel.concl(th), t)
}

///|
test "repeat_tac and seqapply handle 4096 subgoals without stack overflow" {
  let truth = @bool.thm("TRUTH")
  let w = balanced_conj_true(12)
  let th = prove(w, then_tac(repeat_tac(conj_tac), accept_tac(truth)))
  assert_eq(@kernel.concl(th), w)
}

///|
test "every preserves right-associative depth-first evaluation order" {
  let truth = @bool.thm("TRUTH")
  let t = @kernel.mk_const("T", @list.List([]))
  let w = @bool.mk_conj(t, t)
  let trace : Array[String] = []
  let mark = (label : String) => {
    let tac : Tactic = g => {
      trace.push(label)
      all_tac(g)
    }
    tac
  }
  let th = prove(
    w,
    every(@list.List([conj_tac, mark("a"), mark("b"), accept_tac(truth)])),
  )
  assert_eq(@kernel.concl(th), w)
  // Right-associative `conj_tac THEN (a THEN (b THEN accept))` runs a, b on
  // subgoal 1 before running a, b on subgoal 2.
  assert_eq(trace, ["a", "b", "a", "b"])
}

///|
test "first_tcl and every_tcl handle deep chains without stack overflow" {
  let truth = @bool.thm("TRUTH")
  let t = @kernel.mk_const("T", @list.List([]))
  let ftcl = first_tcl(
    @lib.replicate(no_then, 10000).concat(@list.singleton(all_then)),
  )
  let th1 = prove(t, ftcl(th => accept_tac(th))(truth))
  assert_eq(@kernel.concl(th1), t)
  let etcl = every_tcl(@lib.replicate(all_then, 5000))
  let th2 = prove(t, etcl(th => accept_tac(th))(truth))
  assert_eq(@kernel.concl(th2), t)
}
