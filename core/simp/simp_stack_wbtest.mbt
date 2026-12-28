// Regression tests verifying iterative simplification loops in `simp` run in
// bounded call-stack space on wasm-gc (default stack).

///|
fn simp_counter_conv(steps : Int32) -> Conv {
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
test "top_depth_sqconv handles 10000 same-node rewrites without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let x = @kernel.mk_var("x", a)
  let ss = ss_of_conv(x, simp_counter_conv(10000), empty_ss)
  let th = top_depth_sqconv(ss, 4, x)
  assert_eq(@kernel.concl(th), @kernel.concl(@kernel.refl(x)))
}

///|
test "redepth_sqconv handles 10000 same-node rewrites without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let x = @kernel.mk_var("x", a)
  let ss = ss_of_conv(x, simp_counter_conv(10000), empty_ss)
  let th = redepth_sqconv(ss, 4, x)
  assert_eq(@kernel.concl(th), @kernel.concl(@kernel.refl(x)))
}

///|
test "top_sweep_sqconv handles 10000 same-node rewrites without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let fx = @kernel.mk_comb(f, x)
  let x_eq_y = @kernel.assume_rule(@basics.mk_eq(x, y))
  let counter = simp_counter_conv(10000)
  let ss1 = ss_of_conv(
    fx,
    tm => if tm == fx { counter(tm) } else { raise Failure("no") },
    empty_ss,
  )
  let ss = ss_of_conv(
    x,
    tm => if tm == x { x_eq_y } else { raise Failure("no") },
    ss1,
  )
  let th = top_sweep_sqconv(ss, 4, fx)
  assert_eq(@kernel.dest_eq(@kernel.concl(th)).1, @kernel.mk_comb(f, y))
}

///|
test "run_sub_conv handles deep congruence premise chain without stack overflow" {
  let bty = @kernel.bool_ty
  let fty = @kernel.mk_type("fun", @list.List([bty, bty]))
  let f = @kernel.mk_var("f", fty)
  let x = @kernel.mk_var("x", bty)
  let y = @kernel.mk_var("y", bty)
  let z = @kernel.mk_var("z", bty)
  let fz = @kernel.mk_comb(f, z)
  let eq_xy = @basics.mk_eq(x, y)
  let eq_fz = @basics.mk_eq(fz, fz)
  // Build `|- (x = y) -> (f z = f z) -> ... -> (f z = f z) -> (x = y)` with
  // 1000 monomorphic trivial premises after one rewritten `x = y` premise.
  let mut th = @kernel.assume_rule(eq_xy)
  for _ in 0..<1000 {
    th = @bool.disch(eq_fz, th)
  }
  let th_all = @bool.disch(eq_xy, th)
  let x_eq_y = @kernel.assume_rule(eq_xy)
  let ss = ss_of_conv(
    x,
    tm => if tm == x { x_eq_y } else { raise Failure("no") },
    empty_ss,
  )
  let res = run_sub_conv(once_depth_sqconv, ss, 4, true, th_all)
  assert_eq(@kernel.concl(res), eq_xy)
}
