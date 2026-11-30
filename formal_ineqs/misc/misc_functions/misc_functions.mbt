// Translated from upstream Formal_ineqs/misc/misc_functions.hl; edit this file directly.

///|
/// `exception Error`
pub(all) suberror Error1 {
  Error(String, @list.List[@kernel.Term], @list.List[@kernel.Thm])
}

///|
/// `error`
pub fn[TA] error(x1 : String, x2 : @list.List[@kernel.Term], x3 : @list.List[@kernel.Thm]) -> TA raise {
  let msg = x1
  let tms = x2
  let ths = x3
  raise Error1::Error(msg, tms, ths)
}

///|
/// `error_msg`
pub fn[TA] error_msg(x4 : String) -> TA raise {
  let msg = x4
  raise Error1::Error(msg, @list.List([]), @list.List([]))
}

///|
// `error_fmt` takes an OCaml format string: not translated.

///|
/// `MY_PROVE_HYP`
pub fn my_prove_hyp(x5 : @kernel.Thm, x6 : @kernel.Thm) -> @kernel.Thm raise {
  let hyp = x5
  let th = x6
  @kernel.eq_mp(@kernel.deduct_antisym_rule(hyp, th), hyp)
}

///|
/// `MY_BETA_RULE`
pub fn my_beta_rule(x7 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x7
  fn beta(x8 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x8
    let (op, arg) = @kernel.dest_comb(tm)
    if @kernel.is_comb(op) {
      let op_th = @equal.ap_thm(beta(op), arg)
      let beta_th = @equal.beta_conv(@kernel.rand(@kernel.concl(op_th)))
      @kernel.trans(op_th, beta_th)
    } else {
      @equal.beta_conv(tm)
    }
  }
  @kernel.eq_mp(beta(@kernel.concl(th)), th)
}

///|
/// `pair_of_list`
pub fn[TA] pair_of_list(x9 : @list.List[TA]) -> ((TA, TA)) raise {
  match x9 {
    More(a, tail=More(b, tail=Empty)) => (a, b)
    _ => raise Failure("pair_of_list: list does not contain exactly two element")
  }
}

///|
/// `test`
pub fn[TA, TB] test_(x10 : Int64, x11 : (TB) -> TA raise, x12 : TB) -> ((TA, Double)) raise {
  let n = x10
  let f = x11
  let arg = x12
  let start = {
    (@lib.cpu_time.val)()
  }
  let result = f(arg)
  let i13 = Ref::{ val: 1L }
  let n14 = (n - 1L)
  while true {
    if (i13.val <= n14) {
      ()
    } else {
      break
    }
    let i = i13.val
    let _ = f(arg)
    i13.val = (i13.val + 1L)
    ()
  }
  (result, (({
    (@lib.cpu_time.val)()
  }) - start))
}

///|
/// `assert_msg`
pub fn assert_msg(x15 : Bool, x16 : String) -> Unit raise {
  let (cond, msg) = (x15, x16)
  if cond {
    ()
  } else {
    raise Failure(msg)
  }
}

///|
/// `gen_pow`
pub fn[TA] gen_pow(x17 : (TA) -> ((TA) -> TA raise) raise, x18 : TA) -> ((Int64) -> ((TA) -> TA raise) raise) raise {
  let op = x17
  let id = x18
  let op_star : (TA) -> ((TA) -> TA raise) raise = op
  fn pow(x20 : Int64, x21 : TA) -> TA raise {
    let n = x20
    let x = x21
    if (n <= 0L) {
      id
    } else {
      if (n == 1L) {
        x
      } else {
        if ((n & 1L) == 1L) {
          let t22 = pow((n - 1L), x)
          op_star(x)(t22)
        } else {
          let t = pow(@lib.lsr_int64(n, 1L), x)
          op_star(t)(t)
        }
      }
    }
  }
  fn(x23 : Int64) -> ((TA) -> TA raise) raise {
    fn(x24 : TA) -> TA raise {
      pow(x23, x24)
    }
  }
}

///|
/// `shape_list`
pub fn[TA] shape_list(x25 : Int64, x26 : @list.List[TA]) -> @list.List[@list.List[TA]] raise {
  let n = x25
  let list = x26
  if (Int::to_int64(@lib.length(list)) <= n) {
    @list.List([list])
  } else {
    let (l1, l2) = @lib.chop_list(@lib.int64_to_int(n), list)
    shape_list(n, l2).prepend(l1)
  }
}

///|
/// `my_map2`
pub fn[TA, TB, TC] my_map2(x27 : (TC) -> ((TB) -> TA raise) raise, x28 : @list.List[TC], x29 : @list.List[TB]) -> @list.List[TA] raise {
  let f = x27
  let l1 = x28
  let l2 = x29
  match l1 {
    Empty => @list.List([])
    More(h1, tail=t1) => {
      match l2 {
        Empty => @list.List([])
        More(h2, tail=t2) => {
          let t30 = my_map2(f, t1, t2)
          t30.prepend(f(h1)(h2))
        }
      }
    }
  }
}

///|
fn load_steps() -> Unit raise {
  ()
}
