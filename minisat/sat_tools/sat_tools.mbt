// Translated from upstream Minisat/sat_tools.ml; edit this file directly.

///|
/// `substringContains`
pub fn substringcontains(x1 : String, x2 : String) -> Bool raise {
  let s = x1
  let ss = x2
  let re = @lib.str_regexp_string(s)
  match (try {
    @lib.str_search_forward(re, ss, 0L)
  } catch {
    @lib.NotFound => (-1L)
    e => raise e
  }) {
    (-1L) => false
    _ => true
  }
}

///|
/// `parseSat`
pub fn parsesat(x3 : (String, String), x4 : String) -> @list.List[Int64] raise {
  let (s1, s2) = x3
  let ss = x4
  let p1 = @lib.str_search_forward(@lib.str_regexp(s1), ss, 0L)
  let t5 = Int::to_int64(@lib.string_length(ss))
  let p2 = @lib.str_search_backward(@lib.str_regexp(s2), ss, t5)
  let ss1 = @lib.str_string_before(ss, p2)
  let ss2 = @lib.str_string_after(ss1, (p1 + Int::to_int64(@lib.string_length(s1))))
  let ssl = @lib.str_split(@lib.str_regexp("[ \n\t\r]"), ss2)
  @lib.map(fn(x6 : String) -> Int64 raise {
    @lib.int64_of_string(x6)
  }, ssl)
}

///|
/// sat_command
fn step_1() -> Unit raise {
  sat_command_c.set(Ref::{ val: "undef" })
}

///|
let sat_command_c : @lib.Cell[Ref[String]] = @lib.Cell::new("sat_command")

///|
/// `sat_command`
pub fn sat_command() -> Ref[String] {
  sat_command_c.get()
}

///|
/// satdir
fn step_2() -> Unit raise {
  satdir_c.set("")
}

///|
let satdir_c : @lib.Cell[String] = @lib.Cell::new("satdir")

///|
/// `satdir`
pub fn satdir() -> String {
  satdir_c.get()
}

///|
/// `invokeSat`
pub fn invokesat(x7 : @sat_solvers.SatSolver, x8 : String?, x9 : @kernel.Term, x10 : Int64?) -> @list.List[@kernel.Term]? raise {
  let sat_solver = x7
  let fname = x8
  let t = x9
  let vc = x10
  match sat_solver {
    { name: name, url: url, executable: executable, good_exit: good_exit, notime_run: notime_run, time_run: time_run, only_true: only_true, failure_string: failure_string, start_string: start_string, end_string: end_string, .. } => {
      let var_count = match vc {
        Some(n) => n
        None => Int::to_int64(@lib.length(@basics.variables(t)))
      }
      let tmp = match fname {
        Some(fnm) => {
          @dimacs_tools.initsatvarmap(var_count)
          ignore(@dimacs_tools.termtodimacs(t))
          fnm
        }
        None => @dimacs_tools.termtodimacsfile(None, t, var_count)
      }
      let infile = (tmp + ".cnf")
      let outfile = (tmp + ("." + name))
      let ex = @lib.filename_concat(satdir(), executable)
      let run_cmd = notime_run(ex)((infile, outfile))
      let _ = {
        sat_command().val = run_cmd
        ()
      }
      let code = Int::to_int64(@lib.sys_command(run_cmd))
      let _ = if ((name == "minisat") || ((name == "minisatp") || (code == good_exit))) {
        ()
      } else {
        @pp.std_formatter.print_string(("Warning:\n Failure signalled by\n " + (run_cmd + "\n")))
      }
      let ins = @lib.open_in(outfile)
      let sat_res = @sat_common_tools.input_all(ins)
      let _ = @lib.close_in(ins)
      let result = substringcontains(failure_string, sat_res)
      if result {
        None
      } else {
        let model1 = parsesat((start_string, end_string), sat_res)
        let model2 = if only_true {
          model1.concat(@lib.map(fn(x11 : Int64) -> Int64 raise {
            let n_1 = x11
            (0L - n_1)
          }, @lib.subtract(@lib.map(fn(x12 : (@kernel.Term, Int64)) -> Int64 raise {
            x12.1
          }, @dimacs_tools.showsatvarmap(()).1), model1)))
        } else {
          model1
        }
        Some(@lib.map(@dimacs_tools.inttoliteral, model2))
      }
    }
    _ => raise @lib.MatchFailure("tscript.ml:65")
  }
}

///|
/// `satOracle`
pub fn satoracle(x13 : @sat_solvers.SatSolver, x14 : @kernel.Term) -> @kernel.Thm raise {
  let sat_solver = x13
  let t = x14
  let res = invokesat(sat_solver, None, t, None)
  match res {
    Some(l) => @drule.mk_thm(@list.List([]), @bool.mk_imp(@bool.list_mk_conj(l), t))
    None => @drule.mk_thm(@list.List([]), @bool.mk_neg(t))
  }
}

///|
/// EQT_Imp1
fn step_3() -> Unit raise {
  eqt_imp1_c.set(@class.taut(@term_syntax.parse_term("∀ b : Bool, b → b == true")))
}

///|
let eqt_imp1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQT_Imp1")

///|
/// `EQT_Imp1`
pub fn eqt_imp1() -> @kernel.Thm {
  eqt_imp1_c.get()
}

///|
/// EQF_Imp1
fn step_4() -> Unit raise {
  eqf_imp1_c.set(@class.taut(@term_syntax.parse_term("∀ b : Bool, !b → b == false")))
}

///|
let eqf_imp1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQF_Imp1")

///|
/// `EQF_Imp1`
pub fn eqf_imp1() -> @kernel.Thm {
  eqf_imp1_c.get()
}

///|
/// EQT_Imp2
fn step_5() -> Unit raise {
  eqt_imp2_c.set(@class.taut(@term_syntax.parse_term("∀ b : Bool, b == true → b")))
}

///|
let eqt_imp2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQT_Imp2")

///|
/// `EQT_Imp2`
pub fn eqt_imp2() -> @kernel.Thm {
  eqt_imp2_c.get()
}

///|
/// `exception Sat_check_error`
pub(all) suberror Sat_check_error {
  Sat_check_error
}

///|
/// `satCheck`
pub fn satcheck(x15 : @list.List[@kernel.Term], x16 : @kernel.Term) -> @kernel.Thm raise {
  let model = x15
  let t = x16
  try {
    let mtm = @bool.list_mk_conj(model)
    let th1 = @kernel.assume_rule(mtm)
    let thl = @lib.map(fn(x17 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x17
      if @basics.is_neg(@kernel.concl(th)) {
        @bool.mp(@bool.spec(@basics.dest_neg(@kernel.concl(th)), eqf_imp1()), th)
      } else {
        @bool.mp(@bool.spec(@kernel.concl(th), eqt_imp1()), th)
      }
    }, @bool.conjuncts_rule(th1))
    let th3 = @equal.subs_conv(thl)(t)
    let th4 = @equal.conv_rule(@equal.rand_conv(@simp.rewrite_conv(@list.List([]))), th3)
    let th5 = @bool.mp(@bool.spec(t, eqt_imp2()), th4)
    @bool.disch(mtm, th5)
  } catch {
    @lib.Break => raise @lib.Break
    _ => raise Sat_check_error::Sat_check_error
  }
}

///|
/// `exception Sat_prove_error`
pub(all) suberror Sat_prove_error {
  Sat_prove_error
}

///|
/// `satProve`
pub fn satprove(x18 : @sat_solvers.SatSolver, x19 : @kernel.Term) -> @kernel.Thm raise {
  let sat_solver = x18
  let t = x19
  match invokesat(sat_solver, None, t, None) {
    Some(model) => satcheck(model, t)
    None => raise Sat_prove_error::Sat_prove_error
  }
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
}
