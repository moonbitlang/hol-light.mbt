// ===========================================================================
// Loading theories: tracks the active theory load stack for wasm stdout
// deferral (`fn init` cannot print to stdout on wasm) and deterministic
// theory-scoped internal names.
// ===========================================================================

///|
/// The theories being loaded, innermost last, paired with whether this entry
/// enabled `defer_stdout`.
let loading_theories : Array[(String, Bool)] = []

///|
fn should_defer_stdout(name : String) -> Bool {
  !name.contains("/") || name == "Examples/holby"
}

///|
/// Called by a theory's `load` before its steps. Core theories load in
/// `fn init`, where wasm cannot write to stdout yet, so stdout is deferred
/// until loading finishes.
pub fn begin_theory(name : String) -> Unit {
  let defer_out = should_defer_stdout(name)
  if defer_out {
    @pp.defer_stdout.val = true
  }
  loading_theories.push((name, defer_out))
}

///|
pub fn end_theory() -> Unit {
  // OCaml's toplevel flushes the formatter after each phrase: what the
  // file's last phrase printed (Jordan/real_ext_geom_series.ml ends with
  // `pop_priority()`) is the file's output.
  @pp.std_formatter.print_flush()
  ignore(loading_theories.pop())
  if !loading_theories.iter().any(th => th.1) {
    @pp.defer_stdout.val = false
  }
}

///|
let internal_name_counters : Map[String, Int32] = Map([])

///|
fn theory_slug(name : String) -> String {
  let out = StringBuilder(capacity=name.length())
  for c in name {
    if c is ('a'..<='z') || c is ('A'..<='Z') || c is ('0'..<='9') || c == '_' {
      out.write_char(c)
    } else {
      out.write_char('_')
    }
  }
  out.to_string()
}

///|
/// Return a deterministic, theory-scoped internal name (`_g_<theory>_<seq>`)
/// while loading a non-core theory, or `None` for core theories / outside any
/// theory load.
pub fn fresh_internal_name() -> String? {
  if loading_theories.is_empty() {
    return None
  }
  let name = loading_theories[loading_theories.length() - 1].0
  if !name.contains("/") {
    return None
  }
  let seq = internal_name_counters.get(name).unwrap_or(0) + 1
  internal_name_counters[name] = seq
  Some("_g_" + theory_slug(name) + "_" + seq.to_string())
}
