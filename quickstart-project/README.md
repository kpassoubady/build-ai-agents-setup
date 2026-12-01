# Setup Verification Quickstart

Run this check after you finish the [installation guide](../install/install.md). It confirms that your machine is ready for Build AI Agents with GitHub Copilot.

## What It Checks

| Check | Requirement |
| :--- | :--- |
| `java` | JDK 21 |
| `mvn` | Maven 3.9 or later, running on Java 21 |
| `git` | Installed |
| `code` | VS Code 1.116 or later, command-line launcher on the `PATH` (Copilot is built in) |
| VS Code extension | `vscjava.vscode-java-pack` |
| Build and test | A small Maven project in this folder compiles and its JUnit 5 tests pass |

The script is safe to run. It installs nothing, changes no settings, needs no credentials, and writes only to the `target/` folder in this directory. The first run needs network access to Maven Central to download JUnit 5 and the Maven plugins, so allow a minute.

## Run It

macOS, Linux, or Git Bash:

```bash
cd quickstart-project
bash verify.sh
```

Windows PowerShell:

```powershell
cd quickstart-project
powershell -ExecutionPolicy Bypass -File .\verify.ps1
```

## Expected Result

Every required line starts with `[PASS]`, and the last lines are:

```text
SETUP VERIFIED
All required checks passed. Finish the manual checks above.
```

The exit code is `0`. If any check fails, the script prints `[FAIL]` with the fix to try, ends with `SETUP INCOMPLETE`, and exits with code `1`. Fix the failure with the [installation guide](../install/install.md) and run it again.

## Manual Checks

A script cannot confirm these, so do them yourself before class:

- [ ] Sign in to VS Code with the GitHub account that holds your Copilot plan.
- [ ] Open Copilot Chat and send one short prompt.
- [ ] Confirm your plan includes the cloud agent. The Free plan does not.
- [ ] Confirm Microsoft Copilot appears in Outlook and Teams, or ask your administrator.

If you cannot complete a manual check before class, tell your instructor on the first day. They will help you with it during the setup session.

## Common Failures

| Message | Fix |
| :--- | :--- |
| `maven runs on Java ..., not 21` | Set `JAVA_HOME` to JDK 21, open a new terminal, and rerun |
| `code is not on the PATH` | In VS Code, run **Shell Command: Install 'code' command in PATH** (macOS), or reopen PowerShell after installing (Windows) |
| `extension ... is not installed` | Install it from the Extensions view or with `code --install-extension <id>` |
| `VS Code ... is older than 1.116` | Update VS Code, or install the GitHub Copilot and GitHub Copilot Chat extensions |
| `mvn -q test failed` with download errors | Check your proxy or VPN and confirm `https://repo.maven.apache.org/maven2/` opens in a browser |
