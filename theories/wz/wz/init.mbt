// WZ/wz.ml: the load steps are generated (wz.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load WZ/wz.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @gamma.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading WZ/wz failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("WZ/wz")
  load_steps() catch {
    e => abort("HOL Light: loading WZ/wz.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load WZ/wz.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @gamma.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading WZ/wz failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("WZ/wz")
  load_steps() catch {
    e => abort("HOL Light: loading WZ/wz.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_6()
  step_42()
  step_61()
  step_62()
  step_63()
  step_66()
  step_67()
  step_68()
  step_69()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_82()
  step_88()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
}
