// Rqe/list_rewrites.ml: the load steps are generated (list_rewrites.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Rqe/list_rewrites.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @rqe_real.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Rqe/list_rewrites failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Rqe/list_rewrites")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Rqe/list_rewrites.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Rqe/list_rewrites.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Rqe/list_rewrites failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Rqe/list_rewrites")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Rqe/list_rewrites.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_2()
  step_3()
  step_4()
}
