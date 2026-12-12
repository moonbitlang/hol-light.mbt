// OCaml's file channels, on the in-memory files of gp.mbt (wasm has no file
// system): what translated code writes, an emulated or replayed command
// reads, and the other way round (Cadical/dimacs.ml writes a problem and
// reads cadical's proof).

///|
/// OCaml's `End_of_file`.
#derive(Debug)
pub(all) suberror EndOfFile

///|
/// OCaml's `Sys.Break` (an interrupt from the keyboard): matched by code
/// that cleans up after one (Minisat/sat_tools.ml), never raised here.
#derive(Debug)
pub(all) suberror Break

///|
/// `out_channel`: the file is written when the channel is flushed or closed.
pub struct OutChannel {
  name : String
  buf : StringBuilder
}

///|
/// `open_out`: creates the file, or empties it.
pub fn open_out(name : String) -> OutChannel {
  virtual_files[name] = ""
  { name, buf: StringBuilder(), }
}

///|
/// `output_string`
pub fn output_string(oc : OutChannel, s : String) -> Unit {
  oc.buf.write_string(s)
}

///|
/// `flush`
pub fn flush_out(oc : OutChannel) -> Unit {
  virtual_files[oc.name] = oc.buf.to_string()
}

///|
/// `close_out`
pub fn close_out(oc : OutChannel) -> Unit {
  flush_out(oc)
}

///|
/// `in_channel`: the file as it was when opened.
pub struct InChannel {
  text : String
  mut pos : Int32
}

///|
/// `open_in`
pub fn open_in(name : String) -> InChannel raise {
  match virtual_files.get(name) {
    Some(text) => { text, pos: 0, }
    None => raise SysError(name + ": No such file or directory")
  }
}

///|
/// `input_line`: up to the next newline, which is not part of the result;
/// `End_of_file` when nothing is left.
pub fn input_line(ic : InChannel) -> String raise {
  let n = ic.text.length()
  if ic.pos >= n {
    raise EndOfFile
  }
  let start = ic.pos
  let i = for i in start..<n {
    if ic.text[i] == '\n' {
      break i
    }
  } nobreak {
    n
  }
  ic.pos = if i < n { i + 1 } else { i }
  // input_char advances raw UTF-16 units; keep a split pair unchanged.
  // The scan above guarantees 0 <= start <= i <= text.length().
  ic.text.unsafe_view(start~, end=i).to_owned()
}

///|
/// `input_char`
pub fn input_char(ic : InChannel) -> Char raise {
  if ic.pos >= ic.text.length() {
    raise EndOfFile
  }
  let c = ic.text[ic.pos]
  ic.pos += 1
  c.to_int().unsafe_to_char()
}

///|
/// `close_in`
pub fn close_in(_ic : InChannel) -> Unit {

}

///|
/// hol.ml's `temp_path`: where the files handed to external programs go.
pub let temp_path : Ref[String] = Ref::{ val: "/tmp", }

///|
/// `Filename.concat dir file`
pub fn filename_concat(dir : String, file : String) -> String {
  if dir == "" || dir.has_suffix("/") {
    dir + file
  } else {
    dir + "/" + file
  }
}

///|
/// `input_byte`: the next character's code (the files are byte strings).
pub fn input_byte(ic : InChannel) -> Int64 raise {
  input_char(ic).to_int().to_int64()
}

///|
/// `Filename.quote` (Unix): the name between single quotes, each single
/// quote inside written `'\''`.
pub fn filename_quote(name : String) -> String {
  "'" + name.replace_all(old="'", new="'\\''") + "'"
}

///|
/// `Filename.basename`: what follows the last `/` (of a name that does not
/// end with one).
pub fn filename_basename(name : String) -> String {
  if name.is_empty() {
    return "."
  }
  let n = for n = name.length(); n > 1 && name[n - 1] == '/'; {
    continue n - 1
  } nobreak {
    n
  }
  for i = n; i > 0 && name[i - 1] != '/'; {
    continue i - 1
  } nobreak {
    name[i:n].to_owned()
  }
}
