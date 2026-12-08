// Jordan/num_ext_gcd.ml in its directory's load order: the test block of
// jordan/num_ext_gcd/num_ext_gcd_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Jordan_num_ext_gcd_ref.expected).

///|
test "Jordan/num_ext_gcd matches Jordan/num_ext_gcd.ml" {
  @testkit.release_output()
  @testkit.force_prove("Jordan/num_ext_gcd")
  @num_ext_gcd.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("DIVIDE", () => sthm(@num_ext_gcd.thm("DIVIDE")))
  log.attempt("DIVIDE_DIVIDE", () => sthm(@num_ext_gcd.thm("DIVIDE_DIVIDE")))
  log.attempt("DIVIDE_EQ", () => sthm(@num_ext_gcd.thm("DIVIDE_EQ")))
  log.attempt("DIVIDE_SUM", () => sthm(@num_ext_gcd.thm("DIVIDE_SUM")))
  log.attempt("DIVIDE_SUMMAND", () => sthm(@num_ext_gcd.thm("DIVIDE_SUMMAND")))
  log.attempt("DIVIDE_PROD", () => sthm(@num_ext_gcd.thm("DIVIDE_PROD")))
  log.attempt("DIVIDE_PROD2", () => sthm(@num_ext_gcd.thm("DIVIDE_PROD2")))
  log.attempt("GCD", () => sthm(@num_ext_gcd.thm("GCD")))
  log.attempt("gcd_certificate", () => sthm(@num_ext_gcd.thm("gcd_certificate")))
  log.attempt("divide", () => sthm(@num_ext_gcd.thm("divide")))
  log.attempt("gcd", () => sthm(@num_ext_gcd.thm("gcd")))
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
      #|DIVIDE =  |- (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\a:num. ((#=:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) a:num) b:num)) (#?:fun(fun(num,bool),bool) (\m:num. ((#=:fun(num,fun(num,bool)) b:num) ((#*:fun(num,fun(num,num)) m:num) a:num)))))))))
      #|DIVIDE_DIVIDE =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\c:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) a:num) b:num)) ((#DIVIDE:fun(num,fun(num,bool)) b:num) c:num))) ((#DIVIDE:fun(num,fun(num,bool)) a:num) c:num))))))))
      #|DIVIDE_EQ =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) a:num) b:num)) ((#DIVIDE:fun(num,fun(num,bool)) b:num) a:num))) ((#=:fun(num,fun(num,bool)) a:num) b:num))))))
      #|DIVIDE_SUM =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\h:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) a:num)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) b:num))) ((#DIVIDE:fun(num,fun(num,bool)) h:num) ((#+:fun(num,fun(num,num)) a:num) b:num)))))))))
      #|DIVIDE_SUMMAND =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\h:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) b:num)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) ((#+:fun(num,fun(num,num)) a:num) b:num)))) ((#DIVIDE:fun(num,fun(num,bool)) h:num) a:num))))))))
      #|DIVIDE_PROD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\h:num. ((#==>:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) a:num)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) ((#*:fun(num,fun(num,num)) b:num) a:num)))))))))
      #|DIVIDE_PROD2 =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\h:num. ((#==>:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) a:num)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) ((#*:fun(num,fun(num,num)) a:num) b:num)))))))))
      #|GCD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#=:fun(num,fun(num,bool)) ((#GCD:fun(num,fun(num,num)) a:num) b:num)) (#@:fun(fun(num,bool),num) (\g:num. ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) g:num) a:num)) ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) g:num) b:num)) (#forall:fun(fun(num,bool),bool) (\h:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) a:num)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) b:num))) ((#DIVIDE:fun(num,fun(num,bool)) h:num) g:num)))))))))))))
      #|gcd_certificate =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\g:num. ((#==>:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\r:num. (#?:fun(fun(num,bool),bool) (\s:num. (#?:fun(fun(num,bool),bool) (\r':num. (#?:fun(fun(num,bool),bool) (\s':num. (#?:fun(fun(num,bool),bool) (\a':num. (#?:fun(fun(num,bool),bool) (\b':num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) a:num) ((#*:fun(num,fun(num,num)) a':num) g:num))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) b:num) ((#*:fun(num,fun(num,num)) b':num) g:num))) ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) g:num) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) r':num) a:num)) ((#*:fun(num,fun(num,num)) s':num) b:num)))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) r:num) a:num)) ((#*:fun(num,fun(num,num)) s:num) b:num)))))))))))))))))) ((#=:fun(num,fun(num,bool)) ((#GCD:fun(num,fun(num,num)) a:num) b:num)) g:num))))))))
      #|divide =  |- (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\a:num. ((#=:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) a:num) b:num)) (#?:fun(fun(num,bool),bool) (\m:num. ((#=:fun(num,fun(num,bool)) b:num) ((#*:fun(num,fun(num,num)) m:num) a:num)))))))))
      #|gcd =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#=:fun(num,fun(num,bool)) ((#GCD:fun(num,fun(num,num)) a:num) b:num)) (#@:fun(fun(num,bool),num) (\g:num. ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) g:num) a:num)) ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) g:num) b:num)) (#forall:fun(fun(num,bool),bool) (\h:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) a:num)) ((#DIVIDE:fun(num,fun(num,bool)) h:num) b:num))) ((#DIVIDE:fun(num,fun(num,bool)) h:num) g:num)))))))))))))
      #|types = metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = GCD DIVIDE integral integrable defint rsum fine gauge tdiv dsize division atn acs asn tan pi root ln cos sin exp diffs differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 318
      #|
    ),
  )
}
