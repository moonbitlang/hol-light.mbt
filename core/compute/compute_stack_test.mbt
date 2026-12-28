// Regression tests verifying `cbv_conv` and `weak_cbv_conv` run in bounded
// call-stack space on deep reductions (no mutual-recursion overflow).

///|
/// Build `(\f0. (\f1. ... (\fn. fn true) (\x. f_{n-1} (f_{n-1} x)) ...) (\x. !x))`.
/// The input term has depth O(n), while evaluating it performs 2^n applications
/// of boolean negation (`~`), exercising O(2^n) `cbv_wk`/`cbv_up` transitions.
fn deep_cbv_term(n : Int32) -> @kernel.Term raise {
  let bty = @kernel.bool_ty
  let fty = @basics.mk_fun_ty(bty, bty)
  let x = @kernel.mk_var("x", bty)
  let not_c = @kernel.mk_const("~", @list.List([]))
  let true_c = @kernel.mk_const("T", @list.List([]))
  let fs : Array[@kernel.Term] = []
  for i in 0..<=n {
    fs.push(@kernel.mk_var("f" + i.to_string(), fty))
  }
  let mut body = @kernel.mk_comb(fs[n], true_c)
  for i = n; i >= 1; i = i - 1 {
    let prev = fs[i - 1]
    let dbl = @kernel.mk_abs(x, @kernel.mk_comb(prev, @kernel.mk_comb(prev, x)))
    body = @kernel.mk_comb(@kernel.mk_abs(fs[i], body), dbl)
  }
  let base = @kernel.mk_abs(x, @kernel.mk_comb(not_c, x))
  @kernel.mk_comb(@kernel.mk_abs(fs[0], body), base)
}

///|
test "cbv_conv handles deep reductions without overflowing the stack" {
  let cs = @compute.bool_compset(())
  let t = deep_cbv_term(12)
  let th = @compute.cbv_conv(cs)(t)
  assert_eq(@kernel.hyp(th), @list.List([]))
  let (l, r) = @kernel.dest_eq(@kernel.concl(th))
  assert_eq(l, t)
  assert_eq(r, @kernel.mk_const("T", @list.List([])))
}

///|
test "weak_cbv_conv handles deep reductions without overflowing the stack" {
  let cs = @compute.bool_compset(())
  let t = deep_cbv_term(12)
  let th = @compute.weak_cbv_conv(cs)(t)
  assert_eq(@kernel.hyp(th), @list.List([]))
  let (l, r) = @kernel.dest_eq(@kernel.concl(th))
  assert_eq(l, t)
  assert_eq(r, @kernel.mk_const("T", @list.List([])))
}

///|
test "cbv_conv reduces deeply under a binder (strong / strong_up)" {
  let cs = @compute.bool_compset(())
  let y = @kernel.mk_var("y", @kernel.bool_ty)
  let t = @kernel.mk_abs(y, deep_cbv_term(12))
  let th = @compute.cbv_conv(cs)(t)
  assert_eq(@kernel.hyp(th), @list.List([]))
  let (l, r) = @kernel.dest_eq(@kernel.concl(th))
  assert_eq(l, t)
  assert_eq(r, @kernel.mk_abs(y, @kernel.mk_const("T", @list.List([]))))
}

///|
test "cbv_conv handles deeply nested input term (from_term)" {
  let cs = @compute.bool_compset(())
  let not_c = @kernel.mk_const("~", @list.List([]))
  let mut t = @kernel.mk_const("T", @list.List([]))
  for _ in 0..<4000 {
    t = @kernel.mk_comb(not_c, t)
  }
  let th = @compute.cbv_conv(cs)(t)
  assert_eq(@kernel.hyp(th), @list.List([]))
  let (_, r) = @kernel.dest_eq(@kernel.concl(th))
  assert_eq(r, @kernel.mk_const("T", @list.List([])))
}
