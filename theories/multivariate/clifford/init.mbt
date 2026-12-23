// Multivariate/clifford.ml: the load steps are generated (clifford.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/clifford.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @derivatives.load()
  @vectors.load()
  @binary.load()
  if skipped.val {
    return
  }
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/clifford failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/clifford")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/clifford.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
let skipped : Ref[Bool] = Ref::{ val: false, }

///|
/// Skip this file's steps when loading a theory that upstream loads without it.
pub fn skip_load() -> Unit {
  skipped.val = true
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_20()
  step_22()
  step_44()
  step_46()
  step_62()
  step_74()
  step_87()
  step_109()
  step_110()
  step_112()
}
