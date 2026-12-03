// Translated from upstream 100/konigsberg.ml; edit this file directly.

///|
/// edges
fn step_1() -> Unit raise {
  edges_c.set(@pair.new_definition(@term_syntax.parse_term("(edges : (((E) -> Bool, (V) -> Bool, (E, V) -> Bool), E) -> Bool)(((E : (E) -> Bool), (V : (V) -> Bool), (Ter : (E, V) -> Bool))) == E")))
}

///|
let edges_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("edges")

///|
/// `edges`
pub fn edges() -> @kernel.Thm {
  edges_c.get()
}

///|
/// vertices
fn step_2() -> Unit raise {
  vertices_c.set(@pair.new_definition(@term_syntax.parse_term("(vertices : (((E) -> Bool, (V) -> Bool, (E, V) -> Bool), V) -> Bool)(((E : (E) -> Bool), (V : (V) -> Bool), (Ter : (E, V) -> Bool))) == V")))
}

///|
let vertices_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("vertices")

///|
/// `vertices`
pub fn vertices() -> @kernel.Thm {
  vertices_c.get()
}

///|
/// termini
fn step_3() -> Unit raise {
  termini_c.set(@pair.new_definition(@term_syntax.parse_term("(termini : (((E) -> Bool, (V) -> Bool, (E, V) -> Bool), E, V) -> Bool)(((E : (E) -> Bool), (V : (V) -> Bool), (Ter : (E, V) -> Bool))) == Ter")))
}

///|
let termini_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("termini")

///|
/// `termini`
pub fn termini() -> @kernel.Thm {
  termini_c.get()
}

///|
/// graph
fn step_4() -> Unit raise {
  graph_c.set(@pair.new_definition(@term_syntax.parse_term("(graph : (((_) -> Bool, (_) -> Bool, (_, _) -> Bool)) -> Bool)((G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool))) == (∀ e : _, IN(e, edges(G)) → (∃ a : _, ∃ b : _, IN(a, vertices(G)) && IN(b, vertices(G)) && termini(G, e) == INSERT(a, INSERT(b, EMPTY))))")))
}

///|
let graph_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("graph")

///|
/// `graph`
pub fn graph() -> @kernel.Thm {
  graph_c.get()
}

///|
/// TERMINI_IN_VERTICES
fn step_5() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([graph(), @sets.extension(), @sets.in_insert(), @sets.not_in_empty()])), t1)
  termini_in_vertices_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool), ∀ e : _, ∀ v : _, graph(G) && IN(e, edges(G)) && IN(v, termini(G, e)) → IN(v, vertices(G))"), t2))
}

///|
let termini_in_vertices_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERMINI_IN_VERTICES")

///|
/// `TERMINI_IN_VERTICES`
pub fn termini_in_vertices() -> @kernel.Thm {
  termini_in_vertices_c.get()
}

///|
/// connects
fn step_6() -> Unit raise {
  connects_c.set(@pair.new_definition(@term_syntax.parse_term("(connects : (((_) -> Bool, (_) -> Bool, (_, _) -> Bool), _, (_, _)) -> Bool)((G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool)), (e : _), ((a : _), (b : _))) == (termini(G, e) == INSERT(a, INSERT(b, EMPTY)))")))
}

///|
let connects_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("connects")

///|
/// `connects`
pub fn connects() -> @kernel.Thm {
  connects_c.get()
}

///|
/// delete_edge
fn step_7() -> Unit raise {
  delete_edge_c.set(@pair.new_definition(@term_syntax.parse_term("(delete_edge : (_, ((_) -> Bool, _, _)) -> ((_) -> Bool, _, _))((e : _), ((E : (_) -> Bool), (V : _), (Ter : _))) == (DELETE(E, e), V, Ter)")))
}

///|
let delete_edge_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("delete_edge")

///|
/// `delete_edge`
pub fn delete_edge() -> @kernel.Thm {
  delete_edge_c.get()
}

///|
/// DELETE_EDGE_CLAUSES
fn step_8() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), delete_edge(), edges(), vertices(), termini()]))
  delete_edge_clauses_c.set(@tactics.prove(@term_syntax.parse_term("(∀ G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool), edges(delete_edge((e : _), G)) == DELETE(edges(G), e)) && (∀ G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool), vertices(delete_edge(e, G)) == vertices(G)) && (∀ G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool), termini(delete_edge(e, G)) == termini(G))"), t3))
}

///|
let delete_edge_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DELETE_EDGE_CLAUSES")

///|
/// `DELETE_EDGE_CLAUSES`
pub fn delete_edge_clauses() -> @kernel.Thm {
  delete_edge_clauses_c.get()
}

///|
/// GRAPH_DELETE_EDGE
fn step_9() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([]))
  let t5 = @tactics.then_tac(@simp.rewrite_tac(@list.List([graph(), delete_edge_clauses(), @sets.in_delete()])), t4)
  graph_delete_edge_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool), ∀ e : _, graph(G) → graph(delete_edge(e, G))"), t5))
}

///|
let graph_delete_edge_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GRAPH_DELETE_EDGE")

///|
/// `GRAPH_DELETE_EDGE`
pub fn graph_delete_edge() -> @kernel.Thm {
  graph_delete_edge_c.get()
}

///|
/// locally_finite
fn step_10() -> Unit raise {
  locally_finite_c.set(@pair.new_definition(@term_syntax.parse_term("(locally_finite : (((_) -> Bool, (_) -> Bool, (_, _) -> Bool)) -> Bool)((G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool))) == (∀ v : _, IN(v, vertices(G)) → FINITE({(e : _) | IN(e, edges(G)) && IN(v, termini(G, e))}))")))
}

///|
let locally_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("locally_finite")

///|
/// `locally_finite`
pub fn locally_finite() -> @kernel.Thm {
  locally_finite_c.get()
}

///|
/// localdegree
fn step_11() -> Unit raise {
  localdegree_c.set(@pair.new_definition(@term_syntax.parse_term("(localdegree : (((_) -> Bool, (_) -> Bool, (_, _) -> Bool), _, _) -> Num)((G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool)), (v : _), (e : _)) == (if termini(G, e) == INSERT(v, EMPTY) { 2 } else { if IN(v, termini(G, e)) { 1 } else { 0 } })")))
}

///|
let localdegree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("localdegree")

///|
/// `localdegree`
pub fn localdegree() -> @kernel.Thm {
  localdegree_c.get()
}

///|
/// degree
fn step_12() -> Unit raise {
  degree_c.set(@pair.new_definition(@term_syntax.parse_term("(degree : (((_) -> Bool, (_) -> Bool, (_, _) -> Bool), _) -> Num)((G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool)), (v : _)) == nsum({(e : _) | IN(e, edges(G)) && IN(v, termini(G, e))}, localdegree(G, v))")))
}

///|
let degree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("degree")

///|
/// `degree`
pub fn degree() -> @kernel.Thm {
  degree_c.get()
}

///|
/// DEGREE_DELETE_EDGE
fn step_13() -> Unit raise {
  let t35 = @simp.simp_tac(@list.List([localdegree(), delete_edge_clauses()]))
  let t34 = @tactics.match_mp_tac(@iterate.nsum_eq())
  let t33 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))), @int.arith_tac)])
  let t32 = @tactics.subgoal_then(@term_syntax.parse_term("nsum({(e' : E) | (IN(e', edges((G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool)))) && !(e' == (e : E))) && IN((v : V), termini(G, e'))}, localdegree(delete_edge(e, G), v)) == nsum({(e' : E) | (IN(e', edges(G)) && !(e' == e)) && IN(v, termini(G, e'))}, localdegree(G, v))"), fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s30 = @tactics.subst1_tac(x29)
    fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s30(x31)
    }
  })
  let t28 = @simp.asm_rewrite_tac(@list.List([localdegree()]))
  let t27 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t25 = @meson.asm_meson_tac(@list.List([locally_finite(), termini_in_vertices()]))
  let t24 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @sets.subset()]))
  let t23 = @tactics.exists_tac(@term_syntax.parse_term("{(e : E) | IN(e, edges((G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool)))) && IN((v : V), termini(G, e))}"))
  let t26 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t23), t24), t25), @tactics.all_tac])
  let t22 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(e' : E) | (IN(e', edges((G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool)))) && !(e' == (e : E))) && IN((v : V), termini(G, e'))})"), fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x20
    @simp.simp_tac(@list.List([@iterate.nsum_clauses(), th]))
  })
  let t18 = @simp.rewrite_tac(@list.List([delete_edge_clauses()]))
  let t17 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), localdegree()]))
  let t16 = @tactics.match_mp_tac(@iterate.nsum_eq())
  let t19 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.cond_cases_tac, @list.List([@meson.asm_meson_tac(@list.List([@sets.in_sing(), @sets.extension()])), @tactics.all_tac])), t16), t17), t18)])
  let t15 = @simp.asm_rewrite_tac(@list.List([]))
  let t14 = @class.asm_cases_tac(@term_syntax.parse_term("IN((v : V), termini((G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool)), (e : E)))"))
  let t12 = @meson.asm_meson_tac(@list.List([]))
  let t11 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_insert()]))
  let t13 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension()])), @tactics.gen_tac), @class.cond_cases_tac), t11), t12), @tactics.all_tac])
  let t10 = @tactics.subgoal_then(@term_syntax.parse_term("{(e : E) | IN(e, edges((G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool)))) && IN((v : V), termini(G, e))} == (if IN(v, termini(G, (e : E))) { INSERT(e, {(e' : E) | (IN(e', edges(G)) && !(e' == e)) && IN(v, termini(G, e'))}) } else { {(e' : E) | (IN(e', edges(G)) && !(e' == e)) && IN(v, termini(G, e'))} })"), fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s8 = @tactics.subst1_tac(x7)
    fn(x9 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s8(x9)
    }
  })
  let t6 = @simp.rewrite_tac(@list.List([degree(), delete_edge_clauses(), @sets.in_delete()]))
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6), t10), t13), t14), t15), t19), t22), t26), t27), t28), t32), t33), t34), t35)
  degree_delete_edge_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool), ∀ e : E, ∀ v : V, graph(G) && locally_finite(G) && IN(e, edges(G)) → degree(G, v) == (if termini(G, e) == INSERT(v, EMPTY) { degree(delete_edge(e, G), v) + 2 } else { if IN(v, termini(G, e)) { degree(delete_edge(e, G), v) + 1 } else { degree(delete_edge(e, G), v) } })"), t36))
}

///|
let degree_delete_edge_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEGREE_DELETE_EDGE")

///|
/// `DEGREE_DELETE_EDGE`
pub fn degree_delete_edge() -> @kernel.Thm {
  degree_delete_edge_c.get()
}

///|
let eulerian_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eulerian_RULES")

///|
/// `eulerian_RULES`
pub fn eulerian_rules() -> @kernel.Thm {
  eulerian_rules_c.get()
}

///|
let eulerian_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eulerian_INDUCT")

///|
/// `eulerian_INDUCT`
pub fn eulerian_induct() -> @kernel.Thm {
  eulerian_induct_c.get()
}

///|
let eulerian_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eulerian_CASES")

///|
/// `eulerian_CASES`
pub fn eulerian_cases() -> @kernel.Thm {
  eulerian_cases_c.get()
}

///|
/// eulerian_RULES, eulerian_INDUCT, eulerian_CASES
fn step_14() -> Unit raise {
  let (eulerian_rules, eulerian_induct, eulerian_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool), ∀ a : _, IN(a, vertices(G)) && edges(G) == EMPTY → (eulerian : (((_) -> Bool, (_) -> Bool, (_, _) -> Bool), List[_], (_, _)) -> Bool)(G, NIL, (a, a))) && (∀ G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool), ∀ a : _, ∀ b : _, ∀ c : _, ∀ e : _, ∀ es : List[_], IN(e, edges(G)) && connects(G, e, (a, b)) && eulerian(delete_edge(e, G), es, (b, c)) → eulerian(G, CONS(e, es), (a, c)))"))
  eulerian_rules_c.set(eulerian_rules)
  eulerian_induct_c.set(eulerian_induct)
  eulerian_cases_c.set(eulerian_cases)
}

///|
/// EULERIAN_FINITE
fn step_15() -> Unit raise {
  let t37 = @simp.simp_tac(@list.List([delete_edge_clauses(), @sets.finite_delete(), @sets.finite_rules()]))
  let t38 = @tactics.then_tac(@tactics.match_mp_tac(eulerian_induct()), t37)
  eulerian_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool), ∀ es : List[_], ∀ ab : (_, _), eulerian(G, es, ab) → FINITE(edges(G))"), t38))
}

///|
let eulerian_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULERIAN_FINITE")

///|
/// `EULERIAN_FINITE`
pub fn eulerian_finite() -> @kernel.Thm {
  eulerian_finite_c.get()
}

///|
/// EULERIAN_ODD_LEMMA
fn step_16() -> Unit raise {
  let t80 = @meson.asm_meson_tac(@list.List([]))
  let t79 = @simp.asm_simp_tac(@list.List([@arith.odd_add(), @calc_num.arith()]))
  let t78 = @simp.asm_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(INSERT((a : _), INSERT((b : _), EMPTY)) == INSERT((v : _), EMPTY)) == (a == b && a == v)"))]))
  let t76 = @simp.asm_simp_tac(@list.List([@arith.odd_add(), @calc_num.arith()]))
  let t77 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(INSERT((a : _), INSERT(a, EMPTY)) == INSERT((v : _), EMPTY)) == (v == a)"))])), @class.cond_cases_tac), t76), @tactics.all_tac])
  let t75 = @simp.asm_rewrite_tac(@list.List([]))
  let t74 = @class.asm_cases_tac(@term_syntax.parse_term("(b : V) == (a : V)"))
  let t73 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t72 = @tactics.disch_then(fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s70 = @tactics.subst1_tac(x69)
    fn(x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s70(x71)
    }
  })
  let t66 = @simp.gen_rewrite_rule(fn(x65 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x65
  }, @list.List([connects()]))
  let t68 = @tactics.first_x_assum(fn(x67 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s63 = @tactics.mp_tac(x62)
      fn(x64 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s63(x64)
      }
    })(t66(x67))
  })
  let t61 = @simp.asm_rewrite_tac(@list.List([]))
  let t59 = @term_syntax.parse_term("(e : E)")
  let t60 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool))"), t59]), termini_in_vertices()))
  let t58 = @tactics.disch_then(fn(x55 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s56 = @tactics.subst1_tac(x55)
    fn(x57 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s56(x57)
    }
  })
  let t53 = @simp.asm_simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t52 = @tactics.exists_tac(@term_syntax.parse_term("edges((G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool)))"))
  let t51 = @tactics.match_mp_tac(@sets.finite_subset())
  let t54 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([locally_finite()])), @tactics.gen_tac), @tactics.disch_tac), t51), t52), t53), @tactics.all_tac])
  let t48 = @term_syntax.parse_term("(v : V)")
  let t49 = @term_syntax.parse_term("(e : E)")
  let t50 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool))"), t49, t48]), degree_delete_edge()))
  let t47 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : V)"))
  let t46 = @simp.asm_simp_tac(@list.List([graph_delete_edge()]))
  let t45 = @tactics.disch_then(fn(x43 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x43
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th))
  })
  let t42 = @tactics.repeat_tac(@tactics.gen_tac)
  let t41 = @simp.simp_tac(@list.List([graph_delete_edge(), @sets.finite_delete(), delete_edge_clauses()]))
  let t39 = @simp.simp_tac(@list.List([@iterate.nsum_clauses(), @sets.finite_rules(), @calc_num.arith()]))
  let t40 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([degree(), @sets.not_in_empty(), @sets.set_rule(@term_syntax.parse_term("{(x : _) | false} == {}"))])), t39), @tactics.all_tac])
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(eulerian_induct()), @tactics.conj_tac), t40), t41), t42), t45), t46), @tactics.strip_tac), t47), @tactics.disch_tac), t50), @tactics.ants_tac), t54), t58), t60), t61), t68), t72), t73), t74), t75), t77), t78), @class.cond_cases_tac), t79), t80)
  eulerian_odd_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : ((E) -> Bool, (V) -> Bool, (E, V) -> Bool), ∀ es : List[E], ∀ ab : (V, V), eulerian(G, es, ab) → graph(G) → FINITE(edges(G)) && (∀ v : V, IN(v, vertices(G)) → ODD(degree(G, v)) == (!(FST(ab) == SND(ab)) && (v == FST(ab) || v == SND(ab))))"), t81))
}

///|
let eulerian_odd_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULERIAN_ODD_LEMMA")

///|
/// `EULERIAN_ODD_LEMMA`
pub fn eulerian_odd_lemma() -> @kernel.Thm {
  eulerian_odd_lemma_c.get()
}

///|
/// EULERIAN_ODD
fn step_17() -> Unit raise {
  let t95 = @simp.asm_simp_tac(@list.List([@pair.fst(), @pair.snd()]))
  let t92 = @drule.match_mp(eulerian_odd_lemma())
  let t94 = @tactics.disch_then(fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s90 = @tactics.mp_tac(x89)
      fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s90(x91)
      }
    })(t92(x93))
  })
  let t88 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x82 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s83 = @tactics.assume_tac(x82)
    fn(x84 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s83(x84)
    }
  }, fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s86 = @tactics.mp_tac(x85)
    fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s86(x87)
    }
  }))
  let t96 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t88), t94), t95)
  eulerian_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : ((_) -> Bool, (_) -> Bool, (_, _) -> Bool), ∀ es : List[_], ∀ a : _, ∀ b : _, graph(G) && eulerian(G, es, (a, b)) → (∀ v : _, IN(v, vertices(G)) → ODD(degree(G, v)) == (!(a == b) && (v == a || v == b)))"), t96))
}

///|
let eulerian_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULERIAN_ODD")

///|
/// `EULERIAN_ODD`
pub fn eulerian_odd() -> @kernel.Thm {
  eulerian_odd_c.get()
}

///|
/// KOENIGSBERG
fn step_18() -> Unit raise {
  let t127 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t126 = @tactics.disch_then(fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x121
    let t125 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("3"), th_1))
    let t124 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("2"), th_1))
    let t123 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("1"), th_1))
    @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("0"), th_1)), t123), t124), t125)
  })
  let t120 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(INSERT((a : _), INSERT((b : _), EMPTY)) == INSERT((x : _), EMPTY)) == (x == a && a == b)"))]))
  let t119 = @simp.asm_rewrite_tac(@list.List([localdegree(), @sets.in_insert(), @sets.not_in_empty(), @calc_num.arith()]))
  let t118 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty(), @calc_num.arith()]))
  let t117 = @simp.simp_tac(@list.List([@iterate.nsum_clauses(), @sets.finite_insert(), @sets.finite_empty()]))
  let t116 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (a : _)} == {a}"))]))
  let t115 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (a : _) || (P : (_) -> Bool)(x)} == INSERT(a, {(x : _) | P(x)})"))]))
  let t114 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t113 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty(), @calc_num.arith()]))
  let t112 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t111 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t110 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("(IN((a : _), (s : (_) -> Bool)) && IN((k : _), (t : (_) -> Bool))) == !(IN(a, s) → !IN(k, t))"))]))
  let t109 = @simp.asm_rewrite_tac(@list.List([degree(), edges()]))
  let t108 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t107 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t105 = @meson.meson_tac(@list.List([]))
  let t104 = @simp.asm_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(INSERT((a : _), INSERT((b : _), EMPTY)) == INSERT((x : _), INSERT((y : _), EMPTY))) == (a == x && b == y || a == y && b == x)"))]))
  let t103 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([graph()])), @tactics.gen_tac), t103), @tactics.strip_tac), t104), t105), @tactics.all_tac])
  let t102 = @tactics.disch_then(fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x100
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th))
  })
  let t99 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_forall()), @tactics.gen_tac))
  let t98 = @simp.rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t97 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(G : ((Num) -> Bool, (Num) -> Bool, (Num, Num) -> Bool))"), eulerian_odd()))
  let t128 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t97), t98), t99), t102), @tactics.ants_tac), t106), t107), t108), t109), t110), t111), t112), t113), t114), t115), t116), t117), t118), t119), t120), t126), t127), @int.arith_tac)
  koenigsberg_c.set(@tactics.prove(@term_syntax.parse_term("∀ G : ((Num) -> Bool, (Num) -> Bool, (Num, Num) -> Bool), vertices(G) == INSERT(0, INSERT(1, INSERT(2, INSERT(3, EMPTY)))) && edges(G) == INSERT(10, INSERT(20, INSERT(30, INSERT(40, INSERT(50, INSERT(60, INSERT(70, EMPTY))))))) && termini(G, 10) == INSERT(0, INSERT(1, EMPTY)) && termini(G, 20) == INSERT(0, INSERT(2, EMPTY)) && termini(G, 30) == INSERT(0, INSERT(3, EMPTY)) && termini(G, 40) == INSERT(1, INSERT(2, EMPTY)) && termini(G, 50) == INSERT(1, INSERT(2, EMPTY)) && termini(G, 60) == INSERT(2, INSERT(3, EMPTY)) && termini(G, 70) == INSERT(2, INSERT(3, EMPTY)) → !(∃ es : List[Num], ∃ a : Num, ∃ b : Num, eulerian(G, es, (a, b)))"), t128))
}

///|
let koenigsberg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("KOENIGSBERG")

///|
/// `KOENIGSBERG`
pub fn koenigsberg() -> @kernel.Thm {
  koenigsberg_c.get()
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
}
