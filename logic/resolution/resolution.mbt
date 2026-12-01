// Translated from upstream Logic/resolution.ml; edit this file directly.

///|
/// atom
fn step_1() -> Unit raise {
  let t1 = @term_syntax.parse_term("(atom : (Form) -> Bool)(False) == false && atom(Atom((p : Num), (l : List[Term]))) == true && atom(op_minus_minus_gt((q : Form), (r : Form))) == false && atom(op_bang_bang((x : Num), q)) == false")
  atom_c.set(@recursion.new_recursive_definition(@fol.form_recursion())(t1))
}

///|
let atom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atom")

///|
/// `atom`
pub fn atom() -> @kernel.Thm {
  atom_c.get()
}

///|
/// literal
fn step_2() -> Unit raise {
  literal_c.set(@pair.new_definition(@term_syntax.parse_term("(literal : (Form) -> Bool)((p : Form)) == (atom(p) || (∃ q : Form, atom(q) && p == Not(q)))")))
}

///|
let literal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("literal")

///|
/// `literal`
pub fn literal() -> @kernel.Thm {
  literal_c.get()
}

///|
/// clause
fn step_3() -> Unit raise {
  clause_c.set(@pair.new_definition(@term_syntax.parse_term("(clause : ((Form) -> Bool) -> Bool)((cl : (Form) -> Bool)) == (FINITE(cl) && (∀ p : Form, IN(p, cl) → literal(p)))")))
}

///|
let clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("clause")

///|
/// `clause`
pub fn clause() -> @kernel.Thm {
  clause_c.get()
}

///|
/// LITERAL
fn step_4() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([literal(), atom()]))
  literal_v1_c.set(@tactics.prove(@term_syntax.parse_term("literal(Atom((r : Num), (args : List[Term]))) && literal(Not(Atom(r, args)))"), t2))
}

///|
let literal_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LITERAL")

///|
/// `LITERAL`
pub fn literal_v1() -> @kernel.Thm {
  literal_v1_c.get()
}

///|
/// ATOM
fn step_5() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([atom(), @fol.form_cases()]))
  atom_v1_c.set(@tactics.prove(@term_syntax.parse_term("atom((p : Form)) == (∃ q : Num, ∃ l : List[Term], p == Atom(q, l))"), t3))
}

///|
let atom_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATOM")

///|
/// `ATOM`
pub fn atom_v1() -> @kernel.Thm {
  atom_v1_c.get()
}

///|
/// negative
fn step_6() -> Unit raise {
  negative_c.set(@pair.new_definition(@term_syntax.parse_term("(negative : (Form) -> Bool)((p : Form)) == (∃ q : Form, p == Not(q))")))
}

///|
let negative_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("negative")

///|
/// `negative`
pub fn negative() -> @kernel.Thm {
  negative_c.get()
}

///|
/// positive
fn step_7() -> Unit raise {
  positive_c.set(@pair.new_definition(@term_syntax.parse_term("(positive : (Form) -> Bool)((p : Form)) == !negative(p)")))
}

///|
let positive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("positive")

///|
/// `positive`
pub fn positive() -> @kernel.Thm {
  positive_c.get()
}

///|
/// negate
fn step_8() -> Unit raise {
  negate_c.set(@pair.new_definition(@term_syntax.parse_term("(op_tilde_tilde : (Form) -> Form)((p : Form)) == (if negative(p) { select((q : Form) => Not(q) == p) } else { Not(p) })")))
}

///|
let negate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("negate")

///|
/// `negate`
pub fn negate() -> @kernel.Thm {
  negate_c.get()
}

///|
/// PHOLDS_NEGATE
fn step_9() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.form_inj(), @class.select_refl(), @fol_prop.pholds_v1()]))
  let t8 = @simp.rewrite_rule(@list.List([negative()]))
  let t9 = @tactics.choose_then(fn(x5 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s6 = @tactics.subst1_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  })
  let t11 = @tactics.pop_assum(fn(x10 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t9(t8(x10))
  })
  let t4 = @simp.rewrite_tac(@list.List([@fol_prop.pholds_v1()]))
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([negate()])), @class.cond_cases_tac), t4), t11), t12)
  pholds_negate_c.set(@tactics.prove(@term_syntax.parse_term("pholds((d : (Form) -> Bool), op_tilde_tilde((p : Form))) == !pholds(d, p)"), t13))
}

///|
let pholds_negate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_NEGATE")

///|
/// `PHOLDS_NEGATE`
pub fn pholds_negate() -> @kernel.Thm {
  pholds_negate_c.get()
}

///|
/// HOLDS_NEGATE
fn step_10() -> Unit raise {
  let t22 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.form_inj(), @class.select_refl(), @fol.holds_v1()]))
  let t18 = @simp.rewrite_rule(@list.List([negative()]))
  let t19 = @tactics.choose_then(fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s16 = @tactics.subst1_tac(x15)
    fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s16(x17)
    }
  })
  let t21 = @tactics.pop_assum(fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t19(t18(x20))
  })
  let t14 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([negate()])), @class.cond_cases_tac), t14), t21), t22)
  holds_negate_c.set(@tactics.prove(@term_syntax.parse_term("holds((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), (v : (Num) -> _), op_tilde_tilde((p : Form))) == !holds(M, v, p)"), t23))
}

///|
let holds_negate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_NEGATE")

///|
/// `HOLDS_NEGATE`
pub fn holds_negate() -> @kernel.Thm {
  holds_negate_c.get()
}

///|
/// NEGATE_NEG
fn step_11() -> Unit raise {
  let t24 = @simp.rewrite_tac(@list.List([negate(), negative(), @fol.not_def(), @fol.form_inj(), @equal.gsym(@theorems.exists_refl())]))
  negate_neg_c.set(@tactics.prove(@term_syntax.parse_term("op_tilde_tilde(Not((p : Form))) == p"), t24))
}

///|
let negate_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEGATE_NEG")

///|
/// `NEGATE_NEG`
pub fn negate_neg() -> @kernel.Thm {
  negate_neg_c.get()
}

///|
/// NEGATE_ATOM
fn step_12() -> Unit raise {
  let t26 = @simp.rewrite_tac(@list.List([negate(), negative(), @fol.not_def(), @fol.form_distinct()]))
  let t25 = @simp.rewrite_tac(@list.List([atom()]))
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t25), t26)
  negate_atom_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, atom(p) → op_tilde_tilde(p) == Not(p)"), t27))
}

///|
let negate_atom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEGATE_ATOM")

///|
/// `NEGATE_ATOM`
pub fn negate_atom() -> @kernel.Thm {
  negate_atom_c.get()
}

///|
/// NEGATE_REFL
fn step_13() -> Unit raise {
  let t28 = @meson.meson_tac(@list.List([pholds_negate()]))
  negate_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, !(op_tilde_tilde(p) == p)"), t28))
}

///|
let negate_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEGATE_REFL")

///|
/// `NEGATE_REFL`
pub fn negate_refl() -> @kernel.Thm {
  negate_refl_c.get()
}

///|
/// PHOLDS_ATOM
fn step_14() -> Unit raise {
  let t29 = @simp.rewrite_tac(@list.List([atom(), @fol_prop.pholds()]))
  let t30 = @tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t29)
  pholds_atom_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ d : (Form) -> Bool, atom(p) → pholds(d, p) == d(p)"), t30))
}

///|
let pholds_atom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_ATOM")

///|
/// `PHOLDS_ATOM`
pub fn pholds_atom() -> @kernel.Thm {
  pholds_atom_c.get()
}

///|
/// NEGATE_NEGATE
fn step_15() -> Unit raise {
  let t33 = @meson.asm_meson_tac(@list.List([negate_atom(), negate_neg()]))
  let t32 = @simp.asm_rewrite_tac(@list.List([]))
  let t31 = @tactics.repeat_tac(@tactics.strip_tac)
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([literal()])), t31), t32), t33)
  negate_negate_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, literal(p) → op_tilde_tilde(op_tilde_tilde(p)) == p"), t34))
}

///|
let negate_negate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEGATE_NEGATE")

///|
/// `NEGATE_NEGATE`
pub fn negate_negate() -> @kernel.Thm {
  negate_negate_c.get()
}

///|
/// resolve
fn step_16() -> Unit raise {
  resolve_c.set(@pair.new_definition(@term_syntax.parse_term("(resolve : (Form, (Form) -> Bool, (Form) -> Bool, Form) -> Bool)((p : Form), (cl1 : (Form) -> Bool), (cl2 : (Form) -> Bool)) == UNION(DELETE(cl1, p), DELETE(cl2, op_tilde_tilde(p)))")))
}

///|
let resolve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("resolve")

///|
/// `resolve`
pub fn resolve() -> @kernel.Thm {
  resolve_c.get()
}

///|
let presproof_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("presproof_RULES")

///|
/// `presproof_RULES`
pub fn presproof_rules() -> @kernel.Thm {
  presproof_rules_c.get()
}

///|
let presproof_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("presproof_INDUCT")

///|
/// `presproof_INDUCT`
pub fn presproof_induct() -> @kernel.Thm {
  presproof_induct_c.get()
}

///|
let presproof_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("presproof_CASES")

///|
/// `presproof_CASES`
pub fn presproof_cases() -> @kernel.Thm {
  presproof_cases_c.get()
}

///|
/// presproof_RULES, presproof_INDUCT, presproof_CASES
fn step_17() -> Unit raise {
  let (presproof_rules, presproof_induct, presproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → (presproof : (((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)(hyps, cl)) && (∀ p : Form, ∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, presproof(hyps, cl1) && presproof(hyps, cl2) && IN(p, cl1) && IN(op_tilde_tilde(p), cl2) → presproof(hyps, resolve(p, cl1, cl2)))"))
  presproof_rules_c.set(presproof_rules)
  presproof_induct_c.set(presproof_induct)
  presproof_cases_c.set(presproof_cases)
}

///|
/// interp
fn step_18() -> Unit raise {
  interp_c.set(@pair.new_definition(@term_syntax.parse_term("(interp : ((Form) -> Bool) -> Form)((cl : (Form) -> Bool)) == ITLIST(op_bar_bar, list_of_set(cl), False)")))
}

///|
let interp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("interp")

///|
/// `interp`
pub fn interp() -> @kernel.Thm {
  interp_c.get()
}

///|
/// UNPSATISFIABLE_FINITE_SUBSET
fn step_19() -> Unit raise {
  let t35 = @meson.meson_tac(@list.List([@fol_prop.compact_prop()]))
  let t36 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol_prop.psatisfiable()])), t35)
  unpsatisfiable_finite_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, !psatisfiable(s) → (∃ t : (Form) -> Bool, FINITE(t) && SUBSET(t, s) && !psatisfiable(t))"), t36))
}

///|
let unpsatisfiable_finite_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNPSATISFIABLE_FINITE_SUBSET")

///|
/// `UNPSATISFIABLE_FINITE_SUBSET`
pub fn unpsatisfiable_finite_subset() -> @kernel.Thm {
  unpsatisfiable_finite_subset_c.get()
}

///|
/// PRESPROOF_MONO
fn step_20() -> Unit raise {
  let t40 = @meson.meson_tac(@list.List([presproof_rules(), @sets.subset()]))
  let t39 = @tactics.match_mp_tac(presproof_induct())
  let t38 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t41 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x37 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x37
  }, @list.List([@theorems.swap_forall_thm()]))), t38), t39), t40)
  presproof_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ hyps1 : ((Form) -> Bool) -> Bool, ∀ hyps2 : ((Form) -> Bool) -> Bool, ∀ c : (Form) -> Bool, presproof(hyps1, c) && SUBSET(hyps1, hyps2) → presproof(hyps2, c)"), t41))
}

///|
let presproof_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRESPROOF_MONO")

///|
/// `PRESPROOF_MONO`
pub fn presproof_mono() -> @kernel.Thm {
  presproof_mono_c.get()
}

///|
/// PRESPROOF_TRANS
fn step_21() -> Unit raise {
  let t47 = @meson.meson_tac(@list.List([presproof_rules()]))
  let t46 = @tactics.match_mp_tac(presproof_induct())
  let t45 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))
  let t44 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t43 = @simp.once_rewrite_tac(@list.List([@theorems.imp_conj_alt()]))
  let t48 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x42 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x42
  }, @list.List([@theorems.swap_forall_thm()])), @tactics.gen_tac), t43), t44), t45), t46), t47)
  presproof_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ hyps' : ((Form) -> Bool) -> Bool, ∀ c : (Form) -> Bool, (∀ c' : (Form) -> Bool, IN(c', hyps') → presproof(hyps, c')) && presproof(hyps', c) → presproof(hyps, c)"), t48))
}

///|
let presproof_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRESPROOF_TRANS")

///|
/// `PRESPROOF_TRANS`
pub fn presproof_trans() -> @kernel.Thm {
  presproof_trans_c.get()
}

///|
/// IMAGE_CLAUSE
fn step_22() -> Unit raise {
  let t49 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_image(), @theorems.conj_aci()]))
  image_clause_c.set(@tactics.prove(@term_syntax.parse_term("{interp((cl : (Form) -> Bool)) | IN(cl, (hyps : ((Form) -> Bool) -> Bool))} == IMAGE(interp, hyps)"), t49))
}

///|
let image_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMAGE_CLAUSE")

///|
/// `IMAGE_CLAUSE`
pub fn image_clause() -> @kernel.Thm {
  image_clause_c.get()
}

///|
/// PHOLDS_INTERP
fn step_23() -> Unit raise {
  let t65 = @meson.meson_tac(@list.List([]))
  let t64 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert()]))
  let t63 = @simp.rewrite_tac(@list.List([@lists.itlist(), @fol_prop.pholds_v1(), @sets.set_of_list(), @sets.not_in_empty()]))
  let t61 = @term_syntax.parse_term("(l : List[Form])")
  let t62 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set((cl : (Form) -> Bool))"), t61)
  let t60 = @tactics.first_x_assum(fn(x51 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x51
    @simp.gen_rewrite_tac(fn(x59 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x53 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s54 = @equal.rand_conv(x53)
        fn(x55 : @kernel.Term) -> @kernel.Thm raise {
          s54(x55)
        }
      })((fn(x56 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s57 = @equal.once_depth_conv(x56)
        fn(x58 : @kernel.Term) -> @kernel.Thm raise {
          s57(x58)
        }
      })(x59))
    }, @list.List([@equal.gsym(@bool.conjunct1(@drule.match_mp(@sets.list_of_set_properties())(th)))]))
  })
  let t50 = @simp.rewrite_tac(@list.List([interp()]))
  let t66 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t50), t60), t62), @lists.list_induct_tac), t63), t64), t65)
  pholds_interp_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, ∀ d : (Form) -> Bool, FINITE(cl) → pholds(d, interp(cl)) == (∃ p : Form, IN(p, cl) && pholds(d, p))"), t66))
}

///|
let pholds_interp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_INTERP")

///|
/// `PHOLDS_INTERP`
pub fn pholds_interp() -> @kernel.Thm {
  pholds_interp_c.get()
}

///|
/// HOLDS_INTERP
fn step_24() -> Unit raise {
  let t82 = @meson.meson_tac(@list.List([]))
  let t81 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert()]))
  let t80 = @simp.rewrite_tac(@list.List([@lists.itlist(), @fol.holds_v1(), @sets.set_of_list(), @sets.not_in_empty()]))
  let t78 = @term_syntax.parse_term("(l : List[Form])")
  let t79 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set((cl : (Form) -> Bool))"), t78)
  let t77 = @tactics.first_x_assum(fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x68
    @simp.gen_rewrite_tac(fn(x76 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x70 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s71 = @equal.rand_conv(x70)
        fn(x72 : @kernel.Term) -> @kernel.Thm raise {
          s71(x72)
        }
      })((fn(x73 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s74 = @equal.once_depth_conv(x73)
        fn(x75 : @kernel.Term) -> @kernel.Thm raise {
          s74(x75)
        }
      })(x76))
    }, @list.List([@equal.gsym(@bool.conjunct1(@drule.match_mp(@sets.list_of_set_properties())(th)))]))
  })
  let t67 = @simp.rewrite_tac(@list.List([interp()]))
  let t83 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t67), t77), t79), @lists.list_induct_tac), t80), t81), t82)
  holds_interp_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, ∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ v : (Num) -> _, FINITE(cl) → holds(M, v, interp(cl)) == (∃ p : Form, IN(p, cl) && holds(M, v, p))"), t83))
}

///|
let holds_interp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_INTERP")

///|
/// `HOLDS_INTERP`
pub fn holds_interp() -> @kernel.Thm {
  holds_interp_c.get()
}

///|
/// PRESPROOF_REFUTATION_COMPLETE_FINITE
fn step_25() -> Unit raise {
  let t425 = @meson.asm_meson_tac(@list.List([]))
  let t426 = @tactics.then_tac(@simp.rewrite_tac(@list.List([resolve(), @sets.in_union()])), t425)
  let t424 = @meson.asm_meson_tac(@list.List([]))
  let t427 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm()])), t424), t426])
  let t423 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(b : Bool) && !(c : Bool) → !((a : Bool) || b → c)")))
  let t422 = @simp.rewrite_tac(@list.List([@sets.in_union()]))
  let t421 = @fol.expand_tac("hyps'")
  let t417 = @term_syntax.parse_term("resolve((p : Form), (cl1 : (Form) -> Bool), (cl2 : (Form) -> Bool))")
  let t420 = @tactics.disch_then(fn(x419 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x414 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s415 = @tactics.mp_tac(x414)
      fn(x416 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s415(x416)
      }
    })(((x418 : @kernel.Thm) => @bool.spec(t417, x418))(x419))
  })
  let t413 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(a : Bool) → a → (b : Bool)")))
  let t412 = @tactics.undisch_tac(@term_syntax.parse_term("∀ x : (Form) -> Bool, IN(x, (hyps' : ((Form) -> Bool) -> Bool)) → (∃ p : Form, IN(p, x) && pholds((d : (Form) -> Bool), p))"))
  let t411 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(cl2 : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t410 = @simp.rewrite_tac(@list.List([@class.not_imp(), @class.not_exists_thm()]))
  let t407 = @simp.gen_rewrite_rule(fn(x406 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x406
  }, @list.List([@class.not_forall_thm()]))
  let t409 = @tactics.first_x_assum(fn(x408 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s404 = @tactics.mp_tac(x403)
      fn(x405 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s404(x405)
      }
    })(t407(x408))
  })
  let t400 = @meson.asm_meson_tac(@list.List([@fol_prop.pholds_v1(), pholds_atom()]))
  let t401 = @list.List([@meson.asm_meson_tac(@list.List([negate_atom()])), t400])
  let t399 = @simp.asm_rewrite_tac(@list.List([]))
  let t398 = @simp.asm_simp_tac(@list.List([@fol_prop.pholds_v1(), pholds_atom()]))
  let t396 = @tactics.conjuncts_then2(fn(x390 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s391 = @tactics.assume_tac(x390)
    fn(x392 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s391(x392)
    }
  }, fn(x393 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s394 = @tactics.subst_all_tac(x393)
    fn(x395 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s394(x395)
    }
  })
  let t397 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Form)"))(t396))
  let t388 = @meson.asm_meson_tac(@list.List([pholds_atom()]))
  let t389 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([pholds_atom()])), @class.cond_cases_tac), t388), @tactics.all_tac])
  let t387 = @tactics.disch_then(@tactics.disj_cases_then(fn(x384 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s385 = @tactics.mp_tac(x384)
    fn(x386 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s385(x386)
    }
  }))
  let t383 = @simp.rewrite_tac(@list.List([literal()]))
  let t382 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t381 = @tactics.subgoal_then(@term_syntax.parse_term("literal((q : Form))"), fn(x378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s379 = @tactics.mp_tac(x378)
    fn(x380 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s379(x380)
    }
  })
  let t377 = @simp.asm_rewrite_tac(@list.List([]))
  let t376 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t375 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t374 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t373 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(((a : Bool) → (c : Bool)) → (d : Bool)) → (a || (b : Bool) → c) → d")))
  let t372 = @simp.rewrite_tac(@list.List([@sets.in_union()]))
  let t371 = @fol.expand_tac("hyps'")
  let t367 = @term_syntax.parse_term("(cl : (Form) -> Bool)")
  let t370 = @tactics.disch_then(fn(x369 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x364 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s365 = @tactics.mp_tac(x364)
      fn(x366 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s365(x366)
      }
    })(((x368 : @kernel.Thm) => @bool.spec(t367, x368))(x369))
  })
  let t363 = @tactics.undisch_tac(@term_syntax.parse_term("∀ x : (Form) -> Bool, IN(x, (hyps' : ((Form) -> Bool) -> Bool)) → (∃ p : Form, IN(p, x) && pholds((d : (Form) -> Bool), p))"))
  let t361 = @meson.asm_meson_tac(@list.List([@fol_prop.pholds_v1(), pholds_atom(), negate_atom()]))
  let t360 = @simp.asm_rewrite_tac(@list.List([]))
  let t359 = @simp.asm_simp_tac(@list.List([@fol_prop.pholds_v1(), pholds_atom()]))
  let t357 = @tactics.conjuncts_then2(fn(x351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s352 = @tactics.assume_tac(x351)
    fn(x353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s352(x353)
    }
  }, fn(x354 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s355 = @tactics.subst_all_tac(x354)
    fn(x356 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s355(x356)
    }
  })
  let t358 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Form)"))(t357))
  let t349 = @meson.asm_meson_tac(@list.List([pholds_atom()]))
  let t348 = @simp.asm_rewrite_tac(@list.List([]))
  let t350 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([pholds_atom()])), @class.cond_cases_tac), t348), t349), @tactics.all_tac])
  let t347 = @tactics.disch_then(@tactics.disj_cases_then(fn(x344 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s345 = @tactics.mp_tac(x344)
    fn(x346 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s345(x346)
    }
  }))
  let t343 = @simp.rewrite_tac(@list.List([literal()]))
  let t342 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t341 = @tactics.subgoal_then(@term_syntax.parse_term("literal((q : Form))"), fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s339 = @tactics.mp_tac(x338)
    fn(x340 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s339(x340)
    }
  })
  let t337 = @simp.asm_rewrite_tac(@list.List([]))
  let t336 = @simp.rewrite_tac(@list.List([@sets.in_delete()]))
  let t335 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t334 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t333 = @simp.asm_rewrite_tac(@list.List([]))
  let t329 = @term_syntax.parse_term("(cl : (Form) -> Bool)")
  let t332 = @tactics.disch_then(fn(x331 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x326 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s327 = @tactics.mp_tac(x326)
      fn(x328 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s327(x328)
      }
    })(((x330 : @kernel.Thm) => @bool.spec(t329, x330))(x331))
  })
  let t362 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) && IN(op_tilde_tilde((p : Form)), cl) && !IN(p, cl) → (∃ q : Form, IN(q, DELETE(cl, op_tilde_tilde(p))) && pholds((d : (Form) -> Bool), q))")), t332), t333), t334), t335), t336), @tactics.strip_tac), t337), t341), t342), t343), t347), t350), t358), t359), @class.cond_cases_tac), t360), t361), @tactics.all_tac])
  let t325 = @class.asm_cases_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (cl : (Form) -> Bool))"))
  let t323 = @simp.asm_simp_tac(@list.List([pholds_negate(), pholds_atom()]))
  let t324 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(p : Form)")), t323), @tactics.all_tac])
  let t322 = @class.asm_cases_tac(@term_syntax.parse_term("IN((p : Form), (cl : (Form) -> Bool))"))
  let t321 = @tactics.x_gen_tac(@term_syntax.parse_term("(cl : (Form) -> Bool)"))
  let t402 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : Form) => if x == (p : Form) { true } else { (d : (Form) -> Bool)(x) }")), t321), @tactics.disch_tac), t322), t324), t325), t362), t363), t370), t371), t372), t373), t374), t375), t376), @tactics.strip_tac), t377), t381), t382), t383), t387), t389), t397), t398), @class.cond_cases_tac), t399), t401), @tactics.all_tac])
  let t320 = @class.asm_cases_tac(@term_syntax.parse_term("∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) && IN(op_tilde_tilde((p : Form)), cl) && !IN(p, cl) → (∃ q : Form, IN(q, DELETE(cl, op_tilde_tilde(p))) && pholds((d : (Form) -> Bool), q))"))
  let t319 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(cl1 : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t318 = @simp.rewrite_tac(@list.List([@class.not_imp(), @class.not_exists_thm()]))
  let t315 = @simp.gen_rewrite_rule(fn(x314 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x314
  }, @list.List([@class.not_forall_thm()]))
  let t317 = @tactics.first_x_assum(fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x311 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s312 = @tactics.mp_tac(x311)
      fn(x313 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s312(x313)
      }
    })(t315(x316))
  })
  let t309 = @meson.asm_meson_tac(@list.List([@fol_prop.pholds_v1(), pholds_atom()]))
  let t308 = @simp.asm_rewrite_tac(@list.List([]))
  let t307 = @simp.asm_simp_tac(@list.List([@fol_prop.pholds_v1(), pholds_atom()]))
  let t305 = @tactics.conjuncts_then2(fn(x299 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s300 = @tactics.assume_tac(x299)
    fn(x301 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s300(x301)
    }
  }, fn(x302 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s303 = @tactics.subst_all_tac(x302)
    fn(x304 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s303(x304)
    }
  })
  let t306 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Form)"))(t305))
  let t297 = @meson.asm_meson_tac(@list.List([pholds_atom()]))
  let t298 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([pholds_atom()])), @class.cond_cases_tac), t297), @tactics.all_tac])
  let t296 = @tactics.disch_then(@tactics.disj_cases_then(fn(x293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s294 = @tactics.mp_tac(x293)
    fn(x295 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s294(x295)
    }
  }))
  let t292 = @simp.rewrite_tac(@list.List([literal()]))
  let t291 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t290 = @tactics.subgoal_then(@term_syntax.parse_term("literal((q : Form))"), fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s288 = @tactics.mp_tac(x287)
    fn(x289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s288(x289)
    }
  })
  let t286 = @simp.asm_rewrite_tac(@list.List([]))
  let t285 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t284 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t283 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t282 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(((a : Bool) → (c : Bool)) → (d : Bool)) → (a || (b : Bool) → c) → d")))
  let t281 = @simp.rewrite_tac(@list.List([@sets.in_union()]))
  let t280 = @fol.expand_tac("hyps'")
  let t276 = @term_syntax.parse_term("(cl : (Form) -> Bool)")
  let t279 = @tactics.disch_then(fn(x278 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x273 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s274 = @tactics.mp_tac(x273)
      fn(x275 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s274(x275)
      }
    })(((x277 : @kernel.Thm) => @bool.spec(t276, x277))(x278))
  })
  let t272 = @tactics.undisch_tac(@term_syntax.parse_term("∀ x : (Form) -> Bool, IN(x, (hyps' : ((Form) -> Bool) -> Bool)) → (∃ p : Form, IN(p, x) && pholds((d : (Form) -> Bool), p))"))
  let t270 = @meson.asm_meson_tac(@list.List([@fol_prop.pholds_v1(), pholds_atom()]))
  let t269 = @simp.asm_rewrite_tac(@list.List([]))
  let t268 = @simp.asm_simp_tac(@list.List([@fol_prop.pholds_v1(), pholds_atom()]))
  let t266 = @tactics.conjuncts_then2(fn(x260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s261 = @tactics.assume_tac(x260)
    fn(x262 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s261(x262)
    }
  }, fn(x263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s264 = @tactics.subst_all_tac(x263)
    fn(x265 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s264(x265)
    }
  })
  let t267 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Form)"))(t266))
  let t258 = @meson.asm_meson_tac(@list.List([pholds_atom()]))
  let t259 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([pholds_atom()])), t258), @tactics.all_tac])
  let t257 = @tactics.disch_then(@tactics.disj_cases_then(fn(x254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s255 = @tactics.mp_tac(x254)
    fn(x256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s255(x256)
    }
  }))
  let t253 = @simp.rewrite_tac(@list.List([literal()]))
  let t252 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t251 = @tactics.subgoal_then(@term_syntax.parse_term("literal((q : Form))"), fn(x248 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s249 = @tactics.mp_tac(x248)
    fn(x250 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s249(x250)
    }
  })
  let t247 = @simp.asm_rewrite_tac(@list.List([]))
  let t246 = @simp.rewrite_tac(@list.List([@sets.in_delete()]))
  let t245 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t244 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t243 = @simp.asm_rewrite_tac(@list.List([]))
  let t239 = @term_syntax.parse_term("(cl : (Form) -> Bool)")
  let t242 = @tactics.disch_then(fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s237 = @tactics.mp_tac(x236)
      fn(x238 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s237(x238)
      }
    })(((x240 : @kernel.Thm) => @bool.spec(t239, x240))(x241))
  })
  let t271 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) && IN((p : Form), cl) && !IN(op_tilde_tilde(p), cl) → (∃ q : Form, IN(q, DELETE(cl, p)) && pholds((d : (Form) -> Bool), q))")), t242), t243), t244), t245), t246), @tactics.strip_tac), t247), t251), t252), t253), t257), t259), t267), t268), @class.cond_cases_tac), t269), t270), @tactics.all_tac])
  let t235 = @class.asm_cases_tac(@term_syntax.parse_term("IN((p : Form), (cl : (Form) -> Bool))"))
  let t233 = @simp.asm_simp_tac(@list.List([pholds_negate(), pholds_atom()]))
  let t234 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("op_tilde_tilde((p : Form))")), t233), @tactics.all_tac])
  let t232 = @class.asm_cases_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (cl : (Form) -> Bool))"))
  let t231 = @tactics.x_gen_tac(@term_syntax.parse_term("(cl : (Form) -> Bool)"))
  let t310 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : Form) => if x == (p : Form) { false } else { (d : (Form) -> Bool)(x) }")), t231), @tactics.disch_tac), t232), t234), t235), t271), t272), t279), t280), t281), t282), t283), t284), t285), @tactics.strip_tac), t286), t290), t291), t292), t296), t298), t306), t307), @class.cond_cases_tac), t308), t309), @tactics.all_tac])
  let t230 = @class.asm_cases_tac(@term_syntax.parse_term("∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) && IN((p : Form), cl) && !IN(op_tilde_tilde(p), cl) → (∃ q : Form, IN(q, DELETE(cl, p)) && pholds((d : (Form) -> Bool), q))"))
  let t229 = @simp.asm_simp_tac(@list.List([pholds_interp()]))
  let t228 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([clause()])))
  let t227 = @simp.rewrite_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.exists_refl()]))
  let t226 = @simp.once_rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t225 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t224 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : (Form) -> Bool)"))
  let t223 = @simp.simp_tac(@list.List([@fol_prop.psatisfiable(), @sets.in_image(), @theorems.left_imp_exists_thm()]))
  let t222 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) → !(b : Bool)) == (b → a)"))]))
  let t221 = @tactics.undisch_tac(@term_syntax.parse_term("!psatisfiable(IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool)))"))
  let t217 = @meson.asm_meson_tac(@list.List([@sets.has_size(), @sets.has_size_0(), @sets.member_not_empty(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n - 1 - 1 < n"))]))
  let t216 = @simp.asm_rewrite_tac(@list.List([@sets.in_delete(), negate_refl()]))
  let t218 = @tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@sets.card_delete(), @sets.finite_delete()])), t216), t217)
  let t215 = @meson.meson_tac(@list.List([]))
  let t214 = @simp.rewrite_tac(@list.List([@sets.extension(), resolve(), @sets.in_union(), @sets.in_delete()]))
  let t213 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_unions(), @sets.in_union(), @sets.in_delete(), @sets.in_elim_thm()]))
  let t212 = @fol.expand_tac("hyps'")
  let t210 = @meson.asm_meson_tac(@list.List([clause()]))
  let t211 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.asm_simp_tac(@list.List([@sets.finite_unions(), @sets.finite_delete()])), t210)])
  let t219 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.card_subset()), @tactics.conj_tac), t211), t212), t213), t214), t215), t218])
  let t209 = @tactics.exists_tac(@term_syntax.parse_term("CARD(DELETE(DELETE(UNIONS((hyps : ((Form) -> Bool) -> Bool)), (p : Form)), op_tilde_tilde(p)))"))
  let t220 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.let_trans()), t209), @tactics.conj_tac), t219), @tactics.all_tac])
  let t207 = @meson.asm_meson_tac(@list.List([clause()]))
  let t206 = @simp.rewrite_tac(@list.List([@sets.finite_union(), @sets.finite_delete(), @sets.in_union(), @sets.in_delete()]))
  let t205 = @simp.rewrite_tac(@list.List([clause(), resolve()]))
  let t204 = @simp.asm_simp_tac(@list.List([]))
  let t203 = @tactics.repeat_tac(@tactics.strip_tac)
  let t202 = @simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm()]))
  let t208 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @fol.expand_tac("hyps'")), t202), t203), t204), t205), t206), t207), @tactics.all_tac])
  let t200 = @meson.meson_tac(@list.List([@pair.pair_eq()]))
  let t199 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t198 = @simp.once_rewrite_tac(@list.List([@pair.exists_pair_thm()]))
  let t197 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_image(), @sets.in_elim_thm()]))
  let t196 = @simp.asm_simp_tac(@list.List([@sets.finite_image(), @sets.finite_product()]))
  let t195 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE(GABS((f : (((Form) -> Bool, (Form) -> Bool), Form) -> Bool) => ∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, GEQ(f((cl1, cl2)), resolve((p : Form), cl1, cl2))), {((cl1 : (Form) -> Bool), (cl2 : (Form) -> Bool)) | IN(cl1, (hyps : ((Form) -> Bool) -> Bool)) && IN(cl2, hyps)})"))
  let t194 = @tactics.match_mp_tac(@sets.finite_subset())
  let t192 = @simp.asm_simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t191 = @tactics.exists_tac(@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"))
  let t193 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t191), t192), @tactics.all_tac])
  let t190 = @simp.rewrite_tac(@list.List([@sets.finite_union()]))
  let t201 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("hyps'"), t190), @tactics.conj_tac), t193), t194), t195), t196), t197), t198), t199), t200), @tactics.all_tac])
  let t188 = @meson.meson_tac(@list.List([presproof_rules()]))
  let t187 = @simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm()]))
  let t186 = @fol.expand_tac("hyps'")
  let t185 = @tactics.x_gen_tac(@term_syntax.parse_term("(cl : (Form) -> Bool)"))
  let t189 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@theorems.imp_conj()]))(presproof_trans())), t185), t186), t187), t188), @tactics.all_tac])
  let t184 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((e : Bool) → (f : Bool)) && (b : Bool) && (c : Bool) && (a : Bool) && (c → (d : Bool)) → (a && b && c && d → e) → f")))
  let t180 = @term_syntax.parse_term("(hyps' : ((Form) -> Bool) -> Bool)")
  let t183 = @tactics.disch_then(fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s178 = @tactics.mp_tac(x177)
      fn(x179 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s178(x179)
      }
    })(((x181 : @kernel.Thm) => @bool.spec(t180, x181))(x182))
  })
  let t176 = @simp.abbrev_tac(@term_syntax.parse_term("(hyps' : ((Form) -> Bool) -> Bool) == UNION({(cl : (Form) -> Bool) | IN(cl, (hyps : ((Form) -> Bool) -> Bool)) && !IN((p : Form), cl) && !IN(op_tilde_tilde(p), cl)}, {(cl : (Form) -> Bool) | ∃ cl1 : (Form) -> Bool, ∃ cl2 : (Form) -> Bool, IN(cl1, hyps) && IN(cl2, hyps) && IN(p, cl1) && !IN(op_tilde_tilde(p), cl1) && IN(op_tilde_tilde(p), cl2) && !IN(p, cl2) && cl == resolve(p, cl1, cl2)})"))
  let t175 = @tactics.undisch_then(@term_syntax.parse_term("CARD(UNIONS((hyps : ((Form) -> Bool) -> Bool))) == (n : Num)"), fn(x174 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s172 = @tactics.subst1_tac(x171)
      fn(x173 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s172(x173)
      }
    })(@equal.sym(x174))
  })
  let t170 = @simp.rewrite_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.exists_refl()]))
  let t169 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t168 = @simp.simp_tac(@list.List([]))
  let t167 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t166 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) && (c : Bool) && (d : Bool) → (e : Bool)) == (c → a && b && d → e)"))]))
  let t163 = @simp.gen_rewrite_rule(fn(x160 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s161 = @equal.binder_conv(x160)
    fn(x162 : @kernel.Term) -> @kernel.Thm raise {
      s161(x162)
    }
  }, @list.List([@theorems.right_imp_forall_thm()]))
  let t165 = @tactics.first_x_assum(fn(x164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s158 = @tactics.mp_tac(x157)
      fn(x159 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s158(x159)
      }
    })(t163(x164))
  })
  let t155 = @meson.asm_meson_tac(@list.List([@sets.in_unions(), negate_atom(), literal()]))
  let t154 = @simp.asm_simp_tac(@list.List([@fol_prop.pholds_v1(), pholds_atom()]))
  let t153 = @simp.rewrite_tac(@list.List([literal()]))
  let t152 = @list.List([@meson.asm_meson_tac(@list.List([clause()])), @tactics.all_tac])
  let t151 = @tactics.subgoal_then(@term_syntax.parse_term("literal((q : Form))"), fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s149 = @tactics.mp_tac(x148)
    fn(x150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s149(x150)
    }
  })
  let t147 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t146 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t145 = @list.List([@meson.asm_meson_tac(@list.List([@sets.extension(), @sets.not_in_empty()])), @tactics.all_tac])
  let t144 = @tactics.subgoal_then(@term_syntax.parse_term("∃ p : Form, IN(p, (cl : (Form) -> Bool))"), fn(x141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s142 = @tactics.mp_tac(x141)
    fn(x143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s142(x143)
    }
  })
  let t140 = @simp.asm_simp_tac(@list.List([pholds_interp()]))
  let t139 = @list.List([@meson.asm_meson_tac(@list.List([clause()])), @tactics.all_tac])
  let t138 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE((cl : (Form) -> Bool))"), fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s136 = @tactics.assume_tac(x135)
    fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s136(x137)
    }
  })
  let t134 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s129 = @tactics.subst1_tac(x128)
    fn(x130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s129(x130)
    }
  }, fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s132 = @tactics.assume_tac(x131)
    fn(x133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s132(x133)
    }
  }))
  let t127 = @tactics.x_gen_tac(@term_syntax.parse_term("(cl : (Form) -> Bool)"))
  let t126 = @simp.rewrite_tac(@list.List([@sets.in_image(), @theorems.left_imp_exists_thm()]))
  let t125 = @tactics.exists_tac(@term_syntax.parse_term("(p : Form) => IN(p, UNIONS((hyps : ((Form) -> Bool) -> Bool)))"))
  let t124 = @simp.rewrite_tac(@list.List([]))
  let t121 = @simp.gen_rewrite_rule(fn(x118 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s119 = @equal.rand_conv(x118)
    fn(x120 : @kernel.Term) -> @kernel.Thm raise {
      s119(x120)
    }
  }, @list.List([@fol_prop.psatisfiable()]))
  let t123 = @tactics.first_assum(fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s116 = @tactics.mp_tac(x115)
      fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s116(x117)
      }
    })(t121(x122))
  })
  let t114 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool)) == (a → !b)"))]))
  let t113 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @class.not_exists_thm()]))
  let t112 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool) && (c : Bool)) == (a → !b || !c)"))]))
  let t111 = @simp.pure_once_rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t110 = @simp.gen_rewrite_tac(fn(x109 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x109
  }, @list.List([@class.taut(@term_syntax.parse_term("(p : Bool) == !!p"))]))
  let t107 = @meson.asm_meson_tac(@list.List([negate_atom()]))
  let t106 = @simp.asm_rewrite_tac(@list.List([negate_neg()]))
  let t105 = @tactics.exists_tac(@term_syntax.parse_term("op_tilde_tilde((p : Form))"))
  let t104 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t108 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([literal()])), @tactics.strip_tac), t104), t105), t106), t107)])
  let t156 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∃ p : Form, literal(p) && IN(p, UNIONS((hyps : ((Form) -> Bool) -> Bool))) && IN(op_tilde_tilde(p), UNIONS(hyps))"), fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s102 = @tactics.mp_tac(x101)
    fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s102(x103)
    }
  }), t108), t110), t111), t112), t113), t114), @tactics.strip_tac), t123), t124), t125), t126), @tactics.gen_tac), t127), t134), t138), t139), t140), t144), t145), t146), t147), @tactics.disch_tac), t151), t152), t153), @tactics.strip_tac), t154), t155), @tactics.all_tac])
  let t99 = @tactics.x_choose_then(@term_syntax.parse_term("(p : Form)"))(@tactics.strip_assume_tac)
  let t100 = @tactics.subgoal_then(@term_syntax.parse_term("∃ p : Form, atom(p) && IN(p, UNIONS((hyps : ((Form) -> Bool) -> Bool))) && IN(op_tilde_tilde(p), UNIONS(hyps))"), t99)
  let t98 = @list.List([@meson.asm_meson_tac(@list.List([clause(), @sets.finite_unions()])), @tactics.all_tac])
  let t97 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE(UNIONS((hyps : ((Form) -> Bool) -> Bool)))"), fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s95 = @tactics.assume_tac(x94)
    fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s95(x96)
    }
  })
  let t93 = @list.List([@simp.asm_rewrite_tac(@list.List([@fol_prop.psatisfiable(), @sets.image_clauses(), @sets.not_in_empty()])), @tactics.all_tac])
  let t92 = @class.asm_cases_tac(@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool) == {}"))
  let t91 = @list.List([@simp.asm_simp_tac(@list.List([presproof_rules()])), @tactics.all_tac])
  let t90 = @class.asm_cases_tac(@term_syntax.parse_term("IN({}, (hyps : ((Form) -> Bool) -> Bool))"))
  let t89 = @tactics.x_gen_tac(@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"))
  let t88 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t87 = @tactics.match_mp_tac(@arith.num_wf())
  let t86 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ hyps : ((Form) -> Bool) -> Bool, FINITE(hyps) && CARD(UNIONS(hyps)) == n && (∀ cl : (Form) -> Bool, IN(cl, hyps) → clause(cl)) && !psatisfiable(IMAGE(interp, hyps)) → presproof(hyps, {})"), fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x84
    @meson.meson_tac(@list.List([th]))
  })
  let t428 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([image_clause()])), t86), t87), t88), @tactics.disch_tac), t89), t90), t91), t92), t93), @tactics.strip_tac), t97), t98), t100), t156), t165), t166), t167), t168), t169), t170), t175), t176), t183), t184), @tactics.conj_tac), t189), @tactics.conj_tac), t201), @tactics.conj_tac), t208), @tactics.conj_tac), t220), @tactics.disch_tac), t221), t222), t223), t224), t225), t226), t227), t228), t229), @tactics.disch_tac), t230), t310), t317), t318), t319), t320), t402), t409), t410), t411), t412), t413), t420), t421), t422), t423), @tactics.conj_tac), t427)
  presproof_refutation_complete_finite_c.set(@tactics.prove(@term_syntax.parse_term("FINITE((hyps : ((Form) -> Bool) -> Bool)) && (∀ cl : (Form) -> Bool, IN(cl, hyps) → clause(cl)) && !psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, hyps)}) → presproof(hyps, {})"), t428))
}

///|
let presproof_refutation_complete_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRESPROOF_REFUTATION_COMPLETE_FINITE")

///|
/// `PRESPROOF_REFUTATION_COMPLETE_FINITE`
pub fn presproof_refutation_complete_finite() -> @kernel.Thm {
  presproof_refutation_complete_finite_c.get()
}

///|
/// PRESPROOF_REFUTATION_COMPLETE
fn step_26() -> Unit raise {
  let t455 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfiable_mono(), @class.taut(@term_syntax.parse_term("((b : Bool) → !(c : Bool) → !(a : Bool)) == (a && b → c)"))]))
  let t453 = @term_syntax.parse_term("SUBSET((t : (Form) -> Bool), {interp((cl : (Form) -> Bool)) | IN(cl, (h : ((Form) -> Bool) -> Bool))})")
  let t454 = @tactics.map_every(fn(x450 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s451 = @tactics.undisch_tac(x450)
    fn(x452 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s451(x452)
    }
  }, @list.List([@term_syntax.parse_term("!psatisfiable((t : (Form) -> Bool))"), t453]))
  let t449 = @list.List([@meson.asm_meson_tac(@list.List([@sets.subset()])), @tactics.all_tac])
  let t448 = @simp.asm_rewrite_tac(@list.List([]))
  let t447 = @tactics.match_mp_tac(presproof_refutation_complete_finite())
  let t446 = @tactics.repeat_tac(@tactics.strip_tac)
  let t445 = @simp.simp_tac(@list.List([]))
  let t444 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t442 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(image_clause())]))
  let t441 = @tactics.match_mp_tac(@sets.finite_subset_image_imp())
  let t443 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([image_clause()])), t441), t442), @tactics.all_tac])
  let t440 = @tactics.subgoal_then(@term_syntax.parse_term("∃ h : ((Form) -> Bool) -> Bool, FINITE(h) && SUBSET(h, (hyps : ((Form) -> Bool) -> Bool)) && SUBSET((t : (Form) -> Bool), {interp((cl : (Form) -> Bool)) | IN(cl, h)})"), fn(x437 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s438 = @tactics.mp_tac(x437)
    fn(x439 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s438(x439)
    }
  })
  let t436 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t433 = @drule.match_mp(unpsatisfiable_finite_subset())
  let t435 = @tactics.first_assum(fn(x434 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s431 = @tactics.mp_tac(x430)
      fn(x432 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s431(x432)
      }
    })(t433(x434))
  })
  let t429 = @tactics.match_mp_tac(presproof_mono())
  let t456 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t429), t435), t436), t440), t443), t444), t445), t446), t447), t448), @tactics.conj_tac), t449), t454), t455)
  presproof_refutation_complete_c.set(@tactics.prove(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → clause(cl)) && !psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, hyps)}) → presproof(hyps, {})"), t456))
}

///|
let presproof_refutation_complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRESPROOF_REFUTATION_COMPLETE")

///|
/// `PRESPROOF_REFUTATION_COMPLETE`
pub fn presproof_refutation_complete() -> @kernel.Thm {
  presproof_refutation_complete_c.get()
}

///|
/// Logic/resolution.ml:417
fn step_27() -> Unit raise {
  @printer.parse_as_infix("instance_of", (12L, "right"))
}

///|
/// instance_of
fn step_28() -> Unit raise {
  instance_of_c.set(@pair.new_definition(@term_syntax.parse_term("(instance_of : ((Form) -> Bool, (Form) -> Bool) -> Bool)((cl1 : (Form) -> Bool), (cl2 : (Form) -> Bool)) == (∃ i : (Num) -> Term, cl1 == IMAGE(formsubst(i), cl2))")))
}

///|
let instance_of_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("instance_of")

///|
/// `instance_of`
pub fn instance_of() -> @kernel.Thm {
  instance_of_c.get()
}

///|
/// FVS
fn step_29() -> Unit raise {
  fvs_c.set(@pair.new_definition(@term_syntax.parse_term("(FVS : ((Form) -> Bool, Num) -> Bool)((cl : (Form) -> Bool)) == UNIONS({FV((p : Form)) | IN(p, cl)})")))
}

///|
let fvs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FVS")

///|
/// `FVS`
pub fn fvs() -> @kernel.Thm {
  fvs_c.get()
}

///|
/// NEGATIVE_FORMSUBST
fn step_30() -> Unit raise {
  let t465 = @simp.rewrite_tac(@list.List([@fol.formsubst(), @pair.let_def(), @pair.let_end_def(), @fol.form_distinct()]))
  let t464 = @tactics.match_mp_tac(@fol.form_induction())
  let t462 = @term_syntax.parse_term("(r : Form)")
  let t463 = @tactics.spec_tac(@term_syntax.parse_term("(r : Form)"), t462)
  let t461 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Form)"))
  let t460 = @simp.simp_tac(@list.List([@fol.form_inj(), @theorems.left_exists_and_thm(), @equal.gsym(@theorems.exists_refl())]))
  let t459 = @simp.rewrite_tac(@list.List([@fol.form_distinct()]))
  let t458 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t457 = @simp.rewrite_tac(@list.List([negative(), @fol.form_distinct(), @fol.not_def(), @fol.formsubst()]))
  let t466 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t457), t458), t459), t460), @tactics.gen_tac), t461), @tactics.strip_tac), t463), t464), t465)
  negative_formsubst_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, negative(formsubst((i : (Num) -> Term), p)) == negative(p)"), t466))
}

///|
let negative_formsubst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEGATIVE_FORMSUBST")

///|
/// `NEGATIVE_FORMSUBST`
pub fn negative_formsubst() -> @kernel.Thm {
  negative_formsubst_c.get()
}

///|
/// FORMSUBST_NEGATE
fn step_31() -> Unit raise {
  let t477 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.form_inj(), @fol.formsubst()]))
  let t473 = @simp.gen_rewrite_rule(fn(x472 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x472
  }, @list.List([negative()]))
  let t474 = @tactics.x_choose_then(@term_syntax.parse_term("(q : Form)"))(fn(x469 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s470 = @tactics.subst1_tac(x469)
    fn(x471 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s470(x471)
    }
  })
  let t476 = @tactics.first_assum(fn(x475 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t474(t473(x475))
  })
  let t468 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.formsubst()]))
  let t467 = @simp.rewrite_tac(@list.List([negate(), negative_formsubst()]))
  let t478 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t467), @class.cond_cases_tac), t468), t476), t477)
  formsubst_negate_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ i : (Num) -> Term, formsubst(i, op_tilde_tilde(p)) == op_tilde_tilde(formsubst(i, p))"), t478))
}

///|
let formsubst_negate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORMSUBST_NEGATE")

///|
/// `FORMSUBST_NEGATE`
pub fn formsubst_negate() -> @kernel.Thm {
  formsubst_negate_c.get()
}

///|
/// FORMSUBST_ATOM
fn step_32() -> Unit raise {
  let t479 = @simp.rewrite_tac(@list.List([@fol.formsubst(), atom(), @pair.let_def(), @pair.let_end_def()]))
  let t480 = @tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t479)
  formsubst_atom_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ i : (Num) -> Term, atom(formsubst(i, p)) == atom(p)"), t480))
}

///|
let formsubst_atom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORMSUBST_ATOM")

///|
/// `FORMSUBST_ATOM`
pub fn formsubst_atom() -> @kernel.Thm {
  formsubst_atom_c.get()
}

///|
/// FORMSUBST_NOT
fn step_33() -> Unit raise {
  let t481 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.formsubst()]))
  formsubst_not_c.set(@tactics.prove(@term_syntax.parse_term("∀ i : (Num) -> Term, ∀ p : Form, formsubst(i, Not(p)) == Not(formsubst(i, p))"), t481))
}

///|
let formsubst_not_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORMSUBST_NOT")

///|
/// `FORMSUBST_NOT`
pub fn formsubst_not() -> @kernel.Thm {
  formsubst_not_c.get()
}

///|
/// NOT_NOT_ATOM
fn step_34() -> Unit raise {
  let t482 = @simp.rewrite_tac(@list.List([@fol.not_def(), atom(), @fol.form_inj()]))
  not_not_atom_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, !atom(Not(p))"), t482))
}

///|
let not_not_atom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOT_NOT_ATOM")

///|
/// `NOT_NOT_ATOM`
pub fn not_not_atom() -> @kernel.Thm {
  not_not_atom_c.get()
}

///|
/// FORMSUBST_LITERAL
fn step_35() -> Unit raise {
  let t492 = @meson.meson_tac(@list.List([formsubst_not(), formsubst_atom()]))
  let t491 = @simp.rewrite_tac(@list.List([@fol.formsubst(), @pair.let_def(), @pair.let_end_def(), @fol.form_distinct(), @fol.form_inj()]))
  let t490 = @tactics.match_mp_tac(@fol.form_induction())
  let t488 = @term_syntax.parse_term("(r : Form)")
  let t489 = @tactics.spec_tac(@term_syntax.parse_term("(r : Form)"), t488)
  let t486 = @term_syntax.parse_term("(r : Form)")
  let t487 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(s : Form)"), t486]))
  let t485 = @simp.rewrite_tac(@list.List([literal(), @fol.form_distinct(), atom(), @fol.not_def()]))
  let t484 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t483 = @simp.rewrite_tac(@list.List([@fol.formsubst()]))
  let t493 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t483), t484), t485), t487), @tactics.strip_tac), t489), t490), t491), t492)
  formsubst_literal_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ i : (Num) -> Term, literal(formsubst(i, p)) == literal(p)"), t493))
}

///|
let formsubst_literal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORMSUBST_LITERAL")

///|
/// `FORMSUBST_LITERAL`
pub fn formsubst_literal() -> @kernel.Thm {
  formsubst_literal_c.get()
}

///|
/// QFREE_NOT
fn step_36() -> Unit raise {
  let t494 = @simp.rewrite_tac(@list.List([@fol.not_def(), @prenex.qfree()]))
  qfree_not_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(Not(p)) == qfree(p)"), t494))
}

///|
let qfree_not_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QFREE_NOT")

///|
/// `QFREE_NOT`
pub fn qfree_not() -> @kernel.Thm {
  qfree_not_c.get()
}

///|
/// QFREE_ATOM
fn step_37() -> Unit raise {
  let t495 = @simp.rewrite_tac(@list.List([atom(), @prenex.qfree()]))
  let t496 = @tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t495)
  qfree_atom_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, atom(p) → qfree(p)"), t496))
}

///|
let qfree_atom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QFREE_ATOM")

///|
/// `QFREE_ATOM`
pub fn qfree_atom() -> @kernel.Thm {
  qfree_atom_c.get()
}

///|
/// QFREE_LITERAL
fn step_38() -> Unit raise {
  let t497 = @meson.meson_tac(@list.List([qfree_atom(), qfree_not()]))
  let t498 = @tactics.then_tac(@simp.rewrite_tac(@list.List([literal()])), t497)
  qfree_literal_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, literal(p) → qfree(p)"), t498))
}

///|
let qfree_literal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QFREE_LITERAL")

///|
/// `QFREE_LITERAL`
pub fn qfree_literal() -> @kernel.Thm {
  qfree_literal_c.get()
}

///|
/// QFREE_NEGATE
fn step_39() -> Unit raise {
  let t508 = @simp.rewrite_tac(@list.List([qfree_not(), @fol.not_def(), @fol.form_inj()]))
  let t504 = @simp.gen_rewrite_rule(fn(x503 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x503
  }, @list.List([negative()]))
  let t505 = @tactics.choose_then(fn(x500 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s501 = @tactics.subst1_tac(x500)
    fn(x502 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s501(x502)
    }
  })
  let t507 = @tactics.first_assum(fn(x506 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t505(t504(x506))
  })
  let t499 = @simp.rewrite_tac(@list.List([qfree_not()]))
  let t509 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([negate()]))), @class.cond_cases_tac), t499), t507), t508)
  qfree_negate_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(op_tilde_tilde(p)) == qfree(p)"), t509))
}

///|
let qfree_negate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QFREE_NEGATE")

///|
/// `QFREE_NEGATE`
pub fn qfree_negate() -> @kernel.Thm {
  qfree_negate_c.get()
}

///|
/// LIFTING_LEMMA
fn step_40() -> Unit raise {
  let t632 = @meson.meson_tac(@list.List([]))
  let t631 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @trivia.o_thm()]))
  let t630 = @simp.abbrev_tac(@term_syntax.parse_term("(s : (Form) -> Bool) == UNION(DIFF((A : (Form) -> Bool), (A1 : (Form) -> Bool)), DIFF((B : (Form) -> Bool), (B1 : (Form) -> Bool)))"))
  let t628 = @meson.asm_meson_tac(@list.List([qfree_literal()]))
  let t629 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_diff()])), t628), @tactics.all_tac])
  let t627 = @tactics.subgoal_then(@term_syntax.parse_term("∀ q : Form, IN(q, UNION(DIFF((A : (Form) -> Bool), (A1 : (Form) -> Bool)), DIFF((B : (Form) -> Bool), (B1 : (Form) -> Bool)))) → formsubst((k : (Num) -> Term), formsubst((j : (Num) -> Term), q)) == formsubst((i : (Num) -> Term), q)"), fn(x624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s625 = @tactics.mp_tac(x624)
    fn(x626 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s625(x626)
    }
  })
  let t623 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.image_union())]))
  let t621 = @meson.meson_tac(@list.List([]))
  let t620 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_delete(), @sets.in_diff(), @sets.in_elim_thm()]))
  let t622 = @list.List([@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("B1"), t620), t621), @tactics.all_tac])
  let t619 = @tactics.subgoal_then(@term_syntax.parse_term("DELETE(IMAGE(formsubst((i : (Num) -> Term)), (B : (Form) -> Bool)), op_tilde_tilde((p : Form))) == IMAGE(formsubst(i), DIFF(B, (B1 : (Form) -> Bool)))"), fn(x616 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s617 = @tactics.subst1_tac(x616)
    fn(x618 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s617(x618)
    }
  })
  let t614 = @meson.meson_tac(@list.List([]))
  let t613 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_delete(), @sets.in_diff(), @sets.in_elim_thm()]))
  let t615 = @list.List([@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("A1"), t613), t614), @tactics.all_tac])
  let t612 = @tactics.subgoal_then(@term_syntax.parse_term("DELETE(IMAGE(formsubst((i : (Num) -> Term)), (A : (Form) -> Bool)), (p : Form)) == IMAGE(formsubst(i), DIFF(A, (A1 : (Form) -> Bool)))"), fn(x609 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s610 = @tactics.subst1_tac(x609)
    fn(x611 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s610(x611)
    }
  })
  let t608 = @simp.rewrite_tac(@list.List([@sets.image_union(), @equal.gsym(@sets.image_o()), resolve()]))
  let t607 = @tactics.map_every(@fol.expand_tac, @list.List(["A'", "B'"]))
  let t606 = @tactics.exists_tac(@term_syntax.parse_term("(k : (Num) -> Term)"))
  let t605 = @simp.asm_rewrite_tac(@list.List([instance_of()]))
  let t604 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : (Num) -> Term)"))(fn(x603 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s601 = @tactics.assume_tac(x600)
      fn(x602 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s601(x602)
      }
    })(@equal.gsym(x603))
  }))
  let t599 = @simp.asm_rewrite_tac(@list.List([]))
  let t595 = @term_syntax.parse_term("(i : (Num) -> Term)")
  let t598 = @tactics.disch_then(fn(x597 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x592 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s593 = @tactics.mp_tac(x592)
      fn(x594 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s593(x594)
      }
    })(((x596 : @kernel.Thm) => @bool.spec(t595, x596))(x597))
  })
  let t591 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x585 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s586 = @tactics.assume_tac(x585)
    fn(x587 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s586(x587)
    }
  }, fn(x588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s589 = @tactics.mp_tac(x588)
    fn(x590 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s589(x590)
    }
  }))
  let t584 = @simp.rewrite_tac(@list.List([@unif.ismgu_v1()]))
  let t583 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : (Num) -> Term)"))
  let t577 = @simp.asm_rewrite_tac(@list.List([]))
  let t578 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : (Num) -> Term)")), t577)
  let t576 = @meson.meson_tac(@list.List([]))
  let t575 = @simp.rewrite_tac(@list.List([@sets.in_image()]))
  let t574 = @fol.expand_tac("B'")
  let t573 = @tactics.undisch_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (B' : (Form) -> Bool))"))
  let t572 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.not_in_empty()]))
  let t579 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("B1"), t572), t573), t574), t575), t576)
  let t571 = @meson.meson_tac(@list.List([]))
  let t570 = @simp.rewrite_tac(@list.List([@sets.in_image()]))
  let t569 = @fol.expand_tac("A'")
  let t568 = @tactics.undisch_tac(@term_syntax.parse_term("IN((p : Form), (A' : (Form) -> Bool))"))
  let t567 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.not_in_empty()]))
  let t580 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("A1"), t567), t568), t569), t570), t571)
  let t566 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t581 = @tactics.then_tac(@fol.expand_tac("B1"), t566)
  let t565 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t582 = @list.List([@tactics.then_tac(@fol.expand_tac("A1"), t565), t581, t580, t579, t578, @tactics.all_tac])
  let t564 = @tactics.repeat_tac(@tactics.conj_tac)
  let t563 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) && (c : Bool) && (d : Bool) && (e : Bool) && (a && b && c && d → (f : Bool)) → a && b && c && d && e && f")))
  let t561 = @meson.asm_meson_tac(@list.List([negate_negate(), formsubst_literal()]))
  let t560 = @simp.asm_rewrite_tac(@list.List([formsubst_negate()]))
  let t559 = @tactics.repeat_tac(@tactics.strip_tac)
  let t558 = @simp.rewrite_tac(@list.List([@unif.unifies_def(), @sets.in_union(), @sets.in_elim_thm()]))
  let t562 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@fol.expand_tac, @list.List(["A1", "B1"])), t558), t559), t560), t561), @tactics.all_tac])
  let t557 = @tactics.subgoal_then(@term_syntax.parse_term("Unifies((i : (Num) -> Term), UNION((A1 : (Form) -> Bool), {op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))}))"), fn(x554 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s555 = @tactics.assume_tac(x554)
    fn(x556 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s555(x556)
    }
  })
  let t552 = @term_syntax.parse_term("(B1 : (Form) -> Bool)")
  let t553 = @tactics.map_every(fn(x549 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s550 = @tactics.exists_tac(x549)
    fn(x551 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s550(x551)
    }
  }, @list.List([@term_syntax.parse_term("(A1 : (Form) -> Bool)"), t552]))
  let t548 = @simp.abbrev_tac(@term_syntax.parse_term("(B1 : (Form) -> Bool) == {(r : Form) | IN(r, (B : (Form) -> Bool)) && formsubst((i : (Num) -> Term), r) == op_tilde_tilde((p : Form))}"))
  let t547 = @simp.abbrev_tac(@term_syntax.parse_term("(A1 : (Form) -> Bool) == {(q : Form) | IN(q, (A : (Form) -> Bool)) && formsubst((i : (Num) -> Term), q) == (p : Form)}"))
  let t543 = @meson.asm_meson_tac(@list.List([]))
  let t542 = @simp.rewrite_tac(@list.List([fvs(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t541 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.not_in_empty()]))
  let t540 = @tactics.undisch_tac(@term_syntax.parse_term("INTER(FVS((A : (Form) -> Bool)), FVS((B : (Form) -> Bool))) == {}"))
  let t544 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("!IN((x : Num), FVS((A : (Form) -> Bool)))"), fn(x538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x538
    @simp.rewrite_tac(@list.List([th_1]))
  }), t540), t541), t542), t543)
  let t537 = @meson.asm_meson_tac(@list.List([]))
  let t536 = @simp.rewrite_tac(@list.List([fvs(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t545 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("IN((x : Num), FVS((A : (Form) -> Bool)))"), fn(x534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x534
    @simp.rewrite_tac(@list.List([th]))
  }), t536), t537), t544])
  let t533 = @simp.rewrite_tac(@list.List([]))
  let t532 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t531 = @tactics.match_mp_tac(@fol.formsubst_valuation())
  let t530 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool) == (a' : Bool)) → (a && b) == (a' && b)")))
  let t529 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Form)"))
  let t528 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t527 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Form)"))
  let t526 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image()]))
  let t525 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num) => if IN(x, FVS((A : (Form) -> Bool))) { (ia : (Num) -> Term)(x) } else { (ib : (Num) -> Term)(x) }"))
  let t524 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(ib : (Num) -> Term)"))(fn(x521 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s522 = @tactics.subst1_tac(x521)
    fn(x523 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s522(x523)
    }
  }))
  let t520 = @simp.rewrite_tac(@list.List([instance_of()]))
  let t519 = @tactics.undisch_tac(@term_syntax.parse_term("instance_of((B' : (Form) -> Bool), (B : (Form) -> Bool))"))
  let t518 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(ia : (Num) -> Term)"))(fn(x515 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s516 = @tactics.subst1_tac(x515)
    fn(x517 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s516(x517)
    }
  }))
  let t514 = @simp.rewrite_tac(@list.List([instance_of()]))
  let t546 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("instance_of((A' : (Form) -> Bool), (A : (Form) -> Bool))")), t514), t518), t519), t520), t524), t525), t526), @tactics.conj_tac), t527), @tactics.ap_term_tac), t528), t529), t530), @tactics.disch_tac), @tactics.ap_term_tac), t531), t532), @tactics.disch_tac), t533), t545), @tactics.all_tac])
  let t512 = @tactics.x_choose_then(@term_syntax.parse_term("(i : (Num) -> Term)"))(fn(x511 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x511))
  })
  let t513 = @tactics.subgoal_then(@term_syntax.parse_term("∃ i : (Num) -> Term, (A' : (Form) -> Bool) == IMAGE(formsubst(i), (A : (Form) -> Bool)) && (B' : (Form) -> Bool) == IMAGE(formsubst(i), (B : (Form) -> Bool))"), t512)
  let t510 = @tactics.repeat_tac(@tactics.strip_tac)
  let t633 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([clause()])), t510), t513), t546), t547), t548), t553), t557), t562), t563), t564), t582), @tactics.strip_tac), t583), t584), t591), t598), t599), t604), t605), t606), t607), t608), t612), t615), t619), t622), t623), t627), t629), t630), t631), t632)
  lifting_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ B : (Form) -> Bool, ∀ A' : (Form) -> Bool, ∀ B' : (Form) -> Bool, ∀ C' : (Form) -> Bool, ∀ p : Form, clause(A) && clause(B) && INTER(FVS(A), FVS(B)) == {} && instance_of(A', A) && instance_of(B', B) && IN(p, A') && IN(op_tilde_tilde(p), B') && C' == resolve(p, A', B') → (∃ A1 : (Form) -> Bool, ∃ B1 : (Form) -> Bool, SUBSET(A1, A) && SUBSET(B1, B) && !(A1 == {}) && !(B1 == {}) && (∃ i : (Num) -> Term, Unifies(i, UNION(A1, {op_tilde_tilde((l : Form)) | IN(l, B1)}))) && (∀ j : (Num) -> Term, ismgu(UNION(A1, {op_tilde_tilde((l : Form)) | IN(l, B1)}), j) → instance_of(C', IMAGE(formsubst(j), UNION(DIFF(A, A1), DIFF(B, B1))))))"), t633))
}

///|
let lifting_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LIFTING_LEMMA")

///|
/// `LIFTING_LEMMA`
pub fn lifting_lemma() -> @kernel.Thm {
  lifting_lemma_c.get()
}

///|
/// FVS_CLAUSE_FINITE
fn step_41() -> Unit raise {
  let t644 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm(), @fol.fv_finite()]))
  let t643 = @meson.meson_tac(@list.List([]))
  let t642 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_elim_thm()]))
  let t641 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t640 = @list.List([@simp.asm_simp_tac(@list.List([@sets.finite_image()])), @tactics.all_tac])
  let t645 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("FINITE(IMAGE(FV, (cl : (Form) -> Bool)))"), fn(x637 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s638 = @tactics.mp_tac(x637)
    fn(x639 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s638(x639)
    }
  }), t640), t641), @tactics.ap_term_tac), t642), t643), t644])
  let t635 = @bool.spec_all(@sets.finite_finite_unions())
  let t636 = @tactics.match_mp_tac(@drule.match_mp(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → a && c → b")))(t635))
  let t634 = @tactics.repeat_tac(@tactics.strip_tac)
  let t646 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([clause(), fvs()])), t634), t636), @tactics.conj_tac), t645)
  fvs_clause_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, clause(cl) → FINITE(FVS(cl))"), t646))
}

///|
let fvs_clause_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FVS_CLAUSE_FINITE")

///|
/// `FVS_CLAUSE_FINITE`
pub fn fvs_clause_finite() -> @kernel.Thm {
  fvs_clause_finite_c.get()
}

///|
/// RENAME_AWAY
fn step_42() -> Unit raise {
  let t647 = @sets.set_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(INTER(UNIONS((s : ((_) -> Bool) -> Bool)), (y : (_) -> Bool)) == {}) == (∀ x : (_) -> Bool, IN(x, s) → INTER(x, y) == {})"), t647)
  let t716 = @int.arith_rule(@term_syntax.parse_term("(y : Num) < 2 * (N : Num) → y - N < N"))
  let t717 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) + (N : Num) < N)")), t716]))
  let t715 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@fol.fvt(), @sets.in_insert(), @sets.not_in_empty()]))))
  let t714 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(y : Num)"))(fn(x711 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s712 = @tactics.mp_tac(x711)
    fn(x713 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s712(x713)
    }
  }))
  let t710 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x704 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s705 = @tactics.mp_tac(x704)
    fn(x706 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s705(x706)
    }
  }, fn(x707 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s708 = @tactics.assume_tac(x707)
    fn(x709 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s708(x709)
    }
  }))
  let t703 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t702 = @simp.rewrite_tac(@list.List([@fol.formsubst_fv()]))
  let t701 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t700 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.not_in_empty()]))
  let t698 = @meson.asm_meson_tac(@list.List([]))
  let t697 = @simp.rewrite_tac(@list.List([fvs(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t696 = @tactics.first_assum(@tactics.match_mp_tac)
  let t699 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t696), t697), t698), @tactics.all_tac])
  let t695 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, IN(x, FV((r : Form))) → x < (N : Num)"), fn(x692 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s693 = @tactics.assume_tac(x692)
    fn(x694 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s693(x694)
    }
  })
  let t691 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Form)"))
  let t690 = @simp.simp_tac(@list.List([@sets.in_image(), @theorems.left_and_exists_thm(), @sets.in_elim_thm(), @theorems.left_imp_exists_thm()]))
  let t689 = @simp.rewrite_tac(@list.List([fvs(), lemma]))
  let t687 = @tactics.pop_assum_list(fn(x686 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x682 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s683 = @tactics.mp_tac(x682)
      fn(x684 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s683(x684)
      }
    })(((x685 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x685))(x686))
  })
  let t681 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@arith.add_sub()]))))
  let t680 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.rewrite_tac(@list.List([@fol.termsubst()]))))
  let t679 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t677 = @simp.rewrite_tac(@list.List([@fol.termsubst(), @trivia.o_thm()]))
  let t676 = @tactics.match_mp_tac(@fol.termsubst_valuation())
  let t675 = @simp.gen_rewrite_tac(fn(x672 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s673 = @equal.rand_conv(x672)
    fn(x674 : @kernel.Term) -> @kernel.Thm raise {
      s673(x674)
    }
  }, @list.List([@equal.gsym(@fol.termsubst_triv())]))
  let t671 = @simp.rewrite_tac(@list.List([@fol.termsubst_termsubst()]))
  let t670 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), @trivia.i_def()]))
  let t669 = @simp.rewrite_tac(@list.List([]))
  let t668 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num) => if x < (N : Num) { V(x + N) } else { if x < 2 * N { V(x - N) } else { V(x) } }"))
  let t688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@unif.renaming()])), t668), t669), t670), t671), @tactics.gen_tac), t675), t676), @tactics.gen_tac), @tactics.disch_tac), t677), t679), t680), t681), @tactics.ap_term_tac), t687), @int.arith_tac), @tactics.all_tac])
  let t667 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num) => if x < (N : Num) { V(x + N) } else { if x < 2 * N { V(x - N) } else { V(x) } }"))
  let t664 = @term_syntax.parse_term("(N : Num)")
  let t666 = @tactics.disch_then((x665 : @kernel.Thm) => @tactics.x_choose_tac(t664, x665))
  let t662 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Num) < (a : Num) → x < a + ((b : Num) + 1)) && b < a + (b + 1)"))]))
  let t661 = @simp.rewrite_tac(@list.List([@sets.in_insert()]))
  let t660 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t659 = @tactics.match_mp_tac(@sets.finite_induct())
  let t657 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t658 = @tactics.spec_tac(@term_syntax.parse_term("UNION((s : (Num) -> Bool), FVS((cl : (Form) -> Bool)))"), t657)
  let t656 = @list.List([@simp.asm_simp_tac(@list.List([@sets.finite_union(), fvs_clause_finite()])), @tactics.all_tac])
  let t655 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE(UNION((s : (Num) -> Bool), FVS((cl : (Form) -> Bool))))"), fn(x652 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s653 = @tactics.mp_tac(x652)
    fn(x654 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s653(x654)
    }
  })
  let t663 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_union())])), t655), t656), t658), t659), t660), t661), t662), @tactics.all_tac])
  let t651 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, ∀ x : Num, IN(x, (s : (Num) -> Bool)) || IN(x, FVS((cl : (Form) -> Bool))) → x < n"), fn(x648 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s649 = @tactics.mp_tac(x648)
    fn(x650 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s649(x650)
    }
  })
  let t718 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t651), t663), t666), t667), @tactics.conj_tac), t688), t689), t690), @tactics.gen_tac), @tactics.gen_tac), t691), @tactics.strip_tac), t695), t699), t700), t701), t702), t703), t710), t714), t715), t717)
  rename_away_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, ∀ s : (Num) -> Bool, FINITE(s) && clause(cl) → (∃ i : (Num) -> Term, renaming(i) && INTER(FVS(IMAGE(formsubst(i), cl)), s) == {})"), t718))
}

///|
let rename_away_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RENAME_AWAY")

///|
/// `RENAME_AWAY`
pub fn rename_away() -> @kernel.Thm {
  rename_away_c.get()
}

///|
/// rename
fn step_43() -> Unit raise {
  let t719 = @simp.rewrite_rule(@list.List([@class.right_imp_exists_thm(), @class.skolem_thm()]))(rename_away())
  rename_c.set(@nums.new_specification(@list.List(["rename"]))(t719))
}

///|
let rename_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("rename")

///|
/// `rename`
pub fn rename() -> @kernel.Thm {
  rename_c.get()
}

///|
let resproof_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("resproof_RULES")

///|
/// `resproof_RULES`
pub fn resproof_rules() -> @kernel.Thm {
  resproof_rules_c.get()
}

///|
let resproof_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("resproof_INDUCT")

///|
/// `resproof_INDUCT`
pub fn resproof_induct() -> @kernel.Thm {
  resproof_induct_c.get()
}

///|
let resproof_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("resproof_CASES")

///|
/// `resproof_CASES`
pub fn resproof_cases() -> @kernel.Thm {
  resproof_cases_c.get()
}

///|
/// resproof_RULES, resproof_INDUCT, resproof_CASES
fn step_44() -> Unit raise {
  let (resproof_rules, resproof_induct, resproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → (resproof : (((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)(hyps, cl)) && (∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, ∀ cl2' : (Form) -> Bool, ∀ ps1 : (Form) -> Bool, ∀ ps2 : (Form) -> Bool, ∀ i : (Num) -> Term, resproof(hyps, cl1) && resproof(hyps, cl2) && IMAGE(formsubst(rename(cl2, FVS(cl1))), cl2) == cl2' && SUBSET(ps1, cl1) && SUBSET(ps2, cl2') && !(ps1 == {}) && !(ps2 == {}) && (∃ i : (Num) -> Term, Unifies(i, UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)}))) && mgu(UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)})) == i → resproof(hyps, IMAGE(formsubst(i), UNION(DIFF(cl1, ps1), DIFF(cl2', ps2)))))"))
  resproof_rules_c.set(resproof_rules)
  resproof_induct_c.set(resproof_induct)
  resproof_cases_c.set(resproof_cases)
}

///|
/// PHOLDS_FORMSUBST
fn step_45() -> Unit raise {
  let t720 = @simp.simp_tac(@list.List([@trivia.o_thm(), @prenex.qfree(), @fol_prop.pholds(), @fol.formsubst()]))
  let t721 = @tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t720)
  pholds_formsubst_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ i : (Num) -> Term, ∀ d : (Form) -> Bool, qfree(p) → pholds(d, formsubst(i, p)) == pholds(o(d, formsubst(i)), p)"), t721))
}

///|
let pholds_formsubst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_FORMSUBST")

///|
/// `PHOLDS_FORMSUBST`
pub fn pholds_formsubst() -> @kernel.Thm {
  pholds_formsubst_c.get()
}

///|
/// QFREE_INTERP
fn step_46() -> Unit raise {
  let t731 = @meson.asm_meson_tac(@list.List([]))
  let t730 = @simp.rewrite_tac(@list.List([@lists.mem(), @lists.itlist(), @fol.or_def(), @prenex.qfree()]))
  let t728 = @term_syntax.parse_term("(l : List[Form])")
  let t729 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set((cl : (Form) -> Bool))"), t728)
  let t727 = @list.List([@meson.asm_meson_tac(@list.List([@sets.mem_list_of_set(), qfree_literal()])), @tactics.all_tac])
  let t726 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, MEM(p, list_of_set((cl : (Form) -> Bool))) → qfree(p)"), fn(x723 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s724 = @tactics.mp_tac(x723)
    fn(x725 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s724(x725)
    }
  })
  let t722 = @tactics.repeat_tac(@tactics.strip_tac)
  let t732 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([clause(), interp()])), t722), t726), t727), t729), @lists.list_induct_tac), t730), t731)
  qfree_interp_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, clause(cl) → qfree(interp(cl))"), t732))
}

///|
let qfree_interp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QFREE_INTERP")

///|
/// `QFREE_INTERP`
pub fn qfree_interp() -> @kernel.Thm {
  qfree_interp_c.get()
}

///|
/// PHOLDS_INTERP_IMAGE
fn step_47() -> Unit raise {
  let t739 = @meson.asm_meson_tac(@list.List([pholds_formsubst(), qfree_literal()]))
  let t738 = @simp.rewrite_tac(@list.List([@sets.in_image()]))
  let t737 = @simp.asm_simp_tac(@list.List([pholds_interp(), qfree_literal(), @sets.finite_image()]))
  let t736 = @simp.asm_simp_tac(@list.List([qfree_interp(), pholds_formsubst()]))
  let t733 = @simp.rewrite_rule(@list.List([clause()]))
  let t735 = @tactics.first_assum(fn(x734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t733(x734))
  })
  let t740 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t735), t736), t737), t738), t739)
  pholds_interp_image_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, ∀ v : (Num) -> Term, ∀ d : (Form) -> Bool, clause(cl) → pholds(d, interp(IMAGE(formsubst(v), cl))) == pholds(d, formsubst(v, interp(cl)))"), t740))
}

///|
let pholds_interp_image_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_INTERP_IMAGE")

///|
/// `PHOLDS_INTERP_IMAGE`
pub fn pholds_interp_image() -> @kernel.Thm {
  pholds_interp_image_c.get()
}

///|
/// IMAGE_FORMSUBST_CLAUSE
fn step_48() -> Unit raise {
  let t741 = @meson.meson_tac(@list.List([formsubst_literal()]))
  let t742 = @tactics.then_tac(@simp.simp_tac(@list.List([clause(), @sets.in_image(), @sets.finite_image()])), t741)
  image_formsubst_clause_c.set(@tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Term, ∀ cl : (Form) -> Bool, clause(cl) → clause(IMAGE(formsubst(v), cl))"), t742))
}

///|
let image_formsubst_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMAGE_FORMSUBST_CLAUSE")

///|
/// `IMAGE_FORMSUBST_CLAUSE`
pub fn image_formsubst_clause() -> @kernel.Thm {
  image_formsubst_clause_c.get()
}

///|
/// INSTANCE_OF_EMPTY
fn step_49() -> Unit raise {
  let t743 = @meson.meson_tac(@list.List([]))
  let t744 = @tactics.then_tac(@simp.rewrite_tac(@list.List([instance_of(), @sets.extension(), @sets.not_in_empty(), @sets.in_image()])), t743)
  instance_of_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, instance_of({}, cl) → cl == {}"), t744))
}

///|
let instance_of_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INSTANCE_OF_EMPTY")

///|
/// `INSTANCE_OF_EMPTY`
pub fn instance_of_empty() -> @kernel.Thm {
  instance_of_empty_c.get()
}

///|
/// RESPROOF_CLAUSE
fn step_50() -> Unit raise {
  let t745 = @sets.set_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("SUBSET(DIFF((s : (_) -> Bool), (t : (_) -> Bool)), s)"), t745)
  let t753 = @simp.asm_simp_tac(@list.List([formsubst_literal()]))
  let t752 = @tactics.repeat_tac(@tactics.strip_tac)
  let t751 = @simp.rewrite_tac(@list.List([@sets.in_image(), @sets.in_union(), @sets.in_diff()]))
  let t750 = @fol.expand_tac("cl2'")
  let t749 = @list.List([@meson.asm_meson_tac(@list.List([clause(), @sets.finite_image(), lemma, @sets.finite_subset()])), @tactics.all_tac])
  let t748 = @tactics.repeat_tac(@tactics.gen_tac)
  let t747 = @simp.rewrite_tac(@list.List([clause(), @sets.image_union(), @sets.finite_union()]))
  let t746 = @simp.asm_rewrite_tac(@list.List([]))
  let t754 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(resproof_induct())), t746), t747), t748), @tactics.strip_tac), @tactics.conj_tac), t749), t750), t751), t752), t753)
  resproof_clause_c.set(@tactics.prove(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → clause(cl)) → (∀ cl : (Form) -> Bool, resproof(hyps, cl) → clause(cl))"), t754))
}

///|
let resproof_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RESPROOF_CLAUSE")

///|
/// `RESPROOF_CLAUSE`
pub fn resproof_clause() -> @kernel.Thm {
  resproof_clause_c.get()
}

///|
/// RESOLUTION_COMPLETE
fn step_51() -> Unit raise {
  let t905 = @simp.asm_rewrite_tac(@list.List([]))
  let t904 = @tactics.exists_tac(@term_syntax.parse_term("(B : (Form) -> Bool)"))
  let t903 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(resproof_rules())))
  let t902 = @simp.asm_rewrite_tac(@list.List([]))
  let t901 = @tactics.disch_then(fn(x898 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x898
    let t900 = @tactics.exists_tac(@kernel.rand(@kernel.concl(th_1)))
    @tactics.then_tac(@tactics.assume_tac(th_1), t900)
  })
  let t893 = @meson.asm_meson_tac(@list.List([resproof_clause(), clause(), qfree_literal(), @sets.subset(), image_formsubst_clause(), qfree_negate()]))
  let t894 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_thm()])), t893)
  let t892 = @meson.asm_meson_tac(@list.List([resproof_clause(), clause(), @sets.finite_subset(), @sets.finite_image()]))
  let t890 = @meson.meson_tac(@list.List([]))
  let t891 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_elim_thm()])), t890), @tactics.all_tac])
  let t895 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))} == IMAGE(op_tilde_tilde, B1)"), fn(x887 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s888 = @tactics.subst1_tac(x887)
    fn(x889 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s888(x889)
    }
  }), t891), t892)
  let t896 = @list.List([@meson.asm_meson_tac(@list.List([resproof_clause(), clause(), @sets.finite_subset()])), t895, t894])
  let t886 = @tactics.repeat_tac(@tactics.conj_tac)
  let t885 = @simp.asm_rewrite_tac(@list.List([@sets.finite_union()]))
  let t897 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@unif.ismgu_mgu()), t885), t886), t896), @tactics.all_tac])
  let t884 = @simp.asm_rewrite_tac(@list.List([]))
  let t880 = @term_syntax.parse_term("mgu(UNION((A1 : (Form) -> Bool), {op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))}))")
  let t883 = @tactics.disch_then(fn(x882 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x877 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s878 = @tactics.mp_tac(x877)
      fn(x879 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s878(x879)
      }
    })(((x881 : @kernel.Thm) => @bool.spec(t880, x881))(x882))
  })
  let t876 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x870 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s871 = @tactics.assume_tac(x870)
    fn(x872 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s871(x872)
    }
  }, fn(x873 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s874 = @tactics.mp_tac(x873)
    fn(x875 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s874(x875)
    }
  })))
  let t868 = @tactics.x_choose_then(@term_syntax.parse_term("(B1 : (Form) -> Bool)"))(fn(x865 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s866 = @tactics.mp_tac(x865)
    fn(x867 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s866(x867)
    }
  })
  let t869 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(A1 : (Form) -> Bool)"))(t868))
  let t860 = @meson.asm_meson_tac(@list.List([resproof_clause(), clause(), qfree_literal()]))
  let t859 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @trivia.o_thm()]))
  let t858 = @simp.rewrite_tac(@list.List([@equal.gsym(@unif.formsubst_termsubst_lemma())]))
  let t854 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm()]))
  let t853 = @tactics.match_mp_tac(@lists.map_eq())
  let t852 = @tactics.repeat_tac(@tactics.strip_tac)
  let t855 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@fol.termsubst(), @fol.term_inj(), @trivia.o_thm(), @equal.gsym(@lists.map_o())])), t852), t853), t854)
  let t856 = @list.List([@simp.asm_rewrite_tac(@list.List([@fol.termsubst(), @equal.gsym(@fol.termsubst_termsubst()), @trivia.o_thm()])), t855])
  let t851 = @tactics.match_mp_tac(@fol.term_induct())
  let t857 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), t851), @tactics.conj_tac), t856), @tactics.all_tac])
  let t850 = @tactics.subgoal_then(@term_syntax.parse_term("termsubst((k : (Num) -> Term)) == o(termsubst(o(termsubst(k), (j : (Num) -> Term))), termsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))))"), fn(x847 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s848 = @tactics.mp_tac(x847)
    fn(x849 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s848(x849)
    }
  })
  let t846 = @tactics.exists_tac(@term_syntax.parse_term("o(termsubst((k : (Num) -> Term)), (j : (Num) -> Term))"))
  let t845 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.image_o())]))
  let t844 = @fol.expand_tac("C")
  let t843 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : (Num) -> Term)"))(fn(x840 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s841 = @tactics.subst1_tac(x840)
    fn(x842 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s841(x842)
    }
  }))
  let t839 = @simp.rewrite_tac(@list.List([instance_of()]))
  let t861 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("instance_of((B' : (Form) -> Bool), (B : (Form) -> Bool))")), t839), t843), t844), t845), t846), t850), t857), t858), t859), t860)
  let t838 = @simp.asm_rewrite_tac(@list.List([]))
  let t862 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.inter_comm()])), t838)
  let t863 = @meson.asm_meson_tac(@list.List([image_formsubst_clause(), resproof_clause()]))
  let t864 = @list.List([@meson.asm_meson_tac(@list.List([resproof_clause()])), t863, t862, t861, @tactics.all_tac])
  let t837 = @tactics.repeat_tac(@tactics.conj_tac)
  let t836 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : (Num) -> Term)"))(fn(x835 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x832 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s833 = @tactics.assume_tac(x832)
      fn(x834 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s833(x834)
      }
    })(@bool.conjunct1(x835))
  }))
  let t831 = @simp.gen_rewrite_tac(fn(x830 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x824 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s825 = @equal.land_conv(x824)
      fn(x826 : @kernel.Term) -> @kernel.Thm raise {
        s825(x826)
      }
    })((fn(x827 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s828 = @equal.top_depth_conv(x827)
      fn(x829 : @kernel.Term) -> @kernel.Thm raise {
        s828(x829)
      }
    })(x830))
  }, @list.List([@class.fun_eq_thm(), @trivia.o_thm(), @trivia.i_def(), @theorems.beta_thm()]))
  let t823 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x817 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s818 = @tactics.mp_tac(x817)
    fn(x819 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s818(x819)
    }
  }, fn(x820 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s821 = @tactics.assume_tac(x820)
    fn(x822 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s821(x822)
    }
  }))
  let t816 = @simp.asm_rewrite_tac(@list.List([@unif.renaming()]))
  let t815 = @list.List([@meson.asm_meson_tac(@list.List([fvs_clause_finite(), resproof_clause()])), @tactics.all_tac])
  let t813 = @term_syntax.parse_term("FVS((A : (Form) -> Bool))")
  let t814 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(B : (Form) -> Bool)"), t813]), rename()))
  let t812 = @simp.abbrev_tac(@term_syntax.parse_term("(C : (Form) -> Bool) == IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)"))
  let t806 = @term_syntax.parse_term("(p : Form)")
  let t807 = @term_syntax.parse_term("resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool))")
  let t808 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t809 = @term_syntax.parse_term("(A' : (Form) -> Bool)")
  let t810 = @term_syntax.parse_term("IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)")
  let t811 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t810, t809, t808, t807, t806]), lifting_lemma()))
  let t805 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(B : (Form) -> Bool)"))(@tactics.strip_assume_tac), @tactics.strip_assume_tac))
  let t804 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(A : (Form) -> Bool)"))(@tactics.strip_assume_tac), fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s802 = @tactics.mp_tac(x801)
    fn(x803 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s802(x803)
    }
  }))
  let t798 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t799 = @term_syntax.parse_term("(A' : (Form) -> Bool)")
  let t800 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t799, t798]))
  let t796 = @meson.meson_tac(@list.List([resproof_rules()]))
  let t797 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_image(), instance_of(), @sets.in_elim_thm()])), t796), @tactics.all_tac])
  let t795 = @tactics.match_mp_tac(presproof_induct())
  let t793 = @meson.meson_tac(@list.List([instance_of_empty()]))
  let t792 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (c : Bool)) → ((a : Bool) → b) → a → c")))
  let t789 = @term_syntax.parse_term("({} : (Form) -> Bool)")
  let t794 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x791 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x786 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s787 = @tactics.mp_tac(x786)
      fn(x788 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s787(x788)
      }
    })(((x790 : @kernel.Thm) => @bool.spec(t789, x790))(x791))
  }), t792), t793)])
  let t785 = @tactics.subgoal_then(@term_syntax.parse_term("∀ cl0 : (Form) -> Bool, presproof({IMAGE(formsubst(v), cl) | cl : (Form) -> Bool, v : (Num) -> Term | IN(cl, (hyps : ((Form) -> Bool) -> Bool))}, cl0) → (∃ cl : (Form) -> Bool, resproof(hyps, cl) && instance_of(cl0, cl))"), fn(x782 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s783 = @tactics.mp_tac(x782)
    fn(x784 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s783(x784)
    }
  })
  let t780 = @simp.asm_simp_tac(@list.List([image_formsubst_clause()]))
  let t781 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()])), t780), @tactics.all_tac])
  let t777 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(presproof_refutation_complete()))
  let t779 = @tactics.disch_then(fn(x778 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x774 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s775 = @tactics.mp_tac(x774)
      fn(x776 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s775(x776)
      }
    })(t777(x778))
  })
  let t772 = @meson.meson_tac(@list.List([]))
  let t771 = @simp.asm_simp_tac(@list.List([pholds_interp_image()]))
  let t770 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm(), @theorems.left_and_exists_thm(), @theorems.right_and_exists_thm(), @sets.in_image()]))
  let t769 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfies()]))
  let t768 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : (Form) -> Bool)"))
  let t767 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t766 = @tactics.first_x_assum(fn(x763 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x763
    let t765 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool)) → !a → !b")))
    @tactics.then_tac(@tactics.mp_tac(th), t765)
  })
  let t773 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol_prop.psatisfiable()])), t766), t767), t768), t769), t770), t771), t772), @tactics.all_tac])
  let t762 = @tactics.subgoal_then(@term_syntax.parse_term("!psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, {IMAGE(formsubst(v), cl) | cl : (Form) -> Bool, v : (Num) -> Term | IN(cl, (hyps : ((Form) -> Bool) -> Bool))})})"), fn(x759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s760 = @tactics.mp_tac(x759)
    fn(x761 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s760(x761)
    }
  })
  let t757 = @meson.asm_meson_tac(@list.List([qfree_interp()]))
  let t758 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_image()])), t757), @tactics.all_tac])
  let t756 = @simp.asm_rewrite_tac(@list.List([]))
  let t755 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool))"), @herbrand.herbrand_theorem()))
  let t906 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t755), t756), @tactics.ants_tac), t758), @tactics.disch_tac), t762), t773), t779), @tactics.ants_tac), t781), t785), t794), t795), @tactics.conj_tac), t797), t800), t804), t805), t811), t812), t814), @tactics.ants_tac), t815), t816), t823), t831), t836), @tactics.ants_tac), t837), t864), t869), t876), t883), t884), @tactics.ants_tac), t897), t901), t902), t903), t904), t905)
  resolution_complete_c.set(@tactics.prove(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → clause(cl)) && !(∃ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(IMAGE(interp, hyps)), M) && !(Dom(M) == {}) && satisfies(M, IMAGE(interp, hyps))) → resproof(hyps, {})"), t906))
}

///|
let resolution_complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RESOLUTION_COMPLETE")

///|
/// `RESOLUTION_COMPLETE`
pub fn resolution_complete() -> @kernel.Thm {
  resolution_complete_c.get()
}

///|
/// isaresolvent
fn step_52() -> Unit raise {
  isaresolvent_c.set(@pair.new_definition(@term_syntax.parse_term("(isaresolvent : ((Form) -> Bool, ((Form) -> Bool, (Form) -> Bool)) -> Bool)((cl : (Form) -> Bool), ((cl1 : (Form) -> Bool), (cl2 : (Form) -> Bool))) == LET((cl2' : (Form) -> Bool) => LET_END(∃ ps1 : (Form) -> Bool, ∃ ps2 : (Form) -> Bool, SUBSET(ps1, cl1) && SUBSET(ps2, cl2') && !(ps1 == {}) && !(ps2 == {}) && (∃ i : (Num) -> Term, Unifies(i, UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)}))) && LET((i : (Num) -> Term) => LET_END(cl == IMAGE(formsubst(i), UNION(DIFF(cl1, ps1), DIFF(cl2', ps2)))), mgu(UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)})))), IMAGE(formsubst(rename(cl2, FVS(cl1))), cl2))")))
}

///|
let isaresolvent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isaresolvent")

///|
/// `isaresolvent`
pub fn isaresolvent() -> @kernel.Thm {
  isaresolvent_c.get()
}

///|
/// RESPROOF_RULES
fn step_53() -> Unit raise {
  let t915 = @simp.asm_rewrite_tac(@list.List([]))
  let t914 = @tactics.exists_tac(@term_syntax.parse_term("(i : (Num) -> Term)"))
  let t913 = @simp.asm_rewrite_tac(@list.List([]))
  let t912 = @tactics.exists_tac(@term_syntax.parse_term("(cl2 : (Form) -> Bool)"))
  let t911 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(resproof_rules())))
  let t910 = @simp.asm_rewrite_tac(@list.List([]))
  let t909 = @tactics.repeat_tac(@tactics.strip_tac)
  let t908 = @simp.rewrite_tac(@list.List([resproof_rules()]))
  let t907 = @tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv))
  let t916 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([isaresolvent()])), t907), t908), t909), t910), t911), t912), t913), t914), t915)
  resproof_rules_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, (∀ cl : (Form) -> Bool, IN(cl, hyps) → resproof(hyps, cl)) && (∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, ∀ cl : (Form) -> Bool, resproof(hyps, cl1) && resproof(hyps, cl2) && isaresolvent(cl, (cl1, cl2)) → resproof(hyps, cl))"), t916))
}

///|
let resproof_rules_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RESPROOF_RULES")

///|
/// `RESPROOF_RULES`
pub fn resproof_rules_v1() -> @kernel.Thm {
  resproof_rules_v1_c.get()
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
}
