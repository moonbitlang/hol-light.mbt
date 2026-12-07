// Library/products.ml: the load steps are generated (products.mbt).

///|
// Keep this package dependency for theory initialization.
using @define {}

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Library/products.ml (once), after the files it needs.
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
          "HOL Light: fast-loading Library/products failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Library/products")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Library/products.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
let skipped : Ref[Bool] = Ref::{ val: false, }

///|
/// Leave this file's own steps out of what is loaded after this call: a
/// file that upstream loads without it (tools/ocaml_ref/theory.py,
/// CHAIN_SKIP).
pub fn skip_load() -> Unit {
  skipped.val = true
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_47()
  step_97()
  step_98()
  step_152()
}
