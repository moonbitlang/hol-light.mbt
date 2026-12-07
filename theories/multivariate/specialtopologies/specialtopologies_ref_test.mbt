// Load-fidelity test for Multivariate/specialtopologies.ml: replays tools/ocaml_ref/Multivariate_specialtopologies_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Multivariate/specialtopologies matches Multivariate/specialtopologies.ml" {
  @testkit.force_prove("Multivariate/specialtopologies")
  @specialtopologies.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("indiscrete_topology", () => {
    sthm(@specialtopologies.thm("indiscrete_topology"))
  })
  log.attempt("OPEN_IN_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("OPEN_IN_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("TOPSPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("TOPSPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("CLOSED_IN_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("CLOSED_IN_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("SUBTOPOLOGY_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("SUBTOPOLOGY_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("COMPACT_SPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("COMPACT_SPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("COMPACT_IN_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("COMPACT_IN_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("LOCALLY_COMPACT_SPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("LOCALLY_COMPACT_SPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("COMPLETELY_REGULAR_SPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("COMPLETELY_REGULAR_SPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("REGULAR_SPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("REGULAR_SPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("T1_SPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("T1_SPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("T0_SPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("T0_SPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("HAUSDORFF_SPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("HAUSDORFF_SPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("NORMAL_SPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("NORMAL_SPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("DERIVED_SET_OF_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("DERIVED_SET_OF_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("DERIVED_SET_OF_TOPSPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("DERIVED_SET_OF_TOPSPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("PERFECT_SET_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("PERFECT_SET_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("CONTINUOUS_MAP_INTO_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("CONTINUOUS_MAP_INTO_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("CONTINUOUS_MAP_FROM_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("CONTINUOUS_MAP_FROM_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("PATH_CONNECTED_SPACE_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("PATH_CONNECTED_SPACE_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("PATH_CONNECTED_IN_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("PATH_CONNECTED_IN_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("NEIGHBOURHOOD_BASE_OF_INDISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("NEIGHBOURHOOD_BASE_OF_INDISCRETE_TOPOLOGY"))
  })
  log.attempt("cofinite_topology", () => {
    sthm(@specialtopologies.thm("cofinite_topology"))
  })
  log.attempt("OPEN_IN_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("OPEN_IN_COFINITE_TOPOLOGY"))
  })
  log.attempt("TOPSPACE_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("TOPSPACE_COFINITE_TOPOLOGY"))
  })
  log.attempt("CLOSED_IN_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("CLOSED_IN_COFINITE_TOPOLOGY"))
  })
  log.attempt("T1_SPACE_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("T1_SPACE_COFINITE_TOPOLOGY"))
  })
  log.attempt("T1_SPACE_COFINITE_TOPOLOGY_MINIMAL", () => {
    sthm(@specialtopologies.thm("T1_SPACE_COFINITE_TOPOLOGY_MINIMAL"))
  })
  log.attempt("COFINITE_EQ_DISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("COFINITE_EQ_DISCRETE_TOPOLOGY"))
  })
  log.attempt("CONNECTED_IN_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("CONNECTED_IN_COFINITE_TOPOLOGY"))
  })
  log.attempt("CONNECTED_SPACE_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("CONNECTED_SPACE_COFINITE_TOPOLOGY"))
  })
  log.attempt("COMPACT_IN_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("COMPACT_IN_COFINITE_TOPOLOGY"))
  })
  log.attempt("COMPACT_SPACE_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("COMPACT_SPACE_COFINITE_TOPOLOGY"))
  })
  log.attempt("HAUSDORFF_SPACE_SUBTOPOLOGY_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("HAUSDORFF_SPACE_SUBTOPOLOGY_COFINITE_TOPOLOGY"))
  })
  log.attempt("HAUSDORFF_SPACE_COFINITE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("HAUSDORFF_SPACE_COFINITE_TOPOLOGY"))
  })
  log.attempt("cocountable_topology", () => {
    sthm(@specialtopologies.thm("cocountable_topology"))
  })
  log.attempt("OPEN_IN_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("OPEN_IN_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("TOPSPACE_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("TOPSPACE_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("CLOSED_IN_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("CLOSED_IN_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("T1_SPACE_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("T1_SPACE_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("COCOUNTABLE_EQ_DISCRETE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("COCOUNTABLE_EQ_DISCRETE_TOPOLOGY"))
  })
  log.attempt("CONNECTED_IN_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("CONNECTED_IN_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("CONNECTED_SPACE_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("CONNECTED_SPACE_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("COMPACT_IN_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("COMPACT_IN_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("COMPACT_SPACE_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("COMPACT_SPACE_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("HAUSDORFF_SPACE_SUBTOPOLOGY_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("HAUSDORFF_SPACE_SUBTOPOLOGY_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("HAUSDORFF_SPACE_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("HAUSDORFF_SPACE_COCOUNTABLE_TOPOLOGY"))
  })
  log.attempt("KC_SPACE_COCOUNTABLE_TOPOLOGY", () => {
    sthm(@specialtopologies.thm("KC_SPACE_COCOUNTABLE_TOPOLOGY"))
  })
  // END generated theorem list
  let _ = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).to_array().join(" ")
  })
  log.attempt("constants", () => {
    @kernel.constants().map(c => c.0).to_array().join(" ")
  })
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  // END EXTRA
  @testkit.check_axioms()
  inspect(
    @testkit.normalize_times(log.contents_theory()),
    content=(
      #|indiscrete_topology =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(topology('A),fun(topology('A),bool)) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) (#topology:fun(fun(fun('A,bool),bool),topology('A)) ((#INSERT:fun(fun('A,bool),fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool))) #EMPTY:fun('A,bool)) ((#INSERT:fun(fun('A,bool),fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool))) u:fun('A,bool)) #EMPTY:fun(fun('A,bool),bool)))))))
      #|OPEN_IN_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))))))))
      #|TOPSPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#topspace:fun(topology('A),fun('A,bool)) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) u:fun('A,bool))))
      #|CLOSED_IN_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))))))))
      #|SUBTOPOLOGY_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(topology('A),fun(topology('A),bool)) ((#subtopology:fun(topology('A),fun(fun('A,bool),topology('A))) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) (#indiscrete_topology:fun(fun('A,bool),topology('A)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) u:fun('A,bool)) s:fun('A,bool))))))))
      #|COMPACT_SPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#compact_space:fun(topology('A),bool) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|COMPACT_IN_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#compact_in:fun(topology('A),fun(fun('A,bool),bool)) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool)))))))
      #|LOCALLY_COMPACT_SPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#locally_compact_space:fun(topology('A),bool) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|COMPLETELY_REGULAR_SPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#completely_regular_space:fun(topology('A),bool) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|REGULAR_SPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#regular_space:fun(topology('A),bool) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|T1_SPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#t1_space:fun(topology('A),bool) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) (#?:fun(fun('A,bool),bool) (\a:'A. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) #EMPTY:fun('A,bool))))))))
      #|T0_SPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#t0_space:fun(topology('A),bool) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) (#?:fun(fun('A,bool),bool) (\a:'A. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) #EMPTY:fun('A,bool))))))))
      #|HAUSDORFF_SPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) (#?:fun(fun('A,bool),bool) (\a:'A. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) #EMPTY:fun('A,bool))))))))
      #|NORMAL_SPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#normal_space:fun(topology('A),bool) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|DERIVED_SET_OF_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#derived_set_of:fun(topology('A),fun(fun('A,bool),fun('A,bool))) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) (((#COND:fun(bool,fun(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) (#?:fun(fun('A,bool),bool) (\a:'A. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) u:fun('A,bool)) s:fun('A,bool))) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) #EMPTY:fun('A,bool)))))) (((#COND:fun(bool,fun(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) ((#DISJOINT:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) s:fun('A,bool))) #EMPTY:fun('A,bool)) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) u:fun('A,bool)) s:fun('A,bool)))) u:fun('A,bool)))))))
      #|DERIVED_SET_OF_TOPSPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#derived_set_of:fun(topology('A),fun(fun('A,bool),fun('A,bool))) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) u:fun('A,bool))) (((#COND:fun(bool,fun(fun('A,bool),fun(fun('A,bool),fun('A,bool)))) (#?:fun(fun('A,bool),bool) (\a:'A. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) #EMPTY:fun('A,bool)))))) #EMPTY:fun('A,bool)) u:fun('A,bool)))))
      #|PERFECT_SET_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#derived_set_of:fun(topology('A),fun(fun('A,bool),fun('A,bool))) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) s:fun('A,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) (#~:fun(bool,bool) (#?:fun(fun('A,bool),bool) (\a:'A. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) #EMPTY:fun('A,bool)))))))))))))
      #|CONTINUOUS_MAP_INTO_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun('B,bool),bool),bool) (\u:fun('B,bool). ((#=:fun(bool,fun(bool,bool)) ((#continuous_map:fun(prod(topology('A),topology('B)),fun(fun('A,'B),bool)) ((#,:fun(topology('A),fun(topology('B),prod(topology('A),topology('B)))) top:topology('A)) (#indiscrete_topology:fun(fun('B,bool),topology('B)) u:fun('B,bool)))) f:fun('A,'B))) ((#SUBSET:fun(fun('B,bool),fun(fun('B,bool),bool)) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) u:fun('B,bool)))))))))
      #|CONTINUOUS_MAP_FROM_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(topology('B),bool),bool) (\top:topology('B). (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) (#t1_space:fun(topology('B),bool) top:topology('B))) ((#=:fun(bool,fun(bool,bool)) ((#continuous_map:fun(prod(topology('A),topology('B)),fun(fun('A,'B),bool)) ((#,:fun(topology('A),fun(topology('B),prod(topology('A),topology('B)))) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) top:topology('B))) f:fun('A,'B))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) #EMPTY:fun('A,bool))) (#?:fun(fun('B,bool),bool) (\a:'B. ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('B,fun(fun('B,bool),bool)) a:'B) (#topspace:fun(topology('B),fun('B,bool)) top:topology('B)))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) u:fun('A,bool))) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) a:'B))))))))))))))))
      #|PATH_CONNECTED_SPACE_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#path_connected_space:fun(topology('A),bool) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|PATH_CONNECTED_IN_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#path_connected_in:fun(topology('A),fun(fun('A,bool),bool)) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool)))))))
      #|NEIGHBOURHOOD_BASE_OF_INDISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun(fun('A,bool),bool),bool),bool) (\P:fun(fun('A,bool),bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#neighbourhood_base_of:fun(fun(fun('A,bool),bool),fun(topology('A),bool)) P:fun(fun('A,bool),bool)) (#indiscrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) #EMPTY:fun('A,bool))) (P:fun(fun('A,bool),bool) u:fun('A,bool))))))))
      #|cofinite_topology =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(topology('A),fun(topology('A),bool)) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) (#topology:fun(fun(fun('A,bool),bool),topology('A)) ((#INSERT:fun(fun('A,bool),fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool))) #EMPTY:fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%1:fun('A,bool). (#?:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%1:fun('A,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) u:fun('A,bool)) s:fun('A,bool))))) s:fun('A,bool)))))))))))
      #|OPEN_IN_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) u:fun('A,bool)) s:fun('A,bool))))))))))
      #|TOPSPACE_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#topspace:fun(topology('A),fun('A,bool)) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) u:fun('A,bool))))
      #|CLOSED_IN_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool)))))))))
      #|T1_SPACE_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#t1_space:fun(topology('A),bool) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|T1_SPACE_COFINITE_TOPOLOGY_MINIMAL =  |- (#forall:fun(fun(topology('A),bool),bool) (\top:topology('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#t1_space:fun(topology('A),bool) top:topology('A))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) (#cofinite_topology:fun(fun('A,bool),topology('A)) (#topspace:fun(topology('A),fun('A,bool)) top:topology('A)))) s:fun('A,bool)))) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) top:topology('A)) s:fun('A,bool)))))))
      #|COFINITE_EQ_DISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) u:fun('A,bool))) ((#=:fun(topology('A),fun(topology('A),bool)) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) (#discrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))))))
      #|CONNECTED_IN_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#INFINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool)))) ((#connected_in:fun(topology('A),fun(fun('A,bool),bool)) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool)))))))
      #|CONNECTED_SPACE_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#connected_space:fun(topology('A),bool) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\a:'A. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) #EMPTY:fun('A,bool)))))) (#INFINITE:fun(fun('A,bool),bool) u:fun('A,bool))))))
      #|COMPACT_IN_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#compact_in:fun(topology('A),fun(fun('A,bool),bool)) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool)))))))
      #|COMPACT_SPACE_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#compact_space:fun(topology('A),bool) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|HAUSDORFF_SPACE_SUBTOPOLOGY_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) ((#subtopology:fun(topology('A),fun(fun('A,bool),topology('A))) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool)))) (#FINITE:fun(fun('A,bool),bool) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) u:fun('A,bool)) s:fun('A,bool))))))))
      #|HAUSDORFF_SPACE_COFINITE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) (#cofinite_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) (#FINITE:fun(fun('A,bool),bool) u:fun('A,bool)))))
      #|cocountable_topology =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(topology('A),fun(topology('A),bool)) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) (#topology:fun(fun(fun('A,bool),bool),topology('A)) ((#INSERT:fun(fun('A,bool),fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool))) #EMPTY:fun('A,bool)) (#GSPEC:fun(fun(fun('A,bool),bool),fun(fun('A,bool),bool)) (\GEN%PVAR%2:fun('A,bool). (#?:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (((#SETSPEC:fun(fun('A,bool),fun(bool,fun(fun('A,bool),bool))) GEN%PVAR%2:fun('A,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) (#COUNTABLE:fun(fun('A,bool),bool) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) u:fun('A,bool)) s:fun('A,bool))))) s:fun('A,bool)))))))))))
      #|OPEN_IN_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#open_in:fun(topology('A),fun(fun('A,bool),bool)) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) #EMPTY:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) (#COUNTABLE:fun(fun('A,bool),bool) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) u:fun('A,bool)) s:fun('A,bool))))))))))
      #|TOPSPACE_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#topspace:fun(topology('A),fun('A,bool)) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) u:fun('A,bool))))
      #|CLOSED_IN_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#closed_in:fun(topology('A),fun(fun('A,bool),bool)) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) (#COUNTABLE:fun(fun('A,bool),bool) s:fun('A,bool)))))))))
      #|T1_SPACE_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#t1_space:fun(topology('A),bool) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|COCOUNTABLE_EQ_DISCRETE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#COUNTABLE:fun(fun('A,bool),bool) u:fun('A,bool))) ((#=:fun(topology('A),fun(topology('A),bool)) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) (#discrete_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))))))
      #|CONNECTED_IN_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#COUNTABLE:fun(fun('A,bool),bool) s:fun('A,bool)))) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool)))) ((#connected_in:fun(topology('A),fun(fun('A,bool),bool)) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool)))))))
      #|CONNECTED_SPACE_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#connected_space:fun(topology('A),bool) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\a:'A. ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) u:fun('A,bool)) ((#INSERT:fun('A,fun(fun('A,bool),fun('A,bool))) a:'A) #EMPTY:fun('A,bool)))))) (#~:fun(bool,bool) (#COUNTABLE:fun(fun('A,bool),bool) u:fun('A,bool)))))))
      #|COMPACT_IN_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) ((#compact_in:fun(topology('A),fun(fun('A,bool),bool)) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) u:fun('A,bool))) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))))))))
      #|COMPACT_SPACE_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#compact_space:fun(topology('A),bool) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) (#FINITE:fun(fun('A,bool),bool) u:fun('A,bool)))))
      #|HAUSDORFF_SPACE_SUBTOPOLOGY_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) ((#subtopology:fun(topology('A),fun(fun('A,bool),topology('A))) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool))) s:fun('A,bool)))) (#COUNTABLE:fun(fun('A,bool),bool) ((#INTER:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) u:fun('A,bool)) s:fun('A,bool))))))))
      #|HAUSDORFF_SPACE_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#hausdorff_space:fun(topology('A),bool) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))) (#COUNTABLE:fun(fun('A,bool),bool) u:fun('A,bool)))))
      #|KC_SPACE_COCOUNTABLE_TOPOLOGY =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\u:fun('A,bool). (#kc_space:fun(topology('A),bool) (#cocountable_topology:fun(fun('A,bool),topology('A)) u:fun('A,bool)))))
      #|types = metric/1 net/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = cocountable_topology cofinite_topology indiscrete_topology cantor_set cantor_map cantor_term cantor_space dimension_le sigma_locally_finite_in paracompact_space cfunspace funspace nsphere euclidean_space capped_metric fccoverable_in ulc_space fccoverable_space mdiameter cauchy_continuous_map uniformly_continuous_map lipschitz_continuous_map prod_metric completely_metrizable_space contractible_space homotopy_equivalent_space homotopic_with alexandroff_compactification kification k_space quasi_components_of quasi_component_of locally_connected_space locally_connected_at weakly_locally_connected_at locally_path_connected_space locally_path_connected_at weakly_locally_path_connected_at completely_regular_space normal_space path_components_of path_component_of path_connected_in path_connected_space path_in real_summable real_infsum real_sums reallim ---> topcontinuous_at totally_bounded_in mcomplete cauchy_in limit atpointof real_compact real_bounded real_euclidean_metric euclideanreal real_closed real_open locally_compact_space regular_space kolmogorov_quotient t0_space neighbourhood_base_of neighbourhood_base_at monotone_map connected_components_of connected_component_of separated_between connected_in connected_space metrizable_space discrete_metric mbounded msphere mcball mtopology submetric mball mdist mspace dest_metric metric is_metric_space borel_measurable_map borel_in gdelta_in fsigma_in sequentially trivial_limit eventually within netlimit netlimits netfilter dest_net mk_net separable_space first_countable second_countable lindelof_space perfect_map proper_map kc_space hausdorff_space t1_space separated_in compact_space compact_in retract_of_space retraction_map section_map retraction_maps embedding_map homeomorphic_space homeomorphic_maps homeomorphic_map sum_topology product_topology prod_topology quotient_map closed_map open_map continuous_map locally_finite_in frontier_of interior_of closure_of derived_set_of hereditarily subtopology discrete_space discrete_topology closed_in topspace open_in topology istopology ITER suslin suslin_operation relative_to from hull matrify vectorize closed_real_interval open_real_interval is_realinterval frac floor rational ^_c *_c +_c ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 428
      #|
    ),
  )
}
