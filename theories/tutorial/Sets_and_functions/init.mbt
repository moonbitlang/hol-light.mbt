// Tutorial/Sets_and_functions.ml: the load steps are generated (Sets_and_functions.mbt).

///|
// Keep this package dependency for theory initialization.
using @define {}

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Tutorial/Sets_and_functions.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(() => ()) catch {
      e =>
        abort(
          "HOL Light: fast-loading Tutorial/Sets_and_functions failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Tutorial/Sets_and_functions")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Tutorial/Sets_and_functions.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}
