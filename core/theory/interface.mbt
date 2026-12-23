// ===========================================================================
// Helpers for checked-in human-readable `.holi` theory interfaces:
//   - Each theory package stores its interface as a checked-in multi-line `#|`
//     string in `<pkg>/interface.mbt` and registers it via `register_interface`.
//   - Works identically on `wasm` and `native` with zero external disk/cache I/O.
//   - On a miss (`None`), or for theories marked with `force_prove`, theories
//     transparently fall back to proving from scratch.
// ===========================================================================

///|
/// When `true`, theories with a registered `.holi` interface fast-load from
/// it instead of running proof tactics from scratch. Defaults to `true`
/// (each package's own test calls `force_prove` to prove itself from scratch
/// while fast-loading upstream dependencies).
pub let fast_load : Ref[Bool] = Ref::{ val: true, }

///|
/// When `true`, `Store::mark_proof_end()` exports each proved theory's `.holi`
/// interface as it finishes and passes `(theory, text)` to `on_export`.
pub let export_on_load : Ref[Bool] = Ref::{ val: false, }

///|
pub let on_export : Ref[(String, String) -> Unit] = Ref::{
  val: fn(_, _) { () },
}

///|
let interface_registry : Map[String, String] = Map([])

///|
let force_prove_set : Map[String, Bool] = Map([])

///|
/// Force `theory` to prove from scratch even when `fast_load.val` is `true`,
/// while allowing all of its dependencies to fast-load from their interfaces.
pub fn force_prove(theory : String) -> Unit {
  force_prove_set[theory] = true
}

///|
/// Clear all `force_prove` overrides.
pub fn clear_force_prove() -> Unit {
  force_prove_set.clear()
}

///|
/// Register a checked-in `.holi` interface string for `theory`.
pub fn register_interface(theory : String, text : String) -> Unit {
  interface_registry[theory] = text
}

///|
/// Whether a `.holi` interface has been registered for `theory`.
pub fn has_interface(theory : String) -> Bool {
  interface_registry.contains(theory)
}

///|
/// Look up the registered `.holi` interface string for `theory`.
pub fn lookup_interface(theory : String) -> String? {
  interface_registry.get(theory)
}

///|
/// Record kernel & derived-state checkpoints right before running a theory's
/// proof steps, so `export_interface()` can capture everything proved by this
/// theory.
pub fn Store::mark_proof_start(self : Store) -> Unit {
  self.kernel_mark = Some(mark_kernel())
  self.state_mark = Some(mark_derived_state())
}

///|
/// Called right after a theory's proof steps complete. If `export_on_load.val`
/// is `true`, immediately exports this theory's `.holi` interface to `on_export`.
pub fn Store::mark_proof_end(self : Store) -> Unit {
  if export_on_load.val {
    let text = self.export_interface()
    (on_export.val)(self.theory, text)
  }
}

///|
/// Export a human-readable `.holi` theory interface for this store.
/// Must be called after `load()` ran in full proof mode.
pub fn Store::export_interface(self : Store) -> String {
  let kmark = match self.kernel_mark {
    Some(m) => m
    None =>
      abort(
        "HOL Light: export_interface(" +
        self.theory +
        "): theory was not loaded in proof mode",
      )
  }
  export_interface_text(
    self.theory,
    kmark,
    self.state_mark,
    self.thms.iter(),
    self.thm_lists.iter(),
  )
}

///|
/// Export a human-readable `.holi` interface by theory name.
pub fn export_theory_interface(theory : String) -> String {
  match get_store(theory) {
    Some(s) => s.export_interface()
    None =>
      abort("HOL Light: export_theory_interface: unknown theory " + theory)
  }
}

///|
/// Try to fast-load this theory from its registered `.holi` interface.
/// Returns `true` on a hit (having imported all declarations, populated
/// `self`, restored derived HOL Light state stores, and executed `run_hooks`),
/// or `false` if fast-loading is disabled, `force_prove` is set for this theory,
/// or no interface is registered.
pub fn Store::try_fast_load(
  self : Store,
  run_hooks : () -> Unit raise?,
) -> Bool raise {
  if !fast_load.val {
    return false
  }
  if force_prove_set.contains(self.theory) {
    return false
  }
  let text = match lookup_interface(self.theory) {
    Some(s) => s
    None => return false
  }
  import_interface_text(self.theory, text, self)
  run_hooks()
  true
}
