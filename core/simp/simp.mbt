// ===========================================================================
// Basic rewriting and simplification tools (port of simp.ml).
//
// Rules, tactics and conversions built from a theorem list are staged as
// upstream: `rewrite_rule(thl)` builds the net once and returns the rule.
// ===========================================================================

///|
using @kernel {type Term, type Thm}

///|
using @list {type List}

///|
using @lib {type Cell}

///|
using @equal {type Conv}

///|
using @nets {type Net}

///|
using @tactics {type Tactic}

///|
fn[T] fail_() -> T raise {
  raise Failure("")
}

///|
/// A conversion (or any function on terms, upstream's `'a` in
/// `(int * 'a) net`) with a priority, as stored in rewrite nets: 1 for
/// rewrites, 2 for conversions, 3 for conditional rewrites, 4 for
/// congruences.
pub struct GconvOf[C] {
  priority : Int32
  conv : C
}

///|
/// The usual case: a conversion.
pub type Gconv = GconvOf[Conv]

///|
/// OCaml's `compare` on `int * conv`: the priorities first, then the
/// closures, which only compare (as equal) when physically equal.
pub impl[C] @nets.NetCompare for GconvOf[C] with fn net_compare(self, other) {
  let c = self.priority.compare(other.priority)
  if c != 0 {
    Some(c)
  } else if physical_equal(self.conv, other.conv) {
    Some(0)
  } else {
    None
  }
}

///|
/// `REWR_CONV th`: rewrite with the equation `th`.
pub fn rewr_conv(th : Thm) -> Conv raise {
  @drule.part_match(@equal.lhs, th)
}

///|
/// `IMP_REWR_CONV th`: rewrite with the conditional equation `th`.
pub fn imp_rewr_conv(th : Thm) -> Conv raise {
  @drule.part_match(t => @equal.lhs(@basics.dest_imp(t).1), th)
}

///|
/// `ORDERED_REWR_CONV ord th`
pub fn ordered_rewr_conv(
  ord : (Term, Term) -> Bool raise,
  th : Thm,
) -> Conv raise {
  let basic_conv = rewr_conv(th)
  tm => {
    let thm = basic_conv(tm)
    let (l, r) = @kernel.dest_eq(@kernel.concl(thm))
    if ord(l, r) {
      thm
    } else {
      raise Failure("ORDERED_REWR_CONV: wrong orientation")
    }
  }
}

///|
/// `ORDERED_IMP_REWR_CONV ord th`
pub fn ordered_imp_rewr_conv(
  ord : (Term, Term) -> Bool raise,
  th : Thm,
) -> Conv raise {
  let basic_conv = imp_rewr_conv(th)
  tm => {
    let thm = basic_conv(tm)
    let (l, r) = @kernel.dest_eq(@kernel.rand(@kernel.concl(thm)))
    if ord(l, r) {
      thm
    } else {
      raise Failure("ORDERED_IMP_REWR_CONV: wrong orientation")
    }
  }
}

///|
let term_order_top : Cell[Term] = Cell::new("term_order")

///|
fn dyn_order(top : Term, tm1 : Term, tm2 : Term) -> Bool {
  for top = top, tm1 = tm1, tm2 = tm2 {
    let (f1, args1) = @basics.strip_comb(tm1)
    let (f2, args2) = @basics.strip_comb(tm2)
    if f1 == f2 {
      let diff = for a1 = args1, a2 = args2 {
        match (a1, a2) {
          (Empty, _) => break None
          (_, Empty) => return true
          (More(h1, tail=t1), More(h2, tail=t2)) =>
            if h1 == h2 {
              continue t1, t2
            } else {
              break Some((h1, h2))
            }
        }
      }
      match diff {
        None => return false
        Some((h1, h2)) => continue f1, h1, h2
      }
    } else if f2 == top {
      return false
    } else if f1 == top {
      return true
    } else {
      return Compare::compare(f1, f2) > 0
    }
  }
}

///|
/// `term_order`: the ordering used for permutative rewrites.
pub fn term_order(tm1 : Term, tm2 : Term) -> Bool {
  dyn_order(term_order_top.get(), tm1, tm2)
}

///|
fn[T] match_failure() -> T raise {
  raise @lib.MatchFailure("simp.ml")
}

///|
/// `net_of_thm rep th net`: add the rewrite `th` to `net`; with `rep`,
/// looping rewrites become `|- l <=> T` and permutative ones are ordered.
pub fn net_of_thm(rep : Bool, th : Thm, net : Net[Gconv]) -> Net[Gconv] raise {
  let tm = @kernel.concl(th)
  let lconsts = @kernel.freesl(@kernel.hyp(th))
  let matchable = (a : Term, b : Term) => {
    @lib.can(x => @drule.term_match(lconsts, a, x), b)
  }
  // The `ETA_AX` special case: `(\x. v x) = v`.
  match tm {
    Comb(Comb(Const("=", _), Abs(x, Comb(Var(_) as v, x1)) as l), v1) if x1 == x &&
      v1 == v &&
      !(x == v) => {
      let conv : Conv = tm => {
        match tm {
          Abs(y, Comb(t, y1)) if y == y1 && !@basics.free_in(y, t) =>
            @drule.instantiate_rule(
              @drule.term_match(Default::default(), v, t),
              th,
            )
          _ => raise Failure("REWR_CONV (ETA_AX special case)")
        }
      }
      return @nets.enter(lconsts, l, { priority: 1, conv, }, net)
    }
    _ => ()
  }
  match tm {
    Comb(Comb(Const("=", _), l), r) =>
      if rep && @basics.free_in(l, r) {
        let th1 = @bool.eqt_intro(th)
        @nets.enter(lconsts, l, { priority: 1, conv: rewr_conv(th1), }, net)
      } else if rep && matchable(l, r) && matchable(r, l) {
        let conv = ordered_rewr_conv((a, b) => term_order(a, b), th)
        @nets.enter(lconsts, l, { priority: 1, conv, }, net)
      } else {
        @nets.enter(lconsts, l, { priority: 1, conv: rewr_conv(th), }, net)
      }
    Comb(Comb(_, t), Comb(Comb(Const("=", _), l), r)) =>
      if rep && @basics.free_in(l, r) {
        let th1 = @bool.disch(t, @bool.eqt_intro(@bool.undisch(th)))
        @nets.enter(lconsts, l, { priority: 3, conv: imp_rewr_conv(th1), }, net)
      } else if rep && matchable(l, r) && matchable(r, l) {
        let conv = ordered_imp_rewr_conv((a, b) => term_order(a, b), th)
        @nets.enter(lconsts, l, { priority: 3, conv, }, net)
      } else {
        @nets.enter(lconsts, l, { priority: 3, conv: imp_rewr_conv(th), }, net)
      }
    _ => match_failure()
  }
}

///|
/// `net_of_conv tm conv net`
pub fn[C] net_of_conv(
  tm : Term,
  conv : C,
  sofar : Net[GconvOf[C]],
) -> Net[GconvOf[C]] {
  @nets.enter(Default::default(), tm, { priority: 2, conv, }, sofar)
}

///|
/// The elements of a rewrite net as OCaml's `(priority, conv)` pairs, for
/// translated code that takes them apart (`snd(hd(lookup tm net))` in
/// Complex/quelim.ml): the nets hold `GconvOf` structs.
pub fn[C] gconv_pairs(l : @list.List[GconvOf[C]]) -> @list.List[(Int64, C)] {
  l.map(g => (g.priority.to_int64(), g.conv))
}

///|
/// `enter lconsts (tm, (priority, conv)) net` on a rewrite net, for
/// translated code that enters the pair itself (Jordan/tactics_ext2.ml):
/// the nets hold `GconvOf` structs.
pub fn[C] enter_gconv(
  lconsts : @list.List[Term],
  tm : Term,
  elem : (Int64, C),
  net : Net[GconvOf[C]],
) -> Net[GconvOf[C]] {
  @nets.enter(lconsts, tm, { priority: elem.0.to_int(), conv: elem.1, }, net)
}

///|
/// `net_of_cong th net`: add the congruence rule `th`.
pub fn net_of_cong(th : Thm, sofar : Net[Gconv]) -> Net[Gconv] raise {
  let (conc, n) = @lib.repeat(
    (p : (Term, Int32)) => {
      // The tuple is evaluated right to left.
      let m1 = p.1 + 1
      (@basics.dest_imp(p.0).1, m1)
    },
    (@kernel.concl(th), 0),
  )
  if n == 0 {
    raise Failure("net_of_cong: Non-implicational congruence")
  }
  let pat = @equal.lhs(conc)
  let conv = @drule.gen_part_match(
    t => @equal.lhand(@lib.funpow(n, @kernel.rand, t)),
    th,
  )
  @nets.enter(Default::default(), pat, { priority: 4, conv, }, sofar)
}

// ---------------------------------------------------------------------------
// Making rewrite rules from theorems.
// ---------------------------------------------------------------------------

///|
let imp_conj_conv_c : Cell[Conv] = Cell::new("mk_rewrites")

///|
let imp_exists_cnv_c : Cell[Conv] = Cell::new("mk_rewrites")

///|
fn imp_exists_rule(v : Term, th : Thm) -> Thm raise {
  @equal.conv_rule(imp_exists_cnv_c.get(), @bool.gen(v, th))
}

///|
fn collect_condition(oldhyps : List[Term], th : Thm) -> Thm raise {
  let conds = @lib.subtract(@kernel.hyp(th), oldhyps)
  if conds.is_empty() {
    return th
  }
  let jth = @lib.itlist(@bool.disch, conds, th)
  let kth = @equal.conv_rule(@equal.repeatc(imp_conj_conv_c.get()), jth)
  let (cond, eqn) = @basics.dest_imp(@kernel.concl(kth))
  let fvs = @lib.subtract(
    @lib.subtract(@kernel.frees(cond), @kernel.frees(eqn)),
    @kernel.freesl(oldhyps),
  )
  @lib.itlist(imp_exists_rule, fvs, kth)
}

///|
fn split_rewrites(
  oldhyps : List[Term],
  cf : Bool,
  th0 : Thm,
  sofar0 : List[Thm],
) -> List[Thm] raise {
  let pending : Array[Thm] = []
  let mut th = th0
  let mut sofar = sofar0
  for ;; {
    let tm = @kernel.concl(th)
    if @basics.is_forall(tm) {
      th = @bool.spec_all(th)
      continue
    } else if @basics.is_conj(tm) {
      // The arguments are evaluated right to left: the second conjunct is
      // split first, and the first conjunct prepends in front of it.
      pending.push(@bool.conjunct1(th))
      th = @bool.conjunct2(th)
      continue
    } else if @basics.is_imp(tm) && cf {
      th = @bool.undisch(th)
      continue
    } else if @basics.is_eq(tm) {
      sofar = sofar.prepend(
        if cf {
          collect_condition(oldhyps, th)
        } else {
          th
        },
      )
    } else if @basics.is_neg(tm) {
      if @basics.is_eq(@kernel.rand(tm)) {
        pending.push(@bool.eqf_intro(@equal.gsym(th)))
      }
      th = @bool.eqf_intro(th)
      continue
    } else {
      th = @bool.eqt_intro(th)
      continue
    }
    match pending.pop() {
      Some(next) => th = next
      None => break sofar
    }
  }
}

///|
/// `mk_rewrites cf th sofar`: split `th` into rewrite rules (with `cf`,
/// conditional ones too) and add them to `sofar`.
pub fn mk_rewrites(cf : Bool, th : Thm, sofar : List[Thm]) -> List[Thm] raise {
  split_rewrites(@kernel.hyp(th), cf, th, sofar)
}

///|
/// `REWRITES_CONV net`: apply the first rewrite in `net` that works.
pub fn[B] rewrites_conv(
  net : Net[GconvOf[(Term) -> B raise]],
) -> (Term) -> B raise {
  tm => {
    for cur = @nets.lookup(tm, net); cur is More(g, tail=rest); {
      try (g.conv)(tm) catch {
        Failure(_) => continue rest
        e => raise e
      } noraise {
        y => break y
      }
    } nobreak {
      raise Failure("REWRITES_CONV")
    }
  }
}

// ---------------------------------------------------------------------------
// Provers and simpsets.
// ---------------------------------------------------------------------------

///|
/// A prover: a conversion and a way to augment it with theorems.
pub struct Prover {
  apply : Conv
  aug : (List[Thm]) -> Prover raise
}

///|
/// `mk_prover applicator augmentor state`
pub fn[S] mk_prover(
  applicator : (S) -> Conv raise,
  augmentor : (S, List[Thm]) -> S raise,
) -> (S) -> Prover raise {
  fn go(state : S) -> Prover raise {
    let apply = applicator(state)
    { apply, aug: thms => go(augmentor(state, thms)), }
  }

  go
}

///|
/// `augment pr thms`
pub fn augment(pr : Prover, thms : List[Thm]) -> Prover raise {
  (pr.aug)(thms)
}

///|
/// `apply_prover pr tm`
fn apply_prover(pr : Prover, tm : Term) -> Thm raise {
  (pr.apply)(tm)
}

///|
fn add_hyp_frees(base : Map[Term, Unit], th : Thm) -> Map[Term, Unit] {
  let hyps = @kernel.hyp(th)
  if hyps.is_empty() {
    return base
  }
  let fvs = @kernel.freesl(hyps)
  if fvs.all(v => base.contains(v)) {
    return base
  }
  let next = base.copy()
  for v in fvs {
    next.set(v, ())
  }
  next
}

///|
fn add_hyp_frees_list(
  base : Map[Term, Unit],
  thms : List[Thm],
) -> Map[Term, Unit] {
  let mut cur_map = base
  let mut copied = false
  for cur = thms; cur is More(th, tail=rest); cur = rest {
    let hyps = @kernel.hyp(th)
    if !hyps.is_empty() {
      for v in @kernel.freesl(hyps) {
        if !cur_map.contains(v) {
          if !copied {
            cur_map = cur_map.copy()
            copied = true
          }
          cur_map.set(v, ())
        }
      }
    }
  }
  cur_map
}

///|
fn fresh_simp_binder(avoid : Map[Term, Unit], bod : Term, v : Term) -> Term {
  match v {
    Var(s, ty) => {
      let mut name = s + "'"
      let mut cand = @kernel.mk_var(name, ty)
      while avoid.contains(cand) || @kernel.vfree_in(cand, bod) {
        name = name + "'"
        cand = @kernel.mk_var(name, ty)
      }
      cand
    }
    _ => v
  }
}

///|
fn restore_simp_abs_var(orig_v : Term, gth : Thm) -> Thm raise {
  let gtm = @kernel.concl(gth)
  let (l, r) = @kernel.dest_eq(gtm)
  let v1 = @kernel.variant(@kernel.frees(gtm), orig_v)
  let l1 = @basics.alpha(v1, l)
  let r1 = @basics.alpha(v1, r)
  @kernel.eq_mp(@equal.alpha_rule(gtm, @basics.mk_eq(l1, r1)), gth)
}

///|
/// A simpset: rewrites and congruences, a prover for conditions,
/// subprovers for it, and the rewrite maker.
pub struct Simpset {
  net : Net[Gconv]
  prover : (Strategy) -> Strategy raise
  provers : List[Prover]
  rewmaker : (Thm, List[Thm]) -> List[Thm] raise
  priv hyp_frees : Map[Term, Unit]
}

///|
pub type Strategy = (Simpset, Int32, Term) -> Thm raise

///|
/// OCaml's constructor `Simpset(net, prover, provers, rewmaker)`.
pub fn simpset(
  net : Net[Gconv],
  prover : (Strategy) -> Strategy raise,
  provers : List[Prover],
  rewmaker : (Thm, List[Thm]) -> List[Thm] raise,
) -> Simpset {
  { net, prover, provers, rewmaker, hyp_frees: Map([]), }
}

///|
/// `basic_prover strat ss lev tm`
pub fn basic_prover(strat : Strategy) -> Strategy {
  (ss, lev, tm) => {
    let sth = strat(ss, lev, tm) catch {
      Failure(_) => @kernel.refl(tm)
      e => raise e
    }
    @bool.eqt_elim(sth) catch {
      Failure(_) => {
        let tth = @lib.tryfind(
          (pr : Prover) => apply_prover(pr, @kernel.rand(@kernel.concl(sth))),
          ss.provers,
        )
        @kernel.eq_mp(@equal.sym(sth), tth)
      }
      e => raise e
    }
  }
}

///|
pub fn ss_of_thms(thms : List[Thm], ss : Simpset) -> Simpset raise {
  let cthms = @lib.itlist(ss.rewmaker, thms, Default::default())
  let net1 = @lib.itlist((th, n) => net_of_thm(true, th, n), cthms, ss.net)
  let hyp_frees = add_hyp_frees_list(ss.hyp_frees, thms)
  { ..ss, net: net1, hyp_frees, }
}

///|
pub fn ss_of_conv(keytm : Term, conv : Conv, ss : Simpset) -> Simpset {
  { ..ss, net: net_of_conv(keytm, conv, ss.net), }
}

///|
pub fn ss_of_congs(thms : List[Thm], ss : Simpset) -> Simpset raise {
  { ..ss, net: @lib.itlist(net_of_cong, thms, ss.net), }
}

///|
pub fn ss_of_prover(
  newprover : (Strategy) -> Strategy raise,
  ss : Simpset,
) -> Simpset {
  { ..ss, prover: newprover, }
}

///|
pub fn ss_of_provers(newprovers : List[Prover], ss : Simpset) -> Simpset {
  { ..ss, provers: newprovers.concat(ss.provers), }
}

///|
pub fn ss_of_maker(
  newmaker : (Thm, List[Thm]) -> List[Thm] raise,
  ss : Simpset,
) -> Simpset {
  { ..ss, rewmaker: newmaker, }
}

///|
/// `AUGMENT_SIMPSET cth ss`: add a contextual theorem.
fn augment_simpset(cth : Thm, ss : Simpset) -> Simpset raise {
  let provers1 = ss.provers.map(pr => augment(pr, @list.singleton(cth)))
  let cthms = (ss.rewmaker)(cth, Default::default())
  let net1 = @lib.itlist((th, n) => net_of_thm(true, th, n), cthms, ss.net)
  let hyp_frees = add_hyp_frees(ss.hyp_frees, cth)
  {
    net: net1,
    prover: ss.prover,
    provers: provers1,
    rewmaker: ss.rewmaker,
    hyp_frees,
  }
}

// ---------------------------------------------------------------------------
// The simplification strategies.
// ---------------------------------------------------------------------------

///|
fn imp_rewrites_conv(
  strat : Strategy,
  ss : Simpset,
  lev : Int32,
  pconvs : List[Gconv],
  tm : Term,
) -> Thm raise {
  @lib.tryfind(
    (g : Gconv) => {
      if g.priority >= 4 {
        fail_()
      }
      let th = (g.conv)(tm)
      let etm = @kernel.concl(th)
      if @basics.is_eq(etm) {
        return th
      }
      if lev <= 0 {
        raise Failure("IMP_REWRITES_CONV: Too deep")
      }
      // `prover strat ss (lev-1) (lhand etm)`: the term argument first.
      let ant = @equal.lhand(etm)
      let cth = (ss.prover)(strat)(ss, lev - 1, ant)
      @bool.mp(th, cth)
    },
    pconvs,
  )
}

///|
fn parse_cong_premise(
  ss : Simpset,
  tm : Term,
) -> (List[Term], Term, Term, Simpset, (Thm) -> Thm raise) raise {
  let subtm = @equal.lhand(tm)
  let (avs, bod) = @basics.strip_forall(subtm)
  let ((t, t1), ss1, mk_fun) : ((Term, Term), Simpset, (Thm) -> Thm raise) = try {
    let i : (Thm) -> Thm raise = th => th
    (@kernel.dest_eq(bod), ss, i)
  } catch {
    Failure(_) => {
      let (cxt, deq) = @basics.dest_imp(bod)
      // The tuple is evaluated right to left.
      let mk_fun : (Thm) -> Thm raise = th => @bool.disch(cxt, th)
      let ss1 = augment_simpset(@kernel.assume_rule(cxt), ss)
      (@kernel.dest_eq(deq), ss1, mk_fun)
    }
    e => raise e
  }
  (avs, t, t1, ss1, mk_fun)
}

///|
const SIMP_DEPTH_CUTOFF : Int32 = 256

///|
priv enum SqMode {
  SqOnceDepth
  SqDepth
  SqRedepth
  SqTopDepth
  SqTopSweep
}

///|
priv enum SqFrame {
  SqCombLeft(Term, Simpset, List[Gconv], Term, Term, Thm?) // (orig, ss, pconvs, l, r, p_acc)
  SqCombRight(Term, Simpset, List[Gconv], Term, Term, Thm?, Thm?) // (orig, ss, pconvs, l, r, th1_opt, p_acc)
  SqAbsBody(Term, Simpset, List[Gconv], Term, Term, Term, Thm?) // (orig, ss, pconvs, orig_v, active_v, orig_bod, p_acc)
  SqCong(
    Term, // orig
    Simpset, // ss
    List[Gconv], // orig_pconvs
    Thm?, // p_acc
    List[Gconv], // rem_pconvs
    Bool, // triv
    Thm, // cong_th
    List[Term], // avs
    Term, // t
    Term, // t1
    (Thm) -> Thm raise, // mk_fun
  )
}

///|
priv enum SqSubStart {
  SqSubPush(SqFrame, Simpset, Term)
  SqSubDone(Thm?)
}

///|
fn sq_trans_opt(a : Thm?, b : Thm) -> Thm raise {
  match a {
    None => b
    Some(prev) => @kernel.trans(prev, b)
  }
}

///|
fn start_cong_or_struct(
  orig : Term,
  ss : Simpset,
  orig_pconvs : List[Gconv],
  p_acc : Thm?,
  cand_pconvs : List[Gconv],
) -> SqSubStart raise {
  for cur = cand_pconvs; cur is More(g, tail=rest); {
    if g.priority < 4 {
      continue rest
    }
    try {
      let th = (g.conv)(orig)
      let tm = @kernel.concl(th)
      if !@basics.is_imp(tm) {
        continue rest
      }
      let (avs, t, t1, ss1, mk_fun) = parse_cong_premise(ss, tm)
      return SqSubPush(
        SqCong(orig, ss, orig_pconvs, p_acc, rest, true, th, avs, t, t1, mk_fun),
        ss1,
        t,
      )
    } catch {
      Failure(_) => continue rest
      e => raise e
    }
  }
  match orig {
    Comb(l, r) =>
      SqSubPush(SqCombLeft(orig, ss, orig_pconvs, l, r, p_acc), ss, l)
    Abs(v, bod) =>
      if !ss.hyp_frees.is_empty() && ss.hyp_frees.contains(v) {
        let v_fresh = fresh_simp_binder(ss.hyp_frees, bod, v)
        let gbod = @kernel.vsubst(@list.singleton((v_fresh, v)), bod)
        SqSubPush(
          SqAbsBody(orig, ss, orig_pconvs, v, v_fresh, bod, p_acc),
          ss,
          gbod,
        )
      } else {
        SqSubPush(SqAbsBody(orig, ss, orig_pconvs, v, v, bod, p_acc), ss, bod)
      }
    _ => SqSubDone(None)
  }
}

///|
fn sq_post_sub(
  mode : SqMode,
  strat : Strategy,
  ss : Simpset,
  lev : Int32,
  orig : Term,
  pconvs : List[Gconv],
  p_acc : Thm?,
  sub_res : Thm?,
) -> (Thm?, (Thm, Term)?) raise {
  match mode {
    SqOnceDepth => (sub_res, None)
    SqTopSweep =>
      match sub_res {
        Some(th2) => (Some(sq_trans_opt(p_acc, th2)), None)
        None => (p_acc, None)
      }
    SqTopDepth =>
      match sub_res {
        Some(th2) =>
          (
            None,
            Some((sq_trans_opt(p_acc, th2), @kernel.rand(@kernel.concl(th2)))),
          )
        None => (p_acc, None)
      }
    SqDepth =>
      match sub_res {
        Some(th1) => {
          let tm1 = @kernel.rand(@kernel.concl(th1))
          let pconvs1 = @nets.lookup(tm1, ss.net)
          try {
            let th2 = imp_rewrites_conv(strat, ss, lev, pconvs1, tm1)
            (Some(@kernel.trans(th1, th2)), None)
          } catch {
            Failure(_) => (Some(th1), None)
            e => raise e
          }
        }
        None =>
          (Some(imp_rewrites_conv(strat, ss, lev, pconvs, orig)), None) catch {
            Failure(_) => (None, None)
            e => raise e
          }
      }
    SqRedepth =>
      match sub_res {
        Some(th1) => {
          let tm1 = @kernel.rand(@kernel.concl(th1))
          let pconvs1 = @nets.lookup(tm1, ss.net)
          let th = try {
            let th2 = imp_rewrites_conv(strat, ss, lev, pconvs1, tm1)
            @kernel.trans(th1, th2)
          } catch {
            Failure(_) => th1
            e => raise e
          }
          (
            None,
            Some((sq_trans_opt(p_acc, th), @kernel.rand(@kernel.concl(th)))),
          )
        }
        None =>
          try {
            let th = imp_rewrites_conv(strat, ss, lev, pconvs, orig)
            (
              None,
              Some((sq_trans_opt(p_acc, th), @kernel.rand(@kernel.concl(th)))),
            )
          } catch {
            Failure(_) => (p_acc, None)
            e => raise e
          }
      }
  }
}

///|
fn walk_depth_sqconv(
  mode : SqMode,
  strat : Strategy,
  root_ss : Simpset,
  lev : Int32,
  root_tm : Term,
) -> Thm raise {
  let stack : Array[SqFrame] = []
  let mut cur_ss = root_ss
  let mut cur = root_tm
  let mut pre_acc : Thm? = None
  for ;; {
    // 1. Top-down step (before descending into subterms / congruences).
    let mut done_res : Thm? = None
    let mut has_done = false
    let mut pconvs : List[Gconv] = Default::default()
    match mode {
      SqOnceDepth => {
        pconvs = @nets.lookup(cur, cur_ss.net)
        try {
          let th = imp_rewrites_conv(strat, cur_ss, lev, pconvs, cur)
          done_res = Some(th)
          has_done = true
        } catch {
          Failure(_) => ()
          e => raise e
        }
      }
      SqTopDepth | SqTopSweep =>
        for ;; {
          pconvs = @nets.lookup(cur, cur_ss.net)
          try {
            let th1 = imp_rewrites_conv(strat, cur_ss, lev, pconvs, cur)
            pre_acc = Some(sq_trans_opt(pre_acc, th1))
            cur = @kernel.rand(@kernel.concl(th1))
          } catch {
            Failure(_) => break
            e => raise e
          }
        }
      SqDepth | SqRedepth => pconvs = @nets.lookup(cur, cur_ss.net)
    }
    // 2. Descend into congruences or structural subterms.
    if !has_done {
      match start_cong_or_struct(cur, cur_ss, pconvs, pre_acc, pconvs) {
        SqSubPush(frame, next_ss, next_tm) => {
          stack.push(frame)
          cur_ss = next_ss
          cur = next_tm
          pre_acc = None
          continue
        }
        SqSubDone(sub_res) => {
          let (next_child, next_reenter) = sq_post_sub(
            mode, strat, cur_ss, lev, cur, pconvs, pre_acc, sub_res,
          )
          match next_reenter {
            Some((nacc, ncur)) => {
              pre_acc = Some(nacc)
              cur = ncur
              continue
            }
            None => done_res = next_child
          }
        }
      }
    }
    // 3. Unwind `done_res` up `stack`.
    let mut child_res = done_res
    for ;; {
      match stack.pop() {
        None =>
          match child_res {
            Some(th) => return th
            None => raise Failure("GEN_SUB_CONV")
          }
        Some(SqCombLeft(orig, ss, orig_pconvs, l, r, p_acc)) => {
          stack.push(SqCombRight(orig, ss, orig_pconvs, l, r, child_res, p_acc))
          cur_ss = ss
          cur = r
          pre_acc = None
          break
        }
        Some(SqCombRight(orig, ss, orig_pconvs, l, r, th1_opt, p_acc)) => {
          let sub_res : Thm? = match (th1_opt, child_res) {
            (Some(th1), Some(th2)) => Some(@kernel.mk_comb_rule(th1, th2))
            (Some(th1), None) => Some(@equal.ap_thm(th1, r))
            (None, Some(th2)) => Some(@equal.ap_term(l, th2))
            (None, None) => None
          }
          let (next_child, next_reenter) = sq_post_sub(
            mode, strat, ss, lev, orig, orig_pconvs, p_acc, sub_res,
          )
          match next_reenter {
            Some((nacc, ncur)) => {
              pre_acc = Some(nacc)
              cur_ss = ss
              cur = ncur
              break
            }
            None => child_res = next_child
          }
        }
        Some(SqAbsBody(orig, ss, orig_pconvs, orig_v, active_v, bod, p_acc)) => {
          let sub_res : Thm? = match child_res {
            None => None
            Some(th) =>
              if physical_equal(orig_v, active_v) {
                Some(
                  @kernel.abs_rule(orig_v, th) catch {
                    Failure(_) => {
                      let gv = @basics.genvar(@kernel.type_of(orig_v))
                      let gbod = @kernel.vsubst(
                        @list.singleton((gv, orig_v)),
                        bod,
                      )
                      let gth = @kernel.abs_rule(
                        gv,
                        walk_depth_sqconv(mode, strat, ss, lev, gbod),
                      )
                      restore_simp_abs_var(orig_v, gth)
                    }
                    e => raise e
                  },
                )
              } else {
                let gth = @kernel.abs_rule(active_v, th) catch {
                  Failure(_) => {
                    let gv = @basics.genvar(@kernel.type_of(orig_v))
                    let gbod = @kernel.vsubst(
                      @list.singleton((gv, orig_v)),
                      bod,
                    )
                    @kernel.abs_rule(
                      gv,
                      walk_depth_sqconv(mode, strat, ss, lev, gbod),
                    )
                  }
                  e => raise e
                }
                Some(restore_simp_abs_var(orig_v, gth))
              }
          }
          let (next_child, next_reenter) = sq_post_sub(
            mode, strat, ss, lev, orig, orig_pconvs, p_acc, sub_res,
          )
          match next_reenter {
            Some((nacc, ncur)) => {
              pre_acc = Some(nacc)
              cur_ss = ss
              cur = ncur
              break
            }
            None => child_res = next_child
          }
        }
        Some(
          SqCong(
            orig,
            ss,
            orig_pconvs,
            p_acc,
            rem_pconvs,
            triv,
            th,
            avs,
            t,
            t1,
            mk_fun,
          ),
        ) => {
          let step : SqSubStart = try {
            let (eth, triv1) = match child_res {
              Some(e) => (e, false)
              None => (@kernel.refl(t), triv)
            }
            let eth1 = @bool.genl(avs, mk_fun(eth))
            let th1 = if @kernel.is_var(t1) {
              @kernel.inst_rule(
                @list.singleton((@kernel.rand(@kernel.concl(eth)), t1)),
                th,
              )
            } else {
              let c = @kernel.concl(eth1)
              @drule.gen_part_match(@equal.lhand, th)(c)
            }
            let th2 = @bool.mp(th1, eth1)
            let next_tm = @kernel.concl(th2)
            if !@basics.is_imp(next_tm) {
              if triv1 {
                fail_()
              }
              SqSubDone(Some(th2))
            } else {
              let (avs2, t2, t1_2, ss2, mk_fun2) = parse_cong_premise(
                ss, next_tm,
              )
              SqSubPush(
                SqCong(
                  orig, ss, orig_pconvs, p_acc, rem_pconvs, triv1, th2, avs2, t2,
                  t1_2, mk_fun2,
                ),
                ss2,
                t2,
              )
            }
          } catch {
            Failure(_) =>
              start_cong_or_struct(orig, ss, orig_pconvs, p_acc, rem_pconvs)
            e => raise e
          }
          match step {
            SqSubPush(frame, next_ss, next_tm) => {
              stack.push(frame)
              cur_ss = next_ss
              cur = next_tm
              pre_acc = None
              break
            }
            SqSubDone(sub_res) => {
              let (next_child, next_reenter) = sq_post_sub(
                mode, strat, ss, lev, orig, orig_pconvs, p_acc, sub_res,
              )
              match next_reenter {
                Some((nacc, ncur)) => {
                  pre_acc = Some(nacc)
                  cur_ss = ss
                  cur = ncur
                  break
                }
                None => child_res = next_child
              }
            }
          }
        }
      }
    }
  }
}

///|
fn run_sub_conv_d(
  mode : SqMode,
  strat : Strategy,
  ss : Simpset,
  lev : Int32,
  triv : Bool,
  th : Thm,
  depth : Int32,
) -> Thm raise {
  for triv = triv, th = th {
    let tm = @kernel.concl(th)
    if !@basics.is_imp(tm) {
      if triv {
        fail_()
      }
      break th
    }
    let (avs, t, t1, ss1, mk_fun) = parse_cong_premise(ss, tm)
    let (eth, triv1) = (
      dispatch_sqconv_d(mode, strat, ss1, lev, t, depth),
      false,
    ) catch {
      Failure(_) => (@kernel.refl(t), triv)
      e => raise e
    }
    let eth1 = @bool.genl(avs, mk_fun(eth))
    let th1 = if @kernel.is_var(t1) {
      @kernel.inst_rule(
        @list.singleton((@kernel.rand(@kernel.concl(eth)), t1)),
        th,
      )
    } else {
      let c = @kernel.concl(eth1)
      @drule.gen_part_match(@equal.lhand, th)(c)
    }
    let th2 = @bool.mp(th1, eth1)
    continue triv1, th2
  }
}

///|
fn gen_sub_conv_d(
  mode : SqMode,
  strat : Strategy,
  ss : Simpset,
  lev : Int32,
  pconvs : List[Gconv],
  tm : Term,
  depth : Int32,
) -> Thm raise {
  let next_depth = depth + 1
  @lib.tryfind(
    (g : Gconv) => {
      if g.priority < 4 {
        fail_()
      }
      let th = (g.conv)(tm)
      run_sub_conv_d(mode, strat, ss, lev, true, th, next_depth)
    },
    pconvs,
  ) catch {
    Failure(_) =>
      match tm {
        Comb(l, r) =>
          try {
            let th1 = dispatch_sqconv_d(mode, strat, ss, lev, l, next_depth)
            try {
              let th2 = dispatch_sqconv_d(mode, strat, ss, lev, r, next_depth)
              @kernel.mk_comb_rule(th1, th2)
            } catch {
              Failure(_) => @equal.ap_thm(th1, r)
              e => raise e
            }
          } catch {
            Failure(_) =>
              @equal.ap_term(
                l,
                dispatch_sqconv_d(mode, strat, ss, lev, r, next_depth),
              )
            e => raise e
          }
        Abs(v, bod) => {
          if !ss.hyp_frees.is_empty() && ss.hyp_frees.contains(v) {
            let v_fresh = fresh_simp_binder(ss.hyp_frees, bod, v)
            let gbod = @kernel.vsubst(@list.singleton((v_fresh, v)), bod)
            let th = dispatch_sqconv_d(mode, strat, ss, lev, gbod, next_depth)
            let gth = @kernel.abs_rule(v_fresh, th) catch {
              Failure(_) => {
                let gv = @basics.genvar(@kernel.type_of(v))
                let gbod2 = @kernel.vsubst(@list.singleton((gv, v)), bod)
                @kernel.abs_rule(
                  gv,
                  dispatch_sqconv_d(mode, strat, ss, lev, gbod2, next_depth),
                )
              }
              e => raise e
            }
            return restore_simp_abs_var(v, gth)
          }
          let th = dispatch_sqconv_d(mode, strat, ss, lev, bod, next_depth)
          @kernel.abs_rule(v, th) catch {
            Failure(_) => {
              let gv = @basics.genvar(@kernel.type_of(v))
              let gbod = @kernel.vsubst(@list.singleton((gv, v)), bod)
              let gth = @kernel.abs_rule(
                gv,
                dispatch_sqconv_d(mode, strat, ss, lev, gbod, next_depth),
              )
              restore_simp_abs_var(v, gth)
            }
            e => raise e
          }
        }
        _ => raise Failure("GEN_SUB_CONV")
      }
    e => raise e
  }
}

///|
fn dispatch_sqconv_d(
  mode : SqMode,
  strat : Strategy,
  ss : Simpset,
  lev : Int32,
  tm : Term,
  depth : Int32,
) -> Thm raise {
  if depth >= SIMP_DEPTH_CUTOFF {
    return walk_depth_sqconv(mode, strat, ss, lev, tm)
  }
  match mode {
    SqOnceDepth => {
      let pconvs = @nets.lookup(tm, ss.net)
      imp_rewrites_conv(strat, ss, lev, pconvs, tm) catch {
        Failure(_) => gen_sub_conv_d(mode, strat, ss, lev, pconvs, tm, depth)
        e => raise e
      }
    }
    SqDepth => {
      let pconvs = @nets.lookup(tm, ss.net)
      try {
        let th1 = gen_sub_conv_d(mode, strat, ss, lev, pconvs, tm, depth)
        let tm1 = @kernel.rand(@kernel.concl(th1))
        let pconvs1 = @nets.lookup(tm1, ss.net)
        try {
          let th2 = imp_rewrites_conv(strat, ss, lev, pconvs1, tm1)
          @kernel.trans(th1, th2)
        } catch {
          Failure(_) => th1
          e => raise e
        }
      } catch {
        Failure(_) => imp_rewrites_conv(strat, ss, lev, pconvs, tm)
        e => raise e
      }
    }
    SqRedepth => {
      let mut cur = tm
      let mut acc : Thm? = None
      for ;; {
        let pconvs = @nets.lookup(cur, ss.net)
        let th = try {
          let th1 = gen_sub_conv_d(mode, strat, ss, lev, pconvs, cur, depth)
          let tm1 = @kernel.rand(@kernel.concl(th1))
          let pconvs1 = @nets.lookup(tm1, ss.net)
          try {
            let th2 = imp_rewrites_conv(strat, ss, lev, pconvs1, tm1)
            @kernel.trans(th1, th2)
          } catch {
            Failure(_) => th1
            e => raise e
          }
        } catch {
          Failure(_) =>
            imp_rewrites_conv(strat, ss, lev, pconvs, cur) catch {
              Failure(_) as err =>
                match acc {
                  Some(prev) => break prev
                  None => raise err
                }
              e => raise e
            }
          e => raise e
        }
        acc = Some(sq_trans_opt(acc, th))
        cur = @kernel.rand(@kernel.concl(th))
      }
    }
    SqTopDepth => {
      let mut cur = tm
      let mut acc : Thm? = None
      for ;; {
        let pconvs = @nets.lookup(cur, ss.net)
        let th1 = imp_rewrites_conv(strat, ss, lev, pconvs, cur) catch {
          Failure(_) =>
            gen_sub_conv_d(mode, strat, ss, lev, pconvs, cur, depth) catch {
              Failure(_) as err =>
                match acc {
                  Some(prev) => break prev
                  None => raise err
                }
              e => raise e
            }
          e => raise e
        }
        acc = Some(sq_trans_opt(acc, th1))
        cur = @kernel.rand(@kernel.concl(th1))
      }
    }
    SqTopSweep => {
      let mut cur = tm
      let mut acc : Thm? = None
      for ;; {
        let pconvs = @nets.lookup(cur, ss.net)
        let th1 = imp_rewrites_conv(strat, ss, lev, pconvs, cur) catch {
          Failure(_) => {
            let th2 = gen_sub_conv_d(mode, strat, ss, lev, pconvs, cur, depth) catch {
              Failure(_) as err =>
                match acc {
                  Some(prev) => break prev
                  None => raise err
                }
              e => raise e
            }
            break sq_trans_opt(acc, th2)
          }
          e => raise e
        }
        acc = Some(sq_trans_opt(acc, th1))
        cur = @kernel.rand(@kernel.concl(th1))
      }
    }
  }
}

///|
/// `ONCE_DEPTH_SQCONV`
fn once_depth_sqconv(ss : Simpset, lev : Int32, tm : Term) -> Thm raise {
  dispatch_sqconv_d(SqOnceDepth, once_depth_sqconv, ss, lev, tm, 0)
}

///|
/// `DEPTH_SQCONV`
pub fn depth_sqconv(ss : Simpset, lev : Int32, tm : Term) -> Thm raise {
  dispatch_sqconv_d(SqDepth, depth_sqconv, ss, lev, tm, 0)
}

///|
/// `REDEPTH_SQCONV`
pub fn redepth_sqconv(ss : Simpset, lev : Int32, tm : Term) -> Thm raise {
  dispatch_sqconv_d(SqRedepth, redepth_sqconv, ss, lev, tm, 0)
}

///|
/// `TOP_DEPTH_SQCONV`
pub fn top_depth_sqconv(ss : Simpset, lev : Int32, tm : Term) -> Thm raise {
  dispatch_sqconv_d(SqTopDepth, top_depth_sqconv, ss, lev, tm, 0)
}

///|
/// `TOP_SWEEP_SQCONV`
pub fn top_sweep_sqconv(ss : Simpset, lev : Int32, tm : Term) -> Thm raise {
  dispatch_sqconv_d(SqTopSweep, top_sweep_sqconv, ss, lev, tm, 0)
}

// ---------------------------------------------------------------------------
// The basic rewrites, conversions and congruences.
// ---------------------------------------------------------------------------

///|
let basic_rewrites_r : Ref[List[Thm]] = Ref::{ val: Default::default(), }

///|
let basic_conversions_r : Ref[List[(String, (Term, Conv))]] = Ref::{
  val: Default::default(),
}

///|
let conv_net_r : Ref[Net[Gconv]] = Ref::{ val: @nets.empty_net(), }

///|
fn rehash_convnet() -> Unit raise {
  let cnet = @lib.itlist(
    (p : (String, (Term, Conv)), n) => net_of_conv(p.1.0, p.1.1, n),
    basic_conversions_r.val,
    @nets.empty_net(),
  )
  conv_net_r.val = @lib.itlist(
    (th, n) => net_of_thm(true, th, n),
    basic_rewrites_r.val,
    cnet,
  )
}

///|
pub fn set_basic_rewrites(thl : List[Thm]) -> Unit raise {
  let canon_thl = @lib.itlist(
    (th, acc) => mk_rewrites(false, th, acc),
    thl,
    Default::default(),
  )
  basic_rewrites_r.val = canon_thl
  rehash_convnet()
}

///|
pub fn extend_basic_rewrites(thl : List[Thm]) -> Unit raise {
  let canon_thl = @lib.itlist(
    (th, acc) => mk_rewrites(false, th, acc),
    thl,
    Default::default(),
  )
  basic_rewrites_r.val = canon_thl.concat(basic_rewrites_r.val)
  rehash_convnet()
}

///|
pub fn basic_rewrites() -> List[Thm] {
  basic_rewrites_r.val
}

///|
pub fn set_basic_convs(cnvs : List[(String, (Term, Conv))]) -> Unit raise {
  basic_conversions_r.val = cnvs
  rehash_convnet()
}

///|
pub fn extend_basic_convs(name : String, patcong : (Term, Conv)) -> Unit raise {
  let rest = basic_conversions_r.val.filter(p => name != p.0)
  basic_conversions_r.val = rest.prepend((name, patcong))
  rehash_convnet()
}

///|
pub fn basic_convs() -> List[(String, (Term, Conv))] {
  basic_conversions_r.val
}

///|
pub fn basic_net() -> Net[Gconv] {
  conv_net_r.val
}

///|
let basic_congs_r : Ref[List[Thm]] = Ref::{ val: Default::default(), }

///|
pub fn set_basic_congs(thl : List[Thm]) -> Unit {
  basic_congs_r.val = thl
}

///|
pub fn extend_basic_congs(thl : List[Thm]) -> Unit {
  basic_congs_r.val = @lib.union_eq(@basics.equals_thm, thl, basic_congs_r.val)
}

///|
pub fn basic_congs() -> List[Thm] {
  basic_congs_r.val
}

// ---------------------------------------------------------------------------
// Rewriting conversions, rules and tactics.
// ---------------------------------------------------------------------------

///|
/// `GENERAL_REWRITE_CONV rep cnvl builtin_net thl`
pub fn general_rewrite_conv(
  rep : Bool,
  cnvl : (Conv) -> Conv raise?,
  builtin_net : Net[Gconv],
  thl : List[Thm],
) -> Conv raise {
  let thl_canon = @lib.itlist(
    (th, acc) => mk_rewrites(false, th, acc),
    thl,
    Default::default(),
  )
  let final_net = @lib.itlist(
    (th, n) => net_of_thm(rep, th, n),
    thl_canon,
    builtin_net,
  )
  cnvl(rewrites_conv(final_net))
}

///|
/// `GEN_REWRITE_CONV cnvl thl`
pub fn gen_rewrite_conv(
  cnvl : (Conv) -> Conv raise?,
  thl : List[Thm],
) -> Conv raise {
  general_rewrite_conv(false, cnvl, @nets.empty_net(), thl)
}

///|
fn general_rewrite_conv_avoid(
  rep : Bool,
  top_depth : Bool,
  builtin_net : Net[Gconv],
  thl : List[Thm],
) -> Conv raise {
  let thl_canon = @lib.itlist(
    (th, acc) => mk_rewrites(false, th, acc),
    thl,
    Default::default(),
  )
  let final_net = @lib.itlist(
    (th, n) => net_of_thm(rep, th, n),
    thl_canon,
    builtin_net,
  )
  let avoid = add_hyp_frees_list(Map([]), thl)
  let base = rewrites_conv(final_net)
  if top_depth {
    @equal.top_depth_conv_avoid(avoid, base)
  } else {
    @equal.once_depth_conv_avoid(avoid, base)
  }
}

///|
/// `PURE_REWRITE_CONV thl`
pub fn pure_rewrite_conv(thl : List[Thm]) -> Conv raise {
  general_rewrite_conv_avoid(true, true, @nets.empty_net(), thl)
}

///|
/// `REWRITE_CONV thl`
pub fn rewrite_conv(thl : List[Thm]) -> Conv raise {
  general_rewrite_conv_avoid(true, true, basic_net(), thl)
}

///|
/// `PURE_ONCE_REWRITE_CONV thl`
pub fn pure_once_rewrite_conv(thl : List[Thm]) -> Conv raise {
  general_rewrite_conv_avoid(false, false, @nets.empty_net(), thl)
}

///|
/// `ONCE_REWRITE_CONV thl`
pub fn once_rewrite_conv(thl : List[Thm]) -> Conv raise {
  general_rewrite_conv_avoid(false, false, basic_net(), thl)
}

///|
fn rule_of(conv : Conv) -> (Thm) -> Thm raise {
  th => @equal.conv_rule(conv, th)
}

///|
/// `GEN_REWRITE_RULE cnvl thl`
pub fn gen_rewrite_rule(
  cnvl : (Conv) -> Conv raise?,
  thl : List[Thm],
) -> ((Thm) -> Thm raise) raise {
  rule_of(gen_rewrite_conv(cnvl, thl))
}

///|
/// `PURE_REWRITE_RULE thl`
pub fn pure_rewrite_rule(thl : List[Thm]) -> ((Thm) -> Thm raise) raise {
  rule_of(pure_rewrite_conv(thl))
}

///|
/// `REWRITE_RULE thl`
pub fn rewrite_rule(thl : List[Thm]) -> ((Thm) -> Thm raise) raise {
  rule_of(rewrite_conv(thl))
}

///|
/// `PURE_ONCE_REWRITE_RULE thl`
pub fn pure_once_rewrite_rule(thl : List[Thm]) -> ((Thm) -> Thm raise) raise {
  rule_of(pure_once_rewrite_conv(thl))
}

///|
/// `ONCE_REWRITE_RULE thl`
pub fn once_rewrite_rule(thl : List[Thm]) -> ((Thm) -> Thm raise) raise {
  rule_of(once_rewrite_conv(thl))
}

///|
fn assumed_hyps(thl : List[Thm], th : Thm) -> List[Thm] raise {
  // `(map ASSUME (hyp th)) @ thl`
  @kernel.hyp(th).map(@kernel.assume_rule).concat(thl)
}

///|
/// `PURE_ASM_REWRITE_RULE thl th`
pub fn pure_asm_rewrite_rule(thl : List[Thm], th : Thm) -> Thm raise {
  pure_rewrite_rule(assumed_hyps(thl, th))(th)
}

///|
/// `ASM_REWRITE_RULE thl th`
pub fn asm_rewrite_rule(thl : List[Thm], th : Thm) -> Thm raise {
  rewrite_rule(assumed_hyps(thl, th))(th)
}

///|
/// `PURE_ONCE_ASM_REWRITE_RULE thl th`
pub fn pure_once_asm_rewrite_rule(thl : List[Thm], th : Thm) -> Thm raise {
  pure_once_rewrite_rule(assumed_hyps(thl, th))(th)
}

///|
/// `ONCE_ASM_REWRITE_RULE thl th`
pub fn once_asm_rewrite_rule(thl : List[Thm], th : Thm) -> Thm raise {
  once_rewrite_rule(assumed_hyps(thl, th))(th)
}

///|
/// `GEN_REWRITE_TAC cnvl thl`
pub fn gen_rewrite_tac(
  cnvl : (Conv) -> Conv raise?,
  thl : List[Thm],
) -> Tactic raise {
  @tactics.conv_tac(gen_rewrite_conv(cnvl, thl))
}

///|
/// `PURE_REWRITE_TAC thl`
pub fn pure_rewrite_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.conv_tac(pure_rewrite_conv(thl))
}

///|
/// `REWRITE_TAC thl`
pub fn rewrite_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.conv_tac(rewrite_conv(thl))
}

///|
/// `PURE_ONCE_REWRITE_TAC thl`
pub fn pure_once_rewrite_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.conv_tac(pure_once_rewrite_conv(thl))
}

///|
/// `ONCE_REWRITE_TAC thl`
pub fn once_rewrite_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.conv_tac(once_rewrite_conv(thl))
}

///|
/// `PURE_ASM_REWRITE_TAC thl`
pub fn pure_asm_rewrite_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.asm_tac(pure_rewrite_tac)(thl)
}

///|
/// `ASM_REWRITE_TAC thl`
pub fn asm_rewrite_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.asm_tac(rewrite_tac)(thl)
}

///|
/// `PURE_ONCE_ASM_REWRITE_TAC thl`
pub fn pure_once_asm_rewrite_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.asm_tac(pure_once_rewrite_tac)(thl)
}

///|
/// `ONCE_ASM_REWRITE_TAC thl`
pub fn once_asm_rewrite_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.asm_tac(once_rewrite_tac)(thl)
}

// ---------------------------------------------------------------------------
// Simplification.
// ---------------------------------------------------------------------------

///|
/// `GEN_SIMPLIFY_CONV strat ss lev thl`
pub fn gen_simplify_conv(
  strat : Strategy,
  ss : Simpset,
  lev : Int32,
  thl : List[Thm],
) -> Conv raise {
  let ss1 = @lib.itlist(augment_simpset, thl, ss)
  @equal.try_conv(tm => strat(ss1, lev, tm))
}

///|
/// `ONCE_SIMPLIFY_CONV ss thl`
pub fn once_simplify_conv(ss : Simpset, thl : List[Thm]) -> Conv raise {
  gen_simplify_conv(once_depth_sqconv, ss, 1, thl)
}

///|
/// `SIMPLIFY_CONV ss thl`
pub fn simplify_conv(ss : Simpset, thl : List[Thm]) -> Conv raise {
  gen_simplify_conv(top_depth_sqconv, ss, 3, thl)
}

///|
/// `empty_ss`
pub let empty_ss : Simpset = {
  net: @nets.empty_net(),
  prover: strat => basic_prover(strat),
  provers: Default::default(),
  rewmaker: (th, sofar) => mk_rewrites(true, th, sofar),
  hyp_frees: Map([]),
}

///|
/// `basic_ss thl`: the basic rewrites and congruences, plus `thl`.
pub fn basic_ss(thl : List[Thm]) -> Simpset raise {
  let rewmaker : (Thm, List[Thm]) -> List[Thm] raise = (th, sofar) => {
    mk_rewrites(true, th, sofar)
  }
  let cthms = @lib.itlist(rewmaker, thl, Default::default())
  let net1 = @lib.itlist((th, n) => net_of_thm(true, th, n), cthms, basic_net())
  let net2 = @lib.itlist(net_of_cong, basic_congs(), net1)
  {
    net: net2,
    prover: strat => basic_prover(strat),
    provers: Default::default(),
    rewmaker,
    hyp_frees: add_hyp_frees_list(Map([]), thl),
  }
}

///|
/// `SIMP_CONV thl`
pub fn simp_conv(thl : List[Thm]) -> Conv raise {
  simplify_conv(basic_ss(Default::default()), thl)
}

///|
/// `PURE_SIMP_CONV thl`
pub fn pure_simp_conv(thl : List[Thm]) -> Conv raise {
  simplify_conv(empty_ss, thl)
}

///|
/// `ONCE_SIMP_CONV thl`
pub fn once_simp_conv(thl : List[Thm]) -> Conv raise {
  once_simplify_conv(basic_ss(Default::default()), thl)
}

///|
/// `SIMP_RULE thl`
pub fn simp_rule(thl : List[Thm]) -> ((Thm) -> Thm raise) raise {
  rule_of(simp_conv(thl))
}

///|
/// `PURE_SIMP_RULE thl`
pub fn pure_simp_rule(thl : List[Thm]) -> ((Thm) -> Thm raise) raise {
  rule_of(pure_simp_conv(thl))
}

///|
/// `ONCE_SIMP_RULE thl`
pub fn once_simp_rule(thl : List[Thm]) -> ((Thm) -> Thm raise) raise {
  rule_of(once_simp_conv(thl))
}

///|
/// `SIMP_TAC thl`
pub fn simp_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.conv_tac(simp_conv(thl))
}

///|
/// `PURE_SIMP_TAC thl`
pub fn pure_simp_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.conv_tac(pure_simp_conv(thl))
}

///|
/// `ONCE_SIMP_TAC thl`
pub fn once_simp_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.conv_tac(once_simp_conv(thl))
}

///|
/// `ASM_SIMP_TAC thl`
pub fn asm_simp_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.asm_tac(simp_tac)(thl)
}

///|
/// `PURE_ASM_SIMP_TAC thl`
pub fn pure_asm_simp_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.asm_tac(pure_simp_tac)(thl)
}

///|
/// `ONCE_ASM_SIMP_TAC thl`
pub fn once_asm_simp_tac(thl : List[Thm]) -> Tactic raise {
  @tactics.asm_tac(once_simp_tac)(thl)
}

// ---------------------------------------------------------------------------
// Abbreviation tactics.
// ---------------------------------------------------------------------------

///|
/// `ABBREV_TAC tm`: introduce `v = t` (or `f x1 ... xn = t`) as an
/// abbreviation and rewrite with it.
pub fn abbrev_tac(tm : Term) -> Tactic raise {
  let (cvs, t) = @kernel.dest_eq(tm)
  let (v, vs) = @basics.strip_comb(cvs)
  let rs = @basics.list_mk_abs(vs, t)
  let eq = @basics.mk_eq(rs, v)
  let th1 = @lib.itlist(
    (v, th) => {
      @equal.conv_rule(@equal.land_conv(@equal.beta_conv), @equal.ap_thm(th, v))
    },
    vs.rev(),
    @kernel.assume_rule(eq),
  )
  let th2 = @bool.simple_choose(v, @bool.simple_exists(v, @bool.genl(vs, th1)))
  // `PROVE_HYP (EXISTS(mk_exists(v,eq),rs) (REFL rs)) th2`: right to left.
  let rth = @kernel.refl(rs)
  let ex = @bool.exists_rule(@bool.mk_exists(v, eq), rs, rth)
  let th3 = @bool.prove_hyp(ex, th2)
  gl => {
    let (asl, w) = gl
    let avoids = @lib.itlist(
      (p : (String, Thm), acc) => {
        @lib.union(@kernel.frees(@kernel.concl(p.1)), acc)
      },
      asl,
      @kernel.frees(w),
    )
    if avoids.contains(v) {
      raise Failure("ABBREV_TAC: variable already used")
    }
    @tactics.choose_then(th => {
      // `A THEN B THEN C` groups to the left; the operands are evaluated
      // right to left.
      let c = @tactics.assume_tac(th)
      let b = pure_once_rewrite_tac(@list.singleton(th))
      let a = @tactics.rule_assum_tac(
        pure_once_rewrite_rule(@list.singleton(th)),
      )
      @tactics.then_tac(@tactics.then_tac(a, b), c)
    })(th3)(gl)
  }
}

///|
/// `EXPAND_TAC s`: expand the abbreviation of `s`.
pub fn expand_tac(s : String) -> Tactic {
  @tactics.then_tac(
    @tactics.first_assum(th => {
      let th1 = @lib.check(
        (th : Thm) => @kernel.dest_var(@equal.rhs(@kernel.concl(th))).0 == s,
        th,
      )
      @tactics.subst1_tac(@equal.sym(th1))
    }),
    @tactics.beta_tac,
  )
}

// ---------------------------------------------------------------------------
// Load-time steps, in upstream order.
// ---------------------------------------------------------------------------

///|
fn init {
  @theory.begin_theory("simp")
  load_steps() catch {
    e => abort("HOL Light: loading simp.ml failed: " + e.to_string())
  }
  @theory.end_theory()
}

///|
fn load_steps() -> Unit raise {
  term_order_top.set(@term_syntax.parse_term("true"))
  // `let IMP_CONJ_CONV = ... and IMP_EXISTS_RULE = ...`: left to right.
  let t1 = @term_syntax.parse_term(
    "((p : Bool) → (q : Bool) → (r : Bool)) == (p && q → r)",
  )
  imp_conj_conv_c.set(rewr_conv(@itab.itaut(t1)))
  let t2 = @term_syntax.parse_term(
    "(∀ x : _, (P : (_) -> Bool)(x) → (Q : Bool)) == ((∃ x : _, P(x)) → Q)",
  )
  imp_exists_cnv_c.set(rewr_conv(@itab.itaut(t2)))
}
