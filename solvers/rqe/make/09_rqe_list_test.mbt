// Rqe/rqe_list.ml in its directory's load order: the test block of
// rqe/rqe_list/rqe_list_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Rqe_rqe_list_ref.expected).

///|
test "Rqe/rqe_list matches Rqe/rqe_list.ml" {
  @testkit.release_output()
  @testkit.force_prove("Rqe/rqe_list")
  @rqe_list.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("NOT_CONS", () => sthm(@rqe_list.thm("NOT_CONS")))
  log.attempt("REMOVE", () => sthm(@rqe_list.thm("REMOVE")))
  log.attempt("CHOP_LIST", () => sthm(@rqe_list.thm("CHOP_LIST")))
  log.attempt("REM_NIL", () => sthm(@rqe_list.thm("REM_NIL")))
  log.attempt("REM_FALSE", () => sthm(@rqe_list.thm("REM_FALSE")))
  log.attempt("MEM_REMOVE", () => sthm(@rqe_list.thm("MEM_REMOVE")))
  log.attempt("REM_NEQ", () => sthm(@rqe_list.thm("REM_NEQ")))
  log.attempt("LAST_SING", () => sthm(@rqe_list.thm("LAST_SING")))
  log.attempt("LAST_CONS", () => sthm(@rqe_list.thm("LAST_CONS")))
  log.attempt("LAST_CONS_CONS", () => sthm(@rqe_list.thm("LAST_CONS_CONS")))
  log.attempt("HD_APPEND", () => sthm(@rqe_list.thm("HD_APPEND")))
  log.attempt("LENGTH_0", () => sthm(@rqe_list.thm("LENGTH_0")))
  log.attempt("LENGTH_1", () => sthm(@rqe_list.thm("LENGTH_1")))
  log.attempt("LIST_TRI", () => sthm(@rqe_list.thm("LIST_TRI")))
  log.attempt("LENGTH_PAIR", () => sthm(@rqe_list.thm("LENGTH_PAIR")))
  log.attempt("LENGTH_SING", () => sthm(@rqe_list.thm("LENGTH_SING")))
  log.attempt("TL_NIL", () => sthm(@rqe_list.thm("TL_NIL")))
  log.attempt("LAST_TL", () => sthm(@rqe_list.thm("LAST_TL")))
  log.attempt("LENGTH_TL", () => sthm(@rqe_list.thm("LENGTH_TL")))
  log.attempt("LENGTH_NZ", () => sthm(@rqe_list.thm("LENGTH_NZ")))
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
      #|NOT_CONS =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#?:fun(fun('A,bool),bool) (\h:'A. (#?:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A))))))))) ((#=:fun(list('A),fun(list('A),bool)) l:list('A)) #NIL:list('A)))))
      #|REMOVE =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) ((#REMOVE:fun('A,fun(list('A),list('A))) x:'A) #NIL:list('A))) #NIL:list('A))) ((#=:fun(list('A),fun(list('A),bool)) ((#REMOVE:fun('A,fun(list('A),list('A))) x:'A) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) t:list('A)))) ((#LET:fun(fun(list('A),list('A)),fun(list('A),list('A))) (\rest:list('A). (#LET_END:fun(list('A),list('A)) (((#COND:fun(bool,fun(list('A),fun(list('A),list('A)))) ((#=:fun('A,fun('A,bool)) x:'A) h:'A)) rest:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) rest:list('A)))))) ((#REMOVE:fun('A,fun(list('A),list('A))) x:'A) t:list('A)))))
      #|CHOP_LIST =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(prod(list('?1),list('?1)),fun(prod(list('?1),list('?1)),bool)) ((#CHOP_LIST:fun(num,fun(list('?1),prod(list('?1),list('?1)))) (#NUMERAL:fun(num,num) #_0:num)) l:list('?1))) ((#,:fun(list('?1),fun(list('?1),prod(list('?1),list('?1)))) #NIL:list('?1)) l:list('?1)))) ((#=:fun(prod(list('?1),list('?1)),fun(prod(list('?1),list('?1)),bool)) ((#CHOP_LIST:fun(num,fun(list('?1),prod(list('?1),list('?1)))) (#SUC:fun(num,num) n:num)) l:list('?1))) ((#LET:fun(fun(prod(list('?1),list('?1)),prod(list('?1),list('?1))),fun(prod(list('?1),list('?1)),prod(list('?1),list('?1)))) (#GABS:fun(fun(fun(prod(list('?1),list('?1)),prod(list('?1),list('?1))),bool),fun(prod(list('?1),list('?1)),prod(list('?1),list('?1)))) (\f:fun(prod(list('?1),list('?1)),prod(list('?1),list('?1))). (#forall:fun(fun(list('?1),bool),bool) (\a:list('?1). (#forall:fun(fun(list('?1),bool),bool) (\b:list('?1). ((#GEQ:fun(prod(list('?1),list('?1)),fun(prod(list('?1),list('?1)),bool)) (f:fun(prod(list('?1),list('?1)),prod(list('?1),list('?1))) ((#,:fun(list('?1),fun(list('?1),prod(list('?1),list('?1)))) a:list('?1)) b:list('?1)))) (#LET_END:fun(prod(list('?1),list('?1)),prod(list('?1),list('?1))) ((#,:fun(list('?1),fun(list('?1),prod(list('?1),list('?1)))) ((#CONS:fun('?1,fun(list('?1),list('?1))) (#HD:fun(list('?1),'?1) l:list('?1))) a:list('?1))) b:list('?1))))))))))) ((#CHOP_LIST:fun(num,fun(list('?1),prod(list('?1),list('?1)))) n:num) (#TL:fun(list('?1),list('?1)) l:list('?1))))))
      #|REM_NIL =  |- ((#=:fun(list('?2),fun(list('?2),bool)) ((#REMOVE:fun('?2,fun(list('?2),list('?2))) x:'?2) #NIL:list('?2))) #NIL:list('?2))
      #|REM_FALSE =  |- (#forall:fun(fun('?3,bool),bool) (\x:'?3. (#forall:fun(fun(list('?3),bool),bool) (\l:list('?3). (#~:fun(bool,bool) ((#MEM:fun('?3,fun(list('?3),bool)) x:'?3) ((#REMOVE:fun('?3,fun(list('?3),list('?3))) x:'?3) l:list('?3))))))))
      #|MEM_REMOVE =  |- (#forall:fun(fun('?4,bool),bool) (\x:'?4. (#forall:fun(fun('?4,bool),bool) (\y:'?4. (#forall:fun(fun('?4,bool),bool) (\z:'?4. (#forall:fun(fun(list('?4),bool),bool) (\l:list('?4). ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun('?4,fun(list('?4),bool)) x:'?4) ((#REMOVE:fun('?4,fun(list('?4),list('?4))) y:'?4) l:list('?4)))) ((#MEM:fun('?4,fun(list('?4),bool)) x:'?4) ((#REMOVE:fun('?4,fun(list('?4),list('?4))) y:'?4) ((#CONS:fun('?4,fun(list('?4),list('?4))) z:'?4) l:list('?4)))))))))))))
      #|REM_NEQ =  |- (#forall:fun(fun('?5,bool),bool) (\x:'?5. (#forall:fun(fun('?5,bool),bool) (\x1:'?5. (#forall:fun(fun(list('?5),bool),bool) (\l:list('?5). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#MEM:fun('?5,fun(list('?5),bool)) x:'?5) l:list('?5))) (#~:fun(bool,bool) ((#=:fun('?5,fun('?5,bool)) x:'?5) x1:'?5)))) ((#MEM:fun('?5,fun(list('?5),bool)) x:'?5) ((#REMOVE:fun('?5,fun(list('?5),list('?5))) x1:'?5) l:list('?5))))))))))
      #|LAST_SING =  |- (#forall:fun(fun('?6,bool),bool) (\h:'?6. ((#=:fun('?6,fun('?6,bool)) (#LAST:fun(list('?6),'?6) ((#CONS:fun('?6,fun(list('?6),list('?6))) h:'?6) #NIL:list('?6)))) h:'?6)))
      #|LAST_CONS =  |- (#forall:fun(fun('?7,bool),bool) (\h:'?7. (#forall:fun(fun(list('?7),bool),bool) (\t:list('?7). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('?7),fun(list('?7),bool)) t:list('?7)) #NIL:list('?7)))) ((#=:fun('?7,fun('?7,bool)) (#LAST:fun(list('?7),'?7) ((#CONS:fun('?7,fun(list('?7),list('?7))) h:'?7) t:list('?7)))) (#LAST:fun(list('?7),'?7) t:list('?7))))))))
      #|LAST_CONS_CONS =  |- (#forall:fun(fun('?8,bool),bool) (\h1:'?8. (#forall:fun(fun('?8,bool),bool) (\h2:'?8. (#forall:fun(fun(list('?8),bool),bool) (\t:list('?8). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('?8),fun(list('?8),bool)) t:list('?8)) #NIL:list('?8)))) ((#=:fun('?8,fun('?8,bool)) (#LAST:fun(list('?8),'?8) ((#CONS:fun('?8,fun(list('?8),list('?8))) h1:'?8) ((#CONS:fun('?8,fun(list('?8),list('?8))) h2:'?8) t:list('?8))))) (#LAST:fun(list('?8),'?8) ((#CONS:fun('?8,fun(list('?8),list('?8))) h1:'?8) t:list('?8)))))))))))
      #|HD_APPEND =  |- (#forall:fun(fun('?9,bool),bool) (\h:'?9. (#forall:fun(fun(list('?9),bool),bool) (\t:list('?9). (#forall:fun(fun(list('?9),bool),bool) (\l:list('?9). ((#=:fun('?9,fun('?9,bool)) (#HD:fun(list('?9),'?9) ((#APPEND:fun(list('?9),fun(list('?9),list('?9))) ((#CONS:fun('?9,fun(list('?9),list('?9))) h:'?9) t:list('?9))) l:list('?9)))) h:'?9)))))))
      #|LENGTH_0 =  |- (#forall:fun(fun(list('?10),bool),bool) (\l:list('?10). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('?10),num) l:list('?10))) (#NUMERAL:fun(num,num) #_0:num))) ((#=:fun(list('?10),fun(list('?10),bool)) l:list('?10)) #NIL:list('?10)))))
      #|LENGTH_1 =  |- (#forall:fun(fun(list('?11),bool),bool) (\l:list('?11). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('?11),num) l:list('?11))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#?:fun(fun('?11,bool),bool) (\x:'?11. ((#=:fun(list('?11),fun(list('?11),bool)) l:list('?11)) ((#CONS:fun('?11,fun(list('?11),list('?11))) x:'?11) #NIL:list('?11))))))))
      #|LIST_TRI =  |- (#forall:fun(fun(list('A),bool),bool) (\p:list('A). ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(list('A),fun(list('A),bool)) p:list('A)) #NIL:list('A))) ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(list('A),fun(list('A),bool)) p:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) x:'A) #NIL:list('A)))))) (#?:fun(fun('A,bool),bool) (\x:'A. (#?:fun(fun('A,bool),bool) (\y:'A. (#?:fun(fun(list('A),bool),bool) (\t:list('A). ((#=:fun(list('A),fun(list('A),bool)) p:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) x:'A) ((#CONS:fun('A,fun(list('A),list('A))) y:'A) t:list('A))))))))))))))
      #|LENGTH_PAIR =  |- (#forall:fun(fun(list('A),bool),bool) (\p:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) p:list('A))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#?:fun(fun('A,bool),bool) (\h:'A. (#?:fun(fun('A,bool),bool) (\t:'A. ((#=:fun(list('A),fun(list('A),bool)) p:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) ((#CONS:fun('A,fun(list('A),list('A))) t:'A) #NIL:list('A)))))))))))
      #|LENGTH_SING =  |- (#forall:fun(fun(list('A),bool),bool) (\p:list('A). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) p:list('A))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#?:fun(fun('A,bool),bool) (\h:'A. ((#=:fun(list('A),fun(list('A),bool)) p:list('A)) ((#CONS:fun('A,fun(list('A),list('A))) h:'A) #NIL:list('A))))))))
      #|TL_NIL =  |- (#forall:fun(fun(list('?12),bool),bool) (\l:list('?12). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('?12),fun(list('?12),bool)) l:list('?12)) #NIL:list('?12)))) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(list('?12),fun(list('?12),bool)) (#TL:fun(list('?12),list('?12)) l:list('?12))) #NIL:list('?12))) (#?:fun(fun('?12,bool),bool) (\x:'?12. ((#=:fun(list('?12),fun(list('?12),bool)) l:list('?12)) ((#CONS:fun('?12,fun(list('?12),list('?12))) x:'?12) #NIL:list('?12)))))))))
      #|LAST_TL =  |- (#forall:fun(fun(list('?13),bool),bool) (\l:list('?13). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('?13),fun(list('?13),bool)) l:list('?13)) #NIL:list('?13)))) (#~:fun(bool,bool) ((#=:fun(list('?13),fun(list('?13),bool)) (#TL:fun(list('?13),list('?13)) l:list('?13))) #NIL:list('?13))))) ((#=:fun('?13,fun('?13,bool)) (#LAST:fun(list('?13),'?13) (#TL:fun(list('?13),list('?13)) l:list('?13)))) (#LAST:fun(list('?13),'?13) l:list('?13))))))
      #|LENGTH_TL =  |- (#forall:fun(fun(list('?14),bool),bool) (\l:list('?14). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list('?14),fun(list('?14),bool)) l:list('?14)) #NIL:list('?14)))) (#~:fun(bool,bool) ((#=:fun(list('?14),fun(list('?14),bool)) (#TL:fun(list('?14),list('?14)) l:list('?14))) #NIL:list('?14))))) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('?14),num) (#TL:fun(list('?14),list('?14)) l:list('?14)))) (#PRE:fun(num,num) (#LENGTH:fun(list('?14),num) l:list('?14)))))))
      #|LENGTH_NZ =  |- (#forall:fun(fun(list('?15),bool),bool) (\p:list('?15). ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (#LENGTH:fun(list('?15),num) p:list('?15)))) (#~:fun(bool,bool) ((#=:fun(list('?15),fun(list('?15),bool)) p:list('?15)) #NIL:list('?15))))))
      #|types = metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = CHOP_LIST REMOVE nmax <> degree normalize rsquarefree order poly_divides poly_diff poly_diff_aux poly_exp poly_mul poly_neg poly_cmul poly_add poly differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 313
      #|
    ),
  )
}
