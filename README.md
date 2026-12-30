# lsx-blood

List the regular files in one directory, grouped by extension.

```
lsx [-a|--all] [-h|--help] [--] [path]
```

[Blood](https://blood-lang.org) port of
[`lsx`](https://github.com/mikemadden42/lsx), itself a port of
[`refine`](https://github.com/mikemadden42/refine). File names are handled
as raw bytes, so non-UTF-8 names print unchanged. The full behavior contract
is in [docs/spec.md](docs/spec.md). Unix only.

Everything is in `main.blood`, on Blood's standard library alone: argv from
`std.os.args_bytes`, `std.os.stat_bytes` for file types, a `std.os.DirCursor`
for raw directory names, and `Stdio.write_out_no_sigpipe` so `lsx | head`
exits 1 instead of dying of SIGPIPE. Those calls are raw libc access, which is
why `package.blood` declares `ffi: Ffi {}`.

## Build and test

```sh
blood build -o lsx               # or: make
make test                        # blood test, then tests/run_tests.sh against ./lsx
make check                       # blood check + blood lint
```
