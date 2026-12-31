// ===========================================================================
// Stage 1: Parse, Check Attributes/Duplicates/Custom-Eq, & Dependency Closure
// ===========================================================================

///|
struct RawCatalog {
  type_decls : Map[String, (String, String, @syntax.TypeDecl)]
  ctor_owners : Map[String, Array[String]]
  using_aliases : Map[String, String]
  const_decls : Map[String, (String, String, @syntax.Impl)]
  func_decls : Map[String, (String, @syntax.FunDecl, @syntax.DeclBody, String)]
  custom_eq_types : Map[String, Bool]
  spec_roots : Array[String]
  attr_renames : Map[String, (String, String)]
  order_types : Array[String]
  order_consts : Array[String]
  order_fns : Array[String]
  primary_types : Array[String]
  primary_consts : Array[String]
  primary_fns : Array[String]
}

///|
fn is_builtin_ctor_spelling(name : String) -> Bool {
  name == "Some" || name == "None" || name == "Empty" || name == "More"
}

///|
fn has_cfg_attr(attrs : @list.List[@attribute.Attribute]) -> Bool {
  for a in attrs {
    if a.raw.has_prefix("#cfg") ||
      a.parsed is Some(Apply({ name: "cfg", .. }, _)) {
      return true
    }
  }
  false
}

///|
/// Affirmative evidence that a type derives structural `Eq` via `#derive(Eq)`
/// or `derive(Eq)`.
fn has_derived_eq(td : @syntax.TypeDecl) -> Bool {
  for d in td.deriving {
    match d.type_name.name {
      Ident(name="Eq") | Dot(pkg="builtin", id="Eq") => return true
      _ => ()
    }
  }
  for a in td.attrs {
    if a.parsed is Some(Apply({ qual: None, name: "derive", }, props)) {
      for p in props {
        if p is Expr(Ident({ qual: None | Some("builtin"), name: "Eq", })) {
          return true
        }
      }
    }
  }
  false
}

///|
fn collect_catalog(
  inputs : Array[(String, String)],
  sibling_inputs : Array[(String, String)],
) -> RawCatalog raise LiftError {
  let type_decls : Map[String, (String, String, @syntax.TypeDecl)] = Map([])
  let ctor_owners : Map[String, Array[String]] = Map([])
  let using_aliases : Map[String, String] = Map([])
  let const_decls : Map[String, (String, String, @syntax.Impl)] = Map([])
  let func_decls : Map[
    String,
    (String, @syntax.FunDecl, @syntax.DeclBody, String),
  ] = Map([])
  let custom_eq_types : Map[String, Bool] = Map([])
  let spec_roots : Array[String] = []
  let attr_renames : Map[String, (String, String)] = Map([])
  let order_types : Array[String] = []
  let order_consts : Array[String] = []
  let order_fns : Array[String] = []
  let primary_types : Array[String] = []
  let primary_consts : Array[String] = []
  let primary_fns : Array[String] = []
  let all_files : Array[(String, String, Bool)] = []
  for pair in inputs {
    all_files.push((pair.0, pair.1, true))
  }
  for pair in sibling_inputs {
    all_files.push((pair.0, pair.1, false))
  }
  for entry in all_files {
    let (file, src, is_primary) = entry
    let (impls, reports) = @parser.parse_string(src, name=file)
    if !reports.is_empty() {
      let limit = 5
      let lines = []
      for report in reports[:reports.length().min(limit)] {
        let start = report.loc.start
        let loc = fmt_loc(file, start.lnum, start.column())
        lines.push("\{loc}: MoonBit parse error: \{report.msg}")
      }
      if reports.length() > limit {
        lines.push("... and \{reports.length() - limit} more")
      }
      raise LiftError(lines.join("\n"))
    }
    for item in impls {
      match item {
        TopTypeDef(td) => {
          let loc = fmt_loc(
            file,
            td.tycon_loc.start.lnum,
            td.tycon_loc.start.cnum - td.tycon_loc.start.bol + 1,
          )
          if type_decls.contains(td.tycon) {
            fail_lift(loc, "duplicate type declaration `\{td.tycon}`")
          }
          let is_struct = td.components is Record(..)
          let hol_attr = parse_decl_hol_attrs(
            td.attrs,
            loc,
            td.tycon,
            is_struct,
          )
          if hol_attr.is_spec && is_primary {
            spec_roots.push(td.tycon)
          }
          if hol_attr.hol_name is Some(hn) {
            attr_renames[td.tycon] = (hn, loc)
          }
          if hol_attr.ctor_name is Some(cn) {
            attr_renames["\{td.tycon}::Mk"] = (cn, loc)
          }
          type_decls[td.tycon] = (loc, file, td)
          for alias_n in collect_alias_attr_names(td.attrs) {
            using_aliases[alias_n] = loc
          }
          match td.components {
            Variant(constrs) =>
              for c in constrs {
                let cloc = fmt_loc(
                  file,
                  c.loc.start.lnum,
                  c.loc.start.cnum - c.loc.start.bol + 1,
                )
                let cname = c.name.name
                if parse_member_hol_attrs(
                    c.attrs,
                    cloc,
                    "\{td.tycon}::\{cname}",
                  )
                  is Some(rn) {
                  attr_renames["\{td.tycon}::\{cname}"] = (rn, cloc)
                }
                match ctor_owners.get(cname) {
                  Some(arr) => if !arr.contains(td.tycon) { arr.push(td.tycon) }
                  None => ctor_owners[cname] = [td.tycon]
                }
              }
            Record(fields~, ..) =>
              for f in fields {
                let floc = fmt_loc(
                  file,
                  f.loc.start.lnum,
                  f.loc.start.cnum - f.loc.start.bol + 1,
                )
                let fname = f.name.label
                if parse_member_hol_attrs(f.attrs, floc, "\{td.tycon}.\{fname}")
                  is Some(rn) {
                  attr_renames["\{td.tycon}.\{fname}"] = (rn, floc)
                }
              }
            Error(EnumPayload(constrs)) =>
              for c in constrs {
                let cloc = fmt_loc(
                  file,
                  c.loc.start.lnum,
                  c.loc.start.cnum - c.loc.start.bol + 1,
                )
                reject_hol_attrs(
                  c.attrs,
                  cloc,
                  "error constructor `\{td.tycon}::\{c.name.name}`",
                )
              }
            _ => ()
          }
          order_types.push(td.tycon)
          if is_primary {
            primary_types.push(td.tycon)
          }
        }
        TopLetDef(binder~, attrs~, loc~, ..) => {
          let sloc = fmt_loc(
            file,
            loc.start.lnum,
            loc.start.cnum - loc.start.bol + 1,
          )
          if const_decls.contains(binder.name) ||
            func_decls.contains(binder.name) {
            fail_lift(sloc, "duplicate declaration `\{binder.name}`")
          }
          let hol_attr = parse_decl_hol_attrs(attrs, sloc, binder.name, false)
          if hol_attr.is_spec && is_primary {
            spec_roots.push(binder.name)
          }
          if hol_attr.hol_name is Some(hn) {
            attr_renames[binder.name] = (hn, sloc)
          }
          for alias_n in collect_alias_attr_names(attrs) {
            using_aliases[alias_n] = sloc
          }
          const_decls[binder.name] = (sloc, file, item)
          order_consts.push(binder.name)
          if is_primary {
            primary_consts.push(binder.name)
          }
        }
        TopFuncDef(fun_decl~, decl_body~, loc~, ..) => {
          let sloc = fmt_loc(
            file,
            loc.start.lnum,
            loc.start.cnum - loc.start.bol + 1,
          )
          let name = fun_decl.name.name
          if fun_decl.type_name is None {
            if func_decls.contains(name) || const_decls.contains(name) {
              fail_lift(sloc, "duplicate declaration `\{name}`")
            }
            let hol_attr = parse_decl_hol_attrs(
              fun_decl.attrs,
              sloc,
              name,
              false,
            )
            if hol_attr.is_spec && is_primary {
              spec_roots.push(name)
            }
            if hol_attr.hol_name is Some(hn) {
              attr_renames[name] = (hn, sloc)
            }
            for alias_n in collect_alias_attr_names(fun_decl.attrs) {
              using_aliases[alias_n] = sloc
            }
            func_decls[name] = (sloc, fun_decl, decl_body, file)
            order_fns.push(name)
            if is_primary {
              primary_fns.push(name)
            }
          } else {
            reject_hol_attrs(fun_decl.attrs, sloc, "method `\{name}`")
          }
        }
        TopImpl(self_ty~, trait_~, attrs~, loc~, ..) => {
          let sloc = fmt_loc(
            file,
            loc.start.lnum,
            loc.start.cnum - loc.start.bol + 1,
          )
          reject_hol_attrs(attrs, sloc, "trait `impl`")
          if trait_.name is Ident(name="Eq") || trait_.name is Dot(id="Eq", ..) {
            if self_ty is Some(Name(constr_id={ id: Ident(name=tn), .. }, ..)) {
              custom_eq_types[tn] = true
            }
          }
        }
        TopUsing(names~, attrs~, loc~, ..) => {
          let sloc = fmt_loc(
            file,
            loc.start.lnum,
            loc.start.cnum - loc.start.bol + 1,
          )
          reject_hol_attrs(attrs, sloc, "`using` declaration")
          for pair in names {
            let at = pair.0
            using_aliases[at.binder.name] = sloc
          }
        }
        TopTest(attrs~, loc~, ..) => {
          let sloc = fmt_loc(
            file,
            loc.start.lnum,
            loc.start.cnum - loc.start.bol + 1,
          )
          reject_hol_attrs(attrs, sloc, "test block")
        }
        TopTrait(tr) => {
          let sloc = fmt_loc(
            file,
            tr.loc.start.lnum,
            tr.loc.start.cnum - tr.loc.start.bol + 1,
          )
          reject_hol_attrs(tr.attrs, sloc, "trait `\{tr.name.name}`")
          for m in tr.methods {
            let mloc = fmt_loc(
              file,
              m.loc.start.lnum,
              m.loc.start.cnum - m.loc.start.bol + 1,
            )
            reject_hol_attrs(
              m.attrs,
              mloc,
              "trait method `\{tr.name.name}::\{m.name.name}`",
            )
          }
        }
        TopView(attrs~, view_constrs~, view_type_name~, loc~, ..) => {
          let sloc = fmt_loc(
            file,
            loc.start.lnum,
            loc.start.cnum - loc.start.bol + 1,
          )
          reject_hol_attrs(attrs, sloc, "view `\{view_type_name}`")
          for c in view_constrs {
            let cloc = fmt_loc(
              file,
              c.loc.start.lnum,
              c.loc.start.cnum - c.loc.start.bol + 1,
            )
            reject_hol_attrs(
              c.attrs,
              cloc,
              "view constructor `\{view_type_name}::\{c.name.name}`",
            )
          }
        }
        TopImplRelation(attrs~, loc~, ..) => {
          let sloc = fmt_loc(
            file,
            loc.start.lnum,
            loc.start.cnum - loc.start.bol + 1,
          )
          reject_hol_attrs(attrs, sloc, "impl relation")
        }
        TopExtend(attrs~, loc~, ..) => {
          let sloc = fmt_loc(
            file,
            loc.start.lnum,
            loc.start.cnum - loc.start.bol + 1,
          )
          reject_hol_attrs(attrs, sloc, "`extend` declaration")
        }
        TopExpr(..) | TopImport(..) => ()
      }
    }
  }
  {
    type_decls,
    ctor_owners,
    using_aliases,
    const_decls,
    func_decls,
    custom_eq_types,
    spec_roots,
    attr_renames,
    order_types,
    order_consts,
    order_fns,
    primary_types,
    primary_consts,
    primary_fns,
  }
}

///|
fn collect_type_deps(ty : @syntax.Type, out : Array[String]) -> Unit {
  match ty {
    Name(constr_id~, tys~, ..) => {
      if constr_id.id is Ident(name~) && !out.contains(name) {
        out.push(name)
      }
      for t in tys {
        collect_type_deps(t, out)
      }
    }
    Option(ty=inner, ..) => collect_type_deps(inner, out)
    Tuple(tys~, ..) =>
      for t in tys {
        collect_type_deps(t, out)
      }
    Arrow(args~, res~, ..) => {
      for a in args {
        collect_type_deps(a, out)
      }
      collect_type_deps(res, out)
    }
    _ => ()
  }
}

///|
fn collect_pat_binders(p : @syntax.Pattern, out : Array[String]) -> Unit {
  match p {
    Var(b) => if !out.contains(b.name) { out.push(b.name) }
    Constraint(pat~, ..) | Alias(pat~, ..) => collect_pat_binders(pat, out)
    Tuple(pats~, ..) =>
      for sub in pats {
        collect_pat_binders(sub, out)
      }
    Constr(args=Some(xs), ..) =>
      for a in xs {
        collect_pat_binders(a.pat, out)
      }
    _ => ()
  }
}

///|
/// Collect type dependencies referenced inside pattern type constraints (P0-1).
fn collect_pat_type_deps(p : @syntax.Pattern, out : Array[String]) -> Unit {
  match p {
    Constraint(pat~, ty~, ..) => {
      collect_type_deps(ty, out)
      collect_pat_type_deps(pat, out)
    }
    Alias(pat~, ..) => collect_pat_type_deps(pat, out)
    Tuple(pats~, ..) =>
      for sub in pats {
        collect_pat_type_deps(sub, out)
      }
    Constr(args=Some(xs), ..) =>
      for a in xs {
        collect_pat_type_deps(a.pat, out)
      }
    _ => ()
  }
}

///|
/// Scope-aware free identifier collector (does not treat shadowed local
/// variables as global dependencies).
fn collect_expr_refs(
  e : @syntax.Expr,
  bound : Array[String],
  out : Array[String],
) -> Unit {
  match e {
    Ident(id~, ..) =>
      if id.name is Ident(name~) && !bound.contains(name) && !out.contains(name) {
        out.push(name)
      }
    Constr(constr~, ..) =>
      match constr.extra_info {
        NoExtraInfo => {
          let cname = constr.name.name
          if !bound.contains(cname) && !out.contains(cname) {
            out.push(cname)
          }
        }
        TypeName({ name: Ident(name=tn), .. }) =>
          if !out.contains(tn) {
            out.push(tn)
          }
        _ => ()
      }
    Apply(func~, args~, ..) => {
      collect_expr_refs(func, bound, out)
      for a in args {
        collect_expr_refs(a.value, bound, out)
      }
    }
    Infix(lhs~, rhs~, ..) => {
      collect_expr_refs(lhs, bound, out)
      collect_expr_refs(rhs, bound, out)
    }
    Unary(expr~, ..) | Group(expr~, ..) | Field(record=expr, ..) =>
      collect_expr_refs(expr, bound, out)
    Constraint(expr~, ty~, ..) => {
      collect_expr_refs(expr, bound, out)
      collect_type_deps(ty, out)
    }
    If(cond~, ifso~, ifnot~, ..) => {
      collect_expr_refs(cond, bound, out)
      collect_expr_refs(ifso, bound, out)
      if ifnot is Some(el) {
        collect_expr_refs(el, bound, out)
      }
    }
    Let(pattern~, expr~, body~, ..) => {
      collect_pat_type_deps(pattern, out)
      collect_expr_refs(expr, bound, out)
      let inner = bound.copy()
      collect_pat_binders(pattern, inner)
      collect_expr_refs(body, inner, out)
    }
    Tuple(exprs~, ..) | Array(exprs~, ..) =>
      for x in exprs {
        collect_expr_refs(x, bound, out)
      }
    Match(expr~, cases~, ..) => {
      collect_expr_refs(expr, bound, out)
      for c in cases {
        collect_pat_type_deps(c.pattern, out)
        let inner = bound.copy()
        collect_pat_binders(c.pattern, inner)
        collect_expr_refs(c.body, inner, out)
      }
    }
    Record(type_name~, fields~, ..) => {
      if type_name is Some(tn) && tn.name is Ident(name~) && !out.contains(name) {
        out.push(name)
      }
      for f in fields {
        collect_expr_refs(f.expr, bound, out)
      }
    }
    Function(func~, ..) => {
      let inner = bound.copy()
      for p in func.parameters {
        match p {
          Positional(binder~, ty~) => {
            if !inner.contains(binder.name) {
              inner.push(binder.name)
            }
            if ty is Some(t) {
              collect_type_deps(t, out)
            }
          }
          DiscardPositional(ty=Some(t), ..) => collect_type_deps(t, out)
          _ => ()
        }
      }
      if func.return_type is Some(rt) {
        collect_type_deps(rt, out)
      }
      collect_expr_refs(func.body, inner, out)
    }
    Sequence(exprs~, last_expr~, ..) => {
      for ex in exprs {
        collect_expr_refs(ex, bound, out)
      }
      collect_expr_refs(last_expr, bound, out)
    }
    _ => ()
  }
}

///|
fn topo_sort_names(
  names : Array[String],
  deps_of : Map[String, Array[String]],
  kind : String,
) -> Array[String] raise LiftError {
  let state : Map[String, Int32] = Map([]) // 0 = unvisited, 1 = visiting, 2 = done
  let sorted : Array[String] = []
  fn dfs(u : String) -> Unit raise LiftError {
    match state.get(u) {
      Some(2) => return
      Some(1) =>
        fail_lift(
          "<dependency>",
          "cyclic/mutual \{kind} dependency involving `\{u}` is not supported in v1",
        )
      _ => ()
    }
    state[u] = 1
    if deps_of.get(u) is Some(ds) {
      for d in ds {
        if d != u && names.contains(d) {
          dfs(d)
        }
      }
    }
    state[u] = 2
    sorted.push(u)
  }
  for n in names {
    dfs(n)
  }
  sorted
}

///|
fn select_and_sort(
  cat : RawCatalog,
  selection : SelectionMode,
) -> (Array[String], Array[String]) raise LiftError {
  let want_types : Map[String, Bool] = Map([])
  let want_consts : Map[String, Bool] = Map([])
  let want_fns : Map[String, Bool] = Map([])
  let queue : Array[String] = []
  match selection {
    SpecRoots => {
      if cat.spec_roots.is_empty() {
        fail_lift(
          "<select>", "no declarations marked with `#hol.spec` found in input files (annotate roots with `#hol.spec`, or pass `--select <name>` or `--all`)",
        )
      }
      for n in cat.spec_roots {
        queue.push(n)
      }
    }
    All => {
      for n in cat.primary_types {
        queue.push(n)
      }
      for n in cat.primary_consts {
        queue.push(n)
      }
      for n in cat.primary_fns {
        queue.push(n)
      }
      if queue.is_empty() {
        fail_lift("<select>", "no liftable declarations found in input files")
      }
    }
    Named(selected) => {
      if selected.is_empty() {
        fail_lift("<cli>", "no declarations selected")
      }
      for name in selected {
        if !cat.type_decls.contains(name) &&
          !cat.const_decls.contains(name) &&
          !cat.func_decls.contains(name) {
          fail_lift(
            "<cli>",
            "selected declaration `\{name}` not found in input",
          )
        }
        queue.push(name)
      }
    }
  }
  let type_deps : Map[String, Array[String]] = Map([])
  let val_deps : Map[String, Array[String]] = Map([])
  let mut idx = 0
  while idx < queue.length() {
    let cur = queue[idx]
    idx += 1
    if cat.type_decls.get(cur) is Some((_, _, td)) && !want_types.contains(cur) {
      want_types[cur] = true
      let deps : Array[String] = []
      match td.components {
        Variant(ctors) =>
          for c in ctors {
            if c.args is Some(args) {
              for a in args {
                collect_type_deps(a.ty, deps)
              }
            }
          }
        Record(fields~, ..) =>
          for f in fields {
            collect_type_deps(f.ty, deps)
          }
        _ => ()
      }
      type_deps[cur] = deps
      for d in deps {
        if cat.type_decls.contains(d) && !want_types.contains(d) {
          queue.push(d)
        }
      }
    }
    if cat.const_decls.get(cur) is Some((_, _, TopLetDef(ty~, expr~, ..))) &&
      !want_consts.contains(cur) {
      want_consts[cur] = true
      let deps : Array[String] = []
      if ty is Some(t) {
        collect_type_deps(t, deps)
      }
      collect_expr_refs(expr, [], deps)
      val_deps[cur] = deps
      for d in deps {
        if !is_builtin_ctor_spelling(d) &&
          cat.ctor_owners.get(d) is Some(owners) &&
          owners.length() == 1 {
          let owner = owners[0]
          if !want_types.contains(owner) {
            queue.push(owner)
          }
        }
        if (
            cat.type_decls.contains(d) ||
            cat.const_decls.contains(d) ||
            cat.func_decls.contains(d)
          ) &&
          !want_types.contains(d) &&
          !want_consts.contains(d) &&
          !want_fns.contains(d) {
          queue.push(d)
        }
      }
    }
    if cat.func_decls.get(cur) is Some((_, fdecl, body, _)) &&
      !want_fns.contains(cur) {
      want_fns[cur] = true
      let deps : Array[String] = []
      let pnames : Array[String] = []
      if fdecl.decl_params is Some(ps) {
        for p in ps {
          match p {
            Positional(binder~, ty=Some(t)) => {
              pnames.push(binder.name)
              collect_type_deps(t, deps)
            }
            DiscardPositional(ty=Some(t), ..) => collect_type_deps(t, deps)
            _ => ()
          }
        }
      }
      if fdecl.return_type is Some(rt) {
        collect_type_deps(rt, deps)
      }
      if body is DeclBody(expr~) {
        collect_expr_refs(expr, pnames, deps)
      }
      val_deps[cur] = deps
      for d in deps {
        if !is_builtin_ctor_spelling(d) &&
          cat.ctor_owners.get(d) is Some(owners) &&
          owners.length() == 1 {
          let owner = owners[0]
          if !want_types.contains(owner) {
            queue.push(owner)
          }
        }
        if (
            cat.type_decls.contains(d) ||
            cat.const_decls.contains(d) ||
            cat.func_decls.contains(d)
          ) &&
          !want_types.contains(d) &&
          !want_consts.contains(d) &&
          !want_fns.contains(d) {
          queue.push(d)
        }
      }
    }
  }
  let raw_types = cat.order_types.filter(n => want_types.contains(n))
  let raw_consts = cat.order_consts.filter(n => want_consts.contains(n))
  let raw_fns = cat.order_fns.filter(n => want_fns.contains(n))
  // Topologically sort types (self-recursion allowed, mutual type cycles rejected in v1)
  let sorted_types = topo_sort_names(raw_types, type_deps, "type")
  // Topologically sort constants & functions in ONE unified dependency order (Fix #8!)
  let all_vals : Array[String] = []
  for c in raw_consts {
    all_vals.push(c)
  }
  for f in raw_fns {
    all_vals.push(f)
  }
  let sorted_vals = topo_sort_names(all_vals, val_deps, "value/function")
  (sorted_types, sorted_vals)
}
