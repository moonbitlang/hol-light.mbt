// Translated from upstream RichterHilbertAxiomGeometry/HilbertAxiom_read.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("RichterHilbertAxiomGeometry/HilbertAxiom_read")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:27
fn step_1() -> Unit raise {
  @kernel.new_type("point", 0L)
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:28
fn step_2() -> Unit raise {
  @readable.newconstant("Between", @term_syntax.parse_type("(Point, Point, Point) -> Bool"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:29
fn step_3() -> Unit raise {
  @readable.newconstant("Line", @term_syntax.parse_type("((Point) -> Bool) -> Bool"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:30
fn step_4() -> Unit raise {
  @readable.newconstant("≡", @term_syntax.parse_type("((Point) -> Bool, (Point) -> Bool) -> Bool"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:32
fn step_5() -> Unit raise {
  @readable.parseasinfix("≅", (12L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:33
fn step_6() -> Unit raise {
  @readable.parseasinfix("same_side", (12L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:34
fn step_7() -> Unit raise {
  @readable.parseasinfix("≡", (12L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:35
fn step_8() -> Unit raise {
  @readable.parseasinfix("<__", (12L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:36
fn step_9() -> Unit raise {
  @readable.parseasinfix("<_ang", (12L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:37
fn step_10() -> Unit raise {
  @readable.parseasinfix("suppl", (12L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:38
fn step_11() -> Unit raise {
  @readable.parseasinfix("∉", (11L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:39
fn step_12() -> Unit raise {
  @readable.parseasinfix("∥", (12L, "right"))
}

///|
/// NOTIN
fn step_13() -> Unit raise {
  thm_store.set("NOTIN", @readable.newdefinition("∀ a : _, ∀ l : (_) -> Bool, (NOTIN : (_, (_) -> Bool) -> Bool)(a, l) == !IN(a, l)"))
}

///|
/// INTER_TENSOR
fn step_14() -> Unit raise {
  thm_store.set("INTER_TENSOR", @readable.prove(
    "∀ s : (_) -> Bool, ∀ s' : (_) -> Bool, ∀ t : (_) -> Bool, ∀ t' : (_) -> Bool, SUBSET(s, s') && SUBSET(t, t') → SUBSET(INTER(s, t), INTER(s', t'))",
    @readable.by(@readable.set, []),
  ))
}

///|
/// Interval_DEF
fn step_16() -> Unit raise {
  thm_store.set("Interval_DEF", @readable.newdefinition("∀ A : Point, ∀ B : Point, (Open : ((Point, Point), Point) -> Bool)((A, B)) == {(X : Point) | Between(A, X, B)}"))
}

///|
/// Collinear_DEF
fn step_17() -> Unit raise {
  thm_store.set("Collinear_DEF", @readable.newdefinition("(Collinear : (Point, Point, Point) -> Bool)((A : Point), (B : Point), (C : Point)) == (∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l) && IN(C, l))"))
}

///|
/// SameSide_DEF
fn step_18() -> Unit raise {
  thm_store.set("SameSide_DEF", @readable.newdefinition("(same_side : ((Point, Point), (Point) -> Bool) -> Bool)(((A : Point), (B : Point)), (l : (Point) -> Bool)) == (Line(l) && !(∃ X : Point, IN(X, l) && IN(X, Open((A, B)))))"))
}

///|
/// Ray_DEF
fn step_19() -> Unit raise {
  thm_store.set("Ray_DEF", @readable.newdefinition("∀ A : Point, ∀ B : Point, (ray : (Point, Point, Point) -> Bool)(A, B) == {(X : Point) | !(A == B) && Collinear(A, B, X) && NOTIN(A, Open((X, B)))}"))
}

///|
/// Ordered_DEF
fn step_20() -> Unit raise {
  thm_store.set("Ordered_DEF", @readable.newdefinition("(ordered : (Point, Point, Point, Point) -> Bool)((A : Point), (B : Point), (C : Point), (D : Point)) == (IN(B, Open((A, C))) && IN(B, Open((A, D))) && IN(C, Open((A, D))) && IN(C, Open((B, D))))"))
}

///|
/// InteriorAngle_DEF
fn step_21() -> Unit raise {
  thm_store.set("InteriorAngle_DEF", @readable.newdefinition("∀ A : Point, ∀ O : Point, ∀ B : Point, (int_angle : (Point, Point, Point, Point) -> Bool)(A, O, B) == {(P : Point) | !Collinear(A, O, B) && (∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, Line(a) && IN(O, a) && IN(A, a) && Line(b) && IN(O, b) && IN(B, b) && NOTIN(P, a) && NOTIN(P, b) && same_side((P, B), a) && same_side((P, A), b))}"))
}

///|
/// InteriorTriangle_DEF
fn step_22() -> Unit raise {
  thm_store.set("InteriorTriangle_DEF", @readable.newdefinition("∀ A : Point, ∀ B : Point, ∀ C : Point, (int_triangle : (Point, Point, Point, Point) -> Bool)(A, B, C) == {(P : Point) | IN(P, int_angle(A, B, C)) && IN(P, int_angle(B, C, A)) && IN(P, int_angle(C, A, B))}"))
}

///|
/// Tetralateral_DEF
fn step_23() -> Unit raise {
  thm_store.set("Tetralateral_DEF", @readable.newdefinition("(Tetralateral : (Point, Point, Point, Point) -> Bool)((A : Point), (B : Point), (C : Point), (D : Point)) == (!(A == B) && !(A == C) && !(A == D) && !(B == C) && !(B == D) && !(C == D) && !Collinear(A, B, C) && !Collinear(B, C, D) && !Collinear(C, D, A) && !Collinear(D, A, B))"))
}

///|
/// Quadrilateral_DEF
fn step_24() -> Unit raise {
  thm_store.set("Quadrilateral_DEF", @readable.newdefinition("(Quadrilateral : (Point, Point, Point, Point) -> Bool)((A : Point), (B : Point), (C : Point), (D : Point)) == (Tetralateral(A, B, C, D) && INTER(Open((A, B)), Open((C, D))) == {} && INTER(Open((B, C)), Open((D, A))) == {})"))
}

///|
/// ConvexQuad_DEF
fn step_25() -> Unit raise {
  thm_store.set("ConvexQuad_DEF", @readable.newdefinition("(ConvexQuadrilateral : (Point, Point, Point, Point) -> Bool)((A : Point), (B : Point), (C : Point), (D : Point)) == (Quadrilateral(A, B, C, D) && IN(A, int_angle(B, C, D)) && IN(B, int_angle(C, D, A)) && IN(C, int_angle(D, A, B)) && IN(D, int_angle(A, B, C)))"))
}

///|
/// Segment_DEF
fn step_26() -> Unit raise {
  thm_store.set("Segment_DEF", @readable.newdefinition("(seg : (Point, Point, Point) -> Bool)((A : Point), (B : Point)) == UNION({A, B}, Open((A, B)))"))
}

///|
/// SEGMENT
fn step_27() -> Unit raise {
  thm_store.set("SEGMENT", @readable.newdefinition("(Segment : ((Point) -> Bool) -> Bool)((s : (Point) -> Bool)) == (∃ A : Point, ∃ B : Point, s == seg(A, B) && !(A == B))"))
}

///|
/// SegmentOrdering_DEF
fn step_28() -> Unit raise {
  thm_store.set("SegmentOrdering_DEF", @readable.newdefinition("(op_lt_us_us : ((Point) -> Bool, (Point) -> Bool) -> Bool)((s : (Point) -> Bool), (t : (Point) -> Bool)) == (Segment(s) && (∃ C : Point, ∃ D : Point, ∃ X : Point, t == seg(C, D) && IN(X, Open((C, D))) && op_eq_eq_eq(s, seg(C, X))))"))
}

///|
/// Angle_DEF
fn step_29() -> Unit raise {
  thm_store.set("Angle_DEF", @readable.newdefinition("(angle : (Point, Point, Point, Point) -> Bool)((A : Point), (O : Point), (B : Point)) == UNION(ray(O, A), ray(O, B))"))
}

///|
/// ANGLE
fn step_30() -> Unit raise {
  thm_store.set("ANGLE", @readable.newdefinition("(Angle : ((Point) -> Bool) -> Bool)((alpha : (Point) -> Bool)) == (∃ A : Point, ∃ O : Point, ∃ B : Point, alpha == angle(A, O, B) && !Collinear(A, O, B))"))
}

///|
/// AngleOrdering_DEF
fn step_31() -> Unit raise {
  thm_store.set("AngleOrdering_DEF", @readable.newdefinition("(op_lt_us_ang : ((Point) -> Bool, (Point) -> Bool) -> Bool)((alpha : (Point) -> Bool), (beta : (Point) -> Bool)) == (Angle(alpha) && (∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ G : Point, !Collinear(A, O, B) && beta == angle(A, O, B) && IN(G, int_angle(A, O, B)) && op_eq_eq_eq(alpha, angle(A, O, G))))"))
}

///|
/// RAY
fn step_32() -> Unit raise {
  thm_store.set("RAY", @readable.newdefinition("(Ray : ((Point) -> Bool) -> Bool)((r : (Point) -> Bool)) == (∃ O : Point, ∃ A : Point, !(O == A) && r == ray(O, A))"))
}

///|
/// TriangleCong_DEF
fn step_33() -> Unit raise {
  thm_store.set("TriangleCong_DEF", @readable.newdefinition("∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ A' : Point, ∀ B' : Point, ∀ C' : Point, (cong : ((Point, Point, Point), (Point, Point, Point)) -> Bool)((A, B, C), (A', B', C')) == (!Collinear(A, B, C) && !Collinear(A', B', C') && op_eq_eq_eq(seg(A, B), seg(A', B')) && op_eq_eq_eq(seg(A, C), seg(A', C')) && op_eq_eq_eq(seg(B, C), seg(B', C')) && op_eq_eq_eq(angle(A, B, C), angle(A', B', C')) && op_eq_eq_eq(angle(B, C, A), angle(B', C', A')) && op_eq_eq_eq(angle(C, A, B), angle(C', A', B')))"))
}

///|
/// SupplementaryAngles_DEF
fn step_34() -> Unit raise {
  thm_store.set("SupplementaryAngles_DEF", @readable.newdefinition("∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, (suppl : ((Point) -> Bool, (Point) -> Bool) -> Bool)(alpha, beta) == (∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ A' : Point, !Collinear(A, O, B) && IN(O, Open((A, A'))) && alpha == angle(A, O, B) && beta == angle(B, O, A'))"))
}

///|
/// RightAngle_DEF
fn step_35() -> Unit raise {
  thm_store.set("RightAngle_DEF", @readable.newdefinition("∀ alpha : (Point) -> Bool, (Right : ((Point) -> Bool) -> Bool)(alpha) == (∃ beta : (Point) -> Bool, suppl(alpha, beta) && op_eq_eq_eq(alpha, beta))"))
}

///|
/// PlaneComplement_DEF
fn step_36() -> Unit raise {
  thm_store.set("PlaneComplement_DEF", @readable.newdefinition("∀ alpha : (_) -> Bool, (complement : ((_) -> Bool, _) -> Bool)(alpha) == {(P : _) | NOTIN(P, alpha)}"))
}

///|
/// CONVEX
fn step_37() -> Unit raise {
  thm_store.set("CONVEX", @readable.newdefinition("(Convex : ((Point) -> Bool) -> Bool)((alpha : (Point) -> Bool)) == (∀ A : Point, ∀ B : Point, IN(A, alpha) && IN(B, alpha) → SUBSET(Open((A, B)), alpha))"))
}

///|
/// PARALLEL
fn step_38() -> Unit raise {
  thm_store.set("PARALLEL", @readable.newdefinition("∀ l : (Point) -> Bool, ∀ k : (Point) -> Bool, (parallel : ((Point) -> Bool, (Point) -> Bool) -> Bool)(l, k) == (Line(l) && Line(k) && INTER(l, k) == {})"))
}

///|
/// Parallelogram_DEF
fn step_39() -> Unit raise {
  thm_store.set("Parallelogram_DEF", @readable.newdefinition("∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, (Parallelogram : (Point, Point, Point, Point) -> Bool)(A, B, C, D) == (Quadrilateral(A, B, C, D) && (∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, ∃ c : (Point) -> Bool, ∃ d : (Point) -> Bool, Line(a) && IN(A, a) && IN(B, a) && Line(b) && IN(B, b) && IN(C, b) && Line(c) && IN(C, c) && IN(D, d) && Line(d) && IN(D, d) && IN(A, d) && parallel(a, c) && parallel(b, d)))"))
}

///|
/// InteriorCircle_DEF
fn step_40() -> Unit raise {
  thm_store.set("InteriorCircle_DEF", @readable.newdefinition("∀ O : Point, ∀ R : Point, (int_circle : (Point, Point, Point) -> Bool)(O, R) == {(P : Point) | !(O == R) && (P == O || op_lt_us_us(seg(O, P), seg(O, R)))}"))
}

///|
/// I1
fn step_41() -> Unit raise {
  thm_store.set("I1", @readable.newaxiom("∀ A : Point, ∀ B : Point, !(A == B) → existsunique((l : (Point) -> Bool) => Line(l) && IN(A, l) && IN(B, l))"))
}

///|
/// I2
fn step_42() -> Unit raise {
  thm_store.set("I2", @readable.newaxiom("∀ l : (Point) -> Bool, Line(l) → (∃ A : Point, ∃ B : Point, IN(A, l) && IN(B, l) && !(A == B))"))
}

///|
/// I3
fn step_43() -> Unit raise {
  thm_store.set("I3", @readable.newaxiom("∃ A : Point, ∃ B : Point, ∃ C : Point, !(A == B) && !(A == C) && !(B == C) && !Collinear(A, B, C)"))
}

///|
/// B1
fn step_44() -> Unit raise {
  thm_store.set("B1", @readable.newaxiom("∀ A : Point, ∀ B : Point, ∀ C : Point, Between(A, B, C) → !(A == B) && !(A == C) && !(B == C) && Between(C, B, A) && Collinear(A, B, C)"))
}

///|
/// B2
fn step_45() -> Unit raise {
  thm_store.set("B2", @readable.newaxiom("∀ A : Point, ∀ B : Point, !(A == B) → (∃ C : Point, Between(A, B, C))"))
}

///|
/// B3
fn step_46() -> Unit raise {
  thm_store.set("B3", @readable.newaxiom("∀ A : Point, ∀ B : Point, ∀ C : Point, !(A == B) && !(A == C) && !(B == C) && Collinear(A, B, C) → (Between(A, B, C) || Between(B, C, A) || Between(C, A, B)) && !(Between(A, B, C) && Between(B, C, A)) && !(Between(A, B, C) && Between(C, A, B)) && !(Between(B, C, A) && Between(C, A, B))"))
}

///|
/// B4
fn step_47() -> Unit raise {
  thm_store.set("B4", @readable.newaxiom("∀ l : (Point) -> Bool, ∀ A : Point, ∀ B : Point, ∀ C : Point, Line(l) && !Collinear(A, B, C) && NOTIN(A, l) && NOTIN(B, l) && NOTIN(C, l) && (∃ X : Point, IN(X, l) && Between(A, X, C)) → (∃ Y : Point, IN(Y, l) && Between(A, Y, B)) || (∃ Y : Point, IN(Y, l) && Between(B, Y, C))"))
}

///|
/// C1
fn step_48() -> Unit raise {
  thm_store.set("C1", @readable.newaxiom("∀ s : (Point) -> Bool, ∀ O : Point, ∀ Z : Point, Segment(s) && !(O == Z) → existsunique((P : Point) => IN(P, DIFF(ray(O, Z), {O})) && op_eq_eq_eq(seg(O, P), s))"))
}

///|
/// C2Reflexive
fn step_49() -> Unit raise {
  thm_store.set("C2Reflexive", @readable.newaxiom("Segment((s : (Point) -> Bool)) → op_eq_eq_eq(s, s)"))
}

///|
/// C2Symmetric
fn step_50() -> Unit raise {
  thm_store.set("C2Symmetric", @readable.newaxiom("Segment((s : (Point) -> Bool)) && Segment((t : (Point) -> Bool)) && op_eq_eq_eq(s, t) → op_eq_eq_eq(t, s)"))
}

///|
/// C2Transitive
fn step_51() -> Unit raise {
  thm_store.set("C2Transitive", @readable.newaxiom("Segment((s : (Point) -> Bool)) && Segment((t : (Point) -> Bool)) && Segment((u : (Point) -> Bool)) && op_eq_eq_eq(s, t) && op_eq_eq_eq(t, u) → op_eq_eq_eq(s, u)"))
}

///|
/// C3
fn step_52() -> Unit raise {
  thm_store.set("C3", @readable.newaxiom("∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ A' : Point, ∀ B' : Point, ∀ C' : Point, IN(B, Open((A, C))) && IN(B', Open((A', C'))) && op_eq_eq_eq(seg(A, B), seg(A', B')) && op_eq_eq_eq(seg(B, C), seg(B', C')) → op_eq_eq_eq(seg(A, C), seg(A', C'))"))
}

///|
/// C4
fn step_53() -> Unit raise {
  thm_store.set("C4", @readable.newaxiom("∀ alpha : (Point) -> Bool, ∀ O : Point, ∀ A : Point, ∀ l : (Point) -> Bool, ∀ Y : Point, Angle(alpha) && !(O == A) && Line(l) && IN(O, l) && IN(A, l) && NOTIN(Y, l) → existsunique((r : (Point) -> Bool) => Ray(r) && (∃ B : Point, !(O == B) && r == ray(O, B) && NOTIN(B, l) && same_side((B, Y), l) && op_eq_eq_eq(angle(A, O, B), alpha)))"))
}

///|
/// C5Reflexive
fn step_54() -> Unit raise {
  thm_store.set("C5Reflexive", @readable.newaxiom("Angle((alpha : (Point) -> Bool)) → op_eq_eq_eq(alpha, alpha)"))
}

///|
/// C5Symmetric
fn step_55() -> Unit raise {
  thm_store.set("C5Symmetric", @readable.newaxiom("Angle((alpha : (Point) -> Bool)) && Angle((beta : (Point) -> Bool)) && op_eq_eq_eq(alpha, beta) → op_eq_eq_eq(beta, alpha)"))
}

///|
/// C5Transitive
fn step_56() -> Unit raise {
  thm_store.set("C5Transitive", @readable.newaxiom("Angle((alpha : (Point) -> Bool)) && Angle((beta : (Point) -> Bool)) && Angle((gamma : (Point) -> Bool)) && op_eq_eq_eq(alpha, beta) && op_eq_eq_eq(beta, gamma) → op_eq_eq_eq(alpha, gamma)"))
}

///|
/// C6
fn step_57() -> Unit raise {
  thm_store.set("C6", @readable.newaxiom("∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ A' : Point, ∀ B' : Point, ∀ C' : Point, !Collinear(A, B, C) && !Collinear(A', B', C') && op_eq_eq_eq(seg(B, A), seg(B', A')) && op_eq_eq_eq(seg(B, C), seg(B', C')) && op_eq_eq_eq(angle(A, B, C), angle(A', B', C')) → op_eq_eq_eq(angle(B, C, A), angle(B', C', A'))"))
}

///|
/// IN_Interval
fn step_58() -> Unit raise {
  thm_store.set("IN_Interval", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ X : Point, IN(X, Open((A, B))) == Between(A, X, B)",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("Interval_DEF", () => thm_store.get("Interval_DEF")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
      ],
    ),
  ))
}

///|
/// IN_Ray
fn step_62() -> Unit raise {
  thm_store.set("IN_Ray", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ X : Point, IN(X, ray(A, B)) == (!(A == B) && Collinear(A, B, X) && NOTIN(A, Open((X, B))))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("Ray_DEF", () => thm_store.get("Ray_DEF")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
      ],
    ),
  ))
}

///|
/// IN_InteriorAngle
fn step_64() -> Unit raise {
  thm_store.set("IN_InteriorAngle", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ P : Point, IN(P, int_angle(A, O, B)) == (!Collinear(A, O, B) && (∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, Line(a) && IN(O, a) && IN(A, a) && Line(b) && IN(O, b) && IN(B, b) && NOTIN(P, a) && NOTIN(P, b) && same_side((P, B), a) && same_side((P, A), b)))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("InteriorAngle_DEF", () => thm_store.get("InteriorAngle_DEF")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
      ],
    ),
  ))
}

///|
/// IN_InteriorTriangle
fn step_66() -> Unit raise {
  thm_store.set("IN_InteriorTriangle", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ P : Point, IN(P, int_triangle(A, B, C)) == (IN(P, int_angle(A, B, C)) && IN(P, int_angle(B, C, A)) && IN(P, int_angle(C, A, B)))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("InteriorTriangle_DEF", () => thm_store.get("InteriorTriangle_DEF")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
      ],
    ),
  ))
}

///|
/// IN_PlaneComplement
fn step_68() -> Unit raise {
  thm_store.set("IN_PlaneComplement", @readable.prove(
    "∀ alpha : (_) -> Bool, ∀ P : _, IN(P, complement(alpha)) == NOTIN(P, alpha)",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("PlaneComplement_DEF", () => thm_store.get("PlaneComplement_DEF")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
      ],
    ),
  ))
}

///|
/// IN_InteriorCircle
fn step_70() -> Unit raise {
  thm_store.set("IN_InteriorCircle", @readable.prove(
    "∀ O : Point, ∀ R : Point, ∀ P : Point, IN(P, int_circle(O, R)) == (!(O == R) && (P == O || op_lt_us_us(seg(O, P), seg(O, R))))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("InteriorCircle_DEF", () => thm_store.get("InteriorCircle_DEF")),
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
      ],
    ),
  ))
}

///|
/// B1'
fn step_72() -> Unit raise {
  thm_store.set("B1'", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, IN(B, Open((A, C))) → !(A == B) && !(A == C) && !(B == C) && IN(B, Open((C, A))) && Collinear(A, B, C)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("IN_Interval", () => thm_store.get("IN_Interval")),
        @readable.Thm("B1", () => thm_store.get("B1")),
      ],
    ),
  ))
}

///|
/// B2'
fn step_76() -> Unit raise {
  thm_store.set("B2'", @readable.prove(
    "∀ A : Point, ∀ B : Point, !(A == B) → (∃ C : Point, IN(B, Open((A, C))))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("IN_Interval", () => thm_store.get("IN_Interval")),
        @readable.Thm("B2", () => thm_store.get("B2")),
      ],
    ),
  ))
}

///|
/// B3'
fn step_78() -> Unit raise {
  thm_store.set("B3'", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, !(A == B) && !(A == C) && !(B == C) && Collinear(A, B, C) → (IN(B, Open((A, C))) || IN(C, Open((B, A))) || IN(A, Open((C, B)))) && !(IN(B, Open((A, C))) && IN(C, Open((B, A)))) && !(IN(B, Open((A, C))) && IN(A, Open((C, B)))) && !(IN(C, Open((B, A))) && IN(A, Open((C, B))))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("IN_Interval", () => thm_store.get("IN_Interval")),
        @readable.Thm("B3", () => thm_store.get("B3")),
      ],
    ),
  ))
}

///|
/// B4'
fn step_80() -> Unit raise {
  thm_store.set("B4'", @readable.prove(
    "∀ l : (Point) -> Bool, ∀ A : Point, ∀ B : Point, ∀ C : Point, Line(l) && !Collinear(A, B, C) && NOTIN(A, l) && NOTIN(B, l) && NOTIN(C, l) && (∃ X : Point, IN(X, l) && IN(X, Open((A, C)))) → (∃ Y : Point, IN(Y, l) && IN(Y, Open((A, B)))) || (∃ Y : Point, IN(Y, l) && IN(Y, Open((B, C))))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("IN_Interval", () => thm_store.get("IN_Interval")),
        @readable.Thm("B4", () => thm_store.get("B4")),
      ],
    ),
  ))
}

///|
/// B4''
fn step_82() -> Unit raise {
  thm_store.set("B4''", @readable.prove(
    "∀ l : (Point) -> Bool, ∀ A : Point, ∀ B : Point, ∀ C : Point, Line(l) && !Collinear(A, B, C) && NOTIN(A, l) && NOTIN(B, l) && NOTIN(C, l) && same_side((A, B), l) && same_side((B, C), l) → same_side((A, C), l)",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF"))],
        ),
        @readable.by(@readable.fol, [@readable.Thm("B4'", () => thm_store.get("B4'"))]),
      ],
    ),
  ))
}

///|
/// DisjointOneNotOther
fn step_85() -> Unit raise {
  thm_store.set("DisjointOneNotOther", @readable.prove(
    "∀ l : (A) -> Bool, ∀ m : (A) -> Bool, (∀ x : A, IN(x, m) → NOTIN(x, l)) == (INTER(l, m) == {})",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
        @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
        @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
      ],
    ),
  ))
}

///|
/// EquivIntersectionHelp
fn step_89() -> Unit raise {
  thm_store.set("EquivIntersectionHelp", @readable.prove(
    "∀ e : A, ∀ x : A, ∀ l : (A) -> Bool, ∀ m : (A) -> Bool, (INTER(l, m) == {x} || INTER(m, l) == {x}) && IN(e, DIFF(m, {x})) → NOTIN(e, l)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
        @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
        @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
        @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
      ],
    ),
  ))
}

///|
/// CollinearSymmetry
fn step_92() -> Unit raise {
  thm_store.set("CollinearSymmetry", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, Collinear(A, B, C) → Collinear(A, C, B) && Collinear(B, A, C) && Collinear(B, C, A) && Collinear(C, A, B) && Collinear(C, B, A)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, H1"),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l) && IN(C, l)",
          "l_line",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF"))],
        ),
      ],
    ),
  ))
}

///|
/// ExistsNewPointOnLine
fn step_94() -> Unit raise {
  thm_store.set("ExistsNewPointOnLine", @readable.prove(
    "∀ P : Point, Line((l : (Point) -> Bool)) && IN(P, l) → (∃ Q : Point, IN(Q, l) && !(P == Q))",
    @readable.steps(
      [
        @readable.intro_tac("forall P, H1"),
        @readable.consider(
          "A B",
          "∃ A : Point, ∃ B : Point, IN(A, l) && IN(B, l) && !(A == B)",
          "l_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("I2", () => thm_store.get("I2"))],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("l_line")]),
      ],
    ),
  ))
}

///|
/// ExistsPointOffLine
fn step_96() -> Unit raise {
  thm_store.set("ExistsPointOffLine", @readable.prove(
    "∀ l : (Point) -> Bool, Line(l) → (∃ Q : Point, NOTIN(Q, l))",
    @readable.steps(
      [
        @readable.intro_tac("forall l, H1"),
        @readable.consider(
          "A B C",
          "∃ A : Point, ∃ B : Point, ∃ C : Point, !(A == B) && !(A == C) && !(B == C) && !Collinear(A, B, C)",
          "Distinct",
          @readable.by(@readable.fol, [@readable.Thm("I3", () => thm_store.get("I3"))]),
        ),
        @readable.assuming(
          "IN(A, l) && IN(B, l) && IN(C, l)",
          "all_on",
          @readable.by(@readable.fol, [@readable.Thm("NOTIN", () => thm_store.get("NOTIN"))]),
        ),
        @readable.have(
          "Collinear(A, B, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("Distinct")]),
      ],
    ),
  ))
}

///|
/// BetweenLinear
fn step_98() -> Unit raise {
  thm_store.set("BetweenLinear", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ m : (Point) -> Bool, Line(m) && IN(A, m) && IN(C, m) && (IN(B, Open((A, C))) || IN(C, Open((B, A))) || IN(A, Open((C, B)))) → IN(B, m)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C m, H1m H1A H1C H2"),
        @readable.have(
          "!(A == C) && (Collinear(A, B, C) || Collinear(B, C, A) || Collinear(C, A, B))",
          "X1",
          @readable.by(
            @readable.fol,
            [@readable.Label("H2"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l) && IN(C, l)",
          "X2",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF"))],
          ),
        ),
        @readable.have(
          "l == m",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("X1"),
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Label("H1m"),
              @readable.Label("H1A"),
              @readable.Label("H1C"),
              @readable.Thm("I1", () => thm_store.get("I1")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("X2")]),
      ],
    ),
  ))
}

///|
/// CollinearLinear
fn step_101() -> Unit raise {
  thm_store.set("CollinearLinear", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ m : (Point) -> Bool, Line(m) && IN(A, m) && IN(C, m) && (Collinear(A, B, C) || Collinear(B, C, A) || Collinear(C, A, B)) && !(A == C) → IN(B, m)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C m, H1m H1A H1C H2 H3"),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l) && IN(C, l)",
          "X1",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "l == m",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Prev,
              @readable.Label("H1m"),
              @readable.Label("H1A"),
              @readable.Label("H1C"),
              @readable.Thm("I1", () => thm_store.get("I1")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("X1")]),
      ],
    ),
  ))
}

///|
/// NonCollinearImpliesDistinct
fn step_102() -> Unit raise {
  thm_store.set("NonCollinearImpliesDistinct", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(A, B, C) → !(A == B) && !(A == C) && !(B == C)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, H1"),
        @readable.assuming(
          "A == B && B == C",
          "equal",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "Q",
          "∃ Q : Point, !(Q == A)",
          "notQA",
          @readable.by(@readable.fol, [@readable.Thm("I3", () => thm_store.get("I3"))]),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("equal"),
            @readable.Label("H1"),
            @readable.Thm("I1", () => thm_store.get("I1")),
            @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// NonCollinearRaa
fn step_103() -> Unit raise {
  thm_store.set("NonCollinearRaa", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ l : (Point) -> Bool, !(A == C) → Line(l) && IN(A, l) && IN(C, l) → NOTIN(B, l) → !Collinear(A, B, C)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C l, Distinct, l_line, notBl"),
        @readable.assuming("Collinear(A, B, C)", "ANCcol", @readable.by(@readable.fol, [])),
        @readable.consider(
          "m",
          "∃ m : (Point) -> Bool, Line(m) && IN(A, m) && IN(B, m) && IN(C, m)",
          "m_line",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF"))],
          ),
        ),
        @readable.have(
          "m == l",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("l_line"),
              @readable.Label("Distinct"),
              @readable.Thm("I1", () => thm_store.get("I1")),
            ],
          ),
        ),
        @readable.have(
          "IN(B, l)",
          "",
          @readable.by(@readable.fol, [@readable.Label("m_line"), @readable.Prev]),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("notBl"),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// TwoSidesTriangle1Intersection
fn step_104() -> Unit raise {
  thm_store.set("TwoSidesTriangle1Intersection", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ Y : Point, !Collinear(A, B, C) && Collinear(B, C, Y) && Collinear(A, C, Y) → Y == C",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C Y, ABCcol BCYcol ACYcol"),
        @readable.assuming("!(C == Y)", "notCY", @readable.by(@readable.fol, [])),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(C, l) && IN(Y, l)",
          "l_line",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("I1", () => thm_store.get("I1"))]),
        ),
        @readable.have(
          "IN(B, l) && IN(A, l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("BCYcol"),
              @readable.Label("ACYcol"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("notCY"),
              @readable.Thm("I1", () => thm_store.get("I1")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("l_line"),
            @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            @readable.Label("ABCcol"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OriginInRay
fn step_105() -> Unit raise {
  thm_store.set("OriginInRay", @readable.prove(
    "∀ O : Point, ∀ Q : Point, !(Q == O) → IN(O, ray(O, Q))",
    @readable.steps(
      [
        @readable.intro_tac("forall O Q, H1"),
        @readable.have(
          "NOTIN(O, Open((O, Q)))",
          "OOQ",
          @readable.by(
            @readable.fol,
            [@readable.Thm("B1'", () => thm_store.get("B1'")), @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))],
          ),
        ),
        @readable.have(
          "Collinear(O, Q, O)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Prev,
            @readable.Label("OOQ"),
            @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EndpointInRay
fn step_107() -> Unit raise {
  thm_store.set("EndpointInRay", @readable.prove(
    "∀ O : Point, ∀ Q : Point, !(Q == O) → IN(Q, ray(O, Q))",
    @readable.steps(
      [
        @readable.intro_tac("forall O Q, H1"),
        @readable.have(
          "NOTIN(O, Open((Q, Q)))",
          "notOQQ",
          @readable.by(
            @readable.fol,
            [@readable.Thm("B1'", () => thm_store.get("B1'")), @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))],
          ),
        ),
        @readable.have(
          "Collinear(O, Q, Q)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Prev,
            @readable.Label("notOQQ"),
            @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// I1Uniqueness
fn step_108() -> Unit raise {
  thm_store.set("I1Uniqueness", @readable.prove(
    "∀ X : Point, ∀ l : (Point) -> Bool, ∀ m : (Point) -> Bool, Line(l) && Line(m) && !(l == m) && IN(X, l) && IN(X, m) → INTER(l, m) == {X}",
    @readable.steps(
      [
        @readable.intro_tac("forall X l m, H0l H0m H1 H2l H2m"),
        @readable.assuming("!(INTER(l, m) == {X})", "H3", @readable.by(@readable.fol, [])),
        @readable.consider(
          "A",
          "∃ A : Point, IN(A, INTER(l, m)) && !(A == X)",
          "X1",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2l"),
              @readable.Label("H2m"),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Label("H3"),
              @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H0l"),
            @readable.Label("H0m"),
            @readable.Label("H2l"),
            @readable.Label("H2m"),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            @readable.Label("X1"),
            @readable.Thm("I1", () => thm_store.get("I1")),
            @readable.Label("H1"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// DisjointLinesImplySameSide
fn step_110() -> Unit raise {
  thm_store.set("DisjointLinesImplySameSide", @readable.prove(
    "∀ l : (Point) -> Bool, ∀ m : (Point) -> Bool, ∀ A : Point, ∀ B : Point, Line(l) && Line(m) && IN(A, m) && IN(B, m) && INTER(l, m) == {} → same_side((A, B), l)",
    @readable.steps(
      [
        @readable.intro_tac("forall l m A B, l_line m_line Am Bm lm0"),
        @readable.have(
          "INTER(l, Open((A, B))) == {}",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Am"),
              @readable.Label("Bm"),
              @readable.Label("m_line"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
              @readable.Label("lm0"),
              @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
              @readable.Thm("INTER_TENSOR", () => thm_store.get("INTER_TENSOR")),
              @readable.Thm("SUBSET_EMPTY", () => @sets.thm("SUBSET_EMPTY")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("l_line"),
            @readable.Prev,
            @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EquivIntersection
fn step_116() -> Unit raise {
  thm_store.set("EquivIntersection", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ X : Point, ∀ l : (Point) -> Bool, ∀ m : (Point) -> Bool, Line(l) && Line(m) && INTER(l, m) == {X} && IN(A, DIFF(m, {X})) && IN(B, DIFF(m, {X})) && NOTIN(X, Open((A, B))) → same_side((A, B), l)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B X l m, l_line m_line H1 H2l H2m H3"),
        @readable.have(
          "SUBSET(Open((A, B)), m)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Thm("SUBSET_DIFF", () => @sets.thm("SUBSET_DIFF")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Label("H2l"),
              @readable.Label("H2m"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(INTER(l, Open((A, B))), {X})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
              @readable.Thm("INTER_TENSOR", () => thm_store.get("INTER_TENSOR")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(INTER(l, Open((A, B))), {})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Label("H3"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("l_line"),
            @readable.Prev,
            @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            @readable.Thm("NOT_IN_EMPTY", () => @sets.thm("NOT_IN_EMPTY")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RayLine
fn step_119() -> Unit raise {
  thm_store.set("RayLine", @readable.prove(
    "∀ O : Point, ∀ P : Point, ∀ l : (Point) -> Bool, Line(l) && IN(O, l) && IN(P, l) → SUBSET(ray(O, P), l)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
        @readable.Thm("CollinearLinear", () => thm_store.get("CollinearLinear")),
        @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
      ],
    ),
  ))
}

///|
/// RaySameSide
fn step_121() -> Unit raise {
  thm_store.set("RaySameSide", @readable.prove(
    "∀ l : (Point) -> Bool, ∀ O : Point, ∀ A : Point, ∀ P : Point, Line(l) && IN(O, l) && NOTIN(A, l) && IN(P, DIFF(ray(O, A), {O})) → NOTIN(P, l) && same_side((P, A), l)",
    @readable.steps(
      [
        @readable.intro_tac("forall l O A P, l_line Ol notAl PrOA"),
        @readable.have(
          "!(O == A)",
          "notOA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Ol"),
              @readable.Label("notAl"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.consider(
          "d",
          "∃ d : (Point) -> Bool, Line(d) && IN(O, d) && IN(A, d)",
          "d_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("notOA"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "!(l == d)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("notAl"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "INTER(l, d) == {O}",
          "ldO",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Ol"),
              @readable.Label("d_line"),
              @readable.Prev,
              @readable.Thm("I1Uniqueness", () => thm_store.get("I1Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "IN(A, DIFF(d, {O}))",
          "Ad_O",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("d_line"),
              @readable.Label("notOA"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(ray(O, A), d)",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Label("d_line"), @readable.Thm("RayLine", () => thm_store.get("RayLine"))],
          ),
        ),
        @readable.have(
          "IN(P, DIFF(d, {O}))",
          "Pd_O",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("PrOA"),
              @readable.Prev,
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(P, l)",
          "notPl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ldO"),
              @readable.Prev,
              @readable.Thm("EquivIntersectionHelp", () => thm_store.get("EquivIntersectionHelp")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(O, Open((P, A)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("PrOA"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
            ],
          ),
        ),
        @readable.have(
          "same_side((P, A), l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Ol"),
              @readable.Label("d_line"),
              @readable.Label("ldO"),
              @readable.Label("Ad_O"),
              @readable.Label("Pd_O"),
              @readable.Prev,
              @readable.Thm("EquivIntersection", () => thm_store.get("EquivIntersection")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Label("notPl"), @readable.Prev]),
      ],
    ),
  ))
}

///|
/// IntervalRayEZ
fn step_126() -> Unit raise {
  thm_store.set("IntervalRayEZ", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, IN(B, Open((A, C))) → IN(B, DIFF(ray(A, C), {A})) && IN(C, DIFF(ray(A, B), {A}))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, H1"),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C) && Collinear(A, B, C)",
          "ABC",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "NOTIN(A, Open((B, C))) && NOTIN(A, Open((C, B)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("B3'", () => thm_store.get("B3'")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("ABC"),
            @readable.Prev,
            @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
            @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// NoncollinearityExtendsToLine
fn step_129() -> Unit raise {
  thm_store.set("NoncollinearityExtendsToLine", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ X : Point, !Collinear(A, O, B) → Collinear(O, B, X) && !(X == O) → !Collinear(A, O, X)",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B X, H1, H2"),
        @readable.have(
          "!(A == O) && !(A == B) && !(O == B)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "b",
          "∃ b : (Point) -> Bool, Line(b) && IN(O, b) && IN(B, b)",
          "b_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(A, b)",
          "notAb",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("b_line"),
              @readable.Label("H1"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "IN(X, b)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Label("b_line"),
              @readable.Label("Distinct"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("b_line"),
            @readable.Prev,
            @readable.Label("H2"),
            @readable.Label("notAb"),
            @readable.Thm("I1", () => thm_store.get("I1")),
            @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SameSideReflexive
fn step_131() -> Unit raise {
  thm_store.set("SameSideReflexive", @readable.prove(
    "∀ l : (Point) -> Bool, ∀ A : Point, Line(l) && NOTIN(A, l) → same_side((A, A), l)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("B1'", () => thm_store.get("B1'")),
        @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
      ],
    ),
  ))
}

///|
/// SameSideSymmetric
fn step_132() -> Unit raise {
  thm_store.set("SameSideSymmetric", @readable.prove(
    "∀ l : (Point) -> Bool, ∀ A : Point, ∀ B : Point, Line(l) && NOTIN(A, l) && NOTIN(B, l) → same_side((A, B), l) → same_side((B, A), l)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
        @readable.Thm("B1'", () => thm_store.get("B1'")),
      ],
    ),
  ))
}

///|
/// SameSideTransitive
fn step_133() -> Unit raise {
  thm_store.set("SameSideTransitive", @readable.prove(
    "∀ l : (Point) -> Bool, ∀ A : Point, ∀ B : Point, ∀ C : Point, Line(l) → NOTIN(A, l) && NOTIN(B, l) && NOTIN(C, l) → same_side((A, B), l) → same_side((B, C), l) → same_side((A, C), l)",
    @readable.steps(
      [
        @readable.intro_tac("forall l A B C, l_line, notABCl, Asim_lB, Bsim_lC"),
        @readable.assuming(
          "Collinear(A, B, C) && !(A == B) && !(A == C) && !(B == C)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("notABCl"),
              @readable.Label("Asim_lB"),
              @readable.Label("Bsim_lC"),
              @readable.Thm("B4''", () => thm_store.get("B4''")),
              @readable.Thm("SameSideReflexive", () => thm_store.get("SameSideReflexive")),
            ],
          ),
        ),
        @readable.consider(
          "m",
          "∃ m : (Point) -> Bool, Line(m) && IN(A, m) && IN(C, m)",
          "m_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "IN(B, m)",
          "Bm",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Thm("CollinearLinear", () => thm_store.get("CollinearLinear")),
            ],
          ),
        ),
        @readable.assuming(
          "!(INTER(m, l) == {})",
          "Intersect",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("l_line"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Thm("NOT_IN_EMPTY", () => @sets.thm("NOT_IN_EMPTY")),
            ],
          ),
        ),
        @readable.consider(
          "X",
          "∃ X : Point, IN(X, l) && IN(X, m)",
          "Xlm",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(A, X, B) && Collinear(B, A, C) && Collinear(A, B, C)",
          "ABXcol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("Bm"),
              @readable.Prev,
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(E, l) && !(E == X)",
          "El_X",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Xlm"),
              @readable.Thm("ExistsNewPointOnLine", () => thm_store.get("ExistsNewPointOnLine")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(E, A, X)",
          "EAXncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("El_X"),
              @readable.Label("Xlm"),
              @readable.Label("notABCl"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.consider(
          "B'",
          "∃ B' : Point, !(B == E) && IN(B, Open((E, B')))",
          "EBB'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notABCl"),
              @readable.Label("El_X"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("B2'", () => thm_store.get("B2'")),
            ],
          ),
        ),
        @readable.have(
          "!(B' == E) && !(B' == B) && Collinear(B, E, B')",
          "EBB'col",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, B, B') && !Collinear(B', B, A) && !Collinear(B', A, B)",
          "ABB'ncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EAXncol"),
              @readable.Label("ABXcol"),
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B', B, C) && !Collinear(B', A, C) && !Collinear(A, B', C)",
          "AB'Cncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABB'ncol"),
              @readable.Label("ABXcol"),
              @readable.Label("Distinct"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "IN(B', DIFF(ray(E, B), {E})) && IN(B, DIFF(ray(E, B'), {E}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EBB'"),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(B', l) && same_side((B', B), l) && same_side((B, B'), l)",
          "notB'l",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("El_X"),
              @readable.Label("notABCl"),
              @readable.Prev,
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
            ],
          ),
        ),
        @readable.have(
          "same_side((A, B'), l) && same_side((B', C), l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("ABB'ncol"),
              @readable.Label("notABCl"),
              @readable.Label("notB'l"),
              @readable.Label("Asim_lB"),
              @readable.Prev,
              @readable.Label("AB'Cncol"),
              @readable.Label("Bsim_lC"),
              @readable.Thm("B4''", () => thm_store.get("B4''")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("l_line"),
            @readable.Label("AB'Cncol"),
            @readable.Label("notABCl"),
            @readable.Label("notB'l"),
            @readable.Prev,
            @readable.Thm("B4''", () => thm_store.get("B4''")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConverseCrossbar
fn step_141() -> Unit raise {
  thm_store.set("ConverseCrossbar", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ B : Point, ∀ G : Point, !Collinear(A, O, B) && IN(G, Open((A, B))) → IN(G, int_angle(A, O, B))",
    @readable.steps(
      [
        @readable.intro_tac("forall O A B G, H1 H2"),
        @readable.have(
          "!(A == O) && !(A == B) && !(O == B)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "a",
          "∃ a : (Point) -> Bool, Line(a) && IN(O, a) && IN(A, a)",
          "a_line",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("I1", () => thm_store.get("I1"))]),
        ),
        @readable.consider(
          "b",
          "∃ b : (Point) -> Bool, Line(b) && IN(O, b) && IN(B, b)",
          "b_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l)",
          "l_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(B, a) && NOTIN(A, b)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("a_line"),
              @readable.Label("b_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!(a == l) && !(b == l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("l_line"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "INTER(a, l) == {A} && INTER(b, l) == {B}",
          "alA",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("a_line"),
              @readable.Label("l_line"),
              @readable.Label("b_line"),
              @readable.Thm("I1Uniqueness", () => thm_store.get("I1Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "!(A == G) && !(A == B) && !(G == B)",
          "AGB",
          @readable.by(
            @readable.fol,
            [@readable.Label("H2"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "NOTIN(A, Open((G, B))) && NOTIN(B, Open((G, A)))",
          "notGAB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("B3'", () => thm_store.get("B3'")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, l)",
          "Gl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("H2"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(G, a) && NOTIN(G, b)",
          "notGa",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("alA"),
              @readable.Label("Gl"),
              @readable.Label("AGB"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Thm("EquivIntersectionHelp", () => thm_store.get("EquivIntersectionHelp")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, DIFF(l, {A})) && IN(B, DIFF(l, {A})) && IN(G, DIFF(l, {B})) && IN(A, DIFF(l, {B}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Gl"),
              @readable.Label("l_line"),
              @readable.Label("AGB"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "same_side((G, B), a) && same_side((G, A), b)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("l_line"),
              @readable.Label("alA"),
              @readable.Prev,
              @readable.Label("notGAB"),
              @readable.Label("b_line"),
              @readable.Thm("EquivIntersection", () => thm_store.get("EquivIntersection")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("a_line"),
            @readable.Label("b_line"),
            @readable.Label("notGa"),
            @readable.Prev,
            @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorUse
fn step_143() -> Unit raise {
  thm_store.set("InteriorUse", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ P : Point, ∀ a : (Point) -> Bool, ∀ b : (Point) -> Bool, Line(a) && IN(O, a) && IN(A, a) && Line(b) && IN(O, b) && IN(B, b) → IN(P, int_angle(A, O, B)) → NOTIN(P, a) && NOTIN(P, b) && same_side((P, B), a) && same_side((P, A), b)",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B P a b, aOAbOB, P_AOB"),
        @readable.consider(
          "alpha beta",
          "∃ alpha : (Point) -> Bool, ∃ beta : (Point) -> Bool, !Collinear(A, O, B) && Line(alpha) && IN(O, alpha) && IN(A, alpha) && Line(beta) && IN(O, beta) && IN(B, beta) && NOTIN(P, alpha) && NOTIN(P, beta) && same_side((P, B), alpha) && same_side((P, A), beta)",
          "exists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("P_AOB"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "!(A == O) && !(A == B) && !(O == B)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "alpha == a && beta == b",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("aOAbOB"),
              @readable.Label("exists"),
              @readable.Thm("I1", () => thm_store.get("I1")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("exists")]),
      ],
    ),
  ))
}

///|
/// InteriorEZHelp
fn step_144() -> Unit raise {
  thm_store.set("InteriorEZHelp", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ P : Point, IN(P, int_angle(A, O, B)) → !(P == A) && !(P == O) && !(P == B) && !Collinear(A, O, P)",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B P, P_AOB"),
        @readable.consider(
          "a b",
          "∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, !Collinear(A, O, B) && Line(a) && IN(O, a) && IN(A, a) && Line(b) && IN(O, b) && IN(B, b) && NOTIN(P, a) && NOTIN(P, b)",
          "def_int",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("P_AOB"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "!(P == A) && !(P == O) && !(P == B)",
          "PnotAOB",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))],
          ),
        ),
        @readable.have(
          "!(A == O)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_int"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, P)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_int"),
              @readable.Prev,
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Label("PnotAOB"), @readable.Prev]),
      ],
    ),
  ))
}

///|
/// InteriorAngleSymmetry
fn step_146() -> Unit raise {
  thm_store.set("InteriorAngleSymmetry", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ P : Point, IN(P, int_angle(A, O, B)) → IN(P, int_angle(B, O, A))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle"))],
        ),
        @readable.by(
          @readable.fol,
          [@readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry"))],
        ),
      ],
    ),
  ))
}

///|
/// InteriorWellDefined
fn step_147() -> Unit raise {
  thm_store.set("InteriorWellDefined", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ X : Point, ∀ P : Point, IN(P, int_angle(A, O, B)) && IN(X, DIFF(ray(O, B), {O})) → IN(P, int_angle(A, O, X))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B X P, H1 H2"),
        @readable.consider(
          "a b",
          "∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, !Collinear(A, O, B) && Line(a) && IN(O, a) && IN(A, a) && NOTIN(P, a) && Line(b) && IN(O, b) && IN(B, b) && NOTIN(P, b) && same_side((P, B), a) && same_side((P, A), b)",
          "def_int",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "!(X == O) && !(O == B) && Collinear(O, B, X)",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(B, a)",
          "notBa",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_int"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, X)",
          "AOXnoncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_int"),
              @readable.Label("H2'"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(X, b)",
          "Xb",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_int"),
              @readable.Label("H2'"),
              @readable.Thm("CollinearLinear", () => thm_store.get("CollinearLinear")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(X, a) && same_side((B, X), a)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_int"),
              @readable.Label("notBa"),
              @readable.Label("H2"),
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.have(
          "same_side((P, X), a)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_int"),
              @readable.Prev,
              @readable.Label("notBa"),
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("AOXnoncol"),
            @readable.Label("def_int"),
            @readable.Label("Xb"),
            @readable.Prev,
            @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// WholeRayInterior
fn step_150() -> Unit raise {
  thm_store.set("WholeRayInterior", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ X : Point, ∀ P : Point, IN(X, int_angle(A, O, B)) && IN(P, DIFF(ray(O, X), {O})) → IN(P, int_angle(A, O, B))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B X P, XintAOB PrOX"),
        @readable.consider(
          "a b",
          "∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, !Collinear(A, O, B) && Line(a) && IN(O, a) && IN(A, a) && NOTIN(X, a) && Line(b) && IN(O, b) && IN(B, b) && NOTIN(X, b) && same_side((X, B), a) && same_side((X, A), b)",
          "def_int",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("XintAOB"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(P, a) && same_side((P, X), a) && NOTIN(P, b) && same_side((P, X), b)",
          "Psim_abX",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_int"),
              @readable.Label("PrOX"),
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
            ],
          ),
        ),
        @readable.have(
          "same_side((P, B), a) && same_side((P, A), b)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("def_int"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("def_int"),
            @readable.Label("Psim_abX"),
            @readable.Prev,
            @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleOrdering
fn step_151() -> Unit raise {
  thm_store.set("AngleOrdering", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ P : Point, ∀ Q : Point, ∀ a : (Point) -> Bool, !(O == A) → Line(a) && IN(O, a) && IN(A, a) → NOTIN(P, a) && NOTIN(Q, a) → same_side((P, Q), a) → !Collinear(P, O, Q) → IN(P, int_angle(Q, O, A)) || IN(Q, int_angle(P, O, A))",
    @readable.steps(
      [
        @readable.intro_tac("forall O A P Q a, H1, H2, H3, H4, H5"),
        @readable.have(
          "!(P == O) && !(P == Q) && !(O == Q)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H5"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "q",
          "∃ q : (Point) -> Bool, Line(q) && IN(O, q) && IN(Q, q)",
          "q_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(P, q)",
          "notPq",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H5"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.assuming(
          "!IN(P, int_angle(Q, O, A))",
          "notPintQOA",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "!Collinear(Q, O, A) && !Collinear(P, O, A)",
          "POAncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Label("H3"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((P, A), q)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Label("q_line"),
              @readable.Label("H3"),
              @readable.Label("notPq"),
              @readable.Label("H4"),
              @readable.Label("notPintQOA"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, q) && IN(G, Open((P, A)))",
          "existG",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("q_line"),
              @readable.Prev,
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, int_angle(P, O, A))",
          "G_POA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("POAncol"),
              @readable.Label("existG"),
              @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(G, a) && same_side((G, P), a) && !(G == O)",
          "Gsim_aP",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "same_side((G, Q), a)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Label("Gsim_aP"),
              @readable.Label("H3"),
              @readable.Label("H4"),
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(O, Open((Q, G)))",
          "notQOG",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(O, G, Q)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("q_line"),
              @readable.Label("existG"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(Q, DIFF(ray(O, G), {O}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Gsim_aP"),
              @readable.Prev,
              @readable.Label("notQOG"),
              @readable.Label("Distinct"),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("G_POA"),
            @readable.Prev,
            @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorsDisjointSupplement
fn step_154() -> Unit raise {
  thm_store.set("InteriorsDisjointSupplement", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ A' : Point, !Collinear(A, O, B) && IN(O, Open((A, A'))) → INTER(int_angle(B, O, A'), int_angle(A, O, B)) == {}",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B A', H1 H2"),
        @readable.have(
          "∀ D : Point, IN(D, int_angle(A, O, B)) → NOTIN(D, int_angle(B, O, A'))",
          "",
          @readable.steps(
            [
              @readable.intro_tac("forall D, H3"),
              @readable.have(
                "!(A == O) && !(O == B)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Thm(
                      "NonCollinearImpliesDistinct",
                      () => thm_store.get("NonCollinearImpliesDistinct"),
                    ),
                  ],
                ),
              ),
              @readable.consider(
                "a b",
                "∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, Line(a) && IN(O, a) && IN(A, a) && Line(b) && IN(O, b) && IN(B, b) && IN(A', a)",
                "ab_line",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H2"),
                    @readable.Thm("I1", () => thm_store.get("I1")),
                    @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
                  ],
                ),
              ),
              @readable.have(
                "!Collinear(B, O, A')",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Label("H2"),
                    @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm(
                      "NoncollinearityExtendsToLine",
                      () => thm_store.get("NoncollinearityExtendsToLine"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "NOTIN(A, b) && NOTIN(A', b)",
                "notAb",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("ab_line"),
                    @readable.Label("H1"),
                    @readable.Prev,
                    @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "!same_side((A', A), b)",
                "A'nsim_bA",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("ab_line"),
                    @readable.Label("H2"),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                  ],
                ),
              ),
              @readable.have(
                "NOTIN(D, b) && same_side((D, A), b)",
                "DintAOB",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("ab_line"),
                    @readable.Label("H3"),
                    @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
                  ],
                ),
              ),
              @readable.have(
                "!same_side((D, A'), b)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("ab_line"),
                    @readable.Label("notAb"),
                    @readable.Label("DintAOB"),
                    @readable.Label("A'nsim_bA"),
                    @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
                    @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("ab_line"),
                  @readable.Prev,
                  @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
                  @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("DisjointOneNotOther", () => thm_store.get("DisjointOneNotOther")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorReflectionInterior
fn step_157() -> Unit raise {
  thm_store.set("InteriorReflectionInterior", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ D : Point, ∀ A' : Point, IN(O, Open((A, A'))) && IN(D, int_angle(A, O, B)) → IN(B, int_angle(D, O, A'))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B D A', H1 H2"),
        @readable.consider(
          "a b",
          "∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, !Collinear(A, O, B) && Line(a) && IN(O, a) && IN(A, a) && NOTIN(D, a) && Line(b) && IN(O, b) && IN(B, b) && NOTIN(D, b) && same_side((D, B), a)",
          "DintAOB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "!(O == B) && !(O == A') && NOTIN(B, a)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(D, O, B)",
          "DOB_ncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Prev,
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "IN(A', a)",
          "A'a",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("DintAOB"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(D, int_angle(B, O, A'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm(
                "InteriorsDisjointSupplement",
                () => thm_store.get("InteriorsDisjointSupplement"),
              ),
              @readable.Thm("DisjointOneNotOther", () => thm_store.get("DisjointOneNotOther")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Distinct"),
            @readable.Label("DintAOB"),
            @readable.Label("A'a"),
            @readable.Label("DOB_ncol"),
            @readable.Prev,
            @readable.Thm("AngleOrdering", () => thm_store.get("AngleOrdering")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// Crossbar_THM
fn step_160() -> Unit raise {
  thm_store.set("Crossbar_THM", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ B : Point, ∀ D : Point, IN(D, int_angle(A, O, B)) → (∃ G : Point, IN(G, Open((A, B))) && IN(G, DIFF(ray(O, D), {O})))",
    @readable.steps(
      [
        @readable.intro_tac("forall O A B D, H1"),
        @readable.consider(
          "a b",
          "∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, !Collinear(A, O, B) && Line(a) && IN(O, a) && IN(A, a) && Line(b) && IN(O, b) && IN(B, b) && NOTIN(D, a) && NOTIN(D, b) && same_side((D, B), a) && same_side((D, A), b)",
          "DintAOB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(B, a)",
          "notBa",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!(A == O) && !(A == B) && !(O == B) && !(D == O)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(O, l) && IN(D, l)",
          "l_line",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("I1", () => thm_store.get("I1"))]),
        ),
        @readable.consider(
          "A'",
          "∃ A' : Point, IN(O, Open((A, A')))",
          "AOA'",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("B2'", () => thm_store.get("B2'"))],
          ),
        ),
        @readable.have(
          "IN(A', a) && Collinear(A, O, A') && !(A' == O)",
          "A'a",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Prev,
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((A, A'), l)",
          "Ansim_lA'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("AOA'"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(B, int_angle(D, O, A'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("AOA'"),
              @readable.Thm(
                "InteriorReflectionInterior",
                () => thm_store.get("InteriorReflectionInterior"),
              ),
            ],
          ),
        ),
        @readable.have(
          "same_side((B, A'), l)",
          "Bsim_lA'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("DintAOB"),
              @readable.Label("A'a"),
              @readable.Prev,
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, D) && !Collinear(B, O, D)",
          "AODncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(D, O, A')",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("A'a"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(A, l) && NOTIN(B, l) && NOTIN(A', l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("AODncol"),
              @readable.Prev,
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((A, B), l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Prev,
              @readable.Label("Bsim_lA'"),
              @readable.Label("Ansim_lA'"),
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, Open((A, B))) && IN(G, l)",
          "AGB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Prev,
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(O, D, G)",
          "ODGcol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("l_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, int_angle(A, O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Label("AGB"),
              @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(G, a) && same_side((G, B), a) && !(G == O)",
          "Gsim_aB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Prev,
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "same_side((B, D), a)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Label("notBa"),
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.have(
          "same_side((G, D), a)",
          "Gsim_aD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Label("Gsim_aB"),
              @readable.Label("notBa"),
              @readable.Prev,
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(O, Open((G, D)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintAOB"),
              @readable.Prev,
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, DIFF(ray(O, D), {O}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("ODGcol"),
              @readable.Prev,
              @readable.Label("Gsim_aB"),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Label("AGB"), @readable.Prev]),
      ],
    ),
  ))
}

///|
/// AlternateConverseCrossbar
fn step_164() -> Unit raise {
  thm_store.set("AlternateConverseCrossbar", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ B : Point, ∀ G : Point, Collinear(A, G, B) && IN(G, int_angle(A, O, B)) → IN(G, Open((A, B)))",
    @readable.steps(
      [
        @readable.intro_tac("forall O A B G, H1"),
        @readable.consider(
          "a b",
          "∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, !Collinear(A, O, B) && Line(a) && IN(O, a) && IN(A, a) && Line(b) && IN(O, b) && IN(B, b) && same_side((G, B), a) && same_side((G, A), b)",
          "GintAOB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(G == A) && !(G == B) && NOTIN(A, Open((G, B))) && NOTIN(B, Open((G, A)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("H1"),
            @readable.Thm("B1'", () => thm_store.get("B1'")),
            @readable.Thm("B3'", () => thm_store.get("B3'")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorOpposite
fn step_165() -> Unit raise {
  thm_store.set("InteriorOpposite", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ P : Point, ∀ p : (Point) -> Bool, IN(P, int_angle(A, O, B)) → Line(p) && IN(O, p) && IN(P, p) → !same_side((A, B), p)",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B P p, PintAOB, p_line"),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, Open((A, B))) && IN(G, ray(O, P))",
          "Gexists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("PintAOB"),
              @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("p_line"),
            @readable.Label("p_line"),
            @readable.Prev,
            @readable.Thm("RayLine", () => thm_store.get("RayLine")),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Label("Gexists"),
            @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// IntervalTransitivity
fn step_167() -> Unit raise {
  thm_store.set("IntervalTransitivity", @readable.prove(
    "∀ O : Point, ∀ P : Point, ∀ Q : Point, ∀ R : Point, ∀ m : (Point) -> Bool, Line(m) && IN(O, m) → IN(P, DIFF(m, {O})) && IN(Q, DIFF(m, {O})) && IN(R, DIFF(m, {O})) → NOTIN(O, Open((P, Q))) && NOTIN(O, Open((Q, R))) → NOTIN(O, Open((P, R)))",
    @readable.steps(
      [
        @readable.intro_tac("forall O P Q R m, H0, H2, H3"),
        @readable.consider(
          "E",
          "∃ E : Point, NOTIN(E, m) && !(O == E)",
          "notEm",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H0"),
              @readable.Thm("ExistsPointOffLine", () => thm_store.get("ExistsPointOffLine")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(O, l) && IN(E, l)",
          "l_line",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("I1", () => thm_store.get("I1"))]),
        ),
        @readable.have(
          "!(m == l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notEm"),
              @readable.Prev,
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "INTER(l, m) == {O}",
          "lmO",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("H0"),
              @readable.Prev,
              @readable.Label("l_line"),
              @readable.Thm("I1Uniqueness", () => thm_store.get("I1Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(P, l) && NOTIN(Q, l) && NOTIN(R, l)",
          "notPQRl",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("EquivIntersectionHelp", () => thm_store.get("EquivIntersectionHelp")),
            ],
          ),
        ),
        @readable.have(
          "same_side((P, Q), l) && same_side((Q, R), l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("H0"),
              @readable.Label("lmO"),
              @readable.Label("H2"),
              @readable.Label("H3"),
              @readable.Thm("EquivIntersection", () => thm_store.get("EquivIntersection")),
            ],
          ),
        ),
        @readable.have(
          "same_side((P, R), l)",
          "Psim_lR",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("notPQRl"),
              @readable.Prev,
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("l_line"),
            @readable.Prev,
            @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RayWellDefinedHalfway
fn step_169() -> Unit raise {
  thm_store.set("RayWellDefinedHalfway", @readable.prove(
    "∀ O : Point, ∀ P : Point, ∀ Q : Point, !(Q == O) && IN(P, DIFF(ray(O, Q), {O})) → SUBSET(ray(O, P), ray(O, Q))",
    @readable.steps(
      [
        @readable.intro_tac("forall O P Q, H1 H2"),
        @readable.consider(
          "m",
          "∃ m : (Point) -> Bool, Line(m) && IN(O, m) && IN(Q, m)",
          "OQm",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "IN(P, ray(O, Q)) && !(P == O) && NOTIN(O, Open((P, Q)))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "IN(P, m) && IN(P, DIFF(m, {O})) && IN(Q, DIFF(m, {O}))",
          "PQm_O",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OQm"),
              @readable.Label("H2'"),
              @readable.Thm("RayLine", () => thm_store.get("RayLine")),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
              @readable.Label("H2'"),
              @readable.Label("OQm"),
              @readable.Label("H1"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(O, Open((P, Q)))",
          "notPOQ",
          @readable.by(
            @readable.fol,
            [@readable.Label("H2'"), @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray"))],
          ),
        ),
        @readable.by(@readable.rewrite, [@readable.Thm("SUBSET", () => @sets.thm("SUBSET"))]),
        @readable.intro_tac("forall [X], XrayOP"),
        @readable.have(
          "IN(X, m) && NOTIN(O, Open((X, P)))",
          "XrOP",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
              @readable.Label("OQm"),
              @readable.Label("PQm_O"),
              @readable.Label("H2'"),
              @readable.Thm("RayLine", () => thm_store.get("RayLine")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(O, Q, X)",
          "OQXcol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OQm"),
              @readable.Prev,
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.assuming(
          "!(X == O)",
          "notXO",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("OriginInRay", () => thm_store.get("OriginInRay"))],
          ),
        ),
        @readable.have(
          "IN(X, DIFF(m, {O}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("XrOP"),
              @readable.Prev,
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(O, Open((X, Q)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OQm"),
              @readable.Prev,
              @readable.Label("PQm_O"),
              @readable.Label("XrOP"),
              @readable.Label("H2'"),
              @readable.Thm("IntervalTransitivity", () => thm_store.get("IntervalTransitivity")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("OQXcol"),
            @readable.Prev,
            @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RayWellDefined
fn step_172() -> Unit raise {
  thm_store.set("RayWellDefined", @readable.prove(
    "∀ O : Point, ∀ P : Point, ∀ Q : Point, !(Q == O) && IN(P, DIFF(ray(O, Q), {O})) → ray(O, P) == ray(O, Q)",
    @readable.steps(
      [
        @readable.intro_tac("forall O P Q, H1  H2"),
        @readable.have(
          "SUBSET(ray(O, P), ray(O, Q))",
          "PsubsetQ",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("RayWellDefinedHalfway", () => thm_store.get("RayWellDefinedHalfway")),
            ],
          ),
        ),
        @readable.have(
          "!(P == O) && Collinear(O, Q, P) && NOTIN(O, Open((P, Q)))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "IN(Q, DIFF(ray(O, P), {O}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2'"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Label("H1"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(ray(O, Q), ray(O, P))",
          "QsubsetP",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2'"),
              @readable.Prev,
              @readable.Thm("RayWellDefinedHalfway", () => thm_store.get("RayWellDefinedHalfway")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("PsubsetQ"),
            @readable.Label("QsubsetP"),
            @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OppositeRaysIntersect1pointHelp
fn step_175() -> Unit raise {
  thm_store.set("OppositeRaysIntersect1pointHelp", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ X : Point, IN(O, Open((A, B))) && IN(X, DIFF(ray(O, B), {O})) → NOTIN(X, ray(O, A)) && IN(O, Open((X, A)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B X, H1 H2"),
        @readable.have(
          "!(A == O) && !(A == B) && !(O == B) && Collinear(A, O, B)",
          "AOB",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "!(X == O) && Collinear(O, B, X) && NOTIN(O, Open((X, B)))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.consider(
          "m",
          "∃ m : (Point) -> Bool, Line(m) && IN(A, m) && IN(B, m)",
          "m_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("AOB"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "IN(O, m) && IN(X, m)",
          "Om",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("H2'"),
              @readable.Label("AOB"),
              @readable.Thm("CollinearLinear", () => thm_store.get("CollinearLinear")),
            ],
          ),
        ),
        @readable.have(
          "IN(A, DIFF(m, {O})) && IN(X, DIFF(m, {O})) && IN(B, DIFF(m, {O}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Prev,
              @readable.Label("H2'"),
              @readable.Label("AOB"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("m_line"),
            @readable.Label("Om"),
            @readable.Prev,
            @readable.Label("H2'"),
            @readable.Thm("IntervalTransitivity", () => thm_store.get("IntervalTransitivity")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            @readable.Thm("B1'", () => thm_store.get("B1'")),
            @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OppositeRaysIntersect1point
fn step_176() -> Unit raise {
  thm_store.set("OppositeRaysIntersect1point", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, IN(O, Open((A, B))) → INTER(ray(O, A), ray(O, B)) == {O}",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B, H1"),
        @readable.have(
          "!(A == O) && !(O == B)",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Rule(
              @equal.gsym,
              @readable.Thm("SUBSET_ANTISYM_EQ", () => @sets.thm("SUBSET_ANTISYM_EQ")),
            ),
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
          ],
        ),
        @readable.conj_tac(
          "Right",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("OriginInRay", () => thm_store.get("OriginInRay")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Thm(
              "OppositeRaysIntersect1pointHelp",
              () => thm_store.get("OppositeRaysIntersect1pointHelp"),
            ),
            @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
            @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// IntervalRay
fn step_180() -> Unit raise {
  thm_store.set("IntervalRay", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, IN(B, Open((A, C))) → ray(A, B) == ray(A, C)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("B1'", () => thm_store.get("B1'")),
        @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
        @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
      ],
    ),
  ))
}

///|
/// Reverse4Order
fn step_182() -> Unit raise {
  thm_store.set("Reverse4Order", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ordered(A, B, C, D) → ordered(D, C, B, A)",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("Ordered_DEF", () => thm_store.get("Ordered_DEF"))],
        ),
        @readable.by(@readable.fol, [@readable.Thm("B1'", () => thm_store.get("B1'"))]),
      ],
    ),
  ))
}

///|
/// TransitivityBetweennessHelp
fn step_184() -> Unit raise {
  thm_store.set("TransitivityBetweennessHelp", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, IN(B, Open((A, C))) && IN(C, Open((B, D))) → IN(B, Open((A, D)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1"),
        @readable.have(
          "IN(D, DIFF(ray(B, C), {B}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Prev,
            @readable.Thm(
              "OppositeRaysIntersect1pointHelp",
              () => thm_store.get("OppositeRaysIntersect1pointHelp"),
            ),
            @readable.Thm("B1'", () => thm_store.get("B1'")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// TransitivityBetweenness
fn step_185() -> Unit raise {
  thm_store.set("TransitivityBetweenness", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, IN(B, Open((A, C))) && IN(C, Open((B, D))) → ordered(A, B, C, D)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1"),
        @readable.have(
          "IN(B, Open((A, D)))",
          "ABD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "TransitivityBetweennessHelp",
                () => thm_store.get("TransitivityBetweennessHelp"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(C, Open((D, B))) && IN(B, Open((C, A)))",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "IN(C, Open((D, A)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm(
                "TransitivityBetweennessHelp",
                () => thm_store.get("TransitivityBetweennessHelp"),
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("ABD"),
            @readable.Prev,
            @readable.Thm("B1'", () => thm_store.get("B1'")),
            @readable.Thm("Ordered_DEF", () => thm_store.get("Ordered_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// IntervalsAreConvex
fn step_187() -> Unit raise {
  thm_store.set("IntervalsAreConvex", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, IN(B, Open((A, C))) → SUBSET(Open((A, B)), Open((A, C)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, H1"),
        @readable.have(
          "∀ X : Point, IN(X, Open((A, B))) → IN(X, Open((A, C)))",
          "",
          @readable.steps(
            [
              @readable.intro_tac("forall X, AXB"),
              @readable.have(
                "IN(X, DIFF(ray(B, A), {B}))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("AXB"),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
                  ],
                ),
              ),
              @readable.have(
                "IN(B, Open((X, C)))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Prev,
                    @readable.Thm(
                      "OppositeRaysIntersect1pointHelp",
                      () => thm_store.get("OppositeRaysIntersect1pointHelp"),
                    ),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("AXB"),
                  @readable.Prev,
                  @readable.Thm(
                    "TransitivityBetweennessHelp",
                    () => thm_store.get("TransitivityBetweennessHelp"),
                  ),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Thm("SUBSET", () => @sets.thm("SUBSET"))],
        ),
      ],
    ),
  ))
}

///|
/// TransitivityBetweennessVariant
fn step_188() -> Unit raise {
  thm_store.set("TransitivityBetweennessVariant", @readable.prove(
    "∀ A : Point, ∀ X : Point, ∀ B : Point, ∀ C : Point, IN(X, Open((A, B))) && IN(B, Open((A, C))) → ordered(A, X, B, C)",
    @readable.steps(
      [
        @readable.intro_tac("forall A X B C, H1"),
        @readable.have(
          "IN(X, DIFF(ray(B, A), {B}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
            ],
          ),
        ),
        @readable.have(
          "IN(B, Open((X, C)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Prev,
              @readable.Thm(
                "OppositeRaysIntersect1pointHelp",
                () => thm_store.get("OppositeRaysIntersect1pointHelp"),
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Prev,
            @readable.Thm("TransitivityBetweenness", () => thm_store.get("TransitivityBetweenness")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// Interval2sides2aLineHelp
fn step_190() -> Unit raise {
  thm_store.set("Interval2sides2aLineHelp", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ X : Point, IN(B, Open((A, C))) → NOTIN(X, Open((A, B))) || NOTIN(X, Open((B, C)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C X, H1"),
        @readable.assuming(
          "!NOTIN(X, Open((A, B)))",
          "AXB",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "ordered(A, X, B, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Label("H1"),
              @readable.Thm(
                "TransitivityBetweennessVariant",
                () => thm_store.get("TransitivityBetweennessVariant"),
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.ThmsTermRule(
              ths => tm => @meson.meson(ths, tm),
              [@readable.Prev, @readable.Thm("Ordered_DEF", () => thm_store.get("Ordered_DEF"))],
              "IN(B, Open((X, C)))",
            ),
            @readable.Thm("B1'", () => thm_store.get("B1'")),
            @readable.Thm("B3'", () => thm_store.get("B3'")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// Interval2sides2aLine
fn step_193() -> Unit raise {
  thm_store.set("Interval2sides2aLine", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ X : Point, Collinear(A, B, C) → NOTIN(X, Open((A, B))) || NOTIN(X, Open((A, C))) || NOTIN(X, Open((B, C)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C X, H1"),
        @readable.assuming(
          "!(A == B) && !(A == C) && !(B == C)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [@readable.Thm("B1'", () => thm_store.get("B1'")), @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))],
          ),
        ),
        @readable.have(
          "IN(B, Open((A, C))) || IN(C, Open((B, A))) || IN(A, Open((C, B)))",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Label("H1"), @readable.Thm("B3'", () => thm_store.get("B3'"))],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("Interval2sides2aLineHelp", () => thm_store.get("Interval2sides2aLineHelp")),
            @readable.Thm("B1'", () => thm_store.get("B1'")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// TwosidesTriangle2aLine
fn step_195() -> Unit raise {
  thm_store.set("TwosidesTriangle2aLine", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ l : (Point) -> Bool, Line(l) && !Collinear(A, B, C) → NOTIN(A, l) && NOTIN(B, l) && NOTIN(C, l) → !same_side((A, B), l) && !same_side((B, C), l) → same_side((A, C), l)",
    @readable.steps_then(
      [
        @readable.intro_tac("forall  A B C l, H1, off_l, H2"),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C)",
          "ABCdistinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "m",
          "∃ m : (Point) -> Bool, Line(m) && IN(A, m) && IN(C, m)",
          "m_line",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("I1", () => thm_store.get("I1"))]),
        ),
        @readable.assuming(
          "!(INTER(l, m) == {})",
          "lmIntersect",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("m_line"),
              @readable.Thm(
                "DisjointLinesImplySameSide",
                () => thm_store.get("DisjointLinesImplySameSide"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "Y",
          "∃ Y : Point, IN(Y, l) && IN(Y, m)",
          "Ylm",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("lmIntersect"),
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            ],
          ),
        ),
        @readable.consider(
          "X Z",
          "∃ X : Point, ∃ Z : Point, IN(X, l) && IN(X, Open((A, B))) && IN(Z, l) && IN(Z, Open((C, B)))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C) && IN(Y, DIFF(m, {A})) && IN(Y, DIFF(m, {C})) && IN(C, DIFF(m, {A})) && IN(A, DIFF(m, {C}))",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Label("Ylm"),
              @readable.Label("off_l"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Label("m_line"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.consider(
          "p",
          "∃ p : (Point) -> Bool, Line(p) && IN(B, p) && IN(A, p)",
          "p_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "q",
          "∃ q : (Point) -> Bool, Line(q) && IN(B, q) && IN(C, q)",
          "q_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "IN(X, p) && IN(Z, q)",
          "Xp",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("p_line"),
              @readable.Label("H2'"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Label("q_line"),
              @readable.Label("H2'"),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(A, q) && NOTIN(B, m) && NOTIN(C, p)",
          "vertex_off_line",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("q_line"),
              @readable.Label("m_line"),
              @readable.Label("p_line"),
              @readable.Label("H1"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(X, q) && same_side((X, A), q) && NOTIN(Z, p) && same_side((Z, C), p)",
          "Xsim_qA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("q_line"),
              @readable.Label("p_line"),
              @readable.Prev,
              @readable.Label("H2'"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
            ],
          ),
        ),
        @readable.have(
          "!(m == p) && !(m == q)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("vertex_off_line"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "INTER(p, m) == {A} && INTER(q, m) == {C}",
          "pmA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("p_line"),
              @readable.Label("m_line"),
              @readable.Label("q_line"),
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Label("Xp"),
              @readable.Label("H2'"),
              @readable.Thm("I1Uniqueness", () => thm_store.get("I1Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(Y, p) && NOTIN(Y, q)",
          "notYpq",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Thm("EquivIntersectionHelp", () => thm_store.get("EquivIntersectionHelp")),
            ],
          ),
        ),
        @readable.have(
          "IN(X, DIFF(ray(A, B), {A})) && IN(Z, DIFF(ray(C, B), {C}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2'"),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
              @readable.Label("H2'"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(X, m) && NOTIN(Z, m) && same_side((X, B), m) && same_side((B, Z), m)",
          "notXZm",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("vertex_off_line"),
              @readable.Prev,
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.have(
          "same_side((X, Z), m)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Prev,
              @readable.Label("vertex_off_line"),
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(X, Y, Z) && NOTIN(Y, Open((X, Z))) && !(Y == X) && !(Y == Z) && !(X == Z)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2'"),
              @readable.Label("Ylm"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("m_line"),
              @readable.Prev,
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Label("notXZm"),
              @readable.Label("Xsim_qA"),
              @readable.Label("Xp"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "IN(Z, Open((X, Y))) || IN(X, Open((Z, Y)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B3'", () => thm_store.get("B3'")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "ZXY | XZY    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["IN(X, Open((Z, Y)))", "IN(Z, Open((X, Y)))"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "!same_side((Z, Y), p)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("p_line"),
                      @readable.Label("Xp"),
                      @readable.Prev,
                      @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "!same_side((C, Y), p)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("p_line"),
                      @readable.Label("Xsim_qA"),
                      @readable.Label("vertex_off_line"),
                      @readable.Label("notYpq"),
                      @readable.Prev,
                      @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(A, Open((C, Y)))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("p_line"),
                      @readable.Label("m_line"),
                      @readable.Label("pmA"),
                      @readable.Label("Distinct"),
                      @readable.Prev,
                      @readable.Thm("EquivIntersection", () => thm_store.get("EquivIntersection")),
                      @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Label("Ylm"),
                    @readable.Label("off_l"),
                    @readable.Prev,
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
                    @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "!same_side((X, Y), q)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("q_line"),
                      @readable.Label("Xp"),
                      @readable.Prev,
                      @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "!same_side((A, Y), q)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("q_line"),
                      @readable.Label("Xsim_qA"),
                      @readable.Label("vertex_off_line"),
                      @readable.Label("notYpq"),
                      @readable.Prev,
                      @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(C, Open((Y, A)))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("q_line"),
                      @readable.Label("m_line"),
                      @readable.Label("pmA"),
                      @readable.Label("Distinct"),
                      @readable.Prev,
                      @readable.Thm("EquivIntersection", () => thm_store.get("EquivIntersection")),
                      @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                      @readable.Thm("B1'", () => thm_store.get("B1'")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Label("Ylm"),
                    @readable.Label("off_l"),
                    @readable.Prev,
                    @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
                    @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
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
/// LineUnionOf2Rays
fn step_197() -> Unit raise {
  thm_store.set("LineUnionOf2Rays", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l) → IN(O, Open((A, B))) → l == UNION(ray(O, A), ray(O, B))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B l, H1, H2"),
        @readable.have(
          "!(A == O) && !(O == B) && IN(O, l)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Label("H1"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(UNION(ray(O, A), ray(O, B)), l)",
          "AOBsub_l",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("RayLine", () => thm_store.get("RayLine")),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "∀ X : Point, IN(X, l) → IN(X, ray(O, A)) || IN(X, ray(O, B))",
          "",
          @readable.steps(
            [
              @readable.intro_tac("forall X, Xl"),
              @readable.assuming(
                "!IN(X, ray(O, B))",
                "notXrOB",
                @readable.by(@readable.fol, []),
              ),
              @readable.have(
                "Collinear(O, B, X) && Collinear(X, A, B) && Collinear(O, A, X)",
                "XABcol",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Label("H1"),
                    @readable.Label("Xl"),
                    @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
                  ],
                ),
              ),
              @readable.have(
                "IN(O, Open((X, B)))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("notXrOB"),
                    @readable.Label("Distinct"),
                    @readable.Prev,
                    @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "NOTIN(O, Open((X, A)))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Label("XABcol"),
                    @readable.Prev,
                    @readable.Label("H2"),
                    @readable.Thm("Interval2sides2aLine", () => thm_store.get("Interval2sides2aLine")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("Distinct"),
                  @readable.Label("XABcol"),
                  @readable.Prev,
                  @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(l, UNION(ray(O, A), ray(O, B)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_UNION", () => @sets.thm("IN_UNION")),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("AOBsub_l"),
            @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AtMost2Sides
fn step_201() -> Unit raise {
  thm_store.set("AtMost2Sides", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ l : (Point) -> Bool, Line(l) → NOTIN(A, l) && NOTIN(B, l) && NOTIN(C, l) → same_side((A, B), l) || same_side((A, C), l) || same_side((B, C), l)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C l, l_line, H2"),
        @readable.assuming(
          "!(A == C)",
          "notAC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("H2"),
              @readable.Thm("SameSideReflexive", () => thm_store.get("SameSideReflexive")),
            ],
          ),
        ),
        @readable.assuming(
          "Collinear(A, B, C)",
          "ABCcol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("H2"),
              @readable.Thm("TwosidesTriangle2aLine", () => thm_store.get("TwosidesTriangle2aLine")),
            ],
          ),
        ),
        @readable.consider(
          "m",
          "∃ m : (Point) -> Bool, Line(m) && IN(A, m) && IN(B, m) && IN(C, m)",
          "m_line",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notAC"),
              @readable.Prev,
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.assuming(
          "!(INTER(m, l) == {})",
          "m_lNot0",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("l_line"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Thm("NOT_IN_EMPTY", () => @sets.thm("NOT_IN_EMPTY")),
            ],
          ),
        ),
        @readable.consider(
          "X",
          "∃ X : Point, IN(X, l) && IN(X, m)",
          "Xlm",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
            ],
          ),
        ),
        @readable.have(
          "IN(A, DIFF(m, {X})) && IN(B, DIFF(m, {X})) && IN(C, DIFF(m, {X}))",
          "ABCm_X",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(X, Open((A, B))) || NOTIN(X, Open((A, C))) || NOTIN(X, Open((B, C)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABCcol"),
              @readable.Thm("Interval2sides2aLine", () => thm_store.get("Interval2sides2aLine")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("l_line"),
            @readable.Label("m_line"),
            @readable.Label("m_line"),
            @readable.Label("Xlm"),
            @readable.Label("H2"),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            @readable.Thm("I1Uniqueness", () => thm_store.get("I1Uniqueness")),
            @readable.Label("ABCm_X"),
            @readable.Prev,
            @readable.Thm("EquivIntersection", () => thm_store.get("EquivIntersection")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FourPointsOrder
fn step_203() -> Unit raise {
  thm_store.set("FourPointsOrder", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ X : Point, ∀ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l) && IN(C, l) && IN(X, l) → !(X == A) && !(X == B) && !(X == C) → IN(B, Open((A, C))) → ordered(X, A, B, C) || ordered(A, X, B, C) || ordered(A, B, X, C) || ordered(A, B, C, X)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C X l, H1, H2, H3"),
        @readable.have(
          "IN(A, Open((X, B))) || IN(X, Open((A, B))) || IN(X, Open((B, C))) || IN(C, Open((B, X)))",
          "",
          @readable.steps(
            [
              @readable.have(
                "!(A == B) && !(B == C)",
                "ABCdistinct",
                @readable.by(
                  @readable.fol,
                  [@readable.Label("H3"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
                ),
              ),
              @readable.have(
                "Collinear(A, B, X) && Collinear(A, C, X) && Collinear(C, B, X)",
                "ACXcol",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
                  ],
                ),
              ),
              @readable.have(
                "IN(A, Open((X, B))) || IN(X, Open((A, B))) || IN(B, Open((A, X)))",
                "3pos",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H2"),
                    @readable.Label("ABCdistinct"),
                    @readable.Prev,
                    @readable.Thm("B3'", () => thm_store.get("B3'")),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                  ],
                ),
              ),
              @readable.assuming(
                "IN(B, Open((A, X)))",
                "ABX",
                @readable.by(@readable.fol, [@readable.Label("3pos")]),
              ),
              @readable.have(
                "NOTIN(B, Open((C, X)))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("ACXcol"),
                    @readable.Label("H3"),
                    @readable.Prev,
                    @readable.Thm("Interval2sides2aLine", () => thm_store.get("Interval2sides2aLine")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("H2"),
                  @readable.Label("ABCdistinct"),
                  @readable.Label("ACXcol"),
                  @readable.Prev,
                  @readable.Thm("B3'", () => thm_store.get("B3'")),
                  @readable.Thm("B1'", () => thm_store.get("B1'")),
                  @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("H3"),
            @readable.Thm("B1'", () => thm_store.get("B1'")),
            @readable.Thm("TransitivityBetweenness", () => thm_store.get("TransitivityBetweenness")),
            @readable.Thm(
              "TransitivityBetweennessVariant",
              () => thm_store.get("TransitivityBetweennessVariant"),
            ),
            @readable.Thm("Reverse4Order", () => thm_store.get("Reverse4Order")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// HilbertAxiomRedundantByMoore
fn step_205() -> Unit raise {
  thm_store.set("HilbertAxiomRedundantByMoore", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l) && IN(C, l) && IN(D, l) → !(A == B) && !(A == C) && !(A == D) && !(B == C) && !(B == D) && !(C == D) → ordered(D, A, B, C) || ordered(A, D, B, C) || ordered(A, B, D, C) || ordered(A, B, C, D) || ordered(D, A, C, B) || ordered(A, D, C, B) || ordered(A, C, D, B) || ordered(A, C, B, D) || ordered(D, C, A, B) || ordered(C, D, A, B) || ordered(C, A, D, B) || ordered(C, A, B, D)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D l, H1, H2"),
        @readable.have(
          "Collinear(A, B, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(B, Open((A, C))) || IN(C, Open((A, B))) || IN(A, Open((C, B)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Thm("B3'", () => thm_store.get("B3'")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Thm("FourPointsOrder", () => thm_store.get("FourPointsOrder")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorTransitivity
fn step_207() -> Unit raise {
  thm_store.set("InteriorTransitivity", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ M : Point, ∀ G : Point, IN(G, int_angle(A, O, B)) && IN(M, int_angle(A, O, G)) → IN(M, int_angle(A, O, B))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B M G, GintAOB MintAOG"),
        @readable.have(
          "!Collinear(A, O, B)",
          "AOBncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("GintAOB"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.consider(
          "G'",
          "∃ G' : Point, IN(G', Open((A, B))) && IN(G', DIFF(ray(O, G), {O}))",
          "CrossG",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("GintAOB"),
              @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM")),
            ],
          ),
        ),
        @readable.have(
          "IN(M, int_angle(A, O, G'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("MintAOG"),
              @readable.Prev,
              @readable.Thm("InteriorWellDefined", () => thm_store.get("InteriorWellDefined")),
            ],
          ),
        ),
        @readable.consider(
          "M'",
          "∃ M' : Point, IN(M', Open((A, G'))) && IN(M', DIFF(ray(O, M), {O}))",
          "CrossM",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM"))],
          ),
        ),
        @readable.have(
          "!(M' == O) && !(M == O) && Collinear(O, M, M') && NOTIN(O, Open((M', M)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "IN(M, DIFF(ray(O, M'), {O}))",
          "MrOM'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(Open((A, G')), Open((A, B))) && IN(M', Open((A, B)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CrossG"),
              @readable.Thm("IntervalsAreConvex", () => thm_store.get("IntervalsAreConvex")),
              @readable.Label("CrossM"),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "IN(M', int_angle(A, O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AOBncol"),
              @readable.Prev,
              @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("MrOM'"),
            @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// HalfPlaneConvexNonempty
fn step_210() -> Unit raise {
  thm_store.set("HalfPlaneConvexNonempty", @readable.prove(
    "∀ l : (Point) -> Bool, ∀ H : (Point) -> Bool, ∀ A : Point, Line(l) && NOTIN(A, l) → H == {(X : Point) | NOTIN(X, l) && same_side((X, A), l)} → !(H == {}) && SUBSET(H, complement(l)) && Convex(H)",
    @readable.steps(
      [
        @readable.intro_tac("forall l H A, l_line, HalfPlane"),
        @readable.have(
          "∀ X : Point, IN(X, H) == (NOTIN(X, l) && same_side((X, A), l))",
          "Hdef",
          @readable.by(
            @readable.simplify,
            [
              @readable.Label("HalfPlane"),
              @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(H, complement(l))",
          "Hsub",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_PlaneComplement", () => thm_store.get("IN_PlaneComplement")),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "same_side((A, A), l) && IN(A, H)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Thm("SameSideReflexive", () => thm_store.get("SameSideReflexive")),
              @readable.Label("Hdef"),
            ],
          ),
        ),
        @readable.have(
          "!(H == {})",
          "Hnonempty",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
            ],
          ),
        ),
        @readable.have(
          "∀ P : Point, ∀ Q : Point, ∀ X : Point, IN(P, H) && IN(Q, H) && IN(X, Open((P, Q))) → IN(X, H)",
          "",
          @readable.steps(
            [
              @readable.intro_tac("forall P Q X, PXQ"),
              @readable.have(
                "NOTIN(P, l) && same_side((P, A), l) && NOTIN(Q, l) && same_side((Q, A), l)",
                "PQinH",
                @readable.by(@readable.fol, [@readable.Prev, @readable.Label("Hdef")]),
              ),
              @readable.have(
                "same_side((P, Q), l)",
                "Psim_lQ",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("l_line"),
                    @readable.Prev,
                    @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
                    @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                  ],
                ),
              ),
              @readable.have(
                "NOTIN(X, l)",
                "notXl",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("PXQ"),
                    @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "SUBSET(Open((X, P)), Open((P, Q)))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("PXQ"),
                    @readable.Thm("IntervalsAreConvex", () => thm_store.get("IntervalsAreConvex")),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
                  ],
                ),
              ),
              @readable.have(
                "same_side((X, P), l)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("l_line"),
                    @readable.Prev,
                    @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
                    @readable.Label("Psim_lQ"),
                    @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                  ],
                ),
              ),
              @readable.have(
                "same_side((X, A), l)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("l_line"),
                    @readable.Label("notXl"),
                    @readable.Label("PQinH"),
                    @readable.Prev,
                    @readable.Label("Psim_lQ"),
                    @readable.Label("PQinH"),
                    @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [@readable.Prev, @readable.Label("notXl"), @readable.Label("Hdef")],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Hnonempty"),
            @readable.Label("Hsub"),
            @readable.Prev,
            @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            @readable.Thm("CONVEX", () => thm_store.get("CONVEX")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// PlaneSeparation
fn step_214() -> Unit raise {
  thm_store.set("PlaneSeparation", @readable.prove(
    "∀ l : (Point) -> Bool, Line(l) → (∃ H1 : (Point) -> Bool, ∃ H2 : (Point) -> Bool, INTER(H1, H2) == {} && !(H1 == {}) && !(H2 == {}) && Convex(H1) && Convex(H2) && complement(l) == UNION(H1, H2) && (∀ P : Point, ∀ Q : Point, IN(P, H1) && IN(Q, H2) → !same_side((P, Q), l)))",
    @readable.steps(
      [
        @readable.intro_tac("forall l, l_line"),
        @readable.consider(
          "A",
          "∃ A : Point, NOTIN(A, l)",
          "notAl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Thm("ExistsPointOffLine", () => thm_store.get("ExistsPointOffLine")),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(E, l) && !(A == E)",
          "El",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Thm("I2", () => thm_store.get("I2")),
              @readable.Prev,
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.consider(
          "B",
          "∃ B : Point, IN(E, Open((A, B))) && !(E == B) && Collinear(A, E, B)",
          "AEB",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B2'", () => thm_store.get("B2'")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(B, l)",
          "notBl",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("l_line"),
              @readable.Label("El"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Label("notAl"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((A, B), l)",
          "Ansim_lB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("El"),
              @readable.Label("AEB"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "H1 H2",
          "∃ H1 : (Point) -> Bool, ∃ H2 : (Point) -> Bool, H1 == {(X : Point) | NOTIN(X, l) && same_side((X, A), l)} && H2 == {(X : Point) | NOTIN(X, l) && same_side((X, B), l)}",
          "H12sets",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "∀ X : Point, IN(X, H1) == (NOTIN(X, l) && same_side((X, A), l)) && IN(X, H2) == (NOTIN(X, l) && same_side((X, B), l))",
          "H12def",
          @readable.by(
            @readable.simplify,
            [@readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")), @readable.Prev],
          ),
        ),
        @readable.have(
          "INTER(H1, H2) == {}",
          "H12disjoint",
          @readable.steps(
            [
              @readable.assuming(
                "!(INTER(H1, H2) == {})",
                "nonempty",
                @readable.by(@readable.fol, []),
              ),
              @readable.consider(
                "V",
                "∃ V : Point, IN(V, H1) && IN(V, H2)",
                "VinH12",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
                    @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                  ],
                ),
              ),
              @readable.have(
                "NOTIN(V, l) && same_side((V, A), l) && NOTIN(V, l) && same_side((V, B), l)",
                "",
                @readable.by(@readable.fol, [@readable.Prev, @readable.Label("H12def")]),
              ),
              @readable.have(
                "same_side((A, B), l)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("l_line"),
                    @readable.Prev,
                    @readable.Label("notAl"),
                    @readable.Label("notBl"),
                    @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
                    @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                  ],
                ),
              ),
              @readable.by(@readable.fol, [@readable.Prev, @readable.Label("Ansim_lB")]),
            ],
          ),
        ),
        @readable.have(
          "!(H1 == {}) && !(H2 == {}) && SUBSET(H1, complement(l)) && SUBSET(H2, complement(l)) && Convex(H1) && Convex(H2)",
          "H12convex_nonempty",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("notAl"),
              @readable.Label("notBl"),
              @readable.Label("H12sets"),
              @readable.Thm("HalfPlaneConvexNonempty", () => thm_store.get("HalfPlaneConvexNonempty")),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(UNION(H1, H2), complement(l))",
          "H12sub",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H12convex_nonempty"),
              @readable.Thm("UNION_SUBSET", () => @sets.thm("UNION_SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "∀ C : Point, IN(C, complement(l)) → IN(C, UNION(H1, H2))",
          "",
          @readable.steps(
            [
              @readable.intro_tac("forall C, compl"),
              @readable.have(
                "NOTIN(C, l)",
                "notCl",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("IN_PlaneComplement", () => thm_store.get("IN_PlaneComplement")),
                  ],
                ),
              ),
              @readable.have(
                "same_side((C, A), l) || same_side((C, B), l)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("l_line"),
                    @readable.Label("notAl"),
                    @readable.Label("notBl"),
                    @readable.Prev,
                    @readable.Label("Ansim_lB"),
                    @readable.Thm("AtMost2Sides", () => thm_store.get("AtMost2Sides")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("notCl"),
                  @readable.Prev,
                  @readable.Label("H12def"),
                  @readable.Thm("IN_UNION", () => @sets.thm("IN_UNION")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "SUBSET(complement(l), UNION(H1, H2))",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("SUBSET", () => @sets.thm("SUBSET"))],
          ),
        ),
        @readable.have(
          "complement(l) == UNION(H1, H2)",
          "compl_H1unionH2",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H12sub"),
              @readable.Prev,
              @readable.Thm("SUBSET_ANTISYM", () => @sets.thm("SUBSET_ANTISYM")),
            ],
          ),
        ),
        @readable.have(
          "∀ P : Point, ∀ Q : Point, IN(P, H1) && IN(Q, H2) → !same_side((P, Q), l)",
          "opp_sides",
          @readable.steps(
            [
              @readable.intro_tac("forall P Q, both"),
              @readable.have(
                "NOTIN(P, l) && same_side((P, A), l) && NOTIN(Q, l) && same_side((Q, B), l)",
                "PH1_QH2",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H12def"),
                    @readable.Thm("IN", () => @sets.thm("IN")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("l_line"),
                  @readable.Prev,
                  @readable.Label("notAl"),
                  @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
                  @readable.Label("notBl"),
                  @readable.Label("Ansim_lB"),
                  @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H12disjoint"),
            @readable.Label("H12convex_nonempty"),
            @readable.Label("compl_H1unionH2"),
            @readable.Label("opp_sides"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// TetralateralSymmetry
fn step_218() -> Unit raise {
  thm_store.set("TetralateralSymmetry", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, Tetralateral(A, B, C, D) → Tetralateral(B, C, D, A) && Tetralateral(A, B, D, C)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1"),
        @readable.have(
          "!Collinear(A, B, D) && !Collinear(B, D, C) && !Collinear(D, C, A) && !Collinear(C, A, B)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("H1"),
            @readable.Prev,
            @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EasyEmptyIntersectionsTetralateralHelp
fn step_220() -> Unit raise {
  thm_store.set("EasyEmptyIntersectionsTetralateralHelp", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, Tetralateral(A, B, C, D) → INTER(Open((A, B)), Open((B, C))) == {}",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1"),
        @readable.have(
          "∀ X : Point, IN(X, Open((B, C))) → NOTIN(X, Open((A, B)))",
          "",
          @readable.steps(
            [
              @readable.intro_tac("forall X, BXC"),
              @readable.have(
                "!Collinear(A, B, C) && Collinear(B, X, C) && !(X == B)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
                    @readable.Prev,
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                  ],
                ),
              ),
              @readable.have(
                "!Collinear(A, X, B)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm(
                      "NoncollinearityExtendsToLine",
                      () => thm_store.get("NoncollinearityExtendsToLine"),
                    ),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Prev,
                  @readable.Thm("B1'", () => thm_store.get("B1'")),
                  @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("DisjointOneNotOther", () => thm_store.get("DisjointOneNotOther")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EasyEmptyIntersectionsTetralateral
fn step_221() -> Unit raise {
  thm_store.set("EasyEmptyIntersectionsTetralateral", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, Tetralateral(A, B, C, D) → INTER(Open((A, B)), Open((B, C))) == {} && INTER(Open((B, C)), Open((C, D))) == {} && INTER(Open((C, D)), Open((D, A))) == {} && INTER(Open((D, A)), Open((A, B))) == {}",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1"),
        @readable.have(
          "Tetralateral(B, C, D, A) && Tetralateral(C, D, A, B) && Tetralateral(D, A, B, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("TetralateralSymmetry", () => thm_store.get("TetralateralSymmetry")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Prev,
            @readable.Thm(
              "EasyEmptyIntersectionsTetralateralHelp",
              () => thm_store.get("EasyEmptyIntersectionsTetralateralHelp"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SegmentSameSideOppositeLine
fn step_224() -> Unit raise {
  thm_store.set("SegmentSameSideOppositeLine", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ a : (Point) -> Bool, ∀ c : (Point) -> Bool, Quadrilateral(A, B, C, D) → Line(a) && IN(A, a) && IN(B, a) → Line(c) && IN(C, c) && IN(D, c) → same_side((A, B), c) || same_side((C, D), a)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D a c, H1, a_line, c_line"),
        @readable.assuming(
          "!same_side((C, D), a)",
          "CDnsim_a",
          @readable.by(@readable.fol, []),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, a) && IN(G, Open((C, D)))",
          "CGD",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("a_line"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, c) && Collinear(G, B, A)",
          "Gc",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("c_line"),
              @readable.Prev,
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Label("a_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, C, D) && !Collinear(C, D, A) && INTER(Open((A, B)), Open((C, D))) == {}",
          "quadABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(A, c) && NOTIN(B, c) && !(A == G) && !(B == G)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("c_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Label("Gc"),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(G, Open((A, B)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("quadABCD"),
              @readable.Label("CGD"),
              @readable.Thm("DisjointOneNotOther", () => thm_store.get("DisjointOneNotOther")),
            ],
          ),
        ),
        @readable.have(
          "IN(A, DIFF(ray(G, B), {G}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("Gc"),
              @readable.Prev,
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("c_line"),
            @readable.Label("Gc"),
            @readable.Label("Distinct"),
            @readable.Prev,
            @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConvexImpliesQuad
fn step_226() -> Unit raise {
  thm_store.set("ConvexImpliesQuad", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, Tetralateral(A, B, C, D) → IN(C, int_angle(D, A, B)) && IN(D, int_angle(A, B, C)) → Quadrilateral(A, B, C, D)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1, H2"),
        @readable.have(
          "!(A == B) && !(B == C) && !(A == D)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "a",
          "∃ a : (Point) -> Bool, Line(a) && IN(A, a) && IN(B, a)",
          "a_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "b",
          "∃ b : (Point) -> Bool, Line(b) && IN(B, b) && IN(C, b)",
          "b_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "d",
          "∃ d : (Point) -> Bool, Line(d) && IN(D, d) && IN(A, d)",
          "d_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "SUBSET(Open((B, C)), b) && SUBSET(Open((A, B)), a)",
          "BCbABa",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("b_line"),
              @readable.Label("a_line"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            ],
          ),
        ),
        @readable.have(
          "same_side((D, A), b) && same_side((C, D), a)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Label("a_line"),
              @readable.Label("b_line"),
              @readable.Label("d_line"),
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.have(
          "INTER(b, Open((D, A))) == {} && INTER(a, Open((C, D))) == {}",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("b_line"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("BCbABa"),
            @readable.Prev,
            @readable.Thm("INTER_TENSOR", () => thm_store.get("INTER_TENSOR")),
            @readable.Thm("SUBSET_REFL", () => @sets.thm("SUBSET_REFL")),
            @readable.Thm("SUBSET_EMPTY", () => @sets.thm("SUBSET_EMPTY")),
            @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// DiagonalsIntersectImpliesConvexQuad
fn step_227() -> Unit raise {
  thm_store.set("DiagonalsIntersectImpliesConvexQuad", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ G : Point, !Collinear(B, C, D) → IN(G, Open((A, C))) && IN(G, Open((B, D))) → ConvexQuadrilateral(A, B, C, D)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D G, BCDncol, DiagInt"),
        @readable.have(
          "!(B == C) && !(B == D) && !(C == D) && !(C == A) && !(A == G) && !(D == G) && !(B == G)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BCDncol"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Label("DiagInt"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(A, G, C) && Collinear(B, G, D)",
          "Gcols",
          @readable.by(
            @readable.fol,
            [@readable.Label("DiagInt"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "!Collinear(C, D, G) && !Collinear(B, C, G)",
          "Gncols",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BCDncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("Distinct"),
              @readable.Label("Gcols"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(C, D, A)",
          "CDAncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("Distinct"),
              @readable.Label("Gcols"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, B, C) && !Collinear(D, A, G)",
          "ABCncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Gncols"),
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("Distinct"),
              @readable.Label("Gcols"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(D, A, B)",
          "DABncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("Distinct"),
              @readable.Label("Gcols"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(A == D)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DABncol"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "Tetralateral(A, B, C, D)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Label("BCDncol"),
              @readable.Label("CDAncol"),
              @readable.Label("DABncol"),
              @readable.Label("ABCncol"),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(A, DIFF(ray(C, G), {C})) && IN(B, DIFF(ray(D, G), {D})) && IN(C, DIFF(ray(A, G), {A})) && IN(D, DIFF(ray(B, G), {B}))",
          "ArCG",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DiagInt"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, int_angle(B, C, D)) && IN(G, int_angle(C, D, A)) && IN(G, int_angle(D, A, B)) && IN(G, int_angle(A, B, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BCDncol"),
              @readable.Label("CDAncol"),
              @readable.Label("DABncol"),
              @readable.Label("ABCncol"),
              @readable.Label("DiagInt"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
            ],
          ),
        ),
        @readable.have(
          "IN(A, int_angle(B, C, D)) && IN(B, int_angle(C, D, A)) && IN(C, int_angle(D, A, B)) && IN(D, int_angle(A, B, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("ArCG"),
              @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("TetraABCD"),
            @readable.Prev,
            @readable.Thm("ConvexImpliesQuad", () => thm_store.get("ConvexImpliesQuad")),
            @readable.Thm("ConvexQuad_DEF", () => thm_store.get("ConvexQuad_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// DoubleNotSimImpliesDiagonalsIntersect
fn step_230() -> Unit raise {
  thm_store.set("DoubleNotSimImpliesDiagonalsIntersect", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ l : (Point) -> Bool, ∀ m : (Point) -> Bool, Line(l) && IN(A, l) && IN(C, l) → Line(m) && IN(B, m) && IN(D, m) → Tetralateral(A, B, C, D) → !same_side((B, D), l) → !same_side((A, C), m) → (∃ G : Point, IN(G, INTER(Open((A, C)), Open((B, D))))) && ConvexQuadrilateral(A, B, C, D)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D l m, l_line, m_line, H1, H2, H3"),
        @readable.have(
          "!Collinear(A, B, C) && !Collinear(B, C, D) && !Collinear(C, D, A) && !Collinear(D, A, B)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, Open((A, C))) && IN(G, m)",
          "AGC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Label("m_line"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, l)",
          "Gl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Prev,
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(A, m) && NOTIN(B, l) && NOTIN(D, l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Label("m_line"),
              @readable.Label("l_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!(l == m) && IN(B, DIFF(m, {G})) && IN(D, DIFF(m, {G}))",
          "BDm_G",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("l_line"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Label("m_line"),
              @readable.Label("Gl"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "INTER(l, m) == {G}",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Prev,
              @readable.Label("Gl"),
              @readable.Label("AGC"),
              @readable.Thm("I1Uniqueness", () => thm_store.get("I1Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, Open((B, D)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Prev,
              @readable.Label("BDm_G"),
              @readable.Label("H2"),
              @readable.Thm("EquivIntersection", () => thm_store.get("EquivIntersection")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("AGC"),
            @readable.Prev,
            @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            @readable.Label("TetraABCD"),
            @readable.Thm(
              "DiagonalsIntersectImpliesConvexQuad",
              () => thm_store.get("DiagonalsIntersectImpliesConvexQuad"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ConvexQuadImpliesDiagonalsIntersect
fn step_232() -> Unit raise {
  thm_store.set("ConvexQuadImpliesDiagonalsIntersect", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ l : (Point) -> Bool, ∀ m : (Point) -> Bool, Line(l) && IN(A, l) && IN(C, l) → Line(m) && IN(B, m) && IN(D, m) → ConvexQuadrilateral(A, B, C, D) → !same_side((B, D), l) && !same_side((A, C), m) && (∃ G : Point, IN(G, INTER(Open((A, C)), Open((B, D))))) && !Quadrilateral(A, B, D, C)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D l m, l_line, m_line, ConvQuadABCD"),
        @readable.have(
          "Tetralateral(A, B, C, D) && IN(A, int_angle(B, C, D)) && IN(D, int_angle(A, B, C))",
          "convquadABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ConvQuadABCD"),
              @readable.Thm("ConvexQuad_DEF", () => thm_store.get("ConvexQuad_DEF")),
              @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((B, D), l) && !same_side((A, C), m)",
          "opp_sides",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("convquadABCD"),
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Thm("InteriorOpposite", () => thm_store.get("InteriorOpposite")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, INTER(Open((A, C)), Open((B, D))))",
          "Gexists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Label("convquadABCD"),
              @readable.Label("opp_sides"),
              @readable.Thm(
                "DoubleNotSimImpliesDiagonalsIntersect",
                () => thm_store.get("DoubleNotSimImpliesDiagonalsIntersect"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!(INTER(Open((B, D)), Open((C, A))) == {})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
            ],
          ),
        ),
        @readable.have(
          "!Quadrilateral(A, B, D, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Label("opp_sides"), @readable.Label("Gexists"), @readable.Prev],
        ),
      ],
    ),
  ))
}

///|
/// FourChoicesTetralateralHelp
fn step_235() -> Unit raise {
  thm_store.set("FourChoicesTetralateralHelp#v1", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, Tetralateral(A, B, C, D) && IN(C, int_angle(D, A, B)) → ConvexQuadrilateral(A, B, C, D) || IN(C, int_triangle(D, A, B))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1 CintDAB"),
        @readable.have(
          "!(A == B) && !(D == A) && !(A == C) && !(B == D) && !Collinear(A, B, C) && !Collinear(B, C, D) && !Collinear(C, D, A) && !Collinear(D, A, B)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "a d",
          "∃ a : (Point) -> Bool, ∃ d : (Point) -> Bool, Line(a) && IN(A, a) && IN(B, a) && Line(d) && IN(D, d) && IN(A, d)",
          "ad_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "l m",
          "∃ l : (Point) -> Bool, ∃ m : (Point) -> Bool, Line(l) && IN(A, l) && IN(C, l) && Line(m) && IN(B, m) && IN(D, m)",
          "lm_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(C, a) && NOTIN(C, d) && NOTIN(B, l) && NOTIN(D, l) && NOTIN(A, m) && NOTIN(C, m) && !Collinear(A, B, D) && !Collinear(B, D, A)",
          "tetra'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Label("ad_line"),
              @readable.Label("lm_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((B, D), l)",
          "Bsim_lD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CintDAB"),
              @readable.Label("lm_line"),
              @readable.Thm("InteriorOpposite", () => thm_store.get("InteriorOpposite")),
              @readable.Prev,
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.assuming(
          "same_side((A, C), m)",
          "same",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("lm_line"),
              @readable.Label("H1"),
              @readable.Label("Bsim_lD"),
              @readable.Thm(
                "DoubleNotSimImpliesDiagonalsIntersect",
                () => thm_store.get("DoubleNotSimImpliesDiagonalsIntersect"),
              ),
            ],
          ),
        ),
        @readable.have(
          "same_side((C, A), m)",
          "Csim_mA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("lm_line"),
              @readable.Prev,
              @readable.Label("tetra'"),
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.have(
          "same_side((C, B), d) && same_side((C, D), a)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ad_line"),
              @readable.Label("CintDAB"),
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.have(
          "IN(C, int_angle(A, B, D)) && IN(C, int_angle(B, D, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("tetra'"),
              @readable.Label("ad_line"),
              @readable.Label("lm_line"),
              @readable.Label("Csim_mA"),
              @readable.Prev,
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("CintDAB"),
            @readable.Prev,
            @readable.Thm("IN_InteriorTriangle", () => thm_store.get("IN_InteriorTriangle")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// FourChoicesTetralateralHelp
fn step_237() -> Unit raise {
  thm_store.set("FourChoicesTetralateralHelp", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, Tetralateral(A, B, C, D) && IN(C, int_angle(D, A, B)) → ConvexQuadrilateral(A, B, C, D) || IN(C, int_triangle(D, A, B))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1 CintDAB"),
        @readable.have(
          "!(A == B) && !(D == A) && !(A == C) && !(B == D) && !Collinear(A, B, C) && !Collinear(B, C, D) && !Collinear(C, D, A) && !Collinear(D, A, B)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "a d",
          "∃ a : (Point) -> Bool, ∃ d : (Point) -> Bool, Line(a) && IN(A, a) && IN(B, a) && Line(d) && IN(D, d) && IN(A, d)",
          "ad_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "l m",
          "∃ l : (Point) -> Bool, ∃ m : (Point) -> Bool, Line(l) && IN(A, l) && IN(C, l) && Line(m) && IN(B, m) && IN(D, m)",
          "lm_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(C, a) && NOTIN(C, d) && NOTIN(B, l) && NOTIN(D, l) && NOTIN(A, m) && NOTIN(C, m) && !Collinear(A, B, D) && !Collinear(B, D, A)",
          "tetra'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Label("ad_line"),
              @readable.Label("lm_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((B, D), l)",
          "Bsim_lD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CintDAB"),
              @readable.Label("lm_line"),
              @readable.Thm("InteriorOpposite", () => thm_store.get("InteriorOpposite")),
              @readable.Prev,
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.assuming(
          "same_side((A, C), m)",
          "same",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("lm_line"),
              @readable.Label("H1"),
              @readable.Label("Bsim_lD"),
              @readable.Thm(
                "DoubleNotSimImpliesDiagonalsIntersect",
                () => thm_store.get("DoubleNotSimImpliesDiagonalsIntersect"),
              ),
            ],
          ),
        ),
        @readable.have(
          "same_side((C, A), m)",
          "Csim_mA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("lm_line"),
              @readable.Prev,
              @readable.Label("tetra'"),
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.have(
          "same_side((C, B), d) && same_side((C, D), a)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ad_line"),
              @readable.Label("CintDAB"),
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.have(
          "IN(C, int_angle(A, B, D)) && IN(C, int_angle(B, D, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("tetra'"),
              @readable.Label("ad_line"),
              @readable.Label("lm_line"),
              @readable.Label("Csim_mA"),
              @readable.Prev,
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("CintDAB"),
            @readable.Prev,
            @readable.Thm("IN_InteriorTriangle", () => thm_store.get("IN_InteriorTriangle")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorTriangleSymmetry
fn step_238() -> Unit raise {
  thm_store.set("InteriorTriangleSymmetry", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ P : Point, IN(P, int_triangle(A, B, C)) → IN(P, int_triangle(B, C, A))",
    @readable.by(
      @readable.fol,
      [@readable.Thm("IN_InteriorTriangle", () => thm_store.get("IN_InteriorTriangle"))],
    ),
  ))
}

///|
/// FourChoicesTetralateral
fn step_239() -> Unit raise {
  thm_store.set("FourChoicesTetralateral", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ a : (Point) -> Bool, Tetralateral(A, B, C, D) → Line(a) && IN(A, a) && IN(B, a) → same_side((C, D), a) → ConvexQuadrilateral(A, B, C, D) || ConvexQuadrilateral(A, B, D, C) || IN(D, int_triangle(A, B, C)) || IN(C, int_triangle(D, A, B))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C D a, H1, a_line, Csim_aD"),
        @readable.have(
          "!(A == B) && !Collinear(A, B, C) && !Collinear(C, D, A) && !Collinear(D, A, B) && Tetralateral(A, B, D, C)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
              @readable.Thm("TetralateralSymmetry", () => thm_store.get("TetralateralSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(C, A, D) && NOTIN(C, a) && NOTIN(D, a)",
          "notCDa",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("a_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "IN(C, int_angle(D, A, B)) || IN(D, int_angle(C, A, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Label("a_line"),
              @readable.Prev,
              @readable.Label("Csim_aD"),
              @readable.Thm("AngleOrdering", () => thm_store.get("AngleOrdering")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "CintDAB | DintCAB    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["IN(C, int_angle(D, A, B))", "IN(D, int_angle(C, A, B))"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "ConvexQuadrilateral(A, B, C, D) || IN(C, int_triangle(D, A, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H1"),
                      @readable.Prev,
                      @readable.Thm(
                        "FourChoicesTetralateralHelp",
                        () => thm_store.get("FourChoicesTetralateralHelp"),
                      ),
                    ],
                  ),
                ),
                @readable.by(@readable.fol, [@readable.Prev]),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "ConvexQuadrilateral(A, B, D, C) || IN(D, int_triangle(C, A, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("TetraABCD"),
                      @readable.Prev,
                      @readable.Thm(
                        "FourChoicesTetralateralHelp",
                        () => thm_store.get("FourChoicesTetralateralHelp"),
                      ),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm(
                      "InteriorTriangleSymmetry",
                      () => thm_store.get("InteriorTriangleSymmetry"),
                    ),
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
/// QuadrilateralSymmetry
fn step_242() -> Unit raise {
  thm_store.set("QuadrilateralSymmetry", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, Quadrilateral(A, B, C, D) → Quadrilateral(B, C, D, A) && Quadrilateral(C, D, A, B) && Quadrilateral(D, A, B, C)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
        @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
        @readable.Thm("TetralateralSymmetry", () => thm_store.get("TetralateralSymmetry")),
        @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
      ],
    ),
  ))
}

///|
/// FiveChoicesQuadrilateral
fn step_244() -> Unit raise {
  thm_store.set("FiveChoicesQuadrilateral", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ l : (Point) -> Bool, ∀ m : (Point) -> Bool, Quadrilateral(A, B, C, D) → Line(l) && IN(A, l) && IN(C, l) && Line(m) && IN(B, m) && IN(D, m) → (ConvexQuadrilateral(A, B, C, D) || IN(A, int_triangle(B, C, D)) || IN(B, int_triangle(C, D, A)) || IN(C, int_triangle(D, A, B)) || IN(D, int_triangle(A, B, C))) && (!same_side((B, D), l) || !same_side((A, C), m))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D l m, H1, lm_line"),
        @readable.have(
          "Tetralateral(A, B, C, D)",
          "H1Tetra",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(A == D) && !(B == C) && !(C == D)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1Tetra"),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "a c",
          "∃ a : (Point) -> Bool, ∃ c : (Point) -> Bool, Line(a) && IN(A, a) && IN(B, a) && Line(c) && IN(C, c) && IN(D, c)",
          "ac_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "Quadrilateral(C, D, A, B) && Tetralateral(C, D, A, B)",
          "tetraCDAB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("QuadrilateralSymmetry", () => thm_store.get("QuadrilateralSymmetry")),
              @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!ConvexQuadrilateral(A, B, D, C) && !ConvexQuadrilateral(C, D, B, A)",
          "notconvquad",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm(
                "ConvexQuadImpliesDiagonalsIntersect",
                () => thm_store.get("ConvexQuadImpliesDiagonalsIntersect"),
              ),
            ],
          ),
        ),
        @readable.have(
          "ConvexQuadrilateral(A, B, C, D) || IN(A, int_triangle(B, C, D)) || IN(B, int_triangle(C, D, A)) || IN(C, int_triangle(D, A, B)) || IN(D, int_triangle(A, B, C))",
          "5choices",
          @readable.steps(
            [
              @readable.have(
                "same_side((A, B), c) || same_side((C, D), a)",
                "2pos",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Label("ac_line"),
                    @readable.Thm(
                      "SegmentSameSideOppositeLine",
                      () => thm_store.get("SegmentSameSideOppositeLine"),
                    ),
                  ],
                ),
              ),
              @readable.assuming(
                "same_side((A, B), c)",
                "Asym_cB",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("2pos"),
                    @readable.Label("H1Tetra"),
                    @readable.Label("ac_line"),
                    @readable.Label("notconvquad"),
                    @readable.Thm(
                      "FourChoicesTetralateral",
                      () => thm_store.get("FourChoicesTetralateral"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "ConvexQuadrilateral(C, D, A, B) || IN(B, int_triangle(C, D, A)) || IN(A, int_triangle(B, C, D))",
                "X1",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("tetraCDAB"),
                    @readable.Label("ac_line"),
                    @readable.Prev,
                    @readable.Label("notconvquad"),
                    @readable.Thm(
                      "FourChoicesTetralateral",
                      () => thm_store.get("FourChoicesTetralateral"),
                    ),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Prev,
                  @readable.Thm("QuadrilateralSymmetry", () => thm_store.get("QuadrilateralSymmetry")),
                  @readable.Thm("ConvexQuad_DEF", () => thm_store.get("ConvexQuad_DEF")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "!same_side((B, D), l) || !same_side((A, C), m)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("lm_line"),
              @readable.Thm(
                "ConvexQuadImpliesDiagonalsIntersect",
                () => thm_store.get("ConvexQuadImpliesDiagonalsIntersect"),
              ),
              @readable.Thm("IN_InteriorTriangle", () => thm_store.get("IN_InteriorTriangle")),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
              @readable.Thm("InteriorOpposite", () => thm_store.get("InteriorOpposite")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Label("5choices"), @readable.Prev]),
      ],
    ),
  ))
}

///|
/// IntervalSymmetry
fn step_249() -> Unit raise {
  thm_store.set("IntervalSymmetry", @readable.prove(
    "∀ A : Point, ∀ B : Point, Open((A, B)) == Open((B, A))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("B1'", () => thm_store.get("B1'")),
        @readable.Thm("EXTENSION", () => @sets.thm("EXTENSION")),
      ],
    ),
  ))
}

///|
/// SegmentSymmetry
fn step_250() -> Unit raise {
  thm_store.set("SegmentSymmetry", @readable.prove(
    "∀ A : Point, ∀ B : Point, seg(A, B) == seg(B, A)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("Segment_DEF", () => thm_store.get("Segment_DEF")),
        @readable.Thm("INSERT_COMM", () => @sets.thm("INSERT_COMM")),
        @readable.Thm("IntervalSymmetry", () => thm_store.get("IntervalSymmetry")),
      ],
    ),
  ))
}

///|
/// C1OppositeRay
fn step_254() -> Unit raise {
  thm_store.set("C1OppositeRay", @readable.prove(
    "∀ O : Point, ∀ P : Point, ∀ s : (Point) -> Bool, Segment(s) && !(O == P) → (∃ Q : Point, IN(P, Open((O, Q))) && op_eq_eq_eq(seg(P, Q), s))",
    @readable.steps(
      [
        @readable.intro_tac("forall O P s, H1"),
        @readable.consider(
          "Z",
          "∃ Z : Point, IN(P, Open((O, Z))) && !(P == Z)",
          "OPZ",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("B2'", () => thm_store.get("B2'")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.consider(
          "Q",
          "∃ Q : Point, IN(Q, DIFF(ray(P, Z), {P})) && op_eq_eq_eq(seg(P, Q), s)",
          "PQeq",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Prev, @readable.Thm("C1", () => thm_store.get("C1"))],
          ),
        ),
        @readable.have(
          "IN(P, Open((Q, O)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OPZ"),
              @readable.Prev,
              @readable.Thm(
                "OppositeRaysIntersect1pointHelp",
                () => thm_store.get("OppositeRaysIntersect1pointHelp"),
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Thm("B1'", () => thm_store.get("B1'")), @readable.Label("PQeq")],
        ),
      ],
    ),
  ))
}

///|
/// OrderedCongruentSegments
fn step_256() -> Unit raise {
  thm_store.set("OrderedCongruentSegments", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ G : Point, !(A == C) && !(D == G) → op_eq_eq_eq(seg(A, C), seg(D, G)) → IN(B, Open((A, C))) → (∃ E : Point, IN(E, Open((D, G))) && op_eq_eq_eq(seg(A, B), seg(D, E)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D G, H1, H2, H3"),
        @readable.have(
          "Segment(seg(A, B)) && Segment(seg(A, C)) && Segment(seg(B, C)) && Segment(seg(D, G))",
          "segs",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Label("H1"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(D, G), seg(A, C))",
          "DGeqAC",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(E, DIFF(ray(D, G), {D})) && op_eq_eq_eq(seg(D, E), seg(A, B))",
          "DEeqAB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("segs"),
              @readable.Label("H1"),
              @readable.Thm("C1", () => thm_store.get("C1")),
            ],
          ),
        ),
        @readable.have(
          "!(E == D) && Collinear(D, E, G) && NOTIN(D, Open((G, E)))",
          "ErDG",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.consider(
          "G'",
          "∃ G' : Point, IN(E, Open((D, G'))) && op_eq_eq_eq(seg(E, G'), seg(B, C))",
          "DEG'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("segs"),
              @readable.Prev,
              @readable.Thm("C1OppositeRay", () => thm_store.get("C1OppositeRay")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(D, G'), seg(A, C))",
          "DG'eqAC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DEG'"),
              @readable.Label("H3"),
              @readable.Label("DEeqAB"),
              @readable.Thm("C3", () => thm_store.get("C3")),
            ],
          ),
        ),
        @readable.have(
          "Segment(seg(D, G')) && Segment(seg(D, E))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DEG'"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, C), seg(D, G')) && op_eq_eq_eq(seg(A, B), seg(D, E))",
          "ABeqDE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("segs"),
              @readable.Prev,
              @readable.Label("DG'eqAC"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
              @readable.Label("DEeqAB"),
            ],
          ),
        ),
        @readable.have(
          "IN(G', DIFF(ray(D, E), {D})) && IN(G, DIFF(ray(D, E), {D}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DEG'"),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
              @readable.Label("ErDG"),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Label("H1"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "G' == G",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ErDG"),
              @readable.Label("segs"),
              @readable.Prev,
              @readable.Label("DG'eqAC"),
              @readable.Label("DGeqAC"),
              @readable.Thm("C1", () => thm_store.get("C1")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Label("DEG'"), @readable.Label("ABeqDE")],
        ),
      ],
    ),
  ))
}

///|
/// SegmentSubtraction
fn step_261() -> Unit raise {
  thm_store.set("SegmentSubtraction", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ A' : Point, ∀ B' : Point, ∀ C' : Point, IN(B, Open((A, C))) && IN(B', Open((A', C'))) → op_eq_eq_eq(seg(A, B), seg(A', B')) → op_eq_eq_eq(seg(A, C), seg(A', C')) → op_eq_eq_eq(seg(B, C), seg(B', C'))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C A' B' C', H1, H2, H3"),
        @readable.have(
          "!(A == B) && !(A == C) && Collinear(A, B, C) && Segment(seg(A', C')) && Segment(seg(B', C'))",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.consider(
          "Q",
          "∃ Q : Point, IN(B, Open((A, Q))) && op_eq_eq_eq(seg(B, Q), seg(B', C'))",
          "defQ",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("C1OppositeRay", () => thm_store.get("C1OppositeRay"))],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, Q), seg(A', C'))",
          "AQ_A'C'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Thm("C3", () => thm_store.get("C3")),
            ],
          ),
        ),
        @readable.have(
          "!(A == Q) && Collinear(A, B, Q) && NOTIN(A, Open((C, B))) && NOTIN(A, Open((Q, B)))",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.simplify,
                [
                  @readable.Label("defQ"),
                  @readable.Thm("B1'", () => thm_store.get("B1'")),
                  @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                ],
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("defQ"),
                  @readable.Thm("B1'", () => thm_store.get("B1'")),
                  @readable.Label("H1"),
                  @readable.Thm("B3'", () => thm_store.get("B3'")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(C, DIFF(ray(A, B), {A})) && IN(Q, DIFF(ray(A, B), {A}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("defQ"),
            @readable.Label("Distinct"),
            @readable.Prev,
            @readable.Label("AQ_A'C'"),
            @readable.Label("H3"),
            @readable.Thm("C1", () => thm_store.get("C1")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SegmentOrderingUse
fn step_262() -> Unit raise {
  thm_store.set("SegmentOrderingUse", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ s : (Point) -> Bool, Segment(s) && !(A == B) → op_lt_us_us(s, seg(A, B)) → (∃ G : Point, IN(G, Open((A, B))) && op_eq_eq_eq(s, seg(A, G)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B s, H1, H2"),
        @readable.consider(
          "A' B' G'",
          "∃ A' : Point, ∃ B' : Point, ∃ G' : Point, seg(A, B) == seg(A', B') && IN(G', Open((A', B'))) && op_eq_eq_eq(s, seg(A', G'))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(A' == G') && !(A' == B') && op_eq_eq_eq(seg(A', B'), seg(A, B))",
          "A'notB'G'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Label("H1"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, Open((A, B))) && op_eq_eq_eq(seg(A', G'), seg(A, G))",
          "AGB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("A'notB'G'"),
              @readable.Label("H1"),
              @readable.Label("H2'"),
              @readable.Prev,
              @readable.Thm(
                "OrderedCongruentSegments",
                () => thm_store.get("OrderedCongruentSegments"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(s, seg(A, G))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("A'notB'G'"),
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("H2'"),
              @readable.Thm("C2Transitive", () => thm_store.get("C2Transitive")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Label("AGB"), @readable.Prev]),
      ],
    ),
  ))
}

///|
/// SegmentTrichotomy1
fn step_267() -> Unit raise {
  thm_store.set("SegmentTrichotomy1", @readable.prove(
    "∀ s : (Point) -> Bool, ∀ t : (Point) -> Bool, op_lt_us_us(s, t) → !op_eq_eq_eq(s, t)",
    @readable.steps(
      [
        @readable.intro_tac("forall s t, H1"),
        @readable.consider(
          "A B G",
          "∃ A : Point, ∃ B : Point, ∃ G : Point, Segment(s) && t == seg(A, B) && IN(G, Open((A, B))) && op_eq_eq_eq(s, seg(A, G))",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(A == G) && !(A == B) && !(G == B)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1'"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, B), seg(A, B))",
          "ABrefl",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, DIFF(ray(A, B), {A})) && IN(B, DIFF(ray(A, B), {A}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
              @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
              @readable.Label("Distinct"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "!op_eq_eq_eq(seg(A, G), seg(A, B)) && op_eq_eq_eq(seg(A, G), s)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Prev,
              @readable.Label("ABrefl"),
              @readable.Thm("C1", () => thm_store.get("C1")),
              @readable.Label("H1'"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Distinct"),
            @readable.Label("H1'"),
            @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            @readable.Prev,
            @readable.Thm("C2Transitive", () => thm_store.get("C2Transitive")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SegmentTrichotomy2
fn step_270() -> Unit raise {
  thm_store.set("SegmentTrichotomy2", @readable.prove(
    "∀ s : (Point) -> Bool, ∀ t : (Point) -> Bool, ∀ u : (Point) -> Bool, op_lt_us_us(s, t) && Segment(u) && op_eq_eq_eq(t, u) → op_lt_us_us(s, u)",
    @readable.steps(
      [
        @readable.intro_tac("forall s t u, H1 H2"),
        @readable.consider(
          "A B P",
          "∃ A : Point, ∃ B : Point, ∃ P : Point, Segment(s) && t == seg(A, B) && IN(P, Open((A, B))) && op_eq_eq_eq(s, seg(A, P))",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(A == P)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.consider(
          "X Y",
          "∃ X : Point, ∃ Y : Point, u == seg(X, Y) && !(X == Y)",
          "uXY",
          @readable.by(
            @readable.fol,
            [@readable.Label("H2"), @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT"))],
          ),
        ),
        @readable.consider(
          "Q",
          "∃ Q : Point, IN(Q, Open((X, Y))) && op_eq_eq_eq(seg(A, P), seg(X, Q))",
          "XQY",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Label("H1'"),
              @readable.Label("H2"),
              @readable.Thm(
                "OrderedCongruentSegments",
                () => thm_store.get("OrderedCongruentSegments"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!(X == Q) && op_eq_eq_eq(s, seg(X, Q))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Label("H1'"),
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("XQY"),
              @readable.Thm("C2Transitive", () => thm_store.get("C2Transitive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1'"),
            @readable.Label("uXY"),
            @readable.Label("XQY"),
            @readable.Prev,
            @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SegmentOrderTransitivity
fn step_271() -> Unit raise {
  thm_store.set("SegmentOrderTransitivity", @readable.prove(
    "∀ s : (Point) -> Bool, ∀ t : (Point) -> Bool, ∀ u : (Point) -> Bool, op_lt_us_us(s, t) && op_lt_us_us(t, u) → op_lt_us_us(s, u)",
    @readable.steps(
      [
        @readable.intro_tac("forall s t u, H1"),
        @readable.consider(
          "A B G",
          "∃ A : Point, ∃ B : Point, ∃ G : Point, u == seg(A, B) && IN(G, Open((A, B))) && op_eq_eq_eq(t, seg(A, G))",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(A == G) && Segment(s)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Label("H1"),
              @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_us(s, seg(A, G))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H1'"),
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("SegmentTrichotomy2", () => thm_store.get("SegmentTrichotomy2")),
            ],
          ),
        ),
        @readable.consider(
          "F",
          "∃ F : Point, IN(F, Open((A, G))) && op_eq_eq_eq(s, seg(A, F))",
          "AFG",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("SegmentOrderingUse", () => thm_store.get("SegmentOrderingUse")),
            ],
          ),
        ),
        @readable.have(
          "IN(F, Open((A, B)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm("IntervalsAreConvex", () => thm_store.get("IntervalsAreConvex")),
              @readable.Prev,
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Distinct"),
            @readable.Label("H1'"),
            @readable.Prev,
            @readable.Label("AFG"),
            @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SegmentTrichotomy
fn step_274() -> Unit raise {
  thm_store.set("SegmentTrichotomy", @readable.prove(
    "∀ s : (Point) -> Bool, ∀ t : (Point) -> Bool, Segment(s) && Segment(t) → (op_eq_eq_eq(s, t) || op_lt_us_us(s, t) || op_lt_us_us(t, s)) && !(op_eq_eq_eq(s, t) && op_lt_us_us(s, t)) && !(op_eq_eq_eq(s, t) && op_lt_us_us(t, s)) && !(op_lt_us_us(s, t) && op_lt_us_us(t, s))",
    @readable.steps(
      [
        @readable.intro_tac("forall s t, H1"),
        @readable.have(
          "!(op_eq_eq_eq(s, t) && op_lt_us_us(s, t))",
          "Not12",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SegmentTrichotomy1", () => thm_store.get("SegmentTrichotomy1")),
            ],
          ),
        ),
        @readable.have(
          "!(op_eq_eq_eq(s, t) && op_lt_us_us(t, s))",
          "Not13",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("SegmentTrichotomy1", () => thm_store.get("SegmentTrichotomy1")),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "!(op_lt_us_us(s, t) && op_lt_us_us(t, s))",
          "Not23",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm(
                "SegmentOrderTransitivity",
                () => thm_store.get("SegmentOrderTransitivity"),
              ),
              @readable.Thm("SegmentTrichotomy1", () => thm_store.get("SegmentTrichotomy1")),
              @readable.Label("H1"),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
            ],
          ),
        ),
        @readable.consider(
          "O P",
          "∃ O : Point, ∃ P : Point, s == seg(O, P) && !(O == P)",
          "sOP",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT"))],
          ),
        ),
        @readable.consider(
          "Q",
          "∃ Q : Point, IN(Q, DIFF(ray(O, P), {O})) && op_eq_eq_eq(seg(O, Q), t)",
          "QrOP",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Prev, @readable.Thm("C1", () => thm_store.get("C1"))],
          ),
        ),
        @readable.have(
          "NOTIN(O, Open((Q, P))) && Collinear(O, P, Q) && !(O == Q)",
          "notQOP",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(s, seg(O, P)) && op_eq_eq_eq(t, seg(O, Q)) && op_eq_eq_eq(seg(O, Q), t) && op_eq_eq_eq(seg(O, P), s)",
          "stOPQ",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("sOP"),
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("QrOP"),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.assuming(
          "!(Q == P)",
          "notQP",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("stOPQ"),
              @readable.Label("sOP"),
              @readable.Label("QrOP"),
              @readable.Label("Not12"),
              @readable.Label("Not13"),
              @readable.Label("Not23"),
            ],
          ),
        ),
        @readable.have(
          "IN(P, Open((O, Q))) || IN(Q, Open((O, P)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("sOP"),
              @readable.Prev,
              @readable.Label("notQOP"),
              @readable.Thm("B3'", () => thm_store.get("B3'")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_us(s, seg(O, Q)) || op_lt_us_us(t, seg(O, P))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Label("stOPQ"),
              @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_us(s, t) || op_lt_us_us(t, s)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Label("stOPQ"),
              @readable.Thm("SegmentTrichotomy2", () => thm_store.get("SegmentTrichotomy2")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("Not12"),
            @readable.Label("Not13"),
            @readable.Label("Not23"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// C4Uniqueness
fn step_277() -> Unit raise {
  thm_store.set("C4Uniqueness", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ B : Point, ∀ P : Point, ∀ l : (Point) -> Bool, Line(l) && IN(O, l) && IN(A, l) && !(O == A) → NOTIN(B, l) && NOTIN(P, l) && same_side((P, B), l) → op_eq_eq_eq(angle(A, O, P), angle(A, O, B)) → ray(O, B) == ray(O, P)",
    @readable.steps(
      [
        @readable.intro_tac("forall O A B P l, H1, H2, H3"),
        @readable.have(
          "!(O == B) && !(O == P) && Ray(ray(O, B)) && Ray(ray(O, P))",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Label("H1"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("RAY", () => thm_store.get("RAY")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, B) && same_side((B, B), l)",
          "Bsim_lB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("SameSideReflexive", () => thm_store.get("SameSideReflexive")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(A, O, B)) && op_eq_eq_eq(angle(A, O, B), angle(A, O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Label("Distinct"),
            @readable.Label("Bsim_lB"),
            @readable.Label("H3"),
            @readable.Thm("C4", () => thm_store.get("C4")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleSymmetry
fn step_282() -> Unit raise {
  thm_store.set("AngleSymmetry", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, angle(A, O, B) == angle(B, O, A)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
        @readable.Thm("UNION_COMM", () => @sets.thm("UNION_COMM")),
      ],
    ),
  ))
}

///|
/// TriangleCongSymmetry
fn step_285() -> Unit raise {
  thm_store.set("TriangleCongSymmetry", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ A' : Point, ∀ B' : Point, ∀ C' : Point, cong((A, B, C), (A', B', C')) → cong((A, C, B), (A', C', B')) && cong((B, A, C), (B', A', C')) && cong((B, C, A), (B', C', A')) && cong((C, A, B), (C', A', B')) && cong((C, B, A), (C', B', A'))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C A' B' C', H1"),
        @readable.have(
          "!Collinear(A, B, C) && !Collinear(A', B', C') && op_eq_eq_eq(seg(A, B), seg(A', B')) && op_eq_eq_eq(seg(A, C), seg(A', C')) && op_eq_eq_eq(seg(B, C), seg(B', C')) && op_eq_eq_eq(angle(A, B, C), angle(A', B', C')) && op_eq_eq_eq(angle(B, C, A), angle(B', C', A')) && op_eq_eq_eq(angle(C, A, B), angle(C', A', B'))",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(B, A), seg(B', A')) && op_eq_eq_eq(seg(C, A), seg(C', A')) && op_eq_eq_eq(seg(C, B), seg(C', B'))",
          "segments",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(C, B, A), angle(C', B', A')) && op_eq_eq_eq(angle(A, C, B), angle(A', C', B')) && op_eq_eq_eq(angle(B, A, C), angle(B', A', C'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            @readable.Label("H1'"),
            @readable.Label("segments"),
            @readable.Prev,
            @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SAS
fn step_289() -> Unit raise {
  thm_store.set("SAS", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ A' : Point, ∀ B' : Point, ∀ C' : Point, !Collinear(A, B, C) && !Collinear(A', B', C') → op_eq_eq_eq(seg(B, A), seg(B', A')) && op_eq_eq_eq(seg(B, C), seg(B', C')) → op_eq_eq_eq(angle(A, B, C), angle(A', B', C')) → cong((A, B, C), (A', B', C'))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C A' B' C', H1, H2, H3"),
        @readable.have(
          "!(A == B) && !(A == C) && !(A' == C')",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "c",
          "∃ c : (Point) -> Bool, Line(c) && IN(A, c) && IN(B, c)",
          "c_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(C, c)",
          "notCc",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("c_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, C, A), angle(B', C', A'))",
          "BCAeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Label("H3"),
              @readable.Thm("C6", () => thm_store.get("C6")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, A, C), angle(B', A', C'))",
          "BACeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("H2"),
              @readable.Label("H3"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
              @readable.Thm("C6", () => thm_store.get("C6")),
            ],
          ),
        ),
        @readable.consider(
          "Y",
          "∃ Y : Point, IN(Y, DIFF(ray(A, C), {A})) && op_eq_eq_eq(seg(A, Y), seg(A', C'))",
          "YrAC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C1", () => thm_store.get("C1")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(Y, c) && same_side((Y, C), c)",
          "Ysim_cC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("c_line"),
              @readable.Label("notCc"),
              @readable.Prev,
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(Y, A, B)",
          "YABncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("c_line"),
              @readable.Prev,
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "ray(A, Y) == ray(A, C) && angle(Y, A, B) == angle(C, A, B)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("YrAC"),
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(Y, A, B), angle(C', A', B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BACeq"),
              @readable.Prev,
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, B, Y), angle(A', B', C'))",
          "ABYeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("YABncol"),
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("H2"),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Label("YrAC"),
              @readable.Prev,
              @readable.Thm("C6", () => thm_store.get("C6")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(A, B, C)) && Angle(angle(A', B', C')) && Angle(angle(A, B, Y))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("YABncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, B, Y), angle(A, B, C))",
          "ABYeqABC",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("ABYeq"),
              @readable.Prev,
              @readable.Label("H3"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.have(
          "ray(B, C) == ray(B, Y) && !(Y == B) && IN(Y, ray(B, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("c_line"),
              @readable.Label("Distinct"),
              @readable.Label("notCc"),
              @readable.Label("Ysim_cC"),
              @readable.Label("ABYeqABC"),
              @readable.Thm("C4Uniqueness", () => thm_store.get("C4Uniqueness")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Prev,
              @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(B, C, Y) && Collinear(A, C, Y)",
          "ABCYcol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("YrAC"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
            ],
          ),
        ),
        @readable.have(
          "C == Y",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("ABCYcol"),
              @readable.Thm(
                "TwoSidesTriangle1Intersection",
                () => thm_store.get("TwoSidesTriangle1Intersection"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, C), seg(A', C'))",
          "",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Label("YrAC")]),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
            @readable.Prev,
            @readable.Label("H3"),
            @readable.Label("BCAeq"),
            @readable.Label("BACeq"),
            @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ASA
fn step_295() -> Unit raise {
  thm_store.set("ASA", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ A' : Point, ∀ B' : Point, ∀ C' : Point, !Collinear(A, B, C) && !Collinear(A', B', C') → op_eq_eq_eq(seg(A, C), seg(A', C')) → op_eq_eq_eq(angle(C, A, B), angle(C', A', B')) && op_eq_eq_eq(angle(B, C, A), angle(B', C', A')) → cong((A, B, C), (A', B', C'))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C A' B' C', H1, H2, H3"),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C) && !(A' == B') && !(A' == C') && !(B' == C') && Segment(seg(C', B'))",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.consider(
          "D",
          "∃ D : Point, IN(D, DIFF(ray(C, B), {C})) && op_eq_eq_eq(seg(C, D), seg(C', B')) && !(D == C)",
          "DrCB",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("C1", () => thm_store.get("C1")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(C, B, D)",
          "CBDcol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(D, C, A) && Angle(angle(C, A, D)) && Angle(angle(C', A', B')) && Angle(angle(C, A, B))",
          "DCAncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Prev,
              @readable.Label("DrCB"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
              @readable.Label("H1"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.consider(
          "b",
          "∃ b : (Point) -> Bool, Line(b) && IN(A, b) && IN(C, b)",
          "b_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(B, b) && !(D == A)",
          "notBb",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Label("DCAncol"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(D, b) && same_side((D, B), b)",
          "Dsim_bB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("b_line"),
              @readable.Prev,
              @readable.Label("DrCB"),
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
            ],
          ),
        ),
        @readable.have(
          "ray(C, D) == ray(C, B)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("DrCB"),
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(D, C, A), angle(B', C', A'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "cong((D, C, A), (B', C', A'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DCAncol"),
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("DrCB"),
              @readable.Label("H2"),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Prev,
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(C, A, D), angle(C', A', B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(C, A, D), angle(C, A, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DCAncol"),
              @readable.Prev,
              @readable.Label("H3"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.have(
          "ray(A, B) == ray(A, D) && IN(D, ray(A, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("b_line"),
              @readable.Label("Distinct"),
              @readable.Label("notBb"),
              @readable.Label("Dsim_bB"),
              @readable.Prev,
              @readable.Thm("C4Uniqueness", () => thm_store.get("C4Uniqueness")),
              @readable.Label("notBb"),
              @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(A, B, D)",
          "ABDcol",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray"))],
          ),
        ),
        @readable.have(
          "D == B",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("CBDcol"),
              @readable.Label("ABDcol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "TwoSidesTriangle1Intersection",
                () => thm_store.get("TwoSidesTriangle1Intersection"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(C, B), seg(C', B'))",
          "",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Label("DrCB")]),
        ),
        @readable.have(
          "cong((B, C, A), (B', C', A'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Label("H3"),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("TriangleCongSymmetry", () => thm_store.get("TriangleCongSymmetry")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleSubtraction
fn step_298() -> Unit raise {
  thm_store.set("AngleSubtraction", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ A' : Point, ∀ O' : Point, ∀ B' : Point, ∀ G : Point, ∀ G' : Point, IN(G, int_angle(A, O, B)) && IN(G', int_angle(A', O', B')) → op_eq_eq_eq(angle(A, O, B), angle(A', O', B')) && op_eq_eq_eq(angle(A, O, G), angle(A', O', G')) → op_eq_eq_eq(angle(G, O, B), angle(G', O', B'))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B A' O' B' G G', H1, H2"),
        @readable.have(
          "!Collinear(A, O, B) && !Collinear(A', O', B')",
          "A'O'B'ncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "!(A == O) && !(O == B) && !(G == O) && !(G' == O') && Segment(seg(O', A')) && Segment(seg(O', B'))",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Label("H1"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.consider(
          "X Y",
          "∃ X : Point, ∃ Y : Point, IN(X, DIFF(ray(O, A), {O})) && op_eq_eq_eq(seg(O, X), seg(O', A')) && IN(Y, DIFF(ray(O, B), {O})) && op_eq_eq_eq(seg(O, Y), seg(O', B'))",
          "XYexists",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("C1", () => thm_store.get("C1"))]),
        ),
        @readable.have(
          "IN(G, int_angle(X, O, Y))",
          "GintXOY",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("XYexists"),
              @readable.Thm("InteriorWellDefined", () => thm_store.get("InteriorWellDefined")),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
            ],
          ),
        ),
        @readable.consider(
          "H H'",
          "∃ H : Point, ∃ H' : Point, IN(H, Open((X, Y))) && IN(H, DIFF(ray(O, G), {O})) && IN(H', Open((A', B'))) && IN(H', DIFF(ray(O', G'), {O'}))",
          "Hexists",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM")),
            ],
          ),
        ),
        @readable.have(
          "IN(H, int_angle(X, O, Y)) && IN(H', int_angle(A', O', B'))",
          "HintXOY",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("GintXOY"),
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
            ],
          ),
        ),
        @readable.have(
          "ray(O, X) == ray(O, A) && ray(O, Y) == ray(O, B) && ray(O, H) == ray(O, G) && ray(O', H') == ray(O', G')",
          "Orays",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("XYexists"),
              @readable.Label("Hexists"),
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(X, O, Y), angle(A', O', B')) && op_eq_eq_eq(angle(X, O, H), angle(A', O', H'))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(X, O, Y)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("GintXOY"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "cong((X, O, Y), (A', O', B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("A'O'B'ncol"),
              @readable.Label("H2'"),
              @readable.Label("XYexists"),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(X, Y), seg(A', B')) && op_eq_eq_eq(angle(O, Y, X), angle(O', B', A')) && op_eq_eq_eq(angle(Y, X, O), angle(B', A', O'))",
          "XOYcong",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(O, H, X) && !Collinear(O', H', A') && !Collinear(O, Y, H) && !Collinear(O', B', H')",
          "OHXncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("HintXOY"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "ray(X, H) == ray(X, Y) && ray(A', H') == ray(A', B') && ray(Y, H) == ray(Y, X) && ray(B', H') == ray(B', A')",
          "Hrays",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Hexists"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(H, X, O), angle(H', A', O'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("XOYcong"),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "cong((O, H, X), (O', H', A'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OHXncol"),
              @readable.Label("XYexists"),
              @readable.Prev,
              @readable.Label("H2'"),
              @readable.Thm("ASA", () => thm_store.get("ASA")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(X, H), seg(A', H'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(H, Y), seg(H', B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Hexists"),
              @readable.Label("XOYcong"),
              @readable.Prev,
              @readable.Thm("SegmentSubtraction", () => thm_store.get("SegmentSubtraction")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(Y, O), seg(B', O')) && op_eq_eq_eq(seg(Y, H), seg(B', H'))",
          "YHeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("XYexists"),
              @readable.Prev,
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(O, Y, H), angle(O', B', H'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("XOYcong"),
              @readable.Label("Hrays"),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "cong((O, Y, H), (O', B', H'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OHXncol"),
              @readable.Label("YHeq"),
              @readable.Prev,
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(H, O, Y), angle(H', O', B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("Orays"),
            @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OrderedCongruentAngles
fn step_301() -> Unit raise {
  thm_store.set("OrderedCongruentAngles", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ A' : Point, ∀ O' : Point, ∀ B' : Point, ∀ G : Point, !Collinear(A', O', B') && op_eq_eq_eq(angle(A, O, B), angle(A', O', B')) && IN(G, int_angle(A, O, B)) → (∃ G' : Point, IN(G', int_angle(A', O', B')) && op_eq_eq_eq(angle(A, O, G), angle(A', O', G')))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B A' O' B' G, H1 H2 H3"),
        @readable.have(
          "!Collinear(A, O, B)",
          "AOBncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "!(A == O) && !(O == B) && !(A' == B') && !(O == G) && Segment(seg(O', A')) && Segment(seg(O', B'))",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AOBncol"),
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Label("H3"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.consider(
          "X Y",
          "∃ X : Point, ∃ Y : Point, IN(X, DIFF(ray(O, A), {O})) && op_eq_eq_eq(seg(O, X), seg(O', A')) && IN(Y, DIFF(ray(O, B), {O})) && op_eq_eq_eq(seg(O, Y), seg(O', B'))",
          "defXY",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("C1", () => thm_store.get("C1"))]),
        ),
        @readable.have(
          "IN(G, int_angle(X, O, Y))",
          "GintXOY",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Prev,
              @readable.Thm("InteriorWellDefined", () => thm_store.get("InteriorWellDefined")),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(X, O, Y) && !(X == Y)",
          "XOYncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "H",
          "∃ H : Point, IN(H, Open((X, Y))) && IN(H, DIFF(ray(O, G), {O}))",
          "defH",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("GintXOY"),
              @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM")),
            ],
          ),
        ),
        @readable.have(
          "ray(O, X) == ray(O, A) && ray(O, Y) == ray(O, B) && ray(O, H) == ray(O, G)",
          "Orays",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("defXY"),
              @readable.Prev,
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(X, O, Y), angle(A', O', B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "cong((X, O, Y), (A', O', B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("XOYncol"),
              @readable.Label("H1"),
              @readable.Label("defXY"),
              @readable.Prev,
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(X, Y), seg(A', B')) && op_eq_eq_eq(angle(O, X, Y), angle(O', A', B'))",
          "YXOcong",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.consider(
          "G'",
          "∃ G' : Point, IN(G', Open((A', B'))) && op_eq_eq_eq(seg(X, H), seg(A', G'))",
          "A'G'B'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("XOYncol"),
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Label("defH"),
              @readable.Thm(
                "OrderedCongruentSegments",
                () => thm_store.get("OrderedCongruentSegments"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(G', int_angle(A', O', B'))",
          "G'intA'O'B'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
            ],
          ),
        ),
        @readable.have(
          "ray(X, H) == ray(X, Y) && ray(A', G') == ray(A', B')",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("defH"),
              @readable.Label("A'G'B'"),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(O, X, H), angle(O', A', G'))",
          "HXOeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
              @readable.Label("YXOcong"),
            ],
          ),
        ),
        @readable.have(
          "IN(H, int_angle(X, O, Y))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("GintXOY"),
              @readable.Label("defH"),
              @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(O, X, H) && !Collinear(O', A', G')",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("G'intA'O'B'"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "cong((O, X, H), (O', A', G'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("A'G'B'"),
              @readable.Label("defXY"),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Label("HXOeq"),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(X, O, H), angle(A', O', G'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("G'intA'O'B'"),
            @readable.Prev,
            @readable.Label("Orays"),
            @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleAddition
fn step_302() -> Unit raise {
  thm_store.set("AngleAddition", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ A' : Point, ∀ O' : Point, ∀ B' : Point, ∀ G : Point, ∀ G' : Point, IN(G, int_angle(A, O, B)) && IN(G', int_angle(A', O', B')) → op_eq_eq_eq(angle(A, O, G), angle(A', O', G')) && op_eq_eq_eq(angle(G, O, B), angle(G', O', B')) → op_eq_eq_eq(angle(A, O, B), angle(A', O', B'))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B A' O' B' G G', H1, H2"),
        @readable.have(
          "!Collinear(A, O, B) && !Collinear(A', O', B')",
          "AOBncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "!(A == O) && !(A == B) && !(O == B) && !(A' == O') && !(A' == B') && !(O' == B') && !(G == O)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Label("H1"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
            ],
          ),
        ),
        @readable.consider(
          "a b",
          "∃ a : (Point) -> Bool, ∃ b : (Point) -> Bool, Line(a) && IN(O, a) && IN(A, a) && Line(b) && IN(O, b) && IN(B, b)",
          "a_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "g",
          "∃ g : (Point) -> Bool, Line(g) && IN(O, g) && IN(G, g)",
          "g_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(G, a) && same_side((G, B), a)",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("H1"),
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, G) && !Collinear(A', O', G')",
          "AOGncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(A, O, B)) && Angle(angle(A', O', B')) && Angle(angle(A, O, G)) && Angle(angle(A', O', G'))",
          "angles",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AOBncol"),
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.have(
          "existsunique((r : (Point) -> Bool) => Ray(r) && (∃ X : Point, !(O == X) && r == ray(O, X) && NOTIN(X, a) && same_side((X, G), a) && op_eq_eq_eq(angle(A, O, X), angle(A', O', B'))))",
          "",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("C4", () => thm_store.get("C4")),
              @readable.Prev,
              @readable.Label("angles"),
              @readable.Label("Distinct"),
              @readable.Label("a_line"),
              @readable.Label("H1'"),
            ],
          ),
        ),
        @readable.consider(
          "X",
          "∃ X : Point, NOTIN(X, a) && same_side((X, G), a) && op_eq_eq_eq(angle(A, O, X), angle(A', O', B'))",
          "Xexists",
          @readable.by(@readable.fol, [@readable.Prev]),
        ),
        @readable.have(
          "!Collinear(A, O, X)",
          "AOXncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("a_line"),
              @readable.Label("Xexists"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A', O', B'), angle(A, O, X))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("AOBncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("Xexists"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
        @readable.consider(
          "Y",
          "∃ Y : Point, IN(Y, int_angle(A, O, X)) && op_eq_eq_eq(angle(A', O', G'), angle(A, O, Y))",
          "YintAOX",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AOXncol"),
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("OrderedCongruentAngles", () => thm_store.get("OrderedCongruentAngles")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, Y)",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp"))],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, O, Y), angle(A, O, G))",
          "AOGeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("angles"),
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("YintAOX"),
              @readable.Label("H2"),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
        @readable.consider(
          "x",
          "∃ x : (Point) -> Bool, Line(x) && IN(O, x) && IN(X, x)",
          "x_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(Y, a) && same_side((Y, X), a)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Prev,
              @readable.Label("YintAOX"),
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(Y, a) && same_side((Y, G), a)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Prev,
              @readable.Label("Xexists"),
              @readable.Label("H1'"),
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.have(
          "ray(O, G) == ray(O, Y)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Distinct"),
              @readable.Label("H1'"),
              @readable.Prev,
              @readable.Label("AOGeq"),
              @readable.Thm("C4Uniqueness", () => thm_store.get("C4Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, DIFF(ray(O, Y), {O}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, int_angle(A, O, X))",
          "GintAOX",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("YintAOX"),
              @readable.Prev,
              @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(G, O, X), angle(G', O', B'))",
          "GOXeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Label("Xexists"),
              @readable.Label("H2"),
              @readable.Thm("AngleSubtraction", () => thm_store.get("AngleSubtraction")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(G, O, X) && !Collinear(G, O, B) && !Collinear(G', O', B')",
          "GOXncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("GintAOX"),
              @readable.Label("H1"),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(G, O, X)) && Angle(angle(G, O, B)) && Angle(angle(G', O', B'))",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("ANGLE", () => thm_store.get("ANGLE"))],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(G, O, X), angle(G, O, B))",
          "G'O'Xeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("angles"),
              @readable.Prev,
              @readable.Label("GOXeq"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
              @readable.Label("H2"),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((A, X), g) && !same_side((A, B), g)",
          "Ansim_aXB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("g_line"),
              @readable.Label("GintAOX"),
              @readable.Label("H1"),
              @readable.Thm("InteriorOpposite", () => thm_store.get("InteriorOpposite")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(A, g) && NOTIN(B, g) && NOTIN(X, g)",
          "notABXg",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("g_line"),
              @readable.Label("AOGncol"),
              @readable.Label("GOXncol"),
              @readable.Label("Distinct"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "same_side((X, B), g)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("g_line"),
              @readable.Prev,
              @readable.Label("Ansim_aXB"),
              @readable.Thm("AtMost2Sides", () => thm_store.get("AtMost2Sides")),
            ],
          ),
        ),
        @readable.have(
          "ray(O, X) == ray(O, B)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("g_line"),
              @readable.Label("Distinct"),
              @readable.Label("notABXg"),
              @readable.Prev,
              @readable.Label("G'O'Xeq"),
              @readable.Thm("C4Uniqueness", () => thm_store.get("C4Uniqueness")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("Xexists"),
            @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleOrderingUse
fn step_305() -> Unit raise {
  thm_store.set("AngleOrderingUse", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ alpha : (Point) -> Bool, Angle(alpha) && !Collinear(A, O, B) → op_lt_us_ang(alpha, angle(A, O, B)) → (∃ G : Point, IN(G, int_angle(A, O, B)) && op_eq_eq_eq(alpha, angle(A, O, G)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B alpha, H1, H3"),
        @readable.consider(
          "A' O' B' G'",
          "∃ A' : Point, ∃ O' : Point, ∃ B' : Point, ∃ G' : Point, !Collinear(A', O', B') && angle(A, O, B) == angle(A', O', B') && IN(G', int_angle(A', O', B')) && op_eq_eq_eq(alpha, angle(A', O', G'))",
          "H3'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(A, O, B)) && Angle(angle(A', O', B')) && Angle(angle(A', O', G'))",
          "angles",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A', O', B'), angle(A, O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H3'"),
              @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, int_angle(A, O, B)) && op_eq_eq_eq(angle(A', O', G'), angle(A, O, G))",
          "GintAOB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H3'"),
              @readable.Prev,
              @readable.Thm("OrderedCongruentAngles", () => thm_store.get("OrderedCongruentAngles")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(alpha, angle(A, O, G))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("angles"),
              @readable.Prev,
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("H3'"),
              @readable.Label("GintAOB"),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("GintAOB")]),
      ],
    ),
  ))
}

///|
/// AngleTrichotomy1
fn step_307() -> Unit raise {
  thm_store.set("AngleTrichotomy1", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, op_lt_us_ang(alpha, beta) → !op_eq_eq_eq(alpha, beta)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta, H1"),
        @readable.assuming("op_eq_eq_eq(alpha, beta)", "Con", @readable.by(@readable.fol, [])),
        @readable.consider(
          "A O B G",
          "∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ G : Point, Angle(alpha) && !Collinear(A, O, B) && beta == angle(A, O, B) && IN(G, int_angle(A, O, B)) && op_eq_eq_eq(alpha, angle(A, O, G))",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(A == O) && !(O == B) && !Collinear(A, O, G)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
            ],
          ),
        ),
        @readable.consider(
          "a",
          "∃ a : (Point) -> Bool, Line(a) && IN(O, a) && IN(A, a)",
          "a_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "b",
          "∃ b : (Point) -> Bool, Line(b) && IN(O, b) && IN(B, b)",
          "b_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(B, a)",
          "notBa",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("H1'"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(G, a) && NOTIN(G, b) && same_side((G, B), a)",
          "GintAOB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("b_line"),
              @readable.Label("H1'"),
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, O, G), alpha)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Label("Distinct"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, O, G), angle(A, O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Label("Distinct"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Prev,
              @readable.Label("Con"),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.have(
          "ray(O, B) == ray(O, G)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Distinct"),
              @readable.Label("notBa"),
              @readable.Label("GintAOB"),
              @readable.Prev,
              @readable.Thm("C4Uniqueness", () => thm_store.get("C4Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, b)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
              @readable.Label("b_line"),
              @readable.Thm("RayLine", () => thm_store.get("RayLine")),
              @readable.Thm("SUBSET", () => @sets.thm("SUBSET")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("GintAOB"),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleTrichotomy2
fn step_308() -> Unit raise {
  thm_store.set("AngleTrichotomy2", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, ∀ gamma : (Point) -> Bool, op_lt_us_ang(alpha, beta) && Angle(gamma) && op_eq_eq_eq(beta, gamma) → op_lt_us_ang(alpha, gamma)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta gamma, H1 H2 H3"),
        @readable.consider(
          "A O B G",
          "∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ G : Point, Angle(alpha) && !Collinear(A, O, B) && beta == angle(A, O, B) && IN(G, int_angle(A, O, B)) && op_eq_eq_eq(alpha, angle(A, O, G))",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "A' O' B'",
          "∃ A' : Point, ∃ O' : Point, ∃ B' : Point, gamma == angle(A', O', B') && !Collinear(A', O', B')",
          "gammaA'O'B'",
          @readable.by(
            @readable.fol,
            [@readable.Label("H2"), @readable.Thm("ANGLE", () => thm_store.get("ANGLE"))],
          ),
        ),
        @readable.consider(
          "G'",
          "∃ G' : Point, IN(G', int_angle(A', O', B')) && op_eq_eq_eq(angle(A, O, G), angle(A', O', G'))",
          "G'intA'O'B'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("gammaA'O'B'"),
              @readable.Label("H1'"),
              @readable.Label("H3"),
              @readable.Thm("OrderedCongruentAngles", () => thm_store.get("OrderedCongruentAngles")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, G) && !Collinear(A', O', G')",
          "ncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Prev,
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(alpha, angle(A', O', G'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Prev,
              @readable.Label("G'intA'O'B'"),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1'"),
            @readable.Prev,
            @readable.Label("ncol"),
            @readable.Label("gammaA'O'B'"),
            @readable.Label("G'intA'O'B'"),
            @readable.Prev,
            @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleOrderTransitivity
fn step_309() -> Unit raise {
  thm_store.set("AngleOrderTransitivity", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, ∀ gamma : (Point) -> Bool, op_lt_us_ang(alpha, beta) && op_lt_us_ang(beta, gamma) → op_lt_us_ang(alpha, gamma)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta gamma, H1 H2"),
        @readable.consider(
          "A O B G",
          "∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ G : Point, Angle(beta) && !Collinear(A, O, B) && gamma == angle(A, O, B) && IN(G, int_angle(A, O, B)) && op_eq_eq_eq(beta, angle(A, O, G))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, G)",
          "AOGncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2'"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
            ],
          ),
        ),
        @readable.have(
          "Angle(alpha) && Angle(angle(A, O, G)) && Angle(gamma)",
          "angles",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
              @readable.Label("H2'"),
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(alpha, angle(A, O, G))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2'"),
              @readable.Prev,
              @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
            ],
          ),
        ),
        @readable.consider(
          "F",
          "∃ F : Point, IN(F, int_angle(A, O, G)) && op_eq_eq_eq(alpha, angle(A, O, F))",
          "FintAOG",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("angles"),
              @readable.Label("AOGncol"),
              @readable.Prev,
              @readable.Thm("AngleOrderingUse", () => thm_store.get("AngleOrderingUse")),
            ],
          ),
        ),
        @readable.have(
          "IN(F, int_angle(A, O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2'"),
              @readable.Prev,
              @readable.Thm("InteriorTransitivity", () => thm_store.get("InteriorTransitivity")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("angles"),
            @readable.Label("H2'"),
            @readable.Prev,
            @readable.Label("FintAOG"),
            @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleTrichotomy
fn step_313() -> Unit raise {
  thm_store.set("AngleTrichotomy", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, Angle(alpha) && Angle(beta) → (op_eq_eq_eq(alpha, beta) || op_lt_us_ang(alpha, beta) || op_lt_us_ang(beta, alpha)) && !(op_eq_eq_eq(alpha, beta) && op_lt_us_ang(alpha, beta)) && !(op_eq_eq_eq(alpha, beta) && op_lt_us_ang(beta, alpha)) && !(op_lt_us_ang(alpha, beta) && op_lt_us_ang(beta, alpha))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall alpha beta, H1"),
        @readable.have(
          "!(op_eq_eq_eq(alpha, beta) && op_lt_us_ang(alpha, beta))",
          "Not12",
          @readable.by(
            @readable.fol,
            [@readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1"))],
          ),
        ),
        @readable.have(
          "!(op_eq_eq_eq(alpha, beta) && op_lt_us_ang(beta, alpha))",
          "Not13",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
              @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
            ],
          ),
        ),
        @readable.have(
          "!(op_lt_us_ang(alpha, beta) && op_lt_us_ang(beta, alpha))",
          "Not23",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("AngleOrderTransitivity", () => thm_store.get("AngleOrderTransitivity")),
              @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
              @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
            ],
          ),
        ),
        @readable.consider(
          "P O A",
          "∃ P : Point, ∃ O : Point, ∃ A : Point, alpha == angle(P, O, A) && !Collinear(P, O, A)",
          "POA",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("ANGLE", () => thm_store.get("ANGLE"))],
          ),
        ),
        @readable.have(
          "!(P == O) && !(O == A)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "a",
          "∃ a : (Point) -> Bool, Line(a) && IN(O, a) && IN(A, a)",
          "a_line",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("I1", () => thm_store.get("I1"))]),
        ),
        @readable.have(
          "NOTIN(P, a)",
          "notPa",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Label("POA"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "existsunique((r : (Point) -> Bool) => Ray(r) && (∃ Q : Point, !(O == Q) && r == ray(O, Q) && NOTIN(Q, a) && same_side((Q, P), a) && op_eq_eq_eq(angle(A, O, Q), beta)))",
          "",
          @readable.by(
            @readable.simplify,
            [
              @readable.Label("H1"),
              @readable.Label("Distinct"),
              @readable.Label("a_line"),
              @readable.Thm("C4", () => thm_store.get("C4")),
              @readable.Prev,
            ],
          ),
        ),
        @readable.consider(
          "Q",
          "∃ Q : Point, !(O == Q) && NOTIN(Q, a) && same_side((Q, P), a) && op_eq_eq_eq(angle(A, O, Q), beta)",
          "Qexists",
          @readable.by(@readable.fol, [@readable.Prev]),
        ),
        @readable.have(
          "NOTIN(O, Open((Q, P)))",
          "notQOP",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Qexists"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, P)",
          "AOPncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("POA"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, Q)",
          "AOQncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Distinct"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("Qexists"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(A, O, P)) && Angle(angle(A, O, Q))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AOPncol"),
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(alpha, angle(A, O, P)) && op_eq_eq_eq(beta, angle(A, O, Q)) && op_eq_eq_eq(angle(A, O, P), alpha)",
          "flip",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Label("POA"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
              @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
              @readable.Label("Qexists"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "QOPcol | QOPcolncol    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["Collinear(Q, O, P)", "!Collinear(Q, O, P)"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "Collinear(O, P, Q)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(Q, DIFF(ray(O, P), {O}))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Prev,
                      @readable.Label("notQOP"),
                      @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                      @readable.Label("Qexists"),
                      @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                      @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                    ],
                  ),
                ),
                @readable.have(
                  "ray(O, Q) == ray(O, P)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Prev,
                      @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
                    ],
                  ),
                ),
                @readable.have(
                  "angle(P, O, A) == angle(A, O, Q)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("POA"),
                    @readable.Label("Qexists"),
                    @readable.Label("Not12"),
                    @readable.Label("Not13"),
                    @readable.Label("Not23"),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "IN(P, int_angle(Q, O, A)) || IN(Q, int_angle(P, O, A))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Label("a_line"),
                      @readable.Label("Qexists"),
                      @readable.Label("notPa"),
                      @readable.Prev,
                      @readable.Thm("AngleOrdering", () => thm_store.get("AngleOrdering")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(P, int_angle(A, O, Q)) || IN(Q, int_angle(A, O, P))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm(
                        "InteriorAngleSymmetry",
                        () => thm_store.get("InteriorAngleSymmetry"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(alpha, angle(A, O, Q)) || op_lt_us_ang(beta, angle(A, O, P))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H1"),
                      @readable.Label("AOQncol"),
                      @readable.Label("AOPncol"),
                      @readable.Prev,
                      @readable.Label("flip"),
                      @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(alpha, beta) || op_lt_us_ang(beta, alpha)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H1"),
                      @readable.Prev,
                      @readable.Label("Qexists"),
                      @readable.Label("flip"),
                      @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("Not12"),
                    @readable.Label("Not13"),
                    @readable.Label("Not23"),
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
/// SupplementExists
fn step_316() -> Unit raise {
  thm_store.set("SupplementExists", @readable.prove(
    "∀ alpha : (Point) -> Bool, Angle(alpha) → (∃ alpha' : (Point) -> Bool, suppl(alpha, alpha'))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha, H1"),
        @readable.consider(
          "A O B",
          "∃ A : Point, ∃ O : Point, ∃ B : Point, alpha == angle(A, O, B) && !Collinear(A, O, B) && !(A == O)",
          "def_alpha",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "A'",
          "∃ A' : Point, IN(O, Open((A, A')))",
          "AOA'",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("B2'", () => thm_store.get("B2'"))],
          ),
        ),
        @readable.have(
          "suppl(angle(A, O, B), angle(A', O, B))",
          "AOBsup",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_alpha"),
              @readable.Prev,
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("def_alpha")]),
      ],
    ),
  ))
}

///|
/// SupplementImpliesAngle
fn step_318() -> Unit raise {
  thm_store.set("SupplementImpliesAngle", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, suppl(alpha, beta) → Angle(alpha) && Angle(beta)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta, H1"),
        @readable.consider(
          "A O B A'",
          "∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ A' : Point, !Collinear(A, O, B) && IN(O, Open((A, A'))) && alpha == angle(A, O, B) && beta == angle(B, O, A')",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(O == A') && Collinear(A, O, A')",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, O, A')",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Prev,
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1'"),
            @readable.Prev,
            @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RightImpliesAngle
fn step_319() -> Unit raise {
  thm_store.set("RightImpliesAngle", @readable.prove(
    "∀ alpha : (Point) -> Bool, Right(alpha) → Angle(alpha)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
        @readable.Thm("SupplementImpliesAngle", () => thm_store.get("SupplementImpliesAngle")),
      ],
    ),
  ))
}

///|
/// SupplementSymmetry
fn step_322() -> Unit raise {
  thm_store.set("SupplementSymmetry", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, suppl(alpha, beta) → suppl(beta, alpha)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta, H1"),
        @readable.consider(
          "A O B A'",
          "∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ A' : Point, !Collinear(A, O, B) && IN(O, Open((A, A'))) && alpha == angle(A, O, B) && beta == angle(B, O, A')",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(O == A') && Collinear(A, O, A')",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A', O, B)",
          "A'OBncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Prev,
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(O, Open((A', A))) && beta == angle(A', O, B) && alpha == angle(B, O, A)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("A'OBncol"),
            @readable.Prev,
            @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SupplementsCongAnglesCong
fn step_323() -> Unit raise {
  thm_store.set("SupplementsCongAnglesCong", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, ∀ alpha' : (Point) -> Bool, ∀ beta' : (Point) -> Bool, suppl(alpha, alpha') && suppl(beta, beta') → op_eq_eq_eq(alpha, beta) → op_eq_eq_eq(alpha', beta')",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta alpha' beta', H1, H2"),
        @readable.consider(
          "A O B A'",
          "∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ A' : Point, !Collinear(A, O, B) && IN(O, Open((A, A'))) && alpha == angle(A, O, B) && alpha' == angle(B, O, A')",
          "def_alpha",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(A == O) && !(O == B) && !(A == A') && !(O == A') && Collinear(A, O, A')",
          "Distinctalpha",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, A, A') && !Collinear(O, A', B)",
          "BAA'ncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_alpha"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Prev,
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "Segment(seg(O, A)) && Segment(seg(O, B)) && Segment(seg(O, A'))",
          "Osegments",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinctalpha"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.consider(
          "C P D C'",
          "∃ C : Point, ∃ P : Point, ∃ D : Point, ∃ C' : Point, !Collinear(C, P, D) && IN(P, Open((C, C'))) && beta == angle(C, P, D) && beta' == angle(D, P, C')",
          "def_beta",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(C == P) && !(P == D) && !(P == C')",
          "Distinctbeta",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_beta"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.consider(
          "X",
          "∃ X : Point, IN(X, DIFF(ray(P, C), {P})) && op_eq_eq_eq(seg(P, X), seg(O, A))",
          "defX",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Osegments"),
              @readable.Label("Distinctbeta"),
              @readable.Thm("C1", () => thm_store.get("C1")),
            ],
          ),
        ),
        @readable.consider(
          "Y",
          "∃ Y : Point, IN(Y, DIFF(ray(P, D), {P})) && op_eq_eq_eq(seg(P, Y), seg(O, B)) && !(Y == P)",
          "defY",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Osegments"),
              @readable.Label("Distinctbeta"),
              @readable.Thm("C1", () => thm_store.get("C1")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.consider(
          "X'",
          "∃ X' : Point, IN(X', DIFF(ray(P, C'), {P})) && op_eq_eq_eq(seg(P, X'), seg(O, A'))",
          "defX'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Osegments"),
              @readable.Label("Distinctbeta"),
              @readable.Thm("C1", () => thm_store.get("C1")),
            ],
          ),
        ),
        @readable.have(
          "IN(P, Open((X', C))) && IN(P, Open((X, X')))",
          "XPX'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_beta"),
              @readable.Prev,
              @readable.Thm(
                "OppositeRaysIntersect1pointHelp",
                () => thm_store.get("OppositeRaysIntersect1pointHelp"),
              ),
              @readable.Label("defX"),
            ],
          ),
        ),
        @readable.have(
          "!(X == P) && !(X' == P) && Collinear(X, P, X') && !(X == X') && ray(A', O) == ray(A', A) && ray(X', P) == ray(X', X)",
          "XPX'line",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("defX"),
              @readable.Label("defX'"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Label("def_alpha"),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(P, D, Y) && Collinear(P, C, X)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("defY"),
              @readable.Label("defX"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(C, P, Y) && !Collinear(X, P, Y)",
          "XPYncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_beta"),
              @readable.Prev,
              @readable.Label("defY"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("XPX'line"),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(Y, X, X') && !Collinear(P, X', Y)",
          "YXX'ncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("XPX'"),
              @readable.Label("XPX'line"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "ray(P, X) == ray(P, C) && ray(P, Y) == ray(P, D) && ray(P, X') == ray(P, C')",
          "equalPrays",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinctbeta"),
              @readable.Label("defX"),
              @readable.Label("defY"),
              @readable.Label("defX'"),
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "beta == angle(X, P, Y) && beta' == angle(Y, P, X') && op_eq_eq_eq(angle(A, O, B), angle(X, P, Y))",
          "AOBeqXPY",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_beta"),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
              @readable.Label("H2"),
              @readable.Label("def_alpha"),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(O, A), seg(P, X)) && op_eq_eq_eq(seg(O, B), seg(P, Y)) && op_eq_eq_eq(seg(A', O), seg(X', P))",
          "OAeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Osegments"),
              @readable.Label("XPX'line"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("defX"),
              @readable.Label("defY"),
              @readable.Label("defX'"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, A'), seg(X, X'))",
          "AA'eq",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_alpha"),
              @readable.Label("XPX'line"),
              @readable.Label("XPX'"),
              @readable.Prev,
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Thm("C3", () => thm_store.get("C3")),
            ],
          ),
        ),
        @readable.have(
          "cong((A, O, B), (X, P, Y))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_alpha"),
              @readable.Label("XPYncol"),
              @readable.Label("OAeq"),
              @readable.Label("AOBeqXPY"),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, B), seg(X, Y)) && op_eq_eq_eq(angle(B, A, O), angle(Y, X, P))",
          "AOBcong",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "ray(A, O) == ray(A, A') && ray(X, P) == ray(X, X') && op_eq_eq_eq(angle(B, A, A'), angle(Y, X, X'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_alpha"),
              @readable.Label("XPX'"),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "cong((B, A, A'), (Y, X, X'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BAA'ncol"),
              @readable.Label("YXX'ncol"),
              @readable.Label("AOBcong"),
              @readable.Prev,
              @readable.Label("AA'eq"),
              @readable.Prev,
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A', B), seg(X', Y)) && op_eq_eq_eq(angle(A, A', B), angle(X, X', Y))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "cong((O, A', B), (P, X', Y))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BAA'ncol"),
              @readable.Label("YXX'ncol"),
              @readable.Label("OAeq"),
              @readable.Prev,
              @readable.Label("XPX'line"),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, O, A'), angle(Y, P, X'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("equalPrays"),
            @readable.Label("def_beta"),
            @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            @readable.Label("def_alpha"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// SupplementUnique
fn step_324() -> Unit raise {
  thm_store.set("SupplementUnique", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, ∀ beta' : (Point) -> Bool, suppl(alpha, beta) && suppl(alpha, beta') → op_eq_eq_eq(beta, beta')",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
        @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
        @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
        @readable.Thm("SupplementsCongAnglesCong", () => thm_store.get("SupplementsCongAnglesCong")),
      ],
    ),
  ))
}

///|
/// CongRightImpliesRight
fn step_326() -> Unit raise {
  thm_store.set("CongRightImpliesRight", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, Angle(alpha) && Right(beta) → op_eq_eq_eq(alpha, beta) → Right(alpha)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta, H1, H2"),
        @readable.consider(
          "alpha' beta'",
          "∃ alpha' : (Point) -> Bool, ∃ beta' : (Point) -> Bool, suppl(alpha, alpha') && suppl(beta, beta') && op_eq_eq_eq(beta, beta')",
          "suppl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SupplementExists", () => thm_store.get("SupplementExists")),
              @readable.Label("H1"),
              @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(alpha', beta')",
          "alpha'eqbeta'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("suppl"),
              @readable.Label("H2"),
              @readable.Thm(
                "SupplementsCongAnglesCong",
                () => thm_store.get("SupplementsCongAnglesCong"),
              ),
            ],
          ),
        ),
        @readable.have(
          "Angle(beta) && Angle(alpha') && Angle(beta')",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("suppl"),
              @readable.Thm("SupplementImpliesAngle", () => thm_store.get("SupplementImpliesAngle")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(alpha, alpha')",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Label("suppl"),
              @readable.Label("alpha'eqbeta'"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("suppl"),
            @readable.Prev,
            @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RightAnglesCongruentHelp
fn step_328() -> Unit raise {
  thm_store.set("RightAnglesCongruentHelp", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ A' : Point, ∀ P : Point, ∀ a : _, !Collinear(A, O, B) && IN(O, Open((A, A'))) → Right(angle(A, O, B)) && Right(angle(A, O, P)) → NOTIN(P, int_angle(A, O, B))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B A' P a, H1, H2"),
        @readable.assuming(
          "!NOTIN(P, int_angle(A, O, B))",
          "Con",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "IN(P, int_angle(A, O, B))",
          "PintAOB",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))],
          ),
        ),
        @readable.have(
          "IN(B, int_angle(P, O, A')) && IN(B, int_angle(A', O, P))",
          "BintA'OP",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm(
                "InteriorReflectionInterior",
                () => thm_store.get("InteriorReflectionInterior"),
              ),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, P) && !Collinear(P, O, A')",
          "AOPncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("PintAOB"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Prev,
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "suppl(angle(A, O, B), angle(B, O, A')) && suppl(angle(A, O, P), angle(P, O, A'))",
          "AOBsup",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "alpha' beta'",
          "∃ alpha' : (Point) -> Bool, ∃ beta' : (Point) -> Bool, suppl(angle(A, O, B), alpha') && op_eq_eq_eq(angle(A, O, B), alpha') && suppl(angle(A, O, P), beta') && op_eq_eq_eq(angle(A, O, P), beta')",
          "supplalpha'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(alpha', angle(B, O, A')) && op_eq_eq_eq(beta', angle(P, O, A'))",
          "alpha'eqA'OB",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("AOBsup"),
              @readable.Thm("SupplementUnique", () => thm_store.get("SupplementUnique")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(A, O, B)) && Angle(alpha') && Angle(angle(B, O, A')) && Angle(angle(A, O, P)) && Angle(beta') && Angle(angle(P, O, A'))",
          "angles",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AOBsup"),
              @readable.Label("supplalpha'"),
              @readable.Thm("SupplementImpliesAngle", () => thm_store.get("SupplementImpliesAngle")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, O, B), angle(B, O, A')) && op_eq_eq_eq(angle(A, O, P), angle(P, O, A'))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("supplalpha'"),
              @readable.Label("alpha'eqA'OB"),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, O, P), angle(A, O, P)) && op_eq_eq_eq(angle(B, O, A'), angle(B, O, A'))",
          "refl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("angles"),
              @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(A, O, P), angle(A, O, B)) && op_lt_us_ang(angle(B, O, A'), angle(P, O, A'))",
          "BOA'lessPOA'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("angles"),
              @readable.Label("H1"),
              @readable.Label("PintAOB"),
              @readable.Prev,
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
              @readable.Label("AOPncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("BintA'OP"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(A, O, P), angle(B, O, A'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("angles"),
              @readable.Label("H2'"),
              @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(A, O, P), angle(P, O, A'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("BOA'lessPOA'"),
              @readable.Thm("AngleOrderTransitivity", () => thm_store.get("AngleOrderTransitivity")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("H2'"),
            @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RightAnglesCongruent
fn step_330() -> Unit raise {
  thm_store.set("RightAnglesCongruent", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, Right(alpha) && Right(beta) → op_eq_eq_eq(alpha, beta)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta, H1"),
        @readable.consider(
          "alpha'",
          "∃ alpha' : (Point) -> Bool, suppl(alpha, alpha') && op_eq_eq_eq(alpha, alpha')",
          "alpharight",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "A O B A'",
          "∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ A' : Point, !Collinear(A, O, B) && IN(O, Open((A, A'))) && alpha == angle(A, O, B) && alpha' == angle(B, O, A')",
          "def_alpha",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(A == O) && !(O == B)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_alpha"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.consider(
          "a",
          "∃ a : (Point) -> Bool, Line(a) && IN(O, a) && IN(A, a)",
          "a_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(B, a)",
          "notBa",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("def_alpha"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "Angle(beta)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("RightImpliesAngle", () => thm_store.get("RightImpliesAngle")),
            ],
          ),
        ),
        @readable.have(
          "existsunique((r : (Point) -> Bool) => Ray(r) && (∃ P : Point, !(O == P) && r == ray(O, P) && NOTIN(P, a) && same_side((P, B), a) && op_eq_eq_eq(angle(A, O, P), beta)))",
          "",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("C4", () => thm_store.get("C4")),
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Label("a_line"),
              @readable.Label("notBa"),
            ],
          ),
        ),
        @readable.consider(
          "P",
          "∃ P : Point, !(O == P) && NOTIN(P, a) && same_side((P, B), a) && op_eq_eq_eq(angle(A, O, P), beta)",
          "defP",
          @readable.by(@readable.fol, [@readable.Prev]),
        ),
        @readable.have(
          "NOTIN(O, Open((P, B)))",
          "notPOB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Prev,
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, P)",
          "AOPncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Distinct"),
              @readable.Label("defP"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "Right(angle(A, O, P))",
          "AOPright",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("H1"),
              @readable.Label("defP"),
              @readable.Thm("CongRightImpliesRight", () => thm_store.get("CongRightImpliesRight")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(P, int_angle(A, O, B)) && NOTIN(B, int_angle(A, O, P))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("def_alpha"),
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Label("AOPncol"),
              @readable.Label("AOPright"),
              @readable.Thm(
                "RightAnglesCongruentHelp",
                () => thm_store.get("RightAnglesCongruentHelp"),
              ),
            ],
          ),
        ),
        @readable.have(
          "Collinear(P, O, B)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("a_line"),
              @readable.Label("defP"),
              @readable.Label("notBa"),
              @readable.Prev,
              @readable.Thm("AngleOrdering", () => thm_store.get("AngleOrdering")),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "IN(P, DIFF(ray(O, B), {O}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("notPOB"),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Label("defP"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "ray(O, P) == ray(O, B) && angle(A, O, P) == angle(A, O, B)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Label("defP"), @readable.Label("def_alpha")],
        ),
      ],
    ),
  ))
}

///|
/// OppositeRightAnglesLinear
fn step_334() -> Unit raise {
  thm_store.set("OppositeRightAnglesLinear", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ O : Point, ∀ H : Point, ∀ h : (Point) -> Bool, !Collinear(A, O, H) && !Collinear(H, O, B) → Right(angle(A, O, H)) && Right(angle(H, O, B)) → Line(h) && IN(O, h) && IN(H, h) && !same_side((A, B), h) → IN(O, Open((A, B)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B O H h, H0, H1, H2"),
        @readable.have(
          "!(A == O) && !(O == H) && !(O == B)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H0"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(A, h) && NOTIN(B, h)",
          "notABh",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H0"),
              @readable.Label("H2"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(O, Open((A, E))) && !(E == O)",
          "AOE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("B2'", () => thm_store.get("B2'")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "suppl(angle(A, O, H), angle(H, O, E))",
          "AOHsupplHOE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H0"),
              @readable.Prev,
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(E, h)",
          "notEh",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Label("AOE"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Label("notABh"),
            ],
          ),
        ),
        @readable.have(
          "!same_side((A, E), h)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Label("AOE"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "same_side((B, E), h)",
          "Bsim_hE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Label("notABh"),
              @readable.Label("notEh"),
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("AtMost2Sides", () => thm_store.get("AtMost2Sides")),
            ],
          ),
        ),
        @readable.consider(
          "alpha'",
          "∃ alpha' : (Point) -> Bool, suppl(angle(A, O, H), alpha') && op_eq_eq_eq(angle(A, O, H), alpha')",
          "AOHsupplalpha'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(H, O, B)) && Angle(angle(A, O, H)) && Angle(alpha') && Angle(angle(H, O, E))",
          "angalpha'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("RightImpliesAngle", () => thm_store.get("RightImpliesAngle")),
              @readable.Prev,
              @readable.Label("AOHsupplHOE"),
              @readable.Thm("SupplementImpliesAngle", () => thm_store.get("SupplementImpliesAngle")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(H, O, B), angle(A, O, H)) && op_eq_eq_eq(alpha', angle(H, O, E))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("RightAnglesCongruent", () => thm_store.get("RightAnglesCongruent")),
              @readable.Label("AOHsupplalpha'"),
              @readable.Label("AOHsupplHOE"),
              @readable.Thm("SupplementUnique", () => thm_store.get("SupplementUnique")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(H, O, B), angle(H, O, E))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("angalpha'"),
              @readable.Prev,
              @readable.Label("AOHsupplalpha'"),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.have(
          "ray(O, B) == ray(O, E)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Label("Distinct"),
              @readable.Label("notABh"),
              @readable.Label("notEh"),
              @readable.Label("Bsim_hE"),
              @readable.Prev,
              @readable.Thm("C4Uniqueness", () => thm_store.get("C4Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "IN(B, DIFF(ray(O, E), {O}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
              @readable.Prev,
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("AOE"),
            @readable.Prev,
            @readable.Thm(
              "OppositeRaysIntersect1pointHelp",
              () => thm_store.get("OppositeRaysIntersect1pointHelp"),
            ),
            @readable.Thm("B1'", () => thm_store.get("B1'")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// RightImpliesSupplRight
fn step_336() -> Unit raise {
  thm_store.set("RightImpliesSupplRight", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ A' : Point, !Collinear(A, O, B) && IN(O, Open((A, A'))) && Right(angle(A, O, B)) → Right(angle(B, O, A'))",
    @readable.steps(
      [
        @readable.intro_tac("forall A O B A', H1 H2 H3"),
        @readable.have(
          "suppl(angle(A, O, B), angle(B, O, A')) && Angle(angle(A, O, B)) && Angle(angle(B, O, A'))",
          "AOBsuppl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
              @readable.Thm("SupplementImpliesAngle", () => thm_store.get("SupplementImpliesAngle")),
            ],
          ),
        ),
        @readable.consider(
          "beta",
          "∃ beta : (Point) -> Bool, suppl(angle(A, O, B), beta) && op_eq_eq_eq(angle(A, O, B), beta)",
          "betasuppl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "Angle(beta) && op_eq_eq_eq(beta, angle(A, O, B))",
          "angbeta",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SupplementImpliesAngle", () => thm_store.get("SupplementImpliesAngle")),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, O, A'), beta)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AOBsuppl"),
              @readable.Label("betasuppl"),
              @readable.Thm("SupplementUnique", () => thm_store.get("SupplementUnique")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, O, A'), angle(A, O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AOBsuppl"),
              @readable.Label("angbeta"),
              @readable.Prev,
              @readable.Label("betasuppl"),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("AOBsuppl"),
            @readable.Label("H3"),
            @readable.Prev,
            @readable.Thm("CongRightImpliesRight", () => thm_store.get("CongRightImpliesRight")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// IsoscelesCongBaseAngles
fn step_337() -> Unit raise {
  thm_store.set("IsoscelesCongBaseAngles", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(A, B, C) && op_eq_eq_eq(seg(B, A), seg(B, C)) → op_eq_eq_eq(angle(C, A, B), angle(A, C, B))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, H1 H2"),
        @readable.have(
          "!(A == B) && !(B == C) && !Collinear(C, B, A)",
          "CBAncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(B, C), seg(B, A)) && op_eq_eq_eq(angle(A, B, C), angle(C, B, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("H2"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
              @readable.Label("H1"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
              @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("CBAncol"),
            @readable.Label("H2"),
            @readable.Prev,
            @readable.Thm("SAS", () => thm_store.get("SAS")),
            @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// C4withC1
fn step_338() -> Unit raise {
  thm_store.set("C4withC1", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ l : (Point) -> Bool, ∀ O : Point, ∀ A : Point, ∀ Y : Point, ∀ P : Point, ∀ Q : Point, Angle(alpha) && !(O == A) && !(P == Q) → Line(l) && IN(O, l) && IN(A, l) && NOTIN(Y, l) → (∃ N : Point, !(O == N) && NOTIN(N, l) && same_side((N, Y), l) && op_eq_eq_eq(seg(O, N), seg(P, Q)) && op_eq_eq_eq(angle(A, O, N), alpha))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha l O A Y P Q, H1, l_line"),
        @readable.have(
          "existsunique((r : (Point) -> Bool) => Ray(r) && (∃ B : Point, !(O == B) && r == ray(O, B) && NOTIN(B, l) && same_side((B, Y), l) && op_eq_eq_eq(angle(A, O, B), alpha)))",
          "",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("C4", () => thm_store.get("C4")),
              @readable.Label("H1"),
              @readable.Label("l_line"),
            ],
          ),
        ),
        @readable.consider(
          "B",
          "∃ B : Point, !(O == B) && NOTIN(B, l) && same_side((B, Y), l) && op_eq_eq_eq(angle(A, O, B), alpha)",
          "Bexists",
          @readable.by(@readable.fol, [@readable.Prev]),
        ),
        @readable.consider(
          "N",
          "∃ N : Point, IN(N, DIFF(ray(O, B), {O})) && op_eq_eq_eq(seg(O, N), seg(P, Q))",
          "Nexists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C1", () => thm_store.get("C1")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(N, l) && same_side((N, B), l)",
          "notNl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Bexists"),
              @readable.Label("Nexists"),
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
            ],
          ),
        ),
        @readable.have(
          "same_side((N, Y), l)",
          "Nsim_lY",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Prev,
              @readable.Label("Bexists"),
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.have(
          "ray(O, N) == ray(O, B)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Bexists"),
              @readable.Label("Nexists"),
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, O, N), alpha)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("Bexists"),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Nexists"),
            @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
            @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            @readable.Label("notNl"),
            @readable.Label("Nsim_lY"),
            @readable.Label("Nexists"),
            @readable.Prev,
          ],
        ),
      ],
    ),
  ))
}

///|
/// C4OppositeSide
fn step_339() -> Unit raise {
  thm_store.set("C4OppositeSide", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ l : (Point) -> Bool, ∀ O : Point, ∀ A : Point, ∀ Z : Point, ∀ P : Point, ∀ Q : Point, Angle(alpha) && !(O == A) && !(P == Q) → Line(l) && IN(O, l) && IN(A, l) && NOTIN(Z, l) → (∃ N : Point, !(O == N) && NOTIN(N, l) && !same_side((Z, N), l) && op_eq_eq_eq(seg(O, N), seg(P, Q)) && op_eq_eq_eq(angle(A, O, N), alpha))",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha l O A Z P Q, H1, l_line"),
        @readable.have(
          "!(Z == O)",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Label("l_line"), @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))],
          ),
        ),
        @readable.consider(
          "Y",
          "∃ Y : Point, IN(O, Open((Z, Y)))",
          "ZOY",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("B2'", () => thm_store.get("B2'"))],
          ),
        ),
        @readable.have(
          "!(O == Y) && Collinear(O, Z, Y)",
          "notOY",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(Y, l)",
          "notYl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notOY"),
              @readable.Label("l_line"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.consider(
          "N",
          "∃ N : Point, !(O == N) && NOTIN(N, l) && same_side((N, Y), l) && op_eq_eq_eq(seg(O, N), seg(P, Q)) && op_eq_eq_eq(angle(A, O, N), alpha)",
          "Nexists",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("C4withC1", () => thm_store.get("C4withC1")),
              @readable.Label("H1"),
              @readable.Label("l_line"),
              @readable.Prev,
            ],
          ),
        ),
        @readable.have(
          "!same_side((Z, Y), l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("ZOY"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((Z, N), l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Nexists"),
              @readable.Label("notYl"),
              @readable.Prev,
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("Nexists")]),
      ],
    ),
  ))
}

///|
/// SSS
fn step_341() -> Unit raise {
  thm_store.set("SSS", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ A' : Point, ∀ B' : Point, ∀ C' : Point, !Collinear(A, B, C) && !Collinear(A', B', C') → op_eq_eq_eq(seg(A, B), seg(A', B')) && op_eq_eq_eq(seg(A, C), seg(A', C')) && op_eq_eq_eq(seg(B, C), seg(B', C')) → cong((A, B, C), (A', B', C'))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C A' B' C', H1, H2"),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C) && !(A' == B') && !(B' == C')",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "h",
          "∃ h : (Point) -> Bool, Line(h) && IN(A, h) && IN(C, h)",
          "h_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(B, h)",
          "notBh",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("h_line"),
              @readable.Label("H1"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "Segment(seg(A, B)) && Segment(seg(C, B)) && Segment(seg(A', B')) && Segment(seg(C', B'))",
          "segments",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(C', A', B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.consider(
          "N",
          "∃ N : Point, !(A == N) && NOTIN(N, h) && !same_side((B, N), h) && op_eq_eq_eq(seg(A, N), seg(A', B')) && op_eq_eq_eq(angle(C, A, N), angle(C', A', B'))",
          "Nexists",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("C4OppositeSide", () => thm_store.get("C4OppositeSide")),
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Label("h_line"),
              @readable.Label("notBh"),
            ],
          ),
        ),
        @readable.have(
          "!(C == N)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("h_line"),
              @readable.Label("Nexists"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "Segment(seg(A, N)) && Segment(seg(C, N))",
          "segN",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Nexists"),
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, N, C)",
          "ANCncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("h_line"),
              @readable.Label("Nexists"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(A, B, C)) && Angle(angle(A', B', C')) && Angle(angle(A, N, C))",
          "angles",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, B), seg(A, N))",
          "ABeqAN",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("segments"),
              @readable.Label("segN"),
              @readable.Label("Nexists"),
              @readable.Label("H2"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
              @readable.Thm("C2Transitive", () => thm_store.get("C2Transitive")),
            ],
          ),
        ),
        @readable.have(
          "cong((C, A, N), (C', A', B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ANCncol"),
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("H2"),
              @readable.Label("Nexists"),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, N, C), angle(A', B', C')) && op_eq_eq_eq(seg(C, N), seg(C', B'))",
          "ANCeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(C, B), seg(C, N))",
          "CBeqCN",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("segments"),
              @readable.Label("segN"),
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
              @readable.Thm("C2Transitive", () => thm_store.get("C2Transitive")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, h) && IN(G, Open((B, N)))",
          "BGN",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Nexists"),
              @readable.Label("h_line"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(B == N)",
          "notBN",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "ray(B, G) == ray(B, N) && ray(N, G) == ray(N, B)",
          "Grays",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BGN"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
            ],
          ),
        ),
        @readable.consider(
          "v",
          "∃ v : (Point) -> Bool, Line(v) && IN(B, v) && IN(N, v)",
          "v_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("notBN"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "IN(G, v) && !(h == v)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("v_line"),
              @readable.Label("BGN"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Label("notBh"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "INTER(h, v) == {G}",
          "hvG",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("h_line"),
              @readable.Label("v_line"),
              @readable.Prev,
              @readable.Label("BGN"),
              @readable.Thm("I1Uniqueness", () => thm_store.get("I1Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "!(G == A) → op_eq_eq_eq(angle(A, B, G), angle(A, N, G))",
          "ABGeqANG",
          @readable.steps(
            [
              @readable.intro_tac("notGA"),
              @readable.have(
                "NOTIN(A, v)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("hvG"),
                    @readable.Label("h_line"),
                    @readable.Prev,
                    @readable.Thm(
                      "EquivIntersectionHelp",
                      () => thm_store.get("EquivIntersectionHelp"),
                    ),
                    @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                  ],
                ),
              ),
              @readable.have(
                "!Collinear(B, A, N)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("v_line"),
                    @readable.Label("notBN"),
                    @readable.Thm("I1", () => thm_store.get("I1")),
                    @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
                    @readable.Prev,
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(angle(N, B, A), angle(B, N, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("ABeqAN"),
                    @readable.Thm(
                      "IsoscelesCongBaseAngles",
                      () => thm_store.get("IsoscelesCongBaseAngles"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(angle(G, B, A), angle(G, N, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("Grays"),
                    @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                    @readable.Label("notGA"),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [@readable.Prev, @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry"))],
              ),
            ],
          ),
        ),
        @readable.have(
          "!(G == C) → op_eq_eq_eq(angle(G, B, C), angle(G, N, C))",
          "GBCeqGNC",
          @readable.steps(
            [
              @readable.intro_tac("notGC"),
              @readable.have(
                "NOTIN(C, v)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("hvG"),
                    @readable.Label("h_line"),
                    @readable.Prev,
                    @readable.Thm(
                      "EquivIntersectionHelp",
                      () => thm_store.get("EquivIntersectionHelp"),
                    ),
                    @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                  ],
                ),
              ),
              @readable.have(
                "!Collinear(B, C, N)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("v_line"),
                    @readable.Label("notBN"),
                    @readable.Thm("I1", () => thm_store.get("I1")),
                    @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
                    @readable.Prev,
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(angle(N, B, C), angle(B, N, C))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("CBeqCN"),
                    @readable.Thm(
                      "IsoscelesCongBaseAngles",
                      () => thm_store.get("IsoscelesCongBaseAngles"),
                    ),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Prev,
                  @readable.Label("Grays"),
                  @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, B, C), angle(A, N, C))",
          "",
          @readable.steps_then(
            [
              @readable.assuming(
                "!(G == A) && !(G == C)",
                "AGCdistinct",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Label("GBCeqGNC"),
                    @readable.Label("ABGeqANG"),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(angle(A, B, G), angle(A, N, G)) && op_eq_eq_eq(angle(G, B, C), angle(G, N, C))",
                "Gequivs",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("ABGeqANG"),
                    @readable.Label("GBCeqGNC"),
                  ],
                ),
              ),
              @readable.have(
                "!Collinear(G, B, C) && !Collinear(G, N, C) && !Collinear(G, B, A) && !Collinear(G, N, A)",
                "Gncols",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("AGCdistinct"),
                    @readable.Label("h_line"),
                    @readable.Label("BGN"),
                    @readable.Label("notBh"),
                    @readable.Label("Nexists"),
                    @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
                  ],
                ),
              ),
              @readable.have(
                "Collinear(A, G, C)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("h_line"),
                    @readable.Label("BGN"),
                    @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
                  ],
                ),
              ),
              @readable.have(
                "IN(G, Open((A, C))) || IN(C, Open((G, A))) || IN(A, Open((C, G)))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Label("AGCdistinct"),
                    @readable.Prev,
                    @readable.Thm("B3'", () => thm_store.get("B3'")),
                  ],
                ),
              ),
            ],
            @readable.case_split(
              "AGC | GAC | CAG    ",
              @readable.by(@readable.fol, [@readable.Prev]),
              @list.List(["IN(G, Open((A, C)))", "IN(C, Open((G, A)))", "IN(A, Open((C, G)))"]),
              @list.List(
                [
                  @readable.steps(
                    [
                      @readable.have(
                        "IN(G, int_angle(A, B, C)) && IN(G, int_angle(A, N, C))",
                        "",
                        @readable.by(
                          @readable.fol,
                          [
                            @readable.Label("H1"),
                            @readable.Label("ANCncol"),
                            @readable.Prev,
                            @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
                          ],
                        ),
                      ),
                      @readable.by(
                        @readable.fol,
                        [
                          @readable.Prev,
                          @readable.Label("Gequivs"),
                          @readable.Thm("AngleAddition", () => thm_store.get("AngleAddition")),
                        ],
                      ),
                    ],
                  ),
                  @readable.steps(
                    [
                      @readable.have(
                        "IN(C, int_angle(G, B, A)) && IN(C, int_angle(G, N, A))",
                        "",
                        @readable.by(
                          @readable.fol,
                          [
                            @readable.Label("Gncols"),
                            @readable.Prev,
                            @readable.Thm("B1'", () => thm_store.get("B1'")),
                            @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
                          ],
                        ),
                      ),
                      @readable.by(
                        @readable.fol,
                        [
                          @readable.Prev,
                          @readable.Label("Gequivs"),
                          @readable.Thm("AngleSubtraction", () => thm_store.get("AngleSubtraction")),
                          @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                        ],
                      ),
                    ],
                  ),
                  @readable.steps(
                    [
                      @readable.have(
                        "IN(A, int_angle(G, B, C)) && IN(A, int_angle(G, N, C))",
                        "",
                        @readable.by(
                          @readable.fol,
                          [
                            @readable.Label("Gncols"),
                            @readable.Prev,
                            @readable.Thm("B1'", () => thm_store.get("B1'")),
                            @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
                          ],
                        ),
                      ),
                      @readable.by(
                        @readable.fol,
                        [
                          @readable.Prev,
                          @readable.Label("Gequivs"),
                          @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                          @readable.Thm("AngleSubtraction", () => thm_store.get("AngleSubtraction")),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, B, C), angle(A', B', C'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("angles"),
              @readable.Prev,
              @readable.Label("ANCeq"),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("H2"),
            @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
            @readable.Prev,
            @readable.Thm("SAS", () => thm_store.get("SAS")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleBisector
fn step_345() -> Unit raise {
  thm_store.set("AngleBisector", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(B, A, C) → (∃ M : Point, IN(M, int_angle(B, A, C)) && op_eq_eq_eq(angle(B, A, M), angle(M, A, C)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, H1"),
        @readable.have(
          "!(A == B) && !(A == C)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "D",
          "∃ D : Point, IN(B, Open((A, D)))",
          "ABD",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("B2'", () => thm_store.get("B2'"))],
          ),
        ),
        @readable.have(
          "!(A == D) && Collinear(A, B, D) && Segment(seg(A, D))",
          "ABD'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(E, DIFF(ray(A, C), {A})) && op_eq_eq_eq(seg(A, E), seg(A, D)) && !(A == E)",
          "ErAC",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Thm("C1", () => thm_store.get("C1")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(A, C, E) && IN(D, DIFF(ray(A, B), {A}))",
          "notAE",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Label("ABD"),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "ray(A, D) == ray(A, B) && ray(A, E) == ray(A, C)",
          "equalrays",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("notAE"),
              @readable.Label("ErAC"),
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(D, A, E) && !Collinear(E, A, D) && !Collinear(A, E, D)",
          "EADncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("ABD'"),
              @readable.Label("notAE"),
              @readable.Label("ErAC"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(D, E, A), angle(E, D, A))",
          "DEAeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EADncol"),
              @readable.Label("ErAC"),
              @readable.Thm("IsoscelesCongBaseAngles", () => thm_store.get("IsoscelesCongBaseAngles")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(E, D, A) && Angle(angle(E, D, A)) && !Collinear(A, D, E) && !Collinear(D, E, A)",
          "angEDA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EADncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.have(
          "!(D == E)",
          "notDE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EADncol"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "h",
          "∃ h : (Point) -> Bool, Line(h) && IN(D, h) && IN(E, h)",
          "h_line",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("I1", () => thm_store.get("I1"))]),
        ),
        @readable.have(
          "NOTIN(A, h)",
          "notAh",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("EADncol"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.consider(
          "M",
          "∃ M : Point, !(D == M) && NOTIN(M, h) && !same_side((A, M), h) && op_eq_eq_eq(seg(D, M), seg(D, A)) && op_eq_eq_eq(angle(E, D, M), angle(E, D, A))",
          "Mexists",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("C4OppositeSide", () => thm_store.get("C4OppositeSide")),
              @readable.Label("angEDA"),
              @readable.Label("notDE"),
              @readable.Label("ABD'"),
              @readable.Label("h_line"),
              @readable.Prev,
            ],
          ),
        ),
        @readable.have(
          "!(A == M)",
          "notAM",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("h_line"),
              @readable.Prev,
              @readable.Thm("SameSideReflexive", () => thm_store.get("SameSideReflexive")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(E, D, M) && !Collinear(D, E, M) && !Collinear(M, E, D)",
          "EDMncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notDE"),
              @readable.Label("h_line"),
              @readable.Label("Mexists"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(D, E), seg(D, E)) && op_eq_eq_eq(seg(M, A), seg(M, A))",
          "MArefl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notDE"),
              @readable.Label("notAM"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "cong((E, D, M), (E, D, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EDMncol"),
              @readable.Label("angEDA"),
              @readable.Prev,
              @readable.Label("Mexists"),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(M, E), seg(A, E)) && op_eq_eq_eq(angle(M, E, D), angle(A, E, D)) && op_eq_eq_eq(angle(D, E, M), angle(D, E, A))",
          "MEDcong",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(E, D, A), angle(D, E, A)) && op_eq_eq_eq(angle(E, D, A), angle(E, D, M)) && op_eq_eq_eq(angle(D, E, A), angle(D, E, M))",
          "EDAeqEDM",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EDMncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("angEDA"),
              @readable.Label("Mexists"),
              @readable.Label("MEDcong"),
              @readable.Label("DEAeq"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, h) && IN(G, Open((A, M)))",
          "AGM",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Mexists"),
              @readable.Label("h_line"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(M, DIFF(ray(A, G), {A}))",
          "MrAG",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ"))],
          ),
        ),
        @readable.consider(
          "v",
          "∃ v : (Point) -> Bool, Line(v) && IN(A, v) && IN(M, v) && IN(G, v)",
          "v_line",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notAM"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Label("AGM"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
            ],
          ),
        ),
        @readable.have(
          "!(v == h) && INTER(v, h) == {G}",
          "vhG",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("notAh"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Label("h_line"),
              @readable.Label("AGM"),
              @readable.Thm("I1Uniqueness", () => thm_store.get("I1Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(D, v)",
          "notDv",
          @readable.steps(
            [
              @readable.assuming("!NOTIN(D, v)", "Con", @readable.by(@readable.fol, [])),
              @readable.have(
                "IN(D, v) && D == G",
                "DG",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("h_line"),
                    @readable.Prev,
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                    @readable.Label("vhG"),
                    @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                  ],
                ),
              ),
              @readable.have(
                "IN(D, Open((A, M)))",
                "",
                @readable.by(
                  @readable.fol,
                  [@readable.Label("DG"), @readable.Label("AGM")],
                ),
              ),
              @readable.have(
                "suppl(angle(E, D, A), angle(E, D, M))",
                "EDAsuppl",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("angEDA"),
                    @readable.Prev,
                    @readable.Thm(
                      "SupplementaryAngles_DEF",
                      () => thm_store.get("SupplementaryAngles_DEF"),
                    ),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  ],
                ),
              ),
              @readable.have(
                "Right(angle(E, D, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("EDAsuppl"),
                    @readable.Label("EDAeqEDM"),
                    @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
                  ],
                ),
              ),
              @readable.have(
                "Right(angle(A, E, D))",
                "RightAED",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("angEDA"),
                    @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                    @readable.Prev,
                    @readable.Label("DEAeq"),
                    @readable.Thm(
                      "CongRightImpliesRight",
                      () => thm_store.get("CongRightImpliesRight"),
                    ),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  ],
                ),
              ),
              @readable.have(
                "Right(angle(D, E, M))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("EDMncol"),
                    @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                    @readable.Prev,
                    @readable.Label("MEDcong"),
                    @readable.Thm(
                      "CongRightImpliesRight",
                      () => thm_store.get("CongRightImpliesRight"),
                    ),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  ],
                ),
              ),
              @readable.have(
                "IN(E, Open((A, M)))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("EADncol"),
                    @readable.Label("EDMncol"),
                    @readable.Label("RightAED"),
                    @readable.Prev,
                    @readable.Label("h_line"),
                    @readable.Label("Mexists"),
                    @readable.Thm(
                      "OppositeRightAnglesLinear",
                      () => thm_store.get("OppositeRightAnglesLinear"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "IN(E, v) && E == G",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("v_line"),
                    @readable.Prev,
                    @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
                    @readable.Label("h_line"),
                    @readable.Label("vhG"),
                    @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [@readable.Prev, @readable.Label("DG"), @readable.Label("notDE")],
              ),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(E, v)",
          "notEv",
          @readable.steps(
            [
              @readable.assuming("!NOTIN(E, v)", "Con", @readable.by(@readable.fol, [])),
              @readable.have(
                "IN(E, v) && E == G",
                "EG",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("h_line"),
                    @readable.Prev,
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                    @readable.Label("vhG"),
                    @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                  ],
                ),
              ),
              @readable.have(
                "IN(E, Open((A, M)))",
                "",
                @readable.by(@readable.fol, [@readable.Prev, @readable.Label("AGM")]),
              ),
              @readable.have(
                "suppl(angle(D, E, A), angle(D, E, M))",
                "DEAsuppl",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("EADncol"),
                    @readable.Prev,
                    @readable.Thm(
                      "SupplementaryAngles_DEF",
                      () => thm_store.get("SupplementaryAngles_DEF"),
                    ),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  ],
                ),
              ),
              @readable.have(
                "Right(angle(D, E, A))",
                "RightDEA",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("DEAsuppl"),
                    @readable.Label("EDAeqEDM"),
                    @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
                  ],
                ),
              ),
              @readable.have(
                "Right(angle(E, D, A))",
                "RightEDA",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("angEDA"),
                    @readable.Label("RightDEA"),
                    @readable.Label("EDAeqEDM"),
                    @readable.Thm(
                      "CongRightImpliesRight",
                      () => thm_store.get("CongRightImpliesRight"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "Right(angle(E, D, M))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("EDMncol"),
                    @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                    @readable.Label("RightEDA"),
                    @readable.Label("Mexists"),
                    @readable.Thm(
                      "CongRightImpliesRight",
                      () => thm_store.get("CongRightImpliesRight"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "IN(D, Open((A, M)))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("angEDA"),
                    @readable.Label("EDMncol"),
                    @readable.Label("RightEDA"),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    @readable.Prev,
                    @readable.Label("h_line"),
                    @readable.Label("Mexists"),
                    @readable.Thm(
                      "OppositeRightAnglesLinear",
                      () => thm_store.get("OppositeRightAnglesLinear"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "IN(D, v) && D == G",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("v_line"),
                    @readable.Prev,
                    @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
                    @readable.Label("h_line"),
                    @readable.Label("vhG"),
                    @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [@readable.Prev, @readable.Label("EG"), @readable.Label("notDE")],
              ),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(M, A, E) && !Collinear(M, A, D) && !(M == E)",
          "MAEncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notAM"),
              @readable.Label("v_line"),
              @readable.Label("notEv"),
              @readable.Label("notDv"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(M, E), seg(A, D))",
          "MEeqAD",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("ErAC"),
              @readable.Label("ABD'"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("MEDcong"),
              @readable.Label("ErAC"),
              @readable.Thm("C2Transitive", () => thm_store.get("C2Transitive")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, D), seg(M, D))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Label("ABD'"),
              @readable.Label("Mexists"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(M, E), seg(M, D))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("MAEncol"),
              @readable.Label("ABD'"),
              @readable.Label("Mexists"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("MEeqAD"),
              @readable.Prev,
              @readable.Thm("C2Transitive", () => thm_store.get("C2Transitive")),
            ],
          ),
        ),
        @readable.have(
          "cong((M, A, E), (M, A, D))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("MAEncol"),
              @readable.Label("MArefl"),
              @readable.Prev,
              @readable.Label("ErAC"),
              @readable.Thm("SSS", () => thm_store.get("SSS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(M, A, E), angle(M, A, D))",
          "MAEeq",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(D, A, M), angle(M, A, E))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("MAEncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("MAEeq"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, A, M), angle(M, A, C))",
          "BAMeqMAC",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("equalrays"),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((E, D), v)",
          "",
          @readable.steps(
            [
              @readable.assuming(
                "same_side((E, D), v)",
                "Con",
                @readable.by(@readable.fol, []),
              ),
              @readable.have(
                "ray(A, D) == ray(A, E)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("v_line"),
                    @readable.Label("notAM"),
                    @readable.Label("notDv"),
                    @readable.Label("notEv"),
                    @readable.Prev,
                    @readable.Label("MAEeq"),
                    @readable.Thm("C4Uniqueness", () => thm_store.get("C4Uniqueness")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("ABD'"),
                  @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
                  @readable.Prev,
                  @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                  @readable.Label("EADncol"),
                ],
              ),
            ],
          ),
        ),
        @readable.consider(
          "H",
          "∃ H : Point, IN(H, v) && IN(H, Open((E, D)))",
          "EHD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("v_line"),
              @readable.Prev,
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "H == G",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("h_line"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
              @readable.Label("vhG"),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, int_angle(E, A, D))",
          "GintEAD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EADncol"),
              @readable.Prev,
              @readable.Label("EHD"),
              @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
            ],
          ),
        ),
        @readable.have(
          "IN(M, int_angle(E, A, D))",
          "MintEAD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("GintEAD"),
              @readable.Label("MrAG"),
              @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
            ],
          ),
        ),
        @readable.have(
          "IN(B, DIFF(ray(A, D), {A})) && IN(C, DIFF(ray(A, E), {A}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("equalrays"),
              @readable.Label("Distinct"),
              @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "IN(M, int_angle(B, A, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("MintEAD"),
              @readable.Prev,
              @readable.Thm("InteriorWellDefined", () => thm_store.get("InteriorWellDefined")),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("BAMeqMAC")]),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_6
fn step_348() -> Unit raise {
  thm_store.set("EuclidPropositionI_6", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(A, B, C) && op_eq_eq_eq(angle(B, A, C), angle(B, C, A)) → op_eq_eq_eq(seg(B, A), seg(B, C))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, H1 H2"),
        @readable.have(
          "!(A == C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(C, A), seg(A, C))",
          "CAeqAC",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, C, A) && !Collinear(C, B, A) && !Collinear(B, A, C)",
          "BCAncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, C, B), angle(C, A, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("H2"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "cong((C, B, A), (A, B, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("BCAncol"),
              @readable.Label("CAeqAC"),
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Thm("ASA", () => thm_store.get("ASA")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF"))],
        ),
      ],
    ),
  ))
}

///|
/// IsoscelesExists
fn step_349() -> Unit raise {
  thm_store.set("IsoscelesExists", @readable.prove(
    "∀ A : Point, ∀ B : Point, !(A == B) → (∃ D : Point, !Collinear(A, D, B) && op_eq_eq_eq(seg(D, A), seg(D, B)))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B, H1"),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l)",
          "l_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("H1"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "C",
          "∃ C : Point, NOTIN(C, l)",
          "notCl",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ExistsPointOffLine", () => thm_store.get("ExistsPointOffLine")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(C, A, B) && !Collinear(C, B, A) && !Collinear(A, B, C) && !Collinear(A, C, B) && !Collinear(B, A, C)",
          "CABncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("H1"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Prev,
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(C, A, B), angle(C, B, A)) || op_lt_us_ang(angle(C, A, B), angle(C, B, A)) || op_lt_us_ang(angle(C, B, A), angle(C, A, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Thm("AngleTrichotomy", () => thm_store.get("AngleTrichotomy")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "cong | less | greater    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["op_eq_eq_eq(angle(C, A, B), angle(C, B, A))", "op_lt_us_ang(angle(C, A, B), angle(C, B, A))", "op_lt_us_ang(angle(C, B, A), angle(C, A, B))"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("CABncol"),
                    @readable.Thm("EuclidPropositionI_6", () => thm_store.get("EuclidPropositionI_6")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "op_lt_us_ang(angle(C, A, B), angle(A, B, C))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    ],
                  ),
                ),
                @readable.consider(
                  "E",
                  "∃ E : Point, IN(E, int_angle(A, B, C)) && op_eq_eq_eq(angle(C, A, B), angle(A, B, E))",
                  "Eexists",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("CABncol"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Prev,
                      @readable.Thm("AngleOrderingUse", () => thm_store.get("AngleOrderingUse")),
                    ],
                  ),
                ),
                @readable.have(
                  "!(B == E)",
                  "notBE",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
                    ],
                  ),
                ),
                @readable.consider(
                  "D",
                  "∃ D : Point, IN(D, Open((A, C))) && IN(D, DIFF(ray(B, E), {B}))",
                  "Dexists",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Eexists"),
                      @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(D, int_angle(A, B, C))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Eexists"),
                      @readable.Prev,
                      @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
                    ],
                  ),
                ),
                @readable.have(
                  "!Collinear(A, D, B)",
                  "ADBncol",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    ],
                  ),
                ),
                @readable.have(
                  "ray(B, D) == ray(B, E) && ray(A, D) == ray(A, C)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("notBE"),
                      @readable.Label("Dexists"),
                      @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
                      @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_eq_eq_eq(angle(D, A, B), angle(A, B, D))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Eexists"),
                      @readable.Prev,
                      @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("ADBncol"),
                    @readable.Prev,
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    @readable.Thm("EuclidPropositionI_6", () => thm_store.get("EuclidPropositionI_6")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "op_lt_us_ang(angle(C, B, A), angle(B, A, C))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    ],
                  ),
                ),
                @readable.consider(
                  "E",
                  "∃ E : Point, IN(E, int_angle(B, A, C)) && op_eq_eq_eq(angle(C, B, A), angle(B, A, E))",
                  "Eexists",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("CABncol"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Prev,
                      @readable.Thm("AngleOrderingUse", () => thm_store.get("AngleOrderingUse")),
                    ],
                  ),
                ),
                @readable.have(
                  "!(A == E)",
                  "notAE",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
                    ],
                  ),
                ),
                @readable.consider(
                  "D",
                  "∃ D : Point, IN(D, Open((B, C))) && IN(D, DIFF(ray(A, E), {A}))",
                  "Dexists",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Eexists"),
                      @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(D, int_angle(B, A, C))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Eexists"),
                      @readable.Prev,
                      @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
                    ],
                  ),
                ),
                @readable.have(
                  "!Collinear(A, D, B) && !Collinear(D, A, B) && !Collinear(D, B, A)",
                  "ADBncol",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    ],
                  ),
                ),
                @readable.have(
                  "ray(A, D) == ray(A, E) && ray(B, D) == ray(B, C)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("notAE"),
                      @readable.Label("Dexists"),
                      @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
                      @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_eq_eq_eq(angle(D, B, A), angle(B, A, D))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Eexists"),
                      @readable.Prev,
                      @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_eq_eq_eq(angle(D, A, B), angle(D, B, A))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                      @readable.Label("ADBncol"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Prev,
                      @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("ADBncol"),
                    @readable.Prev,
                    @readable.Thm("EuclidPropositionI_6", () => thm_store.get("EuclidPropositionI_6")),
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
/// MidpointExists
fn step_352() -> Unit raise {
  thm_store.set("MidpointExists", @readable.prove(
    "∀ A : Point, ∀ B : Point, !(A == B) → (∃ M : Point, IN(M, Open((A, B))) && op_eq_eq_eq(seg(A, M), seg(M, B)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B, H1"),
        @readable.consider(
          "D",
          "∃ D : Point, !Collinear(A, D, B) && op_eq_eq_eq(seg(D, A), seg(D, B))",
          "Dexists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("IsoscelesExists", () => thm_store.get("IsoscelesExists")),
            ],
          ),
        ),
        @readable.consider(
          "F",
          "∃ F : Point, IN(F, int_angle(A, D, B)) && op_eq_eq_eq(angle(A, D, F), angle(F, D, B))",
          "Fexists",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("AngleBisector", () => thm_store.get("AngleBisector"))],
          ),
        ),
        @readable.have(
          "!(D == F)",
          "notDF",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp"))],
          ),
        ),
        @readable.consider(
          "M",
          "∃ M : Point, IN(M, Open((A, B))) && IN(M, DIFF(ray(D, F), {D}))",
          "Mexists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Fexists"),
              @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM")),
            ],
          ),
        ),
        @readable.have(
          "ray(D, M) == ray(D, F)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notDF"),
              @readable.Prev,
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, D, M), angle(M, D, B))",
          "ADMeqMDB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Fexists"),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(M, int_angle(A, D, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Fexists"),
              @readable.Label("Mexists"),
              @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
            ],
          ),
        ),
        @readable.have(
          "!(D == M) && !Collinear(A, D, M) && !Collinear(B, D, M)",
          "ADMncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(D, M), seg(D, M))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "cong((A, D, M), (B, D, M))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ADMncol"),
              @readable.Label("Dexists"),
              @readable.Prev,
              @readable.Label("ADMeqMDB"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Mexists"),
            @readable.Prev,
            @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_7short
fn step_355() -> Unit raise {
  thm_store.set("EuclidPropositionI_7short", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ a : (Point) -> Bool, !(A == B) && Line(a) && IN(A, a) && IN(B, a) → !(C == D) && NOTIN(C, a) && NOTIN(D, a) && same_side((C, D), a) → op_eq_eq_eq(seg(A, C), seg(A, D)) → !op_eq_eq_eq(seg(B, C), seg(B, D))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D a, a_line, Csim_aD, ACeqAD"),
        @readable.have(
          "!(A == C) && !(A == D)",
          "AnotCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Csim_aD"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.assuming(
          "op_eq_eq_eq(seg(B, C), seg(B, D))",
          "Con",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(C, B), seg(D, B)) && op_eq_eq_eq(seg(A, B), seg(A, B)) && op_eq_eq_eq(seg(A, D), seg(A, D))",
          "segeqs",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Label("a_line"),
              @readable.Label("AnotCD"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, C, B) && !Collinear(A, D, B)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Label("Csim_aD"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "cong((A, C, B), (A, D, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("ACeqAD"),
              @readable.Label("segeqs"),
              @readable.Thm("SSS", () => thm_store.get("SSS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, A, C), angle(B, A, D))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.have(
          "ray(A, D) == ray(A, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Csim_aD"),
              @readable.Prev,
              @readable.Thm("C4Uniqueness", () => thm_store.get("C4Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "IN(C, DIFF(ray(A, D), {A})) && IN(D, DIFF(ray(A, D), {A}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AnotCD"),
              @readable.Prev,
              @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "C == D",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AnotCD"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Prev,
              @readable.Label("ACeqAD"),
              @readable.Label("segeqs"),
              @readable.Thm("C1", () => thm_store.get("C1")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("Csim_aD")]),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_7Help
fn step_356() -> Unit raise {
  thm_store.set("EuclidPropositionI_7Help", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ a : (Point) -> Bool, !(A == B) → Line(a) && IN(A, a) && IN(B, a) → !(C == D) && NOTIN(C, a) && NOTIN(D, a) && same_side((C, D), a) → op_eq_eq_eq(seg(A, C), seg(A, D)) → IN(C, int_triangle(D, A, B)) || ConvexQuadrilateral(A, B, C, D) → !op_eq_eq_eq(seg(B, C), seg(B, D))",
    @readable.steps_then(
      [
        @readable.intro_tac(
          "forall A B C D a, notAB, a_line, Csim_aD, ACeqAD, Int_ConvQuad",
        ),
        @readable.have(
          "!(A == C) && !(A == D) && !(B == C) && !(B == D)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Csim_aD"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "convex | CintDAB    ",
        @readable.by(@readable.fol, [@readable.Label("Int_ConvQuad")]),
        @list.List(["ConvexQuadrilateral(A, B, C, D)", "IN(C, int_triangle(D, A, B))"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "IN(A, int_angle(B, C, D)) && IN(B, int_angle(C, D, A)) && Tetralateral(A, B, C, D)",
                  "ABint",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("ConvexQuad_DEF", () => thm_store.get("ConvexQuad_DEF")),
                      @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "!Collinear(B, C, D) && !Collinear(D, C, B) && !Collinear(C, B, D) && !Collinear(C, D, A) && !Collinear(D, A, C) && Angle(angle(D, C, A)) && Angle(angle(C, D, B))",
                  "angCDB",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_eq_eq_eq(angle(C, D, A), angle(D, C, A))",
                  "CDAeqDCA",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("angCDB"),
                      @readable.Label("Distinct"),
                      @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                      @readable.Label("ACeqAD"),
                      @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
                      @readable.Thm(
                        "IsoscelesCongBaseAngles",
                        () => thm_store.get("IsoscelesCongBaseAngles"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(A, int_angle(D, C, B)) && op_eq_eq_eq(angle(D, C, A), angle(D, C, A)) && op_eq_eq_eq(angle(C, D, B), angle(C, D, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("ABint"),
                      @readable.Thm(
                        "InteriorAngleSymmetry",
                        () => thm_store.get("InteriorAngleSymmetry"),
                      ),
                      @readable.Label("angCDB"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(D, C, A), angle(D, C, B)) && op_lt_us_ang(angle(C, D, B), angle(C, D, A))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("angCDB"),
                      @readable.Label("ABint"),
                      @readable.Prev,
                      @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(C, D, B), angle(D, C, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("angCDB"),
                      @readable.Label("CDAeqDCA"),
                      @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
                      @readable.Thm(
                        "AngleOrderTransitivity",
                        () => thm_store.get("AngleOrderTransitivity"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "!op_eq_eq_eq(angle(D, C, B), angle(C, D, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
                      @readable.Label("angCDB"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("angCDB"),
                    @readable.Prev,
                    @readable.Thm(
                      "IsoscelesCongBaseAngles",
                      () => thm_store.get("IsoscelesCongBaseAngles"),
                    ),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "IN(C, int_angle(A, D, B)) && IN(C, int_angle(D, A, B))",
                  "CintADB",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("IN_InteriorTriangle", () => thm_store.get("IN_InteriorTriangle")),
                      @readable.Thm(
                        "InteriorAngleSymmetry",
                        () => thm_store.get("InteriorAngleSymmetry"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "!Collinear(A, D, C) && !Collinear(B, D, C)",
                  "ADCncol",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("CintADB"),
                      @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
                      @readable.Thm(
                        "InteriorAngleSymmetry",
                        () => thm_store.get("InteriorAngleSymmetry"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "!Collinear(D, A, C) && !Collinear(C, D, A) && !Collinear(A, C, D) && !Collinear(A, D, C)",
                  "DACncol",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    ],
                  ),
                ),
                @readable.have(
                  "!Collinear(B, C, D) && Angle(angle(D, C, A)) && Angle(angle(C, D, B)) && !Collinear(D, C, B)",
                  "angCDB",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("ADCncol"),
                      @readable.Prev,
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_eq_eq_eq(angle(C, D, A), angle(D, C, A))",
                  "CDAeqDCA",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("DACncol"),
                      @readable.Label("Distinct"),
                      @readable.Label("ADCncol"),
                      @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                      @readable.Label("ACeqAD"),
                      @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
                      @readable.Thm(
                        "IsoscelesCongBaseAngles",
                        () => thm_store.get("IsoscelesCongBaseAngles"),
                      ),
                    ],
                  ),
                ),
                @readable.consider(
                  "E",
                  "∃ E : Point, IN(D, Open((A, E))) && !(D == E) && Collinear(A, D, E)",
                  "ADE",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Thm("B2'", () => thm_store.get("B2'")),
                      @readable.Thm("B1'", () => thm_store.get("B1'")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(B, int_angle(C, D, E)) && Collinear(D, A, E)",
                  "BintCDE",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("CintADB"),
                      @readable.Prev,
                      @readable.Thm(
                        "InteriorReflectionInterior",
                        () => thm_store.get("InteriorReflectionInterior"),
                      ),
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    ],
                  ),
                ),
                @readable.have(
                  "!Collinear(C, D, E)",
                  "CDEncol",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("DACncol"),
                      @readable.Prev,
                      @readable.Label("ADE"),
                      @readable.Thm(
                        "NoncollinearityExtendsToLine",
                        () => thm_store.get("NoncollinearityExtendsToLine"),
                      ),
                    ],
                  ),
                ),
                @readable.consider(
                  "F",
                  "∃ F : Point, IN(F, Open((B, D))) && IN(F, DIFF(ray(A, C), {A}))",
                  "Fexists",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("CintADB"),
                      @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM")),
                      @readable.Thm("B1'", () => thm_store.get("B1'")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(F, int_angle(B, C, D))",
                  "FintBCD",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("ADCncol"),
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                      @readable.Prev,
                      @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
                    ],
                  ),
                ),
                @readable.have(
                  "!Collinear(D, C, F)",
                  "DCFncol",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Label("ADCncol"),
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                      @readable.Label("Fexists"),
                      @readable.Thm("B1'", () => thm_store.get("B1'")),
                      @readable.Thm(
                        "NoncollinearityExtendsToLine",
                        () => thm_store.get("NoncollinearityExtendsToLine"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "Collinear(A, C, F) && IN(F, DIFF(ray(D, B), {D})) && IN(C, int_angle(A, D, F))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Fexists"),
                      @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                      @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                      @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                      @readable.Thm("B1'", () => thm_store.get("B1'")),
                      @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
                      @readable.Label("CintADB"),
                      @readable.Thm("InteriorWellDefined", () => thm_store.get("InteriorWellDefined")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(C, Open((A, F)))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm(
                        "AlternateConverseCrossbar",
                        () => thm_store.get("AlternateConverseCrossbar"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "suppl(angle(A, D, C), angle(C, D, E)) && suppl(angle(A, C, D), angle(D, C, F))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("ADE"),
                      @readable.Label("DACncol"),
                      @readable.Prev,
                      @readable.Thm(
                        "SupplementaryAngles_DEF",
                        () => thm_store.get("SupplementaryAngles_DEF"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "op_eq_eq_eq(angle(C, D, E), angle(D, C, F))",
                  "CDEeqDCF",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("CDAeqDCA"),
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                      @readable.Thm(
                        "SupplementsCongAnglesCong",
                        () => thm_store.get("SupplementsCongAnglesCong"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(C, D, B), angle(C, D, E))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("angCDB"),
                      @readable.Label("CDEncol"),
                      @readable.Label("BintCDE"),
                      @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
                      @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(C, D, B), angle(D, C, F))",
                  "CDBlessDCF",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("DCFncol"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Label("CDEeqDCF"),
                      @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(D, C, F), angle(D, C, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("DCFncol"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Label("angCDB"),
                      @readable.Label("FintBCD"),
                      @readable.Thm(
                        "InteriorAngleSymmetry",
                        () => thm_store.get("InteriorAngleSymmetry"),
                      ),
                      @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
                      @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(C, D, B), angle(D, C, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("CDBlessDCF"),
                      @readable.Prev,
                      @readable.Thm(
                        "AngleOrderTransitivity",
                        () => thm_store.get("AngleOrderTransitivity"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "!op_eq_eq_eq(angle(D, C, B), angle(C, D, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
                      @readable.Label("angCDB"),
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Label("ADCncol"),
                    @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    @readable.Prev,
                    @readable.Thm(
                      "IsoscelesCongBaseAngles",
                      () => thm_store.get("IsoscelesCongBaseAngles"),
                    ),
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
/// EuclidPropositionI_7
fn step_358() -> Unit raise {
  thm_store.set("EuclidPropositionI_7", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ a : (Point) -> Bool, !(A == B) → Line(a) && IN(A, a) && IN(B, a) → !(C == D) && NOTIN(C, a) && NOTIN(D, a) && same_side((C, D), a) → op_eq_eq_eq(seg(A, C), seg(A, D)) → !op_eq_eq_eq(seg(B, C), seg(B, D))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C D a, notAB, a_line, Csim_aD, ACeqAD"),
        @readable.have(
          "!Collinear(A, B, C) && !Collinear(D, A, B)",
          "ABCncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("notAB"),
              @readable.Label("Csim_aD"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!(A == C) && !(A == D) && !(B == C) && !(B == D) && NOTIN(A, Open((C, D)))",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Csim_aD"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, D, C)",
          "ADCncol",
          @readable.steps(
            [
              @readable.assuming(
                "Collinear(A, D, C)",
                "Con",
                @readable.by(@readable.fol, []),
              ),
              @readable.have(
                "IN(C, DIFF(ray(A, D), {A})) && IN(D, DIFF(ray(A, D), {A})) && op_eq_eq_eq(seg(A, D), seg(A, D))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Prev,
                    @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                    @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
                    @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                    @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                    @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("Distinct"),
                  @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                  @readable.Prev,
                  @readable.Label("ACeqAD"),
                  @readable.Thm("C1", () => thm_store.get("C1")),
                  @readable.Label("Csim_aD"),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "same_side((D, C), a)",
          "Dsim_aC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Label("Csim_aD"),
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, D), seg(A, C)) && op_eq_eq_eq(seg(B, D), seg(B, D))",
          "ADeqAC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("ACeqAD"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(D, A, C) && !Collinear(C, D, A) && !Collinear(A, C, D) && !Collinear(A, D, C)",
          "DACncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ADCncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!op_eq_eq_eq(seg(B, D), seg(B, C)) → !op_eq_eq_eq(seg(B, C), seg(B, D))",
          "BswitchDC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "BDCcol | BDCncol    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["Collinear(B, D, C)", "!Collinear(B, D, C)"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "NOTIN(B, Open((C, D))) && IN(C, DIFF(ray(B, D), {B})) && IN(D, DIFF(ray(B, D), {B}))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("a_line"),
                      @readable.Label("Csim_aD"),
                      @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                      @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                      @readable.Label("Distinct"),
                      @readable.Prev,
                      @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                      @readable.Label("Distinct"),
                      @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                      @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                      @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                    @readable.Prev,
                    @readable.Label("ACeqAD"),
                    @readable.Label("ADeqAC"),
                    @readable.Thm("C1", () => thm_store.get("C1")),
                    @readable.Label("Csim_aD"),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "Tetralateral(A, B, C, D)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("notAB"),
                      @readable.Label("Distinct"),
                      @readable.Label("Csim_aD"),
                      @readable.Label("ABCncol"),
                      @readable.Prev,
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                      @readable.Label("DACncol"),
                      @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "ConvexQuadrilateral(A, B, C, D) || IN(C, int_triangle(D, A, B)) || ConvexQuadrilateral(A, B, D, C) || IN(D, int_triangle(C, A, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("a_line"),
                      @readable.Label("Csim_aD"),
                      @readable.Thm(
                        "FourChoicesTetralateral",
                        () => thm_store.get("FourChoicesTetralateral"),
                      ),
                      @readable.Thm(
                        "InteriorTriangleSymmetry",
                        () => thm_store.get("InteriorTriangleSymmetry"),
                      ),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("notAB"),
                    @readable.Label("a_line"),
                    @readable.Label("Csim_aD"),
                    @readable.Label("Dsim_aC"),
                    @readable.Label("ACeqAD"),
                    @readable.Label("ADeqAC"),
                    @readable.Prev,
                    @readable.Thm(
                      "EuclidPropositionI_7Help",
                      () => thm_store.get("EuclidPropositionI_7Help"),
                    ),
                    @readable.Label("BswitchDC"),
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
/// EuclidPropositionI_11
fn step_360() -> Unit raise {
  thm_store.set("EuclidPropositionI_11", @readable.prove(
    "∀ A : Point, ∀ B : Point, !(A == B) → (∃ F : Point, Right(angle(A, B, F)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B, notAB"),
        @readable.consider(
          "C",
          "∃ C : Point, IN(B, Open((A, C))) && op_eq_eq_eq(seg(B, C), seg(B, A))",
          "ABC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notAB"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C1OppositeRay", () => thm_store.get("C1OppositeRay")),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C) && Collinear(A, B, C)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [@readable.Label("ABC"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(B, A), seg(B, C))",
          "BAeqBC",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("ABC"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.consider(
          "F",
          "∃ F : Point, !Collinear(A, F, C) && op_eq_eq_eq(seg(F, A), seg(F, C))",
          "Fexists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("IsoscelesExists", () => thm_store.get("IsoscelesExists")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, F, A) && !Collinear(B, F, C)",
          "BFAncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("Distinct"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, B, F) && Angle(angle(A, B, F))",
          "angABF",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BFAncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.have(
          "suppl(angle(A, B, F), angle(F, B, C))",
          "ABFsuppl",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("ABC"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!(B == F) && op_eq_eq_eq(seg(B, F), seg(B, F))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BFAncol"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "cong((B, F, A), (B, F, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BFAncol"),
              @readable.Prev,
              @readable.Label("BAeqBC"),
              @readable.Label("Fexists"),
              @readable.Thm("SSS", () => thm_store.get("SSS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, B, F), angle(F, B, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("angABF"),
            @readable.Label("ABFsuppl"),
            @readable.Prev,
            @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// DropPerpendicularToLine
fn step_361() -> Unit raise {
  thm_store.set("DropPerpendicularToLine", @readable.prove(
    "∀ P : Point, ∀ l : (Point) -> Bool, Line(l) && NOTIN(P, l) → (∃ E : Point, ∃ Q : Point, IN(E, l) && IN(Q, l) && Right(angle(P, Q, E)))",
    @readable.steps(
      [
        @readable.intro_tac("forall P l, l_line"),
        @readable.consider(
          "A B",
          "∃ A : Point, ∃ B : Point, IN(A, l) && IN(B, l) && !(A == B)",
          "ABl",
          @readable.by(
            @readable.fol,
            [@readable.Label("l_line"), @readable.Thm("I2", () => thm_store.get("I2"))],
          ),
        ),
        @readable.have(
          "!Collinear(B, A, P) && !Collinear(P, A, B) && !(A == P)",
          "BAPncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABl"),
              @readable.Label("l_line"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(B, A, P)) && Angle(angle(P, A, B))",
          "angBAP",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.consider(
          "P'",
          "∃ P' : Point, !(A == P') && NOTIN(P', l) && !same_side((P, P'), l) && op_eq_eq_eq(seg(A, P'), seg(A, P)) && op_eq_eq_eq(angle(B, A, P'), angle(B, A, P))",
          "P'exists",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("C4OppositeSide", () => thm_store.get("C4OppositeSide")),
              @readable.Prev,
              @readable.Label("ABl"),
              @readable.Label("BAPncol"),
              @readable.Label("l_line"),
            ],
          ),
        ),
        @readable.consider(
          "Q",
          "∃ Q : Point, IN(Q, l) && IN(Q, Open((P, P'))) && Collinear(A, B, Q)",
          "Qexists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Prev,
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Label("ABl"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, A, P')",
          "BAP'ncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("ABl"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("P'exists"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, A, P), angle(B, A, P'))",
          "BAPeqBAP'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("angBAP"),
              @readable.Label("P'exists"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "∃ E : Point, IN(E, l) && !Collinear(P, Q, E) && op_eq_eq_eq(angle(P, Q, E), angle(E, Q, P'))",
          "",
          @readable.steps(
            [
              @readable.assuming(
                "!(A == Q)",
                "notAQ",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("ABl"),
                    @readable.Label("BAPncol"),
                    @readable.Label("BAPeqBAP'"),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(seg(A, Q), seg(A, Q)) && op_eq_eq_eq(seg(A, P), seg(A, P'))",
                "APeqAP'",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                    @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
                    @readable.Label("BAPncol"),
                    @readable.Label("P'exists"),
                    @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
                  ],
                ),
              ),
              @readable.have(
                "!Collinear(Q, A, P') && !Collinear(Q, A, P)",
                "QAP'ncol",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("notAQ"),
                    @readable.Label("l_line"),
                    @readable.Label("ABl"),
                    @readable.Label("Qexists"),
                    @readable.Label("P'exists"),
                    @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
                    @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(angle(Q, A, P), angle(Q, A, P'))",
                "",
                @readable.case_split(
                  "QAB | notQAB    ",
                  @readable.by(
                    @readable.fol,
                    [@readable.Prev, @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))],
                  ),
                  @list.List(["IN(A, Open((Q, B)))", "NOTIN(A, Open((Q, B)))"]),
                  @list.List(
                    [
                      @readable.steps(
                        [
                          @readable.have(
                            "suppl(angle(B, A, P), angle(P, A, Q)) && suppl(angle(B, A, P'), angle(P', A, Q))",
                            "",
                            @readable.by(
                              @readable.fol,
                              [
                                @readable.Label("BAPncol"),
                                @readable.Label("BAP'ncol"),
                                @readable.Prev,
                                @readable.Thm("B1'", () => thm_store.get("B1'")),
                                @readable.Thm(
                                  "SupplementaryAngles_DEF",
                                  () => thm_store.get("SupplementaryAngles_DEF"),
                                ),
                              ],
                            ),
                          ),
                          @readable.by(
                            @readable.fol,
                            [
                              @readable.Prev,
                              @readable.Label("BAPeqBAP'"),
                              @readable.Thm(
                                "SupplementsCongAnglesCong",
                                () => thm_store.get("SupplementsCongAnglesCong"),
                              ),
                              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                            ],
                          ),
                        ],
                      ),
                      @readable.steps(
                        [
                          @readable.have(
                            "IN(Q, DIFF(ray(A, B), {A}))",
                            "QrayAB_A",
                            @readable.by(
                              @readable.fol,
                              [
                                @readable.Label("ABl"),
                                @readable.Label("Qexists"),
                                @readable.Label("notQAB"),
                                @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                                @readable.Label("notAQ"),
                                @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                                @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                              ],
                            ),
                          ),
                          @readable.have(
                            "ray(A, Q) == ray(A, B)",
                            "",
                            @readable.by(
                              @readable.fol,
                              [
                                @readable.Prev,
                                @readable.Label("ABl"),
                                @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
                              ],
                            ),
                          ),
                          @readable.by(
                            @readable.fol,
                            [
                              @readable.Label("notAQ"),
                              @readable.Label("QrayAB_A"),
                              @readable.Prev,
                              @readable.Label("BAPeqBAP'"),
                              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              @readable.have(
                "cong((Q, A, P), (Q, A, P'))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("QAP'ncol"),
                    @readable.Label("APeqAP'"),
                    @readable.Prev,
                    @readable.Thm("SAS", () => thm_store.get("SAS")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Prev,
                  @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
                  @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  @readable.Label("ABl"),
                  @readable.Label("QAP'ncol"),
                  @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                ],
              ),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(E, l) && !Collinear(P, Q, E) && op_eq_eq_eq(angle(P, Q, E), angle(E, Q, P'))",
          "Eexists",
          @readable.by(@readable.fol, [@readable.Prev]),
        ),
        @readable.have(
          "suppl(angle(P, Q, E), angle(E, Q, P')) && Right(angle(P, Q, E))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("Qexists"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
              @readable.Thm("RightAngle_DEF", () => thm_store.get("RightAngle_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Label("Eexists"), @readable.Label("Qexists"), @readable.Prev],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_14
fn step_362() -> Unit raise {
  thm_store.set("EuclidPropositionI_14", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l) && !(A == B) → NOTIN(C, l) && NOTIN(D, l) && !same_side((C, D), l) → suppl(angle(C, B, A), angle(A, B, D)) → IN(B, Open((C, D)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D l, l_line, Cnsim_lD, CBAsupplABD"),
        @readable.have(
          "!(B == C) && !(B == D) && !Collinear(C, B, A)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Cnsim_lD"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(B, Open((C, E)))",
          "CBE",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("B2'", () => thm_store.get("B2'"))],
          ),
        ),
        @readable.have(
          "NOTIN(E, l) && !same_side((C, E), l)",
          "Csim_lE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Prev,
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Label("Cnsim_lD"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "same_side((D, E), l)",
          "Dsim_lE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Cnsim_lD"),
              @readable.Prev,
              @readable.Thm("AtMost2Sides", () => thm_store.get("AtMost2Sides")),
            ],
          ),
        ),
        @readable.have(
          "suppl(angle(C, B, A), angle(A, B, E))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("CBE"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, B, D), angle(A, B, E))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CBAsupplABD"),
              @readable.Prev,
              @readable.Thm("SupplementUnique", () => thm_store.get("SupplementUnique")),
            ],
          ),
        ),
        @readable.have(
          "ray(B, E) == ray(B, D)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Csim_lE"),
              @readable.Label("Cnsim_lD"),
              @readable.Label("Dsim_lE"),
              @readable.Prev,
              @readable.Thm("C4Uniqueness", () => thm_store.get("C4Uniqueness")),
            ],
          ),
        ),
        @readable.have(
          "IN(D, DIFF(ray(B, E), {B}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("EndpointInRay", () => thm_store.get("EndpointInRay")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("CBE"),
            @readable.Prev,
            @readable.Thm(
              "OppositeRaysIntersect1pointHelp",
              () => thm_store.get("OppositeRaysIntersect1pointHelp"),
            ),
            @readable.Thm("B1'", () => thm_store.get("B1'")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// VerticalAnglesCong
fn step_363() -> Unit raise {
  thm_store.set("VerticalAnglesCong", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ O : Point, ∀ A' : Point, ∀ B' : Point, !Collinear(A, O, B) → IN(O, Open((A, A'))) && IN(O, Open((B, B'))) → op_eq_eq_eq(angle(B, O, A'), angle(B', O, A))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B O A' B', H1, H2"),
        @readable.have(
          "suppl(angle(A, O, B), angle(B, O, A'))",
          "AOBsupplBOA'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "suppl(angle(B, O, A), angle(A, O, B'))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("H2"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("AOBsupplBOA'"),
            @readable.Prev,
            @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            @readable.Thm("SupplementUnique", () => thm_store.get("SupplementUnique")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_16
fn step_364() -> Unit raise {
  thm_store.set("EuclidPropositionI_16", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, !Collinear(A, B, C) && IN(C, Open((B, D))) → op_lt_us_ang(angle(B, A, C), angle(D, C, A))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1 H2"),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(C, l)",
          "l_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "m",
          "∃ m : (Point) -> Bool, Line(m) && IN(B, m) && IN(C, m)",
          "m_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "IN(D, m)",
          "Dm",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("H2"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(E, Open((A, C))) && op_eq_eq_eq(seg(A, E), seg(E, C))",
          "AEC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("MidpointExists", () => thm_store.get("MidpointExists")),
            ],
          ),
        ),
        @readable.have(
          "!(A == E) && !(E == C) && Collinear(A, E, C) && !(B == E)",
          "AECcol",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("B1'", () => thm_store.get("B1'")), @readable.Label("H1")],
          ),
        ),
        @readable.have(
          "IN(E, l)",
          "El",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("AEC"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
            ],
          ),
        ),
        @readable.consider(
          "F",
          "∃ F : Point, IN(E, Open((B, F))) && op_eq_eq_eq(seg(E, F), seg(E, B))",
          "BEF",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AECcol"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C1OppositeRay", () => thm_store.get("C1OppositeRay")),
            ],
          ),
        ),
        @readable.have(
          "!(B == E) && !(B == F) && !(E == F) && Collinear(B, E, F)",
          "BEF'",
          @readable.by(
            @readable.fol,
            [@readable.Label("BEF"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "NOTIN(B, l)",
          "notBl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Distinct"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("H1"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, E, B) && !Collinear(C, E, B)",
          "AEBncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AECcol"),
              @readable.Label("l_line"),
              @readable.Label("El"),
              @readable.Label("notBl"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(B, A, E))",
          "angBAE",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(C, E, F)",
          "CEFncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AEBncol"),
              @readable.Label("BEF'"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, E, A), angle(F, E, C))",
          "BEAeqFEC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AEBncol"),
              @readable.Label("AEC"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Label("BEF"),
              @readable.Thm("VerticalAnglesCong", () => thm_store.get("VerticalAnglesCong")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(E, A), seg(E, C)) && op_eq_eq_eq(seg(E, B), seg(E, F))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AEC"),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Label("AECcol"),
              @readable.Label("BEF'"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("BEF"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "cong((A, E, B), (C, E, F))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AEBncol"),
              @readable.Label("CEFncol"),
              @readable.Prev,
              @readable.Label("BEAeqFEC"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, A, E), angle(F, C, E))",
          "BAEeqFCE",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(E, C, D)",
          "ECDncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AEBncol"),
              @readable.Label("H2"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(F, l) && NOTIN(D, l)",
          "notFl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("El"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("CEFncol"),
              @readable.Prev,
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "IN(F, DIFF(ray(B, E), {B})) && NOTIN(E, m)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BEF"),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
              @readable.Label("m_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("AEBncol"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(F, m) && same_side((F, E), m)",
          "Fsim_mE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Prev,
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((B, F), l) && !same_side((B, D), l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("El"),
              @readable.Label("l_line"),
              @readable.Label("BEF"),
              @readable.Label("H2"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "same_side((F, D), l)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("notBl"),
              @readable.Label("notFl"),
              @readable.Prev,
              @readable.Thm("AtMost2Sides", () => thm_store.get("AtMost2Sides")),
            ],
          ),
        ),
        @readable.have(
          "IN(F, int_angle(E, C, D))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ECDncol"),
              @readable.Label("l_line"),
              @readable.Label("El"),
              @readable.Label("m_line"),
              @readable.Label("Dm"),
              @readable.Label("notFl"),
              @readable.Label("Fsim_mE"),
              @readable.Prev,
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(B, A, E), angle(E, C, D))",
          "BAElessECD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("angBAE"),
              @readable.Label("ECDncol"),
              @readable.Prev,
              @readable.Label("BAEeqFCE"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "ray(A, E) == ray(A, C) && ray(C, E) == ray(C, A)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AEC"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(B, A, C), angle(A, C, D))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BAElessECD"),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry"))],
        ),
      ],
    ),
  ))
}

///|
/// ExteriorAngle
fn step_367() -> Unit raise {
  thm_store.set("ExteriorAngle", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, !Collinear(A, B, C) && IN(C, Open((B, D))) → op_lt_us_ang(angle(A, B, C), angle(A, C, D))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1 H2"),
        @readable.have(
          "!(C == D) && IN(C, Open((D, B))) && Collinear(B, C, D)",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, A, C) && !(A == C)",
          "BACncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(C, Open((A, E)))",
          "ACE",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("B2'", () => thm_store.get("B2'"))],
          ),
        ),
        @readable.have(
          "!(C == E) && IN(C, Open((E, A))) && Collinear(A, C, E)",
          "ACE'",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "!Collinear(A, C, D) && !Collinear(D, C, E)",
          "DCEncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("H2'"),
              @readable.Prev,
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(A, B, C), angle(E, C, B))",
          "ABClessECB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BACncol"),
              @readable.Label("ACE"),
              @readable.Thm("EuclidPropositionI_16", () => thm_store.get("EuclidPropositionI_16")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(E, C, B), angle(A, C, D))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DCEncol"),
              @readable.Label("ACE'"),
              @readable.Label("H2'"),
              @readable.Thm("VerticalAnglesCong", () => thm_store.get("VerticalAnglesCong")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("ABClessECB"),
            @readable.Label("DCEncol"),
            @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            @readable.Prev,
            @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_17
fn step_369() -> Unit raise {
  thm_store.set("EuclidPropositionI_17", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, ∀ gamma : (Point) -> Bool, !Collinear(A, B, C) && alpha == angle(A, B, C) && beta == angle(B, C, A) → suppl(beta, gamma) → op_lt_us_ang(alpha, gamma)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C alpha beta gamma, H1, H2"),
        @readable.have(
          "Angle(gamma)",
          "anggamma",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("SupplementImpliesAngle", () => thm_store.get("SupplementImpliesAngle")),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, A, C) && !Collinear(A, C, B)",
          "BACncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.consider(
          "D",
          "∃ D : Point, IN(C, Open((A, D)))",
          "ACD",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("B2'", () => thm_store.get("B2'"))],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(A, B, C), angle(D, C, B))",
          "ABClessDCB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BACncol"),
              @readable.Label("ACD"),
              @readable.Thm("EuclidPropositionI_16", () => thm_store.get("EuclidPropositionI_16")),
            ],
          ),
        ),
        @readable.have(
          "suppl(beta, angle(B, C, D))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
              @readable.Label("BACncol"),
              @readable.Label("ACD"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, C, D), gamma)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Thm("SupplementUnique", () => thm_store.get("SupplementUnique")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("ABClessDCB"),
            @readable.Label("H1"),
            @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            @readable.Label("anggamma"),
            @readable.Prev,
            @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_18
fn step_370() -> Unit raise {
  thm_store.set("EuclidPropositionI_18", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(A, B, C) && op_lt_us_us(seg(A, C), seg(A, B)) → op_lt_us_ang(angle(A, B, C), angle(B, C, A))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, H1 H2"),
        @readable.have(
          "!(A == B) && !(A == C)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "D",
          "∃ D : Point, IN(D, Open((A, B))) && op_eq_eq_eq(seg(A, C), seg(A, D))",
          "ADB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("H2"),
              @readable.Thm("SegmentOrderingUse", () => thm_store.get("SegmentOrderingUse")),
            ],
          ),
        ),
        @readable.have(
          "!(D == A) && !(D == B) && IN(D, Open((B, A))) && Collinear(A, D, B) && ray(B, D) == ray(B, A)",
          "ADB'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
            ],
          ),
        ),
        @readable.have(
          "IN(D, int_angle(A, C, B)) && !Collinear(A, C, B)",
          "DintACB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("ADB"),
              @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(D, A, C) && !Collinear(C, B, D) && !Collinear(C, D, A)",
          "DACncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("ADB'"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, D), seg(A, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ADB'"),
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("ADB"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(C, D, A), angle(A, C, D))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DACncol"),
              @readable.Prev,
              @readable.Thm("IsoscelesCongBaseAngles", () => thm_store.get("IsoscelesCongBaseAngles")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(C, D, A), angle(A, C, B))",
          "CDAlessACB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DACncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("H1"),
              @readable.Label("DintACB"),
              @readable.Prev,
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "suppl(angle(B, D, C), angle(C, D, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DACncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("ADB'"),
              @readable.Thm("SupplementaryAngles_DEF", () => thm_store.get("SupplementaryAngles_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(C, B, D), angle(C, D, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DACncol"),
              @readable.Prev,
              @readable.Thm("EuclidPropositionI_17", () => thm_store.get("EuclidPropositionI_17")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(C, B, D), angle(A, C, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("CDAlessACB"),
              @readable.Thm("AngleOrderTransitivity", () => thm_store.get("AngleOrderTransitivity")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("ADB'"),
            @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_19
fn step_372() -> Unit raise {
  thm_store.set("EuclidPropositionI_19", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(A, B, C) && op_lt_us_ang(angle(A, B, C), angle(B, C, A)) → op_lt_us_us(seg(A, C), seg(A, B))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C, H1 H2"),
        @readable.have(
          "!Collinear(B, A, C) && !Collinear(B, C, A) && !Collinear(A, C, B)",
          "BACncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(A == C)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.assuming(
          "!op_lt_us_us(seg(A, C), seg(A, B))",
          "Con",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, B), seg(A, C)) || op_lt_us_us(seg(A, B), seg(A, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Prev,
              @readable.Thm("SegmentTrichotomy", () => thm_store.get("SegmentTrichotomy")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "cong | less    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["op_eq_eq_eq(seg(A, B), seg(A, C))", "op_lt_us_us(seg(A, B), seg(A, C))"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "op_eq_eq_eq(angle(C, B, A), angle(B, C, A))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("BACncol"),
                      @readable.Prev,
                      @readable.Thm(
                        "IsoscelesCongBaseAngles",
                        () => thm_store.get("IsoscelesCongBaseAngles"),
                      ),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    @readable.Label("H2"),
                    @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "op_lt_us_ang(angle(A, C, B), angle(C, B, A))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("BACncol"),
                      @readable.Prev,
                      @readable.Thm(
                        "EuclidPropositionI_18",
                        () => thm_store.get("EuclidPropositionI_18"),
                      ),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Label("BACncol"),
                    @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                    @readable.Prev,
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    @readable.Label("H2"),
                    @readable.Thm("AngleTrichotomy", () => thm_store.get("AngleTrichotomy")),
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
/// EuclidPropositionI_20
fn step_375() -> Unit raise {
  thm_store.set("EuclidPropositionI_20", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, !Collinear(A, B, C) → IN(A, Open((B, D))) && op_eq_eq_eq(seg(A, D), seg(A, C)) → op_lt_us_us(seg(B, C), seg(B, D))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1, H2"),
        @readable.have(
          "!(B == D) && !(A == D) && IN(A, Open((D, B))) && Collinear(B, A, D) && ray(D, A) == ray(D, B)",
          "BAD'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(C, A, D)",
          "CADncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("BAD'"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(D, C, B) && !Collinear(B, D, C)",
          "DCBncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("BAD'"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(C, D, A))",
          "angCDA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CADncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(C, D, A), angle(D, C, A))",
          "CDAeqDCA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CADncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("H2"),
              @readable.Thm("IsoscelesCongBaseAngles", () => thm_store.get("IsoscelesCongBaseAngles")),
            ],
          ),
        ),
        @readable.have(
          "IN(A, int_angle(D, C, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DCBncol"),
              @readable.Label("BAD'"),
              @readable.Thm("ConverseCrossbar", () => thm_store.get("ConverseCrossbar")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(C, D, A), angle(D, C, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("angCDA"),
              @readable.Label("DCBncol"),
              @readable.Prev,
              @readable.Label("CDAeqDCA"),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(B, D, C), angle(D, C, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("BAD'"),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("DCBncol"),
            @readable.Prev,
            @readable.Thm("EuclidPropositionI_19", () => thm_store.get("EuclidPropositionI_19")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_21
fn step_377() -> Unit raise {
  thm_store.set("EuclidPropositionI_21", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, !Collinear(A, B, C) && IN(D, int_triangle(A, B, C)) → op_lt_us_ang(angle(A, B, C), angle(C, D, A))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1 H2"),
        @readable.have(
          "!(B == A) && !(B == C) && !(A == C)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(D, int_angle(B, A, C)) && IN(D, int_angle(C, B, A))",
          "DintTri",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("IN_InteriorTriangle", () => thm_store.get("IN_InteriorTriangle")),
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, IN(E, Open((B, C))) && IN(E, DIFF(ray(A, D), {A}))",
          "BEC",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM"))],
          ),
        ),
        @readable.have(
          "!(B == E) && !(E == C) && Collinear(B, E, C) && Collinear(A, D, E)",
          "BEC'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "ray(B, E) == ray(B, C) && IN(E, DIFF(ray(B, C), {B}))",
          "rBErBC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BEC"),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
            ],
          ),
        ),
        @readable.have(
          "IN(D, int_angle(A, B, E))",
          "DintABE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintTri"),
              @readable.Prev,
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
              @readable.Thm("InteriorWellDefined", () => thm_store.get("InteriorWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "IN(D, Open((A, E)))",
          "ADE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BEC'"),
              @readable.Prev,
              @readable.Thm(
                "AlternateConverseCrossbar",
                () => thm_store.get("AlternateConverseCrossbar"),
              ),
            ],
          ),
        ),
        @readable.have(
          "ray(E, D) == ray(E, A)",
          "rEDrEA",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, B, E) && !Collinear(B, E, A) && !Collinear(C, B, D) && !(A == D)",
          "ABEncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("DintABE"),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("DintTri"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(E, D, C) && !Collinear(C, E, D)",
          "EDCncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("BEC'"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(A, B, E), angle(A, E, C)) && angle(C, E, D) == angle(D, E, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABEncol"),
              @readable.Label("BEC"),
              @readable.Thm("ExteriorAngle", () => thm_store.get("ExteriorAngle")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(A, B, C), angle(C, E, D))",
          "ABClessAEC",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("rBErBC"),
              @readable.Label("rEDrEA"),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(C, E, D), angle(C, D, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EDCncol"),
              @readable.Label("ADE"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("ExteriorAngle", () => thm_store.get("ExteriorAngle")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("ABClessAEC"),
            @readable.Prev,
            @readable.Thm("AngleOrderTransitivity", () => thm_store.get("AngleOrderTransitivity")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// AngleTrichotomy3
fn step_379() -> Unit raise {
  thm_store.set("AngleTrichotomy3", @readable.prove(
    "∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, ∀ gamma : (Point) -> Bool, op_lt_us_ang(alpha, beta) && Angle(gamma) && op_eq_eq_eq(gamma, alpha) → op_lt_us_ang(gamma, beta)",
    @readable.steps(
      [
        @readable.intro_tac("forall alpha beta gamma, H1"),
        @readable.consider(
          "A O B G",
          "∃ A : Point, ∃ O : Point, ∃ B : Point, ∃ G : Point, Angle(alpha) && !Collinear(A, O, B) && beta == angle(A, O, B) && IN(G, int_angle(A, O, B)) && op_eq_eq_eq(alpha, angle(A, O, G))",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, O, G)",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp"))],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(gamma, angle(A, O, G))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H1'"),
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("H1'"),
            @readable.Prev,
            @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorCircleConvexHelp
fn step_380() -> Unit raise {
  thm_store.set("InteriorCircleConvexHelp", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(A, O, C) → IN(B, Open((A, C))) → op_lt_us_us(seg(O, A), seg(O, C)) || op_eq_eq_eq(seg(O, A), seg(O, C)) → op_lt_us_us(seg(O, B), seg(O, C))",
    @readable.steps(
      [
        @readable.intro_tac("forall O A B C, H1, H2, H3"),
        @readable.have(
          "!Collinear(O, C, A) && !Collinear(C, O, A) && !(O == A) && !(O == C)",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "ray(A, B) == ray(A, C) && ray(C, B) == ray(C, A)",
          "equal_rays",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(O, C, A), angle(C, A, O)) || op_eq_eq_eq(angle(O, C, A), angle(C, A, O))",
          "",
          @readable.steps(
            [
              @readable.assuming(
                "op_eq_eq_eq(seg(O, A), seg(O, C))",
                "seg_eq",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H3"),
                    @readable.Label("H1'"),
                    @readable.Thm(
                      "EuclidPropositionI_18",
                      () => thm_store.get("EuclidPropositionI_18"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(seg(O, C), seg(O, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1'"),
                    @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                    @readable.Prev,
                    @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("H1'"),
                  @readable.Prev,
                  @readable.Thm(
                    "IsoscelesCongBaseAngles",
                    () => thm_store.get("IsoscelesCongBaseAngles"),
                  ),
                  @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(O, C, B), angle(B, A, O)) || op_eq_eq_eq(angle(O, C, B), angle(B, A, O))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("equal_rays"),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(B, C, O), angle(O, A, B)) || op_eq_eq_eq(angle(B, C, O), angle(O, A, B))",
          "BCOlessOAB",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry"))],
          ),
        ),
        @readable.have(
          "!Collinear(O, A, B) && !Collinear(B, C, O) && !Collinear(O, C, B)",
          "OABncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Label("H2"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(O, A, B), angle(O, B, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("ExteriorAngle", () => thm_store.get("ExteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(B, C, O), angle(O, B, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BCOlessOAB"),
              @readable.Prev,
              @readable.Thm("AngleOrderTransitivity", () => thm_store.get("AngleOrderTransitivity")),
              @readable.Label("OABncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Prev,
              @readable.Thm("AngleTrichotomy3", () => thm_store.get("AngleTrichotomy3")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("OABncol"),
            @readable.Prev,
            @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            @readable.Thm("EuclidPropositionI_19", () => thm_store.get("EuclidPropositionI_19")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// InteriorCircleConvex
fn step_382() -> Unit raise {
  thm_store.set("InteriorCircleConvex", @readable.prove(
    "∀ O : Point, ∀ R : Point, ∀ A : Point, ∀ B : Point, ∀ C : Point, !(O == R) → IN(B, Open((A, C))) → IN(A, int_circle(O, R)) && IN(C, int_circle(O, R)) → IN(B, int_circle(O, R))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall O R A B C, H1, H2, H3"),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C) && IN(B, Open((C, A)))",
          "H2'",
          @readable.by(
            @readable.fol,
            [@readable.Label("H2"), @readable.Thm("B1'", () => thm_store.get("B1'"))],
          ),
        ),
        @readable.have(
          "(A == O || op_lt_us_us(seg(O, A), seg(O, R))) && (C == O || op_lt_us_us(seg(O, C), seg(O, R)))",
          "ACintOR",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Label("H1"),
              @readable.Thm("IN_InteriorCircle", () => thm_store.get("IN_InteriorCircle")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "OAC | OnotAC    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["(O == A || O == C)", "!(O == A) && !(O == C)"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "IN(B, Open((O, C))) || IN(B, Open((O, A)))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("H2"),
                      @readable.Thm("B1'", () => thm_store.get("B1'")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_us(seg(O, B), seg(O, A)) && !(O == A) || op_lt_us_us(seg(O, B), seg(O, C)) && !(O == C)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("B1'", () => thm_store.get("B1'")),
                      @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                      @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
                      @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_us(seg(O, B), seg(O, R))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("ACintOR"),
                      @readable.Thm(
                        "SegmentOrderTransitivity",
                        () => thm_store.get("SegmentOrderTransitivity"),
                      ),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H1"),
                    @readable.Thm("IN_InteriorCircle", () => thm_store.get("IN_InteriorCircle")),
                  ],
                ),
              ],
            ),
            @readable.case_split(
              "AOCncol | AOCcol    ",
              @readable.by(@readable.fol, [@readable.Prev]),
              @list.List(["!Collinear(A, O, C)", "Collinear(A, O, C)"]),
              @list.List(
                [
                  @readable.steps(
                    [
                      @readable.have(
                        "op_lt_us_us(seg(O, A), seg(O, C)) || op_eq_eq_eq(seg(O, A), seg(O, C)) || op_lt_us_us(seg(O, C), seg(O, A))",
                        "",
                        @readable.by(
                          @readable.fol,
                          [
                            @readable.Label("OnotAC"),
                            @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                            @readable.Thm(
                              "SegmentTrichotomy",
                              () => thm_store.get("SegmentTrichotomy"),
                            ),
                          ],
                        ),
                      ),
                      @readable.have(
                        "op_lt_us_us(seg(O, B), seg(O, C)) || op_lt_us_us(seg(O, B), seg(O, A))",
                        "",
                        @readable.by(
                          @readable.fol,
                          [
                            @readable.Label("AOCncol"),
                            @readable.Label("H2"),
                            @readable.Prev,
                            @readable.Thm(
                              "InteriorCircleConvexHelp",
                              () => thm_store.get("InteriorCircleConvexHelp"),
                            ),
                            @readable.Thm(
                              "CollinearSymmetry",
                              () => thm_store.get("CollinearSymmetry"),
                            ),
                            @readable.Thm("B1'", () => thm_store.get("B1'")),
                          ],
                        ),
                      ),
                      @readable.by(
                        @readable.fol,
                        [
                          @readable.Label("OnotAC"),
                          @readable.Label("ACintOR"),
                          @readable.Prev,
                          @readable.Thm(
                            "SegmentOrderTransitivity",
                            () => thm_store.get("SegmentOrderTransitivity"),
                          ),
                          @readable.Label("H1"),
                          @readable.Thm("IN_InteriorCircle", () => thm_store.get("IN_InteriorCircle")),
                        ],
                      ),
                    ],
                  ),
                  @readable.steps(
                    [
                      @readable.consider(
                        "l",
                        "∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(C, l)",
                        "l_line",
                        @readable.by(
                          @readable.fol,
                          [@readable.Label("H2'"), @readable.Thm("I1", () => thm_store.get("I1"))],
                        ),
                      ),
                      @readable.have(
                        "Collinear(B, A, O) && Collinear(B, C, O)",
                        "OABCcol",
                        @readable.by(
                          @readable.fol,
                          [
                            @readable.Prev,
                            @readable.Label("H2"),
                            @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
                            @readable.Label("H2'"),
                            @readable.Label("AOCcol"),
                            @readable.Thm("CollinearLinear", () => thm_store.get("CollinearLinear")),
                            @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
                          ],
                        ),
                      ),
                      @readable.have(
                        "NOTIN(B, Open((O, A))) && NOTIN(B, Open((O, C))) → B == O",
                        "",
                        @readable.steps(
                          [
                            @readable.intro_tac("Assumption"),
                            @readable.have(
                              "IN(O, INTER(ray(B, A), ray(B, C)))",
                              "",
                              @readable.by(
                                @readable.fol,
                                [
                                  @readable.Label("H2'"),
                                  @readable.Label("OABCcol"),
                                  @readable.Prev,
                                  @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                                  @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
                                ],
                              ),
                            ),
                            @readable.by(
                              @readable.fol,
                              [
                                @readable.Prev,
                                @readable.Label("H2"),
                                @readable.Thm(
                                  "OppositeRaysIntersect1point",
                                  () => thm_store.get("OppositeRaysIntersect1point"),
                                ),
                                @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                              ],
                            ),
                          ],
                        ),
                      ),
                      @readable.have(
                        "IN(B, Open((O, A))) || IN(B, Open((O, C))) || B == O",
                        "",
                        @readable.by(
                          @readable.fol,
                          [@readable.Prev, @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))],
                        ),
                      ),
                      @readable.have(
                        "op_lt_us_us(seg(O, B), seg(O, A)) || op_lt_us_us(seg(O, B), seg(O, C)) || B == O",
                        "",
                        @readable.by(
                          @readable.fol,
                          [
                            @readable.Prev,
                            @readable.Thm("B1'", () => thm_store.get("B1'")),
                            @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                            @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
                            @readable.Thm(
                              "SegmentOrdering_DEF",
                              () => thm_store.get("SegmentOrdering_DEF"),
                            ),
                          ],
                        ),
                      ),
                      @readable.have(
                        "op_lt_us_us(seg(O, B), seg(O, R)) || B == O",
                        "",
                        @readable.by(
                          @readable.fol,
                          [
                            @readable.Prev,
                            @readable.Label("ACintOR"),
                            @readable.Label("OnotAC"),
                            @readable.Thm(
                              "SegmentOrderTransitivity",
                              () => thm_store.get("SegmentOrderTransitivity"),
                            ),
                          ],
                        ),
                      ),
                      @readable.by(
                        @readable.fol,
                        [
                          @readable.Prev,
                          @readable.Label("H1"),
                          @readable.Thm("IN_InteriorCircle", () => thm_store.get("IN_InteriorCircle")),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// SegmentTrichotomy3
fn step_386() -> Unit raise {
  thm_store.set("SegmentTrichotomy3", @readable.prove(
    "∀ s : (Point) -> Bool, ∀ t : (Point) -> Bool, ∀ u : (Point) -> Bool, op_lt_us_us(s, t) && Segment(u) && op_eq_eq_eq(u, s) → op_lt_us_us(u, t)",
    @readable.steps(
      [
        @readable.intro_tac("forall s t u, H1"),
        @readable.consider(
          "C D X",
          "∃ C : Point, ∃ D : Point, ∃ X : Point, Segment(s) && t == seg(C, D) && IN(X, Open((C, D))) && op_eq_eq_eq(s, seg(C, X)) && !(C == X)",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(u, seg(C, X))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Transitive", () => thm_store.get("C2Transitive")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("H1'"),
            @readable.Prev,
            @readable.Thm("SegmentOrdering_DEF", () => thm_store.get("SegmentOrdering_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_24Help
fn step_387() -> Unit raise {
  thm_store.set("EuclidPropositionI_24Help", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ C : Point, ∀ O' : Point, ∀ D : Point, ∀ M : Point, !Collinear(A, O, C) && !Collinear(D, O', M) → op_eq_eq_eq(seg(O', D), seg(O, A)) && op_eq_eq_eq(seg(O', M), seg(O, C)) → op_lt_us_ang(angle(D, O', M), angle(A, O, C)) → op_lt_us_us(seg(O, A), seg(O, C)) || op_eq_eq_eq(seg(O, A), seg(O, C)) → op_lt_us_us(seg(D, M), seg(A, C))",
    @readable.steps(
      [
        @readable.intro_tac("forall O A C O' D M, H1, H2, H3, H4"),
        @readable.consider(
          "K",
          "∃ K : Point, IN(K, int_angle(A, O, C)) && op_eq_eq_eq(angle(D, O', M), angle(A, O, K))",
          "KintAOC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("H3"),
              @readable.Thm("AngleOrderingUse", () => thm_store.get("AngleOrderingUse")),
            ],
          ),
        ),
        @readable.have(
          "!(O == C) && !(D == M) && !(O' == M) && !(O == K)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Prev,
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
            ],
          ),
        ),
        @readable.consider(
          "B",
          "∃ B : Point, IN(B, DIFF(ray(O, K), {O})) && op_eq_eq_eq(seg(O, B), seg(O, C))",
          "BrOK",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Prev,
              @readable.Thm("C1", () => thm_store.get("C1")),
            ],
          ),
        ),
        @readable.have(
          "ray(O, B) == ray(O, K)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(D, O', M), angle(A, O, B))",
          "DO'MeqAOB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("KintAOC"),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "IN(B, int_angle(A, O, C))",
          "BintAOC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("KintAOC"),
              @readable.Label("BrOK"),
              @readable.Thm("WholeRayInterior", () => thm_store.get("WholeRayInterior")),
            ],
          ),
        ),
        @readable.have(
          "!(B == O) && !Collinear(A, O, B)",
          "AOBncol",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp"))],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(O, C), seg(O, B))",
          "OCeqOB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("BrOK"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(O', M), seg(O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("AOBncol"),
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Thm("C2Transitive", () => thm_store.get("C2Transitive")),
            ],
          ),
        ),
        @readable.have(
          "cong((D, O', M), (A, O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("AOBncol"),
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Label("DO'MeqAOB"),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(D, M), seg(A, B))",
          "DMeqAB",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, Open((A, C))) && IN(G, DIFF(ray(O, B), {O})) && !(G == O)",
          "AGC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BintAOC"),
              @readable.Thm("Crossbar_THM", () => thm_store.get("Crossbar_THM")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "Segment(seg(O, G)) && !(O == B)",
          "notOB",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("BrOK"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_us(seg(O, G), seg(O, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("AGC"),
              @readable.Label("H4"),
              @readable.Thm(
                "InteriorCircleConvexHelp",
                () => thm_store.get("InteriorCircleConvexHelp"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_us(seg(O, G), seg(O, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("OCeqOB"),
              @readable.Label("BrOK"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("SegmentTrichotomy2", () => thm_store.get("SegmentTrichotomy2")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.consider(
          "G'",
          "∃ G' : Point, IN(G', Open((O, B))) && op_eq_eq_eq(seg(O, G), seg(O, G'))",
          "OG'B",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notOB"),
              @readable.Prev,
              @readable.Thm("SegmentOrderingUse", () => thm_store.get("SegmentOrderingUse")),
            ],
          ),
        ),
        @readable.have(
          "!(G' == O) && op_eq_eq_eq(seg(O, G'), seg(O, G')) && Segment(seg(O, G'))",
          "notG'O",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            ],
          ),
        ),
        @readable.have(
          "IN(G', DIFF(ray(O, B), {O}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OG'B"),
              @readable.Thm("IntervalRayEZ", () => thm_store.get("IntervalRayEZ")),
            ],
          ),
        ),
        @readable.have(
          "G' == G && IN(G, Open((B, O)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notG'O"),
              @readable.Label("notOB"),
              @readable.Prev,
              @readable.Label("AGC"),
              @readable.Label("OG'B"),
              @readable.Thm("C1", () => thm_store.get("C1")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "ConvexQuadrilateral(B, A, O, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Prev,
              @readable.Label("AGC"),
              @readable.Thm(
                "DiagonalsIntersectImpliesConvexQuad",
                () => thm_store.get("DiagonalsIntersectImpliesConvexQuad"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(A, int_angle(O, C, B)) && IN(O, int_angle(C, B, A)) && Quadrilateral(B, A, O, C)",
          "OintCBA",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("ConvexQuad_DEF", () => thm_store.get("ConvexQuad_DEF"))],
          ),
        ),
        @readable.have(
          "IN(A, int_angle(B, C, O))",
          "AintBCO",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "Tetralateral(B, A, O, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OintCBA"),
              @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(C, B, A) && !Collinear(B, C, O) && !Collinear(C, O, B) && !Collinear(C, B, O)",
          "BCOncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, C, O), angle(C, B, O))",
          "BCOeqCBO",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("OCeqOB"),
              @readable.Thm("IsoscelesCongBaseAngles", () => thm_store.get("IsoscelesCongBaseAngles")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, C, A) && !Collinear(A, C, B)",
          "ACBncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AintBCO"),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, C, A), angle(B, C, A)) && Angle(angle(B, C, A)) && op_eq_eq_eq(angle(C, B, O), angle(C, B, O))",
          "CBOref",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("BCOncol"),
              @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(B, C, A), angle(B, C, O))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("BCOncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("AintBCO"),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(B, C, A), angle(C, B, O))",
          "BCAlessCBO",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("BCOncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("BCOeqCBO"),
              @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(C, B, O), angle(C, B, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BCOncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("OintCBA"),
              @readable.Label("CBOref"),
              @readable.Thm("AngleOrdering_DEF", () => thm_store.get("AngleOrdering_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(A, C, B), angle(C, B, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("BCAlessCBO"),
              @readable.Prev,
              @readable.Thm("AngleOrderTransitivity", () => thm_store.get("AngleOrderTransitivity")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_us(seg(A, B), seg(A, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ACBncol"),
              @readable.Prev,
              @readable.Thm("EuclidPropositionI_19", () => thm_store.get("EuclidPropositionI_19")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("Distinct"),
            @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
            @readable.Label("DMeqAB"),
            @readable.Thm("SegmentTrichotomy3", () => thm_store.get("SegmentTrichotomy3")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_24
fn step_389() -> Unit raise {
  thm_store.set("EuclidPropositionI_24", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ C : Point, ∀ O' : Point, ∀ D : Point, ∀ M : Point, !Collinear(A, O, C) && !Collinear(D, O', M) → op_eq_eq_eq(seg(O', D), seg(O, A)) && op_eq_eq_eq(seg(O', M), seg(O, C)) → op_lt_us_ang(angle(D, O', M), angle(A, O, C)) → op_lt_us_us(seg(D, M), seg(A, C))",
    @readable.steps(
      [
        @readable.intro_tac("forall O A C O' D M, H1, H2, H3"),
        @readable.have(
          "!(O == A) && !(O == C) && !Collinear(C, O, A) && !Collinear(M, O', D)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(O, A), seg(O, C)) || op_lt_us_us(seg(O, A), seg(O, C)) || op_lt_us_us(seg(O, C), seg(O, A))",
          "3pos",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("SegmentTrichotomy", () => thm_store.get("SegmentTrichotomy")),
            ],
          ),
        ),
        @readable.assuming(
          "op_lt_us_us(seg(O, C), seg(O, A))",
          "H4",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("3pos"),
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Label("H3"),
              @readable.Thm(
                "EuclidPropositionI_24Help",
                () => thm_store.get("EuclidPropositionI_24Help"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(M, O', D), angle(C, O, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H3"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("Distinct"),
            @readable.Label("H3"),
            @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            @readable.Label("H2"),
            @readable.Label("H4"),
            @readable.Thm(
              "EuclidPropositionI_24Help",
              () => thm_store.get("EuclidPropositionI_24Help"),
            ),
            @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_25
fn step_391() -> Unit raise {
  thm_store.set("EuclidPropositionI_25", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ C : Point, ∀ O' : Point, ∀ D : Point, ∀ M : Point, !Collinear(A, O, C) && !Collinear(D, O', M) → op_eq_eq_eq(seg(O', D), seg(O, A)) && op_eq_eq_eq(seg(O', M), seg(O, C)) → op_lt_us_us(seg(D, M), seg(A, C)) → op_lt_us_ang(angle(D, O', M), angle(A, O, C))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall O A C O' D M, H1, H2, H3"),
        @readable.have(
          "!(O == A) && !(O == C) && !(A == C) && !(D == M) && !(O' == D) && !(O' == M)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.assuming(
          "!op_lt_us_ang(angle(D, O', M), angle(A, O, C))",
          "Contradiction",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(D, O', M), angle(A, O, C)) || op_lt_us_ang(angle(A, O, C), angle(D, O', M))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Prev,
              @readable.Thm("AngleTrichotomy", () => thm_store.get("AngleTrichotomy")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "Cong | Con    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["op_eq_eq_eq(angle(D, O', M), angle(A, O, C))", "op_lt_us_ang(angle(A, O, C), angle(D, O', M))"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "cong((D, O', M), (A, O, C))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H1"),
                      @readable.Label("H2"),
                      @readable.Prev,
                      @readable.Thm("SAS", () => thm_store.get("SAS")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_eq_eq_eq(seg(D, M), seg(A, C))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                    @readable.Prev,
                    @readable.Label("H3"),
                    @readable.Thm("SegmentTrichotomy", () => thm_store.get("SegmentTrichotomy")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "op_eq_eq_eq(seg(O, A), seg(O', D)) && op_eq_eq_eq(seg(O, C), seg(O', M))",
                  "H2'",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                      @readable.Label("H2"),
                      @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_us(seg(A, C), seg(D, M))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H1"),
                      @readable.Prev,
                      @readable.Label("Con"),
                      @readable.Thm(
                        "EuclidPropositionI_24",
                        () => thm_store.get("EuclidPropositionI_24"),
                      ),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                    @readable.Prev,
                    @readable.Label("H3"),
                    @readable.Thm("SegmentTrichotomy", () => thm_store.get("SegmentTrichotomy")),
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
/// AAS
fn step_393() -> Unit raise {
  thm_store.set("AAS", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ A' : Point, ∀ B' : Point, ∀ C' : Point, !Collinear(A, B, C) && !Collinear(A', B', C') → op_eq_eq_eq(angle(A, B, C), angle(A', B', C')) && op_eq_eq_eq(angle(B, C, A), angle(B', C', A')) → op_eq_eq_eq(seg(A, B), seg(A', B')) → cong((A, B, C), (A', B', C'))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C A' B' C', H1, H2, H3"),
        @readable.have(
          "!(A == B) && !(B == C) && !(B' == C')",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, DIFF(ray(B, C), {B})) && op_eq_eq_eq(seg(B, G), seg(B', C'))",
          "Gexists",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C1", () => thm_store.get("C1")),
            ],
          ),
        ),
        @readable.have(
          "!(G == B) && NOTIN(B, Open((G, C))) && Collinear(G, B, C)",
          "notGBC",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, B, G) && !Collinear(B, G, A)",
          "ABGncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("notGBC"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "ray(B, G) == ray(B, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("Gexists"),
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "angle(A, B, G) == angle(A, B, C)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.have(
          "cong((A, B, G), (A', B', C'))",
          "ABGcongA'B'C'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("ABGncol"),
              @readable.Label("H3"),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Label("Gexists"),
              @readable.Thm("SAS", () => thm_store.get("SAS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, G, A), angle(B', C', A'))",
          "BGAeqB'C'A'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, C, A) && !Collinear(B', C', A')",
          "BCAncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B', C', A'), angle(B, C, A)) && op_eq_eq_eq(angle(B, C, A), angle(B, C, A))",
          "BCArefl",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("H2"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
              @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, G, A), angle(B, C, A))",
          "BGAeqBCA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABGncol"),
              @readable.Label("BCAncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("BGAeqB'C'A'"),
              @readable.Prev,
              @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
            ],
          ),
        ),
        @readable.assuming(
          "!(G == C)",
          "notGC",
          @readable.by(
            @readable.fol,
            [@readable.Label("BGAeqBCA"), @readable.Label("ABGcongA'B'C'")],
          ),
        ),
        @readable.have(
          "!Collinear(A, C, G) && !Collinear(A, G, C)",
          "ACGncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("notGBC"),
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(C, Open((B, G))) || IN(G, Open((C, B)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("notGBC"),
              @readable.Label("notGC"),
              @readable.Label("Distinct"),
              @readable.Thm("B3'", () => thm_store.get("B3'")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "BCG |  CGB",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["IN(C, Open((B, G)))", "IN(G, Open((C, B)))"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "IN(C, Open((G, B))) && ray(G, C) == ray(G, B)",
                  "rGCrBG",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("B1'", () => thm_store.get("B1'")),
                      @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(A, G, C), angle(A, C, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("ACGncol"),
                      @readable.Prev,
                      @readable.Thm("ExteriorAngle", () => thm_store.get("ExteriorAngle")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(B, G, A), angle(B, C, A))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("rGCrBG"),
                      @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("ABGncol"),
                    @readable.Label("BCAncol"),
                    @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                    @readable.Prev,
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    @readable.Label("BGAeqBCA"),
                    @readable.Thm("AngleTrichotomy", () => thm_store.get("AngleTrichotomy")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "ray(C, G) == ray(C, B) && op_lt_us_ang(angle(A, C, G), angle(A, G, B))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay")),
                      @readable.Label("ACGncol"),
                      @readable.Thm("ExteriorAngle", () => thm_store.get("ExteriorAngle")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(A, C, B), angle(B, G, A))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    ],
                  ),
                ),
                @readable.have(
                  "op_lt_us_ang(angle(B, C, A), angle(B, C, A))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("BCAncol"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Label("BGAeqBCA"),
                      @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("BCArefl"),
                    @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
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
/// ParallelSymmetry
fn step_394() -> Unit raise {
  thm_store.set("ParallelSymmetry", @readable.prove(
    "∀ l : (Point) -> Bool, ∀ k : (Point) -> Bool, parallel(l, k) → parallel(k, l)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("PARALLEL", () => thm_store.get("PARALLEL")),
        @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
      ],
    ),
  ))
}

///|
/// AlternateInteriorAngles
fn step_396() -> Unit raise {
  thm_store.set("AlternateInteriorAngles", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ E : Point, ∀ l : (Point) -> Bool, ∀ m : (Point) -> Bool, ∀ t : (Point) -> Bool, Line(l) && IN(A, l) && IN(E, l) → Line(m) && IN(B, m) && IN(C, m) → Line(t) && IN(A, t) && IN(B, t) → !(A == E) && !(B == C) && !(A == B) && NOTIN(E, t) && NOTIN(C, t) → !same_side((C, E), t) → op_eq_eq_eq(angle(E, A, B), angle(C, B, A)) → parallel(l, m)",
    @readable.steps(
      [
        @readable.intro_tac(
          "forall A B C E l m t, l_line, m_line, t_line, Distinct, Cnsim_tE, AltIntAngCong",
        ),
        @readable.have(
          "!Collinear(E, A, B) && !Collinear(C, B, A)",
          "EABncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("t_line"),
              @readable.Label("Distinct"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(B, l) && NOTIN(A, m)",
          "notAmBl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Prev,
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.assuming("!parallel(l, m)", "Con", @readable.by(@readable.fol, [])),
        @readable.have(
          "!(INTER(l, m) == {})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Thm("PARALLEL", () => thm_store.get("PARALLEL")),
            ],
          ),
        ),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, l) && IN(G, m)",
          "Glm",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            ],
          ),
        ),
        @readable.have(
          "!(G == A) && !(G == B) && Collinear(B, G, C) && Collinear(B, C, G) && Collinear(A, E, G) && Collinear(A, G, E)",
          "GnotAB",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("notAmBl"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Label("m_line"),
              @readable.Label("l_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, G, B) && !Collinear(B, G, A) && NOTIN(G, t)",
          "AGBncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EABncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Prev,
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
              @readable.Label("t_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((E, C), t)",
          "Ensim_tC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("t_line"),
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Label("Cnsim_tE"),
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.have(
          "IN(E, DIFF(l, {A})) && IN(G, DIFF(l, {A}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("Glm"),
              @readable.Label("Distinct"),
              @readable.Label("GnotAB"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((G, E), t)",
          "",
          @readable.steps(
            [
              @readable.assuming(
                "same_side((G, E), t)",
                "Gsim_tE",
                @readable.by(@readable.fol, []),
              ),
              @readable.have(
                "NOTIN(A, Open((G, E)))",
                "notGAE",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("t_line"),
                    @readable.Prev,
                    @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "IN(G, DIFF(ray(A, E), {A}))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Label("GnotAB"),
                    @readable.Label("notGAE"),
                    @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                    @readable.Label("GnotAB"),
                    @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                  ],
                ),
              ),
              @readable.have(
                "ray(A, G) == ray(A, E)",
                "rAGrAE",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("Distinct"),
                    @readable.Prev,
                    @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
                  ],
                ),
              ),
              @readable.have(
                "!same_side((C, G), t)",
                "Cnsim_tG",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("t_line"),
                    @readable.Label("AGBncol"),
                    @readable.Label("Distinct"),
                    @readable.Label("Gsim_tE"),
                    @readable.Label("Cnsim_tE"),
                    @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                  ],
                ),
              ),
              @readable.have(
                "NOTIN(C, ray(B, G))",
                "notCrBG",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                    @readable.Label("Distinct"),
                    @readable.Label("t_line"),
                    @readable.Label("AGBncol"),
                    @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
                    @readable.Label("Cnsim_tG"),
                    @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "IN(B, Open((C, G)))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("GnotAB"),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                    @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                  ],
                ),
              ),
              @readable.have(
                "op_lt_us_ang(angle(G, A, B), angle(C, B, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("AGBncol"),
                    @readable.Label("notCrBG"),
                    @readable.Prev,
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm(
                      "EuclidPropositionI_16",
                      () => thm_store.get("EuclidPropositionI_16"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_lt_us_ang(angle(E, A, B), angle(C, B, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("rAGrAE"),
                    @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("EABncol"),
                  @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                  @readable.Label("AltIntAngCong"),
                  @readable.Prev,
                  @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "same_side((G, C), t)",
          "Gsim_tC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("t_line"),
              @readable.Label("AGBncol"),
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Label("Cnsim_tE"),
              @readable.Thm("AtMost2Sides", () => thm_store.get("AtMost2Sides")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(B, Open((G, C)))",
          "notGBC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("t_line"),
              @readable.Prev,
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "IN(G, DIFF(ray(B, C), {B}))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("GnotAB"),
              @readable.Label("notGBC"),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Label("GnotAB"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.have(
          "ray(B, G) == ray(B, C)",
          "rBGrBC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(C, B, A), angle(E, A, B))",
          "flipAltIntAngCong",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EABncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("AltIntAngCong"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((E, G), t)",
          "Ensim_tG",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("t_line"),
              @readable.Label("AGBncol"),
              @readable.Label("Distinct"),
              @readable.Label("Gsim_tC"),
              @readable.Label("Ensim_tC"),
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(E, ray(A, G))",
          "notErAG",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Label("Distinct"),
              @readable.Label("t_line"),
              @readable.Label("AGBncol"),
              @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
              @readable.Label("Ensim_tG"),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "IN(A, Open((E, G)))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("GnotAB"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(G, B, A), angle(E, A, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("AGBncol"),
              @readable.Label("notErAG"),
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("EuclidPropositionI_16", () => thm_store.get("EuclidPropositionI_16")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(C, B, A), angle(E, A, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("rBGrBC"),
              @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("EABncol"),
            @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            @readable.Label("flipAltIntAngCong"),
            @readable.Prev,
            @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_28
fn step_397() -> Unit raise {
  thm_store.set("EuclidPropositionI_28", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ E : Point, ∀ F : Point, ∀ G : Point, ∀ H : Point, ∀ l : (Point) -> Bool, ∀ m : (Point) -> Bool, ∀ t : (Point) -> Bool, Line(l) && IN(A, l) && IN(B, l) && IN(G, l) → Line(m) && IN(C, m) && IN(D, m) && IN(H, m) → Line(t) && IN(G, t) && IN(H, t) → NOTIN(G, m) && NOTIN(H, l) → IN(G, Open((A, B))) && IN(H, Open((C, D))) → IN(G, Open((E, H))) && IN(H, Open((F, G))) → !same_side((D, A), t) → op_eq_eq_eq(angle(E, G, B), angle(G, H, D)) || suppl(angle(B, G, H), angle(G, H, D)) → parallel(l, m)",
    @readable.steps(
      [
        @readable.intro_tac(
          "forall A B C D E F G H l m t, l_line, m_line, t_line, notGmHl, H1, H2, H3, H4",
        ),
        @readable.have(
          "!(A == G) && !(G == B) && !(H == D) && !(E == G) && !(G == H) && Collinear(A, G, B) && Collinear(E, G, H)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(H, G, A) && !Collinear(G, H, D) && NOTIN(A, t) && NOTIN(D, t)",
          "HGAncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Label("notGmHl"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("t_line"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, G, H) && !Collinear(A, G, E) && !Collinear(E, G, B)",
          "BGHncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(A, G, H), angle(D, H, G))",
          "",
          @readable.case_split(
            "EGBeqGHD | BGHeqGHD    ",
            @readable.by(@readable.fol, [@readable.Label("H4")]),
            @list.List(["op_eq_eq_eq(angle(E, G, B), angle(G, H, D))", "suppl(angle(B, G, H), angle(G, H, D))"]),
            @list.List(
              [
                @readable.steps(
                  [
                    @readable.have(
                      "op_eq_eq_eq(angle(E, G, B), angle(H, G, A)) && Angle(angle(E, G, B)) && Angle(angle(H, G, A)) && Angle(angle(G, H, D))",
                      "boo",
                      @readable.by(
                        @readable.fol,
                        [
                          @readable.Label("BGHncol"),
                          @readable.Label("H1"),
                          @readable.Label("H2"),
                          @readable.Thm(
                            "VerticalAnglesCong",
                            () => thm_store.get("VerticalAnglesCong"),
                          ),
                          @readable.Label("HGAncol"),
                          @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                        ],
                      ),
                    ),
                    @readable.have(
                      "op_eq_eq_eq(angle(H, G, A), angle(E, G, B))",
                      "",
                      @readable.by(
                        @readable.fol,
                        [
                          @readable.Prev,
                          @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
                        ],
                      ),
                    ),
                    @readable.have(
                      "op_eq_eq_eq(angle(H, G, A), angle(G, H, D))",
                      "",
                      @readable.by(
                        @readable.fol,
                        [
                          @readable.Label("boo"),
                          @readable.Prev,
                          @readable.Label("EGBeqGHD"),
                          @readable.Thm("C5Transitive", () => thm_store.get("C5Transitive")),
                        ],
                      ),
                    ),
                    @readable.by(
                      @readable.fol,
                      [
                        @readable.Prev,
                        @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                      ],
                    ),
                  ],
                ),
                @readable.steps(
                  [
                    @readable.have(
                      "suppl(angle(B, G, H), angle(H, G, A))",
                      "",
                      @readable.by(
                        @readable.fol,
                        [
                          @readable.Label("BGHncol"),
                          @readable.Label("H1"),
                          @readable.Thm("B1'", () => thm_store.get("B1'")),
                          @readable.Thm(
                            "SupplementaryAngles_DEF",
                            () => thm_store.get("SupplementaryAngles_DEF"),
                          ),
                        ],
                      ),
                    ),
                    @readable.by(
                      @readable.fol,
                      [
                        @readable.Prev,
                        @readable.Label("BGHeqGHD"),
                        @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                        @readable.Thm("SupplementUnique", () => thm_store.get("SupplementUnique")),
                        @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("l_line"),
            @readable.Label("m_line"),
            @readable.Label("t_line"),
            @readable.Label("Distinct"),
            @readable.Label("HGAncol"),
            @readable.Label("H3"),
            @readable.Prev,
            @readable.Thm("AlternateInteriorAngles", () => thm_store.get("AlternateInteriorAngles")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OppositeSidesCongImpliesParallelogram
fn step_399() -> Unit raise {
  thm_store.set("OppositeSidesCongImpliesParallelogram", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, Quadrilateral(A, B, C, D) → op_eq_eq_eq(seg(A, B), seg(C, D)) && op_eq_eq_eq(seg(B, C), seg(D, A)) → Parallelogram(A, B, C, D)",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C D, H1, H2"),
        @readable.have(
          "!(A == B) && !(A == C) && !(A == D) && !(B == C) && !(B == D) && !(C == D) && !Collinear(A, B, C) && !Collinear(B, C, D) && !Collinear(C, D, A) && !Collinear(D, A, B)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.consider(
          "a c",
          "∃ a : (Point) -> Bool, ∃ c : (Point) -> Bool, Line(a) && IN(A, a) && IN(B, a) && Line(c) && IN(C, c) && IN(D, c)",
          "ac_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "b d",
          "∃ b : (Point) -> Bool, ∃ d : (Point) -> Bool, Line(b) && IN(B, b) && IN(C, b) && Line(d) && IN(D, d) && IN(A, d)",
          "bd_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(C, l)",
          "l_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "m",
          "∃ m : (Point) -> Bool, Line(m) && IN(B, m) && IN(D, m)",
          "m_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(B, l) && NOTIN(D, l) && NOTIN(A, m) && NOTIN(C, m)",
          "notBDlACm",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Label("TetraABCD"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(A, C), seg(C, A)) && op_eq_eq_eq(seg(B, D), seg(D, B))",
          "seg_refl",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Thm("C2Reflexive", () => thm_store.get("C2Reflexive")),
              @readable.Thm("SegmentSymmetry", () => thm_store.get("SegmentSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "cong((A, B, C), (C, D, A))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Thm("SSS", () => thm_store.get("SSS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, C, A), angle(D, A, C)) && op_eq_eq_eq(angle(C, A, B), angle(A, C, D))",
          "BCAeqDAC",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(seg(C, D), seg(A, B))",
          "CDeqAB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
              @readable.Label("H2"),
              @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
            ],
          ),
        ),
        @readable.have(
          "cong((B, C, D), (D, A, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Label("H2"),
              @readable.Prev,
              @readable.Label("seg_refl"),
              @readable.Thm("SSS", () => thm_store.get("SSS")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(C, D, B), angle(A, B, D)) && op_eq_eq_eq(angle(D, B, C), angle(B, D, A)) && op_eq_eq_eq(angle(C, B, D), angle(A, D, B))",
          "CDBeqABD",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("TriangleCong_DEF", () => thm_store.get("TriangleCong_DEF")),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((B, D), l) || !same_side((A, C), m)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("l_line"),
              @readable.Label("m_line"),
              @readable.Thm(
                "FiveChoicesQuadrilateral",
                () => thm_store.get("FiveChoicesQuadrilateral"),
              ),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "Case1 | Ansim_mC    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["!same_side((B, D), l)", "!same_side((A, C), m)"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "!same_side((D, B), l)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("l_line"),
                      @readable.Label("notBDlACm"),
                      @readable.Prev,
                      @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
                    ],
                  ),
                ),
                @readable.have(
                  "parallel(a, c) && parallel(b, d)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("ac_line"),
                      @readable.Label("l_line"),
                      @readable.Label("TetraABCD"),
                      @readable.Label("notBDlACm"),
                      @readable.Prev,
                      @readable.Label("BCAeqDAC"),
                      @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                      @readable.Thm(
                        "AlternateInteriorAngles",
                        () => thm_store.get("AlternateInteriorAngles"),
                      ),
                      @readable.Label("bd_line"),
                      @readable.Label("BCAeqDAC"),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Label("ac_line"),
                    @readable.Label("bd_line"),
                    @readable.Prev,
                    @readable.Thm("Parallelogram_DEF", () => thm_store.get("Parallelogram_DEF")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "parallel(b, d)",
                  "bparalleld",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("bd_line"),
                      @readable.Label("m_line"),
                      @readable.Label("TetraABCD"),
                      @readable.Label("notBDlACm"),
                      @readable.Prev,
                      @readable.Label("CDBeqABD"),
                      @readable.Thm(
                        "AlternateInteriorAngles",
                        () => thm_store.get("AlternateInteriorAngles"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "parallel(c, a)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("ac_line"),
                      @readable.Label("m_line"),
                      @readable.Label("TetraABCD"),
                      @readable.Label("notBDlACm"),
                      @readable.Label("Ansim_mC"),
                      @readable.Label("CDBeqABD"),
                      @readable.Thm(
                        "AlternateInteriorAngles",
                        () => thm_store.get("AlternateInteriorAngles"),
                      ),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Label("ac_line"),
                    @readable.Label("bd_line"),
                    @readable.Label("bparalleld"),
                    @readable.Prev,
                    @readable.Thm("ParallelSymmetry", () => thm_store.get("ParallelSymmetry")),
                    @readable.Thm("Parallelogram_DEF", () => thm_store.get("Parallelogram_DEF")),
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
/// OppositeAnglesCongImpliesParallelogramHelp
fn step_403() -> Unit raise {
  thm_store.set("OppositeAnglesCongImpliesParallelogramHelp", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, ∀ a : (Point) -> Bool, ∀ c : (Point) -> Bool, Quadrilateral(A, B, C, D) → op_eq_eq_eq(angle(A, B, C), angle(C, D, A)) && op_eq_eq_eq(angle(D, A, B), angle(B, C, D)) → Line(a) && IN(A, a) && IN(B, a) → Line(c) && IN(C, c) && IN(D, c) → parallel(a, c)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D a c, H1, H2, a_line, c_line"),
        @readable.have(
          "!(A == B) && !(A == C) && !(A == D) && !(B == C) && !(B == D) && !(C == D) && !Collinear(A, B, C) && !Collinear(B, C, D) && !Collinear(C, D, A) && !Collinear(D, A, B)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(C, D, A), angle(A, B, C)) && op_eq_eq_eq(angle(B, C, D), angle(D, A, B))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("H2"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
        @readable.consider(
          "l m",
          "∃ l : (Point) -> Bool, ∃ m : (Point) -> Bool, Line(l) && IN(A, l) && IN(C, l) && Line(m) && IN(B, m) && IN(D, m)",
          "lm_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "b d",
          "∃ b : (Point) -> Bool, ∃ d : (Point) -> Bool, Line(b) && IN(B, b) && IN(C, b) && Line(d) && IN(D, d) && IN(A, d)",
          "bd_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(A, c) && NOTIN(B, c) && NOTIN(A, b) && NOTIN(D, b) && NOTIN(B, d) && NOTIN(C, d)",
          "point_off_line",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("c_line"),
              @readable.Label("bd_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("TetraABCD"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!(IN(A, int_triangle(B, C, D)) || IN(B, int_triangle(C, D, A)) || IN(C, int_triangle(D, A, B)) || IN(D, int_triangle(A, B, C)))",
          "",
          @readable.steps(
            [
              @readable.assuming(
                "IN(A, int_triangle(B, C, D)) || IN(B, int_triangle(C, D, A)) || IN(C, int_triangle(D, A, B)) || IN(D, int_triangle(A, B, C))",
                "Con",
                @readable.by(@readable.fol, []),
              ),
              @readable.have(
                "op_lt_us_ang(angle(B, C, D), angle(D, A, B)) || op_lt_us_ang(angle(C, D, A), angle(A, B, C)) || op_lt_us_ang(angle(D, A, B), angle(B, C, D)) || op_lt_us_ang(angle(A, B, C), angle(C, D, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("TetraABCD"),
                    @readable.Prev,
                    @readable.Thm(
                      "EuclidPropositionI_21",
                      () => thm_store.get("EuclidPropositionI_21"),
                    ),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Prev,
                  @readable.Label("H2'"),
                  @readable.Label("H2"),
                  @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "ConvexQuadrilateral(A, B, C, D)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("lm_line"),
              @readable.Prev,
              @readable.Thm(
                "FiveChoicesQuadrilateral",
                () => thm_store.get("FiveChoicesQuadrilateral"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(A, int_angle(B, C, D)) && IN(B, int_angle(C, D, A)) && IN(C, int_angle(D, A, B)) && IN(D, int_angle(A, B, C))",
          "AintBCD",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("ConvexQuad_DEF", () => thm_store.get("ConvexQuad_DEF"))],
          ),
        ),
        @readable.have(
          "same_side((B, A), c) && same_side((B, C), d)",
          "Bsim_cA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("c_line"),
              @readable.Label("bd_line"),
              @readable.Prev,
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.have(
          "same_side((A, D), b)",
          "Asim_bD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("bd_line"),
              @readable.Label("c_line"),
              @readable.Label("AintBCD"),
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.assuming("!parallel(a, c)", "Con", @readable.by(@readable.fol, [])),
        @readable.consider(
          "G",
          "∃ G : Point, IN(G, a) && IN(G, c)",
          "Gac",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("a_line"),
              @readable.Label("c_line"),
              @readable.Thm("PARALLEL", () => thm_store.get("PARALLEL")),
              @readable.Thm("MEMBER_NOT_EMPTY", () => @sets.thm("MEMBER_NOT_EMPTY")),
              @readable.Thm("IN_INTER", () => @sets.thm("IN_INTER")),
            ],
          ),
        ),
        @readable.have(
          "Collinear(A, B, G) && Collinear(D, G, C) && Collinear(C, G, D)",
          "ABGcol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("a_line"),
              @readable.Prev,
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("c_line"),
            ],
          ),
        ),
        @readable.have(
          "!(G == A) && !(G == B) && !(G == C) && !(G == D)",
          "GnotABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Gac"),
              @readable.Label("ABGcol"),
              @readable.Label("TetraABCD"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, G, C) && !Collinear(A, D, G)",
          "BGCncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("c_line"),
              @readable.Label("Gac"),
              @readable.Label("GnotABCD"),
              @readable.Label("point_off_line"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(B, C, G) && !Collinear(G, B, C) && !Collinear(G, A, D) && !Collinear(A, G, D)",
          "BCGncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(G, b) && NOTIN(G, d)",
          "notGb",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("bd_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("BGCncol"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(G, Open((B, A)))",
          "notBGA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Bsim_cA"),
              @readable.Label("Gac"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(B, Open((A, G)))",
          "notABG",
          @readable.steps(
            [
              @readable.assuming(
                "!NOTIN(B, Open((A, G)))",
                "Con",
                @readable.by(@readable.fol, []),
              ),
              @readable.have(
                "IN(B, Open((A, G)))",
                "ABG",
                @readable.by(
                  @readable.fol,
                  [@readable.Prev, @readable.Thm("NOTIN", () => thm_store.get("NOTIN"))],
                ),
              ),
              @readable.have(
                "ray(A, B) == ray(A, G)",
                "rABrAG",
                @readable.by(
                  @readable.fol,
                  [@readable.Prev, @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay"))],
                ),
              ),
              @readable.have(
                "!same_side((A, G), b)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("bd_line"),
                    @readable.Label("ABG"),
                    @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                  ],
                ),
              ),
              @readable.have(
                "!same_side((D, G), b)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("bd_line"),
                    @readable.Label("point_off_line"),
                    @readable.Label("notGb"),
                    @readable.Label("Asim_bD"),
                    @readable.Prev,
                    @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                  ],
                ),
              ),
              @readable.have(
                "NOTIN(D, ray(C, G))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("bd_line"),
                    @readable.Label("notGb"),
                    @readable.Prev,
                    @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
                    @readable.Label("TetraABCD"),
                    @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "IN(C, Open((D, G)))",
                "DCG",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("GnotABCD"),
                    @readable.Label("ABGcol"),
                    @readable.Prev,
                    @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.consider(
                "M",
                "∃ M : Point, IN(D, Open((C, M)))",
                "CDM",
                @readable.by(
                  @readable.fol,
                  [@readable.Label("TetraABCD"), @readable.Thm("B2'", () => thm_store.get("B2'"))],
                ),
              ),
              @readable.have(
                "IN(D, Open((G, M)))",
                "GDM",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Label("DCG"),
                    @readable.Thm(
                      "TransitivityBetweennessHelp",
                      () => thm_store.get("TransitivityBetweennessHelp"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "suppl(angle(C, D, A), angle(A, D, M)) && suppl(angle(A, B, C), angle(C, B, G))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("TetraABCD"),
                    @readable.Label("CDM"),
                    @readable.Label("ABG"),
                    @readable.Thm(
                      "SupplementaryAngles_DEF",
                      () => thm_store.get("SupplementaryAngles_DEF"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(angle(M, D, A), angle(G, B, C))",
                "MDAeqGBC",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H2'"),
                    @readable.Thm(
                      "SupplementsCongAnglesCong",
                      () => thm_store.get("SupplementsCongAnglesCong"),
                    ),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  ],
                ),
              ),
              @readable.have(
                "op_lt_us_ang(angle(G, A, D), angle(M, D, A)) && op_lt_us_ang(angle(G, B, C), angle(D, C, B))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("BCGncol"),
                    @readable.Label("BGCncol"),
                    @readable.Label("GDM"),
                    @readable.Label("DCG"),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm(
                      "EuclidPropositionI_16",
                      () => thm_store.get("EuclidPropositionI_16"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_lt_us_ang(angle(G, A, D), angle(D, C, B))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("BCGncol"),
                    @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                    @readable.Label("MDAeqGBC"),
                    @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
                    @readable.Thm(
                      "AngleOrderTransitivity",
                      () => thm_store.get("AngleOrderTransitivity"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_lt_us_ang(angle(D, A, B), angle(B, C, D))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("rABrAG"),
                    @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Prev,
                  @readable.Label("H2"),
                  @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(A, Open((G, B)))",
          "",
          @readable.steps(
            [
              @readable.assuming(
                "!NOTIN(A, Open((G, B)))",
                "Con",
                @readable.by(@readable.fol, []),
              ),
              @readable.have(
                "IN(A, Open((B, G)))",
                "BAG",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "ray(B, A) == ray(B, G)",
                "rBArBG",
                @readable.by(
                  @readable.fol,
                  [@readable.Prev, @readable.Thm("IntervalRay", () => thm_store.get("IntervalRay"))],
                ),
              ),
              @readable.have(
                "!same_side((B, G), d)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("bd_line"),
                    @readable.Label("BAG"),
                    @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                  ],
                ),
              ),
              @readable.have(
                "!same_side((C, G), d)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("bd_line"),
                    @readable.Label("point_off_line"),
                    @readable.Label("notGb"),
                    @readable.Label("Bsim_cA"),
                    @readable.Prev,
                    @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
                  ],
                ),
              ),
              @readable.have(
                "NOTIN(C, ray(D, G))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("bd_line"),
                    @readable.Label("notGb"),
                    @readable.Prev,
                    @readable.Thm("RaySameSide", () => thm_store.get("RaySameSide")),
                    @readable.Label("TetraABCD"),
                    @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                    @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.have(
                "IN(D, Open((C, G)))",
                "CDG",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("GnotABCD"),
                    @readable.Label("ABGcol"),
                    @readable.Prev,
                    @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                    @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                  ],
                ),
              ),
              @readable.consider(
                "M",
                "∃ M : Point, IN(C, Open((D, M)))",
                "DCM",
                @readable.by(
                  @readable.fol,
                  [@readable.Thm("B2'", () => thm_store.get("B2'")), @readable.Label("TetraABCD")],
                ),
              ),
              @readable.have(
                "IN(C, Open((G, M)))",
                "GCM",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Label("CDG"),
                    @readable.Thm(
                      "TransitivityBetweennessHelp",
                      () => thm_store.get("TransitivityBetweennessHelp"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "suppl(angle(B, C, D), angle(M, C, B)) && suppl(angle(D, A, B), angle(G, A, D))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("TetraABCD"),
                    @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    @readable.Label("DCM"),
                    @readable.Label("BAG"),
                    @readable.Thm(
                      "SupplementaryAngles_DEF",
                      () => thm_store.get("SupplementaryAngles_DEF"),
                    ),
                    @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(angle(M, C, B), angle(G, A, D))",
                "GADeqMCB",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H2'"),
                    @readable.Thm(
                      "SupplementsCongAnglesCong",
                      () => thm_store.get("SupplementsCongAnglesCong"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_lt_us_ang(angle(G, B, C), angle(M, C, B)) && op_lt_us_ang(angle(G, A, D), angle(C, D, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("BGCncol"),
                    @readable.Label("GCM"),
                    @readable.Label("BCGncol"),
                    @readable.Label("CDG"),
                    @readable.Thm("B1'", () => thm_store.get("B1'")),
                    @readable.Thm(
                      "EuclidPropositionI_16",
                      () => thm_store.get("EuclidPropositionI_16"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_lt_us_ang(angle(G, B, C), angle(C, D, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("BCGncol"),
                    @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                    @readable.Label("GADeqMCB"),
                    @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
                    @readable.Thm(
                      "AngleOrderTransitivity",
                      () => thm_store.get("AngleOrderTransitivity"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_lt_us_ang(angle(A, B, C), angle(C, D, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("rBArBG"),
                    @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Prev,
                  @readable.Label("H2"),
                  @readable.Thm("AngleTrichotomy1", () => thm_store.get("AngleTrichotomy1")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("TetraABCD"),
            @readable.Label("GnotABCD"),
            @readable.Label("ABGcol"),
            @readable.Label("notABG"),
            @readable.Label("notBGA"),
            @readable.Prev,
            @readable.Thm("B3'", () => thm_store.get("B3'")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// OppositeAnglesCongImpliesParallelogram
fn step_405() -> Unit raise {
  thm_store.set("OppositeAnglesCongImpliesParallelogram", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ D : Point, Quadrilateral(A, B, C, D) → op_eq_eq_eq(angle(A, B, C), angle(C, D, A)) && op_eq_eq_eq(angle(D, A, B), angle(B, C, D)) → Parallelogram(A, B, C, D)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C D, H1, H2"),
        @readable.have(
          "Quadrilateral(B, C, D, A)",
          "QuadBCDA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("QuadrilateralSymmetry", () => thm_store.get("QuadrilateralSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(B == C) && !(C == D) && !(D == A) && !Collinear(B, C, D) && !Collinear(D, A, B)",
          "TetraABCD",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("Quadrilateral_DEF", () => thm_store.get("Quadrilateral_DEF")),
              @readable.Thm("Tetralateral_DEF", () => thm_store.get("Tetralateral_DEF")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(B, C, D), angle(D, A, B))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("TetraABCD"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("H2"),
              @readable.Thm("C5Symmetric", () => thm_store.get("C5Symmetric")),
            ],
          ),
        ),
        @readable.consider(
          "a",
          "∃ a : (Point) -> Bool, Line(a) && IN(A, a) && IN(B, a)",
          "a_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "b",
          "∃ b : (Point) -> Bool, Line(b) && IN(B, b) && IN(C, b)",
          "b_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "c",
          "∃ c : (Point) -> Bool, Line(c) && IN(C, c) && IN(D, c)",
          "c_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "d",
          "∃ d : (Point) -> Bool, Line(d) && IN(D, d) && IN(A, d)",
          "d_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("TetraABCD"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("H1"),
            @readable.Label("QuadBCDA"),
            @readable.Label("H2"),
            @readable.Label("H2'"),
            @readable.Label("a_line"),
            @readable.Label("b_line"),
            @readable.Label("c_line"),
            @readable.Label("d_line"),
            @readable.Thm(
              "OppositeAnglesCongImpliesParallelogramHelp",
              () => thm_store.get("OppositeAnglesCongImpliesParallelogramHelp"),
            ),
            @readable.Thm("Parallelogram_DEF", () => thm_store.get("Parallelogram_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// P
fn step_407() -> Unit raise {
  thm_store.set("P", @readable.newaxiom("∀ P : Point, ∀ l : (Point) -> Bool, Line(l) && NOTIN(P, l) → existsunique((m : (Point) -> Bool) => Line(m) && IN(P, m) && parallel(m, l))"))
}

///|
/// RichterHilbertAxiomGeometry/HilbertAxiom_read.ml:3206
fn step_408() -> Unit raise {
  @readable.newconstant("μ", @term_syntax.parse_type("((Point) -> Bool) -> Real"))
}

///|
/// AMa
fn step_409() -> Unit raise {
  thm_store.set("AMa", @readable.newaxiom("∀ alpha : (Point) -> Bool, Angle(alpha) → real_of_num(0) < mu(alpha) && mu(alpha) < real_of_num(180)"))
}

///|
/// AMb
fn step_410() -> Unit raise {
  thm_store.set("AMb", @readable.newaxiom("∀ alpha : (Point) -> Bool, Right(alpha) → mu(alpha) == real_of_num(90)"))
}

///|
/// AMc
fn step_411() -> Unit raise {
  thm_store.set("AMc", @readable.newaxiom("∀ alpha : (Point) -> Bool, ∀ beta : (Point) -> Bool, Angle(alpha) && Angle(beta) && op_eq_eq_eq(alpha, beta) → mu(alpha) == mu(beta)"))
}

///|
/// AMd
fn step_412() -> Unit raise {
  thm_store.set("AMd", @readable.newaxiom("∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ P : Point, IN(P, int_angle(A, O, B)) → mu(angle(A, O, B)) == mu(angle(A, O, P)) + mu(angle(P, O, B))"))
}

///|
/// ConverseAlternateInteriorAngles
fn step_413() -> Unit raise {
  thm_store.set("ConverseAlternateInteriorAngles", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, ∀ E : Point, ∀ l : (Point) -> Bool, ∀ m : (Point) -> Bool, Line(l) && IN(A, l) && IN(E, l) → Line(m) && IN(B, m) && IN(C, m) → Line((t : (Point) -> Bool)) && IN(A, t) && IN(B, t) → !(A == E) && !(B == C) && !(A == B) && NOTIN(E, t) && NOTIN(C, t) → !same_side((C, E), t) → parallel(l, m) → op_eq_eq_eq(angle(E, A, B), angle(C, B, A))",
    @readable.steps(
      [
        @readable.intro_tac(
          "forall A B C E l m, l_line, m_line, t_line, Distinct, Cnsim_tE, para_lm",
        ),
        @readable.have(
          "!Collinear(C, B, A)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Label("t_line"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(A, m) && Angle(angle(C, B, A))",
          "notAm",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Prev,
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.consider(
          "D",
          "∃ D : Point, !(A == D) && NOTIN(D, t) && !same_side((C, D), t) && op_eq_eq_eq(seg(A, D), seg(A, E)) && op_eq_eq_eq(angle(B, A, D), angle(C, B, A))",
          "Dexists",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("C4OppositeSide", () => thm_store.get("C4OppositeSide")),
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Label("t_line"),
            ],
          ),
        ),
        @readable.consider(
          "k",
          "∃ k : (Point) -> Bool, Line(k) && IN(A, k) && IN(D, k)",
          "k_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "parallel(k, m)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("m_line"),
              @readable.Label("t_line"),
              @readable.Label("Dexists"),
              @readable.Label("Distinct"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
              @readable.Thm("AlternateInteriorAngles", () => thm_store.get("AlternateInteriorAngles")),
            ],
          ),
        ),
        @readable.have(
          "k == l",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("notAm"),
              @readable.Label("l_line"),
              @readable.Label("k_line"),
              @readable.Prev,
              @readable.Label("para_lm"),
              @readable.Thm("P", () => thm_store.get("P")),
            ],
          ),
        ),
        @readable.have(
          "same_side((D, E), t) && NOTIN(A, Open((D, E))) && Collinear(A, E, D)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("t_line"),
              @readable.Label("Distinct"),
              @readable.Label("Dexists"),
              @readable.Label("Cnsim_tE"),
              @readable.Thm("AtMost2Sides", () => thm_store.get("AtMost2Sides")),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
              @readable.Prev,
              @readable.Label("k_line"),
              @readable.Label("l_line"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
            ],
          ),
        ),
        @readable.have(
          "ray(A, D) == ray(A, E)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Distinct"),
              @readable.Prev,
              @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
              @readable.Label("Dexists"),
              @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
              @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
              @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("Dexists"),
            @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// HilbertTriangleSum
fn step_415() -> Unit raise {
  thm_store.set("HilbertTriangleSum", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(A, B, C) → (∃ E : Point, ∃ F : Point, IN(B, Open((E, F))) && IN(C, int_angle(A, B, F)) && op_eq_eq_eq(angle(E, B, A), angle(C, A, B)) && op_eq_eq_eq(angle(C, B, F), angle(B, C, A)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, ABCncol"),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C) && !Collinear(C, A, B)",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABCncol"),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.consider(
          "l",
          "∃ l : (Point) -> Bool, Line(l) && IN(A, l) && IN(C, l)",
          "l_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "x",
          "∃ x : (Point) -> Bool, Line(x) && IN(A, x) && IN(B, x)",
          "x_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.consider(
          "y",
          "∃ y : (Point) -> Bool, Line(y) && IN(B, y) && IN(C, y)",
          "y_line",
          @readable.by(
            @readable.fol,
            [@readable.Label("Distinct"), @readable.Thm("I1", () => thm_store.get("I1"))],
          ),
        ),
        @readable.have(
          "NOTIN(C, x)",
          "notCx",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("x_line"),
              @readable.Label("ABCncol"),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "Angle(angle(C, A, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABCncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
            ],
          ),
        ),
        @readable.consider(
          "E",
          "∃ E : Point, !(B == E) && NOTIN(E, x) && !same_side((C, E), x) && op_eq_eq_eq(seg(B, E), seg(A, B)) && op_eq_eq_eq(angle(A, B, E), angle(C, A, B))",
          "Eexists",
          @readable.by(
            @readable.simplify,
            [
              @readable.Thm("C4OppositeSide", () => thm_store.get("C4OppositeSide")),
              @readable.Prev,
              @readable.Label("Distinct"),
              @readable.Label("x_line"),
              @readable.Label("notCx"),
            ],
          ),
        ),
        @readable.consider(
          "m",
          "∃ m : (Point) -> Bool, Line(m) && IN(B, m) && IN(E, m)",
          "m_line",
          @readable.by(@readable.fol, [@readable.Prev, @readable.Thm("I1", () => thm_store.get("I1"))]),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(E, B, A), angle(C, A, B))",
          "EBAeqCAB",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("Eexists"),
              @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "parallel(m, l)",
          "para_lm",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("l_line"),
              @readable.Label("x_line"),
              @readable.Label("Eexists"),
              @readable.Label("Distinct"),
              @readable.Label("notCx"),
              @readable.Prev,
              @readable.Thm("AlternateInteriorAngles", () => thm_store.get("AlternateInteriorAngles")),
            ],
          ),
        ),
        @readable.have(
          "INTER(m, l) == {}",
          "ml0",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("PARALLEL", () => thm_store.get("PARALLEL"))],
          ),
        ),
        @readable.have(
          "NOTIN(C, m) && NOTIN(A, m)",
          "notACm",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("l_line"),
              @readable.Thm("INTER_COMM", () => @sets.thm("INTER_COMM")),
              @readable.Thm("DisjointOneNotOther", () => thm_store.get("DisjointOneNotOther")),
            ],
          ),
        ),
        @readable.consider(
          "F",
          "∃ F : Point, IN(B, Open((E, F)))",
          "EBF",
          @readable.by(
            @readable.fol,
            [@readable.Label("Eexists"), @readable.Thm("B2'", () => thm_store.get("B2'"))],
          ),
        ),
        @readable.have(
          "!(B == F) && IN(F, m)",
          "EBF'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Label("m_line"),
              @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(A, B, F) && NOTIN(F, x)",
          "ABFncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EBF'"),
              @readable.Label("m_line"),
              @readable.Label("notACm"),
              @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("x_line"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((E, F), x) && !same_side((E, F), y)",
          "Ensim_yF",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EBF"),
              @readable.Label("x_line"),
              @readable.Label("y_line"),
              @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
            ],
          ),
        ),
        @readable.have(
          "same_side((C, F), x)",
          "Csim_xF",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("x_line"),
              @readable.Label("notCx"),
              @readable.Label("Eexists"),
              @readable.Label("ABFncol"),
              @readable.Label("Eexists"),
              @readable.Prev,
              @readable.Thm("AtMost2Sides", () => thm_store.get("AtMost2Sides")),
            ],
          ),
        ),
        @readable.have(
          "same_side((C, A), m)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("l_line"),
              @readable.Label("ml0"),
              @readable.Thm(
                "DisjointLinesImplySameSide",
                () => thm_store.get("DisjointLinesImplySameSide"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(C, int_angle(A, B, F))",
          "CintABF",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABFncol"),
              @readable.Label("x_line"),
              @readable.Label("m_line"),
              @readable.Label("EBF'"),
              @readable.Label("notCx"),
              @readable.Label("notACm"),
              @readable.Label("Csim_xF"),
              @readable.Prev,
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "IN(A, int_angle(C, B, E))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EBF"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Prev,
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
              @readable.Thm(
                "InteriorReflectionInterior",
                () => thm_store.get("InteriorReflectionInterior"),
              ),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(A, y) && same_side((A, E), y)",
          "Asim_yE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("y_line"),
              @readable.Label("m_line"),
              @readable.Prev,
              @readable.Thm("InteriorUse", () => thm_store.get("InteriorUse")),
            ],
          ),
        ),
        @readable.have(
          "NOTIN(E, y) && NOTIN(F, y)",
          "notEFy",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("y_line"),
              @readable.Label("m_line"),
              @readable.Label("EBF'"),
              @readable.Label("Eexists"),
              @readable.Label("EBF'"),
              @readable.Thm("I1", () => thm_store.get("I1")),
              @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
              @readable.Label("notACm"),
              @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            ],
          ),
        ),
        @readable.have(
          "same_side((E, A), y)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("y_line"),
              @readable.Prev,
              @readable.Label("Asim_yE"),
              @readable.Thm("SameSideSymmetric", () => thm_store.get("SameSideSymmetric")),
            ],
          ),
        ),
        @readable.have(
          "!same_side((A, F), y)",
          "Ansim_yF",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("y_line"),
              @readable.Label("notEFy"),
              @readable.Label("Asim_yE"),
              @readable.Prev,
              @readable.Label("Ensim_yF"),
              @readable.Thm("SameSideTransitive", () => thm_store.get("SameSideTransitive")),
            ],
          ),
        ),
        @readable.have(
          "op_eq_eq_eq(angle(F, B, C), angle(A, C, B))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("m_line"),
              @readable.Label("EBF'"),
              @readable.Label("l_line"),
              @readable.Label("y_line"),
              @readable.Label("EBF'"),
              @readable.Label("Distinct"),
              @readable.Label("notEFy"),
              @readable.Label("Asim_yE"),
              @readable.Label("Ansim_yF"),
              @readable.Label("para_lm"),
              @readable.Thm(
                "ConverseAlternateInteriorAngles",
                () => thm_store.get("ConverseAlternateInteriorAngles"),
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("EBF"),
            @readable.Label("CintABF"),
            @readable.Label("EBAeqCAB"),
            @readable.Prev,
            @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// EuclidPropositionI_13
fn step_417() -> Unit raise {
  thm_store.set("EuclidPropositionI_13", @readable.prove(
    "∀ A : Point, ∀ O : Point, ∀ B : Point, ∀ A' : Point, !Collinear(A, O, B) && IN(O, Open((A, A'))) → mu(angle(A, O, B)) + mu(angle(B, O, A')) == real_of_num(180)",
    @readable.steps_then(
      [@readable.intro_tac("forall A O B A', H1 H2")],
      @readable.case_split(
        "RightAOB | notRightAOB    ",
        @readable.by(@readable.fol, [@readable.Prev]),
        @list.List(["Right(angle(A, O, B))", "!Right(angle(A, O, B))"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "Right(angle(B, O, A')) && mu(angle(A, O, B)) == real_of_num(90) && mu(angle(B, O, A')) == real_of_num(90)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H1"),
                      @readable.Label("H2"),
                      @readable.Prev,
                      @readable.Thm(
                        "RightImpliesSupplRight",
                        () => thm_store.get("RightImpliesSupplRight"),
                      ),
                      @readable.Thm("AMb", () => thm_store.get("AMb")),
                    ],
                  ),
                ),
                @readable.by(@readable.real_arithmetic, [@readable.Prev]),
              ],
            ),
            @readable.steps_then(
              [
                @readable.have(
                  "!(A == O) && !(O == B)",
                  "Distinct",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H1"),
                      @readable.Thm(
                        "NonCollinearImpliesDistinct",
                        () => thm_store.get("NonCollinearImpliesDistinct"),
                      ),
                    ],
                  ),
                ),
                @readable.consider(
                  "l",
                  "∃ l : (Point) -> Bool, Line(l) && IN(O, l) && IN(A, l) && IN(A', l)",
                  "l_line",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("I1", () => thm_store.get("I1")),
                      @readable.Label("H2"),
                      @readable.Thm("BetweenLinear", () => thm_store.get("BetweenLinear")),
                    ],
                  ),
                ),
                @readable.have(
                  "NOTIN(B, l)",
                  "notBl",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("Distinct"),
                      @readable.Thm("I1", () => thm_store.get("I1")),
                      @readable.Thm("Collinear_DEF", () => thm_store.get("Collinear_DEF")),
                      @readable.Label("H1"),
                      @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                    ],
                  ),
                ),
                @readable.consider(
                  "F",
                  "∃ F : Point, Right(angle(O, A, F)) && Angle(angle(O, A, F))",
                  "RightOAF",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Thm(
                        "EuclidPropositionI_11",
                        () => thm_store.get("EuclidPropositionI_11"),
                      ),
                      @readable.Thm("RightImpliesAngle", () => thm_store.get("RightImpliesAngle")),
                    ],
                  ),
                ),
                @readable.have(
                  "existsunique((r : (Point) -> Bool) => Ray(r) && (∃ E : Point, !(O == E) && r == ray(O, E) && NOTIN(E, l) && same_side((E, B), l) && op_eq_eq_eq(angle(A, O, E), angle(O, A, F))))",
                  "",
                  @readable.by(
                    @readable.simplify,
                    [
                      @readable.Thm("C4", () => thm_store.get("C4")),
                      @readable.Prev,
                      @readable.Label("Distinct"),
                      @readable.Label("l_line"),
                      @readable.Label("notBl"),
                    ],
                  ),
                ),
                @readable.consider(
                  "E",
                  "∃ E : Point, !(O == E) && NOTIN(E, l) && same_side((E, B), l) && op_eq_eq_eq(angle(A, O, E), angle(O, A, F))",
                  "Eexists",
                  @readable.by(@readable.fol, [@readable.Prev]),
                ),
                @readable.have(
                  "!Collinear(A, O, E)",
                  "AOEncol",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Label("l_line"),
                      @readable.Prev,
                      @readable.Thm("NonCollinearRaa", () => thm_store.get("NonCollinearRaa")),
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                    ],
                  ),
                ),
                @readable.have(
                  "Right(angle(A, O, E))",
                  "RightAOE",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Label("RightOAF"),
                      @readable.Label("Eexists"),
                      @readable.Thm(
                        "CongRightImpliesRight",
                        () => thm_store.get("CongRightImpliesRight"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "Right(angle(E, O, A')) && mu(angle(A, O, E)) == real_of_num(90) && mu(angle(E, O, A')) == real_of_num(90)",
                  "RightEOA'",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("AOEncol"),
                      @readable.Label("H2"),
                      @readable.Prev,
                      @readable.Thm(
                        "RightImpliesSupplRight",
                        () => thm_store.get("RightImpliesSupplRight"),
                      ),
                      @readable.Thm("AMb", () => thm_store.get("AMb")),
                    ],
                  ),
                ),
                @readable.have(
                  "!op_eq_eq_eq(angle(A, O, B), angle(A, O, E))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("notRightAOB"),
                      @readable.Label("H1"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Label("RightAOE"),
                      @readable.Thm(
                        "CongRightImpliesRight",
                        () => thm_store.get("CongRightImpliesRight"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "!(angle(A, O, B) == angle(A, O, E))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H1"),
                      @readable.Label("AOEncol"),
                      @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
                      @readable.Prev,
                      @readable.Thm("C5Reflexive", () => thm_store.get("C5Reflexive")),
                    ],
                  ),
                ),
                @readable.have(
                  "!(ray(O, B) == ray(O, E))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [@readable.Prev, @readable.Thm("Angle_DEF", () => thm_store.get("Angle_DEF"))],
                  ),
                ),
                @readable.have(
                  "NOTIN(B, ray(O, E)) && NOTIN(O, Open((B, E)))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Prev,
                      @readable.Label("Eexists"),
                      @readable.Thm("RayWellDefined", () => thm_store.get("RayWellDefined")),
                      @readable.Thm("IN_DIFF", () => @sets.thm("IN_DIFF")),
                      @readable.Thm("IN_SING", () => @sets.thm("IN_SING")),
                      @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                      @readable.Label("l_line"),
                      @readable.Thm("B1'", () => thm_store.get("B1'")),
                      @readable.Thm("SameSide_DEF", () => thm_store.get("SameSide_DEF")),
                    ],
                  ),
                ),
                @readable.have(
                  "!Collinear(O, E, B)",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("Eexists"),
                      @readable.Thm("IN_Ray", () => thm_store.get("IN_Ray")),
                      @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
                    ],
                  ),
                ),
                @readable.have(
                  "IN(E, int_angle(A, O, B)) || IN(B, int_angle(A, O, E))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Distinct"),
                      @readable.Label("l_line"),
                      @readable.Label("Eexists"),
                      @readable.Label("notBl"),
                      @readable.Thm("AngleOrdering", () => thm_store.get("AngleOrdering")),
                      @readable.Prev,
                      @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
                      @readable.Thm(
                        "InteriorAngleSymmetry",
                        () => thm_store.get("InteriorAngleSymmetry"),
                      ),
                    ],
                  ),
                ),
              ],
              @readable.case_split(
                "EintAOB | BintAOE    ",
                @readable.by(@readable.fol, [@readable.Prev]),
                @list.List(["IN(E, int_angle(A, O, B))", "IN(B, int_angle(A, O, E))"]),
                @list.List(
                  [
                    @readable.steps(
                      [
                        @readable.have(
                          "IN(B, int_angle(E, O, A'))",
                          "",
                          @readable.by(
                            @readable.fol,
                            [
                              @readable.Label("H2"),
                              @readable.Prev,
                              @readable.Thm(
                                "InteriorReflectionInterior",
                                () => thm_store.get("InteriorReflectionInterior"),
                              ),
                            ],
                          ),
                        ),
                        @readable.have(
                          "mu(angle(A, O, B)) == mu(angle(A, O, E)) + mu(angle(E, O, B)) && mu(angle(E, O, A')) == mu(angle(E, O, B)) + mu(angle(B, O, A'))",
                          "",
                          @readable.by(
                            @readable.fol,
                            [
                              @readable.Label("EintAOB"),
                              @readable.Prev,
                              @readable.Thm("AMd", () => thm_store.get("AMd")),
                            ],
                          ),
                        ),
                        @readable.by(
                          @readable.real_arithmetic,
                          [@readable.Prev, @readable.Label("RightEOA'")],
                        ),
                      ],
                    ),
                    @readable.steps(
                      [
                        @readable.have(
                          "IN(E, int_angle(B, O, A'))",
                          "",
                          @readable.by(
                            @readable.fol,
                            [
                              @readable.Label("H2"),
                              @readable.Prev,
                              @readable.Thm(
                                "InteriorReflectionInterior",
                                () => thm_store.get("InteriorReflectionInterior"),
                              ),
                            ],
                          ),
                        ),
                        @readable.have(
                          "mu(angle(A, O, E)) == mu(angle(A, O, B)) + mu(angle(B, O, E)) && mu(angle(B, O, A')) == mu(angle(B, O, E)) + mu(angle(E, O, A'))",
                          "",
                          @readable.by(
                            @readable.fol,
                            [
                              @readable.Label("BintAOE"),
                              @readable.Prev,
                              @readable.Thm("AMd", () => thm_store.get("AMd")),
                            ],
                          ),
                        ),
                        @readable.by(
                          @readable.real_arithmetic,
                          [@readable.Prev, @readable.Label("RightEOA'")],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// TriangleSum
fn step_423() -> Unit raise {
  thm_store.set("TriangleSum", @readable.prove(
    "∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(A, B, C) → mu(angle(A, B, C)) + (mu(angle(B, C, A)) + mu(angle(C, A, B))) == real_of_num(180)",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C, ABCncol"),
        @readable.have(
          "!Collinear(C, A, B) && !Collinear(B, C, A)",
          "CABncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABCncol"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.consider(
          "E F",
          "∃ E : Point, ∃ F : Point, IN(B, Open((E, F))) && IN(C, int_angle(A, B, F)) && op_eq_eq_eq(angle(E, B, A), angle(C, A, B)) && op_eq_eq_eq(angle(C, B, F), angle(B, C, A))",
          "EBF",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("ABCncol"),
              @readable.Thm("HilbertTriangleSum", () => thm_store.get("HilbertTriangleSum")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(C, B, F) && !Collinear(A, B, F) && Collinear(E, B, F) && !(B == E)",
          "CBFncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("InteriorAngleSymmetry", () => thm_store.get("InteriorAngleSymmetry")),
              @readable.Thm("InteriorEZHelp", () => thm_store.get("InteriorEZHelp")),
              @readable.Thm("IN_InteriorAngle", () => thm_store.get("IN_InteriorAngle")),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(E, B, A)",
          "EBAncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Prev,
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "mu(angle(A, B, F)) == mu(angle(A, B, C)) + mu(angle(C, B, F))",
          "muCintABF",
          @readable.by(
            @readable.fol,
            [@readable.Label("EBF"), @readable.Thm("AMd", () => thm_store.get("AMd"))],
          ),
        ),
        @readable.have(
          "mu(angle(E, B, A)) + mu(angle(A, B, F)) == real_of_num(180)",
          "suppl180",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("EBAncol"),
              @readable.Label("EBF"),
              @readable.Thm("EuclidPropositionI_13", () => thm_store.get("EuclidPropositionI_13")),
            ],
          ),
        ),
        @readable.have(
          "mu(angle(C, A, B)) == mu(angle(E, B, A)) && mu(angle(B, C, A)) == mu(angle(C, B, F))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("CABncol"),
              @readable.Label("EBAncol"),
              @readable.Label("CBFncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Label("EBF"),
              @readable.Thm("AMc", () => thm_store.get("AMc")),
            ],
          ),
        ),
        @readable.by(
          @readable.real_arithmetic,
          [@readable.Label("suppl180"), @readable.Label("muCintABF"), @readable.Prev],
        ),
      ],
    ),
  ))
}

///|
/// CircleConvex2_THM
fn step_427() -> Unit raise {
  thm_store.set("CircleConvex2_THM", @readable.prove(
    "∀ O : Point, ∀ A : Point, ∀ B : Point, ∀ C : Point, !Collinear(A, O, B) → IN(B, Open((A, C))) → op_lt_us_us(seg(O, A), seg(O, B)) || op_eq_eq_eq(seg(O, A), seg(O, B)) → op_lt_us_us(seg(O, B), seg(O, C))",
    @readable.steps(
      [
        @readable.intro_tac("forall O A B C, H1, H2, H3"),
        @readable.have(
          "!Collinear(O, B, A) && !Collinear(B, O, A) && !Collinear(O, A, B) && !(O == A) && !(O == B)",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
              @readable.Thm(
                "NonCollinearImpliesDistinct",
                () => thm_store.get("NonCollinearImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "IN(B, Open((C, A))) && !(C == A) && !(C == B) && Collinear(A, B, C) && Collinear(B, A, C)",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H2"),
              @readable.Thm("B1'", () => thm_store.get("B1'")),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(O, B, C) && !Collinear(O, C, B)",
          "OBCncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Prev,
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
              @readable.Thm("CollinearSymmetry", () => thm_store.get("CollinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "!Collinear(O, A, C)",
          "OABncol",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Label("H2'"),
              @readable.Thm(
                "NoncollinearityExtendsToLine",
                () => thm_store.get("NoncollinearityExtendsToLine"),
              ),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(O, C, B), angle(O, B, A))",
          "OCBlessOBA",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OBCncol"),
              @readable.Label("H2'"),
              @readable.Thm("ExteriorAngle", () => thm_store.get("ExteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(O, A, B), angle(O, B, C))",
          "OABlessOBC",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1'"),
              @readable.Label("H2"),
              @readable.Thm("ExteriorAngle", () => thm_store.get("ExteriorAngle")),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(O, B, A), angle(B, A, O)) || op_eq_eq_eq(angle(O, B, A), angle(B, A, O))",
          "",
          @readable.steps(
            [
              @readable.assuming(
                "op_eq_eq_eq(seg(O, A), seg(O, B))",
                "Cong",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H3"),
                    @readable.Label("H1'"),
                    @readable.Thm(
                      "EuclidPropositionI_18",
                      () => thm_store.get("EuclidPropositionI_18"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "op_eq_eq_eq(seg(O, B), seg(O, A))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1'"),
                    @readable.Thm("SEGMENT", () => thm_store.get("SEGMENT")),
                    @readable.Prev,
                    @readable.Thm("C2Symmetric", () => thm_store.get("C2Symmetric")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("H1'"),
                  @readable.Prev,
                  @readable.Thm(
                    "IsoscelesCongBaseAngles",
                    () => thm_store.get("IsoscelesCongBaseAngles"),
                  ),
                  @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(O, B, A), angle(O, A, B)) || op_eq_eq_eq(angle(O, B, A), angle(O, A, B))",
          "OBAlessOAB",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry"))],
          ),
        ),
        @readable.have(
          "op_lt_us_ang(angle(O, C, B), angle(O, B, C))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("OCBlessOBA"),
              @readable.Prev,
              @readable.Label("OABlessOBC"),
              @readable.Label("OBCncol"),
              @readable.Label("H1'"),
              @readable.Label("OABncol"),
              @readable.Label("OBCncol"),
              @readable.Thm("ANGLE", () => thm_store.get("ANGLE")),
              @readable.Prev,
              @readable.Thm("AngleOrderTransitivity", () => thm_store.get("AngleOrderTransitivity")),
              @readable.Thm("AngleTrichotomy2", () => thm_store.get("AngleTrichotomy2")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("OBCncol"),
            @readable.Prev,
            @readable.Thm("AngleSymmetry", () => thm_store.get("AngleSymmetry")),
            @readable.Thm("EuclidPropositionI_19", () => thm_store.get("EuclidPropositionI_19")),
          ],
        ),
      ],
    ),
  ))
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
  step_62()
  step_64()
  step_66()
  step_68()
  step_70()
  step_72()
  step_76()
  step_78()
  step_80()
  step_82()
  step_85()
  step_89()
  step_92()
  step_94()
  step_96()
  step_98()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_107()
  step_108()
  step_110()
  step_116()
  step_119()
  step_121()
  step_126()
  step_129()
  step_131()
  step_132()
  step_133()
  step_141()
  step_143()
  step_144()
  step_146()
  step_147()
  step_150()
  step_151()
  step_154()
  step_157()
  step_160()
  step_164()
  step_165()
  step_167()
  step_169()
  step_172()
  step_175()
  step_176()
  step_180()
  step_182()
  step_184()
  step_185()
  step_187()
  step_188()
  step_190()
  step_193()
  step_195()
  step_197()
  step_201()
  step_203()
  step_205()
  step_207()
  step_210()
  step_214()
  step_218()
  step_220()
  step_221()
  step_224()
  step_226()
  step_227()
  step_230()
  step_232()
  step_235()
  step_237()
  step_238()
  step_239()
  step_242()
  step_244()
  step_249()
  step_250()
  step_254()
  step_256()
  step_261()
  step_262()
  step_267()
  step_270()
  step_271()
  step_274()
  step_277()
  step_282()
  step_285()
  step_289()
  step_295()
  step_298()
  step_301()
  step_302()
  step_305()
  step_307()
  step_308()
  step_309()
  step_313()
  step_316()
  step_318()
  step_319()
  step_322()
  step_323()
  step_324()
  step_326()
  step_328()
  step_330()
  step_334()
  step_336()
  step_337()
  step_338()
  step_339()
  step_341()
  step_345()
  step_348()
  step_349()
  step_352()
  step_355()
  step_356()
  step_358()
  step_360()
  step_361()
  step_362()
  step_363()
  step_364()
  step_367()
  step_369()
  step_370()
  step_372()
  step_375()
  step_377()
  step_379()
  step_380()
  step_382()
  step_386()
  step_387()
  step_389()
  step_391()
  step_393()
  step_394()
  step_396()
  step_397()
  step_399()
  step_403()
  step_405()
  step_407()
  step_408()
  step_409()
  step_410()
  step_411()
  step_412()
  step_413()
  step_415()
  step_417()
  step_423()
  step_427()
}
