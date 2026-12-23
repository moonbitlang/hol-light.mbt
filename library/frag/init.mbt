// Library/frag.ml: the load steps are generated (frag.mbt).

///|
// Keep this package dependency for theory initialization.
using @define {}

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Library/frag.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if skipped.val {
    return
  }
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Library/frag failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Library/frag")
  load_steps() catch {
    e => abort("HOL Light: loading Library/frag.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
let skipped : Ref[Bool] = Ref::{ val: false, }

///|
/// Skip this file's steps when loading a theory that upstream loads without it.
pub fn skip_load() -> Unit {
  skipped.val = true
}

///|
fn load_hooks() -> Unit raise {
  step_17()
}
