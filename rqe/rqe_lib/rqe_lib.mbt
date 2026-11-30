// Translated from upstream Rqe/rqe_lib.ml; edit this file directly.

///|
/// `+=`
pub fn op_plus_eq(x1 : Ref[Int64], x2 : Int64) -> Unit raise {
  let a = x1
  let b = x2
  {
    a.val = (a.val + b)
    ()
  }
}

///|
/// `+.=`
pub fn op_plus_dot_eq(x3 : Ref[Double], x4 : Double) -> Unit raise {
  let a = x3
  let b = x4
  {
    a.val = (a.val + b)
    ()
  }
}

///|
/// `ptime`
pub fn[TA, TB] ptime(x5 : (TB) -> TA raise, x6 : TB) -> ((TA, Double)) raise {
  let f = x5
  let x = x6
  let start_time = {
    (@lib.cpu_time.val)()
  }
  try {
    let result = f(x)
    let finish_time = {
      (@lib.cpu_time.val)()
    }
    let total_time = (finish_time - start_time)
    (result, total_time)
  } catch {
    e => {
      let finish_time_1 = {
        (@lib.cpu_time.val)()
      }
      let total_time_1 = (finish_time_1 - start_time)
      @pp.std_formatter.print_string(("Failed after (user) CPU time of " + (@lib.string_of_float(total_time_1) + ": ")))
      raise e
    }
  }
}

///|
/// `mappair`
pub fn[TA, TB, TC, TD] mappair(x7 : (TC) -> TA raise, x8 : (TD) -> TB raise, x9 : @list.List[(TC, TD)]) -> @list.List[(TA, TB)] raise {
  let f = x7
  let g = x8
  let l = x9
  let (a, b) = @lib.unzip(l)
  let la = @lib.map(f, a)
  let lb = @lib.map(g, b)
  @lib.zip(la, lb)
}

///|
/// `insertat`
pub fn[TA] insertat(x10 : Int64, x11 : TA, x12 : @list.List[TA]) -> @list.List[TA] raise {
  let i = x10
  let x = x11
  let l = x12
  if (i == 0L) {
    l.prepend(x)
  } else {
    match l {
      Empty => raise Failure("insertat: list too short for position to exist")
      More(h, tail=t) => insertat((i - 1L), x, t).prepend(h)
    }
  }
}

///|
/// `allcombs`
pub fn[TA, TB] allcombs(x13 : (TB) -> ((TB) -> TA raise) raise, x14 : @list.List[TB]) -> @list.List[TA] raise {
  let f = x13
  let l = x14
  match l {
    Empty => @list.List([])
    More(h, tail=t) => {
      let t15 = allcombs(f, t)
      @lib.map(f(h), t).concat(t15)
    }
  }
}

///|
/// `assoc_list`
pub fn[TA, TB : Eq + @lib.OCompare + @lib.OHash] assoc_list(x16 : @list.List[TB], x17 : @list.List[(TB, TA)]) -> @list.List[TA] raise {
  let keys = x16
  let assl = x17
  match keys {
    Empty => @list.List([])
    More(h, tail=t) => {
      let t18 = assoc_list(t, assl)
      t18.prepend(@lib.assoc(h, assl))
    }
  }
}

///|
/// `add_to_list`
pub fn[TA] add_to_list(x19 : Ref[@list.List[TA]], x20 : @list.List[TA]) -> Unit raise {
  let l1 = x19
  let l2 = x20
  {
    l1.val = (l1.val).concat(l2)
    ()
  }
}

///|
/// `list`
pub fn[TA] list(x21 : TA) -> @list.List[TA] raise {
  let x = x21
  @list.List([x])
}

///|
/// `ith`
pub fn[TA] ith(x22 : Int64, x23 : @list.List[TA]) -> TA raise {
  let i = x22
  let l = x23
  if (i == 0L) {
    @lib.hd(l)
  } else {
    let t24 = @lib.tl(l)
    ith((i - 1L), t24)
  }
}

///|
/// `rev_ith`
pub fn[TA] rev_ith(x25 : Int64, x26 : @list.List[TA]) -> TA raise {
  let i = x25
  let l = x26
  ith(((Int::to_int64(@lib.length(l)) - i) - 1L), l)
}

///|
/// `get_index`
pub fn[TA] get_index(x27 : (TA) -> Bool raise, x28 : @list.List[TA]) -> Int64 raise {
  let p = x27
  let l = x28
  get_index_l(p, l, 0L)
}

///|
fn[TB] get_index_l(x29 : (TB) -> Bool raise, x30 : @list.List[TB], x31 : Int64) -> Int64 raise {
  let p_1 = x29
  let l_1 = x30
  let n = x31
  match l_1 {
    Empty => raise Failure("get_index")
    More(h, tail=t) => {
      if p_1(h) {
        n
      } else {
        get_index_l(p_1, t, (n + 1L))
      }
    }
  }
}

///|
/// `bindex`
pub fn[TA] bindex(x32 : (TA) -> Bool raise, x33 : @list.List[TA]) -> Int64 raise {
  let p = x32
  let l = x33
  bindex_l(p, l, 0L)
}

///|
fn[TB] bindex_l(x34 : (TB) -> Bool raise, x35 : @list.List[TB], x36 : Int64) -> Int64 raise {
  let p_1 = x34
  let l_1 = x35
  let i = x36
  match l_1 {
    Empty => raise Failure("bindex: not found")
    More(h, tail=t) => {
      if p_1(h) {
        i
      } else {
        bindex_l(p_1, t, (i + 1L))
      }
    }
  }
}

///|
/// `cons`
pub fn[TA] cons(x37 : TA, x38 : @list.List[TA]) -> @list.List[TA] raise {
  let x = x37
  let y = x38
  y.prepend(x)
}

///|
/// `swap_lists`
pub fn[TA] swap_lists_v1(x39 : @list.List[@list.List[TA]], x40 : @list.List[@list.List[TA]]) -> @list.List[@list.List[TA]] raise {
  let l = x39
  let store = x40
  match l {
    Empty => store
    More(h, tail=t) => {
      let store_p = @lib.map2(cons, h, store)
      swap_lists_v1(t, store_p)
    }
  }
}

///|
/// `swap_lists`
pub fn[TA] swap_lists(x41 : @list.List[@list.List[TA]]) -> @list.List[@list.List[TA]] raise {
  let l = x41
  let n = Int::to_int64(@lib.length(@lib.hd(l)))
  let l_p = swap_lists_v1(l, @lib.replicate(@list.List([]), @lib.int64_to_int(n)))
  @lib.map(fn(x42 : @list.List[TA]) -> @list.List[TA] raise {
    @lib.rev(x42)
  }, l_p)
}

///|
/// `fst3`
pub fn[TA, TB, TC] fst3(x43 : TA, x44 : TB, x45 : TC) -> TA raise {
  let (a, _, _) = (x43, x44, x45)
  a
}

///|
/// `snd3`
pub fn[TA, TB, TC] snd3(x46 : TB, x47 : TA, x48 : TC) -> TA raise {
  let (_, a, _) = (x46, x47, x48)
  a
}

///|
/// `thd3`
pub fn[TA, TB, TC] thd3(x49 : TB, x50 : TC, x51 : TA) -> TA raise {
  let (_, _, a) = (x49, x50, x51)
  a
}

///|
/// `odd`
pub fn odd(x52 : Int64) -> Bool raise {
  let n = x52
  (@lib.mod_int64(n, 2L) == 1L)
}

///|
/// `even`
pub fn even(x53 : Int64) -> Bool raise {
  let n = x53
  (@lib.mod_int64(n, 2L) == 0L)
}

///|
/// `dest_var_or_const`
pub fn dest_var_or_const(x54 : @kernel.Term) -> ((String, @kernel.HolType)) raise {
  let t = x54
  match t {
    @kernel.Term::Var(s, ty) => (s, ty)
    @kernel.Term::Const(s_1, ty_1) => (s_1, ty_1)
    _ => raise Failure("not a var or const")
  }
}

///|
/// `can_match`
pub fn can_match(x55 : @kernel.Term, x56 : @kernel.Term) -> Bool raise {
  let t1 = x55
  let t2 = x56
  try {
    let (n1, _) = dest_var_or_const(t1)
    let (n2, _) = dest_var_or_const(t2)
    ((n1 == n2) && @lib.can((x57 : @kernel.Term) => @drule.term_match(@list.List([]), t1, x57), t2))
  } catch {
    Failure(_) => false
    e => raise e
  }
}

///|
/// `dest_quant`
pub fn dest_quant(x58 : @kernel.Term) -> ((@kernel.Term, @kernel.Term)) raise {
  let tm = x58
  if @basics.is_forall(tm) {
    @basics.dest_forall(tm)
  } else {
    if @basics.is_exists(tm) {
      @basics.dest_exists(tm)
    } else {
      raise Failure("dest_quant: not a quantified term")
    }
  }
}

///|
/// `get_binop`
pub fn get_binop(x59 : @kernel.Term) -> ((@kernel.Term, @kernel.Term, @kernel.Term)) raise {
  let tm = x59
  try {
    let (f, r) = @kernel.dest_comb(tm)
    let (xop, l) = @kernel.dest_comb(f)
    (xop, l, r)
  } catch {
    Failure(_) => raise Failure("get_binop")
    e => raise e
  }
}

///|
fn load_steps() -> Unit raise {
  ()
}
