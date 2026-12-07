// Library/ringtheory.ml: the load steps are generated (ringtheory.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Library/ringtheory.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @binomial.load()
  @pocklington.load()
  @card.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Library/ringtheory failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Library/ringtheory")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Library/ringtheory.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_166()
  step_201()
  step_332()
  step_592()
  step_593()
  step_594()
  step_595()
  step_720()
  step_873()
  step_874()
  step_875()
  step_1456()
  step_1478()
  step_1479()
  step_2153()
  step_2154()
  step_2158()
}
