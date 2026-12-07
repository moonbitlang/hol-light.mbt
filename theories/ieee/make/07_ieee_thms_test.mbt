// IEEE/ieee_thms.hl in its directory's load order: the test block of
// ieee/ieee_thms/ieee_thms_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/IEEE_ieee_thms_ref.expected).

///|
test "IEEE/ieee_thms matches IEEE/ieee_thms.ml" {
  @testkit.release_output()
  @testkit.force_prove("IEEE/ieee_thms")
  @ieee_thms.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("IEEE_FORMAT_SPLIT", () => sthm(@ieee_thms.thm("IEEE_FORMAT_SPLIT")))
  log.attempt("IEEE_FORMAT_VALID_IMP_RADIX_LT_1", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_VALID_IMP_RADIX_LT_1"))
  })
  log.attempt("IEEE_FORMAT_VALID_IMP_RADIX_EVEN", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_VALID_IMP_RADIX_EVEN"))
  })
  log.attempt("IEEE_FORMAT_VALID_IMP_PREC_LT_1", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_VALID_IMP_PREC_LT_1"))
  })
  log.attempt("IEEE_FORMAT_VALID_IMP_EMIN_LE_EMAX", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_VALID_IMP_EMIN_LE_EMAX"))
  })
  log.attempt("IEEE_FORMAT_VALID", () => sthm(@ieee_thms.thm("IEEE_FORMAT_VALID")))
  log.attempt("IEEE_FORMAT_RADIX_LT_1", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_RADIX_LT_1"))
  })
  log.attempt("IEEE_FORMAT_RADIX_LT_0", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_RADIX_LT_0"))
  })
  log.attempt("IEEE_FORMAT_RADIX_NE_0", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_RADIX_NE_0"))
  })
  log.attempt("IEEE_FORMAT_RADIX_EVEN", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_RADIX_EVEN"))
  })
  log.attempt("IEEE_FORMAT_RADIX_LE_2", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_RADIX_LE_2"))
  })
  log.attempt("IEEE_FORMAT_PREC_LT_1", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_PREC_LT_1"))
  })
  log.attempt("IEEE_FORMAT_PREC_LE_1", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_PREC_LE_1"))
  })
  log.attempt("IEEE_FORMAT_PREC_LT_0", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_PREC_LT_0"))
  })
  log.attempt("IEEE_FORMAT_PREC_NE_0", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_PREC_NE_0"))
  })
  log.attempt("IEEE_FORMAT_PREC_MINUS_1", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_PREC_MINUS_1"))
  })
  log.attempt("IEEE_FORMAT_PREC_IPOW_EQ_EXP", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_PREC_IPOW_EQ_EXP"))
  })
  log.attempt("IEEE_FORMAT_RADIX_IPOW_LE_0", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_RADIX_IPOW_LE_0"))
  })
  log.attempt("IEEE_FORMAT_RADIX_IPOW_LT_0", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_RADIX_IPOW_LT_0"))
  })
  log.attempt("IEEE_FORMAT_RADIX_IPOW_NEQ_0", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_RADIX_IPOW_NEQ_0"))
  })
  log.attempt("IEEE_FORMAT_RADIX_IPOW_ADD_EXP", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_RADIX_IPOW_ADD_EXP"))
  })
  log.attempt("IEEE_FORMAT_EMIN_LE_EMAX", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_EMIN_LE_EMAX"))
  })
  log.attempt("IEEE_FORMAT_TO_FFORMAT", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_TO_FFORMAT"))
  })
  log.attempt("IEEE_FORMAT_TO_FLFORMAT", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_TO_FLFORMAT"))
  })
  log.attempt("IEEE_FORMAT_DISJ_EXP", () => {
    sthm(@ieee_thms.thm("IEEE_FORMAT_DISJ_EXP"))
  })
  log.attempt("IEEE_RADIX_EXP_PREC_LT_1", () => {
    sthm(@ieee_thms.thm("IEEE_RADIX_EXP_PREC_LT_1"))
  })
  log.attempt("IEEE_MAX_IEEE_LE_0", () => sthm(@ieee_thms.thm("IEEE_MAX_IEEE_LE_0")))
  log.attempt("IEEE_MAX_IEEE_IS_IEEE", () => {
    sthm(@ieee_thms.thm("IEEE_MAX_IEEE_IS_IEEE"))
  })
  log.attempt("IEEE_ROUND_NEAR_ABS_ERR", () => {
    sthm(@ieee_thms.thm("IEEE_ROUND_NEAR_ABS_ERR"))
  })
  log.attempt("IEEE_ROUND_ZERO_ABS_ERR", () => {
    sthm(@ieee_thms.thm("IEEE_ROUND_ZERO_ABS_ERR"))
  })
  log.attempt("IEEE_ROUND_NEAR_REL_ERR", () => {
    sthm(@ieee_thms.thm("IEEE_ROUND_NEAR_REL_ERR"))
  })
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
      #|IEEE_FORMAT_SPLIT =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#=:fun(prod(num,prod(num,prod(int,int))),fun(prod(num,prod(num,prod(int,int))),bool)) (#dest_ieee_format:fun(ieee_format,prod(num,prod(num,prod(int,int)))) fmt:ieee_format)) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) (#FST:fun(prod(num,prod(num,prod(int,int))),num) (#dest_ieee_format:fun(ieee_format,prod(num,prod(num,prod(int,int)))) fmt:ieee_format))) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) (#FST:fun(prod(num,prod(int,int)),num) (#SND:fun(prod(num,prod(num,prod(int,int))),prod(num,prod(int,int))) (#dest_ieee_format:fun(ieee_format,prod(num,prod(num,prod(int,int)))) fmt:ieee_format)))) ((#,:fun(int,fun(int,prod(int,int))) (#FST:fun(prod(int,int),int) (#SND:fun(prod(num,prod(int,int)),prod(int,int)) (#SND:fun(prod(num,prod(num,prod(int,int))),prod(num,prod(int,int))) (#dest_ieee_format:fun(ieee_format,prod(num,prod(num,prod(int,int)))) fmt:ieee_format))))) (#SND:fun(prod(int,int),int) (#SND:fun(prod(num,prod(int,int)),prod(int,int)) (#SND:fun(prod(num,prod(num,prod(int,int))),prod(num,prod(int,int))) (#dest_ieee_format:fun(ieee_format,prod(num,prod(num,prod(int,int)))) fmt:ieee_format))))))))))
      #|IEEE_FORMAT_VALID_IMP_RADIX_LT_1 =  |- (#forall:fun(fun(num,bool),bool) (\r:num. (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(int,bool),bool) (\emin:int. (#forall:fun(fun(int,bool),bool) (\emax:int. ((#==>:fun(bool,fun(bool,bool)) (#is_valid_ieee_format:fun(prod(num,prod(num,prod(int,int))),bool) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) r:num) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) p:num) ((#,:fun(int,fun(int,prod(int,int))) emin:int) emax:int))))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#FST:fun(prod(num,prod(num,prod(int,int))),num) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) r:num) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) p:num) ((#,:fun(int,fun(int,prod(int,int))) emin:int) emax:int))))))))))))))
      #|IEEE_FORMAT_VALID_IMP_RADIX_EVEN =  |- (#forall:fun(fun(num,bool),bool) (\r:num. (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(int,bool),bool) (\emin:int. (#forall:fun(fun(int,bool),bool) (\emax:int. ((#==>:fun(bool,fun(bool,bool)) (#is_valid_ieee_format:fun(prod(num,prod(num,prod(int,int))),bool) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) r:num) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) p:num) ((#,:fun(int,fun(int,prod(int,int))) emin:int) emax:int))))) (#EVEN:fun(num,bool) (#FST:fun(prod(num,prod(num,prod(int,int))),num) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) r:num) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) p:num) ((#,:fun(int,fun(int,prod(int,int))) emin:int) emax:int))))))))))))))
      #|IEEE_FORMAT_VALID_IMP_PREC_LT_1 =  |- (#forall:fun(fun(num,bool),bool) (\r:num. (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(int,bool),bool) (\emin:int. (#forall:fun(fun(int,bool),bool) (\emax:int. ((#==>:fun(bool,fun(bool,bool)) (#is_valid_ieee_format:fun(prod(num,prod(num,prod(int,int))),bool) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) r:num) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) p:num) ((#,:fun(int,fun(int,prod(int,int))) emin:int) emax:int))))) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#FST:fun(prod(num,prod(int,int)),num) (#SND:fun(prod(num,prod(num,prod(int,int))),prod(num,prod(int,int))) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) r:num) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) p:num) ((#,:fun(int,fun(int,prod(int,int))) emin:int) emax:int)))))))))))))))
      #|IEEE_FORMAT_VALID_IMP_EMIN_LE_EMAX =  |- (#forall:fun(fun(num,bool),bool) (\r:num. (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(int,bool),bool) (\emin:int. (#forall:fun(fun(int,bool),bool) (\emax:int. ((#==>:fun(bool,fun(bool,bool)) (#is_valid_ieee_format:fun(prod(num,prod(num,prod(int,int))),bool) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) r:num) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) p:num) ((#,:fun(int,fun(int,prod(int,int))) emin:int) emax:int))))) ((#int_le:fun(int,fun(int,bool)) (#FST:fun(prod(int,int),int) (#SND:fun(prod(num,prod(int,int)),prod(int,int)) (#SND:fun(prod(num,prod(num,prod(int,int))),prod(num,prod(int,int))) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) r:num) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) p:num) ((#,:fun(int,fun(int,prod(int,int))) emin:int) emax:int))))))) (#SND:fun(prod(int,int),int) (#SND:fun(prod(num,prod(int,int)),prod(int,int)) (#SND:fun(prod(num,prod(num,prod(int,int))),prod(num,prod(int,int))) ((#,:fun(num,fun(prod(num,prod(int,int)),prod(num,prod(num,prod(int,int))))) r:num) ((#,:fun(num,fun(prod(int,int),prod(num,prod(int,int)))) p:num) ((#,:fun(int,fun(int,prod(int,int))) emin:int) emax:int))))))))))))))))
      #|IEEE_FORMAT_VALID =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#is_valid_ieee_format:fun(prod(num,prod(num,prod(int,int))),bool) (#dest_ieee_format:fun(ieee_format,prod(num,prod(num,prod(int,int)))) fmt:ieee_format))))
      #|IEEE_FORMAT_RADIX_LT_1 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))))
      #|IEEE_FORMAT_RADIX_LT_0 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))))
      #|IEEE_FORMAT_RADIX_NE_0 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))
      #|IEEE_FORMAT_RADIX_EVEN =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#EVEN:fun(num,bool) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))))
      #|IEEE_FORMAT_RADIX_LE_2 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))))
      #|IEEE_FORMAT_PREC_LT_1 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#ieee_p:fun(ieee_format,num) fmt:ieee_format))))
      #|IEEE_FORMAT_PREC_LE_1 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#ieee_p:fun(ieee_format,num) fmt:ieee_format))))
      #|IEEE_FORMAT_PREC_LT_0 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) (#ieee_p:fun(ieee_format,num) fmt:ieee_format))))
      #|IEEE_FORMAT_PREC_NE_0 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) (#ieee_p:fun(ieee_format,num) fmt:ieee_format)) (#NUMERAL:fun(num,num) #_0:num)))))
      #|IEEE_FORMAT_PREC_MINUS_1 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) ((#int_sub:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#ieee_p:fun(ieee_format,num) fmt:ieee_format))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|IEEE_FORMAT_PREC_IPOW_EQ_EXP =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#=:fun(real,fun(real,bool)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) ((#int_sub:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#ieee_p:fun(ieee_format,num) fmt:ieee_format))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#real_of_num:fun(num,real) ((#EXP:fun(num,fun(num,num)) (#ieee_r:fun(ieee_format,num) fmt:ieee_format)) ((#-:fun(num,fun(num,num)) (#ieee_p:fun(ieee_format,num) fmt:ieee_format)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|IEEE_FORMAT_RADIX_IPOW_LE_0 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#forall:fun(fun(int,bool),bool) (\e:int. ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) e:int))))))
      #|IEEE_FORMAT_RADIX_IPOW_LT_0 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#forall:fun(fun(int,bool),bool) (\e:int. ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) e:int))))))
      #|IEEE_FORMAT_RADIX_IPOW_NEQ_0 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#forall:fun(fun(int,bool),bool) (\e:int. (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) e:int)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|IEEE_FORMAT_RADIX_IPOW_ADD_EXP =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#forall:fun(fun(int,bool),bool) (\u:int. (#forall:fun(fun(int,bool),bool) (\v:int. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) u:int)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) v:int))) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) ((#int_add:fun(int,fun(int,int)) u:int) v:int)))))))))
      #|IEEE_FORMAT_EMIN_LE_EMAX =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#int_le:fun(int,fun(int,bool)) (#ieee_emin:fun(ieee_format,int) fmt:ieee_format)) (#ieee_emax:fun(ieee_format,int) fmt:ieee_format))))
      #|IEEE_FORMAT_TO_FFORMAT =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#fr:fun(fformat,num) (#ieee_to_fformat:fun(ieee_format,fformat) fmt:ieee_format))) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#fp:fun(fformat,num) (#ieee_to_fformat:fun(ieee_format,fformat) fmt:ieee_format))) (#ieee_p:fun(ieee_format,num) fmt:ieee_format))) ((#=:fun(int,fun(int,bool)) (#fe:fun(fformat,int) (#ieee_to_fformat:fun(ieee_format,fformat) fmt:ieee_format))) (#ieee_emin:fun(ieee_format,int) fmt:ieee_format))))))
      #|IEEE_FORMAT_TO_FLFORMAT =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#flr:fun(flformat,num) (#ieee_to_flformat:fun(ieee_format,flformat) fmt:ieee_format))) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) ((#=:fun(num,fun(num,bool)) (#flp:fun(flformat,num) (#ieee_to_flformat:fun(ieee_format,flformat) fmt:ieee_format))) (#ieee_p:fun(ieee_format,num) fmt:ieee_format)))))
      #|IEEE_FORMAT_DISJ_EXP =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(int,fun(int,bool)) (#ieee_emin:fun(ieee_format,int) fmt:ieee_format)) (#ieee_emax:fun(ieee_format,int) fmt:ieee_format))) ((#int_lt:fun(int,fun(int,bool)) (#ieee_emin:fun(ieee_format,int) fmt:ieee_format)) (#ieee_emax:fun(ieee_format,int) fmt:ieee_format)))))
      #|IEEE_RADIX_EXP_PREC_LT_1 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#EXP:fun(num,fun(num,num)) (#ieee_r:fun(ieee_format,num) fmt:ieee_format)) (#ieee_p:fun(ieee_format,num) fmt:ieee_format)))))
      #|IEEE_MAX_IEEE_LE_0 =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#max_ieee:fun(ieee_format,real) fmt:ieee_format))))
      #|IEEE_MAX_IEEE_IS_IEEE =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. ((#is_ieee:fun(ieee_format,fun(real,bool)) fmt:ieee_format) (#max_ieee:fun(ieee_format,real) fmt:ieee_format))))
      #|IEEE_ROUND_NEAR_ABS_ERR =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) x:real)) (#ieee_threshold:fun(ieee_format,real) fmt:ieee_format))) ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) ((#real_sub:fun(real,fun(real,real)) x:real) (((#ieee_round:fun(ieee_format,fun(roundmode,fun(real,real))) fmt:ieee_format) #To_near:roundmode) x:real)))) ((#real_div:fun(real,fun(real,real)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) ((#int_add:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) ((#ieee_exp:fun(ieee_format,fun(real,int)) fmt:ieee_format) x:real)) (#int_of_num:fun(num,int) (#ieee_p:fun(ieee_format,num) fmt:ieee_format)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|IEEE_ROUND_ZERO_ABS_ERR =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) x:real)) (#ieee_threshold:fun(ieee_format,real) fmt:ieee_format))) ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) ((#real_sub:fun(real,fun(real,real)) x:real) (((#ieee_round:fun(ieee_format,fun(roundmode,fun(real,real))) fmt:ieee_format) #To_zero:roundmode) x:real)))) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#ieee_r:fun(ieee_format,num) fmt:ieee_format))) ((#int_add:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) ((#ieee_exp:fun(ieee_format,fun(real,int)) fmt:ieee_format) x:real)) (#int_of_num:fun(num,int) (#ieee_p:fun(ieee_format,num) fmt:ieee_format)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|IEEE_ROUND_NEAR_REL_ERR =  |- (#forall:fun(fun(ieee_format,bool),bool) (\fmt:ieee_format. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) x:real)) (#finf:fun(fformat,real) (#ieee_to_fformat:fun(ieee_format,fformat) fmt:ieee_format)))) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) ((#real_le:fun(real,fun(real,bool)) ((#rerror:fun(real,fun(real,real)) x:real) (((#ieee_round:fun(ieee_format,fun(roundmode,fun(real,real))) fmt:ieee_format) #To_near:roundmode) x:real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|types = ieee_format/0 flformat/0 roundmode/0 fformat/0 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = ieee_eps ieee_round ieee_exp is_ieee is_ieee_ninf is_ieee_pinf ieee_threshold max_ieee ieee_to_flformat ieee_to_fformat ieee_emax ieee_emin ieee_p ieee_r dest_ieee_format mk_ieee_format is_valid_ieee_format fl_to_ninf fl_to_pinf fl_to_zero fl_to_even fl_norm_frac fl_is_closest is_greatest_m is_greatest_e fl_eps flround greatest_r greatest_m greatest_e to_fformat is_float is_frac_and_exp flp flr dest_flformat mk_flformat is_valid_flformat to_ninf to_pinf to_zero to_even is_closest fixed_preimage fixed_corr fround To_ninf To_pinf To_zero To_near _g1 _g2 _g3 _g4 _dest_roundmode _mk_roundmode lub glb is_lub is_ub is_glb is_lb fixed finf fulp is_fixed ff is_frac fe fp fr dest_fformat mk_fformat is_valid_fformat sup_int sup_num is_sup_int is_sup_num closer rerror ipow superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g5 _dest_tybit1 _mk_tybit1 mktybit0 _g6 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g7 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 336
      #|
    ),
  )
}
