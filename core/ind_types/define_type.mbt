///|
type TypeSpec = @list.List[
  (@kernel.HolType, @list.List[(String, @list.List[@kernel.HolType])]),
]

///|
let spec_key_prefix = "define_type_spec:"

///|
/// The theory registry persists a single string key per definition in .holi.
/// Textual definitions keep their original source. Structured keys encode
/// variables as strings and type applications as pairs of a name and its
/// arguments. This preserves order and escapes names without using HOL syntax.
fn spec_key(spec : TypeSpec) -> String {
  fn encode(ty : @kernel.HolType) -> Json {
    match ty {
      Tyvar(name) => Json(name)
      Tyapp(name, args) => Json((name, args.map(encode)))
    }
  }
  let entries = spec.map(entry => {
    (encode(entry.0), entry.1.map(c => (c.0, c.1.map(encode))))
  })
  spec_key_prefix + Json(entries).stringify()
}

///|
/// Index parsed definitions by their original structure so a later structured
/// call can reuse the source key without reinterpreting names or abbreviations.
let spec_sources : Map[TypeSpec, String] = Map([])

///|
fn define_type_checked(
  spec : TypeSpec,
  source : String?,
) -> (@kernel.Thm, @kernel.Thm) raise {
  let names = spec.map(entry => @kernel.dest_vartype(entry.0))
  if names.is_empty() || spec.any(entry => entry.1.is_empty()) {
    raise Failure(
      "define_type: expected at least one type and a constructor for each type",
    )
  }
  if @lib.setify(names).length() != names.length() {
    raise Failure("define_type: multiple definitions of a type")
  }
  let constructors = spec.map(entry => entry.1.map(c => c.0)).flatten()
  if @lib.setify(constructors).length() != constructors.length() {
    raise Failure("define_type: multiple instances of a constructor")
  }
  let key = spec_key(spec)
  let registry = the_inductive_types()
  let previous_key = match source {
    None => spec_sources.get(spec).unwrap_or(key)
    Some(_) => key
  }
  if registry.val.lookup(previous_key) is Some(result) {
    @lib.warn(true, "Benign redefinition of inductive type")
    return result
  }
  for name in names {
    if @lib.can(@kernel.get_type_arity, name) {
      raise Failure("define_type: type :\{name} already defined")
    }
  }
  for name in constructors {
    if @lib.can(@kernel.get_const_type, name) {
      raise Failure("define_type: constant \{name} already defined")
    }
  }
  // The raw definition installs the per-type induction, recursion and
  // constructor theorems. Record the whole group only after it succeeds.
  let result = define_type_raw(spec)
  registry.val = registry.val.prepend((source.unwrap_or(key), result))
  if source is Some(s) {
    spec_sources[spec] = s
  }
  result
}

///|
/// Define one or more inductive types and return their induction and recursion
/// theorems. Each head is a type variable named after the new type. Use that
/// same variable in constructor arguments for recursive references.
pub fn define_type_spec(spec : TypeSpec) -> (@kernel.Thm, @kernel.Thm) raise {
  define_type_checked(spec, None)
}

///|
/// Define inductive types written as MoonBit enums, for example
/// `define_type("enum Tree { Leaf(Num); Node(Tree, Tree) }")`.
pub fn define_type(s : String) -> (@kernel.Thm, @kernel.Thm) raise {
  // Exact lookup must precede parsing, including for the legacy list,
  // option and sum keys installed when this theory loads.
  if !s.has_prefix(spec_key_prefix) &&
    the_inductive_types().val.lookup(s) is Some(result) {
    @lib.warn(true, "Benign redefinition of inductive type")
    return result
  }
  define_type_checked(@term_syntax.parse_type_definition(s), Some(s))
}
