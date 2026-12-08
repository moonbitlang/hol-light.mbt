// Tutorial/Semantics_of_programming_languages_deep.ml: the load steps are generated (Semantics_of_programming_languages_deep.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Tutorial/Semantics_of_programming_languages_deep.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Tutorial/Semantics_of_programming_languages_deep failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Tutorial/Semantics_of_programming_languages_deep")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Tutorial/Semantics_of_programming_languages_deep.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
}
