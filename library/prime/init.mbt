// Library/prime.ml: the load steps are generated (prime.mbt).

///|
// Keep this package dependency for theory initialization.
using @define {}

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Library/prime.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if skipped.val {
    return
  }
  if @theory.fast_load.val {
    let hit = load_artifact() catch {
      e =>
        abort(
          "HOL Light: fast-loading Library/prime failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  artifact_mark.val = Some(@kernel.mark_theory())
  artifact_pair_defs_len.val = @pair.the_definitions().val.length()
  @theory.begin_theory("Library/prime")
  load_steps() catch {
    e => abort("HOL Light: loading Library/prime.ml failed: " + e.to_string())
  }
  @theory.end_theory()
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
