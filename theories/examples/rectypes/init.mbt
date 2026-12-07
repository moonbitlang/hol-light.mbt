// Examples/rectypes.ml: the load steps are generated (rectypes.mbt).

///|
// Keep this package dependency for theory initialization.
using @define {}

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Examples/rectypes.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(() => ()) catch {
      e =>
        abort(
          "HOL Light: fast-loading Examples/rectypes failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Examples/rectypes")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Examples/rectypes.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}
