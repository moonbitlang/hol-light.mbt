// Load-fidelity test for EC/family25519.ml: replays tools/ocaml_ref/EC_family25519_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "EC/family25519 matches EC/family25519.ml" {
  @testkit.force_prove("EC/family25519")
  @family25519.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("c_25519", () => sthm(@family25519.thm("c_25519")))
  log.attempt("curve25519_of_edwards25519", () => {
    sthm(@family25519.thm("curve25519_of_edwards25519"))
  })
  log.attempt("edwards25519_of_curve25519", () => {
    sthm(@family25519.thm("edwards25519_of_curve25519"))
  })
  log.attempt("MCURVE_OF_ECURVE_25519", () => {
    sthm(@family25519.thm("MCURVE_OF_ECURVE_25519"))
  })
  log.attempt("GROUP_ISOMORPHISMS_EDWARDS25519_CURVE25519", () => {
    sthm(@family25519.thm("GROUP_ISOMORPHISMS_EDWARDS25519_CURVE25519"))
  })
  log.attempt("ISOMORPHIC_GROUPS_EDWARDS25519_CURVE25519", () => {
    sthm(@family25519.thm("ISOMORPHIC_GROUPS_EDWARDS25519_CURVE25519"))
  })
  log.attempt("ISOMORPHIC_GROUPS_CURVE25519_EDWARDS25519", () => {
    sthm(@family25519.thm("ISOMORPHIC_GROUPS_CURVE25519_EDWARDS25519"))
  })
  log.attempt("CURVE25519_OF_EDWARDS25519_E25519", () => {
    sthm(@family25519.thm("CURVE25519_OF_EDWARDS25519_E25519"))
  })
  log.attempt("CURVE25519_OF_EDWARDS25519_EE25519", () => {
    sthm(@family25519.thm("CURVE25519_OF_EDWARDS25519_EE25519"))
  })
  log.attempt("EDWARDS25519_OF_CURVE25519_C25519", () => {
    sthm(@family25519.thm("EDWARDS25519_OF_CURVE25519_C25519"))
  })
  log.attempt("EDWARDS25519_OF_CURVE25519_CC25519", () => {
    sthm(@family25519.thm("EDWARDS25519_OF_CURVE25519_CC25519"))
  })
  log.attempt("wei25519_of_curve25519", () => {
    sthm(@family25519.thm("wei25519_of_curve25519"))
  })
  log.attempt("curve25519_of_wei25519", () => {
    sthm(@family25519.thm("curve25519_of_wei25519"))
  })
  log.attempt("WCURVE_OF_MCURVE_25519", () => {
    sthm(@family25519.thm("WCURVE_OF_MCURVE_25519"))
  })
  log.attempt("GROUP_ISOMORPHISMS_CURVE25519_WEI25519", () => {
    sthm(@family25519.thm("GROUP_ISOMORPHISMS_CURVE25519_WEI25519"))
  })
  log.attempt("ISOMORPHIC_GROUPS_CURVE25519_WEI25519", () => {
    sthm(@family25519.thm("ISOMORPHIC_GROUPS_CURVE25519_WEI25519"))
  })
  log.attempt("ISOMORPHIC_GROUPS_WEI25519_CURVE25519", () => {
    sthm(@family25519.thm("ISOMORPHIC_GROUPS_WEI25519_CURVE25519"))
  })
  log.attempt("WEI25519_OF_CURVE25519_C25519", () => {
    sthm(@family25519.thm("WEI25519_OF_CURVE25519_C25519"))
  })
  log.attempt("WEI25519_OF_CURVE25519_CC25519", () => {
    sthm(@family25519.thm("WEI25519_OF_CURVE25519_CC25519"))
  })
  log.attempt("CURVE25519_OF_WEI25519_G25519", () => {
    sthm(@family25519.thm("CURVE25519_OF_WEI25519_G25519"))
  })
  log.attempt("CURVE25519_OF_WEI25519_GG25519", () => {
    sthm(@family25519.thm("CURVE25519_OF_WEI25519_GG25519"))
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
      #|c_25519 =  |- ((#=:fun(num,fun(num,bool)) #c_25519:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      #|curve25519_of_edwards25519 =  |- ((#=:fun(fun(prod(int,int),option(prod(int,int))),fun(fun(prod(int,int),option(prod(int,int))),bool)) #curve25519_of_edwards25519:fun(prod(int,int),option(prod(int,int)))) ((#montgomery_of_edwards:fun(ring(int),fun(int,fun(prod(int,int),option(prod(int,int))))) (#integer_mod_ring:fun(num,ring(int)) #p_25519:num)) (#int_of_num:fun(num,int) #c_25519:num)))
      #|edwards25519_of_curve25519 =  |- ((#=:fun(fun(option(prod(int,int)),prod(int,int)),fun(fun(option(prod(int,int)),prod(int,int)),bool)) #edwards25519_of_curve25519:fun(option(prod(int,int)),prod(int,int))) ((#edwards_of_montgomery:fun(ring(int),fun(int,fun(option(prod(int,int)),prod(int,int)))) (#integer_mod_ring:fun(num,ring(int)) #p_25519:num)) (#int_of_num:fun(num,int) #c_25519:num)))
      #|MCURVE_OF_ECURVE_25519 =  |- ((#=:fun(prod(ring(int),prod(int,int)),fun(prod(ring(int),prod(int,int)),bool)) ((#mcurve_of_ecurve:fun(prod(ring(int),prod(int,int)),fun(int,prod(ring(int),prod(int,int)))) ((#,:fun(ring(int),fun(prod(int,int),prod(ring(int),prod(int,int)))) (#integer_mod_ring:fun(num,ring(int)) #p_25519:num)) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) #e_25519:num)) (#int_of_num:fun(num,int) #d_25519:num)))) (#int_of_num:fun(num,int) #c_25519:num))) ((#,:fun(ring(int),fun(prod(int,int),prod(ring(int),prod(int,int)))) (#integer_mod_ring:fun(num,ring(int)) #p_25519:num)) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) #A_25519:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|GROUP_ISOMORPHISMS_EDWARDS25519_CURVE25519 =  |- ((#group_isomorphisms:fun(prod(group(prod(int,int)),group(option(prod(int,int)))),fun(prod(fun(prod(int,int),option(prod(int,int))),fun(option(prod(int,int)),prod(int,int))),bool)) ((#,:fun(group(prod(int,int)),fun(group(option(prod(int,int))),prod(group(prod(int,int)),group(option(prod(int,int)))))) #edwards25519_group:group(prod(int,int))) #curve25519_group:group(option(prod(int,int))))) ((#,:fun(fun(prod(int,int),option(prod(int,int))),fun(fun(option(prod(int,int)),prod(int,int)),prod(fun(prod(int,int),option(prod(int,int))),fun(option(prod(int,int)),prod(int,int))))) #curve25519_of_edwards25519:fun(prod(int,int),option(prod(int,int)))) #edwards25519_of_curve25519:fun(option(prod(int,int)),prod(int,int))))
      #|ISOMORPHIC_GROUPS_EDWARDS25519_CURVE25519 =  |- ((#isomorphic_group:fun(group(prod(int,int)),fun(group(option(prod(int,int))),bool)) #edwards25519_group:group(prod(int,int))) #curve25519_group:group(option(prod(int,int))))
      #|ISOMORPHIC_GROUPS_CURVE25519_EDWARDS25519 =  |- ((#isomorphic_group:fun(group(option(prod(int,int))),fun(group(prod(int,int)),bool)) #curve25519_group:group(option(prod(int,int)))) #edwards25519_group:group(prod(int,int)))
      #|CURVE25519_OF_EDWARDS25519_E25519 =  |- ((#=:fun(option(prod(int,int)),fun(option(prod(int,int)),bool)) (#curve25519_of_edwards25519:fun(prod(int,int),option(prod(int,int))) #E_25519:prod(int,int))) #C_25519:option(prod(int,int)))
      #|CURVE25519_OF_EDWARDS25519_EE25519 =  |- ((#=:fun(option(prod(int,int)),fun(option(prod(int,int)),bool)) (#curve25519_of_edwards25519:fun(prod(int,int),option(prod(int,int))) #EE_25519:prod(int,int))) #CC_25519:option(prod(int,int)))
      #|EDWARDS25519_OF_CURVE25519_C25519 =  |- ((#=:fun(prod(int,int),fun(prod(int,int),bool)) (#edwards25519_of_curve25519:fun(option(prod(int,int)),prod(int,int)) #C_25519:option(prod(int,int)))) #E_25519:prod(int,int))
      #|EDWARDS25519_OF_CURVE25519_CC25519 =  |- ((#=:fun(prod(int,int),fun(prod(int,int),bool)) (#edwards25519_of_curve25519:fun(option(prod(int,int)),prod(int,int)) #CC_25519:option(prod(int,int)))) #EE_25519:prod(int,int))
      #|wei25519_of_curve25519 =  |- ((#=:fun(fun(option(prod(int,int)),option(prod(int,int))),fun(fun(option(prod(int,int)),option(prod(int,int))),bool)) #wei25519_of_curve25519:fun(option(prod(int,int)),option(prod(int,int)))) (#weierstrass_of_montgomery:fun(prod(ring(int),prod(int,int)),fun(option(prod(int,int)),option(prod(int,int)))) ((#,:fun(ring(int),fun(prod(int,int),prod(ring(int),prod(int,int)))) (#integer_mod_ring:fun(num,ring(int)) #p_25519:num)) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) #A_25519:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|curve25519_of_wei25519 =  |- ((#=:fun(fun(option(prod(int,int)),option(prod(int,int))),fun(fun(option(prod(int,int)),option(prod(int,int))),bool)) #curve25519_of_wei25519:fun(option(prod(int,int)),option(prod(int,int)))) (#montgomery_of_weierstrass:fun(prod(ring(int),prod(int,int)),fun(option(prod(int,int)),option(prod(int,int)))) ((#,:fun(ring(int),fun(prod(int,int),prod(ring(int),prod(int,int)))) (#integer_mod_ring:fun(num,ring(int)) #p_25519:num)) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) #A_25519:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|WCURVE_OF_MCURVE_25519 =  |- ((#=:fun(prod(ring(int),prod(int,int)),fun(prod(ring(int),prod(int,int)),bool)) (#wcurve_of_mcurve:fun(prod(ring(int),prod(int,int)),prod(ring(int),prod(int,int))) ((#,:fun(ring(int),fun(prod(int,int),prod(ring(int),prod(int,int)))) (#integer_mod_ring:fun(num,ring(int)) #p_25519:num)) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) #A_25519:num)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#,:fun(ring(int),fun(prod(int,int),prod(ring(int),prod(int,int)))) (#integer_mod_ring:fun(num,ring(int)) #p_25519:num)) ((#,:fun(int,fun(int,prod(int,int))) (#int_of_num:fun(num,int) #a_25519:num)) (#int_of_num:fun(num,int) #b_25519:num))))
      #|GROUP_ISOMORPHISMS_CURVE25519_WEI25519 =  |- ((#group_isomorphisms:fun(prod(group(option(prod(int,int))),group(option(prod(int,int)))),fun(prod(fun(option(prod(int,int)),option(prod(int,int))),fun(option(prod(int,int)),option(prod(int,int)))),bool)) ((#,:fun(group(option(prod(int,int))),fun(group(option(prod(int,int))),prod(group(option(prod(int,int))),group(option(prod(int,int)))))) #curve25519_group:group(option(prod(int,int)))) #wei25519_group:group(option(prod(int,int))))) ((#,:fun(fun(option(prod(int,int)),option(prod(int,int))),fun(fun(option(prod(int,int)),option(prod(int,int))),prod(fun(option(prod(int,int)),option(prod(int,int))),fun(option(prod(int,int)),option(prod(int,int)))))) #wei25519_of_curve25519:fun(option(prod(int,int)),option(prod(int,int)))) #curve25519_of_wei25519:fun(option(prod(int,int)),option(prod(int,int)))))
      #|ISOMORPHIC_GROUPS_CURVE25519_WEI25519 =  |- ((#isomorphic_group:fun(group(option(prod(int,int))),fun(group(option(prod(int,int))),bool)) #curve25519_group:group(option(prod(int,int)))) #wei25519_group:group(option(prod(int,int))))
      #|ISOMORPHIC_GROUPS_WEI25519_CURVE25519 =  |- ((#isomorphic_group:fun(group(option(prod(int,int))),fun(group(option(prod(int,int))),bool)) #wei25519_group:group(option(prod(int,int)))) #curve25519_group:group(option(prod(int,int))))
      #|WEI25519_OF_CURVE25519_C25519 =  |- ((#=:fun(option(prod(int,int)),fun(option(prod(int,int)),bool)) (#wei25519_of_curve25519:fun(option(prod(int,int)),option(prod(int,int))) #C_25519:option(prod(int,int)))) #G_25519:option(prod(int,int)))
      #|WEI25519_OF_CURVE25519_CC25519 =  |- ((#=:fun(option(prod(int,int)),fun(option(prod(int,int)),bool)) (#wei25519_of_curve25519:fun(option(prod(int,int)),option(prod(int,int))) #CC_25519:option(prod(int,int)))) #GG_25519:option(prod(int,int)))
      #|CURVE25519_OF_WEI25519_G25519 =  |- ((#=:fun(option(prod(int,int)),fun(option(prod(int,int)),bool)) (#curve25519_of_wei25519:fun(option(prod(int,int)),option(prod(int,int))) #G_25519:option(prod(int,int)))) #C_25519:option(prod(int,int)))
      #|CURVE25519_OF_WEI25519_GG25519 =  |- ((#=:fun(option(prod(int,int)),fun(option(prod(int,int)),bool)) (#curve25519_of_wei25519:fun(option(prod(int,int)),option(prod(int,int))) #GG_25519:option(prod(int,int)))) #CC_25519:option(prod(int,int)))
      #|types = ring/1 group/1 frag/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = curve25519_of_wei25519 wei25519_of_curve25519 edwards25519_of_curve25519 curve25519_of_edwards25519 c_25519 wei25519_group GG_25519 G_25519 b_25519 a_25519 curve25519_group curve25519 CC_25519 C_25519 B_25519 A_25519 edwards25519_group edwards25519 EE_25519 E_25519 d_25519 e_25519 n_25519 p_25519 montgomery_of_weierstrass weierstrass_of_montgomery wcurve_of_mcurve weierstrass_quady weierstrass_triplex weierstrass_group weierstrass_nonsingular weierstrass_add weierstrass_neg weierstrass_curve weierstrass_point edwards_of_montgomery ecurve_of_mcurve montgomery_of_edwards mcurve_of_ecurve montgomery_strongly_nonsingular montgomery_group montgomery_add montgomery_neg montgomery_nonsingular montgomery_curve montgomery_point edwards_group edwards_add edwards_neg edwards_0 edwards_nonsingular edwards_curve edwards_point ring_order poly_deriv poly_recip monic poly_rem poly_div poly_eval poly_evaluate poly_deg coeff monomial_lt monomial_le poly_reindex poly_extend poly_pow poly_ring powser_ring poly_var poly_mul poly_sub poly_add poly_neg poly_1 poly_0 poly_const poly_vars ring_polynomial ring_powerseries monomial monomial_deg monomial_vars monomial_var monomial_divides monomial_restrict monomial_div monomial_mul monomial_1 real_ring integer_mod_ring integer_ring bool_ring vnregular_ring local_ring boolean_ring bezout_ring ring_gcd euclidean_ring UFD radical noetherian_ring PID maximal_ideal prime_ideal finitely_generated_ideal principal_ideal proper_ideal fraction_ring ring_fractionate ring_localization ring_localequiv ring_multsys ring_squarefree ring_irreducible ring_prime quotient_ring ring_coset product_ring prod_ring ring_image ring_kernel isomorphic_ring ring_automorphism ring_isomorphism ring_isomorphisms ring_endomorphism ring_epimorphism ring_monomorphism ring_homomorphism field integral_domain ideal_generated ring_setmul ring_setadd ring_setneg ring_ideal subring_generated subring_of ring_div ring_inv ring_coprime ring_associates ring_unit ring_nilpotent ring_regular ring_zerodivisor ring_divides ring_product ring_sum ring_pow ring_char ring_of_int ring_of_num singleton_ring trivial_ring ring_sub ring_mul ring_add ring_neg ring_1 ring_0 ring_carrier ring_operations ring short_exact_sequence group_exactness solvable_group free_abelian_group pgroup integer_mod_group integer_group finitely_generated_group cyclic_group group_element_order trivial_homomorphism group_image group_kernel quotient_group group_normalizer group_centralizer group_conjugate normal_subgroup_of left_coset right_coset group_orbit group_stabilizer group_action group_setmul group_setinv isomorphic_group group_automorphism group_isomorphism group_isomorphisms group_endomorphism group_epimorphism group_monomorphism group_homomorphism sum_group product_group prod_group subgroup_generated subgroup_of group_conjugation group_sum group_product group_nmul group_add group_neg abelian_group group_zpow group_pow group_div opposite_group trivial_group singleton_group group_mul group_inv group_id group_carrier group_operations group ^_c *_c +_c ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld frag_extend frag_sub frag_add frag_cmul frag_neg frag_of frag_0 frag_support dest_frag mk_frag mobius real_multiplicative tau sigma multiplicative binom int_prime primefact order phi squarefree inverse_mod index ITER superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 520
      #|
    ),
  )
}
