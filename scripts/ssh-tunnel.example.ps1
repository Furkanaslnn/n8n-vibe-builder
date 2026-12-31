<#
.SYNOPSIS
    Open a secure local SSH tunnel to your private self-hosted n8n instance.
    Keeps n8n UI and REST API 100% private while allowing local AI MCP access.

.EXAMPLE
    .\scripts\ssh-tunnel.example.ps1 -SshUser ubuntu -SshHost 203.0.113.10
#>
param(
    [string]$SshUser = "your-user",
    [string]$SshHost = "your-server-ip-or-host",
    [int]$LocalPort = 5678,
    [int]$RemotePort = 5678
)

Write-Host "Opening SSH tunnel: http://127.0.0.1:$LocalPort -> ${SshHost}:127.0.0.1:$RemotePort" -ForegroundColor Cyan
ssh -N -L "${LocalPort}:127.0.0.1:${RemotePort}" "${SshUser}@${SshHost}"
