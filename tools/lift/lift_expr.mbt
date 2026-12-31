///|
/// verifies that the inferred expression type equals `ty` exactly.
fn check_expr(
  e : @syntax.Expr,
  file : String,
  env : LiftEnv,
  alloc : BinderAlloc,
  locals : Map[String, LocalBinding],
  expected : LType,
  rec_spec : RecSpec?,
  loc : String,
) -> LExpr raise LiftError {
  let res = lift_expr(e, file, env, alloc, locals, Some(expected), rec_spec)
  let actual = expr_type(res)
  if actual != expected {
    fail_lift(
      loc,
      "type mismatch: expected `\{@debug.to_string(expected)}`, got `\{@debug.to_string(actual)}`",
    )
  }
  res
}

///|
fn lift_expr(
  e : @syntax.Expr,
  file : String,
  env : LiftEnv,
  alloc : BinderAlloc,
  locals : Map[String, LocalBinding],
  expected : LType?,
  rec_spec : RecSpec?,
) -> LExpr raise LiftError {
  match e {
    Group(expr~, ..) =>
      lift_expr(expr, file, env, alloc, locals, expected, rec_spec)
    Constraint(expr~, ty~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      let target = resolve_type(
        ty,
        file,
        env.adts,
        env.file_imports,
        env.using_aliases,
      )
      let res = check_expr(
        expr, file, env, alloc, locals, target, rec_spec, sloc,
      )
      if expected is Some(exp) && exp != target {
        fail_lift(
          sloc,
          "type annotation `\{@debug.to_string(target)}` does not match expected type `\{@debug.to_string(exp)}`",
        )
      }
      res
    }
    Constant(c~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      match c {
        Bool(b) => BoolLit(b)
        Int(s) => {
          let v = decode_bigint_string(s, sloc)
          match expected {
            Some(Word(bits, signed)) =>
              decode_word_value(v, bits, signed, s, sloc)
            Some(Nat) => {
              fail_lift(
                sloc,
                "bare integer literal `\{s}` is not a `@hol_model.Nat`; use `@hol_model.nat(...)`",
              )
              NatLit("0")
            }
            Some(BigInt) =>
              if v < 0N {
                IntLit((-v).to_string(), true)
              } else {
                IntLit(v.to_string(), false)
              }
            _ => decode_word_value(v, 32, true, s, sloc)
          }
        }
        UInt(s) => {
          let v = decode_bigint_string(s, sloc)
          decode_word_value(v, 32, false, s, sloc)
        }
        Int64(s) => {
          let v = decode_bigint_string(s, sloc)
          decode_word_value(v, 64, true, s, sloc)
        }
        UInt64(s) => {
          let v = decode_bigint_string(s, sloc)
          decode_word_value(v, 64, false, s, sloc)
        }
        BigInt(s) => {
          let v = decode_bigint_string(s, sloc)
          if v < 0N {
            IntLit((-v).to_string(), true)
          } else {
            IntLit(v.to_string(), false)
          }
        }
        Byte(s) => decode_byte_literal(s, sloc)
        _ => {
          fail_lift(sloc, "unsupported literal constant in HOL lifting")
          BoolLit(false)
        }
      }
    }
    Ident(id~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      let name = match id.name {
        Ident(name~) => name
        Dot(pkg~, id~) => {
          fail_lift(sloc, "unsupported qualified identifier `@\{pkg}.\{id}`")
          ""
        }
      }
      if locals.get(name) is Some(binding) {
        match binding {
          BoundVar(vid, hname, ty) => Var(vid, hname, ty)
          ScrutineeAlias(reconstructed) => reconstructed
        }
      } else if env.using_aliases.get(name) is Some(uloc) {
        fail_lift(
          sloc,
          "identifier `\{name}` is imported via `using` at \{uloc}, which is not supported in HOL lifting",
        )
        BoolLit(false)
      } else if env.consts.get(name) is Some(c) {
        ConstRef(c.hol_name, c.ty)
      } else if env.fn_sigs.get(name) is Some((hol_fn, ptys, rty)) {
        let fty = Fun(ptys, rty)
        match rec_spec {
          Some(rs) if rs.fn_mbt == name => RecHead(hol_fn, fty)
          _ => ConstRef(hol_fn, fty)
        }
      } else {
        fail_lift(sloc, "unknown identifier `\{name}`")
        BoolLit(false)
      }
    }
    Constr(constr~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      let cname = constr.name.name
      let qual = validate_constr_qualifier(constr, env.file_imports, file, sloc)
      // Uppercase top-level constants parse as `Constr` in MoonBit syntax (unqualified only!).
      if qual is Unqualified && env.consts.get(cname) is Some(c) {
        return ConstRef(c.hol_name, c.ty)
      }
      match resolve_ctor(cname, qual, expected, env, sloc) {
        BuiltinNone(inner) => CtorApp("NONE", [], Option(inner))
        BuiltinEmpty(inner) => CtorApp("NIL", [], List(inner))
        UserCtor(adt, ctor) => {
          if !ctor.arg_types.is_empty() {
            fail_lift(
              sloc,
              "constructor `\{cname}` expects \{ctor.arg_types.length()} argument(s)",
            )
          }
          CtorApp(ctor.hol_name, [], Adt(adt.mbt_name))
        }
        BuiltinSome(_) | BuiltinMore(_) => {
          fail_lift(sloc, "constructor `\{cname}` expects arguments")
          BoolLit(false)
        }
      }
    }
    Unary(op~, expr~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      let op_name = match op.name {
        Ident(name~) => name
        _ => ""
      }
      if op_name == "-" {
        match expr {
          Constant(c=Int(s), ..) => {
            let v = -decode_bigint_string(s, sloc)
            return match expected {
              Some(Word(bits, signed)) =>
                decode_word_value(v, bits, signed, "-" + s, sloc)
              Some(BigInt) =>
                if v < 0N {
                  IntLit((-v).to_string(), true)
                } else {
                  IntLit(v.to_string(), false)
                }
              Some(Nat) => {
                fail_lift(sloc, "unary `-` is not valid on `Nat`")
                NatLit("0")
              }
              _ => decode_word_value(v, 32, true, "-" + s, sloc)
            }
          }
          Constant(c=Int64(s), ..) => {
            let v = -decode_bigint_string(s, sloc)
            return decode_word_value(v, 64, true, "-" + s, sloc)
          }
          Constant(c=BigInt(s), ..) => {
            let v = -decode_bigint_string(s, sloc)
            return if v < 0N {
              IntLit((-v).to_string(), true)
            } else {
              IntLit(v.to_string(), false)
            }
          }
          _ => ()
        }
        let sub = lift_expr(expr, file, env, alloc, locals, expected, rec_spec)
        match expr_type(sub) {
          Word(bits, true) => UnOp(WordNeg(bits), sub, Word(bits, true))
          BigInt => UnOp(IntNeg, sub, BigInt)
          _ => {
            fail_lift(
              sloc, "unary `-` is only supported on signed integers or `BigInt`",
            )
            BoolLit(false)
          }
        }
      } else if op_name == "!" {
        let sub = check_expr(
          expr,
          file,
          env,
          alloc,
          locals,
          Bool,
          rec_spec,
          sloc,
        )
        UnOp(BoolNot, sub, Bool)
      } else {
        fail_lift(sloc, "unsupported unary operator `\{op_name}`")
        BoolLit(false)
      }
    }
    Infix(op~, lhs~, rhs~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      let op_name = match op.name {
        Ident(name~) => name
        _ => ""
      }
      if op_name == "&&" || op_name == "||" {
        let l = check_expr(lhs, file, env, alloc, locals, Bool, rec_spec, sloc)
        let r = check_expr(rhs, file, env, alloc, locals, Bool, rec_spec, sloc)
        return BinOp(if op_name == "&&" { BoolAnd } else { BoolOr }, l, r, Bool)
      }
      // Shift operators: MoonBit always takes `Int32` on RHS regardless of LHS word width/signedness!
      if op_name == "<<" || op_name == ">>" {
        let l = lift_expr(lhs, file, env, alloc, locals, expected, rec_spec)
        let r = check_expr(
          rhs,
          file,
          env,
          alloc,
          locals,
          Word(32, true),
          rec_spec,
          sloc,
        )
        match expr_type(l) {
          Word(bits, signed) =>
            return BinOp(
              if op_name == "<<" {
                WordShl(bits)
              } else {
                WordShr(bits, signed)
              },
              l,
              r,
              Word(bits, signed),
            )
          _ => {
            fail_lift(sloc, "shift `\{op_name}` requires a word/integer LHS")
            return BoolLit(false)
          }
        }
      }
      let is_arith = op_name == "+" ||
        op_name == "-" ||
        op_name == "*" ||
        op_name == "/" ||
        op_name == "%" ||
        op_name == "&" ||
        op_name == "|" ||
        op_name == "^"
      let hint = if is_arith { expected } else { None }
      let lhs_is_untyped_lit = lhs is Constant(c=Int(_), ..)
      let (l, r) = if lhs_is_untyped_lit {
        let r0 = lift_expr(rhs, file, env, alloc, locals, hint, rec_spec)
        let l0 = check_expr(
          lhs,
          file,
          env,
          alloc,
          locals,
          expr_type(r0),
          rec_spec,
          sloc,
        )
        (l0, r0)
      } else {
        let l0 = lift_expr(lhs, file, env, alloc, locals, hint, rec_spec)
        let r0 = check_expr(
          rhs,
          file,
          env,
          alloc,
          locals,
          expr_type(l0),
          rec_spec,
          sloc,
        )
        (l0, r0)
      }
      let lty = expr_type(l)
      if op_name == "==" || op_name == "!=" {
        if !is_eq_safe(lty, env, []) {
          fail_lift(
            sloc,
            "equality `\{op_name}` is rejected on type `\{@debug.to_string(lty)}` (requires `#derive(Eq)` and no custom `Eq` impl)",
          )
        }
        return BinOp(if op_name == "==" { Eq } else { Neq }, l, r, Bool)
      }
      match lty {
        Word(bits, signed) => {
          if op_name == "/" || op_name == "%" {
            fail_lift(
              sloc,
              "partial machine operator `\{op_name}` (division/modulo by zero) is rejected in v1 HOL lifting",
            )
          }
          let bop = match op_name {
            "+" => WordAdd(bits)
            "-" => WordSub(bits)
            "*" => WordMul(bits)
            "&" => WordAnd(bits)
            "|" => WordOr(bits)
            "^" => WordXor(bits)
            "<" => return BinOp(WordLt(bits, signed), l, r, Bool)
            "<=" => return BinOp(WordLe(bits, signed), l, r, Bool)
            ">" => return BinOp(WordGt(bits, signed), l, r, Bool)
            ">=" => return BinOp(WordGe(bits, signed), l, r, Bool)
            _ => {
              fail_lift(sloc, "unsupported word operator `\{op_name}`")
              WordAdd(bits)
            }
          }
          BinOp(bop, l, r, Word(bits, signed))
        }
        Nat => {
          // On mathematical `Nat`, DIV/MOD are total HOL operations (`n DIV 0 = 0`, `n MOD 0 = n`).
          let bop = match op_name {
            "+" => NatAdd
            "-" => NatSub
            "*" => NatMul
            "/" => NatDiv
            "%" => NatMod
            "<" => return BinOp(NatLt, l, r, Bool)
            "<=" => return BinOp(NatLe, l, r, Bool)
            ">" => return BinOp(NatGt, l, r, Bool)
            ">=" => return BinOp(NatGe, l, r, Bool)
            _ => {
              fail_lift(sloc, "unsupported `Nat` operator `\{op_name}`")
              NatAdd
            }
          }
          BinOp(bop, l, r, Nat)
        }
        BigInt => {
          if op_name == "/" || op_name == "%" {
            fail_lift(
              sloc,
              "partial `BigInt` operator `\{op_name}` is rejected in v1 HOL lifting",
            )
          }
          let bop = match op_name {
            "+" => IntAdd
            "-" => IntSub
            "*" => IntMul
            "<" => return BinOp(IntLt, l, r, Bool)
            "<=" => return BinOp(IntLe, l, r, Bool)
            ">" => return BinOp(IntGt, l, r, Bool)
            ">=" => return BinOp(IntGe, l, r, Bool)
            _ => {
              fail_lift(sloc, "unsupported `BigInt` operator `\{op_name}`")
              IntAdd
            }
          }
          BinOp(bop, l, r, BigInt)
        }
        _ => {
          fail_lift(sloc, "operator `\{op_name}` is not supported on this type")
          BoolLit(false)
        }
      }
    }
    If(cond~, ifso~, ifnot~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      guard ifnot is Some(el) else {
        fail_lift(sloc, "`if` without `else` is not supported in HOL lifting")
        return BoolLit(false)
      }
      let c = check_expr(cond, file, env, alloc, locals, Bool, rec_spec, sloc)
      let t = lift_expr(ifso, file, env, alloc, locals, expected, rec_spec)
      let branch_ty = expr_type(t)
      let f = check_expr(
        el, file, env, alloc, locals, branch_ty, rec_spec, sloc,
      )
      If(c, t, f, branch_ty)
    }
    Let(pattern~, expr~, body~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      match pattern {
        Var(b) => {
          let rhs = lift_expr(expr, file, env, alloc, locals, None, rec_spec)
          let rty = expr_type(rhs)
          let (vid, hname) = alloc.fresh(b.name)
          let next_locals = locals.copy()
          next_locals[b.name] = BoundVar(vid, hname, rty)
          let bd = lift_expr(
            body, file, env, alloc, next_locals, expected, rec_spec,
          )
          Let(vid, hname, rty, rhs, bd, expr_type(bd))
        }
        Constraint(pat=Var(b), ty~, ..) => {
          let ann_ty = resolve_type(
            ty,
            file,
            env.adts,
            env.file_imports,
            env.using_aliases,
          )
          let rhs = check_expr(
            expr, file, env, alloc, locals, ann_ty, rec_spec, sloc,
          )
          let (vid, hname) = alloc.fresh(b.name)
          let next_locals = locals.copy()
          next_locals[b.name] = BoundVar(vid, hname, ann_ty)
          let bd = lift_expr(
            body, file, env, alloc, next_locals, expected, rec_spec,
          )
          Let(vid, hname, ann_ty, rhs, bd, expr_type(bd))
        }
        Tuple(pats~, ..) => {
          // Desugar `let (a, b, ...) = rhs; body` via `let __t = rhs; let a = FST(__t); ...`
          let rhs = lift_expr(expr, file, env, alloc, locals, None, rec_spec)
          guard expr_type(rhs) is Tuple(elem_tys) else {
            fail_lift(sloc, "tuple destructuring requires a tuple expression")
            return BoolLit(false)
          }
          let pat_arr = pats.to_array()
          if pat_arr.length() != elem_tys.length() {
            fail_lift(
              sloc,
              "tuple pattern arity mismatch: expected \{elem_tys.length()}, got \{pat_arr.length()}",
            )
          }
          let (tid, thname) = alloc.fresh("tup")
          let tup_var = Var(tid, thname, Tuple(elem_tys))
          let next_locals = locals.copy()
          let bindings : Array[(Int32, String, LType, LExpr)] = []
          let seen_pat : Map[String, Bool] = Map([])
          for i, sp in pat_arr {
            match sp {
              Var(b) => {
                if seen_pat.contains(b.name) {
                  fail_lift(
                    sloc,
                    "duplicate binder `\{b.name}` in tuple pattern",
                  )
                }
                seen_pat[b.name] = true
                let (vid, hname) = alloc.fresh(b.name)
                next_locals[b.name] = BoundVar(vid, hname, elem_tys[i])
                bindings.push(
                  (
                    vid,
                    hname,
                    elem_tys[i],
                    TupleProj(i, elem_tys.length(), tup_var, elem_tys[i]),
                  ),
                )
              }
              Any(_) => ()
              _ =>
                fail_lift(
                  sloc, "only variable or `_` sub-patterns are supported in `let` tuple destructuring",
                )
            }
          }
          let mut inner = lift_expr(
            body, file, env, alloc, next_locals, expected, rec_spec,
          )
          let body_ty = expr_type(inner)
          for i = bindings.length() - 1; i >= 0; i = i - 1 {
            let (vid, hname, ety, proj) = bindings[i]
            inner = Let(vid, hname, ety, proj, inner, body_ty)
          }
          Let(tid, thname, Tuple(elem_tys), rhs, inner, body_ty)
        }
        _ => {
          fail_lift(
            sloc, "only variable or tuple `let` bindings are supported in v1",
          )
          BoolLit(false)
        }
      }
    }
    Tuple(exprs~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      let expected_arr = match expected {
        Some(Tuple(ts)) => Some(ts)
        _ => None
      }
      let items : Array[LExpr] = []
      let tys : Array[LType] = []
      let mut idx = 0
      for x in exprs {
        let lx = match expected_arr {
          Some(ts) if idx < ts.length() =>
            check_expr(x, file, env, alloc, locals, ts[idx], rec_spec, sloc)
          _ => lift_expr(x, file, env, alloc, locals, None, rec_spec)
        }
        tys.push(expr_type(lx))
        items.push(lx)
        idx += 1
      }
      Tuple(items, Tuple(tys))
    }
    Apply(func~, args~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      // The public constructor takes an array view. Accept only a literal,
      // so the lifted list cannot depend on mutable storage or iterator state.
      if func
        is Constr(
          constr={ extra_info: Package("list"), name: { name: "List", .. }, .. },
          ..
        ) {
        require_pkg_binding(
          env.file_imports,
          file,
          "list",
          "moonbitlang/core/list",
          sloc,
        )
        guard args.to_array()
          is [{ kind: Positional, value: Array(exprs~, is_iter=false, ..), }] else {
          fail_lift(sloc, "`@list.List` requires one array literal")
          return BoolLit(false)
        }
        guard expected is Some(List(et)) else {
          fail_lift(sloc, "`@list.List` requires an expected list type")
          return BoolLit(false)
        }
        let items = exprs.map(x => {
          check_expr(x, file, env, alloc, locals, et, rec_spec, sloc)
        })
        let mut result = CtorApp("NIL", [], List(et))
        for x in items.rev() {
          result = CtorApp("CONS", [x, result], List(et))
        }
        return result
      }
      // Constructor application (explicit qualifier -> expected type -> package ownership -> built-in)
      if func is Constr(constr~, ..) {
        let cname = constr.name.name
        let qual = validate_constr_qualifier(
          constr,
          env.file_imports,
          file,
          sloc,
        )
        match resolve_ctor(cname, qual, expected, env, sloc) {
          BuiltinMore(elem_hint) => {
            let arg_arr = args.to_array()
            guard arg_arr.length() == 2 else {
              fail_lift(sloc, "`More` expects 2 arguments `(head, tail=rest)`")
              return BoolLit(false)
            }
            let head_expr = arg_arr[0].value
            let tail_expr = match arg_arr[1].kind {
              Labelled(lbl) | LabelledPun(lbl) if lbl.name == "tail" =>
                arg_arr[1].value
              Positional => arg_arr[1].value
              _ => {
                fail_lift(sloc, "`More` second argument must be `tail=...`")
                arg_arr[1].value
              }
            }
            let lh = lift_expr(
              head_expr, file, env, alloc, locals, elem_hint, rec_spec,
            )
            let ety = expr_type(lh)
            let lt = check_expr(
              tail_expr,
              file,
              env,
              alloc,
              locals,
              List(ety),
              rec_spec,
              sloc,
            )
            return CtorApp("CONS", [lh, lt], List(ety))
          }
          BuiltinSome(inner_hint) => {
            let raw_args : Array[@syntax.Expr] = []
            for a in args {
              match a.kind {
                Positional => raw_args.push(a.value)
                _ =>
                  fail_lift(
                    sloc, "labelled/optional arguments are not supported in v1 HOL lifting",
                  )
              }
            }
            guard raw_args is [a0] else {
              fail_lift(sloc, "`Some` expects 1 argument")
              return BoolLit(false)
            }
            let la = lift_expr(
              a0, file, env, alloc, locals, inner_hint, rec_spec,
            )
            return CtorApp("SOME", [la], Option(expr_type(la)))
          }
          UserCtor(adt, ctor) => {
            let raw_args : Array[@syntax.Expr] = []
            for a in args {
              match a.kind {
                Positional => raw_args.push(a.value)
                _ =>
                  fail_lift(
                    sloc, "labelled/optional arguments are not supported in v1 HOL lifting",
                  )
              }
            }
            if raw_args.length() != ctor.arg_types.length() {
              fail_lift(
                sloc,
                "constructor `\{cname}` expects \{ctor.arg_types.length()} arg(s), got \{raw_args.length()}",
              )
            }
            let lifted_args : Array[LExpr] = []
            for i, ra in raw_args {
              lifted_args.push(
                check_expr(
                  ra,
                  file,
                  env,
                  alloc,
                  locals,
                  ctor.arg_types[i],
                  rec_spec,
                  sloc,
                ),
              )
            }
            return CtorApp(ctor.hol_name, lifted_args, Adt(adt.mbt_name))
          }
          BuiltinNone(_) | BuiltinEmpty(_) => {
            fail_lift(sloc, "nullary constructor `\{cname}` takes no arguments")
            return BoolLit(false)
          }
        }
      }
      // Reject labelled/optional arguments for general calls
      let raw_args : Array[@syntax.Expr] = []
      for a in args {
        match a.kind {
          Positional => raw_args.push(a.value)
          _ =>
            fail_lift(
              sloc, "labelled/optional arguments are not supported in v1 HOL lifting",
            )
        }
      }
      if func is Ident(id={ name: Dot(pkg="list", id="cons"), .. }, ..) {
        require_pkg_binding(
          env.file_imports,
          file,
          "list",
          "moonbitlang/core/list",
          sloc,
        )
        guard raw_args is [head, tail] else {
          fail_lift(sloc, "`@list.cons` expects a head and a tail")
          return BoolLit(false)
        }
        let hint = match expected {
          Some(List(et)) => Some(et)
          _ => None
        }
        let h = lift_expr(head, file, env, alloc, locals, hint, rec_spec)
        let ty = List(expr_type(h))
        let t = check_expr(tail, file, env, alloc, locals, ty, rec_spec, sloc)
        return CtorApp("CONS", [h, t], ty)
      }
      // Explicit qualified HOL model primitives (`@hol_model.<prim>`) — verified against `moon.pkg`!
      if func is Ident(id={ name: Dot(pkg="hol_model", id=fname), .. }, ..) {
        require_pkg_binding(
          env.file_imports,
          file,
          "hol_model",
          "moonbitlang/hol_light/hol_model",
          sloc,
        )
        match fname {
          "nat" => {
            guard raw_args is [a0] else {
              fail_lift(sloc, "`@hol_model.nat` expects 1 literal argument")
              return NatLit("0")
            }
            let mut inner = a0
            while inner is Group(expr=g, ..) {
              inner = g
            }
            guard inner is Constant(c=Int(s), ..) else {
              fail_lift(
                sloc, "`@hol_model.nat(...)` only accepts a non-negative `Int32` literal (arithmetic expressions would change signed vs saturating semantics)",
              )
              return NatLit("0")
            }
            let v = decode_bigint_string(s, sloc)
            if v < 0N || v > 2147483647N {
              fail_lift(
                sloc,
                "`@hol_model.nat(\{s})` literal is out of non-negative `Int32` range [0, 2147483647]",
              )
            }
            return NatLit(v.to_string())
          }
          "nat_succ" => {
            guard raw_args is [a0] else {
              fail_lift(sloc, "`@hol_model.nat_succ` expects 1 `Nat` argument")
              return NatLit("0")
            }
            let la = check_expr(
              a0,
              file,
              env,
              alloc,
              locals,
              Nat,
              rec_spec,
              sloc,
            )
            return Prim1("SUC", la, Nat)
          }
          "nat_pow" => {
            guard raw_args is [a0, a1] else {
              fail_lift(sloc, "`@hol_model.nat_pow` expects 2 `Nat` arguments")
              return NatLit("0")
            }
            let l0 = check_expr(
              a0,
              file,
              env,
              alloc,
              locals,
              Nat,
              rec_spec,
              sloc,
            )
            let l1 = check_expr(
              a1,
              file,
              env,
              alloc,
              locals,
              Nat,
              rec_spec,
              sloc,
            )
            return BinOp(NatExp, l0, l1, Nat)
          }
          "byte_val" => {
            guard raw_args is [a0] else {
              fail_lift(sloc, "`@hol_model.byte_val` expects 1 `Byte` argument")
              return NatLit("0")
            }
            let la = check_expr(
              a0,
              file,
              env,
              alloc,
              locals,
              Word(8, false),
              rec_spec,
              sloc,
            )
            return Prim1("val", la, Nat)
          }
          "u32_val" => {
            guard raw_args is [a0] else {
              fail_lift(sloc, "`@hol_model.u32_val` expects 1 `UInt` argument")
              return NatLit("0")
            }
            let la = check_expr(
              a0,
              file,
              env,
              alloc,
              locals,
              Word(32, false),
              rec_spec,
              sloc,
            )
            return Prim1("val", la, Nat)
          }
          "u64_val" => {
            guard raw_args is [a0] else {
              fail_lift(
                sloc, "`@hol_model.u64_val` expects 1 `UInt64` argument",
              )
              return NatLit("0")
            }
            let la = check_expr(
              a0,
              file,
              env,
              alloc,
              locals,
              Word(64, false),
              rec_spec,
              sloc,
            )
            return Prim1("val", la, Nat)
          }
          "word8" => {
            guard raw_args is [a0] else {
              fail_lift(sloc, "`@hol_model.word8` expects 1 `Nat` argument")
              return BoolLit(false)
            }
            let la = check_expr(
              a0,
              file,
              env,
              alloc,
              locals,
              Nat,
              rec_spec,
              sloc,
            )
            return Prim1("word", la, Word(8, false))
          }
          "word32" => {
            guard raw_args is [a0] else {
              fail_lift(sloc, "`@hol_model.word32` expects 1 `Nat` argument")
              return BoolLit(false)
            }
            let la = check_expr(
              a0,
              file,
              env,
              alloc,
              locals,
              Nat,
              rec_spec,
              sloc,
            )
            return Prim1("word", la, Word(32, false))
          }
          "list_length" => {
            guard raw_args is [a0] else {
              fail_lift(
                sloc, "`@hol_model.list_length` expects 1 `List[T]` argument",
              )
              return NatLit("0")
            }
            let la = lift_expr(a0, file, env, alloc, locals, None, rec_spec)
            guard expr_type(la) is List(_) else {
              fail_lift(
                sloc, "`@hol_model.list_length` requires a `List[T]` argument",
              )
              return NatLit("0")
            }
            return Prim1("LENGTH", la, Nat)
          }
          "list_append" => {
            guard raw_args is [a0, a1] else {
              fail_lift(
                sloc, "`@hol_model.list_append` expects 2 `List[T]` arguments",
              )
              return BoolLit(false)
            }
            let l0 = lift_expr(a0, file, env, alloc, locals, expected, rec_spec)
            guard expr_type(l0) is List(et) else {
              fail_lift(
                sloc, "`@hol_model.list_append` requires `List[T]` arguments",
              )
              return BoolLit(false)
            }
            let l1 = check_expr(
              a1,
              file,
              env,
              alloc,
              locals,
              List(et),
              rec_spec,
              sloc,
            )
            return Prim2("APPEND", l0, l1, List(et))
          }
          "list_reverse" => {
            guard raw_args is [a0] else {
              fail_lift(
                sloc, "`@hol_model.list_reverse` expects 1 `List[T]` argument",
              )
              return BoolLit(false)
            }
            let la = lift_expr(a0, file, env, alloc, locals, expected, rec_spec)
            guard expr_type(la) is List(et) else {
              fail_lift(
                sloc, "`@hol_model.list_reverse` requires a `List[T]` argument",
              )
              return BoolLit(false)
            }
            return Prim1("REVERSE", la, List(et))
          }
          _ => {
            fail_lift(sloc, "unsupported `@hol_model.\{fname}` primitive")
            return BoolLit(false)
          }
        }
      }
      if func is Ident(id={ name: Ident(name=fname), .. }, ..) &&
        !locals.contains(fname) &&
        !env.fn_sigs.contains(fname) &&
        (fname == "abort" || fname == "panic") {
        fail_lift(
          sloc,
          "partial/abrupt call `\{fname}(...)` is rejected in HOL lifting",
        )
      }
      // General expression-level application (checks lexical scope FIRST — P0-3!)
      let callee = lift_expr(func, file, env, alloc, locals, None, rec_spec)
      guard expr_type(callee) is Fun(ptys, rty) else {
        fail_lift(
          sloc,
          "callee does not have function type (got `\{@debug.to_string(expr_type(callee))}`)",
        )
        return BoolLit(false)
      }
      if raw_args.length() != ptys.length() {
        fail_lift(
          sloc,
          "function call expects \{ptys.length()} arg(s), got \{raw_args.length()}",
        )
      }
      let lifted_args : Array[LExpr] = []
      for i, ra in raw_args {
        lifted_args.push(
          check_expr(ra, file, env, alloc, locals, ptys[i], rec_spec, sloc),
        )
      }
      // P0-6: Exact structural recursion check on the designated recursive parameter index!
      if callee is RecHead(_, _) {
        match rec_spec {
          Some(rs) => {
            if rs.param_idx < 0 || rs.param_idx >= lifted_args.length() {
              fail_lift(
                sloc,
                "non-structural recursive call to `\{rs.fn_mbt}` is rejected in v1",
              )
            }
            let rec_arg = lifted_args[rs.param_idx]
            let is_strict_subterm = rec_arg is Var(vid, _, _) &&
              rs.subterm_ids.contains(vid)
            if !is_strict_subterm {
              fail_lift(
                sloc,
                "non-structural recursive call to `\{rs.fn_mbt}`: argument #\{rs.param_idx + 1} must be a direct pattern subterm binder",
              )
            }
          }
          None =>
            fail_lift(sloc, "unexpected recursive call outside function body")
        }
      }
      Apply(callee, lifted_args, rty)
    }
    Record(type_name~, fields~, loc~, ..) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      let sname = match type_name {
        Some(tn) =>
          match tn.name {
            Ident(name~) => name
            _ => ""
          }
        None =>
          match expected {
            Some(Adt(n)) => n
            _ => ""
          }
      }
      guard env.adts.get(sname) is Some(adt) && adt.is_struct else {
        fail_lift(sloc, "unknown or non-lifted struct `\{sname}`")
        return BoolLit(false)
      }
      let ctor = adt.ctors[0]
      let provided : Map[String, @syntax.Expr] = Map([])
      for f in fields {
        if !adt.field_names.contains(f.label.name) {
          fail_lift(
            sloc,
            "unknown field `\{f.label.name}` in struct `\{sname}`",
          )
        }
        if provided.contains(f.label.name) {
          fail_lift(
            sloc,
            "duplicate field `\{f.label.name}` in struct `\{sname}`",
          )
        }
        provided[f.label.name] = f.expr
      }
      let ordered : Array[LExpr] = []
      for i, fname in adt.field_names {
        guard provided.get(fname) is Some(fe) else {
          fail_lift(sloc, "missing field `\{fname}` in struct `\{sname}`")
          return BoolLit(false)
        }
        ordered.push(
          check_expr(
            fe,
            file,
            env,
            alloc,
            locals,
            ctor.arg_types[i],
            rec_spec,
            sloc,
          ),
        )
      }
      CtorApp(ctor.hol_name, ordered, Adt(adt.mbt_name))
    }
    Field(record~, accessor~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      let lr = lift_expr(record, file, env, alloc, locals, None, rec_spec)
      match (expr_type(lr), accessor) {
        (Adt(sname), Label(lbl)) => {
          guard env.adts.get(sname) is Some(adt) && adt.is_struct else {
            fail_lift(sloc, "`\{sname}` is not a lifted struct")
            return BoolLit(false)
          }
          let mut found : LType? = None
          for i, fn_ in adt.field_names {
            if fn_ == lbl.name {
              found = Some(adt.ctors[0].arg_types[i])
            }
          }
          guard found is Some(fty) else {
            fail_lift(sloc, "unknown field `\{lbl.name}` on struct `\{sname}`")
            return BoolLit(false)
          }
          FieldGet(
            resolve_field_proj_name(env.prefix, sname, lbl.name, env.renames),
            lr,
            fty,
          )
        }
        (Tuple(tys), Index(tuple_index~, ..)) => {
          if tuple_index < 0 || tuple_index >= tys.length() {
            fail_lift(
              sloc,
              "tuple index `.\{tuple_index}` out of bounds for \{tys.length()}-tuple",
            )
          }
          TupleProj(tuple_index, tys.length(), lr, tys[tuple_index])
        }
        _ => {
          fail_lift(sloc, "unsupported field access in v1 HOL lifting")
          BoolLit(false)
        }
      }
    }
    Function(func~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      if func.is_async is Some(_) {
        fail_lift(sloc, "async closures are not supported in HOL lifting")
      }
      match func.error_type {
        NoErrorType | Noraise(_) => ()
        _ =>
          fail_lift(sloc, "fallible (`raise`) closures are not supported in v1")
      }
      let next_locals = locals.copy()
      let params : Array[(Int32, String, LType)] = []
      let p_tys : Array[LType] = []
      for p in func.parameters {
        match p {
          Positional(binder~, ty=Some(t)) => {
            let lt = resolve_type(
              t,
              file,
              env.adts,
              env.file_imports,
              env.using_aliases,
            )
            let (vid, hname) = alloc.fresh(binder.name)
            params.push((vid, hname, lt))
            p_tys.push(lt)
            next_locals[binder.name] = BoundVar(vid, hname, lt)
          }
          _ =>
            fail_lift(
              sloc, "lambda parameters must be explicitly typed positional binders in v1",
            )
        }
      }
      let b = match func.return_type {
        Some(rt) =>
          check_expr(
            func.body,
            file,
            env,
            alloc,
            next_locals,
            resolve_type(
              rt,
              file,
              env.adts,
              env.file_imports,
              env.using_aliases,
            ),
            rec_spec,
            sloc,
          )
        None =>
          lift_expr(func.body, file, env, alloc, next_locals, None, rec_spec)
      }
      Lambda(params, b, Fun(p_tys, expr_type(b)))
    }
    LetMut(loc~, ..) | Assign(loc~, ..) | Mutate(loc~, ..) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      fail_lift(sloc, "mutable state is not supported in pure HOL lifting")
      BoolLit(false)
    }
    While(loc~, ..) | For(loc~, ..) | ForEach(loc~, ..) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      fail_lift(sloc, "imperative loops are not supported in v1 HOL lifting")
      BoolLit(false)
    }
    Raise(loc~, ..) | Return(loc~, ..) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      fail_lift(
        sloc, "non-local control flow (`raise`/`return`) is not supported",
      )
      BoolLit(false)
    }
    Sequence(exprs~, last_expr~, ..) => {
      for ex in exprs {
        ignore(lift_expr(ex, file, env, alloc, locals, None, rec_spec))
      }
      lift_expr(last_expr, file, env, alloc, locals, expected, rec_spec)
    }
    _ => {
      fail_lift(file, "unsupported MoonBit expression in v1 HOL lifting")
      BoolLit(false)
    }
  }
}

///|
/// Verify equation invariants:
/// 1. Every `Var(id, ...)` must be bound by an enclosing `Let`/`Lambda` or appear in `allowed_ids`.
/// 2. `RecHead` may ONLY appear directly as the callee of a validated structural
///    recursive `Apply` inside a `MatchOnParam` arm (`allow_rec_call == true`),
