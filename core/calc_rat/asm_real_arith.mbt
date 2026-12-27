// Exact-relevance tiered hypothesis selection for ASM_REAL_ARITH_TAC.
// Mirrors core/int/asm_arith.mbt restricted to Real arithmetic.

///|
priv struct RealConjNode {
  term : @kernel.Term
  parent : RealConjNode?
  is_left : Bool
  mut thm : @kernel.Thm?
}

///|
fn RealConjNode::prove(self : RealConjNode) -> @kernel.Thm raise {
  match self.thm {
    Some(th) => th
    None => {
      let th = match self.parent {
        None => raise Failure("RealConjNode::prove: missing root theorem")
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
fn collect_real_conj_nodes(
  node : RealConjNode,
  seen : Map[@kernel.Term, Unit],
  out : Array[RealConjNode],
) -> Unit {
  match node.term {
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), l), r) => {
      collect_real_conj_nodes(
        { term: l, parent: Some(node), is_left: true, thm: None, },
        seen,
        out,
      )
      collect_real_conj_nodes(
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
fn real_is_applied_abs(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Abs(_, _), _) => true
    @kernel.Term::Comb(f, _) => real_is_applied_abs(f)
    _ => false
  }
}

///|
fn real_has_cond(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("COND", _), _) => true
    @kernel.Term::Comb(s, t) => real_has_cond(s) || real_has_cond(t)
    @kernel.Term::Abs(_, t) => real_has_cond(t)
    _ => false
  }
}

///|
fn real_has_branching_op(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Abs(_, _), _) => true
    @kernel.Term::Const("COND" | "real_max" | "real_min" | "real_abs", _) =>
      true
    @kernel.Term::Comb(s, t) =>
      real_has_branching_op(s) || real_has_branching_op(t)
    @kernel.Term::Abs(_, t) => real_has_branching_op(t)
    _ => false
  }
}

///|
fn is_real_ineq(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const("real_lt" | "real_le" | "real_gt" | "real_ge", _),
        _,
      ),
      _,
    ) => true
    _ => false
  }
}

///|
fn is_real_atom(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp(
            "fun",
            More(@kernel.HolType::Tyapp("real", Empty), tail=_),
          ),
        ),
        _,
      ),
      _,
    ) => true
    _ => is_real_ineq(tm)
  }
}

///|
fn is_real_branch_free_atomic(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("~", _), inner) =>
      is_real_ineq(inner) && !real_has_branching_op(inner)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp(
            "fun",
            More(@kernel.HolType::Tyapp("real", Empty), tail=_),
          ),
        ),
        l,
      ),
      r,
    ) => !real_has_branching_op(l) && !real_has_branching_op(r)
    _ => is_real_ineq(tm) && !real_has_branching_op(tm)
  }
}

///|
fn has_real_content(tm : @kernel.Term) -> Bool {
  if real_is_applied_abs(tm) {
    return true
  }
  match tm {
    @kernel.Term::Const("F", _) => true
    @kernel.Term::Comb(@kernel.Term::Const("~", _), @kernel.Term::Const("T", _)) =>
      true
    @kernel.Term::Comb(@kernel.Term::Const("~", _), inner) =>
      has_real_content(inner)
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("/\\" | "\\/" | "==>", _), l),
      r,
    ) => has_real_content(l) || has_real_content(r)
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
    ) => has_real_content(l) || has_real_content(r)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("COND", _), c),
        t,
      ),
      e,
    ) => has_real_content(c) || has_real_content(t) || has_real_content(e)
    @kernel.Term::Comb(
      @kernel.Term::Const("forall" | "?" | "?!", _),
      @kernel.Term::Abs(_, body),
    ) => has_real_content(body)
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
      match ty {
        @kernel.HolType::Tyapp("real", Empty) => true
        _ => l == r || real_has_cond(l) || real_has_cond(r)
      }
    _ => is_real_atom(tm)
  }
}

///|
fn is_opaque_non_real_goal(w : @kernel.Term) -> Bool {
  if real_is_applied_abs(w) {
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
    _ => !is_real_atom(w)
  }
}

///|
fn collect_real_cond_guards(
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
      collect_real_cond_guards(p, guards)
      collect_real_cond_guards(t, guards)
      collect_real_cond_guards(e, guards)
    }
    @kernel.Term::Comb(s, t) => {
      collect_real_cond_guards(s, guards)
      collect_real_cond_guards(t, guards)
    }
    @kernel.Term::Abs(_, body) => collect_real_cond_guards(body, guards)
    _ => ()
  }
}

///|
fn mentions_any_real_guard(
  tm : @kernel.Term,
  guards : Map[@kernel.Term, Unit],
) -> Bool {
  if guards.contains(tm) {
    return true
  }
  match tm {
    @kernel.Term::Comb(s, t) =>
      mentions_any_real_guard(s, guards) || mentions_any_real_guard(t, guards)
    @kernel.Term::Abs(_, body) => mentions_any_real_guard(body, guards)
    _ => false
  }
}

///|
fn is_real_numeral_fast(tm : @kernel.Term) -> Bool {
  match tm {
    @kernel.Term::Const("_0", _) => true
    @kernel.Term::Comb(@kernel.Term::Const("NUMERAL", _), _) => true
    _ => false
  }
}

///|
fn has_any_real_bv(bvs : @list.List[@kernel.Term], tm : @kernel.Term) -> Bool {
  match bvs {
    Empty => false
    _ => bvs.any(v => @basics.free_in(v, tm))
  }
}

///|
fn collect_real_expr_leaves(
  e : @kernel.Term,
  bvs : @list.List[@kernel.Term],
  out : Map[@kernel.Term, Unit],
) -> Unit {
  if is_real_numeral_fast(e) {
    return
  }
  match e {
    @kernel.Term::Comb(@kernel.Term::Const("real_of_num", _), n) =>
      if !is_real_numeral_fast(n) && !has_any_real_bv(bvs, e) {
        out[e] = ()
      }
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("DECIMAL", _), _),
      _,
    ) => ()
    @kernel.Term::Comb(
      @kernel.Term::Const("real_neg" | "real_abs" | "real_inv", _),
      x,
    ) => collect_real_expr_leaves(x, bvs, out)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "real_add"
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
      collect_real_expr_leaves(l, bvs, out)
      collect_real_expr_leaves(r, bvs, out)
    }
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("COND", _), c),
        t,
      ),
      el,
    ) => {
      collect_real_formula_leaves(c, bvs, out)
      collect_real_expr_leaves(t, bvs, out)
      collect_real_expr_leaves(el, bvs, out)
    }
    _ => if !has_any_real_bv(bvs, e) { out[e] = () }
  }
}

///|
fn collect_real_formula_leaves(
  tm : @kernel.Term,
  bvs : @list.List[@kernel.Term],
  out : Map[@kernel.Term, Unit],
) -> Unit {
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("~", _), inner) =>
      collect_real_formula_leaves(inner, bvs, out)
    @kernel.Term::Comb(
      @kernel.Term::Comb(@kernel.Term::Const("/\\" | "\\/" | "==>", _), l),
      r,
    ) => {
      collect_real_formula_leaves(l, bvs, out)
      collect_real_formula_leaves(r, bvs, out)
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
      collect_real_formula_leaves(l, bvs, out)
      collect_real_formula_leaves(r, bvs, out)
    }
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("COND", _), c),
        t,
      ),
      e,
    ) => {
      collect_real_formula_leaves(c, bvs, out)
      collect_real_formula_leaves(t, bvs, out)
      collect_real_formula_leaves(e, bvs, out)
    }
    @kernel.Term::Comb(
      @kernel.Term::Const("forall" | "?" | "?!", _),
      @kernel.Term::Abs(x, body),
    ) => collect_real_formula_leaves(body, bvs.prepend(x), out)
    @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const(
          "=",
          @kernel.HolType::Tyapp(
            "fun",
            More(@kernel.HolType::Tyapp("real", Empty), tail=_),
          ),
        ),
        l,
      ),
      r,
    )
    | @kernel.Term::Comb(
      @kernel.Term::Comb(
        @kernel.Term::Const("real_lt" | "real_le" | "real_gt" | "real_ge", _),
        l,
      ),
      r,
    ) => {
      collect_real_expr_leaves(l, bvs, out)
      collect_real_expr_leaves(r, bvs, out)
    }
    _ => ()
  }
}

///|
fn real_connected_indices(
  goal_leaves : Map[@kernel.Term, Unit],
  goal_guards : Map[@kernel.Term, Unit],
  pool : Array[RealConjNode],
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
    collect_real_formula_leaves(pool[i].term, @list.List([]), lset)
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
      collect_real_cond_guards(pool[idx].term, active_guards)
    }
  }
  for i = 0; i < n; i = i + 1 {
    if allowed[i] && node_leaves[i].is_empty() && has_real_content(pool[i].term) {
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
          mentions_any_real_guard(pool[i].term, active_guards) {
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
fn run_real_rule_with_nodes(
  rule : (@kernel.Term) -> @kernel.Thm raise,
  pool : Array[RealConjNode],
  indices : Array[Int32],
  goal_w : @kernel.Term,
  orig_w : @kernel.Term,
  use_contr : Bool,
  g : @tactics.Goal,
) -> @tactics.Goalstate raise {
  let mut tm = goal_w
  let mut i = indices.length() - 1
  while i >= 0 {
    tm = @bool.mk_imp(pool[indices[i]].term, tm)
    i = i - 1
  }
  let mut th = rule(tm)
  for idx in indices {
    th = @bool.mp(th, pool[idx].prove())
  }
  if use_contr {
    th = @bool.contr(orig_w, th)
  }
  @tactics.accept_tac(th)(g)
}

///|
fn tiered_asm_real_arith_tac(
  rule : (@kernel.Term) -> @kernel.Thm raise,
  g : @tactics.Goal,
) -> @tactics.Goalstate raise {
  let (asl, w) = g
  let false_tm = @kernel.mk_const("F", @list.List([]))
  let seen : Map[@kernel.Term, Unit] = Map([])
  let all_nodes : Array[RealConjNode] = []
  let mut cur = asl
  while true {
    match cur {
      Empty => break
      More((_, th), tail=rest) => {
        let c = @kernel.concl(th)
        if !@basics.is_forall(c) {
          collect_real_conj_nodes(
            { term: c, parent: None, is_left: false, thm: Some(th), },
            seen,
            all_nodes,
          )
        }
        cur = rest
      }
    }
  }
  for node in all_nodes {
    if node.term == false_tm {
      return @tactics.accept_tac(@bool.contr(w, node.prove()))(g)
    }
  }
  let n_all = all_nodes.length()
  let is_rel : Array[Bool] = Array::make(n_all, false)
  let guards : Map[@kernel.Term, Unit] = Map([])
  collect_real_cond_guards(w, guards)
  for i = 0; i < n_all; i = i + 1 {
    if has_real_content(all_nodes[i].term) {
      is_rel[i] = true
      collect_real_cond_guards(all_nodes[i].term, guards)
    }
  }
  if !guards.is_empty() {
    let mut changed = true
    while changed {
      changed = false
      for i = 0; i < n_all; i = i + 1 {
        if !is_rel[i] && mentions_any_real_guard(all_nodes[i].term, guards) {
          is_rel[i] = true
          collect_real_cond_guards(all_nodes[i].term, guards)
          changed = true
        }
      }
    }
  }
  let pool : Array[RealConjNode] = []
  for i = 0; i < n_all; i = i + 1 {
    if is_rel[i] {
      pool.push(all_nodes[i])
    }
  }
  let n = pool.length()
  let opaque_goal = is_opaque_non_real_goal(w)
  if opaque_goal && n == 0 {
    raise Failure("ASM_REAL_ARITH_TAC: no relevant real arithmetic assumptions")
  }
  let target_w = if opaque_goal { false_tm } else { w }
  let is_bf : Array[Bool] = Array::makei(n, i => {
    is_real_branch_free_atomic(pool[i].term)
  })
  let bf_all : Array[Int32] = []
  let all_idx : Array[Int32] = Array::makei(n, i => i)
  for i = 0; i < n; i = i + 1 {
    if is_bf[i] {
      bf_all.push(i)
    }
  }
  let mut last_err : Error? = None
  let goal_leaves : Map[@kernel.Term, Unit] = Map([])
  let goal_guards : Map[@kernel.Term, Unit] = Map([])
  if !opaque_goal {
    collect_real_formula_leaves(w, @list.List([]), goal_leaves)
    collect_real_cond_guards(w, goal_guards)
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
    let t1 = real_connected_indices(goal_leaves, goal_guards, pool, is_bf)
    try {
      return run_real_rule_with_nodes(
        rule, pool, t1, target_w, w, opaque_goal, g,
      )
    } catch {
      Failure(_) as e => {
        last_err = Some(e)
        tried_t1 = true
        t1_len = t1.length()
      }
      e => raise e
    }
    let all_allowed = Array::make(n, true)
    let t2 = real_connected_indices(goal_leaves, goal_guards, pool, all_allowed)
    if t2.length() > t1_len {
      try {
        return run_real_rule_with_nodes(
          rule, pool, t2, target_w, w, opaque_goal, g,
        )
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
      return run_real_rule_with_nodes(
        rule, pool, bf_all, target_w, w, opaque_goal, g,
      )
    } catch {
      Failure(_) as e => {
        last_err = Some(e)
        tried_t3 = true
        t3_len = bf_all.length()
      }
      e => raise e
    }
  }
  let t4_needed = !(tried_t1 && t1_len == n) &&
    !(tried_t2 && t2_len == n) &&
    !(tried_t3 && t3_len == n)
  if t4_needed {
    return run_real_rule_with_nodes(
      rule, pool, all_idx, target_w, w, opaque_goal, g,
    )
  }
  match last_err {
    Some(e) => raise e
    None => raise Failure("ASM_REAL_ARITH_TAC")
  }
}
