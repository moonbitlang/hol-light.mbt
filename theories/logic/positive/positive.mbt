// Translated from upstream Logic/positive.ml; edit this file directly.

///|
/// allpositive
fn step_1() -> Unit raise {
  allpositive_c.set(@pair.new_definition(@term_syntax.parse_term("(allpositive : ((Form) -> Bool) -> Bool)((cl : (Form) -> Bool)) == (∀ p : Form, IN(p, cl) → positive(p))")))
}

///|
let allpositive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("allpositive")

///|
/// `allpositive`
pub fn allpositive() -> @kernel.Thm {
  allpositive_c.get()
}

///|
/// NOT_NEGATIVE_ATOM
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@resolution.negative(), @fol.not_def(), @fol.form_distinct()]))
  not_negative_atom_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ a : List[Term], !negative(Atom(p, a))"), t1))
}

///|
let not_negative_atom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOT_NEGATIVE_ATOM")

///|
/// `NOT_NEGATIVE_ATOM`
pub fn not_negative_atom() -> @kernel.Thm {
  not_negative_atom_c.get()
}

///|
/// NEGATIVE_NOT
fn step_3() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([@resolution.negative()]))
  negative_not_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, negative(Not(p))"), t2))
}

///|
let negative_not_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEGATIVE_NOT")

///|
/// `NEGATIVE_NOT`
pub fn negative_not() -> @kernel.Thm {
  negative_not_c.get()
}

///|
/// CLAUSE_FINITE
fn step_4() -> Unit raise {
  let t3 = @simp.simp_tac(@list.List([@resolution.clause()]))
  clause_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : (Form) -> Bool, clause(c) → FINITE(c)"), t3))
}

///|
let clause_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLAUSE_FINITE")

///|
/// `CLAUSE_FINITE`
pub fn clause_finite() -> @kernel.Thm {
  clause_finite_c.get()
}

///|
/// POSITIVE_LITERAL_ATOM
fn step_5() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([@fol.not_def(), @fol.form_distinct(), @resolution.atom_v1()]))
  let t5 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.literal(), @resolution.positive(), @resolution.negative()])), t4)
  positive_literal_atom_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, (literal(p) && positive(p)) == atom(p)"), t5))
}

///|
let positive_literal_atom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSITIVE_LITERAL_ATOM")

///|
/// `POSITIVE_LITERAL_ATOM`
pub fn positive_literal_atom() -> @kernel.Thm {
  positive_literal_atom_c.get()
}

///|
/// PHOLDS_ATOM
fn step_6() -> Unit raise {
  let t6 = @simp.simp_tac(@list.List([@resolution.atom_v1(), @theorems.left_imp_exists_thm(), @fol_prop.pholds_v1()]))
  pholds_atom_c.set(@tactics.prove(@term_syntax.parse_term("∀ v : (Form) -> Bool, ∀ p : Form, atom(p) → pholds(v, p) == v(p)"), t6))
}

///|
let pholds_atom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_ATOM")

///|
/// `PHOLDS_ATOM`
pub fn pholds_atom() -> @kernel.Thm {
  pholds_atom_c.get()
}

///|
/// PHOLDS_ALLTRUE_POSLIT
fn step_7() -> Unit raise {
  let t9 = @meson.asm_meson_tac(@list.List([@resolution.atom(), @fol.not_def(), @fol.form_distinct()]))
  let t8 = @simp.asm_rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t7 = @tactics.repeat_tac(@tactics.strip_tac)
  let t10 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.literal(), @resolution.atom_v1(), @resolution.positive(), @resolution.negative()])), t7), t8), t9)
  pholds_alltrue_poslit_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, literal(p) && positive(p) → pholds((x : Form) => true, p)"), t10))
}

///|
let pholds_alltrue_poslit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_ALLTRUE_POSLIT")

///|
/// `PHOLDS_ALLTRUE_POSLIT`
pub fn pholds_alltrue_poslit() -> @kernel.Thm {
  pholds_alltrue_poslit_c.get()
}

///|
/// PHOLDS_ALLFALSE_NEGLIT
fn step_8() -> Unit raise {
  let t13 = @meson.asm_meson_tac(@list.List([@resolution.atom(), @fol.not_def(), @fol.form_distinct()]))
  let t12 = @simp.asm_rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t11 = @tactics.repeat_tac(@tactics.strip_tac)
  let t14 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.literal(), @resolution.atom_v1(), @resolution.positive(), @resolution.negative()])), t11), t12), t13)
  pholds_allfalse_neglit_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, literal(p) && negative(p) → pholds((x : Form) => false, p)"), t14))
}

///|
let pholds_allfalse_neglit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_ALLFALSE_NEGLIT")

///|
/// `PHOLDS_ALLFALSE_NEGLIT`
pub fn pholds_allfalse_neglit() -> @kernel.Thm {
  pholds_allfalse_neglit_c.get()
}

///|
/// PHOLDS_ALLTRUE_POSCLAUSE
fn step_9() -> Unit raise {
  let t15 = @meson.meson_tac(@list.List([pholds_alltrue_poslit()]))
  let t16 = @tactics.then_tac(@simp.simp_tac(@list.List([@resolution.clause(), @resolution.pholds_interp(), allpositive(), @sets.extension(), @sets.not_in_empty()])), t15)
  pholds_alltrue_posclause_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : (Form) -> Bool, clause(c) && allpositive(c) && !(c == {}) → pholds((x : Form) => true, interp(c))"), t16))
}

///|
let pholds_alltrue_posclause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_ALLTRUE_POSCLAUSE")

///|
/// `PHOLDS_ALLTRUE_POSCLAUSE`
pub fn pholds_alltrue_posclause() -> @kernel.Thm {
  pholds_alltrue_posclause_c.get()
}

///|
/// PHOLDS_ALLFALSE_NONPOSCLAUSE
fn step_10() -> Unit raise {
  let t17 = @meson.meson_tac(@list.List([pholds_allfalse_neglit(), @resolution.positive()]))
  let t18 = @tactics.then_tac(@simp.simp_tac(@list.List([@resolution.clause(), @resolution.pholds_interp(), allpositive(), @sets.extension(), @sets.not_in_empty()])), t17)
  pholds_allfalse_nonposclause_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : (Form) -> Bool, clause(c) && !allpositive(c) → pholds((x : Form) => false, interp(c))"), t18))
}

///|
let pholds_allfalse_nonposclause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_ALLFALSE_NONPOSCLAUSE")

///|
/// `PHOLDS_ALLFALSE_NONPOSCLAUSE`
pub fn pholds_allfalse_nonposclause() -> @kernel.Thm {
  pholds_allfalse_nonposclause_c.get()
}

///|
/// PRESOLUTION_LEMMA
fn step_11() -> Unit raise {
  let t468 = @meson.asm_meson_tac(@list.List([@resolution.negative()]))
  let t467 = @simp.asm_rewrite_tac(@list.List([]))
  let t466 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t465 = @simp.simp_tac(@list.List([@sets.has_size()]))
  let t464 = @tactics.undisch_tac(@term_syntax.parse_term("HAS_SIZE({(p : Form) | IN(p, (k : (Form) -> Bool)) && negative(p)}, (m : Num))"))
  let t463 = @simp.simp_tac(@list.List([@sets.has_size(), @sets.card_delete(), @sets.finite_delete()]))
  let t461 = @simp.asm_simp_tac(@list.List([clause_finite(), @sets.subset(), @sets.in_elim_thm()]))
  let t460 = @tactics.exists_tac(@term_syntax.parse_term("(k : (Form) -> Bool)"))
  let t462 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t460), t461), @tactics.all_tac])
  let t459 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(p : Form) | IN(p, (k : (Form) -> Bool)) && negative(p)})"), fn(x456 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s457 = @tactics.mp_tac(x456)
    fn(x458 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s457(x458)
    }
  })
  let t454 = @meson.asm_meson_tac(@list.List([allpositive()]))
  let t453 = @simp.rewrite_tac(@list.List([@equal.gsym(@resolution.positive())]))
  let t452 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → !(e : Bool)) → ((a && (b : Bool) || (c : Bool) && (d : Bool)) && e) == ((c && e) && d)")))
  let t451 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()])))
  let t449 = @meson.asm_meson_tac(@list.List([allpositive(), @resolution.positive()]))
  let t448 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()])))
  let t447 = @simp.asm_rewrite_tac(@list.List([]))
  let t450 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.negate()])), @class.cond_cases_tac), t447), t448), t449), @tactics.all_tac])
  let t446 = @tactics.subgoal_then(@term_syntax.parse_term("op_tilde_tilde((l : Form)) == Not(l)"), fn(x443 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s444 = @tactics.subst1_tac(x443)
    fn(x445 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s444(x445)
    }
  })
  let t455 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_delete(), @sets.in_elim_thm(), @resolution.resolve(), @sets.in_union()])), t446), t450), t451), @tactics.gen_tac), t452), t453), t454), @tactics.all_tac])
  let t442 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | IN(p, resolve((l : Form), (j : (Form) -> Bool), (k : (Form) -> Bool))) && negative(p)} == DELETE({(p : Form) | IN(p, k) && negative(p)}, Not(l))"), fn(x439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s440 = @tactics.subst1_tac(x439)
    fn(x441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s440(x441)
    }
  })
  let t437 = @tactics.conv_tac(@class.taut)
  let t436 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t435 = @tactics.map_every(@fol.expand_tac, @list.List(["P", "N"]))
  let t434 = @tactics.undisch_tac(@term_syntax.parse_term("IN(resolve((l : Form), (j : (Form) -> Bool), (k : (Form) -> Bool)), (s : ((Form) -> Bool) -> Bool))"))
  let t433 = @list.List([@meson.asm_meson_tac(@list.List([@fol_prop.psatisfies(), @sets.in_image()])), @tactics.all_tac])
  let t438 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!IN(resolve((l : Form), (j : (Form) -> Bool), (k : (Form) -> Bool)), (P : ((Form) -> Bool) -> Bool))"), fn(x430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s431 = @tactics.mp_tac(x430)
    fn(x432 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s431(x432)
    }
  }), t433), t434), t435), t436), t437), @tactics.all_tac])
  let t429 = @simp.asm_rewrite_tac(@list.List([]))
  let t427 = @meson.meson_tac(@list.List([]))
  let t426 = @simp.rewrite_tac(@list.List([@resolution.resolve(), @sets.in_union(), @sets.in_delete()]))
  let t425 = @simp.asm_simp_tac(@list.List([@resolution.pholds_interp(), clause_finite(), @support.resolve_clause(), @sets.finite_delete()]))
  let t423 = @meson.asm_meson_tac(@list.List([@resolution.clause()]))
  let t424 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t423), @tactics.all_tac])
  let t422 = @tactics.subgoal_then(@term_syntax.parse_term("clause((j : (Form) -> Bool))"), fn(x419 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s420 = @tactics.assume_tac(x419)
    fn(x421 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s420(x421)
    }
  })
  let t418 = @tactics.undisch_tac(@term_syntax.parse_term("!pholds((v : (Form) -> Bool), interp(DELETE((j : (Form) -> Bool), (l : Form))))"))
  let t428 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!pholds((v : (Form) -> Bool), interp((k : (Form) -> Bool)))")), t418), t422), t424), t425), t426), t427), @tactics.all_tac])
  let t417 = @tactics.subgoal_then(@term_syntax.parse_term("!pholds((v : (Form) -> Bool), interp(resolve((l : Form), (j : (Form) -> Bool), (k : (Form) -> Bool))))"), fn(x414 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s415 = @tactics.assume_tac(x414)
    fn(x416 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s415(x416)
    }
  })
  let t413 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t409 = @term_syntax.parse_term("resolve((l : Form), (j : (Form) -> Bool), (k : (Form) -> Bool))")
  let t412 = @tactics.disch_then(fn(x411 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x406 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s407 = @tactics.mp_tac(x406)
      fn(x408 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s407(x408)
      }
    })(((x410 : @kernel.Thm) => @bool.spec(t409, x410))(x411))
  })
  let t405 = @simp.rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t403 = @meson.meson_tac(@list.List([]))
  let t402 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm(), @resolution.negative()]))
  let t398 = @term_syntax.parse_term("Not((l : Form))")
  let t401 = @tactics.disch_then(fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s396 = @tactics.mp_tac(x395)
      fn(x397 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s396(x397)
      }
    })(((x399 : @kernel.Thm) => @bool.spec(t398, x399))(x400))
  })
  let t394 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.not_in_empty()]))
  let t391 = @simp.gen_rewrite_rule(fn(x390 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x390
  }, @list.List([@sets.has_size_0()]))
  let t393 = @tactics.first_x_assum(fn(x392 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x387 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s388 = @tactics.mp_tac(x387)
      fn(x389 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s388(x389)
      }
    })(t391(x392))
  })
  let t386 = @tactics.disch_then(fn(x383 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s384 = @tactics.subst_all_tac(x383)
    fn(x385 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s384(x385)
    }
  })
  let t404 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n - 1 < n"))), t386), t393), t394), t401), t402), t403), @tactics.all_tac])
  let t382 = @tactics.first_assum(fn(x380 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x380
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num) - 1"), th)), @tactics.ants_tac)
  })
  let t378 = @meson.asm_meson_tac(@list.List([allpositive(), @resolution.positive()]))
  let t377 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()])))
  let t379 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))), t377), t378), @tactics.all_tac])
  let t376 = @simp.asm_rewrite_tac(@list.List([@resolution.negate()]))
  let t374 = @meson.asm_meson_tac(@list.List([allpositive()]))
  let t375 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t374), @tactics.all_tac])
  let t372 = @meson.asm_meson_tac(@list.List([allpositive()]))
  let t373 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t372), @tactics.all_tac])
  let t370 = @meson.asm_meson_tac(@list.List([allpositive()]))
  let t371 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t370), @tactics.all_tac])
  let t368 = @equal.gsym(@resolution.positive())
  let t369 = @simp.rewrite_tac(@list.List([@equal.gsym(@resolution.negative()), t368]))
  let t365 = @term_syntax.parse_term("(l : Form)")
  let t366 = @term_syntax.parse_term("(k : (Form) -> Bool)")
  let t367 = @tactics.map_every(fn(x362 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s363 = @tactics.exists_tac(x362)
    fn(x364 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s363(x364)
    }
  }, @list.List([@term_syntax.parse_term("(j : (Form) -> Bool)"), t366, t365]))
  let t361 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t357 = @meson.asm_meson_tac(@list.List([pholds_atom()]))
  let t356 = @simp.asm_rewrite_tac(@list.List([]))
  let t355 = @simp.asm_simp_tac(@list.List([pholds_atom()]))
  let t353 = @meson.asm_meson_tac(@list.List([positive_literal_atom(), allpositive(), @resolution.clause()]))
  let t354 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t353), @tactics.all_tac])
  let t352 = @tactics.subgoal_then(@term_syntax.parse_term("atom((q : Form))"), fn(x349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s350 = @tactics.mp_tac(x349)
    fn(x351 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s350(x351)
    }
  })
  let t348 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t347 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t346 = @simp.asm_simp_tac(@list.List([@resolution.pholds_interp(), clause_finite()]))
  let t345 = @simp.asm_rewrite_tac(@list.List([]))
  let t341 = @term_syntax.parse_term("(c : (Form) -> Bool)")
  let t344 = @tactics.disch_then(fn(x343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s339 = @tactics.mp_tac(x338)
      fn(x340 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s339(x340)
      }
    })(((x342 : @kernel.Thm) => @bool.spec(t341, x342))(x343))
  })
  let t337 = @simp.rewrite_tac(@list.List([@sets.in_image(), @theorems.left_imp_exists_thm()]))
  let t333 = @term_syntax.parse_term("interp((c : (Form) -> Bool))")
  let t336 = @tactics.disch_then(fn(x335 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s331 = @tactics.mp_tac(x330)
      fn(x332 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s331(x332)
      }
    })(((x334 : @kernel.Thm) => @bool.spec(t333, x334))(x335))
  })
  let t329 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfies()]))
  let t358 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("psatisfies((v : (Form) -> Bool), IMAGE(interp, (P : ((Form) -> Bool) -> Bool)))")), t329), t336), t337), t344), t345), t346), t347), t348), @tactics.strip_tac), t352), t354), t355), @class.cond_cases_tac), t356), t357)
  let t328 = @simp.asm_rewrite_tac(@list.List([]))
  let t327 = @simp.simp_tac(@list.List([pholds_atom()]))
  let t325 = @meson.asm_meson_tac(@list.List([positive_literal_atom(), allpositive(), @resolution.clause()]))
  let t326 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t325), @tactics.all_tac])
  let t324 = @tactics.subgoal_then(@term_syntax.parse_term("atom((q : Form))"), fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s322 = @tactics.mp_tac(x321)
    fn(x323 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s322(x323)
    }
  })
  let t320 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x317 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s318 = @tactics.mp_tac(x317)
    fn(x319 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s318(x319)
    }
  }))
  let t316 = @simp.simp_tac(@list.List([@sets.in_delete()]))
  let t315 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t359 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_exists()), t315), t316), t320), t324), t326), t327), t328), t358])
  let t314 = @simp.asm_rewrite_tac(@list.List([]))
  let t313 = @class.asm_cases_tac(@term_syntax.parse_term("IN((l : Form), (c : (Form) -> Bool))"))
  let t312 = @simp.rewrite_tac(@list.List([@equal.gsym(@resolution.clause())]))
  let t311 = @simp.simp_tac(@list.List([@resolution.clause(), @resolution.pholds_interp()]))
  let t309 = @simp.simp_tac(@list.List([@resolution.clause(), @sets.in_delete(), @sets.finite_delete()]))
  let t307 = @meson.asm_meson_tac(@list.List([]))
  let t308 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t307), @tactics.all_tac])
  let t310 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b"))), @tactics.conj_tac), t308), t309), @tactics.all_tac])
  let t306 = @tactics.subgoal_then(@term_syntax.parse_term("clause((c : (Form) -> Bool)) && clause(DELETE(c, (l : Form)))"), fn(x303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s304 = @tactics.mp_tac(x303)
    fn(x305 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s304(x305)
    }
  })
  let t302 = @simp.asm_rewrite_tac(@list.List([]))
  let t298 = @term_syntax.parse_term("(c : (Form) -> Bool)")
  let t301 = @tactics.first_x_assum(fn(x300 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s296 = @tactics.mp_tac(x295)
      fn(x297 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s296(x297)
      }
    })(((x299 : @kernel.Thm) => @bool.spec(t298, x299))(x300))
  })
  let t294 = @tactics.disch_then(fn(x293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x290 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s291 = @tactics.assume_tac(x290)
      fn(x292 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s291(x292)
      }
    })(@bool.conjunct2(x293))
  })
  let t289 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : (Form) -> Bool)"))
  let t288 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t287 = @simp.rewrite_tac(@list.List([@sets.in_image()]))
  let t286 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfies()]))
  let t285 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool) && !(c : Bool)) == (a && b → c)"))]))
  let t284 = @simp.rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t283 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → (b : Bool)) == (!b → a)"))]))
  let t281 = @simp.asm_rewrite_tac(@list.List([@sets.in_()]))
  let t280 = @simp.asm_simp_tac(@list.List([@sets.finite_delete(), @sets.card_delete()]))
  let t278 = @simp.asm_rewrite_tac(@list.List([]))
  let t277 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t279 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_delete()])), @tactics.gen_tac), t277), @class.cond_cases_tac), t278), @tactics.all_tac])
  let t276 = @tactics.subgoal_then(@term_syntax.parse_term("((p : Form) => if p == (l : Form) { false } else { (v : (Form) -> Bool)(p) }) == DELETE(v, l)"), fn(x273 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s274 = @tactics.subst1_tac(x273)
    fn(x275 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s274(x275)
    }
  })
  let t272 = @simp.asm_rewrite_tac(@list.List([@sets.has_size()]))
  let t271 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.has_size()])))
  let t270 = @simp.asm_rewrite_tac(@list.List([@sets.in_()]))
  let t269 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t265 = @term_syntax.parse_term("(l : Form)")
  let t268 = @tactics.disch_then(fn(x267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s263 = @tactics.mp_tac(x262)
      fn(x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s263(x264)
      }
    })(((x266 : @kernel.Thm) => @bool.spec(t265, x266))(x267))
  })
  let t261 = @simp.rewrite_tac(@list.List([@sets.extension()]))
  let t258 = @simp.gen_rewrite_rule(fn(x257 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x257
  }, @list.List([@sets.has_size_0()]))
  let t260 = @tactics.first_x_assum(fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s255 = @tactics.mp_tac(x254)
      fn(x256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s255(x256)
      }
    })(t258(x259))
  })
  let t253 = @tactics.disch_then(fn(x250 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s251 = @tactics.subst_all_tac(x250)
    fn(x252 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s251(x252)
    }
  })
  let t282 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n - 1 < n"))), t253), t260), t261), t268), t269), t270), @tactics.all_tac])), t271), t272), t276), t279), t280), t281), @tactics.all_tac])
  let t246 = @term_syntax.parse_term("(p : Form) => if p == (l : Form) { false } else { (v : (Form) -> Bool)(p) }")
  let t247 = @list.List([@term_syntax.parse_term("(n : Num) - 1"), t246])
  let t360 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_assum(fn(x249 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s244 = @tactics.mp_tac(x243)
      fn(x245 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s244(x245)
      }
    })(((x248 : @kernel.Thm) => @bool.specl(t247, x248))(x249))
  }), @tactics.ants_tac), t282), t283), t284), t285), @tactics.disch_tac), t286), @tactics.gen_tac), t287), t288), t289), t294), t301), t302), t306), t310), t311), t312), @tactics.strip_tac), t313), t314), t359), @tactics.all_tac])
  let t242 = @tactics.subgoal_then(@term_syntax.parse_term("∃ j : (Form) -> Bool, IN(j, (P : ((Form) -> Bool) -> Bool)) && IN((l : Form), j) && !pholds((v : (Form) -> Bool), interp(DELETE(j, l)))"), fn(x239 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s240 = @tactics.mp_tac(x239)
    fn(x241 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s240(x241)
    }
  })
  let t237 = @simp.asm_rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t234 = @simp.gen_rewrite_rule(fn(x233 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x233
  }, @list.List([@resolution.atom_v1()]))
  let t236 = @tactics.first_assum(fn(x235 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t234(x235))
  })
  let t232 = @simp.asm_rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t228 = @term_syntax.parse_term("Not((l : Form))")
  let t231 = @tactics.disch_then(fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s226 = @tactics.mp_tac(x225)
      fn(x227 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s226(x227)
      }
    })(((x229 : @kernel.Thm) => @bool.spec(t228, x229))(x230))
  })
  let t224 = @simp.asm_simp_tac(@list.List([@resolution.pholds_interp(), clause_finite(), @class.not_exists_thm()]))
  let t238 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!pholds((v : (Form) -> Bool), interp((k : (Form) -> Bool)))")), t224), t231), t232), t236), t237), @tactics.all_tac])
  let t223 = @tactics.subgoal_then(@term_syntax.parse_term("(v : (Form) -> Bool)((l : Form)) == true"), fn(x220 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s221 = @tactics.assume_tac(x220)
    fn(x222 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s221(x222)
    }
  })
  let t218 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm(), @resolution.literal(), @fol.not_def(), @fol.form_inj(), @resolution.atom()]))
  let t217 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.clause()])), @tactics.all_tac])
  let t219 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("literal(Not((l : Form)))"), fn(x214 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s215 = @tactics.mp_tac(x214)
    fn(x216 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s215(x216)
    }
  }), t217), t218), @tactics.all_tac])
  let t213 = @tactics.subgoal_then(@term_syntax.parse_term("atom((l : Form))"), fn(x210 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s211 = @tactics.assume_tac(x210)
    fn(x212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s211(x212)
    }
  })
  let t208 = @meson.asm_meson_tac(@list.List([@resolution.clause()]))
  let t209 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t208), @tactics.all_tac])
  let t207 = @tactics.subgoal_then(@term_syntax.parse_term("clause((k : (Form) -> Bool))"), fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s205 = @tactics.assume_tac(x204)
    fn(x206 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s205(x206)
    }
  })
  let t203 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(l : Form)"))(fn(x200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s201 = @tactics.subst_all_tac(x200)
    fn(x202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s201(x202)
    }
  }))
  let t199 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s194 = @tactics.assume_tac(x193)
    fn(x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s194(x195)
    }
  }, fn(x196 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s197 = @tactics.mp_tac(x196)
    fn(x198 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s197(x198)
    }
  }))
  let t192 = @simp.rewrite_tac(@list.List([@resolution.negative()]))
  let t191 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Form)"))(fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s189 = @tactics.mp_tac(x188)
    fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s189(x190)
    }
  }))
  let t187 = @simp.rewrite_tac(@list.List([allpositive(), @class.not_forall_thm(), @class.not_imp(), @resolution.positive()]))
  let t186 = @tactics.disch_then(fn(x185 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s183 = @tactics.mp_tac(x182)
      fn(x184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s183(x184)
      }
    })(@bool.conjunct2(x185))
  })
  let t181 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t180 = @fol.expand_tac("N")
  let t179 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("IN((k : (Form) -> Bool), (N : ((Form) -> Bool) -> Bool))")))
  let t178 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t176 = @tactics.conjuncts_then2(fn(x170 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s171 = @tactics.mp_tac(x170)
    fn(x172 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s171(x172)
    }
  }, fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s174 = @tactics.assume_tac(x173)
    fn(x175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s174(x175)
    }
  })
  let t177 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(t176))
  let t169 = @simp.gen_rewrite_tac(fn(x166 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s167 = @equal.land_conv(x166)
    fn(x168 : @kernel.Term) -> @kernel.Thm raise {
      s167(x168)
    }
  }, @list.List([@arith.num_wop()]))
  let t164 = @meson.asm_meson_tac(@list.List([@resolution.clause()]))
  let t163 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t162 = @tactics.exists_tac(@term_syntax.parse_term("(k : (Form) -> Bool)"))
  let t161 = @tactics.match_mp_tac(@sets.finite_subset())
  let t159 = @meson.asm_meson_tac(@list.List([@sets.in_image(), @fol_prop.psatisfies()]))
  let t157 = @meson.asm_meson_tac(@list.List([]))
  let t158 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t157), @tactics.all_tac])
  let t156 = @tactics.subgoal_then(@term_syntax.parse_term("IN((k : (Form) -> Bool), (P : ((Form) -> Bool) -> Bool))"), fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s154 = @tactics.assume_tac(x153)
    fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s154(x155)
    }
  })
  let t152 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t160 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("N"), t152), @tactics.disch_tac), t156), t158), t159), @tactics.all_tac])
  let t151 = @simp.asm_rewrite_tac(@list.List([@sets.has_size()]))
  let t150 = @tactics.exists_tac(@term_syntax.parse_term("CARD({(p : Form) | IN(p, (k : (Form) -> Bool)) && negative(p)})"))
  let t149 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : (Form) -> Bool)"))
  let t148 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t147 = @simp.rewrite_tac(@list.List([@theorems.left_forall_imp_thm()]))
  let t146 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t145 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm(), @sets.in_image(), @class.not_forall_thm()]))
  let t141 = @term_syntax.parse_term("(v : (Form) -> Bool)")
  let t144 = @tactics.disch_then(fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x138 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s139 = @tactics.mp_tac(x138)
      fn(x140 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s139(x140)
      }
    })(((x142 : @kernel.Thm) => @bool.spec(t141, x142))(x143))
  })
  let t137 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfiable(), @class.not_exists_thm(), @class.not_forall_thm()]))
  let t136 = @tactics.undisch_tac(@term_syntax.parse_term("!psatisfiable(IMAGE(interp, (s : ((Form) -> Bool) -> Bool)))"))
  let t165 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x135 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x135
  }, @list.List([@theorems.swap_exists_thm()])), t136), t137), t144), t145), t146), @tactics.gen_tac), t147), t148), t149), @tactics.strip_tac), t150), t151), @tactics.conj_tac), t160), t161), t162), t163), t164), @tactics.all_tac])
  let t134 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, ∃ c : (Form) -> Bool, IN(c, (N : ((Form) -> Bool) -> Bool)) && !pholds((v : (Form) -> Bool), interp(c)) && HAS_SIZE({(p : Form) | IN(p, c) && negative(p)}, m)"), fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s132 = @tactics.mp_tac(x131)
    fn(x133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s132(x133)
    }
  })
  let t130 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(v : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t129 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s124 = @tactics.mp_tac(x123)
    fn(x125 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s124(x125)
    }
  }, fn(x126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s127 = @tactics.assume_tac(x126)
    fn(x128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s127(x128)
    }
  }))
  let t122 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s120 = @tactics.mp_tac(x119)
    fn(x121 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s120(x121)
    }
  }))
  let t118 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → !((b : Bool) && (c : Bool))) == (a && c → !b)"))]))
  let t117 = @simp.rewrite_tac(@list.List([@class.not_exists_thm(), @theorems.right_imp_forall_thm()]))
  let t116 = @simp.gen_rewrite_tac(fn(x113 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s114 = @equal.land_conv(x113)
    fn(x115 : @kernel.Term) -> @kernel.Thm raise {
      s114(x115)
    }
  }, @list.List([@arith.num_wop()]))
  let t111 = @meson.asm_meson_tac(@list.List([@resolution.clause()]))
  let t110 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()])))
  let t109 = @simp.simp_tac(@list.List([@sets.finite_unions()]))
  let t107 = @simp.asm_simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t106 = @tactics.exists_tac(@term_syntax.parse_term("(s : ((Form) -> Bool) -> Bool)"))
  let t105 = @tactics.match_mp_tac(@sets.finite_subset())
  let t108 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("P"), t105), t106), t107), @tactics.all_tac])
  let t104 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE((P : ((Form) -> Bool) -> Bool))"), fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s102 = @tactics.mp_tac(x101)
    fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s102(x103)
    }
  })
  let t99 = @meson.asm_meson_tac(@list.List([]))
  let t98 = @simp.rewrite_tac(@list.List([@sets.in_unions()]))
  let t97 = @simp.gen_rewrite_tac(fn(x96 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x96
  }, @list.List([@equal.gsym(@sets.in_())]))
  let t95 = @tactics.disch_then(fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s92 = @tactics.subst1_tac(x91)
      fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s92(x93)
      }
    })(@equal.sym(x94))
  })
  let t90 = @tactics.repeat_tac(@tactics.gen_tac)
  let t89 = @simp.simp_tac(@list.List([@resolution.atom_v1(), @theorems.left_imp_exists_thm(), @fol_prop.pholds_v1()]))
  let t87 = @meson.asm_meson_tac(@list.List([@resolution.clause(), @resolution.literal(), @resolution.positive(), @resolution.negative()]))
  let t88 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t87), @tactics.all_tac])
  let t86 = @tactics.subgoal_then(@term_syntax.parse_term("atom((q : Form))"), fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s84 = @tactics.mp_tac(x83)
    fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s84(x85)
    }
  })
  let t81 = @meson.asm_meson_tac(@list.List([allpositive()]))
  let t82 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t81), @tactics.all_tac])
  let t80 = @tactics.subgoal_then(@term_syntax.parse_term("positive((q : Form))"), fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s78 = @tactics.assume_tac(x77)
    fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s78(x79)
    }
  })
  let t76 = @simp.asm_rewrite_tac(@list.List([]))
  let t75 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t74 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t73 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.not_in_empty(), @class.not_forall_thm()]))
  let t71 = @meson.asm_meson_tac(@list.List([]))
  let t72 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t71), @tactics.all_tac])
  let t70 = @tactics.subgoal_then(@term_syntax.parse_term("!((c : (Form) -> Bool) == {})"), fn(x67 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s68 = @tactics.mp_tac(x67)
    fn(x69 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s68(x69)
    }
  })
  let t66 = @simp.asm_simp_tac(@list.List([@resolution.pholds_interp()]))
  let t64 = @meson.asm_meson_tac(@list.List([@resolution.clause()]))
  let t65 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.extension(), @sets.in_elim_thm()]))), t64), @tactics.all_tac])
  let t63 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE((c : (Form) -> Bool))"), fn(x60 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s61 = @tactics.assume_tac(x60)
    fn(x62 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s61(x62)
    }
  })
  let t59 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s54 = @tactics.subst1_tac(x53)
    fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s54(x55)
    }
  }, fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s57 = @tactics.assume_tac(x56)
    fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s57(x58)
    }
  }))
  let t52 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : (Form) -> Bool)"))
  let t100 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol_prop.psatisfies(), @sets.in_image(), @sets.in_unions(), @theorems.left_imp_exists_thm()])), @tactics.gen_tac), t52), t59), t63), t65), t66), t70), t72), t73), t74), t75), @tactics.disch_tac), t76), t80), t82), t86), t88), t89), t90), t95), t97), t98), t99), @tactics.all_tac])
  let t51 = @simp.rewrite_tac(@list.List([@sets.has_size()]))
  let t50 = @tactics.exists_tac(@term_syntax.parse_term("UNIONS((P : ((Form) -> Bool) -> Bool))"))
  let t112 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("CARD(UNIONS((P : ((Form) -> Bool) -> Bool)))")), t50), t51), @tactics.conj_tac), t100), t104), t108), t109), t110), t111), @tactics.all_tac])
  let t49 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, ∃ v : (Form) -> Bool, psatisfies(v, IMAGE(interp, (P : ((Form) -> Bool) -> Bool))) && HAS_SIZE(v, n)"), fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s47 = @tactics.mp_tac(x46)
    fn(x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s47(x48)
    }
  })
  let t44 = @meson.asm_meson_tac(@list.List([]))
  let t43 = @tactics.match_mp_tac(pholds_alltrue_posclause())
  let t42 = @tactics.repeat_tac(@tactics.strip_tac)
  let t41 = @simp.simp_tac(@list.List([@sets.in_image(), @theorems.left_imp_exists_thm()]))
  let t40 = @tactics.exists_tac(@term_syntax.parse_term("(p : Form) => true"))
  let t39 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfiable()]))
  let t38 = @tactics.undisch_tac(@term_syntax.parse_term("!psatisfiable(IMAGE(interp, (s : ((Form) -> Bool) -> Bool)))"))
  let t37 = @simp.rewrite_tac(@list.List([@sets.not_in_empty(), @class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool)) == (a → !b)"))]))
  let t36 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()]))
  let t45 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("N"), t36), t37), @tactics.disch_tac), t38), t39), t40), t41), t42), t43), t44), @tactics.all_tac])
  let t35 = @tactics.subgoal_then(@term_syntax.parse_term("!((N : ((Form) -> Bool) -> Bool) == {})"), fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s33 = @tactics.assume_tac(x32)
    fn(x34 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s33(x34)
    }
  })
  let t30 = @simp.asm_simp_tac(@list.List([@sets.in_image(), @theorems.left_imp_exists_thm(), pholds_allfalse_nonposclause()]))
  let t29 = @tactics.exists_tac(@term_syntax.parse_term("(p : Form) => false"))
  let t28 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfiable()]))
  let t27 = @tactics.undisch_tac(@term_syntax.parse_term("!psatisfiable(IMAGE(interp, (s : ((Form) -> Bool) -> Bool)))"))
  let t26 = @simp.rewrite_tac(@list.List([@sets.not_in_empty(), @class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool)) == (a → !b)"))]))
  let t25 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()]))
  let t31 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("P"), t25), t26), @tactics.disch_tac), t27), t28), t29), t30), @tactics.all_tac])
  let t24 = @tactics.subgoal_then(@term_syntax.parse_term("!((P : ((Form) -> Bool) -> Bool) == {})"), fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s22 = @tactics.assume_tac(x21)
    fn(x23 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s22(x23)
    }
  })
  let t20 = @simp.abbrev_tac(@term_syntax.parse_term("(N : ((Form) -> Bool) -> Bool) == {(c : (Form) -> Bool) | IN(c, (s : ((Form) -> Bool) -> Bool)) && !allpositive(c)}"))
  let t19 = @simp.abbrev_tac(@term_syntax.parse_term("(P : ((Form) -> Bool) -> Bool) == {(c : (Form) -> Bool) | IN(c, (s : ((Form) -> Bool) -> Bool)) && allpositive(c)}"))
  let t469 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t19), t20), t24), t31), t35), t45), t49), t112), t116), t117), t118), t122), t129), t130), t134), t165), t169), t177), t178), t179), t180), t181), t186), t187), t191), t192), t199), t203), t207), t209), t213), t219), t223), t238), t242), t360), t361), t367), t369), @tactics.conj_tac), t371), @tactics.conj_tac), t373), @tactics.conj_tac), t375), t376), @tactics.conj_tac), t379), t382), t404), t405), t412), t413), @tactics.disch_tac), t417), t428), t429), @tactics.conj_tac), t438), t442), t455), t459), t462), t463), @tactics.disch_tac), t464), t465), @tactics.disch_tac), t466), @class.cond_cases_tac), t467), t468)
  presolution_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : ((Form) -> Bool) -> Bool, FINITE(s) && (∀ c : (Form) -> Bool, IN(c, s) → clause(c)) && !psatisfiable(IMAGE(interp, s)) && !IN({}, s) → (∃ c1 : (Form) -> Bool, ∃ c2 : (Form) -> Bool, ∃ p : Form, IN(c1, s) && IN(c2, s) && (allpositive(c1) || allpositive(c2)) && IN(p, c1) && IN(op_tilde_tilde(p), c2) && !IN(resolve(p, c1, c2), s))"), t469))
}

///|
let presolution_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRESOLUTION_LEMMA")

///|
/// `PRESOLUTION_LEMMA`
pub fn presolution_lemma() -> @kernel.Thm {
  presolution_lemma_c.get()
}

///|
let pposresproof_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pposresproof_RULES")

///|
/// `pposresproof_RULES`
pub fn pposresproof_rules() -> @kernel.Thm {
  pposresproof_rules_c.get()
}

///|
let pposresproof_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pposresproof_INDUCT")

///|
/// `pposresproof_INDUCT`
pub fn pposresproof_induct() -> @kernel.Thm {
  pposresproof_induct_c.get()
}

///|
let pposresproof_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pposresproof_CASES")

///|
/// `pposresproof_CASES`
pub fn pposresproof_cases() -> @kernel.Thm {
  pposresproof_cases_c.get()
}

///|
/// pposresproof_RULES, pposresproof_INDUCT, pposresproof_CASES
fn step_12() -> Unit raise {
  let (pposresproof_rules, pposresproof_induct, pposresproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → (pposresproof : (((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)(hyps, cl)) && (∀ p : Form, ∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, pposresproof(hyps, cl1) && pposresproof(hyps, cl2) && (allpositive(cl1) || allpositive(cl2)) && IN(p, cl1) && IN(op_tilde_tilde(p), cl2) → pposresproof(hyps, resolve(p, cl1, cl2)))"))
  pposresproof_rules_c.set(pposresproof_rules)
  pposresproof_induct_c.set(pposresproof_induct)
  pposresproof_cases_c.set(pposresproof_cases)
}

///|
/// POSRESPROOF_FINITE
fn step_13() -> Unit raise {
  let t477 = @meson.meson_tac(@list.List([]))
  let t478 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.resolve(), @sets.in_union(), @sets.in_delete()])), t477)
  let t479 = @list.List([@meson.meson_tac(@list.List([@sets.in_unions()])), t478])
  let t476 = @tactics.match_mp_tac(pposresproof_induct())
  let t475 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t473 = @simp.asm_simp_tac(@list.List([@sets.finite_unions()]))
  let t472 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@resolution.clause()])))
  let t474 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_powerset()), t472), t473), @tactics.all_tac])
  let t471 = @tactics.exists_tac(@term_syntax.parse_term("{(t : (Form) -> Bool) | SUBSET(t, UNIONS((hyps : ((Form) -> Bool) -> Bool)))}"))
  let t470 = @tactics.match_mp_tac(@sets.finite_subset())
  let t480 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t470), t471), @tactics.conj_tac), t474), t475), t476), @tactics.conj_tac), t479)
  posresproof_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, FINITE(hyps) && (∀ cl : (Form) -> Bool, IN(cl, hyps) → clause(cl)) → FINITE({(cl : (Form) -> Bool) | pposresproof(hyps, cl)})"), t480))
}

///|
let posresproof_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSRESPROOF_FINITE")

///|
/// `POSRESPROOF_FINITE`
pub fn posresproof_finite() -> @kernel.Thm {
  posresproof_finite_c.get()
}

///|
/// PPOSRESPROOF_REFUTATION_COMPLETE_FINITE
fn step_14() -> Unit raise {
  let t499 = @simp.asm_simp_tac(@list.List([@support.resolve_clause()]))
  let t498 = @tactics.match_mp_tac(pposresproof_induct())
  let t497 = @list.List([@meson.meson_tac(@list.List([pposresproof_rules()])), @tactics.all_tac])
  let t496 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(c : Bool) && (a : Bool) → (a && !(b : Bool) → c) → b")))
  let t495 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t494 = @simp.asm_rewrite_tac(@list.List([]))
  let t492 = @meson.meson_tac(@list.List([pposresproof_rules()]))
  let t491 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_image(), @sets.in_elim_thm()]))
  let t490 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@fol_prop.psatisfiable_mono()))
  let t489 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t493 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, (hyps : ((Form) -> Bool) -> Bool))})")), t489), t490), t491), t492), @tactics.all_tac])
  let t488 = @tactics.subgoal_then(@term_syntax.parse_term("!psatisfiable(IMAGE(interp, {(cl : (Form) -> Bool) | pposresproof((hyps : ((Form) -> Bool) -> Bool), cl)}))"), fn(x485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s486 = @tactics.assume_tac(x485)
    fn(x487 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s486(x487)
    }
  })
  let t484 = @simp.asm_rewrite_tac(@list.List([]))
  let t483 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("{(cl : (Form) -> Bool) | pposresproof((hyps : ((Form) -> Bool) -> Bool), cl)}"), presolution_lemma()))
  let t482 = @simp.asm_rewrite_tac(@list.List([]))
  let t481 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), posresproof_finite()))
  let t500 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t481), t482), @tactics.disch_tac), t483), t484), t488), t493), t494), t495), t496), @tactics.conj_tac), t497), t498), t499)
  pposresproof_refutation_complete_finite_c.set(@tactics.prove(@term_syntax.parse_term("FINITE((hyps : ((Form) -> Bool) -> Bool)) && (∀ cl : (Form) -> Bool, IN(cl, hyps) → clause(cl)) && !psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, hyps)}) → pposresproof(hyps, {})"), t500))
}

///|
let pposresproof_refutation_complete_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PPOSRESPROOF_REFUTATION_COMPLETE_FINITE")

///|
/// `PPOSRESPROOF_REFUTATION_COMPLETE_FINITE`
pub fn pposresproof_refutation_complete_finite() -> @kernel.Thm {
  pposresproof_refutation_complete_finite_c.get()
}

///|
/// PPOSRESPROOF_MONO
fn step_15() -> Unit raise {
  let t504 = @meson.meson_tac(@list.List([pposresproof_rules(), @sets.subset()]))
  let t503 = @tactics.match_mp_tac(pposresproof_induct())
  let t502 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t505 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x501 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x501
  }, @list.List([@theorems.swap_forall_thm()]))), t502), t503), t504)
  pposresproof_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ hyps1 : ((Form) -> Bool) -> Bool, ∀ hyps2 : ((Form) -> Bool) -> Bool, ∀ c : (Form) -> Bool, pposresproof(hyps1, c) && SUBSET(hyps1, hyps2) → pposresproof(hyps2, c)"), t505))
}

///|
let pposresproof_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PPOSRESPROOF_MONO")

///|
/// `PPOSRESPROOF_MONO`
pub fn pposresproof_mono() -> @kernel.Thm {
  pposresproof_mono_c.get()
}

///|
/// PPOSRESPROOF_REFUTATION_COMPLETE
fn step_16() -> Unit raise {
  let t532 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfiable_mono(), @class.taut(@term_syntax.parse_term("((b : Bool) → !(c : Bool) → !(a : Bool)) == (a && b → c)"))]))
  let t530 = @term_syntax.parse_term("SUBSET((t : (Form) -> Bool), {interp((cl : (Form) -> Bool)) | IN(cl, (h : ((Form) -> Bool) -> Bool))})")
  let t531 = @tactics.map_every(fn(x527 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s528 = @tactics.undisch_tac(x527)
    fn(x529 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s528(x529)
    }
  }, @list.List([@term_syntax.parse_term("!psatisfiable((t : (Form) -> Bool))"), t530]))
  let t526 = @list.List([@meson.asm_meson_tac(@list.List([@sets.subset()])), @tactics.all_tac])
  let t525 = @simp.asm_rewrite_tac(@list.List([]))
  let t524 = @tactics.match_mp_tac(pposresproof_refutation_complete_finite())
  let t523 = @tactics.repeat_tac(@tactics.strip_tac)
  let t522 = @simp.simp_tac(@list.List([]))
  let t521 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t519 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@resolution.image_clause())]))
  let t518 = @tactics.match_mp_tac(@sets.finite_subset_image_imp())
  let t520 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.image_clause()])), t518), t519), @tactics.all_tac])
  let t517 = @tactics.subgoal_then(@term_syntax.parse_term("∃ h : ((Form) -> Bool) -> Bool, FINITE(h) && SUBSET(h, (hyps : ((Form) -> Bool) -> Bool)) && SUBSET((t : (Form) -> Bool), {interp((cl : (Form) -> Bool)) | IN(cl, h)})"), fn(x514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s515 = @tactics.mp_tac(x514)
    fn(x516 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s515(x516)
    }
  })
  let t513 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t510 = @drule.match_mp(@resolution.unpsatisfiable_finite_subset())
  let t512 = @tactics.first_assum(fn(x511 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s508 = @tactics.mp_tac(x507)
      fn(x509 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s508(x509)
      }
    })(t510(x511))
  })
  let t506 = @tactics.match_mp_tac(pposresproof_mono())
  let t533 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t506), t512), t513), t517), t520), t521), t522), t523), t524), t525), @tactics.conj_tac), t526), t531), t532)
  pposresproof_refutation_complete_c.set(@tactics.prove(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → clause(cl)) && !psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, hyps)}) → pposresproof(hyps, {})"), t533))
}

///|
let pposresproof_refutation_complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PPOSRESPROOF_REFUTATION_COMPLETE")

///|
/// `PPOSRESPROOF_REFUTATION_COMPLETE`
pub fn pposresproof_refutation_complete() -> @kernel.Thm {
  pposresproof_refutation_complete_c.get()
}

///|
let psemresproof_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("psemresproof_RULES")

///|
/// `psemresproof_RULES`
pub fn psemresproof_rules() -> @kernel.Thm {
  psemresproof_rules_c.get()
}

///|
let psemresproof_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("psemresproof_INDUCT")

///|
/// `psemresproof_INDUCT`
pub fn psemresproof_induct() -> @kernel.Thm {
  psemresproof_induct_c.get()
}

///|
let psemresproof_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("psemresproof_CASES")

///|
/// `psemresproof_CASES`
pub fn psemresproof_cases() -> @kernel.Thm {
  psemresproof_cases_c.get()
}

///|
/// psemresproof_RULES, psemresproof_INDUCT, psemresproof_CASES
fn step_17() -> Unit raise {
  let (psemresproof_rules, psemresproof_induct, psemresproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → (psemresproof : ((Form) -> Bool, ((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)((v : (Form) -> Bool), hyps, cl)) && (∀ p : Form, ∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, psemresproof(v, hyps, cl1) && psemresproof(v, hyps, cl2) && (!pholds(v, interp(cl1)) || !pholds(v, interp(cl2))) && IN(p, cl1) && IN(op_tilde_tilde(p), cl2) → psemresproof(v, hyps, resolve(p, cl1, cl2)))"))
  psemresproof_rules_c.set(psemresproof_rules)
  psemresproof_induct_c.set(psemresproof_induct)
  psemresproof_cases_c.set(psemresproof_cases)
}

///|
/// propflip
fn step_18() -> Unit raise {
  propflip_c.set(@pair.new_definition(@term_syntax.parse_term("(propflip : ((Form) -> Bool, Form) -> Form)((w : (Form) -> Bool), (p : Form)) == (if negative(p) == pholds(w, p) { p } else { op_tilde_tilde(p) })")))
}

///|
let propflip_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("propflip")

///|
/// `propflip`
pub fn propflip() -> @kernel.Thm {
  propflip_c.get()
}

///|
/// PHOLDS_LITERAL_PROPFLIP
fn step_19() -> Unit raise {
  let t539 = @simp.asm_rewrite_tac(@list.List([@resolution.pholds_negate(), @fol_prop.pholds_v1()]))
  let t538 = @simp.rewrite_tac(@list.List([negative_not(), not_negative_atom()]))
  let t537 = @simp.rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t536 = @simp.rewrite_tac(@list.List([propflip()]))
  let t535 = @simp.asm_rewrite_tac(@list.List([]))
  let t534 = @tactics.repeat_tac(@tactics.strip_tac)
  let t540 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.literal(), @resolution.atom_v1()])), t534), t535), t536), t537), t538), @class.cond_cases_tac), t539)
  pholds_literal_propflip_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ w : (Form) -> Bool, literal(p) → pholds(w, p) == pholds((x : Form) => false, propflip(w, p))"), t540))
}

///|
let pholds_literal_propflip_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_LITERAL_PROPFLIP")

///|
/// `PHOLDS_LITERAL_PROPFLIP`
pub fn pholds_literal_propflip() -> @kernel.Thm {
  pholds_literal_propflip_c.get()
}

///|
/// PROPFLIP_INVOLUTE
fn step_20() -> Unit raise {
  let t550 = @simp.asm_rewrite_tac(@list.List([not_negative_atom(), @fol_prop.pholds_v1()]))
  let t549 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.form_inj(), @class.select_refl()]))
  let t548 = @simp.asm_rewrite_tac(@list.List([@resolution.negate(), not_negative_atom(), negative_not(), @fol_prop.pholds_v1()]))
  let t551 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(w : (Form) -> Bool)(Atom((q' : Num), (l : List[Term])))")), t548), t549), t550)
  let t547 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.form_inj(), @class.select_refl()]))
  let t546 = @simp.asm_rewrite_tac(@list.List([@resolution.negate(), not_negative_atom(), negative_not(), @fol_prop.pholds_v1()]))
  let t552 = @list.List([@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(w : (Form) -> Bool)(Atom((q : Num), (l : List[Term])))")), t546), t547), t551])
  let t545 = @simp.rewrite_tac(@list.List([negative_not(), not_negative_atom()]))
  let t544 = @simp.rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t543 = @simp.rewrite_tac(@list.List([propflip()]))
  let t542 = @simp.asm_rewrite_tac(@list.List([]))
  let t541 = @tactics.repeat_tac(@tactics.strip_tac)
  let t553 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.literal(), @resolution.atom_v1()])), t541), t542), t543), t544), t545), t552)
  propflip_involute_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : (Form) -> Bool, ∀ p : Form, literal(p) → propflip(w, propflip(w, p)) == p"), t553))
}

///|
let propflip_involute_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROPFLIP_INVOLUTE")

///|
/// `PROPFLIP_INVOLUTE`
pub fn propflip_involute() -> @kernel.Thm {
  propflip_involute_c.get()
}

///|
/// PROPFLIP_INJ
fn step_21() -> Unit raise {
  let t554 = @meson.meson_tac(@list.List([propflip_involute()]))
  propflip_inj_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : (Form) -> Bool, ∀ p : Form, ∀ q : Form, literal(p) && literal(q) && propflip(w, p) == propflip(w, q) → p == q"), t554))
}

///|
let propflip_inj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROPFLIP_INJ")

///|
/// `PROPFLIP_INJ`
pub fn propflip_inj() -> @kernel.Thm {
  propflip_inj_c.get()
}

///|
/// PROPFLIP_NEGATE
fn step_22() -> Unit raise {
  let t564 = @simp.simp_tac(@list.List([@resolution.negate_atom(), @resolution.atom(), @resolution.negate_neg()]))
  let t563 = @simp.simp_tac(@list.List([@resolution.negate_atom(), @resolution.atom()]))
  let t562 = @simp.rewrite_tac(@list.List([negative_not(), not_negative_atom(), @resolution.negate_neg()]))
  let t561 = @simp.rewrite_tac(@list.List([@fol_prop.pholds_v1(), negative_not()]))
  let t560 = @simp.simp_tac(@list.List([@resolution.negate_atom(), @resolution.atom()]))
  let t559 = @simp.rewrite_tac(@list.List([negative_not(), not_negative_atom(), @resolution.negate_neg()]))
  let t558 = @simp.rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t557 = @simp.rewrite_tac(@list.List([propflip()]))
  let t556 = @simp.asm_rewrite_tac(@list.List([]))
  let t555 = @tactics.repeat_tac(@tactics.strip_tac)
  let t565 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.literal(), @resolution.atom_v1()])), t555), t556), t557), t558), t559), t560), t561), t562), t563), @class.cond_cases_tac), t564)
  propflip_negate_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : (Form) -> Bool, ∀ p : Form, literal(p) → propflip(w, op_tilde_tilde(p)) == op_tilde_tilde(propflip(w, p))"), t565))
}

///|
let propflip_negate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROPFLIP_NEGATE")

///|
/// `PROPFLIP_NEGATE`
pub fn propflip_negate() -> @kernel.Thm {
  propflip_negate_c.get()
}

///|
/// PROPFLIP_RESOLVE
fn step_23() -> Unit raise {
  let t573 = @meson.asm_meson_tac(@list.List([propflip_inj(), @resolution.clause(), propflip_negate(), @support.negate_literal()]))
  let t572 = @simp.asm_rewrite_tac(@list.List([]))
  let t571 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Form)"))
  let t570 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t569 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t568 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([propflip_negate(), @resolution.clause()]))])
  let t567 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t574 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_delete()])), t567), @tactics.eq_tac), t568), t569), t570), t571), @tactics.strip_tac), t572), t573)
  let t566 = @simp.rewrite_tac(@list.List([@resolution.resolve(), @sets.image_union()]))
  let t575 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t566), @tactics.binop_tac), t574)
  propflip_resolve_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, ∀ p : Form, ∀ w : (Form) -> Bool, clause(cl1) && clause(cl2) && IN(p, cl1) → IMAGE(propflip(w), resolve(p, cl1, cl2)) == resolve(propflip(w, p), IMAGE(propflip(w), cl1), IMAGE(propflip(w), cl2))"), t575))
}

///|
let propflip_resolve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROPFLIP_RESOLVE")

///|
/// `PROPFLIP_RESOLVE`
pub fn propflip_resolve() -> @kernel.Thm {
  propflip_resolve_c.get()
}

///|
/// PPOSRESPROOF_CLAUSE
fn step_24() -> Unit raise {
  let t577 = @simp.asm_simp_tac(@list.List([@support.resolve_clause()]))
  let t576 = @tactics.match_mp_tac(pposresproof_induct())
  let t578 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t576), t577)
  pposresproof_clause_c.set(@tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c)) → (∀ c : (Form) -> Bool, pposresproof(hyps, c) → clause(c))"), t578))
}

///|
let pposresproof_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PPOSRESPROOF_CLAUSE")

///|
/// `PPOSRESPROOF_CLAUSE`
pub fn pposresproof_clause() -> @kernel.Thm {
  pposresproof_clause_c.get()
}

///|
/// PSEMRESPROOF_CLAUSE
fn step_25() -> Unit raise {
  let t580 = @simp.asm_simp_tac(@list.List([@support.resolve_clause()]))
  let t579 = @tactics.match_mp_tac(psemresproof_induct())
  let t581 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t579), t580)
  psemresproof_clause_c.set(@tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ w : (Form) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c)) → (∀ c : (Form) -> Bool, psemresproof(w, hyps, c) → clause(c))"), t581))
}

///|
let psemresproof_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSEMRESPROOF_CLAUSE")

///|
/// `PSEMRESPROOF_CLAUSE`
pub fn psemresproof_clause() -> @kernel.Thm {
  psemresproof_clause_c.get()
}

///|
/// LITERAL_PROPFLIP
fn step_26() -> Unit raise {
  let t583 = @simp.simp_tac(@list.List([@support.negate_literal()]))
  let t582 = @simp.rewrite_tac(@list.List([propflip()]))
  let t584 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t582), @class.cond_cases_tac), t583)
  literal_propflip_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ w : (Form) -> Bool, literal(p) → literal(propflip(w, p))"), t584))
}

///|
let literal_propflip_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LITERAL_PROPFLIP")

///|
/// `LITERAL_PROPFLIP`
pub fn literal_propflip() -> @kernel.Thm {
  literal_propflip_c.get()
}

///|
/// CLAUSE_IMAGE_PROPFLIP
fn step_27() -> Unit raise {
  let t585 = @meson.meson_tac(@list.List([literal_propflip(), @sets.in_image()]))
  let t586 = @tactics.then_tac(@simp.simp_tac(@list.List([@resolution.clause(), @sets.finite_image()])), t585)
  clause_image_propflip_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, ∀ w : (Form) -> Bool, clause(cl) → clause(IMAGE(propflip(w), cl))"), t586))
}

///|
let clause_image_propflip_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLAUSE_IMAGE_PROPFLIP")

///|
/// `CLAUSE_IMAGE_PROPFLIP`
pub fn clause_image_propflip() -> @kernel.Thm {
  clause_image_propflip_c.get()
}

///|
/// PHOLDS_LITERAL_PROPFLIP_SAME
fn step_28() -> Unit raise {
  let t592 = @simp.asm_rewrite_tac(@list.List([@resolution.pholds_negate(), @fol_prop.pholds_v1()]))
  let t591 = @simp.rewrite_tac(@list.List([negative_not(), not_negative_atom(), @resolution.positive()]))
  let t590 = @simp.rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t589 = @simp.rewrite_tac(@list.List([propflip()]))
  let t588 = @simp.asm_rewrite_tac(@list.List([]))
  let t587 = @tactics.repeat_tac(@tactics.strip_tac)
  let t593 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.literal(), @resolution.atom_v1()])), t587), t588), t589), t590), t591), @class.cond_cases_tac), t592)
  pholds_literal_propflip_same_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ w : (Form) -> Bool, literal(p) → pholds(w, propflip(w, p)) == !positive(p)"), t593))
}

///|
let pholds_literal_propflip_same_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_LITERAL_PROPFLIP_SAME")

///|
/// `PHOLDS_LITERAL_PROPFLIP_SAME`
pub fn pholds_literal_propflip_same() -> @kernel.Thm {
  pholds_literal_propflip_same_c.get()
}

///|
/// PHOLDS_IMAGE_PROPFLIP_SAME
fn step_29() -> Unit raise {
  let t597 = @meson.meson_tac(@list.List([pholds_literal_propflip_same()]))
  let t596 = @simp.rewrite_tac(@list.List([@class.not_imp(), @class.not_forall_thm()]))
  let t595 = @simp.simp_tac(@list.List([@sets.in_image(), @theorems.left_imp_exists_thm()]))
  let t594 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(a → !b)"))]))
  let t598 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@resolution.clause(), @resolution.pholds_interp(), @sets.finite_image(), allpositive()])), t594), t595), t596), t597)
  pholds_image_propflip_same_c.set(@tactics.prove(@term_syntax.parse_term("∀ v : (Form) -> Bool, ∀ cl : (Form) -> Bool, clause(cl) → pholds(v, interp(IMAGE(propflip(v), cl))) == !allpositive(cl)"), t598))
}

///|
let pholds_image_propflip_same_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_IMAGE_PROPFLIP_SAME")

///|
/// `PHOLDS_IMAGE_PROPFLIP_SAME`
pub fn pholds_image_propflip_same() -> @kernel.Thm {
  pholds_image_propflip_same_c.get()
}

///|
/// PPOSRESPROOF_PSEMRESPROOF
fn step_30() -> Unit raise {
  let t613 = @meson.asm_meson_tac(@list.List([propflip_negate(), @resolution.clause(), @support.negate_literal(), @sets.in_image()]))
  let t612 = @simp.asm_simp_tac(@list.List([pholds_image_propflip_same()]))
  let t611 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(psemresproof_rules())))
  let t610 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s608 = @tactics.assume_tac(x607)
    fn(x609 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s608(x609)
    }
  }))
  let t606 = @tactics.repeat_tac(@tactics.gen_tac)
  let t605 = @simp.asm_simp_tac(@list.List([propflip_resolve()]))
  let t604 = @list.List([@meson.asm_meson_tac(@list.List([psemresproof_rules(), @sets.in_image()])), @tactics.all_tac])
  let t603 = @simp.asm_simp_tac(@list.List([@support.resolve_clause()]))
  let t602 = @tactics.match_mp_tac(pposresproof_induct())
  let t601 = @tactics.subgoal_then(@term_syntax.parse_term("∀ cl : (Form) -> Bool, pposresproof((hyps : ((Form) -> Bool) -> Bool), cl) → clause(cl) && psemresproof((w : (Form) -> Bool), IMAGE(IMAGE(propflip(w)), hyps), IMAGE(propflip(w), cl))"), fn(x599 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x599
    @simp.simp_tac(@list.List([th]))
  })
  let t614 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), @tactics.gen_tac), t601), t602), t603), @tactics.conj_tac), t604), t605), t606), t610), t611), t612), t613)
  pposresproof_psemresproof_c.set(@tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c)) → (∀ w : (Form) -> Bool, ∀ cl : (Form) -> Bool, pposresproof(hyps, cl) → psemresproof(w, IMAGE(IMAGE(propflip(w)), hyps), IMAGE(propflip(w), cl)))"), t614))
}

///|
let pposresproof_psemresproof_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PPOSRESPROOF_PSEMRESPROOF")

///|
/// `PPOSRESPROOF_PSEMRESPROOF`
pub fn pposresproof_psemresproof() -> @kernel.Thm {
  pposresproof_psemresproof_c.get()
}

///|
/// PHOLDS_ATOM_PROPFLIP_DIFF
fn step_31() -> Unit raise {
  let t617 = @simp.asm_rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t616 = @simp.rewrite_tac(@list.List([propflip(), not_negative_atom(), @resolution.positive(), @resolution.negate(), @fol_prop.pholds_v1()]))
  let t615 = @tactics.repeat_tac(@tactics.gen_tac)
  let t618 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@resolution.atom_v1(), @theorems.left_imp_exists_thm()])), t615), t616), @class.cond_cases_tac), t617)
  pholds_atom_propflip_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ v : (Form) -> Bool, ∀ w : (Form) -> Bool, atom(p) → pholds(v, propflip(w, p)) == !(v(p) == w(p))"), t618))
}

///|
let pholds_atom_propflip_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_ATOM_PROPFLIP_DIFF")

///|
/// `PHOLDS_ATOM_PROPFLIP_DIFF`
pub fn pholds_atom_propflip_diff() -> @kernel.Thm {
  pholds_atom_propflip_diff_c.get()
}

///|
/// PHOLDS_LITERAL_PROPFLIP_DIFF
fn step_32() -> Unit raise {
  let t624 = @simp.asm_rewrite_tac(@list.List([@resolution.pholds_negate(), @fol_prop.pholds_v1()]))
  let t623 = @simp.rewrite_tac(@list.List([negative_not(), not_negative_atom(), @resolution.positive()]))
  let t622 = @simp.rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t621 = @simp.rewrite_tac(@list.List([propflip()]))
  let t620 = @simp.asm_rewrite_tac(@list.List([]))
  let t619 = @tactics.repeat_tac(@tactics.strip_tac)
  let t625 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.literal(), @resolution.atom_v1()])), t619), t620), t621), t622), t623), @class.cond_cases_tac), t624)
  pholds_literal_propflip_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ v : (Form) -> Bool, ∀ w : (Form) -> Bool, literal(p) → pholds(v, propflip(w, p)) == pholds((x : Form) => !(v(x) == w(x)), p)"), t625))
}

///|
let pholds_literal_propflip_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_LITERAL_PROPFLIP_DIFF")

///|
/// `PHOLDS_LITERAL_PROPFLIP_DIFF`
pub fn pholds_literal_propflip_diff() -> @kernel.Thm {
  pholds_literal_propflip_diff_c.get()
}

///|
/// PHOLDS_INTERP_IMAGE_PROPFLIP_DIFF
fn step_33() -> Unit raise {
  let t634 = @simp.asm_simp_tac(@list.List([pholds_literal_propflip_diff()]))
  let t633 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a && b) == (a && c)")))
  let t632 = @simp.rewrite_tac(@list.List([]))
  let t631 = @simp.gen_rewrite_tac(fn(x630 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x630
  }, @list.List([@class.fun_eq_thm()]))
  let t629 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2(), @equal.gsym(@theorems.conj_assoc())]))
  let t628 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t627 = @simp.rewrite_tac(@list.List([@sets.in_image(), @theorems.left_and_exists_thm()]))
  let t626 = @tactics.repeat_tac(@tactics.strip_tac)
  let t635 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@resolution.clause(), @resolution.pholds_interp(), @sets.finite_image()])), t626), t627), t628), t629), @tactics.ap_term_tac), t631), @tactics.gen_tac), t632), t633), t634)
  pholds_interp_image_propflip_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ v : (Form) -> Bool, ∀ cl : (Form) -> Bool, clause(cl) → pholds(v, interp(IMAGE(propflip((w : (Form) -> Bool)), cl))) == pholds((x : Form) => !(v(x) == w(x)), interp(cl))"), t635))
}

///|
let pholds_interp_image_propflip_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_INTERP_IMAGE_PROPFLIP_DIFF")

///|
/// `PHOLDS_INTERP_IMAGE_PROPFLIP_DIFF`
pub fn pholds_interp_image_propflip_diff() -> @kernel.Thm {
  pholds_interp_image_propflip_diff_c.get()
}

///|
/// PSATISFIABLE_CLAUSES_PROPFLIP
fn step_34() -> Unit raise {
  let t644 = @meson.asm_meson_tac(@list.List([@sets.in_image()]))
  let t641 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t640 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!(!((a : Bool) == (b : Bool)) == b) == a"))]))
  let t642 = @tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([pholds_interp_image_propflip_diff()])), t640), t641)
  let t643 = @list.List([@simp.asm_simp_tac(@list.List([@equal.gsym(pholds_interp_image_propflip_diff())])), t642])
  let t639 = @simp.asm_simp_tac(@list.List([@sets.in_image(), @theorems.left_imp_exists_thm(), @theorems.right_and_exists_thm()]))
  let t638 = @tactics.exists_tac(@term_syntax.parse_term("(p : Form) => !((v : (Form) -> Bool)(p) == (w : (Form) -> Bool)(p))"))
  let t637 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(v : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t636 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfiable(), @sets.image_o()]))
  let t645 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t636), @tactics.eq_tac), t637), t638), t639), t643), t644)
  psatisfiable_clauses_propflip_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : (Form) -> Bool, ∀ s : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, s) → clause(c)) → psatisfiable(IMAGE(o(interp, IMAGE(propflip(w))), s)) == psatisfiable(IMAGE(interp, s))"), t645))
}

///|
let psatisfiable_clauses_propflip_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSATISFIABLE_CLAUSES_PROPFLIP")

///|
/// `PSATISFIABLE_CLAUSES_PROPFLIP`
pub fn psatisfiable_clauses_propflip() -> @kernel.Thm {
  psatisfiable_clauses_propflip_c.get()
}

///|
/// PSEMRESPROOF_MONO
fn step_35() -> Unit raise {
  let t650 = @meson.meson_tac(@list.List([psemresproof_rules(), @sets.subset()]))
  let t649 = @tactics.match_mp_tac(psemresproof_induct())
  let t648 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t647 = @simp.gen_rewrite_tac(fn(x646 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x646
  }, @list.List([@theorems.swap_forall_thm()]))
  let t651 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t647), t648), t649), t650)
  psemresproof_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : (Form) -> Bool, ∀ hyps1 : ((Form) -> Bool) -> Bool, ∀ hyps2 : ((Form) -> Bool) -> Bool, ∀ c : (Form) -> Bool, psemresproof(w, hyps1, c) && SUBSET(hyps1, hyps2) → psemresproof(w, hyps2, c)"), t651))
}

///|
let psemresproof_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSEMRESPROOF_MONO")

///|
/// `PSEMRESPROOF_MONO`
pub fn psemresproof_mono() -> @kernel.Thm {
  psemresproof_mono_c.get()
}

///|
/// PROPFLIP_INVOLUTE_CLAUSE
fn step_36() -> Unit raise {
  let t656 = @meson.asm_meson_tac(@list.List([propflip_involute()]))
  let t655 = @simp.rewrite_tac(@list.List([@sets.in_image()]))
  let t654 = @simp.gen_rewrite_tac(fn(x653 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x653
  }, @list.List([@sets.extension()]))
  let t652 = @tactics.repeat_tac(@tactics.strip_tac)
  let t657 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.clause()])), t652), t654), t655), t656)
  propflip_involute_clause_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : (Form) -> Bool, ∀ cl : (Form) -> Bool, clause(cl) → IMAGE(propflip(w), IMAGE(propflip(w), cl)) == cl"), t657))
}

///|
let propflip_involute_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROPFLIP_INVOLUTE_CLAUSE")

///|
/// `PROPFLIP_INVOLUTE_CLAUSE`
pub fn propflip_involute_clause() -> @kernel.Thm {
  propflip_involute_clause_c.get()
}

///|
/// PSEMRESPROOF_REFUTATION_COMPLETE
fn step_37() -> Unit raise {
  let t658 = @meson.meson_tac(@list.List([]))
  let t659 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_elim_thm()])), t658)
  let lemma = @tactics.prove(@term_syntax.parse_term("{interp((cl : (Form) -> Bool)) | IN(cl, (hyps : ((Form) -> Bool) -> Bool))} == IMAGE(interp, hyps)"), t659)
  let t699 = @meson.asm_meson_tac(@list.List([propflip_involute_clause()]))
  let t698 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_image(), @theorems.left_imp_exists_thm(), @theorems.right_and_exists_thm()]))
  let t697 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(psemresproof_mono()))
  let t696 = @simp.rewrite_tac(@list.List([@sets.image_clauses()]))
  let t692 = @term_syntax.parse_term("(w : (Form) -> Bool)")
  let t695 = @tactics.disch_then(fn(x694 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x689 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s690 = @tactics.mp_tac(x689)
      fn(x691 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s690(x691)
      }
    })(((x693 : @kernel.Thm) => @bool.spec(t692, x693))(x694))
  })
  let t686 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.right_imp_forall_thm(), @theorems.imp_imp()]))(pposresproof_psemresproof()))
  let t688 = @tactics.disch_then(fn(x687 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x683 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s684 = @tactics.mp_tac(x683)
      fn(x685 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s684(x685)
      }
    })(t686(x687))
  })
  let t682 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool) → (c : Bool)) == (a && b → c)"))]))
  let t679 = @drule.match_mp(pposresproof_refutation_complete())
  let t681 = @tactics.disch_then(fn(x680 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x676 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s677 = @tactics.mp_tac(x676)
      fn(x678 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s677(x678)
      }
    })(t679(x680))
  })
  let t675 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (a && b → a → c)"))]))
  let t674 = @list.List([@simp.asm_simp_tac(@list.List([clause_image_propflip(), @sets.in_image(), @theorems.left_imp_exists_thm()])), @tactics.all_tac])
  let t673 = @tactics.subgoal_then(@term_syntax.parse_term("∀ cl : (Form) -> Bool, IN(cl, IMAGE(IMAGE(propflip((w : (Form) -> Bool))), (hyps : ((Form) -> Bool) -> Bool))) → clause(cl)"), fn(x670 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s671 = @tactics.mp_tac(x670)
    fn(x672 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s671(x672)
    }
  })
  let t669 = @simp.rewrite_tac(@list.List([@sets.image_o(), @equal.gsym(lemma)]))
  let t668 = @simp.asm_simp_tac(@list.List([@equal.gsym(psatisfiable_clauses_propflip())]))
  let t667 = @simp.rewrite_tac(@list.List([lemma]))
  let t666 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x660 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s661 = @tactics.assume_tac(x660)
    fn(x662 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s661(x662)
    }
  }, fn(x663 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s664 = @tactics.mp_tac(x663)
    fn(x665 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s664(x665)
    }
  }))
  let t700 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t666), t667), t668), t669), t673), t674), t675), t681), t682), t688), t695), t696), t697), t698), t699)
  psemresproof_refutation_complete_c.set(@tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ w : (Form) -> Bool, (∀ cl : (Form) -> Bool, IN(cl, hyps) → clause(cl)) && !psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, hyps)}) → psemresproof(w, hyps, {})"), t700))
}

///|
let psemresproof_refutation_complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSEMRESPROOF_REFUTATION_COMPLETE")

///|
/// `PSEMRESPROOF_REFUTATION_COMPLETE`
pub fn psemresproof_refutation_complete() -> @kernel.Thm {
  psemresproof_refutation_complete_c.get()
}

///|
let posresproof_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("posresproof_RULES")

///|
/// `posresproof_RULES`
pub fn posresproof_rules() -> @kernel.Thm {
  posresproof_rules_c.get()
}

///|
let posresproof_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("posresproof_INDUCT")

///|
/// `posresproof_INDUCT`
pub fn posresproof_induct() -> @kernel.Thm {
  posresproof_induct_c.get()
}

///|
let posresproof_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("posresproof_CASES")

///|
/// `posresproof_CASES`
pub fn posresproof_cases() -> @kernel.Thm {
  posresproof_cases_c.get()
}

///|
/// posresproof_RULES, posresproof_INDUCT, posresproof_CASES
fn step_38() -> Unit raise {
  let (posresproof_rules, posresproof_induct, posresproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → (posresproof : (((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)(hyps, cl)) && (∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, ∀ cl2' : (Form) -> Bool, ∀ ps1 : (Form) -> Bool, ∀ ps2 : (Form) -> Bool, ∀ i : (Num) -> Term, posresproof(hyps, cl1) && posresproof(hyps, cl2) && (allpositive(cl1) || allpositive(cl2)) && IMAGE(formsubst(rename(cl2, FVS(cl1))), cl2) == cl2' && SUBSET(ps1, cl1) && SUBSET(ps2, cl2') && !(ps1 == {}) && !(ps2 == {}) && (∃ i : (Num) -> Term, Unifies(i, UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)}))) && mgu(UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)})) == i → posresproof(hyps, IMAGE(formsubst(i), UNION(DIFF(cl1, ps1), DIFF(cl2', ps2)))))"))
  posresproof_rules_c.set(posresproof_rules)
  posresproof_induct_c.set(posresproof_induct)
  posresproof_cases_c.set(posresproof_cases)
}

///|
/// POSRESPROOF_CLAUSE
fn step_39() -> Unit raise {
  let t701 = @sets.set_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("SUBSET(DIFF((s : (_) -> Bool), (t : (_) -> Bool)), s)"), t701)
  let t713 = @simp.asm_simp_tac(@list.List([@resolution.formsubst_literal()]))
  let t712 = @tactics.repeat_tac(@tactics.strip_tac)
  let t711 = @simp.rewrite_tac(@list.List([@sets.in_image(), @sets.in_union(), @sets.in_diff()]))
  let t710 = @fol.expand_tac("cl2'")
  let t709 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.clause(), @sets.finite_image(), lemma, @sets.finite_subset()])), @tactics.all_tac])
  let t708 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x705 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s706 = @tactics.assume_tac(x705)
    fn(x707 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s706(x707)
    }
  }))
  let t704 = @tactics.repeat_tac(@tactics.gen_tac)
  let t703 = @simp.rewrite_tac(@list.List([@resolution.clause(), @sets.image_union(), @sets.finite_union()]))
  let t702 = @simp.asm_rewrite_tac(@list.List([]))
  let t714 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(posresproof_induct())), t702), t703), t704), t708), @tactics.conj_tac), t709), t710), t711), t712), t713)
  posresproof_clause_c.set(@tactics.prove(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → clause(cl)) → (∀ cl : (Form) -> Bool, posresproof(hyps, cl) → clause(cl))"), t714))
}

///|
let posresproof_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSRESPROOF_CLAUSE")

///|
/// `POSRESPROOF_CLAUSE`
pub fn posresproof_clause() -> @kernel.Thm {
  posresproof_clause_c.get()
}

///|
/// ALLPOSITIVE_INSTANCE_OF
fn step_40() -> Unit raise {
  let t721 = @meson.meson_tac(@list.List([@resolution.positive(), @resolution.negative_formsubst(), @sets.in_image()]))
  let t720 = @simp.asm_rewrite_tac(@list.List([]))
  let t719 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x716 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s717 = @tactics.mp_tac(x716)
    fn(x718 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s717(x718)
    }
  }))
  let t715 = @tactics.repeat_tac(@tactics.gen_tac)
  let t722 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([allpositive(), @resolution.instance_of()])), t715), t719), t720), t721)
  allpositive_instance_of_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, instance_of(cl1, cl2) && allpositive(cl1) → allpositive(cl2)"), t722))
}

///|
let allpositive_instance_of_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLPOSITIVE_INSTANCE_OF")

///|
/// `ALLPOSITIVE_INSTANCE_OF`
pub fn allpositive_instance_of() -> @kernel.Thm {
  allpositive_instance_of_c.get()
}

///|
/// POSRESOLUTION_COMPLETE
fn step_41() -> Unit raise {
  let t878 = @meson.asm_meson_tac(@list.List([allpositive_instance_of()]))
  let t877 = @simp.asm_rewrite_tac(@list.List([]))
  let t876 = @tactics.exists_tac(@term_syntax.parse_term("(B : (Form) -> Bool)"))
  let t875 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(posresproof_rules())))
  let t874 = @simp.asm_rewrite_tac(@list.List([]))
  let t873 = @tactics.disch_then(fn(x870 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x870
    let t872 = @tactics.exists_tac(@kernel.rand(@kernel.concl(th_1)))
    @tactics.then_tac(@tactics.assume_tac(th_1), t872)
  })
  let t865 = @meson.asm_meson_tac(@list.List([posresproof_clause(), @resolution.clause(), @resolution.qfree_literal(), @sets.subset(), @resolution.image_formsubst_clause(), @resolution.qfree_negate()]))
  let t866 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm()])), t865)
  let t864 = @meson.asm_meson_tac(@list.List([posresproof_clause(), @resolution.clause(), @sets.finite_subset(), @sets.finite_image()]))
  let t862 = @meson.meson_tac(@list.List([]))
  let t863 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_elim_thm()])), t862), @tactics.all_tac])
  let t867 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))} == IMAGE(op_tilde_tilde, B1)"), fn(x859 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s860 = @tactics.subst1_tac(x859)
    fn(x861 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s860(x861)
    }
  }), t863), t864)
  let t868 = @list.List([@meson.asm_meson_tac(@list.List([posresproof_clause(), @resolution.clause(), @sets.finite_subset()])), t867, t866])
  let t858 = @tactics.repeat_tac(@tactics.conj_tac)
  let t857 = @simp.asm_rewrite_tac(@list.List([@sets.finite_union()]))
  let t869 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@unif.ismgu_mgu()), t857), t858), t868), @tactics.all_tac])
  let t856 = @simp.asm_rewrite_tac(@list.List([]))
  let t852 = @term_syntax.parse_term("mgu(UNION((A1 : (Form) -> Bool), {op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))}))")
  let t855 = @tactics.disch_then(fn(x854 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x849 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s850 = @tactics.mp_tac(x849)
      fn(x851 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s850(x851)
      }
    })(((x853 : @kernel.Thm) => @bool.spec(t852, x853))(x854))
  })
  let t848 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x842 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s843 = @tactics.assume_tac(x842)
    fn(x844 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s843(x844)
    }
  }, fn(x845 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s846 = @tactics.mp_tac(x845)
    fn(x847 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s846(x847)
    }
  })))
  let t840 = @tactics.x_choose_then(@term_syntax.parse_term("(B1 : (Form) -> Bool)"))(fn(x837 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s838 = @tactics.mp_tac(x837)
    fn(x839 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s838(x839)
    }
  })
  let t841 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(A1 : (Form) -> Bool)"))(t840))
  let t832 = @meson.asm_meson_tac(@list.List([posresproof_clause(), @resolution.clause(), @resolution.qfree_literal()]))
  let t831 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @trivia.o_thm()]))
  let t830 = @simp.rewrite_tac(@list.List([@equal.gsym(@unif.formsubst_termsubst_lemma())]))
  let t826 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm()]))
  let t825 = @tactics.match_mp_tac(@lists.map_eq())
  let t824 = @tactics.repeat_tac(@tactics.strip_tac)
  let t827 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@fol.termsubst(), @fol.term_inj(), @trivia.o_thm(), @equal.gsym(@lists.map_o())])), t824), t825), t826)
  let t828 = @list.List([@simp.asm_rewrite_tac(@list.List([@fol.termsubst(), @equal.gsym(@fol.termsubst_termsubst()), @trivia.o_thm()])), t827])
  let t823 = @tactics.match_mp_tac(@fol.term_induct())
  let t829 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), t823), @tactics.conj_tac), t828), @tactics.all_tac])
  let t822 = @tactics.subgoal_then(@term_syntax.parse_term("termsubst((k : (Num) -> Term)) == o(termsubst(o(termsubst(k), (j : (Num) -> Term))), termsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))))"), fn(x819 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s820 = @tactics.mp_tac(x819)
    fn(x821 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s820(x821)
    }
  })
  let t818 = @tactics.exists_tac(@term_syntax.parse_term("o(termsubst((k : (Num) -> Term)), (j : (Num) -> Term))"))
  let t817 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.image_o())]))
  let t816 = @fol.expand_tac("C")
  let t815 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : (Num) -> Term)"))(fn(x812 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s813 = @tactics.subst1_tac(x812)
    fn(x814 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s813(x814)
    }
  }))
  let t811 = @simp.rewrite_tac(@list.List([@resolution.instance_of()]))
  let t833 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("instance_of((B' : (Form) -> Bool), (B : (Form) -> Bool))")), t811), t815), t816), t817), t818), t822), t829), t830), t831), t832)
  let t810 = @simp.asm_rewrite_tac(@list.List([]))
  let t834 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.inter_comm()])), t810)
  let t835 = @meson.asm_meson_tac(@list.List([@resolution.image_formsubst_clause(), posresproof_clause()]))
  let t836 = @list.List([@meson.asm_meson_tac(@list.List([posresproof_clause()])), t835, t834, t833, @tactics.all_tac])
  let t809 = @tactics.repeat_tac(@tactics.conj_tac)
  let t808 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : (Num) -> Term)"))(fn(x807 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x804 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s805 = @tactics.assume_tac(x804)
      fn(x806 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s805(x806)
      }
    })(@bool.conjunct1(x807))
  }))
  let t803 = @simp.gen_rewrite_tac(fn(x802 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x796 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s797 = @equal.land_conv(x796)
      fn(x798 : @kernel.Term) -> @kernel.Thm raise {
        s797(x798)
      }
    })((fn(x799 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s800 = @equal.top_depth_conv(x799)
      fn(x801 : @kernel.Term) -> @kernel.Thm raise {
        s800(x801)
      }
    })(x802))
  }, @list.List([@class.fun_eq_thm(), @trivia.o_thm(), @trivia.i_def(), @theorems.beta_thm()]))
  let t795 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x789 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s790 = @tactics.mp_tac(x789)
    fn(x791 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s790(x791)
    }
  }, fn(x792 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s793 = @tactics.assume_tac(x792)
    fn(x794 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s793(x794)
    }
  }))
  let t788 = @simp.asm_rewrite_tac(@list.List([@unif.renaming()]))
  let t787 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.fvs_clause_finite(), posresproof_clause()])), @tactics.all_tac])
  let t785 = @term_syntax.parse_term("FVS((A : (Form) -> Bool))")
  let t786 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(B : (Form) -> Bool)"), t785]), @resolution.rename()))
  let t784 = @simp.abbrev_tac(@term_syntax.parse_term("(C : (Form) -> Bool) == IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)"))
  let t778 = @term_syntax.parse_term("(p : Form)")
  let t779 = @term_syntax.parse_term("resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool))")
  let t780 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t781 = @term_syntax.parse_term("(A' : (Form) -> Bool)")
  let t782 = @term_syntax.parse_term("IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)")
  let t783 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t782, t781, t780, t779, t778]), @resolution.lifting_lemma()))
  let t776 = @tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x773 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s774 = @tactics.assume_tac(x773)
    fn(x775 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s774(x775)
    }
  })
  let t777 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(B : (Form) -> Bool)"))(@tactics.strip_assume_tac), t776))
  let t772 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(A : (Form) -> Bool)"))(@tactics.strip_assume_tac), fn(x769 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s770 = @tactics.mp_tac(x769)
    fn(x771 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s770(x771)
    }
  }))
  let t766 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t767 = @term_syntax.parse_term("(A' : (Form) -> Bool)")
  let t768 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t767, t766]))
  let t764 = @meson.meson_tac(@list.List([posresproof_rules()]))
  let t765 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_image(), @resolution.instance_of(), @sets.in_elim_thm()])), t764), @tactics.all_tac])
  let t763 = @tactics.match_mp_tac(pposresproof_induct())
  let t761 = @meson.meson_tac(@list.List([@resolution.instance_of_empty()]))
  let t760 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (c : Bool)) → ((a : Bool) → b) → a → c")))
  let t757 = @term_syntax.parse_term("({} : (Form) -> Bool)")
  let t762 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x754 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s755 = @tactics.mp_tac(x754)
      fn(x756 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s755(x756)
      }
    })(((x758 : @kernel.Thm) => @bool.spec(t757, x758))(x759))
  }), t760), t761)])
  let t753 = @tactics.subgoal_then(@term_syntax.parse_term("∀ cl0 : (Form) -> Bool, pposresproof({IMAGE(formsubst(v), cl) | v : (Num) -> Term, cl : (Form) -> Bool | IN(cl, (hyps : ((Form) -> Bool) -> Bool))}, cl0) → (∃ cl : (Form) -> Bool, posresproof(hyps, cl) && instance_of(cl0, cl))"), fn(x750 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s751 = @tactics.mp_tac(x750)
    fn(x752 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s751(x752)
    }
  })
  let t748 = @simp.asm_simp_tac(@list.List([@resolution.image_formsubst_clause()]))
  let t749 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()])), t748), @tactics.all_tac])
  let t745 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(pposresproof_refutation_complete()))
  let t747 = @tactics.disch_then(fn(x746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x742 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s743 = @tactics.mp_tac(x742)
      fn(x744 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s743(x744)
      }
    })(t745(x746))
  })
  let t740 = @meson.meson_tac(@list.List([]))
  let t739 = @simp.asm_simp_tac(@list.List([@resolution.pholds_interp_image()]))
  let t738 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm(), @theorems.left_and_exists_thm(), @theorems.right_and_exists_thm(), @sets.in_image()]))
  let t737 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfies()]))
  let t736 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : (Form) -> Bool)"))
  let t735 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t734 = @tactics.first_x_assum(fn(x731 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x731
    let t733 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool)) → !a → !b")))
    @tactics.then_tac(@tactics.mp_tac(th), t733)
  })
  let t741 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol_prop.psatisfiable()])), t734), t735), t736), t737), t738), t739), t740), @tactics.all_tac])
  let t730 = @tactics.subgoal_then(@term_syntax.parse_term("!psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, {IMAGE(formsubst(v), cl) | v : (Num) -> Term, cl : (Form) -> Bool | IN(cl, (hyps : ((Form) -> Bool) -> Bool))})})"), fn(x727 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s728 = @tactics.mp_tac(x727)
    fn(x729 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s728(x729)
    }
  })
  let t725 = @meson.asm_meson_tac(@list.List([@resolution.qfree_interp()]))
  let t726 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_image()])), t725), @tactics.all_tac])
  let t724 = @simp.asm_rewrite_tac(@list.List([]))
  let t723 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool))"), @herbrand.herbrand_theorem()))
  let t879 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t723), t724), @tactics.ants_tac), t726), @tactics.disch_tac), t730), t741), t747), @tactics.ants_tac), t749), t753), t762), t763), @tactics.conj_tac), t765), t768), t772), t777), t783), t784), t786), @tactics.ants_tac), t787), t788), t795), t803), t808), @tactics.ants_tac), t809), t836), t841), t848), t855), t856), @tactics.ants_tac), t869), t873), t874), t875), t876), t877), t878)
  posresolution_complete_c.set(@tactics.prove(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → clause(cl)) && !(∃ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(IMAGE(interp, hyps)), M) && !(Dom(M) == {}) && satisfies(M, IMAGE(interp, hyps))) → posresproof(hyps, {})"), t879))
}

///|
let posresolution_complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSRESOLUTION_COMPLETE")

///|
/// `POSRESOLUTION_COMPLETE`
pub fn posresolution_complete() -> @kernel.Thm {
  posresolution_complete_c.get()
}

///|
let semresproof_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("semresproof_RULES")

///|
/// `semresproof_RULES`
pub fn semresproof_rules() -> @kernel.Thm {
  semresproof_rules_c.get()
}

///|
let semresproof_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("semresproof_INDUCT")

///|
/// `semresproof_INDUCT`
pub fn semresproof_induct() -> @kernel.Thm {
  semresproof_induct_c.get()
}

///|
let semresproof_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("semresproof_CASES")

///|
/// `semresproof_CASES`
pub fn semresproof_cases() -> @kernel.Thm {
  semresproof_cases_c.get()
}

///|
/// semresproof_RULES, semresproof_INDUCT, semresproof_CASES
fn step_42() -> Unit raise {
  let (semresproof_rules, semresproof_induct, semresproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → (semresproof : (((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), hyps, cl)) && (∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, ∀ cl2' : (Form) -> Bool, ∀ ps1 : (Form) -> Bool, ∀ ps2 : (Form) -> Bool, ∀ i : (Num) -> Term, semresproof(M, hyps, cl1) && semresproof(M, hyps, cl2) && (!(∀ v : (Num) -> A, holds(M, v, interp(cl1))) || !(∀ v : (Num) -> A, holds(M, v, interp(cl2)))) && IMAGE(formsubst(rename(cl2, FVS(cl1))), cl2) == cl2' && SUBSET(ps1, cl1) && SUBSET(ps2, cl2') && !(ps1 == {}) && !(ps2 == {}) && (∃ i : (Num) -> Term, Unifies(i, UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)}))) && mgu(UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)})) == i → semresproof(M, hyps, IMAGE(formsubst(i), UNION(DIFF(cl1, ps1), DIFF(cl2', ps2)))))"))
  semresproof_rules_c.set(semresproof_rules)
  semresproof_induct_c.set(semresproof_induct)
  semresproof_cases_c.set(semresproof_cases)
}

///|
/// SEMRESPROOF_CLAUSE
fn step_43() -> Unit raise {
  let t880 = @sets.set_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("SUBSET(DIFF((s : (_) -> Bool), (t : (_) -> Bool)), s)"), t880)
  let t892 = @simp.asm_simp_tac(@list.List([@resolution.formsubst_literal()]))
  let t891 = @tactics.repeat_tac(@tactics.strip_tac)
  let t890 = @simp.rewrite_tac(@list.List([@sets.in_image(), @sets.in_union(), @sets.in_diff()]))
  let t889 = @fol.expand_tac("cl2'")
  let t888 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.clause(), @sets.finite_image(), lemma, @sets.finite_subset()])), @tactics.all_tac])
  let t887 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x884 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s885 = @tactics.assume_tac(x884)
    fn(x886 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s885(x886)
    }
  }))
  let t883 = @tactics.repeat_tac(@tactics.gen_tac)
  let t882 = @simp.rewrite_tac(@list.List([@resolution.clause(), @sets.image_union(), @sets.finite_union()]))
  let t881 = @simp.asm_rewrite_tac(@list.List([]))
  let t893 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(semresproof_induct())), t881), t882), t883), t887), @tactics.conj_tac), t888), t889), t890), t891), t892)
  semresproof_clause_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (hyps : ((Form) -> Bool) -> Bool)) → clause(c)) → (∀ c : (Form) -> Bool, semresproof((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), hyps, c) → clause(c))"), t893))
}

///|
let semresproof_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEMRESPROOF_CLAUSE")

///|
/// `SEMRESPROOF_CLAUSE`
pub fn semresproof_clause() -> @kernel.Thm {
  semresproof_clause_c.get()
}

///|
/// QFREE_HOLDS_PHOLDS
fn step_44() -> Unit raise {
  let t894 = @simp.simp_tac(@list.List([@fol.holds_v1(), @fol_prop.pholds_v1(), @prenex.qfree()]))
  let t895 = @tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t894)
  qfree_holds_pholds_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(p) → holds((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), (v : (Num) -> _), p) == pholds(holds(M, v), p)"), t895))
}

///|
let qfree_holds_pholds_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QFREE_HOLDS_PHOLDS")

///|
/// `QFREE_HOLDS_PHOLDS`
pub fn qfree_holds_pholds_v1() -> @kernel.Thm {
  qfree_holds_pholds_v1_c.get()
}

///|
/// LIFTING_FALSIFY
fn step_45() -> Unit raise {
  let t896 = @simp.simp_tac(@list.List([@equal.gsym(qfree_holds_pholds_v1()), @prenex.qfree_formsubst(), @fol.holds_formsubst()]))
  lifting_falsify_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ w : (Num) -> _, qfree(p) && (∀ v : (Num) -> _, holds(M, v, p)) → pholds(holds(M, w), formsubst((i : (Num) -> Term), p))"), t896))
}

///|
let lifting_falsify_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIFTING_FALSIFY")

///|
/// `LIFTING_FALSIFY`
pub fn lifting_falsify_v1() -> @kernel.Thm {
  lifting_falsify_v1_c.get()
}

///|
/// LIFTING_FALSITY_CLAUSE
fn step_46() -> Unit raise {
  let t914 = @meson.asm_meson_tac(@list.List([@sets.in_image(), @resolution.clause(), @resolution.qfree_literal(), @resolution.pholds_formsubst()]))
  let t913 = @simp.asm_simp_tac(@list.List([@resolution.pholds_interp(), @resolution.image_formsubst_clause(), @sets.finite_image(), clause_finite(), @resolution.pholds_formsubst(), @resolution.qfree_interp()]))
  let t912 = @list.List([@meson.asm_meson_tac(@list.List([lifting_falsify_v1(), @resolution.qfree_interp()])), @tactics.all_tac])
  let t911 = @tactics.subgoal_then(@term_syntax.parse_term("pholds(holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (w : (Num) -> A)), formsubst((i : (Num) -> Term), interp((A : (Form) -> Bool))))"), fn(x908 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s909 = @tactics.mp_tac(x908)
    fn(x910 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s909(x910)
    }
  })
  let t907 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : (Num) -> Term)"))(fn(x904 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s905 = @tactics.subst1_tac(x904)
    fn(x906 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s905(x906)
    }
  }))
  let t901 = @simp.gen_rewrite_rule(fn(x900 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x900
  }, @list.List([@resolution.instance_of()]))
  let t903 = @tactics.first_x_assum(fn(x902 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x897 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s898 = @tactics.mp_tac(x897)
      fn(x899 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s898(x899)
      }
    })(t901(x902))
  })
  let t915 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t903), t907), t911), t912), t913), t914)
  lifting_falsity_clause_v1_c.set(@tactics.prove(@term_syntax.parse_term("clause((A : (Form) -> Bool)) && (∀ v : (Num) -> A, holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v, interp(A))) && instance_of((A' : (Form) -> Bool), A) → pholds(holds(M, (w : (Num) -> A)), interp(A'))"), t915))
}

///|
let lifting_falsity_clause_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIFTING_FALSITY_CLAUSE")

///|
/// `LIFTING_FALSITY_CLAUSE`
pub fn lifting_falsity_clause_v1() -> @kernel.Thm {
  lifting_falsity_clause_v1_c.get()
}

///|
/// SEMRESOLUTION_COMPLETE
fn step_47() -> Unit raise {
  let t1082 = @meson.asm_meson_tac(@list.List([semresproof_clause(), lifting_falsity_clause_v1()]))
  let t1081 = @simp.asm_rewrite_tac(@list.List([]))
  let t1080 = @tactics.exists_tac(@term_syntax.parse_term("(B : (Form) -> Bool)"))
  let t1079 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(semresproof_rules())))
  let t1078 = @simp.asm_rewrite_tac(@list.List([]))
  let t1077 = @tactics.disch_then(fn(x1074 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1074
    let t1076 = @tactics.exists_tac(@kernel.rand(@kernel.concl(th_1)))
    @tactics.then_tac(@tactics.assume_tac(th_1), t1076)
  })
  let t1069 = @meson.asm_meson_tac(@list.List([semresproof_clause(), @resolution.clause(), @resolution.qfree_literal(), @sets.subset(), @resolution.image_formsubst_clause(), @resolution.qfree_negate()]))
  let t1070 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm()])), t1069)
  let t1068 = @meson.asm_meson_tac(@list.List([semresproof_clause(), @resolution.clause(), @sets.finite_subset(), @sets.finite_image()]))
  let t1066 = @meson.meson_tac(@list.List([]))
  let t1067 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_elim_thm()])), t1066), @tactics.all_tac])
  let t1071 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))} == IMAGE(op_tilde_tilde, B1)"), fn(x1063 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1064 = @tactics.subst1_tac(x1063)
    fn(x1065 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1064(x1065)
    }
  }), t1067), t1068)
  let t1072 = @list.List([@meson.asm_meson_tac(@list.List([semresproof_clause(), @resolution.clause(), @sets.finite_subset()])), t1071, t1070])
  let t1062 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1061 = @simp.asm_rewrite_tac(@list.List([@sets.finite_union()]))
  let t1073 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@unif.ismgu_mgu()), t1061), t1062), t1072), @tactics.all_tac])
  let t1060 = @simp.asm_rewrite_tac(@list.List([]))
  let t1056 = @term_syntax.parse_term("mgu(UNION((A1 : (Form) -> Bool), {op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))}))")
  let t1059 = @tactics.disch_then(fn(x1058 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1053 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1054 = @tactics.mp_tac(x1053)
      fn(x1055 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1054(x1055)
      }
    })(((x1057 : @kernel.Thm) => @bool.spec(t1056, x1057))(x1058))
  })
  let t1052 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x1046 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1047 = @tactics.assume_tac(x1046)
    fn(x1048 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1047(x1048)
    }
  }, fn(x1049 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1050 = @tactics.mp_tac(x1049)
    fn(x1051 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1050(x1051)
    }
  })))
  let t1044 = @tactics.x_choose_then(@term_syntax.parse_term("(B1 : (Form) -> Bool)"))(fn(x1041 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1042 = @tactics.mp_tac(x1041)
    fn(x1043 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1042(x1043)
    }
  })
  let t1045 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(A1 : (Form) -> Bool)"))(t1044))
  let t1036 = @meson.asm_meson_tac(@list.List([semresproof_clause(), @resolution.clause(), @resolution.qfree_literal()]))
  let t1035 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @trivia.o_thm()]))
  let t1034 = @simp.rewrite_tac(@list.List([@equal.gsym(@unif.formsubst_termsubst_lemma())]))
  let t1030 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm()]))
  let t1029 = @tactics.match_mp_tac(@lists.map_eq())
  let t1028 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1031 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@fol.termsubst(), @fol.term_inj(), @trivia.o_thm(), @equal.gsym(@lists.map_o())])), t1028), t1029), t1030)
  let t1032 = @list.List([@simp.asm_rewrite_tac(@list.List([@fol.termsubst(), @equal.gsym(@fol.termsubst_termsubst()), @trivia.o_thm()])), t1031])
  let t1027 = @tactics.match_mp_tac(@fol.term_induct())
  let t1033 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), t1027), @tactics.conj_tac), t1032), @tactics.all_tac])
  let t1026 = @tactics.subgoal_then(@term_syntax.parse_term("termsubst((k : (Num) -> Term)) == o(termsubst(o(termsubst(k), (j : (Num) -> Term))), termsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))))"), fn(x1023 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1024 = @tactics.mp_tac(x1023)
    fn(x1025 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1024(x1025)
    }
  })
  let t1022 = @tactics.exists_tac(@term_syntax.parse_term("o(termsubst((k : (Num) -> Term)), (j : (Num) -> Term))"))
  let t1021 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.image_o())]))
  let t1020 = @fol.expand_tac("C")
  let t1019 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : (Num) -> Term)"))(fn(x1016 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1017 = @tactics.subst1_tac(x1016)
    fn(x1018 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1017(x1018)
    }
  }))
  let t1015 = @simp.rewrite_tac(@list.List([@resolution.instance_of()]))
  let t1037 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("instance_of((B' : (Form) -> Bool), (B : (Form) -> Bool))")), t1015), t1019), t1020), t1021), t1022), t1026), t1033), t1034), t1035), t1036)
  let t1014 = @simp.asm_rewrite_tac(@list.List([]))
  let t1038 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.inter_comm()])), t1014)
  let t1039 = @meson.asm_meson_tac(@list.List([@resolution.image_formsubst_clause(), semresproof_clause()]))
  let t1040 = @list.List([@meson.asm_meson_tac(@list.List([semresproof_clause()])), t1039, t1038, t1037, @tactics.all_tac])
  let t1013 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1012 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : (Num) -> Term)"))(fn(x1011 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1008 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1009 = @tactics.assume_tac(x1008)
      fn(x1010 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1009(x1010)
      }
    })(@bool.conjunct1(x1011))
  }))
  let t1007 = @simp.gen_rewrite_tac(fn(x1006 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1000 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1001 = @equal.land_conv(x1000)
      fn(x1002 : @kernel.Term) -> @kernel.Thm raise {
        s1001(x1002)
      }
    })((fn(x1003 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1004 = @equal.top_depth_conv(x1003)
      fn(x1005 : @kernel.Term) -> @kernel.Thm raise {
        s1004(x1005)
      }
    })(x1006))
  }, @list.List([@class.fun_eq_thm(), @trivia.o_thm(), @trivia.i_def(), @theorems.beta_thm()]))
  let t999 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x993 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s994 = @tactics.mp_tac(x993)
    fn(x995 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s994(x995)
    }
  }, fn(x996 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s997 = @tactics.assume_tac(x996)
    fn(x998 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s997(x998)
    }
  }))
  let t992 = @simp.asm_rewrite_tac(@list.List([@unif.renaming()]))
  let t991 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.fvs_clause_finite(), semresproof_clause()])), @tactics.all_tac])
  let t989 = @term_syntax.parse_term("FVS((A : (Form) -> Bool))")
  let t990 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(B : (Form) -> Bool)"), t989]), @resolution.rename()))
  let t988 = @simp.abbrev_tac(@term_syntax.parse_term("(C : (Form) -> Bool) == IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)"))
  let t982 = @term_syntax.parse_term("(p : Form)")
  let t983 = @term_syntax.parse_term("resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool))")
  let t984 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t985 = @term_syntax.parse_term("(A' : (Form) -> Bool)")
  let t986 = @term_syntax.parse_term("IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)")
  let t987 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t986, t985, t984, t983, t982]), @resolution.lifting_lemma()))
  let t980 = @tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x977 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s978 = @tactics.assume_tac(x977)
    fn(x979 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s978(x979)
    }
  })
  let t981 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(B : (Form) -> Bool)"))(@tactics.strip_assume_tac), t980))
  let t976 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(A : (Form) -> Bool)"))(@tactics.strip_assume_tac), fn(x973 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s974 = @tactics.mp_tac(x973)
    fn(x975 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s974(x975)
    }
  }))
  let t970 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t971 = @term_syntax.parse_term("(A' : (Form) -> Bool)")
  let t972 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t971, t970]))
  let t968 = @meson.meson_tac(@list.List([semresproof_rules()]))
  let t967 = @simp.rewrite_tac(@list.List([@sets.in_image(), @resolution.instance_of(), @sets.in_elim_thm()]))
  let t969 = @list.List([@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("ghyps"), t967), t968), @tactics.all_tac])
  let t966 = @tactics.match_mp_tac(psemresproof_induct())
  let t964 = @meson.meson_tac(@list.List([@resolution.instance_of_empty()]))
  let t963 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (c : Bool)) → ((a : Bool) → b) → a → c")))
  let t960 = @term_syntax.parse_term("({} : (Form) -> Bool)")
  let t965 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x962 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x957 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s958 = @tactics.mp_tac(x957)
      fn(x959 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s958(x959)
      }
    })(((x961 : @kernel.Thm) => @bool.spec(t960, x961))(x962))
  }), t963), t964)])
  let t956 = @tactics.subgoal_then(@term_syntax.parse_term("∀ cl0 : (Form) -> Bool, psemresproof(holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (w : (Num) -> A)), (ghyps : ((Form) -> Bool) -> Bool), cl0) → (∃ cl : (Form) -> Bool, semresproof(M, (hyps : ((Form) -> Bool) -> Bool), cl) && instance_of(cl0, cl))"), fn(x953 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s954 = @tactics.mp_tac(x953)
    fn(x955 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s954(x955)
    }
  })
  let t952 = @simp.abbrev_tac(@term_syntax.parse_term("(ghyps : ((Form) -> Bool) -> Bool) == {IMAGE(formsubst((v : (Num) -> Term)), (cl : (Form) -> Bool)) | IN(cl, (hyps : ((Form) -> Bool) -> Bool)) && (∀ x : Num, IN(v(x), herbase(functions(IMAGE(interp, hyps)))))}"))
  let t951 = @simp.abbrev_tac(@term_syntax.parse_term("(w : (Num) -> A) == select((x : (Num) -> A) => true)"))
  let t947 = @term_syntax.parse_term("holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), select((x : (Num) -> A) => true))")
  let t950 = @tactics.disch_then(fn(x949 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x944 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s945 = @tactics.mp_tac(x944)
      fn(x946 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s945(x946)
      }
    })(((x948 : @kernel.Thm) => @bool.spec(t947, x948))(x949))
  })
  let t942 = @simp.asm_simp_tac(@list.List([@resolution.image_formsubst_clause()]))
  let t943 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()])), t942), @tactics.all_tac])
  let t941 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))
  let t938 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(psemresproof_refutation_complete()))
  let t940 = @tactics.disch_then(fn(x939 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x935 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s936 = @tactics.mp_tac(x935)
      fn(x937 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s936(x937)
      }
    })(t938(x939))
  })
  let t933 = @meson.meson_tac(@list.List([]))
  let t932 = @simp.asm_simp_tac(@list.List([@resolution.pholds_interp_image()]))
  let t931 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm(), @theorems.left_and_exists_thm(), @theorems.right_and_exists_thm(), @sets.in_image()]))
  let t930 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfies()]))
  let t929 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : (Form) -> Bool)"))
  let t928 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t927 = @tactics.first_x_assum(fn(x924 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x924
    let t926 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool)) → !a → !b")))
    @tactics.then_tac(@tactics.mp_tac(th), t926)
  })
  let t934 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol_prop.psatisfiable()])), t927), t928), t929), t930), t931), t932), t933), @tactics.all_tac])
  let t923 = @tactics.subgoal_then(@term_syntax.parse_term("!psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, {IMAGE(formsubst((v : (Num) -> Term)), (cl : (Form) -> Bool)) | IN(cl, (hyps : ((Form) -> Bool) -> Bool)) && (∀ x : Num, IN(v(x), herbase(functions(IMAGE(interp, hyps)))))})})"), fn(x920 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s921 = @tactics.mp_tac(x920)
    fn(x922 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s921(x922)
    }
  })
  let t918 = @meson.asm_meson_tac(@list.List([@resolution.qfree_interp()]))
  let t919 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_image()])), t918), @tactics.all_tac])
  let t917 = @simp.asm_rewrite_tac(@list.List([]))
  let t916 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool))"), @herbrand.herbrand_theorem()))
  let t1083 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t916), t917), @tactics.ants_tac), t919), @tactics.disch_tac), t923), t934), t940), t941), @tactics.ants_tac), t943), t950), t951), t952), t956), t965), t966), @tactics.conj_tac), t969), t972), t976), t981), t987), t988), t990), @tactics.ants_tac), t991), t992), t999), t1007), t1012), @tactics.ants_tac), t1013), t1040), t1045), t1052), t1059), t1060), @tactics.ants_tac), t1073), t1077), t1078), t1079), t1080), t1081), t1082)
  semresolution_complete_v1_c.set(@tactics.prove(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → clause(cl)) && !(∃ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(IMAGE(interp, hyps)), M) && !(Dom(M) == {}) && satisfies(M, IMAGE(interp, hyps))) → (∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), semresproof(M, hyps, {}))"), t1083))
}

///|
let semresolution_complete_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEMRESOLUTION_COMPLETE")

///|
/// `SEMRESOLUTION_COMPLETE`
pub fn semresolution_complete_v1() -> @kernel.Thm {
  semresolution_complete_v1_c.get()
}

///|
let semresproof2_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("semresproof2_RULES")

///|
/// `semresproof2_RULES`
pub fn semresproof2_rules() -> @kernel.Thm {
  semresproof2_rules_c.get()
}

///|
let semresproof2_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("semresproof2_INDUCT")

///|
/// `semresproof2_INDUCT`
pub fn semresproof2_induct() -> @kernel.Thm {
  semresproof2_induct_c.get()
}

///|
let semresproof2_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("semresproof2_CASES")

///|
/// `semresproof2_CASES`
pub fn semresproof2_cases() -> @kernel.Thm {
  semresproof2_cases_c.get()
}

///|
/// semresproof2_RULES, semresproof2_INDUCT, semresproof2_CASES
fn step_48() -> Unit raise {
  let (semresproof2_rules, semresproof2_induct, semresproof2_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → (semresproof2 : (((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), hyps, cl)) && (∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, ∀ cl2' : (Form) -> Bool, ∀ ps1 : (Form) -> Bool, ∀ ps2 : (Form) -> Bool, ∀ i : (Num) -> Term, semresproof2(M, hyps, cl1) && semresproof2(M, hyps, cl2) && (!(∀ v : (Num) -> A, valuation(M, v) → holds(M, v, interp(cl1))) || !(∀ v : (Num) -> A, valuation(M, v) → holds(M, v, interp(cl2)))) && IMAGE(formsubst(rename(cl2, FVS(cl1))), cl2) == cl2' && SUBSET(ps1, cl1) && SUBSET(ps2, cl2') && !(ps1 == {}) && !(ps2 == {}) && (∃ i : (Num) -> Term, Unifies(i, UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)}))) && mgu(UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)})) == i → semresproof2(M, hyps, IMAGE(formsubst(i), UNION(DIFF(cl1, ps1), DIFF(cl2', ps2)))))"))
  semresproof2_rules_c.set(semresproof2_rules)
  semresproof2_induct_c.set(semresproof2_induct)
  semresproof2_cases_c.set(semresproof2_cases)
}

///|
/// SEMRESPROOF2_CLAUSE
fn step_49() -> Unit raise {
  let t1084 = @sets.set_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("SUBSET(DIFF((s : (_) -> Bool), (t : (_) -> Bool)), s)"), t1084)
  let t1096 = @simp.asm_simp_tac(@list.List([@resolution.formsubst_literal()]))
  let t1095 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1094 = @simp.rewrite_tac(@list.List([@sets.in_image(), @sets.in_union(), @sets.in_diff()]))
  let t1093 = @fol.expand_tac("cl2'")
  let t1092 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.clause(), @sets.finite_image(), lemma, @sets.finite_subset()])), @tactics.all_tac])
  let t1091 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x1088 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1089 = @tactics.assume_tac(x1088)
    fn(x1090 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1089(x1090)
    }
  }))
  let t1087 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1086 = @simp.rewrite_tac(@list.List([@resolution.clause(), @sets.image_union(), @sets.finite_union()]))
  let t1085 = @simp.asm_rewrite_tac(@list.List([]))
  let t1097 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(semresproof2_induct())), t1085), t1086), t1087), t1091), @tactics.conj_tac), t1092), t1093), t1094), t1095), t1096)
  semresproof2_clause_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (hyps : ((Form) -> Bool) -> Bool)) → clause(c)) → (∀ c : (Form) -> Bool, semresproof2((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), hyps, c) → clause(c))"), t1097))
}

///|
let semresproof2_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEMRESPROOF2_CLAUSE")

///|
/// `SEMRESPROOF2_CLAUSE`
pub fn semresproof2_clause() -> @kernel.Thm {
  semresproof2_clause_c.get()
}

///|
/// QFREE_HOLDS_PHOLDS
fn step_50() -> Unit raise {
  let t1098 = @simp.simp_tac(@list.List([@fol.holds_v1(), @fol_prop.pholds_v1(), @prenex.qfree()]))
  let t1099 = @tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t1098)
  qfree_holds_pholds_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(p) → holds((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), (v : (Num) -> _), p) == pholds(holds(M, v), p)"), t1099))
}

///|
let qfree_holds_pholds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QFREE_HOLDS_PHOLDS")

///|
/// `QFREE_HOLDS_PHOLDS`
pub fn qfree_holds_pholds() -> @kernel.Thm {
  qfree_holds_pholds_c.get()
}

///|
/// LIFTING_FALSIFY
fn step_51() -> Unit raise {
  let t1106 = @simp.asm_rewrite_tac(@list.List([@fol.interpretation()]))
  let t1105 = @simp.asm_rewrite_tac(@list.List([]))
  let t1104 = @tactics.match_mp_tac(@fol.interpretation_termval())
  let t1103 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Num)"))
  let t1102 = @simp.rewrite_tac(@list.List([@fol.valuation(), @trivia.o_thm()]))
  let t1101 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1100 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(qfree_holds_pholds()), @prenex.qfree_formsubst(), @fol.holds_formsubst()])), t1100), t1101), t1102), t1103), t1104), t1105), t1106)
  lifting_falsify_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ w : _, qfree(p) && (∀ v : (Num) -> _, valuation(M, v) → holds(M, v, p)) && (∀ x : Num, ∀ f : Num, ∀ l : List[_], IN((f, LENGTH(l)), functions_term((i : (Num) -> Term)(x))) && ALL((a : _) => IN(a, Dom(M)), l) → IN(Fun(M, f, l), Dom(M))) → (∀ w : (Num) -> _, valuation(M, w) → pholds(holds(M, w), formsubst(i, p)))"), t1107))
}

///|
let lifting_falsify_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIFTING_FALSIFY")

///|
/// `LIFTING_FALSIFY`
pub fn lifting_falsify() -> @kernel.Thm {
  lifting_falsify_c.get()
}

///|
/// LIFTING_FALSITY_CLAUSE
fn step_52() -> Unit raise {
  let t1119 = @meson.asm_meson_tac(@list.List([@sets.in_image(), @resolution.clause(), @resolution.qfree_literal(), @resolution.pholds_formsubst()]))
  let t1118 = @simp.asm_simp_tac(@list.List([@resolution.pholds_interp(), @resolution.image_formsubst_clause(), @sets.finite_image(), clause_finite(), @resolution.pholds_formsubst(), @resolution.qfree_interp()]))
  let t1116 = @simp.asm_simp_tac(@list.List([@resolution.qfree_interp()]))
  let t1115 = @simp.asm_rewrite_tac(@list.List([]))
  let t1114 = @tactics.match_mp_tac(lifting_falsify())
  let t1112 = @term_syntax.parse_term("(w : (Num) -> A)")
  let t1113 = @tactics.spec_tac(@term_syntax.parse_term("(w : (Num) -> A)"), t1112)
  let t1117 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (w : (Num) -> A))")), t1113), t1114), t1115), t1116), @tactics.all_tac])
  let t1111 = @tactics.subgoal_then(@term_syntax.parse_term("pholds(holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (w : (Num) -> A)), formsubst((i : (Num) -> Term), interp((A : (Form) -> Bool))))"), fn(x1108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1109 = @tactics.mp_tac(x1108)
    fn(x1110 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1109(x1110)
    }
  })
  let t1120 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1111), t1117), t1118), t1119)
  lifting_falsity_clause_c.set(@tactics.prove(@term_syntax.parse_term("clause((A : (Form) -> Bool)) && (A' : (Form) -> Bool) == IMAGE(formsubst((i : (Num) -> Term)), A) && (∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → holds(M, v, interp(A))) && (∀ x : Num, ∀ f : Num, ∀ l : List[A], IN((f, LENGTH(l)), functions_term(i(x))) && ALL((a : A) => IN(a, Dom(M)), l) → IN(Fun(M, f, l), Dom(M))) → (∀ w : (Num) -> A, valuation(M, w) → pholds(holds(M, w), interp(A')))"), t1120))
}

///|
let lifting_falsity_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIFTING_FALSITY_CLAUSE")

///|
/// `LIFTING_FALSITY_CLAUSE`
pub fn lifting_falsity_clause() -> @kernel.Thm {
  lifting_falsity_clause_c.get()
}

///|
/// FUNCTIONS_FORM_INTERP
fn step_53() -> Unit raise {
  let t1128 = @meson.meson_tac(@list.List([]))
  let t1127 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.in_insert(), @sets.extension(), @sets.in_elim_thm(), @sets.in_unions(), @sets.in_union()]))
  let t1126 = @simp.asm_rewrite_tac(@list.List([]))
  let t1125 = @list.List([@simp.rewrite_tac(@list.List([@fol.functions(), @sets.not_in_empty(), @sets.extension(), @sets.in_elim_thm(), @sets.in_unions()])), @tactics.all_tac])
  let t1124 = @simp.rewrite_tac(@list.List([@lists.itlist(), @fol.and_def(), @fol.or_def(), @fol.not_def(), @fol.functions_form(), @sets.set_of_list()]))
  let t1123 = @tactics.subgoal_then(@term_syntax.parse_term("∀ l : List[Form], functions_form(ITLIST(op_bar_bar, l, False)) == functions(set_of_list(l))"), fn(x1121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1121
    @meson.meson_tac(@list.List([@sets.set_of_list_of_set(), th]))
  })
  let t1129 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.interp()])), t1123), @lists.list_induct_tac), t1124), t1125), t1126), t1127), t1128)
  functions_form_interp_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, FINITE(s) → functions_form(interp(s)) == functions(s)"), t1129))
}

///|
let functions_form_interp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_INTERP")

///|
/// `FUNCTIONS_FORM_INTERP`
pub fn functions_form_interp() -> @kernel.Thm {
  functions_form_interp_c.get()
}

///|
/// FUNCTIONS_IMAGE_INTERP
fn step_54() -> Unit raise {
  let t1143 = @meson.asm_meson_tac(@list.List([functions_form_interp()]))
  let t1142 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol.functions())]))
  let t1141 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2(), @equal.gsym(@theorems.conj_assoc())]))
  let t1140 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t1139 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t1138 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t1137 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool)) == (b && a && c)"))]))
  let t1136 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t1135 = @simp.once_rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t1134 = @simp.gen_rewrite_tac(fn(x1133 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1133
  }, @list.List([@pair.forall_pair_thm()]))
  let t1132 = @simp.rewrite_tac(@list.List([@fol.functions_form(), @fol.functions(), @sets.in_unions(), @sets.in_elim_thm(), @sets.in_image()]))
  let t1131 = @simp.gen_rewrite_tac(fn(x1130 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1130
  }, @list.List([@sets.extension()]))
  let t1144 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1131), t1132), t1134), t1135), t1136), t1137), t1138), t1139), t1140), t1141), t1142), t1143)
  functions_image_interp_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, s) → FINITE(c)) → functions(IMAGE(interp, s)) == UNIONS({functions((p : (Form) -> Bool)) | IN(p, s)})"), t1144))
}

///|
let functions_image_interp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_IMAGE_INTERP")

///|
/// `FUNCTIONS_IMAGE_INTERP`
pub fn functions_image_interp() -> @kernel.Thm {
  functions_image_interp_c.get()
}

///|
/// FUNCTIONS_RESOLVE
fn step_55() -> Unit raise {
  let t1145 = @meson.meson_tac(@list.List([]))
  let t1146 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @fol.functions(), @sets.in_union(), @resolution.resolve(), @sets.in_diff(), @sets.in_union(), @sets.in_unions(), @sets.in_elim_thm(), @sets.in_delete()])), t1145)
  functions_resolve_c.set(@tactics.prove(@term_syntax.parse_term("SUBSET(functions(resolve((p : Form), (cl1 : (Form) -> Bool), (cl2 : (Form) -> Bool))), UNION(functions(cl1), functions(cl2)))"), t1146))
}

///|
let functions_resolve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_RESOLVE")

///|
/// `FUNCTIONS_RESOLVE`
pub fn functions_resolve() -> @kernel.Thm {
  functions_resolve_c.get()
}

///|
/// PSEMRESPROOF_FUNCTIONS
fn step_56() -> Unit raise {
  let t1155 = @meson.asm_meson_tac(@list.List([@sets.subset(), @sets.in_union()]))
  let t1154 = @simp.rewrite_tac(@list.List([functions_resolve()]))
  let t1153 = @tactics.exists_tac(@term_syntax.parse_term("UNION(functions((cl1 : (Form) -> Bool)), functions((cl2 : (Form) -> Bool)))"))
  let t1152 = @tactics.match_mp_tac(@sets.subset_trans())
  let t1151 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1149 = @meson.meson_tac(@list.List([]))
  let t1148 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t1150 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([functions_image_interp(), psemresproof_clause(), clause_finite()])), t1148), t1149), @tactics.all_tac])
  let t1147 = @simp.asm_rewrite_tac(@list.List([]))
  let t1156 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(psemresproof_induct())), t1147), @tactics.conj_tac), t1150), t1151), t1152), t1153), t1154), t1155)
  psemresproof_functions_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (hyps : ((Form) -> Bool) -> Bool)) → clause(c)) → (∀ c : (Form) -> Bool, psemresproof((M : (Form) -> Bool), hyps, c) → SUBSET(functions(c), functions(IMAGE(interp, hyps))))"), t1156))
}

///|
let psemresproof_functions_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSEMRESPROOF_FUNCTIONS")

///|
/// `PSEMRESPROOF_FUNCTIONS`
pub fn psemresproof_functions() -> @kernel.Thm {
  psemresproof_functions_c.get()
}

///|
/// FUNCTIONS_TERM_NOCONSTANTS
fn step_57() -> Unit raise {
  let t1163 = @meson.meson_tac(@list.List([]))
  let t1162 = @simp.rewrite_tac(@list.List([@sets.in_union(), @sets.empty_union()]))
  let t1161 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t1160 = @simp.rewrite_tac(@list.List([@lists.all(), @lists.length(), @sets.in_insert(), @lists.map(), @fol.list_union()]))
  let t1158 = @meson.meson_tac(@list.List([]))
  let t1159 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_sing(), @sets.not_in_empty()])), t1158), @tactics.all_tac])
  let t1157 = @simp.rewrite_tac(@list.List([@fol.functions_term(), @sets.not_in_empty(), @fol.fvt()]))
  let t1164 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.term_induct()), t1157), @tactics.conj_tac), t1159), @tactics.gen_tac), @lists.list_induct_tac), t1160), t1161), t1162), t1163)
  functions_term_noconstants_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, !(∃ c : Num, IN((c, 0), functions_term(t))) → !(FVT(t) == {})"), t1164))
}

///|
let functions_term_noconstants_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_TERM_NOCONSTANTS")

///|
/// `FUNCTIONS_TERM_NOCONSTANTS`
pub fn functions_term_noconstants() -> @kernel.Thm {
  functions_term_noconstants_c.get()
}

///|
/// HERBASE
fn step_58() -> Unit raise {
  let t1268 = @meson.asm_meson_tac(@list.List([]))
  let t1267 = @simp.rewrite_tac(@list.List([@fol.in_list_union(), @lists.mem_map(), @sets.not_in_empty(), @equal.gsym(@lists.ex_mem())]))
  let t1266 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.not_in_empty(), @sets.in_sing()]))
  let t1265 = @list.List([@meson.asm_meson_tac(@list.List([functions_term_noconstants()])), @tactics.all_tac])
  let t1264 = @tactics.subgoal_then(@term_syntax.parse_term("!(FVT((t : Term)) == {})"), fn(x1261 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1262 = @tactics.mp_tac(x1261)
    fn(x1263 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1262(x1263)
    }
  })
  let t1259 = @meson.asm_meson_tac(@list.List([]))
  let t1260 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @fol.in_list_union(), @lists.mem_map(), @sets.not_in_empty(), @equal.gsym(@lists.ex_mem())])), t1259), @tactics.all_tac])
  let t1258 = @simp.rewrite_tac(@list.List([@fol.fvt()]))
  let t1257 = @tactics.undisch_tac(@term_syntax.parse_term("FVT(Fn((f : Num), (tms : List[Term]))) == (if (∃ c : Num, IN((c, 0), (fns : ((Num, Num)) -> Bool))) { {} } else { {0} })"))
  let t1256 = @list.List([@meson.asm_meson_tac(@list.List([@sets.subset(), @sets.in_()])), @tactics.all_tac])
  let t1255 = @simp.asm_rewrite_tac(@list.List([]))
  let t1252 = @simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (a && b → c)"))]))
  let t1254 = @tactics.first_assum(fn(x1253 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1252(x1253))
  })
  let t1251 = @simp.gen_rewrite_tac(fn(x1250 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1250
  }, @list.List([@equal.gsym(@sets.in_())]))
  let t1249 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1248 = @simp.rewrite_tac(@list.List([]))
  let t1244 = @term_syntax.parse_term("functions_term((t : Term))")
  let t1247 = @tactics.disch_then(fn(x1246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1242 = @tactics.mp_tac(x1241)
      fn(x1243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1242(x1243)
      }
    })(((x1245 : @kernel.Thm) => @bool.spec(t1244, x1245))(x1246))
  })
  let t1240 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))
  let t1239 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t1238 = @simp.simp_tac(@list.List([]))
  let t1237 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (c → a && b → d)"))]))
  let t1236 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Term)"))
  let t1235 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t1234 = @simp.gen_rewrite_tac(fn(x1231 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1232 = @equal.land_conv(x1231)
    fn(x1233 : @kernel.Term) -> @kernel.Thm raise {
      s1232(x1233)
    }
  }, @list.List([@theorems.swap_forall_thm()]))
  let t1230 = @simp.gen_rewrite_tac(fn(x1229 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1223 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1224 = @equal.land_conv(x1223)
      fn(x1225 : @kernel.Term) -> @kernel.Thm raise {
        s1224(x1225)
      }
    })((fn(x1226 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1227 = @equal.binder_conv(x1226)
      fn(x1228 : @kernel.Term) -> @kernel.Thm raise {
        s1227(x1228)
      }
    })(x1229))
  }, @list.List([@theorems.swap_forall_thm()]))
  let t1222 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm(), @theorems.right_and_exists_thm()]))
  let t1220 = @equal.gsym(@lists.ex_mem())
  let t1221 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.all_mem()), t1220, @lists.mem_map()]))
  let t1219 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t1218 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (a' : Bool)) && ((b : Bool) → (b' : Bool)) → a && b → a' && b'")))
  let t1217 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))")), @theorems.forall_and_thm()]))
  let t1216 = @simp.rewrite_tac(@list.List([@sets.subset(), @fol.functions_term(), @sets.in_insert(), @fol.in_list_union()]))
  let t1215 = @tactics.undisch_tac(@term_syntax.parse_term("SUBSET(functions_term(Fn((f : Num), (tms : List[Term]))), (fns : ((Num, Num)) -> Bool))"))
  let t1214 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(@herbrand.herbase_rules())))
  let t1213 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t1212 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1211 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.all_mem())]))
  let t1209 = @term_syntax.parse_term("(tms : List[Term])")
  let t1210 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t1209]))
  let t1207 = @meson.asm_meson_tac(@list.List([@sets.in_(), @herbrand.herbase_rules()]))
  let t1206 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_sing(), @sets.not_in_empty()]))
  let t1208 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.functions_term(), @sets.empty_subset(), @fol.fvt()])), @class.cond_cases_tac), t1206), t1207), @tactics.all_tac])
  let t1205 = @tactics.match_mp_tac(@fol.term_induct())
  let t1203 = @meson.asm_meson_tac(@list.List([@lists.length()]))
  let t1202 = @tactics.subgoal_then(@term_syntax.parse_term("!((tms : List[Term]) == NIL)"), fn(x1200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1200
    @meson.asm_meson_tac(@list.List([th, @lists.list_cases(), @lists.mem(), @lists.length_eq_nil()]))
  })
  let t1199 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t1198 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t1197 = @simp.asm_simp_tac(@list.List([]))
  let t1196 = @simp.gen_rewrite_tac(fn(x1195 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1189 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1190 = @equal.land_conv(x1189)
      fn(x1191 : @kernel.Term) -> @kernel.Thm raise {
        s1190(x1191)
      }
    })((fn(x1192 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1193 = @equal.once_depth_conv(x1192)
      fn(x1194 : @kernel.Term) -> @kernel.Thm raise {
        s1193(x1194)
      }
    })(x1195))
  }, @list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(b → !a)"))]))
  let t1188 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t1187 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t1186 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == (c && a && b)"))]))
  let t1185 = @simp.rewrite_tac(@list.List([@theorems.right_and_exists_thm(), @equal.gsym(@theorems.conj_assoc())]))
  let t1184 = @simp.rewrite_tac(@list.List([@fol.in_list_union(), @equal.gsym(@lists.ex_mem()), @lists.mem_map()]))
  let t1183 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t1182 = @simp.gen_rewrite_tac(fn(x1181 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1181
  }, @list.List([@sets.extension()]))
  let t1179 = @meson.asm_meson_tac(@list.List([@sets.subset()]))
  let t1180 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_insert(), @fol.in_list_union(), @equal.gsym(@lists.ex_mem()), @lists.mem_map()])), t1179), @tactics.all_tac])
  let t1177 = @term_syntax.parse_term("(tms : List[Term])")
  let t1178 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t1177]))
  let t1176 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.all_mem())]))
  let t1175 = @simp.simp_tac(@list.List([@fol.fvt(), @fol.functions_term(), @sets.empty_subset()]))
  let t1174 = @tactics.match_mp_tac(@herbrand.herbase_induct())
  let t1204 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1173 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1167 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1168 = @equal.binder_conv(x1167)
      fn(x1169 : @kernel.Term) -> @kernel.Thm raise {
        s1168(x1169)
      }
    })((fn(x1170 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1171 = @equal.land_conv(x1170)
      fn(x1172 : @kernel.Term) -> @kernel.Thm raise {
        s1171(x1172)
      }
    })(x1173))
  }, @list.List([@sets.in_()])), t1174), t1175), t1176), t1178), @tactics.strip_tac), @tactics.conj_tac), t1180), t1182), t1183), t1184), t1185), t1186), t1187), t1188), t1196), t1197), t1198), @class.cond_cases_tac), t1199), t1202), t1203), @tactics.all_tac])
  let t1165 = @term_syntax.parse_term("(t : Term)")
  let t1166 = @tactics.spec_tac(@term_syntax.parse_term("(t : Term)"), t1165)
  let t1269 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t1166), t1204), t1205), @tactics.conj_tac), t1208), t1210), t1211), t1212), t1213), t1214), t1215), t1216), t1217), t1218), @tactics.conj_tac), t1219), t1221), t1222), t1230), t1234), t1235), t1236), t1237), t1238), t1239), t1240), t1247), t1248), t1249), t1251), t1254), t1255), @tactics.conj_tac), t1256), t1257), t1258), @class.cond_cases_tac), t1260), t1264), t1265), t1266), t1267), t1268)
  herbase_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, IN(t, herbase((fns : ((Num, Num)) -> Bool))) == (SUBSET(functions_term(t), fns) && FVT(t) == (if (∃ c : Num, IN((c, 0), fns)) { {} } else { {0} }))"), t1269))
}

///|
let herbase_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HERBASE")

///|
/// `HERBASE`
pub fn herbase() -> @kernel.Thm {
  herbase_c.get()
}

///|
/// HERBASE_LEMMA
fn step_59() -> Unit raise {
  let t1320 = @meson.asm_meson_tac(@list.List([@sets.subset()]))
  let t1319 = @simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm()]))
  let t1318 = @simp.rewrite_tac(@list.List([@fol.formsubst_functions_form(), @sets.subset()]))
  let t1317 = @simp.asm_rewrite_tac(@list.List([]))
  let t1315 = @meson.asm_meson_tac(@list.List([]))
  let t1314 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_union(), @sets.in_elim_thm()]))
  let t1316 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.formsubst_functions_form()])), t1314), t1315), @tactics.all_tac])
  let t1313 = @tactics.exists_tac(@term_syntax.parse_term("functions_form(formsubst((j : (Num) -> Term), (p : Form)))"))
  let t1312 = @tactics.match_mp_tac(@sets.subset_trans())
  let t1311 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(functions_term((j : (Num) -> Term)((x : Num))), (fns : ((Num, Num)) -> Bool))"), fn(x1309 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x1309
    @meson.asm_meson_tac(@list.List([th_2, @sets.subset()]))
  })
  let t1308 = @tactics.match_mp_tac(functions_term_noconstants())
  let t1306 = @meson.meson_tac(@list.List([]))
  let t1307 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.not_in_empty(), @sets.in_sing()])), t1306)])
  let t1305 = @tactics.subgoal_then(@term_syntax.parse_term("!(FVT((j : (Num) -> Term)((x : Num))) == {})"), fn(x1302 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1303 = @tactics.mp_tac(x1302)
    fn(x1304 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1303(x1304)
    }
  })
  let t1301 = @simp.asm_rewrite_tac(@list.List([]))
  let t1300 = @tactics.undisch_tac(@term_syntax.parse_term("!(FVT((j : (Num) -> Term)((x : Num))) == (if (∃ c : Num, IN((c, 0), (fns : ((Num, Num)) -> Bool))) { {} } else { {0} }))"))
  let t1298 = @meson.meson_tac(@list.List([]))
  let t1297 = @simp.asm_rewrite_tac(@list.List([@sets.extension(), @sets.in_sing(), @sets.not_in_empty()]))
  let t1299 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!(FVT((j : (Num) -> Term)((x : Num))) == (if (∃ c : Num, IN((c, 0), (fns : ((Num, Num)) -> Bool))) { {} } else { {0} }))")), t1297), t1298), @tactics.all_tac])
  let t1296 = @simp.asm_rewrite_tac(@list.List([]))
  let t1295 = @simp.asm_rewrite_tac(@list.List([]))
  let t1293 = @meson.asm_meson_tac(@list.List([]))
  let t1292 = @simp.rewrite_tac(@list.List([@sets.extension(), @class.not_forall_thm(), @sets.in_elim_thm(), @fol.formsubst_fv()]))
  let t1291 = @tactics.subgoal_then(@term_syntax.parse_term("!(FV(formsubst((j : (Num) -> Term), (p : Form))) == FV(formsubst((i : (Num) -> Term), (q : Form))))"), fn(x1289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1289
    @meson.asm_meson_tac(@list.List([th_1]))
  })
  let t1294 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(y : Num)"))(@tactics.strip_assume_tac)), t1291), t1292), t1293)])
  let t1288 = @tactics.subgoal_then(@term_syntax.parse_term("∃ y : Num, IN(y, FVT((j : (Num) -> Term)((x : Num)))) && (∀ z : Num, !IN(y, FVT((i : (Num) -> Term)(z))))"), fn(x1285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1286 = @tactics.mp_tac(x1285)
    fn(x1287 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1286(x1287)
    }
  })
  let t1283 = @meson.asm_meson_tac(@list.List([]))
  let t1282 = @simp.asm_rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm()]))
  let t1281 = @tactics.x_gen_tac(@term_syntax.parse_term("(fn_ : (Num, Num))"))
  let t1280 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t1279 = @simp.rewrite_tac(@list.List([@class.not_forall_thm(), @class.not_imp()]))
  let t1278 = @simp.rewrite_tac(@list.List([@sets.subset()]))
  let t1277 = @tactics.undisch_tac(@term_syntax.parse_term("!SUBSET(functions_term((j : (Num) -> Term)((x : Num))), (fns : ((Num, Num)) -> Bool))"))
  let t1275 = @meson.asm_meson_tac(@list.List([@sets.subset()]))
  let t1276 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_union(), @sets.in_elim_thm()])), t1275), @tactics.all_tac])
  let t1274 = @simp.rewrite_tac(@list.List([@fol.formsubst_functions_form()]))
  let t1284 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET(functions_form(formsubst((i : (Num) -> Term), (q : Form))), (fns : ((Num, Num)) -> Bool)) && !SUBSET(functions_form(formsubst((j : (Num) -> Term), (p : Form))), fns)"), fn(x1272 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1272
    @meson.asm_meson_tac(@list.List([th]))
  }), t1274), @tactics.conj_tac), t1276), t1277), t1278), t1279), t1280), t1281), @tactics.strip_tac), t1282), t1283), @tactics.all_tac])
  let t1271 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1270 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t1321 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([herbase()])), t1270), t1271), t1284), t1288), t1294), t1295), @class.cond_cases_tac), t1296), t1299), t1300), t1301), t1305), t1307), t1308), t1311), t1312), t1313), @tactics.conj_tac), t1316), t1317), t1318), t1319), t1320)
  herbase_lemma_c.set(@tactics.prove(@term_syntax.parse_term("SUBSET(functions_form((q : Form)), (fns : ((Num, Num)) -> Bool)) && (∀ v : Num, IN((i : (Num) -> Term)(v), herbase(fns))) && !IN((j : (Num) -> Term)((x : Num)), herbase(fns)) && IN(x, FV((p : Form))) → !(formsubst(j, p) == formsubst(i, q))"), t1321))
}

///|
let herbase_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HERBASE_LEMMA")

///|
/// `HERBASE_LEMMA`
pub fn herbase_lemma() -> @kernel.Thm {
  herbase_lemma_c.get()
}

///|
/// SEMRESOLUTION_COMPLETE
fn step_60() -> Unit raise {
  let t1755 = @meson.asm_meson_tac(@list.List([@herbrand.herbase_functions(), @sets.subset()]))
  let t1753 = @meson.asm_meson_tac(@list.List([]))
  let t1752 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_elim_thm()]))
  let t1750 = @simp.asm_rewrite_tac(@list.List([]))
  let t1751 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(c : (Form) -> Bool)")), t1750), @tactics.all_tac])
  let t1749 = @tactics.exists_tac(@term_syntax.parse_term("UNIONS({functions_form((f : Form)) | IN(f, (c : (Form) -> Bool))})"))
  let t1748 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @fol.functions(), @sets.in_elim_thm()]))
  let t1754 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([functions_image_interp(), clause_finite()])), t1748), t1749), @tactics.conj_tac), t1751), t1752), t1753), @tactics.all_tac])
  let t1747 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x1741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1742 = @tactics.assume_tac(x1741)
    fn(x1743 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1742(x1743)
    }
  }, fn(x1744 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1745 = @tactics.mp_tac(x1744)
    fn(x1746 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1745(x1746)
    }
  }))
  let t1740 = @simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm()]))
  let t1739 = @simp.rewrite_tac(@list.List([@fol.formsubst_functions_form()]))
  let t1738 = @tactics.undisch_tac(@term_syntax.parse_term("IN((fn_ : (Num, Num)), functions_form(formsubst((vv : (Num) -> Term), (s : Form))))"))
  let t1736 = @tactics.conjuncts_then2(fn(x1730 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1731 = @tactics.subst_all_tac(x1730)
    fn(x1732 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1731(x1732)
    }
  }, fn(x1733 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1734 = @tactics.assume_tac(x1733)
    fn(x1735 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1734(x1735)
    }
  })
  let t1737 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : Form)"))(t1736))
  let t1729 = @tactics.disch_then(@tactics.choose_then(@tactics.conjuncts_then2(fn(x1723 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1724 = @tactics.mp_tac(x1723)
    fn(x1725 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1724(x1725)
    }
  }, fn(x1726 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1727 = @tactics.subst_all_tac(x1726)
    fn(x1728 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1727(x1728)
    }
  })))
  let t1722 = @tactics.disch_then(@tactics.choose_then(@tactics.conjuncts_then2(fn(x1716 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1717 = @tactics.mp_tac(x1716)
    fn(x1718 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1717(x1718)
    }
  }, fn(x1719 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1720 = @tactics.assume_tac(x1719)
    fn(x1721 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1720(x1721)
    }
  })))
  let t1715 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_elim_thm(), @sets.in_image()]))
  let t1714 = @simp.gen_rewrite_tac(fn(x1713 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1707 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1708 = @equal.land_conv(x1707)
      fn(x1709 : @kernel.Term) -> @kernel.Thm raise {
        s1708(x1709)
      }
    })((fn(x1710 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1711 = @equal.once_depth_conv(x1710)
      fn(x1712 : @kernel.Term) -> @kernel.Thm raise {
        s1711(x1712)
      }
    })(x1713))
  }, @list.List([@fol.functions()]))
  let t1706 = @tactics.undisch_tac(@term_syntax.parse_term("IN((fn_ : (Num, Num)), functions(IMAGE(formsubst((vv : (Num) -> Term)), (c : (Form) -> Bool))))"))
  let t1705 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x1702 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1703 = @tactics.subst_all_tac(x1702)
    fn(x1704 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1703(x1704)
    }
  }))
  let t1701 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : (Form) -> Bool)"))(fn(x1698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1699 = @tactics.mp_tac(x1698)
    fn(x1700 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1699(x1700)
    }
  }))
  let t1697 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(vv : (Num) -> Term)"))(fn(x1694 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1695 = @tactics.mp_tac(x1694)
    fn(x1696 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1695(x1696)
    }
  }))
  let t1693 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_image()]))
  let t1692 = @fol.expand_tac("ghyps")
  let t1690 = @tactics.conjuncts_then2(fn(x1684 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1685 = @tactics.mp_tac(x1684)
    fn(x1686 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1685(x1686)
    }
  }, fn(x1687 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1688 = @tactics.subst_all_tac(x1687)
    fn(x1689 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1688(x1689)
    }
  })
  let t1691 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(cl : (Form) -> Bool)"))(t1690))
  let t1683 = @tactics.disch_then(@tactics.choose_then(@tactics.conjuncts_then2(fn(x1677 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1678 = @tactics.mp_tac(x1677)
    fn(x1679 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1678(x1679)
    }
  }, fn(x1680 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1681 = @tactics.assume_tac(x1680)
    fn(x1682 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1681(x1682)
    }
  })))
  let t1676 = @tactics.x_gen_tac(@term_syntax.parse_term("(fn_ : (Num, Num))"))
  let t1675 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t1673 = @simp.asm_simp_tac(@list.List([@sets.finite_image(), clause_finite()]))
  let t1672 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1671 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1670 = @fol.expand_tac("ghyps")
  let t1669 = @simp.asm_simp_tac(@list.List([clause_finite()]))
  let t1674 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(functions_image_interp()), t1669), t1670), t1671), t1672), t1673), @tactics.all_tac])
  let t1668 = @tactics.subgoal_then(@term_syntax.parse_term("functions(IMAGE(interp, (ghyps : ((Form) -> Bool) -> Bool))) == UNIONS({functions((p : (Form) -> Bool)) | IN(p, ghyps)})"), fn(x1665 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1666 = @tactics.subst1_tac(x1665)
    fn(x1667 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1666(x1667)
    }
  })
  let t1664 = @simp.asm_rewrite_tac(@list.List([]))
  let t1663 = @tactics.exists_tac(@term_syntax.parse_term("functions(IMAGE(interp, (ghyps : ((Form) -> Bool) -> Bool)))"))
  let t1662 = @tactics.match_mp_tac(@sets.subset_trans())
  let t1660 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_union()]))
  let t1659 = @simp.rewrite_tac(@list.List([@fol.formsubst_functions_form()]))
  let t1661 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1659), t1660), @tactics.all_tac])
  let t1658 = @tactics.exists_tac(@term_syntax.parse_term("functions_form(formsubst((i : (Num) -> Term), (q : Form)))"))
  let t1657 = @tactics.match_mp_tac(@sets.subset_trans())
  let t1656 = @simp.asm_rewrite_tac(@list.List([]))
  let t1654 = @term_syntax.parse_term("(r : Form)")
  let t1655 = @tactics.map_every(fn(x1651 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1652 = @tactics.exists_tac(x1651)
    fn(x1653 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1652(x1653)
    }
  }, @list.List([@term_syntax.parse_term("(ii : (Num) -> Term)"), t1654]))
  let t1650 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Form)"))(@tactics.strip_assume_tac))
  let t1649 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1643 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1644 = @tactics.mp_tac(x1643)
    fn(x1645 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1644(x1645)
    }
  }, @tactics.x_choose_then(@term_syntax.parse_term("(ii : (Num) -> Term)"))(fn(x1646 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1647 = @tactics.mp_tac(x1646)
    fn(x1648 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1647(x1648)
    }
  })))
  let t1642 = @simp.asm_rewrite_tac(@list.List([]))
  let t1641 = @tactics.disch_then(fn(x1639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_3 = x1639
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th_3))
  })
  let t1638 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t1637 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t1635 = @meson.asm_meson_tac(@list.List([@resolution.image_formsubst_clause()]))
  let t1634 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1633 = @fol.expand_tac("ghyps")
  let t1632 = @tactics.match_mp_tac(psemresproof_functions())
  let t1630 = @term_syntax.parse_term("(cl : (Form) -> Bool)")
  let t1631 = @tactics.spec_tac(@term_syntax.parse_term("resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool))"), t1630)
  let t1628 = @simp.asm_rewrite_tac(@list.List([]))
  let t1629 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(psemresproof_rules()))), t1628), @tactics.all_tac])
  let t1627 = @tactics.subgoal_then(@term_syntax.parse_term("psemresproof(holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (w : (Num) -> A)), (ghyps : ((Form) -> Bool) -> Bool), resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool)))"), fn(x1624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1625 = @tactics.mp_tac(x1624)
    fn(x1626 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1625(x1626)
    }
  })
  let t1622 = @meson.asm_meson_tac(@list.List([]))
  let t1623 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.functions(), @sets.subset(), @sets.in_unions(), @sets.in_elim_thm()])), t1622), @tactics.all_tac])
  let t1621 = @tactics.exists_tac(@term_syntax.parse_term("functions(resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool)))"))
  let t1620 = @tactics.match_mp_tac(@sets.subset_trans())
  let t1618 = @meson.asm_meson_tac(@list.List([@sets.in_image()]))
  let t1617 = @tactics.map_every(@fol.expand_tac, @list.List(["A'", "B'"]))
  let t1616 = @simp.rewrite_tac(@list.List([@resolution.resolve(), @sets.in_union(), @sets.in_delete()]))
  let t1619 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("IN(formsubst((i : (Num) -> Term), (q : Form)), resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool)))")), t1616), t1617), t1618)])
  let t1615 = @list.List([@meson.asm_meson_tac(@list.List([@sets.extension(), @sets.in_image()])), @tactics.all_tac])
  let t1614 = @tactics.subgoal_then(@term_syntax.parse_term("IN(formsubst((i : (Num) -> Term), (q : Form)), resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool)))"), fn(x1611 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1612 = @tactics.assume_tac(x1611)
    fn(x1613 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1612(x1613)
    }
  })
  let t1636 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)")), @tactics.disch_tac), t1614), t1615), @tactics.conj_tac), t1619), t1620), t1621), @tactics.conj_tac), t1623), t1627), t1629), t1631), t1632), t1633), t1634), t1635), @tactics.all_tac])
  let t1610 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, IN(p, (D : (Form) -> Bool)) → SUBSET(functions_form(formsubst((i : (Num) -> Term), p)), functions(IMAGE(interp, (ghyps : ((Form) -> Bool) -> Bool)))) && (∃ v : (Num) -> Term, ∃ q : Form, (∀ x : Num, IN(v(x), herbase(functions(IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool)))))) && formsubst(i, p) == formsubst(v, q))"), fn(x1607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1608 = @tactics.mp_tac(x1607)
    fn(x1609 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1608(x1609)
    }
  })
  let t1606 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, IN(p, (D : (Form) -> Bool)) → (∃ v : (Num) -> Term, ∃ q : Form, (∀ x : Num, IN(v(x), herbase(functions(IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool)))))) && SUBSET(functions_form(q), functions(IMAGE(interp, hyps))) && formsubst((i : (Num) -> Term), p) == formsubst(v, q))"), fn(x1604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x1604
    @meson.asm_meson_tac(@list.List([th_2, herbase_lemma()]))
  })
  let t1602 = @meson.asm_meson_tac(@list.List([]))
  let t1601 = @simp.asm_simp_tac(@list.List([]))
  let t1600 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1599 = @simp.simp_tac(@list.List([]))
  let t1603 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("i'"), t1599), t1600), @class.cond_cases_tac), t1601), t1602)])
  let t1598 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, ∀ x : Num, IN(p, (D : (Form) -> Bool)) && IN(x, FV(p)) → IN((i : (Num) -> Term)(x), herbase(functions(IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool)))))"), fn(x1595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1596 = @tactics.mp_tac(x1595)
    fn(x1597 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1596(x1597)
    }
  })
  let t1593 = @meson.meson_tac(@list.List([@fol.formsubst_valuation()]))
  let t1592 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image()]))
  let t1594 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1592), t1593)])
  let t1591 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, ∀ x : Num, IN(p, (D : (Form) -> Bool)) && IN(x, FV(p)) → (i' : (Num) -> Term)(x) == (i : (Num) -> Term)(x)"), fn(x1588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1589 = @tactics.mp_tac(x1588)
    fn(x1590 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1589(x1590)
    }
  })
  let t1586 = @simp.rewrite_tac(@list.List([@herbrand.herbase_nonempty()]))
  let t1585 = @tactics.conv_tac(@class.select_conv)
  let t1584 = @simp.asm_rewrite_tac(@list.List([]))
  let t1583 = @simp.rewrite_tac(@list.List([]))
  let t1587 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @fol.expand_tac("i'")), t1583), @class.cond_cases_tac), t1584), t1585), t1586), @tactics.all_tac])
  let t1582 = @tactics.exists_tac(@term_syntax.parse_term("(i' : (Num) -> Term)"))
  let t1581 = @simp.abbrev_tac(@term_syntax.parse_term("(i' : (Num) -> Term) == ((x : Num) => if IN((i : (Num) -> Term)(x), herbase(functions(IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool))))) { i(x) } else { select((x : Term) => IN(x, herbase(functions(IMAGE(interp, hyps))))) })"))
  let t1580 = @simp.abbrev_tac(@term_syntax.parse_term("(D : (Form) -> Bool) == IMAGE(formsubst(mgu(UNION((A1 : (Form) -> Bool), {op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))}))), UNION(DIFF((A : (Form) -> Bool), A1), DIFF((C : (Form) -> Bool), B1)))"))
  let t1577 = @term_syntax.parse_term("(i : (Num) -> Term)")
  let t1579 = @tactics.disch_then((x1578 : @kernel.Thm) => @tactics.x_choose_tac(t1577, x1578))
  let t1576 = @simp.rewrite_tac(@list.List([@resolution.instance_of()]))
  let t1575 = @tactics.undisch_tac(@term_syntax.parse_term("instance_of(resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool)), IMAGE(formsubst(mgu(UNION((A1 : (Form) -> Bool), {op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))}))), UNION(DIFF((A : (Form) -> Bool), A1), DIFF((C : (Form) -> Bool), B1))))"))
  let t1573 = @simp.asm_rewrite_tac(@list.List([]))
  let t1572 = @tactics.match_mp_tac(@herbrand.herbase_functions())
  let t1571 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.subset())]))
  let t1569 = @term_syntax.parse_term("(fn_ : (Num, Num))")
  let t1570 = @tactics.spec_tac(@term_syntax.parse_term("((f : Num), LENGTH((l : List[A])))"), t1569)
  let t1567 = @tactics.undisch_tac(@term_syntax.parse_term("IN(((f : Num), LENGTH((l : List[A]))), functions_term((k1 : (Num) -> Term)((x : Num))))"))
  let t1568 = @list.List([@tactics.undisch_tac(@term_syntax.parse_term("IN(((f : Num), LENGTH((l : List[A]))), functions_term((k2 : (Num) -> Term)((x : Num))))")), t1567])
  let t1565 = @simp.asm_rewrite_tac(@list.List([]))
  let t1562 = @simp.rewrite_rule(@list.List([@fol.language()]))
  let t1560 = @simp.gen_rewrite_rule(fn(x1559 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1559
  }, @list.List([@fol.interpretation()]))
  let t1564 = @tactics.first_assum(fn(x1563 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1561 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.match_mp_tac(t1560(x1561))
    })(t1562(x1563))
  })
  let t1558 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1557 = @list.List([@meson.asm_meson_tac(@list.List([semresproof2_clause()])), @tactics.all_tac])
  let t1566 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t1557), t1558), t1564), t1565)
  let t1554 = @term_syntax.parse_term("(k1 : (Num) -> Term)")
  let t1555 = @tactics.map_every(fn(x1551 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1552 = @tactics.exists_tac(x1551)
    fn(x1553 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1552(x1553)
    }
  }, @list.List([@term_syntax.parse_term("(B : (Form) -> Bool)"), t1554]))
  let t1550 = @term_syntax.parse_term("(k2 : (Num) -> Term)")
  let t1556 = @list.List([@tactics.map_every(fn(x1547 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1548 = @tactics.exists_tac(x1547)
    fn(x1549 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1548(x1549)
    }
  }, @list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t1550])), t1555])
  let t1546 = @tactics.match_mp_tac(@bool.gen_all(lifting_falsity_clause()))
  let t1544 = @term_syntax.parse_term("(w : (Num) -> A)")
  let t1545 = @tactics.spec_tac(@term_syntax.parse_term("(w : (Num) -> A)"), t1544)
  let t1543 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((d : Bool) → (a : Bool) → (b : Bool)) && ((e : Bool) → a → (c : Bool)) → a → !b || !c → !d || !e")))
  let t1542 = @tactics.undisch_tac(@term_syntax.parse_term("valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (w : (Num) -> A))"))
  let t1541 = @tactics.map_every(@fol.expand_tac, @list.List(["A'", "B'"]))
  let t1540 = @tactics.first_assum(fn(x1539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1537 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1532 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1533 = @tactics.undisch_tac(x1532)
        fn(x1534 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1533(x1534)
        }
      })(((x1536 : @kernel.Term) => @lib.check(fn(x1535 : @kernel.Term) -> Bool {
        @basics.is_disj(x1535)
      }, x1536))(x1537))
    })((fn(x1538 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x1538)
    })(x1539))
  })
  let t1531 = @simp.asm_rewrite_tac(@list.List([]))
  let t1530 = @tactics.exists_tac(@term_syntax.parse_term("(B : (Form) -> Bool)"))
  let t1574 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(semresproof2_rules()))), t1530), t1531), t1540), t1541), t1542), t1543), @tactics.conj_tac), @tactics.disch_tac), t1545), t1546), t1556), t1566), t1568), t1570), t1571), t1572), t1573), @tactics.all_tac])
  let t1529 = @simp.asm_rewrite_tac(@list.List([]))
  let t1528 = @tactics.disch_then(fn(x1525 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1525
    let t1527 = @tactics.exists_tac(@kernel.rand(@kernel.concl(th_1)))
    @tactics.then_tac(@tactics.assume_tac(th_1), t1527)
  })
  let t1520 = @meson.asm_meson_tac(@list.List([semresproof2_clause(), @resolution.clause(), @resolution.qfree_literal(), @sets.subset(), @resolution.image_formsubst_clause(), @resolution.qfree_negate()]))
  let t1521 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm()])), t1520)
  let t1519 = @meson.asm_meson_tac(@list.List([semresproof2_clause(), @resolution.clause(), @sets.finite_subset(), @sets.finite_image()]))
  let t1517 = @meson.meson_tac(@list.List([]))
  let t1518 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_elim_thm()])), t1517), @tactics.all_tac])
  let t1522 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))} == IMAGE(op_tilde_tilde, B1)"), fn(x1514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1515 = @tactics.subst1_tac(x1514)
    fn(x1516 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1515(x1516)
    }
  }), t1518), t1519)
  let t1523 = @list.List([@meson.asm_meson_tac(@list.List([semresproof2_clause(), @resolution.clause(), @sets.finite_subset()])), t1522, t1521])
  let t1513 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1512 = @simp.asm_rewrite_tac(@list.List([@sets.finite_union()]))
  let t1524 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@unif.ismgu_mgu()), t1512), t1513), t1523), @tactics.all_tac])
  let t1511 = @simp.asm_rewrite_tac(@list.List([]))
  let t1507 = @term_syntax.parse_term("mgu(UNION((A1 : (Form) -> Bool), {op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))}))")
  let t1510 = @tactics.disch_then(fn(x1509 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1504 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1505 = @tactics.mp_tac(x1504)
      fn(x1506 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1505(x1506)
      }
    })(((x1508 : @kernel.Thm) => @bool.spec(t1507, x1508))(x1509))
  })
  let t1503 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x1497 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1498 = @tactics.assume_tac(x1497)
    fn(x1499 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1498(x1499)
    }
  }, fn(x1500 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1501 = @tactics.mp_tac(x1500)
    fn(x1502 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1501(x1502)
    }
  })))
  let t1495 = @tactics.x_choose_then(@term_syntax.parse_term("(B1 : (Form) -> Bool)"))(fn(x1492 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1493 = @tactics.mp_tac(x1492)
    fn(x1494 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1493(x1494)
    }
  })
  let t1496 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(A1 : (Form) -> Bool)"))(t1495))
  let t1486 = @meson.asm_meson_tac(@list.List([semresproof2_clause(), @resolution.clause(), @resolution.qfree_literal()]))
  let t1485 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @trivia.o_thm()]))
  let t1484 = @simp.rewrite_tac(@list.List([@equal.gsym(@unif.formsubst_termsubst_lemma())]))
  let t1480 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm()]))
  let t1479 = @tactics.match_mp_tac(@lists.map_eq())
  let t1478 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1481 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@fol.termsubst(), @fol.term_inj(), @trivia.o_thm(), @equal.gsym(@lists.map_o())])), t1478), t1479), t1480)
  let t1482 = @list.List([@simp.asm_rewrite_tac(@list.List([@fol.termsubst(), @equal.gsym(@fol.termsubst_termsubst()), @trivia.o_thm()])), t1481])
  let t1477 = @tactics.match_mp_tac(@fol.term_induct())
  let t1483 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), t1477), @tactics.conj_tac), t1482), @tactics.all_tac])
  let t1476 = @tactics.subgoal_then(@term_syntax.parse_term("termsubst((k : (Num) -> Term)) == o(termsubst(o(termsubst(k), (j : (Num) -> Term))), termsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))))"), fn(x1473 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1474 = @tactics.mp_tac(x1473)
    fn(x1475 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1474(x1475)
    }
  })
  let t1472 = @tactics.exists_tac(@term_syntax.parse_term("o(termsubst((k : (Num) -> Term)), (j : (Num) -> Term))"))
  let t1471 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.image_o())]))
  let t1470 = @fol.expand_tac("C")
  let t1469 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : (Num) -> Term)"))(fn(x1466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1467 = @tactics.subst1_tac(x1466)
    fn(x1468 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1467(x1468)
    }
  }))
  let t1465 = @simp.rewrite_tac(@list.List([@resolution.instance_of()]))
  let t1464 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.instance_of()])), @tactics.all_tac])
  let t1487 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("instance_of((B' : (Form) -> Bool), (B : (Form) -> Bool))"), fn(x1461 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1462 = @tactics.mp_tac(x1461)
    fn(x1463 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1462(x1463)
    }
  }), t1464), t1465), t1469), t1470), t1471), t1472), t1476), t1483), t1484), t1485), t1486)
  let t1488 = @meson.asm_meson_tac(@list.List([@resolution.instance_of()]))
  let t1460 = @simp.asm_rewrite_tac(@list.List([]))
  let t1489 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.inter_comm()])), t1460)
  let t1490 = @meson.asm_meson_tac(@list.List([@resolution.image_formsubst_clause(), semresproof2_clause()]))
  let t1491 = @list.List([@meson.asm_meson_tac(@list.List([semresproof2_clause()])), t1490, t1489, t1488, t1487, @tactics.all_tac])
  let t1459 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1458 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : (Num) -> Term)"))(fn(x1457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1454 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1455 = @tactics.assume_tac(x1454)
      fn(x1456 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1455(x1456)
      }
    })(@bool.conjunct1(x1457))
  }))
  let t1453 = @simp.gen_rewrite_tac(fn(x1452 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1446 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1447 = @equal.land_conv(x1446)
      fn(x1448 : @kernel.Term) -> @kernel.Thm raise {
        s1447(x1448)
      }
    })((fn(x1449 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1450 = @equal.top_depth_conv(x1449)
      fn(x1451 : @kernel.Term) -> @kernel.Thm raise {
        s1450(x1451)
      }
    })(x1452))
  }, @list.List([@class.fun_eq_thm(), @trivia.o_thm(), @trivia.i_def(), @theorems.beta_thm()]))
  let t1445 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1440 = @tactics.mp_tac(x1439)
    fn(x1441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1440(x1441)
    }
  }, fn(x1442 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1443 = @tactics.assume_tac(x1442)
    fn(x1444 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1443(x1444)
    }
  }))
  let t1438 = @simp.asm_rewrite_tac(@list.List([@unif.renaming()]))
  let t1437 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.fvs_clause_finite(), semresproof2_clause()])), @tactics.all_tac])
  let t1435 = @term_syntax.parse_term("FVS((A : (Form) -> Bool))")
  let t1436 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(B : (Form) -> Bool)"), t1435]), @resolution.rename()))
  let t1434 = @simp.abbrev_tac(@term_syntax.parse_term("(C : (Form) -> Bool) == IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)"))
  let t1428 = @term_syntax.parse_term("(p : Form)")
  let t1429 = @term_syntax.parse_term("resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool))")
  let t1430 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t1431 = @term_syntax.parse_term("(A' : (Form) -> Bool)")
  let t1432 = @term_syntax.parse_term("IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)")
  let t1433 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t1432, t1431, t1430, t1429, t1428]), @resolution.lifting_lemma()))
  let t1427 = @list.List([@simp.asm_simp_tac(@list.List([psemresproof_rules()])), @tactics.all_tac])
  let t1426 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k2 : (Num) -> Term)"))(fn(x1425 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x1425))
  }))
  let t1424 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1419 = @tactics.assume_tac(x1418)
    fn(x1420 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1419(x1420)
    }
  }, fn(x1421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1422 = @tactics.mp_tac(x1421)
    fn(x1423 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1422(x1423)
    }
  }))
  let t1417 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k1 : (Num) -> Term)"))(fn(x1416 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x1416))
  }))
  let t1415 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1409 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1410 = @tactics.assume_tac(x1409)
    fn(x1411 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1410(x1411)
    }
  }, fn(x1412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1413 = @tactics.mp_tac(x1412)
    fn(x1414 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1413(x1414)
    }
  }))
  let t1408 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x1405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1406 = @tactics.assume_tac(x1405)
    fn(x1407 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1406(x1407)
    }
  }))
  let t1404 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.conjuncts_then2(fn(x1395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1396 = @tactics.assume_tac(x1395)
    fn(x1397 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1396(x1397)
    }
  }, @tactics.x_choose_then(@term_syntax.parse_term("(B : (Form) -> Bool)"))(fn(x1398 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1399 = @tactics.mp_tac(x1398)
    fn(x1400 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1399(x1400)
    }
  })), fn(x1401 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1402 = @tactics.mp_tac(x1401)
    fn(x1403 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1402(x1403)
    }
  }))
  let t1394 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.conjuncts_then2(fn(x1385 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1386 = @tactics.assume_tac(x1385)
    fn(x1387 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1386(x1387)
    }
  }, @tactics.x_choose_then(@term_syntax.parse_term("(A : (Form) -> Bool)"))(fn(x1388 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1389 = @tactics.mp_tac(x1388)
    fn(x1390 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1389(x1390)
    }
  })), fn(x1391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1392 = @tactics.mp_tac(x1391)
    fn(x1393 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1392(x1393)
    }
  }))
  let t1382 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t1383 = @term_syntax.parse_term("(A' : (Form) -> Bool)")
  let t1384 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t1383, t1382]))
  let t1380 = @meson.meson_tac(@list.List([semresproof2_rules()]))
  let t1379 = @simp.rewrite_tac(@list.List([@sets.in_image(), @resolution.instance_of(), @sets.in_elim_thm()]))
  let t1378 = @fol.expand_tac("ghyps")
  let t1381 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@bool.conjunct1(@bool.spec_all(psemresproof_rules()))])), t1378), t1379), t1380), @tactics.all_tac])
  let t1377 = @tactics.match_mp_tac(psemresproof_induct())
  let t1376 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) == (a → a && b)"))]))
  let t1374 = @meson.meson_tac(@list.List([@resolution.instance_of_empty(), @resolution.instance_of()]))
  let t1373 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (c : Bool)) → ((a : Bool) → b) → a → c")))
  let t1370 = @term_syntax.parse_term("({} : (Form) -> Bool)")
  let t1375 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1367 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1368 = @tactics.mp_tac(x1367)
      fn(x1369 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1368(x1369)
      }
    })(((x1371 : @kernel.Thm) => @bool.spec(t1370, x1371))(x1372))
  }), t1373), t1374)])
  let t1366 = @tactics.subgoal_then(@term_syntax.parse_term("∀ cl0 : (Form) -> Bool, psemresproof(holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (w : (Num) -> A)), (ghyps : ((Form) -> Bool) -> Bool), cl0) → (∃ cl : (Form) -> Bool, semresproof2(M, (hyps : ((Form) -> Bool) -> Bool), cl) && (∃ i : (Num) -> Term, (∀ x : Num, IN(i(x), herbase(functions(IMAGE(interp, hyps))))) && cl0 == IMAGE(formsubst(i), cl)))"), fn(x1363 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1364 = @tactics.mp_tac(x1363)
    fn(x1365 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1364(x1365)
    }
  })
  let t1362 = @simp.abbrev_tac(@term_syntax.parse_term("(ghyps : ((Form) -> Bool) -> Bool) == {IMAGE(formsubst((v : (Num) -> Term)), (cl : (Form) -> Bool)) | IN(cl, (hyps : ((Form) -> Bool) -> Bool)) && (∀ x : Num, IN(v(x), herbase(functions(IMAGE(interp, hyps)))))}"))
  let t1358 = @term_syntax.parse_term("holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (w : (Num) -> A))")
  let t1361 = @tactics.disch_then(fn(x1360 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1356 = @tactics.mp_tac(x1355)
      fn(x1357 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1356(x1357)
      }
    })(((x1359 : @kernel.Thm) => @bool.spec(t1358, x1359))(x1360))
  })
  let t1352 = @drule.match_mp(@logic_canon.valuation_exists())
  let t1350 = @term_syntax.parse_term("(w : (Num) -> A)")
  let t1354 = @tactics.first_assum(fn(x1353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x1351 : @kernel.Thm) => @tactics.x_choose_tac(t1350, x1351))(t1352(x1353))
  })
  let t1348 = @simp.asm_simp_tac(@list.List([@resolution.image_formsubst_clause()]))
  let t1349 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()])), t1348), @tactics.all_tac])
  let t1347 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))
  let t1344 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(psemresproof_refutation_complete()))
  let t1346 = @tactics.disch_then(fn(x1345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1341 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1342 = @tactics.mp_tac(x1341)
      fn(x1343 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1342(x1343)
      }
    })(t1344(x1345))
  })
  let t1339 = @meson.meson_tac(@list.List([]))
  let t1338 = @simp.asm_simp_tac(@list.List([@resolution.pholds_interp_image()]))
  let t1337 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm(), @theorems.left_and_exists_thm(), @theorems.right_and_exists_thm(), @sets.in_image()]))
  let t1336 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfies()]))
  let t1335 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : (Form) -> Bool)"))
  let t1334 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t1333 = @tactics.first_x_assum(fn(x1330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1330
    let t1332 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool)) → !a → !b")))
    @tactics.then_tac(@tactics.mp_tac(th), t1332)
  })
  let t1340 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol_prop.psatisfiable()])), t1333), t1334), t1335), t1336), t1337), t1338), t1339), @tactics.all_tac])
  let t1329 = @tactics.subgoal_then(@term_syntax.parse_term("!psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, {IMAGE(formsubst((v : (Num) -> Term)), (cl : (Form) -> Bool)) | IN(cl, (hyps : ((Form) -> Bool) -> Bool)) && (∀ x : Num, IN(v(x), herbase(functions(IMAGE(interp, hyps)))))})})"), fn(x1326 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1327 = @tactics.mp_tac(x1326)
    fn(x1328 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1327(x1328)
    }
  })
  let t1324 = @meson.asm_meson_tac(@list.List([@resolution.qfree_interp()]))
  let t1325 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_image()])), t1324), @tactics.all_tac])
  let t1323 = @simp.asm_rewrite_tac(@list.List([]))
  let t1322 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool))"), @herbrand.herbrand_theorem()))
  let t1756 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1322), t1323), @tactics.ants_tac), t1325), @tactics.disch_tac), t1329), t1340), t1346), t1347), @tactics.ants_tac), t1349), t1354), t1361), t1362), t1366), t1375), t1376), t1377), @tactics.conj_tac), t1381), t1384), t1394), t1404), t1408), t1415), t1417), t1424), t1426), @tactics.conj_tac), t1427), t1433), t1434), t1436), @tactics.ants_tac), t1437), t1438), t1445), t1453), t1458), @tactics.ants_tac), t1459), t1491), t1496), t1503), t1510), t1511), @tactics.ants_tac), t1524), t1528), t1529), @tactics.conj_tac), t1574), t1575), t1576), t1579), t1580), t1581), t1582), @tactics.conj_tac), t1587), t1591), t1594), t1598), t1603), t1606), t1610), t1636), t1637), t1638), t1641), t1642), t1649), t1650), @tactics.disch_tac), t1655), t1656), t1657), t1658), @tactics.conj_tac), t1661), t1662), t1663), t1664), t1668), t1674), t1675), t1676), t1683), t1691), t1692), t1693), t1697), t1701), t1705), t1706), t1714), t1715), t1722), t1729), t1737), t1738), t1739), t1740), t1747), t1754), t1755)
  semresolution_complete_c.set(@tactics.prove(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → clause(cl)) && !(∃ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(IMAGE(interp, hyps)), M) && !(Dom(M) == {}) && satisfies(M, IMAGE(interp, hyps))) → (∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(IMAGE(interp, hyps)), M) && !(Dom(M) == {}) → semresproof2(M, hyps, {}))"), t1756))
}

///|
let semresolution_complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEMRESOLUTION_COMPLETE")

///|
/// `SEMRESOLUTION_COMPLETE`
pub fn semresolution_complete() -> @kernel.Thm {
  semresolution_complete_c.get()
}

///|
fn load_steps() -> Unit raise {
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
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
  step_22()
  step_23()
  step_24()
  step_25()
  step_26()
  step_27()
  step_28()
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
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
}
