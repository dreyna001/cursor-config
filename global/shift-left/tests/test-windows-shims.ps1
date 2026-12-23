# Tests the Windows shims with Windows git and Windows Python, against a throwaway repo in WSL /tmp.
# Run from PowerShell on Windows:
#   & '\\wsl.localhost\Ubuntu\home\dreyna\cursor-config\global\shift-left\tests\test-windows-shims.ps1'
# Expect several minutes: each commit goes through \\wsl.localhost and wsl.exe.
param([string]$Distro = 'Ubuntu')
# Work under the user profile, not %TEMP%: in some shells %TEMP% belongs to another local account,
# and git refuses to work in a folder that another account owns.
$work = Join-Path $env:USERPROFILE ('.cache\shiftleft-wintest-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Force $work | Out-Null
$log = Join-Path $work 'test.log'
Start-Transcript -Path $log -Force | Out-Null
$enc = New-Object System.Text.UTF8Encoding($false)
function W($path, $text) { [IO.File]::WriteAllText($path, $text, $enc) }
function Tok { 'ghp_' + (-join ((48..57) + (65..90) + (97..122) | Get-Random -Count 36 | ForEach-Object { [char]$_ })) }
$results = @()
function Check($name, $expectBlock, $rc) {
  $ok = if ($expectBlock) { $rc -ne 0 } else { $rc -eq 0 }
  $script:results += ('{0}  {1} (exit {2})' -f ($(if ($ok) { 'PASS' } else { 'FAIL' })), $name, $rc)
}

$repo = "\\wsl.localhost\$Distro\tmp\shiftleft-wintest-" + [guid]::NewGuid().ToString('N').Substring(0, 8)
New-Item -ItemType Directory $repo | Out-Null
function G { git -c safe.directory=* -C $repo @args 2>&1 | Out-Host; return $LASTEXITCODE }
G init -q | Out-Null
G config user.email test@example.invalid | Out-Null
G config user.name 'shift-left test' | Out-Null

W "$repo\app.py" "print('hello')`n"
G add app.py | Out-Null; $rc = G commit -qm clean; Check 'W1 clean commit is allowed' $false $rc

W "$repo\config.py" "TOKEN = `"$(Tok)`"`n"
G add config.py | Out-Null; $rc = G commit -qm secret; Check 'W2 staged secret is blocked' $true $rc
G reset -q HEAD config.py | Out-Null; Remove-Item "$repo\config.py"

W "$repo\app.py" "print('hello')`nKEY = `"$(Tok)`"`n"
$rc = G commit -a -qm all; Check 'W3 secret via commit -a is blocked' $true $rc
$rc = G commit -qm partial -- app.py; Check 'W4 secret via commit <path> is blocked' $true $rc
G checkout -q -- app.py | Out-Null

W "$repo\requirements.txt" "django==2.2.0`n"
G add requirements.txt | Out-Null; $rc = G commit -qm vuln; Check 'W5 vulnerable dependency is blocked' $true $rc
G reset -q HEAD requirements.txt | Out-Null; Remove-Item "$repo\requirements.txt"

$wrepo = Join-Path $work 'winrepo'
New-Item -ItemType Directory $wrepo | Out-Null
git -C $wrepo init -q; git -C $wrepo config user.email test@example.invalid; git -C $wrepo config user.name test
W "$wrepo\.git\hooks\pre-commit" "#!/bin/sh`ntouch local-hook-ran`n"
W "$wrepo\a.txt" "TOKEN = `"$(Tok)`"`n"
git -C $wrepo add a.txt 2>$null; git -C $wrepo commit -qm win 2>&1 | Out-Host; $rc = $LASTEXITCODE
$ran = Test-Path "$wrepo\local-hook-ran"
Check 'W6 Windows repo is not scanned (WSL only) and its own hook runs' $false ($(if ($rc -eq 0 -and $ran) { 0 } else { 1 }))

$bridge = "$env:USERPROFILE\.claude\hooks\wsl_bridge.py"
function Edit-Hook($p) {
  $in = Join-Path $work 'hook-in.json'; $err = Join-Path $work 'hook-err.txt'
  W $in ('{"tool_name":"Edit","tool_input":{"file_path":' + (ConvertTo-Json $p) + '}}')
  $proc = Start-Process -FilePath python -ArgumentList "`"$bridge`" post-edit" -RedirectStandardInput $in `
    -RedirectStandardError $err -NoNewWindow -Wait -PassThru
  $script:hookErr = Get-Content -Raw $err
  return $proc.ExitCode
}
W "$repo\bad.py" "def f(:`n"
$rc = Edit-Hook "$repo\bad.py"; Check 'W7a bad Python on a WSL path is reported' $true $rc
Check 'W7b error message uses the Windows path' $false ($(if ("$hookErr".Contains("$repo\bad.py")) { 0 } else { 1 }))
W "$repo\good.py" "def f(): return 1`n"
$rc = Edit-Hook "$repo\good.py"; Check 'W7c good Python on a WSL path passes' $false $rc
W "$wrepo\bad.py" "def f(:`n"
$rc = Edit-Hook "$wrepo\bad.py"; Check 'W7d Windows path is skipped' $false $rc

""
"===== RESULTS"
$results
Remove-Item -Recurse -Force $repo -ErrorAction SilentlyContinue
Stop-Transcript | Out-Null
$keep = Join-Path $env:USERPROFILE '.cache\shiftleft-wintest-last.log'
Copy-Item $log $keep -Force
Remove-Item -Recurse -Force $work -ErrorAction SilentlyContinue
"Log: $keep"
