# dummy-harness-gen

Minimal `harness-gen` CRS used as an integration fixture for OSS-CRS.

Reads `/OSS_CRS_FUZZ_PROJ`, drops a `fuzz/fuzz_hello_world.c` that crashes on
the 4-byte magic `HI!!`, and submits the resulting OSS-Fuzz project directory
via `libCRS submit-harness-proj hello-world ...`.

## Layout

```
oss-crs/
  crs.yaml               # type: [harness-gen], single crs_run_phase module
  generator.Dockerfile   # FROM ${target_base_image} + libCRS + entry script
  generate.sh            # the actual generation logic
```

## How OSS-CRS finds it

`registry/dummy-harness-gen.yaml` in the OSS-CRS repo points here, either by:

- `source.local_path: /project/dummy-harness-gen` (local dev), or
- `source.url: <git-url>` + `source.ref: <branch>` (remote)

## Usage

See `example/dummy-harness-gen/compose.yaml` in OSS-CRS.
