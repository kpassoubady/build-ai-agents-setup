# Build AI Agents with GitHub Copilot Setup

Standalone pre-class setup repository for the 2-day course Build AI Agents with GitHub Copilot. It holds the course outline, installation guides, a verification quickstart, and the student welcome guide. Students receive it before they get access to any other course materials.

## Tech Stack

- **Language/Runtime:** Java 21 (JDK 21 exactly, pinned by the client)
- **Build and test:** Apache Maven 3.9 or later running on JDK 21, JUnit 5.11.4, maven-surefire-plugin 3.5.2
- **Editor:** VS Code 1.116 or later with the Extension Pack for Java, GitHub Copilot (`github.copilot`), and GitHub Copilot Chat (`github.copilot-chat`)
- **Accounts:** GitHub account on a paid Copilot plan or the Student plan, Microsoft Copilot access (Outlook and Teams)
- **Docs tooling:** Markdown, linted with `.markdownlint.json`

## Project Structure

```text
Welcome-and-Setup-Guide-Build-AI-Agents-Copilot.md   Student welcome message and pre-class checklist (absolute links)
README.md                                            Entry point linking the guide, outline, installs, quickstart
catalog/                                             Detailed course outline (copy of the authoritative outline)
install/                                             install.md, install-mac.md, install-win.md
quickstart-project/                                  Self-contained Maven project plus verify.sh and verify.ps1
llm-context/                                         Context, reports, and notes for LLM agents
scripts/                                             Template build and export helpers for slide and diagram repos; not used for setup
```

## Key Commands

```bash
# Verify the environment (macOS, Linux, Git Bash). Success prints SETUP VERIFIED and exits 0
cd quickstart-project && bash verify.sh

# Verify the environment (Windows PowerShell, also runs with pwsh)
cd quickstart-project && pwsh -File ./verify.ps1

# Run only the quickstart build and test
cd quickstart-project && mvn -q test

# Lint Markdown
markdownlint "**/*.md"
```

`verify.sh` and `verify.ps1` check JDK 21, Maven 3.9 or later on Java 21, Git, VS Code 1.116 or later, the Extension Pack for Java, the GitHub Copilot and GitHub Copilot Chat extensions, and a JUnit 5 build. Copilot sign-in, plan, and Microsoft Copilot access are manual checks listed in the output. Keep the install guides and both scripts covering the same dependency set and versions.

## Conventions

- **Standalone content:** Never name, link, or tell students to clone or open any other course repository. Refer to later course materials generically, and do not add a section that lists other repositories.
- **Outline copy:** `catalog/Build AI Agents with GitHub Copilot Outline.md` must stay byte-for-byte identical to the authoritative outline. Correct the source outline and copy it again, instead of editing the copy here.
- **Links:** `Welcome-and-Setup-Guide-Build-AI-Agents-Copilot.md` uses absolute `https://github.com/kpassoubady/build-ai-agents-setup/blob/main/...` URLs, because it is exported to PDF and emailed. Every other Markdown file uses relative links.
- **Welcome guide structure:** Follows `.claude/docs/courseware/welcome-message-standards.md`.
- **Quickstart safety:** The scripts install nothing, change no settings, need no credentials, and write only to `quickstart-project/target/`. Required failures exit nonzero.
- **No secrets:** Do not add credentials, tokens, `.env` files, or machine-specific absolute paths.
- **Markdown style:** `.markdownlint.json` disables most style rules; keep `MD001` heading order and `MD047` trailing newline passing.
