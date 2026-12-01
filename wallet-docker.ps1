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
exit $LASTEXITCODE
