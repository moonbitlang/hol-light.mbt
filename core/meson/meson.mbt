// Translated from upstream meson.ml; edit this file directly.

///|
/// `meson_depth`
let meson_depth : Bool = false

///|
/// `meson_prefine`
let meson_prefine : Bool = true

///|
let meson_dcutin_ref : Ref[Int64] = { val: 1L, }

///|
/// `meson_dcutin`
fn meson_dcutin() -> Ref[Int64] {
  meson_dcutin_ref
}

///|
/// `meson_skew`
let meson_skew : Int64 = 3L

///|
/// `meson_brand`
let meson_brand : Bool = false

///|
/// `meson_split_limit`
let meson_split_limit : Int64 = 8L

///|
/// `exception Cut`
priv suberror Cut {
  Cut
}

///|
/// `fol_term`
#derive(Eq, Compare, Hash, Debug)
pub(all) enum FolTerm {
  Fvar(Int64)
  Fnapp(Int64, @list.List[FolTerm])
}

///|
/// `fol_atom`
pub type FolAtom = (Int64, @list.List[FolTerm])

///|
/// `fol_form`
#derive(Eq, Compare, Hash, Debug)
pub(all) enum FolForm {
  Atom(FolAtom)
  Conj(FolForm, FolForm)
  Disj(FolForm, FolForm)
  Forallq(Int64, FolForm)
}

///|
/// `fol_goal`
#derive(Eq, Compare, Hash, Debug)
priv enum FolGoal {
  Subgoal(
    FolAtom,
    @list.List[FolGoal],
    (Int64, @kernel.Thm),
    Int64,
    @list.List[(FolTerm, Int64)],
  )
}

///|
/// `offinc`
fn offinc() -> Int64 {
  10000L
}

///|
let inferences_ref : Ref[Int64] = { val: 0L, }

///|
/// `inferences`
pub fn inferences() -> Ref[Int64] {
  inferences_ref
}

///|
/// `mk_negated`
pub fn[TA] mk_negated(p : Int64, a : TA) -> (Int64, TA) {
  (-p, a)
}

///|
/// `qpartition`
fn[TA] qpartition(
  p : (TA) -> Bool raise,
  m : @list.List[TA],
) -> (@list.List[TA]) -> (@list.List[TA], @list.List[TA]) raise {
  fn qpartition_1(
    l : @list.List[TA],
  ) -> (@list.List[TA], @list.List[TA]) raise {
    if physical_equal(l, m) {
      raise @lib.Unchanged
    } else {
      match l {
        Empty => raise @lib.Unchanged
        More(h, tail=t) =>
          if p(h) {
            try {
              let (yes, no) = qpartition_1(t)
              (yes.prepend(h), no)
            } catch {
              @lib.Unchanged => (@list.singleton(h), t)
              e => raise e
            }
          } else {
            let (yes_1, no_1) = qpartition_1(t)
            (yes_1, no_1.prepend(h))
          }
      }
    }
  }
  fn(l_1 : @list.List[TA]) -> (@list.List[TA], @list.List[TA]) raise {
    qpartition_1(l_1) catch {
      @lib.Unchanged => (Default::default(), l_1)
      e => raise e
    }
  }
}

///|
let vstore : Ref[@list.List[(@kernel.Term, Int64)]] = {
  val: Default::default(),
}

///|
let gstore : Ref[@list.List[(@kernel.Term, Int64)]] = {
  val: Default::default(),
}

///|
let vcounter : Ref[Int64] = { val: 0L, }

///|
fn inc_vcounter() -> Int64 raise {
  let n = vcounter.val
  let m = n + 1L
  if m >= offinc() {
    raise Failure("inc_vcounter: too many variables")
  } else {
    vcounter.val = m
    n
  }
}

///|
/// `reset_vars`
#warnings("-unused_error_type")
pub fn reset_vars(_ : Unit) -> Unit raise {
  vstore.val = Default::default()
  gstore.val = Default::default()
  vcounter.val = 0L
}

///|
/// `fol_of_var`
pub fn fol_of_var(v : @kernel.Term) -> Int64 raise {
  let currentvars = vstore.val
  @lib.assoc(v, currentvars) catch {
    Failure(_) => {
      let n_1 = inc_vcounter()
      vstore.val = currentvars.prepend((v, n_1))
      n_1
    }
    e => raise e
  }
}

///|
fn hol_of_var_raw(v : Int64) -> @kernel.Term raise {
  @lib.rev_assoc(v, vstore.val) catch {
    Failure(_) => @lib.rev_assoc(v, gstore.val)
    e => raise e
  }
}

///|
/// `hol_of_var`
fn hol_of_var(v : Int64) -> @kernel.Term raise {
  hol_of_var_raw(v) catch {
    Failure(_) => {
      let v_p = @lib.mod_int64(v, offinc())
      let hv_p = hol_of_var_raw(v_p)
      let gv = @basics.genvar(@kernel.type_of(hv_p))
      gstore.val = gstore.val.prepend((gv, v))
      gv
    }
    e => raise e
  }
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
fn step_11() -> Unit raise {
  let false_tm = @term_syntax.parse_term("false")
  let cstore = Ref::{ val: Default::default(), }
  let ccounter = Ref::{ val: 2L, }
  let reset_consts : (Unit) -> Unit raise = fn(_ : Unit) -> Unit {
    {
      cstore.val = @list.singleton((false_tm, 1L))
      ()
    }
    ccounter.val = 2L
    ()
  }
  let fol_of_const : (@kernel.Term) -> Int64 raise = fn(
    c : @kernel.Term,
  ) -> Int64 raise {
    let currentconsts = cstore.val
    @lib.assoc(c, currentconsts) catch {
      Failure(_) => {
        let n = ccounter.val
        {
          ccounter.val = n + 1L
          ()
        }
        {
          cstore.val = currentconsts.prepend((c, n))
          ()
        }
        n
      }
      e => raise e
    }
  }
  let hol_of_const : (Int64) -> @kernel.Term raise = fn(
    c_1 : Int64,
  ) -> @kernel.Term raise {
    @lib.rev_assoc(c_1, cstore.val)
  }
  let (reset_consts_1, fol_of_const_1, hol_of_const_1) = (
    reset_consts, fol_of_const, hol_of_const,
  )
  reset_consts_c.set(reset_consts_1)
  fol_of_const_c.set(fol_of_const_1)
  hol_of_const_c.set(hol_of_const_1)
}

///|
/// `fol_of_term`
fn fol_of_term(
  env : @list.List[@kernel.Term],
  consts : @list.List[@kernel.Term],
  tm : @kernel.Term,
) -> FolTerm raise {
  if @kernel.is_var(tm) && !consts.contains(tm) {
    FolTerm::Fvar(fol_of_var(tm))
  } else {
    let (f, args) = @basics.strip_comb(tm)
    if env.contains(f) {
      raise Failure("fol_of_term: higher order")
    } else {
      let ff = fol_of_const(f)
      FolTerm::Fnapp(
        ff,
        args.map((x19 : @kernel.Term) => fol_of_term(env, consts, x19)),
      )
    }
  }
}

///|
/// `fol_of_atom`
fn fol_of_atom(
  env : @list.List[@kernel.Term],
  consts : @list.List[@kernel.Term],
  tm : @kernel.Term,
) -> (Int64, @list.List[FolTerm]) raise {
  let (f, args) = @basics.strip_comb(tm)
  if env.contains(f) {
    raise Failure("fol_of_atom: higher order")
  } else {
    let ff = fol_of_const(f)
    (ff, args.map((x23 : @kernel.Term) => fol_of_term(env, consts, x23)))
  }
}

///|
/// `fol_of_literal`
fn fol_of_literal(
  env : @list.List[@kernel.Term],
  consts : @list.List[@kernel.Term],
  tm : @kernel.Term,
) -> (Int64, @list.List[FolTerm]) raise {
  try {
    let tm_p = @basics.dest_neg(tm)
    let (p, a) = fol_of_atom(env, consts, tm_p)
    (-p, a)
  } catch {
    Failure(_) => fol_of_atom(env, consts, tm)
    e => raise e
  }
}

///|
/// `hol_of_term`
fn hol_of_term(tm : FolTerm) -> @kernel.Term raise {
  match tm {
    FolTerm::Fvar(v) => hol_of_var(v)
    FolTerm::Fnapp(f, args) => {
      let t31 = args.map(hol_of_term)
      @basics.list_mk_comb(hol_of_const(f), t31)
    }
  }
}

///|
/// `hol_of_atom`
fn hol_of_atom(p : Int64, args : @list.List[FolTerm]) -> @kernel.Term raise {
  let t34 = args.map(hol_of_term)
  @basics.list_mk_comb(hol_of_const(p), t34)
}

///|
/// `hol_of_literal`
fn hol_of_literal(p : Int64, args : @list.List[FolTerm]) -> @kernel.Term raise {
  if p < 0L {
    @bool.mk_neg(hol_of_atom(-p, args))
  } else {
    hol_of_atom(p, args)
  }
}

///|
/// `fol_subst`
fn fol_subst(
  theta : @list.List[(FolTerm, Int64)],
  tm : FolTerm,
) -> FolTerm raise {
  match tm {
    FolTerm::Fvar(v) => @lib.rev_assocd(v, theta, tm)
    FolTerm::Fnapp(f, args) => {
      let args_p = @lib.qmap((x42 : FolTerm) => fol_subst(theta, x42), args)
      if physical_equal(args_p, args) {
        tm
      } else {
        FolTerm::Fnapp(f, args_p)
      }
    }
  }
}

///|
/// `fol_inst`
fn fol_inst(
  theta : @list.List[(FolTerm, Int64)],
  x44 : (Int64, @list.List[FolTerm]),
) -> (Int64, @list.List[FolTerm]) raise {
  let (p, args) as at = x44
  let args_p = @lib.qmap((x45 : FolTerm) => fol_subst(theta, x45), args)
  if physical_equal(args_p, args) {
    at
  } else {
    (p, args_p)
  }
}

///|
/// `fol_subst_bump`
fn fol_subst_bump(
  offset : Int64,
  theta : @list.List[(FolTerm, Int64)],
  tm : FolTerm,
) -> FolTerm raise {
  match tm {
    FolTerm::Fvar(v) =>
      if v < offinc() {
        let v_p = v + offset
        @lib.rev_assocd(v_p, theta, FolTerm::Fvar(v_p))
      } else {
        @lib.rev_assocd(v, theta, tm)
      }
    FolTerm::Fnapp(f, args) => {
      let args_p = @lib.qmap(
        (x49 : FolTerm) => fol_subst_bump(offset, theta, x49),
        args,
      )
      if physical_equal(args_p, args) {
        tm
      } else {
        FolTerm::Fnapp(f, args_p)
      }
    }
  }
}

///|
/// `fol_inst_bump`
fn fol_inst_bump(
  offset : Int64,
  theta : @list.List[(FolTerm, Int64)],
  x52 : (Int64, @list.List[FolTerm]),
) -> (Int64, @list.List[FolTerm]) raise {
  let (p, args) as at = x52
  let args_p = @lib.qmap(
    (x53 : FolTerm) => fol_subst_bump(offset, theta, x53),
    args,
  )
  if physical_equal(args_p, args) {
    at
  } else {
    (p, args_p)
  }
}

///|
fn fol_rev_assoc_opt(v : Int64, l : @list.List[(FolTerm, Int64)]) -> FolTerm? {
  for cur = l; cur is More(p, tail=rest); cur = rest {
    if p.1 == v {
      break Some(p.0)
    }
  } nobreak {
    None
  }
}

///|
/// `istriv`
fn istriv(
  env : @list.List[(FolTerm, Int64)],
  x : Int64,
  t : FolTerm,
) -> Bool raise {
  match t {
    FolTerm::Fvar(y) =>
      if y == x {
        true
      } else {
        match fol_rev_assoc_opt(y, env) {
          Some(t_p) => istriv(env, x, t_p)
          None => false
        }
      }
    FolTerm::Fnapp(_, args) =>
      for cur = args; cur is More(arg, tail=rest); cur = rest {
        if istriv(env, x, arg) {
          raise Failure("cyclic")
        }
      } nobreak {
        false
      }
  }
}

///|
/// `fol_unify`
fn fol_unify(
  offset : Int64,
  tm1 : FolTerm,
  tm2 : FolTerm,
  sofar : @list.List[(FolTerm, Int64)],
) -> @list.List[(FolTerm, Int64)] raise {
  match (tm1, tm2) {
    (FolTerm::Fnapp(f, fargs), FolTerm::Fnapp(g, gargs)) =>
      if f != g {
        raise Failure("")
      } else {
        @lib.itlist2(
          (x62 : FolTerm, x63 : FolTerm, x64 : @list.List[(FolTerm, Int64)]) => {
            fol_unify(offset, x62, x63, x64)
          },
          fargs,
          gargs,
          sofar,
        )
      }
    (_, FolTerm::Fvar(x)) => {
      let x_p = x + offset
      match fol_rev_assoc_opt(x_p, sofar) {
        Some(tm2_p) => fol_unify(0L, tm1, tm2_p, sofar)
        None =>
          if istriv(sofar, x_p, tm1) {
            sofar
          } else {
            sofar.prepend((tm1, x_p))
          }
      }
    }
    (FolTerm::Fvar(x_1), _) =>
      match fol_rev_assoc_opt(x_1, sofar) {
        Some(tm1_p) => fol_unify(offset, tm1_p, tm2, sofar)
        None => {
          let tm2_p_1 = fol_subst_bump(offset, Default::default(), tm2)
          if istriv(sofar, x_1, tm2_p_1) {
            sofar
          } else {
            sofar.prepend((tm2_p_1, x_1))
          }
        }
      }
  }
}

///|
fn fol_eq_list(
  insts : @list.List[(FolTerm, Int64)],
  l1 : @list.List[FolTerm],
  l2 : @list.List[FolTerm],
) -> Bool raise {
  for a = l1, b = l2 {
    match (a, b) {
      (Empty, Empty) => break true
      (More(h1, tail=t1), More(h2, tail=t2)) =>
        if !fol_eq(insts, h1, h2) {
          break false
        } else {
          continue t1, t2
        }
      _ => break false
    }
  }
}

///|
/// `fol_eq`
fn fol_eq(
  insts : @list.List[(FolTerm, Int64)],
  tm1 : FolTerm,
  tm2 : FolTerm,
) -> Bool raise {
  physical_equal(tm1, tm2) ||
  (match (tm1, tm2) {
    (FolTerm::Fnapp(f, fargs), FolTerm::Fnapp(g, gargs)) =>
      f == g && fol_eq_list(insts, fargs, gargs)
    (_, FolTerm::Fvar(x)) =>
      match fol_rev_assoc_opt(x, insts) {
        Some(tm2_p) => fol_eq(insts, tm1, tm2_p)
        None =>
          istriv(insts, x, tm1) catch {
            Failure(_) => false
            e => raise e
          }
      }
    (FolTerm::Fvar(x_1), _) =>
      match fol_rev_assoc_opt(x_1, insts) {
        Some(tm1_p) => fol_eq(insts, tm1_p, tm2)
        None =>
          istriv(insts, x_1, tm2) catch {
            Failure(_) => false
            e => raise e
          }
      }
  })
}

///|
/// `fol_atom_eq`
fn[TA : Compare] fol_atom_eq(
  insts : @list.List[(FolTerm, Int64)],
  x71 : (TA, @list.List[FolTerm]),
  x72 : (TA, @list.List[FolTerm]),
) -> Bool raise {
  let (p1, args1) = x71
  let (p2, args2) = x72
  p1 == p2 && fol_eq_list(insts, args1, args2)
}

///|
/// `cacheconts`
fn[TA, TB, TC : Compare, TD, TE : Compare] cacheconts(
  f : ((TB, (TC, TD, TE))) -> TA raise,
) -> ((TB, (TC, TD, TE))) -> TA raise {
  let memory : Ref[@list.List[(TB, (TC, TD, TE))]] = Ref::{
    val: Default::default(),
  }
  fn(x77 : (TB, (TC, TD, TE))) -> TA raise {
    let (_, (insts, _, size)) as input = x77
    if memory.val.any(fn(x78 : (TB, (TC, TD, TE))) -> Bool {
        let (_, (insts_p, _, size_p)) = x78
        insts == insts_p && (Compare::compare(size, size_p) <= 0 || meson_depth)
      }) {
      raise Failure("cachecont")
    } else {
      memory.val = memory.val.prepend(input)
      ()
    }
    f(input)
  }
}

///|
/// `checkan`
fn[TA, TB] checkan(
  insts : @list.List[(FolTerm, Int64)],
  x80 : (Int64, @list.List[FolTerm]),
  ancestors : @list.List[
    (Int64, @list.List[((TA, (Int64, @list.List[FolTerm])), TB)]),
  ],
) -> @list.List[(Int64, @list.List[((TA, (Int64, @list.List[FolTerm])), TB)])] raise {
  let (p, a) = x80
  let p_p = -p
  let t_p = (p_p, a)
  try {
    let ours = @lib.assoc(p_p, ancestors)
    if ours.any(fn(u : ((TA, (Int64, @list.List[FolTerm])), TB)) -> Bool raise {
        fol_atom_eq(insts, t_p, u.0.1)
      }) {
      raise Failure("checkan")
    } else {
      ancestors
    }
  } catch {
    Failure("find") => ancestors
    e => raise e
  }
}

///|
/// `insertan`
fn[TA] insertan(
  insts : @list.List[(FolTerm, Int64)],
  x84 : (Int64, @list.List[FolTerm]),
  ancestors : @list.List[
    (
      Int64,
      @list.List[
        ((@list.List[TA], (Int64, @list.List[FolTerm])), (Int64, @kernel.Thm)),
      ],
    ),
  ],
) -> @list.List[
  (
    Int64,
    @list.List[
      ((@list.List[TA], (Int64, @list.List[FolTerm])), (Int64, @kernel.Thm)),
    ],
  ),
] raise {
  let (p, a) = x84
  let p_p = -p
  let t_p = (p_p, a)
  let (ourancp, otheranc) = @lib.remove(
    fn(
      x86 : (
        Int64,
        @list.List[
          ((@list.List[TA], (Int64, @list.List[FolTerm])), (Int64, @kernel.Thm)),
        ],
      ),
    ) -> Bool {
      let (pr, _) = x86
      pr == p_p
    },
    ancestors,
  ) catch {
    Failure(_) => ((p_p, Default::default()), ancestors)
    e => raise e
  }
  let ouranc = ourancp.1
  if ouranc.any(fn(
      u : ((@list.List[TA], (Int64, @list.List[FolTerm])), (Int64, @kernel.Thm)),
    ) -> Bool raise {
      fol_atom_eq(insts, t_p, u.0.1)
    }) {
    raise Failure("insertan: loop")
  } else {
    otheranc.prepend(
      (
        p_p,
        ouranc.prepend(((Default::default(), t_p), (0L, @bool.thm("TRUTH")))),
      ),
    )
  }
}

///|
fn fol_subst_partial_list(
  insts : @list.List[(FolTerm, Int64)],
  args : @list.List[FolTerm],
) -> @list.List[FolTerm] raise {
  match args {
    Empty => args
    More(a, tail=Empty) => @list.singleton(fol_subst_partial(insts, a))
    More(a1, tail=More(a2, tail=Empty)) => {
      let b1 = fol_subst_partial(insts, a1)
      let b2 = fol_subst_partial(insts, a2)
      @list.cons(b1, @list.singleton(b2))
    }
    _ => args.map((x90 : FolTerm) => fol_subst_partial(insts, x90))
  }
}

///|
/// `fol_subst_partial`
fn fol_subst_partial(
  insts : @list.List[(FolTerm, Int64)],
  tm : FolTerm,
) -> FolTerm raise {
  match tm {
    FolTerm::Fvar(v) =>
      match fol_rev_assoc_opt(v, insts) {
        Some(t) => fol_subst_partial(insts, t)
        None => tm
      }
    FolTerm::Fnapp(f, args) =>
      if args is Empty {
        tm
      } else {
        FolTerm::Fnapp(f, fol_subst_partial_list(insts, args))
      }
  }
}

///|
/// `separate_insts`
fn separate_insts(
  offset : Int64,
  oldinsts : @list.List[(FolTerm, Int64)],
  newinsts : @list.List[(FolTerm, Int64)],
) -> (@list.List[(FolTerm, Int64)], @list.List[(FolTerm, Int64)]) raise {
  let (locins, globins) = qpartition(
    fn(x94 : (FolTerm, Int64)) -> Bool {
      let (_, v) = x94
      offset <= v
    },
    oldinsts,
  )(newinsts)
  if globins == oldinsts {
    (
      locins.map(fn(x95 : (FolTerm, Int64)) -> (FolTerm, Int64) raise {
        let (t, x) = x95
        (fol_subst_partial(newinsts, t), x)
      }),
      oldinsts,
    )
  } else {
    let t98 = globins.map(fn(x97 : (FolTerm, Int64)) -> (FolTerm, Int64) raise {
      let (t_2, x_2) = x97
      (fol_subst_partial(newinsts, t_2), x_2)
    })
    (
      locins.map(fn(x96 : (FolTerm, Int64)) -> (FolTerm, Int64) raise {
        let (t_1, x_1) = x96
        (fol_subst_partial(newinsts, t_1), x_1)
      }),
      t98,
    )
  }
}

///|
/// `meson_single_expand`
fn[TA, TB, TC, TD, TE] meson_single_expand(
  loffset : Int64,
  rule : (
    (@list.List[(Int64, @list.List[FolTerm])], (TC, @list.List[FolTerm])),
    TD,
  ),
  x101 : (
    (
      (TE, @list.List[FolTerm]),
      @list.List[(Int64, @list.List[((TA, (Int64, @list.List[FolTerm])), TB)])],
    ),
    (@list.List[(FolTerm, Int64)], Int64, Int64),
  ),
) -> (
  @list.List[
    (
      (Int64, @list.List[FolTerm]),
      @list.List[(Int64, @list.List[((TA, (Int64, @list.List[FolTerm])), TB)])],
    ),
  ],
  (@list.List[(FolTerm, Int64)], Int64, Int64),
) raise {
  let ((g, ancestors), (insts, offset, size)) = x101
  let ((hyps, conc), _) = rule
  let allins = @lib.rev_itlist2(
    (x102 : FolTerm, x103 : FolTerm, x104 : @list.List[(FolTerm, Int64)]) => {
      fol_unify(loffset, x102, x103, x104)
    },
    g.1,
    conc.1,
    insts,
  )
  let (locin, globin) = separate_insts(offset, insts, allins)
  let mk_ihyp : ((Int64, @list.List[FolTerm])) -> (
    (Int64, @list.List[FolTerm]),
    @list.List[(Int64, @list.List[((TA, (Int64, @list.List[FolTerm])), TB)])],
  ) raise = fn(
    h : (Int64, @list.List[FolTerm]),
  ) -> (
    (Int64, @list.List[FolTerm]),
    @list.List[(Int64, @list.List[((TA, (Int64, @list.List[FolTerm])), TB)])],
  ) raise {
    let h_p = fol_inst_bump(offset, locin, h)
    (h_p, checkan(insts, h_p, ancestors))
  }
  let newhyps = hyps.map(mk_ihyp)
  {
    inferences().val = inferences().val + 1L
    ()
  }
  let t106 = size - Int32::to_int64(hyps.length())
  (newhyps, (globin, offset + offinc(), t106))
}

///|
/// `meson_expand_cont`
fn[TA, TB, TC, TD, TE, TF] meson_expand_cont(
  loffset : Int64,
  rules : @list.List[
    ((@list.List[(Int64, @list.List[FolTerm])], (TB, @list.List[FolTerm])), TC),
  ],
  state : (
    (
      (TD, @list.List[FolTerm]),
      @list.List[(Int64, @list.List[((TE, (Int64, @list.List[FolTerm])), TF)])],
    ),
    (@list.List[(FolTerm, Int64)], Int64, Int64),
  ),
  cont : (TC) -> ((
    (
      @list.List[
        (
          (Int64, @list.List[FolTerm]),
          @list.List[
            (Int64, @list.List[((TE, (Int64, @list.List[FolTerm])), TF)]),
          ],
        ),
      ],
      (@list.List[(FolTerm, Int64)], Int64, Int64),
    ),
  ) -> TA raise) raise,
) -> TA raise {
  @lib.tryfind(
    fn(
      r : (
        (@list.List[(Int64, @list.List[FolTerm])], (TB, @list.List[FolTerm])),
        TC,
      ),
    ) -> TA raise {
      let t112 = meson_single_expand(loffset, r, state)
      cont(r.1)(t112)
    },
    rules,
  )
}

///|
/// `meson_expand`
fn[TA, TB] meson_expand(
  rules : @list.List[
    (
      Int64,
      @list.List[
        (
          (@list.List[(Int64, @list.List[FolTerm])], (TB, @list.List[FolTerm])),
          (Int64, @kernel.Thm),
        ),
      ],
    ),
  ],
  x114 : (
    (
      (Int64, @list.List[FolTerm]),
      @list.List[
        (
          Int64,
          @list.List[
            (
              (
                @list.List[(Int64, @list.List[FolTerm])],
                (Int64, @list.List[FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ],
        ),
      ],
    ),
    (@list.List[(FolTerm, Int64)], Int64, Int64),
  ),
  cont : ((Int64, @kernel.Thm)) -> ((
    (
      @list.List[
        (
          (Int64, @list.List[FolTerm]),
          @list.List[
            (
              Int64,
              @list.List[
                (
                  (
                    @list.List[(Int64, @list.List[FolTerm])],
                    (Int64, @list.List[FolTerm]),
                  ),
                  (Int64, @kernel.Thm),
                ),
              ],
            ),
          ],
        ),
      ],
      (@list.List[(FolTerm, Int64)], Int64, Int64),
    ),
  ) -> TA raise) raise,
) -> TA raise {
  let ((g, ancestors), (insts, offset, size) as tup) = x114
  let pr = g.0
  let newancestors = insertan(insts, g, ancestors)
  let newstate = ((g, newancestors), tup)
  try {
    if meson_prefine && pr > 0L {
      raise Failure("meson_expand")
    } else {
      let arules = @lib.assoc(pr, ancestors)
      meson_expand_cont(0L, arules, newstate, cont)
    }
  } catch {
    Cut::Cut => raise Failure("meson_expand")
    Failure(_) =>
      try {
        let crules = @lib.filter(
          fn(
            x116 : (
              (
                @list.List[(Int64, @list.List[FolTerm])],
                (TB, @list.List[FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ) -> Bool {
            let ((h, _), _) = x116
            Int32::to_int64(h.length()) <= size
          },
          @lib.assoc(pr, rules),
        )
        meson_expand_cont(offset, crules, newstate, cont)
      } catch {
        Cut::Cut => raise Failure("meson_expand")
        Failure(_) => raise Failure("meson_expand")
        e => raise e
      }
    e => raise e
  }
}

///|
/// `expand_goal`
fn[TA, TB] expand_goal(
  rules : @list.List[
    (
      Int64,
      @list.List[
        (
          (@list.List[(Int64, @list.List[FolTerm])], (TB, @list.List[FolTerm])),
          (Int64, @kernel.Thm),
        ),
      ],
    ),
  ],
) -> (
  (
    FolAtom,
    @list.List[
      (
        Int64,
        @list.List[
          (
            (@list.List[FolAtom], (Int64, @list.List[FolTerm])),
            (Int64, @kernel.Thm),
          ),
        ],
      ),
    ],
  ),
) -> ((Int64) -> ((Int64) -> ((
  ((FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TA raise,
) -> TA raise) raise) raise) raise {
  fn(
    g_3 : (
      (Int64, @list.List[FolTerm]),
      @list.List[
        (
          Int64,
          @list.List[
            (
              (
                @list.List[(Int64, @list.List[FolTerm])],
                (Int64, @list.List[FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ],
        ),
      ],
    ),
  ) -> (Int64) -> ((Int64) -> ((
    ((FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TA raise,
  ) -> TA raise) raise) raise {
    fn(
      maxdep : Int64,
    ) -> (Int64) -> ((
      ((FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TA raise,
    ) -> TA raise) raise {
      fn(
        maxinf : Int64,
      ) -> (
        ((FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TA raise,
      ) -> TA raise {
        fn(
          cont_2 : ((FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TA raise,
        ) -> TA raise {
          ((x119, x120, x121) => expand_goal_1_l(rules, x119, x120, x121))(
            maxdep,
            (g_3, (Default::default(), 2L * offinc(), maxinf)),
            cont_2,
          )
        }
      }
    }
  }
}

///|
fn[TB, TC] expand_goal_1_l(
  rules : @list.List[
    (
      Int64,
      @list.List[
        (
          (@list.List[(Int64, @list.List[FolTerm])], (TB, @list.List[FolTerm])),
          (Int64, @kernel.Thm),
        ),
      ],
    ),
  ],
  depth : Int64,
  x120 : (
    (
      (Int64, @list.List[FolTerm]),
      @list.List[
        (
          Int64,
          @list.List[
            (
              (
                @list.List[(Int64, @list.List[FolTerm])],
                (Int64, @list.List[FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ],
        ),
      ],
    ),
    (@list.List[(FolTerm, Int64)], Int64, Int64),
  ),
  cont : ((FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TC raise,
) -> TC raise {
  let expand_goals = (
    x126 : Int64,
    x127 : (
      @list.List[
        (
          (Int64, @list.List[FolTerm]),
          @list.List[
            (
              Int64,
              @list.List[
                (
                  (
                    @list.List[(Int64, @list.List[FolTerm])],
                    (Int64, @list.List[FolTerm]),
                  ),
                  (Int64, @kernel.Thm),
                ),
              ],
            ),
          ],
        ),
      ],
      (@list.List[(FolTerm, Int64)], Int64, Int64),
    ),
    x128 : ((@list.List[FolGoal], (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TC raise,
  ) => expand_goals_l(rules, x126, x127, x128)
  let ((g, _), (insts, offset, size)) as state = x120
  if depth < 0L {
    raise Failure("expand_goal: too deep")
  } else {
    meson_expand(rules, state, fn(
      apprule : (Int64, @kernel.Thm),
    ) -> (
      (
        @list.List[
          (
            (Int64, @list.List[FolTerm]),
            @list.List[
              (
                Int64,
                @list.List[
                  (
                    (
                      @list.List[(Int64, @list.List[FolTerm])],
                      (Int64, @list.List[FolTerm]),
                    ),
                    (Int64, @kernel.Thm),
                  ),
                ],
              ),
            ],
          ),
        ],
        (@list.List[(FolTerm, Int64)], Int64, Int64),
      ),
    ) -> TC raise {
      fn(
        x123 : (
          @list.List[
            (
              (Int64, @list.List[FolTerm]),
              @list.List[
                (
                  Int64,
                  @list.List[
                    (
                      (
                        @list.List[(Int64, @list.List[FolTerm])],
                        (Int64, @list.List[FolTerm]),
                      ),
                      (Int64, @kernel.Thm),
                    ),
                  ],
                ),
              ],
            ),
          ],
          (@list.List[(FolTerm, Int64)], Int64, Int64),
        ),
      ) -> TC raise {
        let (_, (pinsts, _, _)) as newstate = x123
        let t125 = cacheconts(fn(
          x124 : (
            @list.List[FolGoal],
            (@list.List[(FolTerm, Int64)], Int64, Int64),
          ),
        ) -> TC raise {
          let (gs, (newinsts, newoffset, newsize)) = x124
          let (locin, globin) = separate_insts(offset, pinsts, newinsts)
          let g_p = FolGoal::Subgoal(g, gs, apprule, offset, locin)
          if globin == insts && gs == Default::default() {
            cont((g_p, (globin, newoffset, size))) catch {
              Failure(_) => raise Cut::Cut
              e => raise e
            }
          } else {
            cont((g_p, (globin, newoffset, newsize))) catch {
              Cut::Cut => raise Failure("expand_goal")
              Failure(_) => raise Failure("expand_goal")
              e => raise e
            }
          }
        })
        expand_goals(depth - 1L, newstate, t125)
      }
    })
  }
}

///|
fn[TB, TC] expand_goals_l(
  rules : @list.List[
    (
      Int64,
      @list.List[
        (
          (@list.List[(Int64, @list.List[FolTerm])], (TB, @list.List[FolTerm])),
          (Int64, @kernel.Thm),
        ),
      ],
    ),
  ],
  depth_1 : Int64,
  x127 : (
    @list.List[
      (
        (Int64, @list.List[FolTerm]),
        @list.List[
          (
            Int64,
            @list.List[
              (
                (
                  @list.List[(Int64, @list.List[FolTerm])],
                  (Int64, @list.List[FolTerm]),
                ),
                (Int64, @kernel.Thm),
              ),
            ],
          ),
        ],
      ),
    ],
    (@list.List[(FolTerm, Int64)], Int64, Int64),
  ),
  cont_1 : ((@list.List[FolGoal], (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TC raise,
) -> TC raise {
  let expand_goal_1 = (
    x119 : Int64,
    x120 : (
      (
        (Int64, @list.List[FolTerm]),
        @list.List[
          (
            Int64,
            @list.List[
              (
                (
                  @list.List[(Int64, @list.List[FolTerm])],
                  (Int64, @list.List[FolTerm]),
                ),
                (Int64, @kernel.Thm),
              ),
            ],
          ),
        ],
      ),
      (@list.List[(FolTerm, Int64)], Int64, Int64),
    ),
    x121 : ((FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TC raise,
  ) => expand_goal_1_l(rules, x119, x120, x121)
  let expand_goals = (
    x126 : Int64,
    x127 : (
      @list.List[
        (
          (Int64, @list.List[FolTerm]),
          @list.List[
            (
              Int64,
              @list.List[
                (
                  (
                    @list.List[(Int64, @list.List[FolTerm])],
                    (Int64, @list.List[FolTerm]),
                  ),
                  (Int64, @kernel.Thm),
                ),
              ],
            ),
          ],
        ),
      ],
      (@list.List[(FolTerm, Int64)], Int64, Int64),
    ),
    x128 : ((@list.List[FolGoal], (@list.List[(FolTerm, Int64)], Int64, Int64))) -> TC raise,
  ) => expand_goals_l(rules, x126, x127, x128)
  let (gl, (insts_1, offset_1, size_1) as tup) = x127
  match gl {
    Empty => cont_1((Default::default(), tup))
    More(g_1, tail=Empty) =>
      expand_goal_1(depth_1, (g_1, tup), fn(
        x129 : (FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64)),
      ) -> TC raise {
        let (g_p_1, stup) = x129
        cont_1((@list.singleton(g_p_1), stup))
      })
    gl_1 =>
      if size_1 >= meson_dcutin().val {
        let lsize = @lib.div_int64(size_1, meson_skew)
        let rsize = size_1 - lsize
        let (lgoals, rgoals) = @lib.chop_list(
          @lib.int64_to_int(@lib.div_int64(Int32::to_int64(gl_1.length()), 2L)),
          gl_1,
        )
        expand_goals(
          depth_1,
          (lgoals, (insts_1, offset_1, lsize)),
          cacheconts(fn(
            x130 : (
              @list.List[FolGoal],
              (@list.List[(FolTerm, Int64)], Int64, Int64),
            ),
          ) -> TC raise {
            let (lg_p, (i, off, n)) = x130
            let t132 = cacheconts(fn(
              x131 : (
                @list.List[FolGoal],
                (@list.List[(FolTerm, Int64)], Int64, Int64),
              ),
            ) -> TC raise {
              let (rg_p, ztup) = x131
              cont_1((lg_p.concat(rg_p), ztup))
            })
            expand_goals(depth_1, (rgoals, (i, off, n + rsize)), t132)
          }),
        ) catch {
          Failure(_) =>
            expand_goals(
              depth_1,
              (rgoals, (insts_1, offset_1, lsize)),
              cacheconts(fn(
                x133 : (
                  @list.List[FolGoal],
                  (@list.List[(FolTerm, Int64)], Int64, Int64),
                ),
              ) -> TC raise {
                let (rg_p_1, (i_1, off_1, n_1)) = x133
                let t136 = cacheconts(fn(
                  x134 : (
                    @list.List[FolGoal],
                    (@list.List[(FolTerm, Int64)], Int64, Int64),
                  ),
                ) -> TC raise {
                  let (lg_p_1, (_, _, fsize) as ztup_1) = x134
                  let t135 = lsize + fsize
                  if n_1 + rsize <= t135 {
                    raise Failure("repetition of demigoal pair")
                  } else {
                    cont_1((lg_p_1.concat(rg_p_1), ztup_1))
                  }
                })
                expand_goals(depth_1, (lgoals, (i_1, off_1, n_1 + rsize)), t136)
              }),
            )
          e => raise e
        }
      } else {
        match gl_1 {
          More(g_2, tail=gs_1) =>
            expand_goal_1(
              depth_1,
              (g_2, tup),
              cacheconts(fn(
                x137 : (FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64)),
              ) -> TC raise {
                let (g_p_2, stup_1) = x137
                expand_goals(
                  depth_1,
                  (gs_1, stup_1),
                  cacheconts(fn(
                    x138 : (
                      @list.List[FolGoal],
                      (@list.List[(FolTerm, Int64)], Int64, Int64),
                    ),
                  ) -> TC raise {
                    let (gs_p, ftup) = x138
                    cont_1((gs_p.prepend(g_p_2), ftup))
                  }),
                )
              }),
            )
          _ => raise @lib.MatchFailure("tscript.ml:431")
        }
      }
  }
}

///|
/// `solve_goal`
fn[TA] solve_goal(
  rules : @list.List[
    (
      Int64,
      @list.List[
        (
          (@list.List[(Int64, @list.List[FolTerm])], (TA, @list.List[FolTerm])),
          (Int64, @kernel.Thm),
        ),
      ],
    ),
  ],
  incdepth : Bool,
  min : Int64,
  max : Int64,
  incsize : Int64,
) -> (FolAtom) -> (FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64)) raise {
  fn solve(
    n : Int64,
    g : (
      (Int64, @list.List[FolTerm]),
      @list.List[
        (
          Int64,
          @list.List[
            (
              (
                @list.List[(Int64, @list.List[FolTerm])],
                (Int64, @list.List[FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ],
        ),
      ],
    ),
  ) -> (FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64)) raise {
    if n > max {
      raise Failure("solve_goal: Too deep")
    } else if @lib.verbose.val {
      @pp.std_formatter.print_string(Int64::to_string(inferences().val) + "..")
      @pp.std_formatter.print_flush()
    } else {
      ()
    }
    try {
      let gi = if incdepth {
        expand_goal(rules)(g)(n)(100000L)(fn(
          x : (FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64)),
        ) -> (FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64)) {
          x
        })
      } else {
        expand_goal(rules)(g)(100000L)(n)(fn(
          x_1 : (FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64)),
        ) -> (FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64)) {
          x_1
        })
      }
      if @lib.verbose.val {
        @pp.std_formatter.print_string(
          "solved at " + Int64::to_string(inferences().val),
        )
        @pp.std_formatter.print_newline()
      } else {
        ()
      }
      gi
    } catch {
      Failure(_) => solve(n + incsize, g)
      e => raise e
    }
  }
  fn(
    g_1 : (Int64, @list.List[FolTerm]),
  ) -> (FolGoal, (@list.List[(FolTerm, Int64)], Int64, Int64)) raise {
    solve(min, (g_1, Default::default()))
  }
}

///|
/// `fol_of_hol_clauses`
fn fol_of_hol_clauses(
  thms : @list.List[@kernel.Thm],
) -> @list.List[
  (
    Int64,
    @list.List[
      (
        (@list.List[(Int64, @list.List[FolTerm])], (Int64, @list.List[FolTerm])),
        (Int64, @kernel.Thm),
      ),
    ],
  ),
] raise {
  let fol_of_hol_clause : (@kernel.Thm) -> @list.List[
    (
      (@list.List[(Int64, @list.List[FolTerm])], (Int64, @list.List[FolTerm])),
      (Int64, @kernel.Thm),
    ),
  ] raise = fn(
    th_1 : @kernel.Thm,
  ) -> @list.List[
    (
      (@list.List[(Int64, @list.List[FolTerm])], (Int64, @list.List[FolTerm])),
      (Int64, @kernel.Thm),
    ),
  ] raise {
    let lconsts = @kernel.freesl(@kernel.hyp(th_1))
    let tm = @kernel.concl(th_1)
    let hlits = @basics.disjuncts(tm)
    let flits = hlits.map((x164 : @kernel.Term) => {
      fol_of_literal(Default::default(), lconsts, x164)
    })
    let basics = mk_contraposes_l(
      0L,
      th_1,
      Default::default(),
      flits,
      Default::default(),
    )
    if flits.all(fn(x165 : (Int64, @list.List[FolTerm])) -> Bool {
        let (p, _) = x165
        p < 0L
      }) {
      basics.prepend(
        (
          (
            flits.map(fn(
              x166 : (Int64, @list.List[FolTerm]),
            ) -> (Int64, @list.List[FolTerm]) {
              mk_negated(x166.0, x166.1)
            }),
            (1L, Default::default()),
          ),
          (-1L, th_1),
        ),
      )
    } else {
      basics
    }
  }
  let rawrules = @lib.itlist(
    fn(
      x172 : @kernel.Thm,
      x173 : @list.List[
        (
          (
            @list.List[(Int64, @list.List[FolTerm])],
            (Int64, @list.List[FolTerm]),
          ),
          (Int64, @kernel.Thm),
        ),
      ],
    ) -> @list.List[
      (
        (@list.List[(Int64, @list.List[FolTerm])], (Int64, @list.List[FolTerm])),
        (Int64, @kernel.Thm),
      ),
    ] raise {
      (fn(
        x170 : @list.List[
          (
            (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ],
      ) -> (
        @list.List[
          (
            (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ],
      ) -> @list.List[
        (
          (
            @list.List[(Int64, @list.List[FolTerm])],
            (Int64, @list.List[FolTerm]),
          ),
          (Int64, @kernel.Thm),
        ),
      ] raise {
        fn(
          x171 : @list.List[
            (
              (
                @list.List[(Int64, @list.List[FolTerm])],
                (Int64, @list.List[FolTerm]),
              ),
              (Int64, @kernel.Thm),
            ),
          ],
        ) -> @list.List[
          (
            (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ] {
          ((
            x168 : @list.List[
              (
                (
                  @list.List[(Int64, @list.List[FolTerm])],
                  (Int64, @list.List[FolTerm]),
                ),
                (Int64, @kernel.Thm),
              ),
            ],
            x169 : @list.List[
              (
                (
                  @list.List[(Int64, @list.List[FolTerm])],
                  (Int64, @list.List[FolTerm]),
                ),
                (Int64, @kernel.Thm),
              ),
            ],
          ) => @lib.union_eq(eqt_l, x168, x169))(x170, x171)
        }
      })(fol_of_hol_clause(x172))(x173)
    },
    thms,
    Default::default(),
  )
  let prs = @lib.setify(
    rawrules.map(fn(
      x178 : (
        (@list.List[(Int64, @list.List[FolTerm])], (Int64, @list.List[FolTerm])),
        (Int64, @kernel.Thm),
      ),
    ) -> Int64 {
      (fn(
        x176 : (
          @list.List[(Int64, @list.List[FolTerm])],
          (Int64, @list.List[FolTerm]),
        ),
      ) -> Int64 {
        (fn(x174 : (Int64, @list.List[FolTerm])) -> Int64 { x174.0 })(
          (fn(
            x175 : (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ),
          ) -> (Int64, @list.List[FolTerm]) {
            x175.1
          })(x176),
        )
      })(
        (fn(
          x177 : (
            (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ) -> (
          @list.List[(Int64, @list.List[FolTerm])],
          (Int64, @list.List[FolTerm]),
        ) {
          x177.0
        })(x178),
      )
    }),
  )
  let prules = prs.map(fn(
    t_1 : Int64,
  ) -> (
    Int64,
    @list.List[
      (
        (@list.List[(Int64, @list.List[FolTerm])], (Int64, @list.List[FolTerm])),
        (Int64, @kernel.Thm),
      ),
    ],
  ) {
    (
      t_1,
      @lib.filter(
        fn(
          x186 : (
            (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ) -> Bool {
          (fn(
            x184 : (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ),
          ) -> Bool {
            (fn(x182 : (Int64, @list.List[FolTerm])) -> Bool {
              (fn(x180 : Int64) -> Bool { t_1 == x180 })(
                (fn(x181 : (Int64, @list.List[FolTerm])) -> Int64 { x181.0 })(
                  x182,
                ),
              )
            })(
              (fn(
                x183 : (
                  @list.List[(Int64, @list.List[FolTerm])],
                  (Int64, @list.List[FolTerm]),
                ),
              ) -> (Int64, @list.List[FolTerm]) {
                x183.1
              })(x184),
            )
          })(
            (fn(
              x185 : (
                (
                  @list.List[(Int64, @list.List[FolTerm])],
                  (Int64, @list.List[FolTerm]),
                ),
                (Int64, @kernel.Thm),
              ),
            ) -> (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ) {
              x185.0
            })(x186),
          )
        },
        rawrules,
      ),
    )
  })
  let srules = @lib.sort(
    fn(
      x187 : (
        Int64,
        @list.List[
          (
            (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ],
      ),
      x188 : (
        Int64,
        @list.List[
          (
            (
              @list.List[(Int64, @list.List[FolTerm])],
              (Int64, @list.List[FolTerm]),
            ),
            (Int64, @kernel.Thm),
          ),
        ],
      ),
    ) -> Bool {
      let (p_1, _) = x187
      let (q, _) = x188
      let t189 = Int64::abs(q)
      Int64::abs(p_1) <= t189
    },
    prules,
  )
  srules
}

///|
fn[TA : Compare, TB : Compare] eqt_l(
  x155 : (TA, (TB, @kernel.Thm)),
  x156 : (TA, (TB, @kernel.Thm)),
) -> Bool {
  let (a1, (b1, c1)) = x155
  let (a2, (b2, c2)) = x156
  a1 == a2 && b1 == b2 && @basics.equals_thm(c1, c2)
}

///|
fn[TC, TD] mk_contraposes_l(
  n : Int64,
  th : TD,
  used : @list.List[(Int64, TC)],
  unused : @list.List[(Int64, TC)],
  sofar : @list.List[((@list.List[(Int64, TC)], (Int64, TC)), (Int64, TD))],
) -> @list.List[((@list.List[(Int64, TC)], (Int64, TC)), (Int64, TD))] raise {
  match unused {
    Empty => sofar
    More(h, tail=t) => {
      let nw = (
        (
          used
          .concat(t)
          .map(fn(x162 : (Int64, TC)) -> (Int64, TC) {
            mk_negated(x162.0, x162.1)
          }),
          h,
        ),
        (n, th),
      )
      mk_contraposes_l(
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
/// `optimize_rules`
fn optimize_rules(
  rules : @list.List[
    (
      Int64,
      @list.List[
        (
          (@list.List[FolAtom], (Int64, @list.List[FolTerm])),
          (Int64, @kernel.Thm),
        ),
      ],
    ),
  ],
) -> @list.List[
  (
    Int64,
    @list.List[
      (
        (@list.List[FolAtom], (Int64, @list.List[FolTerm])),
        (Int64, @kernel.Thm),
      ),
    ],
  ),
] {
  rules.map(fn(x) { (x.0, optimize_clause_order_l(x.1)) })
}

///|
fn[TA, TB, TC] optimize_clause_order_l(
  cls : @list.List[((@list.List[TA], TB), TC)],
) -> @list.List[((@list.List[TA], TB), TC)] {
  @lib.sort(
    fn(
      x191 : ((@list.List[TA], TB), TC),
      x192 : ((@list.List[TA], TB), TC),
    ) -> Bool {
      let ((l1, _), _) = x191
      let ((l2, _), _) = x192
      let t193 = Int32::to_int64(l2.length())
      Int32::to_int64(l1.length()) <= t193
    },
    cls,
  )
}

///|
let clear_contrapos_cache_c : @lib.Cell[(Unit) -> Unit raise] = @lib.Cell::new(
  "clear_contrapos_cache",
)

///|
/// `clear_contrapos_cache`
pub fn clear_contrapos_cache(x : Unit) -> Unit raise {
  clear_contrapos_cache_c.get()(x)
}

///|
let make_hol_contrapos_c : @lib.Cell[
  ((Int64, @kernel.Thm)) -> @kernel.Thm raise,
] = @lib.Cell::new("make_hol_contrapos")

///|
/// `make_hol_contrapos`
pub fn make_hol_contrapos(x : (Int64, @kernel.Thm)) -> @kernel.Thm raise {
  make_hol_contrapos_c.get()(x)
}

///|
/// clear_contrapos_cache, make_hol_contrapos
fn step_14() -> Unit raise {
  let disj_ac : (@kernel.Term) -> @kernel.Thm raise = @theorems.ac(
    @theorems.thm("DISJ_ACI"),
  )
  let imp_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.rewr_conv(
    @class.taut(
      @term_syntax.parse_term("((a : Bool) || (b : Bool)) == (!b → a)"),
    ),
  )
  let t199 = @class.taut(@term_syntax.parse_term("!!(a : Bool) == a"))
  let push_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x196 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> (@kernel.Term) -> @kernel.Thm raise {
      let s197 = @equal.top_sweep_conv(x196)
      fn(x198 : @kernel.Term) -> @kernel.Thm raise { s197(x198) }
    },
    @list.cons(
      @class.taut(
        @term_syntax.parse_term("!((a : Bool) || (b : Bool)) == (!a && !b)"),
      ),
      @list.singleton(t199),
    ),
  )
  let pull_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x200 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> (@kernel.Term) -> @kernel.Thm raise {
      let s201 = @equal.depth_conv(x200)
      fn(x202 : @kernel.Term) -> @kernel.Thm raise { s201(x202) }
    },
    @list.singleton(
      @class.taut(
        @term_syntax.parse_term("(!(a : Bool) || !(b : Bool)) == !(a && b)"),
      ),
    ),
  )
  let imf_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.rewr_conv(
    @class.taut(@term_syntax.parse_term("!(p : Bool) == (p → false)")),
  )
  let memory = Ref::{ val: Default::default(), }
  let clear_contrapos_cache : (Unit) -> Unit raise = fn(_ : Unit) -> Unit {
    memory.val = Default::default()
    ()
  }
  let make_hol_contrapos : ((Int64, @kernel.Thm)) -> @kernel.Thm raise = fn(
    x204 : (Int64, @kernel.Thm),
  ) -> @kernel.Thm raise {
    let (n, th) = x204
    let tm = @kernel.concl(th)
    let key = (n, tm)
    @lib.assoc(key, memory.val) catch {
      Failure(_) =>
        if n < 0L {
          @equal.conv_rule(@equal.thenc(pull_conv, imf_conv), th)
        } else {
          let djs = @basics.disjuncts(tm)
          let acth = if n == 0L {
            th
          } else {
            let (ldjs, rdjs) = @lib.chop_list(@lib.int64_to_int(n), djs)
            let t205 = ldjs.concat(@lib.tl(rdjs))
            let ndjs = t205.prepend(@lib.hd(rdjs))
            @kernel.eq_mp(
              disj_ac(@basics.mk_eq(tm, @bool.list_mk_disj(ndjs))),
              th,
            )
          }
          let fth = if Int32::to_int64(djs.length()) == 1L {
            acth
          } else {
            @equal.conv_rule(@equal.thenc(imp_conv, push_conv), acth)
          }
          {
            memory.val = memory.val.prepend((key, fth))
            ()
          }
          fth
        }
      e => raise e
    }
  }
  let (clear_contrapos_cache_1, make_hol_contrapos_1) = (
    clear_contrapos_cache, make_hol_contrapos,
  )
  clear_contrapos_cache_c.set(clear_contrapos_cache_1)
  make_hol_contrapos_c.set(make_hol_contrapos_1)
}

///|
/// finish_RULE
fn step_15() -> Unit raise {
  let t207 = @class.taut(@term_syntax.parse_term("((p : Bool) → !p) == !p"))
  finish_rule_c.set(
    @simp.gen_rewrite_rule(
      fn(
        x206 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> (@kernel.Term) -> @kernel.Thm raise {
        x206
      },
      @list.cons(
        @class.taut(@term_syntax.parse_term("(!(p : Bool) → p) == p")),
        @list.singleton(t207),
      ),
    ),
  )
}

///|
let finish_rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new(
  "finish_RULE",
)

///|
/// `finish_RULE`
pub fn finish_rule(x : @kernel.Thm) -> @kernel.Thm raise {
  finish_rule_c.get()(x)
}

///|
/// `meson_to_hol`
fn meson_to_hol(
  insts : @list.List[(FolTerm, Int64)],
  goal : FolGoal,
) -> @kernel.Thm raise {
  let hol_negate : (@kernel.Term) -> @kernel.Term raise = fn(
    tm : @kernel.Term,
  ) -> @kernel.Term raise {
    @basics.dest_neg(tm) catch {
      Failure(_) => @bool.mk_neg(tm)
      e => raise e
    }
  }
  let merge_inst = fn(
    pair : (FolTerm, Int64),
    current : @list.List[(FolTerm, Int64)],
  ) -> @list.List[(FolTerm, Int64)] raise {
    let (t, x) = pair
    current.prepend((fol_subst(current, t), x))
  }
  match goal {
    FolGoal::Subgoal(g, gs, (n, th), _, locin) => {
      let newins = @lib.itlist(merge_inst, locin, insts)
      let g_p = fol_inst(newins, g)
      let hol_g = hol_of_literal(g_p.0, g_p.1)
      let ths = gs.map((sub : FolGoal) => meson_to_hol(newins, sub))
      let hth = if @basics.equals_thm(th, @bool.thm("TRUTH")) {
        @kernel.assume_rule(hol_g)
      } else {
        let cth = make_hol_contrapos((n, th))
        if ths == Default::default() {
          cth
        } else {
          let t217 = @lib.end_itlist(@bool.conj, ths)
          @drule.match_mp(cth)(t217)
        }
      }
      let ith = @drule.part_match(
        fn(x218 : @kernel.Term) -> @kernel.Term { x218 },
        hth,
      )(hol_g)
      finish_rule(@bool.disch(hol_negate(@kernel.concl(ith)), ith))
    }
  }
}

///|
/// create_equality_axioms
fn step_17() -> Unit raise {
  let t224 = @tactics.conv_tac(@class.taut)
  let t223 = @simp.asm_rewrite_tac(Default::default())
  let t222 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == (y : A)"))
  let t225 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@simp.rewrite_tac(Default::default()), t222),
      t223,
    ),
    t224,
  )
  let eq_thms = @bool.conjuncts_rule(
    @tactics.prove(
      @term_syntax.parse_term(
        "(x : A) == x && (!(x == (y : A)) || !(x == (z : A)) || y == z)",
      ),
      t225,
    ),
  )
  let imp_elim_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.rewr_conv(
    @class.taut(
      @term_syntax.parse_term("((a : Bool) → (b : Bool)) == (!a || b)"),
    ),
  )
  let eq_elim_rule : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(
    @class.taut(@term_syntax.parse_term("(a : Bool) == (b : Bool) → b || !a")),
  )
  let veq_tm = @kernel.rator(@kernel.rator(@kernel.concl(@lib.hd(eq_thms))))
  fn tm_consts(
    tm : @kernel.Term,
    acc : @list.List[(@kernel.Term, Int64)],
  ) -> @list.List[(@kernel.Term, Int64)] raise {
    let (fn_, args) = @basics.strip_comb(tm)
    if args == Default::default() {
      acc
    } else {
      @lib.itlist(
        tm_consts,
        args,
        @lib.insert((fn_, Int32::to_int64(args.length())), acc),
      )
    }
  }
  fn fm_consts(
    tm_1 : @kernel.Term,
    x235 : (
      @list.List[(@kernel.Term, Int64)],
      @list.List[(@kernel.Term, Int64)],
    ),
  ) -> (@list.List[(@kernel.Term, Int64)], @list.List[(@kernel.Term, Int64)]) raise {
    let (preds, funs) as acc_1 = x235
    fm_consts(@basics.dest_forall(tm_1).1, acc_1) catch {
      Failure(_) =>
        fm_consts(@basics.dest_exists(tm_1).1, acc_1) catch {
          Failure(_) =>
            try {
              let (l, r) = @basics.dest_conj(tm_1)
              fm_consts(l, fm_consts(r, acc_1))
            } catch {
              Failure(_) =>
                try {
                  let (l_1, r_1) = @basics.dest_disj(tm_1)
                  fm_consts(l_1, fm_consts(r_1, acc_1))
                } catch {
                  Failure(_) =>
                    try {
                      let (l_2, r_2) = @basics.dest_imp(tm_1)
                      fm_consts(l_2, fm_consts(r_2, acc_1))
                    } catch {
                      Failure(_) =>
                        fm_consts(@basics.dest_neg(tm_1), acc_1) catch {
                          Failure(_) =>
                            try {
                              let (l_3, r_3) = @kernel.dest_eq(tm_1)
                              if @kernel.type_of(l_3) == @kernel.bool_ty {
                                fm_consts(r_3, fm_consts(l_3, acc_1))
                              } else {
                                raise Failure("atomic equality")
                              }
                            } catch {
                              Failure(_) => {
                                let (pred, args_1) = @basics.strip_comb(tm_1)
                                if args_1 == Default::default() {
                                  acc_1
                                } else {
                                  let t236 = @lib.itlist(
                                    tm_consts, args_1, funs,
                                  )
                                  (
                                    @lib.insert(
                                      (pred, Int32::to_int64(args_1.length())),
                                      preds,
                                    ),
                                    t236,
                                  )
                                }
                              }
                              e => raise e
                            }
                          e => raise e
                        }
                      e => raise e
                    }
                  e => raise e
                }
              e => raise e
            }
          e => raise e
        }
      e => raise e
    }
  }
  let create_congruence_axiom : (Bool) -> (((@kernel.Term, Int64)) -> @kernel.Thm raise) raise = fn(
    pflag : Bool,
  ) -> ((@kernel.Term, Int64)) -> @kernel.Thm raise {
    fn(x238 : (@kernel.Term, Int64)) -> @kernel.Thm raise {
      let (tm_2, len) = x238
      let (atys, _) = @lib.splitlist(
        fn(ty : @kernel.HolType) -> (@kernel.HolType, @kernel.HolType) raise {
          let (op, l_4) = @kernel.dest_type(ty)
          if op == "fun" {
            let t240 = @lib.hd(@lib.tl(l_4))
            (@lib.hd(l_4), t240)
          } else {
            @lib.failure()
          }
        },
        @kernel.type_of(tm_2),
      )
      let ctys = @lib.chop_list(@lib.int64_to_int(len), atys).0
      let largs = ctys.map(fn(x241 : @kernel.HolType) -> @kernel.Term {
        @basics.genvar(x241)
      })
      let rargs = ctys.map(fn(x242 : @kernel.HolType) -> @kernel.Term {
        @basics.genvar(x242)
      })
      let t252 = @kernel.refl(tm_2)
      let th1 = @lib.zip(largs, rargs)
        .map(fn(x251 : (@kernel.Term, @kernel.Term)) -> @kernel.Thm raise {
          @kernel.assume_rule(
            (fn(x250 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
              @basics.mk_eq(x250.0, x250.1)
            })(x251),
          )
        })
        .fold(init=t252, fn(
          x249 : @kernel.Thm,
          x248 : @kernel.Thm,
        ) -> @kernel.Thm raise {
          (fn(x246 : @kernel.Thm) -> (@kernel.Thm) -> @kernel.Thm raise {
            fn(x247 : @kernel.Thm) -> @kernel.Thm raise {
              ((x244 : @kernel.Thm, x245 : @kernel.Thm) => {
                @lib.curry(
                  fn(x243 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
                    @kernel.mk_comb_rule(x243.0, x243.1)
                  },
                  x244,
                  x245,
                )
              })(x246, x247)
            }
          })(x249)(x248)
        })
      let th2 = if pflag { eq_elim_rule(th1) } else { th1 }
      @lib.itlist(
        fn(e : @kernel.Term, th : @kernel.Thm) -> @kernel.Thm raise {
          @equal.conv_rule(imp_elim_conv, @bool.disch(e, th))
        },
        @kernel.hyp(th2),
        th2,
      )
    }
  }
  create_equality_axioms_c.set(fn(
    tms : @list.List[@kernel.Term],
  ) -> @list.List[@kernel.Thm] raise {
    let (preds_1, funs_1) = @lib.itlist(
      fm_consts,
      tms,
      (Default::default(), Default::default()),
    )
    let (eqs0, noneqs) = @lib.partition(
      fn(x256 : (@kernel.Term, Int64)) -> Bool raise {
        let (t, _) = x256
        @kernel.is_const(t) && @kernel.dest_const(t).0 == "="
      },
      preds_1,
    )
    if eqs0 == Default::default() {
      Default::default()
    } else {
      let pcongs = noneqs.map(create_congruence_axiom(true))
      let fcongs = funs_1.map(create_congruence_axiom(false))
      let (preds1, _) = @lib.itlist(
        fm_consts,
        pcongs
        .concat(fcongs)
        .map(fn(x257 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x257) }),
        (Default::default(), Default::default()),
      )
      let eqs1 = @lib.filter(
        fn(x258 : (@kernel.Term, Int64)) -> Bool raise {
          let (t_1, _) = x258
          @kernel.is_const(t_1) && @kernel.dest_const(t_1).0 == "="
        },
        preds1,
      )
      let eqs = @lib.union(eqs0, eqs1)
      let equivs = @lib.itlist(
        fn(
          x266 : (@kernel.Term, Int64),
          x267 : @list.List[@kernel.Thm],
        ) -> @list.List[@kernel.Thm] raise {
          (fn(
            x263 : @list.List[@kernel.Thm],
          ) -> (@list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
            fn(x264 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] {
              ((x261 : @list.List[@kernel.Thm], x262 : @list.List[@kernel.Thm]) => {
                @lib.union_eq(
                  fn(x259 : @kernel.Thm, x260 : @kernel.Thm) -> Bool {
                    @basics.equals_thm(x259, x260)
                  },
                  x261,
                  x262,
                )
              })(x263, x264)
            }
          })(
            (fn(x265 : (@kernel.Term, Int64)) -> @list.List[@kernel.Thm] raise {
              ((x227, x228) => {
                create_equivalence_axioms_l(veq_tm, eq_thms, x227, x228)
              })(x265.0, x265.1)
            })(x266),
          )(x267)
        },
        eqs,
        Default::default(),
      )
      equivs.concat(pcongs.concat(fcongs))
    }
  })
}

///|
let create_equality_axioms_c : @lib.Cell[
  (@list.List[@kernel.Term]) -> @list.List[@kernel.Thm] raise,
] = @lib.Cell::new("create_equality_axioms")

///|
/// `create_equality_axioms`
pub fn create_equality_axioms(
  x : @list.List[@kernel.Term],
) -> @list.List[@kernel.Thm] raise {
  create_equality_axioms_c.get()(x)
}

///|
fn[TA] create_equivalence_axioms_l(
  veq_tm : @kernel.Term,
  eq_thms : @list.List[@kernel.Thm],
  eq : @kernel.Term,
  _ : TA,
) -> @list.List[@kernel.Thm] raise {
  let t229 = @kernel.type_of(eq)
  let tyins = @basics.type_match(
    @kernel.type_of(veq_tm),
    t229,
    Default::default(),
  )
  eq_thms.map(fn(x231 : @kernel.Thm) -> @kernel.Thm {
    ((x230 : @kernel.Thm) => @kernel.inst_type(tyins, x230))(x231)
  })
}

///|
/// perform_brand_modification
fn step_18() -> Unit raise {
  let subterms_irrefl = (
    x268 : @list.List[@kernel.Term],
    x269 : @kernel.Term,
    x270 : @list.List[@kernel.Term],
  ) => subterms_irrefl_l(x268, x269, x270)
  let _ = (
    x273 : @list.List[@kernel.Term],
    x274 : @kernel.Term,
    x275 : @list.List[@kernel.Term],
  ) => subterms_refl_l(x273, x274, x275)
  let t278 = @simp.rewr_conv(
    @class.taut(
      @term_syntax.parse_term("((a : Bool) → (b : Bool)) == (!a || b)"),
    ),
  )
  let clausify : (@kernel.Thm) -> @kernel.Thm raise = (x279 : @kernel.Thm) => {
    @equal.conv_rule(t278, x279)
  }
  fn brand(
    tms : @list.List[@kernel.Term],
    th : @kernel.Thm,
  ) -> @kernel.Thm raise {
    if tms == Default::default() {
      th
    } else {
      let tm_2 = @lib.hd(tms)
      let gv = @basics.genvar(@kernel.type_of(tm_2))
      let eq = @basics.mk_eq(gv, tm_2)
      let th_p = clausify(
        @bool.disch(
          eq,
          @equal.subs(@list.singleton(@equal.sym(@kernel.assume_rule(eq))), th),
        ),
      )
      let tms_p = @lib.tl(tms).map((x282 : @kernel.Term) => {
        @basics.subst(@list.singleton((gv, tm_2)), x282)
      })
      brand(tms_p, th_p)
    }
  }
  let brand_congs : (@kernel.Thm) -> @kernel.Thm raise = fn(
    th_1 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let lconsts_2 = @kernel.freesl(@kernel.hyp(th_1))
    let lits = @basics.disjuncts(@kernel.concl(th_1))
    let atoms = lits.map(fn(t : @kernel.Term) -> @kernel.Term raise {
      @basics.dest_neg(t) catch {
        Failure(_) => t
        e => raise e
      }
    })
    let (eqs, noneqs) = @lib.partition(
      fn(t_1 : @kernel.Term) -> Bool raise {
        try @kernel.dest_const(@basics.strip_comb(t_1).0).0 == "=" catch {
          Failure(_) => false
          e => raise e
        }
      },
      atoms,
    )
    let acc_2 = @lib.itlist(
      (x286 : @kernel.Term, x287 : @list.List[@kernel.Term]) => {
        subterms_irrefl(lconsts_2, x286, x287)
      },
      noneqs,
      Default::default(),
    )
    let uts = @lib.itlist(
      fn(
        x297 : @kernel.Term,
        x298 : @list.List[@kernel.Term],
      ) -> @list.List[@kernel.Term] raise {
        (fn(
          x295 : (@kernel.Term, @list.List[@kernel.Term]),
        ) -> (@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
          (fn(
            x292 : @list.List[@kernel.Term],
          ) -> (@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
            fn(
              x293 : @list.List[@kernel.Term],
            ) -> @list.List[@kernel.Term] raise {
              ((
                x290 : @list.List[@kernel.Term],
                x291 : @list.List[@kernel.Term],
              ) => {
                @lib.itlist(
                  (x288 : @kernel.Term, x289 : @list.List[@kernel.Term]) => {
                    subterms_irrefl(lconsts_2, x288, x289)
                  },
                  x290,
                  x291,
                )
              })(x292, x293)
            }
          })(
            (fn(
              x294 : (@kernel.Term, @list.List[@kernel.Term]),
            ) -> @list.List[@kernel.Term] {
              x294.1
            })(x295),
          )
        })(
          (fn(x296 : @kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) {
            @basics.strip_comb(x296)
          })(x297),
        )(x298)
      },
      eqs,
      acc_2,
    )
    let sts = @lib.sort(
      fn(s : @kernel.Term, t_2 : @kernel.Term) -> Bool {
        !@basics.free_in(s, t_2)
      },
      uts,
    )
    brand(sts, th_1)
  }
  let brande : (@kernel.Thm) -> @kernel.Thm raise = fn(
    th_2 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let tm_3 = @kernel.concl(th_2)
    let (l, r) = @kernel.dest_eq(tm_3)
    let gv_1 = @basics.genvar(@kernel.type_of(l))
    let eq_1 = @basics.mk_eq(r, gv_1)
    let t302 = @kernel.assume_rule(eq_1)
    clausify(
      @bool.disch(
        eq_1,
        @kernel.eq_mp(@equal.ap_term(@kernel.rator(tm_3), t302), th_2),
      ),
    )
  }
  let ldisj_cases : (@kernel.Thm) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise = fn(
    th_3 : @kernel.Thm,
  ) -> (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(lth : @kernel.Thm) -> (@kernel.Thm) -> @kernel.Thm raise {
      fn(rth : @kernel.Thm) -> @kernel.Thm raise {
        let t306 = @bool.disj2(@kernel.concl(lth), rth)
        @bool.disj_cases(th_3, @bool.disj1(lth, @kernel.concl(rth)), t306)
      }
    }
  }
  let t307 = @simp.rewr_conv(@equal.gsym(@theorems.thm("DISJ_ASSOC")))
  let associate : (@kernel.Thm) -> @kernel.Thm raise = (x308 : @kernel.Thm) => {
    @equal.conv_rule(t307, x308)
  }
  fn brand_trans(th_4 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
    let tm_4 = @kernel.concl(th_4)
    try {
      let (l_1, r_1) = @basics.dest_disj(tm_4)
      if @basics.is_eq(l_1) {
        let lth_1 = @kernel.assume_rule(l_1)
        let lth1 = brande(lth_1)
        let lth2 = brande(@equal.sym(lth_1))
        let rth_1 = brand_trans(@kernel.assume_rule(r_1))
        let t312 = ldisj_cases(th_4)(lth2)
        let t314 = rth_1.map(fn(x313 : @kernel.Thm) -> @kernel.Thm raise {
          associate(t312(x313))
        })
        let t310 = ldisj_cases(th_4)(lth1)
        rth_1
        .map(fn(x311 : @kernel.Thm) -> @kernel.Thm raise {
          associate(t310(x311))
        })
        .concat(t314)
      } else {
        let rth_2 = brand_trans(@kernel.assume_rule(r_1))
        let t315 = @kernel.assume_rule(l_1)
        rth_2.map(ldisj_cases(th_4)(t315))
      }
    } catch {
      Failure(_) =>
        if @basics.is_eq(tm_4) {
          let t316 = brande(@equal.sym(th_4))
          @list.cons(brande(th_4), @list.singleton(t316))
        } else {
          @list.singleton(th_4)
        }
      e => raise e
    }
  }
  let find_eqs : (@kernel.Term) -> @list.List[@kernel.Term] raise = (
    x318 : @kernel.Term,
  ) => {
    @basics.find_terms(
      fn(t_3 : @kernel.Term) -> Bool raise {
        try @kernel.dest_const(t_3).0 == "=" catch {
          Failure(_) => false
          e => raise e
        }
      },
      x318,
    )
  }
  let reflexate : (@list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise = fn(
    ths : @list.List[@kernel.Thm],
  ) -> @list.List[@kernel.Thm] raise {
    let eqs_1 = @lib.itlist(
      fn(
        x324 : @kernel.Thm,
        x325 : @list.List[@kernel.Term],
      ) -> @list.List[@kernel.Term] raise {
        (fn(
          x322 : @kernel.Term,
        ) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
          (fn(
            x320 : @list.List[@kernel.Term],
          ) -> (@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
            fn(x321 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] {
              @lib.union(x320, x321)
            }
          })(find_eqs(x322))
        })(
          (fn(x323 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x323) })(x324),
        )(x325)
      },
      ths,
      Default::default(),
    )
    let tys = eqs_1.map(fn(x331 : @kernel.Term) -> @kernel.HolType raise {
      (fn(x330 : (String, @kernel.HolType)) -> @kernel.HolType raise {
        (fn(x328 : @kernel.HolType) -> @kernel.HolType raise {
          (fn(
            x327 : (String, @list.List[@kernel.HolType]),
          ) -> @kernel.HolType raise {
            @lib.hd(
              (fn(
                x326 : (String, @list.List[@kernel.HolType]),
              ) -> @list.List[@kernel.HolType] {
                x326.1
              })(x327),
            )
          })(@kernel.dest_type(x328))
        })(
          (fn(x329 : (String, @kernel.HolType)) -> @kernel.HolType { x329.1 })(
            x330,
          ),
        )
      })(@kernel.dest_const(x331))
    })
    let gvs = tys.map(fn(x332 : @kernel.HolType) -> @kernel.Term {
      @basics.genvar(x332)
    })
    @lib.itlist(
      fn(
        v : @kernel.Term,
        acc_3 : @list.List[@kernel.Thm],
      ) -> @list.List[@kernel.Thm] {
        acc_3.prepend(@kernel.refl(v))
      },
      gvs,
      ths,
    )
  }
  perform_brand_modification_c.set(fn(
    ths_1 : @list.List[@kernel.Thm],
  ) -> @list.List[@kernel.Thm] raise {
    if ths_1.any((x340 : @kernel.Thm) => {
        @lib.can(
          fn(x339 : @kernel.Thm) -> @kernel.Term raise {
            ((x337 : @kernel.Term) => {
              @basics.find_term(
                fn(x336 : @kernel.Term) -> Bool { @basics.is_eq(x336) },
                x337,
              )
            })(
              (fn(x338 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x338) })(
                x339,
              ),
            )
          },
          x340,
        )
      }) {
      let ths_p = ths_1.map(brand_congs)
      let ths_p_p = @lib.itlist(
        fn(
          x347 : @kernel.Thm,
          x348 : @list.List[@kernel.Thm],
        ) -> @list.List[@kernel.Thm] raise {
          (fn(
            x345 : @list.List[@kernel.Thm],
          ) -> (@list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
            fn(x346 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] {
              ((x343 : @list.List[@kernel.Thm], x344 : @list.List[@kernel.Thm]) => {
                @lib.union_eq(
                  fn(x341 : @kernel.Thm, x342 : @kernel.Thm) -> Bool {
                    @basics.equals_thm(x341, x342)
                  },
                  x343,
                  x344,
                )
              })(x345, x346)
            }
          })(brand_trans(x347))(x348)
        },
        ths_p,
        Default::default(),
      )
      reflexate(ths_p_p)
    } else {
      ths_1
    }
  })
}

///|
let perform_brand_modification_c : @lib.Cell[
  (@list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise,
] = @lib.Cell::new("perform_brand_modification")

///|
/// `perform_brand_modification`
fn perform_brand_modification(
  x : @list.List[@kernel.Thm],
) -> @list.List[@kernel.Thm] raise {
  perform_brand_modification_c.get()(x)
}

///|
fn subterms_irrefl_l(
  lconsts : @list.List[@kernel.Term],
  tm : @kernel.Term,
  acc : @list.List[@kernel.Term],
) -> @list.List[@kernel.Term] raise {
  let subterms_refl = (
    x273 : @list.List[@kernel.Term],
    x274 : @kernel.Term,
    x275 : @list.List[@kernel.Term],
  ) => subterms_refl_l(x273, x274, x275)
  if @kernel.is_var(tm) || @kernel.is_const(tm) {
    acc
  } else {
    let (_, args) = @basics.strip_comb(tm)
    @lib.itlist(
      (x271 : @kernel.Term, x272 : @list.List[@kernel.Term]) => {
        subterms_refl(lconsts, x271, x272)
      },
      args,
      acc,
    )
  }
}

///|
fn subterms_refl_l(
  lconsts_1 : @list.List[@kernel.Term],
  tm_1 : @kernel.Term,
  acc_1 : @list.List[@kernel.Term],
) -> @list.List[@kernel.Term] raise {
  let subterms_refl = (
    x273 : @list.List[@kernel.Term],
    x274 : @kernel.Term,
    x275 : @list.List[@kernel.Term],
  ) => subterms_refl_l(x273, x274, x275)
  if @kernel.is_var(tm_1) {
    if lconsts_1.contains(tm_1) {
      @lib.insert(tm_1, acc_1)
    } else {
      acc_1
    }
  } else if @kernel.is_const(tm_1) {
    @lib.insert(tm_1, acc_1)
  } else {
    let (_, args_1) = @basics.strip_comb(tm_1)
    @lib.itlist(
      (x276 : @kernel.Term, x277 : @list.List[@kernel.Term]) => {
        subterms_refl(lconsts_1, x276, x277)
      },
      args_1,
      @lib.insert(tm_1, acc_1),
    )
  }
}

///|
/// `POLY_ASSUME_TAC`
#warnings("-unused_error_type")
pub fn poly_assume_tac(
  ths_1 : @list.List[@kernel.Thm],
) -> @tactics.Tactic raise {
  fn grab_constants(
    tm : @kernel.Term,
    acc : @list.List[@kernel.Term],
  ) -> @list.List[@kernel.Term] raise {
    if @basics.is_forall(tm) || @basics.is_exists(tm) {
      grab_constants(@basics.body(@kernel.rand(tm)), acc)
    } else if @bool.is_iff(tm) ||
      @basics.is_imp(tm) ||
      @basics.is_conj(tm) ||
      @basics.is_disj(tm) {
      let t359 = grab_constants(@equal.lhand(tm), acc)
      grab_constants(@kernel.rand(tm), t359)
    } else if @basics.is_neg(tm) {
      grab_constants(@kernel.rand(tm), acc)
    } else {
      @lib.union(
        @basics.find_terms(
          fn(x360 : @kernel.Term) -> Bool { @kernel.is_const(x360) },
          tm,
        ),
        acc,
      )
    }
  }
  let match_consts : ((@kernel.Term, @kernel.Term)) -> @list.List[
    (@kernel.HolType, @kernel.HolType),
  ] raise = fn(
    x361 : (@kernel.Term, @kernel.Term),
  ) -> @list.List[(@kernel.HolType, @kernel.HolType)] raise {
    let (tm1, tm2) = x361
    let (s1, ty1) = @kernel.dest_const(tm1)
    let (s2, ty2) = @kernel.dest_const(tm2)
    if s1 == s2 {
      @basics.type_match(ty1, ty2, Default::default())
    } else {
      raise Failure("match_consts")
    }
  }
  let polymorph : (@list.List[@kernel.Term]) -> ((@kernel.Thm) -> @list.List[
    @kernel.Thm,
  ] raise) raise = fn(
    mconsts : @list.List[@kernel.Term],
  ) -> (@kernel.Thm) -> @list.List[@kernel.Thm] raise {
    fn(th : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
      let t365 = @lib.unions(
        @kernel.hyp(th).map(fn(
          x364 : @kernel.Term,
        ) -> @list.List[@kernel.HolType] {
          @kernel.type_vars_in_term(x364)
        }),
      )
      let tvs = @lib.subtract(
        @kernel.type_vars_in_term(@kernel.concl(th)),
        t365,
      )
      if tvs == Default::default() {
        @list.singleton(th)
      } else {
        let pconsts = grab_constants(@kernel.concl(th), Default::default())
        let tyins = @lib.mapfilter(
          match_consts,
          @lib.allpairs(
            fn(
              x_1 : @kernel.Term,
              y_1 : @kernel.Term,
            ) -> (@kernel.Term, @kernel.Term) {
              (x_1, y_1)
            },
            pconsts,
            mconsts,
          ),
        )
        let ths_p = setify_p_l(
          fn(th_1 : @kernel.Thm) -> (@kernel.Thm) -> Bool raise {
            fn(th_p : @kernel.Thm) -> Bool {
              let t370 = @kernel.dest_thm(th_p)
              Compare::compare(@kernel.dest_thm(th_1), t370) <= 0
            }
          },
          fn(x371 : @kernel.Thm) -> (@kernel.Thm) -> Bool raise {
            fn(x372 : @kernel.Thm) -> Bool { @basics.equals_thm(x371, x372) }
          },
          @lib.mapfilter(
            fn(
              x375 : @list.List[(@kernel.HolType, @kernel.HolType)],
            ) -> @kernel.Thm {
              @kernel.inst_type(x375, th)
            },
            tyins,
          ),
        )
        if ths_p == Default::default() {
          @lib.warn(true, "No useful-looking instantiations of lemma")
          @list.singleton(th)
        } else {
          ths_p
        }
      }
    }
  }
  fn polymorph_all(
    mconsts_1 : @list.List[@kernel.Term],
    ths : @list.List[@kernel.Thm],
    acc_1 : @list.List[@kernel.Thm],
  ) -> @list.List[@kernel.Thm] raise {
    if ths == Default::default() {
      acc_1
    } else {
      let t379 = @lib.hd(ths)
      let ths_p_1 = polymorph(mconsts_1)(t379)
      let mconsts_p = @lib.itlist(
        grab_constants,
        ths_p_1.map(fn(x380 : @kernel.Thm) -> @kernel.Term {
          @kernel.concl(x380)
        }),
        mconsts_1,
      )
      let t383 = @lib.union_eq(
        fn(x381 : @kernel.Thm, x382 : @kernel.Thm) -> Bool {
          @basics.equals_thm(x381, x382)
        },
        ths_p_1,
        acc_1,
      )
      polymorph_all(mconsts_p, @lib.tl(ths), t383)
    }
  }
  fn(gl : @tactics.Goal) -> @tactics.Goalstate raise {
    let (asl, _) = gl
    let mconsts_2 = @lib.itlist(
      fn(
        pair : (String, @kernel.Thm),
        acc : @list.List[@kernel.Term],
      ) -> @list.List[@kernel.Term] raise {
        grab_constants(@kernel.concl(pair.1), acc)
      },
      asl,
      Default::default(),
    )
    let ths_p_2 = polymorph_all(mconsts_2, ths_1, Default::default())
    @tactics.map_every((th : @kernel.Thm) => @tactics.assume_tac(th), ths_p_2)(
      gl,
    )
  }
}

///|
fn[TA] uniq_p_l(
  eq : (TA) -> ((TA) -> Bool raise) raise,
  l : @list.List[TA],
) -> @list.List[TA] raise {
  match l {
    More(x, tail=More(y, tail=_) as t) => {
      let t_p = uniq_p_l(eq, t)
      if eq(x)(y) {
        t_p
      } else if physical_equal(t_p, t) {
        l
      } else {
        t_p.prepend(x)
      }
    }
    _ => l
  }
}

///|
fn[TB] setify_p_l(
  le : (TB) -> ((TB) -> Bool raise) raise,
  eq_1 : (TB) -> ((TB) -> Bool raise) raise,
  s : @list.List[TB],
) -> @list.List[TB] raise {
  uniq_p_l(
    eq_1,
    @lib.sort(
      fn(x354 : TB, x355 : TB) -> Bool raise {
        let s356 = le(x354)
        s356(x355)
      },
      s,
    ),
  )
}

///|
/// `SIMPLE_MESON_REFUTE`
fn simple_meson_refute(
  min : Int64,
  max : Int64,
  inc : Int64,
  ths : @list.List[@kernel.Thm],
) -> @kernel.Thm raise {
  clear_contrapos_cache(())
  {
    inferences().val = 0L
    ()
  }
  let old_dcutin = meson_dcutin().val
  if meson_depth {
    meson_dcutin().val = 100001L
    ()
  } else {
    ()
  }
  let ths_p = if meson_brand {
    perform_brand_modification(ths)
  } else {
    ths.concat(
      create_equality_axioms(
        ths.map(fn(x400 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x400) }),
      ),
    )
  }
  let rules = optimize_rules(fol_of_hol_clauses(ths_p))
  let (proof, (insts, _, _)) = solve_goal(rules, meson_depth, min, max, inc)(
    (1L, Default::default()),
  )
  {
    meson_dcutin().val = old_dcutin
    ()
  }
  meson_to_hol(insts, proof)
}

///|
/// `CONJUNCTS_THEN'`
pub fn conjuncts_then_p(
  ttac : @tactics.ThmTactic,
  cth : @kernel.Thm,
) -> @tactics.Tactic raise {
  let t404 = ttac(@bool.conjunct2(cth))
  @tactics.then_tac(ttac(@bool.conjunct1(cth)), t404)
}

///|
/// `PURE_MESON_TAC`
fn pure_meson_tac(
  min : Int64,
  max : Int64,
  inc : Int64,
  gl : @tactics.Goal,
) -> @tactics.Goalstate raise {
  reset_vars(())
  reset_consts(())
  @tactics.orelse_tac(
    @tactics.first_assum((th : @kernel.Thm) => @tactics.contr_tac(th)),
    fn(g : @tactics.Goal) -> @tactics.Goalstate raise {
      @tactics.accept_tac(
        simple_meson_refute(
          min,
          max,
          inc,
          g.0.map(fn(pair : (String, @kernel.Thm)) -> @kernel.Thm { pair.1 }),
        ),
      )(g)
    },
  )(gl)
}

///|
/// QUANT_BOOL_CONV
fn step_20() -> Unit raise {
  quant_bool_conv_c.set(
    @simp.pure_rewrite_conv(
      @list.List([
        @class.thm("FORALL_BOOL_THM"),
        @class.thm("EXISTS_BOOL_THM"),
        @class.thm("COND_CLAUSES"),
        @class.thm("NOT_CLAUSES"),
        @theorems.thm("IMP_CLAUSES"),
        @theorems.thm("AND_CLAUSES"),
        @theorems.thm("OR_CLAUSES"),
        @theorems.thm("EQ_CLAUSES"),
        @theorems.thm("FORALL_SIMP"),
        @theorems.thm("EXISTS_SIMP"),
      ]),
    ),
  )
}

///|
let quant_bool_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "QUANT_BOOL_CONV",
)

///|
/// `QUANT_BOOL_CONV`
pub fn quant_bool_conv(x : @kernel.Term) -> @kernel.Thm raise {
  quant_bool_conv_c.get()(x)
}

///|
/// `SPLIT_TAC`
pub fn split_tac(n : Int64, g : @tactics.Goal) -> @tactics.Goalstate raise {
  let t432 = if n > 0L {
    let t430 = n - 1L
    @tactics.then_tac(@tactics.first_x_assum(@tactics.disj_cases_tac), (
      g1 : @tactics.Goal,
    ) => split_tac(t430, g1))
  } else {
    @tactics.no_tac
  }
  @tactics.orelse_tac(
    @tactics.orelse_tac(
      @tactics.then_tac(
        @tactics.first_x_assum((th : @kernel.Thm) => {
          conjuncts_then_p((th1 : @kernel.Thm) => @tactics.assume_tac(th1), th)
        }),
        (g2 : @tactics.Goal) => split_tac(n, g2),
      ),
      t432,
    ),
    @tactics.all_tac,
  )(g)
}

///|
/// `GEN_MESON_TAC`
pub fn gen_meson_tac(
  min : Int64,
  max : Int64,
  step : Int64,
  ths : @list.List[@kernel.Thm],
) -> @tactics.Tactic raise {
  let t484 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.subst_var_tac))
  let t481 = @canon.assoc_conv(@theorems.thm("DISJ_ASSOC"))
  let t483 = @tactics.rule_assum_tac((x482 : @kernel.Thm) => {
    @equal.conv_rule(t481, x482)
  })
  let t480 = @tactics.repeat_tac(
    @tactics.first_x_assum((th : @kernel.Thm) => {
      conjuncts_then_p((th1 : @kernel.Thm) => @tactics.assume_tac(th1), th)
    }),
  )
  let t475 = @tactics.rule_assum_tac((x474 : @kernel.Thm) => {
    @lib.repeat(
      fn(th : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(
          @basics.genvar(
            @kernel.type_of(@basics.dest_forall(@kernel.concl(th)).0),
          ),
          th,
        )
      },
      x474,
    )
  })
  let t470 = @equal.thenc(@canon.prenex_conv, @canon.weak_cnf_conv)
  let t472 = @tactics.rule_assum_tac((x471 : @kernel.Thm) => {
    @equal.conv_rule(t470, x471)
  })
  let t468 = meson_split_limit
  let t467 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.choose_tac))
  let t464 = @equal.thenc(@canon.nnf_conv, @canon.skolem_conv)
  let t466 = @tactics.rule_assum_tac((x465 : @kernel.Thm) => {
    @equal.conv_rule(t464, x465)
  })
  let t463 = @class.refute_then((th : @kernel.Thm) => @tactics.assume_tac(th))
  let t459 = @tactics.repeat_tac(
    @tactics.orelse_tac(@tactics.gen_tac, @tactics.disch_tac),
  )
  let t458 = @tactics.conv_tac(
    @equal.thenc(
      @equal.thenc(
        @equal.thenc(
          @equal.thenc(
            @canon.presimp_conv,
            @equal.top_depth_conv(@equal.beta_conv),
          ),
          @canon.lambda_elim_conv,
        ),
        @canon.conds_celim_conv,
      ),
      quant_bool_conv,
    ),
  )
  let t441 = poly_assume_tac(ths.map(@bool.gen_all))
  @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @class.refute_then((th : @kernel.Thm) => {
                                      @tactics.assume_tac(th)
                                    }),
                                    t441,
                                  ),
                                  fn(
                                    g : @tactics.Goal,
                                  ) -> @tactics.Goalstate raise {
                                    @tactics.map_every(
                                      fn(
                                        pair : (String, @kernel.Thm),
                                      ) -> @tactics.Tactic {
                                        @tactics.undisch_tac(
                                          @kernel.concl(pair.1),
                                        )
                                      },
                                      g.0,
                                    )(g)
                                  },
                                ),
                                @canon.select_elim_tac,
                              ),
                              fn(
                                g : @tactics.Goal,
                              ) -> @tactics.Goalstate raise {
                                let (_, w) = g
                                @tactics.map_every(
                                  fn(v : @kernel.Term) -> @tactics.Tactic {
                                    @tactics.spec_tac(v, v)
                                  },
                                  @kernel.frees(w),
                                )(g)
                              },
                            ),
                            t458,
                          ),
                          t459,
                        ),
                        t463,
                      ),
                      t466,
                    ),
                    t467,
                  ),
                  @canon.asm_fol_tac,
                ),
                (g : @tactics.Goal) => split_tac(t468, g),
              ),
              t472,
            ),
            t475,
          ),
          t480,
        ),
        t483,
      ),
      t484,
    ),
    (g : @tactics.Goal) => pure_meson_tac(min, max, step, g),
  )
}

///|
/// `ASM_MESON_TAC`
pub fn asm_meson_tac(thms : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  gen_meson_tac(0L, 50L, 1L, thms)
}

///|
/// `MESON_TAC`
pub fn meson_tac(ths : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let t490 = asm_meson_tac(ths)
  @tactics.then_tac(
    @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
      @tactics.all_tac
    }),
    t490,
  )
}

///|
/// `MESON`
pub fn meson(
  ths : @list.List[@kernel.Thm],
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  let th = @tactics.tac_proof((Default::default(), tm), meson_tac(ths))
  let (asl, tm_p) = @kernel.dest_thm(th)
  if asl != Default::default() &&
    !@lib.subset(
      asl,
      @lib.unions(
        ths.map(fn(x493 : @kernel.Thm) -> @list.List[@kernel.Term] {
          @kernel.hyp(x493)
        }),
      ),
    ) {
    raise Failure("MESON: too many assumptions in result")
  } else if tm_p == tm {
    th
  } else {
    @kernel.eq_mp(@equal.alpha_rule(tm_p, tm), th) catch {
      Failure(_) => raise Failure("MESON: the wrong result")
      e => raise e
    }
  }
}

///|
fn load_steps() -> Unit raise {
  step_11()
  step_14()
  step_15()
  step_17()
  step_18()
  step_20()
}
