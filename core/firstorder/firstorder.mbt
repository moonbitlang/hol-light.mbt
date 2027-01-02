// Port of upstream firstorder.ml: first-order formula/clause translation utilities.

///|
using @kernel {type HolType, type Term, type Thm}

///|
using @list {type List}

///|
using @meson {type FolForm, type FolTerm}

///|
type FolLit = (Int64, List[FolTerm])

///|
type FolRule = ((List[FolLit], FolLit), (Int64, Thm))

///|
let copverb_ref : Ref[Bool] = { val: false, }

///|
/// `copverb`
pub fn copverb() -> Ref[Bool] {
  copverb_ref
}

///|
/// `%`
pub fn[TA, TB, TC] op_percent(
  f : (TB) -> TA raise,
  g : (TC) -> TB raise,
  x : TC,
) -> TA raise {
  f(g(x))
}

///|
/// `const`
pub fn[TA, TB] const_(x : TA, _ : TB) -> TA {
  x
}

///|
/// `>>=`
pub fn[TA, TB] op_gt_gt_eq(x : TB?, f : (TB) -> TA? raise) -> TA? raise {
  match x {
    None => None
    Some(y) => f(y)
  }
}

///|
/// `mapn`
pub fn[TA, TB] mapn(f : (TB) -> TA raise, pair : (TB, TB)) -> (TA, TA) raise {
  let (x, y) = pair
  // Preserve OCaml right-to-left evaluation order in `(f x, f y)`.
  let fy = f(y)
  (f(x), fy)
}

///|
/// `list_rest`
pub fn[TA] list_rest(l : List[TA]) -> List[(TA, (List[TA], List[TA]))] raise {
  fn go(
    acc : List[TA],
    xs : List[TA],
  ) -> List[(TA, (List[TA], List[TA]))] raise {
    match xs {
      More(x, tail=rest) => go(acc.prepend(x), rest).prepend((x, (acc, rest)))
      Empty => List([])
    }
  }
  go(List([]), l)
}

///|
/// `nth_rest`
pub fn[TA] nth_rest(
  n : Int64,
) -> (List[TA]) -> (TA, (List[TA], List[TA])) raise {
  fn go(
    acc : List[TA],
    i : Int64,
    xs : List[TA],
  ) -> (TA, (List[TA], List[TA])) raise {
    match xs {
      More(x, tail=rest) if i > 0L => go(acc.prepend(x), i - 1L, rest)
      More(x, tail=rest) if i == 0L => (x, (acc.rev(), rest))
      _ => raise Failure("nth_rest")
    }
  }
  xs => go(List([]), n, xs)
}

///|
/// `insert_at`
pub fn[TA] insert_at(i : Int64, elem : TA, l : List[TA]) -> List[TA] raise {
  fn go(acc : List[TA], pair : (Int64, List[TA])) -> List[TA] raise {
    match pair {
      (0L, xs) => acc.rev_concat(xs.prepend(elem))
      (_, Empty) => raise Failure("insert_at")
      (n, More(x, tail=xs)) => go(acc.prepend(x), (n - 1L, xs))
    }
  }
  go(List([]), (i, l))
}

///|
/// `take_drop`
pub fn[TA] take_drop(n : Int64) -> (List[TA]) -> (List[TA], List[TA]) raise {
  fn go(
    acc : List[TA],
    i : Int64,
    xs : List[TA],
  ) -> (List[TA], List[TA]) raise {
    match xs {
      Empty if i > 0L => raise Failure("take_drop")
      More(x, tail=rest) if i > 0L => go(acc.prepend(x), i - 1L, rest)
      rest => (acc.rev(), rest)
    }
  }
  xs => go(List([]), n, xs)
}

///|
/// `take`
fn[TA] take(n : Int64, l : List[TA]) -> List[TA] raise {
  take_drop(n)(l).0
}

///|
/// `findi`
pub fn[TA] findi(
  p : (Int64) -> ((TA) -> Bool raise) raise,
  l : List[TA],
) -> (Int64, TA) raise {
  fn loop_(n : Int64, xs : List[TA]) -> (Int64, TA) raise {
    match xs {
      Empty => raise @lib.NotFound
      More(h, tail=t) => if p(n)(h) { (n, h) } else { loop_(n + 1L, t) }
    }
  }
  loop_(0L, l)
}

///|
/// `concat_map`
pub fn[TA, TB] concat_map(
  f : (TB) -> List[TA] raise,
  l : List[TB],
) -> List[TA] raise {
  l.map(f).flatten()
}

///|
/// `union1`
pub fn[TA : Compare] union1(x : List[TA], y : List[TA]) -> List[TA] raise {
  match x {
    Empty => y
    More(h, tail=t) =>
      if y.contains(h) {
        union1(t, y)
      } else {
        union1(t, y).prepend(h)
      }
  }
}

///|
/// `union2`
pub fn[TA : Compare] union2(x : List[TA], y : List[TA]) -> List[TA] raise {
  match x {
    Empty => y
    More(h, tail=t) =>
      if y.contains(h) {
        union1(t, y)
      } else {
        union2(t, y.prepend(h))
      }
  }
}

///|
/// `fold_right1`
pub fn[TA] fold_right1(
  f : (TA) -> ((TA) -> TA raise) raise,
  l : List[TA],
) -> TA raise {
  match l {
    More(x, tail=Empty) => x
    More(x, tail=xs) => {
      // Preserve OCaml right-to-left evaluation order in `f x (fold_right1 f xs)`.
      let acc = fold_right1(f, xs)
      f(x)(acc)
    }
    Empty => raise Failure("fold_right1")
  }
}

///|
/// `fold_left_map`
fn[TA, TB, TC] fold_left_map(
  f : (TA) -> ((TC) -> (TA, TB) raise) raise,
  acc : TA,
) -> (List[TC]) -> (TA, List[TB]) raise {
  xs => {
    xs.fold(init=(acc, List([])), (state, x) => {
      let (acc_cur, ys) = state
      let (acc_next, y) = f(acc_cur)(x)
      (acc_next, ys.prepend(y))
    })
  }
}

///|
/// `fold_map`
pub fn[TA, TB, TC] fold_map(
  f : (TA) -> ((TC) -> (TA, TB) raise) raise,
  sf : TA,
  l : List[TC],
) -> (TA, List[TB]) raise {
  let (sf_out, rev) = fold_left_map(f, sf)(l)
  (sf_out, rev.rev())
}

///|
/// `filter_map`
pub fn[TA, TB] filter_map(
  f : (TB) -> TA? raise?,
  l : List[TB],
) -> List[TA] raise? {
  match l {
    Empty => List([])
    More(x, tail=xs) =>
      match f(x) {
        None => filter_map(f, xs)
        Some(y) => filter_map(f, xs).prepend(y)
      }
  }
}

///|
/// `exists_unique`
pub fn[TA] exists_unique(p : (TA) -> Bool raise, l : List[TA]) -> Bool raise {
  fn go(acc : Bool, xs : List[TA]) -> Bool raise {
    match xs {
      Empty => acc
      More(x, tail=rest) =>
        if p(x) {
          if acc {
            false
          } else {
            go(true, rest)
          }
        } else {
          go(acc, rest)
        }
    }
  }
  go(false, l)
}

///|
let vstore : Ref[List[(Term, Int64)]] = { val: List([]), }

///|
let gstore : Ref[List[(Term, Int64)]] = { val: List([]), }

///|
let vcounter : Ref[Int64] = { val: 0L, }

///|
fn inc_vcounter() -> Int64 {
  let n = vcounter.val
  vcounter.val = n + 1L
  n
}

///|
/// `reset_vars`
#warnings("-unused_error_type")
pub fn reset_vars(_ : Unit) -> Unit raise {
  vstore.val = List([])
  gstore.val = List([])
  vcounter.val = 0L
}

///|
/// `fol_of_var`
fn fol_of_var(v : Term) -> Int64 raise {
  @lib.assoc(v, vstore.val) catch {
    Failure(_) => {
      let n = inc_vcounter()
      if copverb().val {
        let ty_str = @printer.string_of_type(@kernel.type_of(v))
        let tm_str = @printer.string_of_term(v)
        @pp.std_formatter.print_string(
          "fol_of_var: " +
          tm_str +
          " (ty = " +
          ty_str +
          ") <- " +
          n.to_string() +
          "\n",
        )
        @pp.std_formatter.print_flush()
      }
      vstore.val = vstore.val.prepend((v, n))
      n
    }
    e => raise e
  }
}

///|
/// `hol_of_var`
fn hol_of_var(v : Int64) -> (HolType) -> Term raise {
  ty => {
    @lib.rev_assoc(v, gstore.val) catch {
      Failure(_) => {
        let gv = @basics.genvar(ty)
        gstore.val = gstore.val.prepend((gv, v))
        gv
      }
      e => raise e
    }
  }
}

///|
/// `reset_consts`
pub fn reset_consts(u : Unit) -> Unit raise {
  @meson.reset_consts(u)
}

///|
/// `fol_of_term`
fn fol_of_term(
  env : List[Term],
  consts : List[Term],
  tm : Term,
) -> FolTerm raise {
  if @kernel.is_var(tm) && !consts.contains(tm) {
    FolTerm::Fvar(fol_of_var(tm))
  } else {
    let (f, args) = @basics.strip_comb(tm)
    if env.contains(f) {
      raise Failure("fol_of_term: higher order")
    } else {
      let ff = @meson.fol_of_const(f)
      FolTerm::Fnapp(ff, args.map(arg => fol_of_term(env, consts, arg)))
    }
  }
}

///|
/// `fol_of_atom`
pub fn fol_of_atom(
  env : List[Term],
  consts : List[Term],
  tm : Term,
) -> (Int64, List[FolTerm]) raise {
  let (f, args) = @basics.strip_comb(tm)
  if env.contains(f) {
    raise Failure("fol_of_atom: higher order")
  } else {
    let ff = @meson.fol_of_const(f)
    (ff, args.map(arg => fol_of_term(env, consts, arg)))
  }
}

///|
/// `fol_of_literal`
pub fn fol_of_literal(
  env : List[Term],
  consts : List[Term],
  tm : Term,
) -> (Int64, List[FolTerm]) raise {
  try {
    let tm_inner = @basics.dest_neg(tm)
    let (p, a) = fol_of_atom(env, consts, tm_inner)
    (-p, a)
  } catch {
    Failure(_) => fol_of_atom(env, consts, tm)
    e => raise e
  }
}

///|
/// `fol_of_form`
pub fn fol_of_form(
  env : List[Term],
  consts : List[Term],
  tm : Term,
) -> FolForm raise {
  try {
    let (v, bod) = @basics.dest_forall(tm)
    let fv = fol_of_var(v)
    let fbod = fol_of_form(
      env.prepend(v),
      @lib.subtract(consts, @list.singleton(v)),
      bod,
    )
    FolForm::Forallq(fv, fbod)
  } catch {
    Failure(_) =>
      try {
        let (l, r) = @basics.dest_conj(tm)
        let fl = fol_of_form(env, consts, l)
        let fr = fol_of_form(env, consts, r)
        FolForm::Conj(fl, fr)
      } catch {
        Failure(_) =>
          try {
            let (l, r) = @basics.dest_disj(tm)
            let fl = fol_of_form(env, consts, l)
            let fr = fol_of_form(env, consts, r)
            FolForm::Disj(fl, fr)
          } catch {
            Failure(_) => FolForm::Atom(fol_of_literal(env, consts, tm))
            e => raise e
          }
        e => raise e
      }
    e => raise e
  }
}

///|
/// `hol_of_term`
pub fn hol_of_term(ty : HolType, tm : FolTerm) -> Term raise {
  match tm {
    FolTerm::Fvar(v) => hol_of_var(v)(ty)
    FolTerm::Fnapp(f, args) => hol_of_atom(f, args)
  }
}

///|
/// `hol_of_atom`
fn hol_of_atom(f : Int64, args : List[FolTerm]) -> Term raise {
  let f_tm = @meson.hol_of_const(f)
  let tys = @lib.splitlist(@basics.dest_fun_ty, @kernel.type_of(f_tm)).0
  if args.length().to_int64() > tys.length().to_int64() {
    raise @lib.AssertFailure("tscript.ml:217:4")
  }
  let tys_prefix = take(args.length().to_int64(), tys)
  @basics.list_mk_comb(f_tm, @lib.list_map2(hol_of_term, tys_prefix, args))
}

///|
/// `hol_of_literal`
pub fn hol_of_literal(p : Int64, args : List[FolTerm]) -> Term raise {
  if p < 0L {
    @bool.mk_neg(hol_of_atom(-p, args))
  } else {
    hol_of_atom(p, args)
  }
}

///|
fn[TA : Compare, TB : Compare] eqt(
  lhs : (TA, (TB, Thm)),
  rhs : (TA, (TB, Thm)),
) -> Bool {
  let (a1, (b1, c1)) = lhs
  let (a2, (b2, c2)) = rhs
  a1 == a2 && b1 == b2 && @basics.equals_thm(c1, c2)
}

///|
fn[TC, TD] mk_contraposes(
  n : Int64,
  th : TD,
  used : List[(Int64, TC)],
  unused : List[(Int64, TC)],
  sofar : List[((List[(Int64, TC)], (Int64, TC)), (Int64, TD))],
) -> List[((List[(Int64, TC)], (Int64, TC)), (Int64, TD))] raise {
  match unused {
    Empty => sofar
    More(h, tail=t) => {
      let nw = (
        (used.concat(t).map(lit => @meson.mk_negated(lit.0, lit.1)), h),
        (n, th),
      )
      mk_contraposes(
        n + 1L,
        th,
        used.concat(@list.singleton(h)),
        t,
        sofar.prepend(nw),
      )
    }
  }
}

///|
fn fol_of_hol_clause(th : Thm) -> List[FolRule] raise {
  let lconsts = @kernel.freesl(@kernel.hyp(th))
  let tm = @kernel.concl(th)
  let hlits = @basics.disjuncts(tm)
  let flits = hlits.map(lit => fol_of_literal(List([]), lconsts, lit))
  let basics = mk_contraposes(0L, th, List([]), flits, List([]))
  if flits.all(lit => lit.0 < 0L) {
    basics.prepend(
      (
        (flits.map(lit => @meson.mk_negated(lit.0, lit.1)), (1L, List([]))),
        (-1L, th),
      ),
    )
  } else {
    basics
  }
}

///|
/// `fol_of_hol_clauses`
pub fn fol_of_hol_clauses(
  thms : List[Thm],
) -> List[
  (
    Int64,
    List[((List[(Int64, List[FolTerm])], (Int64, List[FolTerm])), (Int64, Thm))],
  ),
] raise {
  let rawrules : List[FolRule] = @lib.itlist(
    (th, acc) => @lib.union_eq(eqt, fol_of_hol_clause(th), acc),
    thms,
    List([]),
  )
  let prs = @lib.setify(rawrules.map(rule => rule.0.1.0))
  let prules = prs.map(p => {
    (p, @lib.filter((rule : FolRule) => p == rule.0.1.0, rawrules))
  })
  @lib.sort((a, b) => a.0.abs() <= b.0.abs(), prules)
}
