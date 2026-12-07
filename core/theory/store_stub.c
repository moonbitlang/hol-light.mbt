#include <stdio.h>
#include <stdint.h>
#include "moonbit.h"

MOONBIT_FFI_EXPORT
moonbit_bytes_t hol_theory_read_file(moonbit_bytes_t path) {
  FILE *f = fopen((const char *)path, "rb");
  if (!f) {
    return moonbit_make_bytes(0, 0);
  }
  if (fseek(f, 0, SEEK_END) != 0) {
    fclose(f);
    return moonbit_make_bytes(0, 0);
  }
  long sz = ftell(f);
  if (sz <= 0 || sz > 0x3fffffffL) {
    fclose(f);
    return moonbit_make_bytes(0, 0);
  }
  rewind(f);
  moonbit_bytes_t buf = moonbit_make_bytes((int32_t)sz, 0);
  size_t nread = fread(buf, 1, (size_t)sz, f);
  fclose(f);
  if ((long)nread != sz) {
    return moonbit_make_bytes(0, 0);
  }
  return buf;
}
