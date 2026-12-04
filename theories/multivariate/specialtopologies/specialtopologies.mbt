// Translated from upstream Multivariate/specialtopologies.ml; edit this file directly.

///|
/// indiscrete_topology
fn step_1() -> Unit raise {
  indiscrete_topology_c.set(@pair.new_definition(@term_syntax.parse_term("(indiscrete_topology : ((A) -> Bool) -> Topology[A])((u : (A) -> Bool)) == topology({{}, u})")))
}

///|
let indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("indiscrete_topology")

///|
/// `indiscrete_topology`
pub fn indiscrete_topology() -> @kernel.Thm {
  indiscrete_topology_c.get()
}

///|
/// OPEN_IN_INDISCRETE_TOPOLOGY
fn step_2() -> Unit raise {
  let t25 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t24 = @simp.gen_rewrite_tac(fn(x21 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s22 = @equal.land_conv(x21)
    fn(x23 : @kernel.Term) -> @kernel.Thm raise {
      s22(x23)
    }
  }, @list.List([@equal.gsym(@sets.in_())]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s19 = @tactics.subst1_tac(x18)
    fn(x20 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s19(x20)
    }
  }), t24), t25)
  let t17 = @simp.rewrite_tac(@list.List([@sets.in_insert()]))
  let t16 = @simp.rewrite_tac(@list.List([@sets.forall_in_insert(), @sets.not_in_empty(), @sets.forall_subset_insert(), @sets.unions_insert(), @sets.subset_empty(), @theorems.forall_unwind_thm2(), @sets.unions_0(), @sets.union_empty(), @sets.inter_empty(), @sets.inter_idempot()]))
  let t27 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.istopology(), @theorems.imp_conj(), @theorems.right_forall_imp_thm()])), t16), t17), t26])
  let t9 = @drule.part_match(fn(x8 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x8))
  }, @bool.conjunct2(@metric.topology_tybij()))
  let t1 = @simp.rewrite_tac(@list.List([indiscrete_topology()]))
  let t28 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), fn(x15 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x12 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x11 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x10 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x6 : (@kernel.Thm, @kernel.Thm)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
                (fn(x2 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
                  let s3 = @tactics.mp_tac(x2)
                  fn(x4 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                    s3(x4)
                  }
                })((fn(x5 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
                  x5.0
                })(x6))
              })(@bool.eq_imp_rule(x7))
            })(t9(x10))
          })(@kernel.rator(x11))
        })(@equal.lhand(x12))
      })((fn(x13 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x13.1
      })(x14))
    })(x15)(x15)
  }), @tactics.ants_tac), t27)
  open_in_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, open_in(indiscrete_topology(u), s) == (s == {} || s == u)"), t28))
}

///|
let open_in_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OPEN_IN_INDISCRETE_TOPOLOGY")

///|
/// `OPEN_IN_INDISCRETE_TOPOLOGY`
pub fn open_in_indiscrete_topology() -> @kernel.Thm {
  open_in_indiscrete_topology_c.get()
}

///|
/// TOPSPACE_INDISCRETE_TOPOLOGY
fn step_3() -> Unit raise {
  let t29 = @sets.set_tac(@list.List([]))
  let t30 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.topspace(), open_in_indiscrete_topology()])), t29)
  topspace_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, topspace(indiscrete_topology(u)) == u"), t30))
}

///|
let topspace_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TOPSPACE_INDISCRETE_TOPOLOGY")

///|
/// `TOPSPACE_INDISCRETE_TOPOLOGY`
pub fn topspace_indiscrete_topology() -> @kernel.Thm {
  topspace_indiscrete_topology_c.get()
}

///|
/// CLOSED_IN_INDISCRETE_TOPOLOGY
fn step_4() -> Unit raise {
  let t31 = @sets.set_tac(@list.List([]))
  let t32 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.closed_in(), open_in_indiscrete_topology(), topspace_indiscrete_topology()])), t31)
  closed_in_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, closed_in(indiscrete_topology(u), s) == (s == {} || s == u)"), t32))
}

///|
let closed_in_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSED_IN_INDISCRETE_TOPOLOGY")

///|
/// `CLOSED_IN_INDISCRETE_TOPOLOGY`
pub fn closed_in_indiscrete_topology() -> @kernel.Thm {
  closed_in_indiscrete_topology_c.get()
}

///|
/// SUBTOPOLOGY_INDISCRETE_TOPOLOGY
fn step_5() -> Unit raise {
  let t38 = @simp.rewrite_tac(@list.List([@sets.inter_comm()]))
  let t37 = @simp.rewrite_tac(@list.List([@sets.simple_image(), @sets.image_clauses(), @sets.inter_empty()]))
  let t36 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("((x : _) == (a : _) || x == (b : _)) == IN(x, {a, b})"))]))
  let t35 = @simp.rewrite_tac(@list.List([open_in_indiscrete_topology()]))
  let t34 = @simp.rewrite_tac(@list.List([@metric.open_in_subtopology_alt()]))
  let t33 = @simp.rewrite_tac(@list.List([@metric.topology_eq()]))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t33), @tactics.gen_tac), t34), t35), t36), t37), t38)
  subtopology_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, subtopology(indiscrete_topology(u), s) == indiscrete_topology(INTER(u, s))"), t39))
}

///|
let subtopology_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBTOPOLOGY_INDISCRETE_TOPOLOGY")

///|
/// `SUBTOPOLOGY_INDISCRETE_TOPOLOGY`
pub fn subtopology_indiscrete_topology() -> @kernel.Thm {
  subtopology_indiscrete_topology_c.get()
}

///|
/// COMPACT_SPACE_INDISCRETE_TOPOLOGY
fn step_6() -> Unit raise {
  let t48 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t47 = @simp.gen_rewrite_tac(fn(x46 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x46
  }, @list.List([@sets.subset()]))
  let t45 = @simp.rewrite_tac(@list.List([@sets.finite_insert(), @sets.finite_empty()]))
  let t44 = @tactics.exists_tac(@term_syntax.parse_term("{{}, (u : (A) -> Bool)}"))
  let t43 = @tactics.match_mp_tac(@sets.finite_subset())
  let t42 = @simp.asm_rewrite_tac(@list.List([@sets.subset_refl()]))
  let t41 = @tactics.exists_tac(@term_syntax.parse_term("(U : ((A) -> Bool) -> Bool)"))
  let t40 = @tactics.x_gen_tac(@term_syntax.parse_term("(U : ((A) -> Bool) -> Bool)"))
  let t49 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@metric.compact_space_v1(), open_in_indiscrete_topology()]))), t40), @tactics.strip_tac), t41), t42), t43), t44), t45), t47), t48)
  compact_space_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, compact_space(indiscrete_topology(u))"), t49))
}

///|
let compact_space_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_SPACE_INDISCRETE_TOPOLOGY")

///|
/// `COMPACT_SPACE_INDISCRETE_TOPOLOGY`
pub fn compact_space_indiscrete_topology() -> @kernel.Thm {
  compact_space_indiscrete_topology_c.get()
}

///|
/// COMPACT_IN_INDISCRETE_TOPOLOGY
fn step_7() -> Unit raise {
  let t50 = @simp.rewrite_tac(@list.List([subtopology_indiscrete_topology(), compact_space_indiscrete_topology()]))
  let t51 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.compact_in_subspace(), topspace_indiscrete_topology()])), t50)
  compact_in_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, compact_in(indiscrete_topology(u), s) == SUBSET(s, u)"), t51))
}

///|
let compact_in_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_IN_INDISCRETE_TOPOLOGY")

///|
/// `COMPACT_IN_INDISCRETE_TOPOLOGY`
pub fn compact_in_indiscrete_topology() -> @kernel.Thm {
  compact_in_indiscrete_topology_c.get()
}

///|
/// LOCALLY_COMPACT_SPACE_INDISCRETE_TOPOLOGY
fn step_8() -> Unit raise {
  let t52 = @simp.simp_tac(@list.List([@metric.compact_imp_locally_compact_space(), compact_space_indiscrete_topology()]))
  locally_compact_space_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, locally_compact_space(indiscrete_topology(u))"), t52))
}

///|
let locally_compact_space_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LOCALLY_COMPACT_SPACE_INDISCRETE_TOPOLOGY")

///|
/// `LOCALLY_COMPACT_SPACE_INDISCRETE_TOPOLOGY`
pub fn locally_compact_space_indiscrete_topology() -> @kernel.Thm {
  locally_compact_space_indiscrete_topology_c.get()
}

///|
/// COMPLETELY_REGULAR_SPACE_INDISCRETE_TOPOLOGY
fn step_9() -> Unit raise {
  let t59 = @simp.rewrite_tac(@list.List([@metric.topspace_euclideanreal_subtopology(), @misc.ends_in_unit_real_interval()]))
  let t58 = @simp.rewrite_tac(@list.List([@metric.continuous_map_const(), @sets.not_in_empty()]))
  let t57 = @tactics.exists_tac(@term_syntax.parse_term("(x : A) => real_of_num(0)"))
  let t55 = @term_syntax.parse_term("(x : A)")
  let t56 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : (A) -> Bool)"), t55]))
  let t54 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm(), @theorems.forall_unwind_thm2()]))
  let t53 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(((s : (_) -> Bool) == {} || s == (u : (_) -> Bool)) && IN((x : _), DIFF(u, s))) == (s == {} && IN(x, u))"))]))
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.completely_regular_space(), closed_in_indiscrete_topology(), topspace_indiscrete_topology()])), t53), t54), t56), @tactics.disch_tac), t57), t58), t59)
  completely_regular_space_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, completely_regular_space(indiscrete_topology(u))"), t60))
}

///|
let completely_regular_space_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPLETELY_REGULAR_SPACE_INDISCRETE_TOPOLOGY")

///|
/// `COMPLETELY_REGULAR_SPACE_INDISCRETE_TOPOLOGY`
pub fn completely_regular_space_indiscrete_topology() -> @kernel.Thm {
  completely_regular_space_indiscrete_topology_c.get()
}

///|
/// REGULAR_SPACE_INDISCRETE_TOPOLOGY
fn step_10() -> Unit raise {
  let t61 = @simp.simp_tac(@list.List([@metric.completely_regular_imp_regular_space(), completely_regular_space_indiscrete_topology()]))
  regular_space_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, regular_space(indiscrete_topology(u))"), t61))
}

///|
let regular_space_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REGULAR_SPACE_INDISCRETE_TOPOLOGY")

///|
/// `REGULAR_SPACE_INDISCRETE_TOPOLOGY`
pub fn regular_space_indiscrete_topology() -> @kernel.Thm {
  regular_space_indiscrete_topology_c.get()
}

///|
/// T1_SPACE_INDISCRETE_TOPOLOGY
fn step_11() -> Unit raise {
  let t62 = @sets.set_tac(@list.List([]))
  let t63 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.t1_space_closed_in_sing(), topspace_indiscrete_topology(), closed_in_indiscrete_topology()])), t62)
  t1_space_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, t1_space(indiscrete_topology(u)) == (∃ a : A, SUBSET(u, {a}))"), t63))
}

///|
let t1_space_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("T1_SPACE_INDISCRETE_TOPOLOGY")

///|
/// `T1_SPACE_INDISCRETE_TOPOLOGY`
pub fn t1_space_indiscrete_topology() -> @kernel.Thm {
  t1_space_indiscrete_topology_c.get()
}

///|
/// T0_SPACE_INDISCRETE_TOPOLOGY
fn step_12() -> Unit raise {
  let t66 = @sets.set_tac(@list.List([]))
  let t65 = @simp.simp_tac(@list.List([@theorems.exists_or_thm(), @theorems.unwind_thm2(), @sets.not_in_empty()]))
  let t64 = @simp.rewrite_tac(@list.List([topspace_indiscrete_topology(), @theorems.right_or_distrib()]))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@metric.t0_space(), open_in_indiscrete_topology()]))), t64), t65), t66)
  t0_space_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, t0_space(indiscrete_topology(u)) == (∃ a : A, SUBSET(u, {a}))"), t67))
}

///|
let t0_space_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("T0_SPACE_INDISCRETE_TOPOLOGY")

///|
/// `T0_SPACE_INDISCRETE_TOPOLOGY`
pub fn t0_space_indiscrete_topology() -> @kernel.Thm {
  t0_space_indiscrete_topology_c.get()
}

///|
/// HAUSDORFF_SPACE_INDISCRETE_TOPOLOGY
fn step_13() -> Unit raise {
  let t68 = @meson.meson_tac(@list.List([@metric.regular_t1_eq_hausdorff_space(), regular_space_indiscrete_topology(), t1_space_indiscrete_topology()]))
  hausdorff_space_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, hausdorff_space(indiscrete_topology(u)) == (∃ a : A, SUBSET(u, {a}))"), t68))
}

///|
let hausdorff_space_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAUSDORFF_SPACE_INDISCRETE_TOPOLOGY")

///|
/// `HAUSDORFF_SPACE_INDISCRETE_TOPOLOGY`
pub fn hausdorff_space_indiscrete_topology() -> @kernel.Thm {
  hausdorff_space_indiscrete_topology_c.get()
}

///|
/// NORMAL_SPACE_INDISCRETE_TOPOLOGY
fn step_14() -> Unit raise {
  let t72 = @sets.set_tac(@list.List([]))
  let t71 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t70 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm(), @equal.gsym(@theorems.conj_assoc()), @theorems.right_exists_and_thm()]))
  let t69 = @simp.rewrite_tac(@list.List([open_in_indiscrete_topology(), @theorems.right_or_distrib()]))
  let t73 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@metric.normal_space(), closed_in_indiscrete_topology()]))), t69), t70), t71), t72)
  normal_space_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, normal_space(indiscrete_topology(u))"), t73))
}

///|
let normal_space_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_SPACE_INDISCRETE_TOPOLOGY")

///|
/// `NORMAL_SPACE_INDISCRETE_TOPOLOGY`
pub fn normal_space_indiscrete_topology() -> @kernel.Thm {
  normal_space_indiscrete_topology_c.get()
}

///|
/// DERIVED_SET_OF_INDISCRETE_TOPOLOGY
fn step_15() -> Unit raise {
  let t91 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t90 = @simp.asm_rewrite_tac(@list.List([@sets.not_in_empty(), @sets.in_diff()]))
  let t89 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (u : (A) -> Bool))"))
  let t88 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t87 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t86 = @simp.simp_tac(@list.List([@sets.not_in_empty(), @theorems.forall_unwind_thm2()]))
  let t85 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && ((q : Bool) || (r : Bool)) → (s : Bool)) == ((q → p → s) && (r → p → s))"))]))
  let t84 = @simp.rewrite_tac(@list.List([open_in_indiscrete_topology(), topspace_indiscrete_topology()]))
  let t83 = @simp.rewrite_tac(@list.List([@metric.derived_set_of(), @sets.extension(), @sets.in_elim_thm(), @sets.in_inter()]))
  let t82 = @simp.asm_rewrite_tac(@list.List([@metric.derived_set_of_empty(), @sets.inter_empty(), @sets.empty_subset()]))
  let t81 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (A) -> Bool) == {}"))
  let t80 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t78 = @term_syntax.parse_term("(t : (A) -> Bool)")
  let t79 = @tactics.spec_tac(@term_syntax.parse_term("INTER((u : (A) -> Bool), (s : (A) -> Bool))"), t78)
  let t77 = @simp.rewrite_tac(@list.List([@metric.topspace_subtopology(), topspace_indiscrete_topology()]))
  let t76 = @tactics.mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET(INTER((u : (A) -> Bool), (s : (A) -> Bool)), u)")))
  let t75 = @simp.once_rewrite_tac(@list.List([@sets.disjoint(), @sets.set_rule(@term_syntax.parse_term("DIFF((u : (_) -> Bool), (s : (_) -> Bool)) == DIFF(u, INTER(u, s))"))]))
  let t74 = @simp.once_rewrite_tac(@list.List([@metric.derived_set_of_restrict()]))
  let t92 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t74), t75), t76), t77), t79), t80), @tactics.strip_tac), t81), t82), t83), t84), t85), t86), t87), @class.cond_cases_tac), t88), t89), t90), t91)
  derived_set_of_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, derived_set_of(indiscrete_topology(u), s) == (if (∃ a : A, SUBSET(INTER(u, s), {a})) { if DISJOINT(u, s) { {} } else { DIFF(u, s) } } else { u })"), t92))
}

///|
let derived_set_of_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERIVED_SET_OF_INDISCRETE_TOPOLOGY")

///|
/// `DERIVED_SET_OF_INDISCRETE_TOPOLOGY`
pub fn derived_set_of_indiscrete_topology() -> @kernel.Thm {
  derived_set_of_indiscrete_topology_c.get()
}

///|
/// DERIVED_SET_OF_TOPSPACE_INDISCRETE_TOPOLOGY
fn step_16() -> Unit raise {
  let t94 = @simp.rewrite_tac(@list.List([@sets.diff_eq_empty(), @class.cond_id()]))
  let t93 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.disjoint_empty_refl()), @sets.inter_idempot()]))
  let t95 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([derived_set_of_indiscrete_topology()]))), t93), t94)
  derived_set_of_topspace_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, derived_set_of(indiscrete_topology(u), u) == (if (∃ a : A, SUBSET(u, {a})) { {} } else { u })"), t95))
}

///|
let derived_set_of_topspace_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERIVED_SET_OF_TOPSPACE_INDISCRETE_TOPOLOGY")

///|
/// `DERIVED_SET_OF_TOPSPACE_INDISCRETE_TOPOLOGY`
pub fn derived_set_of_topspace_indiscrete_topology() -> @kernel.Thm {
  derived_set_of_topspace_indiscrete_topology_c.get()
}

///|
/// PERFECT_SET_INDISCRETE_TOPOLOGY
fn step_17() -> Unit raise {
  let t107 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t106 = @simp.asm_rewrite_tac(@list.List([]))
  let t105 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@sets.disjoint_empty_refl()), @sets.inter_idempot()]))
  let t104 = @tactics.first_x_assum(fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s102 = @tactics.subst_all_tac(x101)
    fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s102(x103)
    }
  })
  let t100 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t99 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (A) -> Bool) == (u : (A) -> Bool)"))
  let t98 = @simp.rewrite_tac(@list.List([derived_set_of_indiscrete_topology()]))
  let t97 = @simp.asm_rewrite_tac(@list.List([@metric.derived_set_of_empty()]))
  let t96 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (A) -> Bool) == {}"))
  let t108 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t96), t97), t98), t99), t100), t104), t105), @class.cond_cases_tac), t106), t107)
  perfect_set_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, (derived_set_of(indiscrete_topology(u), s) == s) == (s == {} || s == u && !(∃ a : A, SUBSET(u, {a})))"), t108))
}

///|
let perfect_set_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERFECT_SET_INDISCRETE_TOPOLOGY")

///|
/// `PERFECT_SET_INDISCRETE_TOPOLOGY`
pub fn perfect_set_indiscrete_topology() -> @kernel.Thm {
  perfect_set_indiscrete_topology_c.get()
}

///|
/// CONTINUOUS_MAP_INTO_INDISCRETE_TOPOLOGY
fn step_18() -> Unit raise {
  let t116 = @simp.rewrite_tac(@list.List([@sets.in_gspec(), @metric.open_in_topspace()]))
  let t115 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool)) == !(p → !q)"))]))
  let t114 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((p : Bool) && (q : Bool)) == p) == (p → q)"))]))
  let t113 = @simp.rewrite_tac(@list.List([topspace_indiscrete_topology()]))
  let t112 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image(), @theorems.forall_unwind_thm2()]))
  let t111 = @simp.simp_tac(@list.List([@sets.not_in_empty(), @sets.empty_gspec(), @metric.open_in_empty()]))
  let t110 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) || (q : Bool) → (r : Bool)) == ((p → r) && (q → r))"))]))
  let t109 = @simp.rewrite_tac(@list.List([@metric.continuous_map(), open_in_indiscrete_topology()]))
  let t117 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t109), t110), t111), t112), t113), t114), t115), t116)
  continuous_map_into_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, ∀ top : Topology[A], ∀ u : (B) -> Bool, continuous_map((top, indiscrete_topology(u)), f) == SUBSET(IMAGE(f, topspace(top)), u)"), t117))
}

///|
let continuous_map_into_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONTINUOUS_MAP_INTO_INDISCRETE_TOPOLOGY")

///|
/// `CONTINUOUS_MAP_INTO_INDISCRETE_TOPOLOGY`
pub fn continuous_map_into_indiscrete_topology() -> @kernel.Thm {
  continuous_map_into_indiscrete_topology_c.get()
}

///|
/// CONTINUOUS_MAP_FROM_INDISCRETE_TOPOLOGY
fn step_19() -> Unit raise {
  let t131 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t130 = @simp.asm_simp_tac(@list.List([]))
  let t129 = @tactics.first_x_assum(fn(x126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x126
    let t128 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("{(f : (A) -> B)((a : A))}"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("{(f : (A) -> B)((b : A))}"), th)), t128)
  })
  let t124 = @term_syntax.parse_term("(b : A)")
  let t125 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : A)"), t124]))
  let t123 = @simp.asm_rewrite_tac(@list.List([]))
  let t122 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("!((u : (_) -> Bool) == {}) && (∀ x : _, IN(x, u) → IN((f : (_) -> _)(x), (v : (_) -> Bool))) && (∀ x : _, ∀ y : _, IN(x, u) && IN(y, u) → f(x) == f(y)) → (∃ a : _, IN(a, v) && (∀ x : _, IN(x, u) → f(x) == a))")))
  let t121 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t120 = @simp.asm_rewrite_tac(@list.List([@metric.continuous_map_closed_in(), topspace_indiscrete_topology(), closed_in_indiscrete_topology(), @sets.not_in_empty(), @sets.empty_gspec()]))
  let t119 = @class.asm_cases_tac(@term_syntax.parse_term("(u : (A) -> Bool) == {}"))
  let t118 = @tactics.repeat_tac(@tactics.strip_tac)
  let t132 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.t1_space_closed_in_sing()])), t118), t119), t120), @tactics.eq_tac), t121), @tactics.strip_tac), t122), t123), t125), @tactics.strip_tac), t129), t130), t131)
  continuous_map_from_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ top : Topology[B], ∀ u : (A) -> Bool, ∀ f : (A) -> B, t1_space(top) → continuous_map((indiscrete_topology(u), top), f) == (u == {} || (∃ a : B, IN(a, topspace(top)) && (∀ x : A, IN(x, u) → f(x) == a)))"), t132))
}

///|
let continuous_map_from_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONTINUOUS_MAP_FROM_INDISCRETE_TOPOLOGY")

///|
/// `CONTINUOUS_MAP_FROM_INDISCRETE_TOPOLOGY`
pub fn continuous_map_from_indiscrete_topology() -> @kernel.Thm {
  continuous_map_from_indiscrete_topology_c.get()
}

///|
/// PATH_CONNECTED_SPACE_INDISCRETE_TOPOLOGY
fn step_20() -> Unit raise {
  let t142 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t141 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t140 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()]))
  let t139 = @tactics.exists_tac(@term_syntax.parse_term("(i : Real) => if i == real_of_num(0) { (x : A) } else { (y : A) }"))
  let t137 = @term_syntax.parse_term("(y : A)")
  let t138 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t137]))
  let t136 = @simp.rewrite_tac(@list.List([@metric.topspace_euclideanreal_subtopology()]))
  let t135 = @simp.rewrite_tac(@list.List([topspace_indiscrete_topology()]))
  let t134 = @simp.rewrite_tac(@list.List([@metric.path_in(), continuous_map_into_indiscrete_topology()]))
  let t133 = @simp.rewrite_tac(@list.List([@metric.path_connected_space()]))
  let t143 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t133), t134), t135), t136), t138), @tactics.strip_tac), t139), t140), t141), t142)
  path_connected_space_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, path_connected_space(indiscrete_topology(u))"), t143))
}

///|
let path_connected_space_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PATH_CONNECTED_SPACE_INDISCRETE_TOPOLOGY")

///|
/// `PATH_CONNECTED_SPACE_INDISCRETE_TOPOLOGY`
pub fn path_connected_space_indiscrete_topology() -> @kernel.Thm {
  path_connected_space_indiscrete_topology_c.get()
}

///|
/// PATH_CONNECTED_IN_INDISCRETE_TOPOLOGY
fn step_21() -> Unit raise {
  let t144 = @simp.rewrite_tac(@list.List([@metric.path_connected_in(), path_connected_space_indiscrete_topology(), subtopology_indiscrete_topology(), topspace_indiscrete_topology()]))
  path_connected_in_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, path_connected_in(indiscrete_topology(u), s) == SUBSET(s, u)"), t144))
}

///|
let path_connected_in_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PATH_CONNECTED_IN_INDISCRETE_TOPOLOGY")

///|
/// `PATH_CONNECTED_IN_INDISCRETE_TOPOLOGY`
pub fn path_connected_in_indiscrete_topology() -> @kernel.Thm {
  path_connected_in_indiscrete_topology_c.get()
}

///|
/// NEIGHBOURHOOD_BASE_OF_INDISCRETE_TOPOLOGY
fn step_22() -> Unit raise {
  let t152 = @sets.set_tac(@list.List([]))
  let t151 = @simp.simp_tac(@list.List([@theorems.unwind_thm1()]))
  let t150 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool)) == (r && p && q)"))]))
  let t149 = @simp.rewrite_tac(@list.List([@sets.not_in_empty(), @sets.subset_antisym_eq()]))
  let t148 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm(), @theorems.right_exists_and_thm(), @theorems.unwind_thm2()]))
  let t147 = @simp.rewrite_tac(@list.List([@theorems.forall_unwind_thm2(), @theorems.right_or_distrib()]))
  let t146 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.right_forall_imp_thm(), @sets.not_in_empty()]))
  let t145 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((p : Bool) || (q : Bool)) && (r : Bool) → (s : Bool)) == ((p → r → s) && (q → r → s))"))]))
  let t153 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.neighbourhood_base_of_v1(), open_in_indiscrete_topology()])), t145), t146), t147), t148), t149), t150), t151), t152)
  neighbourhood_base_of_indiscrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ u : (A) -> Bool, neighbourhood_base_of(P, indiscrete_topology(u)) == (u == {} || P(u))"), t153))
}

///|
let neighbourhood_base_of_indiscrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEIGHBOURHOOD_BASE_OF_INDISCRETE_TOPOLOGY")

///|
/// `NEIGHBOURHOOD_BASE_OF_INDISCRETE_TOPOLOGY`
pub fn neighbourhood_base_of_indiscrete_topology() -> @kernel.Thm {
  neighbourhood_base_of_indiscrete_topology_c.get()
}

///|
/// cofinite_topology
fn step_23() -> Unit raise {
  cofinite_topology_c.set(@pair.new_definition(@term_syntax.parse_term("(cofinite_topology : ((A) -> Bool) -> Topology[A])((u : (A) -> Bool)) == topology(INSERT({}, {(s : (A) -> Bool) | SUBSET(s, u) && FINITE(DIFF(u, s))}))")))
}

///|
let cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cofinite_topology")

///|
/// `cofinite_topology`
pub fn cofinite_topology() -> @kernel.Thm {
  cofinite_topology_c.get()
}

///|
/// OPEN_IN_COFINITE_TOPOLOGY
fn step_24() -> Unit raise {
  let t214 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t213 = @simp.asm_simp_tac(@list.List([]))
  let t212 = @tactics.exists_tac(@term_syntax.parse_term("DIFF((u : (A) -> Bool), (s : (A) -> Bool))"))
  let t211 = @tactics.match_mp_tac(@sets.finite_subset())
  let t208 = @simp.rewrite_rule(@list.List([@equal.gsym(@sets.member_not_empty())]))
  let t206 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t210 = @tactics.first_x_assum(fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x207 : @kernel.Thm) => @tactics.x_choose_tac(t206, x207))(t208(x209))
  })
  let t205 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @sets.unions_subset()]))
  let t204 = @simp.gen_rewrite_tac(fn(x203 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s198 = @equal.land_conv(x197)
      fn(x199 : @kernel.Term) -> @kernel.Thm raise {
        s198(x199)
      }
    })((fn(x200 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s201 = @equal.land_conv(x200)
      fn(x202 : @kernel.Term) -> @kernel.Thm raise {
        s201(x202)
      }
    })(x203))
  }, @list.List([@sets.subset()]))
  let t195 = @term_syntax.parse_term("(v : ((A) -> Bool) -> Bool)")
  let t196 = @tactics.spec_tac(@term_syntax.parse_term("DELETE((k : ((A) -> Bool) -> Bool), {})"), t195)
  let t194 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@sets.unions_delete_empty())]))
  let t191 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((k : (_) -> Bool), INSERT((a : _), (s : (_) -> Bool))) && !(∀ x : _, IN(x, k) → x == a) → SUBSET(DELETE(k, a), s) && !(DELETE(k, a) == {})")))
  let t193 = @tactics.disch_then(fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s189 = @tactics.mp_tac(x188)
      fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s189(x190)
      }
    })(t191(x192))
  })
  let t187 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) || (r : Bool)) == (p && !q → r)"))]))
  let t186 = @simp.rewrite_tac(@list.List([@sets.empty_unions()]))
  let t215 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : ((A) -> Bool) -> Bool)")), t186), t187), t193), t194), t196), @tactics.gen_tac), t204), t205), @tactics.strip_tac), t210), t211), t212), t213), t214)
  let t185 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t184 = @simp.asm_simp_tac(@list.List([@sets.finite_union()]))
  let t183 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DIFF((u : (_) -> Bool), INTER((s : (_) -> Bool), (t : (_) -> Bool))) == UNION(DIFF(u, s), DIFF(u, t))"))]))
  let t182 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (A) -> Bool)"))
  let t181 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t216 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm()])), t181), @tactics.strip_tac), t182), @tactics.strip_tac), @tactics.disj2_tac), t183), t184), t185), t215])
  let t180 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.inter_empty()]))
  let t179 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm(), @theorems.imp_conj(), @sets.forall_in_insert()]))
  let t176 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_insert()]))
  let t175 = @simp.gen_rewrite_tac(fn(x172 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s173 = @equal.land_conv(x172)
    fn(x174 : @kernel.Term) -> @kernel.Thm raise {
      s173(x174)
    }
  }, @list.List([@equal.gsym(@sets.in_())]))
  let t177 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s170 = @tactics.subst1_tac(x169)
    fn(x171 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s170(x171)
    }
  }), t175), t176)
  let t178 = @list.List([@simp.rewrite_tac(@list.List([@metric.istopology()])), t177])
  let t162 = @drule.part_match(fn(x161 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x161))
  }, @bool.conjunct2(@metric.topology_tybij()))
  let t154 = @simp.rewrite_tac(@list.List([cofinite_topology()]))
  let t217 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t154), fn(x168 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x165 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x164 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x163 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x160 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x159 : (@kernel.Thm, @kernel.Thm)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
                (fn(x155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
                  let s156 = @tactics.mp_tac(x155)
                  fn(x157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                    s156(x157)
                  }
                })((fn(x158 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
                  x158.0
                })(x159))
              })(@bool.eq_imp_rule(x160))
            })(t162(x163))
          })(@kernel.rator(x164))
        })(@equal.lhand(x165))
      })((fn(x166 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x166.1
      })(x167))
    })(x168)(x168)
  }), @tactics.ants_tac), t178), t179), t180), @tactics.conj_tac), t216)
  open_in_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, open_in(cofinite_topology(u), s) == (s == {} || SUBSET(s, u) && FINITE(DIFF(u, s)))"), t217))
}

///|
let open_in_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OPEN_IN_COFINITE_TOPOLOGY")

///|
/// `OPEN_IN_COFINITE_TOPOLOGY`
pub fn open_in_cofinite_topology() -> @kernel.Thm {
  open_in_cofinite_topology_c.get()
}

///|
/// TOPSPACE_COFINITE_TOPOLOGY
fn step_25() -> Unit raise {
  let t220 = @sets.set_tac(@list.List([]))
  let t219 = @simp.rewrite_tac(@list.List([@sets.diff_eq_empty(), @sets.finite_empty()]))
  let t218 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ s : (_) -> Bool, (P : ((_) -> Bool) -> Bool)(s) → SUBSET(s, (u : (_) -> Bool))) && P(u) → UNIONS({(s : (_) -> Bool) | P(s)}) == u")))
  let t221 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@metric.topspace(), open_in_cofinite_topology()]))), t218), t219), t220)
  topspace_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, topspace(cofinite_topology(u)) == u"), t221))
}

///|
let topspace_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TOPSPACE_COFINITE_TOPOLOGY")

///|
/// `TOPSPACE_COFINITE_TOPOLOGY`
pub fn topspace_cofinite_topology() -> @kernel.Thm {
  topspace_cofinite_topology_c.get()
}

///|
/// CLOSED_IN_COFINITE_TOPOLOGY
fn step_26() -> Unit raise {
  let t225 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t224 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (u : (_) -> Bool)) → DIFF(u, DIFF(u, s)) == s"))]))
  let t223 = @class.asm_cases_tac(@term_syntax.parse_term("SUBSET((s : (A) -> Bool), (u : (A) -> Bool))"))
  let t222 = @tactics.repeat_tac(@tactics.gen_tac)
  let t226 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.closed_in(), open_in_cofinite_topology(), topspace_cofinite_topology()])), t222), t223), t224), t225)
  closed_in_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, closed_in(cofinite_topology(u), s) == (s == u || SUBSET(s, u) && FINITE(s))"), t226))
}

///|
let closed_in_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSED_IN_COFINITE_TOPOLOGY")

///|
/// `CLOSED_IN_COFINITE_TOPOLOGY`
pub fn closed_in_cofinite_topology() -> @kernel.Thm {
  closed_in_cofinite_topology_c.get()
}

///|
/// T1_SPACE_COFINITE_TOPOLOGY
fn step_27() -> Unit raise {
  let t227 = @simp.simp_tac(@list.List([@sets.finite_sing(), @sets.sing_subset(), topspace_cofinite_topology()]))
  let t228 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.t1_space_closed_in_sing(), closed_in_cofinite_topology()])), t227)
  t1_space_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, t1_space(cofinite_topology(u))"), t228))
}

///|
let t1_space_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("T1_SPACE_COFINITE_TOPOLOGY")

///|
/// `T1_SPACE_COFINITE_TOPOLOGY`
pub fn t1_space_cofinite_topology() -> @kernel.Thm {
  t1_space_cofinite_topology_c.get()
}

///|
/// T1_SPACE_COFINITE_TOPOLOGY_MINIMAL
fn step_28() -> Unit raise {
  let t229 = @meson.meson_tac(@list.List([@metric.t1_space_closed_in_finite(), @metric.closed_in_topspace()]))
  let t230 = @tactics.then_tac(@simp.rewrite_tac(@list.List([closed_in_cofinite_topology()])), t229)
  t1_space_cofinite_topology_minimal_c.set(@tactics.prove(@term_syntax.parse_term("∀ top : Topology[A], ∀ s : (A) -> Bool, t1_space(top) && closed_in(cofinite_topology(topspace(top)), s) → closed_in(top, s)"), t230))
}

///|
let t1_space_cofinite_topology_minimal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("T1_SPACE_COFINITE_TOPOLOGY_MINIMAL")

///|
/// `T1_SPACE_COFINITE_TOPOLOGY_MINIMAL`
pub fn t1_space_cofinite_topology_minimal() -> @kernel.Thm {
  t1_space_cofinite_topology_minimal_c.get()
}

///|
/// COFINITE_EQ_DISCRETE_TOPOLOGY
fn step_29() -> Unit raise {
  let t231 = @sets.set_tac(@list.List([]))
  let t232 = @tactics.then_tac(@simp.simp_tac(@list.List([@metric.topology_eq(), @metric.open_in_discrete_topology(), open_in_cofinite_topology(), @sets.finite_diff()])), t231)
  cofinite_eq_discrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, FINITE(u) → cofinite_topology(u) == discrete_topology(u)"), t232))
}

///|
let cofinite_eq_discrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COFINITE_EQ_DISCRETE_TOPOLOGY")

///|
/// `COFINITE_EQ_DISCRETE_TOPOLOGY`
pub fn cofinite_eq_discrete_topology() -> @kernel.Thm {
  cofinite_eq_discrete_topology_c.get()
}

///|
/// CONNECTED_IN_COFINITE_TOPOLOGY
fn step_30() -> Unit raise {
  let t235 = @meson.asm_meson_tac(@list.List([@sets.infinite(), @sets.finite_subset(), @sets.finite_union()]))
  let t236 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t237 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t238 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t237, t236, t235])
  let t234 = @tactics.repeat_tac(@tactics.strip_tac)
  let t233 = @simp.simp_tac(@list.List([topspace_cofinite_topology()]))
  let t239 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.connected_in_closed_in(), closed_in_cofinite_topology()])), t233), t234), t238)
  connected_in_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, INFINITE(s) && SUBSET(s, u) → connected_in(cofinite_topology(u), s)"), t239))
}

///|
let connected_in_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONNECTED_IN_COFINITE_TOPOLOGY")

///|
/// `CONNECTED_IN_COFINITE_TOPOLOGY`
pub fn connected_in_cofinite_topology() -> @kernel.Thm {
  connected_in_cofinite_topology_c.get()
}

///|
/// CONNECTED_SPACE_COFINITE_TOPOLOGY
fn step_31() -> Unit raise {
  let t244 = @simp.asm_rewrite_tac(@list.List([@sets.infinite(), topspace_cofinite_topology(), @sets.subset_refl()]))
  let t243 = @tactics.match_mp_tac(connected_in_cofinite_topology())
  let t242 = @simp.rewrite_tac(@list.List([@equal.gsym(@metric.connected_in_topspace())]))
  let t241 = @simp.rewrite_tac(@list.List([@metric.connected_space_discrete_topology()]))
  let t240 = @simp.asm_simp_tac(@list.List([@sets.infinite(), cofinite_eq_discrete_topology()]))
  let t245 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("FINITE((u : (A) -> Bool))"))), t240), t241), t242), t243), t244)
  connected_space_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, connected_space(cofinite_topology(u)) == ((∃ a : A, SUBSET(u, {a})) || INFINITE(u))"), t245))
}

///|
let connected_space_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONNECTED_SPACE_COFINITE_TOPOLOGY")

///|
/// `CONNECTED_SPACE_COFINITE_TOPOLOGY`
pub fn connected_space_cofinite_topology() -> @kernel.Thm {
  connected_space_cofinite_topology_c.get()
}

///|
/// COMPACT_IN_COFINITE_TOPOLOGY
fn step_32() -> Unit raise {
  let t301 = @simp.rewrite_tac(@list.List([@sets.simple_image(), @sets.set_rule(@term_syntax.parse_term("INTER((k : (_) -> Bool), INTER(k, (s : (_) -> Bool))) == INTER(k, s)"))]))
  let t300 = @simp.asm_rewrite_tac(@list.List([@sets.image_eq_empty(), @sets.set_rule(@term_syntax.parse_term("{(g : (_) -> _)((y : _)) | IN(y, IMAGE((f : (_) -> _), (s : (_) -> Bool)))} == {g(f((x : _))) | IN(x, s)}"))]))
  let t299 = @simp.rewrite_tac(@list.List([@sets.inter_idempot(), @sets.inter_inters(), @sets.inters_insert()]))
  let t297 = @simp.asm_rewrite_tac(@list.List([]))
  let t298 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t297])
  let t296 = @list.List([@meson.asm_meson_tac(@list.List([@sets.finite_empty(), @sets.finite_delete()])), @tactics.strip_tac])
  let t295 = @simp.asm_rewrite_tac(@list.List([@sets.image_clauses(), @sets.image_eq_empty()]))
  let t294 = @class.asm_cases_tac(@term_syntax.parse_term("(V : ((A) -> Bool) -> Bool) == {}"))
  let t293 = @tactics.x_gen_tac(@term_syntax.parse_term("(V : ((A) -> Bool) -> Bool)"))
  let t292 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t291 = @simp.gen_rewrite_tac(fn(x288 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s289 = @equal.land_conv(x288)
    fn(x290 : @kernel.Term) -> @kernel.Thm raise {
      s289(x290)
    }
  }, @list.List([@sets.finite_image_eq()]))
  let t302 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.simple_image()])), t291), t292), t293), t294), t295), t296), @tactics.conj_tac), t298), t299), t300), t301)
  let t287 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.inter_subset()]))
  let t286 = @simp.rewrite_tac(@list.List([@sets.forall_in_gspec()]))
  let t285 = @simp.gen_rewrite_tac(fn(x284 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x284
  }, @list.List([@sets.subset()]))
  let t283 = @simp.asm_simp_tac(@list.List([@sets.finite_powerset()]))
  let t282 = @tactics.exists_tac(@term_syntax.parse_term("{(l : (A) -> Bool) | SUBSET(l, (k : (A) -> Bool))}"))
  let t303 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t282), t283), t285), t286), t287), t302])
  let t281 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({INTER((k : (A) -> Bool), t) | t : (A) -> Bool | IN(t, DELETE((U : ((A) -> Bool) -> Bool), k))})"), fn(x278 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s279 = @tactics.mp_tac(x278)
    fn(x280 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s279(x280)
    }
  })
  let t277 = @simp.rewrite_tac(@list.List([@sets.inter_inters(), @sets.finite_insert(), @sets.not_insert_empty()]))
  let t276 = @simp.once_rewrite_tac(@list.List([@sets.inters_insert()]))
  let t275 = @tactics.exists_tac(@term_syntax.parse_term("(k : (A) -> Bool)"))
  let t274 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("∀ k : _, (∃ s : (_) -> Bool, (P : ((_) -> Bool) -> Bool)(INSERT(k, INSERT(k, s)))) → (∃ s : (_) -> Bool, P(s))")))
  let t273 = @list.List([@meson.asm_meson_tac(@list.List([@sets.finite_sing()])), @tactics.all_tac])
  let t272 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((a : _), (s : (_) -> Bool)) → (DELETE(s, a) == {}) == (s == {a})"))]))
  let t270 = @simp.rewrite_tac(@list.List([@sets.inter_inters(), @sets.inters_insert()]))
  let t271 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t270])
  let t269 = @tactics.subgoal_then(@term_syntax.parse_term("(U : ((A) -> Bool) -> Bool) == INSERT((k : (A) -> Bool), DELETE(U, k))"), fn(x266 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s267 = @tactics.subst1_tac(x266)
    fn(x268 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s267(x268)
    }
  })
  let t265 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t264 = @tactics.subgoal_then(@term_syntax.parse_term("∃ V : ((A) -> Bool) -> Bool, SUBSET(V, (U : ((A) -> Bool) -> Bool)) && FINITE(V) && INTERS(U) == INTERS(V)"), fn(x261 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s262 = @tactics.mp_tac(x261)
    fn(x263 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s262(x263)
    }
  })
  let t257 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t258 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_sing()])), t257)
  let t259 = @list.List([@meson.asm_meson_tac(@list.List([@sets.finite_subset(), @sets.finite_sing()])), t258])
  let t260 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!SUBSET((U : ((A) -> Bool) -> Bool), {(u : (A) -> Bool)})"), fn(x254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s255 = @tactics.mp_tac(x254)
    fn(x256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s255(x256)
    }
  }), t259), @tactics.all_tac])
  let t253 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : (A) -> Bool, IN(k, (U : ((A) -> Bool) -> Bool)) && SUBSET(k, (u : (A) -> Bool)) && FINITE(k)"), @tactics.strip_assume_tac)
  let t252 = @simp.asm_simp_tac(@list.List([@sets.subset_refl()]))
  let t251 = @class.asm_cases_tac(@term_syntax.parse_term("FINITE((U : ((A) -> Bool) -> Bool))"))
  let t250 = @tactics.x_gen_tac(@term_syntax.parse_term("(U : ((A) -> Bool) -> Bool)"))
  let t249 = @simp.asm_rewrite_tac(@list.List([]))
  let t248 = @class.asm_cases_tac(@term_syntax.parse_term("SUBSET((s : (A) -> Bool), (u : (A) -> Bool))"))
  let t247 = @simp.rewrite_tac(@list.List([topspace_cofinite_topology()]))
  let t246 = @simp.rewrite_tac(@list.List([@metric.compact_in_fip(), closed_in_cofinite_topology()]))
  let t304 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t246), t247), t248), t249), t250), @tactics.strip_tac), t251), t252), t253), t260), t264), t265), t269), t271), t272), @class.cond_cases_tac), t273), t274), t275), t276), t277), t281), t303)
  compact_in_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, compact_in(cofinite_topology(u), s) == SUBSET(s, u)"), t304))
}

///|
let compact_in_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_IN_COFINITE_TOPOLOGY")

///|
/// `COMPACT_IN_COFINITE_TOPOLOGY`
pub fn compact_in_cofinite_topology() -> @kernel.Thm {
  compact_in_cofinite_topology_c.get()
}

///|
/// COMPACT_SPACE_COFINITE_TOPOLOGY
fn step_33() -> Unit raise {
  let t305 = @simp.rewrite_tac(@list.List([topspace_cofinite_topology(), @sets.subset_refl()]))
  let t306 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.compact_space(), compact_in_cofinite_topology()])), t305)
  compact_space_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, compact_space(cofinite_topology(u))"), t306))
}

///|
let compact_space_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_SPACE_COFINITE_TOPOLOGY")

///|
/// `COMPACT_SPACE_COFINITE_TOPOLOGY`
pub fn compact_space_cofinite_topology() -> @kernel.Thm {
  compact_space_cofinite_topology_c.get()
}

///|
/// HAUSDORFF_SPACE_SUBTOPOLOGY_COFINITE_TOPOLOGY
fn step_34() -> Unit raise {
  let t359 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t358 = @simp.asm_rewrite_tac(@list.List([]))
  let t356 = @tactics.exists_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t357 = @tactics.try_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t356))
  let t355 = @tactics.repeat_tac(@tactics.conj_tac)
  let t354 = @simp.rewrite_tac(@list.List([@sets.not_insert_empty()]))
  let t353 = @tactics.exists_tac(@term_syntax.parse_term("INSERT((y : A), DIFF((u : (A) -> Bool), (s : (A) -> Bool)))"))
  let t352 = @tactics.exists_tac(@term_syntax.parse_term("INSERT((x : A), DIFF((u : (A) -> Bool), (s : (A) -> Bool)))"))
  let t351 = @simp.rewrite_tac(@list.List([@theorems.right_and_exists_thm()]))
  let t350 = @simp.rewrite_tac(@list.List([@sets.exists_in_gspec(), open_in_cofinite_topology()]))
  let t349 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @metric.open_in_subtopology_alt()]))
  let t347 = @term_syntax.parse_term("(y : A)")
  let t348 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t347]))
  let t360 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@metric.hausdorff_space(), @metric.topspace_subtopology_subset(), topspace_cofinite_topology()])), t348), @tactics.strip_tac), t349), t350), t351), t352), t353), t354), t355), t357), t358), t359)
  let t346 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t345 = @simp.asm_rewrite_tac(@list.List([@sets.finite_union()]))
  let t344 = @tactics.exists_tac(@term_syntax.parse_term("UNION(DIFF((u : (A) -> Bool), (t : (A) -> Bool)), DIFF(u, (t' : (A) -> Bool)))"))
  let t343 = @tactics.match_mp_tac(@sets.finite_subset())
  let t342 = @tactics.repeat_tac(@tactics.strip_tac)
  let t341 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t340 = @tactics.x_gen_tac(@term_syntax.parse_term("(t' : (A) -> Bool)"))
  let t339 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t338 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (A) -> Bool)"))
  let t337 = @simp.rewrite_tac(@list.List([@sets.in_inter(), open_in_cofinite_topology()]))
  let t336 = @simp.rewrite_tac(@list.List([@metric.open_in_subtopology_alt(), @sets.forall_in_gspec()]))
  let t335 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm(), @theorems.right_forall_imp_thm(), @theorems.imp_conj()]))
  let t334 = @simp.asm_simp_tac(@list.List([@metric.topspace_subtopology_subset(), topspace_cofinite_topology()]))
  let t331 = @simp.gen_rewrite_rule(fn(x330 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x330
  }, @list.List([@metric.hausdorff_space()]))
  let t326 = @term_syntax.parse_term("(b : A)")
  let t327 = @list.List([@term_syntax.parse_term("(a : A)"), t326])
  let t333 = @tactics.first_x_assum(fn(x332 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x329 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s324 = @tactics.mp_tac(x323)
        fn(x325 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s324(x325)
        }
      })(((x328 : @kernel.Thm) => @bool.specl(t327, x328))(x329))
    })(t331(x332))
  })
  let t321 = @term_syntax.parse_term("(b : A)")
  let t322 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : A)"), t321]))
  let t320 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t317 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("!(∃ a : _, SUBSET((s : (_) -> Bool), {a})) → (∃ a : _, ∃ b : _, IN(a, s) && IN(b, s) && !(a == b))")))
  let t319 = @tactics.first_x_assum(fn(x318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x314 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s315 = @tactics.mp_tac(x314)
      fn(x316 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s315(x316)
      }
    })(t317(x318))
  })
  let t313 = @list.List([@meson.asm_meson_tac(@list.List([@sets.finite_subset(), @sets.finite_sing()])), @tactics.all_tac])
  let t361 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("∃ a : A, SUBSET((s : (A) -> Bool), {a})")), t313), t319), t320), t322), @tactics.strip_tac), t333), t334), t335), t336), t337), t338), @tactics.strip_tac), t339), t340), @tactics.strip_tac), t341), t342), t343), t344), t345), t346), t360])
  let t312 = @tactics.repeat_tac(@tactics.strip_tac)
  let t310 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t311 = @tactics.spec_tac(@term_syntax.parse_term("INTER((u : (A) -> Bool), (s : (A) -> Bool))"), t310)
  let t309 = @tactics.mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET(INTER((u : (A) -> Bool), (s : (A) -> Bool)), u)")))
  let t308 = @simp.rewrite_tac(@list.List([topspace_cofinite_topology()]))
  let t307 = @simp.once_rewrite_tac(@list.List([@metric.subtopology_restrict()]))
  let t362 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t307), t308), t309), t311), t312), @tactics.eq_tac), @tactics.disch_tac), t361)
  hausdorff_space_subtopology_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, hausdorff_space(subtopology(cofinite_topology(u), s)) == FINITE(INTER(u, s))"), t362))
}

///|
let hausdorff_space_subtopology_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAUSDORFF_SPACE_SUBTOPOLOGY_COFINITE_TOPOLOGY")

///|
/// `HAUSDORFF_SPACE_SUBTOPOLOGY_COFINITE_TOPOLOGY`
pub fn hausdorff_space_subtopology_cofinite_topology() -> @kernel.Thm {
  hausdorff_space_subtopology_cofinite_topology_c.get()
}

///|
/// HAUSDORFF_SPACE_COFINITE_TOPOLOGY
fn step_35() -> Unit raise {
  let t364 = @simp.rewrite_tac(@list.List([topspace_cofinite_topology(), @sets.inter_idempot()]))
  let t363 = @simp.rewrite_tac(@list.List([hausdorff_space_subtopology_cofinite_topology()]))
  let t365 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@metric.subtopology_topspace())]))), t363), t364)
  hausdorff_space_cofinite_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, hausdorff_space(cofinite_topology(u)) == FINITE(u)"), t365))
}

///|
let hausdorff_space_cofinite_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAUSDORFF_SPACE_COFINITE_TOPOLOGY")

///|
/// `HAUSDORFF_SPACE_COFINITE_TOPOLOGY`
pub fn hausdorff_space_cofinite_topology() -> @kernel.Thm {
  hausdorff_space_cofinite_topology_c.get()
}

///|
/// cocountable_topology
fn step_36() -> Unit raise {
  cocountable_topology_c.set(@pair.new_definition(@term_syntax.parse_term("(cocountable_topology : ((A) -> Bool) -> Topology[A])((u : (A) -> Bool)) == topology(INSERT({}, {(s : (A) -> Bool) | SUBSET(s, u) && COUNTABLE(DIFF(u, s))}))")))
}

///|
let cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cocountable_topology")

///|
/// `cocountable_topology`
pub fn cocountable_topology() -> @kernel.Thm {
  cocountable_topology_c.get()
}

///|
/// OPEN_IN_COCOUNTABLE_TOPOLOGY
fn step_37() -> Unit raise {
  let t426 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t425 = @simp.asm_simp_tac(@list.List([]))
  let t424 = @tactics.exists_tac(@term_syntax.parse_term("DIFF((u : (A) -> Bool), (s : (A) -> Bool))"))
  let t423 = @tactics.match_mp_tac(@card.countable_subset())
  let t420 = @simp.rewrite_rule(@list.List([@equal.gsym(@sets.member_not_empty())]))
  let t418 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t422 = @tactics.first_x_assum(fn(x421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x419 : @kernel.Thm) => @tactics.x_choose_tac(t418, x419))(t420(x421))
  })
  let t417 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @sets.unions_subset()]))
  let t416 = @simp.gen_rewrite_tac(fn(x415 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x409 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s410 = @equal.land_conv(x409)
      fn(x411 : @kernel.Term) -> @kernel.Thm raise {
        s410(x411)
      }
    })((fn(x412 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s413 = @equal.land_conv(x412)
      fn(x414 : @kernel.Term) -> @kernel.Thm raise {
        s413(x414)
      }
    })(x415))
  }, @list.List([@sets.subset()]))
  let t407 = @term_syntax.parse_term("(v : ((A) -> Bool) -> Bool)")
  let t408 = @tactics.spec_tac(@term_syntax.parse_term("DELETE((k : ((A) -> Bool) -> Bool), {})"), t407)
  let t406 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@sets.unions_delete_empty())]))
  let t403 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((k : (_) -> Bool), INSERT((a : _), (s : (_) -> Bool))) && !(∀ x : _, IN(x, k) → x == a) → SUBSET(DELETE(k, a), s) && !(DELETE(k, a) == {})")))
  let t405 = @tactics.disch_then(fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s401 = @tactics.mp_tac(x400)
      fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s401(x402)
      }
    })(t403(x404))
  })
  let t399 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) || (r : Bool)) == (p && !q → r)"))]))
  let t398 = @simp.rewrite_tac(@list.List([@sets.empty_unions()]))
  let t427 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : ((A) -> Bool) -> Bool)")), t398), t399), t405), t406), t408), @tactics.gen_tac), t416), t417), @tactics.strip_tac), t422), t423), t424), t425), t426)
  let t397 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t396 = @simp.asm_simp_tac(@list.List([@card.countable_union()]))
  let t395 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DIFF((u : (_) -> Bool), INTER((s : (_) -> Bool), (t : (_) -> Bool))) == UNION(DIFF(u, s), DIFF(u, t))"))]))
  let t394 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (A) -> Bool)"))
  let t393 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t428 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm()])), t393), @tactics.strip_tac), t394), @tactics.strip_tac), @tactics.disj2_tac), t395), t396), t397), t427])
  let t392 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.inter_empty()]))
  let t391 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm(), @theorems.imp_conj(), @sets.forall_in_insert()]))
  let t388 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_insert()]))
  let t387 = @simp.gen_rewrite_tac(fn(x384 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s385 = @equal.land_conv(x384)
    fn(x386 : @kernel.Term) -> @kernel.Thm raise {
      s385(x386)
    }
  }, @list.List([@equal.gsym(@sets.in_())]))
  let t389 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x381 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s382 = @tactics.subst1_tac(x381)
    fn(x383 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s382(x383)
    }
  }), t387), t388)
  let t390 = @list.List([@simp.rewrite_tac(@list.List([@metric.istopology()])), t389])
  let t374 = @drule.part_match(fn(x373 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x373))
  }, @bool.conjunct2(@metric.topology_tybij()))
  let t366 = @simp.rewrite_tac(@list.List([cocountable_topology()]))
  let t429 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t366), fn(x380 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x379 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x377 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x376 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x375 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x371 : (@kernel.Thm, @kernel.Thm)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
                (fn(x367 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
                  let s368 = @tactics.mp_tac(x367)
                  fn(x369 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                    s368(x369)
                  }
                })((fn(x370 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
                  x370.0
                })(x371))
              })(@bool.eq_imp_rule(x372))
            })(t374(x375))
          })(@kernel.rator(x376))
        })(@equal.lhand(x377))
      })((fn(x378 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x378.1
      })(x379))
    })(x380)(x380)
  }), @tactics.ants_tac), t390), t391), t392), @tactics.conj_tac), t428)
  open_in_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, open_in(cocountable_topology(u), s) == (s == {} || SUBSET(s, u) && COUNTABLE(DIFF(u, s)))"), t429))
}

///|
let open_in_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OPEN_IN_COCOUNTABLE_TOPOLOGY")

///|
/// `OPEN_IN_COCOUNTABLE_TOPOLOGY`
pub fn open_in_cocountable_topology() -> @kernel.Thm {
  open_in_cocountable_topology_c.get()
}

///|
/// TOPSPACE_COCOUNTABLE_TOPOLOGY
fn step_38() -> Unit raise {
  let t432 = @sets.set_tac(@list.List([]))
  let t431 = @simp.rewrite_tac(@list.List([@sets.diff_eq_empty(), @card.countable_empty()]))
  let t430 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ s : (_) -> Bool, (P : ((_) -> Bool) -> Bool)(s) → SUBSET(s, (u : (_) -> Bool))) && P(u) → UNIONS({(s : (_) -> Bool) | P(s)}) == u")))
  let t433 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@metric.topspace(), open_in_cocountable_topology()]))), t430), t431), t432)
  topspace_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, topspace(cocountable_topology(u)) == u"), t433))
}

///|
let topspace_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TOPSPACE_COCOUNTABLE_TOPOLOGY")

///|
/// `TOPSPACE_COCOUNTABLE_TOPOLOGY`
pub fn topspace_cocountable_topology() -> @kernel.Thm {
  topspace_cocountable_topology_c.get()
}

///|
/// CLOSED_IN_COCOUNTABLE_TOPOLOGY
fn step_39() -> Unit raise {
  let t437 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t436 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (u : (_) -> Bool)) → DIFF(u, DIFF(u, s)) == s"))]))
  let t435 = @class.asm_cases_tac(@term_syntax.parse_term("SUBSET((s : (A) -> Bool), (u : (A) -> Bool))"))
  let t434 = @tactics.repeat_tac(@tactics.gen_tac)
  let t438 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.closed_in(), open_in_cocountable_topology(), topspace_cocountable_topology()])), t434), t435), t436), t437)
  closed_in_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, closed_in(cocountable_topology(u), s) == (s == u || SUBSET(s, u) && COUNTABLE(s))"), t438))
}

///|
let closed_in_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSED_IN_COCOUNTABLE_TOPOLOGY")

///|
/// `CLOSED_IN_COCOUNTABLE_TOPOLOGY`
pub fn closed_in_cocountable_topology() -> @kernel.Thm {
  closed_in_cocountable_topology_c.get()
}

///|
/// T1_SPACE_COCOUNTABLE_TOPOLOGY
fn step_40() -> Unit raise {
  let t439 = @simp.simp_tac(@list.List([@card.countable_sing(), @sets.sing_subset(), topspace_cocountable_topology()]))
  let t440 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.t1_space_closed_in_sing(), closed_in_cocountable_topology()])), t439)
  t1_space_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, t1_space(cocountable_topology(u))"), t440))
}

///|
let t1_space_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("T1_SPACE_COCOUNTABLE_TOPOLOGY")

///|
/// `T1_SPACE_COCOUNTABLE_TOPOLOGY`
pub fn t1_space_cocountable_topology() -> @kernel.Thm {
  t1_space_cocountable_topology_c.get()
}

///|
/// COCOUNTABLE_EQ_DISCRETE_TOPOLOGY
fn step_41() -> Unit raise {
  let t441 = @sets.set_tac(@list.List([]))
  let t442 = @tactics.then_tac(@simp.simp_tac(@list.List([@metric.topology_eq(), @metric.open_in_discrete_topology(), open_in_cocountable_topology(), @card.countable_diff()])), t441)
  cocountable_eq_discrete_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, COUNTABLE(u) → cocountable_topology(u) == discrete_topology(u)"), t442))
}

///|
let cocountable_eq_discrete_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COCOUNTABLE_EQ_DISCRETE_TOPOLOGY")

///|
/// `COCOUNTABLE_EQ_DISCRETE_TOPOLOGY`
pub fn cocountable_eq_discrete_topology() -> @kernel.Thm {
  cocountable_eq_discrete_topology_c.get()
}

///|
/// CONNECTED_IN_COCOUNTABLE_TOPOLOGY
fn step_42() -> Unit raise {
  let t445 = @meson.asm_meson_tac(@list.List([@card.countable_subset(), @card.countable_union()]))
  let t446 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t447 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t448 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t447, t446, t445])
  let t444 = @tactics.repeat_tac(@tactics.strip_tac)
  let t443 = @simp.simp_tac(@list.List([topspace_cocountable_topology()]))
  let t449 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.connected_in_closed_in(), closed_in_cocountable_topology()])), t443), t444), t448)
  connected_in_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, !COUNTABLE(s) && SUBSET(s, u) → connected_in(cocountable_topology(u), s)"), t449))
}

///|
let connected_in_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONNECTED_IN_COCOUNTABLE_TOPOLOGY")

///|
/// `CONNECTED_IN_COCOUNTABLE_TOPOLOGY`
pub fn connected_in_cocountable_topology() -> @kernel.Thm {
  connected_in_cocountable_topology_c.get()
}

///|
/// CONNECTED_SPACE_COCOUNTABLE_TOPOLOGY
fn step_43() -> Unit raise {
  let t454 = @simp.asm_rewrite_tac(@list.List([topspace_cocountable_topology(), @sets.subset_refl()]))
  let t453 = @tactics.match_mp_tac(connected_in_cocountable_topology())
  let t452 = @simp.rewrite_tac(@list.List([@equal.gsym(@metric.connected_in_topspace())]))
  let t451 = @simp.rewrite_tac(@list.List([@metric.connected_space_discrete_topology()]))
  let t450 = @simp.asm_simp_tac(@list.List([cocountable_eq_discrete_topology()]))
  let t455 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("COUNTABLE((u : (A) -> Bool))"))), t450), t451), t452), t453), t454)
  connected_space_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, connected_space(cocountable_topology(u)) == ((∃ a : A, SUBSET(u, {a})) || !COUNTABLE(u))"), t455))
}

///|
let connected_space_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONNECTED_SPACE_COCOUNTABLE_TOPOLOGY")

///|
/// `CONNECTED_SPACE_COCOUNTABLE_TOPOLOGY`
pub fn connected_space_cocountable_topology() -> @kernel.Thm {
  connected_space_cocountable_topology_c.get()
}

///|
/// COMPACT_IN_COCOUNTABLE_TOPOLOGY
fn step_44() -> Unit raise {
  let t500 = @meson.asm_meson_tac(@list.List([]))
  let t499 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((v : (_) -> Bool), (t : (_) -> Bool)) → (DIFF(t, v) == {}) == (t == v)"))]))
  let t498 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.simple_image()), @sets.unions_sings()]))
  let t497 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.diff_unions())]))
  let t496 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IMAGE((x : _) => DIFF((t : (_) -> Bool), {x}), (v : (_) -> Bool)) == {DIFF(t, (u : (_) -> Bool)) | IN(u, IMAGE((x : _) => {x}, v))}"))]))
  let t493 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((t : (_) -> Bool), (s : (_) -> Bool)) → !(INTER(t, (u : (_) -> Bool)) == {}) → !(INTER(s, u) == {})")))
  let t495 = @tactics.first_x_assum(fn(x494 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t493(x494))
  })
  let t492 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (A) -> Bool)"))
  let t491 = @simp.rewrite_tac(@list.List([@sets.forall_finite_subset_image(), @sets.simple_image()]))
  let t488 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t489 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.inters_gspec()])), t488)
  let t487 = @meson.asm_meson_tac(@list.List([@card.card_eq_sym(), @card.card_eq_imp_le()]))
  let t486 = @simp.rewrite_tac(@list.List([@sets.subset_diff(), @sets.countable(), @sets.ge_c()]))
  let t485 = @tactics.exists_tac(@term_syntax.parse_term("(t : (A) -> Bool)"))
  let t484 = @tactics.match_mp_tac(@card.countable_subset())
  let t483 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t490 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(a : A)")), @tactics.disch_tac), @tactics.disj2_tac), @tactics.conj_tac), t483), t484), t485), t486), t487), @tactics.all_tac, t489])
  let t482 = @tactics.repeat_tac(@tactics.conj_tac)
  let t481 = @simp.rewrite_tac(@list.List([@class.not_imp(), @sets.forall_in_gspec()]))
  let t477 = @term_syntax.parse_term("{DIFF((t : (A) -> Bool), {x}) | x : A | IN(x, t)}")
  let t480 = @tactics.disch_then(fn(x479 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x474 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s475 = @tactics.mp_tac(x474)
      fn(x476 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s475(x476)
      }
    })(((x478 : @kernel.Thm) => @bool.spec(t477, x478))(x479))
  })
  let t473 = @simp.asm_rewrite_tac(@list.List([topspace_cocountable_topology()]))
  let t472 = @simp.rewrite_tac(@list.List([@metric.compact_in_fip(), closed_in_cocountable_topology()]))
  let t471 = @simp.asm_rewrite_tac(@list.List([@sets.finite_empty()]))
  let t470 = @class.asm_cases_tac(@term_syntax.parse_term("(t : (A) -> Bool) == {}"))
  let t469 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.infinite()]))(@sets.num_infinite())]))
  let t466 = @drule.match_mp(@card.card_finite_cong())
  let t468 = @tactics.first_assum(fn(x467 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x463 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s464 = @tactics.mp_tac(x463)
      fn(x465 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s464(x465)
      }
    })(t466(x467))
  })
  let t462 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : (A) -> Bool)"))(@tactics.strip_assume_tac))
  let t461 = @simp.rewrite_tac(@list.List([@card.finite_card_lt(), @card.card_not_lt(), @card.card_le_eq_subset()]))
  let t460 = @simp.gen_rewrite_tac(fn(x459 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x459
  }, @list.List([@equal.gsym(@class.contrapos_thm())]))
  let t457 = @meson.asm_meson_tac(@list.List([@metric.compact_in_subset_topspace(), topspace_cocountable_topology()]))
  let t458 = @list.List([@tactics.then_tac(@tactics.eq_tac, @simp.asm_simp_tac(@list.List([@metric.finite_imp_compact_in(), topspace_cocountable_topology()]))), t457])
  let t456 = @class.asm_cases_tac(@term_syntax.parse_term("SUBSET((s : (A) -> Bool), (u : (A) -> Bool))"))
  let t501 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t456), t458), t460), t461), t462), t468), t469), t470), t471), @tactics.disch_tac), t472), t473), t480), t481), t482), t490), t491), t492), @tactics.strip_tac), t495), t496), t497), t498), t499), t500)
  compact_in_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, compact_in(cocountable_topology(u), s) == (SUBSET(s, u) && FINITE(s))"), t501))
}

///|
let compact_in_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_IN_COCOUNTABLE_TOPOLOGY")

///|
/// `COMPACT_IN_COCOUNTABLE_TOPOLOGY`
pub fn compact_in_cocountable_topology() -> @kernel.Thm {
  compact_in_cocountable_topology_c.get()
}

///|
/// COMPACT_SPACE_COCOUNTABLE_TOPOLOGY
fn step_45() -> Unit raise {
  let t502 = @simp.rewrite_tac(@list.List([topspace_cocountable_topology(), @sets.subset_refl()]))
  let t503 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.compact_space(), compact_in_cocountable_topology()])), t502)
  compact_space_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, compact_space(cocountable_topology(u)) == FINITE(u)"), t503))
}

///|
let compact_space_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_SPACE_COCOUNTABLE_TOPOLOGY")

///|
/// `COMPACT_SPACE_COCOUNTABLE_TOPOLOGY`
pub fn compact_space_cocountable_topology() -> @kernel.Thm {
  compact_space_cocountable_topology_c.get()
}

///|
/// HAUSDORFF_SPACE_SUBTOPOLOGY_COCOUNTABLE_TOPOLOGY
fn step_46() -> Unit raise {
  let t556 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t555 = @simp.asm_rewrite_tac(@list.List([]))
  let t553 = @tactics.exists_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t554 = @tactics.try_tac(@tactics.then_tac(@tactics.match_mp_tac(@card.countable_subset()), t553))
  let t552 = @tactics.repeat_tac(@tactics.conj_tac)
  let t551 = @simp.rewrite_tac(@list.List([@sets.not_insert_empty()]))
  let t550 = @tactics.exists_tac(@term_syntax.parse_term("INSERT((y : A), DIFF((u : (A) -> Bool), (s : (A) -> Bool)))"))
  let t549 = @tactics.exists_tac(@term_syntax.parse_term("INSERT((x : A), DIFF((u : (A) -> Bool), (s : (A) -> Bool)))"))
  let t548 = @simp.rewrite_tac(@list.List([@theorems.right_and_exists_thm()]))
  let t547 = @simp.rewrite_tac(@list.List([@sets.exists_in_gspec(), open_in_cocountable_topology()]))
  let t546 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @metric.open_in_subtopology_alt()]))
  let t544 = @term_syntax.parse_term("(y : A)")
  let t545 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t544]))
  let t557 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@metric.hausdorff_space(), @metric.topspace_subtopology_subset(), topspace_cocountable_topology()])), t545), @tactics.strip_tac), t546), t547), t548), t549), t550), t551), t552), t554), t555), t556)
  let t543 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t542 = @simp.asm_rewrite_tac(@list.List([@card.countable_union()]))
  let t541 = @tactics.exists_tac(@term_syntax.parse_term("UNION(DIFF((u : (A) -> Bool), (t : (A) -> Bool)), DIFF(u, (t' : (A) -> Bool)))"))
  let t540 = @tactics.match_mp_tac(@card.countable_subset())
  let t539 = @tactics.repeat_tac(@tactics.strip_tac)
  let t538 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t537 = @tactics.x_gen_tac(@term_syntax.parse_term("(t' : (A) -> Bool)"))
  let t536 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t535 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (A) -> Bool)"))
  let t534 = @simp.rewrite_tac(@list.List([@sets.in_inter(), open_in_cocountable_topology()]))
  let t533 = @simp.rewrite_tac(@list.List([@metric.open_in_subtopology_alt(), @sets.forall_in_gspec()]))
  let t532 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm(), @theorems.right_forall_imp_thm(), @theorems.imp_conj()]))
  let t531 = @simp.asm_simp_tac(@list.List([@metric.topspace_subtopology_subset(), topspace_cocountable_topology()]))
  let t528 = @simp.gen_rewrite_rule(fn(x527 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x527
  }, @list.List([@metric.hausdorff_space()]))
  let t523 = @term_syntax.parse_term("(b : A)")
  let t524 = @list.List([@term_syntax.parse_term("(a : A)"), t523])
  let t530 = @tactics.first_x_assum(fn(x529 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x526 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x520 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s521 = @tactics.mp_tac(x520)
        fn(x522 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s521(x522)
        }
      })(((x525 : @kernel.Thm) => @bool.specl(t524, x525))(x526))
    })(t528(x529))
  })
  let t518 = @term_syntax.parse_term("(b : A)")
  let t519 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : A)"), t518]))
  let t517 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t514 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("!(∃ a : _, SUBSET((s : (_) -> Bool), {a})) → (∃ a : _, ∃ b : _, IN(a, s) && IN(b, s) && !(a == b))")))
  let t516 = @tactics.first_x_assum(fn(x515 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x511 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s512 = @tactics.mp_tac(x511)
      fn(x513 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s512(x513)
      }
    })(t514(x515))
  })
  let t510 = @list.List([@meson.asm_meson_tac(@list.List([@card.countable_subset(), @card.countable_sing()])), @tactics.all_tac])
  let t558 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("∃ a : A, SUBSET((s : (A) -> Bool), {a})")), t510), t516), t517), t519), @tactics.strip_tac), t530), t531), t532), t533), t534), t535), @tactics.strip_tac), t536), t537), @tactics.strip_tac), t538), t539), t540), t541), t542), t543), t557])
  let t509 = @tactics.repeat_tac(@tactics.strip_tac)
  let t507 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t508 = @tactics.spec_tac(@term_syntax.parse_term("INTER((u : (A) -> Bool), (s : (A) -> Bool))"), t507)
  let t506 = @tactics.mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET(INTER((u : (A) -> Bool), (s : (A) -> Bool)), u)")))
  let t505 = @simp.rewrite_tac(@list.List([topspace_cocountable_topology()]))
  let t504 = @simp.once_rewrite_tac(@list.List([@metric.subtopology_restrict()]))
  let t559 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t504), t505), t506), t508), t509), @tactics.eq_tac), @tactics.disch_tac), t558)
  hausdorff_space_subtopology_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : (A) -> Bool, hausdorff_space(subtopology(cocountable_topology(u), s)) == COUNTABLE(INTER(u, s))"), t559))
}

///|
let hausdorff_space_subtopology_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAUSDORFF_SPACE_SUBTOPOLOGY_COCOUNTABLE_TOPOLOGY")

///|
/// `HAUSDORFF_SPACE_SUBTOPOLOGY_COCOUNTABLE_TOPOLOGY`
pub fn hausdorff_space_subtopology_cocountable_topology() -> @kernel.Thm {
  hausdorff_space_subtopology_cocountable_topology_c.get()
}

///|
/// HAUSDORFF_SPACE_COCOUNTABLE_TOPOLOGY
fn step_47() -> Unit raise {
  let t561 = @simp.rewrite_tac(@list.List([topspace_cocountable_topology(), @sets.inter_idempot()]))
  let t560 = @simp.rewrite_tac(@list.List([hausdorff_space_subtopology_cocountable_topology()]))
  let t562 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@metric.subtopology_topspace())]))), t560), t561)
  hausdorff_space_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, hausdorff_space(cocountable_topology(u)) == COUNTABLE(u)"), t562))
}

///|
let hausdorff_space_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAUSDORFF_SPACE_COCOUNTABLE_TOPOLOGY")

///|
/// `HAUSDORFF_SPACE_COCOUNTABLE_TOPOLOGY`
pub fn hausdorff_space_cocountable_topology() -> @kernel.Thm {
  hausdorff_space_cocountable_topology_c.get()
}

///|
/// KC_SPACE_COCOUNTABLE_TOPOLOGY
fn step_48() -> Unit raise {
  let t563 = @simp.simp_tac(@list.List([@card.finite_imp_countable()]))
  let t564 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.kc_space(), closed_in_cocountable_topology(), compact_in_cocountable_topology()])), t563)
  kc_space_cocountable_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, kc_space(cocountable_topology(u))"), t564))
}

///|
let kc_space_cocountable_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("KC_SPACE_COCOUNTABLE_TOPOLOGY")

///|
/// `KC_SPACE_COCOUNTABLE_TOPOLOGY`
pub fn kc_space_cocountable_topology() -> @kernel.Thm {
  kc_space_cocountable_topology_c.get()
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
}
