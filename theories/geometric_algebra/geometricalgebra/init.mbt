// Geometric_Algebra/geometricalgebra.ml: the load steps are generated (geometricalgebra.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Geometric_Algebra/geometricalgebra.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @clifford.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Geometric_Algebra/geometricalgebra failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Geometric_Algebra/geometricalgebra")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Geometric_Algebra/geometricalgebra.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Geometric_Algebra/geometricalgebra.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @clifford.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Geometric_Algebra/geometricalgebra failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Geometric_Algebra/geometricalgebra")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Geometric_Algebra/geometricalgebra.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_14()
  step_37()
  step_38()
  step_40()
  step_41()
  step_52()
  step_53()
  step_73()
  step_74()
  step_83()
  step_84()
  step_87()
  step_88()
  step_93()
  step_110()
  step_122()
  step_123()
  step_135()
  step_136()
  step_138()
  step_140()
  step_142()
  step_213()
  step_214()
  step_215()
  step_216()
  step_219()
  step_220()
  step_221()
  step_222()
  step_223()
  step_224()
  step_225()
  step_226()
  step_227()
  step_228()
  step_241()
  step_242()
  step_268()
  step_269()
  step_273()
  step_274()
  step_284()
  step_296()
}
