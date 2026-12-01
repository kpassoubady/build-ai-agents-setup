# Pre-class setup verification for Build AI Agents with GitHub Copilot (Windows PowerShell).
#
# Read-only apart from the build output in this folder's target\ directory.
# It installs nothing, changes no settings, and needs no credentials.
# Exit code 0 means every required check passed. Any other code means a failure.
#
# Run: powershell -ExecutionPolicy Bypass -File .\verify.ps1

$ErrorActionPreference = 'Continue'

$RequiredJava = 21
$MinMaven = [version]'3.9'
# GitHub Copilot is built into VS Code 1.116 and later. Older versions need the two Copilot extensions.
$MinCodeMinor = 116
$RequiredExtensions = @('vscjava.vscode-java-pack')
$LegacyCopilotExtensions = @('github.copilot', 'github.copilot-chat')
$script:Failures = 0

function Pass($msg) { Write-Host "  [PASS] $msg" }
function Fail($msg) { Write-Host "  [FAIL] $msg"; $script:Failures++ }
function Section($msg) { Write-Host ""; Write-Host "== $msg ==" }

function Has($name) { return [bool](Get-Command $name -ErrorAction SilentlyContinue) }

# Run a tool and return its combined output as an array of strings.
function Run([string]$exe, [string[]]$arguments) { return @(& $exe @arguments 2>&1 | ForEach-Object { "$_" }) }

Section 'Java and Maven'

if (Has 'java') {
    $javaOut = (Run java @('-version')) -join "`n"
    $m = [regex]::Match($javaOut, 'version "(\d+)')
    $javaMajor = if ($m.Success) { [int]$m.Groups[1].Value } else { 0 }
    $firstLine = ($javaOut -split "`n")[0]
    if ($javaMajor -eq $RequiredJava) { Pass "java: $firstLine" }
    else { Fail "java reports version $javaMajor, the course needs $RequiredJava (see install guide, JDK step)" }
} else { Fail "java is not on the PATH (install JDK $RequiredJava)" }

if (Has 'mvn') {
    $mvnOut = (Run mvn @('-version')) -join "`n"
    $mv = [regex]::Match($mvnOut, 'Apache Maven (\d+\.\d+(\.\d+)?)')
    $mj = [regex]::Match($mvnOut, 'Java version: (\d+)')
    if ($mv.Success -and ([version]$mv.Groups[1].Value -ge $MinMaven)) { Pass "maven: $($mv.Groups[1].Value)" }
    else { Fail "maven version is older than $MinMaven or could not be read" }
    if ($mj.Success -and [int]$mj.Groups[1].Value -eq $RequiredJava) { Pass "maven runs on Java $($mj.Groups[1].Value)" }
    else { Fail "maven does not run on Java $RequiredJava (set JAVA_HOME to JDK $RequiredJava)" }
} else { Fail 'mvn is not on the PATH (install Maven)' }

Section 'Git'

if (Has 'git') { Pass ((Run git @('--version')) -join ' ') } else { Fail 'git is not on the PATH (install Git)' }

Section 'Visual Studio Code and extensions'

if (Has 'code') {
    $codeVersion = (Run code @('--version')) | Select-Object -First 1
    Pass "code: $codeVersion"
    $cv = [version]($codeVersion -replace '[^\d.]', '')
    if ($cv.Major -eq 1 -and $cv.Minor -ge $MinCodeMinor) { Pass "VS Code $codeVersion includes GitHub Copilot (no separate extension needed)" }
    else { Write-Host "  VS Code is older than 1.$MinCodeMinor, so the Copilot extensions are required"; $RequiredExtensions += $LegacyCopilotExtensions }
    $installed = (Run code @('--list-extensions')) | ForEach-Object { $_.ToLower() }
    foreach ($ext in $RequiredExtensions) {
        if ($installed -contains $ext) { Pass "extension $ext" }
        else { Fail "extension $ext is not installed (see install guide, extensions step)" }
    }
} else { Fail 'code is not on the PATH (install VS Code and its command-line launcher)' }

Section 'Build and JUnit 5 test (needs network access to Maven Central on first run)'

if (Has 'mvn') {
    Push-Location $PSScriptRoot
    try {
        & mvn -q -B test
        if ($LASTEXITCODE -eq 0) { Pass 'mvn -q test exited with 0' }
        else { Fail 'mvn -q test failed (read the Maven output above)' }
    } finally { Pop-Location }
    $reports = Get-ChildItem (Join-Path $PSScriptRoot 'target\surefire-reports\*.txt') -ErrorAction SilentlyContinue
    $summary = if ($reports) { $reports | Select-String 'Tests run' | Select-Object -First 1 } else { $null }
    if ($summary) { Pass $summary.Line.Trim() } else { Fail 'no JUnit report found, so no tests ran' }
} else { Fail 'build skipped because mvn is missing' }

Section 'Manual checks (cannot be verified by a script)'
Write-Host '  [ ] Sign in to VS Code with the GitHub account that holds your Copilot plan'
Write-Host '  [ ] Open Copilot Chat and send one short prompt'
Write-Host '  [ ] Confirm your plan includes the cloud agent (not the Free plan)'
Write-Host '  [ ] Confirm Microsoft Copilot appears in Outlook and Teams, or ask your administrator'

Section 'Result'

if ($script:Failures -eq 0) {
    Write-Host 'SETUP VERIFIED'
    Write-Host 'All required checks passed. Finish the manual checks above.'
    exit 0
}
Write-Host "SETUP INCOMPLETE: $($script:Failures) required check(s) failed. Fix them using the install guide, then run this script again."
exit 1
