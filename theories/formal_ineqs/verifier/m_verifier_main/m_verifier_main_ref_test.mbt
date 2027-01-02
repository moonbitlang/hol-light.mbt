// Load-safety and verifier behaviour test for Formal_ineqs/verifier/m_verifier_main.ml.

///|
using @testkit {sthm}

///|
test "Formal_ineqs/verifier/m_verifier_main loads safely and verifies inequalities" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/verifier/m_verifier_main",
    () => @m_verifier_main.load(),
    deps=() => {
      @informal_search.load()
      @m_verifier.load()
      @m_verifier_build.load()
      @m_taylor_arith2.load()
      @misc_vars.load()
      @certificate.load()
      @informal_verifier.load()
    },
  )
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  let tm = @term_syntax.parse_term
  // the verifier at work: upstream's examples.hl (test1) and the one in
  // make.ml; without its progress reports, which have times in them
  @verifier_options.info_print_level().val = 0L
  log.attempt("verify sqrt(pi)", () => {
    sthm(
      @m_verifier_main.verify_ineq(@m_verifier_main.default_params())(5L)(
        tm("sqrt(pi) < DECIMAL(1773, 1000)"),
      ).0,
    )
  })
  log.attempt("verify polynomial", () => {
    sthm(
      @m_verifier_main.verify_ineq(@m_verifier_main.default_params())(5L)(
        tm(
          "-real_of_num(1) / sqrt(real_of_num(3)) <= (x : Real) && x <= sqrt(real_of_num(2)) && -sqrt(pi) <= (y : Real) && y <= real_of_num(1) → pow(x, 2) * y - x * pow(y, 4) + (pow(y, 6) - real_of_num(7) + pow(x, 4)) > -DECIMAL(717995, 100000)",
        ),
      ).0,
    )
  })
  @testkit.check_axioms()
  inspect(
    log.contents_theory(),
    content=(
      #|verify sqrt(pi) =  |- ((#real_lt:fun(real,fun(real,bool)) (#sqrt:fun(real,real) #pi:real)) ((#DECIMAL:fun(num,fun(num,real)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))
      #|verify polynomial =  |- (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\x:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) ((#real_div:fun(real,fun(real,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#sqrt:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) x:real)) ((#real_le:fun(real,fun(real,bool)) x:real) (#sqrt:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_neg:fun(real,real) (#sqrt:fun(real,real) #pi:real))) y:real)) ((#real_le:fun(real,fun(real,bool)) y:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#real_gt:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) x:real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) y:real)) ((#real_mul:fun(real,fun(real,real)) x:real) ((#real_pow:fun(real,fun(num,real)) y:real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#real_add:fun(real,fun(real,real)) ((#real_sub:fun(real,fun(real,real)) ((#real_pow:fun(real,fun(num,real)) y:real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#real_pow:fun(real,fun(num,real)) x:real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) (#real_neg:fun(real,real) ((#DECIMAL:fun(num,fun(num,real)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))))))))
      #|
    ),
  )
}
