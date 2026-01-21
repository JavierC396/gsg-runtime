#!/bin/bash
set -Eeuo pipefail

LOG_TZ="${LOG_TZ:-UTC}"

ts(){ TZ="$LOG_TZ" date '+%Y-%m-%d %H:%M:%S'; }
log(){ echo -e "[$(ts)] $*"; }

banner(){
cat <<'BANNER'
 GGGGGGGGGGGGG    SSSSSSSSSSSSSSS   GGGGGGGGGGGGG
GGG::::::::::::G  SS:::::::::::::::S GGG::::::::::::G
GG:::::::::::::::G S:::::SSSSSS::::::SGG:::::::::::::::G
G:::::GGGGGGGG::::G S:::::S     SSSSSSSG:::::GGGGGGGG::::G
G:::::G       GGGGGG S:::::S            G:::::G       GGGGGG
G:::::G               S:::::S            G:::::G
G:::::G                S::::SSSS         G:::::G
G:::::G    GGGGGGGGGG   SS::::::SSSSS    G:::::G    GGGGGGGGGG
G:::::G    G::::::::G     SSS::::::::SS  G:::::G    G::::::::G
G:::::G    GGGGG::::G        SSSSSS::::S G:::::G    GGGGG::::G
G:::::G        G::::G             S:::::SG:::::G        G::::G
G:::::G       G::::G             S:::::S G:::::G       G::::G
G:::::GGGGGGGG::::G SSSSSSS     S:::::S  G:::::GGGGGGGG::::G
GG:::::::::::::::G S::::::SSSSSS:::::S   GG:::::::::::::::G
  GGG::::::GGG:::G  S:::::::::::::::SS     GGG::::::GGG:::G
     GGGGGG   GGGG   SSSSSSSSSSSSSSS         GGGGGG   GGGG

 GSG • Game Server Guard • Runtime
BANNER
}

[ "${GSG_BANNER:-true}" = "true" ] && banner

if [ -z "${GSG_START_CMD:-}" ]; then
  log "[ERROR] GSG_START_CMD is not defined"
  exit 1
fi

log "[INFO] Launching server process"
exec bash -lc "${GSG_START_CMD}"
