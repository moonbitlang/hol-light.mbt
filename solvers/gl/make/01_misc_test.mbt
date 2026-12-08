// GL/misc.ml in its directory's load order: the test block of
// gl/misc/misc_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/GL_misc_ref.expected).

///|
test "GL/misc matches GL/misc.ml" {
  @testkit.release_output()
  @testkit.force_prove("GL/misc")
  @misc.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("FLATMAP", () => sthm(@misc.thm("FLATMAP")))
  log.attempt("MEM_FLATMAP", () => sthm(@misc.thm("MEM_FLATMAP")))
  log.attempt("LISTDIFF", () => sthm(@misc.thm("LISTDIFF")))
  log.attempt("MEM_LISTDIFF", () => sthm(@misc.thm("MEM_LISTDIFF")))
  log.attempt("SUBLIST", () => sthm(@misc.thm("SUBLIST")))
  log.attempt("NIL_NOT_MEM", () => sthm(@misc.thm("NIL_NOT_MEM")))
  log.attempt("SUBLIST_NIL", () => sthm(@misc.thm("SUBLIST_NIL")))
  log.attempt("NIL_SUBLIST", () => sthm(@misc.thm("NIL_SUBLIST")))
  log.attempt("SUBLIST_REFL", () => sthm(@misc.thm("SUBLIST_REFL")))
  log.attempt("CONS_SUBLIST", () => sthm(@misc.thm("CONS_SUBLIST")))
  log.attempt("SUBLIST_TRANS", () => sthm(@misc.thm("SUBLIST_TRANS")))
  log.attempt("LISTDIFF_SUBLIST", () => sthm(@misc.thm("LISTDIFF_SUBLIST")))
  log.attempt("NOREPETITION", () => sthm(@misc.thm("NOREPETITION")))
  log.attempt("NOREPETITION_CLAUSES", () => sthm(@misc.thm("NOREPETITION_CLAUSES")))
  log.attempt("NOREPETITION_LIST_OF_SET", () => {
    sthm(@misc.thm("NOREPETITION_LIST_OF_SET"))
  })
  log.attempt("EXISTS_NOREPETITION", () => sthm(@misc.thm("EXISTS_NOREPETITION")))
  log.attempt("NOREPETION_FILTER", () => sthm(@misc.thm("NOREPETION_FILTER")))
  log.attempt("DELETE_HAS_SIZE", () => sthm(@misc.thm("DELETE_HAS_SIZE")))
  log.attempt("HAS_SIZE_LENGTH_EQ", () => sthm(@misc.thm("HAS_SIZE_LENGTH_EQ")))
  log.attempt("FINITE_LENGTH_EQ", () => sthm(@misc.thm("FINITE_LENGTH_EQ")))
  log.attempt("FINITE_LENGTH_LE", () => sthm(@misc.thm("FINITE_LENGTH_LE")))
  log.attempt("LENGTH_NOREPETITION", () => sthm(@misc.thm("LENGTH_NOREPETITION")))
  log.attempt("FINITE_NOREPETITION", () => sthm(@misc.thm("FINITE_NOREPETITION")))
  log.attempt("HAS_SIZE_CHAR", () => sthm(@misc.thm("HAS_SIZE_CHAR")))
  log.attempt("FINITE_CHAR", () => sthm(@misc.thm("FINITE_CHAR")))
  log.attempt("COUNTABLE_CHAR", () => sthm(@misc.thm("COUNTABLE_CHAR")))
  log.attempt("COUNTABLE_STRING", () => sthm(@misc.thm("COUNTABLE_STRING")))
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
      #|FLATMAP =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,list('B)),bool),bool) (\f:fun('A,list('B)). ((#=:fun(list('B),fun(list('B),bool)) ((#FLATMAP:fun(fun('A,list('B)),fun(list('A),list('B))) f:fun('A,list('B))) #NIL:list('A))) #NIL:list('B))))) (#forall:fun(fun(fun('A,list('B)),bool),bool) (\f:fun('A,list('B)). (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun(list('B),fun(list('B),bool)) ((#FLATMAP:fun(fun('A,list('B)),fun(list('A),list('B))) f:fun('A,list('B))) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#APPEND:fun(list('B),fun(list('B),list('B))) (f:fun('A,list('B)) h:'A)) ((#FLATMAP:fun(fun('A,list('B)),fun(list('A),list('B))) f:fun('A,list('B))) t:list('A)))))))))))
      #|MEM_FLATMAP =  |- (#forall:fun(fun('B,bool),bool) (\x:'B. (#forall:fun(fun(fun('A,list('B)),bool),bool) (\f:fun('A,list('B)). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('B,fun(list('B),bool)) x:'B) ((#FLATMAP:fun(fun('A,list('B)),fun(list('A),list('B))) f:fun('A,list('B))) l:list('A)))) (#?:fun(fun('A,bool),bool) (\y:'A. ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) y:'A) l:list('A))) ((#MEM:fun('B,fun(list('B),bool)) x:'B) (f:fun('A,list('B)) y:'A))))))))))))
      #|LISTDIFF =  |- (#forall:fun(fun(list('A),bool),bool) (\m:list('A). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(list('A),fun(list('A),bool)) ((#LISTDIFF:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A))) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) (\x:'A. (#~:fun(bool,bool) ((#MEM:fun('A,fun(list('A),bool)) x:'A) m:list('A))))) l:list('A)))))))
      #|MEM_LISTDIFF =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) ((#LISTDIFF:fun(list('A),fun(list('A),list('A))) l:list('A)) m:list('A)))) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) (#~:fun(bool,bool) ((#MEM:fun('A,fun(list('A),bool)) x:'A) m:list('A)))))))))))
      #|SUBLIST =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#=:fun(bool,fun(bool,bool)) ((#SUBLIST:fun(list('A),fun(list('A),bool)) l:list('A)) m:list('A))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#MEM:fun('A,fun(list('A),bool)) x:'A) m:list('A))))))))))
      #|NIL_NOT_MEM =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#~:fun(bool,bool) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))))))))
      #|SUBLIST_NIL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#SUBLIST:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A))) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))))
      #|NIL_SUBLIST =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#SUBLIST:fun(list('A),fun(list('A),bool)) #NIL:list('A)) l:list('A))))
      #|SUBLIST_REFL =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#SUBLIST:fun(list('A),fun(list('A),bool)) l:list('A)) l:list('A))))
      #|CONS_SUBLIST =  |- (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) ((#SUBLIST:fun(list('A),fun(list('A),bool)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A))) l:list('A))) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) h:'A) l:list('A))) ((#SUBLIST:fun(list('A),fun(list('A),bool)) t:list('A)) l:list('A))))))))))
      #|SUBLIST_TRANS =  |- (#forall:fun(fun(list('?1),bool),bool) (\l:list('?1). (#forall:fun(fun(list('?1),bool),bool) (\m:list('?1). (#forall:fun(fun(list('?1),bool),bool) (\n:list('?1). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBLIST:fun(list('?1),fun(list('?1),bool)) l:list('?1)) m:list('?1))) ((#SUBLIST:fun(list('?1),fun(list('?1),bool)) m:list('?1)) n:list('?1)))) ((#SUBLIST:fun(list('?1),fun(list('?1),bool)) l:list('?1)) n:list('?1)))))))))
      #|LISTDIFF_SUBLIST =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\m:list('A). ((#SUBLIST:fun(list('A),fun(list('A),bool)) ((#LISTDIFF:fun(list('A),fun(list('A),list('A))) m:list('A)) l:list('A))) m:list('A))))))
      #|NOREPETITION =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#=:fun(bool,fun(bool,bool)) (#NOREPETITION:fun(list('A),bool) l:list('A))) ((#PAIRWISE:fun(fun('A,fun('A,bool)),fun(list('A),bool)) (\x:'A. (\y:'A. (#~:fun(bool,bool) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))))) l:list('A)))))
      #|NOREPETITION_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) (#NOREPETITION:fun(list('?2),bool) #NIL:list('?2))) (#forall:fun(fun('A,bool),bool) (\h:'A. (#forall:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun(bool,fun(bool,bool)) (#NOREPETITION:fun(list('A),bool) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#MEM:fun('A,fun(list('A),bool)) h:'A) t:list('A)))) (#NOREPETITION:fun(list('A),bool) t:list('A)))))))))
      #|NOREPETITION_LIST_OF_SET =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#NOREPETITION:fun(list('A),bool) (#list_of_set:fun(fun('A,bool),list('A)) s:fun('A,bool))))))
      #|EXISTS_NOREPETITION =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#?:fun(fun(list('A),bool),bool) (\m:list('A). ((#/\:fun(bool,fun(bool,bool)) (#NOREPETITION:fun(list('A),bool) m:list('A))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBLIST:fun(list('A),fun(list('A),bool)) l:list('A)) m:list('A))) ((#SUBLIST:fun(list('A),fun(list('A),bool)) m:list('A)) l:list('A))))))))
      #|NOREPETION_FILTER =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\P:fun('A,bool). (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) (#NOREPETITION:fun(list('A),bool) l:list('A))) (#NOREPETITION:fun(list('A),bool) ((#FILTER:fun(fun('A,bool),fun(list('A),list('A))) P:fun('A,bool)) l:list('A))))))))
      #|DELETE_HAS_SIZE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) ((#DELETE:fun(fun('A,bool),fun('A,fun('A,bool))) s:fun('A,bool)) a:'A)) n:num)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) s:fun('A,bool)) (#SUC:fun(num,num) n:num)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#IN:fun('A,fun(fun('A,bool),bool)) a:'A) s:fun('A,bool)))) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) s:fun('A,bool)) n:num))))))))))
      #|HAS_SIZE_LENGTH_EQ =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) s:fun('A,bool)) m:num)) ((#HAS_SIZE:fun(fun(list('A),bool),fun(num,bool)) (#GSPEC:fun(fun(list('A),bool),fun(list('A),bool)) (\GEN%PVAR%1:list('A). (#?:fun(fun(list('A),bool),bool) (\l:list('A). (((#SETSPEC:fun(list('A),fun(bool,fun(list('A),bool))) GEN%PVAR%1:list('A)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l:list('A))) n:num)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))))))) l:list('A))))))) ((#EXP:fun(num,fun(num,num)) m:num) n:num)))))))))
      #|FINITE_LENGTH_EQ =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#FINITE:fun(fun(list('A),bool),bool) (#GSPEC:fun(fun(list('A),bool),fun(list('A),bool)) (\GEN%PVAR%2:list('A). (#?:fun(fun(list('A),bool),bool) (\l:list('A). (((#SETSPEC:fun(list('A),fun(bool,fun(list('A),bool))) GEN%PVAR%2:list('A)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l:list('A))) n:num)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))))))) l:list('A))))))))))))
      #|FINITE_LENGTH_LE =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#FINITE:fun(fun(list('A),bool),bool) (#GSPEC:fun(fun(list('A),bool),fun(list('A),bool)) (\GEN%PVAR%3:list('A). (#?:fun(fun(list('A),bool),bool) (\l:list('A). (((#SETSPEC:fun(list('A),fun(bool,fun(list('A),bool))) GEN%PVAR%3:list('A)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l:list('A))) n:num)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))))))) l:list('A))))))))))))
      #|LENGTH_NOREPETITION =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) s:fun('A,bool)) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool)))))) (#NOREPETITION:fun(list('A),bool) l:list('A))))) ((#<=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l:list('A))) n:num))))))))
      #|FINITE_NOREPETITION =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun('?3,bool),bool) (\n:'?3. ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#FINITE:fun(fun(list('A),bool),bool) (#GSPEC:fun(fun(list('A),bool),fun(list('A),bool)) (\GEN%PVAR%4:list('A). (#?:fun(fun(list('A),bool),bool) (\l:list('A). (((#SETSPEC:fun(list('A),fun(bool,fun(list('A),bool))) GEN%PVAR%4:list('A)) ((#/\:fun(bool,fun(bool,bool)) (#NOREPETITION:fun(list('A),bool) l:list('A))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))))))) l:list('A))))))))))))
      #|HAS_SIZE_CHAR =  |- ((#HAS_SIZE:fun(fun(char,bool),fun(num,bool)) #UNIV:fun(char,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|FINITE_CHAR =  |- (#FINITE:fun(fun(char,bool),bool) #UNIV:fun(char,bool))
      #|COUNTABLE_CHAR =  |- (#COUNTABLE:fun(fun(char,bool),bool) #UNIV:fun(char,bool))
      #|COUNTABLE_STRING =  |- (#COUNTABLE:fun(fun(list(char),bool),bool) #UNIV:fun(list(char),bool))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = NOREPETITION SUBLIST LISTDIFF FLATMAP RELPOW INV RSTC STC RTC RSC TC SC RC ^_c *_c +_c ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 292
      #|
    ),
  )
}
