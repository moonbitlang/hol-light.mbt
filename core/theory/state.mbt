// ===========================================================================
// Derived HOL Light state caches owned centrally by `core/theory`.
//
// Upstream HOL Light stores these mutable lists in `pair.ml`, `class.ml`,
// `nums.ml`, `ind_defs.ml`, and `ind_types.ml`. Keeping the backing `Ref`s
// here lets `.holi` export/import snapshot and restore them directly
// without circular imports or per-package hooks.
// ===========================================================================

///|
pub let the_definitions : Ref[@list.List[@kernel.Thm]] = Ref::{
  val: @list.List([]),
}

///|
pub let the_specifications : Ref[
  @list.List[((@list.List[String], @kernel.Thm), @kernel.Thm)],
] = Ref::{ val: @list.List([]), }

///|
pub let the_type_definitions : Ref[
  @list.List[((String, String, String), (@kernel.Thm, @kernel.Thm))],
] = Ref::{ val: @list.List([]), }

///|
pub let inductive_type_store : Ref[
  @list.List[(String, (Int64, @kernel.Thm, @kernel.Thm))],
] = Ref::{ val: @list.List([]), }

///|
pub let the_inductive_definitions : Ref[
  @list.List[(@kernel.Thm, @kernel.Thm, @kernel.Thm)],
] = Ref::{ val: @list.List([]), }

///|
pub let monotonicity_theorems : Ref[@list.List[@kernel.Thm]] = Ref::{
  val: @list.List([]),
}

///|
pub let the_inductive_types : Ref[
  @list.List[(String, (@kernel.Thm, @kernel.Thm))],
] = Ref::{ val: @list.List([]), }

///|
pub let distinctness_store : Ref[@list.List[(String, @kernel.Thm)]] = Ref::{
  val: @list.List([]),
}

///|
pub let injectivity_store : Ref[@list.List[(String, @kernel.Thm)]] = Ref::{
  val: @list.List([]),
}

///|
/// Set by `core/ind_types` so restored distinctness/injectivity theorems are
/// also indexed into `basic_rectype_net()`.
pub let on_rectype_thm : Ref[((@kernel.Thm) -> Unit raise)?] = Ref::{
  val: None,
}

///|
priv struct StateMark {
  defs : Int32
  specs : Int32
  tydefs : Int32
  ind_store : Int32
  ind_defs : Int32
  mono_thms : Int32
  ind_types : Int32
  distinct : Int32
  injective : Int32
}

///|
fn mark_derived_state() -> StateMark {
  {
    defs: the_definitions.val.length(),
    specs: the_specifications.val.length(),
    tydefs: the_type_definitions.val.length(),
    ind_store: inductive_type_store.val.length(),
    ind_defs: the_inductive_definitions.val.length(),
    mono_thms: monotonicity_theorems.val.length(),
    ind_types: the_inductive_types.val.length(),
    distinct: distinctness_store.val.length(),
    injective: injectivity_store.val.length(),
  }
}

///|
/// Return the `all.length() - prev_len` newly prepended elements of `all`,
/// ordered oldest-first so prepending on import preserves exact list order.
fn[T] list_delta(all : @list.List[T], prev_len : Int32) -> Array[T] {
  let added = all.length() - prev_len
  if added <= 0 {
    return []
  }
  let rev : Array[T] = Array(capacity=added)
  let mut cur = all
  for _ in 0..<added {
    match cur {
      Empty => break
      More(x, tail=rest) => {
        rev.push(x)
        cur = rest
      }
    }
  }
  rev.rev_in_place()
  rev
}

///|
fn parse_int64_str(s : String) -> Int64 {
  let mut neg = false
  let mut i = 0
  if s.length() > 0 && s[0].to_int() == '-'.to_int() {
    neg = true
    i = 1
  }
  let mut acc : Int64 = 0L
  while i < s.length() {
    let d = s[i].to_int() - '0'.to_int()
    if d >= 0 && d <= 9 {
      acc = acc * 10L + Int32::to_int64(d)
    }
    i = i + 1
  }
  if neg {
    -acc
  } else {
    acc
  }
}
