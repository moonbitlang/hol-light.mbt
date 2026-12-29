// Regression tests verifying iterative conversionals in `equal` run in bounded
// call-stack space on wasm-gc (default stack).

///|
fn step_counter_conv(steps : Int32) -> Conv {
  let rem = Ref::{ val: steps, }
  tm => {
    if rem.val <= 0 {
      raise Failure("done")
    }
    rem.val = rem.val - 1
    @kernel.refl(tm)
  }
}

///|
test "repeatc handles 10000 iterations without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let x = @kernel.mk_var("x", a)
  let th = repeatc(step_counter_conv(10000))(x)
  assert_eq(@kernel.concl(th), @kernel.concl(@kernel.refl(x)))
}

///|
test "every_conv handles 10000 conversions without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let x = @kernel.mk_var("x", a)
  let convs = @list.repeat(10000, all_conv)
  let th = every_conv(convs)(x)
  assert_eq(@kernel.concl(th), @kernel.concl(@kernel.refl(x)))
}

///|
test "first_conv handles 10000 alternatives without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let x = @kernel.mk_var("x", a)
  let convs = @list.repeat(10000, no_conv).concat(@list.singleton(all_conv))
  let th = first_conv(convs)(x)
  assert_eq(@kernel.concl(th), @kernel.concl(@kernel.refl(x)))
}

///|
test "first_conv preserves error semantics" {
  let a = @kernel.mk_vartype("A")
  let x = @kernel.mk_var("x", a)
  let empty_err = try {
    ignore(first_conv(@list.List([])))
    ""
  } catch {
    Failure(msg) => msg
    e => raise e
  }
  assert_eq(empty_err, "end_itlist")
  let last_err = try {
    ignore(
      first_conv(@list.List([no_conv, _ => raise Failure("last_failure")]))(x),
    )
    ""
  } catch {
    Failure(msg) => msg
    e => raise e
  }
  assert_eq(last_err, "last_failure")
}

///|
test "redepth_conv and top_depth_conv handle 10000 same-node re-entries" {
  let a = @kernel.mk_vartype("A")
  let x = @kernel.mk_var("x", a)
  let th1 = redepth_conv(step_counter_conv(10000))(x)
  assert_eq(@kernel.concl(th1), @kernel.concl(@kernel.refl(x)))
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let fx = @kernel.mk_comb(f, x)
  // Trigger subterm rewrite + top-level re-entry repeatedly in top_depth_conv.
  let sub_count = Ref::{ val: 5000, }
  let top_count = Ref::{ val: 5000, }
  let c : Conv = tm => {
    if tm == x && sub_count.val > 0 {
      sub_count.val = sub_count.val - 1
      @kernel.refl(tm)
    } else if tm == fx && top_count.val > 0 && sub_count.val < top_count.val {
      top_count.val = top_count.val - 1
      @kernel.refl(tm)
    } else {
      raise Failure("stop")
    }
  }
  let th2 = top_depth_conv(c)(fx)
  assert_eq(@kernel.concl(th2), @kernel.concl(@kernel.refl(fx)))
  assert_eq(sub_count.val, 0)
  assert_eq(top_count.val, 0)
}

///|
test "path_conv handles deep right-nested path without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let x = @kernel.mk_var("x", a)
  let depth = 5000
  let mut t = x
  for _ in 0..<depth {
    t = @kernel.mk_comb(f, t)
  }
  let sb = StringBuilder(capacity=depth)
  for _ in 0..<depth {
    sb.write_char('r')
  }
  let y = @kernel.mk_var("y", a)
  let x_eq_y = @kernel.assume_rule(@basics.mk_eq(x, y))
  let th = path_conv(sb.to_string(), _ => x_eq_y)(t)
  let (lhs, rhs) = @kernel.dest_eq(@kernel.concl(th))
  // Walk down both spines iteratively to avoid kernel recursive Eq on depth 5000.
  let mut cl = lhs
  let mut cr = rhs
  for _ in 0..<depth {
    let (fl, nl) = @kernel.dest_comb(cl)
    let (fr, nr) = @kernel.dest_comb(cr)
    assert_eq(fl, f)
    assert_eq(fr, f)
    cl = nl
    cr = nr
  }
  assert_eq(cl, x)
  assert_eq(cr, y)
}

///|
test "path_conv handles binder capture fallback inside multi-step path" {
  let a = @kernel.mk_vartype("A")
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let body = @kernel.mk_comb(f, x)
  let abs_tm = @kernel.mk_abs(x, body)
  // Produce a theorem whose hypothesis mentions `x` so `abs_rule(x, _)` fails
  // on the first attempt and retries with a renamed bound variable.
  let c : Conv = tm => {
    let hyp_eq = @kernel.assume_rule(@basics.mk_eq(x, y))
    if tm == x {
      hyp_eq
    } else {
      @kernel.refl(tm)
    }
  }
  let th = path_conv("br", c)(abs_tm)
  let (lhs, rhs) = @kernel.dest_eq(@kernel.concl(th))
  assert_eq(@basics.aconv(lhs, abs_tm), true)
  assert_eq(@basics.aconv(rhs, abs_tm), true)
}

///|
test "all five depth conversions handle depth-5000 ASTs without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let depth = 5000
  let mut t = x
  for _ in 0..<depth {
    t = @kernel.mk_comb(f, t)
  }
  let x_eq_y = @kernel.assume_rule(@basics.mk_eq(x, y))
  let rw : Conv = tm => if tm == x { x_eq_y } else { raise Failure("no") }
  for
    c in [
      once_depth_conv(rw),
      depth_conv(rw),
      redepth_conv(rw),
      top_depth_conv(rw),
      top_sweep_conv(rw),
    ] {
    let th = c(t)
    let (lhs, rhs) = @kernel.dest_eq(@kernel.concl(th))
    let mut cl = lhs
    let mut cr = rhs
    for _ in 0..<depth {
      let (fl, nl) = @kernel.dest_comb(cl)
      let (fr, nr) = @kernel.dest_comb(cr)
      assert_eq(fl, f)
      assert_eq(fr, f)
      cl = nl
      cr = nr
    }
    assert_eq(cl, x)
    assert_eq(cr, y)
  }
}

///|
test "depth_binop_conv handles depth-4000 right-nested tree without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let op_ty = @kernel.mk_type(
    "fun",
    @list.List([a, @kernel.mk_type("fun", @list.List([a, a]))]),
  )
  let op = @kernel.mk_var("op", op_ty)
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let depth = 4000
  let mut t = x
  for _ in 0..<depth {
    t = @kernel.mk_comb(@kernel.mk_comb(op, x), t)
  }
  let x_eq_y = @kernel.assume_rule(@basics.mk_eq(x, y))
  let th = depth_binop_conv(op, _ => x_eq_y)(t)
  let (_, rhs) = @kernel.dest_eq(@kernel.concl(th))
  let mut cr = rhs
  for _ in 0..<depth {
    let (l, r) = @basics.dest_binop(op, cr)
    assert_eq(l, y)
    cr = r
  }
  assert_eq(cr, y)
}

///|
test "walk_depth_qconv matches recursive fast path on nested redexes" {
  let a = @kernel.mk_vartype("A")
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let id_fn = @kernel.mk_abs(y, y)
  // (\y. y) ((\y. y) (f ((\y. y) x)))
  let inner = @kernel.mk_comb(id_fn, x)
  let mid = @kernel.mk_comb(id_fn, @kernel.mk_comb(f, inner))
  let tm = @kernel.mk_comb(id_fn, mid)
  assert_eq(
    @kernel.concl(once_depth_conv(beta_conv)(tm)),
    @kernel.concl(try_conv(t => walk_depth_qconv(OnceDepth, beta_conv, t))(tm)),
  )
  assert_eq(
    @kernel.concl(depth_conv(beta_conv)(tm)),
    @kernel.concl(try_conv(t => walk_depth_qconv(Depth, beta_conv, t))(tm)),
  )
  assert_eq(
    @kernel.concl(redepth_conv(beta_conv)(tm)),
    @kernel.concl(try_conv(t => walk_depth_qconv(Redepth, beta_conv, t))(tm)),
  )
  assert_eq(
    @kernel.concl(top_depth_conv(beta_conv)(tm)),
    @kernel.concl(try_conv(t => walk_depth_qconv(TopDepth, beta_conv, t))(tm)),
  )
  assert_eq(
    @kernel.concl(top_sweep_conv(beta_conv)(tm)),
    @kernel.concl(try_conv(t => walk_depth_qconv(TopSweep, beta_conv, t))(tm)),
  )
}

///|
test "pat_conv handles deep pattern and term without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let v = @kernel.mk_var("v", a)
  let depth = 1000
  let mut t = x
  let mut p = v
  for _ in 0..<depth {
    t = @kernel.mk_comb(f, t)
    p = @kernel.mk_comb(f, p)
  }
  let pat = @kernel.mk_abs(v, p)
  let x_eq_y = @kernel.assume_rule(@basics.mk_eq(x, y))
  let th = pat_conv(pat, _ => x_eq_y)(t)
  let (lhs, rhs) = @kernel.dest_eq(@kernel.concl(th))
  let mut cl = lhs
  let mut cr = rhs
  for _ in 0..<depth {
    let (fl, nl) = @kernel.dest_comb(cl)
    let (fr, nr) = @kernel.dest_comb(cr)
    assert_eq(fl, f)
    assert_eq(fr, f)
    cl = nl
    cr = nr
  }
  assert_eq(cl, x)
  assert_eq(cr, y)
}
