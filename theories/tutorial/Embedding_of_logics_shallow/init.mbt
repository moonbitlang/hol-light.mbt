// Tutorial/Embedding_of_logics_shallow.ml: the load steps are generated (Embedding_of_logics_shallow.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Tutorial/Embedding_of_logics_shallow.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Tutorial/Embedding_of_logics_shallow failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Tutorial/Embedding_of_logics_shallow")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Tutorial/Embedding_of_logics_shallow.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_16()
}
