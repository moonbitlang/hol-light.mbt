// ===========================================================================
// Global kernel state.
//
// All mutable tables of the HOL kernel live in a single private struct so
// declarations and `with_trusted_import` rollback cannot drift out of sync.
//
// Built-in `Map` is an insertion-ordered linked hash map, so `type_constants`
// and `term_constants` are the single source of truth for both O(1) lookup
// and declaration order; `axioms`, `definitions`, and `trusted_theories` are
// append-only arrays rolled back via `truncate`. The most-recent-first
// `ReadOnlyArray` snapshots returned by the public query functions are built
// lazily and cached so repeated calls are O(1) and preserve `physical_equal`.
// ===========================================================================

///|
priv struct KernelState {
  mut type_constants : Map[String, Int64]
  mut type_constants_cache : ReadOnlyArray[(String, Int64)]?
  mut term_constants : Map[String, HolType]
  mut term_constants_cache : ReadOnlyArray[(String, HolType)]?
  axioms : Array[Thm]
  mut axioms_cache : ReadOnlyArray[Thm]?
  definitions : Array[Thm]
  mut definitions_cache : ReadOnlyArray[Thm]?
  trusted_theories : Array[String]
  mut trusted_theories_cache : ReadOnlyArray[String]?
}

///|
priv struct KernelSnapshot {
  type_constants : Map[String, Int64]
  type_constants_cache : ReadOnlyArray[(String, Int64)]?
  term_constants : Map[String, HolType]
  term_constants_cache : ReadOnlyArray[(String, HolType)]?
  axioms_len : Int32
  axioms_cache : ReadOnlyArray[Thm]?
  definitions_len : Int32
  definitions_cache : ReadOnlyArray[Thm]?
  trusted_theories_len : Int32
  trusted_theories_cache : ReadOnlyArray[String]?
}

///|
/// The single mutable kernel state.
///
/// Initial entries are inserted oldest-first (`"fun"` before `"bool"`), so
/// `types()` returns `[("bool", 0L), ("fun", 2L)]` and `constants()` starts
/// with `[("=", fun_ty(aty, fun_ty(aty, bool_ty)))]`.
let kernel_state : KernelState = {
  type_constants: { "fun": 2L, "bool": 0L },
  type_constants_cache: None,
  term_constants: { "=": fun_ty(aty, fun_ty(aty, bool_ty)) },
  term_constants_cache: None,
  axioms: [],
  axioms_cache: None,
  definitions: [],
  definitions_cache: None,
  trusted_theories: [],
  trusted_theories_cache: None,
}

///|
fn[T] rev_readonly(arr : Array[T]) -> ReadOnlyArray[T] {
  let n = arr.length()
  ReadOnlyArray::makei(n, i => arr[n - 1 - i])
}

///|
fn[K, V] map_rev_readonly(m : Map[K, V]) -> ReadOnlyArray[(K, V)] {
  let arr : Array[(K, V)] = Array(capacity=m.length())
  m.each((k, v) => arr.push((k, v)))
  arr.rev_in_place()
  ReadOnlyArray::from_array(arr)
}

///|
fn KernelState::types(self : KernelState) -> ReadOnlyArray[(String, Int64)] {
  match self.type_constants_cache {
    Some(arr) => arr
    None => {
      let arr = map_rev_readonly(self.type_constants)
      self.type_constants_cache = Some(arr)
      arr
    }
  }
}

///|
fn KernelState::constants(
  self : KernelState,
) -> ReadOnlyArray[(String, HolType)] {
  match self.term_constants_cache {
    Some(arr) => arr
    None => {
      let arr = map_rev_readonly(self.term_constants)
      self.term_constants_cache = Some(arr)
      arr
    }
  }
}

///|
fn KernelState::axioms(self : KernelState) -> ReadOnlyArray[Thm] {
  match self.axioms_cache {
    Some(arr) => arr
    None => {
      let arr = rev_readonly(self.axioms)
      self.axioms_cache = Some(arr)
      arr
    }
  }
}

///|
fn KernelState::definitions(self : KernelState) -> ReadOnlyArray[Thm] {
  match self.definitions_cache {
    Some(arr) => arr
    None => {
      let arr = rev_readonly(self.definitions)
      self.definitions_cache = Some(arr)
      arr
    }
  }
}

///|
fn KernelState::trusted_theories(self : KernelState) -> ReadOnlyArray[String] {
  match self.trusted_theories_cache {
    Some(arr) => arr
    None => {
      let arr = rev_readonly(self.trusted_theories)
      self.trusted_theories_cache = Some(arr)
      arr
    }
  }
}

///|
fn KernelState::add_type(
  self : KernelState,
  name : String,
  arity : Int64,
) -> Unit {
  self.type_constants[name] = arity
  self.type_constants_cache = None
}

///|
fn KernelState::add_constant(
  self : KernelState,
  name : String,
  ty : HolType,
) -> Unit {
  self.term_constants[name] = ty
  self.term_constants_cache = None
}

///|
fn KernelState::add_axiom(self : KernelState, th : Thm) -> Unit {
  self.axioms.push(th)
  self.axioms_cache = None
}

///|
fn KernelState::add_definition(self : KernelState, th : Thm) -> Unit {
  self.definitions.push(th)
  self.definitions_cache = None
}

///|
fn KernelState::add_trusted_theory(self : KernelState, name : String) -> Unit {
  self.trusted_theories.push(name)
  self.trusted_theories_cache = None
}

///|
fn KernelState::snapshot(self : KernelState) -> KernelSnapshot {
  {
    type_constants: self.type_constants.copy(),
    type_constants_cache: self.type_constants_cache,
    term_constants: self.term_constants.copy(),
    term_constants_cache: self.term_constants_cache,
    axioms_len: self.axioms.length(),
    axioms_cache: self.axioms_cache,
    definitions_len: self.definitions.length(),
    definitions_cache: self.definitions_cache,
    trusted_theories_len: self.trusted_theories.length(),
    trusted_theories_cache: self.trusted_theories_cache,
  }
}

///|
fn KernelState::restore(self : KernelState, snap : KernelSnapshot) -> Unit {
  self.type_constants = snap.type_constants
  self.type_constants_cache = snap.type_constants_cache
  self.term_constants = snap.term_constants
  self.term_constants_cache = snap.term_constants_cache
  self.axioms.truncate(snap.axioms_len)
  self.axioms_cache = snap.axioms_cache
  self.definitions.truncate(snap.definitions_len)
  self.definitions_cache = snap.definitions_cache
  self.trusted_theories.truncate(snap.trusted_theories_len)
  self.trusted_theories_cache = snap.trusted_theories_cache
}
