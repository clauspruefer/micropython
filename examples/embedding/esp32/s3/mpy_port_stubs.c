#include <stdlib.h>
#include "py/runtime.h"
#include "py/builtin.h"
#include "py/lexer.h"
#include "py/mperrno.h"

// Stub for Python's built-in open()
static mp_obj_t mp_builtin_open(size_t n_args, const mp_obj_t *args, mp_map_t *kwargs) {
    mp_raise_OSError(MP_ENOENT);
    return mp_const_none;
}

MP_DEFINE_CONST_FUN_OBJ_KW(mp_builtin_open_obj, 1, mp_builtin_open);

// Stub for file imports
mp_lexer_t *mp_lexer_new_from_file(qstr filename) {
    mp_raise_OSError(MP_ENOENT);
}

// Stub for import stat check
mp_import_stat_t mp_import_stat(const char *path) {
    return MP_IMPORT_STAT_NO_EXIST;
}

// Self-contained NLR fallback (triggers ESP-IDF panic + reboot via standard C abort)
void nlr_jump_fail(void *val) {
    (void)val;
    abort();
}
