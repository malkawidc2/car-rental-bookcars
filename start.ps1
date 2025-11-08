#requires -version 7.0
<#!
.SYNOPSIS
  Boots the BookCars monorepo for local development on Windows.

.DESCRIPTION
  Stops any existing dev servers bound to the usual ports, terminates lingering Node/Vite/npm
  processes spawned from this repository, then starts the backend, admin, and frontend dev servers
  in dedicated PowerShell windows. Finally, opens the customer-facing frontend in the default browser.

.NOTES
  Run from a PowerShell session with execution policy permitting local scripts:
    Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
  Then execute:
    ./start.ps1
#>

[CmdletBinding()]
param(
  [int[]]$Ports = @(4002, 3001, 3002),
  [switch]$SkipBrowser
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = $PSScriptRoot

function Stop-Listeners {
  param([int[]]$PortList)
  foreach ($port in $PortList) {
    try {
      $listeners = Get-NetTCPConnection -LocalPort $port -ErrorAction Stop |
        Select-Object -Property OwningProcess -Unique
    } catch {
      Write-Verbose "No listeners found on port $port."
      continue
    }

    foreach ($listener in $listeners) {
      if (-not $listener.OwningProcess) { continue }
      try {
        $proc = Get-Process -Id $listener.OwningProcess -ErrorAction Stop
        Write-Host "Stopping process $($proc.ProcessName) (PID $($proc.Id)) listening on port $port" -ForegroundColor Yellow
        Stop-Process -Id $proc.Id -Force -ErrorAction Stop
      } catch {
        $msg = $_.Exception.Message
        Write-Warning "Failed to stop process on port ${port}: $msg"
      }
    }
  }
}

function Stop-RepoProcesses {
  param([string]$RootPath)
  $candidates = @('node', 'npm', 'vite', 'expo')
  foreach ($name in $candidates) {
    try {
      $processes = Get-Process -Name $name -ErrorAction Stop
    } catch {
      continue
    }

    foreach ($proc in $processes) {
      $procPath = $null
      try { $procPath = $proc.Path } catch { }
      if ($procPath -and $procPath -like "$RootPath*") {
        Write-Host "Stopping repo process $name (PID $($proc.Id))" -ForegroundColor Yellow
        try { Stop-Process -Id $proc.Id -Force -ErrorAction Stop } catch { Write-Warning $_ }
      }
    }
  }
}

function Start-App {
  param(
    [string]$Name,
    [string]$WorkingDirectory,
    [string]$Command
  )

  $pwshExe = (Get-Command pwsh -ErrorAction SilentlyContinue)?.Source
  if (-not $pwshExe) {
    $pwshExe = (Get-Process -Id $PID).Path
  }

  $scriptBlock = "Set-Location '$WorkingDirectory'; Write-Host 'Starting ${Name}...' -ForegroundColor Cyan; $Command"
  Write-Host "Launching $Name window" -ForegroundColor Green
  Start-Process -FilePath $pwshExe -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-Command',$scriptBlock
}

Write-Host '==> Cleaning previous dev processes' -ForegroundColor Cyan
Stop-Listeners -PortList $Ports
Stop-RepoProcesses -RootPath $repoRoot

$apps = @(
  @{ Name = 'Backend API'; Path = Join-Path $repoRoot 'backend'; Command = 'npm run dev' },
  @{ Name = 'Admin App'; Path = Join-Path $repoRoot 'admin'; Command = 'npm run dev' },
  @{ Name = 'Frontend App'; Path = Join-Path $repoRoot 'frontend'; Command = 'npm run dev' }
)

Write-Host '==> Starting applications' -ForegroundColor Cyan
foreach ($app in $apps) {
  Start-App -Name $app.Name -WorkingDirectory $app.Path -Command $app.Command
}

if (-not $SkipBrowser) {
  $frontendUrl = 'http://localhost:3002'
  Write-Host "==> Opening $frontendUrl" -ForegroundColor Cyan
  Start-Process $frontendUrl | Out-Null
}

Write-Host 'All services launched. Press Ctrl+C in individual windows to stop them.' -ForegroundColor Cyan
