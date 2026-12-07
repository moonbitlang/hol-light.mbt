// Rqe/pdivides_thms.ml in its directory's load order: the test block of
// rqe/pdivides_thms/pdivides_thms_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Rqe_pdivides_thms_ref.expected).

///|
test "Rqe/pdivides_thms matches Rqe/pdivides_thms.ml" {
  @testkit.release_output()
  @testkit.force_prove("Rqe/pdivides_thms")
  @pdivides_thms.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("neg_odd_lem", () => sthm(@pdivides_thms.thm("neg_odd_lem")))
  log.attempt("mul_odd_lem", () => sthm(@pdivides_thms.thm("mul_odd_lem")))
  // END generated theorem list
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
      #|neg_odd_lem =  |- (#forall:fun(fun(real,bool),bool) (\a:real. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('?1,real),bool),bool) (\p:fun('?1,real). (#forall:fun(fun(fun('?1,real),bool),bool) (\c:fun('?1,real). (#forall:fun(fun(fun('?1,real),bool),bool) (\q:fun('?1,real). (#forall:fun(fun(fun('?1,real),bool),bool) (\d:fun('?1,real). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) a:real) n:num)) (p:fun('?1,real) x:'?1))) ((#real_add:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) (c:fun('?1,real) x:'?1)) (q:fun('?1,real) x:'?1))) (d:fun('?1,real) x:'?1)))) ((#==>:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) a:real)) n:num)) (p:fun('?1,real) x:'?1))) ((#real_add:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) (#real_neg:fun(real,real) (c:fun('?1,real) x:'?1))) (q:fun('?1,real) x:'?1))) (#real_neg:fun(real,real) (d:fun('?1,real) x:'?1))))))))))))))))))
      #|mul_odd_lem =  |- (#forall:fun(fun(real,bool),bool) (\a:real. (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun('?2,real),bool),bool) (\p:fun('?2,real). (#forall:fun(fun(fun('?2,real),bool),bool) (\c:fun('?2,real). (#forall:fun(fun(fun('?2,real),bool),bool) (\q:fun('?2,real). (#forall:fun(fun(fun('?2,real),bool),bool) (\d:fun('?2,real). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) a:real) n:num)) (p:fun('?2,real) x:'?2))) ((#real_add:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) (c:fun('?2,real) x:'?2)) (q:fun('?2,real) x:'?2))) (d:fun('?2,real) x:'?2)))) ((#==>:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) a:real) ((#real_pow:fun(real,fun(num,real)) a:real) n:num))) (p:fun('?2,real) x:'?2))) ((#real_add:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) a:real) (c:fun('?2,real) x:'?2))) (q:fun('?2,real) x:'?2))) ((#real_mul:fun(real,fun(real,real)) a:real) (d:fun('?2,real) x:'?2))))))))))))))))))
      #|types = sign/0 metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = interpmat partition_line interpsigns interpsign Unknown Nonzero Neg Pos Zero _g1 _g2 _g3 _g4 _g5 _dest_sign _mk_sign real_ordered_list pneg pneg_aux mono_unbounded nonconstant normal mono_unbounded_below mono_unbounded_above mono_dec mono_inc CHOP_LIST REMOVE nmax <> degree normalize rsquarefree order poly_divides poly_diff poly_diff_aux poly_exp poly_mul poly_neg poly_cmul poly_add poly differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g6 _dest_tybit1 _mk_tybit1 mktybit0 _g7 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g8 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 337
      #|
    ),
  )
}
