// ===========================================================================
// Basic equality reasoning including conversionals (port of equal.ml).
// ===========================================================================

///|
using @kernel {type Term, type Thm}

///|
using @list {type List}

///|
/// Conversions: functions from a term `t` to a theorem `|- t = t'`.
pub type Conv = (Term) -> Thm raise

// ---------------------------------------------------------------------------
// A bit more syntax.
// ---------------------------------------------------------------------------

///|
pub fn lhand(tm : Term) -> Term raise {
  @kernel.rand(@kernel.rator(tm))
}

///|
pub fn lhs(tm : Term) -> Term raise {
  @kernel.dest_eq(tm).0
}

///|
pub fn rhs(tm : Term) -> Term raise {
  @kernel.dest_eq(tm).1
}

///|
/// Like `variant`, but also avoids constant names and
/// ignores types.
pub fn mk_primed_var(avoid : List[Term], v : Term) -> Term raise {
  let (s, ty) = @kernel.dest_var(v)
  let names = @lib.mapfilter(t => @kernel.dest_var(t).0, avoid)
  for s1 = s; names.contains(s1) || @lib.can(c => @kernel.get_const_type(c), s1); {
    continue s1 + "'"
  } nobreak {
    @kernel.mk_var(s1, ty)
  }
}

// ---------------------------------------------------------------------------
// General case of beta-conversion and basic derived rules.
// ---------------------------------------------------------------------------

///|
/// `BETA_CONV`: `|- (\x. t[x]) s = t[s]`.
pub fn beta_conv(tm : Term) -> Thm raise {
  @kernel.beta(tm) catch {
    Failure(_) => {
      let result = try {
        let (f, arg) = @kernel.dest_comb(tm)
        let v = @basics.bndvar(f)
        @kernel.inst_rule(
          @list.singleton((arg, v)),
          @kernel.beta(@kernel.mk_comb(f, v)),
        )
      } catch {
        Failure(_) => raise Failure("BETA_CONV: Not a beta-redex")
        e => raise e
      }
      result
    }
    e => raise e
  }
}

///|
/// `AP_TERM`: from `|- x = y` derive `|- f x = f y`.
pub fn ap_term(tm : Term, th : Thm) -> Thm raise {
  let rth = @kernel.refl(tm)
  @kernel.mk_comb_rule(rth, th) catch {
    Failure(_) => raise Failure("AP_TERM")
    e => raise e
  }
}

///|
/// `AP_THM`: from `|- f = g` derive `|- f x = g x`.
pub fn ap_thm(th : Thm, tm : Term) -> Thm raise {
  @kernel.mk_comb_rule(th, @kernel.refl(tm)) catch {
    Failure(_) => raise Failure("AP_THM")
    e => raise e
  }
}

///|
/// `SYM`: from `|- l = r` derive `|- r = l`.
pub fn sym(th : Thm) -> Thm raise {
  let tm = @kernel.concl(th)
  let (l, _) = @kernel.dest_eq(tm)
  let lth = @kernel.refl(l)
  @kernel.eq_mp(
    @kernel.mk_comb_rule(ap_term(@kernel.rator(@kernel.rator(tm)), th), lth),
    lth,
  )
}

///|
/// `ALPHA`: `|- tm1 = tm2` for alpha-equivalent terms.
pub fn alpha_rule(tm1 : Term, tm2 : Term) -> Thm raise {
  @kernel.trans(@kernel.refl(tm1), @kernel.refl(tm2)) catch {
    Failure(_) => raise Failure("ALPHA")
    e => raise e
  }
}

///|
/// `ALPHA_CONV`: rename the bound variable of an abstraction.
pub fn alpha_conv(v : Term) -> Conv {
  tm => {
    let res = @basics.alpha(v, tm)
    alpha_rule(tm, res)
  }
}

///|
/// `GEN_ALPHA_CONV`: rename the bound variable of an abstraction or binder.
pub fn gen_alpha_conv(v : Term) -> Conv {
  tm => {
    if @kernel.is_abs(tm) {
      alpha_conv(v)(tm)
    } else {
      let (b, abs) = @kernel.dest_comb(tm)
      ap_term(b, alpha_conv(v)(abs))
    }
  }
}

///|
/// `MK_BINOP`: from `|- a = b` and `|- c = d` derive `|- op a c = op b d`.
pub fn mk_binop_rule(op : Term, lth : Thm, rth : Thm) -> Thm raise {
  @kernel.mk_comb_rule(ap_term(op, lth), rth)
}

// ---------------------------------------------------------------------------
// Terminal conversions and conversion combinators.
// ---------------------------------------------------------------------------

///|
/// `NO_CONV`: always fails.
pub fn no_conv(_tm : Term) -> Thm raise {
  raise Failure("NO_CONV")
}

///|
/// `ALL_CONV`: `|- t = t`.
pub let all_conv : Conv = tm => @kernel.refl(tm)

///|
/// `conv1 THENC conv2`
pub fn thenc(conv1 : Conv, conv2 : Conv) -> Conv {
  t => {
    let th1 = conv1(t)
    let th2 = conv2(@kernel.rand(@kernel.concl(th1)))
    @kernel.trans(th1, th2)
  }
}

///|
/// `conv1 ORELSEC conv2`
pub fn orelsec(conv1 : Conv, conv2 : Conv) -> Conv {
  t => {
    conv1(t) catch {
      Failure(_) => conv2(t)
      e => raise e
    }
  }
}

///|
/// `FIRST_CONV`
pub fn first_conv(l : List[Conv]) -> Conv raise {
  match l {
    Empty => raise Failure("end_itlist")
    More(c, tail=Empty) => c
    _ =>
      t => {
        for cur = l; cur is More(c, tail=rest); {
          match rest {
            Empty => break c(t)
            _ =>
              try c(t) catch {
                Failure(_) => continue rest
                e => raise e
              } noraise {
                th => break th
              }
          }
        } nobreak {
          raise Failure("end_itlist")
        }
      }
  }
}

///|
/// `EVERY_CONV`
pub fn every_conv(l : List[Conv]) -> Conv {
  match l {
    Empty => all_conv
    More(c0, tail=rest0) =>
      t => {
        let th0 = c0(t)
        for cur = rest0, th = th0; cur is More(c, tail=rest); {
          let th2 = c(@kernel.rand(@kernel.concl(th)))
          continue rest, @kernel.trans(th, th2)
        } nobreak {
          th
        }
      }
  }
}

///|
/// `REPEATC`: apply a conversion repeatedly until it fails.
pub fn repeatc(conv : Conv) -> Conv {
  t => {
    let mut cur_tm = t
    let mut acc : Thm? = None
    for ;; {
      try {
        let th = conv(cur_tm)
        let next_tm = @kernel.rand(@kernel.concl(th))
        acc = match acc {
          None => Some(th)
          Some(prev) => Some(@kernel.trans(prev, th))
        }
        cur_tm = next_tm
      } catch {
        Failure(_) =>
          break match acc {
            None => @kernel.refl(t)
            Some(th) => th
          }
        e => raise e
      }
    }
  }
}

///|
/// `CHANGED_CONV`: fail if the conversion does not change the term.
pub fn changed_conv(conv : Conv) -> Conv {
  tm => {
    let th = conv(tm)
    let (l, r) = @kernel.dest_eq(@kernel.concl(th))
    if @basics.aconv(l, r) {
      raise Failure("CHANGED_CONV")
    }
    th
  }
}

///|
/// `TRY_CONV`
pub fn try_conv(conv : Conv) -> Conv {
  orelsec(conv, all_conv)
}

// ---------------------------------------------------------------------------
// Subterm conversions.
// ---------------------------------------------------------------------------

///|
/// `RATOR_CONV`
pub fn rator_conv(conv : Conv) -> Conv {
  tm => {
    match tm {
      Comb(l, r) => ap_thm(conv(l), r)
      _ => raise Failure("RATOR_CONV: Not a combination")
    }
  }
}

///|
/// `RAND_CONV`
pub fn rand_conv(conv : Conv) -> Conv {
  tm => {
    match tm {
      Comb(l, r) => @kernel.mk_comb_rule(@kernel.refl(l), conv(r))
      _ => raise Failure("RAND_CONV: Not a combination")
    }
  }
}

///|
/// `LAND_CONV = RATOR_CONV o RAND_CONV`
pub fn land_conv(conv : Conv) -> Conv {
  rator_conv(rand_conv(conv))
}

///|
/// `COMB2_CONV`
pub fn comb2_conv(lconv : Conv, rconv : Conv) -> Conv {
  tm => {
    match tm {
      Comb(l, r) => {
        // `MK_COMB(lconv l, rconv r)`: OCaml evaluates the right one first.
        let rth = rconv(r)
        @kernel.mk_comb_rule(lconv(l), rth)
      }
      _ => raise Failure("COMB2_CONV: Not a combination")
    }
  }
}

///|
/// `COMB_CONV = W COMB2_CONV`
pub fn comb_conv(conv : Conv) -> Conv {
  comb2_conv(conv, conv)
}

///|
/// `ABS_CONV`: apply a conversion to the body of an abstraction, renaming
/// the bound variable if it occurs free in the hypotheses.
pub fn abs_conv(conv : Conv) -> Conv {
  tm => {
    let (v, bod) = @kernel.dest_abs(tm)
    let th = conv(bod)
    @kernel.abs_rule(v, th) catch {
      Failure(_) => {
        let gv = @basics.genvar(@kernel.type_of(v))
        let gbod = @kernel.vsubst(@list.singleton((gv, v)), bod)
        let gth = @kernel.abs_rule(gv, conv(gbod))
        let gtm = @kernel.concl(gth)
        let (l, r) = @kernel.dest_eq(gtm)
        let v1 = @kernel.variant(@kernel.frees(gtm), v)
        let l1 = @basics.alpha(v1, l)
        let r1 = @basics.alpha(v1, r)
        @kernel.eq_mp(alpha_rule(gtm, @basics.mk_eq(l1, r1)), gth)
      }
      e => raise e
    }
  }
}

///|
/// `BINDER_CONV`
pub fn binder_conv(conv : Conv) -> Conv {
  tm => {
    if @kernel.is_abs(tm) {
      abs_conv(conv)(tm)
    } else {
      rand_conv(abs_conv(conv))(tm)
    }
  }
}

///|
/// `SUB_CONV`
pub fn sub_conv(conv : Conv) -> Conv {
  tm => {
    match tm {
      Comb(_) => comb_conv(conv)(tm)
      Abs(_) => abs_conv(conv)(tm)
      _ => @kernel.refl(tm)
    }
  }
}

///|
/// `BINOP_CONV`
pub fn binop_conv(conv : Conv) -> Conv {
  tm => {
    let (lop, r) = @kernel.dest_comb(tm)
    let (op, l) = @kernel.dest_comb(lop)
    // OCaml evaluates the right argument of `MK_COMB(_, _)` first.
    let rth = conv(r)
    @kernel.mk_comb_rule(ap_term(op, conv(l)), rth)
  }
}

///|
/// `BINOP2_CONV`
pub fn binop2_conv(conv1 : Conv, conv2 : Conv) -> Conv {
  tm => {
    let (lop, r) = @kernel.dest_comb(tm)
    let (op, l) = @kernel.dest_comb(lop)
    let rth = conv2(r)
    @kernel.mk_comb_rule(ap_term(op, conv1(l)), rth)
  }
}

// ---------------------------------------------------------------------------
// Depth conversions, using failure-propagating ("Boultonized") versions
// internally to avoid rebuilding terms.
// ---------------------------------------------------------------------------

///|
/// `COMB_QCONV`: the outer handler also covers the inner fallback.
fn comb_qconv(conv : Conv, tm : Term) -> Thm raise {
  match tm {
    Comb(l, r) =>
      try {
        let th1 = conv(l)
        try {
          let th2 = conv(r)
          @kernel.mk_comb_rule(th1, th2)
        } catch {
          Failure(_) => ap_thm(th1, r)
          e => raise e
        }
      } catch {
        Failure(_) => ap_term(l, conv(r))
        e => raise e
      }
    _ => raise Failure("COMB_QCONV: Not a combination")
  }
}

///|
fn repeatqc(conv : Conv, tm : Term) -> Thm raise {
  for th = conv(tm) {
    match @kernel.concl(th) {
      Comb(_, rhs) =>
        try {
          let th2 = conv(rhs)
          continue @kernel.trans(th, th2)
        } catch {
          Failure(_) => break th
          e => raise e
        }
      _ => break th
    }
  }
}

///|
let empty_avoid : Map[Term, Unit] = Map([])

///|
fn fresh_binder(avoid : Map[Term, Unit], bod : Term, v : Term) -> Term {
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
fn restore_abs_var(orig_v : Term, gth : Thm) -> Thm raise {
  let gtm = @kernel.concl(gth)
  let (l, r) = @kernel.dest_eq(gtm)
  let v1 = @kernel.variant(@kernel.frees(gtm), orig_v)
  let l1 = @basics.alpha(v1, l)
  let r1 = @basics.alpha(v1, r)
  @kernel.eq_mp(alpha_rule(gtm, @basics.mk_eq(l1, r1)), gth)
}

///|
fn abs_qconv_avoid(
  avoid : Map[Term, Unit],
  conv : Conv,
  tm : Term,
) -> Thm raise {
  let (v, bod) = @kernel.dest_abs(tm)
  if !avoid.is_empty() && avoid.contains(v) {
    let v_fresh = fresh_binder(avoid, bod, v)
    let gbod = @kernel.vsubst(@list.singleton((v_fresh, v)), bod)
    let th = conv(gbod)
    let gth = @kernel.abs_rule(v_fresh, th) catch {
      Failure(_) => {
        let gv = @basics.genvar(@kernel.type_of(v))
        let gbod2 = @kernel.vsubst(@list.singleton((gv, v)), bod)
        @kernel.abs_rule(gv, conv(gbod2))
      }
      e => raise e
    }
    return restore_abs_var(v, gth)
  }
  let th = conv(bod)
  @kernel.abs_rule(v, th) catch {
    Failure(_) => {
      let gv = @basics.genvar(@kernel.type_of(v))
      let gbod = @kernel.vsubst(@list.singleton((gv, v)), bod)
      let gth = @kernel.abs_rule(gv, conv(gbod))
      restore_abs_var(v, gth)
    }
    e => raise e
  }
}

///|
fn sub_qconv_avoid(
  avoid : Map[Term, Unit],
  conv : Conv,
  tm : Term,
) -> Thm raise {
  match tm {
    Abs(_) => abs_qconv_avoid(avoid, conv, tm)
    _ => comb_qconv(conv, tm)
  }
}

///|
fn sub_qconv(conv : Conv, tm : Term) -> Thm raise {
  match tm {
    Abs(_) => abs_conv(conv)(tm)
    _ => comb_qconv(conv, tm)
  }
}

///|
const DEPTH_STACK_CUTOFF : Int32 = 256

///|
priv enum DepthMode {
  OnceDepth
  Depth
  Redepth
  TopDepth
  TopSweep
}

///|
priv enum DepthFrame {
  CombLeft(Term, Term, Term, Thm?) // (orig_tm, l, r, pre_acc)
  CombRight(Term, Term, Term, Thm?, Thm?) // (orig_tm, l, r, th1_opt, pre_acc)
  AbsBody(Term, Term, Term, Term, Thm?) // (orig_tm, orig_v, active_v, orig_bod, pre_acc)
}

///|
fn trans_opt(a : Thm?, b : Thm) -> Thm raise {
  match a {
    None => b
    Some(prev) => @kernel.trans(prev, b)
  }
}

///|
fn apply_post_sub(
  mode : DepthMode,
  conv : Conv,
  orig : Term,
  p_acc : Thm?,
  sub_res : Thm?,
) -> (Thm?, (Thm, Term)?) raise {
  match mode {
    OnceDepth => (sub_res, None)
    TopSweep =>
      match sub_res {
        Some(th2) => (Some(trans_opt(p_acc, th2)), None)
        None => (p_acc, None)
      }
    Depth =>
      match sub_res {
        Some(th1) =>
          try {
            let th2 = repeatqc(conv, @kernel.rand(@kernel.concl(th1)))
            (Some(@kernel.trans(th1, th2)), None)
          } catch {
            Failure(_) => (Some(th1), None)
            e => raise e
          }
        None =>
          (Some(repeatqc(conv, orig)), None) catch {
            Failure(_) => (None, None)
            e => raise e
          }
      }
    Redepth =>
      match sub_res {
        Some(th1) => {
          let acc1 = trans_opt(p_acc, th1)
          try {
            let th2 = conv(@kernel.rand(@kernel.concl(th1)))
            (
              None,
              Some((@kernel.trans(acc1, th2), @kernel.rand(@kernel.concl(th2)))),
            )
          } catch {
            Failure(_) => (Some(acc1), None)
            e => raise e
          }
        }
        None =>
          try {
            let th2 = conv(orig)
            (
              None,
              Some((trans_opt(p_acc, th2), @kernel.rand(@kernel.concl(th2)))),
            )
          } catch {
            Failure(_) => (p_acc, None)
            e => raise e
          }
      }
    TopDepth =>
      match sub_res {
        None => (p_acc, None)
        Some(th2) => {
          let acc1 = trans_opt(p_acc, th2)
          let rhs2 = @kernel.rand(@kernel.concl(th2))
          try {
            let th3 = conv(rhs2)
            (
              None,
              Some((@kernel.trans(acc1, th3), @kernel.rand(@kernel.concl(th3)))),
            )
          } catch {
            Failure(_) => (Some(acc1), None)
            e => raise e
          }
        }
      }
  }
}

///|
fn walk_depth_qconv(mode : DepthMode, conv : Conv, root : Term) -> Thm raise {
  walk_depth_qconv_avoid(mode, conv, root, empty_avoid)
}

///|
fn walk_depth_qconv_avoid(
  mode : DepthMode,
  conv : Conv,
  root : Term,
  avoid : Map[Term, Unit],
) -> Thm raise {
  let stack : Array[DepthFrame] = []
  let mut cur = root
  let mut pre_acc : Thm? = None
  for ;; {
    // 1. Top-down step (before descending into subterms).
    let mut done_res : Thm? = None
    let mut has_done = false
    match mode {
      OnceDepth =>
        try {
          let th = conv(cur)
          done_res = Some(th)
          has_done = true
        } catch {
          Failure(_) => ()
          e => raise e
        }
      TopDepth | TopSweep =>
        try {
          let th1 = repeatqc(conv, cur)
          pre_acc = Some(trans_opt(pre_acc, th1))
          cur = @kernel.rand(@kernel.concl(th1))
        } catch {
          Failure(_) => ()
          e => raise e
        }
      Depth | Redepth => ()
    }
    // 2. Descend into subterms unless top-down already completed this node.
    if !has_done {
      match cur {
        Comb(l, r) => {
          stack.push(CombLeft(cur, l, r, pre_acc))
          cur = l
          pre_acc = None
          continue
        }
        Abs(v, bod) =>
          if !avoid.is_empty() && avoid.contains(v) {
            let v_fresh = fresh_binder(avoid, bod, v)
            let gbod = @kernel.vsubst(@list.singleton((v_fresh, v)), bod)
            stack.push(AbsBody(cur, v, v_fresh, bod, pre_acc))
            cur = gbod
            pre_acc = None
            continue
          } else {
            stack.push(AbsBody(cur, v, v, bod, pre_acc))
            cur = bod
            pre_acc = None
            continue
          }
        _ => {
          // Leaf: `sub_qconv` fails; run post-subterm step directly.
          let orig = cur
          let mut cont_node = false
          match mode {
            OnceDepth => done_res = None
            TopSweep => done_res = pre_acc
            Depth =>
              done_res = Some(repeatqc(conv, orig)) catch {
                Failure(_) => None
                e => raise e
              }
            Redepth =>
              try {
                let th2 = conv(orig)
                pre_acc = Some(trans_opt(pre_acc, th2))
                cur = @kernel.rand(@kernel.concl(th2))
                cont_node = true
              } catch {
                Failure(_) => done_res = pre_acc
                e => raise e
              }
            TopDepth => done_res = pre_acc
          }
          if cont_node {
            continue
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
            None => raise Failure("DEPTH_QCONV")
          }
        Some(CombLeft(orig, l, r, p_acc)) => {
          stack.push(CombRight(orig, l, r, child_res, p_acc))
          cur = r
          pre_acc = None
          break
        }
        Some(CombRight(orig, l, r, th1_opt, p_acc)) => {
          let sub_res : Thm? = match (th1_opt, child_res) {
            (Some(th1), Some(th2)) => Some(@kernel.mk_comb_rule(th1, th2))
            (Some(th1), None) => Some(ap_thm(th1, r))
            (None, Some(th2)) => Some(ap_term(l, th2))
            (None, None) => None
          }
          let (next_child, next_reenter) = apply_post_sub(
            mode, conv, orig, p_acc, sub_res,
          )
          match next_reenter {
            Some((nacc, ncur)) => {
              pre_acc = Some(nacc)
              cur = ncur
              break
            }
            None => child_res = next_child
          }
        }
        Some(AbsBody(orig, orig_v, active_v, bod, p_acc)) => {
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
                        walk_depth_qconv_avoid(mode, conv, gbod, avoid),
                      )
                      restore_abs_var(orig_v, gth)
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
                      walk_depth_qconv_avoid(mode, conv, gbod, avoid),
                    )
                  }
                  e => raise e
                }
                Some(restore_abs_var(orig_v, gth))
              }
          }
          let (next_child, next_reenter) = apply_post_sub(
            mode, conv, orig, p_acc, sub_res,
          )
          match next_reenter {
            Some((nacc, ncur)) => {
              pre_acc = Some(nacc)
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

///|
fn once_depth_qconv_avoid(
  avoid : Map[Term, Unit],
  conv : Conv,
  tm : Term,
) -> Thm raise {
  fn go(t : Term, depth : Int32) -> Thm raise {
    if depth >= DEPTH_STACK_CUTOFF {
      return walk_depth_qconv_avoid(OnceDepth, conv, t, avoid)
    }
    conv(t) catch {
      Failure(_) => sub_qconv_avoid(avoid, s => go(s, depth + 1), t)
      e => raise e
    }
  }
  go(tm, 0)
}

///|
fn once_depth_qconv(conv : Conv, tm : Term) -> Thm raise {
  once_depth_qconv_avoid(empty_avoid, conv, tm)
}

///|
fn depth_qconv(conv : Conv, tm : Term) -> Thm raise {
  fn go(t : Term, depth : Int32) -> Thm raise {
    if depth >= DEPTH_STACK_CUTOFF {
      return walk_depth_qconv(Depth, conv, t)
    }
    try {
      let th1 = sub_qconv(s => go(s, depth + 1), t)
      try {
        let th2 = repeatqc(conv, @kernel.rand(@kernel.concl(th1)))
        @kernel.trans(th1, th2)
      } catch {
        Failure(_) => th1
        e => raise e
      }
    } catch {
      Failure(_) => repeatqc(conv, t)
      e => raise e
    }
  }
  go(tm, 0)
}

///|
fn redepth_qconv(conv : Conv, tm : Term) -> Thm raise {
  fn go(t : Term, depth : Int32) -> Thm raise {
    if depth >= DEPTH_STACK_CUTOFF {
      return walk_depth_qconv(Redepth, conv, t)
    }
    let mut cur = t
    let mut acc : Thm? = None
    for ;; {
      let (th, cont) = try {
        let th1 = sub_qconv(s => go(s, depth + 1), cur)
        try {
          let th2 = conv(@kernel.rand(@kernel.concl(th1)))
          (@kernel.trans(th1, th2), true)
        } catch {
          Failure(_) => (th1, false)
          e => raise e
        }
      } catch {
        Failure(_) =>
          (conv(cur), true) catch {
            Failure(_) as err =>
              match acc {
                Some(th) => break th
                None => raise err
              }
            e => raise e
          }
        e => raise e
      }
      let next_acc = match acc {
        None => th
        Some(prev) => @kernel.trans(prev, th)
      }
      if !cont {
        break next_acc
      }
      acc = Some(next_acc)
      cur = @kernel.rand(@kernel.concl(th))
    }
  }
  go(tm, 0)
}

///|
fn top_depth_qconv_avoid(
  avoid : Map[Term, Unit],
  conv : Conv,
  tm : Term,
) -> Thm raise {
  fn go(t : Term, depth : Int32) -> Thm raise {
    if depth >= DEPTH_STACK_CUTOFF {
      return walk_depth_qconv_avoid(TopDepth, conv, t, avoid)
    }
    let mut cur = t
    let mut acc : Thm? = None
    for ;; {
      try {
        let th1 = repeatqc(conv, cur)
        acc = match acc {
          None => Some(th1)
          Some(prev) => Some(@kernel.trans(prev, th1))
        }
        cur = @kernel.rand(@kernel.concl(th1))
      } catch {
        Failure(_) => ()
        e => raise e
      }
      let th2 = sub_qconv_avoid(avoid, s => go(s, depth + 1), cur) catch {
        Failure(_) as err =>
          match acc {
            Some(th) => break th
            None => raise err
          }
        e => raise e
      }
      let next_acc = match acc {
        None => th2
        Some(prev) => @kernel.trans(prev, th2)
      }
      let rhs2 = @kernel.rand(@kernel.concl(th2))
      try {
        let th3 = conv(rhs2)
        acc = Some(@kernel.trans(next_acc, th3))
        cur = @kernel.rand(@kernel.concl(th3))
      } catch {
        Failure(_) => break next_acc
        e => raise e
      }
    }
  }
  go(tm, 0)
}

///|
fn top_depth_qconv(conv : Conv, tm : Term) -> Thm raise {
  top_depth_qconv_avoid(empty_avoid, conv, tm)
}

///|
fn top_sweep_qconv(conv : Conv, tm : Term) -> Thm raise {
  fn go(t : Term, depth : Int32) -> Thm raise {
    if depth >= DEPTH_STACK_CUTOFF {
      return walk_depth_qconv(TopSweep, conv, t)
    }
    try {
      let th1 = repeatqc(conv, t)
      try {
        let th2 = sub_qconv(
          s => go(s, depth + 1),
          @kernel.rand(@kernel.concl(th1)),
        )
        @kernel.trans(th1, th2)
      } catch {
        Failure(_) => th1
        e => raise e
      }
    } catch {
      Failure(_) => sub_qconv(s => go(s, depth + 1), t)
      e => raise e
    }
  }
  go(tm, 0)
}

///|
/// `ONCE_DEPTH_CONV`
pub fn once_depth_conv(c : Conv) -> Conv {
  try_conv(t => once_depth_qconv(c, t))
}

///|
/// `ONCE_DEPTH_CONV` pre-renaming bound variables in `avoid` before descending.
pub fn once_depth_conv_avoid(avoid : Map[Term, Unit], c : Conv) -> Conv {
  if avoid.is_empty() {
    once_depth_conv(c)
  } else {
    try_conv(t => once_depth_qconv_avoid(avoid, c, t))
  }
}

///|
/// `DEPTH_CONV`
pub fn depth_conv(c : Conv) -> Conv {
  try_conv(t => depth_qconv(c, t))
}

///|
/// `REDEPTH_CONV`
pub fn redepth_conv(c : Conv) -> Conv {
  try_conv(t => redepth_qconv(c, t))
}

///|
/// `TOP_DEPTH_CONV`
pub fn top_depth_conv(c : Conv) -> Conv {
  try_conv(t => top_depth_qconv(c, t))
}

///|
/// `TOP_DEPTH_CONV` pre-renaming bound variables in `avoid` before descending.
pub fn top_depth_conv_avoid(avoid : Map[Term, Unit], c : Conv) -> Conv {
  if avoid.is_empty() {
    top_depth_conv(c)
  } else {
    try_conv(t => top_depth_qconv_avoid(avoid, c, t))
  }
}

///|
/// `TOP_SWEEP_CONV`
pub fn top_sweep_conv(c : Conv) -> Conv {
  try_conv(t => top_sweep_qconv(c, t))
}

///|
priv enum BinopFrame {
  BinopLeft(Term, Term) // (op1, r)
  BinopRight(Term, Thm) // (op1, lth)
}

///|
fn walk_depth_binop_conv(op : Term, conv : Conv, root : Term) -> Thm raise {
  let stack : Array[BinopFrame] = []
  let mut cur = root
  for ;; {
    let mut val = match cur {
      Comb(Comb(op1, _), _) if op1 == op => {
        let (l, r) = @basics.dest_binop(op, cur)
        stack.push(BinopLeft(op1, r))
        cur = l
        continue
      }
      _ => conv(cur)
    }
    for ;; {
      match stack.pop() {
        None => return val
        Some(BinopLeft(op1, r)) => {
          stack.push(BinopRight(op1, val))
          cur = r
          break
        }
        Some(BinopRight(op1, lth)) =>
          val = @kernel.mk_comb_rule(ap_term(op1, lth), val)
      }
    }
  }
}

///|
/// `DEPTH_BINOP_CONV`: apply at the leaves of an `op`-tree (failures at
/// leaves cause failure).
pub fn depth_binop_conv(op : Term, conv : Conv) -> Conv {
  fn go(tm : Term, depth : Int32) -> Thm raise {
    if depth >= DEPTH_STACK_CUTOFF {
      return walk_depth_binop_conv(op, conv, tm)
    }
    match tm {
      Comb(Comb(op1, _), _) if op1 == op => {
        let (l, r) = @basics.dest_binop(op, tm)
        let lth = go(l, depth + 1)
        let rth = go(r, depth + 1)
        @kernel.mk_comb_rule(ap_term(op1, lth), rth)
      }
      _ => conv(tm)
    }
  }

  tm => go(tm, 0)
}

///|
priv enum PathFrame {
  PathRator(Term)
  PathRand(Term)
  PathAbs(Term, Term)
}

///|
fn run_path_conv(
  steps : Bytes,
  start : Int32,
  cnv : Conv,
  tm : Term,
) -> Thm raise {
  let n = steps.length()
  let frames : Array[PathFrame] = Array(capacity=n - start)
  let mut cur = tm
  for i in start..<n {
    match steps[i] {
      b'l' =>
        match cur {
          Comb(l, r) => {
            frames.push(PathRator(r))
            cur = l
          }
          _ => raise Failure("RATOR_CONV: Not a combination")
        }
      b'r' =>
        match cur {
          Comb(l, r) => {
            frames.push(PathRand(l))
            cur = r
          }
          _ => raise Failure("RAND_CONV: Not a combination")
        }
      _ => {
        let (v, bod) = @kernel.dest_abs(cur)
        frames.push(PathAbs(v, bod))
        cur = bod
      }
    }
  }
  let mut th = cnv(cur)
  for i = frames.length() - 1; i >= 0; i = i - 1 {
    th = match frames[i] {
      PathRator(r) => ap_thm(th, r)
      PathRand(l) => @kernel.mk_comb_rule(@kernel.refl(l), th)
      PathAbs(v, bod) =>
        @kernel.abs_rule(v, th) catch {
          Failure(_) => {
            let gv = @basics.genvar(@kernel.type_of(v))
            let gbod = @kernel.vsubst(@list.singleton((gv, v)), bod)
            let gth = @kernel.abs_rule(
              gv,
              run_path_conv(steps, start + i + 1, cnv, gbod),
            )
            let gtm = @kernel.concl(gth)
            let (l, r) = @kernel.dest_eq(gtm)
            let v1 = @kernel.variant(@kernel.frees(gtm), v)
            let l1 = @basics.alpha(v1, l)
            let r1 = @basics.alpha(v1, r)
            @kernel.eq_mp(alpha_rule(gtm, @basics.mk_eq(l1, r1)), gth)
          }
          e => raise e
        }
    }
  }
  th
}

///|
/// `PATH_CONV`: follow a path (`l` = rator, `r` = rand, otherwise body).
pub fn path_conv(s : String, cnv : Conv) -> Conv {
  // As upstream's `explode`, one step per byte of the path.
  let steps = @utf8.encode(s)
  match steps.length() {
    0 => cnv
    1 =>
      match steps[0] {
        b'l' => rator_conv(cnv)
        b'r' => rand_conv(cnv)
        _ => abs_conv(cnv)
      }
    _ => tm => run_path_conv(steps, 0, cnv, tm)
  }
}

///|
priv enum PatPlan {
  PatApply
  PatId
  PatComb(PatPlan, PatPlan)
  PatAbs(PatPlan)
}

///|
priv enum PatBuildFrame {
  BuildRand(Term) // waiting for rand plan; holds rator
  BuildRator(PatPlan) // waiting for rator plan; holds rand plan
  BuildAbs
}

///|
fn build_pat_plan(xs : List[Term], root : Term) -> PatPlan raise {
  let stack : Array[PatBuildFrame] = []
  let mut cur = root
  for ;; {
    let mut plan : PatPlan = if xs.contains(cur) {
      PatApply
    } else if !xs.any(x => @basics.free_in(x, cur)) {
      PatId
    } else if @kernel.is_comb(cur) {
      // Evaluate rand before rator to match OCaml's argument evaluation order.
      stack.push(BuildRand(@kernel.rator(cur)))
      cur = @kernel.rand(cur)
      continue
    } else {
      stack.push(BuildAbs)
      cur = @basics.body(cur)
      continue
    }
    for ;; {
      match stack.pop() {
        None => return plan
        Some(BuildRand(l)) => {
          stack.push(BuildRator(plan))
          cur = l
          break
        }
        Some(BuildRator(rplan)) => plan = PatComb(plan, rplan)
        Some(BuildAbs) => plan = PatAbs(plan)
      }
    }
  }
}

///|
priv enum PatExecFrame {
  ExecCombR(PatPlan, Term) // waiting for right; holds (lplan, l)
  ExecCombL(Thm) // waiting for left; holds rth
  ExecAbs(PatPlan, Term, Term) // (body_plan, v, bod)
}

///|
fn run_pat_plan(root_plan : PatPlan, conv : Conv, root_tm : Term) -> Thm raise {
  let stack : Array[PatExecFrame] = []
  let mut cur_plan = root_plan
  let mut cur_tm = root_tm
  for ;; {
    let mut val = match cur_plan {
      PatApply => conv(cur_tm)
      PatId => @kernel.refl(cur_tm)
      PatComb(lplan, rplan) =>
        match cur_tm {
          Comb(l, r) => {
            // Evaluate right before left to match `comb2_conv`.
            stack.push(ExecCombR(lplan, l))
            cur_plan = rplan
            cur_tm = r
            continue
          }
          _ => raise Failure("COMB2_CONV: Not a combination")
        }
      PatAbs(bplan) => {
        let (v, bod) = @kernel.dest_abs(cur_tm)
        stack.push(ExecAbs(bplan, v, bod))
        cur_plan = bplan
        cur_tm = bod
        continue
      }
    }
    for ;; {
      match stack.pop() {
        None => return val
        Some(ExecCombR(lplan, l)) => {
          stack.push(ExecCombL(val))
          cur_plan = lplan
          cur_tm = l
          break
        }
        Some(ExecCombL(rth)) => val = @kernel.mk_comb_rule(val, rth)
        Some(ExecAbs(bplan, v, bod)) =>
          val = @kernel.abs_rule(v, val) catch {
            Failure(_) => {
              let gv = @basics.genvar(@kernel.type_of(v))
              let gbod = @kernel.vsubst(@list.singleton((gv, v)), bod)
              let gth = @kernel.abs_rule(gv, run_pat_plan(bplan, conv, gbod))
              let gtm = @kernel.concl(gth)
              let (l, r) = @kernel.dest_eq(gtm)
              let v1 = @kernel.variant(@kernel.frees(gtm), v)
              let l1 = @basics.alpha(v1, l)
              let r1 = @basics.alpha(v1, r)
              @kernel.eq_mp(alpha_rule(gtm, @basics.mk_eq(l1, r1)), gth)
            }
            e => raise e
          }
      }
    }
  }
}

///|
/// `PAT_CONV`: apply `conv` where the pattern's bound variables occur.
pub fn pat_conv(pat : Term, conv : Conv) -> Conv raise {
  let (xs, pbod) = @basics.strip_abs(pat)
  let plan = build_pat_plan(xs, pbod)
  tm => run_pat_plan(plan, conv, tm)
}

///|
/// `SYM_CONV`: `|- (l = r) = (r = l)`.
pub fn sym_conv(tm : Term) -> Thm raise {
  let result = try {
    let th1 = sym(@kernel.assume_rule(tm))
    let tm1 = @kernel.concl(th1)
    let th2 = sym(@kernel.assume_rule(tm1))
    @kernel.deduct_antisym_rule(th2, th1)
  } catch {
    Failure(_) => raise Failure("SYM_CONV")
    e => raise e
  }
  result
}

///|
/// `CONV_RULE`: apply a conversion to the conclusion of a theorem.
pub fn conv_rule(conv : Conv, th : Thm) -> Thm raise {
  @kernel.eq_mp(conv(@kernel.concl(th)), th)
}

///|
/// `SUBS_CONV`: substitute using the equations `ths`.
pub fn subs_conv(ths : List[Thm]) -> Conv {
  tm => {
    let result = try {
      if ths.is_empty() {
        @kernel.refl(tm)
      } else {
        let lefts = ths.map(th => lhand(@kernel.concl(th)))
        let gvs = lefts.map(l => @basics.genvar(@kernel.type_of(l)))
        let pat = @basics.subst(@lib.zip(gvs, lefts), tm)
        let abs = @basics.list_mk_abs(gvs, pat)
        let th = ths.fold(init=@kernel.refl(abs), (x, y) => {
          conv_rule(
            thenc(rand_conv(beta_conv), land_conv(beta_conv)),
            @kernel.mk_comb_rule(x, y),
          )
        })
        if @kernel.rand(@kernel.concl(th)) == tm {
          @kernel.refl(tm)
        } else {
          th
        }
      }
    } catch {
      Failure(_) => raise Failure("SUBS_CONV")
      e => raise e
    }
    result
  }
}

///|
/// `BETA_RULE`
pub fn beta_rule(th : Thm) -> Thm raise {
  conv_rule(redepth_conv(beta_conv), th)
}

///|
/// `GSYM`: reverse the (top-level) equations in a theorem.
pub fn gsym(th : Thm) -> Thm raise {
  conv_rule(once_depth_conv(sym_conv), th)
}

///|
/// `SUBS`
pub fn subs(ths : List[Thm], th : Thm) -> Thm raise {
  conv_rule(subs_conv(ths), th)
}

///|
/// A closure stored in a net: OCaml's `compare` raises on closures unless
/// they are physically equal.
priv struct CachedConv {
  f : Conv
}

///|
impl @nets.NetCompare for CachedConv with fn net_compare(self, other) {
  if physical_equal(self.f, other.f) {
    Some(0)
  } else {
    None
  }
}

///|
/// `CACHE_CONV`: remember the results of a conversion (modulo alpha).
pub fn cache_conv(conv : Conv) -> Conv {
  let net : Ref[@nets.Net[CachedConv]] = Ref::{ val: @nets.empty_net(), }
  let alpha_hack = (th : Thm) => {
    let tm1 = lhand(@kernel.concl(th))
    let f : Conv = tm => {
      if tm1 == tm {
        th
      } else {
        @kernel.trans(alpha_rule(tm, tm1), th)
      }
    }
    f
  }
  tm => {
    let cached = Some(
      @lib.tryfind((c : CachedConv) => (c.f)(tm), @nets.lookup(tm, net.val)),
    ) catch {
      Failure(_) => None
      e => raise e
    }
    match cached {
      Some(th) => th
      None => {
        let th = conv(tm)
        net.val = @nets.enter(
          Default::default(),
          tm,
          { f: alpha_hack(th), },
          net.val,
        )
        th
      }
    }
  }
}

///|
/// `PRINT_TERM_CONV`: print the term and return `|- t = t`.
pub fn print_term_conv(t : Term) -> Thm raise {
  @printer.pp_print_qterm(@pp.std_formatter, t)
  // `Format.printf "%a\n"` prints the newline as literal text.
  @pp.std_formatter.print_string("\n")
  all_conv(t)
}
