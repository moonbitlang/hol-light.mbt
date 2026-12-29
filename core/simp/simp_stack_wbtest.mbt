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
  let res = run_sub_conv_d(
    SqOnceDepth,
    once_depth_sqconv,
    ss,
    4,
    true,
    th_all,
    0,
  )
  assert_eq(@kernel.concl(res), eq_xy)
}

///|
test "all five sqconv strategies handle depth-5000 ASTs without stack overflow" {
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
  let ss = ss_of_conv(
    x,
    tm => if tm == x { x_eq_y } else { raise Failure("no") },
    empty_ss,
  )
  // Single-pass strategies rewrite the leaf at depth 5000 in O(depth).
  for strat in [once_depth_sqconv, depth_sqconv, top_sweep_sqconv] {
    let th = strat(ss, 3, t)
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
  // `redepth_sqconv` and `top_depth_sqconv` re-traverse after each subterm
  // change (O(depth^2) on a single bottom rewrite): verify full depth-5000
  // traversal on `empty_ss` plus leaf-rewrite past SIMP_DEPTH_CUTOFF at depth 200.
  for strat in [redepth_sqconv, top_depth_sqconv] {
    let failed = try {
      ignore(strat(empty_ss, 3, t))
      false
    } catch {
      Failure(_) => true
      e => raise e
    }
    assert_eq(failed, true)
    let mut t200 = x
    for _ in 0..<200 {
      t200 = @kernel.mk_comb(f, t200)
    }
    let th = strat(ss, 3, t200)
    let (_, rhs) = @kernel.dest_eq(@kernel.concl(th))
    let mut cr = rhs
    for _ in 0..<200 {
      let (fr, nr) = @kernel.dest_comb(cr)
      assert_eq(fr, f)
      cr = nr
    }
    assert_eq(cr, y)
  }
}

///|
test "sqconv handles depth-1500 congruence chain without stack overflow" {
  let bty = @kernel.bool_ty
  let p = @kernel.mk_var("p", bty)
  let x = @kernel.mk_var("x", bty)
  let y = @kernel.mk_var("y", bty)
  // Build a simple monomorphic congruence rule for `p ==> q`:
  // |- (p = p') ==> (q = q') ==> ((p ==> q) = (p' ==> q'))
  let p1 = @kernel.mk_var("p1", bty)
  let q = @kernel.mk_var("q", bty)
  let q1 = @kernel.mk_var("q1", bty)
  let imp_c = @kernel.mk_const("==>", @list.List([]))
  let h_p = @kernel.assume_rule(@basics.mk_eq(p, p1))
  let h_q = @kernel.assume_rule(@basics.mk_eq(q, q1))
  let cong_th = @bool.disch(
    @basics.mk_eq(p, p1),
    @bool.disch(
      @basics.mk_eq(q, q1),
      @kernel.mk_comb_rule(@equal.ap_term(imp_c, h_p), h_q),
    ),
  )
  let depth = 1500
  let mut t = x
  for _ in 0..<depth {
    t = @bool.mk_imp(p, t)
  }
  let x_eq_y = @kernel.assume_rule(@basics.mk_eq(x, y))
  let ss_cong = ss_of_congs(@list.singleton(cong_th), empty_ss)
  let ss = ss_of_conv(
    x,
    tm => if tm == x { x_eq_y } else { raise Failure("no") },
    ss_cong,
  )
  let th = top_sweep_sqconv(ss, 3, t)
  let (_, rhs) = @kernel.dest_eq(@kernel.concl(th))
  let mut cr = rhs
  for _ in 0..<depth {
    let (l, r) = @basics.dest_imp(cr)
    assert_eq(l, p)
    cr = r
  }
  assert_eq(cr, y)
  // Also verify `once_depth_sqconv` and `depth_sqconv` on the same 1500-deep congruence chain.
  for strat in [once_depth_sqconv, depth_sqconv] {
    let th2 = strat(ss, 3, t)
    let (_, rhs2) = @kernel.dest_eq(@kernel.concl(th2))
    let mut c2 = rhs2
    for _ in 0..<depth {
      let (l, r) = @basics.dest_imp(c2)
      assert_eq(l, p)
      c2 = r
    }
    assert_eq(c2, y)
  }
}

///|
test "mk_rewrites splits 4096 conjuncts in order without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let n = 4096
  let leaves : Array[Thm] = Array(capacity=n)
  for i in 0..<n {
    let lhs = @kernel.mk_var("a_" + i.to_string(), a)
    let rhs = @kernel.mk_var("b_" + i.to_string(), a)
    leaves.push(@kernel.assume_rule(@basics.mk_eq(lhs, rhs)))
  }
  // Build a balanced conjunction tree of depth 12 (4096 leaves).
  let mut level = leaves
  while level.length() > 1 {
    let next : Array[Thm] = Array(capacity=level.length() / 2)
    for i = 0; i < level.length(); i = i + 2 {
      next.push(@bool.conj(level[i], level[i + 1]))
    }
    level = next
  }
  let rules = mk_rewrites(false, level[0], @list.List([])).to_array()
  assert_eq(rules.length(), n)
  for i in 0..<n {
    assert_eq(@kernel.concl(rules[i]), @kernel.concl(leaves[i]))
  }
}

///|
test "term_order handles depth-5000 nested terms without stack overflow" {
  let a = @kernel.mk_vartype("A")
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let depth = 5000
  let mut tx = x
  let mut ty = y
  for _ in 0..<depth {
    tx = @kernel.mk_comb(f, tx)
    ty = @kernel.mk_comb(f, ty)
  }
  assert_eq(term_order(ty, tx), true)
  assert_eq(term_order(tx, ty), false)
}

///|
test "walk_depth_sqconv matches recursive fast path across all five modes" {
  let a = @kernel.mk_vartype("A")
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let g = @kernel.mk_var("g", fa)
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let z = @kernel.mk_var("z", a)
  // f (f x) -> g y, x -> y, y -> z
  let th_xy = @kernel.assume_rule(@basics.mk_eq(x, y))
  let th_yz = @kernel.assume_rule(@basics.mk_eq(y, z))
  let th_ffx = @kernel.assume_rule(
    @basics.mk_eq(
      @kernel.mk_comb(f, @kernel.mk_comb(f, x)),
      @kernel.mk_comb(g, y),
    ),
  )
  let ss = ss_of_thms(@list.List([th_ffx, th_xy, th_yz]), empty_ss)
  let tm = @kernel.mk_comb(f, @kernel.mk_comb(f, x))
  assert_eq(
    @kernel.concl(once_depth_sqconv(ss, 3, tm)),
    @kernel.concl(walk_depth_sqconv(SqOnceDepth, once_depth_sqconv, ss, 3, tm)),
  )
  assert_eq(
    @kernel.concl(depth_sqconv(ss, 3, tm)),
    @kernel.concl(walk_depth_sqconv(SqDepth, depth_sqconv, ss, 3, tm)),
  )
  assert_eq(
    @kernel.concl(redepth_sqconv(ss, 3, tm)),
    @kernel.concl(walk_depth_sqconv(SqRedepth, redepth_sqconv, ss, 3, tm)),
  )
  assert_eq(
    @kernel.concl(top_depth_sqconv(ss, 3, tm)),
    @kernel.concl(walk_depth_sqconv(SqTopDepth, top_depth_sqconv, ss, 3, tm)),
  )
  assert_eq(
    @kernel.concl(top_sweep_sqconv(ss, 3, tm)),
    @kernel.concl(walk_depth_sqconv(SqTopSweep, top_sweep_sqconv, ss, 3, tm)),
  )
}

///|
test "rewrite_conv and simp_conv avoid O(2^K) capture retries under nested binders" {
  let a = @kernel.mk_vartype("A")
  let fa = @kernel.mk_type("fun", @list.List([a, a]))
  let f = @kernel.mk_var("f", fa)
  let c = @kernel.mk_var("c", a)
  let d = @kernel.mk_var("d", a)
  let vars : Array[@kernel.Term] = []
  let hyps : Array[@kernel.Thm] = []
  // 20 colliding assumption rewrites `v_i = c |- v_i = c` plus one active rewrite `c = d`.
  for i in 0..<20 {
    let v = @kernel.mk_var("v" + i.to_string(), a)
    vars.push(v)
    hyps.push(@kernel.assume_rule(@basics.mk_eq(v, c)))
  }
  hyps.push(@kernel.assume_rule(@basics.mk_eq(c, d)))
  // Build `\v0. \v1. ... \v19. f c` (where none of v0..v19 should be captured)
  // and `\v0. \v1. ... \v19. f v0` (where v0 is bound and must stay v0, not rewrite to c/d).
  let mut tm_rewrite = @kernel.mk_comb(f, c)
  let mut tm_bound = @kernel.mk_comb(f, vars[0])
  let mut want_rewrite = @kernel.mk_comb(f, d)
  for i = vars.length() - 1; i >= 0; i = i - 1 {
    tm_rewrite = @kernel.mk_abs(vars[i], tm_rewrite)
    tm_bound = @kernel.mk_abs(vars[i], tm_bound)
    want_rewrite = @kernel.mk_abs(vars[i], want_rewrite)
  }
  let thl = @list.List(hyps)
  let r1 = pure_rewrite_conv(thl)(tm_rewrite)
  assert_eq(@kernel.dest_eq(@kernel.concl(r1)).1, want_rewrite)
  let r2 = pure_rewrite_conv(thl)(tm_bound)
  assert_eq(@kernel.dest_eq(@kernel.concl(r2)).1, tm_bound)
  let s1 = pure_simp_conv(thl)(tm_rewrite)
  assert_eq(@kernel.dest_eq(@kernel.concl(s1)).1, want_rewrite)
  let s2 = pure_simp_conv(thl)(tm_bound)
  assert_eq(@kernel.dest_eq(@kernel.concl(s2)).1, tm_bound)
}
