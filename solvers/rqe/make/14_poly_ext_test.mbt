// Rqe/poly_ext.ml in its directory's load order: the test block of
// rqe/poly_ext/poly_ext_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Rqe_poly_ext_ref.expected).

///|
test "Rqe/poly_ext matches Rqe/poly_ext.ml" {
  @testkit.release_output()
  @testkit.force_prove("Rqe/poly_ext")
  @poly_ext.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("POLY", () => sthm(@poly_ext.thm("POLY")))
  log.attempt("POLY_DIFF_CLAUSES", () => sthm(@poly_ext.thm("POLY_DIFF_CLAUSES")))
  log.attempt("POLY_DIFF_LEMMA", () => sthm(@poly_ext.thm("POLY_DIFF_LEMMA")))
  log.attempt("POLY_DIFF", () => sthm(@poly_ext.thm("POLY_DIFF")))
  log.attempt("lt_lem", () => sthm(@poly_ext.thm("lt_lem")))
  log.attempt("le_lem", () => sthm(@poly_ext.thm("le_lem")))
  log.attempt("eq_lem", () => sthm(@poly_ext.thm("eq_lem")))
  log.attempt("POW_PROD_SUM", () => sthm(@poly_ext.thm("POW_PROD_SUM")))
  log.attempt("lem1", () => sthm(@poly_ext.thm("lem1")))
  log.attempt("lem2", () => sthm(@poly_ext.thm("lem2")))
  log.attempt("lem3", () => sthm(@poly_ext.thm("lem3")))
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
      #|POLY =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) #NIL:list(real)) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) ((#CONS:fun(real,fun(list(real),list(real))) __c__:real) #NIL:list(real))) x:real)) __c__:real)) ((#=:fun(real,fun(real,bool)) ((#poly:fun(list(real),fun(real,real)) ((#CONS:fun(real,fun(list(real),list(real))) __h__:real) __t__:list(real))) x:real)) ((#real_add:fun(real,fun(real,real)) __h__:real) ((#real_mul:fun(real,fun(real,real)) x:real) ((#poly:fun(list(real),fun(real,real)) __t__:list(real)) x:real))))))
      #|POLY_DIFF_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) #NIL:list(real))) #NIL:list(real))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) ((#CONS:fun(real,fun(list(real),list(real))) c:real) #NIL:list(real)))) #NIL:list(real))) ((#=:fun(list(real),fun(list(real),bool)) (#poly_diff:fun(list(real),list(real)) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real)))) ((#poly_diff_aux:fun(num,fun(list(real),list(real))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) t:list(real)))))
      #|POLY_DIFF_LEMMA =  |- (#forall:fun(fun(list(real),bool),bool) (\l:list(real). (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(real,bool),bool) (\x:real. (((#diffl:fun(fun(real,real),fun(real,fun(real,bool))) (\x:real. ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) x:real) (#SUC:fun(num,num) n:num))) ((#poly:fun(list(real),fun(real,real)) l:list(real)) x:real)))) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) x:real) n:num)) ((#poly:fun(list(real),fun(real,real)) ((#poly_diff_aux:fun(num,fun(list(real),list(real))) (#SUC:fun(num,num) n:num)) l:list(real))) x:real))) x:real)))))))
      #|POLY_DIFF =  |- (#forall:fun(fun(list(real),bool),bool) (\l:list(real). (#forall:fun(fun(real,bool),bool) (\x:real. (((#diffl:fun(fun(real,real),fun(real,fun(real,bool))) (\x:real. ((#poly:fun(list(real),fun(real,real)) l:list(real)) x:real))) ((#poly:fun(list(real),fun(real,real)) (#poly_diff:fun(list(real),list(real)) l:list(real))) x:real)) x:real)))))
      #|lt_lem =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) ((#real_sub:fun(real,fun(real,real)) x:real) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|le_lem =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) x:real) y:real)) ((#real_le:fun(real,fun(real,bool)) ((#real_sub:fun(real,fun(real,real)) x:real) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|eq_lem =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) x:real) y:real)) ((#=:fun(real,fun(real,bool)) ((#real_sub:fun(real,fun(real,real)) x:real) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|POW_PROD_SUM =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\m:num. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) x:real) n:num)) ((#real_pow:fun(real,fun(num,real)) x:real) m:num))) ((#real_pow:fun(real,fun(num,real)) x:real) ((#+:fun(num,fun(num,num)) n:num) m:num)))))))))
      #|lem1 =  |- ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) x:real)) ((#real_pow:fun(real,fun(num,real)) x:real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))
      #|lem2 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) ((#real_pow:fun(real,fun(num,real)) x:real) n:num))) ((#real_pow:fun(real,fun(num,real)) x:real) (#SUC:fun(num,num) n:num)))))
      #|lem3 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) x:real) ((#real_pow:fun(real,fun(num,real)) x:real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|types = metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = real_ordered_list pneg pneg_aux mono_unbounded nonconstant normal mono_unbounded_below mono_unbounded_above mono_dec mono_inc CHOP_LIST REMOVE nmax <> degree normalize rsquarefree order poly_divides poly_diff poly_diff_aux poly_exp poly_mul poly_neg poly_cmul poly_add poly differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 323
      #|
    ),
  )
}
