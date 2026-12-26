# argon2_ffi

Copy of [argon2_ffi](https://github.com/authpass/argon2_ffi) at commit `45e4d63f` by the AuthPass project (MIT), without its example and tests. It builds the Argon2 reference implementation for every native platform.

**Changes:** `hp_argon2_hash` in `ios/Classes/argon2_ffi.c` (used by all platforms except macOS) and `macos/Classes/argon2_ffi.c`

- supports Argon2id. The original returned uninitialized memory for it.
- returns `NULL` after an error, such as too little memory. The original returned uninitialized memory as the key.
