// ===========================================================================
// Derived HOL Light state caches owned centrally by `core/theory`.
//
// Upstream HOL Light stores these mutable lists in `pair.ml`, `class.ml`,
// `nums.ml`, `ind_defs.ml`, and `ind_types.ml`. Keeping the backing `Ref`s
// here lets `.holthm` export/import snapshot and restore them directly
// without circular imports or per-package hooks.
// ===========================================================================

///|
pub let the_definitions : Ref[@list.List[@kernel.Thm]] = Ref::{
  val: @list.List([]),
}

///|
pub let the_specifications : Ref[
  @list.List[((@list.List[String], @kernel.Thm), @kernel.Thm)],
] = Ref::{ val: @list.List([]) }

///|
pub let the_type_definitions : Ref[
  @list.List[((String, String, String), (@kernel.Thm, @kernel.Thm))],
] = Ref::{ val: @list.List([]) }

///|
pub let inductive_type_store : Ref[
  @list.List[(String, (Int64, @kernel.Thm, @kernel.Thm))],
] = Ref::{ val: @list.List([]) }

///|
pub let the_inductive_definitions : Ref[
  @list.List[(@kernel.Thm, @kernel.Thm, @kernel.Thm)],
] = Ref::{ val: @list.List([]) }

///|
pub let monotonicity_theorems : Ref[@list.List[@kernel.Thm]] = Ref::{
  val: @list.List([]),
}

///|
pub let the_inductive_types : Ref[
  @list.List[(String, (@kernel.Thm, @kernel.Thm))],
] = Ref::{ val: @list.List([]) }

///|
pub let distinctness_store : Ref[@list.List[(String, @kernel.Thm)]] = Ref::{
  val: @list.List([]),
}

///|
pub let injectivity_store : Ref[@list.List[(String, @kernel.Thm)]] = Ref::{
  val: @list.List([]),
}

///|
/// Set by `core/ind_types` so restored distinctness/injectivity theorems are
/// also indexed into `basic_rectype_net()`.
pub let on_rectype_thm : Ref[((@kernel.Thm) -> Unit raise)?] = Ref::{
  val: None,
}

///|
priv struct StateMark {
  defs : Int
  specs : Int
  tydefs : Int
  ind_store : Int
  ind_defs : Int
  mono_thms : Int
  ind_types : Int
  distinct : Int
  injective : Int
}

///|
fn mark_derived_state() -> StateMark {
  {
    defs: the_definitions.val.length(),
    specs: the_specifications.val.length(),
    tydefs: the_type_definitions.val.length(),
    ind_store: inductive_type_store.val.length(),
    ind_defs: the_inductive_definitions.val.length(),
    mono_thms: monotonicity_theorems.val.length(),
    ind_types: the_inductive_types.val.length(),
    distinct: distinctness_store.val.length(),
    injective: injectivity_store.val.length(),
  }
}

///|
/// Return the `all.length() - prev_len` newly prepended elements of `all`,
/// ordered oldest-first so prepending on import preserves exact list order.
fn[T] list_delta(all : @list.List[T], prev_len : Int) -> Array[T] {
  let added = all.length() - prev_len
  if added <= 0 {
    return []
  }
  let rev : Array[T] = Array(capacity=added)
  let mut cur = all
  for _ in 0..<added {
    match cur {
      Empty => break
      More(x, tail=rest) => {
        rev.push(x)
        cur = rest
      }
    }
  }
  rev.rev_in_place()
  rev
}

///|
fn parse_int64_str(s : String) -> Int64 {
  let mut neg = false
  let mut i = 0
  if s.length() > 0 && s[0].to_int() == '-'.to_int() {
    neg = true
    i = 1
  }
  let mut acc : Int64 = 0L
  while i < s.length() {
    let d = s[i].to_int() - '0'.to_int()
    if d >= 0 && d <= 9 {
      acc = acc * 10L + Int::to_int64(d)
    }
    i = i + 1
  }
  if neg {
    -acc
  } else {
    acc
  }
}

///|
fn export_derived_state(
  m : StateMark,
  out : Array[(String, @kernel.Thm)],
) -> Unit {
  for i, th in list_delta(the_definitions.val, m.defs) {
    out.push(("__state:pair_def:" + i.to_string(), th))
  }
  for i, pair in list_delta(the_specifications.val, m.specs) {
    let ((names, eth), sth) = pair
    let joined = names.to_array().join("\u{1f}")
    out.push(("__state:spec:" + i.to_string() + "a\t" + joined, eth))
    out.push(("__state:spec:" + i.to_string() + "b", sth))
  }
  for i, pair in list_delta(the_type_definitions.val, m.tydefs) {
    let ((tyname, absn, repn), (th1, th2)) = pair
    out.push(
      (
        "__state:tydef:" +
        i.to_string() +
        "a\t" +
        tyname +
        "\t" +
        absn +
        "\t" +
        repn,
        th1,
      ),
    )
    out.push(("__state:tydef:" + i.to_string() + "b", th2))
  }
  for i, pair in list_delta(inductive_type_store.val, m.ind_store) {
    let (tyname, (n, ith, rth)) = pair
    out.push(
      (
        "__state:ind_store:" +
        i.to_string() +
        "a\t" +
        n.to_string() +
        "\t" +
        tyname,
        ith,
      ),
    )
    out.push(("__state:ind_store:" + i.to_string() + "b", rth))
  }
  for i, triple in list_delta(the_inductive_definitions.val, m.ind_defs) {
    let (th1, th2, th3) = triple
    out.push(("__state:ind_def:" + i.to_string() + "a", th1))
    out.push(("__state:ind_def:" + i.to_string() + "b", th2))
    out.push(("__state:ind_def:" + i.to_string() + "c", th3))
  }
  for i, th in list_delta(monotonicity_theorems.val, m.mono_thms) {
    out.push(("__state:mono_thm:" + i.to_string(), th))
  }
  for i, pair in list_delta(the_inductive_types.val, m.ind_types) {
    let (spec, (ith, rth)) = pair
    out.push(("__state:ind_types:" + i.to_string() + "a\t" + spec, ith))
    out.push(("__state:ind_types:" + i.to_string() + "b", rth))
  }
  for i, pair in list_delta(distinctness_store.val, m.distinct) {
    let (tyname, th) = pair
    out.push(("__state:distinct:" + i.to_string() + "\t" + tyname, th))
  }
  for i, pair in list_delta(injectivity_store.val, m.injective) {
    let (tyname, th) = pair
    out.push(("__state:injective:" + i.to_string() + "\t" + tyname, th))
  }
}

///|
fn import_derived_state(
  grouped : Map[String, Array[(String, @kernel.Thm)]],
) -> Unit raise {
  match grouped.get("pair_def") {
    Some(entries) =>
      for entry in entries {
        the_definitions.val = the_definitions.val.prepend(entry.1)
      }
    None => ()
  }
  match grouped.get("spec") {
    Some(entries) => {
      let mut i = 0
      while i + 1 < entries.length() {
        let (k, eth) = entries[i]
        let (_, sth) = entries[i + 1]
        let names : @list.List[String] = match k.find("\t") {
          Some(tab) => {
            let rest = k[tab + 1:k.length()].to_owned()
            if rest.is_empty() {
              @list.List([])
            } else {
              @list.List(rest.split("\u{1f}").map(s => s.to_owned()).to_array())
            }
          }
          None => @list.List([])
        }
        the_specifications.val = the_specifications.val.prepend(
          ((names, eth), sth),
        )
        i = i + 2
      }
    }
    None => ()
  }
  match grouped.get("tydef") {
    Some(entries) => {
      let mut i = 0
      while i + 1 < entries.length() {
        let (k, th1) = entries[i]
        let (_, th2) = entries[i + 1]
        let parts = k.split("\t").map(s => s.to_owned()).to_array()
        if parts.length() >= 4 {
          the_type_definitions.val = the_type_definitions.val.prepend(
            ((parts[1], parts[2], parts[3]), (th1, th2)),
          )
        }
        i = i + 2
      }
    }
    None => ()
  }
  match grouped.get("ind_store") {
    Some(entries) => {
      let mut i = 0
      while i + 1 < entries.length() {
        let (k, ith) = entries[i]
        let (_, rth) = entries[i + 1]
        let parts = k.split("\t").map(s => s.to_owned()).to_array()
        if parts.length() >= 3 {
          let n = parse_int64_str(parts[1])
          inductive_type_store.val = inductive_type_store.val.prepend(
            (parts[2], (n, ith, rth)),
          )
        }
        i = i + 2
      }
    }
    None => ()
  }
  match grouped.get("ind_def") {
    Some(entries) => {
      let mut i = 0
      while i + 2 < entries.length() {
        the_inductive_definitions.val = the_inductive_definitions.val.prepend(
          (entries[i].1, entries[i + 1].1, entries[i + 2].1),
        )
        i = i + 3
      }
    }
    None => ()
  }
  match grouped.get("mono_thm") {
    Some(entries) =>
      for entry in entries {
        monotonicity_theorems.val = monotonicity_theorems.val.prepend(entry.1)
      }
    None => ()
  }
  match grouped.get("ind_types") {
    Some(entries) => {
      let mut i = 0
      while i + 1 < entries.length() {
        let (k, ith) = entries[i]
        let (_, rth) = entries[i + 1]
        let spec = match k.find("\t") {
          Some(tab) => k[tab + 1:k.length()].to_owned()
          None => ""
        }
        the_inductive_types.val = the_inductive_types.val.prepend(
          (spec, (ith, rth)),
        )
        i = i + 2
      }
    }
    None => ()
  }
  match grouped.get("distinct") {
    Some(entries) =>
      for entry in entries {
        let (k, th) = entry
        let tyname = match k.find("\t") {
          Some(tab) => k[tab + 1:k.length()].to_owned()
          None => ""
        }
        distinctness_store.val = distinctness_store.val.prepend((tyname, th))
        match on_rectype_thm.val {
          Some(f) => f(th)
          None => ()
        }
      }
    None => ()
  }
  match grouped.get("injective") {
    Some(entries) =>
      for entry in entries {
        let (k, th) = entry
        let tyname = match k.find("\t") {
          Some(tab) => k[tab + 1:k.length()].to_owned()
          None => ""
        }
        injectivity_store.val = injectivity_store.val.prepend((tyname, th))
        match on_rectype_thm.val {
          Some(f) => f(th)
          None => ()
        }
      }
    None => ()
  }
}
