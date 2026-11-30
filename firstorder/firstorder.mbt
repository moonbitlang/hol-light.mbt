// Translated from upstream firstorder.ml; edit this file directly.

///|
/// copverb
fn step_1() -> Unit raise {
  copverb_c.set(Ref::{ val: false, })
}

///|
let copverb_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("copverb")

///|
/// `copverb`
pub fn copverb() -> Ref[Bool] {
  copverb_c.get()
}

///|
/// `%>`
pub fn[TA, TB, TC] op_percent_gt(
  x1 : (TC) -> TB raise,
  x2 : (TB) -> TA raise,
  x3 : TC,
) -> TA raise {
  let f = x1
  let g = x2
  let x = x3
  g(f(x))
}

///|
/// `%`
pub fn[TA, TB, TC] op_percent(
  x4 : (TB) -> TA raise,
  x5 : (TC) -> TB raise,
  x6 : TC,
) -> TA raise {
  let f = x4
  let g = x5
  let x = x6
  f(g(x))
}

///|
/// `const`
pub fn[TA, TB] const_(x7 : TA, x8 : TB) -> TA raise {
  let x = x7
  x
}

///|
/// `>>=`
pub fn[TA, TB] op_gt_gt_eq(x9 : TB?, x10 : (TB) -> TA? raise) -> TA? raise {
  let x = x9
  let f = x10
  match x {
    None => None
    Some(y) => f(y)
  }
}

///|
/// `mapn`
pub fn[TA, TB] mapn(x11 : (TB) -> TA raise, x12 : (TB, TB)) -> (TA, TA) raise {
  let f = x11
  let (x, y) = x12
  let t13 = f(y)
  (f(x), t13)
}

///|
/// `cons`
pub fn[TA] cons(x14 : TA, x15 : @list.List[TA]) -> @list.List[TA] raise {
  let x = x14
  let l = x15
  l.prepend(x)
}

///|
/// `list_rest`
pub fn[TA] list_rest(
  x16 : @list.List[TA],
) -> @list.List[(TA, (@list.List[TA], @list.List[TA]))] raise {
  let l = x16
  go_l(@list.List([]), l)
}

///|
fn[TB] go_l(
  x17 : @list.List[TB],
  x18 : @list.List[TB],
) -> @list.List[(TB, (@list.List[TB], @list.List[TB]))] raise {
  let acc = x17
  match x18 {
    More(x, tail=xs) => go_l(acc.prepend(x), xs).prepend((x, (acc, xs)))
    Empty => @list.List([])
  }
}

///|
/// `nth_rest`
pub fn[TA] nth_rest(
  x19 : Int64,
) -> ((@list.List[TA]) -> (TA, (@list.List[TA], @list.List[TA])) raise) raise {
  let n = x19
  (x24 : @list.List[TA]) => go_l_1(@list.List([]), n, x24)
}

///|
fn[TB] go_l_1(
  x21 : @list.List[TB],
  x22 : Int64,
  x23 : @list.List[TB],
) -> (TB, (@list.List[TB], @list.List[TB])) raise {
  let acc = x21
  let i = x22
  match x23 {
    More(x, tail=xs) if i > 0L => go_l_1(acc.prepend(x), (i - 1L), xs)
    More(x_1, tail=xs_1) if i == 0L => (x_1, (@lib.rev(acc), xs_1))
    _ => raise Failure("nth_rest")
  }
}

///|
/// `insert_at`
pub fn[TA] insert_at(
  x25 : Int64,
  x26 : TA,
  x27 : @list.List[TA],
) -> @list.List[TA] raise {
  let i = x25
  let elem = x26
  let l = x27
  fn go(
    x28 : @list.List[TA],
    x29 : (Int64, @list.List[TA]),
  ) -> @list.List[TA] raise {
    let acc = x28
    match x29 {
      (0L, xs) => @lib.rev_append(acc, xs.prepend(elem))
      (n, Empty) => raise Failure("insert_at")
      (n_1, More(x, tail=xs_1)) =>
        go(acc.prepend(x), ((n_1 - 1L), xs_1))
    }
  }
  go(@list.List([]), (i, l))
}

///|
/// `take_drop`
pub fn[TA] take_drop(
  x30 : Int64,
) -> ((@list.List[TA]) -> (@list.List[TA], @list.List[TA]) raise) raise {
  let n = x30
  (x35 : @list.List[TA]) => go_l_2(@list.List([]), n, x35)
}

///|
fn[TB] go_l_2(
  x32 : @list.List[TB],
  x33 : Int64,
  x34 : @list.List[TB],
) -> (@list.List[TB], @list.List[TB]) raise {
  let acc = x32
  let i = x33
  match x34 {
    Empty if i > 0L => raise Failure("take_drop")
    More(x, tail=xs) if i > 0L => go_l_2(acc.prepend(x), (i - 1L), xs)
    xs_1 => (@lib.rev(acc), xs_1)
  }
}

///|
/// `take`
pub fn[TA] take(x36 : Int64, x37 : @list.List[TA]) -> @list.List[TA] raise {
  let n = x36
  let l = x37
  take_drop(n)(l).0
}

///|
/// `findi`
pub fn[TA] findi(
  x38 : (Int64) -> ((TA) -> Bool raise) raise,
  x39 : @list.List[TA],
) -> (Int64, TA) raise {
  let p = x38
  let l = x39
  fn loop_(x40 : Int64, x41 : @list.List[TA]) -> (Int64, TA) raise {
    let n = x40
    match x41 {
      Empty => raise @lib.NotFound
      More(h, tail=t) =>
        if p(n)(h) {
          (n, h)
        } else {
          loop_((n + 1L), t)
        }
    }
  }
  loop_(0L, l)
}

///|
/// `concat_map`
pub fn[TA, TB] concat_map(
  x42 : (TB) -> @list.List[TA] raise,
  x43 : @list.List[TB],
) -> @list.List[TA] raise {
  let f = x42
  let l = x43
  @lib.flat(@lib.map(f, l))
}

///|
/// fsum
fn step_2() -> Unit raise {
  fsum_c.set(x49 => {
    @lib.fold_left(
      fn(x46 : Double, x47 : Double) -> Double raise {
        let s48 = (fn(x44 : Double) -> ((Double) -> Double raise) raise {
          fn(x45 : Double) -> Double raise { x44 + x45 }
        })(x46)
        s48(x47)
      },
      0.0,
      x49,
    )
  })
}

///|
let fsum_c : @lib.Cell[(@list.List[Double]) -> Double raise] = @lib.Cell::new(
  "fsum",
)

///|
/// `fsum`
pub fn fsum(x : @list.List[Double]) -> Double raise {
  fsum_c.get()(x)
}

///|
/// `last`
pub fn[TA] last(x50 : @list.List[TA]) -> TA raise {
  match x50 {
    Empty => raise Failure("last")
    More(h, tail=Empty) => h
    More(h_1, tail=t) => last(t)
  }
}

///|
/// `union1`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] union1(
  x51 : @list.List[TA],
  x52 : @list.List[TA],
) -> @list.List[TA] raise {
  let x = x51
  let y = x52
  match x {
    Empty => y
    More(h, tail=t) =>
      if @lib.mem(h, y) {
        union1(t, y)
      } else {
        union1(t, y).prepend(h)
      }
  }
}

///|
/// `union2`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] union2(
  x53 : @list.List[TA],
  x54 : @list.List[TA],
) -> @list.List[TA] raise {
  let x = x53
  let y = x54
  match x {
    Empty => y
    More(h, tail=t) =>
      if @lib.mem(h, y) {
        union1(t, y)
      } else {
        union2(t, y.prepend(h))
      }
  }
}

///|
/// `fold_right1`
pub fn[TA] fold_right1(
  x55 : (TA) -> ((TA) -> TA raise) raise,
  x56 : @list.List[TA],
) -> TA raise {
  let f = x55
  match x56 {
    More(x, tail=Empty) => x
    More(x_1, tail=xs) => {
      let t57 = fold_right1(f, xs)
      f(x_1)(t57)
    }
    Empty => raise Failure("fold_right1")
  }
}

///|
/// `fold_left_map`
pub fn[TA, TB, TC] fold_left_map(
  x58 : (TA) -> ((TC) -> (TA, TB) raise) raise,
  x59 : TA,
) -> ((@list.List[TC]) -> (TA, @list.List[TB]) raise) raise {
  let f = x58
  let acc = x59
  x63 => {
    @lib.fold_left(
      fn(x61 : (TA, @list.List[TB]), x62 : TC) -> (TA, @list.List[TB]) raise {
        let (acc_1, ys) = x61
        let x = x62
        let (acc_p, y) = f(acc_1)(x)
        (acc_p, ys.prepend(y))
      },
      (acc, @list.List([])),
      x63,
    )
  }
}

///|
/// `fold_right_map`
pub fn[TA, TB, TC] fold_right_map(
  x64 : (TA) -> ((TC) -> (TA, TB) raise) raise,
  x65 : TA,
  x66 : @list.List[TC],
) -> (TA, @list.List[TB]) raise {
  let f = x64
  let acc = x65
  let xs = x66
  @lib.itlist(
    fn(x67 : TC, x68 : (TA, @list.List[TB])) -> (TA, @list.List[TB]) raise {
      let x = x67
      let (acc_1, ys) = x68
      let (acc_p, y) = f(acc_1)(x)
      (acc_p, ys.prepend(y))
    },
    xs,
    (acc, @list.List([])),
  )
}

///|
/// `fold_map`
pub fn[TA, TB, TC] fold_map(
  x69 : (TA) -> ((TC) -> (TA, TB) raise) raise,
  x70 : TA,
  x71 : @list.List[TC],
) -> (TA, @list.List[TB]) raise {
  let f = x69
  let sf = x70
  let l = x71
  let (sf_1, rev) = fold_left_map(f, sf)(l)
  (sf_1, @lib.rev(rev))
}

///|
/// `filter_map`
pub fn[TA, TB] filter_map(
  x72 : (TB) -> TA? raise,
  x73 : @list.List[TB],
) -> @list.List[TA] raise {
  let f = x72
  match x73 {
    Empty => @list.List([])
    More(x, tail=xs) =>
      match f(x) {
        None => filter_map(f, xs)
        Some(y) => filter_map(f, xs).prepend(y)
      }
  }
}

///|
/// `exists_unique`
pub fn[TA] exists_unique(
  x74 : (TA) -> Bool raise,
  x75 : @list.List[TA],
) -> Bool raise {
  let p = x74
  let l = x75
  fn go(x76 : Bool, x77 : @list.List[TA]) -> Bool raise {
    let acc = x76
    match x77 {
      Empty => acc
      More(x, tail=xs) =>
        if p(x) {
          if acc {
            false
          } else {
            go(true, xs)
          }
        } else {
          go(acc, xs)
        }
    }
  }
  go(false, l)
}

///|
let reset_vars_c : @lib.Cell[(Unit) -> Unit raise] = @lib.Cell::new(
  "reset_vars",
)

///|
/// `reset_vars`
pub fn reset_vars(x : Unit) -> Unit raise {
  reset_vars_c.get()(x)
}

///|
let fol_of_var_c : @lib.Cell[(@kernel.Term) -> Int64 raise] = @lib.Cell::new(
  "fol_of_var",
)

///|
/// `fol_of_var`
pub fn fol_of_var(x : @kernel.Term) -> Int64 raise {
  fol_of_var_c.get()(x)
}

///|
let hol_of_var_c : @lib.Cell[
  (Int64) -> ((@kernel.HolType) -> @kernel.Term raise) raise,
] = @lib.Cell::new("hol_of_var")

///|
/// `hol_of_var`
pub fn hol_of_var(x : Int64) -> ((@kernel.HolType) -> @kernel.Term raise) raise {
  hol_of_var_c.get()(x)
}

///|
/// reset_vars, fol_of_var, hol_of_var
fn step_3() -> Unit raise {
  let vstore = Ref::{ val: @list.List([]), }
  let gstore = Ref::{ val: @list.List([]), }
  let vcounter = Ref::{ val: 0L, }
  let inc_vcounter : (Unit) -> Int64 raise = fn(x78 : Unit) -> Int64 raise {
    let _ = x78
    let n = vcounter.val
    let m = (n + 1L)
    {
      vcounter.val = m
      ()
    }
    n
  }
  let reset_vars : (Unit) -> Unit raise = fn(x79 : Unit) -> Unit raise {
    let _ = x79
    {
      vstore.val = @list.List([])
      ()
    }
    {
      gstore.val = @list.List([])
      ()
    }
    vcounter.val = 0L
    ()
  }
  let fol_of_var : (@kernel.Term) -> Int64 raise = fn(
    x80 : @kernel.Term,
  ) -> Int64 raise {
    let v = x80
    @lib.assoc(v, vstore.val) catch {
      Failure(_) => {
        let n_1 = inc_vcounter(())
        if copverb().val {
          let t81 = @printer.string_of_type(@kernel.type_of(v))
          let t82 = @printer.string_of_term(v)
          @pp.std_formatter.print_string(
            "fol_of_var: " +
            t82 +
            " (ty = " +
            t81 +
            ") <- " +
            Int64::to_string(n_1) +
            "\n",
          )
          @pp.std_formatter.print_flush()
          ()
        } else {
          ()
        }
        {
          vstore.val = vstore.val.prepend((v, n_1))
          ()
        }
        n_1
      }
      e => raise e
    }
  }
  let hol_of_var : (Int64) -> ((@kernel.HolType) -> @kernel.Term raise) raise = fn(
    x83 : Int64,
  ) -> ((@kernel.HolType) -> @kernel.Term raise) raise {
    let v_1 = x83
    fn(x84 : @kernel.HolType) -> @kernel.Term raise {
      let ty = x84
      @lib.rev_assoc(v_1, gstore.val) catch {
        Failure(_) => {
          let gv = @basics.genvar(ty)
          {
            gstore.val = gstore.val.prepend((gv, v_1))
            ()
          }
          gv
        }
        e => raise e
      }
    }
  }
  let (reset_vars_1, fol_of_var_1, hol_of_var_1) = (
    reset_vars, fol_of_var, hol_of_var,
  )
  reset_vars_c.set(reset_vars_1)
  fol_of_var_c.set(fol_of_var_1)
  hol_of_var_c.set(hol_of_var_1)
}

///|
let reset_consts_c : @lib.Cell[(Unit) -> Unit raise] = @lib.Cell::new(
  "reset_consts",
)

///|
/// `reset_consts`
pub fn reset_consts(x : Unit) -> Unit raise {
  reset_consts_c.get()(x)
}

///|
let fol_of_const_c : @lib.Cell[(@kernel.Term) -> Int64 raise] = @lib.Cell::new(
  "fol_of_const",
)

///|
/// `fol_of_const`
pub fn fol_of_const(x : @kernel.Term) -> Int64 raise {
  fol_of_const_c.get()(x)
}

///|
let hol_of_const_c : @lib.Cell[(Int64) -> @kernel.Term raise] = @lib.Cell::new(
  "hol_of_const",
)

///|
/// `hol_of_const`
pub fn hol_of_const(x : Int64) -> @kernel.Term raise {
  hol_of_const_c.get()(x)
}

///|
/// reset_consts, fol_of_const, hol_of_const
fn step_4() -> Unit raise {
  let (reset_consts, fol_of_const, hol_of_const) = (
    @meson.reset_consts, @meson.fol_of_const, @meson.hol_of_const,
  )
  reset_consts_c.set(reset_consts)
  fol_of_const_c.set(fol_of_const)
  hol_of_const_c.set(hol_of_const)
}

///|
/// `fol_of_term`
pub fn fol_of_term(
  x85 : @list.List[@kernel.Term],
  x86 : @list.List[@kernel.Term],
  x87 : @kernel.Term,
) -> @meson.FolTerm raise {
  let env = x85
  let consts = x86
  let tm = x87
  if @kernel.is_var(tm) && !@lib.mem(tm, consts) {
    @meson.FolTerm::Fvar(fol_of_var(tm))
  } else {
    let (f, args) = @basics.strip_comb(tm)
    if @lib.mem(f, env) {
      raise Failure("fol_of_term: higher order")
    } else {
      let ff = fol_of_const(f)
      @meson.FolTerm::Fnapp(
        ff,
        @lib.map((x88 : @kernel.Term) => fol_of_term(env, consts, x88), args),
      )
    }
  }
}

///|
/// `fol_of_atom`
pub fn fol_of_atom(
  x89 : @list.List[@kernel.Term],
  x90 : @list.List[@kernel.Term],
  x91 : @kernel.Term,
) -> (Int64, @list.List[@meson.FolTerm]) raise {
  let env = x89
  let consts = x90
  let tm = x91
  let (f, args) = @basics.strip_comb(tm)
  if @lib.mem(f, env) {
    raise Failure("fol_of_atom: higher order")
  } else {
    let ff = fol_of_const(f)
    (ff, @lib.map((x92 : @kernel.Term) => fol_of_term(env, consts, x92), args))
  }
}

///|
/// `fol_of_literal`
pub fn fol_of_literal(
  x93 : @list.List[@kernel.Term],
  x94 : @list.List[@kernel.Term],
  x95 : @kernel.Term,
) -> (Int64, @list.List[@meson.FolTerm]) raise {
  let env = x93
  let consts = x94
  let tm = x95
  try {
    let tm_p = @basics.dest_neg(tm)
    let (p, a) = fol_of_atom(env, consts, tm_p)
    ((-(p)), a)
  } catch {
    Failure(_) => fol_of_atom(env, consts, tm)
    e => raise e
  }
}

///|
/// `fol_of_form`
pub fn fol_of_form(
  x96 : @list.List[@kernel.Term],
  x97 : @list.List[@kernel.Term],
  x98 : @kernel.Term,
) -> @meson.FolForm raise {
  let env = x96
  let consts = x97
  let tm = x98
  try {
    let (v, bod) = @basics.dest_forall(tm)
    let fv = fol_of_var(v)
    let fbod = fol_of_form(
      env.prepend(v),
      @lib.subtract(consts, @list.List([v])),
      bod,
    )
    @meson.FolForm::Forallq(fv, fbod)
  } catch {
    Failure(_) =>
      try {
        let (l, r) = @basics.dest_conj(tm)
        let fl = fol_of_form(env, consts, l)
        let fr = fol_of_form(env, consts, r)
        @meson.FolForm::Conj(fl, fr)
      } catch {
        Failure(_) =>
          try {
            let (l_1, r_1) = @basics.dest_disj(tm)
            let fl_1 = fol_of_form(env, consts, l_1)
            let fr_1 = fol_of_form(env, consts, r_1)
            @meson.FolForm::Disj(fl_1, fr_1)
          } catch {
            Failure(_) => @meson.FolForm::Atom(fol_of_literal(env, consts, tm))
            e => raise e
          }
        e => raise e
      }
    e => raise e
  }
}

///|
/// `hol_of_term`
pub fn hol_of_term(
  x99 : @kernel.HolType,
  x100 : @meson.FolTerm,
) -> @kernel.Term raise {
  let ty = x99
  let tm = x100
  match tm {
    @meson.FolTerm::Fvar(v) => hol_of_var(v)(ty)
    @meson.FolTerm::Fnapp(f, args) => hol_of_atom(f, args)
  }
}

///|
/// `hol_of_atom`
pub fn hol_of_atom(
  x101 : Int64,
  x102 : @list.List[@meson.FolTerm],
) -> @kernel.Term raise {
  let (f_1, args_1) = (x101, x102)
  let f_p = hol_of_const(f_1)
  let tys = @lib.splitlist(@basics.dest_fun_ty, @kernel.type_of(f_p)).0
  let t103 = Int::to_int64(@lib.length(tys))
  if Int::to_int64(@lib.length(args_1)) <= t103 {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:217:4")
  }
  let tys_p = take(Int::to_int64(@lib.length(args_1)), tys)
  @basics.list_mk_comb(f_p, @lib.list_map2(hol_of_term, tys_p, args_1))
}

///|
/// `hol_of_literal`
pub fn hol_of_literal(
  x104 : Int64,
  x105 : @list.List[@meson.FolTerm],
) -> @kernel.Term raise {
  let (p, args) = (x104, x105)
  if p < 0L {
    @bool.mk_neg(hol_of_atom((-(p)), args))
  } else {
    hol_of_atom(p, args)
  }
}

///|
/// fol_of_hol_clauses
fn step_5() -> Unit raise {
  let fol_of_hol_clause : (@kernel.Thm) -> @list.List[
    (
      (
        @list.List[(Int64, @list.List[@meson.FolTerm])],
        (Int64, @list.List[@meson.FolTerm]),
      ),
      (Int64, @kernel.Thm),
    ),
  ] raise = fn(
    x114 : @kernel.Thm,
  ) -> @list.List[
    (
      (
        @list.List[(Int64, @list.List[@meson.FolTerm])],
        (Int64, @list.List[@meson.FolTerm]),
      ),
      (Int64, @kernel.Thm),
    ),
  ] raise {
    let th_1 = x114
    let lconsts = @kernel.freesl(@kernel.hyp(th_1))
    let tm = @kernel.concl(th_1)
    let hlits = @basics.disjuncts(tm)
    let flits = @lib.map(
      (x115 : @kernel.Term) => fol_of_literal(@list.List([]), lconsts, x115),
      hlits,
    )
    let basics = mk_contraposes_l(0L, th_1, @list.List([]), flits, @list.List([]))
    if @lib.forall(
        fn(x116 : (Int64, @list.List[@meson.FolTerm])) -> Bool raise {
          let (p, _) = x116
          p < 0L
        },
        flits,
      ) {
      basics.prepend(
        (
          (
            @lib.map(
              fn(
                x117 : (Int64, @list.List[@meson.FolTerm]),
              ) -> (Int64, @list.List[@meson.FolTerm]) raise {
                @meson.mk_negated(x117.0, x117.1)
              },
              flits,
            ),
            (1L, @list.List([])),
          ),
          (-1L, th_1),
        ),
      )
    } else {
      basics
    }
  }
  fol_of_hol_clauses_c.set(fn(
    x118 : @list.List[@kernel.Thm],
  ) -> @list.List[
    (
      Int64,
      @list.List[
        (
          (
            @list.List[(Int64, @list.List[@meson.FolTerm])],
            (Int64, @list.List[@meson.FolTerm]),
          ),
          (Int64, @kernel.Thm),
        ),
      ],
    ),
  ] raise {
    let thms = x118
    let rawrules = @lib.itlist(
      fn(
        x123 : @kernel.Thm,
        x124 : @list.List[
          (
            (
              @list.List[(Int64, @list.List[@meson.FolTerm])],
              (Int64, @list.List[@meson.FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ],
      ) -> @list.List[
        (
          (
            @list.List[(Int64, @list.List[@meson.FolTerm])],
            (Int64, @list.List[@meson.FolTerm]),
          ),
          (Int64, @kernel.Thm),
        ),
      ] raise {
        (fn(
          x121 : @list.List[
            (
              (
                @list.List[(Int64, @list.List[@meson.FolTerm])],
                (Int64, @list.List[@meson.FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ],
        ) -> ((
          @list.List[
            (
              (
                @list.List[(Int64, @list.List[@meson.FolTerm])],
                (Int64, @list.List[@meson.FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ],
        ) -> @list.List[
          (
            (
              @list.List[(Int64, @list.List[@meson.FolTerm])],
              (Int64, @list.List[@meson.FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ] raise) raise {
          fn(
            x122 : @list.List[
              (
                (
                  @list.List[(Int64, @list.List[@meson.FolTerm])],
                  (Int64, @list.List[@meson.FolTerm]),
                ),
                (Int64, @kernel.Thm),
              ),
            ],
          ) -> @list.List[
            (
              (
                @list.List[(Int64, @list.List[@meson.FolTerm])],
                (Int64, @list.List[@meson.FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ] raise {
            ((
              x119 : @list.List[
                (
                  (
                    @list.List[(Int64, @list.List[@meson.FolTerm])],
                    (Int64, @list.List[@meson.FolTerm]),
                  ),
                  (Int64, @kernel.Thm),
                ),
              ],
              x120 : @list.List[
                (
                  (
                    @list.List[(Int64, @list.List[@meson.FolTerm])],
                    (Int64, @list.List[@meson.FolTerm]),
                  ),
                  (Int64, @kernel.Thm),
                ),
              ],
            ) => @lib.union_eq(eqt_l, x119, x120))(x121, x122)
          }
        })(fol_of_hol_clause(x123))(x124)
      },
      thms,
      @list.List([]),
    )
    let prs = @lib.setify(
      @lib.map(
        fn(
          x129 : (
            (
              @list.List[(Int64, @list.List[@meson.FolTerm])],
              (Int64, @list.List[@meson.FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ) -> Int64 raise {
          (fn(
            x127 : (
              @list.List[(Int64, @list.List[@meson.FolTerm])],
              (Int64, @list.List[@meson.FolTerm]),
            ),
          ) -> Int64 raise {
            (fn(x125 : (Int64, @list.List[@meson.FolTerm])) -> Int64 raise {
              x125.0
            })(
              (fn(
                x126 : (
                  @list.List[(Int64, @list.List[@meson.FolTerm])],
                  (Int64, @list.List[@meson.FolTerm]),
                ),
              ) -> (Int64, @list.List[@meson.FolTerm]) raise {
                x126.1
              })(x127),
            )
          })(
            (fn(
              x128 : (
                (
                  @list.List[(Int64, @list.List[@meson.FolTerm])],
                  (Int64, @list.List[@meson.FolTerm]),
                ),
                (Int64, @kernel.Thm),
              ),
            ) -> (
              @list.List[(Int64, @list.List[@meson.FolTerm])],
              (Int64, @list.List[@meson.FolTerm]),
            ) raise {
              x128.0
            })(x129),
          )
        },
        rawrules,
      ),
    )
    let prules = @lib.map(
      fn(
        x130 : Int64,
      ) -> (
        Int64,
        @list.List[
          (
            (
              @list.List[(Int64, @list.List[@meson.FolTerm])],
              (Int64, @list.List[@meson.FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ],
      ) raise {
        let t_1 = x130
        (
          t_1,
          @lib.filter(
            fn(
              x137 : (
                (
                  @list.List[(Int64, @list.List[@meson.FolTerm])],
                  (Int64, @list.List[@meson.FolTerm]),
                ),
                (Int64, @kernel.Thm),
              ),
            ) -> Bool raise {
              (fn(
                x135 : (
                  @list.List[(Int64, @list.List[@meson.FolTerm])],
                  (Int64, @list.List[@meson.FolTerm]),
                ),
              ) -> Bool raise {
                (fn(x133 : (Int64, @list.List[@meson.FolTerm])) -> Bool raise {
                  (fn(x131 : Int64) -> Bool raise { t_1 == x131 })(
                    (fn(
                      x132 : (Int64, @list.List[@meson.FolTerm]),
                    ) -> Int64 raise {
                      x132.0
                    })(x133),
                  )
                })(
                  (fn(
                    x134 : (
                      @list.List[(Int64, @list.List[@meson.FolTerm])],
                      (Int64, @list.List[@meson.FolTerm]),
                    ),
                  ) -> (Int64, @list.List[@meson.FolTerm]) raise {
                    x134.1
                  })(x135),
                )
              })(
                (fn(
                  x136 : (
                    (
                      @list.List[(Int64, @list.List[@meson.FolTerm])],
                      (Int64, @list.List[@meson.FolTerm]),
                    ),
                    (Int64, @kernel.Thm),
                  ),
                ) -> (
                  @list.List[(Int64, @list.List[@meson.FolTerm])],
                  (Int64, @list.List[@meson.FolTerm]),
                ) raise {
                  x136.0
                })(x137),
              )
            },
            rawrules,
          ),
        )
      },
      prs,
    )
    let srules = @lib.sort(
      fn(
        x138 : (
          Int64,
          @list.List[
            (
              (
                @list.List[(Int64, @list.List[@meson.FolTerm])],
                (Int64, @list.List[@meson.FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ],
        ),
        x139 : (
          Int64,
          @list.List[
            (
              (
                @list.List[(Int64, @list.List[@meson.FolTerm])],
                (Int64, @list.List[@meson.FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ],
        ),
      ) -> Bool raise {
        let (p_1, _) = x138
        let (q, _) = x139
        let t140 = Int64::abs(q)
        Int64::abs(p_1) <= t140
      },
      prules,
    )
    srules
  })
}

///|
let fol_of_hol_clauses_c : @lib.Cell[
  (@list.List[@kernel.Thm]) -> @list.List[
    (
      Int64,
      @list.List[
        (
          (
            @list.List[(Int64, @list.List[@meson.FolTerm])],
            (Int64, @list.List[@meson.FolTerm]),
          ),
          (Int64, @kernel.Thm),
        ),
      ],
    ),
  ] raise,
] = @lib.Cell::new("fol_of_hol_clauses")

///|
/// `fol_of_hol_clauses`
pub fn fol_of_hol_clauses(
  x : @list.List[@kernel.Thm],
) -> @list.List[
  (
    Int64,
    @list.List[
      (
        (
          @list.List[(Int64, @list.List[@meson.FolTerm])],
          (Int64, @list.List[@meson.FolTerm]),
        ),
        (Int64, @kernel.Thm),
      ),
    ],
  ),
] raise {
  fol_of_hol_clauses_c.get()(x)
}

///|
fn[TA : Eq + @lib.OCompare + @lib.OHash, TB : Eq + @lib.OCompare + @lib.OHash] eqt_l(
  x106 : (TA, (TB, @kernel.Thm)),
  x107 : (TA, (TB, @kernel.Thm)),
) -> Bool raise {
  let (a1, (b1, c1)) = x106
  let (a2, (b2, c2)) = x107
  a1 == a2 && b1 == b2 && @basics.equals_thm(c1, c2)
}

///|
fn[TC, TD] mk_contraposes_l(
  x108 : Int64,
  x109 : TD,
  x110 : @list.List[(Int64, TC)],
  x111 : @list.List[(Int64, TC)],
  x112 : @list.List[((@list.List[(Int64, TC)], (Int64, TC)), (Int64, TD))],
) -> @list.List[((@list.List[(Int64, TC)], (Int64, TC)), (Int64, TD))] raise {
  let n = x108
  let th = x109
  let used = x110
  let unused = x111
  let sofar = x112
  match unused {
    Empty => sofar
    More(h, tail=t) => {
      let nw = (
        (
          @lib.map(
            fn(x113 : (Int64, TC)) -> (Int64, TC) raise {
              @meson.mk_negated(x113.0, x113.1)
            },
            used.concat(t),
          ),
          h,
        ),
        (n, th),
      )
      mk_contraposes_l(
        (n + 1L),
        th,
        used.concat(@list.List([h])),
        t,
        sofar.prepend(nw),
      )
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
}
