// Translated from upstream Formal_ineqs/misc/report.hl; edit this file directly.

///|
/// `exception Fatal`
pub(all) suberror Fatal {
  Fatal
}

///|
/// Nearest integer (`%.0f`, ties to even) for `time_string`.
fn format_seconds(x : Double) -> String {
  if x.is_nan() {
    return "nan"
  }
  if x.is_inf() {
    return if x > 0.0 { "inf" } else { "-inf" }
  }
  let neg = x < 0.0
  let a = x.abs()
  let f = a.floor()
  let d = a - f
  let r = if d > 0.5 || (d == 0.5 && f % 2.0 == 1.0) { f + 1.0 } else { f }
  let digits = if r < 9.0e18 { r.to_int64().to_string() } else { r.to_string() }
  if neg {
    "-" + digits
  } else {
    digits
  }
}

///|
/// `time_string`
pub fn time_string(x1 : Unit) -> String {
  let _ = x1
  (("time(" + format_seconds({
    (@lib.cpu_time.val)()
  })) + ")")
}

///|
let get_error_count_c : @lib.Cell[(Unit) -> Int64] = @lib.Cell::new("get_error_count")

///|
/// `get_error_count`
pub fn get_error_count(x : Unit) -> Int64 {
  (get_error_count_c.get())(x)
}

///|
let reset_error_count_c : @lib.Cell[(Unit) -> Unit] = @lib.Cell::new("reset_error_count")

///|
/// `reset_error_count`
pub fn reset_error_count(x : Unit) -> Unit {
  (reset_error_count_c.get())(x)
}

///|
let inc_error_count_c : @lib.Cell[(Unit) -> Unit] = @lib.Cell::new("inc_error_count")

///|
/// `inc_error_count`
pub fn inc_error_count(x : Unit) -> Unit {
  (inc_error_count_c.get())(x)
}

///|
/// get_error_count, reset_error_count, inc_error_count
fn step_1() -> Unit {
  let error_count = Ref::{ val: 0L }
  let (get_error_count, reset_error_count, inc_error_count) = (fn(x2 : Unit) -> Int64 {
    let _ = x2
    error_count.val
  }, fn(x3 : Unit) -> Unit {
    let _ = x3
    {
      error_count.val = 0L
      ()
    }
  }, fn(x4 : Unit) -> Unit {
    let _ = x4
    {
      error_count.val = (error_count.val + 1L)
      ()
    }
  })
  get_error_count_c.set(get_error_count)
  reset_error_count_c.set(reset_error_count)
  inc_error_count_c.set(inc_error_count)
}

///|
let get_corner_count_c : @lib.Cell[(Unit) -> Int64] = @lib.Cell::new("get_corner_count")

///|
/// `get_corner_count`
pub fn get_corner_count(x : Unit) -> Int64 {
  (get_corner_count_c.get())(x)
}

///|
let reset_corner_count_c : @lib.Cell[(Unit) -> Unit] = @lib.Cell::new("reset_corner_count")

///|
/// `reset_corner_count`
pub fn reset_corner_count(x : Unit) -> Unit {
  (reset_corner_count_c.get())(x)
}

///|
let inc_corner_count_c : @lib.Cell[(Unit) -> Unit] = @lib.Cell::new("inc_corner_count")

///|
/// `inc_corner_count`
pub fn inc_corner_count(x : Unit) -> Unit {
  (inc_corner_count_c.get())(x)
}

///|
/// get_corner_count, reset_corner_count, inc_corner_count
fn step_2() -> Unit {
  let corner_count = Ref::{ val: 0L }
  let (get_corner_count, reset_corner_count, inc_corner_count) = (fn(x5 : Unit) -> Int64 {
    let _ = x5
    corner_count.val
  }, fn(x6 : Unit) -> Unit {
    let _ = x6
    {
      corner_count.val = 0L
      ()
    }
  }, fn(x7 : Unit) -> Unit {
    let _ = x7
    {
      corner_count.val = (corner_count.val + 1L)
      ()
    }
  })
  get_corner_count_c.set(get_corner_count)
  reset_corner_count_c.set(reset_corner_count)
  inc_corner_count_c.set(inc_corner_count)
}

///|
/// `diagnostic_string`
pub fn diagnostic_string(x8 : Unit) -> String {
  let _ = x8
  let d = get_error_count(())
  if (d > 0L) {
    (("(errors " + Int64::to_string(get_error_count(()))) + ")")
  } else {
    "(no errors)"
  }
}

///|
/// `report`
pub fn report(x9 : String) -> Unit {
  let s = x9
  @pp.std_formatter.print_string(s)
  {
    @pp.std_formatter.print_newline()
  }
  {
    @pp.std_formatter.print_flush()
  }
}

///|
/// `report_timed`
pub fn report_timed(x10 : String) -> Unit {
  let s = x10
  report((s + (" " + time_string(()))))
}

///|
/// report_error
fn step_3() -> Unit {
  let error_max = 25L
  report_error_c.set(fn(x11 : String) -> Unit raise {
    let s = x11
    let ec = get_error_count(())
    inc_error_count(())
    report_timed(((("error(" + Int64::to_string(ec)) + ") --\n") + s))
    ignore(((get_error_count(()) < error_max) || @lib.raise_error(Fatal::Fatal)))
  })
}

///|
let report_error_c : @lib.Cell[(String) -> Unit raise] = @lib.Cell::new("report_error")

///|
/// `report_error`
pub fn report_error(x : String) -> Unit raise {
  (report_error_c.get())(x)
}

///|
/// `report_fatal`
pub fn[TA] report_fatal(x12 : String) -> TA raise {
  let s = x12
  inc_error_count(())
  report_timed(("error --\n" + s))
  raise Fatal::Fatal
}

///|
fn load_steps() -> Unit {
  step_1()
  step_2()
  step_3()
}
