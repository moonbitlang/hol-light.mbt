// MoonBit → HOL Light Definition Lifter (v1 — hardened).
//
// Parses a strictly validated, pure functional subset of ordinary MoonBit
// (`enum`, immutable `struct`, `const`/`let`, and pure `fn` — non-recursive or
// structurally recursive over a lifted `enum`, `List[T]`, or `Option[T]`) and
// emits deterministic MoonBit code that constructs conservative HOL Light
// definitions directly via kernel / `ind_types` / `recursion` / `drule` APIs
// (zero HOL term parsing, zero new axioms).
//
// Usage:
//   moon run tools/lift -- [--prefix <p>] [--rename mbt=hol]...
//     [--select <name>... | --all] [--mode standalone|certimoon] [--private]
//     [--source-root <dir>] [--check] [-o <out.mbt>] <file.mbt|dir>...

///|
enum SelectionMode {
  SpecRoots
  Named(Array[String])
  All
}

///|
#derive(Eq, Debug)
enum LType {
  Bool
  Word(Int32, Bool) // (bit_width, is_signed)
  Nat // mathematical natural numbers -> HOL `num`
  BigInt // mathematical integers -> HOL `int`
  Option(LType)
  List(LType)
  Tuple(Array[LType])
  Fun(Array[LType], LType)
  Adt(String) // monomorphic lifted enum/struct (MoonBit name)
}

///|
#derive(Debug)
struct LCtor {
  mbt_name : String
  hol_name : String
  arg_types : Array[LType]
}

///|
#derive(Debug)
struct LAdt {
  mbt_name : String
  hol_name : String
  is_struct : Bool
  has_derived_eq : Bool
  ctors : Array[LCtor]
  field_names : Array[String]
  field_hol_names : Array[String]
  source_loc : String
}

///|
#derive(Debug)
enum LUnOp {
  BoolNot
  WordNeg(Int32)
  IntNeg
}

///|
#derive(Debug)
enum LBinOp {
  BoolAnd
  BoolOr
  Eq
  Neq
  WordAdd(Int32)
  WordSub(Int32)
  WordMul(Int32)
  WordAnd(Int32)
  WordOr(Int32)
  WordXor(Int32)
  WordShl(Int32)
  WordShr(Int32, Bool) // (bits, is_signed)
  WordLt(Int32, Bool)
  WordLe(Int32, Bool)
  WordGt(Int32, Bool)
  WordGe(Int32, Bool)
  NatAdd
  NatSub
  NatMul
  NatDiv
  NatMod
  NatExp
  NatLt
  NatLe
  NatGt
  NatGe
  IntAdd
  IntSub
  IntMul
  IntLt
  IntLe
  IntGt
  IntGe
}

///|
#derive(Debug)
enum LExpr {
  BoolLit(Bool)
  /// Normalized unsigned magnitude in `[0, 2^bits)` with exact signedness.
  WordLit(Int32, Bool, String)
  /// Non-negative decimal numeral for HOL `num`.
  NatLit(String)
  /// Mathematical integer magnitude + sign for HOL `int`.
  IntLit(String, Bool)
  /// Lexically scoped local variable with unique binder ID and hygienic HOL name.
  Var(Int32, String, LType)
  /// Reference to a lifted/imported HOL constant with exact instantiated type.
  ConstRef(String, LType)
  /// Reference to the recursive function head currently being defined.
  RecHead(String, LType)
  UnOp(LUnOp, LExpr, LType)
  BinOp(LBinOp, LExpr, LExpr, LType)
  /// Built-in unary HOL primitive (e.g. `val`, `word`, `SUC`, `FST`, `SND`, `LENGTH`, `REVERSE`).
  Prim1(String, LExpr, LType)
  /// Built-in binary HOL primitive (e.g. `APPEND`, `EL`, `take`, `drop`, `REPLICATE`).
  Prim2(String, LExpr, LExpr, LType)
  If(LExpr, LExpr, LExpr, LType)
  Let(Int32, String, LType, LExpr, LExpr, LType)
  Tuple(Array[LExpr], LType)
  TupleProj(Int32, Int32, LExpr, LType) // (index, arity, expr, field_ty)
  CtorApp(String, Array[LExpr], LType)
  Apply(LExpr, Array[LExpr], LType)
  FieldGet(String, LExpr, LType)
  Lambda(Array[(Int32, String, LType)], LExpr, LType)
}

///|
#derive(Debug)
struct LMatchArm {
  ctor_hol_name : String
  ctor_is_builtin : Bool
  binders : Array[(Int32, String, LType)]
  body : LExpr
}

///|
#derive(Debug)
enum LRecTarget {
  UserEnum(String) // MoonBit ADT name
  BuiltinList(LType)
  BuiltinOption(LType)
}

///|
#derive(Debug)
enum LFnBody {
  Direct(LExpr)
  MatchOnParam(Int32, LRecTarget, Array[LMatchArm])
}

///|
#derive(Debug)
struct LConst {
  mbt_name : String
  hol_name : String
  ty : LType
  value : LExpr
  source_loc : String
}

///|
#derive(Debug)
struct LFn {
  mbt_name : String
  hol_name : String
  params : Array[(Int32, String, LType)]
  ret_ty : LType
  body : LFnBody
  source_loc : String
}

///|
enum LValueDecl {
  ConstDecl(LConst)
  FnDecl(LFn)
}

///|
struct LModule {
  adts : Array[LAdt]
  values : Array[LValueDecl]
}

///|
#derive(Debug)
suberror LiftError {
  LiftError(String)
}

///|
fn fmt_loc(file : String, line : Int32, col : Int32) -> String {
  "\{file}:\{line}:\{col}"
}

///|
fn fail_lift(loc : String, msg : String) -> Unit raise LiftError {
  raise LiftError("\{loc}: \{msg}")
}

///|
fn to_snake_case(name : String) -> String {
  let chars = name.to_array()
  let buf = StringBuilder()
  for i, c in chars {
    if c is ('A'..<='Z') {
      if i > 0 && !(chars[i - 1] is ('A'..<='Z' | '_')) {
        buf.write_char('_')
      }
      buf.write_char((c.to_int() + 32).to_char().unwrap())
    } else {
      buf.write_char(c)
    }
  }
  buf.to_string()
}

///|
fn resolve_hol_name(
  prefix : String,
  mbt_name : String,
  renames : Map[String, String],
) -> String {
  match renames.get(mbt_name) {
    Some(custom) => custom
    None => prefix + to_snake_case(mbt_name)
  }
}

///|
fn resolve_ctor_hol_name(
  prefix : String,
  adt_mbt : String,
  ctor_mbt : String,
  renames : Map[String, String],
) -> String {
  match renames.get("\{adt_mbt}::\{ctor_mbt}") {
    Some(custom) => custom
    None =>
      match renames.get(ctor_mbt) {
        Some(custom) => custom
        None => prefix + to_snake_case(adt_mbt) + "_" + ctor_mbt
      }
  }
}

///|
fn resolve_field_proj_name(
  prefix : String,
  struct_mbt : String,
  field : String,
  renames : Map[String, String],
) -> String {
  match renames.get("\{struct_mbt}.\{field}") {
    Some(custom) => custom
    None => prefix + to_snake_case(struct_mbt) + "_" + field
  }
}

///|
fn expr_type(e : LExpr) -> LType {
  match e {
    BoolLit(_) => Bool
    WordLit(bits, signed, _) => Word(bits, signed)
    NatLit(_) => Nat
    IntLit(_, _) => BigInt
    Var(_, _, ty)
    | ConstRef(_, ty)
    | RecHead(_, ty)
    | UnOp(_, _, ty)
    | BinOp(_, _, _, ty)
    | Prim1(_, _, ty)
    | Prim2(_, _, _, ty)
    | If(_, _, _, ty)
    | Let(_, _, _, _, _, ty)
    | Tuple(_, ty)
    | TupleProj(_, _, _, ty)
    | CtorApp(_, _, ty)
    | Apply(_, _, ty)
    | FieldGet(_, _, ty)
    | Lambda(_, _, ty) => ty
  }
}

// ===========================================================================
// Binder Hygiene & Scope Management (P0-3 & P1-1)
// ===========================================================================

///|
struct BinderAlloc {
  mut next_id : Int32
  used_names : Map[String, Bool]
}

///|
fn BinderAlloc::new() -> BinderAlloc {
  { next_id: 1, used_names: Map([]), }
}

///|
fn BinderAlloc::reserve(self : BinderAlloc, name : String) -> Unit {
  if !name.is_empty() {
    self.used_names[name] = true
  }
}

///|
fn BinderAlloc::fresh(self : BinderAlloc, hint : String) -> (Int32, String) {
  let id = self.next_id
  self.next_id += 1
  let base = if hint.is_empty() || hint == "_" { "v" } else { hint }
  let mut name = base
  let mut suffix : Int32 = 1
  while self.used_names.contains(name) {
    name = "\{base}_\{suffix}"
    suffix += 1
  }
  self.used_names[name] = true
  (id, name)
}

///|
enum LocalBinding {
  /// Ordinary lexically bound variable.
  BoundVar(Int32, String, LType)
  /// Scrutinee reconstructed as its matched constructor pattern inside an arm.
  ScrutineeAlias(LExpr)
}

///|
struct RecSpec {
  fn_mbt : String
  param_idx : Int32
  subterm_ids : Array[Int32]
}
