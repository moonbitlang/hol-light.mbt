// Translated from upstream Minisat/sat_solvers.ml; edit this file directly.

///|
/// `sat_solver`
pub(all) struct SatSolver {
  name : String
  url : String
  executable : String
  good_exit : Int64
  notime_run : (String) -> (((String, String)) -> String raise) raise
  time_run : (String) -> ((((String, String), Int64)) -> String raise) raise
  only_true : Bool
  failure_string : String
  start_string : String
  end_string : String
}

///|
/// zchaff
fn step_1() -> Unit {
  zchaff_c.set(SatSolver::{ name: "zchaff", url: "http://www.ee.princeton.edu/~chaff/zchaff/zchaff.2001.2.17.linux.gz", executable: "zchaff", good_exit: 0L, notime_run: fn(x1 : String) -> (((String, String)) -> String raise) {
    let ex = x1
    fn(x2 : (String, String)) -> String {
      let (infile, outfile) = x2
      let t3 = ("> " + @lib.filename_concat(@lib.temp_path.val, "zc2mso_trace"))
      (ex + (" " + (infile + (" > " + (outfile + ("; zc2mso " + (infile + (" -m " + (outfile + (".proof -z " + (@lib.filename_concat(@lib.temp_path.val, "resolve_trace") + t3)))))))))))
    }
  }, time_run: fn(x4 : String) -> ((((String, String), Int64)) -> String raise) {
    let ex_1 = x4
    fn(x5 : ((String, String), Int64)) -> String {
      let ((infile_1, outfile_1), time) = x5
      let t6 = (" > " + outfile_1)
      (ex_1 + (" " + (infile_1 + (" " + (Int64::to_string(time) + t6)))))
    }
  }, only_true: false, failure_string: "UNSAT", start_string: "Instance Satisfiable", end_string: "Random Seed Used" })
}

///|
let zchaff_c : @lib.Cell[SatSolver] = @lib.Cell::new("zchaff")

///|
/// `zchaff`
pub fn zchaff() -> SatSolver {
  zchaff_c.get()
}

///|
/// minisat
fn step_2() -> Unit {
  minisat_c.set(SatSolver::{ name: "minisat", url: "http://www.cs.chalmers.se/Cs/Research/FormalMethods/MiniSat/cgi/MiniSat_v1.13_linux.cgi", executable: "minisat", good_exit: 10L, notime_run: fn(x7 : String) -> (((String, String)) -> String raise) {
    let ex = x7
    fn(x8 : (String, String)) -> String {
      let (infile, outfile) = x8
      (ex + (" -r " + (outfile + (" " + (infile + (" > " + (outfile + ".stats")))))))
    }
  }, time_run: fn(x9 : String) -> ((((String, String), Int64)) -> String raise) {
    let ex_1 = x9
    fn(x10 : ((String, String), Int64)) -> String {
      let ((infile_1, outfile_1), time) = x10
      let t11 = (" > " + outfile_1)
      (ex_1 + (" " + (infile_1 + (" " + (Int64::to_string(time) + t11)))))
    }
  }, only_true: false, failure_string: "UNSAT", start_string: "v", end_string: "0" })
}

///|
let minisat_c : @lib.Cell[SatSolver] = @lib.Cell::new("minisat")

///|
/// `minisat`
pub fn minisat() -> SatSolver {
  minisat_c.get()
}

///|
/// minisatp
fn step_3() -> Unit {
  minisatp_c.set(SatSolver::{ name: "minisatp", url: "http://www.cs.chalmers.se/Cs/Research/FormalMethods/MiniSat/cgi/MiniSat_v1.13_linux.cgi", executable: match "Unix" {
    "Win32" | "Cygwin" => "minisat.exe"
    _ => "minisat"
  }, good_exit: 10L, notime_run: fn(x12 : String) -> (((String, String)) -> String raise) {
    let ex = x12
    fn(x13 : (String, String)) -> String {
      let (infile, outfile) = x13
      (ex + (" -r " + (outfile + (" -p " + (outfile + (".proof " + (infile + (" > " + (outfile + ".stats")))))))))
    }
  }, time_run: fn(x14 : String) -> ((((String, String), Int64)) -> String raise) {
    let ex_1 = x14
    fn(x15 : ((String, String), Int64)) -> String {
      let ((infile_1, outfile_1), time) = x15
      let t16 = (" > " + outfile_1)
      (ex_1 + (" " + (infile_1 + (" " + (Int64::to_string(time) + t16)))))
    }
  }, only_true: false, failure_string: "UNSAT", start_string: "SAT", end_string: "0" })
}

///|
let minisatp_c : @lib.Cell[SatSolver] = @lib.Cell::new("minisatp")

///|
/// `minisatp`
pub fn minisatp() -> SatSolver {
  minisatp_c.get()
}

///|
fn load_steps() -> Unit {
  step_1()
  step_2()
  step_3()
}
