// Formal_ineqs/arith/arith_num.ml: the load steps are generated (arith_num.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Formal_ineqs/arith/arith_num.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @misc_vars.load()
  @misc_functions.load()
  @misc_vars.load()
  @arith_options.load()
  guard_default_base()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/arith/arith_num failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Formal_ineqs/arith/arith_num")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/arith/arith_num.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Formal_ineqs/arith/arith_num.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @misc_functions.load()
  @misc_vars.load()
  @arith_options.load()
  guard_default_base()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/arith/arith_num failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Formal_ineqs/arith/arith_num")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/arith/arith_num.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// The checked-in interfaces for `arith_num` and its base-dependent downstream
/// theories were generated for the default `@arith_options.base().val == 200L`.
/// When a caller configures a different base, force from-scratch proofs across
/// the affected chain instead of fast-loading base-200 snapshots.
fn guard_default_base() -> Unit {
  if @arith_options.base().val != 200L {
    let dependent = [
      "Formal_ineqs/arith/arith_num",
      "Formal_ineqs/arith/num_exp_theory",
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
fn load_def_basic_array() -> Unit raise {
  let by_name : Map[String, @kernel.Thm] = Map([])
  for d in @kernel.definitions() {
    match (try Some(@kernel.dest_eq(@kernel.concl(d))) catch { _ => None }) {
      Some((lhs, _)) =>
        match (try Some(@kernel.dest_const(lhs)) catch { _ => None }) {
          Some((cn, _)) => by_name[cn] = d
          None => ()
        }
      None => ()
    }
  }
  def_basic_array_c.set(
    @lib.array_init(maximum(), i => {
      let name = @lib.array_get(names_array(), @lib.int64_to_int(i))
      match by_name.get(name) {
        Some(th) => th
        None => raise Failure("arith_num fast-load: missing definition " + name)
      }
    }),
  )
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
  step_10()
  load_def_basic_array()
  step_14()
  step_15()
  step_16()
  step_17()
  step_18()
  step_20()
  step_21()
  step_22()
  step_26()
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
  step_38()
  step_39()
  step_44()
  step_45()
  step_48()
  step_49()
  step_50()
  step_52()
  step_57()
  step_58()
  step_59()
  step_66()
  step_67()
  step_68()
  step_69()
  step_71()
  step_75()
  step_77()
  step_78()
  step_79()
  step_80()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_123()
  step_124()
  step_125()
  step_126()
  step_129()
  step_130()
  step_132()
  step_133()
  step_134()
  step_137()
  step_138()
  step_139()
  step_150()
  step_151()
  step_152()
  step_153()
  step_154()
  step_155()
}
