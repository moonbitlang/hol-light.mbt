// Formal_ineqs/taylor/m_taylor.ml: the load steps are generated (m_taylor.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Formal_ineqs/taylor/m_taylor.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @multivariate_taylor_compiled.load()
  @more_float.load()
  @eval_interval.load()
  @list_conversions.load()
  @list_float.load()
  @more_list.load()
  @misc_vars.load()
  @taylor_interval_compiled.load()
  @multivariate_taylor_compiled.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/taylor/m_taylor failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Formal_ineqs/taylor/m_taylor")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/taylor/m_taylor.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Formal_ineqs/taylor/m_taylor.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @more_float.load()
  @eval_interval.load()
  @list_conversions.load()
  @list_float.load()
  @more_list.load()
  @misc_vars.load()
  @taylor_interval_compiled.load()
  @multivariate_taylor_compiled.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/taylor/m_taylor failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Formal_ineqs/taylor/m_taylor")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/taylor/m_taylor.ml failed: " +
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
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
  step_22()
  step_24()
  step_30()
  step_33()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_44()
  step_45()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
}
