// Formal_ineqs/arith/float_theory.ml: the load steps are generated (float_theory.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Formal_ineqs/arith/float_theory.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @interval_arith.load()
  @arith_nat.load()
  @num_exp_theory.load()
  @interval_arith.load()
  guard_default_float_options()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/arith/float_theory failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Formal_ineqs/arith/float_theory")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/arith/float_theory.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Formal_ineqs/arith/float_theory.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @arith_nat.load()
  @num_exp_theory.load()
  @interval_arith.load()
  guard_default_float_options()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/arith/float_theory failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Formal_ineqs/arith/float_theory")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/arith/float_theory.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// The checked-in interfaces for `float_theory` and downstream float/eval
/// theories bake in default `@arith_options.base() == 200L` and
/// `@arith_options.min_exp() == 50L`. Fall back to proving from scratch when
/// either option differs from the snapshot defaults.
fn guard_default_float_options() -> Unit {
  if @arith_options.base().val != 200L || @arith_options.min_exp().val != 50L {
    let dependent = [
      "Formal_ineqs/arith/float_theory",
      "Formal_ineqs/arith/arith_float",
      "Formal_ineqs/arith/more_float",
      "Formal_ineqs/arith/float_pow",
      "Formal_ineqs/list/list_float",
      "Formal_ineqs/trig/exp_eval",
      "Formal_ineqs/trig/log_eval",
      "Formal_ineqs/trig/atn_eval",
      "Formal_ineqs/trig/asn_acs_eval",
      "Formal_ineqs/trig/cos_bounds_eval",
      "Formal_ineqs/trig/cos_eval",
      "Formal_ineqs/trig/sin_eval",
      "Formal_ineqs/trig/matan_eval",
      "Formal_ineqs/taylor/m_taylor",
      "Formal_ineqs/taylor/m_taylor_arith",
      "Formal_ineqs/verifier/m_verifier",
    ]
    for th in dependent {
      @theory.force_prove(th)
    }
  }
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_5()
}
