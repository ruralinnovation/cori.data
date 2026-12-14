#!/usr/bin/env bash
# enable-bucket-logging.sh — CLOSE_THE_GAP.md Phase 2
#
# Enables S3 server access logging on every CORI data bucket in the account
# (every bucket named cori.data.* plus ruraldefinitions) except
# cori.data.verse, which is the log target itself -- logging it to itself
# would create an unbounded write loop.
#
# The source list comes from the account's live bucket list, NOT from
# ALLOWED_BUCKETS in vend-credentials-stack.ts. Logging covers every data
# bucket; the credential-vending allowlist only controls which buckets
# vended (anonymous) credentials can read, and is deliberately narrower.
#
# Log delivery also needs cori.data.verse's bucket policy to accept each
# source bucket (aws:SourceArn in the ServerAccessLogsDelivery statement).
# Without it S3 drops the logs silently, so this script checks the live
# policy and refuses to configure a bucket the policy would reject.
#
# Idempotent: re-running is a no-op on buckets already at the target config.
#
# Usage:
#   ./enable-bucket-logging.sh --dry-run
#   ./enable-bucket-logging.sh

set -euo pipefail

TARGET_BUCKET="cori.data.verse"
TARGET_PREFIX="logs/"
SOURCE_PATTERN='^(cori\.data\..+|ruraldefinitions)$'

DRY_RUN=false
if [[ "${1:-}" == "--dry-run" ]]; then
  DRY_RUN=true
fi

# Every matching bucket in the account, excluding the log target itself.
# (Portable form -- macOS ships bash 3.2, so `mapfile`/`readarray` are not
# available.)
SOURCE_BUCKETS=()
while IFS= read -r line; do
  SOURCE_BUCKETS+=("$line")
done < <(
  aws s3api list-buckets --query 'Buckets[].Name' --output text \
    | tr '\t' '\n' \
    | grep -E "$SOURCE_PATTERN" \
    | grep -v "^${TARGET_BUCKET}\$" \
    | sort
)

if [[ ${#SOURCE_BUCKETS[@]} -eq 0 ]]; then
  echo "Found zero source buckets matching $SOURCE_PATTERN -- refusing to proceed" >&2
  exit 1
fi

# Source buckets the target's bucket policy accepts log delivery from.
TARGET_POLICY=$(aws s3api get-bucket-policy --bucket "$TARGET_BUCKET" --query Policy --output text)

policy_accepts() {
  echo "$TARGET_POLICY" | python3 -I -c '
import fnmatch, json, sys
bucket = sys.argv[1]
for st in json.load(sys.stdin).get("Statement", []):
    principal = st.get("Principal")
    if st.get("Effect") != "Allow" or not isinstance(principal, dict) \
            or principal.get("Service") != "logging.s3.amazonaws.com":
        continue
    arns = st.get("Condition", {}).get("ArnLike", {}).get("aws:SourceArn", [])
    arns = [arns] if isinstance(arns, str) else arns
    if any(fnmatch.fnmatchcase("arn:aws:s3:::" + bucket, a) for a in arns):
        sys.exit(0)
sys.exit(1)
' "$1"
}

echo "Target: s3://${TARGET_BUCKET}/${TARGET_PREFIX}"
echo "Source buckets (${#SOURCE_BUCKETS[@]}):"
printf '  %s\n' "${SOURCE_BUCKETS[@]}"
echo

LOGGING_JSON=$(cat <<EOF
{
  "LoggingEnabled": {
    "TargetBucket": "${TARGET_BUCKET}",
    "TargetPrefix": "${TARGET_PREFIX}",
    "TargetObjectKeyFormat": {
      "PartitionedPrefix": { "PartitionDateSource": "EventTime" }
    }
  }
}
EOF
)

FAILED_BUCKETS=()

for bucket in "${SOURCE_BUCKETS[@]}"; do
  if ! aws s3api head-bucket --bucket "$bucket" >/dev/null 2>&1; then
    echo "[error]  $bucket -- bucket does not exist or is inaccessible, skipping"
    FAILED_BUCKETS+=("$bucket")
    continue
  fi

  if ! policy_accepts "$bucket"; then
    echo "[error]  $bucket -- ${TARGET_BUCKET} bucket policy does not accept its logs, skipping"
    FAILED_BUCKETS+=("$bucket")
    continue
  fi

  current=$(aws s3api get-bucket-logging --bucket "$bucket" 2>/dev/null || echo '{}')
  current_target=$(echo "$current" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('LoggingEnabled',{}).get('TargetBucket',''))" 2>/dev/null || echo "")
  current_prefix=$(echo "$current" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('LoggingEnabled',{}).get('TargetPrefix',''))" 2>/dev/null || echo "")
  current_format=$(echo "$current" | python3 -c "import sys,json; d=json.load(sys.stdin); print(list(d.get('LoggingEnabled',{}).get('TargetObjectKeyFormat',{}).keys()))" 2>/dev/null || echo "[]")

  if [[ "$current_target" == "$TARGET_BUCKET" && "$current_prefix" == "$TARGET_PREFIX" && "$current_format" == "['PartitionedPrefix']" ]]; then
    echo "[skip]  $bucket -- already configured"
    continue
  fi

  if $DRY_RUN; then
    echo "[dry-run]  $bucket -- would set:"
    echo "$LOGGING_JSON" | sed 's/^/    /'
    continue
  fi

  tmpfile=$(mktemp)
  echo "$LOGGING_JSON" > "$tmpfile"
  aws s3api put-bucket-logging --bucket "$bucket" --bucket-logging-status "file://$tmpfile"
  rm -f "$tmpfile"
  echo "[applied]  $bucket"
done

if [[ ${#FAILED_BUCKETS[@]} -gt 0 ]]; then
  echo
  echo "WARNING: ${#FAILED_BUCKETS[@]} bucket(s) could not be configured (inaccessible, or not accepted by the ${TARGET_BUCKET} bucket policy):"
  printf '  %s\n' "${FAILED_BUCKETS[@]}"
  exit 2
fi
