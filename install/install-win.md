# Windows Installation Guide

Install the course tools on Windows 10 or 11. Return to the [main installation guide](install.md) when you finish. Run commands in PowerShell. Open PowerShell as Administrator for the install steps (right-click PowerShell, then **Run as administrator**). If your laptop is managed by your employer and installs are blocked, ask your IT team to install the items in the table in the main guide.

## Step 1: Confirm winget

```powershell
winget --version
```

winget ships with current Windows 10 and 11. If the command is not found, install **App Installer** from the Microsoft Store.

## Step 2: Install JDK 21

```powershell
winget install --id EclipseAdoptium.Temurin.21.JDK -e
```

Close PowerShell and open a new window, then confirm:

```powershell
java -version
```

The first line must show version `21.x.x`.

## Step 3: Install Maven

Install Maven with Chocolatey. If you do not have Chocolatey, install it from [chocolatey.org/install](https://chocolatey.org/install), then run:

```powershell
choco install maven -y
```

If you prefer not to use Chocolatey, download the binary zip from [maven.apache.org/download.cgi](https://maven.apache.org/download.cgi), extract it to `C:\Tools\apache-maven`, and add `C:\Tools\apache-maven\bin` to your `Path` environment variable.

## Step 4: Set JAVA_HOME to JDK 21

Maven reads `JAVA_HOME` to choose its JDK. Find the JDK 21 folder and set it for your user:

```powershell
$jdk = (Get-ChildItem "C:\Program Files\Eclipse Adoptium" -Directory | Where-Object Name -like "jdk-21*" | Select-Object -First 1).FullName
[Environment]::SetEnvironmentVariable("JAVA_HOME", $jdk, "User")
$jdk
```

The command prints a path such as `C:\Program Files\Eclipse Adoptium\jdk-21.0.8.9-hotspot`. Close PowerShell and open a new window so the change takes effect.

## Step 5: Install Git

```powershell
winget install --id Git.Git -e
```

## Step 6: Install Visual Studio Code

```powershell
winget install --id Microsoft.VisualStudioCode -e
```

Close PowerShell and open a new window so `code` is on your `PATH`.

## Step 7: Install the Java Extension Pack and GitHub Copilot Extensions

Check your VS Code version with `code --version`. It must be 1.116 or later. If it is older, update VS Code (**Help > Check for Updates**).

```powershell
code --install-extension vscjava.vscode-java-pack
code --install-extension github.copilot
code --install-extension github.copilot-chat
```

Alternatively, install **Extension Pack for Java**, **GitHub Copilot**, and **GitHub Copilot Chat** from the Extensions view (`Ctrl+Shift+X`).

## Step 8: Sign In to GitHub Copilot

1. Click the Accounts icon in the lower left of VS Code.
2. Choose **Sign in with GitHub** and sign in with the account that holds your Copilot plan.
3. Open Copilot Chat (`Ctrl+Alt+I`) and send one short prompt, such as `Say hello in one sentence.`

## Step 9: Verify Your Installation

In a new, non-administrator PowerShell window, run:

```powershell
java -version
mvn -version
git --version
code --version
code --list-extensions | Select-String -Pattern "vscjava.vscode-java-pack"
echo $env:JAVA_HOME
```

| Command | Expected |
| :--- | :--- |
| `java -version` | First line shows version `21.x.x` |
| `mvn -version` | Shows Maven 3.9 or later and `Java version: 21.x.x` |
| `git --version` | Prints a Git version |
| `code --version` | First line is `1.116` or later |
| `code --list-extensions` | Lists `vscjava.vscode-java-pack`, `github.copilot`, and `github.copilot-chat` |
| `echo $env:JAVA_HOME` | Prints the JDK 21 folder |

The Java version in `java -version` and in `mvn -version` must both be 21. If they differ, repeat Step 4.

Then run the [verification quickstart](../quickstart-project/README.md). On Windows, run the PowerShell version of the quickstart. If the README offers Git Bash instructions, the Bash version also works.

## Windows Troubleshooting

| Symptom | Fix |
| :--- | :--- |
| `java`, `mvn`, or `code` is not recognized | Close PowerShell and open a new window. Installers update `Path` only for new windows |
| `java -version` shows a version other than 21 | Another JDK is earlier on `Path`. Run `where.exe java` and remove the other entry, or move the Temurin 21 entry above it in **Environment Variables** |
| `mvn -version` shows a Java version other than 21 | `JAVA_HOME` is unset or wrong. Repeat Step 4 and open a new window |
| Script execution is blocked | Run `powershell -ExecutionPolicy Bypass -File <script>` for a single run |
| `winget` install fails behind a proxy | Download the installer from the tool's website instead, and ask your IT team for proxy settings |
