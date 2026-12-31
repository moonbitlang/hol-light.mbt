// ===========================================================================
// Stage 2: Strict Type Resolution, Validation, & Hygienic Lowering
// ===========================================================================

///|
fn resolve_type(
  ty : @syntax.Type,
  file : String,
  known_adts : Map[String, LAdt],
  file_imports : Map[String, Map[String, String]],
  using_aliases : Map[String, String],
) -> LType raise LiftError {
  match ty {
    Name(constr_id~, tys~, loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      let arg_tys : Array[LType] = []
      for t in tys {
        arg_tys.push(
          resolve_type(t, file, known_adts, file_imports, using_aliases),
        )
      }
      match constr_id.id {
        Dot(pkg="list", id="List") => {
          require_pkg_binding(
            file_imports, file, "list", "moonbitlang/core/list", sloc,
          )
          guard arg_tys is [inner] else {
            fail_lift(sloc, "`@list.List` expects exactly 1 type argument")
            return Bool
          }
          return List(inner)
        }
        Dot(pkg="hol_model", id="Nat") => {
          require_pkg_binding(
            file_imports, file, "hol_model", "moonbitlang/hol_light/hol_model", sloc,
          )
          if !arg_tys.is_empty() {
            fail_lift(sloc, "`@hol_model.Nat` takes no type arguments")
          }
          return Nat
        }
        Dot(pkg~, id~) => {
          fail_lift(sloc, "unsupported qualified type `@\{pkg}.\{id}`")
          return Bool
        }
        Ident(name~) => {
          // R4 P0-2: Reject `using` aliases shadowing types/builtins!
          if using_aliases.get(name) is Some(uloc) {
            fail_lift(
              sloc,
              "type `\{name}` is shadowed by `using` declaration at \{uloc}, which is not supported in HOL lifting",
            )
          }
          // P0-2: Check user-declared types FIRST so `enum BigInt` / `enum Option`
          // can never silently resolve to a built-in HOL type!
          if known_adts.contains(name) {
            if !arg_tys.is_empty() {
              fail_lift(
                sloc,
                "generic user datatype `\{name}` is not supported in v1",
              )
            }
            return Adt(name)
          }
          match name {
            "Bool" => {
              if !arg_tys.is_empty() {
                fail_lift(sloc, "`Bool` takes no type arguments")
              }
              Bool
            }
            "Byte" => {
              if !arg_tys.is_empty() {
                fail_lift(sloc, "`Byte` takes no type arguments")
              }
              Word(8, false)
            }
            "Int" | "Int32" => {
              if !arg_tys.is_empty() {
                fail_lift(sloc, "`\{name}` takes no type arguments")
              }
              Word(32, true)
            }
            "UInt" | "UInt32" => {
              if !arg_tys.is_empty() {
                fail_lift(sloc, "`\{name}` takes no type arguments")
              }
              Word(32, false)
            }
            "Int64" => {
              if !arg_tys.is_empty() {
                fail_lift(sloc, "`Int64` takes no type arguments")
              }
              Word(64, true)
            }
            "UInt64" => {
              if !arg_tys.is_empty() {
                fail_lift(sloc, "`UInt64` takes no type arguments")
              }
              Word(64, false)
            }
            "BigInt" => {
              if !arg_tys.is_empty() {
                fail_lift(sloc, "`BigInt` takes no type arguments")
              }
              BigInt
            }
            "Option" => {
              guard arg_tys is [inner] else {
                fail_lift(sloc, "`Option` expects exactly 1 type argument")
                return Bool
              }
              Option(inner)
            }
            "List" => {
              guard arg_tys is [inner] else {
                fail_lift(sloc, "`List` expects exactly 1 type argument")
                return Bool
              }
              List(inner)
            }
            _ => {
              fail_lift(
                sloc,
                "unsupported or unknown type `\{name}` (not a built-in liftable type or lifted enum/struct)",
              )
              Bool
            }
          }
        }
      }
    }
    Option(ty=inner, ..) =>
      Option(resolve_type(inner, file, known_adts, file_imports, using_aliases))
    Tuple(tys~, loc~) => {
      let arr : Array[LType] = []
      for t in tys {
        arr.push(resolve_type(t, file, known_adts, file_imports, using_aliases))
      }
      if arr.length() < 2 {
        let sloc = fmt_loc(
          file,
          loc.start.lnum,
          loc.start.cnum - loc.start.bol + 1,
        )
        fail_lift(sloc, "tuple type must have at least 2 elements")
      }
      Tuple(arr)
    }
    Arrow(args~, res~, err~, is_async~, loc~, ..) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      if is_async is Some(_) {
        fail_lift(sloc, "async function types are not supported in HOL lifting")
      }
      match err {
        NoErrorType | Noraise(_) => ()
        _ =>
          fail_lift(
            sloc, "fallible (`raise`) function types are not supported in HOL lifting",
          )
      }
      let p_tys : Array[LType] = []
      for a in args {
        p_tys.push(
          resolve_type(a, file, known_adts, file_imports, using_aliases),
        )
      }
      Fun(
        p_tys,
        resolve_type(res, file, known_adts, file_imports, using_aliases),
      )
    }
    Any(loc~) => {
      let sloc = fmt_loc(
        file,
        loc.start.lnum,
        loc.start.cnum - loc.start.bol + 1,
      )
      fail_lift(sloc, "wildcard `_` type is not supported; use explicit types")
      Bool
    }
    Object(cid) => {
      let sloc = fmt_loc(
        file,
        cid.loc.start.lnum,
        cid.loc.start.cnum - cid.loc.start.bol + 1,
      )
      fail_lift(sloc, "trait object types are not supported in HOL lifting")
      Bool
    }
  }
}

///|
struct LiftEnv {
  prefix : String
  renames : Map[String, String]
  file_imports : Map[String, Map[String, String]]
  using_aliases : Map[String, String]
  pkg_types : Map[String, Bool]
  pkg_ctors : Map[String, Array[String]]
  adts : Map[String, LAdt]
  custom_eq_types : Map[String, Bool]
  consts : Map[String, LConst]
  fn_sigs : Map[String, (String, Array[LType], LType)]
}

///|
enum ResolvedCtor {
  BuiltinNone(LType)
  BuiltinSome(LType?)
  BuiltinEmpty(LType)
  BuiltinMore(LType?)
  UserCtor(LAdt, LCtor)
}

///|
/// Resolve a constructor in MoonBit's exact precedence order:
/// 1. Explicit qualifier (local package enum BEFORE built-in `List`/`Option`!)
/// 2. Expected type (`Option[T]`, `List[T]`, or specific lifted `Adt`) when unqualified
/// 3. Package-wide user constructor ownership (including sibling package files!)
/// 4. Built-in `Option`/`List` fallback only when no package enum owns the name
fn resolve_ctor(
  cname : String,
  qual : ConstrQual,
  expected : LType?,
  env : LiftEnv,
  sloc : String,
) -> ResolvedCtor raise LiftError {
  // Reject `using` aliases shadowing constructors
  if qual is Unqualified && env.using_aliases.get(cname) is Some(uloc) {
    fail_lift(
      sloc,
      "constructor `\{cname}` is shadowed by `using` declaration at \{uloc}, which is not supported in HOL lifting",
    )
  }
  // Step 1: Explicit qualifiers (R5 P0-1: check local enum BEFORE built-in `List`/`Option`!)
  match qual {
    ListPkg =>
      if cname == "Empty" {
        match expected {
          Some(List(inner)) => return BuiltinEmpty(inner)
          _ => {
            fail_lift(sloc, "`Empty` requires a known `List[T]` type")
            return BuiltinEmpty(Bool)
          }
        }
      } else if cname == "More" {
        let hint = match expected {
          Some(List(et)) => Some(et)
          _ => None
        }
        return BuiltinMore(hint)
      } else {
        fail_lift(sloc, "unknown `List` constructor `\{cname}`")
        return BuiltinEmpty(Bool)
      }
    EnumType(tn) => {
      // R6 P0-1 & P0-2: Reject `using` / `#alias` shadowing qualifiers BEFORE built-in dispatch!
      if env.using_aliases.get(tn) is Some(uloc) {
        fail_lift(
          sloc,
          "enum qualifier `\{tn}` is shadowed by `using`/`#alias` at \{uloc}, which is not supported in HOL lifting",
        )
      }
      if env.adts.get(tn) is Some(adt) {
        for c in adt.ctors {
          if c.mbt_name == cname {
            return UserCtor(adt, c)
          }
        }
        fail_lift(sloc, "constructor `\{cname}` does not belong to `\{tn}`")
        return BuiltinNone(Bool)
      }
      if env.pkg_types.contains(tn) {
        fail_lift(
          sloc,
          "enum qualifier `\{tn}` refers to a local package type that was not lifted (cannot fall back to built-in `List`/`Option`)",
        )
        return BuiltinNone(Bool)
      }
      if tn == "List" {
        if cname == "Empty" {
          match expected {
            Some(List(inner)) => return BuiltinEmpty(inner)
            _ => {
              fail_lift(sloc, "`Empty` requires a known `List[T]` type")
              return BuiltinEmpty(Bool)
            }
          }
        } else if cname == "More" {
          let hint = match expected {
            Some(List(et)) => Some(et)
            _ => None
          }
          return BuiltinMore(hint)
        }
      } else if tn == "Option" {
        if cname == "None" {
          match expected {
            Some(Option(inner)) => return BuiltinNone(inner)
            _ => {
              fail_lift(sloc, "`None` requires a known `Option[T]` type")
              return BuiltinNone(Bool)
            }
          }
        } else if cname == "Some" {
          let hint = match expected {
            Some(Option(et)) => Some(et)
            _ => None
          }
          return BuiltinSome(hint)
        }
      }
      fail_lift(sloc, "unknown enum qualifier `\{tn}` for `\{cname}`")
      return BuiltinNone(Bool)
    }
    Unqualified => ()
  }
  // Step 2: Expected type disambiguation (P1-4!)
  match expected {
    Some(Option(inner)) if cname == "None" => return BuiltinNone(inner)
    Some(Option(inner)) if cname == "Some" => return BuiltinSome(Some(inner))
    Some(List(inner)) if cname == "Empty" => return BuiltinEmpty(inner)
    Some(List(inner)) if cname == "More" => return BuiltinMore(Some(inner))
    Some(Adt(adt_name)) =>
      if env.adts.get(adt_name) is Some(adt) {
        for c in adt.ctors {
          if c.mbt_name == cname {
            return UserCtor(adt, c)
          }
        }
      }
    _ => ()
  }
  // Step 3: Unqualified package-wide user constructor ownership (P0-1 & P0-3!)
  if env.pkg_ctors.get(cname) is Some(owners) && !owners.is_empty() {
    if owners.length() > 1 {
      let joined = owners.join(", ")
      fail_lift(
        sloc,
        "ambiguous unqualified constructor `\{cname}` owned by multiple enums [\{joined}]; qualify with `Enum::\{cname}` or add a type annotation",
      )
    }
    let owner = owners[0]
    if env.adts.get(owner) is Some(adt) {
      for c in adt.ctors {
        if c.mbt_name == cname {
          return UserCtor(adt, c)
        }
      }
    }
    fail_lift(
      sloc,
      "constructor `\{cname}` is owned by package enum `\{owner}`, which was not lifted (select `\{owner}` or qualify `Option::`/`@list.`)",
    )
  }
  // Step 4: Built-in fallback only when no package enum owns the constructor name
  if cname == "None" {
    fail_lift(sloc, "`None` requires a known `Option[T]` type")
    BuiltinNone(Bool)
  } else if cname == "Empty" {
    fail_lift(sloc, "`Empty` requires a known `List[T]` type")
    BuiltinEmpty(Bool)
  } else if cname == "Some" {
    BuiltinSome(None)
  } else if cname == "More" {
    BuiltinMore(None)
  } else {
    fail_lift(sloc, "unknown constructor or constant `\{cname}`")
    BuiltinNone(Bool)
  }
}

///|
fn is_eq_safe(ty : LType, env : LiftEnv, visiting : Array[String]) -> Bool {
  match ty {
    Bool | Word(_, _) | Nat | BigInt => true
    Option(inner) | List(inner) => is_eq_safe(inner, env, visiting)
    Tuple(ts) => ts.iter().all(t => is_eq_safe(t, env, visiting))
    Fun(_, _) => false
    Adt(name) => {
      if env.custom_eq_types.contains(name) {
        return false
      }
      if visiting.contains(name) {
        return true
      }
      guard env.adts.get(name) is Some(adt) else { return false }
      if !adt.has_derived_eq {
        return false
      }
      let next = visiting.copy()
      next.push(name)
      for c in adt.ctors {
        for aty in c.arg_types {
          if !is_eq_safe(aty, env, next) {
            return false
          }
        }
      }
      true
    }
  }
}

///|
enum ConstrQual {
  Unqualified
  ListPkg
  EnumType(String)
}

///|
fn validate_constr_qualifier(
  constr : @syntax.Constructor,
  file_imports : Map[String, Map[String, String]],
  file : String,
  loc : String,
) -> ConstrQual raise LiftError {
  let cname = constr.name.name
  match constr.extra_info {
    NoExtraInfo => Unqualified
    Package("list") => {
      require_pkg_binding(
        file_imports, file, "list", "moonbitlang/core/list", loc,
      )
      if cname == "Empty" || cname == "More" {
        ListPkg
      } else {
        fail_lift(loc, "unsupported qualified constructor `@list.\{cname}`")
        Unqualified
      }
    }
    Package(pkg) => {
      fail_lift(
        loc,
        "unsupported qualified constructor or constant `@\{pkg}.\{cname}`",
      )
      Unqualified
    }
    TypeName({ name: Ident(name=tn), .. }) => EnumType(tn)
    TypeName({ name: Dot(pkg="list", id="List"), .. }) => {
      require_pkg_binding(
        file_imports, file, "list", "moonbitlang/core/list", loc,
      )
      if cname == "Empty" || cname == "More" {
        ListPkg
      } else {
        fail_lift(
          loc,
          "unsupported qualified constructor `@list.List::\{cname}`",
        )
        Unqualified
      }
    }
    TypeName({ name: Dot(pkg~, id~), .. }) => {
      fail_lift(
        loc,
        "unsupported qualified constructor `@\{pkg}.\{id}::\{cname}`",
      )
      Unqualified
    }
    TypeNameWithConstrPackage(pkg~, ..) => {
      fail_lift(loc, "unsupported qualified constructor `@\{pkg}::\{cname}`")
      Unqualified
    }
  }
}

///|
/// Central type-checked expression lifter: whenever `expected` is `Some(ty)`,
