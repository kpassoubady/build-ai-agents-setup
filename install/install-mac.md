# macOS Installation Guide

Install the course tools on macOS. Return to the [main installation guide](install.md) when you finish. Commands run in Terminal and work on both Apple Silicon and Intel Macs.

## Step 1: Install Homebrew

Check whether Homebrew is installed:

```bash
brew --version
```

If the command is not found, install Homebrew from [brew.sh](https://brew.sh) by running the command shown on that page, then follow its instructions to add `brew` to your `PATH`. Open a new Terminal window and run `brew --version` again.

## Step 2: Install JDK 21

```bash
brew install --cask temurin@21
```

Confirm it:

```bash
/usr/libexec/java_home -v 21
```

The command prints a path ending in `Contents/Home`. If you see an error, JDK 21 is not installed.

## Step 3: Set JAVA_HOME to JDK 21

The Homebrew Maven package can install its own newer JDK. Setting `JAVA_HOME` makes Maven use JDK 21 as the course requires. Add the line to your shell profile (`~/.zshrc` on current macOS):

```bash
echo 'export JAVA_HOME=$(/usr/libexec/java_home -v 21)' >> ~/.zshrc
source ~/.zshrc
echo "$JAVA_HOME"
```

## Step 4: Install Maven

```bash
brew install maven
```

## Step 5: Install Git

macOS prompts you to install the Command Line Tools the first time you run `git`. To install it directly:

```bash
brew install git
```

## Step 6: Install Visual Studio Code

```bash
brew install --cask visual-studio-code
```

Open VS Code once. Then install the command-line launcher: open the Command Palette (`Cmd+Shift+P`), run **Shell Command: Install 'code' command in PATH**, and open a new Terminal window.

## Step 7: Install the Java Extension Pack and GitHub Copilot Extensions

Check your VS Code version with `code --version`. It must be 1.116 or later. If it is older, update VS Code (**Code > Check for Updates**).

```bash
code --install-extension vscjava.vscode-java-pack
code --install-extension github.copilot
code --install-extension github.copilot-chat
```

Alternatively, install **Extension Pack for Java**, **GitHub Copilot**, and **GitHub Copilot Chat** from the Extensions view (`Cmd+Shift+X`).

## Step 8: Sign In to GitHub Copilot

1. Click the Accounts icon in the lower left of VS Code.
2. Choose **Sign in with GitHub** and sign in with the account that holds your Copilot plan.
3. Open Copilot Chat (`Ctrl+Cmd+I`) and send one short prompt, such as `Say hello in one sentence.`

## Step 9: Verify Your Installation

Run each command and compare it with the expected output:

```bash
java -version
mvn -version
git --version
code --version
code --list-extensions | grep -i vscjava.vscode-java-pack
```

| Command | Expected |
| :--- | :--- |
| `java -version` | First line shows version `21.x.x` |
| `mvn -version` | Shows Maven 3.9 or later and `Java version: 21.x.x` |
| `git --version` | Prints a Git version |
| `code --version` | First line is `1.116` or later |
| `code --list-extensions` | Lists `vscjava.vscode-java-pack`, `github.copilot`, and `github.copilot-chat` |

The Java version in `java -version` and in `mvn -version` must both be 21. If they differ, repeat Step 3.

Then run the [verification quickstart](../quickstart-project/README.md).

## macOS Troubleshooting

| Symptom | Fix |
| :--- | :--- |
| `brew: command not found` after install | Follow the "Next steps" Homebrew printed to add it to `PATH`, then open a new Terminal |
| `java -version` shows a version other than 21 | Run `source ~/.zshrc`, then `export PATH="$JAVA_HOME/bin:$PATH"` and recheck |
| `mvn -version` shows a Java version other than 21 | `JAVA_HOME` is unset or wrong. Repeat Step 3 and open a new Terminal |
| `code: command not found` | Run **Shell Command: Install 'code' command in PATH** from VS Code, then open a new Terminal |
| Another JDK 21 is already installed | Run `/usr/libexec/java_home -V` to list installed JDKs and use the 21 entry |
