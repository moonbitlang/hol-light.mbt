// Multivariate/paths.ml: the load steps are generated (paths.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/paths.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @convex.load()
  @homology.load()
  @convex.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/paths failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/paths")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Multivariate/paths.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_15()
  step_17()
  step_19()
  step_21()
  step_23()
  step_25()
  step_27()
  step_29()
  step_31()
  step_33()
  step_35()
  step_37()
  step_39()
  step_41()
  step_43()
  step_45()
  step_117()
  step_119()
  step_140()
  step_142()
  step_165()
  step_167()
  step_214()
  step_216()
  step_252()
  step_260()
  step_378()
  step_380()
  step_382()
  step_384()
  step_632()
  step_635()
  step_814()
  step_816()
  step_827()
  step_839()
  step_843()
  step_898()
  step_900()
  step_925()
  step_927()
}
