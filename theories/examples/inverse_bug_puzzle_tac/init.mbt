// Examples/inverse_bug_puzzle_tac.ml: the load steps are generated (inverse_bug_puzzle_tac.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Examples/inverse_bug_puzzle_tac.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @determinants.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Examples/inverse_bug_puzzle_tac failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Examples/inverse_bug_puzzle_tac")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Examples/inverse_bug_puzzle_tac.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_2()
}
