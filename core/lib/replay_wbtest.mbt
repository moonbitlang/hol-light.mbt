///|
test "channels on in-memory files" {
  let oc = open_out("/tmp/chan.txt")
  output_string(oc, "p cnf 2 1\n")
  output_string(oc, "1 -2 0\n")
  close_out(oc)
  let ic = open_in("/tmp/chan.txt")
  inspect(input_line(ic), content="p cnf 2 1")
  inspect(input_char(ic), content="1")
  inspect(input_line(ic), content=" -2 0")
  let end = try {
    ignore(input_line(ic))
    "more"
  } catch {
    EndOfFile => "End_of_file"
    _ => "other"
  }
  inspect(end, content="End_of_file")
  close_in(ic)
}

///|
test "Filename.quote" {
  inspect(filename_quote("a b"), content="'a b'")
  inspect(filename_quote("it's"), content="'it'\\''s'")
}

///|
test "Char.escaped" {
  inspect(
    char_escaped('a') + char_escaped('\n') + char_escaped('\''),
    content="a\\n\\'",
  )
}

///|
test "strings_of_file" {
  file_of_string("/tmp/lines.txt", "a\n\nb\n")
  inspect(
    strings_of_file("/tmp/lines.txt").to_array().join("|"),
    content="a||b",
  )
  file_of_string("/tmp/lines.txt", "a\nb")
  inspect(strings_of_file("/tmp/lines.txt").to_array().join("|"), content="a|b")
}

///|
test "%.0f" {
  inspect(
    float_fixed0(0.5) + " " + float_fixed0(1.5) + " " + float_fixed0(2.5),
    content="0 2 2",
  )
  inspect(
    float_fixed0(12.49) + " " + float_fixed0(-3.7) + " " + float_fixed0(0.0),
    content="12 -4 0",
  )
}

///|
test "input_line preserves the raw offset after input_byte" {
  file_of_string("split_surrogate", "😀line\nnext")
  let ic = open_in("split_surrogate")
  assert_eq(input_byte(ic), 0xD83DL)
  let line = input_line(ic)
  assert_eq(line.length(), 5)
  assert_eq(line[0], 0xDE00)
  assert_eq(line[1], 'l')
  assert_eq(input_line(ic), "next")
}
