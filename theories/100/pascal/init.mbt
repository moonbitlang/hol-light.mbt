// 100/pascal.ml: the load steps are generated (pascal.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load 100/pascal.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @cross.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading 100/pascal failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("100/pascal")
  load_steps() catch {
    e => abort("HOL Light: loading 100/pascal.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_3()
  step_4()
  line_tybij_c.set(
    (thm_store.get("line_tybij_1"), thm_store.get("line_tybij_2")),
  )
  step_19()
  step_25()
}
