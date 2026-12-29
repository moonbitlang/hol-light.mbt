// Exact-relevance tiered hypothesis selection for ASM_ARITH_TAC and ASM_INT_ARITH_TAC.
//
// Upstream HOL Light discharges every non-forall assumption into one giant
// implication before calling ARITH_RULE / INT_ARITH. Even though
// gen_real_arith_v1's `overall` drops all non-(real_eq|real_ge|real_gt)
// literals before linear solving, irrelevant assumptions (separation logic
// predicates, list/word equalities, unrelated disjunctions/CONDs) still get
// pushed through num_reduce_conv, conds_elim_conv, num_multiply_conv,
// nnf_conv, INT_POS, and weak_dnf_conv, causing exponential blowup.
//
// Here we:
// 1. Lazily decompose top-level conjunctions in non-forall assumptions
//    (materializing CONJUNCT1/CONJUNCT2 only for kept conjuncts).
// 2. Permanently drop conjuncts that are provably unable to contribute to
//    ARITH_RULE / INT_ARITH (so failing TRY ASM_ARITH_TAC calls stay fast).
// 3. Solve in tiers over the relevant conjuncts:
//      Tier 1: branch-free atomic arithmetic connected to the goal
//      Tier 2: all relevant conjuncts connected to the goal
//      Tier 3: all branch-free atomic arithmetic (for unrelated contradictions)
//      Tier 4: all relevant conjuncts
//    skipping any tier that is identical to or a subset of an already-tried set.

///|
priv enum ArithDomain {
  NumDom
  IntDom
}

///|
priv struct ConjNode {
  term : @kernel.Term
  parent : ConjNode?
  is_left : Bool
  mut thm : @kernel.Thm?
}

///|
fn ConjNode::prove(self : ConjNode) -> @kernel.Thm raise {
  match self.thm {
    Some(th) => th
    None => {
      let th = match self.parent {
        None => raise Failure("ConjNode::prove: missing root theorem")
        Some(p) => {
          let pth = p.prove()
          if self.is_left {
            @bool.conjunct1(pth)
          } else {
            @bool.conjunct2(pth)
          }
        }
      }
      self.thm = Some(th)
      th
    }
  }
}

///|
fn collect_conj_nodes(
  node : ConjNode,
  seen : Map[@kernel.Term, Unit],
  out : Array[ConjNode],
) -> Unit {
  match node.term {
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), l), r) => {
      collect_conj_nodes(
        { term: l, parent: Some(node), is_left: true, thm: None, },
        seen,
        out,
      )
      collect_conj_nodes(
        { term: r, parent: Some(node), is_left: false, thm: None, },
        seen,
        out,
      )
    }
    @kernel.Term::Const("T", _) => ()
    t =>
      if !seen.contains(t) {
        seen[t] = ()
        out.push(node)
      }
  }
}

///|
fn arith_is_applied_abs(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Abs(_, _), _) => true
    @kernel.Term::Comb(f, _) => arith_is_applied_abs(f)
    _ => false
  }
}

///|
fn arith_has_cond(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("COND", _), _) => true
    @kernel.Term::Comb(s, t) => arith_has_cond(s) || arith_has_cond(t)
    @kernel.Term::Abs(_, t) => arith_has_cond(t)
    _ => false
  }
}

///|
fn arith_has_branching_op(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Abs(_, _), _) => true
    @kernel.Term::Const(
      "COND"
      | "DIV"
      | "MOD"
      | "div"
      | "rem"
      | "MAX"
      | "MIN"
      | "int_max"
      | "int_min"
      | "int_abs"
      | "real_max"
      | "real_min"
      | "real_abs",
      _,
    ) => true
    @kernel.Term::Comb(s, t) =>
      arith_has_branching_op(s) || arith_has_branching_op(t)
    @kernel.Term::Abs(_, t) => arith_has_branching_op(t)
    _ => false
  }
}

///|
fn is_num_ty(ty : @kernel.HolType) -> Bool {
  match ty {
    @kernel.HolType::Tyapp("num", Empty) => true
    _ => false
  }
}

///|
fn is_int_ty(ty : @kernel.HolType) -> Bool {
  match ty {
    @kernel.HolType::Tyapp("int", Empty) => true
    _ => false
  }
}

///|
fn is_real_ty(ty : @kernel.HolType) -> Bool {
  match ty {
    @kernel.HolType::Tyapp("real", Empty) => true
    _ => false
  }
}

///|
fn is_arith_eq_ty(domain : ArithDomain, ty : @kernel.HolType) -> Bool {
  match domain {
    NumDom => is_num_ty(ty) || is_int_ty(ty) || is_real_ty(ty)
    IntDom => is_int_ty(ty) || is_real_ty(ty)
  }
}

///|
fn is_arith_ineq(domain : ArithDomain, tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const(name, _), _), _) =>
      match name {
        "<" | "<=" | ">" | ">=" => domain is NumDom
        "int_lt" | "int_le" | "int_gt" | "int_ge" => true
        "real_lt" | "real_le" | "real_gt" | "real_ge" => true
        _ => false
      }
    _ => false
  }
}

///|
fn is_arith_atom(domain : ArithDomain, tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp("fun", More(ty, tail=_)),
        ),
        _,
      ),
      _,
    ) => is_arith_eq_ty(domain, ty)
    @kernel.Term::Comb(@kernel.Term::Const("EVEN" | "ODD", _), _) =>
      domain is NumDom
    _ => is_arith_ineq(domain, tm)
  }
}

///|
fn is_branch_free_atomic(domain : ArithDomain, tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("~", _), inner) =>
      is_arith_ineq(domain, inner) && !arith_has_branching_op(inner)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp("fun", More(ty, tail=_)),
        ),
        l,
      ),
      r,
    ) =>
      is_arith_eq_ty(domain, ty) &&
      !arith_has_branching_op(l) &&
      !arith_has_branching_op(r)
    _ => is_arith_ineq(domain, tm) && !arith_has_branching_op(tm)
  }
}

///|
/// True if `tm` can directly contribute to ARITH_RULE / INT_ARITH without
/// relying on COND-guard sharing with another formula.
/// Walks only the propositional skeleton (and applied lambdas), never
/// descending into uninterpreted predicates like `star(...)`.
fn has_arith_content(domain : ArithDomain, tm : @kernel.Term) -> Bool {
  if arith_is_applied_abs(tm) {
    return true
  }
  match tm {
    @kernel.Term::Const("F", _) => true
    @kernel.Term::Comb(@kernel.Term::Const("~", _), @kernel.Term::Const("T", _)) =>
      true
    @kernel.Term::Comb(@kernel.Term::Const("~", _), inner) =>
      has_arith_content(domain, inner)
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("/\\" | "\\/" | "==>", _), l),
      r,
    ) => has_arith_content(domain, l) || has_arith_content(domain, r)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp(
            "fun",
            More(@kernel.HolType::Tyapp("bool", Empty), tail=_),
          ),
        ),
        l,
      ),
      r,
    ) => has_arith_content(domain, l) || has_arith_content(domain, r)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("COND", _), c),
        t,
      ),
      e,
    ) =>
      has_arith_content(domain, c) ||
      has_arith_content(domain, t) ||
      has_arith_content(domain, e)
    @kernel.Term::Comb(
      @kernel.Term::Const("forall" | "?" | "?!", _),
      @kernel.Term::Abs(_, body),
    ) => has_arith_content(domain, body)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp("fun", More(ty, tail=_)),
        ),
        l,
      ),
      r,
    ) =>
      if is_arith_eq_ty(domain, ty) {
        true
      } else {
        // Under COND elimination, basic_net() includes REFL_CLAUSE (`x = x <=> T`),
        // so e.g. `~((if k = 0 then a else b) = a)` or `~(x = x)` can interact
        // with arithmetic. Plain non-arithmetic equalities without COND cannot.
        l == r || arith_has_cond(l) || arith_has_cond(r)
      }
    _ => is_arith_atom(domain, tm)
  }
}

///|
/// True if `w` is an uninterpreted non-arithmetic goal atom (e.g. `star(...)`)
/// that `overall` always drops, so `ARITH_RULE` can only prove `w` via `F`.
fn is_opaque_non_arith_goal(domain : ArithDomain, w : @kernel.Term) -> Bool {
  if arith_is_applied_abs(w) {
    return false
  }
  match w {
    @kernel.Term::Const("T" | "F", _) => false
    @kernel.Term::Comb(@kernel.Term::Const("~", _), _) => false
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("/\\" | "\\/" | "==>" | "=", _), _),
      _,
    ) => false
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("COND", _), _),
        _,
      ),
      _,
    ) => false
    @kernel.Term::Comb(
      @kernel.Term::Const("forall" | "?" | "?!", _),
      @kernel.Term::Abs(_, _),
    ) => false
    _ => !is_arith_atom(domain, w)
  }
}

///|
fn collect_cond_guards(
  tm : @kernel.Term,
  guards : Map[@kernel.Term, Unit],
) -> Unit {
  match tm {
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("COND", _), p),
        t,
      ),
      e,
    ) => {
      guards[p] = ()
      collect_cond_guards(p, guards)
      collect_cond_guards(t, guards)
      collect_cond_guards(e, guards)
    }
    @kernel.Term::Comb(s, t) => {
      collect_cond_guards(s, guards)
      collect_cond_guards(t, guards)
    }
    @kernel.Term::Abs(_, body) => collect_cond_guards(body, guards)
    _ => ()
  }
}

///|
fn mentions_any_guard(
  tm : @kernel.Term,
  guards : Map[@kernel.Term, Unit],
) -> Bool {
  if guards.contains(tm) {
    return true
  }
  match tm {
    @kernel.Term::Comb(s, t) =>
      mentions_any_guard(s, guards) || mentions_any_guard(t, guards)
    @kernel.Term::Abs(_, body) => mentions_any_guard(body, guards)
    _ => false
  }
}

///|
fn is_numeral_fast(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Const("_0", _) => true
    @kernel.Term::Comb(@kernel.Term::Const("NUMERAL", _), _) => true
    _ => false
  }
}

///|
fn has_any_bv(bvs : @list.List[@kernel.Term], tm : @kernel.Term) -> Bool {
  match bvs {
    Empty => false
    _ => bvs.any(v => @basics.free_in(v, tm))
  }
}

///|
fn collect_expr_leaves(
  domain : ArithDomain,
  e : @kernel.Term,
  bvs : @list.List[@kernel.Term],
  out : Map[@kernel.Term, Unit],
) -> Unit {
  if is_numeral_fast(e) {
    return
  }
  match e {
    @kernel.Term::Comb(@kernel.Term::Const("int_of_num" | "real_of_num", _), n) =>
      if !is_numeral_fast(n) {
        collect_expr_leaves(domain, n, bvs, out)
      }
    @kernel.Term::Comb(
      @kernel.Term::Const(
        "SUC"
        | "PRE"
        | "int_neg"
        | "int_abs"
        | "real_of_int"
        | "num_of_int"
        | "real_neg"
        | "real_abs"
        | "real_inv",
        _,
      ),
      x,
    ) => collect_expr_leaves(domain, x, bvs, out)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "+"
          | "-"
          | "*"
          | "DIV"
          | "MOD"
          | "MAX"
          | "MIN"
          | "EXP"
          | "int_add"
          | "int_sub"
          | "int_mul"
          | "int_max"
          | "int_min"
          | "int_pow"
          | "div"
          | "rem"
          | "real_add"
          | "real_sub"
          | "real_mul"
          | "real_div"
          | "real_max"
          | "real_min"
          | "real_pow",
          _,
        ),
        l,
      ),
      r,
    ) => {
      collect_expr_leaves(domain, l, bvs, out)
      collect_expr_leaves(domain, r, bvs, out)
    }
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("COND", _), c),
        t,
      ),
      el,
    ) => {
      collect_formula_leaves(domain, c, bvs, out)
      collect_expr_leaves(domain, t, bvs, out)
      collect_expr_leaves(domain, el, bvs, out)
    }
    _ => if !has_any_bv(bvs, e) { out[e] = () }
  }
}

///|
fn collect_formula_leaves(
  domain : ArithDomain,
  tm : @kernel.Term,
  bvs : @list.List[@kernel.Term],
  out : Map[@kernel.Term, Unit],
) -> Unit {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("~", _), inner) =>
      collect_formula_leaves(domain, inner, bvs, out)
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("/\\" | "\\/" | "==>", _), l),
      r,
    ) => {
      collect_formula_leaves(domain, l, bvs, out)
      collect_formula_leaves(domain, r, bvs, out)
    }
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp(
            "fun",
            More(@kernel.HolType::Tyapp("bool", Empty), tail=_),
          ),
        ),
        l,
      ),
      r,
    ) => {
      collect_formula_leaves(domain, l, bvs, out)
      collect_formula_leaves(domain, r, bvs, out)
    }
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("COND", _), c),
        t,
      ),
      e,
    ) => {
      collect_formula_leaves(domain, c, bvs, out)
      collect_formula_leaves(domain, t, bvs, out)
      collect_formula_leaves(domain, e, bvs, out)
    }
    @kernel.Term::Comb(
      @kernel.Term::Const("forall" | "?" | "?!", _),
      @kernel.Term::Abs(x, body),
    ) => collect_formula_leaves(domain, body, bvs.prepend(x), out)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp("fun", More(ty, tail=_)),
        ),
        l,
      ),
      r,
    ) =>
      if is_arith_eq_ty(domain, ty) {
        collect_expr_leaves(domain, l, bvs, out)
        collect_expr_leaves(domain, r, bvs, out)
      } else {
        collect_expr_leaves(domain, l, bvs, out)
        collect_expr_leaves(domain, r, bvs, out)
      }
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const(name, _), l), r) =>
      if (
          domain is NumDom &&
          (name == "<" || name == "<=" || name == ">" || name == ">=")
        ) ||
        name == "int_lt" ||
        name == "int_le" ||
        name == "int_gt" ||
        name == "int_ge" ||
        name == "real_lt" ||
        name == "real_le" ||
        name == "real_gt" ||
        name == "real_ge" {
        collect_expr_leaves(domain, l, bvs, out)
        collect_expr_leaves(domain, r, bvs, out)
      }
    @kernel.Term::Comb(@kernel.Term::Const("EVEN" | "ODD", _), x) =>
      if domain is NumDom {
        collect_expr_leaves(domain, x, bvs, out)
      }
    _ => ()
  }
}

///|
fn connected_indices(
  domain : ArithDomain,
  goal_leaves : Map[@kernel.Term, Unit],
  goal_guards : Map[@kernel.Term, Unit],
  pool : Array[ConjNode],
  allowed : Array[Bool],
) -> Array[Int32] {
  let n = pool.length()
  let node_leaves : Array[Array[@kernel.Term]] = Array::makei(n, _ => [])
  let leaf_to_nodes : Map[@kernel.Term, Array[Int32]] = Map([])
  for i = 0; i < n; i = i + 1 {
    if !allowed[i] {
      continue
    }
    let lset : Map[@kernel.Term, Unit] = Map([])
    collect_formula_leaves(domain, pool[i].term, @list.List([]), lset)
    let arr : Array[@kernel.Term] = []
    for k, _ in lset {
      arr.push(k)
      match leaf_to_nodes.get(k) {
        Some(list) => list.push(i)
        None => leaf_to_nodes[k] = [i]
      }
    }
    node_leaves[i] = arr
  }
  let selected : Array[Bool] = Array::make(n, false)
  let visited_leaves : Map[@kernel.Term, Unit] = Map([])
  let leaf_queue : Array[@kernel.Term] = []
  let active_guards : Map[@kernel.Term, Unit] = Map([])
  for g, _ in goal_guards {
    active_guards[g] = ()
  }
  let enqueue_leaf = (t : @kernel.Term) => {
    if !visited_leaves.contains(t) {
      visited_leaves[t] = ()
      leaf_queue.push(t)
    }
  }
  for k, _ in goal_leaves {
    enqueue_leaf(k)
  }
  let select_node = (idx : Int32) => {
    if !selected[idx] {
      selected[idx] = true
      for l in node_leaves[idx] {
        enqueue_leaf(l)
      }
      collect_cond_guards(pool[idx].term, active_guards)
    }
  }
  // Include ground arithmetic hypotheses (0 leaves, e.g. `2 <= 1`) when allowed
  for i = 0; i < n; i = i + 1 {
    if allowed[i] &&
      node_leaves[i].is_empty() &&
      has_arith_content(domain, pool[i].term) {
      select_node(i)
    }
  }
  let mut head = 0
  let mut progress = true
  while progress {
    progress = false
    while head < leaf_queue.length() {
      let leaf = leaf_queue[head]
      head = head + 1
      match leaf_to_nodes.get(leaf) {
        Some(idxs) =>
          for idx in idxs {
            if !selected[idx] {
              select_node(idx)
              progress = true
            }
          }
        None => ()
      }
    }
    if !active_guards.is_empty() {
      for i = 0; i < n; i = i + 1 {
        if allowed[i] &&
          !selected[i] &&
          mentions_any_guard(pool[i].term, active_guards) {
          select_node(i)
          progress = true
        }
      }
    }
  }
  let res : Array[Int32] = []
  for i = 0; i < n; i = i + 1 {
    if selected[i] {
      res.push(i)
    }
  }
  res
}

///|
fn expr_mentions_leaf(
  e : @kernel.Term,
  leaves : Map[@kernel.Term, Unit],
) -> Bool {
  if leaves.contains(e) {
    return true
  }
  match e {
    @kernel.Term::Comb(s, t) =>
      expr_mentions_leaf(s, leaves) || expr_mentions_leaf(t, leaves)
    @kernel.Term::Abs(_, b) => expr_mentions_leaf(b, leaves)
    _ => false
  }
}

///|
fn term_has_relevant_num_elim(
  tm : @kernel.Term,
  leaves : Map[@kernel.Term, Unit],
) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("PRE", _), a) =>
      leaves.is_empty() || expr_mentions_leaf(a, leaves)
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("-" | "DIV" | "MOD", _), a),
      b,
    ) =>
      leaves.is_empty() ||
      expr_mentions_leaf(a, leaves) ||
      expr_mentions_leaf(b, leaves) ||
      term_has_relevant_num_elim(a, leaves) ||
      term_has_relevant_num_elim(b, leaves)
    @kernel.Term::Comb(s, t) =>
      term_has_relevant_num_elim(s, leaves) ||
      term_has_relevant_num_elim(t, leaves)
    @kernel.Term::Abs(_, b) => term_has_relevant_num_elim(b, leaves)
    _ => false
  }
}

///|
fn run_rule_thm(
  rule : (@kernel.Term) -> @kernel.Thm raise,
  pool : Array[ConjNode],
  indices : Array[Int32],
  goal_w : @kernel.Term,
) -> @kernel.Thm raise {
  let mut tm = goal_w
  for idx in indices {
    tm = @bool.mk_imp(pool[idx].term, tm)
  }
  let mut th = rule(tm)
  let mut i = indices.length() - 1
  while i >= 0 {
    th = @bool.mp(th, pool[indices[i]].prove())
    i = i - 1
  }
  th
}

///|
fn solve_single_goal(
  domain : ArithDomain,
  rule : (@kernel.Term) -> @kernel.Thm raise,
  all_nodes : Array[ConjNode],
  is_rel : Array[Bool],
  pool : Array[ConjNode],
  is_bf : Array[Bool],
  bf_all : Array[Int32],
  all_idx : Array[Int32],
  contr_cache : Ref[@kernel.Thm?],
  w : @kernel.Term,
) -> @kernel.Thm raise {
  let true_tm = @kernel.mk_const("T", @list.List([]))
  let false_tm = @kernel.mk_const("F", @list.List([]))
  if w == true_tm {
    return @bool.thm("TRUTH")
  }
  for node in all_nodes {
    if node.term == w {
      return node.prove()
    }
  }
  let n_all = all_nodes.length()
  let n = pool.length()
  let opaque_goal = is_opaque_non_arith_goal(domain, w)
  if opaque_goal {
    match contr_cache.val {
      Some(th_f) => return @bool.contr(w, th_f)
      None => ()
    }
  }
  let target_w = if opaque_goal { false_tm } else { w }
  let finish = (th : @kernel.Thm) => {
    if opaque_goal {
      contr_cache.val = Some(th)
      @bool.contr(w, th)
    } else {
      th
    }
  }
  // Tiered execution:
  //   Tier 1: connected branch-free atomic (when goal has numeric leaves)
  //   Tier 2: connected relevant (when goal has numeric leaves or COND guards)
  //   Tier 3: all branch-free atomic
  //   Tier 4: all relevant
  let mut last_err : Error? = None
  let goal_leaves : Map[@kernel.Term, Unit] = Map([])
  let goal_guards : Map[@kernel.Term, Unit] = Map([])
  if !opaque_goal {
    collect_formula_leaves(domain, w, @list.List([]), goal_leaves)
    collect_cond_guards(w, goal_guards)
  }
  let has_seed = !opaque_goal &&
    (!goal_leaves.is_empty() || !goal_guards.is_empty())
  let mut tried_t1 = false
  let mut t1_len = -1
  let mut tried_t2 = false
  let mut t2_set : Array[Bool] = []
  let mut t2_len = -1
  let mut tried_t3 = false
  let mut t3_len = -1
  if has_seed {
    let t1 = connected_indices(domain, goal_leaves, goal_guards, pool, is_bf)
    try {
      return finish(run_rule_thm(rule, pool, t1, target_w))
    } catch {
      Failure(_) as e => {
        last_err = Some(e)
        tried_t1 = true
        t1_len = t1.length()
      }
      e => raise e
    }
    let all_allowed = Array::make(n, true)
    let t2 = connected_indices(
      domain, goal_leaves, goal_guards, pool, all_allowed,
    )
    if t2.length() > t1_len {
      try {
        return finish(run_rule_thm(rule, pool, t2, target_w))
      } catch {
        Failure(_) as e => {
          last_err = Some(e)
          tried_t2 = true
          t2_len = t2.length()
          t2_set = Array::make(n, false)
          for idx in t2 {
            t2_set[idx] = true
          }
        }
        e => raise e
      }
    }
  }
  // Tier 3: all branch-free atomic (skip if already covered by Tier 1 or Tier 2).
  let t3_needed = if tried_t1 && bf_all.length() == t1_len {
    false
  } else if tried_t2 {
    let mut has_new = false
    for idx in bf_all {
      if !t2_set[idx] {
        has_new = true
        break
      }
    }
    has_new
  } else {
    !(opaque_goal && bf_all.is_empty())
  }
  if t3_needed {
    try {
      return finish(run_rule_thm(rule, pool, bf_all, target_w))
    } catch {
      Failure(_) as e => {
        last_err = Some(e)
        tried_t3 = true
        t3_len = bf_all.length()
      }
      e => raise e
    }
  }
  // Tier 4: all relevant (skip if already tried identically in Tier 1, 2, or 3).
  let t4_needed = !(opaque_goal && n == 0) &&
    !(tried_t1 && t1_len == n) &&
    !(tried_t2 && t2_len == n) &&
    !(tried_t3 && t3_len == n)
  if t4_needed {
    try {
      return finish(run_rule_thm(rule, pool, all_idx, target_w))
    } catch {
      Failure(_) as e => last_err = Some(e)
      e => raise e
    }
  }
  // Tier 5 (NumDom compatibility fallback): upstream ASM_ARITH_TAC can extract
  // integer case splits via PRE/SUB/DIV/MOD elimination even from dropped
  // non-arithmetic assumptions (e.g. `r - 1` inside an uninterpreted predicate).
  if domain is NumDom && n < n_all {
    let extra : Array[Int32] = []
    for i = 0; i < n_all; i = i + 1 {
      if is_rel[i] || term_has_relevant_num_elim(all_nodes[i].term, goal_leaves) {
        extra.push(i)
      }
    }
    if extra.length() > n {
      try {
        return finish(run_rule_thm(rule, all_nodes, extra, target_w))
      } catch {
        Failure(_) as e => last_err = Some(e)
        e => raise e
      }
    }
  }
  // Tier 6 (exact upstream compatibility fallback): if all fast tiers failed
  // and either `opaque_goal` replaced `w` with `F` or some non-forall
  // assumptions were dropped, retry with `w` and all non-forall assumptions
  // (e.g. an opaque goal entailed by a COND-guarded assumption).
  if opaque_goal || n < n_all {
    return run_rule_thm(rule, all_nodes, Array::makei(n_all, i => i), w)
  }
  match last_err {
    Some(e) => raise e
    None => raise Failure("ASM_ARITH_TAC")
  }
}

///|
fn tiered_asm_arith_tac(
  domain : ArithDomain,
  rule : (@kernel.Term) -> @kernel.Thm raise,
  g : @tactics.Goal,
) -> @tactics.Goalstate raise {
  let (asl, w) = g
  let false_tm = @kernel.mk_const("F", @list.List([]))
  // 1. Collect non-forall assumptions, lazily splitting top-level conjunctions.
  let seen : Map[@kernel.Term, Unit] = Map([])
  let all_nodes : Array[ConjNode] = []
  let mut cur = asl
  while true {
    match cur {
      Empty => break
      More((_, th), tail=rest) => {
        let c = @kernel.concl(th)
        if !@basics.is_forall(c) {
          collect_conj_nodes(
            { term: c, parent: None, is_left: false, thm: Some(th), },
            seen,
            all_nodes,
          )
        }
        cur = rest
      }
    }
  }
  // Instant short-circuit for `F` assumption or exact goal match.
  for node in all_nodes {
    if node.term == false_tm {
      return @tactics.accept_tac(@bool.contr(w, node.prove()))(g)
    }
    if node.term == w {
      return @tactics.accept_tac(node.prove())(g)
    }
  }
  // 2. Exact relevance filtering (with COND-guard fixpoint).
  let n_all = all_nodes.length()
  let is_rel : Array[Bool] = Array::make(n_all, false)
  let guards : Map[@kernel.Term, Unit] = Map([])
  collect_cond_guards(w, guards)
  for i = 0; i < n_all; i = i + 1 {
    if has_arith_content(domain, all_nodes[i].term) {
      is_rel[i] = true
      collect_cond_guards(all_nodes[i].term, guards)
    }
  }
  if !guards.is_empty() {
    let mut changed = true
    while changed {
      changed = false
      for i = 0; i < n_all; i = i + 1 {
        if !is_rel[i] && mentions_any_guard(all_nodes[i].term, guards) {
          is_rel[i] = true
          collect_cond_guards(all_nodes[i].term, guards)
          changed = true
        }
      }
    }
  }
  let pool : Array[ConjNode] = []
  for i = 0; i < n_all; i = i + 1 {
    if is_rel[i] {
      pool.push(all_nodes[i])
    }
  }
  let n = pool.length()
  // 3. Classify branch-free atomic conjuncts in `pool`.
  let is_bf : Array[Bool] = Array::makei(n, i => {
    is_branch_free_atomic(domain, pool[i].term)
  })
  let bf_all : Array[Int32] = []
  let all_idx : Array[Int32] = Array::makei(n, i => i)
  for i = 0; i < n; i = i + 1 {
    if is_bf[i] {
      bf_all.push(i)
    }
  }
  // 4. Split top-level goal conjunctions so each conjunct gets its own tight
  //    connected slice and independent COND/case splits while reusing `pool`.
  let contr_cache : Ref[@kernel.Thm?] = { val: None, }
  fn solve_goal(sub_w : @kernel.Term) -> @kernel.Thm raise {
    if @basics.is_conj(sub_w) {
      let (l, r) = @basics.dest_conj(sub_w)
      @bool.conj(solve_goal(l), solve_goal(r))
    } else {
      solve_single_goal(
        domain, rule, all_nodes, is_rel, pool, is_bf, bf_all, all_idx, contr_cache,
        sub_w,
      )
    }
  }
  @tactics.accept_tac(solve_goal(w))(g)
}
