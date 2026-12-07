// Load-fidelity test for RichterHilbertAxiomGeometry/HilbertAxiom_read.ml: replays tools/ocaml_ref/RichterHilbertAxiomGeometry_HilbertAxiom_read_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {stm, sthm}

///|
test "RichterHilbertAxiomGeometry/HilbertAxiom_read matches RichterHilbertAxiomGeometry/HilbertAxiom_read.ml" {
  @HilbertAxiom_read.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for
    th in [
      "simp", "theorems", "ind_defs", "class", "trivia", "canon", "meson", "firstorder",
      "metis", "thecops", "quot", "impconv", "pair", "compute", "nums", "recursion",
      "arith", "wf", "calc_num", "normalizer", "grobner", "ind_types", "lists", "realax",
      "calc_int", "realarith", "real", "calc_rat", "int", "sets", "iterate", "cart",
      "define", "RichterHilbertAxiomGeometry/readable", "RichterHilbertAxiomGeometry/HilbertAxiom_read",
    ] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("RichterHilbertAxiomGeometry/HilbertAxiom_read")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("NOTIN", () => sthm(@HilbertAxiom_read.thm("NOTIN")))
  log.attempt("INTER_TENSOR", () => sthm(@HilbertAxiom_read.thm("INTER_TENSOR")))
  log.attempt("Interval_DEF", () => sthm(@HilbertAxiom_read.thm("Interval_DEF")))
  log.attempt("Collinear_DEF", () => sthm(@HilbertAxiom_read.thm("Collinear_DEF")))
  log.attempt("SameSide_DEF", () => sthm(@HilbertAxiom_read.thm("SameSide_DEF")))
  log.attempt("Ray_DEF", () => sthm(@HilbertAxiom_read.thm("Ray_DEF")))
  log.attempt("Ordered_DEF", () => sthm(@HilbertAxiom_read.thm("Ordered_DEF")))
  log.attempt("InteriorAngle_DEF", () => {
    sthm(@HilbertAxiom_read.thm("InteriorAngle_DEF"))
  })
  log.attempt("InteriorTriangle_DEF", () => {
    sthm(@HilbertAxiom_read.thm("InteriorTriangle_DEF"))
  })
  log.attempt("Tetralateral_DEF", () => {
    sthm(@HilbertAxiom_read.thm("Tetralateral_DEF"))
  })
  log.attempt("Quadrilateral_DEF", () => {
    sthm(@HilbertAxiom_read.thm("Quadrilateral_DEF"))
  })
  log.attempt("ConvexQuad_DEF", () => sthm(@HilbertAxiom_read.thm("ConvexQuad_DEF")))
  log.attempt("Segment_DEF", () => sthm(@HilbertAxiom_read.thm("Segment_DEF")))
  log.attempt("SEGMENT", () => sthm(@HilbertAxiom_read.thm("SEGMENT")))
  log.attempt("SegmentOrdering_DEF", () => {
    sthm(@HilbertAxiom_read.thm("SegmentOrdering_DEF"))
  })
  log.attempt("Angle_DEF", () => sthm(@HilbertAxiom_read.thm("Angle_DEF")))
  log.attempt("ANGLE", () => sthm(@HilbertAxiom_read.thm("ANGLE")))
  log.attempt("AngleOrdering_DEF", () => {
    sthm(@HilbertAxiom_read.thm("AngleOrdering_DEF"))
  })
  log.attempt("RAY", () => sthm(@HilbertAxiom_read.thm("RAY")))
  log.attempt("TriangleCong_DEF", () => {
    sthm(@HilbertAxiom_read.thm("TriangleCong_DEF"))
  })
  log.attempt("SupplementaryAngles_DEF", () => {
    sthm(@HilbertAxiom_read.thm("SupplementaryAngles_DEF"))
  })
  log.attempt("RightAngle_DEF", () => sthm(@HilbertAxiom_read.thm("RightAngle_DEF")))
  log.attempt("PlaneComplement_DEF", () => {
    sthm(@HilbertAxiom_read.thm("PlaneComplement_DEF"))
  })
  log.attempt("CONVEX", () => sthm(@HilbertAxiom_read.thm("CONVEX")))
  log.attempt("PARALLEL", () => sthm(@HilbertAxiom_read.thm("PARALLEL")))
  log.attempt("Parallelogram_DEF", () => {
    sthm(@HilbertAxiom_read.thm("Parallelogram_DEF"))
  })
  log.attempt("InteriorCircle_DEF", () => {
    sthm(@HilbertAxiom_read.thm("InteriorCircle_DEF"))
  })
  log.attempt("I1", () => sthm(@HilbertAxiom_read.thm("I1")))
  log.attempt("I2", () => sthm(@HilbertAxiom_read.thm("I2")))
  log.attempt("I3", () => sthm(@HilbertAxiom_read.thm("I3")))
  log.attempt("B1", () => sthm(@HilbertAxiom_read.thm("B1")))
  log.attempt("B2", () => sthm(@HilbertAxiom_read.thm("B2")))
  log.attempt("B3", () => sthm(@HilbertAxiom_read.thm("B3")))
  log.attempt("B4", () => sthm(@HilbertAxiom_read.thm("B4")))
  log.attempt("C1", () => sthm(@HilbertAxiom_read.thm("C1")))
  log.attempt("C2Reflexive", () => sthm(@HilbertAxiom_read.thm("C2Reflexive")))
  log.attempt("C2Symmetric", () => sthm(@HilbertAxiom_read.thm("C2Symmetric")))
  log.attempt("C2Transitive", () => sthm(@HilbertAxiom_read.thm("C2Transitive")))
  log.attempt("C3", () => sthm(@HilbertAxiom_read.thm("C3")))
  log.attempt("C4", () => sthm(@HilbertAxiom_read.thm("C4")))
  log.attempt("C5Reflexive", () => sthm(@HilbertAxiom_read.thm("C5Reflexive")))
  log.attempt("C5Symmetric", () => sthm(@HilbertAxiom_read.thm("C5Symmetric")))
  log.attempt("C5Transitive", () => sthm(@HilbertAxiom_read.thm("C5Transitive")))
  log.attempt("C6", () => sthm(@HilbertAxiom_read.thm("C6")))
  log.attempt("IN_Interval", () => sthm(@HilbertAxiom_read.thm("IN_Interval")))
  log.attempt("IN_Ray", () => sthm(@HilbertAxiom_read.thm("IN_Ray")))
  log.attempt("IN_InteriorAngle", () => {
    sthm(@HilbertAxiom_read.thm("IN_InteriorAngle"))
  })
  log.attempt("IN_InteriorTriangle", () => {
    sthm(@HilbertAxiom_read.thm("IN_InteriorTriangle"))
  })
  log.attempt("IN_PlaneComplement", () => {
    sthm(@HilbertAxiom_read.thm("IN_PlaneComplement"))
  })
  log.attempt("IN_InteriorCircle", () => {
    sthm(@HilbertAxiom_read.thm("IN_InteriorCircle"))
  })
  log.attempt("B1'", () => sthm(@HilbertAxiom_read.thm("B1'")))
  log.attempt("B2'", () => sthm(@HilbertAxiom_read.thm("B2'")))
  log.attempt("B3'", () => sthm(@HilbertAxiom_read.thm("B3'")))
  log.attempt("B4'", () => sthm(@HilbertAxiom_read.thm("B4'")))
  log.attempt("B4''", () => sthm(@HilbertAxiom_read.thm("B4''")))
  log.attempt("DisjointOneNotOther", () => {
    sthm(@HilbertAxiom_read.thm("DisjointOneNotOther"))
  })
  log.attempt("EquivIntersectionHelp", () => {
    sthm(@HilbertAxiom_read.thm("EquivIntersectionHelp"))
  })
  log.attempt("CollinearSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("CollinearSymmetry"))
  })
  log.attempt("ExistsNewPointOnLine", () => {
    sthm(@HilbertAxiom_read.thm("ExistsNewPointOnLine"))
  })
  log.attempt("ExistsPointOffLine", () => {
    sthm(@HilbertAxiom_read.thm("ExistsPointOffLine"))
  })
  log.attempt("BetweenLinear", () => sthm(@HilbertAxiom_read.thm("BetweenLinear")))
  log.attempt("CollinearLinear", () => {
    sthm(@HilbertAxiom_read.thm("CollinearLinear"))
  })
  log.attempt("NonCollinearImpliesDistinct", () => {
    sthm(@HilbertAxiom_read.thm("NonCollinearImpliesDistinct"))
  })
  log.attempt("NonCollinearRaa", () => {
    sthm(@HilbertAxiom_read.thm("NonCollinearRaa"))
  })
  log.attempt("TwoSidesTriangle1Intersection", () => {
    sthm(@HilbertAxiom_read.thm("TwoSidesTriangle1Intersection"))
  })
  log.attempt("OriginInRay", () => sthm(@HilbertAxiom_read.thm("OriginInRay")))
  log.attempt("EndpointInRay", () => sthm(@HilbertAxiom_read.thm("EndpointInRay")))
  log.attempt("I1Uniqueness", () => sthm(@HilbertAxiom_read.thm("I1Uniqueness")))
  log.attempt("DisjointLinesImplySameSide", () => {
    sthm(@HilbertAxiom_read.thm("DisjointLinesImplySameSide"))
  })
  log.attempt("EquivIntersection", () => {
    sthm(@HilbertAxiom_read.thm("EquivIntersection"))
  })
  log.attempt("RayLine", () => sthm(@HilbertAxiom_read.thm("RayLine")))
  log.attempt("RaySameSide", () => sthm(@HilbertAxiom_read.thm("RaySameSide")))
  log.attempt("IntervalRayEZ", () => sthm(@HilbertAxiom_read.thm("IntervalRayEZ")))
  log.attempt("NoncollinearityExtendsToLine", () => {
    sthm(@HilbertAxiom_read.thm("NoncollinearityExtendsToLine"))
  })
  log.attempt("SameSideReflexive", () => {
    sthm(@HilbertAxiom_read.thm("SameSideReflexive"))
  })
  log.attempt("SameSideSymmetric", () => {
    sthm(@HilbertAxiom_read.thm("SameSideSymmetric"))
  })
  log.attempt("SameSideTransitive", () => {
    sthm(@HilbertAxiom_read.thm("SameSideTransitive"))
  })
  log.attempt("ConverseCrossbar", () => {
    sthm(@HilbertAxiom_read.thm("ConverseCrossbar"))
  })
  log.attempt("InteriorUse", () => sthm(@HilbertAxiom_read.thm("InteriorUse")))
  log.attempt("InteriorEZHelp", () => sthm(@HilbertAxiom_read.thm("InteriorEZHelp")))
  log.attempt("InteriorAngleSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("InteriorAngleSymmetry"))
  })
  log.attempt("InteriorWellDefined", () => {
    sthm(@HilbertAxiom_read.thm("InteriorWellDefined"))
  })
  log.attempt("WholeRayInterior", () => {
    sthm(@HilbertAxiom_read.thm("WholeRayInterior"))
  })
  log.attempt("AngleOrdering", () => sthm(@HilbertAxiom_read.thm("AngleOrdering")))
  log.attempt("InteriorsDisjointSupplement", () => {
    sthm(@HilbertAxiom_read.thm("InteriorsDisjointSupplement"))
  })
  log.attempt("InteriorReflectionInterior", () => {
    sthm(@HilbertAxiom_read.thm("InteriorReflectionInterior"))
  })
  log.attempt("Crossbar_THM", () => sthm(@HilbertAxiom_read.thm("Crossbar_THM")))
  log.attempt("AlternateConverseCrossbar", () => {
    sthm(@HilbertAxiom_read.thm("AlternateConverseCrossbar"))
  })
  log.attempt("InteriorOpposite", () => {
    sthm(@HilbertAxiom_read.thm("InteriorOpposite"))
  })
  log.attempt("IntervalTransitivity", () => {
    sthm(@HilbertAxiom_read.thm("IntervalTransitivity"))
  })
  log.attempt("RayWellDefinedHalfway", () => {
    sthm(@HilbertAxiom_read.thm("RayWellDefinedHalfway"))
  })
  log.attempt("RayWellDefined", () => sthm(@HilbertAxiom_read.thm("RayWellDefined")))
  log.attempt("OppositeRaysIntersect1pointHelp", () => {
    sthm(@HilbertAxiom_read.thm("OppositeRaysIntersect1pointHelp"))
  })
  log.attempt("OppositeRaysIntersect1point", () => {
    sthm(@HilbertAxiom_read.thm("OppositeRaysIntersect1point"))
  })
  log.attempt("IntervalRay", () => sthm(@HilbertAxiom_read.thm("IntervalRay")))
  log.attempt("Reverse4Order", () => sthm(@HilbertAxiom_read.thm("Reverse4Order")))
  log.attempt("TransitivityBetweennessHelp", () => {
    sthm(@HilbertAxiom_read.thm("TransitivityBetweennessHelp"))
  })
  log.attempt("TransitivityBetweenness", () => {
    sthm(@HilbertAxiom_read.thm("TransitivityBetweenness"))
  })
  log.attempt("IntervalsAreConvex", () => {
    sthm(@HilbertAxiom_read.thm("IntervalsAreConvex"))
  })
  log.attempt("TransitivityBetweennessVariant", () => {
    sthm(@HilbertAxiom_read.thm("TransitivityBetweennessVariant"))
  })
  log.attempt("Interval2sides2aLineHelp", () => {
    sthm(@HilbertAxiom_read.thm("Interval2sides2aLineHelp"))
  })
  log.attempt("Interval2sides2aLine", () => {
    sthm(@HilbertAxiom_read.thm("Interval2sides2aLine"))
  })
  log.attempt("TwosidesTriangle2aLine", () => {
    sthm(@HilbertAxiom_read.thm("TwosidesTriangle2aLine"))
  })
  log.attempt("LineUnionOf2Rays", () => {
    sthm(@HilbertAxiom_read.thm("LineUnionOf2Rays"))
  })
  log.attempt("AtMost2Sides", () => sthm(@HilbertAxiom_read.thm("AtMost2Sides")))
  log.attempt("FourPointsOrder", () => {
    sthm(@HilbertAxiom_read.thm("FourPointsOrder"))
  })
  log.attempt("HilbertAxiomRedundantByMoore", () => {
    sthm(@HilbertAxiom_read.thm("HilbertAxiomRedundantByMoore"))
  })
  log.attempt("InteriorTransitivity", () => {
    sthm(@HilbertAxiom_read.thm("InteriorTransitivity"))
  })
  log.attempt("HalfPlaneConvexNonempty", () => {
    sthm(@HilbertAxiom_read.thm("HalfPlaneConvexNonempty"))
  })
  log.attempt("PlaneSeparation", () => {
    sthm(@HilbertAxiom_read.thm("PlaneSeparation"))
  })
  log.attempt("TetralateralSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("TetralateralSymmetry"))
  })
  log.attempt("EasyEmptyIntersectionsTetralateralHelp", () => {
    sthm(@HilbertAxiom_read.thm("EasyEmptyIntersectionsTetralateralHelp"))
  })
  log.attempt("EasyEmptyIntersectionsTetralateral", () => {
    sthm(@HilbertAxiom_read.thm("EasyEmptyIntersectionsTetralateral"))
  })
  log.attempt("SegmentSameSideOppositeLine", () => {
    sthm(@HilbertAxiom_read.thm("SegmentSameSideOppositeLine"))
  })
  log.attempt("ConvexImpliesQuad", () => {
    sthm(@HilbertAxiom_read.thm("ConvexImpliesQuad"))
  })
  log.attempt("DiagonalsIntersectImpliesConvexQuad", () => {
    sthm(@HilbertAxiom_read.thm("DiagonalsIntersectImpliesConvexQuad"))
  })
  log.attempt("DoubleNotSimImpliesDiagonalsIntersect", () => {
    sthm(@HilbertAxiom_read.thm("DoubleNotSimImpliesDiagonalsIntersect"))
  })
  log.attempt("ConvexQuadImpliesDiagonalsIntersect", () => {
    sthm(@HilbertAxiom_read.thm("ConvexQuadImpliesDiagonalsIntersect"))
  })
  log.attempt("FourChoicesTetralateralHelp", () => {
    sthm(@HilbertAxiom_read.thm("FourChoicesTetralateralHelp"))
  })
  log.attempt("InteriorTriangleSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("InteriorTriangleSymmetry"))
  })
  log.attempt("FourChoicesTetralateral", () => {
    sthm(@HilbertAxiom_read.thm("FourChoicesTetralateral"))
  })
  log.attempt("QuadrilateralSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("QuadrilateralSymmetry"))
  })
  log.attempt("FiveChoicesQuadrilateral", () => {
    sthm(@HilbertAxiom_read.thm("FiveChoicesQuadrilateral"))
  })
  log.attempt("IntervalSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("IntervalSymmetry"))
  })
  log.attempt("SegmentSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("SegmentSymmetry"))
  })
  log.attempt("C1OppositeRay", () => sthm(@HilbertAxiom_read.thm("C1OppositeRay")))
  log.attempt("OrderedCongruentSegments", () => {
    sthm(@HilbertAxiom_read.thm("OrderedCongruentSegments"))
  })
  log.attempt("SegmentSubtraction", () => {
    sthm(@HilbertAxiom_read.thm("SegmentSubtraction"))
  })
  log.attempt("SegmentOrderingUse", () => {
    sthm(@HilbertAxiom_read.thm("SegmentOrderingUse"))
  })
  log.attempt("SegmentTrichotomy1", () => {
    sthm(@HilbertAxiom_read.thm("SegmentTrichotomy1"))
  })
  log.attempt("SegmentTrichotomy2", () => {
    sthm(@HilbertAxiom_read.thm("SegmentTrichotomy2"))
  })
  log.attempt("SegmentOrderTransitivity", () => {
    sthm(@HilbertAxiom_read.thm("SegmentOrderTransitivity"))
  })
  log.attempt("SegmentTrichotomy", () => {
    sthm(@HilbertAxiom_read.thm("SegmentTrichotomy"))
  })
  log.attempt("C4Uniqueness", () => sthm(@HilbertAxiom_read.thm("C4Uniqueness")))
  log.attempt("AngleSymmetry", () => sthm(@HilbertAxiom_read.thm("AngleSymmetry")))
  log.attempt("TriangleCongSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("TriangleCongSymmetry"))
  })
  log.attempt("SAS", () => sthm(@HilbertAxiom_read.thm("SAS")))
  log.attempt("ASA", () => sthm(@HilbertAxiom_read.thm("ASA")))
  log.attempt("AngleSubtraction", () => {
    sthm(@HilbertAxiom_read.thm("AngleSubtraction"))
  })
  log.attempt("OrderedCongruentAngles", () => {
    sthm(@HilbertAxiom_read.thm("OrderedCongruentAngles"))
  })
  log.attempt("AngleAddition", () => sthm(@HilbertAxiom_read.thm("AngleAddition")))
  log.attempt("AngleOrderingUse", () => {
    sthm(@HilbertAxiom_read.thm("AngleOrderingUse"))
  })
  log.attempt("AngleTrichotomy1", () => {
    sthm(@HilbertAxiom_read.thm("AngleTrichotomy1"))
  })
  log.attempt("AngleTrichotomy2", () => {
    sthm(@HilbertAxiom_read.thm("AngleTrichotomy2"))
  })
  log.attempt("AngleOrderTransitivity", () => {
    sthm(@HilbertAxiom_read.thm("AngleOrderTransitivity"))
  })
  log.attempt("AngleTrichotomy", () => {
    sthm(@HilbertAxiom_read.thm("AngleTrichotomy"))
  })
  log.attempt("SupplementExists", () => {
    sthm(@HilbertAxiom_read.thm("SupplementExists"))
  })
  log.attempt("SupplementImpliesAngle", () => {
    sthm(@HilbertAxiom_read.thm("SupplementImpliesAngle"))
  })
  log.attempt("RightImpliesAngle", () => {
    sthm(@HilbertAxiom_read.thm("RightImpliesAngle"))
  })
  log.attempt("SupplementSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("SupplementSymmetry"))
  })
  log.attempt("SupplementsCongAnglesCong", () => {
    sthm(@HilbertAxiom_read.thm("SupplementsCongAnglesCong"))
  })
  log.attempt("SupplementUnique", () => {
    sthm(@HilbertAxiom_read.thm("SupplementUnique"))
  })
  log.attempt("CongRightImpliesRight", () => {
    sthm(@HilbertAxiom_read.thm("CongRightImpliesRight"))
  })
  log.attempt("RightAnglesCongruentHelp", () => {
    sthm(@HilbertAxiom_read.thm("RightAnglesCongruentHelp"))
  })
  log.attempt("RightAnglesCongruent", () => {
    sthm(@HilbertAxiom_read.thm("RightAnglesCongruent"))
  })
  log.attempt("OppositeRightAnglesLinear", () => {
    sthm(@HilbertAxiom_read.thm("OppositeRightAnglesLinear"))
  })
  log.attempt("RightImpliesSupplRight", () => {
    sthm(@HilbertAxiom_read.thm("RightImpliesSupplRight"))
  })
  log.attempt("IsoscelesCongBaseAngles", () => {
    sthm(@HilbertAxiom_read.thm("IsoscelesCongBaseAngles"))
  })
  log.attempt("C4withC1", () => sthm(@HilbertAxiom_read.thm("C4withC1")))
  log.attempt("C4OppositeSide", () => sthm(@HilbertAxiom_read.thm("C4OppositeSide")))
  log.attempt("SSS", () => sthm(@HilbertAxiom_read.thm("SSS")))
  log.attempt("AngleBisector", () => sthm(@HilbertAxiom_read.thm("AngleBisector")))
  log.attempt("EuclidPropositionI_6", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_6"))
  })
  log.attempt("IsoscelesExists", () => {
    sthm(@HilbertAxiom_read.thm("IsoscelesExists"))
  })
  log.attempt("MidpointExists", () => sthm(@HilbertAxiom_read.thm("MidpointExists")))
  log.attempt("EuclidPropositionI_7short", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_7short"))
  })
  log.attempt("EuclidPropositionI_7Help", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_7Help"))
  })
  log.attempt("EuclidPropositionI_7", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_7"))
  })
  log.attempt("EuclidPropositionI_11", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_11"))
  })
  log.attempt("DropPerpendicularToLine", () => {
    sthm(@HilbertAxiom_read.thm("DropPerpendicularToLine"))
  })
  log.attempt("EuclidPropositionI_14", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_14"))
  })
  log.attempt("VerticalAnglesCong", () => {
    sthm(@HilbertAxiom_read.thm("VerticalAnglesCong"))
  })
  log.attempt("EuclidPropositionI_16", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_16"))
  })
  log.attempt("ExteriorAngle", () => sthm(@HilbertAxiom_read.thm("ExteriorAngle")))
  log.attempt("EuclidPropositionI_17", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_17"))
  })
  log.attempt("EuclidPropositionI_18", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_18"))
  })
  log.attempt("EuclidPropositionI_19", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_19"))
  })
  log.attempt("EuclidPropositionI_20", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_20"))
  })
  log.attempt("EuclidPropositionI_21", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_21"))
  })
  log.attempt("AngleTrichotomy3", () => {
    sthm(@HilbertAxiom_read.thm("AngleTrichotomy3"))
  })
  log.attempt("InteriorCircleConvexHelp", () => {
    sthm(@HilbertAxiom_read.thm("InteriorCircleConvexHelp"))
  })
  log.attempt("InteriorCircleConvex", () => {
    sthm(@HilbertAxiom_read.thm("InteriorCircleConvex"))
  })
  log.attempt("SegmentTrichotomy3", () => {
    sthm(@HilbertAxiom_read.thm("SegmentTrichotomy3"))
  })
  log.attempt("EuclidPropositionI_24Help", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_24Help"))
  })
  log.attempt("EuclidPropositionI_24", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_24"))
  })
  log.attempt("EuclidPropositionI_25", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_25"))
  })
  log.attempt("AAS", () => sthm(@HilbertAxiom_read.thm("AAS")))
  log.attempt("ParallelSymmetry", () => {
    sthm(@HilbertAxiom_read.thm("ParallelSymmetry"))
  })
  log.attempt("AlternateInteriorAngles", () => {
    sthm(@HilbertAxiom_read.thm("AlternateInteriorAngles"))
  })
  log.attempt("EuclidPropositionI_28", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_28"))
  })
  log.attempt("OppositeSidesCongImpliesParallelogram", () => {
    sthm(@HilbertAxiom_read.thm("OppositeSidesCongImpliesParallelogram"))
  })
  log.attempt("OppositeAnglesCongImpliesParallelogramHelp", () => {
    sthm(@HilbertAxiom_read.thm("OppositeAnglesCongImpliesParallelogramHelp"))
  })
  log.attempt("OppositeAnglesCongImpliesParallelogram", () => {
    sthm(@HilbertAxiom_read.thm("OppositeAnglesCongImpliesParallelogram"))
  })
  log.attempt("P", () => sthm(@HilbertAxiom_read.thm("P")))
  log.attempt("AMa", () => sthm(@HilbertAxiom_read.thm("AMa")))
  log.attempt("AMb", () => sthm(@HilbertAxiom_read.thm("AMb")))
  log.attempt("AMc", () => sthm(@HilbertAxiom_read.thm("AMc")))
  log.attempt("AMd", () => sthm(@HilbertAxiom_read.thm("AMd")))
  log.attempt("ConverseAlternateInteriorAngles", () => {
    sthm(@HilbertAxiom_read.thm("ConverseAlternateInteriorAngles"))
  })
  log.attempt("HilbertTriangleSum", () => {
    sthm(@HilbertAxiom_read.thm("HilbertTriangleSum"))
  })
  log.attempt("EuclidPropositionI_13", () => {
    sthm(@HilbertAxiom_read.thm("EuclidPropositionI_13"))
  })
  log.attempt("TriangleSum", () => sthm(@HilbertAxiom_read.thm("TriangleSum")))
  log.attempt("CircleConvex2_THM", () => {
    sthm(@HilbertAxiom_read.thm("CircleConvex2_THM"))
  })
  // END generated theorem list
  let tm = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).to_array().join(" ")
  })
  log.attempt("constants", () => {
    @kernel.constants().map(c => c.0).to_array().join(" ")
  })
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  // END EXTRA
  log.attempt("counter_tyvar", () => stm(tm("(zz_counter : _)")))
  log.attempt("counter_genvar", () => stm(@basics.genvar(@kernel.bool_ty)))
  log.attempt("axioms", () => @kernel.axioms().map(sthm).to_array().join("\n"))
  inspect(
    @testkit.normalize_times(log.contents()),
    content=(
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Warning: inventing type variables
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 5
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 5
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..3..7..15..26..54..86..136..solved at 208
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..4..solved at 10
      #|0..0..1..4..9..solved at 21
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..6..11..22..38..70..solved at 116
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..11..22..41..76..solved at 108
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..11..solved at 22
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..5..13..solved at 26
      #|0..0..1..5..13..solved at 26
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..3..solved at 9
      #|0..0..1..2..5..9..15..29..44..68..142..260..solved at 420
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..14..35..62..solved at 73
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..14..35..62..solved at 73
      #|0..0..solved at 2
      #|0..0..2..12..solved at 18
      #|0..0..1..5..13..27..solved at 33
      #|0..0..1..5..11..22..49..95..171..305..solved at 319
      #|0..0..1..4..10..20..34..56..88..130..180..238..304..378..468..574..696..850..1032..1258..1520..1834..2228..2782..3536..4510..5728..7250..8852..10582..12504..14450..16716..19194..22436..26450..31796..solved at 33408
      #|0..0..3..13..37..solved at 48
      #|0..0..3..solved at 8
      #|0..0..2..8..solved at 23
      #|0..0..solved at 2
      #|0..0..0..1..3..5..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..1..2..3..7..13..21..solved at 31
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..solved at 11
      #|0..0..2..7..19..39..74..156..solved at 223
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 3
      #|Searching with limit 4
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|0..0..1..4..solved at 10
      #|0..0..2..8..31..79..254..629..1685..solved at 3183
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..4..13..29..74..solved at 99
      #|0..0..1..4..19..49..130..solved at 165
      #|0..0..3..10..29..63..170..solved at 283
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 7
      #|0..0..2..4..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..8..solved at 17
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..6..12..solved at 24
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..7..16..32..solved at 45
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..6..15..solved at 21
      #|0..0..2..6..15..57..160..883..4135..solved at 8792
      #|0..0..1..2..7..15..43..86..233..456..solved at 886
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..11..38..157..solved at 291
      #|0..0..2..11..solved at 16
      #|0..0..2..10..39..151..solved at 158
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..1..3..6..13..28..55..102..solved at 169
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..6..14..solved at 19
      #|0..0..2..solved at 5
      #|0..0..2..6..13..45..solved at 52
      #|0..0..2..solved at 5
      #|0..0..2..6..18..42..solved at 52
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 8
      #|0..0..1..3..5..10..19..31..52..solved at 74
      #|0..0..2..4..10..24..solved at 34
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..7..solved at 11
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..8..solved at 12
      #|0..0..2..6..17..solved at 25
      #|0..0..2..solved at 5
      #|0..0..2..4..11..34..77..165..solved at 194
      #|0..0..1..2..solved at 7
      #|0..0..1..2..7..solved at 13
      #|0..0..2..solved at 6
      #|0..0..2..5..11..22..40..solved at 53
      #|0..0..1..solved at 4
      #|0..0..3..6..14..32..57..102..188..solved at 204
      #|0..0..3..6..22..41..72..122..175..248..386..solved at 407
      #|0..0..1..2..6..11..19..32..45..60..solved at 73
      #|0..0..1..2..6..11..19..32..45..60..solved at 73
      #|0..0..1..3..6..15..34..67..132..266..solved at 510
      #|0..0..1..3..6..13..29..59..110..solved at 162
      #|0..0..1..3..6..15..34..68..130..solved at 182
      #|0..0..1..3..6..15..34..67..132..266..solved at 510
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..3..10..solved at 15
      #|0..0..3..10..solved at 14
      #|0..0..solved at 3
      #|0..0..2..6..21..solved at 27
      #|0..0..solved at 2
      #|0..0..2..6..21..69..246..solved at 261
      #|0..0..2..8..solved at 14
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..5..solved at 17
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..5..16..32..solved at 40
      #|0..0..1..5..18..37..solved at 48
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..5..solved at 17
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..14..66..287..1310..solved at 1325
      #|0..0..solved at 3
      #|0..0..2..5..16..72..302..solved at 311
      #|0..0..1..2..3..7..12..17..23..29..35..solved at 84
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..7..solved at 21
      #|0..0..2..4..solved at 10
      #|0..0..0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..14..37..solved at 59
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..6..18..31..solved at 38
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..4..10..solved at 18
      #|0..0..1..5..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..32..55..112..263..solved at 489
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..7..14..22..33..57..84..141..221..305..441..638..849..solved at 1042
      #|0..0..0..1..2..3..4..5..6..11..16..21..40..59..78..103..128..153..192..231..270..358..446..534..650..766..882..1036..1190..1344..solved at 3172
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..2..5..8..25..57..89..solved at 97
      #|0..0..0..1..5..10..solved at 15
      #|0..0..0..0..2..5..8..25..57..89..solved at 97
      #|0..0..solved at 2
      #|0..0..2..10..25..solved at 35
      #|0..0..0..1..4..7..solved at 12
      #|0..0..solved at 2
      #|0..0..0..3..6..9..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..8..solved at 13
      #|0..0..solved at 3
      #|0..0..2..4..8..solved at 13
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..10..25..solved at 35
      #|0..0..solved at 2
      #|0..0..1..3..11..solved at 20
      #|0..0..1..2..4..12..24..45..78..125..solved at 140
      #|0..0..0..2..7..solved at 12
      #|0..0..1..3..13..29..63..128..226..388..642..977..1459..2097..3319..solved at 3649
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..4..15..41..98..211..420..solved at 656
      #|0..0..1..2..5..9..17..33..55..97..162..262..411..solved at 543
      #|0..0..1..6..23..68..172..410..880..solved at 911
      #|0..0..0..1..4..7..solved at 16
      #|0..0..2..8..24..54..solved at 69
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..8..solved at 12
      #|0..0..2..8..solved at 13
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..4..5..6..solved at 13
      #|0..0..0..1..2..3..4..5..6..9..12..15..solved at 28
      #|0..0..1..2..9..27..54..solved at 63
      #|0..0..0..0..4..11..21..solved at 31
      #|0..0..0..2..5..18..49..94..177..301..448..682..998..1426..2070..3047..4168..6085..8572..solved at 9229
      #|0..0..solved at 2
      #|0..0..3..7..20..54..150..solved at 180
      #|0..0..solved at 2
      #|0..0..2..6..solved at 13
      #|0..0..1..3..solved at 7
      #|0..0..1..3..solved at 8
      #|0..0..2..6..solved at 14
      #|0..0..1..3..solved at 8
      #|0..0..2..4..solved at 11
      #|0..0..5..12..39..solved at 71
      #|0..0..4..10..30..solved at 55
      #|0..0..5..13..38..solved at 66
      #|0..0..4..10..31..solved at 57
      #|0..0..3..6..19..35..60..118..solved at 270
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..5..15..51..120..259..solved at 434
      #|0..0..1..5..15..51..120..259..solved at 394
      #|0..0..1..4..13..31..solved at 37
      #|0..0..1..2..solved at 6
      #|0..0..1..5..15..51..120..259..solved at 394
      #|0..0..1..5..15..51..120..259..solved at 434
      #|0..0..1..4..12..28..58..118..solved at 128
      #|0..0..2..9..28..85..206..492..solved at 618
      #|0..0..2..9..28..94..222..491..1165..solved at 1499
      #|0..0..2..9..28..94..223..491..1149..solved at 1472
      #|0..0..2..10..28..82..204..solved at 236
      #|0..0..1..4..11..43..116..246..648..1354..solved at 1611
      #|0..0..solved at 2
      #|0..0..1..5..15..51..120..259..solved at 434
      #|0..0..1..5..15..51..120..259..solved at 394
      #|0..0..1..4..13..31..solved at 37
      #|0..0..2..7..24..55..104..223..440..827..1504..solved at 1616
      #|0..0..2..7..24..65..133..290..574..solved at 904
      #|0..0..2..7..24..65..134..294..583..solved at 913
      #|0..0..2..8..25..52..110..solved at 145
      #|0..0..1..2..7..13..26..50..83..132..216..308..447..705..1020..1530..2268..3184..4455..6310..solved at 8365
      #|0..0..1..3..9..17..43..86..154..300..472..714..1138..1664..2466..4129..6181..solved at 6305
      #|0..0..2..7..20..49..89..185..solved at 215
      #|0..0..1..2..7..17..34..70..132..223..396..solved at 427
      #|0..0..1..2..6..12..23..46..74..119..197..285..418..630..886..solved at 1210
      #|0..0..2..8..24..solved at 32
      #|0..0..2..7..24..61..134..280..548..1144..solved at 1169
      #|0..0..3..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..8..18..solved at 48
      #|0..0..1..2..8..18..solved at 55
      #|0..0..1..2..10..24..118..279..1321..3190..solved at 4661
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..12..28..51..solved at 84
      #|0..0..1..2..6..12..28..57..solved at 90
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..8..18..68..147..solved at 443
      #|0..0..1..2..8..18..67..146..solved at 427
      #|0..0..1..2..8..18..solved at 55
      #|0..0..1..2..8..18..solved at 48
      #|0..0..1..2..7..14..solved at 23
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..3..12..31..100..solved at 139
      #|0..0..1..2..solved at 8
      #|0..0..1..2..6..13..29..solved at 39
      #|0..0..1..2..6..12..28..51..solved at 80
      #|0..0..1..2..6..13..29..solved at 39
      #|0..0..1..2..6..12..28..51..solved at 80
      #|0..0..1..2..7..15..35..77..161..solved at 177
      #|0..0..1..2..6..12..28..51..104..192..solved at 349
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..solved at 9
      #|0..0..1..2..9..20..73..154..solved at 284
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..1..2..9..20..73..154..solved at 229
      #|0..0..1..2..8..18..65..140..472..992..solved at 2047
      #|0..0..0..1..2..3..4..5..6..solved at 20
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..10..20..52..96..204..356..638..1042..1916..3036..solved at 4498
      #|0..0..1..2..7..16..42..78..161..285..685..solved at 954
      #|0..0..1..2..7..16..42..78..160..281..solved at 672
      #|0..0..2..4..11..21..59..116..239..426..800..1336..solved at 1840
      #|0..0..1..2..7..16..45..86..174..312..724..solved at 772
      #|0..0..1..2..7..16..44..84..168..solved at 185
      #|0..0..2..4..11..21..59..116..239..426..solved at 540
      #|0..0..1..2..7..18..46..solved at 77
      #|0..0..1..2..7..18..47..92..185..solved at 281
      #|0..0..2..4..12..22..solved at 41
      #|0..0..1..2..7..solved at 21
      #|0..0..1..2..7..solved at 18
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..6..13..30..solved at 70
      #|0..0..1..2..6..13..30..solved at 70
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..11..solved at 22
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..32..55..112..263..solved at 489
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..solved at 26
      #|0..0..2..4..solved at 9
      #|0..0..2..4..solved at 9
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 13
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..3..solved at 9
      #|0..0..1..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..10..20..40..solved at 67
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..solved at 7
      #|0..0..1..5..9..19..44..73..solved at 80
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..7..solved at 17
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..5..7..9..13..solved at 22
      #|0..0..1..2..3..5..7..9..13..solved at 22
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..solved at 56
      #|0..0..solved at 2
      #|0..0..2..6..17..43..98..solved at 116
      #|0..0..3..8..16..solved at 33
      #|0..0..3..8..16..solved at 35
      #|0..0..solved at 2
      #|0..0..3..8..16..solved at 35
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..4..10..22..75..155..solved at 209
      #|0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 9
      #|0..0..1..3..6..22..49..93..169..273..405..601..837..1131..1577..2127..solved at 2538
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..4..6..solved at 25
      #|0..0..2..4..6..solved at 18
      #|0..0..1..2..3..14..solved at 25
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..13..29..solved at 50
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|0..0..1..2..3..10..solved at 16
      #|0..0..1..3..6..12..solved at 21
      #|0..0..1..3..6..16..solved at 33
      #|0..0..1..4..10..23..48..94..solved at 172
      #|0..0..1..4..8..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..5..19..42..solved at 59
      #|0..0..1..3..6..16..37..70..121..205..325..solved at 432
      #|0..0..1..2..solved at 6
      #|Searching with limit 0
      #|Searching with limit 1
      #|Searching with limit 2
      #|0..0..1..4..8..solved at 17
      #|0..0..1..4..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..3..8..15..solved at 20
      #|0..0..3..12..23..40..63..solved at 72
      #|0..0..3..6..18..34..61..94..145..206..solved at 249
      #|0..0..3..14..36..111..307..901..solved at 935
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..14..35..62..solved at 73
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..19..44..solved at 81
      #|0..0..solved at 2
      #|0..0..1..3..9..25..64..166..437..1159..3190..solved at 4411
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..19..44..112..275..694..solved at 932
      #|0..0..1..3..8..19..40..85..174..348..696..1556..3482..solved at 6840
      #|0..0..1..2..6..12..28..solved at 55
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..6..11..19..36..53..76..121..solved at 164
      #|0..0..3..solved at 9
      #|0..0..1..7..solved at 12
      #|0..0..1..5..12..24..solved at 30
      #|0..0..1..5..12..23..solved at 30
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..6..17..34..81..solved at 102
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..9..solved at 16
      #|0..0..0..2..solved at 6
      #|0..0..2..6..16..solved at 22
      #|0..0..1..2..5..15..28..59..solved at 68
      #|0..0..1..2..4..10..19..solved at 27
      #|0..0..1..2..5..solved at 10
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 13
      #|0..0..2..4..11..32..75..solved at 142
      #|0..0..2..4..12..33..75..solved at 143
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..17..34..solved at 61
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..18..35..solved at 63
      #|0..0..1..2..solved at 6
      #|0..0..2..4..10..18..34..76..138..336..872..2366..solved at 5076
      #|CPU time (user): <t>
      #|0..0..1..2..7..14..37..72..174..325..solved at 392
      #|0..0..2..solved at 5
      #|0..0..1..2..6..11..21..34..52..73..solved at 103
      #|0..0..1..2..3..11..21..solved at 28
      #|0..0..1..2..3..11..21..solved at 28
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..8..17..30..solved at 47
      #|0..0..solved at 3
      #|0..0..2..4..8..solved at 15
      #|0..0..1..2..6..14..39..solved at 73
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..3..solved at 8
      #|0..0..1..3..9..solved at 15
      #|0..0..1..2..5..11..20..solved at 29
      #|0..0..1..2..5..15..29..solved at 49
      #|0..0..1..2..7..19..41..79..146..solved at 200
      #|0..0..1..2..7..19..41..solved at 77
      #|0..0..1..2..7..19..41..79..146..solved at 175
      #|0..0..1..2..7..19..41..solved at 68
      #|0..0..1..2..9..23..64..133..315..solved at 511
      #|0..0..1..2..9..23..64..solved at 116
      #|0..0..1..2..9..23..64..133..315..solved at 415
      #|0..0..1..2..9..23..64..solved at 116
      #|0..0..2..9..solved at 14
      #|0..0..2..9..20..40..87..solved at 94
      #|0..0..2..8..18..34..73..solved at 91
      #|0..0..1..5..12..23..solved at 29
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..solved at 8
      #|0..0..3..6..solved at 13
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..1..4..9..17..solved at 23
      #|0..0..1..4..solved at 9
      #|0..0..1..5..10..18..solved at 24
      #|0..0..1..5..solved at 10
      #|0..0..1..2..solved at 6
      #|0..0..2..5..solved at 10
      #|0..0..1..2..solved at 8
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..47..81..143..solved at 159
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..49..85..149..solved at 165
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..45..77..137..solved at 218
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..47..81..143..solved at 224
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..49..85..149..solved at 230
      #|0..0..1..2..3..7..14..25..51..89..155..solved at 171
      #|0..0..1..2..7..14..33..62..solved at 116
      #|0..0..1..2..3..7..14..25..47..81..143..solved at 224
      #|0..0..1..2..3..7..14..25..49..85..149..solved at 165
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..2..11..34..84..193..424..970..solved at 1151
      #|0..0..1..2..3..8..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..2..4..solved at 11
      #|0..0..0..3..solved at 8
      #|0..0..1..7..18..45..solved at 68
      #|0..0..1..5..12..31..92..191..solved at 234
      #|0..0..1..2..3..11..21..31..63..101..139..solved at 265
      #|0..0..2..9..20..50..124..264..solved at 287
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..48..solved at 81
      #|0..0..1..5..13..27..solved at 33
      #|0..0..1..5..11..22..49..95..171..305..solved at 319
      #|0..0..1..4..10..20..34..56..88..130..180..238..304..378..468..574..696..850..1032..1258..1520..1834..2228..2782..3536..4510..5728..7250..8852..10582..12504..14450..16716..19194..22436..26450..31796..solved at 33408
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..14..29..solved at 43
      #|0..0..1..2..8..16..37..solved at 58
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..8..16..solved at 25
      #|0..0..1..solved at 4
      #|0..0..1..4..9..19..41..75..solved at 84
      #|0..0..1..5..12..solved at 17
      #|0..0..1..solved at 5
      #|0..0..1..4..11..solved at 16
      #|0..0..1..solved at 5
      #|0..0..1..3..8..22..54..118..267..565..1172..solved at 1415
      #|0..0..solved at 2
      #|0..0..1..4..9..21..50..101..195..398..788..1469..solved at 1634
      #|0..0..1..2..3..7..13..21..solved at 29
      #|0..0..1..4..10..25..53..111..256..493..871..1565..2714..4572..7748..12991..solved at 20439
      #|0..0..1..2..3..7..12..17..solved at 25
      #|0..0..1..2..6..11..18..37..59..96..158..229..326..solved at 350
      #|0..0..1..2..5..9..15..30..47..76..solved at 158
      #|0..0..1..2..3..7..13..21..solved at 30
      #|0..0..1..2..4..9..15..21..35..solved at 48
      #|0..0..3..solved at 6
      #|0..0..1..4..12..53..156..809..solved at 3536
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 5 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 5 critical pairs
      #|6 basis elements and 4 critical pairs
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..32..53..96..175..solved at 250
      #|0..0..2..4..10..20..38..solved at 58
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..5..13..27..solved at 33
      #|0..0..1..5..11..22..49..95..171..305..solved at 319
      #|0..0..1..4..10..20..34..56..88..130..180..238..304..378..468..574..696..850..1032..1258..1520..1834..2228..2782..3536..4510..5728..7250..8852..10582..12504..14450..16716..19194..22436..26450..31796..solved at 33408
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..5..solved at 9
      #|0..0..1..2..5..8..solved at 14
      #|0..0..2..5..11..23..42..71..111..171..262..solved at 304
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..4..6..14..30..53..152..368..solved at 435
      #|Warning: inventing type variables
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..solved at 13
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..5..14..48..solved at 54
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..12..37..73..solved at 91
      #|0..0..1..2..5..10..solved at 19
      #|0..0..1..2..5..11..27..50..solved at 62
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..2..5..11..solved at 16
      #|0..0..1..2..4..solved at 10
      #|0..0..1..2..4..solved at 9
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..5..9..22..solved at 37
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..2..4..10..23..42..83..solved at 141
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 2 critical pairs
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 3 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|6 basis elements and 0 critical pairs
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 6 critical pairs
      #|5 basis elements and 5 critical pairs
      #|6 basis elements and 8 critical pairs
      #|6 basis elements and 7 critical pairs
      #|6 basis elements and 6 critical pairs
      #|7 basis elements and 10 critical pairs
      #|7 basis elements and 9 critical pairs
      #|7 basis elements and 8 critical pairs
      #|7 basis elements and 7 critical pairs
      #|7 basis elements and 6 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|7 basis elements and 3 critical pairs
      #|7 basis elements and 2 critical pairs
      #|7 basis elements and 1 critical pairs
      #|7 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 3 critical pairs
      #|5 basis elements and 2 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..5..solved at 13
      #|0..0..1..2..5..solved at 13
      #|0..0..1..4..11..25..54..solved at 82
      #|0..0..1..4..solved at 12
      #|1 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|0..0..0..2..6..solved at 11
      #|0..0..0..2..6..solved at 11
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..2..7..12..27..solved at 38
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..1..2..solved at 6
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..solved at 4
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 2 critical pairs
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 6 critical pairs
      #|6 basis elements and 5 critical pairs
      #|6 basis elements and 4 critical pairs
      #|7 basis elements and 5 critical pairs
      #|8 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..solved at 4
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 7 critical pairs
      #|7 basis elements and 10 critical pairs
      #|7 basis elements and 9 critical pairs
      #|8 basis elements and 12 critical pairs
      #|9 basis elements and 17 critical pairs
      #|10 basis elements and 21 critical pairs
      #|10 basis elements and 20 critical pairs
      #|10 basis elements and 19 critical pairs
      #|11 basis elements and 26 critical pairs
      #|11 basis elements and 25 critical pairs
      #|11 basis elements and 24 critical pairs
      #|11 basis elements and 23 critical pairs
      #|12 basis elements and 27 critical pairs
      #|12 basis elements and 26 critical pairs
      #|13 basis elements and 33 critical pairs
      #|13 basis elements and 32 critical pairs
      #|13 basis elements and 31 critical pairs
      #|13 basis elements and 30 critical pairs
      #|13 basis elements and 29 critical pairs
      #|14 basis elements and 37 critical pairs
      #|14 basis elements and 36 critical pairs
      #|14 basis elements and 35 critical pairs
      #|14 basis elements and 34 critical pairs
      #|14 basis elements and 33 critical pairs
      #|14 basis elements and 32 critical pairs
      #|14 basis elements and 31 critical pairs
      #|14 basis elements and 30 critical pairs
      #|15 basis elements and 37 critical pairs
      #|16 basis elements and 46 critical pairs
      #|16 basis elements and 45 critical pairs
      #|17 basis elements and 54 critical pairs
      #|17 basis elements and 53 critical pairs
      #|17 basis elements and 52 critical pairs
      #|17 basis elements and 51 critical pairs
      #|17 basis elements and 50 critical pairs
      #|17 basis elements and 49 critical pairs
      #|17 basis elements and 48 critical pairs
      #|17 basis elements and 47 critical pairs
      #|17 basis elements and 46 critical pairs
      #|17 basis elements and 45 critical pairs
      #|17 basis elements and 44 critical pairs
      #|17 basis elements and 43 critical pairs
      #|17 basis elements and 42 critical pairs
      #|17 basis elements and 41 critical pairs
      #|17 basis elements and 40 critical pairs
      #|17 basis elements and 39 critical pairs
      #|17 basis elements and 38 critical pairs
      #|17 basis elements and 37 critical pairs
      #|17 basis elements and 36 critical pairs
      #|17 basis elements and 35 critical pairs
      #|17 basis elements and 34 critical pairs
      #|17 basis elements and 33 critical pairs
      #|17 basis elements and 32 critical pairs
      #|17 basis elements and 31 critical pairs
      #|17 basis elements and 30 critical pairs
      #|17 basis elements and 29 critical pairs
      #|17 basis elements and 28 critical pairs
      #|17 basis elements and 27 critical pairs
      #|17 basis elements and 26 critical pairs
      #|17 basis elements and 25 critical pairs
      #|17 basis elements and 24 critical pairs
      #|17 basis elements and 23 critical pairs
      #|17 basis elements and 22 critical pairs
      #|17 basis elements and 21 critical pairs
      #|17 basis elements and 20 critical pairs
      #|17 basis elements and 19 critical pairs
      #|17 basis elements and 18 critical pairs
      #|17 basis elements and 17 critical pairs
      #|17 basis elements and 16 critical pairs
      #|17 basis elements and 15 critical pairs
      #|17 basis elements and 14 critical pairs
      #|17 basis elements and 13 critical pairs
      #|17 basis elements and 12 critical pairs
      #|17 basis elements and 11 critical pairs
      #|17 basis elements and 10 critical pairs
      #|17 basis elements and 9 critical pairs
      #|17 basis elements and 8 critical pairs
      #|17 basis elements and 7 critical pairs
      #|17 basis elements and 6 critical pairs
      #|17 basis elements and 5 critical pairs
      #|17 basis elements and 4 critical pairs
      #|17 basis elements and 3 critical pairs
      #|17 basis elements and 2 critical pairs
      #|17 basis elements and 1 critical pairs
      #|17 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|5 basis elements and 4 critical pairs
      #|6 basis elements and 7 critical pairs
      #|7 basis elements and 10 critical pairs
      #|7 basis elements and 9 critical pairs
      #|8 basis elements and 14 critical pairs
      #|9 basis elements and 20 critical pairs
      #|10 basis elements and 26 critical pairs
      #|10 basis elements and 25 critical pairs
      #|11 basis elements and 31 critical pairs
      #|12 basis elements and 35 critical pairs
      #|12 basis elements and 34 critical pairs
      #|13 basis elements and 41 critical pairs
      #|13 basis elements and 40 critical pairs
      #|13 basis elements and 39 critical pairs
      #|14 basis elements and 48 critical pairs
      #|14 basis elements and 47 critical pairs
      #|14 basis elements and 46 critical pairs
      #|14 basis elements and 45 critical pairs
      #|14 basis elements and 44 critical pairs
      #|14 basis elements and 43 critical pairs
      #|14 basis elements and 42 critical pairs
      #|15 basis elements and 51 critical pairs
      #|15 basis elements and 50 critical pairs
      #|15 basis elements and 49 critical pairs
      #|16 basis elements and 60 critical pairs
      #|16 basis elements and 59 critical pairs
      #|16 basis elements and 58 critical pairs
      #|16 basis elements and 57 critical pairs
      #|16 basis elements and 56 critical pairs
      #|16 basis elements and 55 critical pairs
      #|16 basis elements and 54 critical pairs
      #|17 basis elements and 67 critical pairs
      #|18 basis elements and 80 critical pairs
      #|19 basis elements and 90 critical pairs
      #|19 basis elements and 89 critical pairs
      #|20 basis elements and 99 critical pairs
      #|20 basis elements and 98 critical pairs
      #|20 basis elements and 97 critical pairs
      #|20 basis elements and 96 critical pairs
      #|20 basis elements and 95 critical pairs
      #|20 basis elements and 94 critical pairs
      #|20 basis elements and 93 critical pairs
      #|20 basis elements and 92 critical pairs
      #|20 basis elements and 91 critical pairs
      #|20 basis elements and 90 critical pairs
      #|20 basis elements and 89 critical pairs
      #|20 basis elements and 88 critical pairs
      #|20 basis elements and 87 critical pairs
      #|20 basis elements and 86 critical pairs
      #|20 basis elements and 85 critical pairs
      #|20 basis elements and 84 critical pairs
      #|20 basis elements and 83 critical pairs
      #|20 basis elements and 82 critical pairs
      #|20 basis elements and 81 critical pairs
      #|20 basis elements and 80 critical pairs
      #|20 basis elements and 79 critical pairs
      #|20 basis elements and 78 critical pairs
      #|20 basis elements and 77 critical pairs
      #|20 basis elements and 76 critical pairs
      #|20 basis elements and 75 critical pairs
      #|20 basis elements and 74 critical pairs
      #|20 basis elements and 73 critical pairs
      #|20 basis elements and 72 critical pairs
      #|20 basis elements and 71 critical pairs
      #|20 basis elements and 70 critical pairs
      #|20 basis elements and 69 critical pairs
      #|20 basis elements and 68 critical pairs
      #|20 basis elements and 67 critical pairs
      #|20 basis elements and 66 critical pairs
      #|20 basis elements and 65 critical pairs
      #|20 basis elements and 64 critical pairs
      #|20 basis elements and 63 critical pairs
      #|21 basis elements and 75 critical pairs
      #|22 basis elements and 88 critical pairs
      #|22 basis elements and 87 critical pairs
      #|22 basis elements and 86 critical pairs
      #|22 basis elements and 85 critical pairs
      #|22 basis elements and 84 critical pairs
      #|22 basis elements and 83 critical pairs
      #|22 basis elements and 82 critical pairs
      #|22 basis elements and 81 critical pairs
      #|22 basis elements and 80 critical pairs
      #|22 basis elements and 79 critical pairs
      #|22 basis elements and 78 critical pairs
      #|23 basis elements and 91 critical pairs
      #|23 basis elements and 90 critical pairs
      #|23 basis elements and 89 critical pairs
      #|23 basis elements and 88 critical pairs
      #|23 basis elements and 87 critical pairs
      #|23 basis elements and 86 critical pairs
      #|23 basis elements and 85 critical pairs
      #|23 basis elements and 84 critical pairs
      #|23 basis elements and 83 critical pairs
      #|23 basis elements and 82 critical pairs
      #|23 basis elements and 81 critical pairs
      #|23 basis elements and 80 critical pairs
      #|23 basis elements and 79 critical pairs
      #|23 basis elements and 78 critical pairs
      #|23 basis elements and 77 critical pairs
      #|23 basis elements and 76 critical pairs
      #|23 basis elements and 75 critical pairs
      #|23 basis elements and 74 critical pairs
      #|23 basis elements and 73 critical pairs
      #|23 basis elements and 72 critical pairs
      #|23 basis elements and 71 critical pairs
      #|23 basis elements and 70 critical pairs
      #|23 basis elements and 69 critical pairs
      #|23 basis elements and 68 critical pairs
      #|23 basis elements and 67 critical pairs
      #|23 basis elements and 66 critical pairs
      #|23 basis elements and 65 critical pairs
      #|23 basis elements and 64 critical pairs
      #|23 basis elements and 63 critical pairs
      #|23 basis elements and 62 critical pairs
      #|23 basis elements and 61 critical pairs
      #|23 basis elements and 60 critical pairs
      #|23 basis elements and 59 critical pairs
      #|23 basis elements and 58 critical pairs
      #|23 basis elements and 57 critical pairs
      #|23 basis elements and 56 critical pairs
      #|23 basis elements and 55 critical pairs
      #|23 basis elements and 54 critical pairs
      #|23 basis elements and 53 critical pairs
      #|23 basis elements and 52 critical pairs
      #|23 basis elements and 51 critical pairs
      #|23 basis elements and 50 critical pairs
      #|23 basis elements and 49 critical pairs
      #|23 basis elements and 48 critical pairs
      #|23 basis elements and 47 critical pairs
      #|23 basis elements and 46 critical pairs
      #|23 basis elements and 45 critical pairs
      #|23 basis elements and 44 critical pairs
      #|23 basis elements and 43 critical pairs
      #|23 basis elements and 42 critical pairs
      #|23 basis elements and 41 critical pairs
      #|23 basis elements and 40 critical pairs
      #|23 basis elements and 39 critical pairs
      #|23 basis elements and 38 critical pairs
      #|23 basis elements and 37 critical pairs
      #|23 basis elements and 36 critical pairs
      #|23 basis elements and 35 critical pairs
      #|23 basis elements and 34 critical pairs
      #|23 basis elements and 33 critical pairs
      #|23 basis elements and 32 critical pairs
      #|23 basis elements and 31 critical pairs
      #|23 basis elements and 30 critical pairs
      #|23 basis elements and 29 critical pairs
      #|23 basis elements and 28 critical pairs
      #|23 basis elements and 27 critical pairs
      #|23 basis elements and 26 critical pairs
      #|23 basis elements and 25 critical pairs
      #|23 basis elements and 24 critical pairs
      #|23 basis elements and 23 critical pairs
      #|23 basis elements and 22 critical pairs
      #|23 basis elements and 21 critical pairs
      #|23 basis elements and 20 critical pairs
      #|23 basis elements and 19 critical pairs
      #|23 basis elements and 18 critical pairs
      #|23 basis elements and 17 critical pairs
      #|23 basis elements and 16 critical pairs
      #|23 basis elements and 15 critical pairs
      #|23 basis elements and 14 critical pairs
      #|23 basis elements and 13 critical pairs
      #|23 basis elements and 12 critical pairs
      #|23 basis elements and 11 critical pairs
      #|23 basis elements and 10 critical pairs
      #|23 basis elements and 9 critical pairs
      #|23 basis elements and 8 critical pairs
      #|23 basis elements and 7 critical pairs
      #|23 basis elements and 6 critical pairs
      #|23 basis elements and 5 critical pairs
      #|23 basis elements and 4 critical pairs
      #|23 basis elements and 3 critical pairs
      #|23 basis elements and 2 critical pairs
      #|23 basis elements and 1 critical pairs
      #|23 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|6 basis elements and 5 critical pairs
      #|7 basis elements and 7 critical pairs
      #|8 basis elements and 10 critical pairs
      #|9 basis elements and 14 critical pairs
      #|10 basis elements and 19 critical pairs
      #|10 basis elements and 18 critical pairs
      #|10 basis elements and 17 critical pairs
      #|10 basis elements and 16 critical pairs
      #|10 basis elements and 15 critical pairs
      #|11 basis elements and 18 critical pairs
      #|11 basis elements and 17 critical pairs
      #|11 basis elements and 16 critical pairs
      #|11 basis elements and 15 critical pairs
      #|12 basis elements and 20 critical pairs
      #|12 basis elements and 19 critical pairs
      #|12 basis elements and 18 critical pairs
      #|13 basis elements and 24 critical pairs
      #|13 basis elements and 23 critical pairs
      #|13 basis elements and 22 critical pairs
      #|13 basis elements and 21 critical pairs
      #|13 basis elements and 20 critical pairs
      #|13 basis elements and 19 critical pairs
      #|14 basis elements and 26 critical pairs
      #|14 basis elements and 25 critical pairs
      #|14 basis elements and 24 critical pairs
      #|14 basis elements and 23 critical pairs
      #|14 basis elements and 22 critical pairs
      #|14 basis elements and 21 critical pairs
      #|14 basis elements and 20 critical pairs
      #|14 basis elements and 19 critical pairs
      #|14 basis elements and 18 critical pairs
      #|14 basis elements and 17 critical pairs
      #|14 basis elements and 16 critical pairs
      #|14 basis elements and 15 critical pairs
      #|14 basis elements and 14 critical pairs
      #|14 basis elements and 13 critical pairs
      #|15 basis elements and 23 critical pairs
      #|16 basis elements and 34 critical pairs
      #|16 basis elements and 33 critical pairs
      #|17 basis elements and 46 critical pairs
      #|18 basis elements and 55 critical pairs
      #|18 basis elements and 54 critical pairs
      #|19 basis elements and 69 critical pairs
      #|20 basis elements and 80 critical pairs
      #|20 basis elements and 79 critical pairs
      #|21 basis elements and 93 critical pairs
      #|22 basis elements and 101 critical pairs
      #|22 basis elements and 100 critical pairs
      #|23 basis elements and 115 critical pairs
      #|24 basis elements and 134 critical pairs
      #|25 basis elements and 154 critical pairs
      #|25 basis elements and 153 critical pairs
      #|25 basis elements and 152 critical pairs
      #|25 basis elements and 151 critical pairs
      #|26 basis elements and 170 critical pairs
      #|26 basis elements and 169 critical pairs
      #|27 basis elements and 190 critical pairs
      #|27 basis elements and 189 critical pairs
      #|27 basis elements and 188 critical pairs
      #|28 basis elements and 208 critical pairs
      #|28 basis elements and 207 critical pairs
      #|28 basis elements and 206 critical pairs
      #|28 basis elements and 205 critical pairs
      #|28 basis elements and 204 critical pairs
      #|29 basis elements and 222 critical pairs
      #|29 basis elements and 221 critical pairs
      #|29 basis elements and 220 critical pairs
      #|29 basis elements and 219 critical pairs
      #|29 basis elements and 218 critical pairs
      #|29 basis elements and 217 critical pairs
      #|29 basis elements and 216 critical pairs
      #|29 basis elements and 215 critical pairs
      #|30 basis elements and 237 critical pairs
      #|30 basis elements and 236 critical pairs
      #|30 basis elements and 235 critical pairs
      #|30 basis elements and 234 critical pairs
      #|30 basis elements and 233 critical pairs
      #|30 basis elements and 232 critical pairs
      #|30 basis elements and 231 critical pairs
      #|31 basis elements and 257 critical pairs
      #|32 basis elements and 284 critical pairs
      #|33 basis elements and 312 critical pairs
      #|33 basis elements and 311 critical pairs
      #|33 basis elements and 310 critical pairs
      #|33 basis elements and 309 critical pairs
      #|34 basis elements and 336 critical pairs
      #|34 basis elements and 335 critical pairs
      #|35 basis elements and 368 critical pairs
      #|35 basis elements and 367 critical pairs
      #|35 basis elements and 366 critical pairs
      #|35 basis elements and 365 critical pairs
      #|36 basis elements and 393 critical pairs
      #|36 basis elements and 392 critical pairs
      #|36 basis elements and 391 critical pairs
      #|36 basis elements and 390 critical pairs
      #|36 basis elements and 389 critical pairs
      #|37 basis elements and 421 critical pairs
      #|37 basis elements and 420 critical pairs
      #|37 basis elements and 419 critical pairs
      #|37 basis elements and 418 critical pairs
      #|37 basis elements and 417 critical pairs
      #|37 basis elements and 416 critical pairs
      #|37 basis elements and 415 critical pairs
      #|37 basis elements and 414 critical pairs
      #|37 basis elements and 413 critical pairs
      #|37 basis elements and 412 critical pairs
      #|38 basis elements and 439 critical pairs
      #|38 basis elements and 438 critical pairs
      #|38 basis elements and 437 critical pairs
      #|38 basis elements and 436 critical pairs
      #|38 basis elements and 435 critical pairs
      #|38 basis elements and 434 critical pairs
      #|38 basis elements and 433 critical pairs
      #|39 basis elements and 464 critical pairs
      #|39 basis elements and 463 critical pairs
      #|39 basis elements and 462 critical pairs
      #|39 basis elements and 461 critical pairs
      #|39 basis elements and 460 critical pairs
      #|39 basis elements and 459 critical pairs
      #|39 basis elements and 458 critical pairs
      #|39 basis elements and 457 critical pairs
      #|40 basis elements and 492 critical pairs
      #|41 basis elements and 522 critical pairs
      #|41 basis elements and 521 critical pairs
      #|41 basis elements and 520 critical pairs
      #|41 basis elements and 519 critical pairs
      #|41 basis elements and 518 critical pairs
      #|41 basis elements and 517 critical pairs
      #|41 basis elements and 516 critical pairs
      #|41 basis elements and 515 critical pairs
      #|41 basis elements and 514 critical pairs
      #|41 basis elements and 513 critical pairs
      #|41 basis elements and 512 critical pairs
      #|41 basis elements and 511 critical pairs
      #|41 basis elements and 510 critical pairs
      #|41 basis elements and 509 critical pairs
      #|41 basis elements and 508 critical pairs
      #|41 basis elements and 507 critical pairs
      #|41 basis elements and 506 critical pairs
      #|41 basis elements and 505 critical pairs
      #|41 basis elements and 504 critical pairs
      #|41 basis elements and 503 critical pairs
      #|41 basis elements and 502 critical pairs
      #|41 basis elements and 501 critical pairs
      #|41 basis elements and 500 critical pairs
      #|41 basis elements and 499 critical pairs
      #|41 basis elements and 498 critical pairs
      #|41 basis elements and 497 critical pairs
      #|41 basis elements and 496 critical pairs
      #|41 basis elements and 495 critical pairs
      #|41 basis elements and 494 critical pairs
      #|41 basis elements and 493 critical pairs
      #|41 basis elements and 492 critical pairs
      #|41 basis elements and 491 critical pairs
      #|41 basis elements and 490 critical pairs
      #|41 basis elements and 489 critical pairs
      #|41 basis elements and 488 critical pairs
      #|41 basis elements and 487 critical pairs
      #|41 basis elements and 486 critical pairs
      #|41 basis elements and 485 critical pairs
      #|41 basis elements and 484 critical pairs
      #|41 basis elements and 483 critical pairs
      #|41 basis elements and 482 critical pairs
      #|41 basis elements and 481 critical pairs
      #|41 basis elements and 480 critical pairs
      #|41 basis elements and 479 critical pairs
      #|41 basis elements and 478 critical pairs
      #|41 basis elements and 477 critical pairs
      #|41 basis elements and 476 critical pairs
      #|41 basis elements and 475 critical pairs
      #|41 basis elements and 474 critical pairs
      #|41 basis elements and 473 critical pairs
      #|41 basis elements and 472 critical pairs
      #|41 basis elements and 471 critical pairs
      #|41 basis elements and 470 critical pairs
      #|41 basis elements and 469 critical pairs
      #|41 basis elements and 468 critical pairs
      #|41 basis elements and 467 critical pairs
      #|41 basis elements and 466 critical pairs
      #|41 basis elements and 465 critical pairs
      #|41 basis elements and 464 critical pairs
      #|41 basis elements and 463 critical pairs
      #|41 basis elements and 462 critical pairs
      #|41 basis elements and 461 critical pairs
      #|41 basis elements and 460 critical pairs
      #|41 basis elements and 459 critical pairs
      #|41 basis elements and 458 critical pairs
      #|41 basis elements and 457 critical pairs
      #|41 basis elements and 456 critical pairs
      #|41 basis elements and 455 critical pairs
      #|41 basis elements and 454 critical pairs
      #|41 basis elements and 453 critical pairs
      #|41 basis elements and 452 critical pairs
      #|41 basis elements and 451 critical pairs
      #|41 basis elements and 450 critical pairs
      #|41 basis elements and 449 critical pairs
      #|41 basis elements and 448 critical pairs
      #|41 basis elements and 447 critical pairs
      #|41 basis elements and 446 critical pairs
      #|41 basis elements and 445 critical pairs
      #|41 basis elements and 444 critical pairs
      #|41 basis elements and 443 critical pairs
      #|41 basis elements and 442 critical pairs
      #|41 basis elements and 441 critical pairs
      #|41 basis elements and 440 critical pairs
      #|41 basis elements and 439 critical pairs
      #|41 basis elements and 438 critical pairs
      #|41 basis elements and 437 critical pairs
      #|41 basis elements and 436 critical pairs
      #|41 basis elements and 435 critical pairs
      #|41 basis elements and 434 critical pairs
      #|41 basis elements and 433 critical pairs
      #|41 basis elements and 432 critical pairs
      #|41 basis elements and 431 critical pairs
      #|41 basis elements and 430 critical pairs
      #|41 basis elements and 429 critical pairs
      #|41 basis elements and 428 critical pairs
      #|41 basis elements and 427 critical pairs
      #|41 basis elements and 426 critical pairs
      #|41 basis elements and 425 critical pairs
      #|41 basis elements and 424 critical pairs
      #|41 basis elements and 423 critical pairs
      #|41 basis elements and 422 critical pairs
      #|41 basis elements and 421 critical pairs
      #|41 basis elements and 420 critical pairs
      #|41 basis elements and 419 critical pairs
      #|41 basis elements and 418 critical pairs
      #|41 basis elements and 417 critical pairs
      #|41 basis elements and 416 critical pairs
      #|41 basis elements and 415 critical pairs
      #|41 basis elements and 414 critical pairs
      #|41 basis elements and 413 critical pairs
      #|41 basis elements and 412 critical pairs
      #|41 basis elements and 411 critical pairs
      #|41 basis elements and 410 critical pairs
      #|41 basis elements and 409 critical pairs
      #|41 basis elements and 408 critical pairs
      #|41 basis elements and 407 critical pairs
      #|41 basis elements and 406 critical pairs
      #|41 basis elements and 405 critical pairs
      #|41 basis elements and 404 critical pairs
      #|41 basis elements and 403 critical pairs
      #|41 basis elements and 402 critical pairs
      #|41 basis elements and 401 critical pairs
      #|41 basis elements and 400 critical pairs
      #|41 basis elements and 399 critical pairs
      #|41 basis elements and 398 critical pairs
      #|41 basis elements and 397 critical pairs
      #|41 basis elements and 396 critical pairs
      #|41 basis elements and 395 critical pairs
      #|41 basis elements and 394 critical pairs
      #|41 basis elements and 393 critical pairs
      #|41 basis elements and 392 critical pairs
      #|41 basis elements and 391 critical pairs
      #|41 basis elements and 390 critical pairs
      #|41 basis elements and 389 critical pairs
      #|41 basis elements and 388 critical pairs
      #|41 basis elements and 387 critical pairs
      #|41 basis elements and 386 critical pairs
      #|41 basis elements and 385 critical pairs
      #|41 basis elements and 384 critical pairs
      #|41 basis elements and 383 critical pairs
      #|41 basis elements and 382 critical pairs
      #|41 basis elements and 381 critical pairs
      #|41 basis elements and 380 critical pairs
      #|41 basis elements and 379 critical pairs
      #|41 basis elements and 378 critical pairs
      #|41 basis elements and 377 critical pairs
      #|41 basis elements and 376 critical pairs
      #|41 basis elements and 375 critical pairs
      #|41 basis elements and 374 critical pairs
      #|41 basis elements and 373 critical pairs
      #|41 basis elements and 372 critical pairs
      #|41 basis elements and 371 critical pairs
      #|41 basis elements and 370 critical pairs
      #|41 basis elements and 369 critical pairs
      #|41 basis elements and 368 critical pairs
      #|41 basis elements and 367 critical pairs
      #|41 basis elements and 366 critical pairs
      #|41 basis elements and 365 critical pairs
      #|41 basis elements and 364 critical pairs
      #|41 basis elements and 363 critical pairs
      #|41 basis elements and 362 critical pairs
      #|41 basis elements and 361 critical pairs
      #|41 basis elements and 360 critical pairs
      #|41 basis elements and 359 critical pairs
      #|41 basis elements and 358 critical pairs
      #|41 basis elements and 357 critical pairs
      #|41 basis elements and 356 critical pairs
      #|41 basis elements and 355 critical pairs
      #|41 basis elements and 354 critical pairs
      #|41 basis elements and 353 critical pairs
      #|41 basis elements and 352 critical pairs
      #|41 basis elements and 351 critical pairs
      #|41 basis elements and 350 critical pairs
      #|41 basis elements and 349 critical pairs
      #|41 basis elements and 348 critical pairs
      #|41 basis elements and 347 critical pairs
      #|41 basis elements and 346 critical pairs
      #|41 basis elements and 345 critical pairs
      #|41 basis elements and 344 critical pairs
      #|41 basis elements and 343 critical pairs
      #|41 basis elements and 342 critical pairs
      #|41 basis elements and 341 critical pairs
      #|41 basis elements and 340 critical pairs
      #|41 basis elements and 339 critical pairs
      #|41 basis elements and 338 critical pairs
      #|41 basis elements and 337 critical pairs
      #|41 basis elements and 336 critical pairs
      #|41 basis elements and 335 critical pairs
      #|41 basis elements and 334 critical pairs
      #|41 basis elements and 333 critical pairs
      #|41 basis elements and 332 critical pairs
      #|41 basis elements and 331 critical pairs
      #|41 basis elements and 330 critical pairs
      #|41 basis elements and 329 critical pairs
      #|41 basis elements and 328 critical pairs
      #|41 basis elements and 327 critical pairs
      #|41 basis elements and 326 critical pairs
      #|41 basis elements and 325 critical pairs
      #|41 basis elements and 324 critical pairs
      #|41 basis elements and 323 critical pairs
      #|41 basis elements and 322 critical pairs
      #|41 basis elements and 321 critical pairs
      #|41 basis elements and 320 critical pairs
      #|41 basis elements and 319 critical pairs
      #|41 basis elements and 318 critical pairs
      #|41 basis elements and 317 critical pairs
      #|41 basis elements and 316 critical pairs
      #|41 basis elements and 315 critical pairs
      #|41 basis elements and 314 critical pairs
      #|41 basis elements and 313 critical pairs
      #|41 basis elements and 312 critical pairs
      #|41 basis elements and 311 critical pairs
      #|41 basis elements and 310 critical pairs
      #|41 basis elements and 309 critical pairs
      #|41 basis elements and 308 critical pairs
      #|41 basis elements and 307 critical pairs
      #|41 basis elements and 306 critical pairs
      #|41 basis elements and 305 critical pairs
      #|41 basis elements and 304 critical pairs
      #|41 basis elements and 303 critical pairs
      #|41 basis elements and 302 critical pairs
      #|41 basis elements and 301 critical pairs
      #|41 basis elements and 300 critical pairs
      #|41 basis elements and 299 critical pairs
      #|41 basis elements and 298 critical pairs
      #|41 basis elements and 297 critical pairs
      #|41 basis elements and 296 critical pairs
      #|41 basis elements and 295 critical pairs
      #|41 basis elements and 294 critical pairs
      #|41 basis elements and 293 critical pairs
      #|41 basis elements and 292 critical pairs
      #|41 basis elements and 291 critical pairs
      #|41 basis elements and 290 critical pairs
      #|41 basis elements and 289 critical pairs
      #|41 basis elements and 288 critical pairs
      #|41 basis elements and 287 critical pairs
      #|41 basis elements and 286 critical pairs
      #|41 basis elements and 285 critical pairs
      #|41 basis elements and 284 critical pairs
      #|41 basis elements and 283 critical pairs
      #|41 basis elements and 282 critical pairs
      #|41 basis elements and 281 critical pairs
      #|41 basis elements and 280 critical pairs
      #|41 basis elements and 279 critical pairs
      #|41 basis elements and 278 critical pairs
      #|41 basis elements and 277 critical pairs
      #|41 basis elements and 276 critical pairs
      #|41 basis elements and 275 critical pairs
      #|41 basis elements and 274 critical pairs
      #|41 basis elements and 273 critical pairs
      #|41 basis elements and 272 critical pairs
      #|41 basis elements and 271 critical pairs
      #|41 basis elements and 270 critical pairs
      #|41 basis elements and 269 critical pairs
      #|41 basis elements and 268 critical pairs
      #|41 basis elements and 267 critical pairs
      #|41 basis elements and 266 critical pairs
      #|42 basis elements and 294 critical pairs
      #|43 basis elements and 323 critical pairs
      #|43 basis elements and 322 critical pairs
      #|43 basis elements and 321 critical pairs
      #|43 basis elements and 320 critical pairs
      #|43 basis elements and 319 critical pairs
      #|43 basis elements and 318 critical pairs
      #|43 basis elements and 317 critical pairs
      #|43 basis elements and 316 critical pairs
      #|43 basis elements and 315 critical pairs
      #|43 basis elements and 314 critical pairs
      #|43 basis elements and 313 critical pairs
      #|44 basis elements and 340 critical pairs
      #|44 basis elements and 339 critical pairs
      #|44 basis elements and 338 critical pairs
      #|44 basis elements and 337 critical pairs
      #|44 basis elements and 336 critical pairs
      #|44 basis elements and 335 critical pairs
      #|44 basis elements and 334 critical pairs
      #|44 basis elements and 333 critical pairs
      #|44 basis elements and 332 critical pairs
      #|44 basis elements and 331 critical pairs
      #|44 basis elements and 330 critical pairs
      #|44 basis elements and 329 critical pairs
      #|44 basis elements and 328 critical pairs
      #|44 basis elements and 327 critical pairs
      #|44 basis elements and 326 critical pairs
      #|44 basis elements and 325 critical pairs
      #|44 basis elements and 324 critical pairs
      #|44 basis elements and 323 critical pairs
      #|44 basis elements and 322 critical pairs
      #|44 basis elements and 321 critical pairs
      #|44 basis elements and 320 critical pairs
      #|44 basis elements and 319 critical pairs
      #|44 basis elements and 318 critical pairs
      #|44 basis elements and 317 critical pairs
      #|44 basis elements and 316 critical pairs
      #|44 basis elements and 315 critical pairs
      #|44 basis elements and 314 critical pairs
      #|44 basis elements and 313 critical pairs
      #|44 basis elements and 312 critical pairs
      #|44 basis elements and 311 critical pairs
      #|44 basis elements and 310 critical pairs
      #|44 basis elements and 309 critical pairs
      #|44 basis elements and 308 critical pairs
      #|44 basis elements and 307 critical pairs
      #|44 basis elements and 306 critical pairs
      #|44 basis elements and 305 critical pairs
      #|44 basis elements and 304 critical pairs
      #|44 basis elements and 303 critical pairs
      #|44 basis elements and 302 critical pairs
      #|44 basis elements and 301 critical pairs
      #|44 basis elements and 300 critical pairs
      #|44 basis elements and 299 critical pairs
      #|44 basis elements and 298 critical pairs
      #|44 basis elements and 297 critical pairs
      #|44 basis elements and 296 critical pairs
      #|44 basis elements and 295 critical pairs
      #|44 basis elements and 294 critical pairs
      #|44 basis elements and 293 critical pairs
      #|44 basis elements and 292 critical pairs
      #|44 basis elements and 291 critical pairs
      #|44 basis elements and 290 critical pairs
      #|44 basis elements and 289 critical pairs
      #|44 basis elements and 288 critical pairs
      #|44 basis elements and 287 critical pairs
      #|44 basis elements and 286 critical pairs
      #|44 basis elements and 285 critical pairs
      #|44 basis elements and 284 critical pairs
      #|44 basis elements and 283 critical pairs
      #|44 basis elements and 282 critical pairs
      #|44 basis elements and 281 critical pairs
      #|44 basis elements and 280 critical pairs
      #|44 basis elements and 279 critical pairs
      #|44 basis elements and 278 critical pairs
      #|44 basis elements and 277 critical pairs
      #|44 basis elements and 276 critical pairs
      #|44 basis elements and 275 critical pairs
      #|44 basis elements and 274 critical pairs
      #|44 basis elements and 273 critical pairs
      #|44 basis elements and 272 critical pairs
      #|44 basis elements and 271 critical pairs
      #|44 basis elements and 270 critical pairs
      #|44 basis elements and 269 critical pairs
      #|44 basis elements and 268 critical pairs
      #|44 basis elements and 267 critical pairs
      #|44 basis elements and 266 critical pairs
      #|44 basis elements and 265 critical pairs
      #|44 basis elements and 264 critical pairs
      #|44 basis elements and 263 critical pairs
      #|44 basis elements and 262 critical pairs
      #|44 basis elements and 261 critical pairs
      #|44 basis elements and 260 critical pairs
      #|44 basis elements and 259 critical pairs
      #|44 basis elements and 258 critical pairs
      #|44 basis elements and 257 critical pairs
      #|44 basis elements and 256 critical pairs
      #|44 basis elements and 255 critical pairs
      #|44 basis elements and 254 critical pairs
      #|44 basis elements and 253 critical pairs
      #|44 basis elements and 252 critical pairs
      #|44 basis elements and 251 critical pairs
      #|44 basis elements and 250 critical pairs
      #|44 basis elements and 249 critical pairs
      #|44 basis elements and 248 critical pairs
      #|44 basis elements and 247 critical pairs
      #|44 basis elements and 246 critical pairs
      #|44 basis elements and 245 critical pairs
      #|44 basis elements and 244 critical pairs
      #|44 basis elements and 243 critical pairs
      #|44 basis elements and 242 critical pairs
      #|44 basis elements and 241 critical pairs
      #|44 basis elements and 240 critical pairs
      #|44 basis elements and 239 critical pairs
      #|44 basis elements and 238 critical pairs
      #|44 basis elements and 237 critical pairs
      #|44 basis elements and 236 critical pairs
      #|44 basis elements and 235 critical pairs
      #|44 basis elements and 234 critical pairs
      #|44 basis elements and 233 critical pairs
      #|44 basis elements and 232 critical pairs
      #|44 basis elements and 231 critical pairs
      #|44 basis elements and 230 critical pairs
      #|44 basis elements and 229 critical pairs
      #|44 basis elements and 228 critical pairs
      #|44 basis elements and 227 critical pairs
      #|44 basis elements and 226 critical pairs
      #|44 basis elements and 225 critical pairs
      #|44 basis elements and 224 critical pairs
      #|44 basis elements and 223 critical pairs
      #|44 basis elements and 222 critical pairs
      #|44 basis elements and 221 critical pairs
      #|44 basis elements and 220 critical pairs
      #|44 basis elements and 219 critical pairs
      #|44 basis elements and 218 critical pairs
      #|44 basis elements and 217 critical pairs
      #|44 basis elements and 216 critical pairs
      #|44 basis elements and 215 critical pairs
      #|44 basis elements and 214 critical pairs
      #|44 basis elements and 213 critical pairs
      #|44 basis elements and 212 critical pairs
      #|44 basis elements and 211 critical pairs
      #|44 basis elements and 210 critical pairs
      #|44 basis elements and 209 critical pairs
      #|44 basis elements and 208 critical pairs
      #|44 basis elements and 207 critical pairs
      #|44 basis elements and 206 critical pairs
      #|44 basis elements and 205 critical pairs
      #|44 basis elements and 204 critical pairs
      #|44 basis elements and 203 critical pairs
      #|44 basis elements and 202 critical pairs
      #|44 basis elements and 201 critical pairs
      #|44 basis elements and 200 critical pairs
      #|44 basis elements and 199 critical pairs
      #|44 basis elements and 198 critical pairs
      #|44 basis elements and 197 critical pairs
      #|44 basis elements and 196 critical pairs
      #|44 basis elements and 195 critical pairs
      #|44 basis elements and 194 critical pairs
      #|44 basis elements and 193 critical pairs
      #|44 basis elements and 192 critical pairs
      #|44 basis elements and 191 critical pairs
      #|44 basis elements and 190 critical pairs
      #|44 basis elements and 189 critical pairs
      #|44 basis elements and 188 critical pairs
      #|44 basis elements and 187 critical pairs
      #|44 basis elements and 186 critical pairs
      #|44 basis elements and 185 critical pairs
      #|44 basis elements and 184 critical pairs
      #|44 basis elements and 183 critical pairs
      #|44 basis elements and 182 critical pairs
      #|44 basis elements and 181 critical pairs
      #|44 basis elements and 180 critical pairs
      #|44 basis elements and 179 critical pairs
      #|44 basis elements and 178 critical pairs
      #|44 basis elements and 177 critical pairs
      #|44 basis elements and 176 critical pairs
      #|44 basis elements and 175 critical pairs
      #|44 basis elements and 174 critical pairs
      #|44 basis elements and 173 critical pairs
      #|44 basis elements and 172 critical pairs
      #|44 basis elements and 171 critical pairs
      #|44 basis elements and 170 critical pairs
      #|44 basis elements and 169 critical pairs
      #|44 basis elements and 168 critical pairs
      #|44 basis elements and 167 critical pairs
      #|44 basis elements and 166 critical pairs
      #|44 basis elements and 165 critical pairs
      #|44 basis elements and 164 critical pairs
      #|44 basis elements and 163 critical pairs
      #|44 basis elements and 162 critical pairs
      #|44 basis elements and 161 critical pairs
      #|44 basis elements and 160 critical pairs
      #|44 basis elements and 159 critical pairs
      #|44 basis elements and 158 critical pairs
      #|44 basis elements and 157 critical pairs
      #|44 basis elements and 156 critical pairs
      #|44 basis elements and 155 critical pairs
      #|44 basis elements and 154 critical pairs
      #|44 basis elements and 153 critical pairs
      #|44 basis elements and 152 critical pairs
      #|44 basis elements and 151 critical pairs
      #|44 basis elements and 150 critical pairs
      #|44 basis elements and 149 critical pairs
      #|44 basis elements and 148 critical pairs
      #|44 basis elements and 147 critical pairs
      #|44 basis elements and 146 critical pairs
      #|44 basis elements and 145 critical pairs
      #|44 basis elements and 144 critical pairs
      #|44 basis elements and 143 critical pairs
      #|44 basis elements and 142 critical pairs
      #|44 basis elements and 141 critical pairs
      #|44 basis elements and 140 critical pairs
      #|44 basis elements and 139 critical pairs
      #|44 basis elements and 138 critical pairs
      #|44 basis elements and 137 critical pairs
      #|44 basis elements and 136 critical pairs
      #|44 basis elements and 135 critical pairs
      #|44 basis elements and 134 critical pairs
      #|44 basis elements and 133 critical pairs
      #|44 basis elements and 132 critical pairs
      #|44 basis elements and 131 critical pairs
      #|44 basis elements and 130 critical pairs
      #|44 basis elements and 129 critical pairs
      #|44 basis elements and 128 critical pairs
      #|44 basis elements and 127 critical pairs
      #|44 basis elements and 126 critical pairs
      #|44 basis elements and 125 critical pairs
      #|44 basis elements and 124 critical pairs
      #|44 basis elements and 123 critical pairs
      #|44 basis elements and 122 critical pairs
      #|44 basis elements and 121 critical pairs
      #|44 basis elements and 120 critical pairs
      #|44 basis elements and 119 critical pairs
      #|44 basis elements and 118 critical pairs
      #|44 basis elements and 117 critical pairs
      #|44 basis elements and 116 critical pairs
      #|44 basis elements and 115 critical pairs
      #|44 basis elements and 114 critical pairs
      #|44 basis elements and 113 critical pairs
      #|44 basis elements and 112 critical pairs
      #|44 basis elements and 111 critical pairs
      #|44 basis elements and 110 critical pairs
      #|44 basis elements and 109 critical pairs
      #|44 basis elements and 108 critical pairs
      #|44 basis elements and 107 critical pairs
      #|44 basis elements and 106 critical pairs
      #|44 basis elements and 105 critical pairs
      #|44 basis elements and 104 critical pairs
      #|44 basis elements and 103 critical pairs
      #|44 basis elements and 102 critical pairs
      #|44 basis elements and 101 critical pairs
      #|44 basis elements and 100 critical pairs
      #|44 basis elements and 99 critical pairs
      #|44 basis elements and 98 critical pairs
      #|44 basis elements and 97 critical pairs
      #|44 basis elements and 96 critical pairs
      #|44 basis elements and 95 critical pairs
      #|44 basis elements and 94 critical pairs
      #|44 basis elements and 93 critical pairs
      #|44 basis elements and 92 critical pairs
      #|44 basis elements and 91 critical pairs
      #|44 basis elements and 90 critical pairs
      #|44 basis elements and 89 critical pairs
      #|44 basis elements and 88 critical pairs
      #|44 basis elements and 87 critical pairs
      #|44 basis elements and 86 critical pairs
      #|44 basis elements and 85 critical pairs
      #|44 basis elements and 84 critical pairs
      #|44 basis elements and 83 critical pairs
      #|44 basis elements and 82 critical pairs
      #|44 basis elements and 81 critical pairs
      #|44 basis elements and 80 critical pairs
      #|44 basis elements and 79 critical pairs
      #|44 basis elements and 78 critical pairs
      #|44 basis elements and 77 critical pairs
      #|44 basis elements and 76 critical pairs
      #|44 basis elements and 75 critical pairs
      #|44 basis elements and 74 critical pairs
      #|44 basis elements and 73 critical pairs
      #|44 basis elements and 72 critical pairs
      #|44 basis elements and 71 critical pairs
      #|44 basis elements and 70 critical pairs
      #|44 basis elements and 69 critical pairs
      #|44 basis elements and 68 critical pairs
      #|44 basis elements and 67 critical pairs
      #|44 basis elements and 66 critical pairs
      #|44 basis elements and 65 critical pairs
      #|44 basis elements and 64 critical pairs
      #|44 basis elements and 63 critical pairs
      #|44 basis elements and 62 critical pairs
      #|44 basis elements and 61 critical pairs
      #|44 basis elements and 60 critical pairs
      #|44 basis elements and 59 critical pairs
      #|44 basis elements and 58 critical pairs
      #|44 basis elements and 57 critical pairs
      #|44 basis elements and 56 critical pairs
      #|44 basis elements and 55 critical pairs
      #|44 basis elements and 54 critical pairs
      #|44 basis elements and 53 critical pairs
      #|44 basis elements and 52 critical pairs
      #|44 basis elements and 51 critical pairs
      #|44 basis elements and 50 critical pairs
      #|44 basis elements and 49 critical pairs
      #|44 basis elements and 48 critical pairs
      #|44 basis elements and 47 critical pairs
      #|44 basis elements and 46 critical pairs
      #|44 basis elements and 45 critical pairs
      #|44 basis elements and 44 critical pairs
      #|44 basis elements and 43 critical pairs
      #|44 basis elements and 42 critical pairs
      #|44 basis elements and 41 critical pairs
      #|44 basis elements and 40 critical pairs
      #|44 basis elements and 39 critical pairs
      #|44 basis elements and 38 critical pairs
      #|44 basis elements and 37 critical pairs
      #|44 basis elements and 36 critical pairs
      #|44 basis elements and 35 critical pairs
      #|44 basis elements and 34 critical pairs
      #|44 basis elements and 33 critical pairs
      #|44 basis elements and 32 critical pairs
      #|44 basis elements and 31 critical pairs
      #|44 basis elements and 30 critical pairs
      #|44 basis elements and 29 critical pairs
      #|44 basis elements and 28 critical pairs
      #|44 basis elements and 27 critical pairs
      #|44 basis elements and 26 critical pairs
      #|44 basis elements and 25 critical pairs
      #|44 basis elements and 24 critical pairs
      #|44 basis elements and 23 critical pairs
      #|44 basis elements and 22 critical pairs
      #|44 basis elements and 21 critical pairs
      #|44 basis elements and 20 critical pairs
      #|44 basis elements and 19 critical pairs
      #|44 basis elements and 18 critical pairs
      #|44 basis elements and 17 critical pairs
      #|44 basis elements and 16 critical pairs
      #|44 basis elements and 15 critical pairs
      #|44 basis elements and 14 critical pairs
      #|44 basis elements and 13 critical pairs
      #|44 basis elements and 12 critical pairs
      #|44 basis elements and 11 critical pairs
      #|44 basis elements and 10 critical pairs
      #|44 basis elements and 9 critical pairs
      #|44 basis elements and 8 critical pairs
      #|44 basis elements and 7 critical pairs
      #|44 basis elements and 6 critical pairs
      #|44 basis elements and 5 critical pairs
      #|44 basis elements and 4 critical pairs
      #|44 basis elements and 3 critical pairs
      #|44 basis elements and 2 critical pairs
      #|44 basis elements and 1 critical pairs
      #|44 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 3 critical pairs
      #|5 basis elements and 3 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|7 basis elements and 3 critical pairs
      #|7 basis elements and 2 critical pairs
      #|8 basis elements and 6 critical pairs
      #|8 basis elements and 5 critical pairs
      #|8 basis elements and 4 critical pairs
      #|8 basis elements and 3 critical pairs
      #|8 basis elements and 2 critical pairs
      #|8 basis elements and 1 critical pairs
      #|8 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 4 critical pairs
      #|5 basis elements and 5 critical pairs
      #|6 basis elements and 5 critical pairs
      #|6 basis elements and 4 critical pairs
      #|7 basis elements and 6 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|7 basis elements and 3 critical pairs
      #|8 basis elements and 7 critical pairs
      #|9 basis elements and 11 critical pairs
      #|10 basis elements and 14 critical pairs
      #|10 basis elements and 13 critical pairs
      #|11 basis elements and 18 critical pairs
      #|11 basis elements and 17 critical pairs
      #|11 basis elements and 16 critical pairs
      #|11 basis elements and 15 critical pairs
      #|11 basis elements and 14 critical pairs
      #|11 basis elements and 13 critical pairs
      #|11 basis elements and 12 critical pairs
      #|11 basis elements and 11 critical pairs
      #|11 basis elements and 10 critical pairs
      #|11 basis elements and 9 critical pairs
      #|11 basis elements and 8 critical pairs
      #|11 basis elements and 7 critical pairs
      #|11 basis elements and 6 critical pairs
      #|11 basis elements and 5 critical pairs
      #|11 basis elements and 4 critical pairs
      #|11 basis elements and 3 critical pairs
      #|11 basis elements and 2 critical pairs
      #|11 basis elements and 1 critical pairs
      #|11 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..3..7..12..22..47..79..123..solved at 145
      #|0..0..1..3..7..12..22..47..79..123..solved at 145
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..10..19..32..55..132..411..solved at 832
      #|0..0..1..solved at 4
      #|0..0..2..5..15..30..69..187..solved at 492
      #|0..0..1..2..solved at 6
      #|0..0..2..4..8..16..27..42..58..77..100..128..160..222..solved at 242
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..1..2..5..12..27..solved at 52
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..4..15..solved at 37
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..10..21..34..55..solved at 73
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|0..0..1..2..5..solved at 12
      #|0..0..1..2..5..solved at 11
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|0..0..2..9..19..47..102..172..273..486..879..solved at 1333
      #|3 basis elements and 1 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|3 basis elements and 1 critical pairs
      #|4 basis elements and 1 critical pairs
      #|4 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|2 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..2..6..14..41..82..151..270..441..654..1139..1949..solved at 2548
      #|1 basis elements and 0 critical pairs
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..solved at 10
      #|0..0..2..solved at 7
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..8..solved at 12
      #|0..0..2..6..solved at 10
      #|0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..2..5..solved at 9
      #|0..0..1..3..solved at 7
      #|0..0..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..2..6..solved at 10
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..2..7..12..solved at 26
      #|0..0..1..2..solved at 6
      #|0..0..1..3..9..17..46..solved at 96
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..5..16..36..114..solved at 121
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..4..12..21..solved at 31
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..9..18..34..59..100..167..solved at 240
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..3..11..solved at 23
      #|0..0..0..2..solved at 7
      #|0..0..1..solved at 4
      #|0..0..0..0..3..11..solved at 23
      #|0..0..1..solved at 5
      #|0..0..0..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..1..3..5..solved at 11
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..2..solved at 7
      #|0..0..2..solved at 7
      #|0..0..3..solved at 9
      #|0..0..2..4..6..14..26..solved at 42
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..3..7..solved at 13
      #|0..0..1..4..solved at 8
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..7..12..solved at 19
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..4..10..16..31..solved at 42
      #|0..0..1..solved at 5
      #|0..0..1..2..5..9..15..22..31..44..62..solved at 80
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..1..2..5..9..15..23..solved at 37
      #|0..0..0..2..4..solved at 9
      #|0..0..1..solved at 5
      #|0..0..1..2..7..13..solved at 19
      #|0..0..1..3..7..solved at 12
      #|0..0..1..solved at 5
      #|0..0..1..2..5..12..22..solved at 33
      #|0..0..1..3..7..solved at 12
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..3..7..solved at 17
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..5..7..9..15..21..27..solved at 44
      #|0..0..0..1..solved at 5
      #|0..0..0..1..3..7..solved at 14
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 88
      #|0..0..0..1..2..3..7..11..15..28..41..54..solved at 140
      #|0..0..1..2..3..7..12..17..33..49..65..97..129..161..solved at 201
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..0..0..0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..0..0..0..0..solved at 6
      #|0..0..1..2..5..9..15..25..40..66..123..229..496..solved at 530
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..0..1..2..3..6..12..19..29..44..60..90..132..174..237..347..461..671..924..1242..1638..2121..2674..3528..4540..5883..7460..9417..solved at 9827
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..6..9..12..solved at 20
      #|0..0..0..1..2..3..solved at 8
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..16..solved at 25
      #|0..0..0..2..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 87
      #|0..0..0..1..2..3..7..11..15..27..39..51..solved at 139
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 9
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..7..11..15..28..41..54..solved at 140
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..22..29..36..47..58..73..solved at 88
      #|0..0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..4..10..20..36..57..80..solved at 102
      #|0..0..0..0..4..10..20..36..solved at 56
      #|Warning: inventing type variables
      #|0..0..0..2..solved at 6
      #|0..0..0..1..2..3..6..12..20..32..49..67..101..149..197..269..393..521..756..1037..1386..1819..2341..2939..3838..4894..solved at 5394
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..0..3..7..13..23..37..56..84..121..167..232..306..397..505..632..811..1028..1316..1696..2170..2748..3498..4387..5428..6873..8564..10748..13749..solved at 17244
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..14..35..60..99..166..245..378..solved at 392
      #|0..0..4..8..20..44..77..154..265..solved at 316
      #|0..0..4..9..27..63..114..solved at 128
      #|0..0..3..solved at 7
      #|0..0..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..3..7..15..solved at 21
      #|0..0..3..6..13..30..55..solved at 72
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..4..10..22..41..solved at 51
      #|0..0..0..0..4..10..solved at 20
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..21..46..solved at 96
      #|0..0..1..2..5..9..15..22..29..36..solved at 45
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..29..44..68..108..150..213..348..523..solved at 570
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..3..8..18..40..86..solved at 175
      #|0..0..1..3..7..15..26..46..68..96..129..166..207..268..333..414..solved at 465
      #|Warning: inventing type variables
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..5..solved at 11
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..11..solved at 22
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..1..2..3..4..5..6..solved at 20
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..0..0..0..2..9..20..46..solved at 72
      #|0..0..0..2..6..solved at 11
      #|0..0..1..3..8..17..33..59..98..146..217..solved at 276
      #|0..0..1..2..5..9..15..solved at 24
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..12..21..solved at 31
      #|0..0..1..2..solved at 6
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..0..4..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..3..solved at 7
      #|0..0..3..solved at 9
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..0..1..3..7..solved at 14
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..1..solved at 6
      #|0..0..0..1..3..7..solved at 14
      #|0..0..1..3..9..solved at 15
      #|0..0..0..0..1..4..9..solved at 17
      #|0..0..1..2..3..7..13..21..solved at 34
      #|0..0..1..2..11..25..52..solved at 59
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..7..15..26..46..77..solved at 96
      #|0..0..solved at 2
      #|0..0..0..0..1..4..9..solved at 22
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..0..0..2..4..6..9..12..15..23..31..39..56..73..90..116..142..168..276..solved at 403
      #|0..0..0..0..0..0..2..4..6..10..14..18..27..36..45..61..77..93..120..147..174..213..252..291..465..651..890..solved at 1040
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..11..27..56..102..187..282..507..789..1249..2185..3446..solved at 4008
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..11..27..57..106..191..284..468..692..1090..1990..3213..solved at 3826
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..0..1..2..3..solved at 10
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..1..4..9..17..26..35..50..65..105..solved at 128
      #|0..0..0..0..1..4..9..18..28..39..58..77..solved at 90
      #|0..0..1..3..7..solved at 17
      #|0..0..1..3..7..13..20..solved at 35
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..2..6..11..23..47..91..186..333..537..880..1386..2121..3496..5629..8957..14874..24097..37962..solved at 40441
      #|0..0..2..7..13..27..57..114..242..439..707..1140..1754..2620..4198..6611..10369..17055..27259..42383..solved at 45658
      #|0..0..3..6..13..31..58..118..solved at 181
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..solved at 11
      #|0..0..2..solved at 8
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..10..solved at 14
      #|0..0..2..8..solved at 12
      #|0..0..0..2..solved at 6
      #|0..0..0..1..7..18..40..73..113..191..298..467..830..solved at 1350
      #|0..0..1..solved at 4
      #|0..0..0..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..2..4..8..16..28..solved at 37
      #|0..0..solved at 2
      #|0..0..1..5..10..15..30..solved at 37
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 8
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..2..4..8..16..28..solved at 37
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..8..11..28..solved at 36
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..9..17..25..38..51..64..98..132..166..243..320..669..1192..2483..3902..5643..7672..solved at 7764
      #|0..0..1..solved at 5
      #|0..0..1..6..13..solved at 19
      #|0..0..1..10..solved at 21
      #|0..0..1..solved at 8
      #|0..0..1..11..solved at 24
      #|0..0..solved at 2
      #|0..0..1..2..9..19..31..63..105..solved at 121
      #|0..0..solved at 2
      #|CPU time (user): <t>
      #|0..0..1..3..8..14..33..66..99..154..219..284..365..450..535..843..1220..1621..2226..2892..3660..5020..6510..8326..10667..13397..16922..20942..25267..30727..solved at 35152
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..1..5..11..solved at 19
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..2..7..13..23..34..45..56..80..104..141..237..solved at 327
      #|0..0..1..3..7..17..solved at 23
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..25..35..47..67..87..114..solved at 152
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..10..18..30..48..66..88..solved at 99
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..4..7..17..31..66..117..228..383..696..1122..1957..solved at 2075
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..2..8..20..49..103..solved at 184
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..5..12..22..37..56..solved at 74
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..4..7..solved at 13
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..2..7..15..25..40..62..93..159..253..solved at 294
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..4..10..solved at 20
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..9..21..44..solved at 58
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..4..solved at 14
      #|0..0..1..2..4..6..8..10..12..14..solved at 22
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..3..6..16..33..60..123..solved at 148
      #|0..0..2..4..10..20..35..77..136..243..470..842..1459..solved at 2793
      #|0..0..3..9..24..59..112..228..solved at 259
      #|0..0..2..solved at 5
      #|0..0..1..2..9..21..47..87..161..241..405..578..951..1711..2759..solved at 3322
      #|0..0..1..solved at 4
      #|0..0..1..2..4..solved at 9
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..23..solved at 37
      #|0..0..solved at 2
      #|0..0..1..2..4..6..8..18..solved at 27
      #|0..0..1..2..9..21..47..87..161..241..405..578..951..1711..2759..solved at 3322
      #|0..0..1..2..6..13..24..41..61..90..135..187..273..solved at 328
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..15..35..68..118..207..306..581..923..1443..2563..4010..solved at 4635
      #|0..0..1..2..11..27..57..106..191..284..468..696..1098..2178..3581..solved at 4197
      #|0..0..1..2..3..7..13..23..36..59..88..140..211..338..488..746..1043..1621..2861..4543..solved at 5474
      #|0..0..1..2..3..7..13..23..36..55..76..116..166..254..389..630..892..1347..1849..2763..4990..7936..solved at 8664
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..1..2..3..7..14..solved at 24
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..solved at 6
      #|0..0..0..1..3..7..solved at 14
      #|0..0..1..3..8..solved at 21
      #|0..0..1..4..12..30..solved at 48
      #|0..0..1..3..7..15..26..51..82..126..188..259..358..solved at 471
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..4..solved at 8
      #|0..0..3..solved at 6
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..1..2..3..7..solved at 16
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..solved at 8
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..4..14..41..solved at 109
      #|0..0..1..4..14..41..solved at 109
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..1..2..3..8..13..18..57..118..228..519..solved at 739
      #|0..0..7..17..41..84..159..304..solved at 320
      #|0..0..6..15..37..75..146..284..507..916..1621..2866..solved at 3447
      #|0..0..6..solved at 15
      #|0..0..7..solved at 10
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..2..6..solved at 11
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 5
      #|0..0..1..2..3..7..14..26..47..77..solved at 94
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 6
      #|0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..5..15..32..67..114..173..245..344..468..solved at 605
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..5..10..solved at 16
      #|0..0..2..5..10..solved at 16
      #|0..0..2..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..0..1..solved at 6
      #|0..0..2..5..10..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..5..10..solved at 16
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..6..solved at 10
      #|0..0..2..6..solved at 10
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..15..31..56..96..solved at 122
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..3..9..16..36..63..98..178..268..solved at 293
      #|0..0..2..5..10..23..40..solved at 54
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..3..solved at 6
      #|0..0..solved at 2
      #|0..0..4..solved at 7
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 10
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..6..9..12..solved at 20
      #|0..0..0..0..1..2..3..4..5..6..9..12..15..23..31..39..solved at 63
      #|0..0..0..1..2..3..6..9..12..solved at 22
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..4..9..solved at 14
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..0..4..12..20..39..62..89..solved at 132
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..8..solved at 12
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..4..solved at 7
      #|0..0..2..6..14..46..85..182..345..630..solved at 708
      #|0..0..1..3..7..13..24..51..78..126..184..solved at 193
      #|0..0..1..3..5..11..21..32..45..63..81..solved at 90
      #|0..0..1..3..7..13..24..53..82..134..193..solved at 202
      #|0..0..1..3..7..12..20..30..40..71..106..solved at 115
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..8..14..solved at 20
      #|0..0..1..3..8..13..solved at 19
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..2..4..10..22..42..solved at 53
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..4..solved at 8
      #|0..0..0..0..0..solved at 5
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..2..5..12..solved at 17
      #|0..0..2..7..14..32..82..191..466..1144..2508..5758..13277..28479..solved at 31328
      #|0..0..1..4..8..15..solved at 34
      #|0..0..1..6..18..solved at 25
      #|0..0..0..2..6..14..solved at 32
      #|0..0..0..solved at 3
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 3 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|7 basis elements and 4 critical pairs
      #|7 basis elements and 3 critical pairs
      #|8 basis elements and 3 critical pairs
      #|8 basis elements and 2 critical pairs
      #|8 basis elements and 1 critical pairs
      #|8 basis elements and 0 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 2 critical pairs
      #|6 basis elements and 1 critical pairs
      #|7 basis elements and 1 critical pairs
      #|7 basis elements and 0 critical pairs
      #|5 basis elements and 3 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|7 basis elements and 5 critical pairs
      #|7 basis elements and 4 critical pairs
      #|8 basis elements and 5 critical pairs
      #|9 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 1 critical pairs
      #|5 basis elements and 0 critical pairs
      #|2 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|5 basis elements and 3 critical pairs
      #|6 basis elements and 4 critical pairs
      #|6 basis elements and 3 critical pairs
      #|7 basis elements and 0 critical pairs
      #|Generating HOL version of proof
      #|0..0..1..5..solved at 10
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..6..solved at 19
      #|0..0..3..8..solved at 22
      #|0..0..2..6..solved at 19
      #|0..0..solved at 2
      #|0..0..3..8..solved at 22
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..6..solved at 22
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..7..22..54..solved at 65
      #|0..0..0..4..11..21..46..76..solved at 89
      #|0..0..2..4..14..solved at 32
      #|0..0..1..2..8..solved at 17
      #|0..0..solved at 2
      #|0..0..1..2..8..solved at 18
      #|0..0..1..2..5..12..21..solved at 30
      #|0..0..1..2..5..12..23..solved at 35
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..2..14..38..solved at 134
      #|0..0..0..2..14..solved at 42
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 8
      #|0..0..solved at 2
      #|0..0..3..7..solved at 11
      #|0..0..solved at 2
      #|0..0..3..7..solved at 11
      #|0..0..solved at 2
      #|0..0..2..5..11..26..solved at 51
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..2..6..solved at 11
      #|0..0..solved at 2
      #|0..0..2..6..solved at 11
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..2..5..15..41..solved at 49
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..19..40..67..101..solved at 127
      #|0..0..2..4..8..18..31..46..solved at 60
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 19
      #|0..0..2..4..8..solved at 16
      #|0..0..2..4..8..28..54..solved at 68
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 19
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..2..4..10..22..solved at 31
      #|0..0..2..4..8..solved at 16
      #|0..0..2..4..solved at 10
      #|0..0..solved at 2
      #|0..0..2..4..solved at 10
      #|0..0..2..4..12..24..solved at 30
      #|0..0..solved at 2
      #|0..0..3..7..15..31..53..solved at 71
      #|0..0..2..5..10..22..44..solved at 56
      #|0..0..2..4..8..solved at 17
      #|0..0..2..4..8..solved at 19
      #|0..0..3..6..13..32..58..solved at 74
      #|0..0..3..6..13..32..58..solved at 70
      #|0..0..2..4..8..solved at 17
      #|0..0..2..4..8..22..48..87..137..213..310..439..solved at 478
      #|0..0..2..4..8..22..48..87..137..213..310..439..solved at 486
      #|0..0..2..4..8..solved at 16
      #|0..0..2..4..8..16..36..71..114..180..267..433..653..908..1270..solved at 1348
      #|Warning: inventing type variables
      #|0..0..2..5..solved at 9
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..8..solved at 20
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..2..4..solved at 8
      #|0..0..0..0..2..6..13..25..solved at 34
      #|0..0..0..0..2..6..13..25..solved at 34
      #|0..0..1..2..5..12..23..38..64..solved at 78
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..1..2..5..12..23..38..64..solved at 78
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..0..0..0..1..3..5..12..solved at 21
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..0..1..2..3..7..15..23..35..49..63..solved at 77
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..2..5..8..solved at 14
      #|0..0..0..0..2..5..8..12..16..20..solved at 28
      #|0..0..1..3..6..9..12..solved at 19
      #|0..0..1..3..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..0..2..5..8..solved at 14
      #|0..0..0..0..2..5..8..12..16..20..solved at 28
      #|0..0..1..3..6..9..12..solved at 19
      #|0..0..1..3..5..solved at 10
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..3..5..solved at 10
      #|0..0..1..3..7..solved at 13
      #|0..0..3..7..15..solved at 28
      #|0..0..solved at 2
      #|0..0..4..9..18..solved at 35
      #|0..0..2..solved at 7
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..22..34..48..69..99..140..211..307..435..642..905..1303..1847..solved at 2499
      #|0..0..1..6..19..47..109..225..399..solved at 564
      #|0..0..0..1..2..3..12..solved at 21
      #|0..0..1..2..5..12..22..36..52..74..106..152..212..321..452..711..1026..1572..2205..3406..5353..8956..solved at 11113
      #|0..0..1..2..5..solved at 13
      #|0..0..2..9..20..43..82..solved at 135
      #|0..0..1..2..5..9..15..22..solved at 40
      #|0..0..0..0..1..2..3..4..5..6..9..12..15..32..solved at 51
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 13
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..5..10..24..51..solved at 66
      #|0..0..solved at 2
      #|0..0..4..8..19..41..solved at 64
      #|0..0..4..8..19..42..solved at 65
      #|0..0..5..10..24..solved at 32
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..5..8..11..14..17..20..36..56..78..109..148..191..248..317..solved at 371
      #|0..0..1..2..5..8..11..14..17..20..36..56..78..109..148..191..248..317..solved at 375
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..0..1..2..3..5..7..9..solved at 17
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..0..1..2..3..4..5..6..9..12..15..21..27..33..solved at 55
      #|0..0..1..2..5..8..11..14..17..20..28..36..44..55..66..77..solved at 97
      #|0..0..1..2..5..8..11..14..17..20..28..36..44..55..66..77..solved at 97
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..5..9..17..26..38..solved at 48
      #|0..0..1..2..7..solved at 12
      #|0..0..1..2..5..9..15..23..34..48..solved at 65
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..1..2..5..11..solved at 18
      #|0..0..1..2..5..solved at 13
      #|0..0..1..solved at 4
      #|0..0..1..2..5..10..18..31..46..63..88..solved at 117
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..solved at 10
      #|0..0..3..6..solved at 10
      #|0..0..solved at 2
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..30..47..76..solved at 120
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..3..8..15..29..58..solved at 87
      #|0..0..1..3..8..15..solved at 21
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..2..5..13..34..70..160..300..605..1071..2263..3998..8099..solved at 12555
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..solved at 10
      #|0..0..2..solved at 7
      #|0..0..3..solved at 8
      #|0..0..2..solved at 6
      #|0..0..3..8..solved at 12
      #|0..0..2..6..solved at 10
      #|0..0..2..solved at 5
      #|0..0..2..5..solved at 10
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..6..9..12..21..30..39..58..77..96..solved at 107
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..7..17..36..76..145..262..solved at 474
      #|0..0..1..6..16..31..71..132..229..443..713..1082..1694..2623..4077..6756..11110..18048..29639..47994..76336..solved at 115499
      #|0..0..2..4..8..22..42..66..112..161..223..297..381..481..707..949..1227..1650..2105..2606..3270..3978..4770..5888..7090..8445..10095..11890..14206..solved at 14609
      #|0..0..2..8..16..42..99..163..346..solved at 408
      #|0..0..1..3..10..solved at 15
      #|0..0..2..4..12..30..56..solved at 64
      #|0..0..2..4..11..26..47..solved at 55
      #|0..0..2..5..13..solved at 18
      #|0..0..1..3..10..solved at 15
      #|0..0..2..4..12..27..47..solved at 54
      #|0..0..2..4..11..26..46..solved at 53
      #|0..0..2..5..13..solved at 18
      #|0..0..1..3..8..14..36..77..126..246..516..1204..3264..solved at 3298
      #|0..0..1..solved at 7
      #|0..0..1..7..15..33..83..171..solved at 204
      #|0..0..2..5..10..33..62..93..150..209..272..339..414..499..747..1045..1349..solved at 1473
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..4..8..12..16..solved at 25
      #|0..0..1..5..14..solved at 20
      #|0..0..2..4..8..16..28..44..solved at 54
      #|0..0..2..solved at 7
      #|0..0..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..3..10..23..57..122..234..solved at 262
      #|0..0..1..4..12..31..76..162..294..558..959..1533..2548..solved at 2588
      #|0..0..2..4..9..25..48..84..142..210..337..solved at 387
      #|0..0..2..5..11..35..65..100..176..254..338..437..544..687..1040..1443..1912..solved at 2135
      #|0..0..1..5..11..solved at 16
      #|0..0..1..3..7..solved at 17
      #|0..0..3..8..18..53..99..155..287..423..569..733..913..1145..1693..2329..3064..solved at 3378
      #|0..0..3..8..18..53..99..155..287..423..569..733..913..1145..1693..2329..3064..solved at 3370
      #|0..0..3..6..14..41..79..141..244..366..591..solved at 701
      #|0..0..3..6..14..41..79..141..244..366..591..solved at 662
      #|0..0..1..2..3..10..21..32..55..solved at 64
      #|0..0..2..solved at 5
      #|0..0..0..4..solved at 12
      #|0..0..0..4..solved at 8
      #|0..0..2..solved at 8
      #|0..0..2..solved at 5
      #|0..0..2..solved at 9
      #|0..0..3..12..30..77..192..408..957..2317..5293..solved at 9312
      #|0..0..2..8..solved at 14
      #|0..0..2..10..solved at 17
      #|0..0..3..11..28..74..192..410..solved at 619
      #|0..0..2..10..31..89..255..622..1544..3861..9467..solved at 9606
      #|0..0..2..7..17..36..76..145..262..solved at 483
      #|0..0..1..6..16..31..71..132..229..443..713..1082..1694..2617..4067..6744..11120..18071..29739..48196..76749..solved at 117331
      #|0..0..2..4..8..22..42..66..112..161..223..297..381..481..707..949..1227..1650..2105..2606..3270..3978..4770..5891..7096..8454..10131..11953..14289..solved at 14763
      #|0..0..2..8..16..42..99..163..346..solved at 408
      #|0..0..2..4..12..27..48..solved at 56
      #|0..0..2..5..13..solved at 18
      #|0..0..1..3..10..solved at 15
      #|0..0..2..4..11..29..55..solved at 63
      #|0..0..2..4..12..27..47..solved at 54
      #|0..0..2..5..13..solved at 18
      #|0..0..1..3..10..solved at 15
      #|0..0..2..4..11..26..46..solved at 53
      #|0..0..1..3..8..14..36..77..126..246..516..1202..3262..solved at 3309
      #|0..0..1..solved at 7
      #|0..0..1..7..15..33..83..171..solved at 204
      #|0..0..2..5..10..33..62..93..150..209..272..339..414..499..749..1049..1355..solved at 1479
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..1..5..14..solved at 20
      #|0..0..1..4..8..12..16..solved at 27
      #|0..0..2..4..8..16..28..45..solved at 55
      #|0..0..2..solved at 7
      #|0..0..1..solved at 5
      #|0..0..2..solved at 7
      #|0..0..2..6..16..41..78..solved at 112
      #|0..0..3..solved at 6
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 11
      #|0..0..2..5..11..43..97..169..307..507..781..1260..1924..solved at 2571
      #|0..0..2..5..11..40..91..161..351..626..solved at 723
      #|0..0..1..4..11..30..75..161..294..559..961..1532..2548..solved at 2599
      #|0..0..2..4..10..26..49..86..143..211..338..solved at 362
      #|0..0..2..5..11..35..65..100..176..254..338..437..544..687..1042..1447..1918..solved at 2141
      #|0..0..1..5..11..solved at 16
      #|0..0..1..3..7..solved at 17
      #|0..0..3..8..18..53..99..155..287..423..569..733..913..1145..1695..2333..3070..solved at 3384
      #|0..0..3..8..18..53..99..155..287..423..569..733..913..1145..1695..2333..3070..solved at 3376
      #|0..0..3..6..16..43..81..145..246..368..593..solved at 658
      #|0..0..3..6..16..43..81..145..246..368..593..solved at 619
      #|0..0..1..2..3..10..21..32..55..solved at 64
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 8
      #|0..0..0..0..4..8..12..32..70..solved at 82
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 8
      #|0..0..2..5..11..29..63..103..180..solved at 196
      #|0..0..0..solved at 3
      #|0..0..1..4..solved at 8
      #|0..0..2..5..11..29..63..103..180..solved at 196
      #|0..0..1..3..8..18..37..58..91..126..165..204..271..346..451..613..783..1037..1319..1611..1959..2388..2833..3328..solved at 3724
      #|0..0..1..3..8..18..37..58..91..126..165..204..271..346..451..613..783..1037..1319..1611..1959..2387..2831..3323..solved at 3718
      #|0..0..1..2..solved at 6
      #|0..0..0..1..3..5..7..9..11..solved at 18
      #|0..0..1..2..solved at 6
      #|0..0..0..1..3..5..7..9..11..solved at 18
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..7..solved at 11
      #|0..0..0..4..13..solved at 25
      #|0..0..2..7..15..39..100..234..587..1410..3140..7378..16891..solved at 18714
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..15..24..33..44..67..90..125..solved at 185
      #|0..0..1..2..5..8..11..solved at 19
      #|0..0..1..2..5..9..15..30..47..76..solved at 121
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..0..0..1..3..5..12..21..41..70..112..159..242..330..451..600..781..1008..1316..1670..solved at 2062
      #|0..0..1..solved at 4
      #|0..0..2..8..19..solved at 25
      #|0..0..2..8..18..solved at 24
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..27..41..66..107..solved at 125
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..3..6..19..42..78..127..186..270..412..638..solved at 773
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..4..8..23..51..93..156..solved at 190
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..solved at 9
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 9
      #|0..0..solved at 2
      #|0..0..1..2..solved at 7
      #|0..0..solved at 2
      #|0..0..1..2..solved at 7
      #|0..0..1..2..8..17..53..104..solved at 158
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..2..4..11..20..34..72..114..190..381..solved at 438
      #|0..0..solved at 2
      #|0..0..2..4..10..solved at 16
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..2..5..9..15..solved at 22
      #|0..0..solved at 2
      #|0..0..3..6..12..25..46..94..155..254..479..solved at 599
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..53..70..97..132..167..210..282..354..455..576..697..838..1034..1230..1481..solved at 1835
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..8..29..83..252..796..2457..solved at 6383
      #|0..0..1..2..6..solved at 11
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..1..5..18..39..95..203..357..828..1513..2671..4683..8315..solved at 12845
      #|Warning: inventing type variables
      #|0..0..3..6..13..solved at 24
      #|0..0..2..4..8..16..28..43..67..95..155..236..348..490..727..solved at 823
      #|0..0..4..8..19..solved at 30
      #|0..0..3..6..solved at 13
      #|0..0..1..7..15..31..64..111..solved at 125
      #|0..0..solved at 2
      #|0..0..1..7..15..31..64..111..solved at 125
      #|0..0..0..1..3..7..20..solved at 34
      #|0..0..1..solved at 4
      #|0..0..1..2..5..9..15..35..solved at 65
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|0..0..0..1..solved at 6
      #|0..0..0..0..solved at 5
      #|0..0..0..0..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..solved at 11
      #|0..0..solved at 2
      #|0..0..1..2..5..10..20..solved at 31
      #|0..0..solved at 2
      #|0..0..1..5..solved at 9
      #|0..0..3..7..solved at 11
      #|0..0..2..4..12..24..44..84..solved at 142
      #|Warning: inventing type variables
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..1..solved at 4
      #|0..0..1..2..10..22..49..93..171..282..522..811..solved at 842
      #|0..0..1..2..5..9..15..23..solved at 37
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..5..9..15..30..47..76..solved at 121
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..0..2..4..8..solved at 18
      #|0..0..1..2..5..solved at 13
      #|0..0..3..11..31..solved at 42
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..2..4..solved at 8
      #|0..0..solved at 2
      #|0..0..2..solved at 5
      #|0..0..4..8..18..34..solved at 48
      #|0..0..2..4..solved at 8
      #|0..0..4..8..18..34..solved at 48
      #|0..0..2..4..8..16..39..83..147..248..472..749..1436..solved at 2196
      #|0..0..4..8..18..solved at 32
      #|0..0..2..4..8..solved at 14
      #|0..0..1..3..solved at 8
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..11..25..55..100..209..399..solved at 697
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..solved at 26
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..solved at 12
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..2..3..27..62..115..232..373..528..901..1355..1992..3226..4642..6943..11993..17782..25228..solved at 26787
      #|0..0..1..2..3..27..62..115..232..375..534..921..1398..2034..3299..4800..7116..12226..18239..26036..solved at 27625
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..solved at 9
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..5..11..30..94..solved at 127
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..4..8..18..34..solved at 45
      #|0..0..4..8..18..34..65..114..169..250..357..480..719..986..1285..solved at 1469
      #|0..0..solved at 2
      #|0..0..3..solved at 7
      #|0..0..1..solved at 5
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..8..solved at 13
      #|0..0..2..4..8..solved at 13
      #|0..0..1..2..6..36..79..solved at 105
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..2..solved at 6
      #|0..0..solved at 2
      #|0..0..2..4..8..16..solved at 24
      #|0..0..solved at 2
      #|0..0..2..4..8..16..28..45..solved at 56
      #|0..0..1..2..3..27..62..115..232..373..528..901..1355..1992..3226..4642..6943..11993..17782..25228..solved at 26787
      #|0..0..1..2..solved at 6
      #|0..0..3..solved at 7
      #|0..0..3..solved at 7
      #|0..0..solved at 4
      #|0..0..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..1..solved at 6
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..2..4..solved at 11
      #|0..0..2..6..13..25..56..95..152..224..327..455..690..976..solved at 1019
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..6..15..30..73..134..229..368..553..800..1208..1747..2508..3645..5152..7046..solved at 7159
      #|0..0..3..6..9..solved at 14
      #|0..0..3..6..9..solved at 14
      #|0..0..2..5..8..solved at 18
      #|0..0..2..solved at 6
      #|0..0..1..3..7..13..30..solved at 37
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..5..15..30..solved at 36
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..5..15..solved at 22
      #|0..0..2..6..22..76..261..solved at 597
      #|0..0..1..2..7..13..26..42..67..97..161..234..375..537..790..1087..1727..2450..solved at 2485
      #|0..0..0..solved at 3
      #|0..0..2..6..15..30..77..142..259..422..679..1002..1619..2374..3785..5636..9224..13422..solved at 13525
      #|0..0..1..2..5..9..15..23..31..39..57..75..103..solved at 139
      #|0..0..1..2..6..11..19..34..49..70..117..164..237..386..553..836..1215..1685..2287..solved at 2745
      #|0..0..1..solved at 5
      #|0..0..1..2..4..9..15..solved at 21
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..26..38..52..75..98..130..solved at 171
      #|0..0..solved at 2
      #|0..0..1..2..5..11..19..solved at 26
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..4..12..30..solved at 51
      #|0..0..solved at 2
      #|0..0..1..3..7..14..32..solved at 40
      #|0..0..solved at 2
      #|0..0..1..3..7..14..30..solved at 38
      #|0..0..2..4..10..18..30..solved at 46
      #|0..0..2..4..8..16..28..59..103..173..solved at 212
      #|0..0..2..4..solved at 8
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..3..6..solved at 10
      #|0..0..2..4..8..26..55..85..141..solved at 150
      #|0..0..1..4..13..29..64..122..204..solved at 247
      #|0..0..1..7..18..38..78..147..solved at 161
      #|0..0..1..solved at 4
      #|1 basis elements and 0 critical pairs
      #|3 basis elements and 0 critical pairs
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..1..2..3..7..13..21..32..solved at 48
      #|0..0..1..2..solved at 8
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..6..15..30..73..134..229..368..553..800..1208..1747..2508..3645..5152..7046..solved at 7159
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..8..solved at 12
      #|0..0..1..5..15..31..solved at 37
      #|0..0..3..solved at 6
      #|0..0..3..solved at 6
      #|0..0..3..6..9..25..47..79..153..solved at 167
      #|0..0..3..6..9..25..48..84..158..solved at 175
      #|0..0..2..5..8..19..37..63..117..solved at 165
      #|0..0..2..solved at 6
      #|0..0..1..2..3..4..9..22..35..56..81..solved at 94
      #|0..0..1..solved at 4
      #|0..0..2..9..16..26..59..solved at 68
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..1..5..15..solved at 22
      #|0..0..2..6..22..76..261..solved at 597
      #|0..0..1..2..7..13..26..42..67..97..161..234..375..537..790..1087..1727..2450..solved at 2485
      #|0..0..2..5..10..21..39..63..93..148..228..393..701..1290..2397..solved at 3736
      #|0..0..0..solved at 3
      #|0..0..2..6..15..30..77..142..253..408..639..934..1487..2172..3341..4925..7743..11077..solved at 11180
      #|0..0..2..5..10..25..47..75..111..172..258..425..731..1326..2461..4773..8965..solved at 14712
      #|0..0..1..2..5..9..15..23..31..39..57..75..103..solved at 139
      #|0..0..1..2..6..11..19..34..49..70..117..164..237..386..553..836..1213..1681..2277..solved at 2731
      #|0..0..1..solved at 5
      #|0..0..1..2..4..9..15..solved at 21
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..26..38..52..75..98..130..solved at 171
      #|0..0..solved at 2
      #|0..0..1..2..5..11..19..solved at 26
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..solved at 7
      #|0..0..solved at 2
      #|0..0..1..4..10..25..solved at 41
      #|0..0..1..solved at 4
      #|0..0..2..4..10..18..30..solved at 46
      #|0..0..2..4..8..16..28..59..103..173..solved at 214
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..solved at 6
      #|0..0..0..1..2..3..8..solved at 16
      #|0..0..0..0..solved at 4
      #|0..0..2..4..solved at 8
      #|0..0..1..2..7..14..21..solved at 28
      #|0..0..3..6..solved at 10
      #|0..0..2..4..8..26..55..85..141..solved at 150
      #|0..0..1..4..13..29..64..122..204..solved at 247
      #|0..0..1..7..18..38..78..147..solved at 161
      #|0..0..1..2..6..12..28..48..72..100..147..195..316..458..652..894..1207..1592..2128..2732..3491..4404..5471..6812..8440..10222..12256..14610..17294..solved at 19757
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 5
      #|0..0..1..3..5..10..19..31..60..103..157..249..361..504..748..1123..1718..2921..solved at 3656
      #|Warning: inventing type variables
      #|0..0..1..3..7..16..35..68..116..212..392..759..solved at 1033
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..3..8..19..39..solved at 69
      #|0..0..solved at 2
      #|0..0..1..5..20..solved at 25
      #|0..0..solved at 2
      #|0..0..2..8..27..solved at 33
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..solved at 31
      #|0..0..2..solved at 6
      #|0..0..1..2..5..11..solved at 17
      #|0..0..2..4..10..19..solved at 25
      #|0..0..1..solved at 4
      #|0..0..2..solved at 6
      #|0..0..0..1..2..3..5..7..9..solved at 16
      #|0..0..1..2..5..9..15..30..47..76..solved at 127
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..1..4..solved at 9
      #|0..0..1..2..5..9..15..30..47..76..solved at 124
      #|0..0..1..2..5..9..15..22..solved at 36
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..10..solved at 16
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..1..2..5..9..15..solved at 30
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..5..9..solved at 16
      #|0..0..1..2..5..9..solved at 16
      #|0..0..0..0..4..9..18..30..solved at 42
      #|0..0..0..0..0..4..10..16..26..36..46..64..82..100..131..162..193..solved at 219
      #|0..0..0..1..2..3..5..7..9..solved at 16
      #|0..0..1..2..5..9..15..40..67..116..solved at 201
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..6..12..27..48..solved at 81
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..8..15..solved at 40
      #|0..0..solved at 2
      #|0..0..0..1..2..3..5..7..9..solved at 16
      #|0..0..1..3..5..10..19..32..60..solved at 97
      #|0..0..1..3..5..10..18..28..52..solved at 83
      #|0..0..2..5..8..17..31..47..86..solved at 135
      #|0..0..1..3..5..10..18..28..51..solved at 81
      #|0..0..2..5..8..17..31..47..87..solved at 133
      #|0..0..2..5..8..17..31..49..92..solved at 144
      #|0..0..3..7..11..24..43..62..111..solved at 167
      #|0..0..1..2..5..9..15..40..67..116..solved at 198
      #|0..0..2..4..8..16..29..65..127..215..solved at 297
      #|0..0..2..4..8..16..31..73..144..245..solved at 327
      #|0..0..3..6..11..23..45..104..216..372..solved at 528
      #|0..0..2..4..8..16..29..65..128..217..solved at 299
      #|0..0..3..6..11..23..43..96..200..344..solved at 500
      #|0..0..3..6..11..23..43..90..185..310..solved at 396
      #|0..0..4..8..14..30..57..127..269..465..solved at 707
      #|0..0..2..4..8..16..30..69..136..231..solved at 313
      #|0..0..3..6..11..23..42..92..192..330..solved at 486
      #|0..0..3..6..11..23..44..94..193..324..solved at 410
      #|0..0..4..8..14..30..56..123..261..451..solved at 693
      #|0..0..3..6..11..23..42..86..177..296..solved at 382
      #|0..0..4..8..14..30..54..115..245..423..solved at 665
      #|0..0..4..8..14..30..54..103..214..353..solved at 447
      #|0..0..5..10..17..37..66..138..294..508..solved at 848
      #|0..0..2..4..8..16..30..69..135..229..solved at 311
      #|0..0..3..6..11..23..42..92..189..324..solved at 480
      #|0..0..3..6..11..23..44..94..194..326..solved at 412
      #|0..0..4..8..14..30..56..123..260..449..solved at 691
      #|0..0..3..6..11..23..44..94..194..326..solved at 412
      #|0..0..4..8..14..30..56..123..260..449..solved at 691
      #|0..0..4..8..14..30..56..111..233..387..solved at 481
      #|0..0..5..10..17..37..68..146..311..538..solved at 878
      #|0..0..3..6..11..23..45..98..202..340..solved at 426
      #|0..0..4..8..14..30..55..119..252..435..solved at 677
      #|0..0..4..8..14..30..57..115..241..401..solved at 495
      #|0..0..5..10..17..37..67..142..303..524..solved at 864
      #|0..0..4..8..14..30..57..115..241..401..solved at 495
      #|0..0..5..10..17..37..67..142..303..524..solved at 864
      #|0..0..5..10..17..37..67..124..260..426..solved at 532
      #|0..0..6..12..20..44..77..157..334..577..solved at 1027
      #|0..0..2..4..8..16..29..65..126..213..solved at 295
      #|0..0..3..6..11..23..43..96..198..340..solved at 465
      #|0..0..3..6..11..23..43..90..185..310..solved at 395
      #|0..0..4..8..14..30..57..127..269..465..solved at 673
      #|0..0..3..6..11..23..43..90..185..310..solved at 395
      #|0..0..4..8..14..30..57..127..269..465..solved at 673
      #|0..0..4..8..14..30..55..107..224..371..solved at 463
      #|0..0..5..10..17..37..69..150..320..554..solved at 857
      #|0..0..3..6..11..23..44..94..193..324..solved at 409
      #|0..0..4..8..14..30..56..123..261..451..solved at 659
      #|0..0..4..8..14..30..56..111..232..385..solved at 477
      #|0..0..5..10..17..37..68..146..312..540..solved at 843
      #|0..0..4..8..14..30..56..111..232..385..solved at 477
      #|0..0..5..10..17..37..68..146..312..540..solved at 843
      #|0..0..5..10..17..37..66..120..251..410..solved at 513
      #|0..0..6..12..20..44..78..161..343..593..solved at 1003
      #|0..0..3..6..11..23..42..86..176..294..solved at 379
      #|0..0..4..8..14..30..54..115..242..417..solved at 625
      #|0..0..4..8..14..30..54..103..217..359..solved at 451
      #|0..0..5..10..17..37..66..138..295..510..solved at 813
      #|0..0..4..8..14..30..56..111..233..387..solved at 479
      #|0..0..5..10..17..37..68..146..311..538..solved at 841
      #|0..0..5..10..17..37..66..120..254..416..solved at 519
      #|0..0..6..12..20..44..78..161..344..595..solved at 1005
      #|0..0..4..8..14..30..57..115..241..401..solved at 493
      #|0..0..5..10..17..37..67..142..303..524..solved at 827
      #|0..0..5..10..17..37..67..124..262..430..solved at 533
      #|0..0..6..12..20..44..77..157..336..581..solved at 991
      #|0..0..5..10..17..37..69..132..278..458..solved at 561
      #|0..0..6..12..20..44..79..165..352..609..solved at 1019
      #|0..0..6..12..20..44..77..133..279..451..solved at 569
      #|0..0..7..14..23..51..87..172..365..630..solved at 1159
      #|0..0..1..8..31..110..474..1716..solved at 3337
      #|0..0..0..1..2..3..5..7..9..solved at 16
      #|0..0..1..2..5..9..15..40..67..116..solved at 201
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..solved at 22
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..3..solved at 7
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..2..4..7..19..solved at 33
      #|0..0..1..2..3..10..solved at 17
      #|0..0..2..4..7..19..solved at 33
      #|0..0..1..2..3..10..solved at 16
      #|0..0..3..6..17..36..64..solved at 95
      #|0..0..2..4..13..27..47..solved at 60
      #|0..0..1..2..6..12..27..solved at 44
      #|0..0..solved at 2
      #|0..0..1..3..8..14..solved at 20
      #|0..0..1..3..8..13..solved at 19
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..5..8..solved at 16
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..0..1..9..solved at 20
      #|0..0..0..0..3..12..solved at 27
      #|0..0..1..2..6..16..solved at 31
      #|0..0..solved at 2
      #|0..0..1..2..10..23..45..73..109..150..237..341..solved at 482
      #|0..0..2..7..17..57..111..252..solved at 259
      #|0..0..1..2..5..9..15..24..33..44..67..90..125..186..247..334..524..solved at 604
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 7
      #|0..0..1..2..6..11..19..28..37..46..73..100..145..212..279..368..509..650..841..1124..1407..1782..2305..2828..3499..solved at 4403
      #|0..0..1..2..6..12..25..47..84..141..245..solved at 353
      #|0..0..1..2..3..7..35..80..139..252..387..solved at 519
      #|0..0..1..2..3..7..35..80..139..252..387..solved at 463
      #|0..0..1..2..6..11..19..29..39..50..91..141..235..375..577..845..1399..solved at 1533
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..6..12..24..45..76..125..208..solved at 288
      #|0..0..2..4..8..16..28..44..69..101..151..223..solved at 286
      #|0..0..2..4..8..16..28..44..69..100..149..220..309..441..solved at 521
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..6..11..19..38..65..106..192..292..436..solved at 553
      #|0..0..2..4..9..18..52..121..210..359..620..solved at 701
      #|0..0..2..4..9..18..52..121..210..359..620..solved at 878
      #|0..0..3..6..12..25..83..212..381..638..1118..1786..2598..solved at 2715
      #|Warning: inventing type variables
      #|0..0..1..2..7..13..27..43..69..98..153..212..305..432..589..787..1065..1365..1753..2218..2731..3327..4085..4879..5831..solved at 6125
      #|0..0..1..2..7..13..27..43..69..98..153..212..305..432..589..787..1063..1361..1745..2206..2715..3307..4060..4849..5795..6839..7919..9094..10526..11984..13723..solved at 14089
      #|0..0..1..2..7..13..27..43..69..98..153..212..305..410..545..699..915..1153..1461..1852..2291..2819..3481..4179..5007..5941..6911..7984..9353..10748..12463..14302..16229..18272..20734..23204..26101..solved at 26928
      #|0..0..1..2..7..13..27..43..69..98..153..212..305..410..545..699..915..1153..1461..1852..2291..2819..3479..4175..4999..5929..6895..7964..9326..10714..12419..14242..16153..18174..20613..23060..25933..29025..32229..35676..39609..43606..48073..solved at 49267
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..7..19..42..78..137..solved at 187
      #|0..0..1..2..7..19..42..78..137..solved at 187
      #|0..0..1..2..3..7..15..33..92..182..286..491..717..1000..1344..solved at 1660
      #|0..0..1..2..3..7..15..33..92..182..286..491..717..1000..1344..solved at 1547
      #|0..0..1..2..7..13..26..42..66..109..184..282..450..645..906..1214..1585..solved at 1922
      #|0..0..1..2..7..13..26..42..66..109..184..282..450..645..906..1214..1585..solved at 1922
      #|0..0..1..2..6..12..25..41..68..113..197..307..500..726..1041..1410..1881..solved at 2329
      #|0..0..1..2..6..12..25..41..68..113..197..307..500..726..1041..1410..1881..solved at 2329
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..1..2..7..19..42..78..137..solved at 187
      #|0..0..1..2..3..7..13..23..41..70..112..191..solved at 250
      #|Warning: inventing type variables
      #|0..0..1..2..7..19..42..78..137..solved at 187
      #|0..0..2..4..14..35..68..solved at 84
      #|0..0..2..4..14..35..68..solved at 104
      #|Warning: inventing type variables
      #|0..0..1..2..solved at 6
      #|0..0..1..2..7..19..42..78..140..solved at 193
      #|0..0..2..4..16..39..78..solved at 101
      #|0..0..2..4..16..39..78..solved at 121
      #|0..0..2..4..12..33..80..solved at 109
      #|0..0..1..2..3..7..28..58..93..156..224..320..452..612..798..1098..1416..1822..2337..2900..3583..solved at 4191
      #|0..0..2..4..12..33..80..solved at 89
      #|0..0..1..2..3..7..28..58..93..156..224..320..452..612..798..1098..1416..1822..2337..2900..3583..solved at 4521
      #|0..0..1..2..9..26..54..solved at 83
      #|0..0..1..2..3..7..20..41..67..110..157..227..331..463..620..867..1133..1468..1887..2352..2941..solved at 3821
      #|0..0..1..2..9..26..54..solved at 63
      #|0..0..1..2..3..7..20..41..67..110..157..227..331..463..620..867..1133..1468..1887..2352..2941..solved at 3463
      #|0..0..1..2..solved at 6
      #|0..0..2..4..solved at 9
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 6
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..1..2..6..12..25..solved at 45
      #|0..0..1..2..3..10..solved at 17
      #|0..0..1..2..9..26..53..solved at 82
      #|0..0..solved at 2
      #|0..0..1..2..9..26..53..solved at 62
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..22..29..36..67..104..175..273..solved at 350
      #|0..0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..6..12..25..41..67..solved at 102
      #|0..0..1..2..3..7..17..30..46..70..97..140..solved at 190
      #|0..0..1..2..9..26..53..solved at 82
      #|0..0..0..solved at 3
      #|0..0..1..2..9..26..53..solved at 62
      #|0..0..0..solved at 3
      #|0..0..1..2..5..9..15..22..29..36..53..70..97..161..232..370..554..815..1134..1579..2071..2741..3531..4571..5783..7374..solved at 8357
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..1..3..11..33..69..solved at 111
      #|0..0..1..3..11..33..69..solved at 89
      #|0..0..1..4..13..solved at 18
      #|0..0..1..4..13..solved at 19
      #|0..0..1..4..13..solved at 19
      #|0..0..1..2..solved at 6
      #|0..0..1..3..11..31..61..114..201..302..473..solved at 633
      #|0..0..1..3..11..31..61..114..201..302..473..solved at 562
      #|0..0..1..4..12..27..55..116..196..solved at 236
      #|0..0..1..4..12..27..55..108..178..solved at 219
      #|0..0..2..6..19..50..101..solved at 143
      #|0..0..2..6..19..50..101..solved at 121
      #|0..0..2..7..21..solved at 26
      #|0..0..2..7..21..solved at 27
      #|0..0..1..2..5..11..19..32..solved at 51
      #|0..0..2..5..solved at 9
      #|Warning: inventing type variables
      #|0..0..1..6..11..28..59..115..212..391..solved at 471
      #|Warning: inventing type variables
      #|0..0..1..3..solved at 9
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 12
      #|0..0..solved at 2
      #|0..0..1..solved at 5
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 8
      #|0..0..3..7..solved at 12
      #|0..0..3..7..solved at 14
      #|0..0..3..8..solved at 17
      #|0..0..3..7..solved at 15
      #|0..0..3..solved at 7
      #|0..0..3..solved at 8
      #|0..0..3..solved at 6
      #|0..0..3..solved at 8
      #|0..0..3..7..solved at 12
      #|0..0..3..7..solved at 14
      #|0..0..3..8..solved at 17
      #|0..0..2..5..solved at 14
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..2..5..10..17..solved at 26
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|Warning: inventing type variables
      #|0..0..0..solved at 3
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..3..solved at 7
      #|0..0..3..6..31..114..731..5973..solved at 6087
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..solved at 16
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..solved at 6
      #|2 basis elements and 1 critical pairs
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..solved at 6
      #|0..0..1..2..5..9..solved at 16
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|4 basis elements and 1 critical pairs
      #|5 basis elements and 2 critical pairs
      #|6 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..solved at 6
      #|2 basis elements and 1 critical pairs
      #|3 basis elements and 2 critical pairs
      #|4 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|0..0..0..3..solved at 15
      #|0..0..0..3..solved at 11
      #|0..0..0..3..solved at 8
      #|0..0..1..6..20..solved at 25
      #|0..0..1..6..solved at 11
      #|0..0..2..6..solved at 10
      #|0..0..6..15..30..57..93..240..443..751..1191..1678..solved at 1698
      #|0..0..3..6..15..27..45..162..320..559..solved at 658
      #|0..0..3..6..15..27..45..162..320..559..solved at 636
      #|0..0..3..6..15..27..45..162..320..559..solved at 614
      #|0..0..solved at 2
      #|0..0..1..6..11..16..21..26..31..36..69..118..167..268..369..470..571..672..773..930..1087..1244..1401..1558..1715..1872..2029..2482..solved at 2672
      #|0..0..1..5..19..51..153..389..solved at 404
      #|0..0..1..6..20..55..solved at 73
      #|0..0..1..7..26..86..385..1315..4597..16836..solved at 22052
      #|0..0..1..7..26..86..385..1315..4597..16836..solved at 20964
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 18
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..0..2..4..9..15..24..solved at 31
      #|0..0..1..2..5..9..15..solved at 22
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..1..2..3..4..solved at 10
      #|0..0..solved at 2
      #|0..0..0..solved at 5
      #|0..0..3..solved at 10
      #|0..0..0..solved at 3
      #|0..0..3..solved at 8
      #|0..0..0..solved at 7
      #|0..0..3..solved at 6
      #|0..0..1..2..5..10..17..25..33..41..53..65..81..101..solved at 129
      #|0..0..1..2..5..10..17..25..33..41..53..65..81..101..solved at 129
      #|0..0..1..2..5..10..17..25..33..41..53..65..81..101..solved at 129
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..solved at 2
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 18
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 18
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 18
      #|0..0..2..7..16..32..58..96..140..solved at 208
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..7..14..27..53..102..157..249..375..solved at 392
      #|0..0..2..7..14..27..53..102..157..249..375..solved at 393
      #|0..0..2..7..14..27..53..102..157..249..375..solved at 392
      #|0..0..2..7..14..27..53..102..157..249..375..solved at 392
      #|0..0..solved at 2
      #|0..0..4..8..18..31..54..81..108..137..solved at 154
      #|0..0..2..7..14..27..53..102..157..249..375..solved at 392
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 18
      #|0..0..2..7..16..32..58..96..140..solved at 202
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..5..12..28..52..92..solved at 99
      #|0..0..2..7..14..30..63..118..210..355..581..898..1363..2027..2955..4208..7512..solved at 8422
      #|0..0..2..7..14..30..63..118..210..355..581..898..1363..2027..2955..4208..7512..solved at 8422
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..7..solved at 15
      #|0..0..2..7..14..27..53..102..157..249..375..solved at 392
      #|0..0..2..5..11..23..45..solved at 56
      #|0..0..1..7..solved at 13
      #|0..0..2..7..14..27..53..102..157..249..375..solved at 394
      #|0..0..2..5..11..23..45..solved at 56
      #|0..0..1..3..9..17..32..60..91..146..256..380..584..890..1218..1753..4545..9808..solved at 18336
      #|0..0..2..7..16..36..78..152..366..800..1966..5287..solved at 13568
      #|0..0..1..3..11..22..48..87..154..259..439..solved at 530
      #|0..0..1..3..15..45..136..365..964..solved at 1001
      #|0..0..1..7..23..69..235..664..1954..5697..15898..solved at 17616
      #|0..0..1..2..3..8..18..solved at 25
      #|0..0..1..6..20..57..154..357..847..2060..4798..11475..solved at 17565
      #|0..0..2..7..26..65..161..378..895..2233..5714..15091..solved at 37707
      #|0..0..1..5..14..29..68..125..275..576..981..1768..3192..5190..solved at 5435
      #|0..0..0..solved at 3
      #|0..0..1..5..12..28..52..92..solved at 99
      #|0..0..0..solved at 3
      #|0..0..2..4..10..18..30..solved at 43
      #|0..0..2..7..23..61..153..solved at 189
      #|0..0..1..2..3..solved at 8
      #|0..0..1..5..17..50..156..454..solved at 740
      #|0..0..1..2..solved at 7
      #|0..0..1..6..solved at 10
      #|0..0..1..2..3..7..12..17..solved at 29
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..4..16..49..106..240..556..1153..solved at 1210
      #|0..0..4..16..49..106..240..556..solved at 620
      #|0..0..4..18..55..125..291..603..1289..2894..6501..solved at 9714
      #|0..0..4..18..55..125..291..604..1290..2881..solved at 3912
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..3..15..34..78..146..258..solved at 265
      #|0..0..2..6..14..22..39..solved at 47
      #|0..0..5..22..47..99..192..362..592..969..1601..2475..3764..5544..7710..10608..20736..solved at 36698
      #|0..0..1..7..24..47..115..271..505..1412..2825..5328..9372..16090..24002..36134..56889..88114..solved at 99829
      #|0..0..1..5..19..solved at 26
      #|0..0..1..5..20..45..94..178..294..solved at 321
      #|0..0..2..4..6..8..10..12..14..solved at 23
      #|0..0..solved at 2
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..3..15..34..78..146..258..solved at 310
      #|0..0..4..8..18..34..59..solved at 93
      #|0..0..2..6..23..56..128..274..594..1242..2591..5275..solved at 5743
      #|0..0..1..5..17..44..131..solved at 148
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..0..0..3..8..15..24..35..solved at 47
      #|0..0..1..9..30..57..129..312..587..1276..2448..4413..7355..12025..18150..27446..44198..68030..solved at 80220
      #|0..0..1..solved at 7
      #|0..0..2..11..28..62..134..solved at 211
      #|0..0..1..solved at 7
      #|0..0..1..solved at 5
      #|0..0..2..16..solved at 42
      #|0..0..6..17..58..171..430..885..1670..3123..6050..solved at 6347
      #|0..0..6..17..58..171..424..853..1631..3135..6357..13143..solved at 13457
      #|0..0..6..17..58..171..424..853..1563..2885..5741..11801..solved at 12846
      #|0..0..6..27..114..395..1081..solved at 1092
      #|0..0..6..27..114..395..1081..solved at 1104
      #|0..0..6..27..114..395..1080..2306..solved at 2356
      #|0..0..2..solved at 5
      #|0..0..2..solved at 6
      #|0..0..2..4..8..16..solved at 30
      #|0..0..2..4..8..16..solved at 26
      #|0..0..2..4..8..16..30..46..62..84..solved at 106
      #|0..0..7..14..21..28..35..42..49..solved at 58
      #|0..0..7..14..21..28..35..42..49..solved at 62
      #|0..0..4..8..12..16..20..24..28..solved at 37
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..3..15..34..78..146..258..solved at 355
      #|0..0..3..15..34..78..146..258..solved at 265
      #|0..0..3..15..34..78..146..258..solved at 310
      #|0..0..2..6..18..30..54..solved at 61
      #|0..0..2..6..18..30..54..solved at 63
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..3..6..15..27..45..solved at 58
      #|0..0..3..6..15..27..45..solved at 58
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..10..34..79..195..388..736..1565..3026..5625..10432..18042..30370..50051..79492..solved at 85388
      #|0..0..1..10..34..79..195..388..736..1565..3026..5625..10430..18039..30367..50046..79479..solved at 85317
      #|0..0..1..2..3..4..solved at 29
      #|0..0..4..12..34..76..172..355..733..solved at 806
      #|0..0..4..12..34..76..172..solved at 191
      #|0..0..4..13..41..103..251..solved at 321
      #|0..0..4..13..41..103..251..solved at 321
      #|0..0..4..13..41..solved at 55
      #|0..0..4..13..41..solved at 55
      #|0..0..1..2..3..7..12..17..solved at 30
      #|0..0..1..2..3..7..12..17..solved at 30
      #|0..0..2..5..8..11..14..17..20..23..26..29..32..solved at 47
      #|0..0..0..solved at 3
      #|0..0..0..2..4..6..8..10..12..14..16..19..22..25..29..33..37..41..45..49..53..57..61..65..69..73..77..81..85..89..93..97..101..105..109..113..119..125..solved at 155
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..5..19..41..82..153..259..383..solved at 404
      #|0..0..5..19..41..82..153..259..383..solved at 398
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..solved at 3
      #|0..0..0..2..4..6..8..10..12..15..18..21..24..27..31..35..39..43..47..51..55..59..63..67..71..75..79..83..87..91..95..99..103..107..111..115..solved at 145
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..2..9..38..128..344..709..solved at 1167
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..7..33..119..325..651..977..1303..1629..solved at 1968
      #|0..0..0..solved at 3
      #|0..0..0..2..4..6..8..10..12..14..16..19..22..25..29..33..37..41..45..49..53..57..61..65..69..73..77..81..85..89..93..97..101..105..109..113..119..125..solved at 155
      #|0..0..0..3..solved at 11
      #|0..0..0..3..solved at 7
      #|0..0..1..6..solved at 10
      #|0..0..2..8..24..40..68..solved at 76
      #|0..0..3..6..13..solved at 26
      #|0..0..4..8..16..29..53..136..248..solved at 261
      #|0..0..2..4..6..8..solved at 18
      #|0..0..2..4..6..8..16..25..34..47..60..73..86..99..112..125..138..151..solved at 197
      #|0..0..2..4..6..8..10..12..solved at 25
      #|0..0..3..7..11..15..19..23..27..31..35..39..43..solved at 60
      #|0..0..0..solved at 3
      #|0..0..0..2..4..6..8..10..12..14..16..19..22..25..29..33..37..41..45..49..53..57..61..65..69..73..77..81..85..89..93..97..101..105..109..113..119..125..solved at 155
      #|0..0..2..4..6..8..solved at 16
      #|0..0..2..4..6..8..solved at 16
      #|0..0..2..4..6..8..solved at 16
      #|0..0..2..4..6..8..solved at 16
      #|0..0..2..9..28..47..76..111..173..564..1207..2335..3463..solved at 3477
      #|0..0..2..9..28..47..76..111..173..564..1207..2335..3463..solved at 3479
      #|0..0..2..5..8..11..14..17..20..23..26..29..32..solved at 47
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..3..15..34..78..146..258..solved at 265
      #|0..0..2..6..14..22..39..solved at 47
      #|0..0..solved at 3
      #|0..0..1..8..25..48..110..259..479..1028..1949..3498..5849..9608..14373..21585..34898..53750..solved at 65018
      #|0..0..1..8..25..48..110..259..479..1028..1949..3498..5849..9608..14373..21585..34898..53750..solved at 65020
      #|0..0..3..7..11..15..19..23..27..31..35..39..43..solved at 60
      #|0..0..1..5..14..27..43..solved at 50
      #|0..0..3..6..solved at 10
      #|0..0..2..11..30..69..166..328..577..990..1740..2936..4844..7607..11438..17205..25203..solved at 25562
      #|0..0..2..10..28..66..157..309..536..906..1582..2649..4378..6892..10434..15785..23169..solved at 23245
      #|0..0..1..8..25..59..solved at 91
      #|0..0..2..4..8..16..29..50..solved at 85
      #|0..0..1..7..34..81..solved at 93
      #|0..0..1..2..3..4..solved at 10
      #|0..0..5..17..46..102..212..404..773..1519..3070..6689..solved at 7653
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..10..22..46..86..178..295..482..746..1057..1480..1966..2507..3196..4622..6195..9158..12794..17252..25204..solved at 25803
      #|0..0..1..14..58..194..571..1344..2640..solved at 4705
      #|0..0..3..8..23..38..70..solved at 79
      #|0..0..3..8..23..38..70..solved at 77
      #|0..0..0..6..21..solved at 47
      #|0..0..1..2..3..4..5..6..7..solved at 58
      #|0..0..1..2..3..4..5..6..7..solved at 25
      #|0..0..1..2..3..4..9..15..30..49..68..102..solved at 130
      #|0..0..2..6..20..34..52..70..88..169..solved at 224
      #|0..0..1..4..11..solved at 16
      #|0..0..0..solved at 3
      #|0..0..0..2..4..6..8..10..12..14..17..20..23..26..30..34..38..42..46..50..54..58..62..66..70..74..78..82..86..90..94..98..102..106..110..114..120..solved at 150
      #|0..0..1..solved at 5
      #|0..0..1..solved at 9
      #|0..0..2..18..56..117..270..solved at 281
      #|0..0..3..11..43..137..359..738..solved at 770
      #|0..0..2..4..6..8..solved at 18
      #|0..0..2..4..10..21..solved at 27
      #|0..0..5..16..45..79..161..307..513..816..1254..1825..solved at 1881
      #|0..0..0..solved at 3
      #|0..0..0..2..4..6..8..10..12..14..16..19..22..25..29..33..37..41..45..49..53..57..61..65..69..73..77..81..85..89..93..97..101..105..109..113..119..125..solved at 155
      #|0..0..2..8..24..40..68..solved at 76
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 8
      #|0..0..4..20..45..102..191..337..solved at 344
      #|0..0..5..solved at 14
      #|0..0..2..11..26..50..solved at 65
      #|0..0..2..solved at 5
      #|0..0..1..solved at 6
      #|0..0..0..0..solved at 5
      #|0..0..1..2..solved at 6
      #|0..0..3..6..11..20..36..55..78..solved at 146
      #|0..0..0..solved at 3
      #|0..0..0..8..solved at 13
      #|0..0..3..16..71..252..solved at 267
      #|0..0..4..10..20..30..55..solved at 64
      #|0..0..4..10..20..30..55..solved at 64
      #|0..0..4..10..20..30..55..solved at 62
      #|0..0..1..2..3..4..5..6..solved at 16
      #|0..0..1..3..12..25..41..solved at 48
      #|0..0..1..2..3..4..solved at 10
      #|0..0..2..4..solved at 8
      #|0..0..2..8..26..44..66..88..110..solved at 174
      #|0..0..2..7..24..41..60..79..98..solved at 130
      #|0..0..1..5..21..37..55..73..91..109..solved at 231
      #|0..0..2..4..6..8..solved at 15
      #|0..0..3..6..11..20..39..70..solved at 120
      #|0..0..2..8..34..solved at 40
      #|0..0..6..20..54..121..251..480..928..1837..solved at 1983
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..2..5..8..11..14..17..21..25..29..33..37..43..50..57..65..73..81..89..97..105..113..121..129..137..145..153..161..169..177..185..193..201..209..solved at 243
      #|0..0..1..solved at 5
      #|0..0..1..solved at 14
      #|0..0..1..solved at 10
      #|0..0..2..17..60..solved at 65
      #|0..0..2..17..60..solved at 65
      #|0..0..4..16..49..92..180..408..727..1341..2397..3664..5783..solved at 6502
      #|0..0..0..2..6..14..solved at 54
      #|0..0..0..0..4..15..33..68..103..solved at 142
      #|0..0..0..1..4..7..19..38..68..solved at 82
      #|0..0..1..5..12..28..52..92..solved at 99
      #|0..0..1..solved at 5
      #|0..0..2..4..10..18..30..53..82..solved at 96
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 7
      #|0..0..1..2..solved at 7
      #|0..0..1..2..3..7..12..17..solved at 29
      #|0..0..1..2..3..7..12..17..solved at 29
      #|0..0..1..2..3..4..5..6..solved at 16
      #|0..0..1..4..15..solved at 20
      #|0..0..1..5..12..28..52..92..solved at 99
      #|0..0..1..solved at 4
      #|0..0..0..3..solved at 11
      #|0..0..1..6..solved at 10
      #|0..0..3..10..32..91..257..solved at 353
      #|0..0..3..10..33..94..259..666..1816..4975..solved at 6905
      #|0..0..3..10..34..solved at 49
      #|0..0..solved at 3
      #|0..0..2..7..17..40..104..solved at 120
      #|0..0..2..solved at 5
      #|0..0..1..2..3..4..solved at 10
      #|0..0..2..solved at 5
      #|0..0..2..7..21..solved at 28
      #|0..0..2..4..8..16..31..51..88..solved at 142
      #|0..0..2..5..11..23..45..solved at 56
      #|0..0..2..4..solved at 8
      #|0..0..0..3..solved at 11
      #|0..0..1..6..solved at 10
      #|0..0..1..6..solved at 10
      #|0..0..3..17..60..143..343..715..1516..3522..8192..20595..57448..155339..solved at 179133
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..3..solved at 11
      #|0..0..1..6..solved at 10
      #|0..0..1..6..solved at 10
      #|0..0..3..15..34..78..146..258..solved at 310
      #|0..0..5..10..23..43..74..solved at 110
      #|0..0..5..10..23..43..74..171..293..452..713..1008..1405..1997..solved at 2177
      #|0..0..5..16..51..solved at 65
      #|0..0..5..16..51..solved at 65
      #|0..0..5..16..51..128..312..solved at 382
      #|0..0..2..14..60..127..291..613..1146..2227..4214..7672..13603..22363..35261..solved at 35323
      #|0..0..2..15..60..125..287..610..1162..2269..4335..7830..solved at 7887
      #|0..0..0..solved at 7
      #|0..0..0..solved at 3
      #|0..0..3..10..21..41..79..149..257..solved at 272
      #|0..0..3..10..21..41..79..146..244..448..709..solved at 899
      #|0..0..1..7..31..94..295..solved at 388
      #|0..0..1..8..25..52..114..solved at 127
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..12..29..solved at 34
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..17..50..115..255..solved at 262
      #|0..0..1..10..solved at 16
      #|0..0..1..9..23..solved at 30
      #|0..0..1..2..solved at 6
      #|0..0..1..4..9..solved at 14
      #|0..0..1..13..solved at 19
      #|0..0..1..12..29..solved at 36
      #|0..0..1..2..solved at 6
      #|0..0..solved at 3
      #|0..0..2..6..13..solved at 19
      #|0..0..1..solved at 4
      #|0..0..1..10..34..79..195..388..736..1565..3026..5625..10432..18042..30370..50051..79492..solved at 85388
      #|0..0..3..13..solved at 33
      #|0..0..3..13..solved at 26
      #|0..0..3..13..solved at 19
      #|0..0..6..12..24..48..81..213..solved at 227
      #|0..0..3..16..solved at 26
      #|0..0..3..16..61..155..389..solved at 444
      #|0..0..3..16..61..155..388..solved at 464
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..3..15..34..78..146..258..solved at 310
      #|0..0..2..4..6..11..21..solved at 32
      #|0..0..1..5..17..44..131..solved at 148
      #|0..0..3..10..32..73..151..287..470..774..1259..1941..3180..5372..8558..solved at 9596
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..14..60..170..478..1212..3006..solved at 3885
      #|0..0..2..14..60..170..478..1212..3006..solved at 3885
      #|0..0..2..14..60..166..460..1146..solved at 1366
      #|0..0..2..14..60..166..solved at 206
      #|0..0..3..15..34..78..146..259..solved at 356
      #|0..0..3..15..34..78..146..259..solved at 266
      #|0..0..1..2..3..4..solved at 27
      #|0..0..1..2..3..4..solved at 27
      #|0..0..2..6..22..38..69..solved at 78
      #|0..0..2..6..22..38..69..solved at 77
      #|0..0..2..6..22..38..69..solved at 76
      #|0..0..1..11..26..56..130..272..solved at 299
      #|0..0..1..11..26..56..129..268..solved at 288
      #|0..0..1..11..26..56..130..272..solved at 299
      #|0..0..1..11..26..56..129..268..solved at 288
      #|0..0..0..solved at 3
      #|0..0..0..solved at 5
      #|0..0..4..8..18..31..54..97..154..solved at 172
      #|0..0..4..8..18..31..54..97..154..solved at 172
      #|0..0..4..8..solved at 13
      #|0..0..4..8..solved at 13
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..2..3..4..solved at 12
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 12
      #|0..0..1..2..3..4..11..19..27..39..51..63..75..87..99..111..123..135..solved at 171
      #|0..0..1..2..3..4..5..6..solved at 14
      #|0..0..2..9..57..132..solved at 139
      #|0..0..2..10..59..solved at 64
      #|0..0..1..solved at 8
      #|0..0..1..solved at 7
      #|0..0..1..solved at 5
      #|0..0..5..19..51..95..188..412..727..1317..2286..3446..solved at 3600
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..0..0..solved at 4
      #|0..0..1..2..3..4..5..6..solved at 16
      #|0..0..5..12..41..79..159..284..452..solved at 486
      #|0..0..2..11..26..50..110..210..solved at 240
      #|0..0..0..0..solved at 4
      #|0..0..1..2..3..4..5..6..solved at 16
      #|0..0..5..16..58..111..227..437..777..1431..solved at 1479
      #|0..0..2..4..6..8..14..solved at 22
      #|0..0..0..solved at 7
      #|0..0..0..solved at 3
      #|0..0..1..8..20..41..solved at 73
      #|0..0..3..8..22..49..103..209..411..805..1599..3178..6335..solved at 12799
      #|0..0..solved at 2
      #|0..0..3..6..13..22..solved at 28
      #|0..0..3..6..13..22..solved at 28
      #|0..0..3..6..13..22..solved at 28
      #|0..0..4..12..28..59..solved at 71
      #|0..0..1..13..42..107..284..solved at 494
      #|0..0..3..7..16..33..63..solved at 84
      #|0..0..1..4..11..27..63..133..321..solved at 403
      #|0..0..1..2..solved at 6
      #|0..0..3..6..solved at 11
      #|0..0..4..8..12..16..20..24..28..solved at 39
      #|0..0..1..5..11..24..48..90..141..220..331..471..670..899..solved at 1278
      #|0..0..4..10..38..85..191..385..843..1787..3900..8202..solved at 8670
      #|0..0..1..5..17..44..131..solved at 148
      #|0..0..1..9..53..151..438..1124..2795..solved at 3328
      #|0..0..1..9..53..151..438..1124..2795..solved at 3328
      #|0..0..1..9..53..151..438..1124..2795..solved at 3328
      #|0..0..3..6..9..solved at 14
      #|0..0..3..11..39..76..154..302..518..929..1529..2306..3420..4866..6681..10114..15036..solved at 15347
      #|0..0..3..11..39..76..154..302..518..929..1529..2306..3420..4866..6681..10114..15036..solved at 15288
      #|0..0..3..11..39..76..154..302..518..929..1529..2306..3420..4866..6681..10114..15036..solved at 15229
      #|0..0..0..solved at 7
      #|0..0..0..solved at 3
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..8..22..51..94..171..433..787..1402..2593..3938..6084..solved at 8148
      #|0..0..solved at 5
      #|0..0..solved at 4
      #|0..0..solved at 6
      #|0..0..1..4..11..23..52..solved at 75
      #|0..0..9..31..77..143..284..655..1181..2141..3807..5775..8911..13925..19493..28288..39916..54052..solved at 54213
      #|0..0..4..21..solved at 40
      #|0..0..4..21..solved at 38
      #|0..0..4..21..53..113..209..394..solved at 451
      #|0..0..4..21..solved at 26
      #|0..0..1..2..3..4..solved at 10
      #|0..0..9..24..56..103..186..518..975..solved at 1007
      #|0..0..18..36..66..102..150..264..414..564..774..984..1218..1572..3348..5298..8358..14394..20454..28373..37866..47371..solved at 49086
      #|0..0..18..36..66..102..150..264..414..564..774..984..1218..1572..3348..5298..8358..14374..20414..28317..37794..47283..solved at 48174
      #|0..0..18..36..66..102..150..264..414..564..774..984..1218..1572..3348..5297..8356..14384..20436..28341..37820..47311..solved at 47394
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..3..solved at 11
      #|0..0..0..3..solved at 7
      #|0..0..1..6..solved at 10
      #|0..0..1..6..solved at 10
      #|0..0..3..17..60..143..343..715..1516..3522..8192..20595..57448..155339..solved at 165535
      #|0..0..1..solved at 6
      #|0..0..1..2..4..solved at 14
      #|0..0..2..4..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..1..4..10..20..solved at 26
      #|0..0..1..3..solved at 8
      #|0..0..1..2..5..8..solved at 14
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..4..9..15..31..52..73..108..solved at 141
      #|0..0..1..4..15..solved at 20
      #|0..0..1..10..32..73..198..428..solved at 444
      #|0..0..1..2..9..16..30..46..68..94..solved at 106
      #|0..0..1..2..3..4..5..6..solved at 16
      #|0..0..1..2..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..7..18..34..67..119..187..298..488..solved at 644
      #|0..0..1..solved at 4
      #|0..0..0..4..9..16..37..70..131..solved at 184
      #|0..0..1..6..23..53..170..400..904..solved at 915
      #|0..0..3..9..24..44..86..155..251..solved at 300
      #|0..0..2..4..solved at 14
      #|0..0..solved at 2
      #|0..0..1..5..17..44..131..solved at 148
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..4..9..15..30..49..68..102..solved at 130
      #|0..0..0..0..0..solved at 5
      #|0..0..0..0..0..solved at 7
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 9
      #|0..0..1..2..5..solved at 12
      #|0..0..1..2..5..solved at 13
      #|0..0..3..8..solved at 24
      #|0..0..1..solved at 4
      #|0..0..3..6..9..12..15..18..solved at 37
      #|0..0..1..4..9..solved at 21
      #|0..0..1..4..9..solved at 16
      #|0..0..1..4..9..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..4..9..15..32..53..74..114..169..227..296..388..484..609..solved at 703
      #|0..0..2..4..11..20..33..48..105..192..303..516..753..1005..1335..1677..2054..2621..3222..3903..4776..5693..6754..7959..9280..10758..12827..15032..solved at 15676
      #|0..0..0..20..solved at 25
      #|0..0..0..20..solved at 44
      #|0..0..0..20..solved at 35
      #|0..0..0..20..solved at 50
      #|0..0..0..solved at 15
      #|0..0..0..solved at 13
      #|0..0..0..solved at 21
      #|0..0..0..solved at 11
      #|0..0..0..solved at 19
      #|0..0..0..solved at 17
      #|0..0..0..solved at 7
      #|0..0..0..20..46..87..134..209..solved at 220
      #|0..0..0..solved at 21
      #|0..0..0..solved at 17
      #|0..0..0..solved at 19
      #|0..0..0..solved at 13
      #|0..0..0..solved at 15
      #|0..0..0..solved at 11
      #|0..0..0..solved at 15
      #|0..0..1..solved at 4
      #|0..0..0..solved at 7
      #|0..0..2..13..57..190..550..1283..solved at 1307
      #|0..0..2..10..solved at 15
      #|0..0..1..4..11..solved at 16
      #|0..0..1..solved at 5
      #|0..0..1..4..solved at 11
      #|0..0..1..4..10..solved at 22
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..solved at 2
      #|0..0..1..5..14..27..43..solved at 50
      #|0..0..1..2..3..4..solved at 29
      #|0..0..1..2..3..4..solved at 10
      #|0..0..0..10..solved at 20
      #|0..0..0..10..solved at 17
      #|0..0..1..solved at 5
      #|0..0..3..8..19..30..60..solved at 67
      #|0..0..3..8..19..30..60..solved at 69
      #|0..0..2..5..14..23..solved at 29
      #|0..0..2..5..14..23..solved at 34
      #|0..0..3..6..solved at 12
      #|0..0..3..11..32..75..170..356..770..1697..solved at 1941
      #|0..0..3..6..13..25..solved at 47
      #|0..0..0..solved at 21
      #|0..0..0..solved at 15
      #|0..0..0..solved at 17
      #|0..0..3..15..34..78..146..258..solved at 355
      #|0..0..3..15..34..77..144..254..solved at 300
      #|0..0..3..15..34..77..144..254..solved at 261
      #|0..0..1..4..7..12..17..65..solved at 101
      #|0..0..1..4..7..12..17..65..solved at 101
      #|0..0..1..2..3..4..5..6..7..solved at 26
      #|0..0..1..2..3..4..5..6..7..solved at 16
      #|0..0..1..6..26..71..192..483..solved at 506
      #|0..0..1..6..26..71..192..483..solved at 506
      #|0..0..1..2..3..6..9..17..32..47..65..89..113..145..solved at 167
      #|0..0..1..solved at 7
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 13
      #|0..0..1..solved at 16
      #|0..0..1..solved at 9
      #|0..0..1..solved at 15
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..8..21..68..192..461..914..1665..solved at 2360
      #|0..0..8..21..68..191..460..918..1658..solved at 2499
      #|0..0..9..28..101..313..803..1664..3212..solved at 6349
      #|0..0..10..35..134..435..1145..2389..4569..solved at 7141
      #|0..0..10..35..134..436..1146..2393..4540..solved at 5007
      #|0..0..9..28..101..314..814..solved at 1143
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..15..40..89..147..243..358..506..694..921..1166..1582..2676..solved at 2746
      #|0..0..1..13..solved at 17
      #|0..0..1..13..solved at 17
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..6..26..solved at 30
      #|0..0..6..26..65..solved at 70
      #|0..0..6..26..65..solved at 70
      #|0..0..6..26..solved at 30
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..4..5..7..13..19..solved at 30
      #|0..0..0..solved at 9
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..3..12..25..41..solved at 48
      #|0..0..1..2..3..4..solved at 29
      #|0..0..5..12..27..42..80..solved at 90
      #|0..0..5..12..27..42..80..solved at 90
      #|0..0..5..12..27..42..80..solved at 90
      #|0..0..0..solved at 4
      #|0..0..1..9..53..149..423..1102..2755..solved at 3307
      #|0..0..1..9..53..149..423..1102..2755..solved at 3307
      #|0..0..2..4..10..18..30..solved at 45
      #|0..0..3..8..27..53..108..192..303..solved at 323
      #|0..0..5..12..solved at 22
      #|0..0..5..10..15..solved at 20
      #|0..0..1..3..solved at 7
      #|0..0..1..solved at 7
      #|0..0..1..solved at 4
      #|0..0..0..0..0..0..solved at 12
      #|0..0..0..0..0..0..solved at 6
      #|0..0..3..6..9..12..15..18..21..24..27..solved at 80
      #|0..0..0..5..27..83..336..957..solved at 2517
      #|0..0..1..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..0..solved at 21
      #|0..0..0..solved at 17
      #|0..0..0..solved at 19
      #|0..0..0..solved at 13
      #|0..0..0..solved at 9
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..8..28..56..108..208..357..548..843..1304..1821..2590..3443..4392..5725..7172..solved at 8377
      #|0..0..8..28..56..108..208..357..546..839..1296..1809..2574..3423..4368..5697..7140..solved at 7407
      #|0..0..9..40..175..557..1508..solved at 1519
      #|0..0..9..40..175..557..1508..solved at 1526
      #|0..0..9..40..175..557..1508..solved at 1522
      #|0..0..9..40..175..557..1508..solved at 1522
      #|0..0..9..40..175..557..1508..solved at 1522
      #|0..0..9..40..175..557..1508..solved at 1522
      #|0..0..8..solved at 12
      #|0..0..8..solved at 13
      #|0..0..2..4..6..8..16..47..78..130..solved at 143
      #|0..0..4..8..12..16..20..24..28..32..36..solved at 49
      #|0..0..3..6..9..12..solved at 20
      #|0..0..1..2..3..4..5..6..7..solved at 38
      #|0..0..1..2..3..4..5..6..7..solved at 16
      #|0..0..3..7..11..15..19..23..27..31..35..39..43..solved at 60
      #|0..0..3..7..11..15..19..23..27..31..35..39..43..solved at 59
      #|0..0..2..4..6..solved at 11
      #|0..0..0..solved at 21
      #|0..0..0..solved at 17
      #|0..0..0..solved at 19
      #|0..0..0..solved at 13
      #|0..0..0..solved at 9
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..8..28..56..108..208..357..548..843..1304..1821..2590..3443..4392..5725..7172..solved at 8377
      #|0..0..8..28..56..108..208..357..546..839..1296..1809..2574..3423..4368..5697..7140..solved at 7407
      #|0..0..9..40..175..557..1508..solved at 1519
      #|0..0..9..40..175..557..1508..solved at 1526
      #|0..0..9..40..175..557..1508..solved at 1522
      #|0..0..9..40..175..557..1508..solved at 1522
      #|0..0..9..40..175..557..1508..solved at 1522
      #|0..0..9..40..175..557..1508..solved at 1522
      #|0..0..8..solved at 12
      #|0..0..8..solved at 13
      #|0..0..2..4..6..8..16..47..78..130..solved at 143
      #|0..0..4..8..12..16..20..24..28..32..36..solved at 49
      #|0..0..3..6..9..12..solved at 20
      #|0..0..1..2..3..4..5..6..7..solved at 38
      #|0..0..1..2..3..4..5..6..7..solved at 16
      #|0..0..3..7..11..15..19..23..27..31..35..39..43..solved at 60
      #|0..0..3..7..11..15..19..23..27..31..35..39..43..solved at 59
      #|0..0..2..4..6..solved at 11
      #|0..0..1..2..3..5..7..9..14..solved at 24
      #|0..0..0..solved at 21
      #|0..0..0..solved at 9
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..4..solved at 17
      #|0..0..5..27..115..387..1058..solved at 1069
      #|0..0..5..27..115..387..1058..solved at 1073
      #|0..0..7..14..23..39..75..116..161..214..271..solved at 296
      #|0..0..2..4..6..solved at 11
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..6..12..20..solved at 25
      #|0..0..solved at 4
      #|0..0..4..solved at 9
      #|0..0..1..2..3..5..7..14..26..38..53..solved at 71
      #|0..0..1..2..3..5..7..14..26..38..53..73..93..121..168..215..274..solved at 319
      #|0..0..1..2..3..5..7..14..26..38..53..73..93..121..164..207..262..solved at 309
      #|0..0..1..solved at 4
      #|0..0..0..solved at 21
      #|0..0..0..solved at 17
      #|0..0..0..solved at 15
      #|0..0..0..solved at 11
      #|0..0..4..20..44..92..172..297..462..687..1072..1513..2178..2927..3772..4881..6104..solved at 6163
      #|0..0..1..solved at 5
      #|0..0..1..3..solved at 8
      #|0..0..4..20..44..92..172..296..444..655..1170..1741..2700..3823..5042..6605..8272..10183..12349..16613..solved at 21655
      #|0..0..4..20..44..92..172..296..444..655..1170..1741..2700..3823..5042..6605..8272..10183..12349..16616..solved at 21706
      #|0..0..2..4..6..8..10..12..14..16..solved at 26
      #|0..0..solved at 7
      #|0..0..8..16..24..32..40..48..56..64..solved at 76
      #|0..0..5..10..15..20..25..30..35..40..solved at 50
      #|0..0..5..10..15..20..25..31..37..43..49..55..61..67..73..79..solved at 109
      #|0..0..solved at 4
      #|0..0..solved at 5
      #|0..0..0..0..0..0..1..62..147..solved at 536
      #|0..0..0..0..0..0..1..solved at 49
      #|0..0..0..0..0..0..1..64..solved at 89
      #|0..0..0..0..0..0..1..64..solved at 142
      #|0..0..0..0..0..0..1..solved at 27
      #|0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..6..20..53..113..227..441..884..1812..3948..8744..solved at 8791
      #|0..0..1..2..6..11..19..28..37..46..92..143..231..336..solved at 357
      #|0..0..1..6..24..59..solved at 81
      #|0..0..2..5..20..39..70..solved at 77
      #|0..0..2..4..solved at 11
      #|0..0..0..7..solved at 22
      #|0..0..3..13..40..solved at 47
      #|0..0..3..13..solved at 17
      #|0..0..3..13..40..solved at 45
      #|0..0..3..13..solved at 17
      #|0..0..1..2..3..solved at 8
      #|0..0..2..5..32..66..124..solved at 143
      #|0..0..0..7..solved at 27
      #|0..0..1..16..88..solved at 249
      #|0..0..1..11..51..141..470..solved at 636
      #|0..0..1..3..17..32..59..116..181..solved at 237
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..9..26..solved at 32
      #|0..0..1..9..26..solved at 33
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..4..solved at 7
      #|0..0..4..16..46..108..278..630..1521..3921..9870..26210..solved at 35913
      #|0..0..2..4..30..58..110..212..374..589..solved at 836
      #|0..0..0..solved at 3
      #|0..0..0..solved at 10
      #|0..0..0..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..12..32..solved at 38
      #|0..0..1..12..32..solved at 37
      #|0..0..2..5..24..48..88..solved at 126
      #|0..0..1..2..3..4..solved at 10
      #|0..0..0..solved at 9
      #|0..0..0..15..35..79..183..364..827..1772..3267..6147..solved at 6233
      #|0..0..0..15..35..79..183..364..827..1772..3267..6147..solved at 6234
      #|0..0..4..14..38..84..186..363..705..1400..solved at 2153
      #|0..0..4..14..38..84..186..363..705..1400..solved at 1942
      #|0..0..3..6..25..49..91..163..291..469..911..1520..2611..solved at 4044
      #|0..0..0..0..2..4..6..10..solved at 18
      #|0..0..1..solved at 9
      #|0..0..1..solved at 7
      #|0..0..2..12..30..70..196..450..solved at 459
      #|0..0..3..7..17..30..117..219..393..601..869..solved at 922
      #|0..0..4..19..48..116..309..732..1676..3883..8996..21793..solved at 31412
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..0..1..2..3..6..solved at 13
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..4..10..25..solved at 41
      #|0..0..4..16..45..107..268..609..1485..3945..10300..28201..solved at 59410
      #|0..0..4..16..45..104..250..545..solved at 900
      #|0..0..3..8..34..79..191..430..987..2274..solved at 3338
      #|0..0..4..10..37..88..208..solved at 215
      #|0..0..4..10..25..58..119..234..500..1024..2274..solved at 3731
      #|0..0..1..solved at 4
      #|0..0..0..0..1..2..3..6..solved at 13
      #|0..0..0..solved at 5
      #|0..0..0..solved at 7
      #|0..0..0..2..5..solved at 10
      #|0..0..3..7..17..30..117..219..393..601..869..solved at 923
      #|0..0..2..solved at 14
      #|0..0..3..17..42..99..253..571..1243..2843..6162..13752..solved at 15839
      #|0..0..3..6..13..25..solved at 47
      #|0..0..0..0..1..2..3..6..solved at 13
      #|0..0..0..solved at 5
      #|0..0..0..solved at 7
      #|0..0..1..solved at 4
      #|0..0..3..8..19..46..94..solved at 118
      #|0..0..2..5..12..31..58..95..143..solved at 162
      #|0..0..1..2..4..solved at 11
      #|0..0..3..6..13..25..solved at 48
      #|0..0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..1..4..8..12..solved at 19
      #|0..0..1..5..9..13..solved at 22
      #|0..0..solved at 2
      #|0..0..0..3..8..solved at 18
      #|0..0..1..3..13..27..49..solved at 56
      #|0..0..1..6..solved at 10
      #|0..0..1..6..solved at 10
      #|0..0..0..3..solved at 8
      #|0..0..3..solved at 6
      #|0..0..3..9..21..53..112..solved at 119
      #|0..0..solved at 2
      #|0..0..3..solved at 6
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 6
      #|0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..5..19..51..95..188..412..727..1321..2297..3458..solved at 3523
      #|0..0..2..4..6..14..solved at 32
      #|0..0..2..4..6..14..solved at 24
      #|0..0..2..4..6..solved at 13
      #|0..0..2..4..6..solved at 11
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..1..solved at 7
      #|0..0..1..solved at 6
      #|0..0..2..8..28..53..120..239..solved at 317
      #|0..0..2..8..28..53..120..239..solved at 317
      #|0..0..1..8..25..49..116..271..498..1068..2013..3629..6067..9938..14875..22373..36142..55826..solved at 67537
      #|0..0..2..10..solved at 14
      #|0..0..2..5..solved at 9
      #|0..0..2..6..11..solved at 16
      #|0..0..5..10..25..44..79..120..255..448..785..1355..2041..2946..4264..5935..8303..11959..16653..24068..solved at 24618
      #|0..0..1..2..5..10..18..28..39..50..solved at 62
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..3..6..9..solved at 14
      #|0..0..3..6..9..solved at 14
      #|0..0..3..6..9..solved at 14
      #|0..0..3..6..9..solved at 14
      #|0..0..3..6..9..solved at 14
      #|0..0..3..6..9..solved at 14
      #|0..0..3..18..73..248..673..1338..2003..2708..3418..4184..solved at 4610
      #|0..0..3..18..73..248..673..1338..2003..2708..3418..4184..solved at 4527
      #|0..0..3..18..73..248..673..1338..2003..2708..3418..4184..solved at 4361
      #|0..0..3..18..73..248..673..1338..2003..2708..3418..4184..solved at 4444
      #|0..0..3..18..73..248..673..1338..2003..2708..3418..4184..solved at 4278
      #|0..0..2..solved at 11
      #|0..0..2..solved at 10
      #|0..0..2..solved at 6
      #|0..0..3..15..34..77..144..254..solved at 345
      #|0..0..3..8..17..26..48..solved at 58
      #|0..0..3..6..9..12..15..solved at 24
      #|0..0..3..16..69..249..679..1414..2451..4520..9511..20143..solved at 21784
      #|0..0..3..8..28..60..149..312..676..1576..4239..solved at 6298
      #|0..0..1..2..3..4..solved at 12
      #|0..0..1..2..3..4..solved at 12
      #|0..0..3..6..15..27..45..76..solved at 113
      #|0..0..4..8..26..49..solved at 57
      #|0..0..4..8..23..43..77..119..184..263..622..1073..3405..6624..40603..87584..solved at 87985
      #|0..0..1..2..3..11..22..36..76..solved at 121
      #|0..0..4..23..102..364..999..2093..3631..6840..14816..solved at 18237
      #|0..0..4..24..solved at 28
      #|0..0..4..24..solved at 28
      #|0..0..4..24..114..solved at 120
      #|0..0..1..2..3..7..12..26..43..60..solved at 85
      #|0..0..4..14..43..80..163..313..524..821..1327..1972..solved at 2114
      #|0..0..3..solved at 12
      #|0..0..4..15..41..76..156..302..513..810..1300..1935..2959..4411..6266..8940..12496..16821..23253..31387..41619..55316..solved at 56014
      #|0..0..2..solved at 5
      #|0..0..2..10..solved at 14
      #|0..0..3..6..11..22..44..solved at 60
      #|0..0..solved at 2
      #|0..0..3..8..13..21..38..57..76..99..133..186..257..351..459..589..719..875..1061..solved at 1131
      #|0..0..2..solved at 11
      #|0..0..2..solved at 10
      #|0..0..2..solved at 9
      #|0..0..2..solved at 7
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..3..13..27..68..149..solved at 161
      #|0..0..6..19..76..175..384..774..1545..3194..6682..13380..28708..63227..solved at 97458
      #|0..0..2..9..solved at 18
      #|0..0..3..17..75..273..829..solved at 2064
      #|0..0..4..19..84..306..954..2599..6814..solved at 7136
      #|0..0..4..19..84..solved at 91
      #|0..0..4..19..84..solved at 91
      #|0..0..6..30..67..150..281..495..solved at 664
      #|0..0..4..19..38..78..163..solved at 175
      #|0..0..3..solved at 7
      #|0..0..3..6..13..25..solved at 36
      #|0..0..3..6..13..25..solved at 35
      #|0..0..8..16..solved at 36
      #|0..0..1..2..3..7..13..21..34..51..72..125..186..300..482..718..solved at 1088
      #|0..0..5..25..107..373..1014..2111..3645..6846..14791..solved at 17074
      #|0..0..1..solved at 5
      #|0..0..2..4..6..11..17..32..50..68..solved at 94
      #|0..0..8..23..56..105..195..318..469..655..solved at 716
      #|0..0..8..23..52..98..180..291..439..635..898..1241..1723..2343..3214..4329..solved at 4459
      #|0..0..1..solved at 4
      #|0..0..3..16..71..250..solved at 596
      #|0..0..solved at 3
      #|0..0..3..16..69..245..670..1394..2389..4412..9332..19870..solved at 23217
      #|0..0..1..solved at 5
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 11
      #|0..0..2..solved at 9
      #|0..0..2..solved at 20
      #|0..0..2..solved at 19
      #|0..0..3..25..60..149..356..solved at 379
      #|0..0..3..25..60..solved at 68
      #|0..0..4..8..44..85..158..287..496..759..1334..1929..2740..3891..5042..6508..8576..solved at 10544
      #|0..0..1..3..6..12..21..33..solved at 42
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 18
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..5..10..solved at 14
      #|0..0..5..10..35..66..solved at 74
      #|0..0..5..10..solved at 14
      #|0..0..5..10..solved at 14
      #|0..0..1..2..3..7..13..21..34..50..68..120..176..290..481..726..solved at 1114
      #|0..0..1..2..3..7..12..17..24..31..38..78..118..179..283..398..624..905..1255..1758..2343..3250..4575..6452..9382..solved at 11469
      #|0..0..0..solved at 3
      #|0..0..4..8..12..16..20..solved at 30
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..12..solved at 23
      #|0..0..0..12..solved at 17
      #|0..0..0..12..42..124..solved at 328
      #|0..0..0..12..42..124..solved at 302
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..12..solved at 16
      #|0..0..1..12..solved at 16
      #|0..0..1..2..3..7..12..17..25..33..41..84..127..193..299..417..650..942..1311..1833..2436..3377..4664..6348..9000..solved at 11086
      #|0..0..5..10..15..20..25..solved at 62
      #|0..0..1..9..17..32..solved at 50
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..7..12..17..25..33..41..84..127..193..301..421..656..949..1319..1844..2452..3398..4693..6387..9065..solved at 11164
      #|0..0..5..10..15..20..25..solved at 34
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..12..17..23..29..35..72..109..165..258..361..606..904..1426..2121..solved at 2851
      #|0..0..0..solved at 3
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..2..solved at 10
      #|0..0..2..solved at 17
      #|0..0..3..21..49..119..283..solved at 306
      #|0..0..3..21..49..solved at 57
      #|0..0..4..8..44..85..158..289..500..763..1346..1949..2768..3940..5112..6594..8708..solved at 10718
      #|0..0..1..3..6..12..21..33..solved at 42
      #|0..0..0..solved at 3
      #|0..0..0..2..solved at 7
      #|0..0..0..1..2..3..solved at 8
      #|0..0..5..10..solved at 14
      #|0..0..5..10..33..62..solved at 70
      #|0..0..5..10..33..62..solved at 70
      #|0..0..1..2..3..7..13..21..33..48..65..112..163..267..441..666..solved at 1029
      #|0..0..4..8..14..24..45..solved at 70
      #|0..0..1..solved at 5
      #|0..0..1..9..17..32..solved at 50
      #|0..0..6..13..30..52..236..442..808..1214..1692..solved at 1831
      #|0..0..2..4..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..12..17..24..31..38..74..110..165..254..354..551..790..1090..1511..1997..2753..3792..5152..7334..solved at 9053
      #|0..0..1..2..solved at 6
      #|0..0..0..12..solved at 19
      #|0..0..0..12..solved at 25
      #|0..0..3..6..9..15..30..66..112..162..solved at 182
      #|0..0..1..9..17..32..solved at 50
      #|0..0..0..2..4..6..11..18..27..40..56..74..128..186..297..485..724..solved at 863
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..2..solved at 11
      #|0..0..2..solved at 10
      #|0..0..2..solved at 9
      #|0..0..2..solved at 7
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 20
      #|0..0..7..35..77..161..301..519..803..1192..1903..2712..3959..5353..6915..8939..11161..solved at 12972
      #|0..0..7..35..78..174..326..574..solved at 581
      #|0..0..1..2..3..4..5..6..7..solved at 70
      #|0..0..1..2..3..4..5..6..7..solved at 39
      #|0..0..0..solved at 4
      #|0..0..0..solved at 3
      #|0..0..5..11..solved at 15
      #|0..0..5..11..solved at 15
      #|0..0..5..11..solved at 15
      #|0..0..5..11..solved at 15
      #|0..0..1..2..solved at 9
      #|0..0..7..14..35..63..105..182..solved at 272
      #|0..0..4..9..17..38..87..169..371..solved at 484
      #|0..0..1..3..5..13..27..41..68..solved at 77
      #|0..0..0..solved at 3
      #|0..0..2..9..17..37..79..178..415..978..2449..5539..13138..37607..solved at 63498
      #|0..0..7..35..78..173..324..570..876..1314..2073..2961..4495..6412..8879..12324..solved at 12345
      #|0..0..1..2..3..4..5..6..7..solved at 89
      #|0..0..1..2..3..4..5..6..7..solved at 44
      #|0..0..solved at 2
      #|0..0..1..2..3..4..5..6..solved at 16
      #|0..0..8..16..42..76..130..193..260..329..484..676..solved at 862
      #|0..0..8..32..87..197..461..953..2033..solved at 2101
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..4..solved at 10
      #|0..0..0..16..55..172..solved at 487
      #|0..0..0..16..55..172..solved at 461
      #|0..0..0..16..55..172..solved at 435
      #|0..0..4..9..solved at 13
      #|0..0..4..9..solved at 13
      #|0..0..4..9..solved at 13
      #|0..0..1..2..3..7..12..34..59..84..solved at 115
      #|0..0..0..0..0..0..solved at 12
      #|0..0..0..0..0..0..solved at 8
      #|0..0..13..49..117..230..494..solved at 507
      #|0..0..13..49..117..230..494..solved at 505
      #|0..0..13..49..117..230..494..solved at 505
      #|0..0..3..6..9..12..15..18..solved at 37
      #|0..0..8..16..42..76..130..193..260..329..475..652..911..1286..solved at 1318
      #|0..0..1..2..3..7..13..21..35..52..75..125..183..292..471..710..solved at 839
      #|0..0..0..2..4..6..9..16..25..37..solved at 46
      #|0..0..3..16..solved at 20
      #|0..0..3..16..solved at 20
      #|0..0..3..16..40..solved at 45
      #|0..0..2..4..6..13..solved at 24
      #|0..0..2..5..8..19..44..71..118..solved at 139
      #|0..0..3..23..48..103..246..593..1246..3015..solved at 4892
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..2..4..6..9..16..25..37..solved at 46
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 8
      #|0..0..3..12..26..57..108..190..solved at 248
      #|0..0..3..12..26..57..108..190..solved at 203
      #|0..0..2..6..16..26..47..solved at 54
      #|0..0..2..4..6..8..10..12..14..solved at 77
      #|0..0..2..4..6..8..10..12..14..solved at 51
      #|0..0..2..4..6..8..10..12..14..solved at 46
      #|0..0..5..12..25..52..106..solved at 128
      #|0..0..5..12..25..50..103..190..348..755..1654..solved at 2242
      #|0..0..4..8..20..35..64..98..136..178..261..361..solved at 424
      #|0..0..4..10..21..41..84..145..235..358..509..718..990..1415..2069..2948..solved at 4118
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..0..2..4..6..9..16..25..37..solved at 46
      #|0..0..0..2..5..solved at 10
      #|0..0..2..5..8..19..36..53..84..solved at 98
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..4..10..19..41..96..194..387..928..2118..solved at 2682
      #|0..0..5..11..17..26..52..solved at 64
      #|0..0..1..solved at 4
      #|0..0..0..2..4..6..9..16..25..37..solved at 46
      #|0..0..1..solved at 5
      #|0..0..3..solved at 6
      #|0..0..3..11..solved at 16
      #|0..0..3..11..solved at 16
      #|0..0..2..4..6..solved at 12
      #|0..0..1..3..5..17..33..49..71..solved at 82
      #|0..0..2..4..solved at 9
      #|0..0..2..5..8..14..25..solved at 38
      #|0..0..0..solved at 3
      #|0..0..0..2..5..8..solved at 14
      #|0..0..0..3..6..9..solved at 17
      #|0..0..0..3..8..solved at 16
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..10..23..53..99..175..solved at 182
      #|0..0..4..16..40..79..171..solved at 179
      #|0..0..1..2..5..solved at 13
      #|0..0..2..7..23..solved at 32
      #|0..0..1..solved at 4
      #|0..0..3..17..48..97..210..450..778..1478..2642..4450..7331..11677..16967..24711..43015..68924..solved at 90081
      #|0..0..3..7..solved at 11
      #|0..0..3..7..solved at 11
      #|0..0..3..6..11..27..solved at 38
      #|0..0..3..6..11..solved at 16
      #|0..0..3..6..11..27..solved at 38
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..4..14..38..84..176..338..651..1291..2637..5825..solved at 6910
      #|0..0..3..6..solved at 14
      #|0..0..1..2..6..13..30..58..111..193..401..702..1394..2384..solved at 2908
      #|0..0..7..14..23..48..86..solved at 105
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..7..14..23..48..86..solved at 105
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..8..16..26..55..98..solved at 117
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..7..14..23..48..86..solved at 105
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..7..14..23..48..86..solved at 105
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..8..16..26..55..98..solved at 117
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..7..14..23..48..85..solved at 104
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..7..14..23..48..85..solved at 104
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..6..12..24..45..78..115..156..199..254..solved at 286
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..4..9..14..25..46..solved at 67
      #|0..0..4..9..14..25..46..solved at 58
      #|0..0..3..6..11..solved at 21
      #|0..0..3..6..11..solved at 16
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..0..2..7..14..36..solved at 53
      #|0..0..3..solved at 6
      #|0..0..3..7..13..27..solved at 39
      #|0..0..solved at 4
      #|0..0..0..2..4..6..9..17..28..41..solved at 50
      #|0..0..1..solved at 9
      #|0..0..2..solved at 5
      #|0..0..2..9..38..130..355..753..solved at 768
      #|0..0..3..7..solved at 11
      #|0..0..3..7..solved at 11
      #|0..0..1..4..solved at 9
      #|0..0..0..2..4..6..9..17..28..41..solved at 50
      #|0..0..1..solved at 9
      #|0..0..2..solved at 5
      #|0..0..2..9..38..130..354..749..solved at 763
      #|0..0..2..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..5..8..14..solved at 20
      #|0..0..0..3..6..9..14..29..50..75..solved at 114
      #|0..0..1..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..solved at 11
      #|0..0..1..solved at 9
      #|0..0..2..solved at 5
      #|0..0..5..15..53..161..409..841..solved at 876
      #|0..0..5..15..53..161..408..835..solved at 851
      #|0..0..5..11..37..83..solved at 91
      #|0..0..5..11..solved at 15
      #|0..0..5..11..solved at 15
      #|0..0..0..3..6..9..14..29..50..75..solved at 84
      #|0..0..1..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..solved at 9
      #|0..0..3..7..41..80..149..281..497..solved at 729
      #|0..0..3..10..51..131..319..690..1491..3431..7774..16150..solved at 21186
      #|0..0..3..7..41..83..155..solved at 162
      #|0..0..2..4..solved at 8
      #|0..0..2..4..7..11..solved at 17
      #|0..0..1..solved at 15
      #|0..0..1..solved at 7
      #|0..0..2..solved at 5
      #|0..0..1..solved at 11
      #|0..0..2..22..solved at 27
      #|0..0..2..22..solved at 27
      #|0..0..2..10..solved at 14
      #|0..0..2..10..solved at 14
      #|0..0..5..15..53..solved at 78
      #|0..0..5..15..53..166..439..957..2161..4913..solved at 5200
      #|0..0..5..20..81..274..749..1606..solved at 1620
      #|0..0..5..20..81..274..solved at 296
      #|0..0..5..10..solved at 14
      #|0..0..5..10..33..62..solved at 70
      #|0..0..5..10..33..62..solved at 70
      #|0..0..3..6..11..18..36..58..81..108..163..228..334..464..solved at 489
      #|0..0..3..6..11..18..36..58..81..108..163..228..334..464..solved at 489
      #|0..0..3..6..9..15..31..51..74..104..136..200..280..411..614..879..solved at 1095
      #|0..0..5..14..35..101..244..solved at 251
      #|0..0..5..14..35..101..244..solved at 251
      #|0..0..5..14..35..101..242..717..2197..7288..solved at 7299
      #|0..0..5..10..21..42..78..118..182..261..354..540..769..1014..1525..solved at 2087
      #|0..0..4..8..12..16..20..solved at 30
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..2..solved at 5
      #|0..0..2..solved at 5
      #|0..0..2..4..6..11..21..32..45..60..75..115..161..224..315..423..614..837..1127..1568..2102..3035..4318..5834..solved at 8260
      #|0..0..5..10..15..23..48..solved at 82
      #|0..0..1..9..17..32..solved at 51
      #|0..0..1..solved at 5
      #|0..0..8..16..30..50..93..201..316..444..604..777..996..1242..1502..1803..2340..2903..3619..4505..5470..6933..8621..10611..13042..15924..19788..24690..30779..39640..solved at 41952
      #|0..0..1..solved at 4
      #|0..0..3..6..9..15..31..51..74..104..136..200..280..411..614..879..solved at 947
      #|0..0..1..6..11..24..48..92..223..495..solved at 826
      #|0..0..1..solved at 5
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..7..12..28..47..66..108..154..211..283..356..solved at 431
      #|0..0..1..2..solved at 6
      #|Warning: inventing type variables
      #|0..0..2..solved at 5
      #|0..0..2..5..solved at 10
      #|0..0..2..5..9..solved at 14
      #|0..0..0..solved at 5
      #|0..0..0..solved at 20
      #|0..0..4..9..14..22..solved at 35
      #|0..0..4..9..14..22..solved at 33
      #|0..0..0..0..0..1..2..3..4..5..6..7..8..9..solved at 18
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..3..4..5..solved at 20
      #|0..0..1..2..3..4..5..solved at 14
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..4..24..104..371..1017..solved at 1035
      #|0..0..4..24..104..371..1017..2104..3546..6061..11382..solved at 11529
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 7
      #|0..0..0..solved at 3
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..2..4..6..9..17..28..41..solved at 50
      #|0..0..1..solved at 7
      #|0..0..1..solved at 5
      #|0..0..2..10..23..53..99..175..solved at 227
      #|0..0..2..6..16..26..47..solved at 54
      #|0..0..1..solved at 4
      #|0..0..1..2..5..solved at 13
      #|0..0..2..7..23..solved at 32
      #|0..0..3..6..15..27..45..77..solved at 117
      #|0..0..3..7..16..32..66..solved at 96
      #|0..0..3..6..9..12..solved at 18
      #|0..0..3..6..9..12..solved at 18
      #|0..0..4..13..38..68..129..232..365..546..805..1108..1605..2312..3183..4255..5899..7723..10012..solved at 10180
      #|0..0..4..14..38..84..176..338..666..1348..2802..solved at 3252
      #|0..0..3..6..20..38..solved at 46
      #|0..0..3..6..17..34..61..97..153..217..535..890..3101..5583..37639..72920..solved at 73326
      #|0..0..3..6..11..solved at 21
      #|0..0..2..solved at 11
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..4..10..20..30..53..solved at 62
      #|0..0..4..10..20..30..53..solved at 60
      #|0..0..3..13..48..116..393..solved at 612
      #|0..0..4..9..16..27..solved at 46
      #|0..0..3..10..27..51..103..265..solved at 302
      #|0..0..2..4..solved at 17
      #|0..0..3..6..9..12..15..18..solved at 51
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 7
      #|0..0..1..2..3..4..5..17..33..49..76..103..solved at 121
      #|0..0..5..10..25..47..83..127..177..232..345..485..solved at 562
      #|0..0..4..16..43..96..221..453..948..2206..5039..solved at 6456
      #|0..0..2..11..28..solved at 37
      #|0..0..2..5..8..14..solved at 24
      #|0..0..2..7..14..21..39..solved at 59
      #|0..0..2..7..14..21..39..solved at 50
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..solved at 4
      #|0..0..1..2..3..5..7..9..solved at 17
      #|0..0..1..2..solved at 6
      #|0..0..1..2..3..4..5..solved at 12
      #|0..0..1..2..3..solved at 8
      #|0..0..1..solved at 10
      #|0..0..1..solved at 8
      #|0..0..1..solved at 4
      #|0..0..5..12..27..70..174..368..1028..2694..7516..solved at 7533
      #|0..0..5..12..27..74..185..386..solved at 403
      #|0..0..5..15..29..48..89..163..solved at 178
      #|0..0..1..2..5..solved at 13
      #|0..0..3..8..28..60..149..315..718..1738..4881..solved at 4898
      #|0..0..2..4..8..16..solved at 31
      #|0..0..2..4..8..16..solved at 29
      #|0..0..2..4..8..16..29..50..solved at 83
      #|0..0..2..4..14..27..solved at 35
      #|0..0..2..4..8..16..28..43..64..88..122..175..238..339..500..706..solved at 978
      #|0..0..0..2..8..20..68..172..443..1154..solved at 1365
      #|0..0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..14..solved at 40
      #|0..0..2..7..19..35..71..133..solved at 147
      #|0..0..0..0..solved at 5
      #|0..0..2..4..8..16..29..50..solved at 83
      #|0..0..2..4..8..16..solved at 27
      #|0..0..2..solved at 11
      #|0..0..2..solved at 10
      #|0..0..2..solved at 9
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..5..25..56..126..236..416..solved at 546
      #|0..0..3..8..17..26..47..solved at 57
      #|0..0..6..13..solved at 17
      #|0..0..6..13..44..100..solved at 108
      #|0..0..6..13..solved at 17
      #|0..0..6..13..44..100..solved at 108
      #|0..0..3..17..79..solved at 138
      #|0..0..2..solved at 7
      #|0..0..4..9..solved at 13
      #|0..0..4..9..solved at 13
      #|0..0..7..14..33..61..102..solved at 157
      #|0..0..4..9..solved at 13
      #|0..0..4..9..solved at 13
      #|0..0..4..9..solved at 13
      #|0..0..3..6..11..26..47..87..139..196..solved at 273
      #|0..0..6..27..110..380..1026..2127..3668..solved at 4301
      #|0..0..1..solved at 5
      #|0..0..1..solved at 5
      #|0..0..1..2..3..14..29..62..135..233..390..725..1152..1809..3296..5234..solved at 5726
      #|0..0..2..7..19..39..71..solved at 78
      #|0..0..0..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..9..solved at 13
      #|0..0..1..5..12..28..52..92..solved at 99
      #|0..0..1..5..18..31..solved at 57
      #|0..0..0..solved at 3
      #|0..0..2..4..10..18..30..solved at 43
      #|0..0..2..6..20..50..121..266..589..solved at 699
      #|0..0..1..7..22..43..100..224..402..859..1583..2813..4727..7750..11429..16957..27432..42364..solved at 52732
      #|0..0..2..4..solved at 8
      #|0..0..2..4..8..16..27..39..52..65..82..126..174..243..343..457..668..918..1225..1649..2131..2869..3869..5172..7252..solved at 8908
      #|0..0..1..2..3..solved at 8
      #|0..0..2..6..20..50..121..266..589..solved at 699
      #|0..0..1..7..22..43..100..224..402..859..1583..2813..4727..7750..11429..16957..27432..42364..solved at 52732
      #|0..0..2..4..solved at 8
      #|0..0..1..2..3..7..12..17..23..29..35..68..101..151..232..323..507..730..1006..1397..1846..2549..3514..4782..6827..solved at 8448
      #|0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 6
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..4..8..18..34..57..solved at 86
      #|0..0..4..8..18..34..57..solved at 85
      #|0..0..4..8..18..34..57..solved at 99
      #|0..0..4..8..18..34..57..solved at 98
      #|0..0..1..2..3..4..solved at 10
      #|0..0..10..20..44..84..141..406..765..1361..solved at 1379
      #|0..0..4..8..solved at 12
      #|0..0..4..8..solved at 12
      #|0..0..1..2..3..4..solved at 10
      #|0..0..5..20..solved at 24
      #|0..0..5..20..solved at 24
      #|0..0..1..2..3..11..22..34..69..116..164..281..solved at 325
      #|0..0..5..20..50..solved at 55
      #|0..0..5..20..50..solved at 55
      #|0..0..1..2..3..11..25..40..78..solved at 129
      #|0..0..1..2..3..4..5..solved at 12
      #|0..0..3..6..9..15..30..66..112..162..solved at 182
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..3..solved at 8
      #|0..0..0..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..9..26..solved at 32
      #|0..0..3..11..45..105..245..491..974..2050..4445..9603..23458..56083..solved at 63709
      #|0..0..2..9..solved at 13
      #|0..0..2..solved at 5
      #|0..0..4..8..26..49..solved at 57
      #|0..0..4..8..26..49..solved at 57
      #|0..0..3..11..43..141..373..777..1373..2482..4878..9743..18930..36854..solved at 37077
      #|0..0..3..11..43..141..373..777..1373..2482..4878..9746..18940..solved at 19074
      #|0..0..3..11..43..141..373..777..1368..2452..4812..9633..18850..solved at 19444
      #|0..0..5..10..solved at 19
      #|0..0..3..solved at 7
      #|0..0..4..24..114..solved at 120
      #|0..0..3..solved at 10
      #|0..0..3..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..5..12..28..52..92..solved at 99
      #|0..0..4..10..20..30..55..solved at 63
      #|0..0..2..4..solved at 8
      #|0..0..3..6..13..25..42..69..solved at 101
      #|0..0..3..6..13..25..42..69..solved at 103
      #|0..0..3..6..13..25..42..69..solved at 100
      #|0..0..3..8..19..solved at 24
      #|0..0..3..8..19..47..92..solved at 101
      #|0..0..9..18..29..47..93..solved at 168
      #|0..0..1..9..17..32..solved at 51
      #|0..0..1..solved at 4
      #|0..0..1..9..17..32..solved at 50
      #|0..0..9..20..39..85..195..solved at 202
      #|0..0..9..20..39..85..194..solved at 201
      #|0..0..9..20..39..85..193..393..935..solved at 1112
      #|0..0..2..7..19..39..71..solved at 78
      #|0..0..1..solved at 4
      #|0..0..1..5..11..24..48..98..166..270..413..591..843..1149..1639..2306..solved at 2400
      #|0..0..0..solved at 3
      #|0..0..1..4..24..45..94..188..308..540..869..solved at 961
      #|0..0..3..solved at 8
      #|0..0..3..10..28..61..151..328..715..solved at 1033
      #|0..0..solved at 2
      #|0..0..4..9..14..26..solved at 39
      #|0..0..1..2..solved at 6
      #|0..0..4..10..22..55..149..352..851..solved at 1153
      #|0..0..4..9..20..51..137..317..827..solved at 1015
      #|0..0..9..18..29..47..94..150..212..288..solved at 302
      #|0..0..2..7..18..42..solved at 135
      #|0..0..2..6..16..34..74..157..323..715..1554..3313..solved at 6152
      #|0..0..solved at 2
      #|0..0..3..solved at 8
      #|0..0..3..10..28..61..151..328..715..solved at 1033
      #|0..0..solved at 2
      #|0..0..4..9..14..26..solved at 32
      #|0..0..1..2..solved at 6
      #|0..0..4..8..12..solved at 20
      #|0..0..6..13..27..56..119..solved at 206
      #|0..0..9..18..29..47..94..150..212..288..403..585..solved at 614
      #|0..0..2..7..18..42..solved at 135
      #|0..0..2..6..16..34..74..157..323..715..1554..3313..solved at 6152
      #|0..0..solved at 2
      #|0..0..1..2..5..9..15..28..solved at 46
      #|0..0..1..2..5..9..15..28..solved at 54
      #|0..0..1..2..5..9..15..28..solved at 42
      #|0..0..6..14..31..66..137..286..630..1472..4158..solved at 8679
      #|0..0..4..10..22..62..139..311..804..1953..solved at 2474
      #|0..0..7..16..34..73..149..284..581..1187..2649..6138..14877..solved at 20795
      #|0..0..5..10..19..33..60..solved at 89
      #|0..0..1..solved at 6
      #|0..0..4..9..18..48..114..235..539..1276..3059..6989..22255..solved at 35563
      #|0..0..1..2..3..7..12..17..23..29..35..68..101..151..234..327..531..777..1158..1682..solved at 2258
      #|0..0..2..4..12..22..40..61..86..113..solved at 134
      #|0..0..4..13..29..50..134..257..480..solved at 489
      #|0..0..1..6..16..31..49..solved at 56
      #|0..0..2..6..16..34..74..157..324..710..1529..3234..solved at 6066
      #|0..0..4..8..solved at 14
      #|0..0..1..2..solved at 6
      #|0..0..3..12..32..71..163..336..709..1664..3819..9022..22539..solved at 45667
      #|0..0..3..12..32..71..163..336..709..1664..3819..9022..22539..solved at 36362
      #|0..0..1..3..6..12..21..solved at 34
      #|0..0..0..solved at 3
      #|0..0..1..solved at 5
      #|0..0..2..5..11..33..72..149..solved at 214
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 7
      #|0..0..4..9..17..51..135..300..726..1793..4417..10200..32954..solved at 46252
      #|0..0..5..10..15..20..25..solved at 55
      #|0..0..1..solved at 4
      #|0..0..1..5..12..28..52..92..solved at 99
      #|0..0..1..solved at 4
      #|0..0..1..7..22..43..100..224..402..859..1583..2813..4727..7750..11429..16957..27432..42364..solved at 52732
      #|0..0..1..7..22..43..100..224..402..859..1583..2813..4727..7750..11429..16957..27432..42364..solved at 52732
      #|0..0..1..7..22..43..100..224..402..859..1583..2813..4727..7750..11429..16957..27432..42364..solved at 52732
      #|0..0..1..7..22..43..100..224..402..859..1583..2813..4727..7750..11429..16957..27432..42364..solved at 52732
      #|0..0..1..7..22..43..100..224..402..859..1583..2813..4727..7750..11429..16957..27432..42364..solved at 52732
      #|0..0..8..17..31..72..166..341..656..1294..solved at 2263
      #|0..0..5..11..23..solved at 30
      #|0..0..1..2..3..solved at 11
      #|0..0..5..12..24..61..145..346..703..1562..3645..7491..23257..solved at 54704
      #|0..0..0..solved at 7
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..0..8..solved at 16
      #|0..0..2..5..16..31..solved at 43
      #|0..0..2..solved at 5
      #|0..0..1..2..3..7..12..17..23..29..35..68..101..151..234..327..513..737..1014..1408..1862..2570..3541..4815..6877..solved at 8503
      #|0..0..1..3..6..11..23..39..solved at 50
      #|0..0..1..2..3..solved at 11
      #|0..0..5..12..24..61..145..346..703..1562..3645..7491..23257..solved at 33731
      #|0..0..0..solved at 7
      #|0..0..0..1..2..3..solved at 8
      #|0..0..1..2..solved at 6
      #|0..0..0..8..solved at 13
      #|0..0..0..8..solved at 12
      #|0..0..0..8..solved at 14
      #|0..0..2..5..16..31..solved at 43
      #|0..0..2..solved at 5
      #|0..0..1..2..3..7..12..17..23..29..35..68..101..151..234..327..513..737..1014..1408..1862..2570..3541..4815..6877..solved at 8503
      #|0..0..4..9..17..51..135..300..726..1793..4417..10200..32954..solved at 59515
      #|0..0..3..7..15..solved at 24
      #|0..0..1..4..11..solved at 16
      #|0..0..1..5..11..solved at 16
      #|0..0..0..solved at 7
      #|0..0..0..1..2..3..solved at 8
      #|0..0..2..4..14..27..solved at 35
      #|0..0..1..2..3..7..12..17..23..29..35..66..97..144..219..304..475..680..934..1289..1698..2335..3216..4375..6253..solved at 7747
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 7
      #|0..0..0..solved at 3
      #|0..0..0..8..solved at 13
      #|0..0..4..10..19..solved at 28
      #|0..0..5..10..17..28..54..125..206..293..solved at 339
      #|0..0..0..6..15..24..43..solved at 84
      #|0..0..2..solved at 8
      #|0..0..2..solved at 7
      #|0..0..4..9..23..solved at 28
      #|0..0..4..10..25..solved at 31
      #|0..0..4..10..25..solved at 31
      #|0..0..2..13..38..75..165..372..670..1358..2513..4378..7227..11655..17266..25656..42983..67956..solved at 89354
      #|0..0..2..13..38..75..165..372..670..1358..2513..4378..7227..11655..17266..25656..42983..67957..solved at 89353
      #|0..0..3..6..9..12..15..solved at 26
      #|0..0..1..solved at 4
      #|0..0..3..6..17..31..55..83..115..149..solved at 183
      #|0..0..3..12..32..71..163..336..711..1668..3819..8975..22179..solved at 44407
      #|0..0..3..12..32..71..163..338..solved at 524
      #|0..0..3..7..26..57..145..299..654..1552..solved at 2251
      #|0..0..solved at 2
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..1..solved at 7
      #|0..0..1..solved at 6
      #|0..0..1..3..solved at 7
      #|0..0..0..solved at 8
      #|0..0..0..21..solved at 42
      #|0..0..0..21..solved at 45
      #|0..0..0..solved at 6
      #|0..0..0..21..solved at 35
      #|0..0..1..23..75..236..solved at 274
      #|0..0..1..23..75..236..solved at 257
      #|0..0..10..21..51..102..202..383..689..1294..2687..5663..13327..solved at 26617
      #|0..0..6..solved at 9
      #|0..0..6..solved at 9
      #|0..0..6..solved at 9
      #|0..0..6..13..20..30..61..solved at 75
      #|0..0..6..13..20..30..61..solved at 73
      #|0..0..6..12..20..31..45..solved at 63
      #|0..0..5..15..31..64..155..344..solved at 561
      #|0..0..6..12..solved at 20
      #|0..0..1..6..solved at 13
      #|0..0..1..solved at 6
      #|0..0..0..solved at 4
      #|0..0..0..12..solved at 18
      #|0..0..2..solved at 14
      #|0..0..2..solved at 11
      #|0..0..2..solved at 15
      #|0..0..solved at 3
      #|0..0..6..solved at 37
      #|0..0..7..45..219..solved at 224
      #|0..0..7..45..219..solved at 224
      #|0..0..6..solved at 34
      #|0..0..11..23..55..108..214..398..707..1309..2675..5564..12967..solved at 25806
      #|0..0..4..15..56..134..446..1091..2558..solved at 3429
      #|0..0..2..4..solved at 8
      #|0..0..2..solved at 8
      #|0..0..5..10..17..32..66..solved at 78
      #|0..0..0..4..14..24..solved at 74
      #|0..0..3..16..72..solved at 165
      #|0..0..6..30..119..400..1150..2685..solved at 3901
      #|0..0..1..13..solved at 20
      #|0..0..1..14..solved at 21
      #|0..0..1..12..50..145..solved at 182
      #|0..0..1..2..solved at 6
      #|0..0..6..13..22..35..solved at 45
      #|0..0..6..13..22..35..solved at 47
      #|0..0..1..2..3..14..28..42..solved at 51
      #|0..0..4..9..14..22..43..86..solved at 120
      #|0..0..2..5..9..21..45..solved at 67
      #|0..0..4..12..23..51..116..284..627..1528..4248..12006..41770..solved at 73173
      #|0..0..1..2..solved at 6
      #|0..0..2..19..89..337..1071..2838..solved at 4290
      #|0..0..7..24..92..solved at 149
      #|0..0..2..4..10..18..30..52..solved at 85
      #|0..0..2..4..10..18..30..52..solved at 78
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..2..8..26..solved at 31
      #|0..0..5..22..77..197..569..1415..3536..9914..solved at 16640
      #|0..0..5..22..77..197..569..1418..solved at 2199
      #|0..0..5..22..74..solved at 79
      #|0..0..5..11..42..93..259..535..1226..2946..solved at 3961
      #|0..0..2..4..8..16..solved at 33
      #|0..0..5..11..29..71..142..285..612..solved at 972
      #|0..0..5..12..31..solved at 36
      #|0..0..1..solved at 7
      #|0..0..1..solved at 4
      #|0..0..1..solved at 8
      #|0..0..solved at 2
      #|0..0..5..11..29..67..134..265..562..solved at 663
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..6..30..126..solved at 140
      #|0..0..6..30..127..333..983..2474..6487..17254..45585..123366..372550..solved at 393996
      #|0..0..6..30..127..333..979..2450..solved at 2733
      #|0..0..5..11..42..93..259..535..1226..2955..solved at 3970
      #|0..0..14..73..290..933..2476..5017..8186..13369..22779..38087..60010..solved at 74243
      #|0..0..5..12..23..41..69..116..179..250..366..519..solved at 540
      #|0..0..2..4..10..18..30..44..58..72..94..116..solved at 145
      #|0..0..solved at 2
      #|0..0..2..4..10..18..30..44..58..72..94..116..solved at 159
      #|0..0..solved at 2
      #|0..0..2..4..10..18..30..44..58..72..94..116..212..359..solved at 390
      #|0..0..solved at 2
      #|0..0..2..4..10..18..30..44..58..72..94..116..212..359..solved at 406
      #|0..0..solved at 2
      #|0..0..1..4..12..24..51..97..194..404..883..2077..4929..solved at 11561
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..4..9..23..53..105..205..429..839..1930..solved at 2603
      #|0..0..3..12..29..solved at 42
      #|0..0..4..13..48..150..388..799..1446..2811..solved at 4877
      #|0..0..4..13..48..150..387..799..1411..solved at 1459
      #|0..0..2..solved at 13
      #|0..0..3..17..79..solved at 86
      #|0..0..2..5..8..14..solved at 20
      #|0..0..2..solved at 7
      #|0..0..3..14..25..61..solved at 69
      #|0..0..5..10..17..28..54..solved at 93
      #|0..0..1..9..17..32..solved at 59
      #|0..0..2..4..solved at 9
      #|0..0..0..2..4..9..15..24..solved at 31
      #|0..0..1..4..14..25..49..95..solved at 111
      #|0..0..1..4..14..25..49..95..solved at 112
      #|0..0..1..solved at 5
      #|0..0..4..9..solved at 13
      #|0..0..4..9..solved at 13
      #|0..0..3..6..21..43..75..115..163..292..444..776..1339..2141..solved at 2214
      #|0..0..3..15..41..82..177..389..690..1372..2537..4414..7315..11825..17568..26168..43891..69137..solved at 91312
      #|0..0..4..11..21..44..88..solved at 126
      #|0..0..4..8..18..30..54..solved at 69
      #|0..0..7..16..34..solved at 39
      #|0..0..7..15..32..71..141..267..540..solved at 675
      #|0..0..4..8..18..34..57..98..solved at 159
      #|0..0..4..8..18..34..57..98..solved at 165
      #|0..0..4..solved at 7
      #|0..0..5..20..45..80..177..solved at 191
      #|0..0..5..20..45..80..177..solved at 191
      #|0..0..1..2..3..12..23..34..solved at 44
      #|0..0..3..11..38..106..297..731..1848..4874..solved at 5376
      #|0..0..2..4..14..27..solved at 35
      #|0..0..2..4..8..16..27..39..52..65..82..124..170..236..330..438..636..868..1153..1541..1983..2655..3569..4759..6663..solved at 8184
      #|0..0..3..6..9..12..15..solved at 31
      #|0..0..3..20..89..321..946..2149..3934..solved at 4516
      #|0..0..2..5..8..14..solved at 24
      #|0..0..2..5..11..18..31..55..solved at 67
      #|0..0..1..2..solved at 10
      #|0..0..2..solved at 11
      #|0..0..2..solved at 10
      #|0..0..2..10..28..55..122..276..501..1055..1981..3542..5916..9699..14521..21823..35258..54369..solved at 65848
      #|0..0..4..11..22..solved at 36
      #|0..0..3..10..32..69..147..363..solved at 389
      #|0..0..2..7..solved at 30
      #|0..0..4..8..14..30..51..73..solved at 99
      #|0..0..4..9..18..32..solved at 38
      #|0..0..1..2..solved at 6
      #|0..0..4..8..18..36..66..105..153..211..313..452..solved at 543
      #|0..0..4..14..35..75..172..351..730..1698..3858..9022..22310..solved at 30990
      #|0..0..1..9..23..solved at 28
      #|0..0..2..5..8..14..solved at 20
      #|0..0..2..10..38..129..356..solved at 427
      #|0..0..1..2..5..15..27..solved at 34
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..3..15..34..78..146..258..solved at 310
      #|0..0..3..15..34..78..146..258..solved at 265
      #|0..0..1..2..3..4..solved at 11
      #|0..0..3..13..31..solved at 44
      #|0..0..1..solved at 10
      #|0..0..1..solved at 6
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..2..3..4..solved at 29
      #|0..0..3..8..28..60..149..292..600..1285..2915..6768..16076..solved at 23226
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..5..21..53..106..227..solved at 387
      #|0..0..3..6..15..27..45..78..solved at 127
      #|0..0..3..6..15..27..45..78..solved at 105
      #|0..0..3..17..79..solved at 239
      #|0..0..5..20..81..272..732..1537..solved at 1552
      #|0..0..3..17..38..80..solved at 91
      #|0..0..7..15..41..solved at 48
      #|0..0..7..15..41..117..273..651..1724..solved at 2061
      #|0..0..4..8..12..19..39..103..175..253..solved at 301
      #|0..0..1..solved at 4
      #|0..0..2..22..99..354..1061..2521..4972..9218..solved at 11469
      #|0..0..3..8..19..30..56..solved at 63
      #|0..0..3..8..19..30..56..solved at 63
      #|0..0..3..solved at 6
      #|0..0..3..8..19..32..65..solved at 73
      #|0..0..1..2..3..4..solved at 12
      #|0..0..1..2..3..4..solved at 12
      #|0..0..0..0..solved at 6
      #|0..0..0..0..solved at 4
      #|0..0..3..6..9..12..15..18..solved at 40
      #|0..0..2..5..8..11..14..17..20..23..26..29..32..solved at 47
      #|0..0..2..5..8..18..34..61..118..183..solved at 203
      #|0..0..1..solved at 4
      #|0..0..1..9..solved at 13
      #|0..0..1..2..3..7..12..17..23..29..35..68..101..151..232..323..525..770..1152..1675..solved at 2252
      #|0..0..1..2..3..solved at 11
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 10
      #|0..0..1..solved at 5
      #|0..0..3..solved at 6
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..3..11..43..141..374..780..1378..solved at 1821
      #|0..0..3..11..43..141..373..774..1354..2411..4672..9077..17803..37579..90749..solved at 93029
      #|0..0..3..6..solved at 13
      #|0..0..5..10..19..solved at 32
      #|0..0..3..7..13..30..68..solved at 115
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 7
      #|0..0..1..solved at 8
      #|0..0..4..solved at 9
      #|0..0..3..6..solved at 12
      #|0..0..4..9..14..26..solved at 32
      #|0..0..1..2..solved at 6
      #|0..0..2..4..6..16..34..56..solved at 70
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..2..6..16..38..76..164..356..719..1610..3961..9483..solved at 15211
      #|0..0..0..solved at 7
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..9..solved at 13
      #|0..0..2..9..38..solved at 47
      #|0..0..1..solved at 8
      #|0..0..3..11..43..141..373..774..1422..solved at 1592
      #|0..0..3..11..43..141..374..solved at 470
      #|0..0..3..11..43..141..373..773..1421..solved at 1594
      #|0..0..5..11..29..67..134..265..600..1220..2946..solved at 4198
      #|0..0..4..8..16..31..60..solved at 84
      #|0..0..6..14..27..58..136..350..718..solved at 924
      #|0..0..6..28..114..385..1048..solved at 1569
      #|0..0..4..8..12..19..solved at 33
      #|0..0..1..2..solved at 6
      #|0..0..3..6..13..29..52..80..134..207..308..604..1003..1817..3669..6470..solved at 9592
      #|0..0..1..solved at 7
      #|0..0..1..solved at 5
      #|0..0..1..solved at 8
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..5..11..23..55..109..209..381..686..solved at 900
      #|0..0..4..8..solved at 16
      #|0..0..0..2..5..8..solved at 15
      #|0..0..4..8..solved at 12
      #|0..0..4..9..18..54..156..398..1028..2495..6322..14467..46090..solved at 60459
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..9..solved at 13
      #|0..0..3..11..43..140..372..778..1371..solved at 2012
      #|0..0..3..11..43..140..372..774..1398..solved at 1726
      #|0..0..3..11..43..140..371..773..1352..solved at 1569
      #|0..0..2..10..44..solved at 141
      #|0..0..2..9..38..solved at 59
      #|0..0..5..10..solved at 22
      #|0..0..3..7..11..18..34..solved at 55
      #|0..0..3..6..13..29..52..80..134..207..308..604..1003..1817..3669..6470..solved at 9593
      #|0..0..3..6..solved at 10
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..6..solved at 13
      #|0..0..1..6..solved at 15
      #|0..0..0..1..2..3..solved at 8
      #|0..0..0..solved at 7
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..13..solved at 20
      #|0..0..1..solved at 4
      #|0..0..1..solved at 5
      #|0..0..1..3..6..solved at 13
      #|0..0..3..6..solved at 16
      #|0..0..1..9..solved at 13
      #|0..0..0..solved at 21
      #|0..0..0..20..solved at 72
      #|0..0..0..solved at 3
      #|0..0..0..solved at 7
      #|0..0..6..27..114..392..1065..2244..3983..solved at 4059
      #|0..0..6..27..114..392..1065..2246..3980..solved at 4028
      #|0..0..5..10..solved at 14
      #|0..0..solved at 2
      #|0..0..1..2..3..7..12..17..23..29..35..77..119..190..296..422..732..1101..1773..2685..3958..6556..9663..solved at 12925
      #|0..0..3..14..36..solved at 43
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..0..2..4..6..9..16..25..37..solved at 46
      #|0..0..1..solved at 5
      #|0..0..3..9..17..36..82..172..359..solved at 645
      #|0..0..2..6..10..17..30..solved at 42
      #|0..0..1..solved at 8
      #|0..0..1..solved at 7
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..9..solved at 13
      #|0..0..7..14..solved at 19
      #|0..0..solved at 4
      #|0..0..5..11..23..47..94..175..322..solved at 397
      #|0..0..6..12..25..54..99..solved at 107
      #|0..0..2..4..6..14..24..34..45..56..67..130..193..288..443..617..973..1399..1923..2671..3523..4867..6670..8989..12686..solved at 16490
      #|0..0..2..4..6..14..24..34..45..56..67..130..193..288..443..617..973..1399..1923..2671..3523..4867..6670..8989..12686..solved at 14315
      #|0..0..2..4..6..solved at 19
      #|0..0..2..4..6..solved at 11
      #|0..0..1..14..58..194..570..1340..2627..4880..solved at 8680
      #|0..0..1..14..58..194..569..1334..2607..4828..solved at 8394
      #|0..0..1..14..58..195..571..1337..2617..solved at 3426
      #|0..0..4..8..solved at 16
      #|0..0..4..9..solved at 19
      #|0..0..4..9..18..42..97..solved at 144
      #|0..0..4..8..17..30..56..solved at 63
      #|0..0..0..solved at 7
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..3..9..solved at 13
      #|0..0..3..9..solved at 13
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..2..solved at 5
      #|0..0..2..11..25..54..146..311..641..1582..3485..8140..solved at 19120
      #|0..0..2..11..25..54..146..311..641..1582..3485..8140..solved at 19120
      #|0..0..1..9..22..47..133..291..614..1543..3433..8064..solved at 19014
      #|0..0..1..solved at 7
      #|0..0..1..solved at 7
      #|0..0..1..9..22..47..133..291..614..1543..3433..8064..solved at 19014
      #|0..0..0..solved at 5
      #|0..0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..2..4..solved at 11
      #|0..0..2..4..solved at 11
      #|0..0..2..4..solved at 11
      #|0..0..2..5..solved at 9
      #|0..0..solved at 2
      #|0..0..5..11..23..55..109..209..381..686..solved at 912
      #|0..0..3..18..64..solved at 78
      #|0..0..3..18..64..solved at 75
      #|0..0..3..18..64..219..622..solved at 798
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 2
      #|0..0..solved at 3
      #|0..0..solved at 3
      #|0..0..4..9..36..77..solved at 114
      #|0..0..4..9..36..77..solved at 114
      #|0..0..3..15..34..78..146..258..solved at 310
      #|0..0..4..8..18..31..56..114..186..290..440..620..947..1300..1786..solved at 2107
      #|0..0..4..8..18..31..56..114..186..290..440..620..947..1300..1786..solved at 2107
      #|0..0..4..11..32..74..163..335..671..1327..2661..5311..solved at 5445
      #|0..0..1..3..7..13..24..41..63..solved at 105
      #|0..0..4..solved at 7
      #|0..0..4..solved at 7
      #|0..0..solved at 2
      #|0..0..3..13..31..69..177..392..845..2105..4971..12379..solved at 31505
      #|0..0..3..13..31..69..177..392..845..2105..4971..12379..solved at 31505
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 4
      #|0..0..solved at 4
      #|0..0..solved at 2
      #|0..0..solved at 5
      #|0..0..solved at 5
      #|0..0..solved at 2
      #|0..0..4..8..solved at 15
      #|0..0..4..8..solved at 15
      #|0..0..solved at 2
      #|0..0..2..5..solved at 9
      #|0..0..2..5..solved at 11
      #|0..0..1..solved at 4
      #|0..0..0..3..11..19..51..98..153..365..640..solved at 901
      #|0..0..2..7..15..36..75..150..326..solved at 426
      #|0..0..2..4..8..16..solved at 33
      #|0..0..2..6..12..28..64..136..274..617..1431..2964..9271..solved at 19687
      #|0..0..2..solved at 9
      #|0..0..2..solved at 6
      #|0..0..2..solved at 5
      #|0..0..2..solved at 17
      #|0..0..4..10..36..78..204..427..926..2175..5828..solved at 5855
      #|0..0..5..10..32..60..solved at 68
      #|0..0..1..2..3..7..13..21..34..50..72..123..182..290..472..713..solved at 946
      #|0..0..1..2..solved at 6
      #|0..0..0..solved at 7
      #|0..0..0..solved at 3
      #|0..0..7..15..38..85..172..370..822..1843..5325..solved at 7186
      #|0..0..7..15..38..84..172..339..662..1262..2733..5716..11591..25406..54876..solved at 87957
      #|0..0..5..10..17..28..54..solved at 68
      #|0..0..1..solved at 5
      #|0..0..0..4..19..47..171..431..1101..3205..solved at 6481
      #|0..0..2..9..35..90..solved at 100
      #|0..0..1..7..solved at 19
      #|0..0..4..8..14..solved at 28
      #|0..0..4..8..14..solved at 26
      #|0..0..1..5..13..32..93..223..540..1407..3461..solved at 3487
      #|0..0..1..3..7..18..35..57..89..solved at 108
      #|0..0..0..solved at 7
      #|0..0..1..10..24..54..solved at 62
      #|0..0..1..9..26..solved at 33
      #|0..0..1..solved at 5
      #|0..0..4..17..67..169..375..718..solved at 770
      #|0..0..4..18..61..158..358..691..1333..2484..4524..7964..solved at 8027
      #|0..0..4..8..14..solved at 25
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 3
      #|0..0..0..20..solved at 32
      #|0..0..0..20..solved at 35
      #|0..0..0..20..solved at 33
      #|0..0..5..10..solved at 16
      #|0..0..0..solved at 3
      #|0..0..0..8..solved at 12
      #|0..0..7..16..31..solved at 36
      #|0..0..7..15..solved at 19
      #|0..0..7..16..31..solved at 36
      #|0..0..5..13..25..53..122..solved at 251
      #|0..0..5..11..21..48..114..solved at 136
      #|0..0..5..13..25..53..122..309..656..solved at 856
      #|0..0..1..2..4..14..29..solved at 39
      #|0..0..3..6..solved at 10
      #|0..0..5..11..29..68..138..solved at 223
      #|0..0..2..solved at 20
      #|0..0..2..solved at 18
      #|0..0..2..solved at 14
      #|0..0..2..solved at 5
      #|0..0..7..15..29..63..127..239..423..744..solved at 1004
      #|0..0..4..8..12..16..20..24..solved at 32
      #|0..0..4..8..12..16..20..24..solved at 38
      #|0..0..solved at 3
      #|0..0..1..2..3..solved at 8
      #|0..0..5..10..19..37..69..105..205..321..445..686..962..1246..solved at 1483
      #|0..0..2..solved at 11
      #|0..0..2..solved at 9
      #|0..0..2..solved at 10
      #|0..0..2..solved at 6
      #|0..0..2..solved at 7
      #|0..0..2..solved at 5
      #|0..0..5..11..19..45..97..185..329..616..solved at 874
      #|0..0..3..6..9..12..15..solved at 28
      #|0..0..1..solved at 5
      #|0..0..6..13..38..90..188..406..852..solved at 1159
      #|0..0..7..15..41..95..192..385..767..solved at 950
      #|0..0..7..15..41..95..192..385..767..solved at 852
      #|0..0..3..6..9..12..15..solved at 28
      #|0..0..6..13..38..90..188..406..856..solved at 1156
      #|0..0..2..solved at 11
      #|0..0..2..solved at 9
      #|0..0..2..solved at 5
      #|0..0..3..8..28..60..149..310..672..1571..4226..solved at 6285
      #|0..0..0..3..solved at 11
      #|0..0..1..6..solved at 10
      #|0..0..1..11..53..solved at 101
      #|0..0..3..16..71..251..solved at 264
      #|0..0..3..16..71..251..692..1460..solved at 1479
      #|0..0..4..8..26..49..solved at 65
      #|0..0..4..8..20..39..67..104..143..186..267..362..495..672..solved at 771
      #|0..0..5..10..15..23..48..128..211..302..400..508..640..772..918..1088..solved at 1263
      #|0..0..1..solved at 5
      #|0..0..2..solved at 12
      #|0..0..2..solved at 6
      #|0..0..3..7..13..31..68..129..251..solved at 362
      #|0..0..3..8..15..solved at 20
      #|0..0..5..11..21..46..111..219..427..905..1950..3714..10036..28118..72063..solved at 98612
      #|0..0..solved at 2
      #|0..0..4..18..76..261..710..solved at 1475
      #|0..0..4..18..76..261..709..1490..2677..solved at 4193
      #|0..0..7..18..40..73..133..351..658..solved at 684
      #|0..0..1..solved at 4
      #|0..0..1..9..solved at 13
      #|0..0..3..6..solved at 10
      #|0..0..1..2..3..11..22..36..76..135..214..488..857..1633..3447..6202..solved at 9270
      #|0..0..5..11..21..61..170..419..1200..solved at 1916
      #|0..0..3..solved at 6
      #|0..0..3..6..solved at 10
      #|0..0..1..2..3..11..22..36..78..139..222..498..867..1639..3437..6179..solved at 9838
      #|0..0..3..7..13..39..100..219..552..1333..solved at 2959
      #|0..0..1..solved at 5
      #|0..0..1..2..3..8..14..20..30..46..solved at 57
      #|0..0..3..6..15..27..45..78..solved at 101
      #|0..0..3..6..15..27..45..78..solved at 93
      #|0..0..3..8..21..34..64..solved at 71
      #|0..0..3..8..21..34..64..solved at 71
      #|0..0..1..2..3..solved at 8
      #|0..0..1..5..17..44..131..solved at 148
      #|0..0..0..solved at 3
      #|0..0..0..solved at 4
      #|0..0..1..5..23..41..solved at 48
      #|0..0..1..5..23..41..solved at 48
      #|0..0..1..5..23..41..solved at 47
      #|0..0..1..5..23..41..solved at 47
      #|0..0..4..19..82..273..779..solved at 880
      #|0..0..4..19..82..273..779..solved at 877
      #|0..0..5..22..87..283..794..1754..3826..9423..23586..solved at 24439
      #|0..0..6..12..24..42..solved at 81
      #|0..0..6..19..59..147..364..solved at 434
      #|0..0..6..19..59..solved at 76
      #|0..0..1..4..15..solved at 20
      #|0..0..6..20..54..121..257..495..solved at 585
      #|0..0..4..8..26..49..solved at 73
      #|0..0..6..12..24..42..77..124..solved at 187
      #|0..0..7..26..84..201..523..1209..2873..7114..17293..44513..solved at 62330
      #|0..0..3..10..24..45..89..150..230..solved at 271
      #|0..0..3..14..36..solved at 47
      #|0..0..1..2..3..7..13..21..33..49..69..119..177..286..461..689..solved at 818
      #|0..0..2..solved at 8
      #|0..0..8..16..30..56..99..147..solved at 203
      #|0..0..1..4..15..solved at 20
      #|0..0..6..20..54..121..257..495..solved at 523
      #|0..0..4..8..26..49..solved at 65
      #|0..0..3..7..13..29..64..121..228..solved at 319
      #|0..0..6..12..24..42..77..124..solved at 187
      #|0..0..7..26..84..201..523..1209..2873..7114..17293..44513..solved at 66965
      #|0..0..3..10..24..45..89..150..230..solved at 271
      #|0..0..3..14..36..solved at 43
      #|0..0..1..2..3..7..13..21..33..49..69..119..177..286..461..689..solved at 818
      #|0..0..2..solved at 8
      #|0..0..0..solved at 16
      #|0..0..0..solved at 6
      #|0..0..0..solved at 5
      #|0..0..0..solved at 14
      #|0..0..0..solved at 3
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..5..13..49..90..194..424..solved at 519
      #|0..0..5..13..49..90..194..424..solved at 475
      #|0..0..6..16..54..100..209..442..953..4369..15621..46738..solved at 56918
      #|0..0..6..16..54..100..209..442..953..4369..15620..46732..solved at 48570
      #|0..0..7..24..91..293..767..1591..2910..solved at 4690
      #|0..0..7..24..91..293..768..solved at 1283
      #|0..0..7..24..91..293..767..1591..2904..5692..12025..26008..56290..solved at 57594
      #|0..0..6..13..25..solved at 30
      #|0..0..6..13..solved at 17
      #|0..0..6..13..solved at 17
      #|0..0..6..13..solved at 17
      #|0..0..1..2..3..solved at 8
      #|0..0..1..2..3..4..5..solved at 16
      #|0..0..1..2..3..solved at 8
      #|0..0..4..21..46..86..200..solved at 267
      #|0..0..1..2..4..13..24..solved at 32
      #|0..0..9..18..37..67..117..174..231..296..381..477..613..769..947..1161..1395..1648..5060..8862..solved at 9915
      #|0..0..0..10..solved at 33
      #|0..0..0..10..solved at 30
      #|0..0..0..10..solved at 27
      #|0..0..0..10..solved at 24
      #|0..0..0..10..solved at 21
      #|0..0..0..10..solved at 18
      #|0..0..0..10..solved at 23
      #|0..0..0..10..solved at 20
      #|0..0..0..10..32..54..126..solved at 135
      #|0..0..10..38..78..154..294..505..776..1181..1874..2651..3836..5147..6602..8573..10714..solved at 10989
      #|0..0..10..38..78..154..294..505..776..1181..1874..2651..3836..5147..6602..8573..10714..solved at 11979
      #|0..0..10..38..79..168..321..563..solved at 768
      #|0..0..10..38..79..168..321..563..solved at 639
      #|0..0..11..24..57..99..208..solved at 222
      #|0..0..11..24..57..99..208..solved at 222
      #|0..0..11..24..57..99..208..solved at 222
      #|0..0..11..24..57..99..208..solved at 222
      #|0..0..11..23..53..144..333..754..solved at 770
      #|0..0..11..23..53..144..333..754..solved at 770
      #|0..0..11..22..45..77..138..solved at 174
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..11..23..53..111..228..445..850..solved at 957
      #|0..0..11..22..45..77..138..solved at 153
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..9..17..32..solved at 50
      #|0..0..0..0..0..0..0..0..0..0..solved at 11
      #|0..0..1..2..3..4..solved at 10
      #|0..0..12..24..48..84..150..226..302..386..494..616..786..980..1201..1470..1763..2085..8021..14801..26623..solved at 26915
      #|0..0..12..24..48..84..150..226..302..386..494..616..786..980..1201..1470..1763..2085..8015..14792..26611..71181..solved at 84761
      #|0..0..1..2..3..4..5..6..7..8..9..10..11..12..13..14..15..solved at 47
      #|0..0..12..24..48..84..150..226..302..386..494..613..780..971..1184..1445..1730..2034..4028..6468..solved at 7546
      #|0..0..12..24..48..84..150..226..302..386..494..613..780..971..1184..1445..1730..2034..3990..6362..10300..21829..33358..52357..71462..90567..solved at 92335
      #|0..0..1..2..3..4..5..6..7..8..9..10..11..12..13..14..15..52..solved at 87
      #|0..0..0..10..solved at 33
      #|0..0..0..10..solved at 30
      #|0..0..0..10..solved at 27
      #|0..0..0..10..solved at 24
      #|0..0..0..10..solved at 21
      #|0..0..0..10..solved at 18
      #|0..0..0..10..solved at 23
      #|0..0..0..10..solved at 20
      #|0..0..0..10..32..54..126..solved at 135
      #|0..0..11..23..51..101..200..349..595..solved at 790
      #|0..0..11..23..51..101..200..349..595..solved at 696
      #|0..0..10..38..78..154..294..505..776..1181..1874..2651..3836..5147..6602..8573..10714..solved at 11478
      #|0..0..10..38..78..154..294..505..776..1181..1874..2651..3836..5147..6602..8573..10714..solved at 11979
      #|0..0..11..24..61..107..235..solved at 246
      #|0..0..11..24..61..107..235..solved at 253
      #|0..0..11..24..61..107..235..solved at 253
      #|0..0..11..24..61..107..235..solved at 246
      #|0..0..11..24..61..107..235..solved at 246
      #|0..0..11..24..61..107..235..solved at 253
      #|0..0..14..28..solved at 41
      #|0..0..14..28..solved at 38
      #|0..0..14..28..solved at 35
      #|0..0..14..28..solved at 32
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..0..solved at 3
      #|0..0..5..10..15..20..25..30..35..40..55..85..115..solved at 129
      #|0..0..1..solved at 7
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..solved at 4
      #|0..0..1..2..3..4..5..6..7..solved at 40
      #|0..0..1..2..3..4..5..6..7..solved at 26
      #|0..0..1..2..3..4..5..6..7..solved at 44
      #|0..0..1..10..37..106..283..692..1617..4160..solved at 4180
      #|0..0..1..2..3..4..solved at 11
      #|0..0..1..2..3..4..solved at 10
      #|0..0..1..2..3..4..solved at 10
      #|0..0..10..solved at 20
      #|0..0..10..solved at 27
      #|0..0..solved at 5
      #|0..0..10..solved at 14
      #|0..0..4..8..20..36..60..106..solved at 151
      #|0..0..4..8..20..36..60..106..solved at 127
      #|0..0..2..solved at 15
      #|0..0..2..solved at 14
      #|0..0..2..solved at 7
      #|0..0..2..solved at 9
      #|0..0..3..8..21..34..63..solved at 73
      #|0..0..3..8..21..34..63..solved at 70
      #|0..0..1..4..15..solved at 20
      #|0..0..2..solved at 5
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 5
      #|0..0..1..2..3..4..5..6..solved at 16
      #|0..0..12..35..107..248..623..1418..3276..8086..19530..48892..solved at 52763
      #|0..0..5..14..34..65..123..202..306..solved at 371
      #|0..0..11..solved at 18
      #|0..0..1..12..29..69..solved at 75
      #|0..0..11..23..47..80..solved at 91
      #|0..0..11..23..47..80..solved at 94
      #|0..0..1..2..3..12..23..34..solved at 45
      #|0..0..7..29..solved at 33
      #|0..0..7..29..71..solved at 76
      #|0..0..5..11..23..53..125..260..515..solved at 810
      #|0..0..1..2..3..11..22..36..76..135..214..484..851..1619..3426..6167..solved at 11228
      #|0..0..0..solved at 3
      #|0..0..2..11..solved at 16
      #|0..0..1..solved at 4
      #|0..0..0..0..solved at 4
      #|0..0..1..2..3..4..5..6..solved at 16
      #|0..0..12..35..107..248..623..1418..3296..8165..solved at 8687
      #|0..0..5..14..34..65..123..202..306..solved at 371
      #|0..0..11..29..59..solved at 70
      #|0..0..1..12..29..69..solved at 75
      #|0..0..11..43..167..544..1449..solved at 1469
      #|0..0..11..43..167..544..1449..solved at 1469
      #|0..0..1..2..3..solved at 8
      #|0..0..7..29..solved at 33
      #|0..0..7..29..71..solved at 76
      #|0..0..5..11..23..53..125..260..515..solved at 711
      #|0..0..1..2..3..7..13..21..33..49..69..119..177..286..461..689..solved at 1052
      #|0..0..0..solved at 3
      #|0..0..14..32..73..124..222..799..1543..2736..4492..6389..8736..13321..17982..25366..solved at 27993
      #|0..0..1..solved at 6
      #|0..0..0..10..solved at 33
      #|0..0..0..10..solved at 24
      #|0..0..0..10..solved at 18
      #|0..0..0..10..solved at 27
      #|0..0..0..10..solved at 20
      #|0..0..0..10..solved at 14
      #|0..0..7..15..33..65..124..209..345..solved at 437
      #|0..0..6..24..51..110..209..367..solved at 515
      #|0..0..6..24..51..110..209..367..solved at 470
      #|0..0..6..24..51..110..209..367..solved at 431
      #|0..0..6..24..51..110..209..367..solved at 386
      #|0..0..1..2..3..4..5..6..7..8..9..10..11..12..13..14..15..52..112..172..316..460..604..748..892..1036..1336..1636..1936..2236..2536..2836..3136..3436..3736..4036..4336..4636..4936..5236..5536..5836..6136..6436..solved at 6518
      #|0..0..3..6..15..27..45..78..solved at 93
      #|0..0..2..7..17..33..79..solved at 90
      #|0..0..2..6..solved at 10
      #|0..0..3..15..34..76..142..250..388..589..904..1280..1946..2823..4000..5699..solved at 5826
      #|0..0..6..12..26..50..84..122..160..198..252..320..404..504..631..774..933..1121..2761..4714..7796..solved at 8628
      #|0..0..1..2..5..9..15..22..29..36..solved at 58
      #|0..0..7..18..64..135..260..466..solved at 512
      #|0..0..7..19..62..130..257..484..903..2436..4821..solved at 4921
      #|0..0..7..18..60..122..solved at 128
      #|0..0..6..19..55..119..254..477..857..1594..3108..6514..15015..34704..85907..221067..solved at 281322
      #|0..0..3..6..11..27..49..75..128..200..296..602..1007..1831..3725..6568..solved at 9764
      #|0..0..1..solved at 10
      #|0..0..1..solved at 9
      #|0..0..1..solved at 8
      #|0..0..1..solved at 6
      #|0..0..4..17..37..82..155..273..solved at 331
      #|0..0..4..17..37..82..155..273..solved at 376
      #|0..0..4..17..37..82..155..273..solved at 286
      #|0..0..2..6..14..22..41..solved at 48
      #|0..0..2..10..44..solved at 103
      #|0..0..2..7..15..35..64..109..solved at 121
      #|0..0..3..6..11..solved at 25
      #|0..0..7..14..29..54..93..137..181..227..289..362..457..568..701..856..1027..1217..2915..4950..solved at 5957
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..2..solved at 6
      #|0..0..3..8..15..solved at 26
      #|0..0..0..solved at 3
      #|0..0..1..8..20..41..solved at 56
      #|0..0..1..5..23..42..95..208..solved at 227
      #|0..0..2..8..28..52..110..226..552..2505..9580..29684..solved at 31521
      #|0..0..0..0..solved at 4
      #|0..0..0..0..solved at 5
      #|0..0..6..12..20..41..72..105..solved at 131
      #|0..0..1..2..3..7..12..solved at 23
      #|0..0..3..7..13..23..40..59..87..117..151..199..260..solved at 307
      #|0..0..1..9..23..47..99..solved at 111
      #|0..0..1..2..3..4..5..6..7..solved at 70
      #|0..0..1..2..3..4..5..6..7..solved at 39
      #|0..0..4..19..55..109..230..504..991..2557..5350..10425..18886..32532..solved at 34617
      #|0..0..4..19..55..109..229..500..983..2533..5309..10360..18785..32383..solved at 34362
      #|0..0..1..2..3..4..solved at 10
      #|0..0..2..4..6..8..10..12..solved at 20
      #|0..0..7..14..29..54..94..143..194..253..330..426..546..696..878..1098..1343..1636..3668..5958..solved at 6700
      #|0..0..0..0..0..4..9..14..solved at 22
      #|0..0..solved at 2
      #|0..0..2..4..8..solved at 16
      #|0..0..2..solved at 5
      #|0..0..2..5..10..21..solved at 30
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..2..10..22..47..93..191..319..517..793..1126..1585..2116..2844..3807..solved at 4595
      #|0..0..4..16..42..83..182..solved at 291
      #|0..0..2..7..18..37..69..113..solved at 154
      #|0..0..1..2..5..solved at 13
      #|0..0..3..6..15..27..45..77..solved at 117
      #|0..0..3..8..18..35..70..solved at 100
      #|0..0..2..4..8..solved at 16
      #|0..0..2..solved at 5
      #|0..0..2..5..10..21..solved at 30
      #|0..0..2..5..11..22..46..solved at 62
      #|0..0..3..7..13..35..85..171..solved at 229
      #|0..0..1..2..5..12..22..38..56..78..126..188..276..396..solved at 436
      #|0..0..5..22..94..239..647..1599..3927..10327..26925..75690..solved at 84926
      #|0..0..5..22..99..259..solved at 277
      #|0..0..1..7..20..35..solved at 48
      #|0..0..6..19..58..166..412..804..1291..2060..3441..5716..8941..13948..21622..32756..50747..solved at 51136
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..2..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..1..solved at 6
      #|0..0..1..solved at 5
      #|0..0..1..6..11..17..27..37..47..65..solved at 74
      #|0..0..0..16..59..166..solved at 330
      #|0..0..0..solved at 17
      #|0..0..1..solved at 9
      #|0..0..0..solved at 7
      #|0..0..3..16..71..250..689..1458..2543..solved at 3517
      #|0..0..1..solved at 4
      #|0..0..2..4..solved at 8
      #|0..0..7..16..34..73..168..334..719..1634..3938..9217..30033..solved at 30099
      #|0..0..7..16..34..73..168..334..719..1634..3938..9217..30033..solved at 30099
      #|0..0..1..solved at 8
      #|0..0..1..solved at 7
      #|0..0..1..solved at 10
      #|0..0..1..solved at 6
      #|0..0..1..solved at 4
      #|0..0..1..solved at 4
      #|0..0..0..solved at 5
      #|0..0..0..solved at 3
      #|0..0..1..solved at 9
      #|0..0..1..14..solved at 40
      #|0..0..7..29..119..solved at 127
      #|0..0..7..29..119..410..solved at 425
      #|0..0..7..14..29..solved at 44
      #|0..0..5..10..solved at 20
      #|0..0..6..12..solved at 22
      #|0..0..8..16..solved at 21
      #|0..0..solved at 4
      #|0..0..6..13..26..51..103..190..343..solved at 418
      #|0..0..7..14..29..60..111..solved at 119
      #|0..0..2..4..6..solved at 22
      #|0..0..2..4..6..solved at 14
      #|0..0..9..19..41..89..solved at 191
      #|0..0..9..19..41..89..201..402..778..solved at 889
      #|0..0..3..6..13..24..44..solved at 54
      #|RichterHilbertAxiomGeometry/HilbertAxiom_read quotations (4):
      #|  :(Point, Point, Point) -> Bool
      #|  :((Point) -> Bool) -> Bool
      #|  :((Point) -> Bool, (Point) -> Bool) -> Bool
      #|  :((Point) -> Bool) -> Real
      #|NOTIN =  |- (#forall:fun(fun('?1,bool),bool) (\a:'?1. (#forall:fun(fun(fun('?1,bool),bool),bool) (\l:fun('?1,bool). ((#=:fun(bool,fun(bool,bool)) ((#NOTIN:fun('?1,fun(fun('?1,bool),bool)) a:'?1) l:fun('?1,bool))) (#~:fun(bool,bool) ((#IN:fun('?1,fun(fun('?1,bool),bool)) a:'?1) l:fun('?1,bool))))))))
      #|INTER_TENSOR =  |- (#forall:fun(fun(fun('?2,bool),bool),bool) (\s:fun('?2,bool). (#forall:fun(fun(fun('?2,bool),bool),bool) (\s':fun('?2,bool). (#forall:fun(fun(fun('?2,bool),bool),bool) (\t:fun('?2,bool). (#forall:fun(fun(fun('?2,bool),bool),bool) (\t':fun('?2,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('?2,bool),fun(fun('?2,bool),bool)) s:fun('?2,bool)) s':fun('?2,bool))) ((#SUBSET:fun(fun('?2,bool),fun(fun('?2,bool),bool)) t:fun('?2,bool)) t':fun('?2,bool)))) ((#SUBSET:fun(fun('?2,bool),fun(fun('?2,bool),bool)) ((#INTER:fun(fun('?2,bool),fun(fun('?2,bool),fun('?2,bool))) s:fun('?2,bool)) t:fun('?2,bool))) ((#INTER:fun(fun('?2,bool),fun(fun('?2,bool),fun('?2,bool))) s':fun('?2,bool)) t':fun('?2,bool))))))))))))
      #|Interval_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))) (#GSPEC:fun(fun(point,bool),fun(point,bool)) (\GEN%PVAR%1:point. (#?:fun(fun(point,bool),bool) (\X:point. (((#SETSPEC:fun(point,fun(bool,fun(point,bool))) GEN%PVAR%1:point) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) X:point) B:point)) X:point))))))))))
      #|Collinear_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#=:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) (#?:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))))))))))))))
      #|SameSide_DEF =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) (#~:fun(bool,bool) (#?:fun(fun(point,bool),bool) (\X:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))))))))))))))
      #|Ray_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#ray:fun(point,fun(point,fun(point,bool))) A:point) B:point)) (#GSPEC:fun(fun(point,bool),fun(point,bool)) (\GEN%PVAR%2:point. (#?:fun(fun(point,bool),bool) (\X:point. (((#SETSPEC:fun(point,fun(bool,fun(point,bool))) GEN%PVAR%2:point) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) X:point)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) X:point) B:point)))))) X:point))))))))))
      #|Ordered_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#=:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) D:point)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) D:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point)))))))))))))))
      #|InteriorAngle_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)) (#GSPEC:fun(fun(point,bool),fun(point,bool)) (\GEN%PVAR%3:point. (#?:fun(fun(point,bool),bool) (\P:point. (((#SETSPEC:fun(point,fun(bool,fun(point,bool))) GEN%PVAR%3:point) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) (#?:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). (#?:fun(fun(fun(point,bool),bool),bool) (\b:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) B:point)) a:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) A:point)) b:fun(point,bool))))))))))))))))) P:point))))))))))))
      #|InteriorTriangle_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (#GSPEC:fun(fun(point,bool),fun(point,bool)) (\GEN%PVAR%4:point. (#?:fun(fun(point,bool),bool) (\P:point. (((#SETSPEC:fun(point,fun(bool,fun(point,bool))) GEN%PVAR%4:point) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) A:point) B:point))))) P:point))))))))))))
      #|Tetralateral_DEF =  |- (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) C:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) B:point) C:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) C:point) D:point) A:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) D:point) A:point) B:point))))))))))))))))))))
      #|Quadrilateral_DEF =  |- (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\A:point. ((#=:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point)))) #EMPTY:fun(point,bool))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) D:point) A:point)))) #EMPTY:fun(point,bool)))))))))))))
      #|ConvexQuad_DEF =  |- (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#=:fun(bool,fun(bool,bool)) ((((#ConvexQuadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) D:point) A:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)))))))))))))))
      #|Segment_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#UNION:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) A:point) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) B:point) #EMPTY:fun(point,bool)))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))))))))
      #|SEGMENT =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). ((#=:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\A:point. (#?:fun(fun(point,bool),bool) (\B:point. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))))))))))
      #|SegmentOrdering_DEF =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\t:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). ((#=:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\C:point. (#?:fun(fun(point,bool),bool) (\D:point. (#?:fun(fun(point,bool),bool) (\X:point. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) ((#seg:fun(point,fun(point,fun(point,bool))) C:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) ((#seg:fun(point,fun(point,fun(point,bool))) C:point) X:point))))))))))))))))
      #|Angle_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)) ((#UNION:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) B:point)))))))))
      #|ANGLE =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#=:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\A:point. (#?:fun(fun(point,bool),bool) (\O:point. (#?:fun(fun(point,bool),bool) (\B:point. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))))))))))))
      #|AngleOrdering_DEF =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#=:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\A:point. (#?:fun(fun(point,bool),bool) (\O:point. (#?:fun(fun(point,bool),bool) (\B:point. (#?:fun(fun(point,bool),bool) (\G:point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) G:point)))))))))))))))))))
      #|RAY =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\r:fun(point,bool). ((#=:fun(bool,fun(bool,bool)) (#Ray:fun(fun(point,bool),bool) r:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\O:point. (#?:fun(fun(point,bool),bool) (\A:point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) A:point))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) r:fun(point,bool)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) A:point))))))))))
      #|TriangleCong_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#=:fun(bool,fun(bool,bool)) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A:point) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A':point) ((#,:fun(point,fun(point,prod(point,point))) B':point) C':point)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A':point) B':point) C':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) B':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) C':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) C':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) B':point) C':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B':point) C':point) A':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) A:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C':point) A':point) B':point))))))))))))))))))))))
      #|SupplementaryAngles_DEF =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#=:fun(bool,fun(bool,bool)) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\A:point. (#?:fun(fun(point,bool),bool) (\O:point. (#?:fun(fun(point,bool),bool) (\B:point. (#?:fun(fun(point,bool),bool) (\A':point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) A':point)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) O:point) A':point))))))))))))))))))
      #|RightAngle_DEF =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#=:fun(bool,fun(bool,bool)) (#Right:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#?:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))))))))
      #|PlaneComplement_DEF =  |- (#forall:fun(fun(fun('?3,bool),bool),bool) (\alpha:fun('?3,bool). ((#=:fun(fun('?3,bool),fun(fun('?3,bool),bool)) (#complement:fun(fun('?3,bool),fun('?3,bool)) alpha:fun('?3,bool))) (#GSPEC:fun(fun('?3,bool),fun('?3,bool)) (\GEN%PVAR%5:'?3. (#?:fun(fun('?3,bool),bool) (\P:'?3. (((#SETSPEC:fun('?3,fun(bool,fun('?3,bool))) GEN%PVAR%5:'?3) ((#NOTIN:fun('?3,fun(fun('?3,bool),bool)) P:'?3) alpha:fun('?3,bool))) P:'?3))))))))
      #|CONVEX =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#=:fun(bool,fun(bool,bool)) (#Convex:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) alpha:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) alpha:fun(point,bool)))) ((#SUBSET:fun(fun(point,bool),fun(fun(point,bool),bool)) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))) alpha:fun(point,bool))))))))))
      #|PARALLEL =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\k:fun(point,bool). ((#=:fun(bool,fun(bool,bool)) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) l:fun(point,bool)) k:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) k:fun(point,bool))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) l:fun(point,bool)) k:fun(point,bool))) #EMPTY:fun(point,bool)))))))))
      #|Parallelogram_DEF =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#=:fun(bool,fun(bool,bool)) ((((#Parallelogram:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) (#?:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). (#?:fun(fun(fun(point,bool),bool),bool) (\b:fun(point,bool). (#?:fun(fun(fun(point,bool),bool),bool) (\c:fun(point,bool). (#?:fun(fun(fun(point,bool),bool),bool) (\d:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) c:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) c:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) d:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) d:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) d:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) d:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) a:fun(point,bool)) c:fun(point,bool))) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) b:fun(point,bool)) d:fun(point,bool)))))))))))))))))))))))))))))))))
      #|InteriorCircle_DEF =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\R:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#int_circle:fun(point,fun(point,fun(point,bool))) O:point) R:point)) (#GSPEC:fun(fun(point,bool),fun(point,bool)) (\GEN%PVAR%6:point. (#?:fun(fun(point,bool),bool) (\P:point. (((#SETSPEC:fun(point,fun(bool,fun(point,bool))) GEN%PVAR%6:point) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) R:point))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(point,fun(point,bool)) P:point) O:point)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) P:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) R:point))))) P:point))))))))))
      #|I1 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) (#?!:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool)))))))))))
      #|I2 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\A:point. (#?:fun(fun(point,bool),bool) (\B:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point)))))))))))
      #|I3 =  |- (#?:fun(fun(point,bool),bool) (\A:point. (#?:fun(fun(point,bool),bool) (\B:point. (#?:fun(fun(point,bool),bool) (\C:point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)))))))))))
      #|B1 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) C:point) B:point) A:point)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))))))))))))
      #|B2 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) (#?:fun(fun(point,bool),bool) (\C:point. (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))))))))
      #|B3 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) B:point) C:point) A:point)) (((#Between:fun(point,fun(point,fun(point,bool))) C:point) A:point) B:point)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) (((#Between:fun(point,fun(point,fun(point,bool))) B:point) C:point) A:point)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) (((#Between:fun(point,fun(point,fun(point,bool))) C:point) A:point) B:point)))) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) B:point) C:point) A:point)) (((#Between:fun(point,fun(point,fun(point,bool))) C:point) A:point) B:point)))))))))))))
      #|B4 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\X:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) l:fun(point,bool))) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) X:point) C:point)))))))))) ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(point,bool),bool) (\Y:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) Y:point) l:fun(point,bool))) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) Y:point) B:point))))) (#?:fun(fun(point,bool),bool) (\Y:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) Y:point) l:fun(point,bool))) (((#Between:fun(point,fun(point,fun(point,bool))) B:point) Y:point) C:point))))))))))))))
      #|C1 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\Z:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) Z:point)))) (#?!:fun(fun(point,bool),bool) (\P:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) Z:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) P:point)) s:fun(point,bool))))))))))))
      #|C2Reflexive =  |- ((#==>:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) s:fun(point,bool)))
      #|C2Symmetric =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) t:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) s:fun(point,bool)))
      #|C2Transitive =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) t:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) u:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) u:fun(point,bool))))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) u:fun(point,bool)))
      #|C3 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B':point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A':point) C':point)))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) B':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) C':point)))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) C':point)))))))))))))))
      #|C4 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\Y:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) A:point))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) Y:point) l:fun(point,bool)))))))) (#?!:fun(fun(fun(point,bool),bool),bool) (\r:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Ray:fun(fun(point,bool),bool) r:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\B:point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) r:fun(point,bool)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) Y:point)) l:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)) alpha:fun(point,bool))))))))))))))))))))))
      #|C5Reflexive =  |- ((#==>:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) alpha:fun(point,bool)))
      #|C5Symmetric =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) beta:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) alpha:fun(point,bool)))
      #|C5Transitive =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) beta:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) gamma:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) gamma:fun(point,bool))))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) gamma:fun(point,bool)))
      #|C6 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A':point) B':point) C':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) A':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) C':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) B':point) C':point))))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B':point) C':point) A':point)))))))))))))))
      #|IN_Interval =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\X:point. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) X:point) B:point))))))))
      #|IN_Ray =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\X:point. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) ((#ray:fun(point,fun(point,fun(point,bool))) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) X:point)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) X:point) B:point))))))))))))
      #|IN_InteriorAngle =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) (#?:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). (#?:fun(fun(fun(point,bool),bool),bool) (\b:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) B:point)) a:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) A:point)) b:fun(point,bool)))))))))))))))))))))))))
      #|IN_InteriorTriangle =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) A:point) B:point)))))))))))))
      #|IN_PlaneComplement =  |- (#forall:fun(fun(fun('?4,bool),bool),bool) (\alpha:fun('?4,bool). (#forall:fun(fun('?4,bool),bool) (\P:'?4. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun('?4,fun(fun('?4,bool),bool)) P:'?4) (#complement:fun(fun('?4,bool),fun('?4,bool)) alpha:fun('?4,bool)))) ((#NOTIN:fun('?4,fun(fun('?4,bool),bool)) P:'?4) alpha:fun('?4,bool)))))))
      #|IN_InteriorCircle =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\R:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#=:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) ((#int_circle:fun(point,fun(point,fun(point,bool))) O:point) R:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) R:point))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(point,fun(point,bool)) P:point) O:point)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) P:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) R:point)))))))))))
      #|B1' =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) A:point)))) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))))))))))))
      #|B2' =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) (#?:fun(fun(point,bool),bool) (\C:point. ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point))))))))))
      #|B3' =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) A:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) B:point)))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) A:point)))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) B:point)))))) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) A:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) B:point)))))))))))))))
      #|B4' =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\X:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))))))))))) ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(point,bool),bool) (\Y:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) Y:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) Y:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))))))) (#?:fun(fun(point,bool),bool) (\Y:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) Y:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) Y:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))))))))))))))))
      #|B4'' =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) l:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point)) l:fun(point,bool))))))))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)) l:fun(point,bool)))))))))))
      #|DisjointOneNotOther =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\l:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\m:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) m:fun('A,bool))) ((#NOTIN:fun('A,fun(fun('A,bool),bool)) x:'A) l:fun('A,bool)))))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) l:fun('A,bool)) m:fun('A,bool))) #EMPTY:fun('A,bool)))))))
      #|EquivIntersectionHelp =  |- (#forall:fun(fun('A,bool),bool) (\e:'A. (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(fun('A,bool),bool),bool) (\l:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\m:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) l:fun('A,bool)) m:fun('A,bool))) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) #EMPTY:fun('A,bool)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) m:fun('A,bool)) l:fun('A,bool))) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) #EMPTY:fun('A,bool))))) ((#IN:fun('A,fun(fun('A,bool),bool)) e:'A) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) m:fun('A,bool)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) x:'A) #EMPTY:fun('A,bool)))))) ((#NOTIN:fun('A,fun(fun('A,bool),bool)) e:'A) l:fun('A,bool)))))))))))
      #|CollinearSymmetry =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) ((#/\:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) C:point) B:point)) ((#/\:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) B:point) A:point) C:point)) ((#/\:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) B:point) C:point) A:point)) ((#/\:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) C:point) A:point) B:point)) (((#Collinear:fun(point,fun(point,fun(point,bool))) C:point) B:point) A:point))))))))))))
      #|ExistsNewPointOnLine =  |- (#forall:fun(fun(point,bool),bool) (\P:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) l:fun(point,bool)))) (#?:fun(fun(point,bool),bool) (\Q:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) Q:point) l:fun(point,bool))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) P:point) Q:point))))))))
      #|ExistsPointOffLine =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\Q:point. ((#NOTIN:fun(point,fun(fun(point,bool),bool)) Q:point) l:fun(point,bool)))))))
      #|BetweenLinear =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) m:fun(point,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) A:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) B:point))))))))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) m:fun(point,bool)))))))))))
      #|CollinearLinear =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) B:point) C:point) A:point)) (((#Collinear:fun(point,fun(point,fun(point,bool))) C:point) A:point) B:point)))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))))))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) m:fun(point,bool)))))))))))
      #|NonCollinearImpliesDistinct =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point)))))))))))
      #|NonCollinearRaa =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)))))))))))))
      #|TwoSidesTriangle1Intersection =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\Y:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) B:point) C:point) Y:point)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) C:point) Y:point)))) ((#=:fun(point,fun(point,bool)) Y:point) C:point))))))))))
      #|OriginInRay =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\Q:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) Q:point) O:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) Q:point)))))))
      #|EndpointInRay =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\Q:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) Q:point) O:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) Q:point) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) Q:point)))))))
      #|I1Uniqueness =  |- (#forall:fun(fun(point,bool),bool) (\X:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) l:fun(point,bool)) m:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) m:fun(point,bool))))))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) l:fun(point,bool)) m:fun(point,bool))) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) X:point) #EMPTY:fun(point,bool))))))))))
      #|DisjointLinesImplySameSide =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) m:fun(point,bool))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) l:fun(point,bool)) m:fun(point,bool))) #EMPTY:fun(point,bool))))))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) l:fun(point,bool)))))))))))
      #|EquivIntersection =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\X:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) l:fun(point,bool)) m:fun(point,bool))) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) X:point) #EMPTY:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) m:fun(point,bool)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) X:point) #EMPTY:fun(point,bool))))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) m:fun(point,bool)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) X:point) #EMPTY:fun(point,bool))))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))))))))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) l:fun(point,bool)))))))))))))
      #|RayLine =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) l:fun(point,bool))))) ((#SUBSET:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) P:point)) l:fun(point,bool)))))))))
      #|RaySameSide =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) l:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) A:point)) l:fun(point,bool))))))))))))
      #|IntervalRayEZ =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) A:point) #EMPTY:fun(point,bool))))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) A:point) #EMPTY:fun(point,bool))))))))))))
      #|NoncollinearityExtendsToLine =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\X:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) O:point) B:point) X:point)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) X:point) O:point)))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) X:point))))))))))))
      #|SameSideReflexive =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool)))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) A:point)) l:fun(point,bool)))))))
      #|SameSideSymmetric =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) l:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) A:point)) l:fun(point,bool))))))))))
      #|SameSideTransitive =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) l:fun(point,bool))) ((#==>:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point)) l:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)) l:fun(point,bool))))))))))))))
      #|ConverseCrossbar =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\G:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))))) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)))))))))))
      #|InteriorUse =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\b:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) b:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) b:fun(point,bool)))))))) ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) b:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) B:point)) a:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) A:point)) b:fun(point,bool)))))))))))))))))))
      #|InteriorEZHelp =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) P:point) A:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) P:point) O:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) P:point) B:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) P:point))))))))))))))
      #|InteriorAngleSymmetry =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) O:point) A:point)))))))))))
      #|InteriorWellDefined =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\X:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) B:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool)))))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) X:point)))))))))))))
      #|WholeRayInterior =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\X:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) X:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool)))))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)))))))))))))
      #|AngleOrdering =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(point,bool),bool) (\Q:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) A:point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) a:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) a:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) Q:point) a:fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) Q:point)) a:fun(point,bool))) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) P:point) O:point) Q:point))) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) Q:point) O:point) A:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) Q:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) P:point) O:point) A:point))))))))))))))))))
      #|InteriorsDisjointSupplement =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\A':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) A':point))))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) O:point) A':point)) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) #EMPTY:fun(point,bool)))))))))))
      #|InteriorReflectionInterior =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\A':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) A':point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) O:point) A':point)))))))))))))
      #|Crossbar_THM =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) (#?:fun(fun(point,bool),bool) (\G:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) D:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool))))))))))))))))
      #|AlternateConverseCrossbar =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\G:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) G:point) B:point)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))))))))))))
      #|InteriorOpposite =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\p:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) p:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) p:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) p:fun(point,bool))))) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) p:fun(point,bool)))))))))))))))
      #|IntervalTransitivity =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(point,bool),bool) (\Q:point. (#forall:fun(fun(point,bool),bool) (\R:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) m:fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) m:fun(point,bool)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool))))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) Q:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) m:fun(point,bool)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool))))) ((#IN:fun(point,fun(fun(point,bool),bool)) R:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) m:fun(point,bool)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool))))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) Q:point)))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) Q:point) R:point))))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) R:point))))))))))))))))
      #|RayWellDefinedHalfway =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(point,bool),bool) (\Q:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) Q:point) O:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) Q:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool)))))) ((#SUBSET:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) P:point)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) Q:point)))))))))
      #|RayWellDefined =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(point,bool),bool) (\Q:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) Q:point) O:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) Q:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool)))))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) P:point)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) Q:point)))))))))
      #|OppositeRaysIntersect1pointHelp =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\X:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) B:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool)))))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) X:point) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) A:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) X:point) A:point)))))))))))))
      #|OppositeRaysIntersect1point =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) B:point))) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool))))))))))
      #|IntervalRay =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#ray:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#ray:fun(point,fun(point,fun(point,bool))) A:point) C:point)))))))))
      #|Reverse4Order =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) C:point) B:point) A:point))))))))))
      #|TransitivityBetweennessHelp =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point))))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) D:point))))))))))))
      #|TransitivityBetweenness =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point))))) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point))))))))))
      #|IntervalsAreConvex =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#SUBSET:fun(fun(point,bool),fun(fun(point,bool),bool)) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point))))))))))
      #|TransitivityBetweennessVariant =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\X:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point))))) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) X:point) B:point) C:point))))))))))
      #|Interval2sides2aLineHelp =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\X:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#\/:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point)))))))))))))
      #|Interval2sides2aLine =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\X:point. ((#==>:fun(bool,fun(bool,bool)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#\/:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) X:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))))))))))))))
      #|TwosidesTriangle2aLine =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) l:fun(point,bool)))) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point)) l:fun(point,bool))))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)) l:fun(point,bool)))))))))))))
      #|LineUnionOf2Rays =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) l:fun(point,bool)) ((#UNION:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) B:point)))))))))))))
      #|AtMost2Sides =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))))) ((#\/:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) l:fun(point,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)) l:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point)) l:fun(point,bool))))))))))))))
      #|FourPointsOrder =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\X:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) l:fun(point,bool))))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) X:point) A:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) X:point) B:point))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) X:point) C:point))))) ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) X:point) A:point) B:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) X:point) B:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) X:point) C:point)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) X:point)))))))))))))))))
      #|HilbertAxiomRedundantByMoore =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) l:fun(point,bool))))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) D:point))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) C:point) D:point)))))))) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) D:point) B:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) D:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) C:point) B:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) D:point) C:point) B:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) C:point) D:point) B:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) C:point) B:point) D:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) C:point) A:point) B:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) D:point) A:point) B:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) A:point) D:point) B:point)) ((((#ordered:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) A:point) B:point) D:point))))))))))))))))))))))))
      #|InteriorTransitivity =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\M:point. (#forall:fun(fun(point,bool),bool) (\G:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) M:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) G:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) M:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)))))))))))))
      #|HalfPlaneConvexNonempty =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\H:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) H:fun(point,bool)) (#GSPEC:fun(fun(point,bool),fun(point,bool)) (\GEN%PVAR%7:point. (#?:fun(fun(point,bool),bool) (\X:point. (((#SETSPEC:fun(point,fun(bool,fun(point,bool))) GEN%PVAR%7:point) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) X:point) l:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) X:point) A:point)) l:fun(point,bool)))) X:point))))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) H:fun(point,bool)) #EMPTY:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(point,bool),fun(fun(point,bool),bool)) H:fun(point,bool)) (#complement:fun(fun(point,bool),fun(point,bool)) l:fun(point,bool)))) (#Convex:fun(fun(point,bool),bool) H:fun(point,bool))))))))))))
      #|PlaneSeparation =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) (#?:fun(fun(fun(point,bool),bool),bool) (\H1:fun(point,bool). (#?:fun(fun(fun(point,bool),bool),bool) (\H2:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) H1:fun(point,bool)) H2:fun(point,bool))) #EMPTY:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) H1:fun(point,bool)) #EMPTY:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) H2:fun(point,bool)) #EMPTY:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#Convex:fun(fun(point,bool),bool) H1:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Convex:fun(fun(point,bool),bool) H2:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) (#complement:fun(fun(point,bool),fun(point,bool)) l:fun(point,bool))) ((#UNION:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) H1:fun(point,bool)) H2:fun(point,bool)))) (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(point,bool),bool) (\Q:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) H1:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) Q:point) H2:fun(point,bool)))) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) Q:point)) l:fun(point,bool)))))))))))))))))))))
      #|TetralateralSymmetry =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) D:point) A:point)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) D:point) C:point)))))))))))
      #|EasyEmptyIntersectionsTetralateralHelp =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point)))) #EMPTY:fun(point,bool)))))))))))
      #|EasyEmptyIntersectionsTetralateral =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point)))) #EMPTY:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point)))) #EMPTY:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) D:point) A:point)))) #EMPTY:fun(point,bool))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) D:point) A:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) #EMPTY:fun(point,bool))))))))))))))
      #|SegmentSameSideOppositeLine =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\c:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) a:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) c:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) c:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) c:fun(point,bool))))) ((#\/:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) c:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point)) a:fun(point,bool))))))))))))))))))
      #|ConvexImpliesQuad =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)))) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)))))))))))
      #|DiagonalsIntersectImpliesConvexQuad =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\G:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) B:point) C:point) D:point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point))))) ((((#ConvexQuadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)))))))))))))
      #|DoubleNotSimImpliesDiagonalsIntersect =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) m:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) m:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point)) l:fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)) m:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#?:fun(fun(point,bool),bool) (\G:point. ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point))))))) ((((#ConvexQuadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)))))))))))))))))))
      #|ConvexQuadImpliesDiagonalsIntersect =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) m:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) m:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((((#ConvexQuadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point)) l:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)) m:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) (#?:fun(fun(point,bool),bool) (\G:point. ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) ((#INTER:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point))))))) (#~:fun(bool,bool) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) D:point) C:point))))))))))))))))))))
      #|FourChoicesTetralateralHelp =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point)))) ((#\/:fun(bool,fun(bool,bool)) ((((#ConvexQuadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point))))))))))))
      #|InteriorTriangleSymmetry =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point)))))))))))
      #|FourChoicesTetralateral =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((((#Tetralateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) a:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point)) a:fun(point,bool))) ((#\/:fun(bool,fun(bool,bool)) ((((#ConvexQuadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#\/:fun(bool,fun(bool,bool)) ((((#ConvexQuadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) D:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point))))))))))))))))))
      #|QuadrilateralSymmetry =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#/\:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) D:point) A:point)) ((#/\:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) D:point) A:point) B:point)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point) C:point))))))))))))
      #|FiveChoicesQuadrilateral =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) m:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) m:fun(point,bool)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((((#ConvexQuadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) D:point))) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) D:point) A:point))) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point))))))) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point)) l:fun(point,bool)))) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)) m:fun(point,bool)))))))))))))))))))
      #|IntervalSymmetry =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) A:point)))))))
      #|SegmentSymmetry =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) A:point))))))
      #|C1OppositeRay =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) P:point)))) (#?:fun(fun(point,bool),bool) (\Q:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) O:point) Q:point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) P:point) Q:point)) s:fun(point,bool))))))))))))
      #|OrderedCongruentSegments =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\G:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) D:point) G:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) D:point) G:point))) ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) (#?:fun(fun(point,bool),bool) (\E:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) E:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) D:point) G:point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) D:point) E:point))))))))))))))))))
      #|SegmentSubtraction =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) B':point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A':point) C':point))))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) B':point))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) C':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) C':point)))))))))))))))))
      #|SegmentOrderingUse =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point))) (#?:fun(fun(point,bool),bool) (\G:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) G:point)))))))))))))
      #|SegmentTrichotomy1 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\t:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) (#~:fun(bool,bool) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))))))))
      #|SegmentTrichotomy2 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\t:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\u:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) u:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) u:fun(point,bool))))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) u:fun(point,bool)))))))))
      #|SegmentOrderTransitivity =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\t:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\u:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) u:fun(point,bool)))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) u:fun(point,bool)))))))))
      #|SegmentTrichotomy =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\t:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) (#Segment:fun(fun(point,bool),bool) t:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) s:fun(point,bool))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) s:fun(point,bool))))) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) s:fun(point,bool))))))))))))
      #|C4Uniqueness =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) A:point)))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) l:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) P:point) B:point)) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) P:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) B:point)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) P:point)))))))))))))))
      #|AngleSymmetry =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) O:point) A:point))))))))
      #|TriangleCongSymmetry =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A:point) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A':point) ((#,:fun(point,fun(point,prod(point,point))) B':point) C':point)))) ((#/\:fun(bool,fun(bool,bool)) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A:point) ((#,:fun(point,fun(point,prod(point,point))) C:point) B:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A':point) ((#,:fun(point,fun(point,prod(point,point))) C':point) B':point)))) ((#/\:fun(bool,fun(bool,bool)) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) B:point) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) B':point) ((#,:fun(point,fun(point,prod(point,point))) A':point) C':point)))) ((#/\:fun(bool,fun(bool,bool)) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) B:point) ((#,:fun(point,fun(point,prod(point,point))) C:point) A:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) B':point) ((#,:fun(point,fun(point,prod(point,point))) C':point) A':point)))) ((#/\:fun(bool,fun(bool,bool)) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) C:point) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) C':point) ((#,:fun(point,fun(point,prod(point,point))) A':point) B':point)))) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) C:point) ((#,:fun(point,fun(point,prod(point,point))) B:point) A:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) C':point) ((#,:fun(point,fun(point,prod(point,point))) B':point) A':point))))))))))))))))))))
      #|SAS =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A':point) B':point) C':point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) A':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) C':point)))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) B':point) C':point))) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A:point) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A':point) ((#,:fun(point,fun(point,prod(point,point))) B':point) C':point))))))))))))))))))
      #|ASA =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A':point) B':point) C':point)))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) C':point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) A:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C':point) A':point) B':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B':point) C':point) A':point)))) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A:point) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A':point) ((#,:fun(point,fun(point,prod(point,point))) B':point) C':point))))))))))))))))))
      #|AngleSubtraction =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\O':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\G:point. (#forall:fun(fun(point,bool),bool) (\G':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) G':point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) O':point) B':point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) O':point) B':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) G:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) O':point) G':point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) G:point) O:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) G':point) O':point) B':point))))))))))))))))))))
      #|OrderedCongruentAngles =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\O':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\G:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A':point) O':point) B':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) O':point) B':point))) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))))) (#?:fun(fun(point,bool),bool) (\G':point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G':point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) O':point) B':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) G:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) O':point) G':point))))))))))))))))))))
      #|AngleAddition =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\O':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\G:point. (#forall:fun(fun(point,bool),bool) (\G':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) G':point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) O':point) B':point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) G:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) O':point) G':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) G:point) O:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) G':point) O':point) B':point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) O':point) B':point))))))))))))))))))))
      #|AngleOrderingUse =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) (#?:fun(fun(point,bool),bool) (\G:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) G:point)))))))))))))))
      #|AngleTrichotomy1 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) (#~:fun(bool,bool) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))))))))
      #|AngleTrichotomy2 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\gamma:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) gamma:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) gamma:fun(point,bool))))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) gamma:fun(point,bool)))))))))
      #|AngleOrderTransitivity =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\gamma:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) gamma:fun(point,bool)))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) gamma:fun(point,bool)))))))))
      #|AngleTrichotomy =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#Angle:fun(fun(point,bool),bool) beta:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) alpha:fun(point,bool))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) alpha:fun(point,bool))))) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) alpha:fun(point,bool))))))))))))
      #|SupplementExists =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#?:fun(fun(fun(point,bool),bool),bool) (\alpha':fun(point,bool). ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) alpha':fun(point,bool)))))))
      #|SupplementImpliesAngle =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#Angle:fun(fun(point,bool),bool) beta:fun(point,bool))))))))
      #|RightImpliesAngle =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Right:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool)))))
      #|SupplementSymmetry =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) alpha:fun(point,bool)))))))
      #|SupplementsCongAnglesCong =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha':fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta':fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) alpha':fun(point,bool))) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) beta':fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha':fun(point,bool)) beta':fun(point,bool))))))))))))
      #|SupplementUnique =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta':fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta':fun(point,bool)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) beta':fun(point,bool)))))))))
      #|CongRightImpliesRight =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#Right:fun(fun(point,bool),bool) beta:fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) (#Right:fun(fun(point,bool),bool) alpha:fun(point,bool))))))))
      #|RightAnglesCongruentHelp =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun('?5,bool),bool) (\a:'?5. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) A':point))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Right:fun(fun(point,bool),bool) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) (#Right:fun(fun(point,bool),bool) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) P:point)))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))))))))))))))))
      #|RightAnglesCongruent =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Right:fun(fun(point,bool),bool) alpha:fun(point,bool))) (#Right:fun(fun(point,bool),bool) beta:fun(point,bool)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool)))))))
      #|OppositeRightAnglesLinear =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\H:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\h:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) H:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) H:point) O:point) B:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Right:fun(fun(point,bool),bool) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) H:point))) (#Right:fun(fun(point,bool),bool) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) H:point) O:point) B:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) h:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) h:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) H:point) h:fun(point,bool))) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)) h:fun(point,bool))))))) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point))))))))))))))))
      #|RightImpliesSupplRight =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\A':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) A':point)))) (#Right:fun(fun(point,bool),bool) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))))) (#Right:fun(fun(point,bool),bool) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) O:point) A':point)))))))))))
      #|IsoscelesCongBaseAngles =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) A:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) C:point) B:point)))))))))
      #|C4withC1 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\Y:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(point,bool),bool) (\Q:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) A:point))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) P:point) Q:point))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) Y:point) l:fun(point,bool)))))) (#?:fun(fun(point,bool),bool) (\N:point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) N:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) N:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) N:point) Y:point)) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) N:point)) ((#seg:fun(point,fun(point,fun(point,bool))) P:point) Q:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) N:point)) alpha:fun(point,bool))))))))))))))))))))))))
      #|C4OppositeSide =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\Z:point. (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(point,bool),bool) (\Q:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) A:point))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) P:point) Q:point))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) Z:point) l:fun(point,bool)))))) (#?:fun(fun(point,bool),bool) (\N:point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) N:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) N:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) Z:point) N:point)) l:fun(point,bool)))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) N:point)) ((#seg:fun(point,fun(point,fun(point,bool))) P:point) Q:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) N:point)) alpha:fun(point,bool))))))))))))))))))))))))
      #|SSS =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A':point) B':point) C':point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) B':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) C':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) C':point))))) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A:point) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A':point) ((#,:fun(point,fun(point,prod(point,point))) B':point) C':point)))))))))))))))))
      #|AngleBisector =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) B:point) A:point) C:point))) (#?:fun(fun(point,bool),bool) (\M:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) M:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) A:point) C:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) A:point) M:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) M:point) A:point) C:point))))))))))))
      #|EuclidPropositionI_6 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) A:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)))))))))
      #|IsoscelesExists =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) (#?:fun(fun(point,bool),bool) (\D:point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) D:point) B:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) D:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) D:point) B:point))))))))))
      #|MidpointExists =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) (#?:fun(fun(point,bool),bool) (\M:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) M:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) M:point)) ((#seg:fun(point,fun(point,fun(point,bool))) M:point) B:point))))))))))
      #|EuclidPropositionI_7short =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) a:fun(point,bool)))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) C:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) D:point) a:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point)) a:fun(point,bool)))))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) D:point))) (#~:fun(bool,bool) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) D:point))))))))))))))))
      #|EuclidPropositionI_7Help =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) a:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) C:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) D:point) a:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point)) a:fun(point,bool)))))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) D:point))) ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point))) ((((#ConvexQuadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point))) (#~:fun(bool,bool) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) D:point))))))))))))))))))
      #|EuclidPropositionI_7 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) a:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) C:point) D:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) D:point) a:fun(point,bool))) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point)) a:fun(point,bool)))))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) D:point))) (#~:fun(bool,bool) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) D:point)))))))))))))))))
      #|EuclidPropositionI_11 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) (#?:fun(fun(point,bool),bool) (\F:point. (#Right:fun(fun(point,bool),bool) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) F:point)))))))))
      #|DropPerpendicularToLine =  |- (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) l:fun(point,bool)))) (#?:fun(fun(point,bool),bool) (\E:point. (#?:fun(fun(point,bool),bool) (\Q:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) E:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) Q:point) l:fun(point,bool))) (#Right:fun(fun(point,bool),bool) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) P:point) Q:point) E:point)))))))))))))
      #|EuclidPropositionI_14 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point)))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) D:point) l:fun(point,bool))) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point)) l:fun(point,bool)))))) ((#==>:fun(bool,fun(bool,bool)) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) B:point) A:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) D:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point))))))))))))))))
      #|VerticalAnglesCong =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) A':point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) B':point))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) O:point) A':point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B':point) O:point) A:point))))))))))))))
      #|EuclidPropositionI_16 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point))))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) A:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) C:point) A:point)))))))))))
      #|ExteriorAngle =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point))))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) C:point) D:point)))))))))))
      #|EuclidPropositionI_17 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\gamma:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point))) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point))))) ((#==>:fun(bool,fun(bool,bool)) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) gamma:fun(point,bool))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) gamma:fun(point,bool))))))))))))))))
      #|EuclidPropositionI_18 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point)))))))))
      #|EuclidPropositionI_19 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point)))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)))))))))
      #|EuclidPropositionI_20 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) D:point)))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) D:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) D:point))))))))))))
      #|EuclidPropositionI_21 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) (((#int_triangle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) D:point) A:point)))))))))))
      #|AngleTrichotomy3 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\gamma:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) gamma:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) gamma:fun(point,bool)) alpha:fun(point,bool))))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) gamma:fun(point,bool)) beta:fun(point,bool)))))))))
      #|InteriorCircleConvexHelp =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) C:point))) ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) C:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) C:point)))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) C:point)))))))))))))
      #|InteriorCircleConvex =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\R:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) R:point))) ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) ((#int_circle:fun(point,fun(point,fun(point,bool))) O:point) R:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) ((#int_circle:fun(point,fun(point,fun(point,bool))) O:point) R:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) ((#int_circle:fun(point,fun(point,fun(point,bool))) O:point) R:point)))))))))))))))
      #|SegmentTrichotomy3 =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\t:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\u:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) u:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) u:fun(point,bool)) s:fun(point,bool))))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) u:fun(point,bool)) t:fun(point,bool)))))))))
      #|EuclidPropositionI_24Help =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\O':point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\M:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) C:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) D:point) O':point) M:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O':point) D:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) A:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O':point) M:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) C:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) O':point) M:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) C:point))) ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) C:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) C:point)))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) D:point) M:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point))))))))))))))))))
      #|EuclidPropositionI_24 =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\O':point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\M:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) C:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) D:point) O':point) M:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O':point) D:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) A:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O':point) M:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) C:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) O':point) M:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) C:point))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) D:point) M:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)))))))))))))))))
      #|EuclidPropositionI_25 =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\O':point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\M:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) C:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) D:point) O':point) M:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O':point) D:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) A:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O':point) M:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) C:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) D:point) M:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point))) ((#<_ang:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) O':point) M:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) C:point)))))))))))))))))
      #|AAS =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A':point) B':point) C':point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) B':point) C':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B':point) C':point) A':point)))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) B':point))) ((#cong:fun(prod(point,prod(point,point)),fun(prod(point,prod(point,point)),bool)) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A:point) ((#,:fun(point,fun(point,prod(point,point))) B:point) C:point))) ((#,:fun(point,fun(prod(point,point),prod(point,prod(point,point)))) A':point) ((#,:fun(point,fun(point,prod(point,point))) B':point) C':point))))))))))))))))))
      #|ParallelSymmetry =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\k:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) l:fun(point,bool)) k:fun(point,bool))) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) k:fun(point,bool)) l:fun(point,bool)))))))
      #|AlternateInteriorAngles =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\E:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\t:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) E:point) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) m:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) m:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) t:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) t:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) t:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) E:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) E:point) t:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) t:fun(point,bool))))))) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) E:point)) t:fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) E:point) A:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) B:point) A:point))) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) l:fun(point,bool)) m:fun(point,bool))))))))))))))))))))))
      #|EuclidPropositionI_28 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(point,bool),bool) (\E:point. (#forall:fun(fun(point,bool),bool) (\F:point. (#forall:fun(fun(point,bool),bool) (\G:point. (#forall:fun(fun(point,bool),bool) (\H:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\t:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) l:fun(point,bool)))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) m:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) H:point) m:fun(point,bool)))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) t:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) t:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) H:point) t:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) G:point) m:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) H:point) l:fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) B:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) H:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) D:point))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) G:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) E:point) H:point)))) ((#IN:fun(point,fun(fun(point,bool),bool)) H:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) F:point) G:point))))) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) D:point) A:point)) t:fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) E:point) G:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) G:point) H:point) D:point))) ((#suppl:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) G:point) H:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) G:point) H:point) D:point)))) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) l:fun(point,bool)) m:fun(point,bool))))))))))))))))))))))))))))))))
      #|OppositeSidesCongImpliesParallelogram =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) C:point) D:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) D:point) A:point)))) ((((#Parallelogram:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)))))))))))
      #|OppositeAnglesCongImpliesParallelogramHelp =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\a:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\c:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) D:point) A:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) D:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) a:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) a:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) a:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) c:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) c:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) D:point) c:fun(point,bool))))) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) a:fun(point,bool)) c:fun(point,bool))))))))))))))))))
      #|OppositeAnglesCongImpliesParallelogram =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\D:point. ((#==>:fun(bool,fun(bool,bool)) ((((#Quadrilateral:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) D:point) A:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) D:point) A:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) D:point)))) ((((#Parallelogram:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point) D:point)))))))))))
      #|P =  |- (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) l:fun(point,bool)))) (#?!:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) m:fun(point,bool))) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) m:fun(point,bool)) l:fun(point,bool)))))))))))
      #|AMa =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#mu:fun(fun(point,bool),real) alpha:fun(point,bool)))) ((#real_lt:fun(real,fun(real,bool)) (#mu:fun(fun(point,bool),real) alpha:fun(point,bool))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))
      #|AMb =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Right:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#=:fun(real,fun(real,bool)) (#mu:fun(fun(point,bool),real) alpha:fun(point,bool))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))
      #|AMc =  |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) beta:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))))) ((#=:fun(real,fun(real,bool)) (#mu:fun(fun(point,bool),real) alpha:fun(point,bool))) (#mu:fun(fun(point,bool),real) beta:fun(point,bool))))))))
      #|AMd =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#=:fun(real,fun(real,bool)) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#real_add:fun(real,fun(real,real)) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) P:point))) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) P:point) O:point) B:point)))))))))))))
      #|ConverseAlternateInteriorAngles =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\E:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) E:point) l:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) m:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) m:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) t:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) t:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) t:fun(point,bool))))) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) E:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) E:point) t:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) t:fun(point,bool))))))) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) C:point) E:point)) t:fun(point,bool)))) ((#==>:fun(bool,fun(bool,bool)) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) l:fun(point,bool)) m:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) E:point) A:point) B:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) B:point) A:point))))))))))))))))))))
      #|HilbertTriangleSum =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) (#?:fun(fun(point,bool),bool) (\E:point. (#?:fun(fun(point,bool),bool) (\F:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) E:point) F:point)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) C:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) F:point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) E:point) B:point) A:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) A:point) B:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) B:point) F:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point))))))))))))))))
      #|EuclidPropositionI_13 =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\A':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) A':point))))) ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) O:point) A':point)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))
      #|TriangleSum =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point))) ((#real_add:fun(real,fun(real,real)) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point))) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) C:point) A:point) B:point))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))
      #|CircleConvex2_THM =  |- (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) O:point) B:point))) ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) B:point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) B:point)))) ((#<__:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) C:point)))))))))))))
      #|types = point/0 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = mu int_circle Parallelogram parallel Convex complement Right suppl cong Ray <_ang Angle angle <__ Segment seg ConvexQuadrilateral Quadrilateral Tetralateral int_triangle int_angle ordered ray same_side Collinear Open NOTIN === Line Between binom superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 290
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?6
      #|counter_genvar = _196996:bool
      #|axioms =  |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\P:point. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) (((#int_angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#=:fun(real,fun(real,bool)) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point))) ((#real_add:fun(real,fun(real,real)) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) P:point))) (#mu:fun(fun(point,bool),real) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) P:point) O:point) B:point)))))))))))))
      #| |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(fun(point,bool),bool),bool) (\beta:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) beta:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))))) ((#=:fun(real,fun(real,bool)) (#mu:fun(fun(point,bool),real) alpha:fun(point,bool))) (#mu:fun(fun(point,bool),real) beta:fun(point,bool))))))))
      #| |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Right:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#=:fun(real,fun(real,bool)) (#mu:fun(fun(point,bool),real) alpha:fun(point,bool))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))
      #| |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#mu:fun(fun(point,bool),real) alpha:fun(point,bool)))) ((#real_lt:fun(real,fun(real,bool)) (#mu:fun(fun(point,bool),real) alpha:fun(point,bool))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))
      #| |- (#forall:fun(fun(point,bool),bool) (\P:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) P:point) l:fun(point,bool)))) (#?!:fun(fun(fun(point,bool),bool),bool) (\m:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) m:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) m:fun(point,bool))) ((#parallel:fun(fun(point,bool),fun(fun(point,bool),bool)) m:fun(point,bool)) l:fun(point,bool)))))))))))
      #| |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A':point) B':point) C':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) A:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) A':point))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) C':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) B:point) C:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A':point) B':point) C':point))))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B:point) C:point) A:point)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) B':point) C':point) A':point)))))))))))))))
      #| |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) beta:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) gamma:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) gamma:fun(point,bool))))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) gamma:fun(point,bool)))
      #| |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) beta:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) beta:fun(point,bool))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) beta:fun(point,bool)) alpha:fun(point,bool)))
      #| |- ((#==>:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) alpha:fun(point,bool)) alpha:fun(point,bool)))
      #| |- (#forall:fun(fun(fun(point,bool),bool),bool) (\alpha:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\Y:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Angle:fun(fun(point,bool),bool) alpha:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) A:point))) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) O:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) Y:point) l:fun(point,bool)))))))) (#?!:fun(fun(fun(point,bool),bool),bool) (\r:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Ray:fun(fun(point,bool),bool) r:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\B:point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun(point,bool),fun(fun(point,bool),bool)) r:fun(point,bool)) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#same_side:fun(prod(point,point),fun(fun(point,bool),bool)) ((#,:fun(point,fun(point,prod(point,point))) B:point) Y:point)) l:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) (((#angle:fun(point,fun(point,fun(point,fun(point,bool)))) A:point) O:point) B:point)) alpha:fun(point,bool))))))))))))))))))))))
      #| |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. (#forall:fun(fun(point,bool),bool) (\A':point. (#forall:fun(fun(point,bool),bool) (\B':point. (#forall:fun(fun(point,bool),bool) (\C':point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A:point) C:point)))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B':point) (#Open:fun(prod(point,point),fun(point,bool)) ((#,:fun(point,fun(point,prod(point,point))) A':point) C':point)))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) B:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) B':point))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) B:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) B':point) C':point)))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) A:point) C:point)) ((#seg:fun(point,fun(point,fun(point,bool))) A':point) C':point)))))))))))))))
      #| |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) t:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) u:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) u:fun(point,bool))))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) u:fun(point,bool)))
      #| |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) t:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) t:fun(point,bool))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) t:fun(point,bool)) s:fun(point,bool)))
      #| |- ((#==>:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) s:fun(point,bool)) s:fun(point,bool)))
      #| |- (#forall:fun(fun(fun(point,bool),bool),bool) (\s:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\O:point. (#forall:fun(fun(point,bool),bool) (\Z:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Segment:fun(fun(point,bool),bool) s:fun(point,bool))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) O:point) Z:point)))) (#?!:fun(fun(point,bool),bool) (\P:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) P:point) ((#DIFF:fun(fun(point,bool),fun(fun(point,bool),fun(point,bool))) ((#ray:fun(point,fun(point,fun(point,bool))) O:point) Z:point)) ((#INSERT:fun(point,fun(fun(point,bool),fun(point,bool))) O:point) #EMPTY:fun(point,bool))))) ((#===:fun(fun(point,bool),fun(fun(point,bool),bool)) ((#seg:fun(point,fun(point,fun(point,bool))) O:point) P:point)) s:fun(point,bool))))))))))))
      #| |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#NOTIN:fun(point,fun(fun(point,bool),bool)) C:point) l:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\X:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) X:point) l:fun(point,bool))) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) X:point) C:point)))))))))) ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(point,bool),bool) (\Y:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) Y:point) l:fun(point,bool))) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) Y:point) B:point))))) (#?:fun(fun(point,bool),bool) (\Y:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) Y:point) l:fun(point,bool))) (((#Between:fun(point,fun(point,fun(point,bool))) B:point) Y:point) C:point))))))))))))))
      #| |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) ((#\/:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) B:point) C:point) A:point)) (((#Between:fun(point,fun(point,fun(point,bool))) C:point) A:point) B:point)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) (((#Between:fun(point,fun(point,fun(point,bool))) B:point) C:point) A:point)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) (((#Between:fun(point,fun(point,fun(point,bool))) C:point) A:point) B:point)))) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) B:point) C:point) A:point)) (((#Between:fun(point,fun(point,fun(point,bool))) C:point) A:point) B:point)))))))))))))
      #| |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) (#?:fun(fun(point,bool),bool) (\C:point. (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))))))))
      #| |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. (#forall:fun(fun(point,bool),bool) (\C:point. ((#==>:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (((#Between:fun(point,fun(point,fun(point,bool))) C:point) B:point) A:point)) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point))))))))))))
      #| |- (#?:fun(fun(point,bool),bool) (\A:point. (#?:fun(fun(point,bool),bool) (\B:point. (#?:fun(fun(point,bool),bool) (\C:point. ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) C:point))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) B:point) C:point))) (#~:fun(bool,bool) (((#Collinear:fun(point,fun(point,fun(point,bool))) A:point) B:point) C:point)))))))))))
      #| |- (#forall:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#==>:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) (#?:fun(fun(point,bool),bool) (\A:point. (#?:fun(fun(point,bool),bool) (\B:point. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool))) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point)))))))))))
      #| |- (#forall:fun(fun(point,bool),bool) (\A:point. (#forall:fun(fun(point,bool),bool) (\B:point. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(point,fun(point,bool)) A:point) B:point))) (#?!:fun(fun(fun(point,bool),bool),bool) (\l:fun(point,bool). ((#/\:fun(bool,fun(bool,bool)) (#Line:fun(fun(point,bool),bool) l:fun(point,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(point,fun(fun(point,bool),bool)) A:point) l:fun(point,bool))) ((#IN:fun(point,fun(fun(point,bool),bool)) B:point) l:fun(point,bool)))))))))))
      #| |- (#?:fun(fun(fun(ind,ind),bool),bool) (\f:fun(ind,ind). ((#/\:fun(bool,fun(bool,bool)) (#ONE_ONE:fun(fun(ind,ind),bool) f:fun(ind,ind))) (#~:fun(bool,bool) (#ONTO:fun(fun(ind,ind),bool) f:fun(ind,ind))))))
      #| |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) (P:fun('A,bool) x:'A)) (P:fun('A,bool) (#@:fun(fun('A,bool),'A) P:fun('A,bool))))))))
      #| |- (#forall:fun(fun(fun('A,'B),bool),bool) (\t:fun('A,'B). ((#=:fun(fun('A,'B),fun(fun('A,'B),bool)) (\x:'A. (t:fun('A,'B) x:'A))) t:fun('A,'B))))
      #|
    ),
  )
}
