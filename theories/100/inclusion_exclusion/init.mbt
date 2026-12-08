// 100/inclusion_exclusion.ml: the load steps are generated (inclusion_exclusion.mbt).

///|
// Keep this package dependency for theory initialization.
using @define {}

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load 100/inclusion_exclusion.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(() => ()) catch {
      e =>
        abort(
          "HOL Light: fast-loading 100/inclusion_exclusion failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("100/inclusion_exclusion")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading 100/inclusion_exclusion.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}
