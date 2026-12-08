// Examples/pseudoprime.ml: the load steps are generated (pseudoprime.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Examples/pseudoprime.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @jacobi.load()
  @miller_rabin.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(() => ()) catch {
      e =>
        abort(
          "HOL Light: fast-loading Examples/pseudoprime failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Examples/pseudoprime")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Examples/pseudoprime.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}
