#!/bin/bash
set -euo pipefail

WORK=/tmp/hello-world-proj
rm -rf "$WORK"
cp -r /OSS_CRS_FUZZ_PROJ "$WORK"

mkdir -p "$WORK/fuzz"
# Coverage-rich harness used as a fixture for harness-gen integration:
# nested branches that crash on input "HI!!". libfuzzer's compare tracing
# finds the magic quickly; the SIGILL gets saved to artifact_prefix, so the
# full SUBMIT_DIR/EXCHANGE_DIR data path produces an observable POV.
cat > "$WORK/fuzz/fuzz_hello_world.c" <<'EOF'
#include <stddef.h>
#include <stdint.h>

int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    if (size < 4) return 0;
    if (data[0] == 'H')
        if (data[1] == 'I')
            if (data[2] == '!')
                if (data[3] == '!')
                    __builtin_trap();
    return 0;
}
EOF

libCRS submit-harness-proj hello-world "$WORK"
echo "[dummy-harness-gen] submitted hello-world"
