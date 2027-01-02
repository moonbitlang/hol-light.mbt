// Translated from upstream compute.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("compute")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Look up a proved theorem list in this theory by name.
pub fn thm_list(name : String) -> @list.List[@kernel.Thm] {
  thm_store.get_list(name)
}

///|
/// `with_flag`
fn[TA, TB, TC] with_flag(
  flag_val : (Ref[TB], TB),
  f : (TC) -> TA raise,
  x : TC,
) -> TA raise {
  let (flag, b) = flag_val
  let fval = flag.val
  flag.val = b
  defer {
    flag.val = fval
  }
  f(x)
}

///|
/// `RIGHT_BETA`
fn right_beta(th : @kernel.Thm) -> @kernel.Thm raise {
  @kernel.trans(th, @equal.beta_conv(@equal.rhs(@kernel.concl(th)))) catch {
    _ => raise Failure("RIGHT_BETA")
  }
}

///|
/// `RIGHT_ETA`
fn right_eta(thm : @kernel.Thm) -> @kernel.Thm raise {
  @kernel.trans(thm, @class.eta_conv(@equal.rhs(@kernel.concl(thm)))) catch {
    _ => raise Failure("RIGHT_ETA")
  }
}

///|
/// `MK_comb`
fn mk_comb(
  th : @kernel.Thm,
) -> (
  @kernel.Thm,
  @kernel.Thm,
  (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise,
) raise {
  let (rator, rand) = @kernel.dest_comb(@equal.rhs(@kernel.concl(th)))
  let mka : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
    th1 : @kernel.Thm,
  ) -> (@kernel.Thm) -> @kernel.Thm raise {
    fn(th2 : @kernel.Thm) -> @kernel.Thm raise {
      @kernel.trans(th, @kernel.mk_comb_rule(th1, th2))
    }
  }
  let rand_th = @kernel.refl(rand)
  (@kernel.refl(rator), rand_th, mka)
}

///|
/// `MK_abs`
fn mk_abs(
  th : @kernel.Thm,
) -> (@kernel.Term, @kernel.Thm, (@kernel.Thm) -> @kernel.Thm raise) raise {
  let (bvar, body) = @kernel.dest_abs(@equal.rhs(@kernel.concl(th)))
  (
    bvar,
    @kernel.refl(body),
    fn(th1 : @kernel.Thm) -> @kernel.Thm raise {
      @kernel.trans(th, @kernel.abs_rule(bvar, th1))
    },
  )
}

///|
/// `BODY_CONJUNCTS`
fn body_conjuncts(th : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  if @basics.is_forall(@kernel.concl(th)) {
    body_conjuncts(@bool.spec_all(th))
  } else if @basics.is_conj(@kernel.concl(th)) {
    let rhs = body_conjuncts(@bool.conjunct2(th))
    body_conjuncts(@bool.conjunct1(th)).concat(rhs)
  } else {
    @list.singleton(th)
  }
}

///|
/// `stack`
#derive(Eq, Compare, Hash, Debug)
priv enum Stack[TA, TB, TC] {
  Ztop
  Zrator(TA, Stack[TA, TB, TC])
  Zrand(TB, Stack[TA, TB, TC])
  Zabs(TC, Stack[TA, TB, TC])
}

///|
#valtype
priv struct CbvClos {
  th : @kernel.Thm
  ft : Fterm[Db]
}

///|
/// `cbv_stack`
type CbvStack = Stack[
  ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise, CbvClos),
  ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise, Bool, CbvClos),
  (@kernel.Thm) -> @kernel.Thm raise,
]

///|
#valtype
priv struct CbvState {
  clos : CbvClos
  stk : CbvStack
}

///|
/// `exception Dead_code`
priv suberror Dead_code {
  Dead_code(String)
}

///|
/// `rhs_concl`
fn rhs_concl(th : @kernel.Thm) -> @kernel.Term raise {
  @kernel.rand(@kernel.concl(th))
}

///|
/// `refl_thm`
fn refl_thm(tm : @kernel.Term) -> @kernel.Thm {
  @kernel.refl(tm)
}

///|
/// `trans_thm`
fn trans_thm(th1 : @kernel.Thm) -> (@kernel.Thm) -> @kernel.Thm raise {
  th2 => @kernel.trans(th1, th2)
}

///|
/// `beta_thm`
fn beta_thm(th : @kernel.Thm) -> @kernel.Thm raise {
  right_beta(th)
}

///|
/// `evaluate`
fn[TA] evaluate(th : TA) -> TA {
  th
}

///|
/// `try_eta`
fn try_eta(thm : @kernel.Thm) -> @kernel.Thm {
  right_eta(thm) catch {
    _ => thm
  }
}

///|
/// `push_in_stk`
fn[T] push_in_stk(
  f : (T) -> Fterm[Db] raise,
  arg : T,
  state : (@kernel.Thm, CbvStack),
) -> (@kernel.Thm, CbvStack) raise {
  let (th, stk) = state
  let (tha, thb, mka) = mk_comb(th)
  (tha, Stack::Zrator((mka, { th: thb, ft: f(arg), }), stk))
}

///|
/// `push_skip_stk`
fn[T] push_skip_stk(
  f : (T) -> Fterm[Db] raise,
  arg : T,
  state : (@kernel.Thm, CbvStack),
) -> (@kernel.Thm, CbvStack) raise {
  let (th, stk) = state
  let (tha, thb, mka) = mk_comb(th)
  (
    tha,
    Stack::Zrand(
      (
        fn(th1 : @kernel.Thm) -> (@kernel.Thm) -> @kernel.Thm raise {
          fn(th2 : @kernel.Thm) -> @kernel.Thm raise { mka(th2)(th1) }
        },
        true,
        { th: thb, ft: f(arg), },
      ),
      stk,
    ),
  )
}

///|
/// `push_lam_in_stk`
fn push_lam_in_stk(
  th : @kernel.Thm,
  stk : CbvStack,
) -> (@kernel.Thm, CbvStack) raise {
  let (_, thb, mkl) = mk_abs(th)
  (
    thb,
    Stack::Zabs(
      fn(th1 : @kernel.Thm) -> @kernel.Thm raise { try_eta(mkl(th1)) },
      stk,
    ),
  )
}

///|
/// `FUNIFY`
fn funify(thm : @kernel.Thm) -> @kernel.Thm raise {
  try {
    let x = @kernel.rand(@equal.lhs(@kernel.concl(thm)))
    let abs_th = @kernel.abs_rule(x, thm)
    @equal.conv_rule(
      @equal.rator_conv(
        @equal.rand_conv(
          @equal.changed_conv(
            @simp.pure_rewrite_conv(@list.singleton(@class.thm("ETA_AX"))),
          ),
        ),
      ),
      abs_th,
    )
  } catch {
    _ => raise Failure("FUNIFY")
  }
}

///|
/// `UNFUNIFY`
fn unfunify(thm : @kernel.Thm) -> @kernel.Thm raise {
  try {
    let (lhs, rhs) = @kernel.dest_eq(@kernel.concl(thm))
    let bvar = @kernel.dest_abs(rhs).0
    let x = @kernel.variant(@kernel.frees(lhs), bvar)
    let app_th = @equal.ap_thm(thm, x)
    @equal.conv_rule(@equal.rand_conv(@equal.beta_conv), app_th)
  } catch {
    _ => raise Failure("UNFUNIFY")
  }
}

///|
/// `repeat_on_conj`
fn repeat_on_conj(
  f : (@kernel.Thm) -> @kernel.Thm raise,
  thm : @kernel.Thm,
) -> @kernel.Thm raise {
  fn iter(th : @kernel.Thm) -> @kernel.Thm {
    iter(f(th)) catch {
      _ => th
    }
  }
  @lib.end_itlist(@bool.conj, body_conjuncts(thm).map(iter))
}

///|
/// `lazyfy_thm`
fn lazyfy_thm(th : @kernel.Thm) -> @kernel.Thm raise {
  repeat_on_conj(funify, th)
}

///|
/// `strictify_thm`
fn strictify_thm(th : @kernel.Thm) -> @kernel.Thm raise {
  repeat_on_conj(unfunify, th)
}

///|
/// `eq_intro`
fn eq_intro(thm : @kernel.Thm) -> @kernel.Thm raise {
  if @basics.is_eq(@kernel.concl(thm)) {
    thm
  } else if @basics.is_neg(@kernel.concl(thm)) {
    @bool.eqf_intro(thm)
  } else {
    @bool.eqt_intro(thm)
  }
}

///|
/// `pattern`
#derive(Eq, Compare, Hash, Debug)
pub(all) enum Pattern {
  Pvar(Int64)
  Papp(@kernel.Term, @list.List[Pattern])
}

///|
/// `check_arg_form`
fn check_arg_form(
  trm : @kernel.Term,
) -> (@list.List[@kernel.Term], @kernel.Term, @list.List[Pattern]) raise {
  fn chk(
    t : @kernel.Term,
    stk : @list.List[Pattern],
    free : @list.List[@kernel.Term],
  ) -> (@list.List[@kernel.Term], Pattern) raise {
    if @kernel.is_comb(t) {
      let (rator, rand) = @kernel.dest_comb(t)
      let (free_p, pat1) = chk(rand, @list.List([]), free)
      chk(rator, stk.prepend(pat1), free_p)
    } else if @kernel.is_var(t) {
      if stk.is_empty() {
        let newi = Int32::to_int64(free.length())
        (free, Pattern::Pvar(newi - Int32::to_int64(@lib.index(t, free)) - 1L)) catch {
          _ => (free.prepend(t), Pattern::Pvar(newi))
        }
      } else {
        raise Failure(
          "check_arg_form: " +
          (@kernel.dest_var(t).0 + " occurs as a variable on lhs"),
        )
      }
    } else if @kernel.is_const(t) {
      (free, Pattern::Papp(t, stk.rev()))
    } else {
      raise Failure(
        "check_arg_form: lambda abstraction not allowed on lhs: `" +
        (@printer.string_of_term(trm) + "`"),
      )
    }
  }
  match chk(trm, @list.List([]), @list.List([])) {
    (fv, Pattern::Papp(head, args)) => (fv.rev(), head, args)
    _ => raise Failure("check_arg_form: ill-formed lhs")
  }
}

///|
/// `cst_rec`
pub(all) struct CstRec[TA] {
  head : @kernel.Term
  args : @list.List[(@kernel.Term, Fterm[TA])]
  rws : TA
  skip : Int64?
}

///|
/// `clos_rec`
pub(all) struct ClosRec[TA] {
  env : @list.List[Fterm[TA]]
  term : Dterm[TA]
}

///|
/// `fterm`
pub(all) enum Fterm[TA] {
  Const(CstRec[TA])
  Neutr
  Clos(ClosRec[TA])
}

///|
/// `dterm`
pub(all) enum Dterm[TA] {
  Bv(Int64)
  Fv
  Cst(@kernel.Term, Ref[(TA, Int64?)])
  App(Dterm[TA], @list.List[Dterm[TA]])
  Abs(Dterm[TA])
}

///|
/// `appl`
fn[TA] appl(pair : (Dterm[TA], Dterm[TA])) -> Dterm[TA] {
  match pair {
    (Dterm::App(a, l1), arg) => Dterm::App(a, l1.prepend(arg))
    (t, arg) => Dterm::App(t, @list.singleton(arg))
  }
}

///|
/// `inst_type_dterm`
fn[TA] inst_type_dterm(
  tysub_dt : (@list.List[(@kernel.HolType, @kernel.HolType)], Dterm[TA]),
) -> Dterm[TA] raise {
  match tysub_dt {
    (Empty, v) => v
    (tysub, v) => tyi_dt_l(tysub, v)
  }
}

///|
fn[TB] tyi_dt_l(
  tysub : @list.List[(@kernel.HolType, @kernel.HolType)],
  dt : Dterm[TB],
) -> Dterm[TB] raise {
  match dt {
    Dterm::Cst(c, dbsk) => Dterm::Cst(@kernel.inst(tysub, c), dbsk)
    Dterm::App(h, l) => {
      let args = l.map(t => tyi_dt_l(tysub, t))
      Dterm::App(tyi_dt_l(tysub, h), args)
    }
    Dterm::Abs(v) => Dterm::Abs(tyi_dt_l(tysub, v))
    v => v
  }
}

///|
/// `action`
pub(all) enum Action {
  Rewrite(@list.List[Rewrite])
  Conv((@kernel.Term) -> (@kernel.Thm, Fterm[Db]) raise)
}

///|
/// `try_rec`
pub(all) struct TryRec {
  hcst : @kernel.Term
  rws : Action
  tail : Db
}

///|
/// `db`
pub(all) enum Db {
  End_db
  Try(TryRec)
  Need_arg(Db)
}

///|
/// `rewrite_rec`
pub(all) struct RewriteRec {
  cst : @kernel.Term
  lhs : @list.List[Pattern]
  npv : Int64
  rhs : Dterm[Db]
  thm : @kernel.Thm
}

///|
/// `rewrite`
pub(all) enum Rewrite {
  Rw(RewriteRec)
}

///|
/// `add_in_db`
fn add_in_db(entry : (Int64, @kernel.Term, Action, Db)) -> Db raise {
  match entry {
    (n, cst, act, Db::End_db) => {
      let base = Db::Try(TryRec::{ hcst: cst, rws: act, tail: Db::End_db, })
      @lib.funpow(@lib.int64_to_int(n), a => Db::Need_arg(a), base)
    }
    (
      0L,
      cst,
      Action::Rewrite(nrws) as act,
      Db::Try({ hcst, rws: Action::Rewrite(rws) as rw, tail, }),
    ) =>
      if cst == hcst {
        Db::Try(TryRec::{ hcst, rws: Action::Rewrite(nrws.concat(rws)), tail, })
      } else {
        Db::Try(TryRec::{
          hcst,
          rws: rw,
          tail: add_in_db((0L, cst, act, tail)),
        })
      }
    (n, cst, act, Db::Try({ hcst, rws, tail, })) =>
      Db::Try(TryRec::{ hcst, rws, tail: add_in_db((n, cst, act, tail)), })
    (0L, cst, act, db) => Db::Try(TryRec::{ hcst: cst, rws: act, tail: db, })
    (n, cst, act, Db::Need_arg(tail)) =>
      Db::Need_arg(add_in_db((n - 1L, cst, act, tail)))
  }
}

///|
/// `key_of`
fn key_of(rw : Rewrite) -> (String, Int64, @kernel.Term) raise {
  match rw {
    Rewrite::Rw({ cst, lhs, .. }) => {
      let (name, _) = @kernel.dest_const(cst)
      (name, Int32::to_int64(lhs.length()), cst)
    }
  }
}

///|
/// `is_skip`
fn is_skip(ft : Fterm[Db]) -> Bool {
  match ft {
    Fterm::Const({ args, skip: Some(n), .. }) =>
      n <= Int32::to_int64(args.length())
    _ => false
  }
}

///|
/// `partition_skip`
fn[TA] partition_skip(
  skip : Int64?,
  args : @list.List[TA],
) -> (@list.List[TA], @list.List[TA]) raise {
  match skip {
    Some(n) => {
      let len = Int32::to_int64(args.length())
      if n <= len {
        @lib.chop_list(@lib.int64_to_int(len - n), args)
      } else {
        (@list.List([]), args)
      }
    }
    None => (@list.List([]), args)
  }
}

///|
/// `compset`
pub(all) enum Compset {
  Rws(Map[String, Ref[(Db, Int64?)]])
}

///|
/// `empty_rws`
fn empty_rws(_ : Unit) -> Compset {
  Compset::Rws(Map([], capacity=100))
}

///|
/// `assoc_clause`
/// NOTE: Kept `pub` temporarily for downstream one-step reduction workarounds
/// around `cbv_conv` Wasm stack overflow (see TODO.md).
pub fn assoc_clause(compset : Compset) -> (String) -> Ref[(Db, Int64?)] raise {
  match compset {
    Compset::Rws(rws) =>
      fn(cst : String) -> Ref[(Db, Int64?)] {
        match rws.get(cst) {
          Some(v) => v
          None => {
            let mt = Ref::{ val: (Db::End_db, None), }
            rws.set(cst, mt)
            mt
          }
        }
      }
  }
}

///|
/// `add_in_db_upd`
fn add_in_db_upd(
  rws : Compset,
  key : (String, Int64, @kernel.Term),
  act : Action,
) -> Unit raise {
  let (name, arity, hcst) = key
  match assoc_clause(rws)(name) {
    { val: (db, sk), } as rl => rl.val = (add_in_db((arity, hcst, act, db)), sk)
  }
}

///|
/// `set_skip_name`
fn set_skip_name(
  compset : Compset,
) -> (String) -> ((Int64?) -> Unit raise) raise {
  match compset {
    Compset::Rws(_) as rws =>
      fn(p : String) -> (Int64?) -> Unit raise {
        fn(sk : Int64?) -> Unit raise {
          match assoc_clause(rws)(p) {
            { val: (db, _), } as rl => rl.val = (db, sk)
          }
        }
      }
  }
}

///|
/// `scrub_const`
fn scrub_const(compset : Compset) -> (@kernel.Term) -> Unit raise {
  match compset {
    Compset::Rws(htbl) =>
      fn(c : @kernel.Term) -> Unit raise {
        let (name, _) = @kernel.dest_const(c)
        htbl.remove(name)
      }
  }
}

///|
/// `from_term` (iterative zipper traversal replacing mutually recursive `down`/`up`)
fn from_term(
  rws : Compset,
  env : @list.List[@kernel.Term],
  t : @kernel.Term,
) -> Dterm[Db] raise {
  let mut cur_env = env
  let mut cur_t = t
  let mut stk : Stack[(@list.List[@kernel.Term], @kernel.Term), Dterm[Db], Unit] = Stack::Ztop
  for ;; {
    let dt = match cur_t {
      @kernel.Term::Var(_, _) =>
        Dterm::Bv(Int32::to_int64(@lib.index(cur_t, cur_env))) catch {
          _ => Dterm::Fv
        }
      @kernel.Term::Const(name, _) => Dterm::Cst(cur_t, assoc_clause(rws)(name))
      @kernel.Term::Comb(rator, rand) => {
        stk = Stack::Zrator((cur_env, rand), stk)
        cur_t = rator
        continue
      }
      @kernel.Term::Abs(bvar, body) => {
        stk = Stack::Zabs((), stk)
        cur_env = cur_env.prepend(bvar)
        cur_t = body
        continue
      }
    }
    for cur_dt = dt, cur_stk = stk {
      match cur_stk {
        Stack::Ztop => return cur_dt
        Stack::Zrator((next_env, arg), c) => {
          cur_env = next_env
          cur_t = arg
          stk = Stack::Zrand(cur_dt, c)
          break
        }
        Stack::Zrand(dr, c) => continue appl((dr, cur_dt)), c
        Stack::Zabs(_, c) => continue Dterm::Abs(cur_dt), c
      }
    }
  }
}

///|
/// `mk_rewrite`
fn mk_rewrite(rws : Compset, eq_thm : @kernel.Thm) -> Rewrite raise {
  let (lhs, rhs) = @kernel.dest_eq(@kernel.concl(eq_thm))
  let (fv, cst, pats) = check_arg_form(lhs)
  let gen_thm = @lib.itlist(@bool.gen, fv, eq_thm)
  let rhsc = from_term(rws, fv.rev(), rhs)
  Rewrite::Rw(RewriteRec::{
    cst,
    lhs: pats,
    npv: Int32::to_int64(fv.length()),
    rhs: rhsc,
    thm: gen_thm,
  })
}

///|
/// `unsuitable`
fn unsuitable(th : @kernel.Thm) -> Bool raise {
  let (l, r) = @kernel.dest_eq(@kernel.concl(th))
  @lib.can(t => @drule.term_match(@list.List([]), l, t), r)
}

///|
/// `enter_thm`
fn enter_thm(rws : Compset, thm0 : @kernel.Thm) -> Unit raise {
  let thm = eq_intro(thm0)
  if !unsuitable(thm) {
    let rw = mk_rewrite(rws, thm)
    let act = Action::Rewrite(@list.singleton(rw))
    add_in_db_upd(rws, key_of(rw), act)
  }
}

///|
/// `add_thms`
pub fn add_thms(lthm : @list.List[@kernel.Thm], rws : Compset) -> Unit raise {
  lthm.each(th => body_conjuncts(th).each(c => enter_thm(rws, c)))
}

///|
/// `add_extern`
fn add_extern(
  entry : (
    @kernel.Term,
    Int64,
    (@kernel.Term) -> (@kernel.Thm, Fterm[Db]) raise,
  ),
  rws : Compset,
) -> Unit raise {
  let (cst, arity, fconv) = entry
  let (name, _) = @kernel.dest_const(cst)
  add_in_db_upd(rws, (name, arity, cst), Action::Conv(fconv))
}

///|
/// `new_rws`
fn new_rws(_ : Unit) -> Compset raise {
  let rws = empty_rws(())
  add_thms(@list.singleton(@theorems.thm("REFL_CLAUSE")), rws)
  rws
}

///|
/// `from_list`
fn from_list(lthm : @list.List[@kernel.Thm]) -> Compset raise {
  let rws = new_rws(())
  add_thms(lthm, rws)
  rws
}

///|
/// `scrub_thms`
fn scrub_thms(lthm : @list.List[@kernel.Thm], rws : Compset) -> Unit raise {
  let tmlist = lthm.map(th => @kernel.concl(@lib.hd(body_conjuncts(th))))
  let clist = tmlist.map(tm => {
    @basics.strip_comb(@equal.lhs(@basics.strip_forall(tm).1)).0
  })
  clist.each(scrub_const(rws))
}

///|
/// `rws_of`
pub fn rws_of(
  compset : Compset,
) -> @list.List[(@kernel.Term, @list.List[@kernel.Thm])] raise {
  match compset {
    Compset::Rws(htbl) => {
      let mut dblist : @list.List[Db] = @list.List([])
      htbl.each((_, v) => dblist = dblist.prepend(v.val.0))
      fn get_actions(db : Db) -> @list.List[(@kernel.Term, Action)] raise {
        match db {
          Db::End_db => @list.List([])
          Db::Need_arg(db_p) => get_actions(db_p)
          Db::Try({ hcst, rws, tail, }) =>
            get_actions(tail).prepend((hcst, rws))
        }
      }
      let actionlist = dblist.map(get_actions).flatten()
      let dest = fn(rw : Rewrite) -> @kernel.Thm {
        match rw {
          Rewrite::Rw({ thm, .. }) => thm
        }
      }
      actionlist.map(entry => {
        match entry {
          (hcst, Action::Rewrite(rws)) => (hcst, rws.map(dest))
          (hcst, Action::Conv(_)) => (hcst, @list.List([]))
        }
      })
    }
  }
}

///|
/// `transform`
pub(all) enum Transform {
  Conversion((@kernel.Term) -> (@kernel.Thm, Fterm[Db]) raise)
  Rrules(@list.List[@kernel.Thm])
}

///|
/// `deplist`
fn deplist(
  compset : Compset,
) -> @list.List[(String, @list.List[Transform])] raise {
  match compset {
    Compset::Rws(htbl) => {
      let mut dblist : @list.List[(String, Db)] = @list.List([])
      htbl.each((s, v) => dblist = dblist.prepend((s, v.val.0)))
      fn get_actions(db : Db) -> @list.List[Action] raise {
        match db {
          Db::End_db => @list.List([])
          Db::Need_arg(db_p) => get_actions(db_p)
          Db::Try({ hcst: _, rws, tail, }) => get_actions(tail).prepend(rws)
        }
      }
      let actionlist = dblist.map(entry => {
        let (s, db) = entry
        (s, get_actions(db))
      })
      let dest = fn(rw : Rewrite) -> @kernel.Thm {
        match rw {
          Rewrite::Rw({ thm, .. }) => thm
        }
      }
      let dest_action = fn(act : Action) -> Transform {
        match act {
          Action::Rewrite(rws) => Transform::Rrules(rws.map(dest))
          Action::Conv(ecnv) => Transform::Conversion(ecnv)
        }
      }
      actionlist.map(entry => {
        let (s, act) = entry
        (s, act.map(dest_action))
      })
    }
  }
}

///|
/// `exception No_match`
priv suberror No_match {
  No_match
}

///|
/// `match_const`
fn[TA] match_const(
  state : (TA, @list.List[(@kernel.HolType, @kernel.HolType)]),
  pc : @kernel.Term,
  c : @kernel.Term,
) -> (TA, @list.List[(@kernel.HolType, @kernel.HolType)]) raise {
  let (bds, tbds) = state
  let (name, ty) = @kernel.dest_const(pc)
  let (name_p, ty_p) = @kernel.dest_const(c)
  if name == name_p {
    (bds, @basics.type_match(ty, ty_p, tbds)) catch {
      _ => raise No_match::No_match
    }
  } else {
    raise No_match::No_match
  }
}

///|
/// `match_var`
fn[TA, TB] match_var(
  state : (FixedArray[(@kernel.Term, TA)?], TB),
  var_ : Int64,
  arg : (@kernel.Term, TA),
) -> (FixedArray[(@kernel.Term, TA)?], TB) raise {
  let (bds, tbds) = state
  match @lib.array_get(bds, @lib.int64_to_int(var_)) {
    Some((tm, _)) => if !@basics.aconv(tm, arg.0) { raise No_match::No_match }
    None => @lib.array_set(bds, @lib.int64_to_int(var_), Some(arg))
  }
  (bds, tbds)
}

///|
/// `match_list`
fn[TA] match_list(
  bds0 : (
    FixedArray[(@kernel.Term, Fterm[TA])?],
    @list.List[(@kernel.HolType, @kernel.HolType)],
  ),
  pats0 : @list.List[Pattern],
  args0 : @list.List[(@kernel.Term, Fterm[TA])],
) -> (
  FixedArray[(@kernel.Term, Fterm[TA])?],
  @list.List[(@kernel.HolType, @kernel.HolType)],
) raise {
  for bds = bds0, pats = pats0, args = args0 {
    match (pats, args) {
      (More(pat, tail=pats), More(arg, tail=args)) =>
        continue match_solve(bds, pat, arg), pats, args
      (Empty, Empty) => break bds
      _ => raise Dead_code::Dead_code("match_list")
    }
  }
}

///|
/// `match_solve`
fn[TA] match_solve(
  bds : (
    FixedArray[(@kernel.Term, Fterm[TA])?],
    @list.List[(@kernel.HolType, @kernel.HolType)],
  ),
  pat : Pattern,
  arg : (@kernel.Term, Fterm[TA]),
) -> (
  FixedArray[(@kernel.Term, Fterm[TA])?],
  @list.List[(@kernel.HolType, @kernel.HolType)],
) raise {
  match (pat, arg) {
    (Pattern::Pvar(var_), arg) => match_var(bds, var_, arg)
    (Pattern::Papp(phead, pargs), (_, Fterm::Const({ head, args, .. }))) =>
      if Int32::to_int64(pargs.length()) == Int32::to_int64(args.length()) {
        match_list(match_const(bds, phead, head), pargs, args)
      } else {
        raise No_match::No_match
      }
    _ => raise No_match::No_match
  }
}

///|
/// `rule_inst`
priv struct RuleInst[TA] {
  rule : Rewrite
  inst : (
    FixedArray[(@kernel.Term, Fterm[TA])?],
    @list.List[(@kernel.HolType, @kernel.HolType)],
  )
}

///|
/// `try_rwn`
fn[TA] try_rwn(
  ibds : @list.List[(@kernel.HolType, @kernel.HolType)],
  lt : @list.List[(@kernel.Term, Fterm[TA])],
) -> (@list.List[Rewrite]) -> RuleInst[TA] raise {
  fn(rws : @list.List[Rewrite]) -> RuleInst[TA] raise {
    for cur = rws; cur is More(Rewrite::Rw({ lhs, npv, .. }) as rw, tail=rwn); {
      let env = @lib.array_make(npv, None)
      try
        RuleInst::{ rule: rw, inst: match_list((env, ibds), lhs, lt), }
      catch {
        No_match::No_match => continue rwn
        e => raise e
      } noraise {
        res => break res
      }
    } nobreak {
      raise No_match::No_match
    }
  }
}

///|
/// `comb_ct`
fn comb_ct(
  cst : CstRec[Db],
  arg : (@kernel.Term, Fterm[Db]),
) -> Fterm[Db] raise {
  match cst {
    { head, args, rws: Db::Need_arg(tail), skip, } =>
      Fterm::Const(CstRec::{ head, args: args.prepend(arg), rws: tail, skip, })
    { head, args, rws: Db::End_db, skip, } =>
      Fterm::Const(CstRec::{
        head,
        args: args.prepend(arg),
        rws: Db::End_db,
        skip,
      })
    { rws: Db::Try(_), .. } =>
      raise Dead_code::Dead_code("comb_ct: yet rules to try")
  }
}

///|
/// `mk_clos`
fn[TA] mk_clos(env : @list.List[Fterm[TA]], t : Dterm[TA]) -> Fterm[TA] raise {
  match t {
    Dterm::Cst(hc, { val: (db, b), }) =>
      Fterm::Const(CstRec::{ head: hc, args: @list.List([]), rws: db, skip: b, })
    Dterm::Bv(i) => @lib.list_nth(env, @lib.int64_to_int(i))
    Dterm::Fv => Fterm::Neutr
    _ => Fterm::Clos(ClosRec::{ env, term: t, })
  }
}

///|
/// `inst_one_var`
fn[TA] inst_one_var(
  state : (@kernel.Thm, @list.List[TA]),
  opt : (@kernel.Term, TA)?,
) -> (@kernel.Thm, @list.List[TA]) raise {
  let (thm, lv) = state
  match opt {
    Some((tm, v)) => (@bool.spec(tm, thm), lv.prepend(v))
    None => raise Dead_code::Dead_code("inst_rw")
  }
}

///|
/// `inst_rw`
fn inst_rw(
  th : @kernel.Thm,
  monitoring : Bool,
  rule_inst : RuleInst[Db],
) -> (@kernel.Thm, Fterm[Db]) raise {
  let { rule: Rewrite::Rw({ rhs, thm, .. }), inst: (bds, tysub), } = rule_inst
  let tirhs = inst_type_dterm((tysub, rhs))
  let tithm = @kernel.inst_type(tysub, thm)
  let (spec_thm, venv) = bds.fold(init=(tithm, @list.List([])), inst_one_var)
  if monitoring {
    @printer.print_term(@kernel.concl(spec_thm))
  }
  let clos = mk_clos(venv, tirhs)
  (trans_thm(th)(spec_thm), clos)
}

///|
/// `monitoring`
let monitoring_ref : Ref[((@kernel.Term) -> Bool raise)?] = { val: None, }

///|
fn monitoring() -> Ref[((@kernel.Term) -> Bool raise)?] {
  monitoring_ref
}

///|
/// `stoppers`
let stoppers_ref : Ref[((@kernel.Term) -> Bool raise)?] = { val: None, }

///|
fn stoppers() -> Ref[((@kernel.Term) -> Bool raise)?] {
  stoppers_ref
}

///|
fn reduce_cst_step(
  th : @kernel.Thm,
  cst0 : CstRec[Db],
) -> (Bool, @kernel.Thm, Fterm[Db]) raise {
  for cst = cst0 {
    match cst {
      {
        head,
        args,
        rws: Db::Try({ hcst, rws: Action::Rewrite(rls), tail, }),
        skip,
      } =>
        try {
          if stoppers().val is Some(p) && p(head) {
            raise No_match::No_match
          }
          let (_, _, tytheta) = @drule.term_match(@list.List([]), hcst, head) catch {
            _ => raise No_match::No_match
          }
          let rule_inst = try_rwn(tytheta, args)(rls)
          let mon = match monitoring().val {
            None => false
            Some(f) => f(head)
          }
          let (th1, ft1) = inst_rw(th, mon, rule_inst)
          break (true, th1, ft1)
        } catch {
          No_match::No_match =>
            continue CstRec::{ head, args, rws: tail, skip, }
          e => raise e
        }
      {
        head,
        args,
        rws: Db::Try({ hcst: _, rws: Action::Conv(fconv), tail, }),
        skip,
      } =>
        try {
          let (thm, ft) = fconv(rhs_concl(th))
          break (true, trans_thm(th)(thm), ft)
        } catch {
          _ => continue CstRec::{ head, args, rws: tail, skip, }
        }
      _ => break (false, th, Fterm::Const(cst))
    }
  }
}

///|
/// `reduce_cst`
/// NOTE: Kept `pub` temporarily for downstream one-step reduction workarounds
/// around `cbv_conv` Wasm stack overflow (see TODO.md).
pub fn reduce_cst(
  state : (@kernel.Thm, CstRec[Db]),
) -> (Bool, (@kernel.Thm, Fterm[Db])) raise {
  let (reduced, th, ft) = reduce_cst_step(state.0, state.1)
  (reduced, (th, ft))
}

///|
let auto_import_definitions_ref : Ref[Bool] = { val: true, }

///|
/// `auto_import_definitions`
pub fn auto_import_definitions() -> Ref[Bool] {
  auto_import_definitions_ref
}

///|
/// `new_compset`
fn new_compset(thms : @list.List[@kernel.Thm]) -> Compset raise {
  from_list(thms)
}

///|
/// `listItems`
pub fn listitems(
  rws : Compset,
) -> @list.List[(String, @list.List[Transform])] raise {
  deplist(rws)
}

///|
/// `stack_out`
fn stack_out(th : @kernel.Thm, stk : CbvStack) -> @kernel.Thm raise {
  for th = th, stk = stk {
    match stk {
      Stack::Ztop => break th
      Stack::Zrator((mka, { th: thb, .. }), ctx) => continue mka(th)(thb), ctx
      Stack::Zrand((mka, _, { th: tha, .. }), ctx) => continue mka(tha)(th), ctx
      Stack::Zabs(mkl, ctx) => continue mkl(th), ctx
    }
  }
}

///|
/// `initial_state`
fn initial_state(rws : Compset, t : @kernel.Term) -> CbvState raise {
  let ft = mk_clos(@list.List([]), from_term(rws, @list.List([]), t))
  { clos: { th: refl_thm(t), ft, }, stk: Stack::Ztop, }
}

///|
/// `cbv_wk` (fused iteratively with `cbv_up`)
fn CbvState::cbv_wk(self : CbvState) -> CbvState raise {
  for th = self.clos.th, ft = self.clos.ft, stk = self.stk, up = false {
    if !up {
      match (ft, stk) {
        (Fterm::Clos({ env, term: Dterm::App(a, args), }), stk) => {
          let (tha, stka) = args.fold(init=(th, stk), (state, arg) => {
            push_in_stk(t => mk_clos(env, t), arg, state)
          })
          continue tha, mk_clos(env, a), stka, false
        }
        (
          Fterm::Clos({ env, term: Dterm::Abs(body), }),
          Stack::Zrator((mka, { th: thb, ft: cl, }), s_p),
        ) => {
          let next_ft = mk_clos(env.prepend(cl), body)
          continue beta_thm(mka(th)(thb)), next_ft, s_p, false
        }
        (Fterm::Const(cargs), stk) => {
          let (reduced, th1, ft1) = reduce_cst_step(th, cargs)
          continue th1, ft1, stk, !reduced
        }
        (_, stk) => continue th, ft, stk, true
      }
    } else {
      match (ft, stk) {
        (_, Stack::Zrator((mka, clos), ctx)) => {
          let next_stk = Stack::Zrand((mka, false, { th, ft, }), ctx)
          continue clos.th, clos.ft, next_stk, is_skip(ft)
        }
        (
          v,
          Stack::Zrand(
            (mka, false, { th: th_r, ft: Fterm::Const(cargs), }),
            stk,
          ),
        ) => {
          let next_ft = comb_ct(cargs, (rhs_concl(th), v))
          continue mka(th_r)(th), next_ft, stk, false
        }
        (
          Fterm::Neutr,
          Stack::Zrand((mka, false, { th: th_r, ft: Fterm::Neutr, }), stk),
        ) => continue mka(th_r)(th), Fterm::Neutr, stk, true
        (_, stk) => break { clos: { th, ft, }, stk, }
      }
    }
  }
}

///|
/// `strong` (fused iteratively with `strong_up`)
fn CbvState::strong(self : CbvState) -> @kernel.Thm raise {
  for state = self {
    let (th_up, stk_up) = match (state.clos, state.stk) {
      ({ th, ft: Fterm::Clos({ env, term: Dterm::Abs(t), }), }, stk) => {
        let (thb, stk_p) = push_lam_in_stk(th, stk)
        continue CbvState::{
            clos: { th: thb, ft: mk_clos(env.prepend(Fterm::Neutr), t), },
            stk: stk_p,
          }.cbv_wk()
      }
      ({ ft: Fterm::Clos(_), .. }, _) => raise Dead_code::Dead_code("strong")
      ({ th, ft: Fterm::Const({ args, skip, .. }), }, stk) => {
        let (argssk, argsrd) = partition_skip(skip, args)
        let (th_p, stk_p) = argssk.fold(init=(th, stk), (st, arg) => {
          push_skip_stk((p : (@kernel.Term, Fterm[Db])) => p.1, arg, st)
        })
        argsrd.fold(init=(th_p, stk_p), (st, arg) => {
          push_in_stk((p : (@kernel.Term, Fterm[Db])) => p.1, arg, st)
        })
      }
      ({ th, ft: Fterm::Neutr, }, stk) => (th, stk)
    }
    continue for th = th_up, stk = stk_up {
        match stk {
          Stack::Ztop => return th
          Stack::Zrand((mka, false, { th: tha, ft: Fterm::Neutr, }), ctx) =>
            break CbvState::{
              clos: { th: mka(tha)(th), ft: Fterm::Neutr, },
              stk: ctx,
            }.cbv_wk()
          Stack::Zrand((_, false, _), _) =>
            raise Dead_code::Dead_code("strong_up")
          Stack::Zrator((mka, clos), ctx) =>
            break CbvState::{
              clos,
              stk: Stack::Zrand((mka, true, { th, ft: Fterm::Neutr, }), ctx),
            }.cbv_wk()
          Stack::Zrand((mka, true, { th: tha, .. }), ctx) =>
            continue mka(tha)(th), ctx
          Stack::Zabs(mkl, ctx) => continue mkl(th), ctx
        }
      }
  }
}

///|
/// `CBV_CONV`
pub fn cbv_conv(rws : Compset) -> (@kernel.Term) -> @kernel.Thm raise {
  fn(t : @kernel.Term) -> @kernel.Thm raise {
    evaluate(initial_state(rws, t).cbv_wk().strong())
  }
}

///|
/// `WEAK_CBV_CONV`
pub fn weak_cbv_conv(rws : Compset) -> (@kernel.Term) -> @kernel.Thm raise {
  fn(t : @kernel.Term) -> @kernel.Thm raise {
    let state = initial_state(rws, t).cbv_wk()
    evaluate(stack_out(state.clos.th, state.stk))
  }
}

///|
/// `extern_of_conv`
fn[TA] extern_of_conv(
  rws : Compset,
  conv : (TA) -> @kernel.Thm raise,
  tm : TA,
) -> (@kernel.Thm, Fterm[Db]) raise {
  let thm = conv(tm)
  (
    thm,
    mk_clos(
      @list.List([]),
      from_term(rws, @list.List([]), @equal.rhs(@kernel.concl(thm))),
    ),
  )
}

///|
/// `add_conv`
pub fn add_conv(
  entry : (@kernel.Term, Int64, (@kernel.Term) -> @kernel.Thm raise),
  rws : Compset,
) -> Unit raise {
  let (cst, arity, conv) = entry
  add_extern((cst, arity, tm => extern_of_conv(rws, conv, tm)), rws)
}

///|
/// `set_skip`
pub fn set_skip(
  compset : Compset,
  c : @kernel.Term,
  opt : Int64?,
) -> Unit raise {
  try {
    let (name, _) = @kernel.dest_const(c)
    set_skip_name(compset)(name)(opt)
  } catch {
    _ => raise Failure("set_skip")
  }
}

///|
/// bool_redns
fn step_12() -> Unit raise {
  let redns = @list.List([
    @class.thm("COND_CLAUSES"),
    @class.thm("COND_ID"),
    @class.thm("NOT_CLAUSES"),
    @theorems.thm("AND_CLAUSES"),
    @theorems.thm("OR_CLAUSES"),
    @theorems.thm("IMP_CLAUSES"),
    @theorems.thm("EQ_CLAUSES"),
  ]).map(lazyfy_thm)
  thm_store.set_list(
    "bool_redns",
    redns.prepend(strictify_thm(@pair.thm("LET_DEF"))),
  )
}

///|
/// `bool_compset`
pub fn bool_compset(_ : Unit) -> Compset raise {
  let base = from_list(thm_store.get_list("bool_redns"))
  set_skip(base, @term_syntax.parse_term("(COND : (Bool, A, A) -> A)"), None)
  base
}

///|
/// `basic_compset`
pub fn basic_compset(_ : Unit) -> Compset raise {
  let basic_rws0 = @simp.basic_rewrites()
  let lhs_lambda_rules = @list.List([
    @class.thm("SELECT_REFL"),
    @theorems.thm("FORALL_SIMP"),
    @theorems.thm("EXISTS_SIMP"),
  ]).map(@bool.spec_all)
  let basic_rws = basic_rws0.filter(th => !lhs_lambda_rules.contains(th))
  let cs = new_compset(basic_rws.map(lazyfy_thm))
  @simp.basic_convs().each(entry => {
    let (_, (pat, the_conv)) = entry
    let (cst, args) = @basics.strip_comb(pat)
    add_conv((cst, Int32::to_int64(args.length()), the_conv), cs)
  })
  add_conv(
    (@term_syntax.parse_term("(LET : ((A) -> B, A) -> B)"), 2L, @pair.let_conv),
    cs,
  )
  set_skip(cs, @term_syntax.parse_term("(COND : (Bool, A, A) -> A)"), None)
  cs
}

///|
/// the_compset
fn step_13() -> Unit raise {
  the_compset_c.set(bool_compset(()))
}

///|
let the_compset_c : @lib.Cell[Compset] = @lib.Cell::new("the_compset")

///|
/// `the_compset`
fn the_compset() -> Compset {
  the_compset_c.get()
}

///|
/// `add_funs`
pub fn add_funs(thms : @list.List[@kernel.Thm]) -> Unit raise {
  add_thms(thms, the_compset())
}

///|
/// `add_convs`
pub fn add_convs(
  convs : @list.List[(@kernel.Term, Int64, @equal.Conv)],
) -> Unit raise {
  convs.each(c => add_conv(c, the_compset()))
}

///|
/// `del_consts`
pub fn del_consts(consts : @list.List[@kernel.Term]) -> Unit raise {
  consts.each(scrub_const(the_compset()))
}

///|
/// `del_funs`
pub fn del_funs(thms : @list.List[@kernel.Thm]) -> Unit raise {
  scrub_thms(thms, the_compset())
}

///|
/// `EVAL_CONV`
pub fn eval_conv(tm : @kernel.Term) -> @kernel.Thm raise {
  cbv_conv(the_compset())(tm)
}

///|
/// `EVAL_RULE`
pub fn eval_rule(th : @kernel.Thm) -> @kernel.Thm raise {
  @equal.conv_rule(eval_conv, th)
}

///|
/// `EVAL_TAC`
pub fn eval_tac(g : @tactics.Goal) -> @tactics.Goalstate raise {
  @tactics.conv_tac(eval_conv)(g)
}

///|
/// `same_const`
fn same_const(c1 : @kernel.Term, c2 : @kernel.Term) -> Bool raise {
  let name2 = @kernel.dest_const(c2).0
  @kernel.dest_const(c1).0 == name2
}

///|
/// `OR`
fn or(clist : @list.List[@kernel.Term]) -> (@kernel.Term) -> Bool raise {
  match clist {
    Empty => _ => false
    More(x, tail=Empty) => tm => same_const(x, tm)
    More(h, tail=t) => tm => same_const(h, tm) || or(t)(tm)
  }
}

///|
/// `RESTR_EVAL_CONV`
pub fn restr_eval_conv(
  clist : @list.List[@kernel.Term],
) -> (@kernel.Term) -> @kernel.Thm raise {
  let flag_val = (stoppers(), Some(or(clist)))
  tm => with_flag(flag_val, eval_conv, tm)
}

///|
/// `RESTR_EVAL_TAC`
pub fn restr_eval_tac(cs : @list.List[@kernel.Term]) -> @tactics.Tactic {
  @tactics.conv_tac(restr_eval_conv(cs))
}

///|
/// `RESTR_EVAL_RULE`
pub fn restr_eval_rule(
  cs : @list.List[@kernel.Term],
) -> (@kernel.Thm) -> @kernel.Thm raise {
  th => @equal.conv_rule(restr_eval_conv(cs), th)
}

///|
fn load_steps() -> Unit raise {
  step_12()
  step_13()
}
