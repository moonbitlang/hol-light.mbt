// Unity/mk_state_logic.ml in its directory's load order: the test block of
// unity/mk_state_logic/mk_state_logic_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Unity_mk_state_logic_ref.expected).

///|
test "Unity/mk_state_logic matches Unity/mk_state_logic.ml" {
  @testkit.release_output()
  @testkit.force_prove("Unity/mk_state_logic")
  @mk_state_logic.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("FALSE_def", () => sthm(@mk_state_logic.thm("FALSE_def")))
  log.attempt("TRUE_def", () => sthm(@mk_state_logic.thm("TRUE_def")))
  log.attempt("NOT_def1", () => sthm(@mk_state_logic.thm("NOT_def1")))
  log.attempt("NOT_def2", () => sthm(@mk_state_logic.thm("NOT_def2")))
  log.attempt("AND_def", () => sthm(@mk_state_logic.thm("AND_def")))
  log.attempt("OR_def", () => sthm(@mk_state_logic.thm("OR_def")))
  log.attempt("FORALL_def", () => sthm(@mk_state_logic.thm("FORALL_def")))
  log.attempt("EXISTS_def", () => sthm(@mk_state_logic.thm("EXISTS_def")))
  log.attempt("CHOICE_def", () => sthm(@mk_state_logic.thm("CHOICE_def")))
  log.attempt("IMPLIES_def", () => sthm(@mk_state_logic.thm("IMPLIES_def")))
  log.attempt("LESS_def", () => sthm(@mk_state_logic.thm("LESS_def")))
  log.attempt("GREATER_def", () => sthm(@mk_state_logic.thm("GREATER_def")))
  log.attempt("LESS_EQ_def", () => sthm(@mk_state_logic.thm("LESS_EQ_def")))
  log.attempt("GREATER_EQ_def", () => sthm(@mk_state_logic.thm("GREATER_EQ_def")))
  log.attempt("EQ_def", () => sthm(@mk_state_logic.thm("EQ_def")))
  log.attempt("NEQ_def", () => sthm(@mk_state_logic.thm("NEQ_def")))
  log.attempt("GE_def", () => sthm(@mk_state_logic.thm("GE_def")))
  log.attempt("PLUS_def", () => sthm(@mk_state_logic.thm("PLUS_def")))
  log.attempt("SUB_def", () => sthm(@mk_state_logic.thm("SUB_def")))
  log.attempt("MUL_def", () => sthm(@mk_state_logic.thm("MUL_def")))
  log.attempt("SUC_def", () => sthm(@mk_state_logic.thm("SUC_def")))
  log.attempt("PRE_def", () => sthm(@mk_state_logic.thm("PRE_def")))
  log.attempt("MOD_def", () => sthm(@mk_state_logic.thm("MOD_def")))
  log.attempt("DIV_def", () => sthm(@mk_state_logic.thm("DIV_def")))
  log.attempt("EXP_def", () => sthm(@mk_state_logic.thm("EXP_def")))
  log.attempt("IND_def", () => sthm(@mk_state_logic.thm("IND_def")))
  log.attempt("FORALL_LE_def", () => sthm(@mk_state_logic.thm("FORALL_LE_def")))
  log.attempt("EXISTS_LE_def", () => sthm(@mk_state_logic.thm("EXISTS_LE_def")))
  log.attempt("EXISTS_LT_def", () => sthm(@mk_state_logic.thm("EXISTS_LT_def")))
  log.attempt("AND_LE_N_def", () => sthm(@mk_state_logic.thm("AND_LE_N_def")))
  log.attempt("OR_LE_N_def", () => sthm(@mk_state_logic.thm("OR_LE_N_def")))
  log.attempt("AND_LT_N_def", () => sthm(@mk_state_logic.thm("AND_LT_N_def")))
  log.attempt("OR_LT_N_def", () => sthm(@mk_state_logic.thm("OR_LT_N_def")))
  log.attempt("IMPLY_WEAK_lemma1", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_lemma1"))
  })
  log.attempt("IMPLY_WEAK_lemma2", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_lemma2"))
  })
  log.attempt("IMPLY_WEAK_lemma3", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_lemma3"))
  })
  log.attempt("IMPLY_WEAK_lemma4", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_lemma4"))
  })
  log.attempt("IMPLY_WEAK_lemma5", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_lemma5"))
  })
  log.attempt("IMPLY_WEAK_lemma6", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_lemma6"))
  })
  log.attempt("IMPLY_WEAK_lemma7", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_lemma7"))
  })
  log.attempt("CONJ_COMM_DISJ_lemma_a", () => {
    sthm(@mk_state_logic.thm("CONJ_COMM_DISJ_lemma_a"))
  })
  log.attempt("CONJ_COMM_DISJ_lemma_b", () => {
    sthm(@mk_state_logic.thm("CONJ_COMM_DISJ_lemma_b"))
  })
  log.attempt("CONJ_COMM_DISJ_lemma", () => {
    sthm(@mk_state_logic.thm("CONJ_COMM_DISJ_lemma"))
  })
  log.attempt("AND_COMM_OR_lemma", () => {
    sthm(@mk_state_logic.thm("AND_COMM_OR_lemma"))
  })
  log.attempt("CONJ_DISJ_COMM_lemma_a", () => {
    sthm(@mk_state_logic.thm("CONJ_DISJ_COMM_lemma_a"))
  })
  log.attempt("CONJ_DISJ_COMM_lemma_b", () => {
    sthm(@mk_state_logic.thm("CONJ_DISJ_COMM_lemma_b"))
  })
  log.attempt("CONJ_DISJ_COMM_lemma", () => {
    sthm(@mk_state_logic.thm("CONJ_DISJ_COMM_lemma"))
  })
  log.attempt("AND_OR_COMM_lemma", () => {
    sthm(@mk_state_logic.thm("AND_OR_COMM_lemma"))
  })
  log.attempt("DISJ_COMM_CONJ_lemma_a", () => {
    sthm(@mk_state_logic.thm("DISJ_COMM_CONJ_lemma_a"))
  })
  log.attempt("DISJ_COMM_CONJ_lemma_b", () => {
    sthm(@mk_state_logic.thm("DISJ_COMM_CONJ_lemma_b"))
  })
  log.attempt("DISJ_COMM_CONJ_lemma", () => {
    sthm(@mk_state_logic.thm("DISJ_COMM_CONJ_lemma"))
  })
  log.attempt("OR_COMM_AND_lemma", () => {
    sthm(@mk_state_logic.thm("OR_COMM_AND_lemma"))
  })
  log.attempt("DISJ_COMM_DISJ_lemma_a", () => {
    sthm(@mk_state_logic.thm("DISJ_COMM_DISJ_lemma_a"))
  })
  log.attempt("DISJ_COMM_DISJ_lemma_b", () => {
    sthm(@mk_state_logic.thm("DISJ_COMM_DISJ_lemma_b"))
  })
  log.attempt("DISJ_COMM_DISJ_lemma", () => {
    sthm(@mk_state_logic.thm("DISJ_COMM_DISJ_lemma"))
  })
  log.attempt("OR_COMM_OR_lemma", () => sthm(@mk_state_logic.thm("OR_COMM_OR_lemma")))
  log.attempt("DISJ_DISJ_COMM_lemma_a", () => {
    sthm(@mk_state_logic.thm("DISJ_DISJ_COMM_lemma_a"))
  })
  log.attempt("DISJ_DISJ_COMM_lemma_b", () => {
    sthm(@mk_state_logic.thm("DISJ_DISJ_COMM_lemma_b"))
  })
  log.attempt("DISJ_DISJ_COMM_lemma", () => {
    sthm(@mk_state_logic.thm("DISJ_DISJ_COMM_lemma"))
  })
  log.attempt("OR_OR_COMM_lemma", () => sthm(@mk_state_logic.thm("OR_OR_COMM_lemma")))
  log.attempt("CONJ_COMM_CONJ_lemma_a", () => {
    sthm(@mk_state_logic.thm("CONJ_COMM_CONJ_lemma_a"))
  })
  log.attempt("CONJ_COMM_CONJ_lemma_b", () => {
    sthm(@mk_state_logic.thm("CONJ_COMM_CONJ_lemma_b"))
  })
  log.attempt("CONJ_COMM_CONJ_lemma", () => {
    sthm(@mk_state_logic.thm("CONJ_COMM_CONJ_lemma"))
  })
  log.attempt("AND_COMM_AND_lemma", () => {
    sthm(@mk_state_logic.thm("AND_COMM_AND_lemma"))
  })
  log.attempt("CONJ_CONJ_COMM_lemma_a", () => {
    sthm(@mk_state_logic.thm("CONJ_CONJ_COMM_lemma_a"))
  })
  log.attempt("CONJ_CONJ_COMM_lemma_b", () => {
    sthm(@mk_state_logic.thm("CONJ_CONJ_COMM_lemma_b"))
  })
  log.attempt("CONJ_CONJ_COMM_lemma", () => {
    sthm(@mk_state_logic.thm("CONJ_CONJ_COMM_lemma"))
  })
  log.attempt("AND_AND_COMM_lemma", () => {
    sthm(@mk_state_logic.thm("AND_AND_COMM_lemma"))
  })
  log.attempt("DISJ_CONJ_COMM_lemma_a", () => {
    sthm(@mk_state_logic.thm("DISJ_CONJ_COMM_lemma_a"))
  })
  log.attempt("DISJ_CONJ_COMM_lemma_b", () => {
    sthm(@mk_state_logic.thm("DISJ_CONJ_COMM_lemma_b"))
  })
  log.attempt("DISJ_CONJ_COMM_lemma", () => {
    sthm(@mk_state_logic.thm("DISJ_CONJ_COMM_lemma"))
  })
  log.attempt("OR_AND_COMM_lemma", () => {
    sthm(@mk_state_logic.thm("OR_AND_COMM_lemma"))
  })
  log.attempt("NOT_NOT_lemma", () => sthm(@mk_state_logic.thm("NOT_NOT_lemma")))
  log.attempt("DISJ_COMM_lemma", () => sthm(@mk_state_logic.thm("DISJ_COMM_lemma")))
  log.attempt("OR_COMM_lemma", () => sthm(@mk_state_logic.thm("OR_COMM_lemma")))
  log.attempt("OR_OR_lemma", () => sthm(@mk_state_logic.thm("OR_OR_lemma")))
  log.attempt("DISJ_ASSOC_lemma", () => sthm(@mk_state_logic.thm("DISJ_ASSOC_lemma")))
  log.attempt("OR_ASSOC_lemma", () => sthm(@mk_state_logic.thm("OR_ASSOC_lemma")))
  log.attempt("CONJ_WEAK_lemma", () => sthm(@mk_state_logic.thm("CONJ_WEAK_lemma")))
  log.attempt("AND_IMPLY_WEAK_lemma", () => {
    sthm(@mk_state_logic.thm("AND_IMPLY_WEAK_lemma"))
  })
  log.attempt("SYM_CONJ_WEAK_lemma", () => {
    sthm(@mk_state_logic.thm("SYM_CONJ_WEAK_lemma"))
  })
  log.attempt("SYM_AND_IMPLY_WEAK_lemma", () => {
    sthm(@mk_state_logic.thm("SYM_AND_IMPLY_WEAK_lemma"))
  })
  log.attempt("OR_IMPLY_WEAK_lemma", () => {
    sthm(@mk_state_logic.thm("OR_IMPLY_WEAK_lemma"))
  })
  log.attempt("SYM_OR_IMPLY_WEAK_lemma", () => {
    sthm(@mk_state_logic.thm("SYM_OR_IMPLY_WEAK_lemma"))
  })
  log.attempt("IMPLY_WEAK_AND_lemma", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_AND_lemma"))
  })
  log.attempt("IMPLY_WEAK_OR_lemma", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_OR_lemma"))
  })
  log.attempt("AND_AND_lemma", () => sthm(@mk_state_logic.thm("AND_AND_lemma")))
  log.attempt("CONJ_COMM_lemma", () => sthm(@mk_state_logic.thm("CONJ_COMM_lemma")))
  log.attempt("AND_COMM_lemma", () => sthm(@mk_state_logic.thm("AND_COMM_lemma")))
  log.attempt("CONJ_ASSOC_lemma", () => sthm(@mk_state_logic.thm("CONJ_ASSOC_lemma")))
  log.attempt("AND_ASSOC_lemma", () => sthm(@mk_state_logic.thm("AND_ASSOC_lemma")))
  log.attempt("NOT_True_lemma", () => sthm(@mk_state_logic.thm("NOT_True_lemma")))
  log.attempt("NOT_False_lemma", () => sthm(@mk_state_logic.thm("NOT_False_lemma")))
  log.attempt("AND_True_lemma", () => sthm(@mk_state_logic.thm("AND_True_lemma")))
  log.attempt("OR_True_lemma", () => sthm(@mk_state_logic.thm("OR_True_lemma")))
  log.attempt("AND_False_lemma", () => sthm(@mk_state_logic.thm("AND_False_lemma")))
  log.attempt("OR_False_lemma", () => sthm(@mk_state_logic.thm("OR_False_lemma")))
  log.attempt("P_OR_NOT_P_lemma", () => sthm(@mk_state_logic.thm("P_OR_NOT_P_lemma")))
  log.attempt("P_AND_NOT_P_lemma", () => {
    sthm(@mk_state_logic.thm("P_AND_NOT_P_lemma"))
  })
  log.attempt("CONJ_COMPL_DISJ_lemma1", () => {
    sthm(@mk_state_logic.thm("CONJ_COMPL_DISJ_lemma1"))
  })
  log.attempt("CONJ_COMPL_DISJ_lemma2", () => {
    sthm(@mk_state_logic.thm("CONJ_COMPL_DISJ_lemma2"))
  })
  log.attempt("CONJ_COMPL_DISJ_lemma", () => {
    sthm(@mk_state_logic.thm("CONJ_COMPL_DISJ_lemma"))
  })
  log.attempt("AND_COMPL_OR_lemma", () => {
    sthm(@mk_state_logic.thm("AND_COMPL_OR_lemma"))
  })
  log.attempt("DISJ_NOT_CONJ_lemma1", () => {
    sthm(@mk_state_logic.thm("DISJ_NOT_CONJ_lemma1"))
  })
  log.attempt("DISJ_NOT_CONJ_lemma2", () => {
    sthm(@mk_state_logic.thm("DISJ_NOT_CONJ_lemma2"))
  })
  log.attempt("DISJ_NOT_CONJ_lemma", () => {
    sthm(@mk_state_logic.thm("DISJ_NOT_CONJ_lemma"))
  })
  log.attempt("OR_NOT_AND_lemma", () => sthm(@mk_state_logic.thm("OR_NOT_AND_lemma")))
  log.attempt("P_CONJ_Q_DISJ_Q_lemma1", () => {
    sthm(@mk_state_logic.thm("P_CONJ_Q_DISJ_Q_lemma1"))
  })
  log.attempt("P_CONJ_Q_DISJ_Q_lemma2", () => {
    sthm(@mk_state_logic.thm("P_CONJ_Q_DISJ_Q_lemma2"))
  })
  log.attempt("P_CONJ_Q_DISJ_Q_lemma", () => {
    sthm(@mk_state_logic.thm("P_CONJ_Q_DISJ_Q_lemma"))
  })
  log.attempt("P_AND_Q_OR_Q_lemma", () => {
    sthm(@mk_state_logic.thm("P_AND_Q_OR_Q_lemma"))
  })
  log.attempt("P_DISJ_Q_CONJ_Q_lemma1", () => {
    sthm(@mk_state_logic.thm("P_DISJ_Q_CONJ_Q_lemma1"))
  })
  log.attempt("P_DISJ_Q_CONJ_Q_lemma2", () => {
    sthm(@mk_state_logic.thm("P_DISJ_Q_CONJ_Q_lemma2"))
  })
  log.attempt("P_DISJ_Q_CONJ_Q_lemma", () => {
    sthm(@mk_state_logic.thm("P_DISJ_Q_CONJ_Q_lemma"))
  })
  log.attempt("P_OR_Q_AND_Q_lemma", () => {
    sthm(@mk_state_logic.thm("P_OR_Q_AND_Q_lemma"))
  })
  log.attempt("NOT_OR_AND_NOT_lemma", () => {
    sthm(@mk_state_logic.thm("NOT_OR_AND_NOT_lemma"))
  })
  log.attempt("NOT_AND_OR_NOT_lemma", () => {
    sthm(@mk_state_logic.thm("NOT_AND_OR_NOT_lemma"))
  })
  log.attempt("NOT_IMPLY_OR_lemma", () => {
    sthm(@mk_state_logic.thm("NOT_IMPLY_OR_lemma"))
  })
  log.attempt("IMPLY_OR_lemma", () => sthm(@mk_state_logic.thm("IMPLY_OR_lemma")))
  log.attempt("OR_IMPLY_lemma", () => sthm(@mk_state_logic.thm("OR_IMPLY_lemma")))
  log.attempt("NOT_OR_IMPLY_lemma", () => {
    sthm(@mk_state_logic.thm("NOT_OR_IMPLY_lemma"))
  })
  log.attempt("DISJ_CONJ_lemma1", () => sthm(@mk_state_logic.thm("DISJ_CONJ_lemma1")))
  log.attempt("DISJ_CONJ_lemma2", () => sthm(@mk_state_logic.thm("DISJ_CONJ_lemma2")))
  log.attempt("DISJ_CONJ_lemma", () => sthm(@mk_state_logic.thm("DISJ_CONJ_lemma")))
  log.attempt("OR_AND_DISTR_lemma", () => {
    sthm(@mk_state_logic.thm("OR_AND_DISTR_lemma"))
  })
  log.attempt("CONJ_DISJ_lemma1", () => sthm(@mk_state_logic.thm("CONJ_DISJ_lemma1")))
  log.attempt("CONJ_DISJ_lemma2", () => sthm(@mk_state_logic.thm("CONJ_DISJ_lemma2")))
  log.attempt("CONJ_DISJ_lemma", () => sthm(@mk_state_logic.thm("CONJ_DISJ_lemma")))
  log.attempt("AND_OR_DISTR_lemma", () => {
    sthm(@mk_state_logic.thm("AND_OR_DISTR_lemma"))
  })
  log.attempt("NOT_IMPLIES_False_lemma", () => {
    sthm(@mk_state_logic.thm("NOT_IMPLIES_False_lemma"))
  })
  log.attempt("NOT_P_IMPLIES_P_EQ_False_lemma", () => {
    sthm(@mk_state_logic.thm("NOT_P_IMPLIES_P_EQ_False_lemma"))
  })
  log.attempt("NOT_AND_IMPLIES_lemma", () => {
    sthm(@mk_state_logic.thm("NOT_AND_IMPLIES_lemma"))
  })
  log.attempt("NOT_AND_IMPLIES_lemma1", () => {
    sthm(@mk_state_logic.thm("NOT_AND_IMPLIES_lemma1"))
  })
  log.attempt("NOT_AND_IMPLIES_lemma2", () => {
    sthm(@mk_state_logic.thm("NOT_AND_IMPLIES_lemma2"))
  })
  log.attempt("CONJ_DISJ_IMPLY_lemma1", () => {
    sthm(@mk_state_logic.thm("CONJ_DISJ_IMPLY_lemma1"))
  })
  log.attempt("CONJ_DISJ_IMPLY_lemma2", () => {
    sthm(@mk_state_logic.thm("CONJ_DISJ_IMPLY_lemma2"))
  })
  log.attempt("CONJ_DISJ_IMPLY_lemma", () => {
    sthm(@mk_state_logic.thm("CONJ_DISJ_IMPLY_lemma"))
  })
  log.attempt("CONJ_DISJ_ABS_IMPLY_lemma", () => {
    sthm(@mk_state_logic.thm("CONJ_DISJ_ABS_IMPLY_lemma"))
  })
  log.attempt("AND_OR_EQ_lemma", () => sthm(@mk_state_logic.thm("AND_OR_EQ_lemma")))
  log.attempt("AND_OR_EQ_AND_COMM_OR_lemma", () => {
    sthm(@mk_state_logic.thm("AND_OR_EQ_AND_COMM_OR_lemma"))
  })
  log.attempt("IMPLY_WEAK_lemma", () => sthm(@mk_state_logic.thm("IMPLY_WEAK_lemma")))
  log.attempt("IMPLY_WEAK_lemma_b", () => {
    sthm(@mk_state_logic.thm("IMPLY_WEAK_lemma_b"))
  })
  log.attempt("ALL_AND_lemma1", () => sthm(@mk_state_logic.thm("ALL_AND_lemma1")))
  log.attempt("ALL_OR_lemma1", () => sthm(@mk_state_logic.thm("ALL_OR_lemma1")))
  log.attempt("ALL_OR_lemma", () => sthm(@mk_state_logic.thm("ALL_OR_lemma")))
  log.attempt("ALL_i_OR_lemma1", () => sthm(@mk_state_logic.thm("ALL_i_OR_lemma1")))
  log.attempt("ALL_i_OR_lemma", () => sthm(@mk_state_logic.thm("ALL_i_OR_lemma")))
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
      #|FALSE_def =  |- ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) #False:fun('A,bool)) (\s:'A. #F:bool))
      #|TRUE_def =  |- ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) #True:fun('A,bool)) (\s:'A. #T:bool))
      #|NOT_def1 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool))) (\s:'A. (#~:fun(bool,bool) (p:fun('A,bool) s:'A))))))
      #|NOT_def2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#~*:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool))) (\s:'A. (#~:fun(bool,bool) (p:fun('A,bool) s:'A))))))
      #|AND_def =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) (\s:'A. ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))))))
      #|OR_def =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) (\s:'A. ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))))))
      #|FORALL_def =  |- (#forall:fun(fun(fun('B,fun('A,bool)),bool),bool) (\P:fun('B,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#!*:fun(fun('B,fun('A,bool)),fun('A,bool)) P:fun('B,fun('A,bool)))) (\s:'A. (#forall:fun(fun('B,bool),bool) (\x:'B. ((P:fun('B,fun('A,bool)) x:'B) s:'A)))))))
      #|EXISTS_def =  |- (#forall:fun(fun(fun('B,fun('A,bool)),bool),bool) (\P:fun('B,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#?*:fun(fun('B,fun('A,bool)),fun('A,bool)) P:fun('B,fun('A,bool)))) (\s:'A. (#?:fun(fun('B,bool),bool) (\x:'B. ((P:fun('B,fun('A,bool)) x:'B) s:'A)))))))
      #|CHOICE_def =  |- (#forall:fun(fun(fun('B,fun('A,bool)),bool),bool) (\P:fun('B,fun('A,bool)). ((#=:fun(fun('A,'B),fun(fun('A,'B),bool)) (#@*:fun(fun('B,fun('A,bool)),fun('A,'B)) P:fun('B,fun('A,bool)))) (\s:'A. (#@:fun(fun('B,bool),'B) (\x:'B. ((P:fun('B,fun('A,bool)) x:'B) s:'A)))))))
      #|IMPLIES_def =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#==>*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))))))
      #|LESS_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#<*:fun(fun('A,num),fun(fun('A,num),fun('A,bool))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#<:fun(num,fun(num,bool)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|GREATER_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#>*:fun(fun('A,num),fun(fun('A,num),fun('A,bool))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#>:fun(num,fun(num,bool)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|LESS_EQ_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#<=*:fun(fun('A,num),fun(fun('A,num),fun('A,bool))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#<=:fun(num,fun(num,bool)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|GREATER_EQ_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#>=*:fun(fun('A,num),fun(fun('A,num),fun('A,bool))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#>=:fun(num,fun(num,bool)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|EQ_def =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\p:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\q:fun('A,'B). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#=*:fun(fun('A,'B),fun(fun('A,'B),fun('A,bool))) p:fun('A,'B)) q:fun('A,'B))) (\s:'A. ((#=:fun('B,fun('B,bool)) (p:fun('A,'B) s:'A)) (q:fun('A,'B) s:'A))))))))
      #|NEQ_def =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\p:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\q:fun('A,'B). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#<>*:fun(fun('A,'B),fun(fun('A,'B),fun('A,bool))) p:fun('A,'B)) q:fun('A,'B))) (\s:'A. (#~:fun(bool,bool) ((#=:fun('B,fun('B,bool)) (p:fun('A,'B) s:'A)) (q:fun('A,'B) s:'A)))))))))
      #|GE_def =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,'B),bool),bool) (\r1:fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\r2:fun('A,'B). ((#=:fun(fun('A,'B),fun(fun('A,'B),bool)) (((#=>*:fun(fun('A,bool),fun(fun('A,'B),fun(fun('A,'B),fun('A,'B)))) p:fun('A,bool)) r1:fun('A,'B)) r2:fun('A,'B))) (\s:'A. (((#COND:fun(bool,fun('B,fun('B,'B))) (p:fun('A,bool) s:'A)) (r1:fun('A,'B) s:'A)) (r2:fun('A,'B) s:'A))))))))))
      #|PLUS_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,num),fun(fun('A,num),bool)) ((#+*:fun(fun('A,num),fun(fun('A,num),fun('A,num))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#+:fun(num,fun(num,num)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|SUB_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,num),fun(fun('A,num),bool)) ((#-*:fun(fun('A,num),fun(fun('A,num),fun('A,num))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#-:fun(num,fun(num,num)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|MUL_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,num),fun(fun('A,num),bool)) ((#**:fun(fun('A,num),fun(fun('A,num),fun('A,num))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#*:fun(num,fun(num,num)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|SUC_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). ((#=:fun(fun('A,num),fun(fun('A,num),bool)) (#Suc:fun(fun('A,num),fun('A,num)) p:fun('A,num))) (\s:'A. (#SUC:fun(num,num) (p:fun('A,num) s:'A))))))
      #|PRE_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). ((#=:fun(fun('A,num),fun(fun('A,num),bool)) (#Pre:fun(fun('A,num),fun('A,num)) p:fun('A,num))) (\s:'A. (#PRE:fun(num,num) (p:fun('A,num) s:'A))))))
      #|MOD_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,num),fun(fun('A,num),bool)) ((#%*:fun(fun('A,num),fun(fun('A,num),fun('A,num))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#MOD:fun(num,fun(num,num)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|DIV_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,num),fun(fun('A,num),bool)) ((#/*:fun(fun('A,num),fun(fun('A,num),fun('A,num))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#DIV:fun(num,fun(num,num)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|EXP_def =  |- (#forall:fun(fun(fun('A,num),bool),bool) (\p:fun('A,num). (#forall:fun(fun(fun('A,num),bool),bool) (\q:fun('A,num). ((#=:fun(fun('A,num),fun(fun('A,num),bool)) ((#***:fun(fun('A,num),fun(fun('A,num),fun('A,num))) p:fun('A,num)) q:fun('A,num))) (\s:'A. ((#EXP:fun(num,fun(num,num)) (p:fun('A,num) s:'A)) (q:fun('A,num) s:'A))))))))
      #|IND_def =  |- (#forall:fun(fun(fun('A,fun('B,'C)),bool),bool) (\a:fun('A,fun('B,'C)). (#forall:fun(fun(fun('A,'B),bool),bool) (\i:fun('A,'B). ((#=:fun(fun('A,'C),fun(fun('A,'C),bool)) ((#Ind:fun(fun('A,fun('B,'C)),fun(fun('A,'B),fun('A,'C))) a:fun('A,fun('B,'C))) i:fun('A,'B))) (\s:'A. ((a:fun('A,fun('B,'C)) s:'A) (i:fun('A,'B) s:'A))))))))
      #|FORALL_LE_def =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#!<=*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) m:num)) (\s:'A. (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) i:num) m:num)) ((P:fun(num,fun('A,bool)) i:num) s:'A))))))))))
      #|EXISTS_LE_def =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#?<=*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) m:num)) (\s:'A. (#?:fun(fun(num,bool),bool) (\i:num. ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) i:num) m:num)) ((P:fun(num,fun('A,bool)) i:num) s:'A))))))))))
      #|EXISTS_LT_def =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#?<*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) m:num)) (\s:'A. (#?:fun(fun(num,bool),bool) (\i:num. ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) i:num) m:num)) ((P:fun(num,fun('A,bool)) i:num) s:'A))))))))))
      #|AND_LE_N_def =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/<=\*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) (#NUMERAL:fun(num,num) #_0:num))) (P:fun(num,fun('A,bool)) (#NUMERAL:fun(num,num) #_0:num)))))) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/<=\*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) (#SUC:fun(num,num) i:num))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/<=\*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) i:num)) (P:fun(num,fun('A,bool)) (#SUC:fun(num,num) i:num)))))))
      #|OR_LE_N_def =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\<=/*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) (#NUMERAL:fun(num,num) #_0:num))) (P:fun(num,fun('A,bool)) (#NUMERAL:fun(num,num) #_0:num)))))) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\<=/*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) (#SUC:fun(num,num) i:num))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\<=/*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) i:num)) (P:fun(num,fun('A,bool)) (#SUC:fun(num,num) i:num)))))))
      #|AND_LT_N_def =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/<\*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) (#NUMERAL:fun(num,num) #_0:num))) #False:fun('A,bool))))) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/<\*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) (#SUC:fun(num,num) i:num))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/<\*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) i:num)) (P:fun(num,fun('A,bool)) i:num))))))
      #|OR_LT_N_def =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\</*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) (#NUMERAL:fun(num,num) #_0:num))) #False:fun('A,bool))))) (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\</*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) (#SUC:fun(num,num) i:num))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\</*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) i:num)) (P:fun(num,fun('A,bool)) i:num))))))
      #|IMPLY_WEAK_lemma1 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\p':fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q':fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q':fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p':fun('A,bool)) q:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) q':fun('A,bool))) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) q':fun('A,bool)) s:'A))))))))))))
      #|IMPLY_WEAK_lemma2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\p':fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q':fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool))) q':fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) p':fun('A,bool))) q:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) q':fun('A,bool))) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) q':fun('A,bool)) s:'A))))))))))))
      #|IMPLY_WEAK_lemma3 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool))) r:fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) q:fun('A,bool))) q:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))) s:'A)) (r:fun('A,bool) s:'A))))))))))
      #|IMPLY_WEAK_lemma4 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\p':fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q':fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r':fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) p':fun('A,bool)))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) r':fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) q':fun('A,bool)))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) r':fun('A,bool)))) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) r':fun('A,bool))) s:'A))))))))))))))))
      #|IMPLY_WEAK_lemma5 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) r:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool)))) r:fun('A,bool))) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool)) s:'A))))))))))
      #|IMPLY_WEAK_lemma6 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) b:fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) b:fun('A,bool)) q:fun('A,bool)))) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))) b:fun('A,bool)) s:'A))))))))))))
      #|IMPLY_WEAK_lemma7 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\b:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) p:fun('A,bool))) b:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) b:fun('A,bool)) q:fun('A,bool))) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))) b:fun('A,bool)) s:'A))))))))))))
      #|CONJ_COMM_DISJ_lemma_a =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|CONJ_COMM_DISJ_lemma_b =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|CONJ_COMM_DISJ_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|AND_COMM_OR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool))) p:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))) p:fun('A,bool)))))))))
      #|CONJ_DISJ_COMM_lemma_a =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|CONJ_DISJ_COMM_lemma_b =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))))))))))
      #|CONJ_DISJ_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|AND_OR_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))))))))))
      #|DISJ_COMM_CONJ_lemma_a =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|DISJ_COMM_CONJ_lemma_b =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|DISJ_COMM_CONJ_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|OR_COMM_AND_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool))) p:fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))) p:fun('A,bool)))))))))
      #|DISJ_COMM_DISJ_lemma_a =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|DISJ_COMM_DISJ_lemma_b =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|DISJ_COMM_DISJ_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|OR_COMM_OR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool))) p:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))) p:fun('A,bool)))))))))
      #|DISJ_DISJ_COMM_lemma_a =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|DISJ_DISJ_COMM_lemma_b =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))))))))))
      #|DISJ_DISJ_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|OR_OR_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool)))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))))))))))
      #|CONJ_COMM_CONJ_lemma_a =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|CONJ_COMM_CONJ_lemma_b =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|CONJ_COMM_CONJ_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A)))))))))))
      #|AND_COMM_AND_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool))) p:fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))) p:fun('A,bool)))))))))
      #|CONJ_CONJ_COMM_lemma_a =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|CONJ_CONJ_COMM_lemma_b =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))))))))))
      #|CONJ_CONJ_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|AND_AND_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))))))))))
      #|DISJ_CONJ_COMM_lemma_a =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|DISJ_CONJ_COMM_lemma_b =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))))))))))
      #|DISJ_CONJ_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (r:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|OR_AND_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) r:fun('A,bool)) q:fun('A,bool)))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))))))))))
      #|NOT_NOT_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#Not:fun(fun('A,bool),fun('A,bool)) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool)))) p:fun('A,bool))))
      #|DISJ_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (p:fun('A,bool) s:'A)))))))))
      #|OR_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) p:fun('A,bool)))))))
      #|OR_OR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) p:fun('A,bool))) p:fun('A,bool))))
      #|DISJ_ASSOC_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (r:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|OR_ASSOC_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) r:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))))))))))
      #|CONJ_WEAK_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A))))))))
      #|AND_IMPLY_WEAK_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)) s:'A)) (q:fun('A,bool) s:'A))))))))
      #|SYM_CONJ_WEAK_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (p:fun('A,bool) s:'A))))))))
      #|SYM_AND_IMPLY_WEAK_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)) s:'A)) (p:fun('A,bool) s:'A))))))))
      #|OR_IMPLY_WEAK_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)) s:'A))))))))
      #|SYM_OR_IMPLY_WEAK_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) p:fun('A,bool)) s:'A))))))))
      #|IMPLY_WEAK_AND_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) r:fun('A,bool)) s:'A)) (((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool)) s:'A)))))))))))
      #|IMPLY_WEAK_OR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) r:fun('A,bool)) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool)) s:'A)))))))))))
      #|AND_AND_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) p:fun('A,bool))) p:fun('A,bool))))
      #|CONJ_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (p:fun('A,bool) s:'A)))))))))
      #|AND_COMM_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) p:fun('A,bool)))))))
      #|CONJ_ASSOC_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (r:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|AND_ASSOC_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) r:fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool))))))))))
      #|NOT_True_lemma =  |- ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#Not:fun(fun('A,bool),fun('A,bool)) #True:fun('A,bool))) #False:fun('A,bool))
      #|NOT_False_lemma =  |- ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#Not:fun(fun('A,bool),fun('A,bool)) #False:fun('A,bool))) #True:fun('A,bool))
      #|AND_True_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) #True:fun('A,bool))) p:fun('A,bool))))
      #|OR_True_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) #True:fun('A,bool))) #True:fun('A,bool))))
      #|AND_False_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) #False:fun('A,bool))) #False:fun('A,bool))))
      #|OR_False_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) #False:fun('A,bool))) p:fun('A,bool))))
      #|P_OR_NOT_P_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool)))) #True:fun('A,bool))))
      #|P_AND_NOT_P_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool)))) #False:fun('A,bool))))
      #|CONJ_COMPL_DISJ_lemma1 =  |- (#forall:fun(fun(bool,bool),bool) (\p:bool. (#forall:fun(fun(bool,bool),bool) (\q:bool. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) p:bool) (#~:fun(bool,bool) q:bool))) ((#/\:fun(bool,fun(bool,bool)) p:bool) q:bool))) p:bool)))))
      #|CONJ_COMPL_DISJ_lemma2 =  |- (#forall:fun(fun(bool,bool),bool) (\p:bool. (#forall:fun(fun(bool,bool),bool) (\q:bool. ((#==>:fun(bool,fun(bool,bool)) p:bool) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) p:bool) (#~:fun(bool,bool) q:bool))) ((#/\:fun(bool,fun(bool,bool)) p:bool) q:bool)))))))
      #|CONJ_COMPL_DISJ_lemma =  |- (#forall:fun(fun(bool,bool),bool) (\p:bool. (#forall:fun(fun(bool,bool),bool) (\q:bool. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) p:bool) (#~:fun(bool,bool) q:bool))) ((#/\:fun(bool,fun(bool,bool)) p:bool) q:bool))) p:bool)))))
      #|AND_COMPL_OR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) (#Not:fun(fun('A,bool),fun('A,bool)) q:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)))) p:fun('A,bool))))))
      #|DISJ_NOT_CONJ_lemma1 =  |- (#forall:fun(fun(bool,bool),bool) (\p:bool. (#forall:fun(fun(bool,bool),bool) (\q:bool. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) q:bool)) (#~:fun(bool,bool) q:bool))) ((#/\:fun(bool,fun(bool,bool)) p:bool) (#~:fun(bool,bool) q:bool)))))))
      #|DISJ_NOT_CONJ_lemma2 =  |- (#forall:fun(fun(bool,bool),bool) (\p:bool. (#forall:fun(fun(bool,bool),bool) (\q:bool. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) p:bool) (#~:fun(bool,bool) q:bool))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) q:bool)) (#~:fun(bool,bool) q:bool)))))))
      #|DISJ_NOT_CONJ_lemma =  |- (#forall:fun(fun(bool,bool),bool) (\p:bool. (#forall:fun(fun(bool,bool),bool) (\q:bool. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) q:bool)) (#~:fun(bool,bool) q:bool))) ((#/\:fun(bool,fun(bool,bool)) p:bool) (#~:fun(bool,bool) q:bool)))))))
      #|OR_NOT_AND_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) q:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) (#Not:fun(fun('A,bool),fun('A,bool)) q:fun('A,bool))))))))
      #|P_CONJ_Q_DISJ_Q_lemma1 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A))))))))
      #|P_CONJ_Q_DISJ_Q_lemma2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A)))))))))
      #|P_CONJ_Q_DISJ_Q_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A))))))))
      #|P_AND_Q_OR_Q_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) q:fun('A,bool))) q:fun('A,bool))))))
      #|P_DISJ_Q_CONJ_Q_lemma1 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A))))))))
      #|P_DISJ_Q_CONJ_Q_lemma2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A)))))))))
      #|P_DISJ_Q_CONJ_Q_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A))) (q:fun('A,bool) s:'A))))))))
      #|P_OR_Q_AND_Q_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) q:fun('A,bool))) q:fun('A,bool))))))
      #|NOT_OR_AND_NOT_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#Not:fun(fun('A,bool),fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) q:fun('A,bool))))))))
      #|NOT_AND_OR_NOT_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#Not:fun(fun('A,bool),fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) q:fun('A,bool))))))))
      #|NOT_IMPLY_OR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool)) s:'A)) (q:fun('A,bool) s:'A))))) (#forall:fun(fun('A,bool),bool) (\s:'A. (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)) s:'A))))))))
      #|IMPLY_OR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))) (#forall:fun(fun('A,bool),bool) (\s:'A. (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool))) q:fun('A,bool)) s:'A))))))))
      #|OR_IMPLY_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)) s:'A)))) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool)) s:'A)) (q:fun('A,bool) s:'A)))))))))
      #|NOT_OR_IMPLY_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool))) q:fun('A,bool)) s:'A)))) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))))))))
      #|DISJ_CONJ_lemma1 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|DISJ_CONJ_lemma2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|DISJ_CONJ_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|OR_AND_DISTR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) r:fun('A,bool))))))))))
      #|CONJ_DISJ_lemma1 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|CONJ_DISJ_lemma2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|CONJ_DISJ_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (r:fun('A,bool) s:'A))))))))))))
      #|AND_OR_DISTR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\r:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) r:fun('A,bool)))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) r:fun('A,bool))))))))))
      #|NOT_IMPLIES_False_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool)) s:'A)))) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (#False:fun('A,bool) s:'A)))))))
      #|NOT_P_IMPLIES_P_EQ_False_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool)) s:'A)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) p:fun('A,bool)) #False:fun('A,bool)))))
      #|NOT_AND_IMPLIES_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#Not:fun(fun('A,bool),fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) s:'A)))) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#Not:fun(fun('A,bool),fun('A,bool)) q:fun('A,bool)) s:'A)))))))))
      #|NOT_AND_IMPLIES_lemma1 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#Not:fun(fun('A,bool),fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) s:'A)))) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#Not:fun(fun('A,bool),fun('A,bool)) q:fun('A,bool)) s:'A)))))))))
      #|NOT_AND_IMPLIES_lemma2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#Not:fun(fun('A,bool),fun('A,bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))) s:'A)))) (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (q:fun('A,bool) s:'A)) ((#Not:fun(fun('A,bool),fun('A,bool)) p:fun('A,bool)) s:'A)))))))))
      #|CONJ_DISJ_IMPLY_lemma1 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) (p:fun('A,bool) s:'A))))))))
      #|CONJ_DISJ_IMPLY_lemma2 =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))))))))
      #|CONJ_DISJ_IMPLY_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A)))) (p:fun('A,bool) s:'A))))))))
      #|CONJ_DISJ_ABS_IMPLY_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (\s:'A. ((#/\:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) ((#\/:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (q:fun('A,bool) s:'A))))) p:fun('A,bool))))))
      #|AND_OR_EQ_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)))) p:fun('A,bool))))))
      #|AND_OR_EQ_AND_COMM_OR_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) q:fun('A,bool)) p:fun('A,bool)))) ((#/\*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool))))))))
      #|IMPLY_WEAK_lemma =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\s:'A. (p:fun('A,bool) s:'A)))) (#forall:fun(fun('A,bool),bool) (\s:'A. (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)) s:'A))))))))
      #|IMPLY_WEAK_lemma_b =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\p:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\q:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#==>:fun(bool,fun(bool,bool)) (p:fun('A,bool) s:'A)) (((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) p:fun('A,bool)) q:fun('A,bool)) s:'A))))))))
      #|ALL_AND_lemma1 =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((P:fun(num,fun('A,bool)) i:num) s:'A)))) ((#/\:fun(bool,fun(bool,bool)) ((P:fun(num,fun('A,bool)) i:num) s:'A)) (#forall:fun(fun(num,bool),bool) (\i:num. ((P:fun(num,fun('A,bool)) i:num) s:'A)))))))))))
      #|ALL_OR_lemma1 =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\i:num. ((P:fun(num,fun('A,bool)) i:num) s:'A)))) ((#\/:fun(bool,fun(bool,bool)) ((P:fun(num,fun('A,bool)) i:num) s:'A)) (#?:fun(fun(num,bool),bool) (\i:num. ((P:fun(num,fun('A,bool)) i:num) s:'A)))))))))))
      #|ALL_OR_lemma =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). (#forall:fun(fun(num,bool),bool) (\i:num. ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#?*:fun(fun(num,fun('A,bool)),fun('A,bool)) P:fun(num,fun('A,bool)))) ((#\/*:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) (P:fun(num,fun('A,bool)) i:num)) (#?*:fun(fun(num,fun('A,bool)),fun('A,bool)) P:fun(num,fun('A,bool)))))))))
      #|ALL_i_OR_lemma1 =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). (#forall:fun(fun('A,bool),bool) (\s:'A. ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\i:num. (((#\<=/*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) i:num) s:'A)))) (#?:fun(fun(num,bool),bool) (\i:num. ((P:fun(num,fun('A,bool)) i:num) s:'A))))))))
      #|ALL_i_OR_lemma =  |- (#forall:fun(fun(fun(num,fun('A,bool)),bool),bool) (\P:fun(num,fun('A,bool)). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (\s:'A. (#?:fun(fun(num,bool),bool) (\i:num. (((#\<=/*:fun(fun(num,fun('A,bool)),fun(num,fun('A,bool))) P:fun(num,fun('A,bool))) i:num) s:'A))))) (#?*:fun(fun(num,fun('A,bool)),fun('A,bool)) P:fun(num,fun('A,bool))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = \</* /<\* \<=/* /<=\* ?<* ?<=* !<=* Ind *** /* %* Pre Suc ** -* +* =>* <>* =* >=* <=* >* <* ==>* @* ?* !* \/* /\* ~* Not True False superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 296
      #|
    ),
  )
}
