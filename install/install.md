# Installation Guide: Build AI Agents with GitHub Copilot

Complete this guide before class. It takes about 30 to 45 minutes, plus download time. The course uses one Java 21 sample project built with Maven and JUnit 5, edited in VS Code with GitHub Copilot. Your instructor provides the sample project in class, so you do not need to download it now.

## What You Need

| Tool | Required version | Why you need it |
| :--- | :--- | :--- |
| JDK (Temurin recommended) | 21 exactly (not 17, not 25) | Compiles and runs the Java sample project |
| Apache Maven | 3.9 or later, running on JDK 21 | Builds the project and runs JUnit 5 tests |
| Git | Any current version | Version control for every lab |
| Visual Studio Code | 1.116 or later (GitHub Copilot is built in) | The editor for every lab, including Copilot Chat and agent mode |
| VS Code extension | Extension Pack for Java | Java language support |
| GitHub account | Paid Copilot plan or the Student plan | Copilot Chat, agent mode, and the cloud agent |
| Microsoft Copilot access | Work or school account | Outlook and Teams exercises on Day 2 |

The Copilot Free plan does not include the cloud agent that Day 1 uses for delegation. A Free account will stop you partway through the day, so confirm your plan now.

Spring Boot is not required. You do not need an API key.

## Step 1: Install the Tools for Your Operating System

- [macOS installation guide](install-mac.md)
- [Windows installation guide](install-win.md)

Each guide installs the JDK, Maven, Git, VS Code, and the Java extension pack, then shows the exact commands to confirm each one.

## Step 2: Confirm Your GitHub Copilot and Microsoft Copilot Access

1. Sign in to [github.com/settings/copilot](https://github.com/settings/copilot) and confirm your plan shows Copilot Pro, Pro+, Business, Enterprise, or Student. If you receive Copilot from your employer, ask your administrator to confirm that agent mode and the cloud agent are enabled for you.
2. In VS Code, open the Accounts icon in the lower left and sign in with the same GitHub account.
3. Confirm you can sign in to Outlook and Teams with your work or school account and that Microsoft Copilot appears there. If it does not, your tenant policy or license is the cause. Ask your administrator, and continue with the rest of the setup.

## Step 3: Run the Verification Quickstart

The quickstart checks everything that can be verified before class: JDK 21, Maven on JDK 21, Git, VS Code 1.116 or later, the Java extension pack, and a small build with a JUnit 5 test. It reports `SETUP VERIFIED` when every required check passes.

Follow the [quickstart instructions](../quickstart-project/README.md).

## Network Requirements

Allow these destinations on your network or VPN:

| Destination | Used for |
| :--- | :--- |
| `repo.maven.apache.org` | Maven Central downloads |
| `api.githubcopilot.com` and `copilot-proxy.githubusercontent.com` | GitHub Copilot |
| `*.cloud.microsoft` | Microsoft Copilot |

To test a firewall, open `https://api.githubcopilot.com/_ping` and `https://copilot-proxy.githubusercontent.com/_ping` in a browser.

If Copilot cannot connect behind a proxy, use an `http://` proxy URL, because `https://` proxy URLs are not supported. For certificate errors caused by SSL inspection, install your organization's certificate authority in the operating system trust store and leave certificate validation on.

## Troubleshooting

| Symptom | Likely cause | Fix |
| :--- | :--- | :--- |
| `java -version` and `mvn -version` report different Java versions | `JAVA_HOME` points to another JDK | Point `JAVA_HOME` to JDK 21 (see your OS guide) |
| Compiler error mentioning release 21 | Runtime older than 21 | Install JDK 21 and rerun the check |
| No IntelliSense or language errors in VS Code | A single file was opened | Open the project folder, not one file |
| Java extensions missing | Extension pack not installed | Install the Extension Pack for Java |
| No Copilot Chat in VS Code | VS Code older than 1.116 | Update VS Code. On older versions, install the GitHub Copilot and GitHub Copilot Chat extensions instead |
| Copilot unavailable after sign-in | Authentication problem | Sign out from the Accounts icon, reload the window, sign in again |
| Chat reports no plan | Signed in with the wrong GitHub account | Sign in with the account that holds your plan |
| Agent mode is greyed out | Organization policy | Run **Developer: Policy Diagnostics** from the Command Palette, then ask your administrator |
| All AI features are disabled | Account not in an approved organization | Sign in with the approved organization account |
| Maven cannot download dependencies | Proxy or firewall blocks Maven Central | Fix the proxy, then confirm `https://repo.maven.apache.org/maven2/` opens in a browser |
| Microsoft Copilot is turned off | Tenant policy or license | Ask your administrator and continue the day |

## Before You Arrive

- [ ] JDK 21 and Maven report Java 21
- [ ] VS Code 1.116 or later opens with the Extension Pack for Java installed
- [ ] Your GitHub account is signed in to VS Code with a plan that includes the cloud agent
- [ ] The quickstart prints `SETUP VERIFIED`
- [ ] Your laptop is charged and you have your charger

Keep your Copilot credit balance in mind: agent mode and the cloud agent draw on monthly credits. You can see your balance from the Copilot status dashboard in the VS Code status bar.
