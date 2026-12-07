// ===========================================================================
// Per-theory theorem store.
//
// Each theory package declares a single `let thm_store : @theory.Store =
// @theory.store("<theory>")` and stores/fetches its proved theorems by name
// instead of allocating a separate top-level `Cell` per theorem.
// ===========================================================================

///|
pub struct Store {
  priv theory : String
  priv thms : Map[String, @kernel.Thm]
  priv thm_lists : Map[String, @list.List[@kernel.Thm]]
  priv mut proof_mark : @kernel.TheoryMark?
  priv mut state_mark : StateMark?
}

///|
let stores_registry : Map[String, Store] = Map([])

///|
/// Return the theorem store for `theory`, creating and registering it if needed.
pub fn store(theory : String) -> Store {
  match stores_registry.get(theory) {
    Some(s) => s
    None => {
      let s : Store = {
        theory,
        thms: Map([]),
        thm_lists: Map([]),
        proof_mark: None,
        state_mark: None,
      }
      stores_registry[theory] = s
      s
    }
  }
}

///|
/// Look up a registered theorem store by theory name.
pub fn get_store(theory : String) -> Store? {
  stores_registry.get(theory)
}

///|
/// All registered theory stores in registration order.
pub fn all_stores() -> Iter[(String, Store)] {
  stores_registry.iter()
}

///|
pub fn Store::theory(self : Store) -> String {
  self.theory
}

///|
/// Record a proved theorem; aborts if `name` was already set.
pub fn Store::set(self : Store, name : String, thm : @kernel.Thm) -> Unit {
  if self.thms.contains(name) {
    abort("HOL Light: " + self.theory + "." + name + " set twice")
  }
  self.thms[name] = thm
}

///|
/// Fetch a proved theorem; aborts if the theory has not been loaded.
pub fn Store::get(self : Store, name : String) -> @kernel.Thm {
  match self.thms.get(name) {
    Some(thm) => thm
    None =>
      abort(
        "HOL Light: " +
        self.theory +
        "." +
        name +
        " used before its theory was loaded",
      )
  }
}

///|
/// Fetch a proved theorem if present.
pub fn Store::get_opt(self : Store, name : String) -> @kernel.Thm? {
  self.thms.get(name)
}

///|
/// Record a proved theorem list; aborts if `name` was already set.
pub fn Store::set_list(
  self : Store,
  name : String,
  thms : @list.List[@kernel.Thm],
) -> Unit {
  if self.thm_lists.contains(name) {
    abort("HOL Light: " + self.theory + "." + name + " set twice")
  }
  self.thm_lists[name] = thms
}

///|
/// Fetch a proved theorem list; aborts if the theory has not been loaded.
pub fn Store::get_list(self : Store, name : String) -> @list.List[@kernel.Thm] {
  match self.thm_lists.get(name) {
    Some(thms) => thms
    None =>
      abort(
        "HOL Light: " +
        self.theory +
        "." +
        name +
        " used before its theory was loaded",
      )
  }
}

///|
/// Fetch a proved theorem list if present.
pub fn Store::get_list_opt(
  self : Store,
  name : String,
) -> @list.List[@kernel.Thm]? {
  self.thm_lists.get(name)
}

///|
/// Iterate all `(name, thm)` entries in insertion order.
pub fn Store::iter(self : Store) -> Iter[(String, @kernel.Thm)] {
  self.thms.iter()
}

///|
/// Iterate all `(name, thms)` list entries in insertion order.
pub fn Store::iter_lists(
  self : Store,
) -> Iter[(String, @list.List[@kernel.Thm])] {
  self.thm_lists.iter()
}

///|
/// Number of single theorems stored in this theory.
pub fn Store::len(self : Store) -> Int32 {
  self.thms.length()
}
