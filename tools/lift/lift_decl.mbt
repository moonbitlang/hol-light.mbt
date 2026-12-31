///|
///    never as a bare first-class value (`let again = f; again(x)`).
fn verify_no_stray_vars(
  e : LExpr,
  allowed_ids : Array[Int32],
  allow_rec_call : Bool,
  loc : String,
  decl_name : String,
) -> Unit raise LiftError {
  match e {
    BoolLit(_) | WordLit(_, _, _) | NatLit(_) | IntLit(_, _) | ConstRef(_, _) =>
      ()
    RecHead(_, _) =>
      fail_lift(
        loc,
        "indirect or first-class use of recursive function `\{decl_name}` is not supported in v1",
      )
    Var(id, name, _) =>
      if !allowed_ids.contains(id) {
        fail_lift(
          loc,
          "internal hygiene error in `\{decl_name}`: unbound variable `\{name}` on RHS",
        )
      }
    UnOp(_, sub, _)
    | Prim1(_, sub, _)
    | TupleProj(_, _, sub, _)
    | FieldGet(_, sub, _) =>
      verify_no_stray_vars(sub, allowed_ids, allow_rec_call, loc, decl_name)
    BinOp(_, l, r, _) | Prim2(_, l, r, _) => {
      verify_no_stray_vars(l, allowed_ids, allow_rec_call, loc, decl_name)
      verify_no_stray_vars(r, allowed_ids, allow_rec_call, loc, decl_name)
    }
    If(c, t, f, _) => {
      verify_no_stray_vars(c, allowed_ids, allow_rec_call, loc, decl_name)
      verify_no_stray_vars(t, allowed_ids, allow_rec_call, loc, decl_name)
      verify_no_stray_vars(f, allowed_ids, allow_rec_call, loc, decl_name)
    }
    Let(vid, _, _, rhs, body, _) => {
      verify_no_stray_vars(rhs, allowed_ids, allow_rec_call, loc, decl_name)
      let next = allowed_ids.copy()
      next.push(vid)
      verify_no_stray_vars(body, next, allow_rec_call, loc, decl_name)
    }
    Tuple(xs, _) | CtorApp(_, xs, _) =>
      for x in xs {
        verify_no_stray_vars(x, allowed_ids, allow_rec_call, loc, decl_name)
      }
    Apply(callee, args, _) => {
      if callee is RecHead(_, _) {
        if !allow_rec_call {
          fail_lift(
            loc,
            "non-structural recursive call to `\{decl_name}` is rejected in v1",
          )
        }
      } else {
        verify_no_stray_vars(
          callee, allowed_ids, allow_rec_call, loc, decl_name,
        )
      }
      for a in args {
        verify_no_stray_vars(a, allowed_ids, allow_rec_call, loc, decl_name)
      }
    }
    Lambda(ps, body, _) => {
      let next = allowed_ids.copy()
      for p in ps {
        next.push(p.0)
      }
      verify_no_stray_vars(body, next, allow_rec_call, loc, decl_name)
    }
  }
}

///|
fn merge_renames(
  attr_renames : Map[String, (String, String)],
  cli_renames : Map[String, String],
) -> Map[String, String] raise LiftError {
  let merged : Map[String, String] = Map([])
  for k, pair in attr_renames {
    merged[k] = pair.0
  }
  for k, cli_v in cli_renames {
    validate_hol_name(cli_v, "<cli>", "`--rename \{k}=\{cli_v}`")
    if attr_renames.get(k) is Some((attr_v, loc)) && attr_v != cli_v {
      fail_lift(
        loc,
        "conflicting rename for `\{k}`: attribute sets `\{attr_v}`, CLI `--rename` sets `\{cli_v}`",
      )
    }
    merged[k] = cli_v
  }
  merged
}

///|
fn lift_inputs(
  inputs : Array[(String, String)],
  prefix : String,
  selection : SelectionMode,
  cli_renames : Map[String, String],
  file_imports? : Map[String, Map[String, String]],
  sibling_inputs? : Array[(String, String)],
) -> LModule raise LiftError {
  let resolved_imports : Map[String, Map[String, String]] = match file_imports {
    Some(m) => m
    None => Map([])
  }
  let siblings : Array[(String, String)] = match sibling_inputs {
    Some(s) => s
    None => []
  }
  let cat = collect_catalog(inputs, siblings)
  let renames = merge_renames(cat.attr_renames, cli_renames)
  let (sel_types, sel_vals) = select_and_sort(cat, selection)
  // Track HOL symbol names to detect collisions (P1-4)
  let hol_type_owners : Map[String, String] = Map([])
  let hol_const_owners : Map[String, String] = Map([])
  fn claim_hol_type(
    hol : String,
    owner : String,
    loc : String,
  ) -> Unit raise LiftError {
    if hol_type_owners.get(hol) is Some(prev) {
      fail_lift(
        loc,
        "HOL type name collision: both `\{prev}` and `\{owner}` map to `\{hol}`",
      )
    }
    hol_type_owners[hol] = owner
  }
  fn claim_hol_const(
    hol : String,
    owner : String,
    loc : String,
  ) -> Unit raise LiftError {
    if hol_const_owners.get(hol) is Some(prev) {
      fail_lift(
        loc,
        "HOL constant name collision: both `\{prev}` and `\{owner}` map to `\{hol}`",
      )
    }
    hol_const_owners[hol] = owner
  }
  // Pass 1: register ADT shells (monomorphic only in v1)
  let adt_map : Map[String, LAdt] = Map([])
  for tname in sel_types {
    let (sloc, _, td) = cat.type_decls[tname]
    if has_cfg_attr(td.attrs) {
      fail_lift(
        sloc,
        "`#cfg` conditional type `\{tname}` is not supported in v1",
      )
    }
    if !td.params.is_empty() {
      fail_lift(
        sloc,
        "generic user datatype `\{tname}` is not supported in v1 HOL lifting",
      )
    }
    let hol_ty = resolve_hol_name(prefix, tname, renames)
    validate_hol_name(hol_ty, sloc, "lifted type `\{tname}`")
    claim_hol_type(hol_ty, tname, sloc)
    let is_struct = td.components is Record(..)
    adt_map[tname] = {
      mbt_name: tname,
      hol_name: hol_ty,
      is_struct,
      has_derived_eq: has_derived_eq(td),
      ctors: [],
      field_names: [],
      field_hol_names: [],
      source_loc: sloc,
    }
  }
  // Pass 2: resolve ADT constructor/field types (per-ADT, allowing shared ctor names across distinct enums!)
  let adts : Array[LAdt] = []
  for tname in sel_types {
    let (sloc, file, td) = cat.type_decls[tname]
    let shell = adt_map[tname]
    match td.components {
      Variant(constrs) => {
        let ctors : Array[LCtor] = []
        for c in constrs {
          let arg_tys : Array[LType] = []
          if c.args is Some(args) {
            for a in args {
              if a.mut_ {
                fail_lift(
                  sloc,
                  "mutable constructor field in `\{tname}::\{c.name.name}` is not supported",
                )
              }
              if a.label is Some(lbl) {
                fail_lift(
                  sloc,
                  "labeled constructor field `\{lbl.name}~` in `\{tname}::\{c.name.name}` is not supported in v1",
                )
              }
              arg_tys.push(
                resolve_type(
                  a.ty,
                  file,
                  adt_map,
                  resolved_imports,
                  cat.using_aliases,
                ),
              )
            }
          }
          if cat.attr_renames.get("\{tname}::\{c.name.name}")
            is Some((attr_v, attr_loc)) &&
            cli_renames.get(c.name.name) is Some(cli_v) &&
            cli_v != attr_v {
            fail_lift(
              attr_loc,
              "conflicting rename for `\{tname}::\{c.name.name}`: attribute sets `\{attr_v}`, CLI `--rename \{c.name.name}=\{cli_v}` sets `\{cli_v}`",
            )
          }
          let ctor_hol = resolve_ctor_hol_name(
            prefix,
            tname,
            c.name.name,
            renames,
          )
          validate_hol_name(
            ctor_hol,
            sloc,
            "lifted constructor `\{tname}::\{c.name.name}`",
          )
          claim_hol_const(ctor_hol, "\{tname}::\{c.name.name}", sloc)
          ctors.push({
            mbt_name: c.name.name,
            hol_name: ctor_hol,
            arg_types: arg_tys,
          })
        }
        let full : LAdt = { ..shell, ctors, }
        adt_map[tname] = full
        adts.push(full)
      }
      Record(fields~, ..) => {
        let fnames : Array[String] = []
        let fhols : Array[String] = []
        let ftys : Array[LType] = []
        for f in fields {
          if f.mut_ {
            fail_lift(
              sloc,
              "mutable struct field `\{tname}.\{f.name.label}` is not supported in HOL lifting",
            )
          }
          fnames.push(f.name.label)
          ftys.push(
            resolve_type(
              f.ty,
              file,
              adt_map,
              resolved_imports,
              cat.using_aliases,
            ),
          )
          let proj_hol = resolve_field_proj_name(
            prefix,
            tname,
            f.name.label,
            renames,
          )
          validate_hol_name(
            proj_hol,
            sloc,
            "lifted struct field `\{tname}.\{f.name.label}`",
          )
          claim_hol_const(proj_hol, "\{tname}.\{f.name.label}", sloc)
          fhols.push(proj_hol)
        }
        if cat.attr_renames.get("\{tname}::Mk") is Some((attr_v, attr_loc)) &&
          cli_renames.get("Mk") is Some(cli_v) &&
          cli_v != attr_v {
          fail_lift(
            attr_loc,
            "conflicting rename for `\{tname}::Mk`: attribute sets `\{attr_v}`, CLI `--rename Mk=\{cli_v}` sets `\{cli_v}`",
          )
        }
        let mk_hol = resolve_ctor_hol_name(prefix, tname, "Mk", renames)
        validate_hol_name(
          mk_hol,
          sloc,
          "lifted struct constructor `\{tname}::Mk`",
        )
        claim_hol_const(mk_hol, "\{tname}::Mk", sloc)
        let mk_ctor : LCtor = {
          mbt_name: tname,
          hol_name: mk_hol,
          arg_types: ftys,
        }
        let full : LAdt = {
          ..shell,
          ctors: [mk_ctor],
          field_names: fnames,
          field_hol_names: fhols,
        }
        adt_map[tname] = full
        adts.push(full)
      }
      _ =>
        fail_lift(
          sloc,
          "only `enum` and immutable `struct` types are supported in v1 HOL lifting (`\{tname}`)",
        )
    }
  }
  // Pass 3: validate headers and claim all HOL value names in one pass
  let const_map : Map[String, LConst] = Map([])
  let fn_sigs : Map[String, (String, Array[LType], LType)] = Map([])
  let pre_fn_sigs : Map[String, (String, Array[LType], LType)] = Map([])
  let const_meta : Map[String, (String, LType)] = Map([])
  for vname in sel_vals {
    if cat.const_decls.get(vname) is Some((sloc, file, item)) {
      guard item is TopLetDef(binder~, ty~, attrs~, ..) else { continue }
      if has_cfg_attr(attrs) {
        fail_lift(
          sloc,
          "`#cfg` conditional constant `\{vname}` is not supported in v1",
        )
      }
      guard ty is Some(ann) else {
        fail_lift(
          sloc,
          "top-level `\{vname}` requires an explicit type annotation",
        )
        continue
      }
      let lty = resolve_type(
        ann,
        file,
        adt_map,
        resolved_imports,
        cat.using_aliases,
      )
      let hol_c = resolve_hol_name(prefix, binder.name, renames)
      validate_hol_name(hol_c, sloc, "lifted constant `\{binder.name}`")
      claim_hol_const(hol_c, binder.name, sloc)
      const_meta[vname] = (hol_c, lty)
    } else if cat.func_decls.get(vname) is Some((sloc, fdecl, _, file)) {
      if has_cfg_attr(fdecl.attrs) {
        fail_lift(
          sloc,
          "`#cfg` conditional function `\{vname}` is not supported in v1",
        )
      }
      if fdecl.is_async is Some(_) {
        fail_lift(sloc, "async function `\{vname}` is not supported")
      }
      match fdecl.error_type {
        NoErrorType | Noraise(_) => ()
        _ =>
          fail_lift(
            sloc,
            "fallible (`raise`) function `\{vname}` is not supported in v1 HOL lifting",
          )
      }
      if !fdecl.quantifiers.is_empty() {
        fail_lift(
          sloc,
          "generic user function `\{vname}` is not supported in v1 HOL lifting",
        )
      }
      let ptys : Array[LType] = []
      if fdecl.decl_params is Some(ps) {
        for p in ps {
          match p {
            Positional(ty=Some(t), ..) =>
              ptys.push(
                resolve_type(
                  t,
                  file,
                  adt_map,
                  resolved_imports,
                  cat.using_aliases,
                ),
              )
            _ =>
              fail_lift(
                sloc,
                "function `\{vname}` parameters must be explicitly typed positional binders",
              )
          }
        }
      }
      guard fdecl.return_type is Some(rt) else {
        fail_lift(sloc, "function `\{vname}` requires an explicit return type")
        continue
      }
      let rty = resolve_type(
        rt,
        file,
        adt_map,
        resolved_imports,
        cat.using_aliases,
      )
      let hol_fn = resolve_hol_name(prefix, vname, renames)
      validate_hol_name(hol_fn, sloc, "lifted function `\{vname}`")
      claim_hol_const(hol_fn, vname, sloc)
      pre_fn_sigs[vname] = (hol_fn, ptys, rty)
    }
  }
  let pkg_types : Map[String, Bool] = Map([])
  for tn, _ in cat.type_decls {
    pkg_types[tn] = true
  }
  let base_env : LiftEnv = {
    prefix,
    renames,
    file_imports: resolved_imports,
    using_aliases: cat.using_aliases,
    pkg_types,
    pkg_ctors: cat.ctor_owners,
    adts: adt_map,
    custom_eq_types: cat.custom_eq_types,
    consts: const_map,
    fn_sigs,
  }
  // Pass 4: lift all constants and functions in ONE unified topological order (Fix #8!)
  let values : Array[LValueDecl] = []
  for vname in sel_vals {
    if cat.const_decls.get(vname) is Some((sloc, file, item)) {
      guard item is TopLetDef(binder~, expr~, ..) else { continue }
      let (hol_c, lty) = const_meta[vname]
      let alloc = BinderAlloc::new()
      alloc.reserve(hol_c)
      let lval = check_expr(
        expr,
        file,
        base_env,
        alloc,
        Map([]),
        lty,
        None,
        sloc,
      )
      verify_no_stray_vars(lval, [], false, sloc, vname)
      let lc : LConst = {
        mbt_name: binder.name,
        hol_name: hol_c,
        ty: lty,
        value: lval,
        source_loc: sloc,
      }
      const_map[vname] = lc
      values.push(ConstDecl(lc))
    } else if cat.func_decls.get(vname) is Some((sloc, fdecl, decl_body, file)) {
      let fname = vname
      let (hol_name, ptys, rty) = pre_fn_sigs[fname]
      // Expose `fname` only for self-recursion via `RecHead` while lifting its body
      fn_sigs[fname] = (hol_name, ptys, rty)
      guard decl_body is DeclBody(expr=body_expr) else {
        fail_lift(sloc, "function `\{fname}` has no MoonBit body to lift")
        continue
      }
      let alloc = BinderAlloc::new()
      // Fix #5: reserve the HOL definition head before allocating ANY parameter, pattern binder, or local!
      alloc.reserve(hol_name)
      let params : Array[(Int32, String, LType)] = []
      let param_mbt_names : Array[String] = []
      let locals : Map[String, LocalBinding] = Map([])
      let mut pidx = 0
      if fdecl.decl_params is Some(ps) {
        for p in ps {
          if p is Positional(binder~, ..) {
            let (vid, hname) = alloc.fresh(binder.name)
            params.push((vid, hname, ptys[pidx]))
            param_mbt_names.push(binder.name)
            locals[binder.name] = BoundVar(vid, hname, ptys[pidx])
            pidx += 1
          }
        }
      }
      let lifted_body : LFnBody = match body_expr {
        Match(
          expr=Ident(id={ name: Ident(name=scrut), .. }, ..),
          cases~,
          loc=mloc,
          ..
        ) => {
          let msloc = fmt_loc(
            file,
            mloc.start.lnum,
            mloc.start.cnum - mloc.start.bol + 1,
          )
          let mut match_pidx : Int32 = -1
          for i, pname in param_mbt_names {
            if pname == scrut {
              match_pidx = i
            }
          }
          if match_pidx < 0 {
            fail_lift(
              msloc,
              "`match` scrutinee `\{scrut}` must be a function parameter in v1",
            )
          }
          let scrut_ty = params[match_pidx].2
          // Determine target: user enum, built-in List[T], or built-in Option[T]
          let (rec_target, expected_ctors) : (
            LRecTarget,
            Array[(String, String, Bool, Array[LType])], // (mbt_name, hol_name, is_builtin, arg_tys)
          ) = match scrut_ty {
            Adt(adt_name) => {
              guard adt_map.get(adt_name) is Some(adt) && !adt.is_struct else {
                fail_lift(
                  msloc, "`match` scrutinee must have an `enum`, `List`, or `Option` type",
                )
                continue
              }
              (
                UserEnum(adt_name),
                adt.ctors.map(c => (c.mbt_name, c.hol_name, false, c.arg_types)),
              )
            }
            List(et) =>
              (
                BuiltinList(et),
                [
                  ("Empty", "NIL", true, []),
                  ("More", "CONS", true, [et, List(et)]),
                ],
              )
            Option(et) =>
              (
                BuiltinOption(et),
                [("None", "NONE", true, []), ("Some", "SOME", true, [et])],
              )
            _ => {
              fail_lift(
                msloc, "`match` scrutinee must have an `enum`, `List`, or `Option` type",
              )
              continue
            }
          }
          let arms : Array[LMatchArm] = []
          let seen : Map[String, Bool] = Map([])
          for c in cases {
            if c.guard_ is Some(_) {
              fail_lift(msloc, "`match` guards are not supported in v1")
            }
            guard c.pattern is Constr(constr~, args~, is_open~, ..) else {
              fail_lift(
                msloc, "only constructor patterns are supported in top-level `match` in v1",
              )
              continue
            }
            if is_open {
              fail_lift(
                msloc, "open `..` constructor patterns are not supported",
              )
            }
            let cname = constr.name.name
            let qual = validate_constr_qualifier(
              constr, resolved_imports, file, msloc,
            )
            match (rec_target, qual) {
              (_, Unqualified) => ()
              (BuiltinList(_), ListPkg) | (BuiltinList(_), EnumType("List")) =>
                ()
              (BuiltinOption(_), EnumType("Option")) => ()
              (UserEnum(adt_n), EnumType(tn)) if tn == adt_n => ()
              _ =>
                fail_lift(
                  msloc,
                  "constructor pattern `\{cname}` has invalid qualifier for matched type",
                )
            }
            if seen.contains(cname) {
              fail_lift(msloc, "duplicate match arm for constructor `\{cname}`")
            }
            let mut found_ctor : (String, String, Bool, Array[LType])? = None
            for ec in expected_ctors {
              if ec.0 == cname {
                found_ctor = Some(ec)
              }
            }
            guard found_ctor is Some((_, ctor_hol, is_builtin, ctor_arg_tys)) else {
              fail_lift(
                msloc,
                "constructor `\{cname}` does not belong to matched type `\{@debug.to_string(scrut_ty)}`",
              )
              continue
            }
            seen[cname] = true
            let raw_pat_args : Array[@syntax.ConstrPatArg] = match args {
              Some(xs) => xs.to_array()
              None => []
            }
            if raw_pat_args.length() != ctor_arg_tys.length() {
              fail_lift(
                msloc,
                "constructor `\{cname}` expects \{ctor_arg_tys.length()} pattern arg(s), got \{raw_pat_args.length()}",
              )
            }
            // P0-5: Reject labeled constructor patterns on user enums; resolve `@list.More(_, tail=...)` explicitly!
            let ordered_pats : Array[@syntax.Pattern] = []
            if is_builtin && cname == "More" {
              // Position 0: head (positional); Position 1: tail (labelled `tail` or positional)
              let p0 = match raw_pat_args[0].kind {
                Positional => raw_pat_args[0].pat
                _ => {
                  fail_lift(msloc, "`More` first pattern must be positional")
                  raw_pat_args[0].pat
                }
              }
              let p1 = match raw_pat_args[1].kind {
                Labelled(lbl) | LabelledPun(lbl) if lbl.name == "tail" =>
                  raw_pat_args[1].pat
                Positional => raw_pat_args[1].pat
                _ => {
                  fail_lift(msloc, "`More` second pattern must be `tail=...`")
                  raw_pat_args[1].pat
                }
              }
              ordered_pats.push(p0)
              ordered_pats.push(p1)
            } else {
              for pa in raw_pat_args {
                match pa.kind {
                  Positional => ordered_pats.push(pa.pat)
                  _ =>
                    fail_lift(
                      msloc,
                      "labeled constructor pattern in `\{cname}` is not supported in v1",
                    )
                }
              }
            }
            // Match arms become separately quantified equations. Share the
            // reserved head/parameter names, but not sibling arm binders.
            let arm_alloc = { ..alloc, used_names: alloc.used_names.copy(), }
            let binders : Array[(Int32, String, LType)] = []
            let subterm_ids : Array[Int32] = []
            let arm_locals = locals.copy()
            let arm_pat_names : Map[String, Bool] = Map([])
            let reconstructed_args : Array[LExpr] = []
            for i, pat in ordered_pats {
              let bty = ctor_arg_tys[i]
              match pat {
                Var(b) => {
                  if arm_pat_names.contains(b.name) {
                    fail_lift(
                      msloc,
                      "non-linear pattern: duplicate binder `\{b.name}` in `\{cname}`",
                    )
                  }
                  arm_pat_names[b.name] = true
                  let (vid, hname) = arm_alloc.fresh(b.name)
                  binders.push((vid, hname, bty))
                  arm_locals[b.name] = BoundVar(vid, hname, bty)
                  reconstructed_args.push(Var(vid, hname, bty))
                  if bty == scrut_ty {
                    subterm_ids.push(vid)
                  }
                }
                Any(_) => {
                  let (vid, hname) = arm_alloc.fresh("wild")
                  binders.push((vid, hname, bty))
                  reconstructed_args.push(Var(vid, hname, bty))
                }
                _ =>
                  fail_lift(
                    msloc, "only variable or `_` constructor sub-patterns are supported in v1",
                  )
              }
            }
            // P1-1: Reconstruct matched scrutinee inside the arm unless shadowed by a pattern binder!
            if !arm_pat_names.contains(scrut) {
              arm_locals[scrut] = ScrutineeAlias(
                CtorApp(ctor_hol, reconstructed_args, scrut_ty),
              )
            }
            let arm_body = check_expr(
              c.body,
              file,
              base_env,
              arm_alloc,
              arm_locals,
              rty,
              Some({ fn_mbt: fname, param_idx: match_pidx, subterm_ids, }),
              msloc,
            )
            alloc.next_id = arm_alloc.next_id
            // P1-1 & Fix #9: Verify RHS free-variable and strict RecHead invariants!
            let allowed_ids : Array[Int32] = []
            for pi, p in params {
              if pi != match_pidx {
                allowed_ids.push(p.0)
              }
            }
            for b in binders {
              allowed_ids.push(b.0)
            }
            verify_no_stray_vars(arm_body, allowed_ids, true, msloc, fname)
            arms.push({
              ctor_hol_name: ctor_hol,
              ctor_is_builtin: is_builtin,
              binders,
              body: arm_body,
            })
          }
          // Check exhaustiveness
          for ec in expected_ctors {
            if !seen.contains(ec.0) {
              fail_lift(
                msloc,
                "non-exhaustive `match`: missing constructor `\{ec.0}`",
              )
            }
          }
          MatchOnParam(match_pidx, rec_target, arms)
        }
        _ => {
          let le = check_expr(
            body_expr,
            file,
            base_env,
            alloc,
            locals,
            rty,
            Some({ fn_mbt: fname, param_idx: -1, subterm_ids: [], }),
            sloc,
          )
          verify_no_stray_vars(le, params.map(p => p.0), false, sloc, fname)
          Direct(le)
        }
      }
      values.push(
        FnDecl({
          mbt_name: fname,
          hol_name,
          params,
          ret_ty: rty,
          body: lifted_body,
          source_loc: sloc,
        }),
      )
    }
  }
  { adts, values, }
}
