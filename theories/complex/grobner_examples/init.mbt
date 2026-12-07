// Complex/grobner_examples.ml: the load steps are generated (grobner_examples.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Complex/grobner_examples.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @quelim_examples.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Complex/grobner_examples failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Complex/grobner_examples")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Complex/grobner_examples.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Complex/grobner_examples.ml (once) as `needs` does: after what it needs itself, not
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
          "HOL Light: fast-loading Complex/grobner_examples failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Complex/grobner_examples")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Complex/grobner_examples.ml failed: " +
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
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_16()
  step_17()
  step_18()
  step_19()
  step_29()
  step_40()
  step_42()
}
