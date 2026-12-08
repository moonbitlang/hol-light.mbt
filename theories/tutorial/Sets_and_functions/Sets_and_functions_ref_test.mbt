// Load-fidelity test for Tutorial/Sets_and_functions.ml: replays tools/ocaml_ref/Tutorial_Sets_and_functions_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Tutorial/Sets_and_functions matches Tutorial/Sets_and_functions.ml" {
  @testkit.force_prove("Tutorial/Sets_and_functions")
  @Sets_and_functions.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("SURJECTIVE_IFF_RIGHT_INVERSE", () => {
    sthm(@Sets_and_functions.thm("SURJECTIVE_IFF_RIGHT_INVERSE"))
  })
  log.attempt("INJECTIVE_IFF_LEFT_INVERSE", () => {
    sthm(@Sets_and_functions.thm("INJECTIVE_IFF_LEFT_INVERSE"))
  })
  log.attempt("cantor", () => sthm(@Sets_and_functions.thm("cantor")))
  log.attempt("CANTOR_LEMMA_LEMMA", () => {
    sthm(@Sets_and_functions.thm("CANTOR_LEMMA_LEMMA"))
  })
  log.attempt("CANTOR_LEMMA", () => sthm(@Sets_and_functions.thm("CANTOR_LEMMA")))
  log.attempt("CANTOR_INJ", () => sthm(@Sets_and_functions.thm("CANTOR_INJ")))
  log.attempt("CANTOR_THM", () => sthm(@Sets_and_functions.thm("CANTOR_THM")))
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
      #|SURJECTIVE_IFF_RIGHT_INVERSE =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('?1,bool),bool) (\y:'?1. (#?:fun(fun('?2,bool),bool) (\x:'?2. ((#=:fun('?1,fun('?1,bool)) (g:fun('?2,'?1) x:'?2)) y:'?1)))))) (#?:fun(fun(fun('?1,'?2),bool),bool) (\f:fun('?1,'?2). ((#=:fun(fun('?1,'?1),fun(fun('?1,'?1),bool)) ((#o:fun(fun('?2,'?1),fun(fun('?1,'?2),fun('?1,'?1))) g:fun('?2,'?1)) f:fun('?1,'?2))) #I:fun('?1,'?1)))))
      #|INJECTIVE_IFF_LEFT_INVERSE =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('?3,bool),bool) (\x:'?3. (#forall:fun(fun('?3,bool),bool) (\y:'?3. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?4,fun('?4,bool)) (f:fun('?3,'?4) x:'?3)) (f:fun('?3,'?4) y:'?3))) ((#=:fun('?3,fun('?3,bool)) x:'?3) y:'?3))))))) (#?:fun(fun(fun('?4,'?3),bool),bool) (\g:fun('?4,'?3). ((#=:fun(fun('?3,'?3),fun(fun('?3,'?3),bool)) ((#o:fun(fun('?4,'?3),fun(fun('?3,'?4),fun('?3,'?3))) g:fun('?4,'?3)) f:fun('?3,'?4))) #I:fun('?3,'?3)))))
      #|cantor =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#=:fun(num,fun(num,bool)) (#cantor:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) x:num) y:num))) ((#DIV:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) x:num) y:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:num)) y:num))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|CANTOR_LEMMA_LEMMA =  |- ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) x:num) y:num)) ((#+:fun(num,fun(num,num)) x':num) y':num))) ((#<:fun(num,fun(num,bool)) (#cantor:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) x:num) y:num))) (#cantor:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) x':num) y':num))))
      #|CANTOR_LEMMA =  |- ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#cantor:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) x:num) y:num))) (#cantor:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) x':num) y':num)))) ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) x:num) y:num)) ((#+:fun(num,fun(num,num)) x':num) y':num)))
      #|CANTOR_INJ =  |- (#forall:fun(fun(prod(num,num),bool),bool) (\w:prod(num,num). (#forall:fun(fun(prod(num,num),bool),bool) (\z:prod(num,num). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#cantor:fun(prod(num,num),num) w:prod(num,num))) (#cantor:fun(prod(num,num),num) z:prod(num,num)))) ((#=:fun(prod(num,num),fun(prod(num,num),bool)) w:prod(num,num)) z:prod(num,num)))))))
      #|CANTOR_THM =  |- (#~:fun(bool,bool) (#?:fun(fun(fun(fun('A,bool),'A),bool),bool) (\f:fun(fun('A,bool),'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\x:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\y:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) (f:fun(fun('A,bool),'A) x:fun('A,bool))) (f:fun(fun('A,bool),'A) y:fun('A,bool)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) x:fun('A,bool)) y:fun('A,bool))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = cantor superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 264
      #|
    ),
  )
}
