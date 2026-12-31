// ===========================================================================
// Stage 3: Emit Structured MoonBit HOL-Definition Code (ZERO parse_term!)
// ===========================================================================

///|
fn escape_mbt_string(s : String) -> String {
  let buf = StringBuilder()
  for c in s {
    match c {
      '\\' => buf.write_string("\\\\")
      '"' => buf.write_string("\\\"")
      '\n' => buf.write_string("\\n")
      '\r' => buf.write_string("\\r")
      '\t' => buf.write_string("\\t")
      _ => buf.write_char(c)
    }
  }
  buf.to_string()
}

///|
fn sanitize_comment(s : String) -> String {
  s.replace_all(old="\r", new=" ").replace_all(old="\n", new=" ")
}

///|
fn mbt_str(s : String) -> String {
  "\"" + escape_mbt_string(s) + "\""
}

///|
fn emit_type(
  ty : LType,
  adt_map : Map[String, LAdt],
  defining_adt : String?,
) -> String {
  match ty {
    Bool => "@kernel.bool_ty"
    Word(bits, _) => "lift_word_ty(\{bits})"
    Nat => "@kernel.mk_type(\"num\", @list.List([]))"
    BigInt => "@kernel.mk_type(\"int\", @list.List([]))"
    Option(inner) =>
      "@kernel.mk_type(\"option\", @list.List([\{emit_type(inner, adt_map, defining_adt)}]))"
    List(inner) =>
      "@kernel.mk_type(\"list\", @list.List([\{emit_type(inner, adt_map, defining_adt)}]))"
    Tuple(ts) => {
      let mut cur = emit_type(ts[ts.length() - 1], adt_map, defining_adt)
      for i = ts.length() - 2; i >= 0; i = i - 1 {
        let lt = emit_type(ts[i], adt_map, defining_adt)
        cur = "@kernel.mk_type(\"prod\", @list.List([\{lt}, \{cur}]))"
      }
      cur
    }
    Fun(ps, r) => {
      let mut cur = emit_type(r, adt_map, defining_adt)
      for i = ps.length() - 1; i >= 0; i = i - 1 {
        let pt = emit_type(ps[i], adt_map, defining_adt)
        cur = "@basics.mk_fun_ty(\{pt}, \{cur})"
      }
      cur
    }
    Adt(mbt_name) => {
      let hol_name = adt_map[mbt_name].hol_name
      if defining_adt is Some(def_n) && def_n == mbt_name {
        "@kernel.mk_vartype(\{mbt_str(hol_name)})"
      } else {
        "@kernel.mk_type(\{mbt_str(hol_name)}, @list.List([]))"
      }
    }
  }
}

///|
fn emit_shift_rhs(bits : Int32, rs : String) -> String {
  if bits == 32 {
    rs
  } else if bits == 64 {
    let fty = "@basics.mk_fun_ty(lift_word_ty(32), lift_word_ty(64))"
    "@kernel.mk_comb(@basics.mk_mconst(\"word_zx\", \{fty}), \{rs})"
  } else {
    // bits == 8: `word(val(s)) : Word[8]`
    let val_s = "@basics.list_mk_icomb(\"val\", @list.List([\{rs}]))"
    let fty = "@basics.mk_fun_ty(@kernel.mk_type(\"num\", @list.List([])), lift_word_ty(\{bits}))"
    "@kernel.mk_comb(@basics.mk_mconst(\"word\", \{fty}), \{val_s})"
  }
}

///|
fn emit_expr(
  e : LExpr,
  adt_map : Map[String, LAdt],
  self_var : String?, // MoonBit identifier holding `fvar` during recursive definition
) -> String {
  match e {
    BoolLit(true) => "@kernel.mk_const(\"T\", @list.List([]))"
    BoolLit(false) => "@kernel.mk_const(\"F\", @list.List([]))"
    WordLit(bits, _, mag) => "lift_word_lit(\{bits}, \{mbt_str(mag)})"
    NatLit(mag) => "@nums.mk_numeral(@num.num_of_string(\{mbt_str(mag)}))"
    IntLit(mag, is_neg) =>
      if is_neg {
        "lift_int_neg_lit(\{mbt_str(mag)})"
      } else {
        "lift_int_lit(\{mbt_str(mag)})"
      }
    Var(_, hname, ty) =>
      "@kernel.mk_var(\{mbt_str(hname)}, \{emit_type(ty, adt_map, None)})"
    ConstRef(hol_name, ty) =>
      "@basics.mk_mconst(\{mbt_str(hol_name)}, \{emit_type(ty, adt_map, None)})"
    RecHead(hol_name, ty) =>
      match self_var {
        Some(v) => v
        None =>
          "@basics.mk_mconst(\{mbt_str(hol_name)}, \{emit_type(ty, adt_map, None)})"
      }
    UnOp(op, sub, _) => {
      let s = emit_expr(sub, adt_map, self_var)
      match op {
        BoolNot => "@bool.mk_neg(\{s})"
        WordNeg(_) => "@basics.list_mk_icomb(\"word_neg\", @list.List([\{s}]))"
        IntNeg => "@basics.list_mk_icomb(\"int_neg\", @list.List([\{s}]))"
      }
    }
    BinOp(op, l, r, _) => {
      let ls = emit_expr(l, adt_map, self_var)
      let rs = emit_expr(r, adt_map, self_var)
      match op {
        BoolAnd => "@bool.mk_conj(\{ls}, \{rs})"
        BoolOr => "@bool.mk_disj(\{ls}, \{rs})"
        Eq => "@basics.mk_eq(\{ls}, \{rs})"
        Neq => "@bool.mk_neg(@basics.mk_eq(\{ls}, \{rs}))"
        WordAdd(_) =>
          "@basics.list_mk_icomb(\"word_add\", @list.List([\{ls}, \{rs}]))"
        WordSub(_) =>
          "@basics.list_mk_icomb(\"word_sub\", @list.List([\{ls}, \{rs}]))"
        WordMul(_) =>
          "@basics.list_mk_icomb(\"word_mul\", @list.List([\{ls}, \{rs}]))"
        WordAnd(_) =>
          "@basics.list_mk_icomb(\"word_and\", @list.List([\{ls}, \{rs}]))"
        WordOr(_) =>
          "@basics.list_mk_icomb(\"word_or\", @list.List([\{ls}, \{rs}]))"
        WordXor(_) =>
          "@basics.list_mk_icomb(\"word_xor\", @list.List([\{ls}, \{rs}]))"
        WordShl(bits) =>
          if bits == 8 {
            // Fix #1: MoonBit `Byte::shl` promotes to 32-bit, shifts mod 32, then truncates to 8-bit.
            let zx_ty = "@basics.mk_fun_ty(lift_word_ty(8), lift_word_ty(32))"
            let promoted = "@kernel.mk_comb(@basics.mk_mconst(\"word_zx\", \{zx_ty}), \{ls})"
            let shifted = "@basics.list_mk_icomb(\"word_jshl\", @list.List([\{promoted}, \{rs}]))"
            let val_s = "@basics.list_mk_icomb(\"val\", @list.List([\{shifted}]))"
            let trunc_ty = "@basics.mk_fun_ty(@kernel.mk_type(\"num\", @list.List([])), lift_word_ty(8))"
            "@kernel.mk_comb(@basics.mk_mconst(\"word\", \{trunc_ty}), \{val_s})"
          } else {
            let sr = emit_shift_rhs(bits, rs)
            "@basics.list_mk_icomb(\"word_jshl\", @list.List([\{ls}, \{sr}]))"
          }
        WordShr(bits, true) => {
          let sr = emit_shift_rhs(bits, rs)
          "@basics.list_mk_icomb(\"word_jshr\", @list.List([\{ls}, \{sr}]))"
        }
        WordShr(bits, false) =>
          if bits == 8 {
            // Fix #1: MoonBit `Byte::shr` promotes to 32-bit unsigned, shifts mod 32, then truncates to 8-bit.
            let zx_ty = "@basics.mk_fun_ty(lift_word_ty(8), lift_word_ty(32))"
            let promoted = "@kernel.mk_comb(@basics.mk_mconst(\"word_zx\", \{zx_ty}), \{ls})"
            let shifted = "@basics.list_mk_icomb(\"word_jushr\", @list.List([\{promoted}, \{rs}]))"
            let val_s = "@basics.list_mk_icomb(\"val\", @list.List([\{shifted}]))"
            let trunc_ty = "@basics.mk_fun_ty(@kernel.mk_type(\"num\", @list.List([])), lift_word_ty(8))"
            "@kernel.mk_comb(@basics.mk_mconst(\"word\", \{trunc_ty}), \{val_s})"
          } else {
            let sr = emit_shift_rhs(bits, rs)
            "@basics.list_mk_icomb(\"word_jushr\", @list.List([\{ls}, \{sr}]))"
          }
        WordLt(_, true) =>
          "@basics.list_mk_icomb(\"word_ilt\", @list.List([\{ls}, \{rs}]))"
        WordLt(_, false) =>
          "@basics.list_mk_icomb(\"word_ult\", @list.List([\{ls}, \{rs}]))"
        WordLe(_, true) =>
          "@basics.list_mk_icomb(\"word_ile\", @list.List([\{ls}, \{rs}]))"
        WordLe(_, false) =>
          "@basics.list_mk_icomb(\"word_ule\", @list.List([\{ls}, \{rs}]))"
        WordGt(_, true) =>
          "@basics.list_mk_icomb(\"word_igt\", @list.List([\{ls}, \{rs}]))"
        WordGt(_, false) =>
          "@basics.list_mk_icomb(\"word_ugt\", @list.List([\{ls}, \{rs}]))"
        WordGe(_, true) =>
          "@basics.list_mk_icomb(\"word_ige\", @list.List([\{ls}, \{rs}]))"
        WordGe(_, false) =>
          "@basics.list_mk_icomb(\"word_uge\", @list.List([\{ls}, \{rs}]))"
        NatAdd => "@basics.list_mk_icomb(\"+\", @list.List([\{ls}, \{rs}]))"
        NatSub => "@basics.list_mk_icomb(\"-\", @list.List([\{ls}, \{rs}]))"
        NatMul => "@basics.list_mk_icomb(\"*\", @list.List([\{ls}, \{rs}]))"
        NatDiv => "@basics.list_mk_icomb(\"DIV\", @list.List([\{ls}, \{rs}]))"
        NatMod => "@basics.list_mk_icomb(\"MOD\", @list.List([\{ls}, \{rs}]))"
        NatExp => "@basics.list_mk_icomb(\"EXP\", @list.List([\{ls}, \{rs}]))"
        NatLt => "@basics.list_mk_icomb(\"<\", @list.List([\{ls}, \{rs}]))"
        NatLe => "@basics.list_mk_icomb(\"<=\", @list.List([\{ls}, \{rs}]))"
        NatGt => "@basics.list_mk_icomb(\">\", @list.List([\{ls}, \{rs}]))"
        NatGe => "@basics.list_mk_icomb(\">=\", @list.List([\{ls}, \{rs}]))"
        IntAdd =>
          "@basics.list_mk_icomb(\"int_add\", @list.List([\{ls}, \{rs}]))"
        IntSub =>
          "@basics.list_mk_icomb(\"int_sub\", @list.List([\{ls}, \{rs}]))"
        IntMul =>
          "@basics.list_mk_icomb(\"int_mul\", @list.List([\{ls}, \{rs}]))"
        IntLt => "@basics.list_mk_icomb(\"int_lt\", @list.List([\{ls}, \{rs}]))"
        IntLe => "@basics.list_mk_icomb(\"int_le\", @list.List([\{ls}, \{rs}]))"
        IntGt => "@basics.list_mk_icomb(\"int_gt\", @list.List([\{ls}, \{rs}]))"
        IntGe => "@basics.list_mk_icomb(\"int_ge\", @list.List([\{ls}, \{rs}]))"
      }
    }
    Prim1(hol_op, sub, res_ty) => {
      let s = emit_expr(sub, adt_map, self_var)
      if hol_op == "word" {
        let fty = "@basics.mk_fun_ty(@kernel.mk_type(\"num\", @list.List([])), \{emit_type(res_ty, adt_map, None)})"
        "@kernel.mk_comb(@basics.mk_mconst(\"word\", \{fty}), \{s})"
      } else {
        "@basics.list_mk_icomb(\{mbt_str(hol_op)}, @list.List([\{s}]))"
      }
    }
    Prim2(hol_op, l, r, _) => {
      let ls = emit_expr(l, adt_map, self_var)
      let rs = emit_expr(r, adt_map, self_var)
      "@basics.list_mk_icomb(\{mbt_str(hol_op)}, @list.List([\{ls}, \{rs}]))"
    }
    If(c, t, f, _) => {
      let cs = emit_expr(c, adt_map, self_var)
      let ts = emit_expr(t, adt_map, self_var)
      let fs = emit_expr(f, adt_map, self_var)
      "@basics.list_mk_icomb(\"COND\", @list.List([\{cs}, \{ts}, \{fs}]))"
    }
    Let(_, hname, ty, rhs, body, _) => {
      let v = "@kernel.mk_var(\{mbt_str(hname)}, \{emit_type(ty, adt_map, None)})"
      let rs = emit_expr(rhs, adt_map, self_var)
      let bs = emit_expr(body, adt_map, self_var)
      "@kernel.mk_comb(@kernel.mk_abs(\{v}, \{bs}), \{rs})"
    }
    Tuple(items, _) => {
      let mut cur = emit_expr(items[items.length() - 1], adt_map, self_var)
      for i = items.length() - 2; i >= 0; i = i - 1 {
        let li = emit_expr(items[i], adt_map, self_var)
        cur = "@basics.list_mk_icomb(\",\", @list.List([\{li}, \{cur}]))"
      }
      cur
    }
    TupleProj(idx, arity, rec, _) => {
      let mut cur = emit_expr(rec, adt_map, self_var)
      for _ in 0..<idx {
        cur = "@basics.list_mk_icomb(\"SND\", @list.List([\{cur}]))"
      }
      if idx < arity - 1 {
        cur = "@basics.list_mk_icomb(\"FST\", @list.List([\{cur}]))"
      }
      cur
    }
    CtorApp(hol_ctor, args, ty) =>
      if args.is_empty() {
        // P1-3: always instantiate nullary constructors (`NONE`, `NIL`, etc.) with exact type!
        "@basics.mk_mconst(\{mbt_str(hol_ctor)}, \{emit_type(ty, adt_map, None)})"
      } else {
        let arg_strs = args.map(a => emit_expr(a, adt_map, self_var)).join(", ")
        "@basics.list_mk_icomb(\{mbt_str(hol_ctor)}, @list.List([\{arg_strs}]))"
      }
    Apply(callee, args, _) => {
      let cs = emit_expr(callee, adt_map, self_var)
      let arg_strs = args.map(a => emit_expr(a, adt_map, self_var)).join(", ")
      "@basics.list_mk_comb(\{cs}, @list.List([\{arg_strs}]))"
    }
    FieldGet(hol_proj, rec, _) => {
      let rs = emit_expr(rec, adt_map, self_var)
      "@basics.list_mk_icomb(\{mbt_str(hol_proj)}, @list.List([\{rs}]))"
    }
    Lambda(params, body, _) => {
      let mut cur = emit_expr(body, adt_map, self_var)
      for i = params.length() - 1; i >= 0; i = i - 1 {
        let (_, pn, pty) = params[i]
        let pv = "@kernel.mk_var(\{mbt_str(pn)}, \{emit_type(pty, adt_map, None)})"
        cur = "@kernel.mk_abs(\{pv}, \{cur})"
      }
      cur
    }
  }
}

///|
fn emit_moonbit(
  m : LModule,
  certimoon_mode : Bool,
  is_private~ : Bool = false,
) -> String raise LiftError {
  let adt_map : Map[String, LAdt] = Map([])
  for a in m.adts {
    adt_map[a.mbt_name] = a
  }
  let vis = if is_private { "" } else { "pub " }
  let lines : Array[String] = []
  lines.push("// Generated by tools/lift — DO NOT EDIT.")
  lines.push(
    "// Constructs conservative HOL Light definitions directly via kernel",
  )
  lines.push("// and `ind_types`/`recursion`/`drule` APIs (zero term parsing).")
  lines.push("")
  let body_lines : Array[String] = []
  if certimoon_mode {
    let emitted_fns : Map[String, String] = Map([])
    fn claim_certimoon_fn(
      hol_name : String,
      loc : String,
      desc : String,
    ) -> String raise LiftError {
      let fn_name = "lift_" + hol_name
      validate_mbt_ident(fn_name, loc, "certimoon emitter for \{desc}")
      if emitted_fns.get(fn_name) is Some(prev) {
        fail_lift(
          loc,
          "emitted MoonBit function collision: both `\{prev}` and `\{desc}` emit `\{fn_name}`",
        )
      }
      emitted_fns[fn_name] = desc
      fn_name
    }
    for adt in m.adts {
      let fn_name = claim_certimoon_fn(
        adt.hol_name,
        adt.source_loc,
        "type `\{adt.mbt_name}`",
      )
      let ctor_specs : Array[String] = []
      for c in adt.ctors {
        let arg_strs = c.arg_types
          .map(t => emit_type(t, adt_map, Some(adt.mbt_name)))
          .join(", ")
        ctor_specs.push("(\{mbt_str(c.hol_name)}, @list.List([\{arg_strs}]))")
      }
      let joined_ctors = ctor_specs.join(", ")
      body_lines.push("///|")
      body_lines.push(
        "/// Lifted from \{sanitize_comment(adt.source_loc)}: \{sanitize_comment(adt.mbt_name)}",
      )
      body_lines.push("#callsite(autofill(loc))")
      body_lines.push(
        "\{vis}fn \{fn_name}(doc~ : String = \"\", loc~ : SourceLoc) -> Unit raise {",
      )
      body_lines.push(
        "  datatype_term(\{mbt_str(adt.hol_name)}, @list.List([\{joined_ctors}]), doc~, loc~)",
      )
      if adt.is_struct {
        let mk = adt.ctors[0]
        let struct_ty = emit_type(Adt(adt.mbt_name), adt_map, None)
        body_lines.push(
          "  let rth = thm(\{mbt_str(adt.hol_name + "_recursion")})",
        )
        for i, _ in adt.field_names {
          let proj_hol = adt.field_hol_names[i]
          let fty = emit_type(mk.arg_types[i], adt_map, None)
          body_lines.push("  {")
          let pvars : Array[String] = []
          for j, fnj in adt.field_names {
            let tj = emit_type(mk.arg_types[j], adt_map, None)
            body_lines.push(
              "    let v_\{j} = @kernel.mk_var(\{mbt_str(fnj)}, \{tj})",
            )
            pvars.push("v_\{j}")
          }
          let pvars_list = pvars.join(", ")
          body_lines.push(
            "    let fvar = @kernel.mk_var(\{mbt_str(proj_hol)}, @basics.mk_fun_ty(\{struct_ty}, \{fty}))",
          )
          body_lines.push(
            "    let pat = @basics.list_mk_icomb(\{mbt_str(mk.hol_name)}, @list.List([\{pvars_list}]))",
          )
          body_lines.push(
            "    let eqn = @bool.list_mk_forall(@list.List([\{pvars_list}]), @basics.mk_eq(@kernel.mk_comb(fvar, pat), v_\{i}))",
          )
          body_lines.push(
            "    prim_term(\{mbt_str(proj_hol)}, rth, eqn, doc~, loc~)",
          )
          body_lines.push("  }")
        }
      }
      body_lines.push("}")
      body_lines.push("")
    }
    for v in m.values {
      match v {
        ConstDecl(c) => {
          let fn_name = claim_certimoon_fn(
            c.hol_name,
            c.source_loc,
            "const `\{c.mbt_name}`",
          )
          let cty = emit_type(c.ty, adt_map, None)
          let rhs = emit_expr(c.value, adt_map, None)
          body_lines.push("///|")
          body_lines.push(
            "/// Lifted const from \{sanitize_comment(c.source_loc)}: \{sanitize_comment(c.mbt_name)}",
          )
          body_lines.push("#callsite(autofill(loc))")
          body_lines.push(
            "\{vis}fn \{fn_name}(doc~ : String = \"\", loc~ : SourceLoc) -> Unit raise {",
          )
          body_lines.push(
            "  let lhs = @kernel.mk_var(\{mbt_str(c.hol_name)}, \{cty})",
          )
          body_lines.push("  let eq = @basics.mk_eq(lhs, \{rhs})")
          body_lines.push("  def_term(\{mbt_str(c.hol_name)}, eq, doc~, loc~)")
          body_lines.push("}")
          body_lines.push("")
        }
        FnDecl(f) => {
          let fn_name = claim_certimoon_fn(
            f.hol_name,
            f.source_loc,
            "fn `\{f.mbt_name}`",
          )
          let full_fn_ty = emit_type(
            Fun(f.params.map(p => p.2), f.ret_ty),
            adt_map,
            None,
          )
          body_lines.push("///|")
          body_lines.push(
            "/// Lifted fn from \{sanitize_comment(f.source_loc)}: \{sanitize_comment(f.mbt_name)}",
          )
          body_lines.push("#callsite(autofill(loc))")
          body_lines.push(
            "\{vis}fn \{fn_name}(doc~ : String = \"\", loc~ : SourceLoc) -> Unit raise {",
          )
          body_lines.push(
            "  let fvar = @kernel.mk_var(\{mbt_str(f.hol_name)}, \{full_fn_ty})",
          )
          match f.body {
            Direct(expr) => {
              let pvars : Array[String] = []
              for i, p in f.params {
                let pty = emit_type(p.2, adt_map, None)
                body_lines.push(
                  "  let p_\{i} = @kernel.mk_var(\{mbt_str(p.1)}, \{pty})",
                )
                pvars.push("p_\{i}")
              }
              let rhs = emit_expr(expr, adt_map, None)
              let lhs = if pvars.is_empty() {
                "fvar"
              } else {
                "@basics.list_mk_comb(fvar, @list.List([" +
                pvars.join(", ") +
                "]))"
              }
              body_lines.push("  let eq = @basics.mk_eq(\{lhs}, \{rhs})")
              body_lines.push(
                "  def_term(\{mbt_str(f.hol_name)}, eq, doc~, loc~)",
              )
            }
            MatchOnParam(pidx, target, arms) => {
              match target {
                UserEnum(adt_mbt) => {
                  let adt_hol = adt_map[adt_mbt].hol_name
                  body_lines.push(
                    "  let rth = thm(\{mbt_str(adt_hol + "_recursion")})",
                  )
                }
                BuiltinList(_) =>
                  body_lines.push(
                    "  let rth = @ind_types.thm(\"list_RECURSION\")",
                  )
                BuiltinOption(_) =>
                  body_lines.push(
                    "  let rth = @ind_types.thm(\"option_RECURSION\")",
                  )
              }
              let arm_vars : Array[String] = []
              for ai, arm in arms {
                let a_name = "arm_\{ai}"
                arm_vars.push(a_name)
                body_lines.push("  let \{a_name} = {")
                let qvars : Array[String] = []
                for pi, p in f.params {
                  if pi != pidx {
                    let pty = emit_type(p.2, adt_map, None)
                    body_lines.push(
                      "    let p_\{pi} = @kernel.mk_var(\{mbt_str(p.1)}, \{pty})",
                    )
                    qvars.push("p_\{pi}")
                  }
                }
                let bvars : Array[String] = []
                for bi, b in arm.binders {
                  let bty = emit_type(b.2, adt_map, None)
                  body_lines.push(
                    "    let b_\{bi} = @kernel.mk_var(\{mbt_str(b.1)}, \{bty})",
                  )
                  bvars.push("b_\{bi}")
                  qvars.push("b_\{bi}")
                }
                let scrut_ty = f.params[pidx].2
                let pat_expr = if bvars.is_empty() {
                  "@basics.mk_mconst(\{mbt_str(arm.ctor_hol_name)}, \{emit_type(scrut_ty, adt_map, None)})"
                } else {
                  "@basics.list_mk_icomb(\{mbt_str(arm.ctor_hol_name)}, @list.List([" +
                  bvars.join(", ") +
                  "]))"
                }
                body_lines.push("    let pat = \{pat_expr}")
                let call_args : Array[String] = []
                for pi in 0..<f.params.length() {
                  if pi == pidx {
                    call_args.push("pat")
                  } else {
                    call_args.push("p_\{pi}")
                  }
                }
                let rhs = emit_expr(arm.body, adt_map, Some("fvar"))
                body_lines.push(
                  "    let eq = @basics.mk_eq(@basics.list_mk_comb(fvar, @list.List([\{call_args.join(", ")}])), \{rhs})",
                )
                if qvars.is_empty() {
                  body_lines.push("    eq")
                } else {
                  body_lines.push(
                    "    @bool.list_mk_forall(@list.List([\{qvars.join(", ")}]), eq)",
                  )
                }
                body_lines.push("  }")
              }
              let mut conj = arm_vars[arm_vars.length() - 1]
              for ai = arm_vars.length() - 2; ai >= 0; ai = ai - 1 {
                conj = "@bool.mk_conj(\{arm_vars[ai]}, \{conj})"
              }
              body_lines.push("  let eqns = \{conj}")
              body_lines.push(
                "  prim_term(\{mbt_str(f.hol_name)}, rth, eqns, doc~, loc~)",
              )
            }
          }
          body_lines.push("}")
          body_lines.push("")
        }
      }
    }
  } else {
    let decl_lines : Array[String] = []
    for adt in m.adts {
      decl_lines.push(
        "  // Lifted from \{sanitize_comment(adt.source_loc)}: \{sanitize_comment(adt.mbt_name)}",
      )
      decl_lines.push("  {")
      let ctor_specs : Array[String] = []
      for c in adt.ctors {
        let arg_strs = c.arg_types
          .map(t => emit_type(t, adt_map, Some(adt.mbt_name)))
          .join(", ")
        ctor_specs.push("(\{mbt_str(c.hol_name)}, @list.List([\{arg_strs}]))")
      }
      let joined_ctors = ctor_specs.join(", ")
      decl_lines.push(
        "    let (ith, rth) = @ind_types.define_type_spec(@list.List([(@kernel.mk_vartype(\{mbt_str(adt.hol_name)}), @list.List([\{joined_ctors}]))]))",
      )
      decl_lines.push("    induct[\{mbt_str(adt.hol_name)}] = ith")
      decl_lines.push("    recursion[\{mbt_str(adt.hol_name)}] = rth")
      if adt.is_struct {
        let mk = adt.ctors[0]
        let struct_ty = emit_type(Adt(adt.mbt_name), adt_map, None)
        for i, _ in adt.field_names {
          let proj_hol = adt.field_hol_names[i]
          let fty = emit_type(mk.arg_types[i], adt_map, None)
          decl_lines.push("    {")
          let pvars : Array[String] = []
          for j, fnj in adt.field_names {
            let tj = emit_type(mk.arg_types[j], adt_map, None)
            decl_lines.push(
              "      let v_\{j} = @kernel.mk_var(\{mbt_str(fnj)}, \{tj})",
            )
            pvars.push("v_\{j}")
          }
          let pvars_list = pvars.join(", ")
          decl_lines.push(
            "      let fvar = @kernel.mk_var(\{mbt_str(proj_hol)}, @basics.mk_fun_ty(\{struct_ty}, \{fty}))",
          )
          decl_lines.push(
            "      let pat = @basics.list_mk_icomb(\{mbt_str(mk.hol_name)}, @list.List([\{pvars_list}]))",
          )
          decl_lines.push(
            "      let eqn = @bool.list_mk_forall(@list.List([\{pvars_list}]), @basics.mk_eq(@kernel.mk_comb(fvar, pat), v_\{i}))",
          )
          decl_lines.push(
            "      defs[\{mbt_str(proj_hol)}] = @recursion.new_recursive_definition(rth)(eqn)",
          )
          decl_lines.push("    }")
        }
      }
      decl_lines.push("  }")
    }
    for v in m.values {
      match v {
        ConstDecl(c) => {
          decl_lines.push(
            "  // Lifted const from \{sanitize_comment(c.source_loc)}: \{sanitize_comment(c.mbt_name)}",
          )
          decl_lines.push("  {")
          let cty = emit_type(c.ty, adt_map, None)
          let rhs = emit_expr(c.value, adt_map, None)
          decl_lines.push(
            "    let lhs = @kernel.mk_var(\{mbt_str(c.hol_name)}, \{cty})",
          )
          decl_lines.push("    let eq = @basics.mk_eq(lhs, \{rhs})")
          decl_lines.push(
            "    defs[\{mbt_str(c.hol_name)}] = @drule.new_definition(eq)",
          )
          decl_lines.push("  }")
        }
        FnDecl(f) => {
          decl_lines.push(
            "  // Lifted fn from \{sanitize_comment(f.source_loc)}: \{sanitize_comment(f.mbt_name)}",
          )
          decl_lines.push("  {")
          let full_fn_ty = emit_type(
            Fun(f.params.map(p => p.2), f.ret_ty),
            adt_map,
            None,
          )
          decl_lines.push(
            "    let fvar = @kernel.mk_var(\{mbt_str(f.hol_name)}, \{full_fn_ty})",
          )
          match f.body {
            Direct(expr) => {
              let pvars : Array[String] = []
              for i, p in f.params {
                let pty = emit_type(p.2, adt_map, None)
                decl_lines.push(
                  "    let p_\{i} = @kernel.mk_var(\{mbt_str(p.1)}, \{pty})",
                )
                pvars.push("p_\{i}")
              }
              let rhs = emit_expr(expr, adt_map, None)
              let lhs = if pvars.is_empty() {
                "fvar"
              } else {
                "@basics.list_mk_comb(fvar, @list.List([" +
                pvars.join(", ") +
                "]))"
              }
              decl_lines.push("    let eq = @basics.mk_eq(\{lhs}, \{rhs})")
              decl_lines.push(
                "    defs[\{mbt_str(f.hol_name)}] = @drule.new_definition(eq)",
              )
            }
            MatchOnParam(pidx, target, arms) => {
              match target {
                UserEnum(adt_mbt) => {
                  let adt_hol = adt_map[adt_mbt].hol_name
                  decl_lines.push(
                    "    let rth = recursion[\{mbt_str(adt_hol)}]",
                  )
                }
                BuiltinList(_) =>
                  decl_lines.push(
                    "    let rth = @ind_types.thm(\"list_RECURSION\")",
                  )
                BuiltinOption(_) =>
                  decl_lines.push(
                    "    let rth = @ind_types.thm(\"option_RECURSION\")",
                  )
              }
              let arm_vars : Array[String] = []
              for ai, arm in arms {
                let a_name = "arm_\{ai}"
                arm_vars.push(a_name)
                decl_lines.push("    let \{a_name} = {")
                let qvars : Array[String] = []
                for pi, p in f.params {
                  if pi != pidx {
                    let pty = emit_type(p.2, adt_map, None)
                    decl_lines.push(
                      "      let p_\{pi} = @kernel.mk_var(\{mbt_str(p.1)}, \{pty})",
                    )
                    qvars.push("p_\{pi}")
                  }
                }
                let bvars : Array[String] = []
                for bi, b in arm.binders {
                  let bty = emit_type(b.2, adt_map, None)
                  decl_lines.push(
                    "      let b_\{bi} = @kernel.mk_var(\{mbt_str(b.1)}, \{bty})",
                  )
                  bvars.push("b_\{bi}")
                  qvars.push("b_\{bi}")
                }
                let scrut_ty = f.params[pidx].2
                let pat_expr = if bvars.is_empty() {
                  "@basics.mk_mconst(\{mbt_str(arm.ctor_hol_name)}, \{emit_type(scrut_ty, adt_map, None)})"
                } else {
                  "@basics.list_mk_icomb(\{mbt_str(arm.ctor_hol_name)}, @list.List([" +
                  bvars.join(", ") +
                  "]))"
                }
                decl_lines.push("      let pat = \{pat_expr}")
                let call_args : Array[String] = []
                for pi in 0..<f.params.length() {
                  if pi == pidx {
                    call_args.push("pat")
                  } else {
                    call_args.push("p_\{pi}")
                  }
                }
                let rhs = emit_expr(arm.body, adt_map, Some("fvar"))
                decl_lines.push(
                  "      let eq = @basics.mk_eq(@basics.list_mk_comb(fvar, @list.List([\{call_args.join(", ")}])), \{rhs})",
                )
                if qvars.is_empty() {
                  decl_lines.push("      eq")
                } else {
                  decl_lines.push(
                    "      @bool.list_mk_forall(@list.List([\{qvars.join(", ")}]), eq)",
                  )
                }
                decl_lines.push("    }")
              }
              let mut conj = arm_vars[arm_vars.length() - 1]
              for ai = arm_vars.length() - 2; ai >= 0; ai = ai - 1 {
                conj = "@bool.mk_conj(\{arm_vars[ai]}, \{conj})"
              }
              decl_lines.push("    let eqns = \{conj}")
              decl_lines.push(
                "    defs[\{mbt_str(f.hol_name)}] = @recursion.new_recursive_definition(rth)(eqns)",
              )
            }
          }
          decl_lines.push("  }")
        }
      }
    }
    lines.push("///|")
    lines.push("\{vis}struct LiftedTheory {")
    lines.push("  induct : Map[String, @kernel.Thm]")
    lines.push("  recursion : Map[String, @kernel.Thm]")
    lines.push("  defs : Map[String, @kernel.Thm]")
    lines.push("}")
    lines.push("")
    body_lines.push("///|")
    body_lines.push("\{vis}fn load_lifted() -> LiftedTheory raise {")
    body_lines.push("  @words.load()")
    body_lines.push("  let induct : Map[String, @kernel.Thm] = Map([])")
    body_lines.push("  let recursion : Map[String, @kernel.Thm] = Map([])")
    body_lines.push("  let defs : Map[String, @kernel.Thm] = Map([])")
    for dl in decl_lines {
      body_lines.push(dl)
    }
    body_lines.push("  { induct, recursion, defs }")
    body_lines.push("}")
    body_lines.push("")
  }
  let body_text = body_lines.join("\n")
  let need_word_lit = body_text.contains("lift_word_lit(")
  let need_word_ty = need_word_lit || body_text.contains("lift_word_ty(")
  let need_int_neg = body_text.contains("lift_int_neg_lit(")
  let need_int_lit = need_int_neg || body_text.contains("lift_int_lit(")
  if need_word_ty {
    lines.push("///|")
    lines.push("fn lift_word_ty(bits : Int32) -> @kernel.HolType raise {")
    lines.push("  @words.mk_word_ty(@num.num_of_int(bits))")
    lines.push("}")
    lines.push("")
  }
  if need_word_lit {
    lines.push("///|")
    lines.push(
      "fn lift_word_lit(bits : Int32, dec : String) -> @kernel.Term raise {",
    )
    lines.push("  let n = @nums.mk_numeral(@num.num_of_string(dec))")
    lines.push(
      "  let fty = @basics.mk_fun_ty(@kernel.mk_type(\"num\", @list.List([])), lift_word_ty(bits))",
    )
    lines.push("  @kernel.mk_comb(@basics.mk_mconst(\"word\", fty), n)")
    lines.push("}")
    lines.push("")
  }
  if need_int_lit {
    lines.push("///|")
    lines.push("fn lift_int_lit(dec : String) -> @kernel.Term raise {")
    lines.push("  let n = @nums.mk_numeral(@num.num_of_string(dec))")
    lines.push("  @basics.list_mk_icomb(\"int_of_num\", @list.List([n]))")
    lines.push("}")
    lines.push("")
  }
  if need_int_neg {
    lines.push("///|")
    lines.push("fn lift_int_neg_lit(dec : String) -> @kernel.Term raise {")
    lines.push(
      "  @basics.list_mk_icomb(\"int_neg\", @list.List([lift_int_lit(dec)]))",
    )
    lines.push("}")
    lines.push("")
  }
  lines.join("\n") + body_text
}
