// Multivariate/degree.ml: the load steps are generated (degree.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/degree.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @polytope.load()
  @homology.load()
  @polytope.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/degree failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/degree")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/degree.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_28()
  step_41()
  step_44()
  step_122()
  step_124()
  step_137()
  step_139()
  step_146()
  step_148()
}
