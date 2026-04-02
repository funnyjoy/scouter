#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"

nohup java \
  -Djdk.attach.allowAttachSelf=true \
  --add-opens=java.base/java.lang=ALL-UNNAMED \
  --add-exports=jdk.attach/sun.tools.attach=ALL-UNNAMED \
  -cp ./scouter.agent.batch.jar \
  -Dscouter.config=./conf/scouter.batch.conf \
  scouter.agent.batch.Main > nohup.out 2>&1 &
sleep 1
tail -100 nohup.out
