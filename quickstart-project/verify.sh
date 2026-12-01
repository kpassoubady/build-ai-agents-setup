#!/usr/bin/env bash
# Pre-class setup verification for Build AI Agents with GitHub Copilot.
# Works on macOS, Linux, and Git Bash on Windows.
#
# Read-only apart from the build output in this folder's target/ directory.
# It installs nothing, changes no settings, and needs no credentials.
# Exit code 0 means every required check passed. Any other code means a failure.
#
# Run: bash verify.sh

set -u

REQUIRED_JAVA=21
MIN_MAVEN_MAJOR=3
MIN_MAVEN_MINOR=9
# GitHub Copilot is built into VS Code 1.116 and later. Older versions need the two Copilot extensions.
MIN_CODE_MINOR=116
REQUIRED_EXTENSIONS="vscjava.vscode-java-pack"
LEGACY_COPILOT_EXTENSIONS="github.copilot github.copilot-chat"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FAILURES=0

pass() { printf '  [PASS] %s\n' "$1"; }
fail() { printf '  [FAIL] %s\n' "$1"; FAILURES=$((FAILURES + 1)); }
section() { printf '\n== %s ==\n' "$1"; }

section "Java and Maven"

java_major=""
mvn_java_major=""

if command -v java >/dev/null 2>&1; then
  java_line="$(java -version 2>&1 | head -1)"
  java_major="$(java -version 2>&1 | awk -F'"' '/version/ {print $2; exit}' | cut -d. -f1)"
  if [ "$java_major" = "$REQUIRED_JAVA" ]; then
    pass "java: $java_line"
  else
    fail "java reports version $java_major, the course needs $REQUIRED_JAVA (see install guide, JDK step)"
  fi
else
  fail "java is not on the PATH (install JDK $REQUIRED_JAVA)"
fi

if command -v mvn >/dev/null 2>&1; then
  mvn_out="$(mvn -version 2>&1)"
  mvn_ver="$(printf '%s\n' "$mvn_out" | sed -n 's/^Apache Maven \([0-9][0-9.]*\).*/\1/p' | head -1)"
  mvn_java_major="$(printf '%s\n' "$mvn_out" | sed -n 's/^Java version: \([0-9]*\).*/\1/p' | head -1)"
  mvn_maj="${mvn_ver%%.*}"
  mvn_rest="${mvn_ver#*.}"
  mvn_min="${mvn_rest%%.*}"
  if [ -n "$mvn_ver" ] && { [ "$mvn_maj" -gt "$MIN_MAVEN_MAJOR" ] || { [ "$mvn_maj" -eq "$MIN_MAVEN_MAJOR" ] && [ "$mvn_min" -ge "$MIN_MAVEN_MINOR" ]; }; }; then
    pass "maven: $mvn_ver"
  else
    fail "maven version '$mvn_ver' is older than $MIN_MAVEN_MAJOR.$MIN_MAVEN_MINOR (or could not be read)"
  fi
  if [ "$mvn_java_major" = "$REQUIRED_JAVA" ]; then
    pass "maven runs on Java $mvn_java_major"
  else
    fail "maven runs on Java '$mvn_java_major', not $REQUIRED_JAVA (set JAVA_HOME to JDK $REQUIRED_JAVA)"
  fi
else
  fail "mvn is not on the PATH (install Maven)"
fi

section "Git"

if command -v git >/dev/null 2>&1; then
  pass "$(git --version)"
else
  fail "git is not on the PATH (install Git)"
fi

section "Visual Studio Code and extensions"

if command -v code >/dev/null 2>&1; then
  code_ver="$(code --version 2>/dev/null | head -1)"
  code_maj="${code_ver%%.*}"
  code_rest="${code_ver#*.}"
  code_min="${code_rest%%.*}"
  pass "code: $code_ver"
  installed="$(code --list-extensions 2>/dev/null | tr 'A-Z' 'a-z')"
  if [ "$code_maj" = "1" ] && [ "${code_min:-0}" -ge "$MIN_CODE_MINOR" ] 2>/dev/null; then
    pass "VS Code $code_ver includes GitHub Copilot (no separate extension needed)"
  else
    echo "  VS Code is older than 1.$MIN_CODE_MINOR, so the Copilot extensions are required"
    REQUIRED_EXTENSIONS="$REQUIRED_EXTENSIONS $LEGACY_COPILOT_EXTENSIONS"
  fi
  for ext in $REQUIRED_EXTENSIONS; do
    if printf '%s\n' "$installed" | grep -qx "$ext"; then
      pass "extension $ext"
    else
      fail "extension $ext is not installed (see install guide, extensions step)"
    fi
  done
else
  fail "code is not on the PATH (install VS Code and its command-line launcher)"
fi

section "Build and JUnit 5 test (needs network access to Maven Central on first run)"

if command -v mvn >/dev/null 2>&1; then
  if (cd "$SCRIPT_DIR" && mvn -q -B test); then
    pass "mvn -q test exited with 0"
  else
    fail "mvn -q test failed (read the Maven output above)"
  fi
  report_summary="$(grep -h "Tests run" "$SCRIPT_DIR"/target/surefire-reports/*.txt 2>/dev/null | head -1)"
  if [ -n "$report_summary" ]; then
    pass "$report_summary"
  else
    fail "no JUnit report found, so no tests ran"
  fi
else
  fail "build skipped because mvn is missing"
fi

section "Manual checks (cannot be verified by a script)"
echo "  [ ] Sign in to VS Code with the GitHub account that holds your Copilot plan"
echo "  [ ] Open Copilot Chat and send one short prompt"
echo "  [ ] Confirm your plan includes the cloud agent (not the Free plan)"
echo "  [ ] Confirm Microsoft Copilot appears in Outlook and Teams, or ask your administrator"

section "Result"

if [ "$FAILURES" -eq 0 ]; then
  echo "SETUP VERIFIED"
  echo "All required checks passed. Finish the manual checks above."
  exit 0
fi
echo "SETUP INCOMPLETE: $FAILURES required check(s) failed. Fix them using the install guide, then run this script again."
exit 1
