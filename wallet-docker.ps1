param(
    [Parameter(Mandatory, Position = 0)]
    [ValidateSet('build', 'start', 'stop', 'remove', 'status', 'logs')]
    [string]$Action,
    [ValidateRange(1, 65535)]
    [int]$Port = 8080
)
$ErrorActionPreference = 'Stop'
$commands = @{
    build  = @('build')
    start  = @('up', '-d', '--no-build', '--pull', 'never')
    stop   = @('stop')
    remove = @('down', '--rmi', 'all')
    status = @('ps', '-a')
    logs   = @('logs', '--tail', '100')
}
$revision = git -C $PSScriptRoot rev-parse --short HEAD
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$composeArgs = $commands[$Action]
& wsl.exe -d docker-host --cd $PSScriptRoot -- env "COMMIT_HASH=$revision" "WALLET_PORT=$Port" docker compose -f compose.yaml @composeArgs
if ($LASTEXITCODE -ne 0 -or $Action -ne 'start') { exit $LASTEXITCODE }

# Keep a WSL client connected while the app runs. docker wait exits on stop.
$containerId = wsl.exe -d docker-host --cd $PSScriptRoot -- docker compose -f compose.yaml ps -q app
if ($LASTEXITCODE -ne 0 -or $containerId -notmatch '^[0-9a-f]{12,64}$') {
    throw 'Could not identify the running trackingWallet container.'
}
$waiter = Get-CimInstance Win32_Process -Filter "Name = 'wsl.exe'" |
    Where-Object { $_.CommandLine -like "*docker wait $containerId" }
if (!$waiter) {
    Start-Process wsl.exe -ArgumentList '-d', 'docker-host', '--', 'docker', 'wait', $containerId -WindowStyle Hidden
}
