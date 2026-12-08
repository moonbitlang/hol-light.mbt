// Jordan/num_ext_nabs.ml in its directory's load order: the test block of
// jordan/num_ext_nabs/num_ext_nabs_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Jordan_num_ext_nabs_ref.expected).

///|
test "Jordan/num_ext_nabs matches Jordan/num_ext_nabs.ml" {
  @testkit.release_output()
  @testkit.force_prove("Jordan/num_ext_nabs")
  @num_ext_nabs.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("INT_NUM", () => sthm(@num_ext_nabs.thm("INT_NUM")))
  log.attempt("INT_NUM_REAL", () => sthm(@num_ext_nabs.thm("INT_NUM_REAL")))
  log.attempt("INT_IS_INT", () => sthm(@num_ext_nabs.thm("INT_IS_INT")))
  log.attempt("INT_OF_NUM_DEST", () => sthm(@num_ext_nabs.thm("INT_OF_NUM_DEST")))
  log.attempt("INT_REP", () => sthm(@num_ext_nabs.thm("INT_REP")))
  log.attempt("INT_REP2", () => sthm(@num_ext_nabs.thm("INT_REP2")))
  log.attempt("nabs", () => sthm(@num_ext_nabs.thm("nabs")))
  log.attempt("NABS_POS", () => sthm(@num_ext_nabs.thm("NABS_POS")))
  log.attempt("NABS_NEG", () => sthm(@num_ext_nabs.thm("NABS_NEG")))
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
      #|INT_NUM =  |- (#forall:fun(fun(num,bool),bool) (\u:num. (#integer:fun(real,bool) (#real_of_num:fun(num,real) u:num))))
      #|INT_NUM_REAL =  |- (#forall:fun(fun(num,bool),bool) (\u:num. ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) (#int_of_num:fun(num,int) u:num))) (#real_of_num:fun(num,real) u:num))))
      #|INT_IS_INT =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#integer:fun(real,bool) (#real_of_int:fun(int,real) a:int))))
      #|INT_OF_NUM_DEST =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) a:int)) (#real_of_num:fun(num,real) n:num))) ((#=:fun(int,fun(int,bool)) a:int) (#int_of_num:fun(num,int) n:num)))))))
      #|INT_REP =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#?:fun(fun(num,bool),bool) (\n:num. (#?:fun(fun(num,bool),bool) (\m:num. ((#=:fun(int,fun(int,bool)) a:int) ((#int_sub:fun(int,fun(int,int)) (#int_of_num:fun(num,int) n:num)) (#int_of_num:fun(num,int) m:num)))))))))
      #|INT_REP2 =  |- (#forall:fun(fun(int,bool),bool) (\a:int. (#?:fun(fun(num,bool),bool) (\n:num. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) a:int) (#int_of_num:fun(num,int) n:num))) ((#=:fun(int,fun(int,bool)) a:int) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) n:num))))))))
      #|nabs =  |- (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(num,fun(num,bool)) (#nabs:fun(int,num) n:int)) (#@:fun(fun(num,bool),num) (\u:num. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) u:num))) ((#=:fun(int,fun(int,bool)) n:int) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) u:num)))))))))
      #|NABS_POS =  |- (#forall:fun(fun(num,bool),bool) (\u:num. ((#=:fun(num,fun(num,bool)) (#nabs:fun(int,num) (#int_of_num:fun(num,int) u:num))) u:num)))
      #|NABS_NEG =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#nabs:fun(int,num) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) n:num)))) n:num)))
      #|types = metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = nabs GCD DIVIDE integral integrable defint rsum fine gauge tdiv dsize division atn acs asn tan pi root ln cos sin exp diffs differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 319
      #|
    ),
  )
}
