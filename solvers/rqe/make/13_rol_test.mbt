// Rqe/rol.ml in its directory's load order: the test block of
// rqe/rol/rol_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Rqe_rol_ref.expected).

///|
test "Rqe/rol matches Rqe/rol.ml" {
  @testkit.release_output()
  @testkit.force_prove("Rqe/rol")
  @rol.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("real_ordered_list", () => sthm(@rol.thm("real_ordered_list")))
  log.attempt("ROL_EMPTY", () => sthm(@rol.thm("ROL_EMPTY")))
  log.attempt("ROL_SING", () => sthm(@rol.thm("ROL_SING")))
  log.attempt("ROL_TAIL", () => sthm(@rol.thm("ROL_TAIL")))
  log.attempt("EL_CONS", () => sthm(@rol.thm("EL_CONS")))
  log.attempt("NOT_ROL", () => sthm(@rol.thm("NOT_ROL")))
  log.attempt("ROL_CONS", () => sthm(@rol.thm("ROL_CONS")))
  log.attempt("ROL_CONS_CONS", () => sthm(@rol.thm("ROL_CONS_CONS")))
  log.attempt("ROL_APPEND", () => sthm(@rol.thm("ROL_APPEND")))
  log.attempt("ROL_CONS_CONS_LT", () => sthm(@rol.thm("ROL_CONS_CONS_LT")))
  log.attempt("ROL_INSERT_THM", () => sthm(@rol.thm("ROL_INSERT_THM")))
  log.attempt("ROL_INSERT_FRONT_THM", () => sthm(@rol.thm("ROL_INSERT_FRONT_THM")))
  log.attempt("ROL_CONS_CONS_DELETE", () => sthm(@rol.thm("ROL_CONS_CONS_DELETE")))
  log.attempt("LAST_CONS_LT", () => sthm(@rol.thm("LAST_CONS_LT")))
  log.attempt("ROL_INSERT_BACK_THM", () => sthm(@rol.thm("ROL_INSERT_BACK_THM")))
  log.attempt("t1", () => sthm(@rol.thm("t1")))
  log.attempt("lem0", () => sthm(@rol.thm("lem0")))
  log.attempt("lem1", () => sthm(@rol.thm("lem1")))
  log.attempt("ROL_NIL", () => sthm(@rol.thm("ROL_NIL")))
  log.attempt("lem", () => sthm(@rol.thm("lem")))
  log.attempt("lem2", () => sthm(@rol.thm("lem2")))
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
      #|real_ordered_list =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) #NIL:list(real))) #T:bool)) ((#=:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))) ((#/\:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) t:list(real))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) t:list(real)) #NIL:list(real))) ((#real_lt:fun(real,fun(real,bool)) h:real) (#HD:fun(list(real),real) t:list(real)))))))
      #|ROL_EMPTY =  |- (#real_ordered_list:fun(list(real),bool) #NIL:list(real))
      #|ROL_SING =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) x:real) #NIL:list(real)))))
      #|ROL_TAIL =  |- (#forall:fun(fun(list(real),bool),bool) (\l:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) l:list(real)) #NIL:list(real)))) (#real_ordered_list:fun(list(real),bool) l:list(real)))) (#real_ordered_list:fun(list(real),bool) (#TL:fun(list(real),list(real)) l:list(real))))))
      #|EL_CONS =  |- (#forall:fun(fun('?1,bool),bool) (\l:'?1. (#forall:fun(fun('?2,bool),bool) (\h:'?2. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun('?2,fun('?2,bool)) ((#EL:fun(num,fun(list('?2),'?2)) n:num) t:list('?2))) ((#EL:fun(num,fun(list('?2),'?2)) (#SUC:fun(num,num) n:num)) ((#CONS:fun('?2,fun(list('?2),list('?2))) h:'?2) t:list('?2))))))))))
      #|NOT_ROL =  |- (#forall:fun(fun(list(real),bool),bool) (\l:list(real). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#real_ordered_list:fun(list(real),bool) l:list(real)))) (#?:fun(fun(num,bool),bool) (\n:num. ((#real_ge:fun(real,fun(real,bool)) ((#EL:fun(num,fun(list(real),real)) n:num) l:list(real))) ((#EL:fun(num,fun(list(real),real)) (#SUC:fun(num,num) n:num)) l:list(real))))))))
      #|ROL_CONS =  |- (#forall:fun(fun(real,bool),bool) (\h:real. (#forall:fun(fun(list(real),bool),bool) (\t:list(real). ((#==>:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))) (#real_ordered_list:fun(list(real),bool) t:list(real)))))))
      #|ROL_CONS_CONS =  |- (#forall:fun(fun('?3,bool),bool) (\h:'?3. (#forall:fun(fun(list(real),bool),bool) (\t:list(real). ((#=:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h1:real) ((#CONS:fun(real,fun(list(real),list(real))) h2:real) t:list(real))))) ((#/\:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h2:real) t:list(real)))) ((#real_lt:fun(real,fun(real,bool)) h1:real) h2:real)))))))
      #|ROL_APPEND =  |- (#forall:fun(fun(list(real),bool),bool) (\l1:list(real). (#forall:fun(fun(list(real),bool),bool) (\l2:list(real). ((#==>:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) ((#APPEND:fun(list(real),fun(list(real),list(real))) l1:list(real)) l2:list(real)))) ((#/\:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) l1:list(real))) (#real_ordered_list:fun(list(real),bool) l2:list(real))))))))
      #|ROL_CONS_CONS_LT =  |- (#forall:fun(fun(real,bool),bool) (\h1:real. (#forall:fun(fun(real,bool),bool) (\h2:real. (#forall:fun(fun(list(real),bool),bool) (\t:list(real). ((#==>:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h1:real) ((#CONS:fun(real,fun(list(real),list(real))) h2:real) t:list(real))))) ((#real_lt:fun(real,fun(real,bool)) h1:real) h2:real))))))))
      #|ROL_INSERT_THM =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(list(real),bool),bool) (\l1:list(real). (#forall:fun(fun(list(real),bool),bool) (\l2:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) l1:list(real))) ((#/\:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) l2:list(real))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) l1:list(real)) #NIL:list(real)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) l2:list(real)) #NIL:list(real)))) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) l1:list(real))) x:real)) ((#real_lt:fun(real,fun(real,bool)) x:real) (#HD:fun(list(real),real) l2:list(real))))))))) (#real_ordered_list:fun(list(real),bool) ((#APPEND:fun(list(real),fun(list(real),list(real))) l1:list(real)) ((#CONS:fun(real,fun(list(real),list(real))) x:real) l2:list(real)))))))))))
      #|ROL_INSERT_FRONT_THM =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(list(real),bool),bool) (\l:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) l:list(real))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) l:list(real)) #NIL:list(real)))) ((#real_lt:fun(real,fun(real,bool)) x:real) (#HD:fun(list(real),real) l:list(real)))))) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) x:real) l:list(real))))))))
      #|ROL_CONS_CONS_DELETE =  |- (#forall:fun(fun(real,bool),bool) (\h1:real. (#forall:fun(fun(real,bool),bool) (\h2:real. (#forall:fun(fun(list(real),bool),bool) (\t:list(real). ((#==>:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h1:real) ((#CONS:fun(real,fun(list(real),list(real))) h2:real) t:list(real))))) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h1:real) t:list(real))))))))))
      #|LAST_CONS_LT =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(list(real),bool),bool) (\t:list(real). (#forall:fun(fun(real,bool),bool) (\h:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))) x:real))) ((#real_lt:fun(real,fun(real,bool)) h:real) x:real))))))))
      #|ROL_INSERT_BACK_THM =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(list(real),bool),bool) (\l:list(real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#real_ordered_list:fun(list(real),bool) l:list(real))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(list(real),fun(list(real),bool)) l:list(real)) #NIL:list(real)))) ((#real_lt:fun(real,fun(real,bool)) (#LAST:fun(list(real),real) l:list(real))) x:real)))) (#real_ordered_list:fun(list(real),bool) ((#APPEND:fun(list(real),fun(list(real),list(real))) l:list(real)) ((#CONS:fun(real,fun(list(real),list(real))) x:real) #NIL:list(real)))))))))
      #|t1 =  |- (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#CONS:fun(real,fun(list(real),list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#CONS:fun(real,fun(list(real),list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#CONS:fun(real,fun(list(real),list(real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) #NIL:list(real))))))
      #|lem0 =  |- (#real_ordered_list:fun(list(real),bool) #NIL:list(real))
      #|lem1 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) (#real_ordered_list:fun(list(real),bool) ((#CONS:fun(real,fun(list(real),list(real))) x:real) ((#CONS:fun(real,fun(list(real),list(real))) y:real) #NIL:list(real)))))))))
      #|ROL_NIL =  |- (#real_ordered_list:fun(list(real),bool) #NIL:list(real))
      #|lem =  |- (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#\/:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) x:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) y:real) x:real)))))))
      #|lem2 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) y:real) z:real)) ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) y:real) x:real)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) y:real) x:real)) ((#real_lt:fun(real,fun(real,bool)) x:real) z:real))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) x:real) z:real)) ((#real_lt:fun(real,fun(real,bool)) z:real) x:real)))))))))))
      #|types = metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = real_ordered_list pneg pneg_aux mono_unbounded nonconstant normal mono_unbounded_below mono_unbounded_above mono_dec mono_inc CHOP_LIST REMOVE nmax <> degree normalize rsquarefree order poly_divides poly_diff poly_diff_aux poly_exp poly_mul poly_neg poly_cmul poly_add poly differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 323
      #|
    ),
  )
}
