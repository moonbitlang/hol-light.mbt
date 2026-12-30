// ===========================================================================
// Explicit, versioned, goal-contextual HOL quotations.
//
// `Quote` (`q("...")`) and `TypeQuote` (`qty("...")`) separate authored HOL
// mathematics from arbitrary MoonBit `String` values, carry callsite source
// locations and syntax versions, and enforce configurable elaboration
// policies (rejecting silent free variables, typos in type names, invented
// type variables, and ambiguous goal variables).
// ===========================================================================

///|
/// Syntax version of HOL term and type quotations.
/// `V1` is the frozen `term_syntax` grammar and fixed-resolution semantics.
#derive(Eq, Debug)
pub(all) enum SyntaxVersion {
  V1
}

///|
/// An explicitly tagged HOL term quotation.
///
/// Construct via `q("...")` on a plain, non-interpolated string literal.
#derive(Debug)
struct Quote {
  source : String
  version : SyntaxVersion
  loc : SourceLoc
}

///|
/// An explicitly tagged HOL type quotation.
///
/// Construct via `qty("...")` on a plain, non-interpolated string literal.
#derive(Debug)
struct TypeQuote {
  source : String
  version : SyntaxVersion
  loc : SourceLoc
}

///|
/// Construct a tagged HOL term quotation, capturing the callsite location.
#callsite(autofill(loc))
pub fn q(
  source : String,
  version~ : SyntaxVersion = V1,
  loc~ : SourceLoc,
) -> Quote {
  { source, version, loc, }
}

///|
/// Construct a tagged HOL type quotation, capturing the callsite location.
#callsite(autofill(loc))
pub fn qty(
  source : String,
  version~ : SyntaxVersion = V1,
  loc~ : SourceLoc,
) -> TypeQuote {
  { source, version, loc, }
}

///|
/// The raw quotation text.
pub fn Quote::source(self : Quote) -> String {
  self.source
}

///|
/// The syntax version this quotation targets.
pub fn Quote::version(self : Quote) -> SyntaxVersion {
  self.version
}

///|
/// The MoonBit source location where this quotation was written.
pub fn Quote::loc(self : Quote) -> SourceLoc {
  self.loc
}

///|
/// The raw type quotation text.
pub fn TypeQuote::source(self : TypeQuote) -> String {
  self.source
}

///|
/// The syntax version this type quotation targets.
pub fn TypeQuote::version(self : TypeQuote) -> SyntaxVersion {
  self.version
}

///|
/// The MoonBit source location where this type quotation was written.
pub fn TypeQuote::loc(self : TypeQuote) -> SourceLoc {
  self.loc
}

///|
/// Strictness controls for elaborating HOL quotations.
#derive(Eq, Debug)
pub(all) struct Policy {
  /// Whether free term variables absent from the elaboration context are allowed.
  allow_free_vars : Bool
  /// Whether type variables outside the context, expected type, and
  /// `allowed_type_vars` are allowed.
  allow_type_vars : Bool
  /// Whether unresolved/invented type variables (`?0`, `?1`, ...) are allowed.
  allow_type_invention : Bool
  /// Type variable names explicitly permitted even when `allow_type_vars` is false.
  allowed_type_vars : Array[String]
}

///|
fn strict_policy(allowed_type_vars : Array[String]) -> Policy {
  {
    allow_free_vars: false,
    allow_type_vars: false,
    allow_type_invention: false,
    allowed_type_vars,
  }
}

///|
/// Strict policy for closed mathematical statements (no free term variables,
/// no type variables, no invented types).
pub fn Policy::closed() -> Policy {
  strict_policy([])
}

///|
/// Strict policy for polymorphic closed statements declaring explicit type
/// parameter names (e.g. `Policy::polymorphic(["A", "B"])`).
pub fn Policy::polymorphic(type_vars : Array[String]) -> Policy {
  strict_policy(type_vars)
}

///|
/// Strict policy for tactic arguments elaborated in a goal context: every
/// free term variable must exist in the goal context, and no unexpected or
/// invented type variables are permitted.
pub fn Policy::in_context() -> Policy {
  strict_policy([])
}

///|
/// Permissive policy matching legacy `@term_syntax.parse_term` behavior
/// (useful for definitions introducing a fresh head constant or open terms).
pub fn Policy::permissive() -> Policy {
  {
    allow_free_vars: true,
    allow_type_vars: true,
    allow_type_invention: true,
    allowed_type_vars: [],
  }
}

///|
fn[T] with_type_invention_policy(
  allow_type_invention : Bool,
  f : () -> T raise,
) -> T raise {
  let saved_err = @preterm.type_invention_error.val
  let saved_warn = @preterm.type_invention_warning.val
  @preterm.type_invention_error.val = !allow_type_invention
  if !allow_type_invention {
    @preterm.type_invention_warning.val = false
  }
  defer {
    @preterm.type_invention_error.val = saved_err
    @preterm.type_invention_warning.val = saved_warn
  }
  f()
}

///|
fn format_type(ty : @kernel.HolType) -> String {
  @term_syntax.print_type(ty) catch {
    _ => @printer.string_of_type(ty) catch { _ => "?" }
  }
}

///|
fn format_var(v : @kernel.Term) -> String {
  match v {
    Var(name, ty) => "\{name} : \{format_type(ty)}"
    _ => "?"
  }
}

///|
fn quote_error(loc : SourceLoc, source : String, detail : String) -> String {
  "quote elaboration error at \{loc}: \{detail} (in `\{source}`)"
}

///|
fn split_context(
  ctx : Array[@kernel.Term],
) -> (
  @list.List[(String, @preterm.Pretype)],
  Map[String, Array[@kernel.HolType]],
  Array[String],
) {
  let by_name : Map[String, Array[@kernel.HolType]] = Map([])
  let name_order : Array[String] = []
  let ctx_tvs : Array[String] = []
  for v in ctx {
    if v is Var(name, ty) {
      match by_name.get(name) {
        Some(tys) => if !tys.contains(ty) { tys.push(ty) }
        None => {
          by_name[name] = [ty]
          name_order.push(name)
        }
      }
      for tv in @kernel.tyvars(ty) {
        if tv is Tyvar(tv_name) && !ctx_tvs.contains(tv_name) {
          ctx_tvs.push(tv_name)
        }
      }
    }
  }
  let unambiguous : Array[(String, @preterm.Pretype)] = []
  let ambiguous : Map[String, Array[@kernel.HolType]] = Map([])
  for name in name_order {
    match by_name.get(name) {
      Some([ty]) => unambiguous.push((name, @preterm.pretype_of_type(ty)))
      Some(tys) => ambiguous[name] = tys
      None => ()
    }
  }
  (@list.List(unambiguous), ambiguous, ctx_tvs)
}

///|
fn ambiguous_names_list(
  ambiguous : Map[String, Array[@kernel.HolType]],
) -> @list.List[String] {
  let names : Array[String] = []
  for name, _ in ambiguous {
    names.push(name)
  }
  @list.List(names)
}

///|
fn collect_pretype_utvs(pty : @preterm.Pretype, acc : Array[String]) -> Unit {
  match pty {
    Utv(name) => if !acc.contains(name) { acc.push(name) }
    Stv(_) => ()
    Ptycon(_, args) =>
      for a in args {
        collect_pretype_utvs(a, acc)
      }
  }
}

///|
fn validate_term_against_policy(
  q : Quote,
  tm : @kernel.Term,
  ctx : Array[@kernel.Term],
  ambiguous : Map[String, Array[@kernel.HolType]],
  allowed_tvs : Array[String],
  policy : Policy,
) -> Unit raise {
  if !policy.allow_free_vars {
    let unexpected : Array[String] = []
    let ambig_hits : Array[String] = []
    for fv in @kernel.frees(tm) {
      if !ctx.contains(fv) {
        match fv {
          Var(name, _) if ambiguous.get(name) is Some(tys) => {
            let ty_strs = tys.map(format_type).join(", ")
            ambig_hits.push(
              "'\{name}' (in scope with types: \{ty_strs}; add an explicit type annotation)",
            )
          }
          _ => unexpected.push(format_var(fv))
        }
      }
    }
    if !ambig_hits.is_empty() {
      raise Failure(
        quote_error(
          q.loc,
          q.source,
          "ambiguous context variable(s): " + ambig_hits.join("; "),
        ),
      )
    }
    if !unexpected.is_empty() {
      raise Failure(
        quote_error(
          q.loc,
          q.source,
          "unexpected free variable(s): [" + unexpected.join(", ") + "]",
        ),
      )
    }
  }
  if !policy.allow_type_vars {
    let unexpected_tvs : Array[String] = []
    for tv in @kernel.type_vars_in_term(tm) {
      if tv is Tyvar(name) &&
        !allowed_tvs.contains(name) &&
        !unexpected_tvs.contains(name) {
        unexpected_tvs.push(name)
      }
    }
    if !unexpected_tvs.is_empty() {
      raise Failure(
        quote_error(
          q.loc,
          q.source,
          "unexpected type variable(s): [" + unexpected_tvs.join(", ") + "]",
        ),
      )
    }
  }
}

///|
fn enrich_ambiguity_hint(
  msg : String,
  ambiguous : Map[String, Array[@kernel.HolType]],
) -> String {
  let hints : Array[String] = []
  for name, tys in ambiguous {
    if msg.contains(name) {
      let ty_strs = tys.map(format_type).join(", ")
      hints.push("'\{name}' has multiple types in scope: \{ty_strs}")
    }
  }
  if hints.is_empty() {
    msg
  } else {
    msg + " (ambiguous context variable(s): " + hints.join("; ") + ")"
  }
}

///|
/// Collect all free variables of a goal's conclusion and assumptions in a
/// deterministic order, deduplicated by kernel variable identity (`(name, ty)`).
pub fn goal_vars(g : @tactics.Goal) -> Array[@kernel.Term] {
  let (asms, concl) = g
  let terms = asms.map(a => @kernel.concl(a.1)).prepend(concl)
  @kernel.freesl(terms).to_array()
}

///|
/// Collect all type variable names occurring anywhere in a goal's conclusion or
/// assumptions (including bound variables and polymorphic constants).
pub fn goal_type_vars(g : @tactics.Goal) -> Array[String] {
  let (asms, concl) = g
  let out : Array[String] = []
  fn collect(t : @kernel.Term) {
    for tv in @kernel.type_vars_in_term(t) {
      if tv is Tyvar(name) && !out.contains(name) {
        out.push(name)
      }
    }
  }
  collect(concl)
  for a in asms {
    collect(@kernel.concl(a.1))
  }
  out
}

///|
/// Elaborate a tagged HOL type quotation under `policy` (default: closed).
pub fn elab_type(
  qt : TypeQuote,
  policy~ : Policy = Policy::closed(),
) -> @kernel.HolType raise {
  let ty = with_type_invention_policy(policy.allow_type_invention, () => {
    match qt.version {
      V1 =>
        @term_syntax.parse_type(qt.source) catch {
          Failure(msg) => raise Failure(quote_error(qt.loc, qt.source, msg))
          e => raise e
        }
    }
  })
  if !policy.allow_type_vars {
    let unexpected : Array[String] = []
    for tv in @kernel.tyvars(ty) {
      if tv is Tyvar(name) &&
        !policy.allowed_type_vars.contains(name) &&
        !unexpected.contains(name) {
        unexpected.push(name)
      }
    }
    if !unexpected.is_empty() {
      raise Failure(
        quote_error(
          qt.loc,
          qt.source,
          "unexpected type variable(s): [" + unexpected.join(", ") + "]",
        ),
      )
    }
  }
  ty
}

///|
/// Elaborate a tagged HOL term quotation without ambient variables under
/// `policy` (default: closed).
pub fn elab_term(
  quote : Quote,
  policy~ : Policy = Policy::closed(),
  expected_ty? : @kernel.HolType,
) -> @kernel.Term raise {
  elab_term_in_context([], quote, policy~, expected_ty?)
}

///|
/// Elaborate a tagged HOL definition equation (or conjunction of defining
/// equations) strictly: each conjunct's LHS must be an application of the same
/// fresh typed variable named `head_name`, and RHS free variables may only be
/// that head variable or variables introduced in that conjunct's LHS arguments.
/// Unexpected type variables and invented type variables are rejected.
pub fn elab_def_eq(
  head_name : String,
  eq : Quote,
  type_vars~ : Array[String] = [],
) -> @kernel.Term raise {
  let tm = elab_term(
    eq,
    policy={
      allow_free_vars: true,
      allow_type_vars: false,
      allow_type_invention: false,
      allowed_type_vars: type_vars,
    },
    expected_ty=@kernel.bool_ty,
  )
  let eqns = @basics.conjuncts(tm)
  let mut expected_head : @kernel.Term? = None
  for eqn in eqns {
    let (qvs, body) = @basics.strip_forall(eqn)
    let (lhs, rhs) = @kernel.dest_eq(body) catch {
      _ =>
        raise Failure(
          quote_error(
            eq.loc,
            eq.source,
            "expected defining equation `lhs == rhs` for `\{head_name}`",
          ),
        )
    }
    let (head, lhs_args) = @basics.strip_comb(lhs)
    guard head is Var(n, _) && n == head_name else {
      let actual = @term_syntax.print_term(head) catch { _ => "?" }
      raise Failure(
        quote_error(
          eq.loc,
          eq.source,
          "expected LHS head variable `\{head_name}`, got `\{actual}`",
        ),
      )
    }
    match expected_head {
      Some(prev) =>
        if prev != head {
          raise Failure(
            quote_error(
              eq.loc,
              eq.source,
              "inconsistent type for definition head `\{head_name}` across equations",
            ),
          )
        }
      None => expected_head = Some(head)
    }
    let lhs_arg_vars : Array[@kernel.Term] = []
    for arg in lhs_args {
      for fv in @kernel.frees(arg) {
        if fv == head {
          raise Failure(
            quote_error(
              eq.loc,
              eq.source,
              "definition head `\{head_name}` cannot appear inside its own LHS arguments",
            ),
          )
        }
        if !lhs_arg_vars.contains(fv) {
          lhs_arg_vars.push(fv)
        }
      }
    }
    for qv in qvs {
      if qv == head || (qv is Var(qn, _) && qn == head_name) {
        raise Failure(
          quote_error(
            eq.loc,
            eq.source,
            "definition head `\{head_name}` must not be universally quantified",
          ),
        )
      }
      if !lhs_arg_vars.contains(qv) {
        raise Failure(
          quote_error(
            eq.loc,
            eq.source,
            "quantified variable `\{format_var(qv)}` does not appear in LHS arguments of `\{head_name}`",
          ),
        )
      }
    }
    let stray : Array[String] = []
    for fv in @kernel.frees(rhs) {
      if fv != head && !lhs_arg_vars.contains(fv) {
        stray.push(format_var(fv))
      }
    }
    if !stray.is_empty() {
      raise Failure(
        quote_error(
          eq.loc,
          eq.source,
          "unexpected free variable(s) on RHS of `\{head_name}` definition: [" +
          stray.join(", ") +
          "]",
        ),
      )
    }
  }
  tm
}

///|
/// Elaborate a tagged HOL term quotation in the context of `ctx` variables
/// (such as `goal_vars(g)`), with optional `expected_ty` and `extra_type_vars`.
pub fn elab_term_in_context(
  ctx : Array[@kernel.Term],
  quote : Quote,
  policy~ : Policy = Policy::in_context(),
  expected_ty? : @kernel.HolType,
  extra_type_vars~ : Array[String] = [],
) -> @kernel.Term raise {
  let (unambiguous_env, ambiguous, allowed_tvs) = split_context(ctx)
  for tv in extra_type_vars {
    if !allowed_tvs.contains(tv) {
      allowed_tvs.push(tv)
    }
  }
  for tv in policy.allowed_type_vars {
    if !allowed_tvs.contains(tv) {
      allowed_tvs.push(tv)
    }
  }
  let ty_opt = match expected_ty {
    Some(ty) => {
      for tv in @kernel.tyvars(ty) {
        if tv is Tyvar(name) && !allowed_tvs.contains(name) {
          allowed_tvs.push(name)
        }
      }
      Some(@preterm.pretype_of_type(ty))
    }
    None => None
  }
  let ambig_list = ambiguous_names_list(ambiguous)
  let tm = with_type_invention_policy(policy.allow_type_invention, () => {
    match quote.version {
      V1 =>
        @term_syntax.parse_term_in_context(
          unambiguous_env,
          quote.source,
          ty?=ty_opt,
          ambiguous=ambig_list,
          fixed=true,
        ) catch {
          Failure(msg) =>
            raise Failure(
              quote_error(
                quote.loc,
                quote.source,
                enrich_ambiguity_hint(msg, ambiguous),
              ),
            )
          e => raise e
        }
    }
  })
  validate_term_against_policy(quote, tm, ctx, ambiguous, allowed_tvs, policy)
  tm
}

///|
/// Elaborate several tagged HOL term quotations jointly in `ctx`, sharing
/// unification variables across their optional expected pretypes while keeping
/// ambiguous and incidental free names isolated per item.
pub fn elab_terms_in_context(
  ctx : Array[@kernel.Term],
  items : Array[(Quote, @preterm.Pretype?)],
  policy~ : Policy = Policy::in_context(),
  extra_type_vars~ : Array[String] = [],
) -> Array[@kernel.Term] raise {
  if items.is_empty() {
    return []
  }
  let (unambiguous_env, ambiguous, allowed_tvs) = split_context(ctx)
  for tv in extra_type_vars {
    if !allowed_tvs.contains(tv) {
      allowed_tvs.push(tv)
    }
  }
  for tv in policy.allowed_type_vars {
    if !allowed_tvs.contains(tv) {
      allowed_tvs.push(tv)
    }
  }
  let raw_items : Array[(String, @preterm.Pretype?)] = []
  for item in items {
    let (quote, pty_opt) = item
    match quote.version {
      V1 => ()
    }
    if pty_opt is Some(pty) {
      collect_pretype_utvs(pty, allowed_tvs)
    }
    raw_items.push((quote.source, pty_opt))
  }
  let ambig_list = ambiguous_names_list(ambiguous)
  let terms = with_type_invention_policy(policy.allow_type_invention, () => {
    @term_syntax.parse_terms_in_context(
      unambiguous_env,
      raw_items,
      ambiguous=ambig_list,
      fixed=true,
    ) catch {
      Failure(msg) => {
        let mut culprit = items[0].0
        for idx, it in items {
          if msg.has_prefix("item #\{idx + 1}: ") {
            culprit = it.0
            break
          }
        }
        raise Failure(
          quote_error(
            culprit.loc,
            culprit.source,
            enrich_ambiguity_hint(msg, ambiguous),
          ),
        )
      }
      e => raise e
    }
  })
  for i, tm in terms {
    validate_term_against_policy(
      items[i].0,
      tm,
      ctx,
      ambiguous,
      allowed_tvs,
      policy,
    )
  }
  terms
}
