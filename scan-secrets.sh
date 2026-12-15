#!/usr/bin/env bash
# Fails if anything that looks like a secret is in the working tree. Never prints secret values.
cd "$(dirname "$0")"
bad=0
if grep -rInE --exclude-dir=.git --exclude=scan-secrets.sh --exclude='*.pdf' --exclude='*.jpg' --exclude='*.woff2' '(nvapi-[A-Za-z0-9_-]{10,}|gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|vercel_[A-Za-z0-9]{20,})' . ; then echo "SECRET-LIKE PATTERN FOUND"; bad=1; fi
for v in NVIDIA_API_KEY FINANCE_APP_PASSWORD FINANCE_GOOGLE_SA_JSON; do
  val="${!v}"
  if [ -n "$val" ] && grep -rqF --exclude-dir=.git --exclude=scan-secrets.sh -- "$val" .; then echo "ENV VALUE OF $v FOUND IN FILES"; bad=1; fi
done
[ $bad -eq 0 ] && echo "scan-secrets: clean"
exit $bad
