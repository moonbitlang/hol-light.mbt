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
    let hit = load_artifact() catch {
      e =>
        abort(
          "HOL Light: fast-loading Library/ringtheory failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  artifact_mark.val = Some(@kernel.mark_theory())
  artifact_pair_defs_len.val = @pair.the_definitions().val.length()
  @theory.begin_theory("Library/ringtheory")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Library/ringtheory.ml failed: " + e.to_string())
  }
  @theory.end_theory()
}
