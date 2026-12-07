// Boyer_Moore/clausal_form.ml in its directory's load order: the test block of
// boyer_moore/clausal_form/clausal_form_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Boyer_Moore_clausal_form_ref.expected).

///|
test "Boyer_Moore/clausal_form matches Boyer_Moore/clausal_form.ml" {
  @testkit.release_output()
  @testkit.force_prove("Boyer_Moore/clausal_form")
  @clausal_form.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("IMP_DISJ_THM", () => sthm(@clausal_form.thm("IMP_DISJ_THM")))
  log.attempt("RIGHT_OR_OVER_AND", () => sthm(@clausal_form.thm("RIGHT_OR_OVER_AND")))
  log.attempt("LEFT_OR_OVER_AND", () => sthm(@clausal_form.thm("LEFT_OR_OVER_AND")))
  log.attempt("EQ_EXPAND", () => sthm(@clausal_form.thm("EQ_EXPAND")))
  log.attempt("IMP_EXPAND", () => sthm(@clausal_form.thm("IMP_EXPAND")))
  log.attempt("COND_EXPAND", () => sthm(@clausal_form.thm("COND_EXPAND")))
  log.attempt("NOT_NOT_NORM", () => sthm(@clausal_form.thm("NOT_NOT_NORM")))
  log.attempt("NOT_CONJ_NORM", () => sthm(@clausal_form.thm("NOT_CONJ_NORM")))
  log.attempt("NOT_DISJ_NORM", () => sthm(@clausal_form.thm("NOT_DISJ_NORM")))
  log.attempt("LEFT_DIST_NORM", () => sthm(@clausal_form.thm("LEFT_DIST_NORM")))
  log.attempt("RIGHT_DIST_NORM", () => sthm(@clausal_form.thm("RIGHT_DIST_NORM")))
  log.attempt("CONJ_ASSOC_NORM", () => sthm(@clausal_form.thm("CONJ_ASSOC_NORM")))
  log.attempt("DISJ_ASSOC_NORM", () => sthm(@clausal_form.thm("DISJ_ASSOC_NORM")))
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
      #|IMP_DISJ_THM =  |- (#forall:fun(fun(bool,bool),bool) (\t1:bool. (#forall:fun(fun(bool,bool),bool) (\t2:bool. ((#=:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) t1:bool) t2:bool)) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) t1:bool)) t2:bool))))))
      #|RIGHT_OR_OVER_AND =  |- (#forall:fun(fun(bool,bool),bool) (\t1:bool. (#forall:fun(fun(bool,bool),bool) (\t2:bool. (#forall:fun(fun(bool,bool),bool) (\t3:bool. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) t2:bool) t3:bool)) t1:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) t2:bool) t1:bool)) ((#\/:fun(bool,fun(bool,bool)) t3:bool) t1:bool)))))))))
      #|LEFT_OR_OVER_AND =  |- (#forall:fun(fun(bool,bool),bool) (\t1:bool. (#forall:fun(fun(bool,bool),bool) (\t2:bool. (#forall:fun(fun(bool,bool),bool) (\t3:bool. ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) t1:bool) ((#/\:fun(bool,fun(bool,bool)) t2:bool) t3:bool))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) t1:bool) t2:bool)) ((#\/:fun(bool,fun(bool,bool)) t1:bool) t3:bool)))))))))
      #|EQ_EXPAND =  |- ((#=:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) x:bool) y:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) x:bool)) y:bool)) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) y:bool)) x:bool)))
      #|IMP_EXPAND =  |- ((#=:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) x:bool) y:bool)) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) x:bool)) y:bool))
      #|COND_EXPAND =  |- ((#=:fun(bool,fun(bool,bool)) (((#COND:fun(bool,fun(bool,fun(bool,bool))) x:bool) y:bool) z:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) x:bool)) y:bool)) ((#\/:fun(bool,fun(bool,bool)) x:bool) z:bool)))
      #|NOT_NOT_NORM =  |- ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#~:fun(bool,bool) x:bool))) x:bool)
      #|NOT_CONJ_NORM =  |- ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) x:bool) y:bool))) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) x:bool)) (#~:fun(bool,bool) y:bool)))
      #|NOT_DISJ_NORM =  |- ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#\/:fun(bool,fun(bool,bool)) x:bool) y:bool))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) x:bool)) (#~:fun(bool,bool) y:bool)))
      #|LEFT_DIST_NORM =  |- ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) x:bool) ((#/\:fun(bool,fun(bool,bool)) y:bool) z:bool))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) x:bool) y:bool)) ((#\/:fun(bool,fun(bool,bool)) x:bool) z:bool)))
      #|RIGHT_DIST_NORM =  |- ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) x:bool) y:bool)) z:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) x:bool) z:bool)) ((#\/:fun(bool,fun(bool,bool)) y:bool) z:bool)))
      #|CONJ_ASSOC_NORM =  |- ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) x:bool) y:bool)) z:bool)) ((#/\:fun(bool,fun(bool,bool)) x:bool) ((#/\:fun(bool,fun(bool,bool)) y:bool) z:bool)))
      #|DISJ_ASSOC_NORM =  |- ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) x:bool) y:bool)) z:bool)) ((#\/:fun(bool,fun(bool,bool)) x:bool) ((#\/:fun(bool,fun(bool,bool)) y:bool) z:bool)))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 263
      #|
    ),
  )
}
