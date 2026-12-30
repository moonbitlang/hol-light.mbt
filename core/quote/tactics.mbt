// ===========================================================================
// Delayed, goal-context-aware tactics and theorem instantiation over `Quote`.
// ===========================================================================

///|
/// Convert a HOL type into a `Pretype`, replacing any type variable present in
/// `tv_map` with its shared unification `Pretype`.
fn pretype_with_inst_vars(
  ty : @kernel.HolType,
  tv_map : Map[String, @preterm.Pretype],
) -> @preterm.Pretype {
  match ty {
    Tyvar(name) =>
      match tv_map.get(name) {
        Some(pty) => pty
        None => @preterm.Pretype::Utv(name)
      }
    Tyapp(name, args) =>
      @preterm.Pretype::Ptycon(
        name,
        args.map(a => pretype_with_inst_vars(a, tv_map)),
      )
  }
}

///|
/// Specialize the first `args.length()` universally quantified variables of
/// `th` by elaborating `args` jointly against `th`'s quantified parameter types
/// and the ambient variable context `ctx`.
///
/// Polymorphic type variables of `th` are shared across all arguments during
/// elaboration, so e.g. instantiating `∀ x : A, ∀ xs : List[A], ...` with
/// `[q("x0"), q("NIL")]` infers `List[Word[8]]` for `NIL` automatically.
pub fn inst_thm_in_context(
  ctx : Array[@kernel.Term],
  th : @kernel.Thm,
  args : Array[Quote],
  policy~ : Policy = Policy::in_context(),
  extra_type_vars~ : Array[String] = [],
) -> @kernel.Thm raise {
  if args.is_empty() {
    return th
  }
  let (bvs, _) = @basics.strip_forall(@kernel.concl(th))
  let bv_arr = bvs.to_array()
  if args.length() > bv_arr.length() {
    raise Failure(
      quote_error(
        args[0].loc,
        args.map(a => a.source).join(", "),
        "theorem has only \{bv_arr.length()} leading universal quantifier(s), cannot instantiate \{args.length()} argument(s)",
      ),
    )
  }
  let tv_map : Map[String, @preterm.Pretype] = Map([])
  let items : Array[(Quote, @preterm.Pretype?)] = []
  let expected_tys : Array[@kernel.HolType] = []
  for i in 0..<args.length() {
    let (_, vty) = @kernel.dest_var(bv_arr[i])
    expected_tys.push(vty)
    for tv in @kernel.tyvars(vty) {
      if tv is Tyvar(name) && !tv_map.contains(name) {
        tv_map[name] = @preterm.new_type_var()
      }
    }
    items.push((args[i], Some(pretype_with_inst_vars(vty, tv_map))))
  }
  let tms = elab_terms_in_context(ctx, items, policy~, extra_type_vars~)
  @bool.ispecl(@list.List(tms), th) catch {
    Failure(msg) => {
      let summary = tms
        .mapi((i, t) => {
          "arg #\{i + 1} (`\{args[i].source}`): expected \{format_type(expected_tys[i])}, got \{format_type(@kernel.type_of(t))}"
        })
        .join("; ")
      raise Failure(
        quote_error(
          args[0].loc,
          args.map(a => a.source).join(", "),
          "ispecl failed (\{msg}): \{summary}",
        ),
      )
    }
    e => raise e
  }
}

///|
/// Specialize `th` with closed (or explicitly polymorphic) quotations,
/// using `th`'s quantified parameter types to guide elaboration.
pub fn inst_thm(
  th : @kernel.Thm,
  args : Array[Quote],
  policy~ : Policy = Policy::closed(),
) -> @kernel.Thm raise {
  inst_thm_in_context([], th, args, policy~)
}

///|
/// Delayed tactic that specializes `th` in the current goal's variable context
/// and passes the instantiated theorem to `ttac`.
pub fn with_inst(
  th : @kernel.Thm,
  args : Array[Quote],
  ttac : (@kernel.Thm) -> @tactics.Tactic raise?,
  policy~ : Policy = Policy::in_context(),
) -> @tactics.Tactic {
  g => {
    let inst = inst_thm_in_context(
      goal_vars(g),
      th,
      args,
      policy~,
      extra_type_vars=goal_type_vars(g),
    )
    ttac(inst)(g)
  }
}

///|
/// Delayed goal-contextual `MP_TAC (ISPECL args th)`.
pub fn mp_at(
  th : @kernel.Thm,
  args : Array[Quote],
  policy~ : Policy = Policy::in_context(),
) -> @tactics.Tactic {
  with_inst(th, args, th => @tactics.mp_tac(th), policy~)
}

///|
/// Delayed goal-contextual `ASSUME_TAC (ISPECL args th)`.
pub fn assume_at(
  th : @kernel.Thm,
  args : Array[Quote],
  policy~ : Policy = Policy::in_context(),
) -> @tactics.Tactic {
  with_inst(th, args, th => @tactics.assume_tac(th), policy~)
}

///|
/// Delayed goal-contextual `EXISTS_TAC`: elaborates `witness` in the current
/// goal's variable context against the existential binder's expected type.
pub fn exists_tac(
  witness : Quote,
  policy~ : Policy = Policy::in_context(),
) -> @tactics.Tactic {
  g => {
    let (_, concl) = g
    let (bv, _) = @basics.dest_exists(concl) catch {
      _ =>
        raise Failure(
          quote_error(
            witness.loc,
            witness.source,
            "exists_tac: goal is not existentially quantified",
          ),
        )
    }
    let tm = elab_term_in_context(
      goal_vars(g),
      witness,
      policy~,
      expected_ty=@kernel.type_of(bv),
      extra_type_vars=goal_type_vars(g),
    )
    @tactics.exists_tac(tm)(g)
  }
}

///|
/// Sequence multiple goal-contextual `exists_tac` steps, elaborating each
/// witness against its corresponding existential binder as previous ones are
/// eliminated.
pub fn exists_l_tac(
  witnesses : Array[Quote],
  policy~ : Policy = Policy::in_context(),
) -> @tactics.Tactic {
  @tactics.every(@list.List(witnesses.map(w => exists_tac(w, policy~))))
}

///|
/// Delayed goal-contextual `SUBGOAL_THEN`: elaborates `stmt` as a `Bool`
/// proposition in the current goal's variable context.
pub fn subgoal_then(
  stmt : Quote,
  ttac : (@kernel.Thm) -> @tactics.Tactic raise?,
  policy~ : Policy = Policy::in_context(),
) -> @tactics.Tactic {
  g => {
    let tm = elab_term_in_context(
      goal_vars(g),
      stmt,
      policy~,
      expected_ty=@kernel.bool_ty,
      extra_type_vars=goal_type_vars(g),
    )
    @tactics.subgoal_then(tm, th => ttac(th))(g)
  }
}

///|
/// Prove an intermediate fact `stmt` (elaborated as `Bool` in the current goal
/// context) using `proof`, and add it to the goal's assumptions.
pub fn have_tac(
  stmt : Quote,
  proof : @tactics.Tactic,
  policy~ : Policy = Policy::in_context(),
) -> @tactics.Tactic {
  g => {
    let tm = elab_term_in_context(
      goal_vars(g),
      stmt,
      policy~,
      expected_ty=@kernel.bool_ty,
      extra_type_vars=goal_type_vars(g),
    )
    @tactics.thenl(
      @tactics.subgoal_then(tm, th => @tactics.assume_tac(th)),
      @list.List([proof, @tactics.all_tac]),
    )(g)
  }
}

///|
/// Delayed goal-contextual `SPEC_TAC`: generalizes term `u` (elaborated in the
/// current goal context) into variable `x` (elaborated with the type of `u`),
/// rejecting generalization targets that would capture an unrelated free
/// occurrence in the goal conclusion.
pub fn spec_tac(
  u : Quote,
  x : Quote,
  policy~ : Policy = Policy::in_context(),
) -> @tactics.Tactic {
  g => {
    let (_, concl) = g
    let ctx = goal_vars(g)
    let gtvs = goal_type_vars(g)
    let u_tm = elab_term_in_context(ctx, u, policy~, extra_type_vars=gtvs)
    let x_policy = { ..policy, allow_free_vars: true, }
    let x_tm = elab_term_in_context(
      [],
      x,
      policy=x_policy,
      expected_ty=@kernel.type_of(u_tm),
      extra_type_vars=gtvs,
    )
    guard x_tm is Var(xname, _) else {
      raise Failure(
        quote_error(
          x.loc,
          x.source,
          "spec_tac: generalization target must be a variable",
        ),
      )
    }
    let fresh = @basics.genvar(@kernel.type_of(u_tm))
    let masked = @basics.subst(@list.List([(fresh, u_tm)]), concl)
    if @basics.free_in(x_tm, masked) {
      raise Failure(
        quote_error(
          x.loc,
          x.source,
          "spec_tac: generalization variable '\{xname}' already occurs free outside the generalized term",
        ),
      )
    }
    @tactics.spec_tac(u_tm, x_tm)(g)
  }
}
