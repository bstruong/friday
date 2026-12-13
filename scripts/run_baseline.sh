#!/usr/bin/env bash
# Generic graded baseline: shipping + measurement + qualify. No cluster wake.
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
cd "${REPO}"

DRY_RUN=0
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=1

export FRIDAY_ROOT="${FRIDAY_ROOT:-${FRIDAY_REPO:-${REPO}}}"
export LLM_BASE_URL="${LLM_BASE_URL:-${OPENAI_BASE_URL:-http://localhost:8080/v1}}"
export OPENAI_BASE_URL="${LLM_BASE_URL}"
[[ -n "${LLM_API_KEY:-}" ]] && export OPENAI_API_KEY="${LLM_API_KEY}"

export FRIDAY_OUTPUT_DIR="${FRIDAY_OUTPUT_DIR:-${XDG_STATE_HOME:-${HOME}/.local/state}/friday/runs}"
FRIDAY_SCENARIOS="${FRIDAY_SCENARIOS:-carnelian-enrichment,carnelian-analyze-suggest,circles-ats-triage}"
FRIDAY_MODELS="${FRIDAY_MODELS:-${FRIDAY_MODEL:-}}"
FRIDAY_TRIALS="${FRIDAY_TRIALS:-1}"
FRIDAY_TIMEOUT="${FRIDAY_TIMEOUT:-3600}"
FRIDAY_CONCURRENCY="${FRIDAY_CONCURRENCY:-1}"
FRIDAY_HEALTH_TIMEOUT="${FRIDAY_HEALTH_TIMEOUT:-5}"
FRIDAY_REQUIRE_HEALTH="${FRIDAY_REQUIRE_HEALTH:-0}"

fail() { echo "fail: $*" >&2; exit 2; }
[[ -n "${FRIDAY_MODELS}" ]] || fail "set FRIDAY_MODELS (comma-separated) or FRIDAY_MODEL"
[[ -n "${FRIDAY_SCENARIOS}" ]] || fail "set FRIDAY_SCENARIOS (comma-separated scenario ids)"
[[ "${FRIDAY_CONCURRENCY}" == "1" ]] || fail "FRIDAY_CONCURRENCY must be 1 (sequential)"
[[ -x "${FRIDAY_ROOT}/bin/friday" ]] || fail "bin/friday not found under FRIDAY_ROOT=${FRIDAY_ROOT}"

scenario_yml() {
  local id="$1"
  for p in "${FRIDAY_ROOT}/scenarios/${id}/scenario.yml" \
           "${FRIDAY_ROOT}/scenarios/sapphire/${id}/scenario.yml"; do
    [[ -f "${p}" ]] && { echo "${p}"; return 0; }
  done
  return 1
}

IFS=',' read -r -a MODELS <<< "${FRIDAY_MODELS}"
IFS=',' read -r -a SCENARIOS <<< "${FRIDAY_SCENARIOS}"
for s in "${SCENARIOS[@]}"; do
  s="${s// /}"; [[ -n "${s}" ]] || continue
  scenario_yml "${s}" >/dev/null || fail "unknown scenario '${s}'"
done

echo "LLM_BASE_URL=${LLM_BASE_URL}"
if [[ -n "${OPENAI_API_KEY:-}${LLM_API_KEY:-}" ]]; then echo "LLM_API_KEY=set"; else echo "LLM_API_KEY=unset"; fi
echo "FRIDAY_ROOT=${FRIDAY_ROOT}"
echo "FRIDAY_OUTPUT_DIR=${FRIDAY_OUTPUT_DIR}"
echo "FRIDAY_MODELS=${FRIDAY_MODELS}"
echo "FRIDAY_SCENARIOS=${FRIDAY_SCENARIOS}"
echo "FRIDAY_TRIALS=${FRIDAY_TRIALS}"
echo "FRIDAY_TIMEOUT=${FRIDAY_TIMEOUT}"
echo "FRIDAY_CONCURRENCY=${FRIDAY_CONCURRENCY}"
echo "FRIDAY_REQUIRE_HEALTH=${FRIDAY_REQUIRE_HEALTH}"
echo "FRIDAY_HEALTH_TIMEOUT=${FRIDAY_HEALTH_TIMEOUT}"
[[ "${DRY_RUN}" -eq 1 ]] && { echo "dry-run: no evals started"; exit 0; }

if [[ "${FRIDAY_REQUIRE_HEALTH}" == "1" ]]; then
  h="${LLM_BASE_URL%/v1}/health"
  curl -fsS --max-time "${FRIDAY_HEALTH_TIMEOUT}" "${h}" >/dev/null \
    || fail "endpoint not healthy at ${h}"
fi

mkdir -p "${FRIDAY_OUTPUT_DIR}/"{results/runs,reports,qualifications,logs}
LOG="${FRIDAY_OUTPUT_DIR}/logs/baseline-$(date -u +%Y%m%dT%H%M%SZ).log"
exec > >(tee -a "${LOG}") 2>&1
echo "LOG=${LOG}"

friday() {
  local -a cmd=("${FRIDAY_ROOT}/bin/friday")
  [[ -f "${FRIDAY_ROOT}/Gemfile" ]] && command -v bundle >/dev/null && cmd=(bundle exec "${cmd[0]}")
  if command -v timeout >/dev/null; then timeout --signal=TERM "${FRIDAY_TIMEOUT}" "${cmd[@]}" "$@"
  else "${cmd[@]}" "$@"; fi
}

find_run() {
  python3 - "$1" "$2" "$3" <<'PY'
import json, glob, os, sys
sc, model, prof = sys.argv[1:4]
root = os.path.join(os.environ["FRIDAY_OUTPUT_DIR"], "results", "runs")
cands = []
for p in glob.glob(os.path.join(root, f"*-{sc}", "summary.json")):
    try: d = json.load(open(p))
    except Exception: continue
    if d.get("model_id") == model and d.get("prompt_preset") == prof:
        cands.append((os.path.getmtime(p), d.get("run_id") or os.path.basename(os.path.dirname(p))))
cands.sort(reverse=True)
print(cands[0][1] if cands else "")
PY
}

failures=0
for model in "${MODELS[@]}"; do
  model="${model// /}"; [[ -n "${model}" ]] || continue
  for scenario in "${SCENARIOS[@]}"; do
    scenario="${scenario// /}"; [[ -n "${scenario}" ]] || continue
    role="$(awk '/^role:/{print $2; exit}' "$(scenario_yml "${scenario}")")"
    echo "===== ${model} / ${scenario} (${role}) ====="
    friday run --scenario "${scenario}" --model "${model}" --preset "${model}" \
      --profile shipping --trials "${FRIDAY_TRIALS}" || failures=$((failures + 1))
    ship_id="$(find_run "${scenario}" "${model}" shipping)"; echo "SHIP_RUN=${ship_id}"
    friday run --scenario "${scenario}" --model "${model}" --preset "${model}" \
      --profile measurement --trials "${FRIDAY_TRIALS}" || failures=$((failures + 1))
    meas_id="$(find_run "${scenario}" "${model}" measurement)"; echo "MEAS_RUN=${meas_id}"
    if [[ -z "${ship_id}" ]]; then echo "fail: no shipping run for ${model}/${scenario}"; failures=$((failures + 1)); continue; fi
    q=(qualify --run "${ship_id}" --role "${role}")
    [[ -n "${meas_id}" ]] && q+=(--measurement-run "${meas_id}")
    friday "${q[@]}" || failures=$((failures + 1))
  done
done
echo "FINISHED_LOG=${LOG} failures=${failures}"
exit $((failures > 0 ? 1 : 0))
