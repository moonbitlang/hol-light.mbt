// Unity/mk_unity_prog.ml: the load steps are generated (mk_unity_prog.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Unity/mk_unity_prog.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @mk_comp_unity.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Unity/mk_unity_prog failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Unity/mk_unity_prog")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Unity/mk_unity_prog.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Unity/mk_unity_prog.ml (once) as `needs` does: after what it needs itself, not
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
          "HOL Light: fast-loading Unity/mk_unity_prog failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Unity/mk_unity_prog")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Unity/mk_unity_prog.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
  step_15()
  step_16()
  step_19()
  step_20()
  step_21()
  step_22()
  step_23()
  step_24()
  step_34()
  step_45()
  step_51()
  step_61()
  step_64()
  step_71()
  step_74()
  step_93()
  step_96()
  step_99()
  step_104()
  step_106()
  step_110()
  step_114()
  step_118()
  step_122()
  step_124()
}
