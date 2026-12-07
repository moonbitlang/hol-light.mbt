// Translated from upstream RichterHilbertAxiomGeometry/Topology.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("RichterHilbertAxiomGeometry/Topology")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// RichterHilbertAxiomGeometry/Topology.ml:23
fn step_1() -> Unit raise {
  @readable.parseasinfix("∉", (11L, "right"))
}

///|
/// NOTIN
fn step_2() -> Unit raise {
  thm_store.set("NOTIN", @readable.newdefinition("∀ a : _, ∀ l : (_) -> Bool, (NOTIN : (_, (_) -> Bool) -> Bool)(a, l) == !IN(a, l)"))
}

///|
/// DIFF_UNION
fn step_3() -> Unit raise {
  thm_store.set("DIFF_UNION", @readable.prove(
    "∀ u : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, DIFF(u, UNION(s, t)) == INTER(DIFF(u, s), DIFF(u, t))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// DIFF_INTER
fn step_5() -> Unit raise {
  thm_store.set("DIFF_INTER", @readable.prove(
    "∀ u : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, DIFF(u, INTER(s, t)) == UNION(DIFF(u, s), DIFF(u, t))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// DIFF_REFL
fn step_6() -> Unit raise {
  thm_store.set("DIFF_REFL", @readable.prove(
    "∀ u : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, u) → DIFF(u, DIFF(u, t)) == t",
    @readable.by(@readable.set, []),
  ))
}

///|
/// DIFF_SUBSET
fn step_7() -> Unit raise {
  thm_store.set("DIFF_SUBSET", @readable.prove(
    "∀ u : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, t) → SUBSET(DIFF(s, u), DIFF(t, u))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// DOUBLE_DIFF_UNION
fn step_8() -> Unit raise {
  thm_store.set("DOUBLE_DIFF_UNION", @readable.prove(
    "∀ A : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, DIFF(DIFF(A, s), t) == DIFF(A, UNION(s, t))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// SUBSET_COMPLEMENT
fn step_9() -> Unit raise {
  thm_store.set("SUBSET_COMPLEMENT", @readable.prove(
    "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ A : (_) -> Bool, SUBSET(s, A) → SUBSET(s, DIFF(A, t)) == (INTER(s, t) == {})",
    @readable.by(@readable.set, []),
  ))
}

///|
/// COMPLEMENT_DISJOINT
fn step_10() -> Unit raise {
  thm_store.set("COMPLEMENT_DISJOINT", @readable.prove(
    "∀ A : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, A) → SUBSET(s, t) == (INTER(s, DIFF(A, t)) == {})",
    @readable.by(@readable.set, []),
  ))
}

///|
/// COMPLEMENT_DUALITY
fn step_11() -> Unit raise {
  thm_store.set("COMPLEMENT_DUALITY", @readable.prove(
    "∀ A : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, A) && SUBSET(t, A) → (s == t) == (DIFF(A, s) == DIFF(A, t))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// COMPLEMENT_DUALITY_UNION
fn step_12() -> Unit raise {
  thm_store.set("COMPLEMENT_DUALITY_UNION", @readable.prove(
    "∀ A : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, A) && SUBSET(t, A) && SUBSET((u : (_) -> Bool), A) → (s == UNION(t, u)) == (DIFF(A, s) == INTER(DIFF(A, t), DIFF(A, u)))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// SUBSET_DUALITY
fn step_13() -> Unit raise {
  thm_store.set("SUBSET_DUALITY", @readable.prove(
    "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(t, u) → SUBSET(DIFF(s, u), DIFF(s, t))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// COMPLEMENT_INTER_DIFF
fn step_14() -> Unit raise {
  thm_store.set("COMPLEMENT_INTER_DIFF", @readable.prove(
    "∀ A : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, A) → DIFF(s, t) == INTER(s, DIFF(A, t))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// INTERS_SUBSET
fn step_15() -> Unit raise {
  thm_store.set("INTERS_SUBSET", @readable.prove(
    "∀ f : ((_) -> Bool) -> Bool, ∀ t : (_) -> Bool, !(f == {}) && (∀ s : (_) -> Bool, IN(s, f) → SUBSET(s, t)) → SUBSET(INTERS(f), t)",
    @readable.by(@readable.set, []),
  ))
}

///|
/// IN_SET_FUNCTION_PREDICATE
fn step_16() -> Unit raise {
  thm_store.set("IN_SET_FUNCTION_PREDICATE", @readable.prove(
    "∀ x : _, ∀ f : (_) -> _, ∀ P : (_) -> Bool, IN(x, {f((y : _)) | P(y)}) == (∃ y : _, x == f(y) && P(y))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// INTER_TENSOR
fn step_17() -> Unit raise {
  thm_store.set("INTER_TENSOR", @readable.prove(
    "∀ s : (_) -> Bool, ∀ s' : (_) -> Bool, ∀ t : (_) -> Bool, ∀ t' : (_) -> Bool, SUBSET(s, s') && SUBSET(t, t') → SUBSET(INTER(s, t), INTER(s', t'))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// UNION_TENSOR
fn step_18() -> Unit raise {
  thm_store.set("UNION_TENSOR", @readable.prove(
    "∀ s : (_) -> Bool, ∀ s' : (_) -> Bool, ∀ t : (_) -> Bool, ∀ t' : (_) -> Bool, SUBSET(s, s') && SUBSET(t, t') → SUBSET(UNION(s, t), UNION(s', t'))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// ExistsTensorInter
fn step_19() -> Unit raise {
  thm_store.set("ExistsTensorInter", @readable.prove(
    "∀ F : ((_) -> Bool) -> Bool, ∀ G : ((_) -> Bool) -> Bool, ∀ H : ((_) -> Bool) -> Bool, (∀ x : (_) -> Bool, ∀ y : (_) -> Bool, F(x) && G(y) → H(INTER(x, y))) → (∃ x : (_) -> Bool, F(x)) && (∃ y : (_) -> Bool, G(y)) → (∃ z : (_) -> Bool, H(z))",
    @readable.by(@readable.fol, []),
  ))
}

///|
/// istopology
fn step_21() -> Unit raise {
  thm_store.set("istopology", @readable.newdefinition("(istopology : (((_) -> Bool, ((_) -> Bool) -> Bool)) -> Bool)(((X : (_) -> Bool), (L : ((_) -> Bool) -> Bool))) == ((∀ U : (_) -> Bool, IN(U, L) → SUBSET(U, X)) && IN({}, L) && IN(X, L) && (∀ s : (_) -> Bool, ∀ t : (_) -> Bool, IN(s, L) && IN(t, L) → IN(INTER(s, t), L)) && (∀ k : ((_) -> Bool) -> Bool, SUBSET(k, L) → IN(UNIONS(k), L)))"))
}

///|
/// UnderlyingSpace
fn step_22() -> Unit raise {
  thm_store.set("UnderlyingSpace", @readable.newdefinition("(UnderlyingSpace : ((_, _)) -> _)((alpha : (_, _))) == FST(alpha)"))
}

///|
/// OpenSets
fn step_23() -> Unit raise {
  thm_store.set("OpenSets", @readable.newdefinition("(OpenSets : ((_, _)) -> _)((alpha : (_, _))) == SND(alpha)"))
}

///|
/// ExistsTopology
fn step_24() -> Unit raise {
  thm_store.set("ExistsTopology", @readable.prove(
    "∀ X : (_) -> Bool, ∃ alpha : ((_) -> Bool, ((_) -> Bool) -> Bool), istopology(alpha) && UnderlyingSpace(alpha) == X",
    @readable.steps(
      [
        @readable.intro_tac("forall X"),
        @readable.consider(
          "L",
          "∃ L : ((_) -> Bool) -> Bool, L == {(U : (_) -> Bool) | SUBSET(U, X)}",
          "Lexists",
          @readable.by(@readable.fol, []),
        ),
        @readable.exists("(X, L)"),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("istopology", () => thm_store.get("istopology")),
            @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
            @readable.Label("Lexists"),
            @readable.Thm("UnderlyingSpace", () => thm_store.get("UnderlyingSpace")),
          ],
        ),
        @readable.by(@readable.set, []),
      ],
    ),
  ))
}

///|
/// topology_tybij_th
fn step_29() -> Unit raise {
  thm_store.set("topology_tybij_th", @readable.prove(
    "∃ t : ((_) -> Bool, ((_) -> Bool) -> Bool), istopology(t)",
    @readable.by(
      @readable.fol,
      [@readable.Thm("ExistsTopology", () => thm_store.get("ExistsTopology"))],
    ),
  ))
}

///|
/// topology_tybij
fn step_31() -> Unit raise {
  thm_store.set("topology_tybij", @class.new_type_definition("topology", ("mk_topology", "dest_topology"), thm_store.get("topology_tybij_th")))
}

///|
/// ISTOPOLOGYdest_topology
fn step_32() -> Unit raise {
  thm_store.set("ISTOPOLOGYdest_topology", @readable.prove(
    "∀ alpha : Topology[_], istopology(dest_topology(alpha))",
    @readable.by(
      @readable.fol,
      [@readable.Thm("topology_tybij", () => thm_store.get("topology_tybij"))],
    ),
  ))
}

///|
/// OpenIn
fn step_34() -> Unit raise {
  thm_store.set("OpenIn", @readable.newdefinition("∀ alpha : Topology[_], (open_in : (Topology[_], (_) -> Bool) -> Bool)(alpha) == OpenSets(dest_topology(alpha))"))
}

///|
/// topspace
fn step_35() -> Unit raise {
  thm_store.set("topspace", @readable.newdefinition("∀ alpha : Topology[_], (topspace : (Topology[_], _) -> Bool)(alpha) == UnderlyingSpace(dest_topology(alpha))"))
}

///|
/// TopologyPAIR
fn step_36() -> Unit raise {
  thm_store.set("TopologyPAIR", @readable.prove(
    "∀ alpha : Topology[_], dest_topology(alpha) == (topspace(alpha), open_in(alpha))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
        @readable.Thm("OpenIn", () => thm_store.get("OpenIn")),
        @readable.Thm("topspace", () => thm_store.get("topspace")),
        @readable.Thm("UnderlyingSpace", () => thm_store.get("UnderlyingSpace")),
        @readable.Thm("OpenSets", () => thm_store.get("OpenSets")),
      ],
    ),
  ))
}

///|
/// Topology_Eq
fn step_41() -> Unit raise {
  thm_store.set("Topology_Eq", @readable.prove(
    "∀ alpha : Topology[_], ∀ beta : Topology[_], (topspace(alpha) == topspace(beta) && (∀ U : (_) -> Bool, open_in(alpha, U) == open_in(beta, U))) == (alpha == beta)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta"),
        @readable.eq_tac("Right", @readable.by(@readable.fol, [])),
        @readable.intro_tac("H1 H2"),
        @readable.have(
          "dest_topology(alpha) == dest_topology(beta)",
          "",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("TopologyPAIR", () => thm_store.get("TopologyPAIR")),
              @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("FUN_EQ_THM", () => @class.thm("FUN_EQ_THM")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Thm("topology_tybij", () => thm_store.get("topology_tybij"))],
        ),
      ],
    ),
  ))
}

///|
/// OpenInCLAUSES
fn step_45() -> Unit raise {
  thm_store.set("OpenInCLAUSES", @readable.prove(
    "∀ alpha : Topology[_], ∀ X : (_) -> Bool, topspace(alpha) == X → (∀ U : (_) -> Bool, open_in(alpha, U) → SUBSET(U, X)) && open_in(alpha, {}) && open_in(alpha, X) && (∀ s : (_) -> Bool, ∀ t : (_) -> Bool, open_in(alpha, s) && open_in(alpha, t) → open_in(alpha, INTER(s, t))) && (∀ k : ((_) -> Bool) -> Bool, (∀ s : (_) -> Bool, IN(s, k) → open_in(alpha, s)) → open_in(alpha, UNIONS(k)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha X, H1"),
        @readable.consider(
          "L",
          "∃ L : ((_) -> Bool) -> Bool, L == open_in(alpha)",
          "Ldef",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "istopology((X, L))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("Ldef"),
              @readable.Thm("TopologyPAIR", () => thm_store.get("TopologyPAIR")),
              @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
              @readable.Thm("ISTOPOLOGYdest_topology", () => thm_store.get("ISTOPOLOGYdest_topology")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Ldef"),
            @readable.Prev,
            @readable.Thm("istopology", () => thm_store.get("istopology")),
            @readable.Thm("IN", () => @sets.thm("IN")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_SUBSET
fn step_49() -> Unit raise {
  thm_store.set("OPEN_IN_SUBSET", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, open_in(alpha, s) → SUBSET(s, topspace(alpha))",
    @readable.by(@readable.fol, [@readable.Thm("OpenInCLAUSES", () => thm_store.get("OpenInCLAUSES"))]),
  ))
}

///|
/// OPEN_IN_EMPTY
fn step_51() -> Unit raise {
  thm_store.set("OPEN_IN_EMPTY", @readable.prove(
    "∀ alpha : Topology[_], open_in(alpha, {})",
    @readable.by(@readable.fol, [@readable.Thm("OpenInCLAUSES", () => thm_store.get("OpenInCLAUSES"))]),
  ))
}

///|
/// OPEN_IN_INTER
fn step_52() -> Unit raise {
  thm_store.set("OPEN_IN_INTER", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, open_in(alpha, s) && open_in(alpha, t) → open_in(alpha, INTER(s, t))",
    @readable.by(@readable.fol, [@readable.Thm("OpenInCLAUSES", () => thm_store.get("OpenInCLAUSES"))]),
  ))
}

///|
/// OPEN_IN_UNIONS
fn step_53() -> Unit raise {
  thm_store.set("OPEN_IN_UNIONS", @readable.prove(
    "∀ alpha : Topology[_], ∀ k : ((_) -> Bool) -> Bool, (∀ s : (_) -> Bool, IN(s, k) → open_in(alpha, s)) → open_in(alpha, UNIONS(k))",
    @readable.by(@readable.fol, [@readable.Thm("OpenInCLAUSES", () => thm_store.get("OpenInCLAUSES"))]),
  ))
}

///|
/// OpenInTopspace
fn step_54() -> Unit raise {
  thm_store.set("OpenInTopspace", @readable.prove(
    "∀ alpha : Topology[_], open_in(alpha, topspace(alpha))",
    @readable.by(@readable.fol, [@readable.Thm("OpenInCLAUSES", () => thm_store.get("OpenInCLAUSES"))]),
  ))
}

///|
/// OPEN_IN_UNION
fn step_55() -> Unit raise {
  thm_store.set("OPEN_IN_UNION", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, open_in(alpha, s) && open_in(alpha, t) → open_in(alpha, UNION(s, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H"),
        @readable.have(
          "∀ x : (_) -> Bool, IN(x, {s, t}) == (x == s || x == t)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("IN_INSERT", () => @sets.thm("IN_INSERT")),
              @readable.Thm("NOT_IN_EMPTY", () => @sets.thm("NOT_IN_EMPTY")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("UNIONS_2", () => @sets.thm("UNIONS_2")),
            @readable.Label("H"),
            @readable.Thm("OPEN_IN_UNIONS", () => thm_store.get("OPEN_IN_UNIONS")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_TOPSPACE
fn step_60() -> Unit raise {
  thm_store.set("OPEN_IN_TOPSPACE", @readable.prove(
    "∀ alpha : Topology[_], open_in(alpha, topspace(alpha))",
    @readable.by(@readable.fol, [@readable.Thm("OpenInCLAUSES", () => thm_store.get("OpenInCLAUSES"))]),
  ))
}

///|
/// OPEN_IN_INTERS
fn step_61() -> Unit raise {
  thm_store.set("OPEN_IN_INTERS", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : ((_) -> Bool) -> Bool, FINITE(s) && !(s == {}) && (∀ t : (_) -> Bool, IN(t, s) → open_in(alpha, t)) → open_in(alpha, INTERS(s))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha"),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("IMP_CONJ", () => @theorems.thm("IMP_CONJ"))],
        ),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("FINITE_INDUCT", () => @sets.thm("FINITE_INDUCT")),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("INTERS_INSERT", () => @sets.thm("INTERS_INSERT")),
            @readable.Thm("NOT_INSERT_EMPTY", () => @sets.thm("NOT_INSERT_EMPTY")),
            @readable.Thm("FORALL_IN_INSERT", () => @sets.thm("FORALL_IN_INSERT")),
          ],
        ),
        @readable.intro_tac("forall x s, H1, xWorks sWorks"),
        @readable.assuming(
          "!(s == {})",
          "Nonempty",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("INTERS_0", () => @sets.thm("INTERS_0")),
              @readable.Thm("INTER_UNIV", () => @sets.thm("INTER_UNIV")),
              @readable.Label("xWorks"),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("xWorks"),
            @readable.Label("Nonempty"),
            @readable.Label("H1"),
            @readable.Label("sWorks"),
            @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_SUBOPEN
fn step_71() -> Unit raise {
  thm_store.set("OPEN_IN_SUBOPEN", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, open_in(alpha, s) == (∀ x : _, IN(x, s) → (∃ t : (_) -> Bool, open_in(alpha, t) && IN(x, t) && SUBSET(t, s)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s"),
        @readable.eq_tac("Left", @readable.by(@readable.set, [])),
        @readable.intro_tac("ALLtExist"),
        @readable.consider(
          "f",
          "∃ f : (_, _) -> Bool, ∀ x : _, IN(x, s) → open_in(alpha, f(x)) && IN(x, f(x)) && SUBSET(f(x), s)",
          "fExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ALLtExist"),
              @readable.Thm("SKOLEM_THM_GEN", () => @readable.thm("SKOLEM_THM_GEN")),
            ],
          ),
        ),
        @readable.have(
          "s == UNIONS(IMAGE(f, s))",
          "",
          @readable.by(@readable.set, [@readable.Prev]),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("fExists"),
            @readable.Thm("FORALL_IN_IMAGE", () => @sets.thm("FORALL_IN_IMAGE")),
            @readable.Thm("OPEN_IN_UNIONS", () => thm_store.get("OPEN_IN_UNIONS")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// closed_in
fn step_74() -> Unit raise {
  thm_store.set("closed_in", @readable.newdefinition("∀ alpha : Topology[_], ∀ s : (_) -> Bool, (closed_in : (Topology[_], (_) -> Bool) -> Bool)(alpha, s) == (SUBSET(s, topspace(alpha)) && open_in(alpha, DIFF(topspace(alpha), s)))"))
}

///|
/// CLOSED_IN_SUBSET
fn step_75() -> Unit raise {
  thm_store.set("CLOSED_IN_SUBSET", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, closed_in(alpha, s) → SUBSET(s, topspace(alpha))",
    @readable.by(@readable.fol, [@readable.Thm("closed_in", () => thm_store.get("closed_in"))]),
  ))
}

///|
/// CLOSED_IN_EMPTY
fn step_77() -> Unit raise {
  thm_store.set("CLOSED_IN_EMPTY", @readable.prove(
    "∀ alpha : Topology[_], closed_in(alpha, {})",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("EMPTY_SUBSET", () => @sets.thm("EMPTY_SUBSET")),
        @readable.Thm("DIFF_EMPTY", () => @sets.thm("DIFF_EMPTY")),
        @readable.Thm("OPEN_IN_TOPSPACE", () => thm_store.get("OPEN_IN_TOPSPACE")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_TOPSPACE
fn step_81() -> Unit raise {
  thm_store.set("CLOSED_IN_TOPSPACE", @readable.prove(
    "∀ alpha : Topology[_], closed_in(alpha, topspace(alpha))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
        @readable.Thm("DIFF_EQ_EMPTY", () => @sets.thm("DIFF_EQ_EMPTY")),
        @readable.Thm("OPEN_IN_EMPTY", () => thm_store.get("OPEN_IN_EMPTY")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_UNION
fn step_85() -> Unit raise {
  thm_store.set("CLOSED_IN_UNION", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, closed_in(alpha, s) && closed_in(alpha, t) → closed_in(alpha, UNION(s, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, Hst"),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Hst"),
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            @readable.Thm("DIFF_UNION", () => thm_store.get("DIFF_UNION")),
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_INTERS
fn step_88() -> Unit raise {
  thm_store.set("CLOSED_IN_INTERS", @readable.prove(
    "∀ alpha : Topology[_], ∀ k : ((_) -> Bool) -> Bool, !(k == {}) && (∀ s : (_) -> Bool, IN(s, k) → closed_in(alpha, s)) → closed_in(alpha, INTERS(k))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha k, H1 H2"),
        @readable.consider(
          "X",
          "∃ X : (_) -> Bool, X == topspace(alpha)",
          "Xdef",
          @readable.by(@readable.fol, []),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Rule(@equal.gsym, @readable.Label("Xdef")),
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            @readable.Thm("DIFF_INTERS", () => @sets.thm("DIFF_INTERS")),
            @readable.Thm("SIMPLE_IMAGE", () => @sets.thm("SIMPLE_IMAGE")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Label("Xdef"),
            @readable.Thm("INTERS_SUBSET", () => thm_store.get("INTERS_SUBSET")),
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            @readable.Thm("FORALL_IN_IMAGE", () => @sets.thm("FORALL_IN_IMAGE")),
            @readable.Thm("OPEN_IN_UNIONS", () => thm_store.get("OPEN_IN_UNIONS")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_FORALL_IN
fn step_93() -> Unit raise {
  thm_store.set("CLOSED_IN_FORALL_IN", @readable.prove(
    "∀ alpha : Topology[_], ∀ P : (_) -> Bool, ∀ Q : (_, _) -> Bool, !(P == {}) && (∀ a : _, P(a) → closed_in(alpha, {(x : _) | Q(a, x)})) → closed_in(alpha, {(x : _) | ∀ a : _, P(a) → Q(a, x)})",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha P Q, Pnonempty H1"),
        @readable.consider(
          "f",
          "∃ f : ((_) -> Bool) -> Bool, f == {{(x : _) | Q((a : _), x)} | P(a)}",
          "fDef",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "!(f == {})",
          "fNonempty",
          @readable.by(
            @readable.set,
            [@readable.Label("fDef"), @readable.Label("Pnonempty")],
          ),
        ),
        @readable.have(
          "(∀ a : _, P(a) → closed_in(alpha, {(x : _) | Q(a, x)})) == (∀ s : (_) -> Bool, IN(s, f) → closed_in(alpha, s))",
          "",
          @readable.by(
            @readable.simplify,
            [
              @readable.Label("fDef"),
              @readable.Thm("FORALL_IN_GSPEC", () => @sets.thm("FORALL_IN_GSPEC")),
            ],
          ),
        ),
        @readable.have(
          "closed_in(alpha, INTERS(f))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("fNonempty"),
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("CLOSED_IN_INTERS", () => thm_store.get("CLOSED_IN_INTERS")),
            ],
          ),
        ),
        @readable.by_thm(th => @tactics.mp_tac(th), @readable.Prev),
        @readable.have(
          "{(x : _) | ∀ a : _, P(a) → IN(x, {(x : _) | Q(a, x)})} == {(x : _) | ∀ a : _, P(a) → Q(a, x)}",
          "",
          @readable.by(@readable.set, []),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("fDef"),
            @readable.Thm("INTERS_GSPEC", () => @sets.thm("INTERS_GSPEC")),
            @readable.Prev,
          ],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_INTER
fn step_98() -> Unit raise {
  thm_store.set("CLOSED_IN_INTER", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, closed_in(alpha, s) && closed_in(alpha, t) → closed_in(alpha, INTER(s, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, Hs Ht"),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("INTERS_2", () => @sets.thm("INTERS_2")),
            ),
          ],
        ),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("CLOSED_IN_INTERS", () => thm_store.get("CLOSED_IN_INTERS")),
        ),
        @readable.by(@readable.set, [@readable.Label("Hs"), @readable.Label("Ht")]),
      ],
    ),
  ))
}

///|
/// OPEN_IN_CLOSED_IN_EQ
fn step_100() -> Unit raise {
  thm_store.set("OPEN_IN_CLOSED_IN_EQ", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, open_in(alpha, s) == (SUBSET(s, topspace(alpha)) && closed_in(alpha, DIFF(topspace(alpha), s)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.TermRule(
              @sets.set_rule,
              "DIFF((X : (_) -> Bool), DIFF(X, s)) == INTER(X, s) && (SUBSET(s, X) → INTER(X, s) == s)",
            ),
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_CLOSED_IN
fn step_104() -> Unit raise {
  thm_store.set("OPEN_IN_CLOSED_IN", @readable.prove(
    "∀ s : (_) -> Bool, SUBSET(s, topspace((alpha : Topology[_]))) → open_in(alpha, s) == closed_in(alpha, DIFF(topspace(alpha), s))",
    @readable.by(
      @readable.fol,
      [@readable.Thm("OPEN_IN_CLOSED_IN_EQ", () => thm_store.get("OPEN_IN_CLOSED_IN_EQ"))],
    ),
  ))
}

///|
/// OPEN_IN_DIFF
fn step_106() -> Unit raise {
  thm_store.set("OPEN_IN_DIFF", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, open_in(alpha, s) && closed_in(alpha, t) → open_in(alpha, DIFF(s, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1 H2"),
        @readable.consider(
          "X",
          "∃ X : (_) -> Bool, X == topspace(alpha)",
          "Xdef",
          @readable.by(@readable.fol, []),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("COMPLEMENT_INTER_DIFF", () => thm_store.get("COMPLEMENT_INTER_DIFF")),
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            @readable.Prev,
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_DIFF
fn step_108() -> Unit raise {
  thm_store.set("CLOSED_IN_DIFF", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, closed_in(alpha, s) && open_in(alpha, t) → closed_in(alpha, DIFF(s, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1 H2"),
        @readable.consider(
          "X",
          "∃ X : (_) -> Bool, X == topspace(alpha)",
          "Xdef",
          @readable.by(@readable.fol, []),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("COMPLEMENT_INTER_DIFF", () => thm_store.get("COMPLEMENT_INTER_DIFF")),
            @readable.Label("H1"),
            @readable.Prev,
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
            @readable.Label("H2"),
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            @readable.Thm("CLOSED_IN_INTER", () => thm_store.get("CLOSED_IN_INTER")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_UNIONS
fn step_111() -> Unit raise {
  thm_store.set("CLOSED_IN_UNIONS", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : ((_) -> Bool) -> Bool, FINITE(s) && (∀ t : (_) -> Bool, IN(t, s) → closed_in(alpha, t)) → closed_in(alpha, UNIONS(s))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha"),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("IMP_CONJ", () => @theorems.thm("IMP_CONJ"))],
        ),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("FINITE_INDUCT", () => @sets.thm("FINITE_INDUCT")),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("UNIONS_INSERT", () => @sets.thm("UNIONS_INSERT")),
            @readable.Thm("UNIONS_0", () => @sets.thm("UNIONS_0")),
            @readable.Thm("CLOSED_IN_EMPTY", () => thm_store.get("CLOSED_IN_EMPTY")),
            @readable.Thm("IN_INSERT", () => @sets.thm("IN_INSERT")),
            @readable.Thm("CLOSED_IN_UNION", () => thm_store.get("CLOSED_IN_UNION")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// subtopology
fn step_116() -> Unit raise {
  thm_store.set("subtopology", @readable.newdefinition("∀ alpha : Topology[_], ∀ u : (_) -> Bool, (subtopology : (Topology[_], (_) -> Bool) -> Topology[_])(alpha, u) == mk_topology((u, {INTER((s : (_) -> Bool), u) | open_in(alpha, s)}))"))
}

///|
/// IstopologySubtopology
fn step_117() -> Unit raise {
  thm_store.set("IstopologySubtopology", @readable.prove(
    "∀ alpha : Topology[A], ∀ u : (A) -> Bool, SUBSET(u, topspace(alpha)) → istopology((u, {INTER((s : (A) -> Bool), u) | open_in(alpha, s)}))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha u, H1"),
        @readable.have(
          "{} == INTER({}, u) && open_in(alpha, {})",
          "emptysetOpen",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("INTER_EMPTY", () => @sets.thm("INTER_EMPTY")),
              @readable.Thm("OPEN_IN_EMPTY", () => thm_store.get("OPEN_IN_EMPTY")),
            ],
          ),
        ),
        @readable.have(
          "u == INTER(topspace(alpha), u) && open_in(alpha, topspace(alpha))",
          "uOpen",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("OPEN_IN_TOPSPACE", () => thm_store.get("OPEN_IN_TOPSPACE")),
              @readable.Label("H1"),
              @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
              @readable.Thm(
                "SUBSET_INTER_ABSORPTION",
                () => @sets.thm("SUBSET_INTER_ABSORPTION"),
              ),
            ],
          ),
        ),
        @readable.have(
          "∀ s' : (A) -> Bool, ∀ s : (A) -> Bool, open_in(alpha, s') && open_in(alpha, s) → open_in(alpha, INTER(s', s)) && INTER(INTER(s', u), INTER(s, u)) == INTER(INTER(s', s), u)",
          "interOpen",
          @readable.steps(
            [
              @readable.intro_tac("forall s' s, H1 H2"),
              @readable.by(
                @readable.set,
                [
                  @readable.ThmsTermRule(
                    ths => tm => @meson.meson(ths, tm),
                    [
                      @readable.Label("H1"),
                      @readable.Label("H2"),
                      @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
                    ],
                    "open_in(alpha, INTER(s', s))",
                  ),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "∀ k : ((A) -> Bool) -> Bool, SUBSET(k, {(s : (A) -> Bool) | open_in(alpha, s)}) → open_in(alpha, UNIONS(k)) && UNIONS(IMAGE((s : (A) -> Bool) => INTER(s, u), k)) == INTER(UNIONS(k), u)",
          "unionsOpen",
          @readable.steps(
            [
              @readable.intro_tac("forall k, kProp"),
              @readable.have(
                "open_in(alpha, UNIONS(k))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("kProp"),
                    @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
                    @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
                    @readable.Thm("OPEN_IN_UNIONS", () => thm_store.get("OPEN_IN_UNIONS")),
                  ],
                ),
              ),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Prev,
                  @readable.Thm("UNIONS_IMAGE", () => @sets.thm("UNIONS_IMAGE")),
                  @readable.Thm("UNIONS_GSPEC", () => @sets.thm("UNIONS_GSPEC")),
                  @readable.Thm("INTER_UNIONS", () => @sets.thm("INTER_UNIONS")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "{INTER((s : (A) -> Bool), u) | open_in(alpha, s)} == IMAGE((s : (A) -> Bool) => INTER(s, u), {(s : (A) -> Bool) | open_in(alpha, s)})",
          "",
          @readable.by(@readable.set, []),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("istopology", () => thm_store.get("istopology")),
            @readable.Thm(
              "IN_SET_FUNCTION_PREDICATE",
              () => thm_store.get("IN_SET_FUNCTION_PREDICATE"),
            ),
            @readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM")),
            @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
            @readable.Prev,
            @readable.Thm("FORALL_SUBSET_IMAGE", () => @sets.thm("FORALL_SUBSET_IMAGE")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("emptysetOpen"),
            @readable.Label("uOpen"),
            @readable.Label("interOpen"),
            @readable.Label("unionsOpen"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OpenInSubtopology
fn step_129() -> Unit raise {
  thm_store.set("OpenInSubtopology", @readable.prove(
    "∀ alpha : Topology[_], ∀ u : (_) -> Bool, ∀ s : (_) -> Bool, SUBSET(u, topspace(alpha)) → open_in(subtopology(alpha, u), s) == (∃ t : (_) -> Bool, open_in(alpha, t) && s == INTER(t, u))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha u s, H1"),
        @readable.have(
          "open_in(subtopology(alpha, u)) == OpenSets((u, {INTER((s : (_) -> Bool), u) | open_in(alpha, s)}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("subtopology", () => thm_store.get("subtopology")),
              @readable.Label("H1"),
              @readable.Thm("IstopologySubtopology", () => thm_store.get("IstopologySubtopology")),
              @readable.Thm("topology_tybij", () => thm_store.get("topology_tybij")),
              @readable.Thm("OpenIn", () => thm_store.get("OpenIn")),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Prev,
            @readable.Thm("OpenSets", () => thm_store.get("OpenSets")),
            @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
            @readable.Thm("SND", () => @pair.thm("SND")),
            @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
            @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// TopspaceSubtopology
fn step_134() -> Unit raise {
  thm_store.set("TopspaceSubtopology", @readable.prove(
    "∀ alpha : Topology[_], ∀ u : (_) -> Bool, SUBSET(u, topspace(alpha)) → topspace(subtopology(alpha, u)) == u",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha u , H1"),
        @readable.have(
          "topspace(subtopology(alpha, u)) == UnderlyingSpace((u, {INTER((s : (_) -> Bool), u) | open_in(alpha, s)}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("subtopology", () => thm_store.get("subtopology")),
              @readable.Label("H1"),
              @readable.Thm("IstopologySubtopology", () => thm_store.get("IstopologySubtopology")),
              @readable.Thm("topology_tybij", () => thm_store.get("topology_tybij")),
              @readable.Thm("topspace", () => thm_store.get("topspace")),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Prev,
            @readable.Thm("UnderlyingSpace", () => thm_store.get("UnderlyingSpace")),
            @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
            @readable.Thm("FST", () => @pair.thm("FST")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
            @readable.Label("H1"),
            @readable.Thm(
              "SUBSET_INTER_ABSORPTION",
              () => @sets.thm("SUBSET_INTER_ABSORPTION"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OpenInRefl
fn step_136() -> Unit raise {
  thm_store.set("OpenInRefl", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → open_in(subtopology(alpha, s), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
        @readable.Thm("OPEN_IN_TOPSPACE", () => thm_store.get("OPEN_IN_TOPSPACE")),
      ],
    ),
  ))
}

///|
/// ClosedInRefl
fn step_138() -> Unit raise {
  thm_store.set("ClosedInRefl", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → closed_in(subtopology(alpha, s), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
        @readable.Thm("CLOSED_IN_TOPSPACE", () => thm_store.get("CLOSED_IN_TOPSPACE")),
      ],
    ),
  ))
}

///|
/// ClosedInSubtopology
fn step_140() -> Unit raise {
  thm_store.set("ClosedInSubtopology", @readable.prove(
    "∀ alpha : Topology[_], ∀ u : (_) -> Bool, ∀ C : (_) -> Bool, SUBSET(u, topspace(alpha)) → closed_in(subtopology(alpha, u), C) == (∃ D : (_) -> Bool, closed_in(alpha, D) && C == INTER(D, u))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha u C, H1"),
        @readable.consider(
          "X",
          "∃ X : (_) -> Bool, X == topspace(alpha) && SUBSET(u, X)",
          "Xdef",
          @readable.by(@readable.fol, [@readable.Label("H1")]),
        ),
        @readable.have(
          "closed_in(subtopology(alpha, u), C) == (∃ t : (_) -> Bool, SUBSET(C, u) && SUBSET(t, X) && open_in(alpha, t) && DIFF(u, C) == INTER(t, u))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("closed_in", () => thm_store.get("closed_in")),
              @readable.Label("H1"),
              @readable.Label("Xdef"),
              @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
              @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
            ],
          ),
        ),
        @readable.have(
          "closed_in(subtopology(alpha, u), C) == (∃ D : (_) -> Bool, SUBSET(C, u) && SUBSET(D, X) && open_in(alpha, DIFF(X, D)) && DIFF(u, C) == INTER(DIFF(X, D), u))",
          "",
          @readable.steps(
            [
              @readable.by(@readable.rewrite, [@readable.Prev]),
              @readable.eq_tac(
                "Left",
                @readable.steps(
                  [
                    @tactics.strip_tac,
                    @readable.exists("DIFF(X, t)"),
                    @readable.by(
                      @simp.asm_simp_tac,
                      [
                        @readable.Label("H1"),
                        @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
                        @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
                        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
                      ],
                    ),
                  ],
                ),
              ),
              @tactics.strip_tac,
              @readable.exists("DIFF(X, D)"),
              @readable.by(
                @simp.asm_simp_tac,
                [@readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF"))],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Prev,
            @readable.Rule(@equal.gsym, @readable.Label("Xdef")),
            @readable.Label("H1"),
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
          ],
        ),
        @readable.have(
          "∀ D : (_) -> Bool, ∀ C : (_) -> Bool, (SUBSET(C, u) && DIFF(u, C) == INTER(DIFF(X, D), u)) == (C == INTER(D, u))",
          "",
          @readable.by(
            @readable.set,
            [
              @readable.Label("Xdef"),
              @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev]),
      ],
    ),
  ))
}

///|
/// OPEN_IN_SUBTOPOLOGY_EMPTY
fn step_144() -> Unit raise {
  thm_store.set("OPEN_IN_SUBTOPOLOGY_EMPTY", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, open_in(subtopology(alpha, {}), s) == (s == {})",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("EMPTY_SUBSET", () => @sets.thm("EMPTY_SUBSET")),
            @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
            @readable.Thm("INTER_EMPTY", () => @sets.thm("INTER_EMPTY")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [@readable.Thm("OPEN_IN_EMPTY", () => thm_store.get("OPEN_IN_EMPTY"))],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_SUBTOPOLOGY_EMPTY
fn step_145() -> Unit raise {
  thm_store.set("CLOSED_IN_SUBTOPOLOGY_EMPTY", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, closed_in(subtopology(alpha, {}), s) == (s == {})",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("EMPTY_SUBSET", () => @sets.thm("EMPTY_SUBSET")),
            @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
            @readable.Thm("INTER_EMPTY", () => @sets.thm("INTER_EMPTY")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [@readable.Thm("CLOSED_IN_EMPTY", () => thm_store.get("CLOSED_IN_EMPTY"))],
        ),
      ],
    ),
  ))
}

///|
/// SUBTOPOLOGY_TOPSPACE
fn step_147() -> Unit raise {
  thm_store.set("SUBTOPOLOGY_TOPSPACE", @readable.prove(
    "∀ alpha : Topology[_], subtopology(alpha, topspace(alpha)) == alpha",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha"),
        @readable.have(
          "topspace(subtopology(alpha, topspace(alpha))) == topspace(alpha)",
          "topXsub",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
              @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("topXsub"),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("Topology_Eq", () => thm_store.get("Topology_Eq")),
            ),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.ThmsTermRule(
              ths => tm => @meson.meson(ths, tm),
              [@readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL"))],
              "SUBSET(topspace(alpha), topspace(alpha))",
            ),
            @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            @readable.Thm(
              "SUBSET_INTER_ABSORPTION",
              () => @sets.thm("SUBSET_INTER_ABSORPTION"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OpenInImpSubset
fn step_149() -> Unit raise {
  thm_store.set("OpenInImpSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) → open_in(subtopology(alpha, s), t) → SUBSET(t, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
        @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
      ],
    ),
  ))
}

///|
/// ClosedInImpSubset
fn step_150() -> Unit raise {
  thm_store.set("ClosedInImpSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) → closed_in(subtopology(alpha, s), t) → SUBSET(t, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
        @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
      ],
    ),
  ))
}

///|
/// OpenInSubtopologyUnion
fn step_151() -> Unit raise {
  thm_store.set("OpenInSubtopologyUnion", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(t, topspace(alpha)) && SUBSET(u, topspace(alpha)) → open_in(subtopology(alpha, t), s) && open_in(subtopology(alpha, u), s) → open_in(subtopology(alpha, UNION(t, u)), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t u, Ht Hu"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("Ht"),
            @readable.Label("Hu"),
            @readable.Label("Ht"),
            @readable.Label("Hu"),
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
          ],
        ),
        @readable.intro_tac("sOpenSub_t sOpenSub_u"),
        @readable.consider(
          "a b",
          "∃ a : (_) -> Bool, ∃ b : (_) -> Bool, open_in(alpha, a) && s == INTER(a, t) && open_in(alpha, b) && s == INTER(b, u)",
          "abExist",
          @readable.by(
            @readable.fol,
            [@readable.Label("sOpenSub_t"), @readable.Label("sOpenSub_u")],
          ),
        ),
        @readable.exists("INTER(a, b)"),
        @readable.by(
          @readable.set,
          [
            @readable.ThmsTermRule(
              ths => tm => @meson.meson(ths, tm),
              [
                @readable.Label("abExist"),
                @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
              ],
              "open_in(alpha, INTER(a, b))",
            ),
            @readable.Label("abExist"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosedInSubtopologyUnion
fn step_152() -> Unit raise {
  thm_store.set("ClosedInSubtopologyUnion", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(t, topspace(alpha)) && SUBSET(u, topspace(alpha)) → closed_in(subtopology(alpha, t), s) && closed_in(subtopology(alpha, u), s) → closed_in(subtopology(alpha, UNION(t, u)), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t u, Ht Hu"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("Ht"),
            @readable.Label("Hu"),
            @readable.Label("Ht"),
            @readable.Label("Hu"),
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
          ],
        ),
        @readable.intro_tac("sClosedSub_t sClosedSub_u"),
        @readable.consider(
          "a b",
          "∃ a : (_) -> Bool, ∃ b : (_) -> Bool, closed_in(alpha, a) && s == INTER(a, t) && closed_in(alpha, b) && s == INTER(b, u)",
          "abExist",
          @readable.by(
            @readable.fol,
            [@readable.Label("sClosedSub_t"), @readable.Label("sClosedSub_u")],
          ),
        ),
        @readable.exists("INTER(a, b)"),
        @readable.by(
          @readable.set,
          [
            @readable.ThmsTermRule(
              ths => tm => @meson.meson(ths, tm),
              [
                @readable.Label("abExist"),
                @readable.Thm("CLOSED_IN_INTER", () => thm_store.get("CLOSED_IN_INTER")),
              ],
              "closed_in(alpha, INTER(a, b))",
            ),
            @readable.Label("abExist"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OpenInSubtopologyInterOpen
fn step_153() -> Unit raise {
  thm_store.set("OpenInSubtopologyInterOpen", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(u, topspace(alpha)) → open_in(subtopology(alpha, u), s) && open_in(alpha, t) → open_in(subtopology(alpha, u), INTER(s, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t u, H1, sOpenSub_t tOpen"),
        @readable.consider(
          "a b",
          "∃ a : (_) -> Bool, ∃ b : (_) -> Bool, open_in(alpha, a) && s == INTER(a, u) && b == INTER(a, t)",
          "aExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sOpenSub_t"),
              @readable.Label("H1"),
              @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("tOpen"),
            @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
            @readable.Thm("INTER_ACI", () => @sets.thm("INTER_ACI")),
            @readable.Label("H1"),
            @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OpenInOpenInter
fn step_155() -> Unit raise {
  thm_store.set("OpenInOpenInter", @readable.prove(
    "∀ alpha : Topology[_], ∀ u : (_) -> Bool, ∀ s : (_) -> Bool, SUBSET(u, topspace(alpha)) → open_in(alpha, s) → open_in(subtopology(alpha, u), INTER(u, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
        @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
      ],
    ),
  ))
}

///|
/// OpenOpenInTrans
fn step_156() -> Unit raise {
  thm_store.set("OpenOpenInTrans", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, open_in(alpha, s) && open_in(alpha, t) && SUBSET(t, s) → open_in(subtopology(alpha, s), t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
        @readable.Thm("SUBSET_INTER_ABSORPTION", () => @sets.thm("SUBSET_INTER_ABSORPTION")),
        @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
      ],
    ),
  ))
}

///|
/// ClosedClosedInTrans
fn step_157() -> Unit raise {
  thm_store.set("ClosedClosedInTrans", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, closed_in(alpha, s) && closed_in(alpha, t) && SUBSET(t, s) → closed_in(subtopology(alpha, s), t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN_SUBSET", () => thm_store.get("CLOSED_IN_SUBSET")),
        @readable.Thm("SUBSET_INTER_ABSORPTION", () => @sets.thm("SUBSET_INTER_ABSORPTION")),
        @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
      ],
    ),
  ))
}

///|
/// OpenSubset
fn step_159() -> Unit raise {
  thm_store.set("OpenSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace(alpha)) → SUBSET(s, t) && open_in(alpha, s) → open_in(subtopology(alpha, t), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
        @readable.Thm("SUBSET_INTER_ABSORPTION", () => @sets.thm("SUBSET_INTER_ABSORPTION")),
      ],
    ),
  ))
}

///|
/// ClosedSubsetEq
fn step_160() -> Unit raise {
  thm_store.set("ClosedSubsetEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ u : (_) -> Bool, ∀ s : (_) -> Bool, SUBSET(u, topspace(alpha)) → closed_in(alpha, s) → closed_in(subtopology(alpha, u), s) == SUBSET(s, u)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
        @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
        @readable.Thm("SUBSET_INTER_ABSORPTION", () => @sets.thm("SUBSET_INTER_ABSORPTION")),
      ],
    ),
  ))
}

///|
/// ClosedInInterClosed
fn step_161() -> Unit raise {
  thm_store.set("ClosedInInterClosed", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(u, topspace(alpha)) → closed_in(subtopology(alpha, u), s) && closed_in(alpha, t) → closed_in(subtopology(alpha, u), INTER(s, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t u, H1, sClosedSub_t tClosed"),
        @readable.consider(
          "a b",
          "∃ a : (_) -> Bool, ∃ b : (_) -> Bool, closed_in(alpha, a) && s == INTER(a, u) && b == INTER(a, t)",
          "aExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sClosedSub_t"),
              @readable.Label("H1"),
              @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("tClosed"),
            @readable.Thm("CLOSED_IN_INTER", () => thm_store.get("CLOSED_IN_INTER")),
            @readable.Thm("INTER_ACI", () => @sets.thm("INTER_ACI")),
            @readable.Label("H1"),
            @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosedInClosedInter
fn step_162() -> Unit raise {
  thm_store.set("ClosedInClosedInter", @readable.prove(
    "∀ alpha : Topology[_], ∀ u : (_) -> Bool, ∀ s : (_) -> Bool, SUBSET(u, topspace(alpha)) → closed_in(alpha, s) → closed_in(subtopology(alpha, u), INTER(u, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
        @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
      ],
    ),
  ))
}

///|
/// ClosedSubset
fn step_163() -> Unit raise {
  thm_store.set("ClosedSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace(alpha)) → SUBSET(s, t) && closed_in(alpha, s) → closed_in(subtopology(alpha, t), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
        @readable.Thm("SUBSET_INTER_ABSORPTION", () => @sets.thm("SUBSET_INTER_ABSORPTION")),
      ],
    ),
  ))
}

///|
/// OpenInSubsetTrans
fn step_164() -> Unit raise {
  thm_store.set("OpenInSubsetTrans", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(u, topspace(alpha)) && SUBSET(t, topspace(alpha)) → open_in(subtopology(alpha, u), s) && SUBSET(s, t) && SUBSET(t, u) → open_in(subtopology(alpha, t), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t u, uSubset tSubset"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("uSubset"),
            @readable.Label("tSubset"),
            @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
          ],
        ),
        @readable.intro_tac("sOpen_u s_t t_u"),
        @readable.consider(
          "a",
          "∃ a : (_) -> Bool, open_in(alpha, a) && s == INTER(a, u)",
          "aExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("uSubset"),
              @readable.Label("sOpen_u"),
              @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
            ],
          ),
        ),
        @readable.by(
          @readable.set,
          [@readable.Label("aExists"), @readable.Label("s_t"), @readable.Label("t_u")],
        ),
      ],
    ),
  ))
}

///|
/// ClosedInSubsetTrans
fn step_165() -> Unit raise {
  thm_store.set("ClosedInSubsetTrans", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(u, topspace(alpha)) && SUBSET(t, topspace(alpha)) → closed_in(subtopology(alpha, u), s) && SUBSET(s, t) && SUBSET(t, u) → closed_in(subtopology(alpha, t), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t u, uSubset tSubset"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("uSubset"),
            @readable.Label("tSubset"),
            @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
          ],
        ),
        @readable.intro_tac("sClosed_u s_t t_u"),
        @readable.consider(
          "a",
          "∃ a : (_) -> Bool, closed_in(alpha, a) && s == INTER(a, u)",
          "aExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("uSubset"),
              @readable.Label("sClosed_u"),
              @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
            ],
          ),
        ),
        @readable.by(
          @readable.set,
          [@readable.Label("aExists"), @readable.Label("s_t"), @readable.Label("t_u")],
        ),
      ],
    ),
  ))
}

///|
/// OpenInTrans
fn step_166() -> Unit raise {
  thm_store.set("OpenInTrans", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(t, topspace(alpha)) && SUBSET(u, topspace(alpha)) → open_in(subtopology(alpha, t), s) && open_in(subtopology(alpha, u), t) → open_in(subtopology(alpha, u), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t u, H1 H2"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
            @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
            @readable.Thm("INTER_ASSOC", () => @sets.thm("INTER_ASSOC")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OpenInTransEq
fn step_168() -> Unit raise {
  thm_store.set("OpenInTransEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace(alpha)) && SUBSET(s, topspace(alpha)) → (∀ u : (_) -> Bool, open_in(subtopology(alpha, t), u) → open_in(subtopology(alpha, s), t)) == open_in(subtopology(alpha, s), t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OpenInTrans", () => thm_store.get("OpenInTrans")),
        @readable.Thm("OpenInRefl", () => thm_store.get("OpenInRefl")),
      ],
    ),
  ))
}

///|
/// OpenInOpenTrans
fn step_171() -> Unit raise {
  thm_store.set("OpenInOpenTrans", @readable.prove(
    "∀ alpha : Topology[_], ∀ u : (_) -> Bool, ∀ s : (_) -> Bool, SUBSET(u, topspace(alpha)) → open_in(subtopology(alpha, u), s) && open_in(alpha, u) → open_in(alpha, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
        @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
      ],
    ),
  ))
}

///|
/// OpenInSubtopologyTrans
fn step_172() -> Unit raise {
  thm_store.set("OpenInSubtopologyTrans", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(t, topspace(alpha)) && SUBSET(u, topspace(alpha)) → open_in(subtopology(alpha, t), s) && open_in(subtopology(alpha, u), t) → open_in(subtopology(alpha, u), s)",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [@readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology"))],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
            @readable.Thm("INTER_ASSOC", () => @sets.thm("INTER_ASSOC")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SubtopologyOpenInSubopen
fn step_173() -> Unit raise {
  thm_store.set("SubtopologyOpenInSubopen", @readable.prove(
    "∀ alpha : Topology[_], ∀ u : (_) -> Bool, ∀ s : (_) -> Bool, SUBSET(u, topspace(alpha)) → open_in(subtopology(alpha, u), s) == (SUBSET(s, u) && (∀ x : _, IN(x, s) → (∃ t : (_) -> Bool, open_in(alpha, t) && IN(x, t) && SUBSET(INTER(t, u), s))))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha u s, H1"),
        @readable.by(
          @readable.rewritel,
          [@readable.Thm("OPEN_IN_SUBOPEN", () => thm_store.get("OPEN_IN_SUBOPEN"))],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
          ],
        ),
        @readable.eq_tac(
          "Right",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            ],
          ),
        ),
        @readable.intro_tac("H2"),
        @readable.conj_tac(
          "Left",
          @readable.steps(
            [
              @readable.by(
                @readable.simplify,
                [@readable.Thm("SUBSET", () => @sets.thm("SUBSET"))],
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("H2"),
                  @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                ],
              ),
            ],
          ),
        ),
        @readable.intro_tac("forall x, xs"),
        @readable.consider(
          "t",
          "∃ t : (_) -> Bool, open_in(alpha, t) && IN(x, INTER(t, u)) && SUBSET(INTER(t, u), s)",
          "tExists",
          @readable.by(@readable.fol, [@readable.Label("H2"), @readable.Label("xs")]),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER"))],
        ),
      ],
    ),
  ))
}

///|
/// ClosedInSubtopologyTrans
fn step_177() -> Unit raise {
  thm_store.set("ClosedInSubtopologyTrans", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(t, topspace(alpha)) && SUBSET(u, topspace(alpha)) → closed_in(subtopology(alpha, t), s) && closed_in(subtopology(alpha, u), t) → closed_in(subtopology(alpha, u), s)",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [@readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology"))],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("CLOSED_IN_INTER", () => thm_store.get("CLOSED_IN_INTER")),
            @readable.Thm("INTER_ASSOC", () => @sets.thm("INTER_ASSOC")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosedInSubtopologyTransEq
fn step_178() -> Unit raise {
  thm_store.set("ClosedInSubtopologyTransEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace(alpha)) && SUBSET(s, topspace(alpha)) → (∀ u : (_) -> Bool, closed_in(subtopology(alpha, t), u) → closed_in(subtopology(alpha, s), t)) == closed_in(subtopology(alpha, s), t)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1 H2"),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Thm("ClosedInSubtopologyTrans", () => thm_store.get("ClosedInSubtopologyTrans")),
            @readable.Thm("CLOSED_IN_TOPSPACE", () => thm_store.get("CLOSED_IN_TOPSPACE")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosedInClosedTrans
fn step_180() -> Unit raise {
  thm_store.set("ClosedInClosedTrans", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : _, SUBSET((u : (_) -> Bool), topspace(alpha)) → closed_in(subtopology(alpha, u), s) && closed_in(alpha, u) → closed_in(alpha, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
        @readable.Thm("CLOSED_IN_INTER", () => thm_store.get("CLOSED_IN_INTER")),
      ],
    ),
  ))
}

///|
/// OpenInSubtopologyInterSubset
fn step_181() -> Unit raise {
  thm_store.set("OpenInSubtopologyInterSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ u : (_) -> Bool, ∀ v : (_) -> Bool, SUBSET(u, topspace(alpha)) && SUBSET(v, topspace(alpha)) → open_in(subtopology(alpha, u), INTER(u, s)) && SUBSET(v, u) → open_in(subtopology(alpha, v), INTER(v, s))",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [@readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology"))],
        ),
        @readable.by(@readable.set, []),
      ],
    ),
  ))
}

///|
/// OpenInOpenEq
fn step_182() -> Unit raise {
  thm_store.set("OpenInOpenEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) → open_in(alpha, s) → open_in(subtopology(alpha, s), t) == (open_in(alpha, t) && SUBSET(t, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OpenOpenInTrans", () => thm_store.get("OpenOpenInTrans")),
        @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
        @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
        @readable.Thm("OpenInOpenTrans", () => thm_store.get("OpenInOpenTrans")),
      ],
    ),
  ))
}

///|
/// ClosedInClosedEq
fn step_185() -> Unit raise {
  thm_store.set("ClosedInClosedEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) → closed_in(alpha, s) → closed_in(subtopology(alpha, s), t) == (closed_in(alpha, t) && SUBSET(t, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosedClosedInTrans", () => thm_store.get("ClosedClosedInTrans")),
        @readable.Thm("CLOSED_IN_SUBSET", () => thm_store.get("CLOSED_IN_SUBSET")),
        @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
        @readable.Thm("ClosedInClosedTrans", () => thm_store.get("ClosedInClosedTrans")),
      ],
    ),
  ))
}

///|
/// OpenImpliesSubtopologyInterOpen
fn step_188() -> Unit raise {
  thm_store.set("OpenImpliesSubtopologyInterOpen", @readable.prove(
    "∀ alpha : Topology[_], ∀ u : (_) -> Bool, ∀ s : (_) -> Bool, SUBSET(u, topspace(alpha)) → open_in(alpha, s) → open_in(subtopology(alpha, u), INTER(u, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
        @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_EXISTS_IN
fn step_189() -> Unit raise {
  thm_store.set("OPEN_IN_EXISTS_IN", @readable.prove(
    "∀ alpha : Topology[_], ∀ P : (_) -> Bool, ∀ Q : (_, _) -> Bool, (∀ a : _, P(a) → open_in(alpha, {(x : _) | Q(a, x)})) → open_in(alpha, {(x : _) | ∃ a : _, P(a) && Q(a, x)})",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha P Q, H1"),
        @readable.consider(
          "f",
          "∃ f : ((_) -> Bool) -> Bool, f == {{(x : _) | Q((a : _), x)} | P(a)}",
          "fDef",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "(∀ a : _, P(a) → open_in(alpha, {(x : _) | Q(a, x)})) == (∀ s : (_) -> Bool, IN(s, f) → open_in(alpha, s))",
          "",
          @readable.by(
            @readable.simplify,
            [
              @readable.Label("fDef"),
              @readable.Thm("FORALL_IN_GSPEC", () => @sets.thm("FORALL_IN_GSPEC")),
            ],
          ),
        ),
        @readable.by_thm(
          th => @tactics.mp_tac(th),
          @readable.ThmsTermRule(
            ths => tm => @meson.meson(ths, tm),
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("OPEN_IN_UNIONS", () => thm_store.get("OPEN_IN_UNIONS")),
            ],
            "open_in(alpha, UNIONS(f))",
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("fDef"),
            @readable.Thm("UNIONS_GSPEC", () => @sets.thm("UNIONS_GSPEC")),
          ],
        ),
        @readable.by(@readable.set, []),
      ],
    ),
  ))
}

///|
/// Connected_DEF
fn step_190() -> Unit raise {
  thm_store.set("Connected_DEF", @readable.newdefinition("∀ alpha : Topology[_], (Connected : (Topology[_]) -> Bool)(alpha) == !(∃ e1 : (_) -> Bool, ∃ e2 : (_) -> Bool, open_in(alpha, e1) && open_in(alpha, e2) && topspace(alpha) == UNION(e1, e2) && INTER(e1, e2) == {} && !(e1 == {}) && !(e2 == {}))"))
}

///|
/// ConnectedClosedHelp
fn step_191() -> Unit raise {
  thm_store.set("ConnectedClosedHelp", @readable.prove(
    "∀ alpha : Topology[_], ∀ e1 : (_) -> Bool, ∀ e2 : (_) -> Bool, topspace(alpha) == UNION(e1, e2) && INTER(e1, e2) == {} → (closed_in(alpha, e1) && closed_in(alpha, e2)) == (open_in(alpha, e1) && open_in(alpha, e2))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha e1 e2, H1 H2"),
        @readable.have(
          "e1 == DIFF(topspace(alpha), e2) && e2 == DIFF(topspace(alpha), e1)",
          "e12Complements",
          @readable.by(@readable.set, [@readable.Label("H1"), @readable.Label("H2")]),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
            @readable.Label("e12Complements"),
            @readable.Thm("OPEN_IN_CLOSED_IN_EQ", () => thm_store.get("OPEN_IN_CLOSED_IN_EQ")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedClosed
fn step_193() -> Unit raise {
  thm_store.set("ConnectedClosed", @readable.prove(
    "∀ alpha : Topology[_], Connected(alpha) == !(∃ e1 : (_) -> Bool, ∃ e2 : (_) -> Bool, closed_in(alpha, e1) && closed_in(alpha, e2) && topspace(alpha) == UNION(e1, e2) && INTER(e1, e2) == {} && !(e1 == {}) && !(e2 == {}))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("Connected_DEF", () => thm_store.get("Connected_DEF"))],
        ),
        @readable.by(
          @readable.fol,
          [@readable.Thm("ConnectedClosedHelp", () => thm_store.get("ConnectedClosedHelp"))],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedOpenIn
fn step_196() -> Unit raise {
  thm_store.set("ConnectedOpenIn", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) == !(∃ e1 : (_) -> Bool, ∃ e2 : (_) -> Bool, open_in(subtopology(alpha, s), e1) && open_in(subtopology(alpha, s), e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, e2) == {} && !(e1 == {}) && !(e2 == {}))",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("Connected_DEF", () => thm_store.get("Connected_DEF")),
            @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
            @readable.Thm("OpenInImpSubset", () => thm_store.get("OpenInImpSubset")),
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedClosedIn
fn step_199() -> Unit raise {
  thm_store.set("ConnectedClosedIn", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) == !(∃ e1 : (_) -> Bool, ∃ e2 : (_) -> Bool, closed_in(subtopology(alpha, s), e1) && closed_in(subtopology(alpha, s), e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, e2) == {} && !(e1 == {}) && !(e2 == {}))",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("ConnectedClosed", () => thm_store.get("ConnectedClosed")),
            @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
            @readable.Thm("ClosedInImpSubset", () => thm_store.get("ClosedInImpSubset")),
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedSubtopology
fn step_202() -> Unit raise {
  thm_store.set("ConnectedSubtopology", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) == !(∃ e1 : (_) -> Bool, ∃ e2 : (_) -> Bool, open_in(alpha, e1) && open_in(alpha, e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, INTER(e2, s)) == {} && !(INTER(e1, s) == {}) && !(INTER(e2, s) == {}))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("Connected_DEF", () => thm_store.get("Connected_DEF")),
            @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
            @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
          ],
        ),
        @tactics.ap_term_tac,
        @readable.eq_tac(
          "Left",
          @readable.steps(
            [
              @readable.intro_tac("H2"),
              @readable.consider(
                "t1 t2",
                "∃ t1 : (_) -> Bool, ∃ t2 : (_) -> Bool, open_in(alpha, t1) && open_in(alpha, t2) && s == UNION(INTER(t1, s), INTER(t2, s)) && INTER(INTER(t1, s), INTER(t2, s)) == {} && !(INTER(t1, s) == {}) && !(INTER(t2, s) == {})",
                "t12Exist",
                @readable.by(@readable.fol, [@readable.Label("H2")]),
              ),
              @readable.have(
                "SUBSET(s, UNION(t1, t2)) && INTER(t1, INTER(t2, s)) == {}",
                "",
                @readable.by(@readable.set, [@readable.Label("t12Exist")]),
              ),
              @readable.by(@readable.fol, [@readable.Label("t12Exist"), @readable.Prev]),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM"))],
        ),
        @readable.intro_tac("forall e1 e2, e12Exist"),
        @readable.exists("INTER(e1, s)"),
        @readable.exists("INTER(e2, s)"),
        @readable.by(@readable.set, [@readable.Label("e12Exist")]),
      ],
    ),
  ))
}

///|
/// ConnectedSubtopology_ALT
fn step_204() -> Unit raise {
  thm_store.set("ConnectedSubtopology_ALT", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) == (∀ e1 : (_) -> Bool, ∀ e2 : (_) -> Bool, open_in(alpha, e1) && open_in(alpha, e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, INTER(e2, s)) == {} → INTER(e1, s) == {} || INTER(e2, s) == {})",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [@readable.Thm("ConnectedSubtopology", () => thm_store.get("ConnectedSubtopology"))],
        ),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// ConnectedClosedSubtopology
fn step_206() -> Unit raise {
  thm_store.set("ConnectedClosedSubtopology", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) == !(∃ e1 : (_) -> Bool, ∃ e2 : (_) -> Bool, closed_in(alpha, e1) && closed_in(alpha, e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, INTER(e2, s)) == {} && !(INTER(e1, s) == {}) && !(INTER(e2, s) == {}))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("ConnectedSubtopology", () => thm_store.get("ConnectedSubtopology")),
          ],
        ),
        @tactics.ap_term_tac,
        @readable.eq_tac(
          "Left",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm(
                    "LEFT_IMP_EXISTS_THM",
                    () => @theorems.thm("LEFT_IMP_EXISTS_THM"),
                  ),
                ],
              ),
              @readable.intro_tac("forall e1 e2, e12Exist"),
              @readable.exists("DIFF(topspace(alpha), e2)"),
              @readable.exists("DIFF(topspace(alpha), e1)"),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
                  @readable.Label("H1"),
                  @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
                  @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
                  @readable.Thm("closed_in", () => thm_store.get("closed_in")),
                  @readable.Label("e12Exist"),
                ],
              ),
              @readable.by(
                @readable.set,
                [@readable.Label("H1"), @readable.Label("e12Exist")],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM"))],
        ),
        @readable.intro_tac("forall e1 e2, e12Exist"),
        @readable.exists("DIFF(topspace(alpha), e2)"),
        @readable.exists("DIFF(topspace(alpha), e1)"),
        @readable.have(
          "SUBSET(e1, topspace(alpha)) && SUBSET(e2, topspace(alpha))",
          "e12Top",
          @readable.by(
            @readable.fol,
            [@readable.Thm("closed_in", () => thm_store.get("closed_in")), @readable.Label("e12Exist")],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Label("e12Top"),
            @readable.Thm("OPEN_IN_CLOSED_IN", () => thm_store.get("OPEN_IN_CLOSED_IN")),
          ],
        ),
        @readable.by(
          @readable.set,
          [@readable.Label("H1"), @readable.Label("e12Exist")],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedClosedSubtopology_ALT
fn step_208() -> Unit raise {
  thm_store.set("ConnectedClosedSubtopology_ALT", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) == (∀ e1 : (_) -> Bool, ∀ e2 : (_) -> Bool, closed_in(alpha, e1) && closed_in(alpha, e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, INTER(e2, s)) == {} → INTER(e1, s) == {} || INTER(e2, s) == {})",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm(
              "ConnectedClosedSubtopology",
              () => thm_store.get("ConnectedClosedSubtopology"),
            ),
          ],
        ),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// ConnectedClopen
fn step_210() -> Unit raise {
  thm_store.set("ConnectedClopen", @readable.prove(
    "∀ alpha : Topology[_], Connected(alpha) == (∀ t : (_) -> Bool, open_in(alpha, t) && closed_in(alpha, t) → t == {} || t == topspace(alpha))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("Connected_DEF", () => thm_store.get("Connected_DEF")),
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            @readable.TermRule(@class.taut, "(!(a : Bool) == (b : Bool)) == (a == !b)"),
            @readable.Thm("NOT_FORALL_THM", () => @class.thm("NOT_FORALL_THM")),
            @readable.Thm("NOT_IMP", () => @class.thm("NOT_IMP")),
            @readable.Thm("DE_MORGAN_THM", () => @class.thm("DE_MORGAN_THM")),
          ],
        ),
        @readable.eq_tac(
          "Left",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm(
                    "LEFT_IMP_EXISTS_THM",
                    () => @theorems.thm("LEFT_IMP_EXISTS_THM"),
                  ),
                ],
              ),
              @readable.intro_tac("forall e1 e2, H1 H2 H3 H4 H5 H6"),
              @readable.exists("e1"),
              @readable.have(
                "SUBSET(e1, topspace(alpha)) && e2 == DIFF(topspace(alpha), e1) && !(e1 == topspace(alpha))",
                "",
                @readable.by(
                  @readable.set,
                  [@readable.Label("H3"), @readable.Label("H4"), @readable.Label("H6")],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("H1"),
                  @readable.Prev,
                  @readable.Label("H2"),
                  @readable.Label("H5"),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM"))],
        ),
        @readable.intro_tac("forall t, H1"),
        @readable.exists("t"),
        @readable.exists("DIFF(topspace(alpha), t)"),
        @readable.by(@readable.set, [@readable.Label("H1")]),
      ],
    ),
  ))
}

///|
/// ConnectedClosedSet
fn step_215() -> Unit raise {
  thm_store.set("ConnectedClosedSet", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → closed_in(alpha, s) → Connected(subtopology(alpha, s)) == !(∃ e1 : (_) -> Bool, ∃ e2 : (_) -> Bool, closed_in(alpha, e1) && closed_in(alpha, e2) && !(e1 == {}) && !(e2 == {}) && UNION(e1, e2) == s && INTER(e1, e2) == {})",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1, H2"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm(
              "ConnectedClosedSubtopology",
              () => thm_store.get("ConnectedClosedSubtopology"),
            ),
          ],
        ),
        @tactics.ap_term_tac,
        @readable.eq_tac(
          "Left",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm(
                    "LEFT_IMP_EXISTS_THM",
                    () => @theorems.thm("LEFT_IMP_EXISTS_THM"),
                  ),
                ],
              ),
              @readable.intro_tac("forall e1 e2, H3 H4 H5 H6 H7 H8"),
              @readable.exists("INTER(e1, s)"),
              @readable.exists("INTER(e2, s)"),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("H2"),
                  @readable.Label("H3"),
                  @readable.Label("H4"),
                  @readable.Label("H7"),
                  @readable.Label("H8"),
                  @readable.Thm("CLOSED_IN_INTER", () => thm_store.get("CLOSED_IN_INTER")),
                ],
              ),
              @readable.by(
                @readable.set,
                [@readable.Label("H5"), @readable.Label("H6")],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM"))],
        ),
        @readable.intro_tac("forall e1 e2, H3 H4 H5 H6 H7 H8"),
        @readable.exists("e1"),
        @readable.exists("e2"),
        @readable.by(
          @readable.set,
          [
            @readable.Label("H3"),
            @readable.Label("H4"),
            @readable.Label("H7"),
            @readable.Label("H8"),
            @readable.Label("H5"),
            @readable.Label("H6"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedOpenSet
fn step_216() -> Unit raise {
  thm_store.set("ConnectedOpenSet", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, open_in(alpha, s) → Connected(subtopology(alpha, s)) == !(∃ e1 : (_) -> Bool, ∃ e2 : (_) -> Bool, open_in(alpha, e1) && open_in(alpha, e2) && !(e1 == {}) && !(e2 == {}) && UNION(e1, e2) == s && INTER(e1, e2) == {})",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            @readable.Thm("ConnectedSubtopology", () => thm_store.get("ConnectedSubtopology")),
          ],
        ),
        @tactics.ap_term_tac,
        @readable.eq_tac(
          "Left",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm(
                    "LEFT_IMP_EXISTS_THM",
                    () => @theorems.thm("LEFT_IMP_EXISTS_THM"),
                  ),
                ],
              ),
              @readable.intro_tac("forall e1 e2, H3 H4 H5 H6 H7 H8"),
              @readable.exists("INTER(e1, s)"),
              @readable.exists("INTER(e2, s)"),
              @readable.have(
                "SUBSET(e1, topspace(alpha)) && SUBSET(e2, topspace(alpha))",
                "e12Subsets",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H3"),
                    @readable.Label("H4"),
                    @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
                  ],
                ),
              ),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("H1"),
                  @readable.Label("H3"),
                  @readable.Label("H4"),
                  @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
                  @readable.Label("H7"),
                  @readable.Label("H8"),
                ],
              ),
              @readable.by(
                @readable.set,
                [
                  @readable.Label("e12Subsets"),
                  @readable.Label("H5"),
                  @readable.Label("H6"),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM"))],
        ),
        @readable.intro_tac("forall e1 e2, H3 H4 H5 H6 H7 H8"),
        @readable.exists("e1"),
        @readable.exists("e2"),
        @readable.by(
          @readable.set,
          [
            @readable.Label("H3"),
            @readable.Label("H4"),
            @readable.Label("H7"),
            @readable.Label("H8"),
            @readable.Label("H5"),
            @readable.Label("H6"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedEmpty
fn step_217() -> Unit raise {
  thm_store.set("ConnectedEmpty", @readable.prove(
    "∀ alpha : Topology[_], Connected(subtopology(alpha, {}))",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("Connected_DEF", () => thm_store.get("Connected_DEF")),
            @readable.Thm("INTER_EMPTY", () => @sets.thm("INTER_EMPTY")),
            @readable.Thm("EMPTY_SUBSET", () => @sets.thm("EMPTY_SUBSET")),
            @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("SUBSET_EMPTY", () => @sets.thm("SUBSET_EMPTY")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedSing
fn step_219() -> Unit raise {
  thm_store.set("ConnectedSing", @readable.prove(
    "∀ alpha : Topology[_], ∀ a : _, IN(a, topspace(alpha)) → Connected(subtopology(alpha, {a}))",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("Connected_DEF", () => thm_store.get("Connected_DEF")),
            @readable.Thm("SING_SUBSET", () => @sets.thm("SING_SUBSET")),
            @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
          ],
        ),
        @readable.by(@readable.set, []),
      ],
    ),
  ))
}

///|
/// ConnectedUnions
fn step_221() -> Unit raise {
  thm_store.set("ConnectedUnions", @readable.prove(
    "∀ alpha : Topology[_], ∀ P : ((_) -> Bool) -> Bool, (∀ s : (_) -> Bool, IN(s, P) → SUBSET(s, topspace(alpha))) → (∀ s : (_) -> Bool, IN(s, P) → Connected(subtopology(alpha, s))) && !(INTERS(P) == {}) → Connected(subtopology(alpha, UNIONS(P)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha P, H1"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("ConnectedSubtopology", () => thm_store.get("ConnectedSubtopology")),
            @readable.Thm("UNIONS_SUBSET", () => @sets.thm("UNIONS_SUBSET")),
            @readable.Thm("NOT_EXISTS_THM", () => @class.thm("NOT_EXISTS_THM")),
          ],
        ),
        @readable.intro_tac("allConnected PnotDisjoint, forall [d/e1] [e/e2]"),
        @readable.consider(
          "a",
          "∃ a : _, ∀ t : (_) -> Bool, IN(t, P) → IN(a, t)",
          "aInterP",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("PnotDisjoint"),
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
              @readable.Thm("IN_INTERS", () => @sets.thm("IN_INTERS")),
            ],
          ),
        ),
        @readable.by(
          @simp.once_rewrite_tac,
          [@readable.TermRule(@class.taut, "∀ p : Bool, !p == (p → false)")],
        ),
        @readable.intro_tac("dOpen eOpen Pde deDisjoint dNonempty eNonempty"),
        @readable.have(
          "IN(a, d) || IN(a, e)",
          "adORae",
          @readable.by(
            @readable.set,
            [
              @readable.Label("aInterP"),
              @readable.Label("Pde"),
              @readable.Label("dNonempty"),
            ],
          ),
        ),
        @readable.consider(
          "s x t y",
          "∃ s : (_) -> Bool, ∃ x : _, ∃ t : (_) -> Bool, ∃ y : _, IN(s, P) && IN(x, INTER(d, s)) && IN(t, P) && IN(y, INTER(e, t))",
          "xdsANDyet",
          @readable.by(
            @readable.set,
            [@readable.Label("dNonempty"), @readable.Label("eNonempty")],
          ),
        ),
        @readable.have(
          "INTER(d, INTER(e, s)) == {} && INTER(d, INTER(e, t)) == {}",
          "",
          @readable.by(@readable.set, [@readable.Prev, @readable.Label("deDisjoint")]),
        ),
        @readable.have(
          "(INTER(d, s) == {} || INTER(e, s) == {}) && (INTER(d, t) == {} || INTER(e, t) == {})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("xdsANDyet"),
              @readable.Label("allConnected"),
              @readable.Label("dOpen"),
              @readable.Label("eOpen"),
              @readable.Label("Pde"),
              @readable.Prev,
            ],
          ),
        ),
        @readable.by(
          @readable.set,
          [
            @readable.Label("adORae"),
            @readable.Label("xdsANDyet"),
            @readable.Label("aInterP"),
            @readable.Prev,
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedUnion
fn step_227() -> Unit raise {
  thm_store.set("ConnectedUnion", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) && !(INTER(s, t) == {}) && Connected(subtopology(alpha, s)) && Connected(subtopology(alpha, t)) → Connected(subtopology(alpha, UNION(s, t)))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("UNIONS_2", () => @sets.thm("UNIONS_2")),
            ),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("INTERS_2", () => @sets.thm("INTERS_2")),
            ),
          ],
        ),
        @readable.intro_tac("forall alpha s t, H1 H2 H3 H4 H5"),
        @readable.have(
          "∀ u : (_) -> Bool, IN(u, {s, t}) → SUBSET(u, topspace(alpha))",
          "stEuclidean",
          @readable.by(@readable.set, [@readable.Label("H1"), @readable.Label("H2")]),
        ),
        @readable.have(
          "∀ u : (_) -> Bool, IN(u, {s, t}) → Connected(subtopology(alpha, u))",
          "",
          @readable.by(@readable.set, [@readable.Label("H4"), @readable.Label("H5")]),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("stEuclidean"),
            @readable.Prev,
            @readable.Label("H3"),
            @readable.Thm("ConnectedUnions", () => thm_store.get("ConnectedUnions")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedDiffOpenFromClosed
fn step_229() -> Unit raise {
  thm_store.set("ConnectedDiffOpenFromClosed", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(u, topspace(alpha)) → SUBSET(s, t) && SUBSET(t, u) && open_in(alpha, s) && closed_in(alpha, t) && Connected(subtopology(alpha, u)) && Connected(subtopology(alpha, DIFF(t, s))) → Connected(subtopology(alpha, DIFF(u, s)))",
    @readable.steps_then(
      [
        @readable.by(
          @simp.once_rewrite_tac,
          [
            @readable.TermRule(
              @class.taut,
              "∀ a : Bool, ∀ b : Bool, ∀ c : Bool, ∀ d : Bool, ∀ e : Bool, ∀ f : Bool, ∀ g : Bool, (a && b && c && d && e && f → g) == (a && b && c && d → !g → f → !e)",
            ),
          ],
        ),
        @readable.intro_tac("forall alpha s t u, uSubset, st tu sOpen tClosed"),
        @readable.have(
          "SUBSET(DIFF(t, s), topspace(alpha)) && SUBSET(DIFF(u, s), topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("uSubset"),
              @readable.Label("sOpen"),
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
              @readable.Label("tClosed"),
              @readable.Thm("closed_in", () => thm_store.get("closed_in")),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("uSubset"),
            @readable.Prev,
            @readable.Thm("ConnectedSubtopology", () => thm_store.get("ConnectedSubtopology")),
          ],
        ),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM"))],
        ),
        @readable.intro_tac("forall [v/e1] [w/e2]"),
        @readable.intro_tac(
          "vOpen wOpen u_sDisconnected vwDisjoint vNonempty wNonempty",
        ),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("NOT_EXISTS_THM", () => @class.thm("NOT_EXISTS_THM"))],
        ),
        @readable.intro_tac("t_sConnected"),
        @readable.have(
          "SUBSET(DIFF(t, s), UNION(v, w)) && INTER(v, INTER(w, DIFF(t, s))) == {}",
          "",
          @readable.by(
            @readable.set,
            [
              @readable.Label("tu"),
              @readable.Label("u_sDisconnected"),
              @readable.Label("vwDisjoint"),
            ],
          ),
        ),
        @readable.have(
          "INTER(v, DIFF(t, s)) == {} || INTER(w, DIFF(t, s)) == {}",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("t_sConnected"),
              @readable.Label("vOpen"),
              @readable.Label("wOpen"),
              @readable.Prev,
            ],
          ),
        ),
      ],
      @readable.case_split(
        "vEmpty | wEmpty",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["INTER(v, DIFF(t, s)) == {}", "INTER(w, DIFF(t, s)) == {}"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.exists("UNION(w, s)"),
                @readable.exists("DIFF(v, t)"),
                @readable.by(
                  @readable.simplify,
                  [
                    @readable.Label("vOpen"),
                    @readable.Label("wOpen"),
                    @readable.Label("sOpen"),
                    @readable.Label("tClosed"),
                    @readable.Thm("OPEN_IN_UNION", () => thm_store.get("OPEN_IN_UNION")),
                    @readable.Thm("OPEN_IN_DIFF", () => thm_store.get("OPEN_IN_DIFF")),
                  ],
                ),
                @readable.by(
                  @readable.set,
                  [
                    @readable.Label("st"),
                    @readable.Label("tu"),
                    @readable.Label("u_sDisconnected"),
                    @readable.Label("vEmpty"),
                    @readable.Label("vwDisjoint"),
                    @readable.Label("wNonempty"),
                    @readable.Label("vNonempty"),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.exists("UNION(v, s)"),
                @readable.exists("DIFF(w, t)"),
                @readable.by(
                  @readable.simplify,
                  [
                    @readable.Label("vOpen"),
                    @readable.Label("wOpen"),
                    @readable.Label("sOpen"),
                    @readable.Label("tClosed"),
                    @readable.Thm("OPEN_IN_UNION", () => thm_store.get("OPEN_IN_UNION")),
                    @readable.Thm("OPEN_IN_DIFF", () => thm_store.get("OPEN_IN_DIFF")),
                  ],
                ),
                @readable.by(
                  @readable.set,
                  [
                    @readable.Label("st"),
                    @readable.Label("tu"),
                    @readable.Label("u_sDisconnected"),
                    @readable.Label("wEmpty"),
                    @readable.Label("vwDisjoint"),
                    @readable.Label("wNonempty"),
                    @readable.Label("vNonempty"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// ConnectedDisjointUnionsOpenUniquePart1
fn step_233() -> Unit raise {
  thm_store.set("ConnectedDisjointUnionsOpenUniquePart1", @readable.prove(
    "∀ alpha : Topology[_], ∀ f : ((_) -> Bool) -> Bool, ∀ f' : ((_) -> Bool) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ a : _, pairwise(DISJOINT, f) && pairwise(DISJOINT, f') && (∀ s : (_) -> Bool, IN(s, f) → open_in(alpha, s) && Connected(subtopology(alpha, s)) && !(s == {})) && (∀ s : (_) -> Bool, IN(s, f') → open_in(alpha, s) && Connected(subtopology(alpha, s)) && !(s == {})) && UNIONS(f) == UNIONS(f') && IN(s, f) && IN(t, f') && IN(a, s) && IN(a, t) → SUBSET(s, t)",
    @readable.steps(
      [
        @readable.intro_tac(
          "forall alpha f f' s t a, pDISJf pDISJf' fConn f'Conn Uf_Uf' sf tf' a_s a_t",
        ),
        @readable.have(
          "∀ s : (_) -> Bool, IN(s, f) → SUBSET(s, topspace(alpha))",
          "fTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("fConn"),
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "∀ s : (_) -> Bool, IN(s, f') → SUBSET(s, topspace(alpha))",
          "f'Top",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("f'Conn"),
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            ],
          ),
        ),
        @readable.by(@readable.rewrite, [@readable.Thm("SUBSET", () => @sets.thm("SUBSET"))]),
        @readable.intro_tac("forall [b], bs"),
        @readable.assuming(
          "!IN(b, t)",
          "Contradiction",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "∃ e1 : (_) -> Bool, ∃ e2 : (_) -> Bool, open_in(alpha, e1) && open_in(alpha, e2) && INTER(e1, INTER(e2, s)) == {} && SUBSET(s, UNION(e1, e2)) && !(INTER(e1, s) == {}) && !(INTER(e2, s) == {})",
          "",
          @readable.steps(
            [
              @readable.exists("t"),
              @readable.exists("UNIONS(DELETE(f', t))"),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("tf'"),
                  @readable.Label("f'Conn"),
                  @readable.Thm("IN_DELETE", () => @sets.thm("IN_DELETE")),
                  @readable.Thm("OPEN_IN_UNIONS", () => thm_store.get("OPEN_IN_UNIONS")),
                ],
              ),
              @readable.conj_tac(
                "Right",
                @readable.by(
                  @readable.set,
                  [
                    @readable.Label("sf"),
                    @readable.Label("Uf_Uf'"),
                    @readable.Label("a_s"),
                    @readable.Label("a_t"),
                    @readable.Label("sf"),
                    @readable.Label("bs"),
                    @readable.Label("Contradiction"),
                  ],
                ),
              ),
              @readable.by_thm(
                @tactics.match_mp_tac,
                @readable.TermRule(
                  @sets.set_rule,
                  "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, INTER(t, u) == {} → INTER(t, INTER(u, s)) == {}",
                ),
              ),
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm("INTER_UNIONS", () => @sets.thm("INTER_UNIONS")),
                  @readable.Thm("EMPTY_UNIONS", () => @sets.thm("EMPTY_UNIONS")),
                  @readable.Thm("FORALL_IN_GSPEC", () => @sets.thm("FORALL_IN_GSPEC")),
                ],
              ),
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm("IN_DELETE", () => @sets.thm("IN_DELETE")),
                  @readable.Rule(
                    @equal.gsym,
                    @readable.Thm("DISJOINT", () => @sets.thm("DISJOINT")),
                  ),
                ],
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("pDISJf'"),
                  @readable.Label("tf'"),
                  @readable.Thm("pairwise", () => @sets.thm("pairwise")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("sf"),
            @readable.Label("fTop"),
            @readable.Label("fConn"),
            @readable.Thm("ConnectedSubtopology", () => thm_store.get("ConnectedSubtopology")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedDisjointUnionsOpenUnique
fn step_238() -> Unit raise {
  thm_store.set("ConnectedDisjointUnionsOpenUnique", @readable.prove(
    "∀ alpha : Topology[_], ∀ f : ((_) -> Bool) -> Bool, ∀ f' : ((_) -> Bool) -> Bool, pairwise(DISJOINT, f) && pairwise(DISJOINT, f') && (∀ s : (_) -> Bool, IN(s, f) → open_in(alpha, s) && Connected(subtopology(alpha, s)) && !(s == {})) && (∀ s : (_) -> Bool, IN(s, f') → open_in(alpha, s) && Connected(subtopology(alpha, s)) && !(s == {})) && UNIONS(f) == UNIONS(f') → f == f'",
    @readable.steps(
      [
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.ThmsTermRule(
            ths => tm => @meson.meson(ths, tm),
            [@readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM"))],
            "(∀ alpha : _, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, (P : (_, (_) -> Bool, (_) -> Bool) -> Bool)(alpha, s, t) → P(alpha, t, s)) && (∀ alpha : _, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, P(alpha, s, t) → SUBSET(s, t)) → (∀ alpha : _, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, P(alpha, s, t) → s == t)",
          ),
        ),
        @readable.conj_tac("Left", @readable.by(@readable.fol, [])),
        @readable.intro_tac("forall alpha f f', pDISJf pDISJf' fConn f'Conn Uf_Uf'"),
        @readable.by(@readable.rewrite, [@readable.Thm("SUBSET", () => @sets.thm("SUBSET"))]),
        @readable.intro_tac("forall [s], sf"),
        @readable.consider(
          "t a",
          "∃ t : (_) -> Bool, ∃ a : _, IN(t, f') && IN(a, s) && IN(a, t)",
          "taExist",
          @readable.by(
            @readable.set,
            [@readable.Label("sf"), @readable.Label("fConn"), @readable.Label("Uf_Uf'")],
          ),
        ),
        @readable.by_thm(
          th => @tactics.mp_tac(th),
          @readable.TermsRule(
            tms => th => @bool.ispecl(tms, th),
            ["alpha", "f", "f'", "s", "t"],
            @readable.Thm(
              "ConnectedDisjointUnionsOpenUniquePart1",
              () => thm_store.get("ConnectedDisjointUnionsOpenUniquePart1"),
            ),
          ),
        ),
        @readable.by_thm(
          th => @tactics.mp_tac(th),
          @readable.TermsRule(
            tms => th => @bool.ispecl(tms, th),
            ["alpha", "f'", "f", "t", "s"],
            @readable.Thm(
              "ConnectedDisjointUnionsOpenUniquePart1",
              () => thm_store.get("ConnectedDisjointUnionsOpenUniquePart1"),
            ),
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("pDISJf"),
            @readable.Label("pDISJf'"),
            @readable.Label("fConn"),
            @readable.Label("f'Conn"),
            @readable.Label("Uf_Uf'"),
            @readable.Label("sf"),
            @readable.Label("taExist"),
            @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
            @readable.Label("taExist"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedFromClosedUnionAndInter
fn step_241() -> Unit raise {
  thm_store.set("ConnectedFromClosedUnionAndInter", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) && closed_in(alpha, s) && closed_in(alpha, t) && Connected(subtopology(alpha, UNION(s, t))) && Connected(subtopology(alpha, INTER(s, t))) → Connected(subtopology(alpha, s)) && Connected(subtopology(alpha, t))",
    @readable.steps_then(
      [
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.ThmsTermRule(
            ths => tm => @meson.meson(ths, tm),
            [],
            "(∀ alpha : _, ∀ s : _, ∀ t : _, (P : (_, _, _) -> Bool)(alpha, s, t) → P(alpha, t, s)) && (∀ alpha : _, ∀ s : _, ∀ t : _, P(alpha, s, t) → (Q : (_, _) -> Bool)(alpha, s)) → (∀ alpha : _, ∀ s : _, ∀ t : _, P(alpha, s, t) → Q(alpha, s) && Q(alpha, t))",
          ),
        ),
        @readable.conj_tac(
          "Left",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("UNION_COMM", () => @sets.thm("UNION_COMM")),
              @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
            ],
          ),
        ),
        @readable.by(
          @simp.once_rewrite_tac,
          [
            @readable.TermRule(
              @class.taut,
              "∀ a : Bool, ∀ b : Bool, ∀ c : Bool, ∀ d : Bool, ∀ e : Bool, ∀ f : Bool, (a && b && c && d && e → f) == (a && b && c && e && !f → !d)",
            ),
          ],
        ),
        @readable.intro_tac(
          "forall alpha s t, stUnionTop sClosed tClosed stInterConn  NOTsConn",
        ),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) && SUBSET(INTER(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stUnionTop"),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("stUnionTop"),
            @readable.Thm(
              "ConnectedClosedSubtopology",
              () => thm_store.get("ConnectedClosedSubtopology"),
            ),
          ],
        ),
        @readable.consider(
          "u v",
          "∃ u : (_) -> Bool, ∃ v : (_) -> Bool, closed_in(alpha, u) && closed_in(alpha, v) && !(u == {}) && !(v == {}) && UNION(u, v) == s && INTER(u, v) == {}",
          "sDisConn",
          @readable.steps(
            [
              @readable.by_thm(
                th => @tactics.mp_tac(th),
                @readable.TermsRule(
                  tms => th => @bool.ispecl(tms, th),
                  ["alpha", "s"],
                  @readable.Thm("ConnectedClosedSet", () => thm_store.get("ConnectedClosedSet")),
                ),
              ),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("stTop"),
                  @readable.Label("sClosed"),
                  @readable.Label("NOTsConn"),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(INTER(s, t), UNION(u, v)) && INTER(u, INTER(v, INTER(s, t))) == {}",
          "stuvProps",
          @readable.by(@readable.set, [@readable.Label("sDisConn")]),
        ),
        @readable.have(
          "INTER(u, INTER(s, t)) == {} || INTER(v, INTER(s, t)) == {}",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stTop"),
              @readable.Label("stInterConn"),
              @readable.Label("sDisConn"),
              @readable.Prev,
              @readable.Thm(
                "ConnectedClosedSubtopology_ALT",
                () => thm_store.get("ConnectedClosedSubtopology_ALT"),
              ),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "vstEmpty | ustEmpty",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["INTER(v, INTER(s, t)) == {}", "INTER(u, INTER(s, t)) == {}"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.exists("UNION(t, u)"),
                @readable.exists("v"),
                @readable.by(
                  @readable.simplify,
                  [
                    @readable.Label("tClosed"),
                    @readable.Label("sDisConn"),
                    @readable.Thm("CLOSED_IN_UNION", () => thm_store.get("CLOSED_IN_UNION")),
                  ],
                ),
                @readable.by(
                  @readable.set,
                  [
                    @readable.Label("stuvProps"),
                    @readable.Label("sDisConn"),
                    @readable.Label("vstEmpty"),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.exists("UNION(t, v)"),
                @readable.exists("u"),
                @readable.by(
                  @readable.simplify,
                  [
                    @readable.Label("tClosed"),
                    @readable.Label("sDisConn"),
                    @readable.Thm("CLOSED_IN_UNION", () => thm_store.get("CLOSED_IN_UNION")),
                  ],
                ),
                @readable.by(
                  @readable.set,
                  [
                    @readable.Label("stuvProps"),
                    @readable.Label("sDisConn"),
                    @readable.Label("ustEmpty"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// ConnectedFromOpenUnionAndInter
fn step_245() -> Unit raise {
  thm_store.set("ConnectedFromOpenUnionAndInter", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) && open_in(alpha, s) && open_in(alpha, t) && Connected(subtopology(alpha, UNION(s, t))) && Connected(subtopology(alpha, INTER(s, t))) → Connected(subtopology(alpha, s)) && Connected(subtopology(alpha, t))",
    @readable.steps_then(
      [
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.ThmsTermRule(
            ths => tm => @meson.meson(ths, tm),
            [],
            "(∀ alpha : _, ∀ s : _, ∀ t : _, (P : (_, _, _) -> Bool)(alpha, s, t) → P(alpha, t, s)) && (∀ alpha : _, ∀ s : _, ∀ t : _, P(alpha, s, t) → (Q : (_, _) -> Bool)(alpha, s)) → (∀ alpha : _, ∀ s : _, ∀ t : _, P(alpha, s, t) → Q(alpha, s) && Q(alpha, t))",
          ),
        ),
        @readable.conj_tac(
          "Left",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("UNION_COMM", () => @sets.thm("UNION_COMM")),
              @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
            ],
          ),
        ),
        @readable.by(
          @simp.once_rewrite_tac,
          [
            @readable.TermRule(
              @class.taut,
              "∀ a : Bool, ∀ b : Bool, ∀ c : Bool, ∀ d : Bool, ∀ e : Bool, ∀ f : Bool, (a && b && c && d && e → f) == (a && b && c && e && !f → !d)",
            ),
          ],
        ),
        @readable.intro_tac(
          "forall alpha s t, stUnionTop sOpen tOpen stInterConn  NOTsConn",
        ),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) && SUBSET(INTER(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stUnionTop"),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("stUnionTop"),
            @readable.Thm("ConnectedSubtopology", () => thm_store.get("ConnectedSubtopology")),
          ],
        ),
        @readable.consider(
          "u v",
          "∃ u : (_) -> Bool, ∃ v : (_) -> Bool, open_in(alpha, u) && open_in(alpha, v) && !(u == {}) && !(v == {}) && UNION(u, v) == s && INTER(u, v) == {}",
          "sDisConn",
          @readable.steps(
            [
              @readable.by_thm(
                th => @tactics.mp_tac(th),
                @readable.TermsRule(
                  tms => th => @bool.ispecl(tms, th),
                  ["alpha", "s"],
                  @readable.Thm("ConnectedOpenSet", () => thm_store.get("ConnectedOpenSet")),
                ),
              ),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("stTop"),
                  @readable.Label("sOpen"),
                  @readable.Label("NOTsConn"),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(INTER(s, t), UNION(u, v)) && INTER(u, INTER(v, INTER(s, t))) == {}",
          "stuvProps",
          @readable.by(@readable.set, [@readable.Label("sDisConn")]),
        ),
        @readable.have(
          "INTER(u, INTER(s, t)) == {} || INTER(v, INTER(s, t)) == {}",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stTop"),
              @readable.Label("stInterConn"),
              @readable.Label("sDisConn"),
              @readable.Prev,
              @readable.Thm(
                "ConnectedSubtopology_ALT",
                () => thm_store.get("ConnectedSubtopology_ALT"),
              ),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "vstEmpty | ustEmpty",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["INTER(v, INTER(s, t)) == {}", "INTER(u, INTER(s, t)) == {}"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.exists("UNION(t, u)"),
                @readable.exists("v"),
                @readable.by(
                  @readable.simplify,
                  [
                    @readable.Label("tOpen"),
                    @readable.Label("sDisConn"),
                    @readable.Thm("OPEN_IN_UNION", () => thm_store.get("OPEN_IN_UNION")),
                  ],
                ),
                @readable.by(
                  @readable.set,
                  [
                    @readable.Label("stuvProps"),
                    @readable.Label("sDisConn"),
                    @readable.Label("vstEmpty"),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.exists("UNION(t, v)"),
                @readable.exists("u"),
                @readable.by(
                  @readable.simplify,
                  [
                    @readable.Label("tOpen"),
                    @readable.Label("sDisConn"),
                    @readable.Thm("OPEN_IN_UNION", () => thm_store.get("OPEN_IN_UNION")),
                  ],
                ),
                @readable.by(
                  @readable.set,
                  [
                    @readable.Label("stuvProps"),
                    @readable.Label("sDisConn"),
                    @readable.Label("ustEmpty"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// ConnectedInduction
fn step_248() -> Unit raise {
  thm_store.set("ConnectedInduction", @readable.prove(
    "∀ alpha : Topology[_], ∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) && (∀ t : (_) -> Bool, ∀ a : _, open_in(subtopology(alpha, s), t) && IN(a, t) → (∃ z : _, IN(z, t) && P(z))) && (∀ a : _, IN(a, s) → (∃ t : (_) -> Bool, open_in(subtopology(alpha, s), t) && IN(a, t) && (∀ x : _, ∀ y : _, IN(x, t) && IN(y, t) && P(x) && P(y) && Q(x) → Q(y)))) → (∀ a : _, ∀ b : _, IN(a, s) && IN(b, s) && P(a) && P(b) && Q(a) → Q(b))",
    @readable.steps(
      [
        @readable.intro_tac(
          "forall alpha P Q s, sTop, sConn atOpenImplies_ztPz asImplies_atOpen_xytPxPyQxasImpliesQy, forall a b, aINs bINs Pa Pb Qa",
        ),
        @readable.assuming("!Q(b)", "NotQb", @readable.by(@readable.fol, [])),
        @readable.have(
          "!Connected(subtopology(alpha, s))",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("sTop"),
                  @readable.Thm("ConnectedOpenIn", () => thm_store.get("ConnectedOpenIn")),
                ],
              ),
              @readable.exists(
                "{(b : _) | ∃ t : (_) -> Bool, open_in(subtopology(alpha, s), t) && IN(b, t) && (∀ x : _, IN(x, t) && P(x) → Q(x))}",
              ),
              @readable.exists(
                "{(b : _) | ∃ t : (_) -> Bool, open_in(subtopology(alpha, s), t) && IN(b, t) && (∀ x : _, IN(x, t) && P(x) → !Q(x))}",
              ),
              @readable.conj_tac(
                "Left",
                @readable.steps(
                  [
                    @readable.by(
                      @simp.once_rewrite_tac,
                      [@readable.Thm("OPEN_IN_SUBOPEN", () => thm_store.get("OPEN_IN_SUBOPEN"))],
                    ),
                    @readable.intro_tac("forall [c]"),
                    @readable.by(
                      @readable.rewrite,
                      [@readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM"))],
                    ),
                    @readable.by_thm(
                      @tactics.match_mp_tac,
                      @readable.Thm("MONO_EXISTS", () => @theorems.thm("MONO_EXISTS")),
                    ),
                    @readable.by(@readable.set, [@readable.Label("atOpenImplies_ztPz")]),
                  ],
                ),
              ),
              @readable.conj_tac(
                "Left",
                @readable.steps(
                  [
                    @readable.by(
                      @simp.once_rewrite_tac,
                      [@readable.Thm("OPEN_IN_SUBOPEN", () => thm_store.get("OPEN_IN_SUBOPEN"))],
                    ),
                    @readable.intro_tac("forall [c]"),
                    @readable.by(
                      @readable.rewrite,
                      [@readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM"))],
                    ),
                    @readable.by_thm(
                      @tactics.match_mp_tac,
                      @readable.Thm("MONO_EXISTS", () => @theorems.thm("MONO_EXISTS")),
                    ),
                    @readable.by(@readable.set, [@readable.Label("atOpenImplies_ztPz")]),
                  ],
                ),
              ),
              @readable.conj_tac(
                "Left",
                @readable.steps(
                  [
                    @readable.by(
                      @readable.rewrite,
                      [
                        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
                        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
                        @readable.Thm("IN_UNION", () => @sets.thm("IN_UNION")),
                      ],
                    ),
                    @readable.intro_tac("forall [c], cs"),
                    @readable.by_thm(
                      th => @tactics.mp_tac(th),
                      @readable.TermsRule(
                        tms => th => @bool.specl(tms, th),
                        ["c"],
                        @readable.Label("asImplies_atOpen_xytPxPyQxasImpliesQy"),
                      ),
                    ),
                    @readable.by(@readable.set, [@readable.Label("cs")]),
                  ],
                ),
              ),
              @readable.conj_tac(
                "Right",
                @readable.by(
                  @readable.set,
                  [
                    @readable.Label("aINs"),
                    @readable.Label("bINs"),
                    @readable.Label("Qa"),
                    @readable.Label("NotQb"),
                    @readable.Label("asImplies_atOpen_xytPxPyQxasImpliesQy"),
                    @readable.Label("Pa"),
                    @readable.Label("Pb"),
                  ],
                ),
              ),
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
                  @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                  @readable.Thm("NOT_IN_EMPTY", () => @sets.thm("NOT_IN_EMPTY")),
                  @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
                ],
              ),
              @readable.intro_tac("forall [c]"),
              @readable.by(
                @simp.once_rewrite_tac,
                [@readable.TermRule(@class.taut, "∀ p : Bool, !p == (p → false)")],
              ),
              @readable.intro_tac("Qx NotQx"),
              @readable.consider(
                "t",
                "∃ t : (_) -> Bool, open_in(subtopology(alpha, s), t) && IN(c, t) && (∀ x : _, IN(x, t) && P(x) → Q(x))",
                "tExists",
                @readable.by(@readable.fol, [@readable.Label("Qx")]),
              ),
              @readable.consider(
                "u",
                "∃ u : (_) -> Bool, open_in(subtopology(alpha, s), u) && IN(c, u) && (∀ x : _, IN(x, u) && P(x) → !Q(x))",
                "uExists",
                @readable.by(@readable.fol, [@readable.Label("NotQx")]),
              ),
              @readable.by_thm(
                th => @tactics.mp_tac(th),
                @readable.TermsRule(
                  tms => th => @bool.specl(tms, th),
                  ["INTER(t, u)", "c"],
                  @readable.Label("atOpenImplies_ztPz"),
                ),
              ),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("tExists"),
                  @readable.Label("uExists"),
                  @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
                ],
              ),
              @readable.by(
                @readable.set,
                [@readable.Label("tExists"), @readable.Label("uExists")],
              ),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Label("sConn"), @readable.Prev]),
      ],
    ),
  ))
}

///|
/// ConnectedEquivalenceRelationGen
fn step_253() -> Unit raise {
  thm_store.set("ConnectedEquivalenceRelationGen", @readable.prove(
    "∀ alpha : Topology[_], ∀ P : (_) -> Bool, ∀ R : (_, _) -> Bool, ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) && (∀ x : _, ∀ y : _, ∀ z : _, R(x, y) && R(y, z) → R(x, z)) && (∀ t : (_) -> Bool, ∀ a : _, open_in(subtopology(alpha, s), t) && IN(a, t) → (∃ z : _, IN(z, t) && P(z))) && (∀ a : _, IN(a, s) → (∃ t : (_) -> Bool, open_in(subtopology(alpha, s), t) && IN(a, t) && (∀ x : _, ∀ y : _, IN(x, t) && IN(y, t) && P(x) && P(y) → R(x, y)))) → (∀ a : _, ∀ b : _, IN(a, s) && IN(b, s) && P(a) && P(b) → R(a, b))",
    @readable.steps(
      [
        @readable.intro_tac(
          "forall alpha P R s, sTop, sConn Rtrans atOpenImplies_ztPz asImplies_atOpen_xytPxPyImpliesRxy, forall a b, aINs bINs Pa Pb",
        ),
        @readable.have(
          "∀ a : _, IN(a, s) && P(a) → (∀ b : _, ∀ c : _, IN(b, s) && IN(c, s) && P(b) && P(c) && R(a, b) → R(a, c))",
          "",
          @readable.steps(
            [
              @readable.intro_tac("forall [p/a], pINs Pp"),
              @readable.by_thm(
                th => @tactics.mp_tac(th),
                @readable.TermsRule(
                  tms => th => @bool.ispecl(tms, th),
                  ["alpha", "P", "(x : _) => R(p, x)", "s"],
                  @readable.Thm("ConnectedInduction", () => thm_store.get("ConnectedInduction")),
                ),
              ),
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Label("sTop"),
                  @readable.Label("sConn"),
                  @readable.Label("atOpenImplies_ztPz"),
                ],
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("asImplies_atOpen_xytPxPyImpliesRxy"),
                  @readable.Label("Rtrans"),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("aINs"),
            @readable.Label("Pa"),
            @readable.Label("bINs"),
            @readable.Label("Pb"),
            @readable.Label("asImplies_atOpen_xytPxPyImpliesRxy"),
            @readable.Prev,
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedInductionSimple
fn step_255() -> Unit raise {
  thm_store.set("ConnectedInductionSimple", @readable.prove(
    "∀ alpha : Topology[_], ∀ P : (_) -> Bool, ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) && (∀ a : _, IN(a, s) → (∃ t : (_) -> Bool, open_in(subtopology(alpha, s), t) && IN(a, t) && (∀ x : _, ∀ y : _, IN(x, t) && IN(y, t) && P(x) → P(y)))) → (∀ a : _, ∀ b : _, IN(a, s) && IN(b, s) && P(a) → P(b))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha P s, sTop"),
        @readable.by_thm(
          th => @tactics.mp_tac(th),
          @readable.TermsRule(
            tms => th => @bool.ispecl(tms, th),
            ["alpha", "(x : _) => true || IN(x, s)", "P", "s"],
            @readable.Thm("ConnectedInduction", () => thm_store.get("ConnectedInduction")),
          ),
        ),
        @readable.by(@readable.fol, [@readable.Label("sTop")]),
      ],
    ),
  ))
}

///|
/// ConnectedEquivalenceRelation
fn step_256() -> Unit raise {
  thm_store.set("ConnectedEquivalenceRelation", @readable.prove(
    "∀ alpha : Topology[_], ∀ R : (_, _) -> Bool, ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) && (∀ x : _, ∀ y : _, R(x, y) → R(y, x)) && (∀ x : _, ∀ y : _, ∀ z : _, R(x, y) && R(y, z) → R(x, z)) && (∀ a : _, IN(a, s) → (∃ t : (_) -> Bool, open_in(subtopology(alpha, s), t) && IN(a, t) && (∀ x : _, IN(x, t) → R(a, x)))) → (∀ a : _, ∀ b : _, IN(a, s) && IN(b, s) → R(a, b))",
    @readable.steps(
      [
        @readable.intro_tac(
          "forall alpha R s, sTop, sConn Rcomm Rtrans asImplies_atOpen_xtImpliesRax",
        ),
        @readable.have(
          "∀ a : _, IN(a, s) → (∀ b : _, ∀ c : _, IN(b, s) && IN(c, s) && R(a, b) → R(a, c))",
          "",
          @readable.steps(
            [
              @readable.intro_tac("forall [p/a], pINs"),
              @readable.by_thm(
                th => @tactics.mp_tac(th),
                @readable.TermsRule(
                  tms => th => @bool.ispecl(tms, th),
                  ["alpha", "(x : _) => R(p, x)", "s"],
                  @readable.Thm(
                    "ConnectedInductionSimple",
                    () => thm_store.get("ConnectedInductionSimple"),
                  ),
                ),
              ),
              @readable.by(
                @readable.rewrite,
                [@readable.Label("sTop"), @readable.Label("sConn")],
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("asImplies_atOpen_xtImpliesRax"),
                  @readable.Label("Rcomm"),
                  @readable.Label("Rtrans"),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Label("asImplies_atOpen_xtImpliesRax"), @readable.Prev],
        ),
      ],
    ),
  ))
}

///|
/// LimitPointOf
fn step_258() -> Unit raise {
  thm_store.set("LimitPointOf", @readable.newdefinition("∀ alpha : Topology[_], ∀ s : (_) -> Bool, (LimitPointOf : (Topology[_], (_) -> Bool, _) -> Bool)(alpha, s) == {(x : _) | SUBSET(s, topspace(alpha)) && IN(x, topspace(alpha)) && (∀ t : (_) -> Bool, IN(x, t) && open_in(alpha, t) → (∃ y : _, !(y == x) && IN(y, s) && IN(y, t)))}"))
}

///|
/// IN_LimitPointOf
fn step_259() -> Unit raise {
  thm_store.set("IN_LimitPointOf", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ x : _, SUBSET(s, topspace(alpha)) → IN(x, LimitPointOf(alpha, s)) == (IN(x, topspace(alpha)) && (∀ t : (_) -> Bool, IN(x, t) && open_in(alpha, t) → (∃ y : _, !(y == x) && IN(y, s) && IN(y, t))))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
        @readable.Thm("LimitPointOf", () => thm_store.get("LimitPointOf")),
      ],
    ),
  ))
}

///|
/// NotLimitPointOf
fn step_261() -> Unit raise {
  thm_store.set("NotLimitPointOf", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ x : _, SUBSET(s, topspace(alpha)) && IN(x, topspace(alpha)) → NOTIN(x, LimitPointOf(alpha, s)) == (∃ t : (_) -> Bool, IN(x, t) && open_in(alpha, t) && INTER(s, DIFF(t, {x})) == {})",
    @readable.steps(
      [
        @readable.by(
          @simp.once_rewrite_tac,
          [@readable.TermRule(@class.taut, "∀ a : Bool, ∀ b : Bool, (a == b) == (!a == !b)")],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            @readable.Thm("NOT_EXISTS_THM", () => @class.thm("NOT_EXISTS_THM")),
            @readable.Thm("IN_LimitPointOf", () => thm_store.get("IN_LimitPointOf")),
            @readable.TermRule(
              @class.taut,
              "∀ a : Bool, ∀ b : Bool, !(a && b && (c : Bool)) == (a && b → !c)",
            ),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
            ),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
            @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
          ],
        ),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// LimptSubset
fn step_266() -> Unit raise {
  thm_store.set("LimptSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace(alpha)) → SUBSET(s, t) → SUBSET(LimitPointOf(alpha, s), LimitPointOf(alpha, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, tTop, st"),
        @readable.have(
          "SUBSET(s, topspace(alpha))",
          "sTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("tTop"),
              @readable.Label("st"),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("tTop"),
            @readable.Label("sTop"),
            @readable.Thm("IN_LimitPointOf", () => thm_store.get("IN_LimitPointOf")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [@readable.Label("st"), @readable.Thm("SUBSET", () => @sets.thm("SUBSET"))],
        ),
      ],
    ),
  ))
}

///|
/// ClosedLimpt
fn step_267() -> Unit raise {
  thm_store.set("ClosedLimpt", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → closed_in(alpha, s) == SUBSET(LimitPointOf(alpha, s), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.by(
          @readable.simplify,
          [@readable.Label("H1"), @readable.Thm("closed_in", () => thm_store.get("closed_in"))],
        ),
        @readable.by(
          @simp.once_rewrite_tac,
          [@readable.Thm("OPEN_IN_SUBOPEN", () => thm_store.get("OPEN_IN_SUBOPEN"))],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("IN_LimitPointOf", () => thm_store.get("IN_LimitPointOf")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
          ],
        ),
        @tactics.ap_term_tac,
        @tactics.abs_tac,
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// LimptEmpty
fn step_269() -> Unit raise {
  thm_store.set("LimptEmpty", @readable.prove(
    "∀ alpha : Topology[_], ∀ x : _, IN(x, topspace(alpha)) → NOTIN(x, LimitPointOf(alpha, {}))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("EMPTY_SUBSET", () => @sets.thm("EMPTY_SUBSET")),
        @readable.Thm("IN_LimitPointOf", () => thm_store.get("IN_LimitPointOf")),
        @readable.Thm("OPEN_IN_TOPSPACE", () => thm_store.get("OPEN_IN_TOPSPACE")),
        @readable.Thm("NOT_IN_EMPTY", () => @sets.thm("NOT_IN_EMPTY")),
        @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
      ],
    ),
  ))
}

///|
/// NoLimitPointImpClosed
fn step_270() -> Unit raise {
  thm_store.set("NoLimitPointImpClosed", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → (∀ x : _, NOTIN(x, LimitPointOf(alpha, s))) → closed_in(alpha, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosedLimpt", () => thm_store.get("ClosedLimpt")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
        @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
      ],
    ),
  ))
}

///|
/// LimitPointUnion
fn step_272() -> Unit raise {
  thm_store.set("LimitPointUnion", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → LimitPointOf(alpha, UNION(s, t)) == UNION(LimitPointOf(alpha, s), LimitPointOf(alpha, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
            @readable.Thm("IN_UNION", () => @sets.thm("IN_UNION")),
          ],
        ),
        @readable.intro_tac("forall x"),
        @readable.assuming(
          "IN(x, topspace(alpha))",
          "xTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("stTop"),
              @readable.Thm("IN_LimitPointOf", () => thm_store.get("IN_LimitPointOf")),
            ],
          ),
        ),
        @readable.by(
          @simp.once_rewrite_tac,
          [@readable.TermRule(@class.taut, "∀ a : Bool, ∀ b : Bool, (a == b) == (!a == !b)")],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Rule(@equal.gsym, @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))),
            @readable.Thm("DE_MORGAN_THM", () => @class.thm("DE_MORGAN_THM")),
            @readable.Label("H1"),
            @readable.Label("stTop"),
            @readable.Thm("NotLimitPointOf", () => thm_store.get("NotLimitPointOf")),
            @readable.Label("xTop"),
          ],
        ),
        @readable.eq_tac("Left", @readable.by(@readable.set, [])),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("ExistsTensorInter", () => thm_store.get("ExistsTensorInter")),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
          ],
        ),
        @readable.by(@readable.set, []),
      ],
    ),
  ))
}

///|
/// Interior_DEF
fn step_275() -> Unit raise {
  thm_store.set("Interior_DEF", @readable.newdefinition("∀ alpha : Topology[_], ∀ s : (_) -> Bool, (Interior : (Topology[_], (_) -> Bool, _) -> Bool)(alpha, s) == {(x : _) | SUBSET(s, topspace(alpha)) && (∃ t : (_) -> Bool, open_in(alpha, t) && IN(x, t) && SUBSET(t, s))}"))
}

///|
/// Interior_THM
fn step_276() -> Unit raise {
  thm_store.set("Interior_THM", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Interior(alpha, s) == {(x : _) | SUBSET(s, topspace(alpha)) && (∃ t : (_) -> Bool, open_in(alpha, t) && IN(x, t) && SUBSET(t, s))}",
    @readable.by(@readable.fol, [@readable.Thm("Interior_DEF", () => thm_store.get("Interior_DEF"))]),
  ))
}

///|
/// IN_Interior
fn step_278() -> Unit raise {
  thm_store.set("IN_Interior", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ x : _, SUBSET(s, topspace(alpha)) → IN(x, Interior(alpha, s)) == (∃ t : (_) -> Bool, open_in(alpha, t) && IN(x, t) && SUBSET(t, s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("Interior_THM", () => thm_store.get("Interior_THM")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
      ],
    ),
  ))
}

///|
/// InteriorEq
fn step_280() -> Unit raise {
  thm_store.set("InteriorEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → open_in(alpha, s) == (s == Interior(alpha, s))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.by(
          @readable.rewritel,
          [@readable.Thm("OPEN_IN_SUBOPEN", () => thm_store.get("OPEN_IN_SUBOPEN"))],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
            @readable.Label("H1"),
            @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
          ],
        ),
        @readable.by(@readable.set, []),
      ],
    ),
  ))
}

///|
/// InteriorOpen
fn step_282() -> Unit raise {
  thm_store.set("InteriorOpen", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, open_in(alpha, s) → Interior(alpha, s) == s",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
        @readable.Thm("InteriorEq", () => thm_store.get("InteriorEq")),
      ],
    ),
  ))
}

///|
/// InteriorEmpty
fn step_284() -> Unit raise {
  thm_store.set("InteriorEmpty", @readable.prove(
    "∀ alpha : Topology[_], Interior(alpha, {}) == {}",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN_EMPTY", () => thm_store.get("OPEN_IN_EMPTY")),
        @readable.Thm("EMPTY_SUBSET", () => @sets.thm("EMPTY_SUBSET")),
        @readable.Thm("InteriorOpen", () => thm_store.get("InteriorOpen")),
      ],
    ),
  ))
}

///|
/// InteriorUniv
fn step_286() -> Unit raise {
  thm_store.set("InteriorUniv", @readable.prove(
    "∀ alpha : Topology[_], Interior(alpha, topspace(alpha)) == topspace(alpha)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("OpenInTopspace", () => thm_store.get("OpenInTopspace")),
        @readable.Thm("InteriorOpen", () => thm_store.get("InteriorOpen")),
      ],
    ),
  ))
}

///|
/// OpenInterior
fn step_288() -> Unit raise {
  thm_store.set("OpenInterior", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → open_in(alpha, Interior(alpha, s))",
    @readable.steps(
      [
        @readable.by(
          @simp.once_rewrite_tac,
          [@readable.Thm("OPEN_IN_SUBOPEN", () => thm_store.get("OPEN_IN_SUBOPEN"))],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorInterior
fn step_289() -> Unit raise {
  thm_store.set("InteriorInterior", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Interior(alpha, Interior(alpha, s)) == Interior(alpha, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
        @readable.Thm("InteriorOpen", () => thm_store.get("InteriorOpen")),
      ],
    ),
  ))
}

///|
/// InteriorSubset
fn step_291() -> Unit raise {
  thm_store.set("InteriorSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(Interior(alpha, s), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("Interior_DEF", () => thm_store.get("Interior_DEF")),
            @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [@readable.Label("H1"), @readable.Thm("SUBSET", () => @sets.thm("SUBSET"))],
        ),
      ],
    ),
  ))
}

///|
/// InteriorTopspace
fn step_292() -> Unit raise {
  thm_store.set("InteriorTopspace", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(Interior(alpha, s), topspace(alpha))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
        @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
      ],
    ),
  ))
}

///|
/// SubsetInterior
fn step_294() -> Unit raise {
  thm_store.set("SubsetInterior", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace(alpha)) → SUBSET(s, t) → SUBSET(Interior(alpha, s), Interior(alpha, t))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
        @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
      ],
    ),
  ))
}

///|
/// InteriorMaximal
fn step_295() -> Unit raise {
  thm_store.set("InteriorMaximal", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(t, s) && open_in(alpha, t) → SUBSET(t, Interior(alpha, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
        @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
      ],
    ),
  ))
}

///|
/// InteriorMaximalEq
fn step_296() -> Unit raise {
  thm_store.set("InteriorMaximalEq", @readable.prove(
    "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace((alpha : Topology[_]))) → open_in(alpha, s) → SUBSET(s, Interior(alpha, t)) == SUBSET(s, t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("InteriorMaximal", () => thm_store.get("InteriorMaximal")),
        @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
        @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
      ],
    ),
  ))
}

///|
/// InteriorUnique
fn step_298() -> Unit raise {
  thm_store.set("InteriorUnique", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(t, s) && open_in(alpha, t) && (∀ t' : (_) -> Bool, SUBSET(t', s) && open_in(alpha, t') → SUBSET(t', t)) → Interior(alpha, s) == t",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
        @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
        @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
        @readable.Thm("InteriorMaximal", () => thm_store.get("InteriorMaximal")),
      ],
    ),
  ))
}

///|
/// OpenSubsetInterior
fn step_299() -> Unit raise {
  thm_store.set("OpenSubsetInterior", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace(alpha)) → open_in(alpha, s) → SUBSET(s, Interior(alpha, t)) == SUBSET(s, t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("InteriorMaximal", () => thm_store.get("InteriorMaximal")),
        @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
        @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
      ],
    ),
  ))
}

///|
/// InteriorInter
fn step_300() -> Unit raise {
  thm_store.set("InteriorInter", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → Interior(alpha, INTER(s, t)) == INTER(Interior(alpha, s), Interior(alpha, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, sTop tTop"),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("SUBSET_ANTISYM_EQ", () => @sets.thm("SUBSET_ANTISYM_EQ")),
            ),
            @readable.Thm("SUBSET_INTER", () => @sets.thm("SUBSET_INTER")),
          ],
        ),
        @readable.conj_tac(
          "Left",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Label("tTop"),
              @readable.Thm("SubsetInterior", () => thm_store.get("SubsetInterior")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(INTER(s, t), topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("sTop"),
            @readable.Label("tTop"),
            @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
            @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
            @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
            @readable.Thm("InteriorMaximal", () => thm_store.get("InteriorMaximal")),
            @readable.Thm("INTER_TENSOR", () => thm_store.get("INTER_TENSOR")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorFiniteInters
fn step_305() -> Unit raise {
  thm_store.set("InteriorFiniteInters", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : ((_) -> Bool) -> Bool, FINITE(s) → !(s == {}) → (∀ t : (_) -> Bool, IN(t, s) → SUBSET(t, topspace(alpha))) → Interior(alpha, INTERS(s)) == INTERS(IMAGE(Interior(alpha), s))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha"),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("FINITE_INDUCT", () => @sets.thm("FINITE_INDUCT")),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("INTERS_INSERT", () => @sets.thm("INTERS_INSERT")),
            @readable.Thm("IMAGE_CLAUSES", () => @sets.thm("IMAGE_CLAUSES")),
            @readable.Thm("IN_INSERT", () => @sets.thm("IN_INSERT")),
          ],
        ),
        @readable.intro_tac("forall x s, sCase, xsNonempty, sSetOfSubsets"),
        @readable.assuming(
          "!(s == {})",
          "sNonempty",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("INTERS_0", () => @sets.thm("INTERS_0")),
              @readable.Thm("INTER_UNIV", () => @sets.thm("INTER_UNIV")),
              @readable.Thm("IMAGE_CLAUSES", () => @sets.thm("IMAGE_CLAUSES")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("INTERS_SUBSET", () => thm_store.get("INTERS_SUBSET")),
            @readable.Label("sSetOfSubsets"),
            @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
            @readable.Label("sNonempty"),
            @readable.Label("sSetOfSubsets"),
            @readable.Label("sCase"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorIntersSubset
fn step_308() -> Unit raise {
  thm_store.set("InteriorIntersSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ f : ((_) -> Bool) -> Bool, !(f == {}) && (∀ t : (_) -> Bool, IN(t, f) → SUBSET(t, topspace(alpha))) → SUBSET(Interior(alpha, INTERS(f)), INTERS(IMAGE(Interior(alpha), f)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha f, H1 H2"),
        @readable.have(
          "SUBSET(INTERS(f), topspace(alpha))",
          "",
          @readable.by(@readable.set, [@readable.Label("H1"), @readable.Label("H2")]),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("IN_INTERS", () => @sets.thm("IN_INTERS")),
            @readable.Thm("FORALL_IN_IMAGE", () => @sets.thm("FORALL_IN_IMAGE")),
            @readable.Prev,
            @readable.Label("H2"),
            @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
          ],
        ),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// UnionInteriorSubset
fn step_309() -> Unit raise {
  thm_store.set("UnionInteriorSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → SUBSET(UNION(Interior(alpha, s), Interior(alpha, t)), Interior(alpha, UNION(s, t)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, sTop tTop"),
        @readable.have(
          "SUBSET(UNION(s, t), topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Label("tTop"),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("sTop"),
            @readable.Label("tTop"),
            @readable.Prev,
            @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
            @readable.Thm("OPEN_IN_UNION", () => thm_store.get("OPEN_IN_UNION")),
            @readable.Thm("InteriorMaximal", () => thm_store.get("InteriorMaximal")),
            @readable.Thm("UNION_TENSOR", () => thm_store.get("UNION_TENSOR")),
            @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorEqEmpty
fn step_311() -> Unit raise {
  thm_store.set("InteriorEqEmpty", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → (Interior(alpha, s) == {}) == (∀ t : (_) -> Bool, open_in(alpha, t) && SUBSET(t, s) → t == {})",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("InteriorMaximal", () => thm_store.get("InteriorMaximal")),
        @readable.Thm("SUBSET_EMPTY", () => @sets.thm("SUBSET_EMPTY")),
        @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
        @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
        @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
      ],
    ),
  ))
}

///|
/// InteriorEqEmptyAlt
fn step_312() -> Unit raise {
  thm_store.set("InteriorEqEmptyAlt", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → (Interior(alpha, s) == {}) == (∀ t : (_) -> Bool, open_in(alpha, t) && !(t == {}) → !(DIFF(t, s) == {}))",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [@readable.Thm("InteriorEqEmpty", () => thm_store.get("InteriorEqEmpty"))],
        ),
        @readable.by(@readable.set, []),
      ],
    ),
  ))
}

///|
/// InteriorUnionsOpenSubsets
fn step_314() -> Unit raise {
  thm_store.set("InteriorUnionsOpenSubsets", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → UNIONS({(t : (_) -> Bool) | open_in(alpha, t) && SUBSET(t, s)}) == Interior(alpha, s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.consider(
          "t",
          "∃ t : (_) -> Bool, t == UNIONS({(f : (_) -> Bool) | open_in(alpha, f) && SUBSET(f, s)})",
          "tDef",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "SUBSET(t, s) && (∀ f : (_) -> Bool, SUBSET(f, s) && open_in(alpha, f) → SUBSET(f, t))",
          "",
          @readable.by(@readable.set, [@readable.Label("tDef")]),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Label("tDef"),
            @readable.Prev,
            @readable.Thm("OPEN_IN_UNIONS", () => thm_store.get("OPEN_IN_UNIONS")),
            @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
            @readable.Thm("InteriorUnique", () => thm_store.get("InteriorUnique")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorClosedUnionEmptyInterior
fn step_316() -> Unit raise {
  thm_store.set("InteriorClosedUnionEmptyInterior", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → closed_in(alpha, s) && Interior(alpha, t) == {} → Interior(alpha, UNION(s, t)) == Interior(alpha, s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1 H2, H3 H4"),
        @readable.have(
          "SUBSET(UNION(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(Interior(alpha, UNION(s, t)), s)",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.simplify,
                [
                  @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
                  @readable.Label("stTop"),
                  @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
                  @readable.Thm(
                    "LEFT_IMP_EXISTS_THM",
                    () => @theorems.thm("LEFT_IMP_EXISTS_THM"),
                  ),
                ],
              ),
              @readable.intro_tac("forall [y] [O], openO yO Os_t"),
              @readable.consider(
                "O'",
                "∃ O' : (_) -> Bool, O' == INTER(DIFF(topspace(alpha), s), O)",
                "O'def",
                @readable.by(@readable.fol, [@readable.Prev]),
              ),
              @readable.have(
                "SUBSET(O', t)",
                "O't",
                @readable.by(
                  @readable.set,
                  [@readable.Label("O'def"), @readable.Label("Os_t")],
                ),
              ),
              @readable.assuming(
                "NOTIN(y, s)",
                "yNOTs",
                @readable.by(@readable.fol, [@readable.Thm("NOTIN", () => thm_store.get("NOTIN"))]),
              ),
              @readable.have(
                "IN(y, DIFF(topspace(alpha), s))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("openO"),
                    @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
                    @readable.Label("yO"),
                    @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
                    @readable.Label("yNOTs"),
                    @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "IN(y, O') && open_in(alpha, O')",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("O'def"),
                    @readable.Prev,
                    @readable.Label("yO"),
                    @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                    @readable.Label("H3"),
                    @readable.Thm("closed_in", () => thm_store.get("closed_in")),
                    @readable.Label("openO"),
                    @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("O'def"),
                  @readable.Prev,
                  @readable.Label("O't"),
                  @readable.Label("H2"),
                  @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
                  @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
                  @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
                  @readable.Label("H4"),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
            @readable.Label("H1"),
            @readable.Label("stTop"),
            @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
            @readable.Prev,
            @readable.Thm("InteriorMaximal", () => thm_store.get("InteriorMaximal")),
            @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
            @readable.Thm("SubsetInterior", () => thm_store.get("SubsetInterior")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorUnionEqEmpty
fn step_317() -> Unit raise {
  thm_store.set("InteriorUnionEqEmpty", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → closed_in(alpha, s) || closed_in(alpha, t) → (Interior(alpha, UNION(s, t)) == {}) == (Interior(alpha, s) == {} && Interior(alpha, t) == {})",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1, H2"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            ],
          ),
        ),
        @readable.eq_tac(
          "Left",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("SubsetInterior", () => thm_store.get("SubsetInterior")),
              @readable.Thm("SUBSET_EMPTY", () => @sets.thm("SUBSET_EMPTY")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("UNION_COMM", () => @sets.thm("UNION_COMM")),
            @readable.Prev,
            @readable.Label("H2"),
            @readable.Thm(
              "InteriorClosedUnionEmptyInterior",
              () => thm_store.get("InteriorClosedUnionEmptyInterior"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// Closure_DEF
fn step_319() -> Unit raise {
  thm_store.set("Closure_DEF", @readable.newdefinition("∀ alpha : Topology[_], ∀ s : (_) -> Bool, (Closure : (Topology[_], (_) -> Bool, _) -> Bool)(alpha, s) == UNION(s, LimitPointOf(alpha, s))"))
}

///|
/// Closure_THM
fn step_320() -> Unit raise {
  thm_store.set("Closure_THM", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Closure(alpha, s) == UNION(s, LimitPointOf(alpha, s))",
    @readable.by(@readable.fol, [@readable.Thm("Closure_DEF", () => thm_store.get("Closure_DEF"))]),
  ))
}

///|
/// IN_Closure
fn step_322() -> Unit raise {
  thm_store.set("IN_Closure", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ x : _, SUBSET(s, topspace(alpha)) → IN(x, Closure(alpha, s)) == (IN(x, topspace(alpha)) && (∀ t : (_) -> Bool, IN(x, t) && open_in(alpha, t) → (∃ y : _, IN(y, s) && IN(y, t))))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s x, H1"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("Closure_THM", () => thm_store.get("Closure_THM")),
            @readable.Thm("IN_UNION", () => @sets.thm("IN_UNION")),
            @readable.Thm("IN_LimitPointOf", () => thm_store.get("IN_LimitPointOf")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [@readable.Label("H1"), @readable.Thm("SUBSET", () => @sets.thm("SUBSET"))],
        ),
      ],
    ),
  ))
}

///|
/// ClosureSubset
fn step_324() -> Unit raise {
  thm_store.set("ClosureSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(s, Closure(alpha, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
        @readable.Thm("IN_Closure", () => thm_store.get("IN_Closure")),
      ],
    ),
  ))
}

///|
/// ClosureTopspace
fn step_326() -> Unit raise {
  thm_store.set("ClosureTopspace", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(Closure(alpha, s), topspace(alpha))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
        @readable.Thm("IN_Closure", () => thm_store.get("IN_Closure")),
      ],
    ),
  ))
}

///|
/// ClosureInterior
fn step_327() -> Unit raise {
  thm_store.set("ClosureInterior", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Closure(alpha, s) == DIFF(topspace(alpha), Interior(alpha, DIFF(topspace(alpha), s)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
            @readable.Thm("IN_Closure", () => thm_store.get("IN_Closure")),
            @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
            @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorClosure
fn step_328() -> Unit raise {
  thm_store.set("InteriorClosure", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Interior(alpha, s) == DIFF(topspace(alpha), Closure(alpha, DIFF(topspace(alpha), s)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
        @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
        @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
        @readable.Thm("ClosureInterior", () => thm_store.get("ClosureInterior")),
      ],
    ),
  ))
}

///|
/// ClosedClosure
fn step_331() -> Unit raise {
  thm_store.set("ClosedClosure", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → closed_in(alpha, Closure(alpha, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("ClosureInterior", () => thm_store.get("ClosureInterior")),
        @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
        @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
        @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
      ],
    ),
  ))
}

///|
/// SubsetClosure
fn step_332() -> Unit raise {
  thm_store.set("SubsetClosure", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace(alpha)) → SUBSET(s, t) → SUBSET(Closure(alpha, s), Closure(alpha, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, tSubset, st"),
        @readable.have(
          "SUBSET(s, topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("tSubset"),
              @readable.Label("st"),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("tSubset"),
            @readable.Prev,
            @readable.Thm("Closure_THM", () => thm_store.get("Closure_THM")),
            @readable.Label("st"),
            @readable.Thm("LimptSubset", () => thm_store.get("LimptSubset")),
            @readable.Thm("UNION_TENSOR", () => thm_store.get("UNION_TENSOR")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosureHull
fn step_334() -> Unit raise {
  thm_store.set("ClosureHull", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Closure(alpha, s) == hull(closed_in(alpha), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Rule(
            @equal.gsym,
            @readable.Thm("HULL_UNIQUE", () => @misc.thm("HULL_UNIQUE")),
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
            @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
            @readable.Thm("Closure_THM", () => thm_store.get("Closure_THM")),
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("LimptSubset", () => thm_store.get("LimptSubset")),
            @readable.Thm("CLOSED_IN_SUBSET", () => thm_store.get("CLOSED_IN_SUBSET")),
            @readable.Thm("ClosedLimpt", () => thm_store.get("ClosedLimpt")),
            @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosureEq
fn step_338() -> Unit raise {
  thm_store.set("ClosureEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → (Closure(alpha, s) == s) == closed_in(alpha, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
        @readable.Thm("ClosedLimpt", () => thm_store.get("ClosedLimpt")),
        @readable.Thm("Closure_THM", () => thm_store.get("Closure_THM")),
        @readable.Thm("SUBSET_UNION_ABSORPTION", () => @sets.thm("SUBSET_UNION_ABSORPTION")),
        @readable.Thm("UNION_COMM", () => @sets.thm("UNION_COMM")),
      ],
    ),
  ))
}

///|
/// ClosureClosed
fn step_340() -> Unit raise {
  thm_store.set("ClosureClosed", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, closed_in(alpha, s) → Closure(alpha, s) == s",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("ClosureEq", () => thm_store.get("ClosureEq")),
      ],
    ),
  ))
}

///|
/// ClosureClosure
fn step_342() -> Unit raise {
  thm_store.set("ClosureClosure", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Closure(alpha, Closure(alpha, s)) == Closure(alpha, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("ClosureHull", () => thm_store.get("ClosureHull")),
        @readable.Thm("HULL_HULL", () => @misc.thm("HULL_HULL")),
      ],
    ),
  ))
}

///|
/// ClosureUnion
fn step_346() -> Unit raise {
  thm_store.set("ClosureUnion", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → Closure(alpha, UNION(s, t)) == UNION(Closure(alpha, s), Closure(alpha, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Label("stTop"),
            @readable.Thm("Closure_THM", () => thm_store.get("Closure_THM")),
            @readable.Thm("LimitPointUnion", () => thm_store.get("LimitPointUnion")),
          ],
        ),
        @readable.by(@readable.set, []),
      ],
    ),
  ))
}

///|
/// ClosureInterSubset
fn step_348() -> Unit raise {
  thm_store.set("ClosureInterSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → SUBSET(Closure(alpha, INTER(s, t)), INTER(Closure(alpha, s), Closure(alpha, t)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_INTER", () => @sets.thm("SUBSET_INTER")),
        @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
        @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
      ],
    ),
  ))
}

///|
/// ClosureIntersSubset
fn step_350() -> Unit raise {
  thm_store.set("ClosureIntersSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ f : ((_) -> Bool) -> Bool, (∀ s : (_) -> Bool, IN(s, f) → SUBSET(s, topspace(alpha))) → SUBSET(Closure(alpha, INTERS(f)), INTERS(IMAGE(Closure(alpha), f)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha f, H1"),
        @readable.by(
          @readable.rewrite,
          [
            @readable.TermRule(
              @sets.set_rule,
              "SUBSET((s : (_) -> Bool), INTERS(f)) == (∀ t : (_) -> Bool, IN(t, f) → SUBSET(s, t))",
            ),
            @readable.Thm("FORALL_IN_IMAGE", () => @sets.thm("FORALL_IN_IMAGE")),
          ],
        ),
        @readable.intro_tac("forall [s], sf"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(INTERS(f), s) && SUBSET(INTERS(f), topspace(alpha))",
          "",
          @readable.by(@readable.set, [@readable.Label("H1"), @readable.Label("sf")]),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")), @readable.Prev],
        ),
      ],
    ),
  ))
}

///|
/// ClosureMinimal
fn step_351() -> Unit raise {
  thm_store.set("ClosureMinimal", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, t) && closed_in(alpha, t) → SUBSET(Closure(alpha, s), t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
        @readable.Thm("ClosureClosed", () => thm_store.get("ClosureClosed")),
      ],
    ),
  ))
}

///|
/// ClosureMinimalEq
fn step_353() -> Unit raise {
  thm_store.set("ClosureMinimalEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) → closed_in(alpha, t) → SUBSET(Closure(alpha, s), t) == SUBSET(s, t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
        @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
        @readable.Thm("ClosureMinimal", () => thm_store.get("ClosureMinimal")),
      ],
    ),
  ))
}

///|
/// ClosureUnique
fn step_355() -> Unit raise {
  thm_store.set("ClosureUnique", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, t) && closed_in(alpha, t) && (∀ u : (_) -> Bool, SUBSET(s, u) && closed_in(alpha, u) → SUBSET(t, u)) → Closure(alpha, s) == t",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("SUBSET_ANTISYM_EQ", () => @sets.thm("SUBSET_ANTISYM_EQ")),
        @readable.Thm("ClosureMinimal", () => thm_store.get("ClosureMinimal")),
        @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
        @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
        @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
      ],
    ),
  ))
}

///|
/// ClosureUniv
fn step_356() -> Unit raise {
  thm_store.set("ClosureUniv", @readable.prove(
    "∀ alpha : Topology[_], Closure(alpha, topspace(alpha)) == topspace(alpha)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
        @readable.Thm("CLOSED_IN_TOPSPACE", () => thm_store.get("CLOSED_IN_TOPSPACE")),
        @readable.Thm("ClosureEq", () => thm_store.get("ClosureEq")),
      ],
    ),
  ))
}

///|
/// ClosureEmpty
fn step_357() -> Unit raise {
  thm_store.set("ClosureEmpty", @readable.prove(
    "Closure((alpha : Topology[_]), {}) == {}",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("EMPTY_SUBSET", () => @sets.thm("EMPTY_SUBSET")),
        @readable.Thm("CLOSED_IN_EMPTY", () => thm_store.get("CLOSED_IN_EMPTY")),
        @readable.Thm("ClosureClosed", () => thm_store.get("ClosureClosed")),
      ],
    ),
  ))
}

///|
/// ClosureUnions
fn step_358() -> Unit raise {
  thm_store.set("ClosureUnions", @readable.prove(
    "∀ alpha : Topology[_], ∀ f : ((_) -> Bool) -> Bool, FINITE(f) → (∀ t : (_) -> Bool, IN(t, f) → SUBSET(t, topspace(alpha))) → Closure(alpha, UNIONS(f)) == UNIONS({Closure(alpha, (t : (_) -> Bool)) | IN(t, f)})",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha"),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("FINITE_INDUCT", () => @sets.thm("FINITE_INDUCT")),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("UNIONS_0", () => @sets.thm("UNIONS_0")),
            @readable.TermRule(@sets.set_rule, "{(f : (_) -> _)((x : _)) | IN(x, {})} == {}"),
            @readable.Thm("ClosureEmpty", () => thm_store.get("ClosureEmpty")),
            @readable.Thm("UNIONS_INSERT", () => @sets.thm("UNIONS_INSERT")),
            @readable.TermRule(
              @sets.set_rule,
              "{(f : (_) -> _)((x : _)) | IN(x, INSERT((a : _), (t : (_) -> Bool)))} == INSERT(f(a), {f((x : _)) | IN(x, t)})",
            ),
            @readable.Thm("IN_INSERT", () => @sets.thm("IN_INSERT")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("UNIONS_SUBSET", () => @sets.thm("UNIONS_SUBSET")),
            @readable.Thm("IN_UNIONS", () => @sets.thm("IN_UNIONS")),
            @readable.Thm("ClosureUnion", () => thm_store.get("ClosureUnion")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosureEqEmpty
fn step_362() -> Unit raise {
  thm_store.set("ClosureEqEmpty", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → (Closure(alpha, s) == {}) == (s == {})",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosureEmpty", () => thm_store.get("ClosureEmpty")),
        @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
        @readable.Thm("SUBSET_EMPTY", () => @sets.thm("SUBSET_EMPTY")),
      ],
    ),
  ))
}

///|
/// ClosureSubsetEq
fn step_363() -> Unit raise {
  thm_store.set("ClosureSubsetEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(Closure(alpha, s), s) == closed_in(alpha, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosureEq", () => thm_store.get("ClosureEq")),
        @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
        @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
      ],
    ),
  ))
}

///|
/// OpenInterClosureEqEmpty
fn step_364() -> Unit raise {
  thm_store.set("OpenInterClosureEqEmpty", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → open_in(alpha, s) → (INTER(s, Closure(alpha, t)) == {}) == (INTER(s, t) == {})",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1 H2, H3"),
        @readable.eq_tac(
          "Left",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
              @readable.Thm("INTER_TENSOR", () => thm_store.get("INTER_TENSOR")),
              @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
              @readable.Thm("SUBSET_EMPTY", () => @sets.thm("SUBSET_EMPTY")),
            ],
          ),
        ),
        @readable.intro_tac("stDisjoint"),
        @readable.have(
          "SUBSET(s, Interior(alpha, DIFF(topspace(alpha), t)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Label("H3"),
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Label("stDisjoint"),
              @readable.Thm("SUBSET_COMPLEMENT", () => thm_store.get("SUBSET_COMPLEMENT")),
              @readable.Thm("OpenSubsetInterior", () => thm_store.get("OpenSubsetInterior")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
            @readable.Prev,
            @readable.Thm("COMPLEMENT_DISJOINT", () => thm_store.get("COMPLEMENT_DISJOINT")),
            @readable.Label("H2"),
            @readable.Thm("ClosureInterior", () => thm_store.get("ClosureInterior")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OpenInterClosureSubset
fn step_368() -> Unit raise {
  thm_store.set("OpenInterClosureSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(t, topspace(alpha)) → open_in(alpha, s) → SUBSET(INTER(s, Closure(alpha, t)), Closure(alpha, INTER(s, t)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, tTop, sOpen"),
        @readable.have(
          "SUBSET(s, topspace(alpha))",
          "sTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
              @readable.Label("sOpen"),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(INTER(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Label("sTop"),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("tTop"),
            @readable.Prev,
            @readable.Thm("Closure_THM", () => thm_store.get("Closure_THM")),
            @readable.Thm("UNION_OVER_INTER", () => @sets.thm("UNION_OVER_INTER")),
            @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
            @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
          ],
        ),
        @readable.have(
          "SUBSET(INTER(s, LimitPointOf(alpha, t)), LimitPointOf(alpha, INTER(s, t)))",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.simplify,
                [
                  @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
                  @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                  @readable.Label("tTop"),
                  @readable.Label("stTop"),
                  @readable.Thm("IN_LimitPointOf", () => thm_store.get("IN_LimitPointOf")),
                ],
              ),
              @readable.intro_tac("forall [x], xs xTop xLIMt, forall [O], xO Oopen"),
              @readable.have(
                "IN(x, INTER(O, s)) && open_in(alpha, INTER(O, s))",
                "xOsOpen",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("xs"),
                    @readable.Label("xO"),
                    @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                    @readable.Label("Oopen"),
                    @readable.Label("sOpen"),
                    @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("xOsOpen"),
                  @readable.Label("xLIMt"),
                  @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Prev,
            @readable.Thm("UNION_TENSOR", () => thm_store.get("UNION_TENSOR")),
            @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosureOpenInterSuperset
fn step_370() -> Unit raise {
  thm_store.set("ClosureOpenInterSuperset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → open_in(alpha, s) && SUBSET(s, Closure(alpha, t)) → Closure(alpha, INTER(s, t)) == Closure(alpha, s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, sTop tTop, sOpen sSUBtC"),
        @readable.have(
          "SUBSET(INTER(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Label("sTop"),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
        ),
        @readable.conj_tac(
          "Left",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(s, Closure(alpha, INTER(s, t)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("tTop"),
              @readable.Label("sOpen"),
              @readable.Thm("OpenInterClosureSubset", () => thm_store.get("OpenInterClosureSubset")),
              @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
              @readable.Label("sSUBtC"),
              @readable.Thm("SUBSET_INTER", () => @sets.thm("SUBSET_INTER")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("stTop"),
            @readable.Prev,
            @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
            @readable.Thm("ClosureMinimal", () => thm_store.get("ClosureMinimal")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosureComplement
fn step_372() -> Unit raise {
  thm_store.set("ClosureComplement", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Closure(alpha, DIFF(topspace(alpha), s)) == DIFF(topspace(alpha), Interior(alpha, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("InteriorClosure", () => thm_store.get("InteriorClosure")),
        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
      ],
    ),
  ))
}

///|
/// InteriorComplement
fn step_374() -> Unit raise {
  thm_store.set("InteriorComplement", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Interior(alpha, DIFF(topspace(alpha), s)) == DIFF(topspace(alpha), Closure(alpha, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
        @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
        @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
        @readable.Thm("ClosureInterior", () => thm_store.get("ClosureInterior")),
        @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
      ],
    ),
  ))
}

///|
/// ClosureInteriorComplement
fn step_375() -> Unit raise {
  thm_store.set("ClosureInteriorComplement", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → DIFF(topspace(alpha), Closure(alpha, Interior(alpha, s))) == Interior(alpha, Closure(alpha, DIFF(topspace(alpha), s)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
        @readable.Thm("InteriorComplement", () => thm_store.get("InteriorComplement")),
        @readable.Thm("ClosureComplement", () => thm_store.get("ClosureComplement")),
      ],
    ),
  ))
}

///|
/// InteriorClosureComplement
fn step_378() -> Unit raise {
  thm_store.set("InteriorClosureComplement", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → DIFF(topspace(alpha), Interior(alpha, Closure(alpha, s))) == Closure(alpha, Interior(alpha, DIFF(topspace(alpha), s)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
        @readable.Thm("InteriorComplement", () => thm_store.get("InteriorComplement")),
        @readable.Thm("ClosureComplement", () => thm_store.get("ClosureComplement")),
      ],
    ),
  ))
}

///|
/// ConnectedIntermediateClosure
fn step_379() -> Unit raise {
  thm_store.set("ConnectedIntermediateClosure", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) && SUBSET(s, t) && SUBSET(t, Closure(alpha, s)) → Connected(subtopology(alpha, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, sTop, sCon st tCs"),
        @readable.have(
          "SUBSET(t, topspace(alpha))",
          "tTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("tCs"),
              @readable.Label("sTop"),
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("tTop"),
            @readable.Thm("ConnectedSubtopology_ALT", () => thm_store.get("ConnectedSubtopology_ALT")),
          ],
        ),
        @readable.intro_tac("forall [u] [v], uOpen vOpen t_uv uvtEmpty"),
        @readable.have(
          "SUBSET(u, topspace(alpha)) && SUBSET(v, topspace(alpha))",
          "uvTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("uOpen"),
              @readable.Label("vOpen"),
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "INTER(u, s) == {} || INTER(v, s) == {}",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Label("uvTop"),
              @readable.Label("uOpen"),
              @readable.Label("vOpen"),
              @readable.Label("st"),
              @readable.Label("t_uv"),
              @readable.Label("uvtEmpty"),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
              @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
              @readable.Thm("INTER_TENSOR", () => thm_store.get("INTER_TENSOR")),
              @readable.Thm("SUBSET_EMPTY", () => @sets.thm("SUBSET_EMPTY")),
              @readable.Label("sCon"),
              @readable.Thm(
                "ConnectedSubtopology_ALT",
                () => thm_store.get("ConnectedSubtopology_ALT"),
              ),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(s, DIFF(topspace(alpha), u)) || SUBSET(s, DIFF(topspace(alpha), v))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("sTop"),
              @readable.Label("uvTop"),
              @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
              @readable.Thm("SUBSET_COMPLEMENT", () => thm_store.get("SUBSET_COMPLEMENT")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(t, DIFF(topspace(alpha), u)) || SUBSET(t, DIFF(topspace(alpha), v))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Prev,
              @readable.Label("uvTop"),
              @readable.Label("uOpen"),
              @readable.Label("vOpen"),
              @readable.Thm("OPEN_IN_CLOSED_IN", () => thm_store.get("OPEN_IN_CLOSED_IN")),
              @readable.Thm("ClosureMinimal", () => thm_store.get("ClosureMinimal")),
              @readable.Label("tCs"),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("tTop"),
            @readable.Label("uvTop"),
            @readable.Prev,
            @readable.Thm("SUBSET_COMPLEMENT", () => thm_store.get("SUBSET_COMPLEMENT")),
            @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedClosure
fn step_380() -> Unit raise {
  thm_store.set("ConnectedClosure", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Connected(subtopology(alpha, s)) → Connected(subtopology(alpha, Closure(alpha, s)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
        @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
        @readable.Thm(
          "ConnectedIntermediateClosure",
          () => thm_store.get("ConnectedIntermediateClosure"),
        ),
      ],
    ),
  ))
}

///|
/// ConnectedUnionStrong
fn step_382() -> Unit raise {
  thm_store.set("ConnectedUnionStrong", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → Connected(subtopology(alpha, s)) && Connected(subtopology(alpha, t)) && !(INTER(Closure(alpha, s), t) == {}) → Connected(subtopology(alpha, UNION(s, t)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, sTop tTop, H2 H3 H4"),
        @readable.consider(
          "p s'",
          "∃ p : _, ∃ s' : (_) -> Bool, IN(p, Closure(alpha, s)) && IN(p, t) && s' == INSERT(p, s)",
          "pCst",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H4"),
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(s, s') && SUBSET(s', Closure(alpha, s))",
          "s_ps_Cs",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("IN_INSERT", () => @sets.thm("IN_INSERT")),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
              @readable.Label("pCst"),
              @readable.Label("sTop"),
              @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
              @readable.Thm("INSERT_SUBSET", () => @sets.thm("INSERT_SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "Connected(subtopology(alpha, s'))",
          "s'Con",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Label("H2"),
              @readable.Label("s_ps_Cs"),
              @readable.Thm(
                "ConnectedIntermediateClosure",
                () => thm_store.get("ConnectedIntermediateClosure"),
              ),
            ],
          ),
        ),
        @readable.have(
          "UNION(s, t) == UNION(s', t) && !(INTER(s', t) == {})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("pCst"),
              @readable.Thm("INSERT_UNION", () => @sets.thm("INSERT_UNION")),
              @readable.Thm("IN_INSERT", () => @sets.thm("IN_INSERT")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("s_ps_Cs"),
            @readable.Label("sTop"),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            @readable.Label("tTop"),
            @readable.Prev,
            @readable.Label("s'Con"),
            @readable.Label("H3"),
            @readable.Thm("ConnectedUnion", () => thm_store.get("ConnectedUnion")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorDiff
fn step_386() -> Unit raise {
  thm_store.set("InteriorDiff", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → Interior(alpha, DIFF(s, t)) == DIFF(Interior(alpha, s), Closure(alpha, t))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
        @readable.Thm("COMPLEMENT_INTER_DIFF", () => thm_store.get("COMPLEMENT_INTER_DIFF")),
        @readable.Thm("InteriorComplement", () => thm_store.get("InteriorComplement")),
        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
        @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
      ],
    ),
  ))
}

///|
/// ClosedInLimpt
fn step_387() -> Unit raise {
  thm_store.set("ClosedInLimpt", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → closed_in(subtopology(alpha, t), s) == (SUBSET(s, t) && SUBSET(INTER(LimitPointOf(alpha, s), t), s))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1 H2"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H2"),
            @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
          ],
        ),
        @readable.eq_tac(
          "Right",
          @readable.steps(
            [
              @readable.intro_tac("sSUBt LIMstSUBs"),
              @readable.exists("Closure(alpha, s)"),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("H1"),
                  @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
                  @readable.Thm("Closure_THM", () => thm_store.get("Closure_THM")),
                  @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
                  @readable.Thm("UNION_OVER_INTER", () => @sets.thm("UNION_OVER_INTER")),
                ],
              ),
              @readable.by(
                @readable.set,
                [@readable.Label("sSUBt"), @readable.Label("LIMstSUBs")],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM"))],
        ),
        @readable.intro_tac("forall [D], Dexists"),
        @readable.have(
          "SUBSET(LimitPointOf(alpha, INTER(D, t)), D)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Dexists"),
              @readable.Thm("CLOSED_IN_SUBSET", () => thm_store.get("CLOSED_IN_SUBSET")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("LimptSubset", () => thm_store.get("LimptSubset")),
              @readable.Thm("ClosedLimpt", () => thm_store.get("ClosedLimpt")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Dexists"),
            @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
            @readable.Prev,
            @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
            @readable.Thm("INTER_TENSOR", () => thm_store.get("INTER_TENSOR")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosedInLimpt_ALT
fn step_388() -> Unit raise {
  thm_store.set("ClosedInLimpt_ALT", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → closed_in(subtopology(alpha, t), s) == (SUBSET(s, t) && (∀ x : _, IN(x, LimitPointOf(alpha, s)) && IN(x, t) → IN(x, s)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
        @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
        @readable.Thm("ClosedInLimpt", () => thm_store.get("ClosedInLimpt")),
      ],
    ),
  ))
}

///|
/// ClosedInInterClosure
fn step_390() -> Unit raise {
  thm_store.set("ClosedInInterClosure", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → closed_in(subtopology(alpha, s), t) == (INTER(s, Closure(alpha, t)) == t)",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("Closure_THM", () => thm_store.get("Closure_THM")),
            @readable.Thm("ClosedInLimpt", () => thm_store.get("ClosedInLimpt")),
          ],
        ),
        @readable.by(@readable.set, []),
      ],
    ),
  ))
}

///|
/// InteriorClosureIdemp
fn step_391() -> Unit raise {
  thm_store.set("InteriorClosureIdemp#v1", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Interior(alpha, Closure(alpha, Interior(alpha, Closure(alpha, s)))) == Interior(alpha, Closure(alpha, s))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.consider(
          "IC CIC",
          "∃ IC : (_) -> Bool, ∃ CIC : (_) -> Bool, IC == Interior(alpha, Closure(alpha, s)) && CIC == Closure(alpha, IC)",
          "CICdef",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "SUBSET(Closure(alpha, s), topspace(alpha))",
          "Ctop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(IC, topspace(alpha))",
          "ICtop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CICdef"),
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(CIC, topspace(alpha))",
          "CICtop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CICdef"),
              @readable.Prev,
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(IC, CIC)",
          "ICsubCIC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CICdef"),
              @readable.Label("ICtop"),
              @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
            ],
          ),
        ),
        @readable.have(
          "∀ u : (_) -> Bool, SUBSET(u, CIC) && open_in(alpha, u) → SUBSET(u, IC)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CICdef"),
              @readable.Label("Ctop"),
              @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
              @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
              @readable.Label("H1"),
              @readable.Thm("ClosureClosure", () => thm_store.get("ClosureClosure")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
              @readable.Thm("OpenSubsetInterior", () => thm_store.get("OpenSubsetInterior")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("CICdef"),
            @readable.Label("CICtop"),
            @readable.Label("ICsubCIC"),
            @readable.Label("Ctop"),
            @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
            @readable.Prev,
            @readable.Thm("InteriorUnique", () => thm_store.get("InteriorUnique")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorClosureIdemp
fn step_393() -> Unit raise {
  thm_store.set("InteriorClosureIdemp", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Interior(alpha, Closure(alpha, Interior(alpha, Closure(alpha, s)))) == Interior(alpha, Closure(alpha, s))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.have(
          "SUBSET(Closure(alpha, s), topspace(alpha))",
          "Ctop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            ],
          ),
        ),
        @readable.consider(
          "IC CIC",
          "∃ IC : (_) -> Bool, ∃ CIC : (_) -> Bool, IC == Interior(alpha, Closure(alpha, s)) && CIC == Closure(alpha, IC)",
          "ICdefs",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "SUBSET(IC, topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("Ctop"),
              @readable.Label("H1"),
              @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(CIC, topspace(alpha)) && SUBSET(IC, CIC) && (∀ u : (_) -> Bool, SUBSET(u, CIC) && open_in(alpha, u) → SUBSET(u, IC))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ICdefs"),
              @readable.Label("Ctop"),
              @readable.Prev,
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
              @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
              @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
              @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
              @readable.Label("H1"),
              @readable.Thm("ClosureClosure", () => thm_store.get("ClosureClosure")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
              @readable.Thm("OpenSubsetInterior", () => thm_store.get("OpenSubsetInterior")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("ICdefs"),
            @readable.Prev,
            @readable.Label("Ctop"),
            @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
            @readable.Thm("InteriorUnique", () => thm_store.get("InteriorUnique")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosureInteriorIdemp
fn step_394() -> Unit raise {
  thm_store.set("ClosureInteriorIdemp", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Closure(alpha, Interior(alpha, Closure(alpha, Interior(alpha, s)))) == Closure(alpha, Interior(alpha, s))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.consider(
          "t",
          "∃ t : (_) -> Bool, t == DIFF(topspace(alpha), s)",
          "tDef",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "SUBSET(t, topspace(alpha)) && s == DIFF(topspace(alpha), t)",
          "tProps",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Thm("DIFF_REFL", () => thm_store.get("DIFF_REFL")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(Interior(alpha, Closure(alpha, t)), topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
              @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("tProps"),
            @readable.Prev,
            @readable.Rule(
              @equal.gsym,
              @readable.Thm(
                "InteriorClosureComplement",
                () => thm_store.get("InteriorClosureComplement"),
              ),
            ),
            @readable.Thm("InteriorClosureIdemp", () => thm_store.get("InteriorClosureIdemp")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorClosureDiffSpaceEmpty
fn step_397() -> Unit raise {
  thm_store.set("InteriorClosureDiffSpaceEmpty", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Interior(alpha, DIFF(Closure(alpha, s), s)) == {}",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.have(
          "SUBSET(DIFF(Closure(alpha, s), s), topspace(alpha))",
          "Cs_sTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.assuming(
          "!(Interior(alpha, DIFF(Closure(alpha, s), s)) == {})",
          "Contradiction",
          @readable.by(@readable.fol, []),
        ),
        @readable.consider(
          "x",
          "∃ x : _, IN(x, Interior(alpha, DIFF(Closure(alpha, s), s)))",
          "xExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
            ],
          ),
        ),
        @readable.consider(
          "t",
          "∃ t : (_) -> Bool, open_in(alpha, t) && IN(x, t) && SUBSET(t, DIFF(UNION(s, LimitPointOf(alpha, s)), s))",
          "tProps",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("Cs_sTop"),
              @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
              @readable.Thm("Closure_DEF", () => thm_store.get("Closure_DEF")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(t, LimitPointOf(alpha, s)) && INTER(s, DIFF(t, {x})) == {}",
          "tSubLIMs",
          @readable.by(@readable.set, [@readable.Prev]),
        ),
        @readable.have(
          "IN(x, LimitPointOf(alpha, s)) && NOTIN(x, s)",
          "xLims",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("tProps"),
              @readable.Prev,
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("xLims"),
            @readable.Thm("IN_LimitPointOf", () => thm_store.get("IN_LimitPointOf")),
            @readable.Label("tProps"),
            @readable.Label("tSubLIMs"),
            @readable.Thm("NotLimitPointOf", () => thm_store.get("NotLimitPointOf")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// NowhereDenseUnion
fn step_398() -> Unit raise {
  thm_store.set("NowhereDenseUnion", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → (Interior(alpha, Closure(alpha, UNION(s, t))) == {}) == (Interior(alpha, Closure(alpha, s)) == {} && Interior(alpha, Closure(alpha, t)) == {})",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Prev,
            @readable.Thm("ClosureUnion", () => thm_store.get("ClosureUnion")),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
            @readable.Thm("InteriorUnionEqEmpty", () => thm_store.get("InteriorUnionEqEmpty")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// NowhereDense
fn step_400() -> Unit raise {
  thm_store.set("NowhereDense", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → (Interior(alpha, Closure(alpha, s)) == {}) == (∀ t : (_) -> Bool, open_in(alpha, t) && !(t == {}) → (∃ u : (_) -> Bool, open_in(alpha, u) && !(u == {}) && SUBSET(u, t) && INTER(u, s) == {}))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, H1"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.Thm("InteriorEqEmptyAlt", () => thm_store.get("InteriorEqEmptyAlt")),
          ],
        ),
        @readable.eq_tac(
          "Left",
          @readable.steps(
            [
              @readable.intro_tac("H2, forall [t], tOpen tNonempty"),
              @readable.exists("DIFF(t, Closure(alpha, s))"),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("tOpen"),
                  @readable.Label("H1"),
                  @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
                  @readable.Thm("OPEN_IN_DIFF", () => thm_store.get("OPEN_IN_DIFF")),
                  @readable.Label("tOpen"),
                  @readable.Label("tNonempty"),
                  @readable.Label("H2"),
                  @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
                  @readable.Label("H1"),
                  @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
                  @readable.TermRule(
                    @sets.set_rule,
                    "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ A : (_) -> Bool, SUBSET(s, t) → INTER(DIFF(A, t), s) == {}",
                  ),
                ],
              ),
            ],
          ),
        ),
        @readable.intro_tac("H2, forall [t], tOpen tNonempty"),
        @readable.consider(
          "u",
          "∃ u : (_) -> Bool, open_in(alpha, u) && !(u == {}) && SUBSET(u, t) && INTER(u, s) == {}",
          "uExists",
          @readable.by(
            @readable.simplify,
            [
              @readable.Label("tOpen"),
              @readable.Label("tNonempty"),
              @readable.Label("H2"),
            ],
          ),
        ),
        @readable.by_thm(
          th => @tactics.mp_tac(th),
          @readable.TermsRule(
            tms => th => @bool.ispecl(tms, th),
            ["alpha", "u", "s"],
            @readable.Thm("OpenInterClosureEqEmpty", () => thm_store.get("OpenInterClosureEqEmpty")),
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("uExists"),
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            @readable.Label("H1"),
          ],
        ),
        @readable.by(@readable.set, [@readable.Label("uExists")]),
      ],
    ),
  ))
}

///|
/// InteriorClosureInterOpen
fn step_403() -> Unit raise {
  thm_store.set("InteriorClosureInterOpen", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, open_in(alpha, s) && open_in(alpha, t) → Interior(alpha, Closure(alpha, INTER(s, t))) == INTER(Interior(alpha, Closure(alpha, s)), Interior(alpha, Closure(alpha, t)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, sOpen tOpen"),
        @readable.have(
          "SUBSET(s, topspace(alpha))",
          "sTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sOpen"),
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(t, topspace(alpha))",
          "tTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("tOpen"),
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.TermRule(
              @sets.set_rule,
              "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, (u == INTER(s, t)) == (SUBSET(INTER(s, t), u) && SUBSET(u, s) && SUBSET(u, t))",
            ),
          ],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("sTop"),
            @readable.Label("tTop"),
            @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
            @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.Thm("SubsetInterior", () => thm_store.get("SubsetInterior")),
          ],
        ),
        @readable.have(
          "SUBSET(INTER(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Label("sTop"),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(Closure(alpha, s), topspace(alpha)) && SUBSET(Closure(alpha, t), topspace(alpha))",
          "CsCtTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Label("tTop"),
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(INTER(Closure(alpha, s), Closure(alpha, t)), topspace(alpha))",
          "CsIntCtTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(UNION(DIFF(Closure(alpha, s), s), DIFF(Closure(alpha, t), t)), topspace(alpha))",
          "Cs_sUNIONCt_tTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CsCtTop"),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("CsCtTop"),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
            ),
          ],
        ),
        @readable.have(
          "SUBSET(Interior(alpha, INTER(Closure(alpha, s), Closure(alpha, t))), Closure(alpha, INTER(s, t)))",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("CsIntCtTop"),
                  @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
                  @readable.TermsRule(
                    tms => th => @bool.ispecl(tms, th),
                    ["topspace(alpha)"],
                    @readable.Thm("COMPLEMENT_DISJOINT", () => thm_store.get("COMPLEMENT_DISJOINT")),
                  ),
                  @readable.Label("stTop"),
                  @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
                  @readable.Rule(
                    @equal.gsym,
                    @readable.Thm("ClosureComplement", () => thm_store.get("ClosureComplement")),
                  ),
                  @readable.Rule(
                    @equal.gsym,
                    @readable.Thm("InteriorComplement", () => thm_store.get("InteriorComplement")),
                  ),
                  @readable.Label("CsIntCtTop"),
                  @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
                  @readable.Rule(
                    @equal.gsym,
                    @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
                  ),
                ],
              ),
              @readable.have(
                "closed_in(alpha, DIFF(Closure(alpha, s), s)) && closed_in(alpha, DIFF(Closure(alpha, t), t))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("sTop"),
                    @readable.Label("tTop"),
                    @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
                    @readable.Label("sOpen"),
                    @readable.Label("tOpen"),
                    @readable.Thm("CLOSED_IN_DIFF", () => thm_store.get("CLOSED_IN_DIFF")),
                  ],
                ),
              ),
              @readable.have(
                "Interior(alpha, UNION(DIFF(Closure(alpha, s), s), DIFF(Closure(alpha, t), t))) == {}",
                "IntEmpty",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Cs_sUNIONCt_tTop"),
                    @readable.Prev,
                    @readable.Label("sTop"),
                    @readable.Label("tTop"),
                    @readable.Thm(
                      "InteriorClosureDiffSpaceEmpty",
                      () => thm_store.get("InteriorClosureDiffSpaceEmpty"),
                    ),
                    @readable.Thm("InteriorUnionEqEmpty", () => thm_store.get("InteriorUnionEqEmpty")),
                  ],
                ),
              ),
              @readable.have(
                "SUBSET(INTER(Closure(alpha, s), INTER(Closure(alpha, t), DIFF(topspace(alpha), INTER(s, t)))), UNION(DIFF(Closure(alpha, s), s), DIFF(Closure(alpha, t), t)))",
                "",
                @readable.by(@readable.set, []),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("Cs_sUNIONCt_tTop"),
                  @readable.Prev,
                  @readable.Thm("SubsetInterior", () => thm_store.get("SubsetInterior")),
                  @readable.Label("IntEmpty"),
                  @readable.Thm("INTER_ACI", () => @sets.thm("INTER_ACI")),
                  @readable.Thm("SUBSET_EMPTY", () => @sets.thm("SUBSET_EMPTY")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("stTop"),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.Prev,
            @readable.Label("CsIntCtTop"),
            @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
            @readable.Thm("InteriorMaximal", () => thm_store.get("InteriorMaximal")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosureInteriorUnionClosed
fn step_406() -> Unit raise {
  thm_store.set("ClosureInteriorUnionClosed", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, closed_in(alpha, s) && closed_in(alpha, t) → Closure(alpha, Interior(alpha, UNION(s, t))) == UNION(Closure(alpha, Interior(alpha, s)), Closure(alpha, Interior(alpha, t)))",
    @readable.steps(
      [
        @readable.by(@readable.rewrite, [@readable.Thm("closed_in", () => thm_store.get("closed_in"))]),
        @readable.intro_tac("forall alpha s t, sClosed tClosed"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("sClosed"),
            @readable.Label("tClosed"),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
            @readable.TermsRule(
              tms => th => @bool.ispecl(tms, th),
              ["topspace(alpha)"],
              @readable.Thm(
                "COMPLEMENT_DUALITY_UNION",
                () => thm_store.get("COMPLEMENT_DUALITY_UNION"),
              ),
            ),
          ],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("sClosed"),
            @readable.Label("tClosed"),
            @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
            @readable.Thm(
              "ClosureInteriorComplement",
              () => thm_store.get("ClosureInteriorComplement"),
            ),
            @readable.Thm("DIFF_UNION", () => thm_store.get("DIFF_UNION")),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Thm("InteriorClosureInterOpen", () => thm_store.get("InteriorClosureInterOpen")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RegularOpenInter
fn step_410() -> Unit raise {
  thm_store.set("RegularOpenInter", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → Interior(alpha, Closure(alpha, s)) == s && Interior(alpha, Closure(alpha, t)) == t → Interior(alpha, Closure(alpha, INTER(s, t))) == INTER(s, t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
        @readable.Thm("InteriorClosureInterOpen", () => thm_store.get("InteriorClosureInterOpen")),
      ],
    ),
  ))
}

///|
/// RegularClosedUnion
fn step_411() -> Unit raise {
  thm_store.set("RegularClosedUnion", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → Closure(alpha, Interior(alpha, s)) == s && Closure(alpha, Interior(alpha, t)) == t → Closure(alpha, Interior(alpha, UNION(s, t))) == UNION(s, t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
        @readable.Thm("ClosureInteriorUnionClosed", () => thm_store.get("ClosureInteriorUnionClosed")),
        @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
      ],
    ),
  ))
}

///|
/// DiffClosureSubset
fn step_413() -> Unit raise {
  thm_store.set("DiffClosureSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) → SUBSET(DIFF(Closure(alpha, s), Closure(alpha, t)), Closure(alpha, DIFF(s, t)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, sTop tTop"),
        @readable.have(
          "SUBSET(DIFF(Closure(alpha, s), Closure(alpha, t)), Closure(alpha, DIFF(s, Closure(alpha, t))))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
              @readable.Label("tTop"),
              @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
              @readable.Label("tTop"),
              @readable.Thm("closed_in", () => thm_store.get("closed_in")),
              @readable.Thm("OpenInterClosureSubset", () => thm_store.get("OpenInterClosureSubset")),
              @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
              @readable.Thm("COMPLEMENT_INTER_DIFF", () => thm_store.get("COMPLEMENT_INTER_DIFF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("tTop"),
            @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
            @readable.Thm("SUBSET_DUALITY", () => thm_store.get("SUBSET_DUALITY")),
            @readable.Label("sTop"),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// Frontier_DEF
fn step_415() -> Unit raise {
  thm_store.set("Frontier_DEF", @readable.newdefinition("∀ alpha : Topology[_], ∀ s : (_) -> Bool, (Frontier : (Topology[_], (_) -> Bool, _) -> Bool)(alpha, s) == DIFF(Closure(alpha, s), Interior(alpha, s))"))
}

///|
/// Frontier_THM
fn step_416() -> Unit raise {
  thm_store.set("Frontier_THM", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Frontier(alpha, s) == DIFF(Closure(alpha, s), Interior(alpha, s))",
    @readable.by(@readable.fol, [@readable.Thm("Frontier_DEF", () => thm_store.get("Frontier_DEF"))]),
  ))
}

///|
/// FrontierTopspace
fn step_418() -> Unit raise {
  thm_store.set("FrontierTopspace", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(Frontier(alpha, s), topspace(alpha))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
      ],
    ),
  ))
}

///|
/// FrontierClosed
fn step_420() -> Unit raise {
  thm_store.set("FrontierClosed", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → closed_in(alpha, Frontier(alpha, s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
        @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
        @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
        @readable.Thm("CLOSED_IN_DIFF", () => thm_store.get("CLOSED_IN_DIFF")),
      ],
    ),
  ))
}

///|
/// FrontierClosures
fn step_421() -> Unit raise {
  thm_store.set("FrontierClosures", @readable.prove(
    "∀ s : (_) -> Bool, SUBSET(s, topspace((alpha : Topology[_]))) → Frontier(alpha, s) == INTER(Closure(alpha, s), Closure(alpha, DIFF(topspace(alpha), s)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.TermRule(
          @sets.set_rule,
          "∀ A : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, A) && SUBSET(t, A) → DIFF(s, DIFF(A, t)) == INTER(s, t)",
        ),
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
        @readable.Thm("InteriorClosure", () => thm_store.get("InteriorClosure")),
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
      ],
    ),
  ))
}

///|
/// FrontierStraddle
fn step_422() -> Unit raise {
  thm_store.set("FrontierStraddle", @readable.prove(
    "∀ alpha : Topology[_], ∀ a : _, ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → IN(a, Frontier(alpha, s)) == (IN(a, topspace(alpha)) && (∀ t : (_) -> Bool, open_in(alpha, t) && IN(a, t) → (∃ x : _, IN(x, s) && IN(x, t)) && (∃ x : _, !IN(x, s) && IN(x, t))))",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Thm("FrontierClosures", () => thm_store.get("FrontierClosures")),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Thm("IN_Closure", () => thm_store.get("IN_Closure")),
            @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FrontierSubsetClosed
fn step_424() -> Unit raise {
  thm_store.set("FrontierSubsetClosed", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, closed_in(alpha, s) → SUBSET(Frontier(alpha, s), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
        @readable.Thm("ClosureClosed", () => thm_store.get("ClosureClosed")),
        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
      ],
    ),
  ))
}

///|
/// FrontierEmpty
fn step_425() -> Unit raise {
  thm_store.set("FrontierEmpty", @readable.prove(
    "∀ alpha : Topology[_], Frontier(alpha, {}) == {}",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
        @readable.Thm("EMPTY_SUBSET", () => @sets.thm("EMPTY_SUBSET")),
        @readable.Thm("ClosureEmpty", () => thm_store.get("ClosureEmpty")),
        @readable.Thm("EMPTY_DIFF", () => @sets.thm("EMPTY_DIFF")),
      ],
    ),
  ))
}

///|
/// FrontierUniv
fn step_427() -> Unit raise {
  thm_store.set("FrontierUniv", @readable.prove(
    "∀ alpha : Topology[_], Frontier(alpha, topspace(alpha)) == {}",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("Frontier_DEF", () => thm_store.get("Frontier_DEF")),
        @readable.Thm("ClosureUniv", () => thm_store.get("ClosureUniv")),
        @readable.Thm("InteriorUniv", () => thm_store.get("InteriorUniv")),
        @readable.Thm("DIFF_EQ_EMPTY", () => @sets.thm("DIFF_EQ_EMPTY")),
      ],
    ),
  ))
}

///|
/// FrontierSubsetEq
fn step_430() -> Unit raise {
  thm_store.set("FrontierSubsetEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(Frontier(alpha, s), s) == closed_in(alpha, s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, sTop"),
        @readable.eq_tac(
          "Right",
          @readable.by(
            @readable.fol,
            [@readable.Thm("FrontierSubsetClosed", () => thm_store.get("FrontierSubsetClosed"))],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [@readable.Label("sTop"), @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM"))],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("sTop"),
            @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
            @readable.TermRule(
              @sets.set_rule,
              "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(DIFF(s, t), u) && SUBSET(t, u) → SUBSET(s, u)",
            ),
            @readable.Thm("ClosureSubsetEq", () => thm_store.get("ClosureSubsetEq")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FrontierComplement
fn step_433() -> Unit raise {
  thm_store.set("FrontierComplement#v1", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Frontier(alpha, DIFF(topspace(alpha), s)) == Frontier(alpha, s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, sTop"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("sTop"),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
            @readable.Thm("ClosureComplement", () => thm_store.get("ClosureComplement")),
            @readable.Thm("InteriorComplement", () => thm_store.get("InteriorComplement")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("sTop"),
            @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.TermRule(
              @sets.set_rule,
              "∀ Top : (_) -> Bool, ∀ Int : (_) -> Bool, ∀ Clo : (_) -> Bool, SUBSET(Int, Top) && SUBSET(Clo, Top) → DIFF(DIFF(Top, Int), DIFF(Top, Clo)) == DIFF(Clo, Int)",
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FrontierComplement
fn step_434() -> Unit raise {
  thm_store.set("FrontierComplement", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Frontier(alpha, DIFF(topspace(alpha), s)) == Frontier(alpha, s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, sTop"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("sTop"),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
            @readable.Thm("ClosureComplement", () => thm_store.get("ClosureComplement")),
            @readable.Thm("InteriorComplement", () => thm_store.get("InteriorComplement")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("sTop"),
            @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.TermRule(
              @sets.set_rule,
              "∀ Top : (_) -> Bool, ∀ Int : (_) -> Bool, ∀ Clo : (_) -> Bool, SUBSET(Int, Top) && SUBSET(Clo, Top) → DIFF(DIFF(Top, Int), DIFF(Top, Clo)) == DIFF(Clo, Int)",
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FrontierDisjointEq
fn step_435() -> Unit raise {
  thm_store.set("FrontierDisjointEq", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → (INTER(Frontier(alpha, s), s) == {}) == open_in(alpha, s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, sTop"),
        @readable.have(
          "SUBSET(DIFF(topspace(alpha), s), topspace(alpha))",
          "COMPsTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("sTop"),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("FrontierComplement", () => thm_store.get("FrontierComplement")),
            ),
            @readable.Thm("OPEN_IN_CLOSED_IN", () => thm_store.get("OPEN_IN_CLOSED_IN")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("COMPsTop"),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("FrontierSubsetEq", () => thm_store.get("FrontierSubsetEq")),
            ),
            @readable.Thm("FrontierTopspace", () => thm_store.get("FrontierTopspace")),
            @readable.Thm("SUBSET_COMPLEMENT", () => thm_store.get("SUBSET_COMPLEMENT")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FrontierInterSubset
fn step_439() -> Unit raise {
  thm_store.set("FrontierInterSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → SUBSET(Frontier(alpha, INTER(s, t)), UNION(Frontier(alpha, s), Frontier(alpha, t)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) && SUBSET(INTER(s, t), topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Prev,
            @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
            @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
            @readable.Thm("DIFF_INTER", () => thm_store.get("DIFF_INTER")),
            @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
            @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
            @readable.Thm("DIFF_SUBSET", () => thm_store.get("DIFF_SUBSET")),
            @readable.Thm("UNION_TENSOR", () => thm_store.get("UNION_TENSOR")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FrontierUnionSubset
fn step_442() -> Unit raise {
  thm_store.set("FrontierUnionSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → SUBSET(Frontier(alpha, UNION(s, t)), UNION(Frontier(alpha, s), Frontier(alpha, t)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Prev,
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("FrontierComplement", () => thm_store.get("FrontierComplement")),
            ),
            @readable.Thm("DIFF_UNION", () => thm_store.get("DIFF_UNION")),
          ],
        ),
        @readable.have(
          "SUBSET(UNION(DIFF(topspace(alpha), s), DIFF(topspace(alpha), t)), topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("FrontierInterSubset", () => thm_store.get("FrontierInterSubset")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FrontierInteriors
fn step_444() -> Unit raise {
  thm_store.set("FrontierInteriors", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Frontier(alpha, s) == DIFF(DIFF(topspace(alpha), Interior(alpha, s)), Interior(alpha, DIFF(topspace(alpha), s)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
        @readable.Thm("ClosureInterior", () => thm_store.get("ClosureInterior")),
        @readable.Thm("DOUBLE_DIFF_UNION", () => thm_store.get("DOUBLE_DIFF_UNION")),
        @readable.Thm("UNION_COMM", () => @sets.thm("UNION_COMM")),
      ],
    ),
  ))
}

///|
/// FrontierFrontierSubset
fn step_446() -> Unit raise {
  thm_store.set("FrontierFrontierSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(Frontier(alpha, Frontier(alpha, s)), Frontier(alpha, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("FrontierTopspace", () => thm_store.get("FrontierTopspace")),
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
        @readable.Thm("FrontierClosed", () => thm_store.get("FrontierClosed")),
        @readable.Thm("ClosureClosed", () => thm_store.get("ClosureClosed")),
        @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
      ],
    ),
  ))
}

///|
/// InteriorFrontier
fn step_448() -> Unit raise {
  thm_store.set("InteriorFrontier", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Interior(alpha, Frontier(alpha, s)) == DIFF(Interior(alpha, Closure(alpha, s)), Closure(alpha, Interior(alpha, s)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, sTop"),
        @readable.have(
          "Frontier(alpha, s) == INTER(Closure(alpha, s), DIFF(topspace(alpha), Interior(alpha, s)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
              @readable.Thm("COMPLEMENT_INTER_DIFF", () => thm_store.get("COMPLEMENT_INTER_DIFF")),
            ],
          ),
        ),
        @readable.have(
          "Interior(alpha, Frontier(alpha, s)) == INTER(Interior(alpha, Closure(alpha, s)), DIFF(topspace(alpha), Closure(alpha, Interior(alpha, s))))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("sTop"),
              @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
              @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
              @readable.Thm("InteriorComplement", () => thm_store.get("InteriorComplement")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("sTop"),
            @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
            @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
            @readable.Thm("COMPLEMENT_INTER_DIFF", () => thm_store.get("COMPLEMENT_INTER_DIFF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorFrontierEmpty
fn step_449() -> Unit raise {
  thm_store.set("InteriorFrontierEmpty", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, open_in(alpha, s) || closed_in(alpha, s) → Interior(alpha, Frontier(alpha, s)) == {}",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("InteriorFrontier", () => thm_store.get("InteriorFrontier")),
        @readable.TermRule(@sets.set_rule, "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, (DIFF(s, t) == {}) == SUBSET(s, t)"),
        @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("InteriorOpen", () => thm_store.get("InteriorOpen")),
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
        @readable.Thm("ClosureClosed", () => thm_store.get("ClosureClosed")),
        @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
        @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
      ],
    ),
  ))
}

///|
/// FrontierFrontier
fn step_451() -> Unit raise {
  thm_store.set("FrontierFrontier", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, open_in(alpha, s) || closed_in(alpha, s) → Frontier(alpha, Frontier(alpha, s)) == Frontier(alpha, s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, openORclosed"),
        @readable.have(
          "SUBSET(s, topspace(alpha))",
          "sTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("openORclosed"),
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
              @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            ],
          ),
        ),
        @readable.have(
          "Frontier(alpha, Frontier(alpha, s)) == Closure(alpha, Frontier(alpha, s))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Thm("FrontierTopspace", () => thm_store.get("FrontierTopspace")),
              @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
              @readable.Label("openORclosed"),
              @readable.Thm("InteriorFrontierEmpty", () => thm_store.get("InteriorFrontierEmpty")),
              @readable.Thm("DIFF_EMPTY", () => @sets.thm("DIFF_EMPTY")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("sTop"),
            @readable.Thm("FrontierClosed", () => thm_store.get("FrontierClosed")),
            @readable.Thm("ClosureClosed", () => thm_store.get("ClosureClosed")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// UnionFrontierPart1
fn step_453() -> Unit raise {
  thm_store.set("UnionFrontierPart1", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → SUBSET(INTER(Frontier(alpha, s), Interior(alpha, t)), Frontier(alpha, INTER(s, t)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) && SUBSET(INTER(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
          ],
        ),
        @readable.intro_tac("forall [a], aFs aIt"),
        @readable.consider(
          "O",
          "∃ O : (_) -> Bool, open_in(alpha, O) && IN(a, O) && SUBSET(O, t)",
          "aOs",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("aIt"),
              @readable.Label("stTop"),
              @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
            ],
          ),
        ),
        @readable.have(
          "IN(a, topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stTop"),
              @readable.Label("aFs"),
              @readable.Thm("FrontierTopspace", () => thm_store.get("FrontierTopspace")),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("stTop"),
            @readable.Thm("FrontierStraddle", () => thm_store.get("FrontierStraddle")),
            @readable.Prev,
          ],
        ),
        @readable.intro_tac("forall [P], Popen aP"),
        @readable.have(
          "IN(a, INTER(O, P)) && open_in(alpha, INTER(O, P))",
          "aOPopen",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("aOs"),
              @readable.Label("aP"),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Label("Popen"),
              @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
            ],
          ),
        ),
        @readable.consider(
          "x y",
          "∃ x : _, ∃ y : _, IN(x, s) && IN(x, INTER(O, P)) && !IN(y, s) && IN(y, INTER(O, P))",
          "xExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("aOs"),
              @readable.Label("Popen"),
              @readable.Thm("OPEN_IN_INTER", () => thm_store.get("OPEN_IN_INTER")),
              @readable.Label("aOPopen"),
              @readable.Label("stTop"),
              @readable.Label("aFs"),
              @readable.Thm("FrontierStraddle", () => thm_store.get("FrontierStraddle")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("xExists"),
            @readable.Label("aOs"),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// UnionFrontierPart2
fn step_455() -> Unit raise {
  thm_store.set("UnionFrontierPart2", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → SUBSET(DIFF(Frontier(alpha, s), Frontier(alpha, t)), UNION(Frontier(alpha, INTER(s, t)), Frontier(alpha, UNION(s, t))))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, stTop"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stTop"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.have(
          "DIFF(Frontier(alpha, s), Frontier(alpha, t)) == UNION(INTER(Frontier(alpha, s), Interior(alpha, t)), INTER(Frontier(alpha, DIFF(topspace(alpha), s)), Interior(alpha, DIFF(topspace(alpha), t))))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("FrontierTopspace", () => thm_store.get("FrontierTopspace")),
              @readable.Thm("FrontierInteriors", () => thm_store.get("FrontierInteriors")),
              @readable.Thm("FrontierComplement", () => thm_store.get("FrontierComplement")),
              @readable.TermRule(
                @sets.set_rule,
                "∀ A : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, SUBSET(s, A) → DIFF(s, DIFF(DIFF(A, t), u)) == UNION(INTER(s, t), INTER(s, u))",
              ),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(DIFF(Frontier(alpha, s), Frontier(alpha, t)), UNION(Frontier(alpha, INTER(s, t)), Frontier(alpha, DIFF(topspace(alpha), UNION(s, t)))))",
          "",
          @readable.by(
            @readable.simplify,
            [
              @readable.Prev,
              @readable.Label("stTop"),
              @readable.Thm("UnionFrontierPart1", () => thm_store.get("UnionFrontierPart1")),
              @readable.Thm("UNION_TENSOR", () => thm_store.get("UNION_TENSOR")),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
              @readable.Thm("DIFF_UNION", () => thm_store.get("DIFF_UNION")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("stTop"),
            @readable.Thm("FrontierComplement", () => thm_store.get("FrontierComplement")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// UnionFrontierPart3
fn step_458() -> Unit raise {
  thm_store.set("UnionFrontierPart3", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ a : _, SUBSET(UNION(s, t), topspace(alpha)) → IN(a, Frontier(alpha, s)) && NOTIN(a, Frontier(alpha, t)) → IN(a, Frontier(alpha, INTER(s, t))) || IN(a, Frontier(alpha, UNION(s, t)))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t a, H1"),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            ),
            @readable.Rule(@equal.gsym, @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF"))),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("IN_UNION", () => @sets.thm("IN_UNION")),
            ),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Thm("UnionFrontierPart2", () => thm_store.get("UnionFrontierPart2")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// UnionFrontier
fn step_460() -> Unit raise {
  thm_store.set("UnionFrontier", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → UNION(Frontier(alpha, s), Frontier(alpha, t)) == UNION(Frontier(alpha, UNION(s, t)), UNION(Frontier(alpha, INTER(s, t)), INTER(Frontier(alpha, s), Frontier(alpha, t))))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("SUBSET_ANTISYM_EQ", () => @sets.thm("SUBSET_ANTISYM_EQ")),
            ),
          ],
        ),
        @readable.conj_tac(
          "Right",
          @readable.by(
            @readable.fol,
            [
              @readable.TermRule(
                @sets.set_rule,
                "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(INTER(s, t), UNION(s, t))",
              ),
              @readable.Label("stTop"),
              @readable.Thm("FrontierUnionSubset", () => thm_store.get("FrontierUnionSubset")),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
              @readable.Thm("FrontierInterSubset", () => thm_store.get("FrontierInterSubset")),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            @readable.Thm("IN_UNION", () => @sets.thm("IN_UNION")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Thm("UnionFrontierPart3", () => thm_store.get("UnionFrontierPart3")),
            @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
            @readable.Thm("UNION_COMM", () => @sets.thm("UNION_COMM")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConnectedInterFrontier
fn step_463() -> Unit raise {
  thm_store.set("ConnectedInterFrontier", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → Connected(subtopology(alpha, s)) && !(INTER(s, t) == {}) && !(DIFF(s, t) == {}) → !(INTER(s, Frontier(alpha, t)) == {})",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @simp.once_rewrite_tac,
          [
            @readable.TermRule(
              @class.taut,
              "∀ a : Bool, ∀ b : Bool, ∀ c : Bool, ∀ d : Bool, (a && b && c → !d) == (b && c && d → !a)",
            ),
          ],
        ),
        @readable.intro_tac("sINTERtNonempty sDIFFtNonempty sInterFtEmpty"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("stTop"),
            @readable.Thm("ConnectedOpenIn", () => thm_store.get("ConnectedOpenIn")),
          ],
        ),
        @readable.exists("INTER(s, Interior(alpha, t))"),
        @readable.exists("INTER(s, Interior(alpha, DIFF(topspace(alpha), t)))"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("stTop"),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
            @readable.Thm("OpenInOpenInter", () => thm_store.get("OpenInOpenInter")),
          ],
        ),
        @readable.have(
          "SUBSET(Interior(alpha, t), t) && SUBSET(Interior(alpha, DIFF(topspace(alpha), t)), DIFF(topspace(alpha), t))",
          "IntSubs",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stTop"),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(s, UNION(Interior(alpha, t), Interior(alpha, DIFF(topspace(alpha), t))))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stTop"),
              @readable.Label("sInterFtEmpty"),
              @readable.Thm("FrontierInteriors", () => thm_store.get("FrontierInteriors")),
              @readable.Thm("DOUBLE_DIFF_UNION", () => thm_store.get("DOUBLE_DIFF_UNION")),
              @readable.Thm("COMPLEMENT_DISJOINT", () => thm_store.get("COMPLEMENT_DISJOINT")),
            ],
          ),
        ),
        @readable.by(
          @readable.set,
          [
            @readable.Label("sDIFFtNonempty"),
            @readable.Label("sINTERtNonempty"),
            @readable.Label("IntSubs"),
            @readable.Prev,
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorClosedEqEmptyAsFrontier
fn step_465() -> Unit raise {
  thm_store.set("InteriorClosedEqEmptyAsFrontier", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → (closed_in(alpha, s) && Interior(alpha, s) == {}) == (∃ t : (_) -> Bool, open_in(alpha, t) && s == Frontier(alpha, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, sTop"),
        @readable.eq_tac(
          "Right",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("OPEN_IN_SUBSET", () => thm_store.get("OPEN_IN_SUBSET")),
              @readable.Thm("FrontierClosed", () => thm_store.get("FrontierClosed")),
              @readable.Thm("InteriorFrontierEmpty", () => thm_store.get("InteriorFrontierEmpty")),
            ],
          ),
        ),
        @readable.intro_tac("sClosed sEmptyInt"),
        @readable.exists("DIFF(topspace(alpha), s)"),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("sClosed"),
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            @readable.Label("sTop"),
            @readable.Thm("FrontierComplement", () => thm_store.get("FrontierComplement")),
            @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
            @readable.Label("sEmptyInt"),
            @readable.Thm("DIFF_EMPTY", () => @sets.thm("DIFF_EMPTY")),
            @readable.Thm("ClosureClosed", () => thm_store.get("ClosureClosed")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ClosureUnionFrontier
fn step_466() -> Unit raise {
  thm_store.set("ClosureUnionFrontier", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → Closure(alpha, s) == UNION(s, Frontier(alpha, s))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, sTop"),
        @readable.by(
          @readable.simplify,
          [@readable.Label("sTop"), @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM"))],
        ),
        @readable.have(
          "SUBSET(s, Closure(alpha, s)) && SUBSET(Interior(alpha, s), s)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
              @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
            ],
          ),
        ),
        @readable.by(@readable.set, [@readable.Prev]),
      ],
    ),
  ))
}

///|
/// FrontierInteriorSubset
fn step_467() -> Unit raise {
  thm_store.set("FrontierInteriorSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(Frontier(alpha, Interior(alpha, s)), Frontier(alpha, s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("InteriorTopspace", () => thm_store.get("InteriorTopspace")),
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
        @readable.Thm("InteriorInterior", () => thm_store.get("InteriorInterior")),
        @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
        @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
        @readable.Thm("DIFF_SUBSET", () => thm_store.get("DIFF_SUBSET")),
      ],
    ),
  ))
}

///|
/// FrontierClosureSubset
fn step_469() -> Unit raise {
  thm_store.set("FrontierClosureSubset", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → SUBSET(Frontier(alpha, Closure(alpha, s)), Frontier(alpha, s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
        @readable.Thm("ClosureClosure", () => thm_store.get("ClosureClosure")),
        @readable.Thm("ClosureTopspace", () => thm_store.get("ClosureTopspace")),
        @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
        @readable.Thm("SubsetInterior", () => thm_store.get("SubsetInterior")),
        @readable.Thm("SUBSET_DUALITY", () => thm_store.get("SUBSET_DUALITY")),
      ],
    ),
  ))
}

///|
/// SetDiffFrontier
fn step_470() -> Unit raise {
  thm_store.set("SetDiffFrontier", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, SUBSET(s, topspace(alpha)) → DIFF(s, Frontier(alpha, s)) == Interior(alpha, s)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s, sTop"),
        @readable.by(
          @readable.simplify,
          [@readable.Label("sTop"), @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM"))],
        ),
        @readable.have(
          "SUBSET(s, Closure(alpha, s)) && SUBSET(Interior(alpha, s), s)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sTop"),
              @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
              @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
            ],
          ),
        ),
        @readable.by(@readable.set, [@readable.Prev]),
      ],
    ),
  ))
}

///|
/// FrontierInterSubsetInter
fn step_471() -> Unit raise {
  thm_store.set("FrontierInterSubsetInter", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → SUBSET(Frontier(alpha, INTER(s, t)), UNION(INTER(Closure(alpha, s), Frontier(alpha, t)), INTER(Frontier(alpha, s), Closure(alpha, t))))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) && SUBSET(INTER(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Label("stTop"),
            @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
            @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
          ],
        ),
        @readable.have(
          "SUBSET(Closure(alpha, INTER(s, t)), INTER(Closure(alpha, s), Closure(alpha, t)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stTop"),
              @readable.Thm("ClosureInterSubset", () => thm_store.get("ClosureInterSubset")),
            ],
          ),
        ),
        @readable.by(@readable.set, [@readable.Prev]),
      ],
    ),
  ))
}

///|
/// FrontierUnionPart1
fn step_473() -> Unit raise {
  thm_store.set("FrontierUnionPart1", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → INTER(Closure(alpha, s), Closure(alpha, t)) == {} → INTER(Frontier(alpha, s), Interior(alpha, UNION(s, t))) == {}",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1, CsCtDisjoint"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) && SUBSET(INTER(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(INTER(Frontier(alpha, s), Interior(alpha, UNION(s, t))), topspace(alpha))",
          "FIstTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stTop"),
              @readable.Thm("FrontierTopspace", () => thm_store.get("FrontierTopspace")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.have(
          "INTER(Frontier(alpha, s), INTER(Interior(alpha, UNION(s, t)), DIFF(topspace(alpha), Closure(alpha, t)))) == {}",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("stTop"),
                  @readable.Rule(
                    @equal.gsym,
                    @readable.Thm("InteriorComplement", () => thm_store.get("InteriorComplement")),
                  ),
                  @readable.Label("H1"),
                  @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
                  @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
                  @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
                ],
              ),
              @readable.have(
                "SUBSET(INTER(Interior(alpha, UNION(s, t)), Interior(alpha, DIFF(topspace(alpha), t))), Interior(alpha, s))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.TermRule(
                      @sets.set_rule,
                      "∀ A : (_) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(s, A) → INTER(UNION(s, t), DIFF(A, t)) == DIFF(s, t)",
                    ),
                    @readable.Label("H1"),
                    @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
                    @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
                    @readable.Label("stTop"),
                    @readable.Thm("SubsetInterior", () => thm_store.get("SubsetInterior")),
                  ],
                ),
              ),
              @readable.by(@readable.set, [@readable.Prev]),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(INTER(Frontier(alpha, s), Interior(alpha, UNION(s, t))), Closure(alpha, t))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("CsCtDisjoint"),
              @readable.Prev,
              @readable.Label("FIstTop"),
              @readable.Thm("COMPLEMENT_DISJOINT", () => thm_store.get("COMPLEMENT_DISJOINT")),
              @readable.Thm("INTER_ACI", () => @sets.thm("INTER_ACI")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.TermRule(
              @sets.set_rule,
              "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ F : (_) -> Bool, ∀ I : (_) -> Bool, INTER(s, t) == {} && SUBSET(F, s) && SUBSET(INTER(F, I), t) → INTER(F, I) == {}",
            ),
            @readable.Label("CsCtDisjoint"),
            @readable.Label("stTop"),
            @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
            @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
            @readable.Prev,
          ],
        ),
      ],
    ),
  ))
}

///|
/// FrontierUnion
fn step_474() -> Unit raise {
  thm_store.set("FrontierUnion", @readable.prove(
    "∀ alpha : Topology[_], ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, SUBSET(UNION(s, t), topspace(alpha)) → INTER(Closure(alpha, s), Closure(alpha, t)) == {} → Frontier(alpha, UNION(s, t)) == UNION(Frontier(alpha, s), Frontier(alpha, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha s t, H1, CsCtDisjoint"),
        @readable.have(
          "SUBSET(s, topspace(alpha)) && SUBSET(t, topspace(alpha)) && SUBSET(INTER(s, t), topspace(alpha))",
          "stTop",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Thm("FrontierUnionSubset", () => thm_store.get("FrontierUnionSubset")),
            @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
          ],
        ),
        @readable.have(
          "INTER(Frontier(alpha, s), Interior(alpha, UNION(s, t))) == {} && INTER(Frontier(alpha, t), Interior(alpha, UNION(s, t))) == {}",
          "usePart1",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("CsCtDisjoint"),
              @readable.Thm("FrontierUnionPart1", () => thm_store.get("FrontierUnionPart1")),
              @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
              @readable.Thm("UNION_COMM", () => @sets.thm("UNION_COMM")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(Frontier(alpha, s), Closure(alpha, UNION(s, t))) && SUBSET(Frontier(alpha, t), Closure(alpha, UNION(s, t)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stTop"),
              @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Label("H1"),
              @readable.Thm("SUBSET_UNION", () => @sets.thm("SUBSET_UNION")),
              @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
              @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            ],
          ),
        ),
        @readable.by(@readable.set, [@readable.Label("usePart1"), @readable.Prev]),
      ],
    ),
  ))
}

///|
/// open_def
fn step_476() -> Unit raise {
  thm_store.set("open_def", @readable.newdefinition("(open : ((Cart[Real, _]) -> Bool) -> Bool)((s : (Cart[Real, _]) -> Bool)) == (∀ x : Cart[Real, _], IN(x, s) → (∃ e : Real, real_of_num(0) < e && (∀ x' : Cart[Real, _], distance((x', x)) < e → IN(x', s))))"))
}

///|
/// closed
fn step_477() -> Unit raise {
  thm_store.set("closed", @readable.newdefinition("(closed : ((Cart[Real, _]) -> Bool) -> Bool)((s : (Cart[Real, _]) -> Bool)) == open(DIFF(UNIV, s))"))
}

///|
/// euclidean
fn step_478() -> Unit raise {
  thm_store.set("euclidean", @pair.new_definition(@term_syntax.parse_term("(euclidean : Topology[Cart[Real, _]]) == mk_topology((UNIV, open))")))
}

///|
/// OPEN_EMPTY
fn step_479() -> Unit raise {
  thm_store.set("OPEN_EMPTY", @readable.prove(
    "(open : ((Cart[Real, _]) -> Bool) -> Bool)(({} : (Cart[Real, _]) -> Bool))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("open_def", () => thm_store.get("open_def")),
        @readable.Thm("NOT_IN_EMPTY", () => @sets.thm("NOT_IN_EMPTY")),
      ],
    ),
  ))
}

///|
/// OPEN_UNIV
fn step_481() -> Unit raise {
  thm_store.set("OPEN_UNIV", @readable.prove(
    "(open : ((Cart[Real, _]) -> Bool) -> Bool)((UNIV : (Cart[Real, _]) -> Bool))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("open_def", () => thm_store.get("open_def")),
        @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
        @readable.Thm("REAL_LT_01", () => @real.thm("REAL_LT_01")),
      ],
    ),
  ))
}

///|
/// OPEN_INTER
fn step_484() -> Unit raise {
  thm_store.set("OPEN_INTER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) && open(t) → open(INTER(s, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall s t, sOpen tOpen"),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("open_def", () => thm_store.get("open_def")),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
          ],
        ),
        @readable.intro_tac("forall x, xs xt"),
        @readable.consider(
          "d1",
          "∃ d1 : Real, real_of_num(0) < d1 && (∀ x' : Cart[Real, _], distance((x', x)) < d1 → IN(x', s))",
          "d1Exists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sOpen"),
              @readable.Label("xs"),
              @readable.Thm("open_def", () => thm_store.get("open_def")),
            ],
          ),
        ),
        @readable.consider(
          "d2",
          "∃ d2 : Real, real_of_num(0) < d2 && (∀ x' : Cart[Real, _], distance((x', x)) < d2 → IN(x', t))",
          "d2Exists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("tOpen"),
              @readable.Label("xt"),
              @readable.Thm("open_def", () => thm_store.get("open_def")),
            ],
          ),
        ),
        @readable.consider(
          "e",
          "∃ e : Real, real_of_num(0) < e && e < d1 && e < d2",
          "eExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("d1Exists"),
              @readable.Label("d2Exists"),
              @readable.Thm("REAL_DOWN2", () => @real.thm("REAL_DOWN2")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("d1Exists"),
            @readable.Label("d2Exists"),
            @readable.Thm("REAL_LT_TRANS", () => @realarith.thm("REAL_LT_TRANS")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_UNIONS
fn step_487() -> Unit raise {
  thm_store.set("OPEN_UNIONS", @readable.prove(
    "(∀ s : (Cart[Real, _]) -> Bool, IN(s, (f : ((Cart[Real, _]) -> Bool) -> Bool)) → open(s)) → open(UNIONS(f))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("open_def", () => thm_store.get("open_def")),
        @readable.Thm("IN_UNIONS", () => @sets.thm("IN_UNIONS")),
      ],
    ),
  ))
}

///|
/// IstopologyEuclidean
fn step_488() -> Unit raise {
  thm_store.set("IstopologyEuclidean", @readable.prove(
    "(istopology : (((Cart[Real, _]) -> Bool, ((Cart[Real, _]) -> Bool) -> Bool)) -> Bool)(((UNIV : (Cart[Real, _]) -> Bool), (open : ((Cart[Real, _]) -> Bool) -> Bool)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("istopology", () => thm_store.get("istopology")),
        @readable.Thm("IN", () => @sets.thm("IN")),
        @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
        @readable.Thm("OPEN_EMPTY", () => thm_store.get("OPEN_EMPTY")),
        @readable.Thm("OPEN_UNIV", () => thm_store.get("OPEN_UNIV")),
        @readable.Thm("OPEN_INTER", () => thm_store.get("OPEN_INTER")),
        @readable.Thm("OPEN_UNIONS", () => thm_store.get("OPEN_UNIONS")),
      ],
    ),
  ))
}

///|
/// OPEN_IN
fn step_493() -> Unit raise {
  thm_store.set("OPEN_IN", @readable.prove(
    "(open : ((Cart[Real, _]) -> Bool) -> Bool) == (open_in : (Topology[Cart[Real, _]], (Cart[Real, _]) -> Bool) -> Bool)((euclidean : Topology[Cart[Real, _]]))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("euclidean", () => thm_store.get("euclidean")),
        @readable.Thm("topology_tybij", () => thm_store.get("topology_tybij")),
        @readable.Thm("IstopologyEuclidean", () => thm_store.get("IstopologyEuclidean")),
        @readable.Thm("TopologyPAIR", () => thm_store.get("TopologyPAIR")),
        @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
      ],
    ),
  ))
}

///|
/// TOPSPACE_EUCLIDEAN
fn step_496() -> Unit raise {
  thm_store.set("TOPSPACE_EUCLIDEAN", @readable.prove(
    "(topspace : (Topology[Cart[Real, _]], Cart[Real, _]) -> Bool)((euclidean : Topology[Cart[Real, _]])) == (UNIV : (Cart[Real, _]) -> Bool)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("euclidean", () => thm_store.get("euclidean")),
        @readable.Thm("IstopologyEuclidean", () => thm_store.get("IstopologyEuclidean")),
        @readable.Thm("topology_tybij", () => thm_store.get("topology_tybij")),
        @readable.Thm("TopologyPAIR", () => thm_store.get("TopologyPAIR")),
        @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
      ],
    ),
  ))
}

///|
/// OPEN_EXISTS_IN
fn step_497() -> Unit raise {
  thm_store.set("OPEN_EXISTS_IN", @readable.prove(
    "∀ P : (_) -> Bool, ∀ Q : (_, Cart[Real, _]) -> Bool, (∀ a : _, P(a) → open({(x : Cart[Real, _]) | Q(a, x)})) → open({(x : Cart[Real, _]) | ∃ a : _, P(a) && Q(a, x)})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OPEN_IN_EXISTS_IN", () => thm_store.get("OPEN_IN_EXISTS_IN")),
      ],
    ),
  ))
}

///|
/// OPEN_EXISTS
fn step_502() -> Unit raise {
  thm_store.set("OPEN_EXISTS", @readable.prove(
    "∀ Q : (_, Cart[Real, _]) -> Bool, (∀ a : _, open({(x : Cart[Real, _]) | Q(a, x)})) → open({(x : Cart[Real, _]) | ∃ a : _, Q(a, x)})",
    @readable.steps(
      [
        @readable.intro_tac("forall Q"),
        @readable.have(
          "(∀ a : _, true → open({(x : Cart[Real, _]) | Q(a, x)})) → open({(x : Cart[Real, _]) | ∃ a : _, true && Q(a, x)})",
          "",
          @readable.by(
            @readable.simplify,
            [@readable.Thm("OPEN_EXISTS_IN", () => thm_store.get("OPEN_EXISTS_IN"))],
          ),
        ),
        @readable.by_thm(th => @tactics.mp_tac(th), @readable.Prev),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// TOPSPACE_EUCLIDEAN_SUBTOPOLOGY
fn step_504() -> Unit raise {
  thm_store.set("TOPSPACE_EUCLIDEAN_SUBTOPOLOGY", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, topspace(subtopology(euclidean, s)) == s",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_REFL
fn step_505() -> Unit raise {
  thm_store.set("OPEN_IN_REFL", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OpenInRefl", () => thm_store.get("OpenInRefl")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_REFL
fn step_506() -> Unit raise {
  thm_store.set("CLOSED_IN_REFL", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, s), s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("ClosedInRefl", () => thm_store.get("ClosedInRefl")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN
fn step_508() -> Unit raise {
  thm_store.set("CLOSED_IN", @readable.prove(
    "∀ s : _, (closed : ((Cart[Real, _]) -> Bool) -> Bool) == (closed_in : (Topology[Cart[Real, _]], (Cart[Real, _]) -> Bool) -> Bool)((euclidean : Topology[Cart[Real, _]]))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closed", () => thm_store.get("closed")),
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
        @readable.Thm("IN", () => @sets.thm("IN")),
      ],
    ),
  ))
}

///|
/// OPEN_UNION
fn step_510() -> Unit raise {
  thm_store.set("OPEN_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) && open(t) → open(UNION(s, t))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OPEN_IN_UNION", () => thm_store.get("OPEN_IN_UNION")),
      ],
    ),
  ))
}

///|
/// OPEN_SUBOPEN
fn step_511() -> Unit raise {
  thm_store.set("OPEN_SUBOPEN", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, open(s) == (∀ x : Cart[Real, _], IN(x, s) → (∃ t : (Cart[Real, _]) -> Bool, open(t) && IN(x, t) && SUBSET(t, s)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OPEN_IN_SUBOPEN", () => thm_store.get("OPEN_IN_SUBOPEN")),
      ],
    ),
  ))
}

///|
/// CLOSED_EMPTY
fn step_512() -> Unit raise {
  thm_store.set("CLOSED_EMPTY", @readable.prove(
    "(closed : ((Cart[Real, _]) -> Bool) -> Bool)(({} : (Cart[Real, _]) -> Bool))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("CLOSED_IN_EMPTY", () => thm_store.get("CLOSED_IN_EMPTY")),
      ],
    ),
  ))
}

///|
/// CLOSED_UNIV
fn step_514() -> Unit raise {
  thm_store.set("CLOSED_UNIV", @readable.prove(
    "(closed : ((Cart[Real, _]) -> Bool) -> Bool)((UNIV : (Cart[Real, _]) -> Bool))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN_TOPSPACE", () => thm_store.get("CLOSED_IN_TOPSPACE")),
      ],
    ),
  ))
}

///|
/// CLOSED_UNION
fn step_515() -> Unit raise {
  thm_store.set("CLOSED_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed(s) && closed(t) → closed(UNION(s, t))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("CLOSED_IN_UNION", () => thm_store.get("CLOSED_IN_UNION")),
      ],
    ),
  ))
}

///|
/// CLOSED_INTER
fn step_516() -> Unit raise {
  thm_store.set("CLOSED_INTER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed(s) && closed(t) → closed(INTER(s, t))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("CLOSED_IN_INTER", () => thm_store.get("CLOSED_IN_INTER")),
      ],
    ),
  ))
}

///|
/// CLOSED_INTERS
fn step_517() -> Unit raise {
  thm_store.set("CLOSED_INTERS", @readable.prove(
    "∀ f : ((Cart[Real, _]) -> Bool) -> Bool, (∀ s : (Cart[Real, _]) -> Bool, IN(s, f) → closed(s)) → closed(INTERS(f))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("CLOSED_IN_INTERS", () => thm_store.get("CLOSED_IN_INTERS")),
        @readable.Thm("INTERS_0", () => @sets.thm("INTERS_0")),
        @readable.Thm("CLOSED_UNIV", () => thm_store.get("CLOSED_UNIV")),
      ],
    ),
  ))
}

///|
/// CLOSED_FORALL_IN
fn step_519() -> Unit raise {
  thm_store.set("CLOSED_FORALL_IN", @readable.prove(
    "∀ P : (_) -> Bool, ∀ Q : (_, Cart[Real, _]) -> Bool, (∀ a : _, P(a) → closed({(x : Cart[Real, _]) | Q(a, x)})) → closed({(x : Cart[Real, _]) | ∀ a : _, P(a) → Q(a, x)})",
    @readable.steps_then(
      [@readable.intro_tac("forall P Q")],
      @readable.case_split(
        "Pnonempty | Pempty",
        @readable.by(@readable.fol, []),
        @list.List(["!(P == {})", "P == {}"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.by(
                  @readable.simplify,
                  [
                    @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
                    @readable.Label("Pnonempty"),
                    @readable.Thm("CLOSED_IN_FORALL_IN", () => thm_store.get("CLOSED_IN_FORALL_IN")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "{(x : Cart[Real, _]) | ∀ a : _, P(a) → Q(a, x)} == UNIV",
                  "",
                  @readable.by(@readable.set, [@readable.Label("Pempty")]),
                ),
                @readable.by(
                  @readable.simplify,
                  [@readable.Prev, @readable.Thm("CLOSED_UNIV", () => thm_store.get("CLOSED_UNIV"))],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// CLOSED_FORALL
fn step_521() -> Unit raise {
  thm_store.set("CLOSED_FORALL", @readable.prove(
    "∀ Q : (_, Cart[Real, _]) -> Bool, (∀ a : _, closed({(x : Cart[Real, _]) | Q(a, x)})) → closed({(x : Cart[Real, _]) | ∀ a : _, Q(a, x)})",
    @readable.steps(
      [
        @readable.intro_tac("forall Q"),
        @readable.have(
          "(∀ a : _, true → closed({(x : Cart[Real, _]) | Q(a, x)})) → closed({(x : Cart[Real, _]) | ∀ a : _, true → Q(a, x)})",
          "",
          @readable.by(
            @readable.simplify,
            [@readable.Thm("CLOSED_FORALL_IN", () => thm_store.get("CLOSED_FORALL_IN"))],
          ),
        ),
        @readable.by_thm(th => @tactics.mp_tac(th), @readable.Prev),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// OPEN_CLOSED
fn step_523() -> Unit raise {
  thm_store.set("OPEN_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, open(s) == closed(DIFF(UNIV, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("OPEN_IN_CLOSED_IN", () => thm_store.get("OPEN_IN_CLOSED_IN")),
      ],
    ),
  ))
}

///|
/// OPEN_DIFF
fn step_524() -> Unit raise {
  thm_store.set("OPEN_DIFF", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) && closed(t) → open(DIFF(s, t))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("OPEN_IN_DIFF", () => thm_store.get("OPEN_IN_DIFF")),
      ],
    ),
  ))
}

///|
/// CLOSED_DIFF
fn step_525() -> Unit raise {
  thm_store.set("CLOSED_DIFF", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed(s) && open(t) → closed(DIFF(s, t))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("CLOSED_IN_DIFF", () => thm_store.get("CLOSED_IN_DIFF")),
      ],
    ),
  ))
}

///|
/// OPEN_INTERS
fn step_526() -> Unit raise {
  thm_store.set("OPEN_INTERS", @readable.prove(
    "∀ s : ((Cart[Real, _]) -> Bool) -> Bool, FINITE(s) && (∀ t : (Cart[Real, _]) -> Bool, IN(t, s) → open(t)) → open(INTERS(s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OPEN_IN_INTERS", () => thm_store.get("OPEN_IN_INTERS")),
        @readable.Thm("INTERS_0", () => @sets.thm("INTERS_0")),
        @readable.Thm("OPEN_UNIV", () => thm_store.get("OPEN_UNIV")),
      ],
    ),
  ))
}

///|
/// CLOSED_UNIONS
fn step_528() -> Unit raise {
  thm_store.set("CLOSED_UNIONS", @readable.prove(
    "∀ s : ((Cart[Real, _]) -> Bool) -> Bool, FINITE(s) && (∀ t : (Cart[Real, _]) -> Bool, IN(t, s) → closed(t)) → closed(UNIONS(s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("CLOSED_IN_UNIONS", () => thm_store.get("CLOSED_IN_UNIONS")),
      ],
    ),
  ))
}

///|
/// ball
fn step_530() -> Unit raise {
  thm_store.set("ball", @pair.new_definition(@term_syntax.parse_term("(ball : ((Cart[Real, _], Real), Cart[Real, _]) -> Bool)(((x : Cart[Real, _]), (e : Real))) == {(y : Cart[Real, _]) | distance((x, y)) < e}")))
}

///|
/// cball
fn step_531() -> Unit raise {
  thm_store.set("cball", @pair.new_definition(@term_syntax.parse_term("(cball : ((Cart[Real, _], Real), Cart[Real, _]) -> Bool)(((x : Cart[Real, _]), (e : Real))) == {(y : Cart[Real, _]) | distance((x, y)) <= e}")))
}

///|
/// IN_BALL
fn step_532() -> Unit raise {
  thm_store.set("IN_BALL", @readable.prove(
    "∀ x : Cart[Real, _], ∀ y : Cart[Real, _], ∀ e : Real, IN(y, ball((x, e))) == (distance((x, y)) < e)",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("ball", () => thm_store.get("ball")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
      ],
    ),
  ))
}

///|
/// IN_CBALL
fn step_534() -> Unit raise {
  thm_store.set("IN_CBALL", @readable.prove(
    "∀ x : Cart[Real, _], ∀ y : Cart[Real, _], ∀ e : Real, IN(y, cball((x, e))) == (distance((x, y)) <= e)",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("cball", () => thm_store.get("cball")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
      ],
    ),
  ))
}

///|
/// BALL_SUBSET_CBALL
fn step_536() -> Unit raise {
  thm_store.set("BALL_SUBSET_CBALL", @readable.prove(
    "∀ x : Cart[Real, _], ∀ e : Real, SUBSET(ball((x, e)), cball((x, e)))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("IN_BALL", () => thm_store.get("IN_BALL")),
            @readable.Thm("IN_CBALL", () => thm_store.get("IN_CBALL")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
        @readable.by(@readable.real_arithmetic, []),
      ],
    ),
  ))
}

///|
/// OPEN_BALL
fn step_540() -> Unit raise {
  thm_store.set("OPEN_BALL", @readable.prove(
    "∀ x : Cart[Real, _], ∀ e : Real, open(ball((x, e)))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("open_def", () => thm_store.get("open_def")),
            @readable.Thm("ball", () => thm_store.get("ball")),
            @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("DIST_SYM", () => @vectors.thm("DIST_SYM")),
            @readable.Thm("REAL_SUB_LT", () => @realarith.thm("REAL_SUB_LT")),
            @readable.Thm("REAL_LT_SUB_LADD", () => @real.thm("REAL_LT_SUB_LADD")),
            @readable.Thm("REAL_ADD_SYM", () => @realax.thm("REAL_ADD_SYM")),
            @readable.Thm("REAL_LET_TRANS", () => @realarith.thm("REAL_LET_TRANS")),
            @readable.Thm("DIST_TRIANGLE", () => @vectors.thm("DIST_TRIANGLE")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CENTRE_IN_BALL
fn step_547() -> Unit raise {
  thm_store.set("CENTRE_IN_BALL", @readable.prove(
    "∀ x : Cart[Real, _], ∀ e : Real, IN(x, ball((x, e))) == (real_of_num(0) < e)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("IN_BALL", () => thm_store.get("IN_BALL")),
        @readable.Thm("DIST_REFL", () => @vectors.thm("DIST_REFL")),
      ],
    ),
  ))
}

///|
/// OPEN_CONTAINS_BALL
fn step_549() -> Unit raise {
  thm_store.set("OPEN_CONTAINS_BALL", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, open(s) == (∀ x : Cart[Real, _], IN(x, s) → (∃ e : Real, real_of_num(0) < e && SUBSET(ball((x, e)), s)))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("open_def", () => thm_store.get("open_def")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
        @readable.Thm("IN_BALL", () => thm_store.get("IN_BALL")),
        @readable.Thm("DIST_SYM", () => @vectors.thm("DIST_SYM")),
      ],
    ),
  ))
}

///|
/// HALF_CBALL_IN_BALL
fn step_550() -> Unit raise {
  thm_store.set("HALF_CBALL_IN_BALL", @readable.prove(
    "∀ e : Real, real_of_num(0) < e → real_of_num(0) < e / real_of_num(2) && e / real_of_num(2) < e && SUBSET(cball(((x : Cart[Real, _]), e / real_of_num(2))), ball((x, e)))",
    @readable.steps(
      [
        @readable.intro_tac("forall e, H1"),
        @readable.have(
          "real_of_num(0) < e / real_of_num(2) && e / real_of_num(2) < e",
          "",
          @readable.by(@readable.real_arithmetic, [@readable.Label("H1")]),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("IN_CBALL", () => thm_store.get("IN_CBALL")),
            @readable.Thm("IN_BALL", () => thm_store.get("IN_BALL")),
            @readable.Thm("REAL_LET_TRANS", () => @realarith.thm("REAL_LET_TRANS")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_CONTAINS_CBALL_LEMMA
fn step_551() -> Unit raise {
  thm_store.set("OPEN_IN_CONTAINS_CBALL_LEMMA", @readable.prove(
    "∀ t : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, ∀ x : Cart[Real, _], IN(x, s) → (∃ e : Real, real_of_num(0) < e && SUBSET(INTER(ball((x, e)), t), s)) == (∃ e : Real, real_of_num(0) < e && SUBSET(INTER(cball((x, e)), t), s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("BALL_SUBSET_CBALL", () => thm_store.get("BALL_SUBSET_CBALL")),
        @readable.Thm("HALF_CBALL_IN_BALL", () => thm_store.get("HALF_CBALL_IN_BALL")),
        @readable.Thm("INTER_TENSOR", () => thm_store.get("INTER_TENSOR")),
        @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
        @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_OPEN
fn step_554() -> Unit raise {
  thm_store.set("OPEN_IN_OPEN", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, u), s) == (∃ t : (Cart[Real, _]) -> Bool, open(t) && s == INTER(u, t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
        @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_INTER_OPEN
fn step_555() -> Unit raise {
  thm_store.set("OPEN_IN_INTER_OPEN", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, u), s) && open(t) → open_in(subtopology(euclidean, u), INTER(s, t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OpenInSubtopologyInterOpen", () => thm_store.get("OpenInSubtopologyInterOpen")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_OPEN_INTER
fn step_557() -> Unit raise {
  thm_store.set("OPEN_IN_OPEN_INTER", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, open(s) → open_in(subtopology(euclidean, u), INTER(u, s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OpenInOpenInter", () => thm_store.get("OpenInOpenInter")),
      ],
    ),
  ))
}

///|
/// OPEN_OPEN_IN_TRANS
fn step_558() -> Unit raise {
  thm_store.set("OPEN_OPEN_IN_TRANS", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) && open(t) && SUBSET(t, s) → open_in(subtopology(euclidean, s), t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OpenOpenInTrans", () => thm_store.get("OpenOpenInTrans")),
      ],
    ),
  ))
}

///|
/// OPEN_SUBSET
fn step_559() -> Unit raise {
  thm_store.set("OPEN_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, t) && open(s) → open_in(subtopology(euclidean, t), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OpenSubset", () => thm_store.get("OpenSubset")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_CLOSED
fn step_561() -> Unit raise {
  thm_store.set("CLOSED_IN_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, u), s) == (∃ t : (Cart[Real, _]) -> Bool, closed(t) && s == INTER(u, t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
        @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
      ],
    ),
  ))
}

///|
/// CLOSED_SUBSET_EQ
fn step_562() -> Unit raise {
  thm_store.set("CLOSED_SUBSET_EQ", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, closed(s) → closed_in(subtopology(euclidean, u), s) == SUBSET(s, u)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ClosedSubsetEq", () => thm_store.get("ClosedSubsetEq")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_INTER_CLOSED
fn step_564() -> Unit raise {
  thm_store.set("CLOSED_IN_INTER_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, u), s) && closed(t) → closed_in(subtopology(euclidean, u), INTER(s, t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ClosedInInterClosed", () => thm_store.get("ClosedInInterClosed")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_CLOSED_INTER
fn step_566() -> Unit raise {
  thm_store.set("CLOSED_IN_CLOSED_INTER", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, closed(s) → closed_in(subtopology(euclidean, u), INTER(u, s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ClosedInClosedInter", () => thm_store.get("ClosedInClosedInter")),
      ],
    ),
  ))
}

///|
/// CLOSED_SUBSET
fn step_568() -> Unit raise {
  thm_store.set("CLOSED_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, t) && closed(s) → closed_in(subtopology(euclidean, t), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ClosedSubset", () => thm_store.get("ClosedSubset")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_SUBSET_TRANS
fn step_570() -> Unit raise {
  thm_store.set("OPEN_IN_SUBSET_TRANS", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, u), s) && SUBSET(s, t) && SUBSET(t, u) → open_in(subtopology(euclidean, t), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("OpenInSubsetTrans", () => thm_store.get("OpenInSubsetTrans")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_SUBSET_TRANS
fn step_572() -> Unit raise {
  thm_store.set("CLOSED_IN_SUBSET_TRANS", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, u), s) && SUBSET(s, t) && SUBSET(t, u) → closed_in(subtopology(euclidean, t), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ClosedInSubsetTrans", () => thm_store.get("ClosedInSubsetTrans")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_CONTAINS_BALL_LEMMA
fn step_574() -> Unit raise {
  thm_store.set("OPEN_IN_CONTAINS_BALL_LEMMA", @readable.prove(
    "∀ t : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, ∀ x : Cart[Real, _], IN(x, s) → (∃ E : (Cart[Real, _]) -> Bool, open(E) && IN(x, E) && SUBSET(INTER(E, t), s)) == (∃ e : Real, real_of_num(0) < e && SUBSET(INTER(ball((x, e)), t), s))",
    @readable.steps(
      [
        @readable.intro_tac("forall  t s x, xs"),
        @readable.eq_tac(
          "Right",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("CENTRE_IN_BALL", () => thm_store.get("CENTRE_IN_BALL")),
              @readable.Thm("OPEN_BALL", () => thm_store.get("OPEN_BALL")),
            ],
          ),
        ),
        @readable.intro_tac("H2"),
        @readable.consider(
          "a",
          "∃ a : (Cart[Real, _]) -> Bool, open(a) && IN(x, a) && SUBSET(INTER(a, t), s)",
          "aExists",
          @readable.by(@readable.fol, [@readable.Label("H2")]),
        ),
        @readable.consider(
          "e",
          "∃ e : Real, real_of_num(0) < e && SUBSET(ball((x, e)), a)",
          "eExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("OPEN_CONTAINS_BALL", () => thm_store.get("OPEN_CONTAINS_BALL")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("aExists"),
            @readable.Prev,
            @readable.Thm("INTER_SUBSET", () => @sets.thm("INTER_SUBSET")),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("SUBSET_INTER", () => @sets.thm("SUBSET_INTER")),
            ),
            @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_CONTAINS_BALL
fn step_578() -> Unit raise {
  thm_store.set("OPEN_IN_CONTAINS_BALL", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, t), s) == (SUBSET(s, t) && (∀ x : Cart[Real, _], IN(x, s) → (∃ e : Real, real_of_num(0) < e && SUBSET(INTER(ball((x, e)), t), s))))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("SubtopologyOpenInSubopen", () => thm_store.get("SubtopologyOpenInSubopen")),
        @readable.Rule(@equal.gsym, @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN"))),
        @readable.Rule(
          @equal.gsym,
          @readable.Thm(
            "OPEN_IN_CONTAINS_BALL_LEMMA",
            () => thm_store.get("OPEN_IN_CONTAINS_BALL_LEMMA"),
          ),
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_CONTAINS_CBALL
fn step_581() -> Unit raise {
  thm_store.set("OPEN_IN_CONTAINS_CBALL", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, t), s) == (SUBSET(s, t) && (∀ x : Cart[Real, _], IN(x, s) → (∃ e : Real, real_of_num(0) < e && SUBSET(INTER(cball((x, e)), t), s))))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN_CONTAINS_BALL", () => thm_store.get("OPEN_IN_CONTAINS_BALL")),
        @readable.Thm(
          "OPEN_IN_CONTAINS_CBALL_LEMMA",
          () => thm_store.get("OPEN_IN_CONTAINS_CBALL_LEMMA"),
        ),
      ],
    ),
  ))
}

///|
/// open_in
fn step_584() -> Unit raise {
  thm_store.set("open_in", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, u), s) == (SUBSET(s, u) && (∀ x : Cart[Real, _], IN(x, s) → (∃ e : Real, real_of_num(0) < e && (∀ x' : Cart[Real, _], IN(x', u) && distance((x', x)) < e → IN(x', s)))))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("OPEN_IN_CONTAINS_BALL", () => thm_store.get("OPEN_IN_CONTAINS_BALL")),
        @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
        @readable.Thm("IN_BALL", () => thm_store.get("IN_BALL")),
        @readable.Thm("CONJ_SYM", () => @theorems.thm("CONJ_SYM")),
        @readable.Thm("DIST_SYM", () => @vectors.thm("DIST_SYM")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_TRANS
fn step_586() -> Unit raise {
  thm_store.set("OPEN_IN_TRANS", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, t), s) && open_in(subtopology(euclidean, u), t) → open_in(subtopology(euclidean, u), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall s t u"),
        @readable.have(
          "SUBSET(t, topspace(euclidean)) && SUBSET(u, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
            @readable.Thm("OpenInTrans", () => thm_store.get("OpenInTrans")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_TRANS_EQ
fn step_587() -> Unit raise {
  thm_store.set("OPEN_IN_TRANS_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, (∀ u : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, t), u) → open_in(subtopology(euclidean, s), t)) == open_in(subtopology(euclidean, s), t)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OpenInTransEq", () => thm_store.get("OpenInTransEq")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_OPEN_TRANS
fn step_589() -> Unit raise {
  thm_store.set("OPEN_IN_OPEN_TRANS", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, u), s) && open(u) → open(s)",
    @readable.steps(
      [
        @readable.intro_tac("forall u s, H1"),
        @readable.have(
          "SUBSET(u, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("H1"),
            @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
            @readable.Thm("OpenInOpenTrans", () => thm_store.get("OpenInOpenTrans")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_TRANS
fn step_590() -> Unit raise {
  thm_store.set("CLOSED_IN_TRANS", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, t), s) && closed_in(subtopology(euclidean, u), t) → closed_in(subtopology(euclidean, u), s)",
    @readable.steps(
      [
        @readable.intro_tac("forall s t u"),
        @readable.have(
          "SUBSET(t, topspace(euclidean)) && SUBSET(u, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("ClosedInSubtopologyTrans", () => thm_store.get("ClosedInSubtopologyTrans")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_TRANS_EQ
fn step_591() -> Unit raise {
  thm_store.set("CLOSED_IN_TRANS_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, (∀ u : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, t), u) → closed_in(subtopology(euclidean, s), t)) == closed_in(subtopology(euclidean, s), t)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("ClosedInSubtopologyTransEq", () => thm_store.get("ClosedInSubtopologyTransEq")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_CLOSED_TRANS
fn step_593() -> Unit raise {
  thm_store.set("CLOSED_IN_CLOSED_TRANS", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, u), s) && closed(u) → closed(s)",
    @readable.steps(
      [
        @readable.intro_tac("forall u s"),
        @readable.have(
          "SUBSET(u, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
            @readable.Thm("ClosedInClosedTrans", () => thm_store.get("ClosedInClosedTrans")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_SUBTOPOLOGY_INTER_SUBSET
fn step_594() -> Unit raise {
  thm_store.set("OPEN_IN_SUBTOPOLOGY_INTER_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, ∀ v : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, u), INTER(u, s)) && SUBSET(v, u) → open_in(subtopology(euclidean, v), INTER(v, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm(
          "OpenInSubtopologyInterSubset",
          () => thm_store.get("OpenInSubtopologyInterSubset"),
        ),
      ],
    ),
  ))
}

///|
/// OPEN_IN_OPEN_EQ
fn step_596() -> Unit raise {
  thm_store.set("OPEN_IN_OPEN_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) → open_in(subtopology(euclidean, s), t) == (open(t) && SUBSET(t, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OpenInOpenEq", () => thm_store.get("OpenInOpenEq")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_CLOSED_EQ
fn step_598() -> Unit raise {
  thm_store.set("CLOSED_IN_CLOSED_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed(s) → closed_in(subtopology(euclidean, s), t) == (closed(t) && SUBSET(t, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("ClosedInClosedEq", () => thm_store.get("ClosedInClosedEq")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_INJECTIVE_LINEAR_IMAGE
fn step_600() -> Unit raise {
  thm_store.set("OPEN_IN_INJECTIVE_LINEAR_IMAGE", @readable.prove(
    "∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, linear(f) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], f(x) == f(y) → x == y) → open_in(subtopology(euclidean, IMAGE(f, t)), IMAGE(f, s)) == open_in(subtopology(euclidean, t), s)",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("open_in", () => thm_store.get("open_in")),
            @readable.Thm("FORALL_IN_IMAGE", () => @sets.thm("FORALL_IN_IMAGE")),
            @readable.Thm("IMP_CONJ", () => @theorems.thm("IMP_CONJ")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
          ],
        ),
        @readable.intro_tac("forall f s t, H1, H2"),
        @readable.have(
          "∀ x : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, IN(f(x), IMAGE(f, s)) == IN(x, s)",
          "fInjMap",
          @readable.by(@readable.set, [@readable.Label("H2")]),
        ),
        @readable.by(@readable.rewrite, [@readable.Prev]),
        @readable.have(
          "∀ x : Cart[Real, _], ∀ y : Cart[Real, _], f(x) - f(y) == f(x - y)",
          "fSubLinear",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("LINEAR_SUB", () => @vectors.thm("LINEAR_SUB")),
            ],
          ),
        ),
        @readable.consider(
          "B1",
          "∃ B1 : Real, real_of_num(0) < B1 && (∀ x : Cart[Real, _], norm(f(x)) <= B1 * norm(x))",
          "B1exists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("LINEAR_BOUNDED_POS", () => @vectors.thm("LINEAR_BOUNDED_POS")),
            ],
          ),
        ),
        @readable.consider(
          "B2",
          "∃ B2 : Real, real_of_num(0) < B2 && (∀ x : Cart[Real, _], norm(x) * B2 <= norm(f(x)))",
          "B2exists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm(
                "LINEAR_INJECTIVE_BOUNDED_BELOW_POS",
                () => @vectors.thm("LINEAR_INJECTIVE_BOUNDED_BELOW_POS"),
              ),
            ],
          ),
        ),
        @tactics.ap_term_tac,
        @readable.eq_tac(
          "Left",
          @readable.steps(
            [
              @readable.intro_tac("H3, forall x, xs"),
              @readable.consider(
                "e",
                "∃ e : Real, real_of_num(0) < e && (∀ x' : Cart[Real, _], IN(x', t) → distance((f(x'), f(x))) < e → IN(x', s))",
                "eExists",
                @readable.by(
                  @readable.fol,
                  [@readable.Label("H3"), @readable.Label("xs")],
                ),
              ),
              @readable.exists("e / B1"),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Thm("REAL_LT_DIV", () => @real.thm("REAL_LT_DIV")),
                  @readable.Label("eExists"),
                  @readable.Label("B1exists"),
                ],
              ),
              @readable.intro_tac("forall x', x't"),
              @readable.have(
                "∀ x : Cart[Real, _], norm(f(x)) <= B1 * norm(x) && norm(x) * B1 < e → norm(f(x)) < e",
                "normB1",
                @readable.by(@readable.real_arithmetic, []),
              ),
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("fSubLinear"),
                  @readable.Label("B1exists"),
                  @readable.Label("H3"),
                  @readable.Label("eExists"),
                  @readable.Label("x't"),
                  @readable.Label("normB1"),
                  @readable.Thm("dist", () => @vectors.thm("dist")),
                  @readable.Thm("REAL_LT_RDIV_EQ", () => @real.thm("REAL_LT_RDIV_EQ")),
                ],
              ),
            ],
          ),
        ),
        @readable.intro_tac("H3, forall x, xs"),
        @readable.consider(
          "e",
          "∃ e : Real, real_of_num(0) < e && (∀ x' : Cart[Real, _], IN(x', t) → distance((x', x)) < e → IN(x', s))",
          "eExists",
          @readable.by(@readable.fol, [@readable.Label("H3"), @readable.Label("xs")]),
        ),
        @readable.exists("e * B2"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("REAL_LT_MUL", () => @real.thm("REAL_LT_MUL")),
            @readable.Label("eExists"),
            @readable.Label("B2exists"),
          ],
        ),
        @readable.intro_tac("forall x', x't"),
        @readable.have(
          "∀ x : Cart[Real, _], norm(x) <= norm(f(x)) / B2 && norm(f(x)) / B2 < e → norm(x) < e",
          "normB2",
          @readable.by(@readable.real_arithmetic, []),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("fSubLinear"),
            @readable.Label("B2exists"),
            @readable.Label("H3"),
            @readable.Label("eExists"),
            @readable.Label("x't"),
            @readable.Label("normB2"),
            @readable.Thm("dist", () => @vectors.thm("dist")),
            @readable.Thm("REAL_LE_RDIV_EQ", () => @real.thm("REAL_LE_RDIV_EQ")),
            @readable.Thm("REAL_LT_LDIV_EQ", () => @real.thm("REAL_LT_LDIV_EQ")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RichterHilbertAxiomGeometry/Topology.ml:2740
fn step_611() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("OPEN_IN_INJECTIVE_LINEAR_IMAGE")]))
}

///|
/// CLOSED_IN_INJECTIVE_LINEAR_IMAGE
fn step_612() -> Unit raise {
  thm_store.set("CLOSED_IN_INJECTIVE_LINEAR_IMAGE", @readable.prove(
    "∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, linear(f) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], f(x) == f(y) → x == y) → closed_in(subtopology(euclidean, IMAGE(f, t)), IMAGE(f, s)) == closed_in(subtopology(euclidean, t), s)",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("closed_in", () => thm_store.get("closed_in")),
            @readable.Thm(
              "TOPSPACE_EUCLIDEAN_SUBTOPOLOGY",
              () => thm_store.get("TOPSPACE_EUCLIDEAN_SUBTOPOLOGY"),
            ),
          ],
        ),
        @determinants.geom_transform_tac(@list.List([])),
      ],
    ),
  ))
}

///|
/// RichterHilbertAxiomGeometry/Topology.ml:2753
fn step_615() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("CLOSED_IN_INJECTIVE_LINEAR_IMAGE")]))
}

///|
/// OPEN_IN_SUBTOPOLOGY
fn step_616() -> Unit raise {
  thm_store.set("OPEN_IN_SUBTOPOLOGY", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, u), s) == (∃ t : (Cart[Real, _]) -> Bool, open_in(euclidean, t) && s == INTER(t, u))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OpenInSubtopology", () => thm_store.get("OpenInSubtopology")),
      ],
    ),
  ))
}

///|
/// TOPSPACE_SUBTOPOLOGY
fn step_617() -> Unit raise {
  thm_store.set("TOPSPACE_SUBTOPOLOGY", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, topspace(subtopology(euclidean, u)) == INTER(topspace(euclidean), u)",
    @readable.steps(
      [
        @readable.intro_tac("forall u"),
        @readable.have(
          "SUBSET(u, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
            @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
            @readable.Thm(
              "SUBSET_INTER_ABSORPTION",
              () => @sets.thm("SUBSET_INTER_ABSORPTION"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_SUBTOPOLOGY
fn step_618() -> Unit raise {
  thm_store.set("CLOSED_IN_SUBTOPOLOGY", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, u), s) == (∃ t : (Cart[Real, _]) -> Bool, closed_in(euclidean, t) && s == INTER(t, u))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("ClosedInSubtopology", () => thm_store.get("ClosedInSubtopology")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_SUBTOPOLOGY_REFL
fn step_619() -> Unit raise {
  thm_store.set("OPEN_IN_SUBTOPOLOGY_REFL", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, u), u) == SUBSET(u, topspace(euclidean))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OPEN_IN_REFL", () => thm_store.get("OPEN_IN_REFL")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_SUBTOPOLOGY_REFL
fn step_621() -> Unit raise {
  thm_store.set("CLOSED_IN_SUBTOPOLOGY_REFL", @readable.prove(
    "∀ u : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, u), u) == SUBSET(u, topspace(euclidean))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN_REFL", () => thm_store.get("CLOSED_IN_REFL")),
      ],
    ),
  ))
}

///|
/// SUBTOPOLOGY_UNIV
fn step_623() -> Unit raise {
  thm_store.set("SUBTOPOLOGY_UNIV", @readable.prove(
    "(subtopology : (Topology[Cart[Real, _]], (Cart[Real, _]) -> Bool) -> Topology[Cart[Real, _]])((euclidean : Topology[Cart[Real, _]]), (UNIV : (Cart[Real, _]) -> Bool)) == (euclidean : Topology[Cart[Real, _]])",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("Topology_Eq", () => thm_store.get("Topology_Eq")),
            ),
          ],
        ),
        @readable.conj_tac(
          "Left",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
              @readable.Thm(
                "TOPSPACE_EUCLIDEAN_SUBTOPOLOGY",
                () => thm_store.get("TOPSPACE_EUCLIDEAN_SUBTOPOLOGY"),
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Rule(@equal.gsym, @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN"))),
            @readable.Thm("OPEN_IN_OPEN", () => thm_store.get("OPEN_IN_OPEN")),
            @readable.Thm("INTER_UNIV", () => @sets.thm("INTER_UNIV")),
          ],
        ),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// SUBTOPOLOGY_SUPERSET
fn step_625() -> Unit raise {
  thm_store.set("SUBTOPOLOGY_SUPERSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, SUBSET(topspace(euclidean), s) → subtopology(euclidean, s) == euclidean",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("UNIV_SUBSET", () => @sets.thm("UNIV_SUBSET")),
        @readable.Thm("SUBTOPOLOGY_UNIV", () => thm_store.get("SUBTOPOLOGY_UNIV")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_IMP_SUBSET
fn step_628() -> Unit raise {
  thm_store.set("OPEN_IN_IMP_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), t) → SUBSET(t, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OpenInImpSubset", () => thm_store.get("OpenInImpSubset")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_IMP_SUBSET
fn step_629() -> Unit raise {
  thm_store.set("CLOSED_IN_IMP_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, s), t) → SUBSET(t, s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("ClosedInImpSubset", () => thm_store.get("ClosedInImpSubset")),
      ],
    ),
  ))
}

///|
/// OPEN_IN_SUBTOPOLOGY_UNION
fn step_630() -> Unit raise {
  thm_store.set("OPEN_IN_SUBTOPOLOGY_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, t), s) && open_in(subtopology(euclidean, u), s) → open_in(subtopology(euclidean, UNION(t, u)), s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OpenInSubtopologyUnion", () => thm_store.get("OpenInSubtopologyUnion")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_SUBTOPOLOGY_UNION
fn step_632() -> Unit raise {
  thm_store.set("CLOSED_IN_SUBTOPOLOGY_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, t), s) && closed_in(subtopology(euclidean, u), s) → closed_in(subtopology(euclidean, UNION(t, u)), s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("ClosedInSubtopologyUnion", () => thm_store.get("ClosedInSubtopologyUnion")),
      ],
    ),
  ))
}

///|
/// connected_DEF
fn step_634() -> Unit raise {
  thm_store.set("connected_DEF", @readable.newdefinition("(connected : ((Cart[Real, _]) -> Bool) -> Bool)((s : (Cart[Real, _]) -> Bool)) == Connected(subtopology(euclidean, s))"))
}

///|
/// connected
fn step_635() -> Unit raise {
  thm_store.set("connected", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, connected(s) == !(∃ e1 : (Cart[Real, _]) -> Bool, ∃ e2 : (Cart[Real, _]) -> Bool, open(e1) && open(e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, INTER(e2, s)) == {} && !(INTER(e1, s) == {}) && !(INTER(e2, s) == {}))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("ConnectedSubtopology", () => thm_store.get("ConnectedSubtopology")),
      ],
    ),
  ))
}

///|
/// CONNECTED_CLOSED
fn step_637() -> Unit raise {
  thm_store.set("CONNECTED_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, connected(s) == !(∃ e1 : (Cart[Real, _]) -> Bool, ∃ e2 : (Cart[Real, _]) -> Bool, closed(e1) && closed(e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, INTER(e2, s)) == {} && !(INTER(e1, s) == {}) && !(INTER(e2, s) == {}))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ConnectedClosedSubtopology", () => thm_store.get("ConnectedClosedSubtopology")),
      ],
    ),
  ))
}

///|
/// CONNECTED_OPEN_IN
fn step_638() -> Unit raise {
  thm_store.set("CONNECTED_OPEN_IN", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, connected(s) == !(∃ e1 : (Cart[Real, _]) -> Bool, ∃ e2 : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), e1) && open_in(subtopology(euclidean, s), e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, e2) == {} && !(e1 == {}) && !(e2 == {}))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("ConnectedOpenIn", () => thm_store.get("ConnectedOpenIn")),
      ],
    ),
  ))
}

///|
/// CONNECTED_OPEN_IN_EQ
fn step_639() -> Unit raise {
  thm_store.set("CONNECTED_OPEN_IN_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, connected(s) == !(∃ e1 : (Cart[Real, _]) -> Bool, ∃ e2 : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), e1) && open_in(subtopology(euclidean, s), e2) && UNION(e1, e2) == s && INTER(e1, e2) == {} && !(e1 == {}) && !(e2 == {}))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("Connected_DEF", () => thm_store.get("Connected_DEF")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
        @readable.Thm("EQ_SYM_EQ", () => @theorems.thm("EQ_SYM_EQ")),
      ],
    ),
  ))
}

///|
/// CONNECTED_CLOSED_IN
fn step_641() -> Unit raise {
  thm_store.set("CONNECTED_CLOSED_IN", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, connected(s) == !(∃ e1 : (Cart[Real, _]) -> Bool, ∃ e2 : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, s), e1) && closed_in(subtopology(euclidean, s), e2) && SUBSET(s, UNION(e1, e2)) && INTER(e1, e2) == {} && !(e1 == {}) && !(e2 == {}))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ConnectedClosedIn", () => thm_store.get("ConnectedClosedIn")),
      ],
    ),
  ))
}

///|
/// CONNECTED_CLOSED_IN_EQ
fn step_643() -> Unit raise {
  thm_store.set("CONNECTED_CLOSED_IN_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, connected(s) == !(∃ e1 : (Cart[Real, _]) -> Bool, ∃ e2 : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, s), e1) && closed_in(subtopology(euclidean, s), e2) && UNION(e1, e2) == s && INTER(e1, e2) == {} && !(e1 == {}) && !(e2 == {}))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("ConnectedClosed", () => thm_store.get("ConnectedClosed")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
        @readable.Thm("EQ_SYM_EQ", () => @theorems.thm("EQ_SYM_EQ")),
      ],
    ),
  ))
}

///|
/// CONNECTED_CLOPEN
fn step_644() -> Unit raise {
  thm_store.set("CONNECTED_CLOPEN", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, connected(s) == (∀ t : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), t) && closed_in(subtopology(euclidean, s), t) → t == {} || t == s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("ConnectedClopen", () => thm_store.get("ConnectedClopen")),
        @readable.Thm("TopspaceSubtopology", () => thm_store.get("TopspaceSubtopology")),
      ],
    ),
  ))
}

///|
/// CONNECTED_CLOSED_SET
fn step_646() -> Unit raise {
  thm_store.set("CONNECTED_CLOSED_SET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closed(s) → connected(s) == !(∃ e1 : (Cart[Real, _]) -> Bool, ∃ e2 : (Cart[Real, _]) -> Bool, closed(e1) && closed(e2) && !(e1 == {}) && !(e2 == {}) && UNION(e1, e2) == s && INTER(e1, e2) == {})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closed_in", () => thm_store.get("closed_in")),
        @readable.Thm("ConnectedClosedSet", () => thm_store.get("ConnectedClosedSet")),
      ],
    ),
  ))
}

///|
/// CONNECTED_OPEN_SET
fn step_647() -> Unit raise {
  thm_store.set("CONNECTED_OPEN_SET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, open(s) → connected(s) == !(∃ e1 : (Cart[Real, _]) -> Bool, ∃ e2 : (Cart[Real, _]) -> Bool, open(e1) && open(e2) && !(e1 == {}) && !(e2 == {}) && UNION(e1, e2) == s && INTER(e1, e2) == {})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("ConnectedOpenSet", () => thm_store.get("ConnectedOpenSet")),
      ],
    ),
  ))
}

///|
/// CONNECTED_EMPTY
fn step_648() -> Unit raise {
  thm_store.set("CONNECTED_EMPTY", @readable.prove(
    "(connected : ((Cart[Real, _]) -> Bool) -> Bool)(({} : (Cart[Real, _]) -> Bool))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("ConnectedEmpty", () => thm_store.get("ConnectedEmpty")),
      ],
    ),
  ))
}

///|
/// CONNECTED_SING
fn step_650() -> Unit raise {
  thm_store.set("CONNECTED_SING", @readable.prove(
    "∀ a : Cart[Real, _], connected({a})",
    @readable.steps(
      [
        @readable.intro_tac("forall a"),
        @readable.have(
          "IN(a, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("ConnectedSing", () => thm_store.get("ConnectedSing")),
            @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_UNIONS
fn step_652() -> Unit raise {
  thm_store.set("CONNECTED_UNIONS", @readable.prove(
    "∀ P : ((Cart[Real, _]) -> Bool) -> Bool, (∀ s : (Cart[Real, _]) -> Bool, IN(s, P) → connected(s)) && !(INTERS(P) == {}) → connected(UNIONS(P))",
    @readable.steps(
      [
        @readable.intro_tac("forall P"),
        @readable.have(
          "∀ s : (Cart[Real, _]) -> Bool, IN(s, P) → SUBSET(s, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
            @readable.Thm("ConnectedUnions", () => thm_store.get("ConnectedUnions")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_UNION
fn step_653() -> Unit raise {
  thm_store.set("CONNECTED_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, connected(s) && connected(t) && !(INTER(s, t) == {}) → connected(UNION(s, t))",
    @readable.steps(
      [
        @readable.intro_tac("forall s t"),
        @readable.have(
          "SUBSET(s, topspace(euclidean)) && SUBSET(t, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
            @readable.Thm("ConnectedUnion", () => thm_store.get("ConnectedUnion")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_DIFF_OPEN_FROM_CLOSED
fn step_654() -> Unit raise {
  thm_store.set("CONNECTED_DIFF_OPEN_FROM_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ u : (Cart[Real, _]) -> Bool, SUBSET(s, t) && SUBSET(t, u) && open(s) && closed(t) && connected(u) && connected(DIFF(t, s)) → connected(DIFF(u, s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm(
          "ConnectedDiffOpenFromClosed",
          () => thm_store.get("ConnectedDiffOpenFromClosed"),
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_DISJOINT_UNIONS_OPEN_UNIQUE
fn step_656() -> Unit raise {
  thm_store.set("CONNECTED_DISJOINT_UNIONS_OPEN_UNIQUE", @readable.prove(
    "∀ f : ((Cart[Real, _]) -> Bool) -> Bool, ∀ f' : ((Cart[Real, _]) -> Bool) -> Bool, pairwise(DISJOINT, f) && pairwise(DISJOINT, f') && (∀ s : (Cart[Real, _]) -> Bool, IN(s, f) → open(s) && connected(s) && !(s == {})) && (∀ s : (Cart[Real, _]) -> Bool, IN(s, f') → open(s) && connected(s) && !(s == {})) && UNIONS(f) == UNIONS(f') → f == f'",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm(
          "ConnectedDisjointUnionsOpenUnique",
          () => thm_store.get("ConnectedDisjointUnionsOpenUnique"),
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_FROM_CLOSED_UNION_AND_INTER
fn step_658() -> Unit raise {
  thm_store.set("CONNECTED_FROM_CLOSED_UNION_AND_INTER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed(s) && closed(t) && connected(UNION(s, t)) && connected(INTER(s, t)) → connected(s) && connected(t)",
    @readable.steps(
      [
        @readable.intro_tac("forall s t"),
        @readable.have(
          "SUBSET(UNION(s, t), topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
            @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
            @readable.Thm(
              "ConnectedFromClosedUnionAndInter",
              () => thm_store.get("ConnectedFromClosedUnionAndInter"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_FROM_OPEN_UNION_AND_INTER
fn step_660() -> Unit raise {
  thm_store.set("CONNECTED_FROM_OPEN_UNION_AND_INTER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) && open(t) && connected(UNION(s, t)) && connected(INTER(s, t)) → connected(s) && connected(t)",
    @readable.steps(
      [
        @readable.intro_tac("forall s t"),
        @readable.have(
          "SUBSET(UNION(s, t), topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
            @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
            @readable.Thm(
              "ConnectedFromOpenUnionAndInter",
              () => thm_store.get("ConnectedFromOpenUnionAndInter"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_INDUCTION
fn step_662() -> Unit raise {
  thm_store.set("CONNECTED_INDUCTION", @readable.prove(
    "∀ P : (Cart[Real, _]) -> Bool, ∀ Q : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, connected(s) && (∀ t : (Cart[Real, _]) -> Bool, ∀ a : Cart[Real, _], open_in(subtopology(euclidean, s), t) && IN(a, t) → (∃ z : Cart[Real, _], IN(z, t) && P(z))) && (∀ a : Cart[Real, _], IN(a, s) → (∃ t : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), t) && IN(a, t) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], IN(x, t) && IN(y, t) && P(x) && P(y) && Q(x) → Q(y)))) → (∀ a : Cart[Real, _], ∀ b : Cart[Real, _], IN(a, s) && IN(b, s) && P(a) && P(b) && Q(a) → Q(b))",
    @readable.steps(
      [
        @readable.intro_tac("forall P Q s"),
        @readable.have(
          "SUBSET(s, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by_thm(th => @tactics.mp_tac(th), @readable.Prev),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
            @readable.Thm("ConnectedInduction", () => thm_store.get("ConnectedInduction")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_EQUIVALENCE_RELATION_GEN_LEMMA
fn step_663() -> Unit raise {
  thm_store.set("CONNECTED_EQUIVALENCE_RELATION_GEN_LEMMA", @readable.prove(
    "∀ P : (Cart[Real, _]) -> Bool, ∀ R : (Cart[Real, _], Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, connected(s) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], ∀ z : Cart[Real, _], R(x, y) && R(y, z) → R(x, z)) && (∀ t : (Cart[Real, _]) -> Bool, ∀ a : Cart[Real, _], open_in(subtopology(euclidean, s), t) && IN(a, t) → (∃ z : Cart[Real, _], IN(z, t) && P(z))) && (∀ a : Cart[Real, _], IN(a, s) → (∃ t : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), t) && IN(a, t) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], IN(x, t) && IN(y, t) && P(x) && P(y) → R(x, y)))) → (∀ a : Cart[Real, _], ∀ b : Cart[Real, _], IN(a, s) && IN(b, s) && P(a) && P(b) → R(a, b))",
    @readable.steps(
      [
        @readable.intro_tac("forall P R s"),
        @readable.have(
          "SUBSET(s, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by_thm(th => @tactics.mp_tac(th), @readable.Prev),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
            @readable.Thm(
              "ConnectedEquivalenceRelationGen",
              () => thm_store.get("ConnectedEquivalenceRelationGen"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_EQUIVALENCE_RELATION_GEN
fn step_665() -> Unit raise {
  thm_store.set("CONNECTED_EQUIVALENCE_RELATION_GEN", @readable.prove(
    "∀ P : (Cart[Real, _]) -> Bool, ∀ R : (Cart[Real, _], Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, connected(s) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], R(x, y) → R(y, x)) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], ∀ z : Cart[Real, _], R(x, y) && R(y, z) → R(x, z)) && (∀ t : (Cart[Real, _]) -> Bool, ∀ a : Cart[Real, _], open_in(subtopology(euclidean, s), t) && IN(a, t) → (∃ z : Cart[Real, _], IN(z, t) && P(z))) && (∀ a : Cart[Real, _], IN(a, s) → (∃ t : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), t) && IN(a, t) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], IN(x, t) && IN(y, t) && P(x) && P(y) → R(x, y)))) → (∀ a : Cart[Real, _], ∀ b : Cart[Real, _], IN(a, s) && IN(b, s) && P(a) && P(b) → R(a, b))",
    @readable.steps(
      [
        @readable.intro_tac("forall P R s"),
        @readable.by_thm(
          th => @tactics.mp_tac(th),
          @readable.TermsRule(
            tms => th => @bool.ispecl(tms, th),
            ["P", "R", "s"],
            @readable.Thm(
              "CONNECTED_EQUIVALENCE_RELATION_GEN_LEMMA",
              () => thm_store.get("CONNECTED_EQUIVALENCE_RELATION_GEN_LEMMA"),
            ),
          ),
        ),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// CONNECTED_INDUCTION_SIMPLE
fn step_667() -> Unit raise {
  thm_store.set("CONNECTED_INDUCTION_SIMPLE", @readable.prove(
    "∀ P : (Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, connected(s) && (∀ a : Cart[Real, _], IN(a, s) → (∃ t : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), t) && IN(a, t) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], IN(x, t) && IN(y, t) && P(x) → P(y)))) → (∀ a : Cart[Real, _], ∀ b : Cart[Real, _], IN(a, s) && IN(b, s) && P(a) → P(b))",
    @readable.steps(
      [
        @readable.intro_tac("forall P s"),
        @readable.have(
          "SUBSET(s, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by_thm(th => @tactics.mp_tac(th), @readable.Prev),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
            @readable.Thm("ConnectedInductionSimple", () => thm_store.get("ConnectedInductionSimple")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_EQUIVALENCE_RELATION
fn step_668() -> Unit raise {
  thm_store.set("CONNECTED_EQUIVALENCE_RELATION", @readable.prove(
    "∀ R : (Cart[Real, _], Cart[Real, _]) -> Bool, ∀ s : (Cart[Real, _]) -> Bool, connected(s) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], R(x, y) → R(y, x)) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], ∀ z : Cart[Real, _], R(x, y) && R(y, z) → R(x, z)) && (∀ a : Cart[Real, _], IN(a, s) → (∃ t : (Cart[Real, _]) -> Bool, open_in(subtopology(euclidean, s), t) && IN(a, t) && (∀ x : Cart[Real, _], IN(x, t) → R(a, x)))) → (∀ a : Cart[Real, _], ∀ b : Cart[Real, _], IN(a, s) && IN(b, s) → R(a, b))",
    @readable.steps(
      [
        @readable.intro_tac("forall R s"),
        @readable.have(
          "SUBSET(s, topspace(euclidean))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ],
          ),
        ),
        @readable.by_thm(th => @tactics.mp_tac(th), @readable.Prev),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
            @readable.Thm(
              "ConnectedEquivalenceRelation",
              () => thm_store.get("ConnectedEquivalenceRelation"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RichterHilbertAxiomGeometry/Topology.ml:3055
fn step_670() -> Unit {
  @printer.parse_as_infix("limit_point_of", (12L, "right"))
}

///|
/// limit_point_of_DEF
fn step_671() -> Unit raise {
  thm_store.set("limit_point_of_DEF", @readable.newdefinition("(limit_point_of : (Cart[Real, _], (Cart[Real, _]) -> Bool) -> Bool)((x : Cart[Real, _]), (s : (Cart[Real, _]) -> Bool)) == IN(x, LimitPointOf(euclidean, s))"))
}

///|
/// limit_point_of
fn step_672() -> Unit raise {
  thm_store.set("limit_point_of", @readable.prove(
    "limit_point_of((x : Cart[Real, _]), (s : (Cart[Real, _]) -> Bool)) == (∀ t : (Cart[Real, _]) -> Bool, IN(x, t) && open(t) → (∃ y : Cart[Real, _], !(y == x) && IN(y, s) && IN(y, t)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
        @readable.Thm("IN_LimitPointOf", () => thm_store.get("IN_LimitPointOf")),
        @readable.Thm("limit_point_of_DEF", () => thm_store.get("limit_point_of_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
      ],
    ),
  ))
}

///|
/// LIMPT_SUBSET
fn step_674() -> Unit raise {
  thm_store.set("LIMPT_SUBSET", @readable.prove(
    "∀ x : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, limit_point_of(x, s) && SUBSET(s, t) → limit_point_of(x, t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("limit_point_of_DEF", () => thm_store.get("limit_point_of_DEF")),
        @readable.Thm("LimptSubset", () => thm_store.get("LimptSubset")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
      ],
    ),
  ))
}

///|
/// CLOSED_LIMPT
fn step_675() -> Unit raise {
  thm_store.set("CLOSED_LIMPT", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closed(s) == (∀ x : Cart[Real, _], limit_point_of(x, s) → IN(x, s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
        @readable.Thm("limit_point_of_DEF", () => thm_store.get("limit_point_of_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ClosedLimpt", () => thm_store.get("ClosedLimpt")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
      ],
    ),
  ))
}

///|
/// LIMPT_EMPTY
fn step_676() -> Unit raise {
  thm_store.set("LIMPT_EMPTY", @readable.prove(
    "∀ x : Cart[Real, _], !limit_point_of(x, {})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
        @readable.Thm("limit_point_of_DEF", () => thm_store.get("limit_point_of_DEF")),
        @readable.Rule(@equal.gsym, @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))),
        @readable.Thm("LimptEmpty", () => thm_store.get("LimptEmpty")),
      ],
    ),
  ))
}

///|
/// NO_LIMIT_POINT_IMP_CLOSED
fn step_678() -> Unit raise {
  thm_store.set("NO_LIMIT_POINT_IMP_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, !(∃ x : Cart[Real, _], limit_point_of(x, s)) → closed(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
        @readable.Thm("limit_point_of_DEF", () => thm_store.get("limit_point_of_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("NoLimitPointImpClosed", () => thm_store.get("NoLimitPointImpClosed")),
        @readable.Thm("NOT_EXISTS_THM", () => @class.thm("NOT_EXISTS_THM")),
        @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
      ],
    ),
  ))
}

///|
/// LIMIT_POINT_UNION
fn step_680() -> Unit raise {
  thm_store.set("LIMIT_POINT_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, ∀ x : Cart[Real, _], limit_point_of(x, UNION(s, t)) == (limit_point_of(x, s) || limit_point_of(x, t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
        @readable.Thm("limit_point_of_DEF", () => thm_store.get("limit_point_of_DEF")),
        @readable.Thm("LimitPointUnion", () => thm_store.get("LimitPointUnion")),
        @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
        @readable.Thm("IN_UNION", () => @sets.thm("IN_UNION")),
      ],
    ),
  ))
}

///|
/// LimitPointOf_euclidean
fn step_681() -> Unit raise {
  thm_store.set("LimitPointOf_euclidean", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, LimitPointOf(euclidean, s) == {(x : Cart[Real, _]) | limit_point_of(x, s)}",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
        @readable.Thm("limit_point_of_DEF", () => thm_store.get("limit_point_of_DEF")),
        @readable.Thm("LimitPointOf", () => thm_store.get("LimitPointOf")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
        @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
      ],
    ),
  ))
}

///|
/// interior_DEF
fn step_682() -> Unit raise {
  thm_store.set("interior_DEF", @readable.newdefinition("(interior : ((Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool) == Interior(euclidean)"))
}

///|
/// interior
fn step_683() -> Unit raise {
  thm_store.set("interior", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, interior(s) == {(x : Cart[Real, _]) | ∃ t : (Cart[Real, _]) -> Bool, open(t) && IN(x, t) && SUBSET(t, s)}",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("Interior_DEF", () => thm_store.get("Interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
      ],
    ),
  ))
}

///|
/// INTERIOR_EQ
fn step_685() -> Unit raise {
  thm_store.set("INTERIOR_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, (interior(s) == s) == open(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("InteriorEq", () => thm_store.get("InteriorEq")),
        @readable.Thm("EQ_SYM_EQ", () => @theorems.thm("EQ_SYM_EQ")),
      ],
    ),
  ))
}

///|
/// INTERIOR_OPEN
fn step_686() -> Unit raise {
  thm_store.set("INTERIOR_OPEN", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, open(s) → interior(s) == s",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("InteriorOpen", () => thm_store.get("InteriorOpen")),
      ],
    ),
  ))
}

///|
/// INTERIOR_EMPTY
fn step_687() -> Unit raise {
  thm_store.set("INTERIOR_EMPTY", @readable.prove(
    "(interior : ((Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool)(({} : (Cart[Real, _]) -> Bool)) == ({} : (Cart[Real, _]) -> Bool)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("InteriorEmpty", () => thm_store.get("InteriorEmpty")),
      ],
    ),
  ))
}

///|
/// INTERIOR_UNIV
fn step_689() -> Unit raise {
  thm_store.set("INTERIOR_UNIV", @readable.prove(
    "(interior : ((Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool)((UNIV : (Cart[Real, _]) -> Bool)) == (UNIV : (Cart[Real, _]) -> Bool)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("InteriorUniv", () => thm_store.get("InteriorUniv")),
      ],
    ),
  ))
}

///|
/// OPEN_INTERIOR
fn step_690() -> Unit raise {
  thm_store.set("OPEN_INTERIOR", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, open(interior(s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OpenInterior", () => thm_store.get("OpenInterior")),
      ],
    ),
  ))
}

///|
/// INTERIOR_INTERIOR
fn step_691() -> Unit raise {
  thm_store.set("INTERIOR_INTERIOR", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, interior(interior(s)) == interior(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("InteriorInterior", () => thm_store.get("InteriorInterior")),
      ],
    ),
  ))
}

///|
/// INTERIOR_SUBSET
fn step_692() -> Unit raise {
  thm_store.set("INTERIOR_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, SUBSET(interior(s), s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("InteriorSubset", () => thm_store.get("InteriorSubset")),
      ],
    ),
  ))
}

///|
/// SUBSET_INTERIOR
fn step_693() -> Unit raise {
  thm_store.set("SUBSET_INTERIOR", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, t) → SUBSET(interior(s), interior(t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("SubsetInterior", () => thm_store.get("SubsetInterior")),
      ],
    ),
  ))
}

///|
/// INTERIOR_MAXIMAL
fn step_694() -> Unit raise {
  thm_store.set("INTERIOR_MAXIMAL", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(t, s) && open(t) → SUBSET(t, interior(s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("InteriorMaximal", () => thm_store.get("InteriorMaximal")),
      ],
    ),
  ))
}

///|
/// INTERIOR_MAXIMAL_EQ
fn step_695() -> Unit raise {
  thm_store.set("INTERIOR_MAXIMAL_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) → SUBSET(s, interior(t)) == SUBSET(s, t)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("InteriorMaximalEq", () => thm_store.get("InteriorMaximalEq")),
      ],
    ),
  ))
}

///|
/// INTERIOR_UNIQUE
fn step_697() -> Unit raise {
  thm_store.set("INTERIOR_UNIQUE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(t, s) && open(t) && (∀ t' : (Cart[Real, _]) -> Bool, SUBSET(t', s) && open(t') → SUBSET(t', t)) → interior(s) == t",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("InteriorUnique", () => thm_store.get("InteriorUnique")),
      ],
    ),
  ))
}

///|
/// IN_INTERIOR
fn step_698() -> Unit raise {
  thm_store.set("IN_INTERIOR", @readable.prove(
    "∀ x : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, IN(x, interior(s)) == (∃ e : Real, real_of_num(0) < e && SUBSET(ball((x, e)), s))",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
            @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
            @readable.Thm("IN_Interior", () => thm_store.get("IN_Interior")),
            @readable.Rule(@equal.gsym, @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN"))),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("OPEN_CONTAINS_BALL", () => thm_store.get("OPEN_CONTAINS_BALL")),
            @readable.Thm("SUBSET_TRANS", () => @sets.thm("SUBSET_TRANS")),
            @readable.Thm("CENTRE_IN_BALL", () => thm_store.get("CENTRE_IN_BALL")),
            @readable.Thm("OPEN_BALL", () => thm_store.get("OPEN_BALL")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OPEN_SUBSET_INTERIOR
fn step_699() -> Unit raise {
  thm_store.set("OPEN_SUBSET_INTERIOR", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) → SUBSET(s, interior(t)) == SUBSET(s, t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("OpenSubsetInterior", () => thm_store.get("OpenSubsetInterior")),
      ],
    ),
  ))
}

///|
/// INTERIOR_INTER
fn step_700() -> Unit raise {
  thm_store.set("INTERIOR_INTER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, interior(INTER(s, t)) == INTER(interior(s), interior(t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("InteriorInter", () => thm_store.get("InteriorInter")),
      ],
    ),
  ))
}

///|
/// INTERIOR_FINITE_INTERS
fn step_701() -> Unit raise {
  thm_store.set("INTERIOR_FINITE_INTERS#v1", @readable.prove(
    "∀ s : ((Cart[Real, _]) -> Bool) -> Bool, FINITE(s) → interior(INTERS(s)) == INTERS(IMAGE(interior, s))",
    @readable.steps(
      [
        @readable.intro_tac("forall s, H1"),
        @readable.assuming(
          "!(s == {})",
          "sNonempty",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("INTERS_0", () => @sets.thm("INTERS_0")),
              @readable.Thm("IMAGE_CLAUSES", () => @sets.thm("IMAGE_CLAUSES")),
              @readable.Thm("INTERIOR_UNIV", () => thm_store.get("INTERIOR_UNIV")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
            @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            @readable.Label("H1"),
            @readable.Label("sNonempty"),
            @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
            @readable.Thm("InteriorFiniteInters", () => thm_store.get("InteriorFiniteInters")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// INTERIOR_FINITE_INTERS
fn step_704() -> Unit raise {
  thm_store.set("INTERIOR_FINITE_INTERS", @readable.prove(
    "∀ s : ((Cart[Real, _]) -> Bool) -> Bool, FINITE(s) → interior(INTERS(s)) == INTERS(IMAGE(interior, s))",
    @readable.steps(
      [
        @readable.intro_tac("forall s, H1"),
        @readable.assuming(
          "s == {}",
          "sEmpty",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
              @readable.Label("H1"),
              @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
              @readable.Thm("InteriorFiniteInters", () => thm_store.get("InteriorFiniteInters")),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("INTERS_0", () => @sets.thm("INTERS_0")),
            @readable.Thm("IMAGE_CLAUSES", () => @sets.thm("IMAGE_CLAUSES")),
            @readable.Label("sEmpty"),
            @readable.Thm("INTERIOR_UNIV", () => thm_store.get("INTERIOR_UNIV")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// INTERIOR_INTERS_SUBSET
fn step_705() -> Unit raise {
  thm_store.set("INTERIOR_INTERS_SUBSET", @readable.prove(
    "∀ f : ((Cart[Real, _]) -> Bool) -> Bool, SUBSET(interior(INTERS(f)), INTERS(IMAGE(interior, f)))",
    @readable.steps(
      [
        @readable.intro_tac("forall f"),
        @readable.assuming(
          "f == {}",
          "fEmpty",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
              @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
              @readable.Thm("InteriorIntersSubset", () => thm_store.get("InteriorIntersSubset")),
            ],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("INTERS_0", () => @sets.thm("INTERS_0")),
            @readable.Thm("IMAGE_CLAUSES", () => @sets.thm("IMAGE_CLAUSES")),
            @readable.Prev,
            @readable.Thm("INTERIOR_UNIV", () => thm_store.get("INTERIOR_UNIV")),
            @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// UNION_INTERIOR_SUBSET
fn step_707() -> Unit raise {
  thm_store.set("UNION_INTERIOR_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(UNION(interior(s), interior(t)), interior(UNION(s, t)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("UnionInteriorSubset", () => thm_store.get("UnionInteriorSubset")),
      ],
    ),
  ))
}

///|
/// INTERIOR_EQ_EMPTY
fn step_709() -> Unit raise {
  thm_store.set("INTERIOR_EQ_EMPTY", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, (interior(s) == {}) == (∀ t : (Cart[Real, _]) -> Bool, open(t) && SUBSET(t, s) → t == {})",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("InteriorEqEmpty", () => thm_store.get("InteriorEqEmpty")),
      ],
    ),
  ))
}

///|
/// INTERIOR_EQ_EMPTY_ALT
fn step_710() -> Unit raise {
  thm_store.set("INTERIOR_EQ_EMPTY_ALT", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, (interior(s) == {}) == (∀ t : (Cart[Real, _]) -> Bool, open(t) && !(t == {}) → !(DIFF(t, s) == {}))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("InteriorEqEmptyAlt", () => thm_store.get("InteriorEqEmptyAlt")),
      ],
    ),
  ))
}

///|
/// INTERIOR_UNIONS_OPEN_SUBSETS
fn step_711() -> Unit raise {
  thm_store.set("INTERIOR_UNIONS_OPEN_SUBSETS", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, UNIONS({(t : (Cart[Real, _]) -> Bool) | open(t) && SUBSET(t, s)}) == interior(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("InteriorUnionsOpenSubsets", () => thm_store.get("InteriorUnionsOpenSubsets")),
      ],
    ),
  ))
}

///|
/// closure_DEF
fn step_713() -> Unit raise {
  thm_store.set("closure_DEF", @readable.newdefinition("(closure : ((Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool) == Closure(euclidean)"))
}

///|
/// closure
fn step_714() -> Unit raise {
  thm_store.set("closure", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closure(s) == UNION(s, {(x : Cart[Real, _]) | limit_point_of(x, s)})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("LimitPointOf_euclidean", () => thm_store.get("LimitPointOf_euclidean")),
        @readable.Thm("Closure_THM", () => thm_store.get("Closure_THM")),
      ],
    ),
  ))
}

///|
/// CLOSURE_INTERIOR
fn step_717() -> Unit raise {
  thm_store.set("CLOSURE_INTERIOR", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closure(s) == DIFF(UNIV, interior(DIFF(UNIV, s)))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ),
            @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
          ],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
            @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            @readable.Thm("ClosureInterior", () => thm_store.get("ClosureInterior")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// INTERIOR_CLOSURE
fn step_718() -> Unit raise {
  thm_store.set("INTERIOR_CLOSURE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, interior(s) == DIFF(UNIV, closure(DIFF(UNIV, s)))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ),
            @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
          ],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
            @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            @readable.Thm("InteriorClosure", () => thm_store.get("InteriorClosure")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CLOSED_CLOSURE
fn step_719() -> Unit raise {
  thm_store.set("CLOSED_CLOSURE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closed(closure(s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosedClosure", () => thm_store.get("ClosedClosure")),
      ],
    ),
  ))
}

///|
/// CLOSURE_SUBSET
fn step_720() -> Unit raise {
  thm_store.set("CLOSURE_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, SUBSET(s, closure(s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureSubset", () => thm_store.get("ClosureSubset")),
      ],
    ),
  ))
}

///|
/// SUBSET_CLOSURE
fn step_721() -> Unit raise {
  thm_store.set("SUBSET_CLOSURE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, t) → SUBSET(closure(s), closure(t))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("SubsetClosure", () => thm_store.get("SubsetClosure")),
      ],
    ),
  ))
}

///|
/// CLOSURE_HULL
fn step_722() -> Unit raise {
  thm_store.set("CLOSURE_HULL", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closure(s) == hull(closed, s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureHull", () => thm_store.get("ClosureHull")),
      ],
    ),
  ))
}

///|
/// CLOSURE_EQ
fn step_723() -> Unit raise {
  thm_store.set("CLOSURE_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, (closure(s) == s) == closed(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureEq", () => thm_store.get("ClosureEq")),
      ],
    ),
  ))
}

///|
/// CLOSURE_CLOSED
fn step_724() -> Unit raise {
  thm_store.set("CLOSURE_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closed(s) → closure(s) == s",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureClosed", () => thm_store.get("ClosureClosed")),
      ],
    ),
  ))
}

///|
/// CLOSURE_CLOSURE
fn step_725() -> Unit raise {
  thm_store.set("CLOSURE_CLOSURE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closure(closure(s)) == closure(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureClosure", () => thm_store.get("ClosureClosure")),
      ],
    ),
  ))
}

///|
/// CLOSURE_UNION
fn step_726() -> Unit raise {
  thm_store.set("CLOSURE_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closure(UNION(s, t)) == UNION(closure(s), closure(t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureUnion", () => thm_store.get("ClosureUnion")),
      ],
    ),
  ))
}

///|
/// CLOSURE_INTER_SUBSET
fn step_727() -> Unit raise {
  thm_store.set("CLOSURE_INTER_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(closure(INTER(s, t)), INTER(closure(s), closure(t)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureInterSubset", () => thm_store.get("ClosureInterSubset")),
      ],
    ),
  ))
}

///|
/// CLOSURE_INTERS_SUBSET
fn step_728() -> Unit raise {
  thm_store.set("CLOSURE_INTERS_SUBSET", @readable.prove(
    "∀ f : ((Cart[Real, _]) -> Bool) -> Bool, SUBSET(closure(INTERS(f)), INTERS(IMAGE(closure, f)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureIntersSubset", () => thm_store.get("ClosureIntersSubset")),
      ],
    ),
  ))
}

///|
/// CLOSURE_MINIMAL
fn step_730() -> Unit raise {
  thm_store.set("CLOSURE_MINIMAL", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, t) && closed(t) → SUBSET(closure(s), t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureMinimal", () => thm_store.get("ClosureMinimal")),
      ],
    ),
  ))
}

///|
/// CLOSURE_MINIMAL_EQ
fn step_731() -> Unit raise {
  thm_store.set("CLOSURE_MINIMAL_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed(t) → SUBSET(closure(s), t) == SUBSET(s, t)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureMinimalEq", () => thm_store.get("ClosureMinimalEq")),
      ],
    ),
  ))
}

///|
/// CLOSURE_UNIQUE
fn step_733() -> Unit raise {
  thm_store.set("CLOSURE_UNIQUE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(s, t) && closed(t) && (∀ t' : (Cart[Real, _]) -> Bool, SUBSET(s, t') && closed(t') → SUBSET(t, t')) → closure(s) == t",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureUnique", () => thm_store.get("ClosureUnique")),
      ],
    ),
  ))
}

///|
/// CLOSURE_EMPTY
fn step_735() -> Unit raise {
  thm_store.set("CLOSURE_EMPTY", @readable.prove(
    "(closure : ((Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool)(({} : (Cart[Real, _]) -> Bool)) == ({} : (Cart[Real, _]) -> Bool)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureEmpty", () => thm_store.get("ClosureEmpty")),
      ],
    ),
  ))
}

///|
/// CLOSURE_UNIV
fn step_736() -> Unit raise {
  thm_store.set("CLOSURE_UNIV", @readable.prove(
    "(closure : ((Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool)((UNIV : (Cart[Real, _]) -> Bool)) == (UNIV : (Cart[Real, _]) -> Bool)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureUniv", () => thm_store.get("ClosureUniv")),
      ],
    ),
  ))
}

///|
/// CLOSURE_UNIONS
fn step_737() -> Unit raise {
  thm_store.set("CLOSURE_UNIONS", @readable.prove(
    "∀ f : ((Cart[Real, _]) -> Bool) -> Bool, FINITE(f) → closure(UNIONS(f)) == UNIONS({closure((s : (Cart[Real, _]) -> Bool)) | IN(s, f)})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureUnions", () => thm_store.get("ClosureUnions")),
      ],
    ),
  ))
}

///|
/// CLOSURE_EQ_EMPTY
fn step_739() -> Unit raise {
  thm_store.set("CLOSURE_EQ_EMPTY", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, (closure(s) == {}) == (s == {})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("ClosureEqEmpty", () => thm_store.get("ClosureEqEmpty")),
      ],
    ),
  ))
}

///|
/// CLOSURE_SUBSET_EQ
fn step_741() -> Unit raise {
  thm_store.set("CLOSURE_SUBSET_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, SUBSET(closure(s), s) == closed(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ClosureSubsetEq", () => thm_store.get("ClosureSubsetEq")),
      ],
    ),
  ))
}

///|
/// OPEN_INTER_CLOSURE_EQ_EMPTY
fn step_742() -> Unit raise {
  thm_store.set("OPEN_INTER_CLOSURE_EQ_EMPTY", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) → (INTER(s, closure(t)) == {}) == (INTER(s, t) == {})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OpenInterClosureEqEmpty", () => thm_store.get("OpenInterClosureEqEmpty")),
      ],
    ),
  ))
}

///|
/// OPEN_INTER_CLOSURE_SUBSET
fn step_743() -> Unit raise {
  thm_store.set("OPEN_INTER_CLOSURE_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) → SUBSET(INTER(s, closure(t)), closure(INTER(s, t)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("OpenInterClosureSubset", () => thm_store.get("OpenInterClosureSubset")),
      ],
    ),
  ))
}

///|
/// CLOSURE_OPEN_INTER_SUPERSET
fn step_744() -> Unit raise {
  thm_store.set("CLOSURE_OPEN_INTER_SUPERSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) && SUBSET(s, closure(t)) → closure(INTER(s, t)) == closure(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("ClosureOpenInterSuperset", () => thm_store.get("ClosureOpenInterSuperset")),
      ],
    ),
  ))
}

///|
/// CLOSURE_COMPLEMENT
fn step_746() -> Unit raise {
  thm_store.set("CLOSURE_COMPLEMENT", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closure(DIFF(UNIV, s)) == DIFF(UNIV, interior(s))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ),
            @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
          ],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
            @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            @readable.Thm("ClosureComplement", () => thm_store.get("ClosureComplement")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// INTERIOR_COMPLEMENT
fn step_747() -> Unit raise {
  thm_store.set("INTERIOR_COMPLEMENT", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, interior(DIFF(UNIV, s)) == DIFF(UNIV, closure(s))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            ),
            @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
          ],
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
            @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            @readable.Thm("InteriorComplement", () => thm_store.get("InteriorComplement")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_INTERMEDIATE_CLOSURE
fn step_748() -> Unit raise {
  thm_store.set("CONNECTED_INTERMEDIATE_CLOSURE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, connected(s) && SUBSET(s, t) && SUBSET(t, closure(s)) → connected(t)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm(
          "ConnectedIntermediateClosure",
          () => thm_store.get("ConnectedIntermediateClosure"),
        ),
      ],
    ),
  ))
}

///|
/// CONNECTED_CLOSURE
fn step_749() -> Unit raise {
  thm_store.set("CONNECTED_CLOSURE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, connected(s) → connected(closure(s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("ConnectedClosure", () => thm_store.get("ConnectedClosure")),
      ],
    ),
  ))
}

///|
/// CONNECTED_UNION_STRONG
fn step_751() -> Unit raise {
  thm_store.set("CONNECTED_UNION_STRONG", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, connected(s) && connected(t) && !(INTER(closure(s), t) == {}) → connected(UNION(s, t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("ConnectedUnionStrong", () => thm_store.get("ConnectedUnionStrong")),
      ],
    ),
  ))
}

///|
/// INTERIOR_DIFF
fn step_753() -> Unit raise {
  thm_store.set("INTERIOR_DIFF", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, interior(DIFF(s, t)) == DIFF(interior(s), closure(t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("InteriorDiff", () => thm_store.get("InteriorDiff")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_LIMPT
fn step_755() -> Unit raise {
  thm_store.set("CLOSED_IN_LIMPT", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, t), s) == (SUBSET(s, t) && (∀ x : Cart[Real, _], limit_point_of(x, s) && IN(x, t) → IN(x, s)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("limit_point_of_DEF", () => thm_store.get("limit_point_of_DEF")),
        @readable.Thm("ClosedInLimpt_ALT", () => thm_store.get("ClosedInLimpt_ALT")),
      ],
    ),
  ))
}

///|
/// CLOSED_IN_INTER_CLOSURE
fn step_757() -> Unit raise {
  thm_store.set("CLOSED_IN_INTER_CLOSURE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed_in(subtopology(euclidean, s), t) == (INTER(s, closure(t)) == t)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("limit_point_of_DEF", () => thm_store.get("limit_point_of_DEF")),
        @readable.Thm("ClosedInInterClosure", () => thm_store.get("ClosedInInterClosure")),
      ],
    ),
  ))
}

///|
/// INTERIOR_CLOSURE_IDEMP
fn step_759() -> Unit raise {
  thm_store.set("INTERIOR_CLOSURE_IDEMP", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, interior(closure(interior(closure(s)))) == interior(closure(s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("InteriorClosureIdemp", () => thm_store.get("InteriorClosureIdemp")),
      ],
    ),
  ))
}

///|
/// CLOSURE_INTERIOR_IDEMP
fn step_760() -> Unit raise {
  thm_store.set("CLOSURE_INTERIOR_IDEMP", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closure(interior(closure(interior(s)))) == closure(interior(s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("ClosureInteriorIdemp", () => thm_store.get("ClosureInteriorIdemp")),
      ],
    ),
  ))
}

///|
/// INTERIOR_CLOSED_UNION_EMPTY_INTERIOR
fn step_762() -> Unit raise {
  thm_store.set("INTERIOR_CLOSED_UNION_EMPTY_INTERIOR", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed(s) && interior(t) == {} → interior(UNION(s, t)) == interior(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm(
          "InteriorClosedUnionEmptyInterior",
          () => thm_store.get("InteriorClosedUnionEmptyInterior"),
        ),
      ],
    ),
  ))
}

///|
/// INTERIOR_UNION_EQ_EMPTY
fn step_763() -> Unit raise {
  thm_store.set("INTERIOR_UNION_EQ_EMPTY", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed(s) || closed(t) → (interior(UNION(s, t)) == {}) == (interior(s) == {} && interior(t) == {})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("InteriorUnionEqEmpty", () => thm_store.get("InteriorUnionEqEmpty")),
      ],
    ),
  ))
}

///|
/// NOWHERE_DENSE_UNION
fn step_764() -> Unit raise {
  thm_store.set("NOWHERE_DENSE_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, (interior(closure(UNION(s, t))) == {}) == (interior(closure(s)) == {} && interior(closure(t)) == {})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("NowhereDenseUnion", () => thm_store.get("NowhereDenseUnion")),
      ],
    ),
  ))
}

///|
/// NOWHERE_DENSE
fn step_766() -> Unit raise {
  thm_store.set("NOWHERE_DENSE", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, (interior(closure(s)) == {}) == (∀ t : (Cart[Real, _]) -> Bool, open(t) && !(t == {}) → (∃ u : (Cart[Real, _]) -> Bool, open(u) && !(u == {}) && SUBSET(u, t) && INTER(u, s) == {}))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("NowhereDense", () => thm_store.get("NowhereDense")),
      ],
    ),
  ))
}

///|
/// INTERIOR_CLOSURE_INTER_OPEN
fn step_768() -> Unit raise {
  thm_store.set("INTERIOR_CLOSURE_INTER_OPEN", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, open(s) && open(t) → interior(closure(INTER(s, t))) == INTER(interior(closure(s)), interior(closure(t)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("InteriorClosureInterOpen", () => thm_store.get("InteriorClosureInterOpen")),
      ],
    ),
  ))
}

///|
/// CLOSURE_INTERIOR_UNION_CLOSED
fn step_769() -> Unit raise {
  thm_store.set("CLOSURE_INTERIOR_UNION_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closed(s) && closed(t) → closure(interior(UNION(s, t))) == UNION(closure(interior(s)), closure(interior(t)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("ClosureInteriorUnionClosed", () => thm_store.get("ClosureInteriorUnionClosed")),
      ],
    ),
  ))
}

///|
/// REGULAR_OPEN_INTER
fn step_770() -> Unit raise {
  thm_store.set("REGULAR_OPEN_INTER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, interior(closure(s)) == s && interior(closure(t)) == t → interior(closure(INTER(s, t))) == INTER(s, t)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("RegularOpenInter", () => thm_store.get("RegularOpenInter")),
      ],
    ),
  ))
}

///|
/// REGULAR_CLOSED_UNION
fn step_772() -> Unit raise {
  thm_store.set("REGULAR_CLOSED_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, closure(interior(s)) == s && closure(interior(t)) == t → closure(interior(UNION(s, t))) == UNION(s, t)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("RegularClosedUnion", () => thm_store.get("RegularClosedUnion")),
      ],
    ),
  ))
}

///|
/// DIFF_CLOSURE_SUBSET
fn step_774() -> Unit raise {
  thm_store.set("DIFF_CLOSURE_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(DIFF(closure(s), closure(t)), closure(DIFF(s, t)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("DiffClosureSubset", () => thm_store.get("DiffClosureSubset")),
      ],
    ),
  ))
}

///|
/// frontier_DEF
fn step_776() -> Unit raise {
  thm_store.set("frontier_DEF", @readable.newdefinition("(frontier : ((Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool) == Frontier(euclidean)"))
}

///|
/// frontier
fn step_777() -> Unit raise {
  thm_store.set("frontier", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, frontier(s) == DIFF(closure(s), interior(s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("Frontier_THM", () => thm_store.get("Frontier_THM")),
      ],
    ),
  ))
}

///|
/// FRONTIER_CLOSED
fn step_779() -> Unit raise {
  thm_store.set("FRONTIER_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closed(frontier(s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("FrontierClosed", () => thm_store.get("FrontierClosed")),
      ],
    ),
  ))
}

///|
/// FRONTIER_CLOSURES
fn step_780() -> Unit raise {
  thm_store.set("FRONTIER_CLOSURES", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, frontier(s) == INTER(closure(s), closure(DIFF(UNIV, s)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("FrontierClosures", () => thm_store.get("FrontierClosures")),
      ],
    ),
  ))
}

///|
/// FRONTIER_STRADDLE
fn step_781() -> Unit raise {
  thm_store.set("FRONTIER_STRADDLE", @readable.prove(
    "∀ a : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, IN(a, frontier(s)) == (∀ e : Real, real_of_num(0) < e → (∃ x : Cart[Real, _], IN(x, s) && distance((a, x)) < e) && (∃ x : Cart[Real, _], !IN(x, s) && distance((a, x)) < e))",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
            @readable.Thm("IN_UNIV", () => @sets.thm("IN_UNIV")),
            @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
            @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
            @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
            @readable.Thm("FrontierStraddle", () => thm_store.get("FrontierStraddle")),
            @readable.Rule(@equal.gsym, @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN"))),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("IN_BALL", () => thm_store.get("IN_BALL")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("OPEN_CONTAINS_BALL", () => thm_store.get("OPEN_CONTAINS_BALL")),
            @readable.Thm("CENTRE_IN_BALL", () => thm_store.get("CENTRE_IN_BALL")),
            @readable.Thm("OPEN_BALL", () => thm_store.get("OPEN_BALL")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FRONTIER_SUBSET_CLOSED
fn step_782() -> Unit raise {
  thm_store.set("FRONTIER_SUBSET_CLOSED", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closed(s) → SUBSET(frontier(s), s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("FrontierSubsetClosed", () => thm_store.get("FrontierSubsetClosed")),
      ],
    ),
  ))
}

///|
/// FRONTIER_EMPTY
fn step_783() -> Unit raise {
  thm_store.set("FRONTIER_EMPTY", @readable.prove(
    "(frontier : ((Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool)(({} : (Cart[Real, _]) -> Bool)) == ({} : (Cart[Real, _]) -> Bool)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("FrontierEmpty", () => thm_store.get("FrontierEmpty")),
      ],
    ),
  ))
}

///|
/// FRONTIER_UNIV
fn step_785() -> Unit raise {
  thm_store.set("FRONTIER_UNIV", @readable.prove(
    "(frontier : ((Cart[Real, _]) -> Bool, Cart[Real, _]) -> Bool)((UNIV : (Cart[Real, _]) -> Bool)) == ({} : (Cart[Real, _]) -> Bool)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("FrontierUniv", () => thm_store.get("FrontierUniv")),
      ],
    ),
  ))
}

///|
/// FRONTIER_SUBSET_EQ
fn step_787() -> Unit raise {
  thm_store.set("FRONTIER_SUBSET_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, SUBSET(frontier(s), s) == closed(s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("FrontierSubsetEq", () => thm_store.get("FrontierSubsetEq")),
      ],
    ),
  ))
}

///|
/// FRONTIER_COMPLEMENT
fn step_788() -> Unit raise {
  thm_store.set("FRONTIER_COMPLEMENT", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, frontier(DIFF(UNIV, s)) == frontier(s)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("FrontierComplement", () => thm_store.get("FrontierComplement")),
      ],
    ),
  ))
}

///|
/// FRONTIER_DISJOINT_EQ
fn step_789() -> Unit raise {
  thm_store.set("FRONTIER_DISJOINT_EQ", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, (INTER(frontier(s), s) == {}) == open(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("FrontierDisjointEq", () => thm_store.get("FrontierDisjointEq")),
      ],
    ),
  ))
}

///|
/// FRONTIER_INTER_SUBSET
fn step_791() -> Unit raise {
  thm_store.set("FRONTIER_INTER_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(frontier(INTER(s, t)), UNION(frontier(s), frontier(t)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("FrontierInterSubset", () => thm_store.get("FrontierInterSubset")),
      ],
    ),
  ))
}

///|
/// FRONTIER_UNION_SUBSET
fn step_792() -> Unit raise {
  thm_store.set("FRONTIER_UNION_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(frontier(UNION(s, t)), UNION(frontier(s), frontier(t)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("FrontierUnionSubset", () => thm_store.get("FrontierUnionSubset")),
      ],
    ),
  ))
}

///|
/// FRONTIER_INTERIORS
fn step_793() -> Unit raise {
  thm_store.set("FRONTIER_INTERIORS", @readable.prove(
    "frontier((s : (Cart[Real, _]) -> Bool)) == DIFF(DIFF(UNIV, interior(s)), interior(DIFF(UNIV, s)))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("FrontierInteriors", () => thm_store.get("FrontierInteriors")),
      ],
    ),
  ))
}

///|
/// FRONTIER_FRONTIER_SUBSET
fn step_794() -> Unit raise {
  thm_store.set("FRONTIER_FRONTIER_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, SUBSET(frontier(frontier(s)), frontier(s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("FrontierFrontierSubset", () => thm_store.get("FrontierFrontierSubset")),
      ],
    ),
  ))
}

///|
/// INTERIOR_FRONTIER
fn step_796() -> Unit raise {
  thm_store.set("INTERIOR_FRONTIER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, interior(frontier(s)) == DIFF(interior(closure(s)), closure(interior(s)))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("InteriorFrontier", () => thm_store.get("InteriorFrontier")),
      ],
    ),
  ))
}

///|
/// INTERIOR_FRONTIER_EMPTY
fn step_797() -> Unit raise {
  thm_store.set("INTERIOR_FRONTIER_EMPTY", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, open(s) || closed(s) → interior(frontier(s)) == {}",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("InteriorFrontierEmpty", () => thm_store.get("InteriorFrontierEmpty")),
      ],
    ),
  ))
}

///|
/// UNION_FRONTIER
fn step_798() -> Unit raise {
  thm_store.set("UNION_FRONTIER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, UNION(frontier(s), frontier(t)) == UNION(frontier(UNION(s, t)), UNION(frontier(INTER(s, t)), INTER(frontier(s), frontier(t))))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("UnionFrontier", () => thm_store.get("UnionFrontier")),
      ],
    ),
  ))
}

///|
/// CONNECTED_INTER_FRONTIER
fn step_800() -> Unit raise {
  thm_store.set("CONNECTED_INTER_FRONTIER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, connected(s) && !(INTER(s, t) == {}) && !(DIFF(s, t) == {}) → !(INTER(s, frontier(t)) == {})",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("connected_DEF", () => thm_store.get("connected_DEF")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("ConnectedInterFrontier", () => thm_store.get("ConnectedInterFrontier")),
      ],
    ),
  ))
}

///|
/// INTERIOR_CLOSED_EQ_EMPTY_AS_FRONTIER
fn step_802() -> Unit raise {
  thm_store.set("INTERIOR_CLOSED_EQ_EMPTY_AS_FRONTIER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, (closed(s) && interior(s) == {}) == (∃ t : (Cart[Real, _]) -> Bool, open(t) && s == frontier(t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("CLOSED_IN", () => thm_store.get("CLOSED_IN")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("OPEN_IN", () => thm_store.get("OPEN_IN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm(
          "InteriorClosedEqEmptyAsFrontier",
          () => thm_store.get("InteriorClosedEqEmptyAsFrontier"),
        ),
      ],
    ),
  ))
}

///|
/// FRONTIER_UNION
fn step_804() -> Unit raise {
  thm_store.set("FRONTIER_UNION", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, INTER(closure(s), closure(t)) == {} → frontier(UNION(s, t)) == UNION(frontier(s), frontier(t))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("FrontierUnion", () => thm_store.get("FrontierUnion")),
      ],
    ),
  ))
}

///|
/// CLOSURE_UNION_FRONTIER
fn step_806() -> Unit raise {
  thm_store.set("CLOSURE_UNION_FRONTIER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, closure(s) == UNION(s, frontier(s))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("ClosureUnionFrontier", () => thm_store.get("ClosureUnionFrontier")),
      ],
    ),
  ))
}

///|
/// FRONTIER_INTERIOR_SUBSET
fn step_808() -> Unit raise {
  thm_store.set("FRONTIER_INTERIOR_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, SUBSET(frontier(interior(s)), frontier(s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("FrontierInteriorSubset", () => thm_store.get("FrontierInteriorSubset")),
      ],
    ),
  ))
}

///|
/// FRONTIER_CLOSURE_SUBSET
fn step_810() -> Unit raise {
  thm_store.set("FRONTIER_CLOSURE_SUBSET", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, SUBSET(frontier(closure(s)), frontier(s))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("FrontierClosureSubset", () => thm_store.get("FrontierClosureSubset")),
      ],
    ),
  ))
}

///|
/// SET_DIFF_FRONTIER
fn step_812() -> Unit raise {
  thm_store.set("SET_DIFF_FRONTIER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, DIFF(s, frontier(s)) == interior(s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("interior_DEF", () => thm_store.get("interior_DEF")),
        @readable.Thm("SetDiffFrontier", () => thm_store.get("SetDiffFrontier")),
      ],
    ),
  ))
}

///|
/// FRONTIER_INTER_SUBSET_INTER
fn step_814() -> Unit raise {
  thm_store.set("FRONTIER_INTER_SUBSET_INTER", @readable.prove(
    "∀ s : (Cart[Real, _]) -> Bool, ∀ t : (Cart[Real, _]) -> Bool, SUBSET(frontier(INTER(s, t)), UNION(INTER(closure(s), frontier(t)), INTER(frontier(s), closure(t))))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SUBSET_UNIV", () => @sets.thm("SUBSET_UNIV")),
        @readable.Thm("TOPSPACE_EUCLIDEAN", () => thm_store.get("TOPSPACE_EUCLIDEAN")),
        @readable.Thm("frontier_DEF", () => thm_store.get("frontier_DEF")),
        @readable.Thm("closure_DEF", () => thm_store.get("closure_DEF")),
        @readable.Thm("FrontierInterSubsetInter", () => thm_store.get("FrontierInterSubsetInter")),
      ],
    ),
  ))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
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
  step_21()
  step_22()
  step_23()
  step_24()
  step_29()
  step_31()
  step_32()
  step_34()
  step_35()
  step_36()
  step_41()
  step_45()
  step_49()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_60()
  step_61()
  step_71()
  step_74()
  step_75()
  step_77()
  step_81()
  step_85()
  step_88()
  step_93()
  step_98()
  step_100()
  step_104()
  step_106()
  step_108()
  step_111()
  step_116()
  step_117()
  step_129()
  step_134()
  step_136()
  step_138()
  step_140()
  step_144()
  step_145()
  step_147()
  step_149()
  step_150()
  step_151()
  step_152()
  step_153()
  step_155()
  step_156()
  step_157()
  step_159()
  step_160()
  step_161()
  step_162()
  step_163()
  step_164()
  step_165()
  step_166()
  step_168()
  step_171()
  step_172()
  step_173()
  step_177()
  step_178()
  step_180()
  step_181()
  step_182()
  step_185()
  step_188()
  step_189()
  step_190()
  step_191()
  step_193()
  step_196()
  step_199()
  step_202()
  step_204()
  step_206()
  step_208()
  step_210()
  step_215()
  step_216()
  step_217()
  step_219()
  step_221()
  step_227()
  step_229()
  step_233()
  step_238()
  step_241()
  step_245()
  step_248()
  step_253()
  step_255()
  step_256()
  step_258()
  step_259()
  step_261()
  step_266()
  step_267()
  step_269()
  step_270()
  step_272()
  step_275()
  step_276()
  step_278()
  step_280()
  step_282()
  step_284()
  step_286()
  step_288()
  step_289()
  step_291()
  step_292()
  step_294()
  step_295()
  step_296()
  step_298()
  step_299()
  step_300()
  step_305()
  step_308()
  step_309()
  step_311()
  step_312()
  step_314()
  step_316()
  step_317()
  step_319()
  step_320()
  step_322()
  step_324()
  step_326()
  step_327()
  step_328()
  step_331()
  step_332()
  step_334()
  step_338()
  step_340()
  step_342()
  step_346()
  step_348()
  step_350()
  step_351()
  step_353()
  step_355()
  step_356()
  step_357()
  step_358()
  step_362()
  step_363()
  step_364()
  step_368()
  step_370()
  step_372()
  step_374()
  step_375()
  step_378()
  step_379()
  step_380()
  step_382()
  step_386()
  step_387()
  step_388()
  step_390()
  step_391()
  step_393()
  step_394()
  step_397()
  step_398()
  step_400()
  step_403()
  step_406()
  step_410()
  step_411()
  step_413()
  step_415()
  step_416()
  step_418()
  step_420()
  step_421()
  step_422()
  step_424()
  step_425()
  step_427()
  step_430()
  step_433()
  step_434()
  step_435()
  step_439()
  step_442()
  step_444()
  step_446()
  step_448()
  step_449()
  step_451()
  step_453()
  step_455()
  step_458()
  step_460()
  step_463()
  step_465()
  step_466()
  step_467()
  step_469()
  step_470()
  step_471()
  step_473()
  step_474()
  step_476()
  step_477()
  step_478()
  step_479()
  step_481()
  step_484()
  step_487()
  step_488()
  step_493()
  step_496()
  step_497()
  step_502()
  step_504()
  step_505()
  step_506()
  step_508()
  step_510()
  step_511()
  step_512()
  step_514()
  step_515()
  step_516()
  step_517()
  step_519()
  step_521()
  step_523()
  step_524()
  step_525()
  step_526()
  step_528()
  step_530()
  step_531()
  step_532()
  step_534()
  step_536()
  step_540()
  step_547()
  step_549()
  step_550()
  step_551()
  step_554()
  step_555()
  step_557()
  step_558()
  step_559()
  step_561()
  step_562()
  step_564()
  step_566()
  step_568()
  step_570()
  step_572()
  step_574()
  step_578()
  step_581()
  step_584()
  step_586()
  step_587()
  step_589()
  step_590()
  step_591()
  step_593()
  step_594()
  step_596()
  step_598()
  step_600()
  step_611()
  step_612()
  step_615()
  step_616()
  step_617()
  step_618()
  step_619()
  step_621()
  step_623()
  step_625()
  step_628()
  step_629()
  step_630()
  step_632()
  step_634()
  step_635()
  step_637()
  step_638()
  step_639()
  step_641()
  step_643()
  step_644()
  step_646()
  step_647()
  step_648()
  step_650()
  step_652()
  step_653()
  step_654()
  step_656()
  step_658()
  step_660()
  step_662()
  step_663()
  step_665()
  step_667()
  step_668()
  step_670()
  step_671()
  step_672()
  step_674()
  step_675()
  step_676()
  step_678()
  step_680()
  step_681()
  step_682()
  step_683()
  step_685()
  step_686()
  step_687()
  step_689()
  step_690()
  step_691()
  step_692()
  step_693()
  step_694()
  step_695()
  step_697()
  step_698()
  step_699()
  step_700()
  step_701()
  step_704()
  step_705()
  step_707()
  step_709()
  step_710()
  step_711()
  step_713()
  step_714()
  step_717()
  step_718()
  step_719()
  step_720()
  step_721()
  step_722()
  step_723()
  step_724()
  step_725()
  step_726()
  step_727()
  step_728()
  step_730()
  step_731()
  step_733()
  step_735()
  step_736()
  step_737()
  step_739()
  step_741()
  step_742()
  step_743()
  step_744()
  step_746()
  step_747()
  step_748()
  step_749()
  step_751()
  step_753()
  step_755()
  step_757()
  step_759()
  step_760()
  step_762()
  step_763()
  step_764()
  step_766()
  step_768()
  step_769()
  step_770()
  step_772()
  step_774()
  step_776()
  step_777()
  step_779()
  step_780()
  step_781()
  step_782()
  step_783()
  step_785()
  step_787()
  step_788()
  step_789()
  step_791()
  step_792()
  step_793()
  step_794()
  step_796()
  step_797()
  step_798()
  step_800()
  step_802()
  step_804()
  step_806()
  step_808()
  step_810()
  step_812()
  step_814()
}
