// Translated from upstream Formal_ineqs/tests/log.hl; edit this file directly.

///|
/// `get_dir`
pub fn get_dir(x1 : String) -> String {
  let dir_name = x1
  let _ = if @lib.sys_file_exists(dir_name) {
    ()
  } else {
    @lib.unix_mkdir(dir_name, 511L)
  }
  dir_name
}

///|
let open_log_c : @lib.Cell[(String) -> Unit raise] = @lib.Cell::new("open_log")

///|
/// `open_log`
pub fn open_log(x : String) -> Unit raise {
  (open_log_c.get())(x)
}

///|
let close_log_c : @lib.Cell[(String) -> Unit raise] = @lib.Cell::new("close_log")

///|
/// `close_log`
pub fn close_log(x : String) -> Unit raise {
  (close_log_c.get())(x)
}

///|
let close_all_logs_c : @lib.Cell[(Unit) -> Unit raise] = @lib.Cell::new("close_all_logs")

///|
/// `close_all_logs`
pub fn close_all_logs(x : Unit) -> Unit raise {
  (close_all_logs_c.get())(x)
}

///|
let append_to_log_c : @lib.Cell[(String) -> ((String) -> Unit raise) raise] = @lib.Cell::new("append_to_log")

///|
/// `append_to_log`
pub fn append_to_log(x : String) -> ((String) -> Unit raise) raise {
  (append_to_log_c.get())(x)
}

///|
let log_fmt_c : @lib.Cell[(String) -> @pp.Formatter? raise] = @lib.Cell::new("log_fmt")

///|
/// `log_fmt`
pub fn log_fmt(x : String) -> @pp.Formatter? raise {
  (log_fmt_c.get())(x)
}

///|
/// open_log, close_log, close_all_logs, append_to_log, log_fmt
fn step_1() -> Unit {
  let logs = Ref::{ val: @list.List([]) }
  let log_for_name : (String) -> (@lib.OutChannel, @pp.Formatter)? raise = fn(x2 : String) -> (@lib.OutChannel, @pp.Formatter)? raise {
    let name = x2
    try {
      Some(@lib.assoc(name, logs.val))
    } catch {
      Failure(_) => None
      e => raise e
    }
  }
  let add_log : (String) -> (((@lib.OutChannel, @pp.Formatter)) -> Unit raise) raise = fn(x3 : String) -> (((@lib.OutChannel, @pp.Formatter)) -> Unit raise) {
    let name_1 = x3
    fn(x4 : (@lib.OutChannel, @pp.Formatter)) -> Unit {
      let (c, fmt) = x4
      {
        logs.val = (logs.val).prepend((name_1, (c, fmt)))
        ()
      }
    }
  }
  let delete_log : (String) -> Unit raise = fn(x5 : String) -> Unit {
    let name_2 = x5
    {
      logs.val = @lib.filter(fn(x6 : (String, (@lib.OutChannel, @pp.Formatter))) -> Bool {
        let (n, _) = x6
        (n != name_2)
      }, logs.val)
      ()
    }
  }
  let close_log : (String) -> Unit raise = fn(x7 : String) -> Unit raise {
    let name_3 = x7
    match log_for_name(name_3) {
      None => ()
      Some((c_1, _)) => {
        @lib.close_out(c_1)
        delete_log(name_3)
      }
    }
  }
  let close_all_logs : (Unit) -> Unit raise = fn(x8 : Unit) -> Unit raise {
    let _ = x8
    let names = @lib.map(fn(x9 : (String, (@lib.OutChannel, @pp.Formatter))) -> String {
      x9.0
    }, logs.val)
    let _ = @lib.map(close_log, names)
    ()
  }
  let open_log : (String) -> Unit raise = fn(x10 : String) -> Unit raise {
    let name_4 = x10
    match log_for_name(name_4) {
      Some(_) => ()
      None => {
        let _ = get_dir("log")
        let log_name = @lib.filename_concat("log", (@lib.filename_basename(name_4) + ".log"))
        let c_2 = @lib.open_out(log_name)
        let fmt_1 = @printer.formatter_of_out_channel(c_2)
        add_log(name_4)((c_2, fmt_1))
      }
    }
  }
  let append_to_log : (String) -> ((String) -> Unit raise) raise = fn(x11 : String) -> ((String) -> Unit raise) {
    let name_5 = x11
    fn(x12 : String) -> Unit raise {
      let str = x12
      match log_for_name(name_5) {
        None => ()
        Some((_, fmt_2)) => {
          @pp.Formatter::print_string(fmt_2, str)
          {
            @pp.Formatter::print_newline(fmt_2)
          }
        }
      }
    }
  }
  let log_fmt : (String) -> @pp.Formatter? raise = fn(x13 : String) -> @pp.Formatter? raise {
    let name_6 = x13
    match log_for_name(name_6) {
      None => None
      Some((_, fmt_3)) => Some(fmt_3)
    }
  }
  let (open_log_1, close_log_1, close_all_logs_1, append_to_log_1, log_fmt_1) = (open_log, close_log, close_all_logs, append_to_log, log_fmt)
  open_log_c.set(open_log_1)
  close_log_c.set(close_log_1)
  close_all_logs_c.set(close_all_logs_1)
  append_to_log_c.set(append_to_log_1)
  log_fmt_c.set(log_fmt_1)
}

///|
fn load_steps() -> Unit {
  step_1()
}
