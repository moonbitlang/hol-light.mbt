// ===========================================================================
// Minimal trusted theory import boundary.
//
// Interface parsing lives outside `kernel/` (in `core/theory`), constructing
// all `HolType` and `Term` values through the public `mk_*` constructors
// (which enforce well-typedness). This file provides only the atomic
// transaction that records imported definitions/axioms, mints validated
// boolean theorems, and logs the theory name in `trusted_theories()`
// (analogous to `axioms()`).
// ===========================================================================

///|
let the_trusted_theories : Ref[@list.List[String]] = Ref::{
  val: @list.List([]),
}

///|
/// Names of theories loaded via `with_trusted_import`, most recent first.
/// Empty for a full from-scratch kernel proof.
pub fn trusted_theories() -> @list.List[String] {
  the_trusted_theories.val
}

///|
/// Scoped capability passed to the callback of `with_trusted_import`.
/// Invalidated automatically when `with_trusted_import` returns or raises.
pub struct TrustedImporter {
  priv mut active : Bool
}

///|
fn TrustedImporter::check_active(self : TrustedImporter) -> Unit raise {
  if !self.active {
    failwith("TrustedImporter: used outside with_trusted_import")
  }
}

///|
/// Record an imported definition conclusion `|- c = t` in `definitions()`.
pub fn TrustedImporter::add_definition(
  self : TrustedImporter,
  concl : Term,
) -> Unit raise {
  self.check_active()
  if type_of(concl) != bool_ty {
    failwith("TrustedImporter::add_definition: conclusion is not boolean")
  }
  the_definitions.val = the_definitions.val.prepend({
    hyps: @list.List([]),
    concl,
  })
}

///|
/// Record an imported axiom conclusion in `axioms()`.
pub fn TrustedImporter::add_axiom(
  self : TrustedImporter,
  concl : Term,
) -> Unit raise {
  self.check_active()
  if type_of(concl) != bool_ty {
    failwith("TrustedImporter::add_axiom: conclusion is not boolean")
  }
  the_axioms.val = the_axioms.val.prepend({ hyps: @list.List([]), concl, })
}

///|
/// Mint a trusted theorem after validating that all hypotheses and the
/// conclusion have type `bool` and canonicalizing the hypothesis list.
pub fn TrustedImporter::mk_thm(
  self : TrustedImporter,
  hyps : ArrayView[Term],
  concl : Term,
) -> Thm raise {
  self.check_active()
  let mut hlist = @list.List([])
  for h in hyps {
    if type_of(h) != bool_ty {
      failwith("TrustedImporter::mk_thm: hypothesis is not boolean")
    }
    hlist = term_union(@list.singleton(h), hlist)
  }
  if type_of(concl) != bool_ty {
    failwith("TrustedImporter::mk_thm: conclusion is not boolean")
  }
  { hyps: hlist, concl, }
}

///|
/// Run a trusted theory import transaction for `name`.
///
/// Inside `f`, callers declare new types/constants via `new_type` /
/// `new_constant`, build terms via `mk_*`, and register definitions, axioms,
/// and theorems via `TrustedImporter`.
///
/// Atomic on error: if `f` raises, all kernel declaration tables and
/// `trusted_theories()` are restored unchanged. On success, `name` is
/// recorded in `trusted_theories()`.
pub fn[T] with_trusted_import(
  name : String,
  f : (TrustedImporter) -> T raise,
) -> T raise {
  let saved_types = the_type_constants.val
  let saved_consts = the_term_constants.val
  let saved_defs = the_definitions.val
  let saved_axioms = the_axioms.val
  let saved_trusted = the_trusted_theories.val
  let imp : TrustedImporter = { active: true, }
  defer {
    imp.active = false
  }
  errdefer {
    the_type_constants.val = saved_types
    rebuild_type_constants_map()
    the_term_constants.val = saved_consts
    rebuild_term_constants_map()
    the_definitions.val = saved_defs
    the_axioms.val = saved_axioms
    the_trusted_theories.val = saved_trusted
  }
  let res = f(imp)
  the_trusted_theories.val = the_trusted_theories.val.prepend(name)
  res
}
