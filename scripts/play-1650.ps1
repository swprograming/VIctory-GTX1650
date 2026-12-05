# VIctory-GTX1650 - Experimental low-memory profile V1
# Target: GTX 1650 4GB, Ryzen 5 4600H, 24GB RAM

param(
    [string]$Exe,
    [string[]]$Shaders = @(),
    [switch]$ShowProfile,
    [switch]$VramGuard,
    [switch]$Safe,
    [switch]$Hud,
    [switch]$Kbm,
    [ValidateRange(0.5, 1.0)]
    [double]$Scale = 0.5,
    [ValidateRange(0, 3)]
    [int]$MipDrop = 3
)

$ErrorActionPreference = 'Stop'

$profile1650 = @{
    VICTORY_D3D12_ADAPTER = 'GTX 1650'
    VICTORY_CARD_ROOM_FOR_TARGETS_MB = '512'
    VICTORY_CARD_BUFFERS_MB = '512'
    VICTORY_CARD_WINDOWS_MB = '256'
    VICTORY_TEXTURE_ROOM_PERCENT = '70'
    VICTORY_TEXTURE_STAGE_MB = '32'
    VICTORY_TEXTURE_STAGE_MS = '6'
    VICTORY_VRAM_GUARD = $(if ($VramGuard) {'1'} else {'0'})
    VICTORY_RESIDENCY = '1'
    VICTORY_RESIDENCY_LIMITED = '1'
    VICTORY_THIN_THREADS = '4'
    VICTORY_JOIN_PARTS = '4'
}

if ($ShowProfile) {
    Write-Host "VIctory-GTX1650 Profile V1"
    Write-Host "Output: 1280x720"
    Write-Host "Render scale: $Scale"
    Write-Host "Mip drop: $MipDrop"
    $profile1650.GetEnumerator() |
        Sort-Object Name |
        Format-Table Name, Value -AutoSize
    return
}

if (-not $Exe -and $Shaders.Count -eq 0) {
    throw "Supply your own compatible game files or use -ShowProfile."
}

$args1650 = @{
    Scale = $Scale
    MipDrop = $MipDrop
    Safe = $Safe
    Hud = $Hud
    Kbm = $Kbm
    More = $profile1650
}

if ($Exe) {
    $args1650.Exe = $Exe
}

if ($Shaders.Count -gt 0) {
    $args1650.Shaders = $Shaders
}

& (Join-Path $PSScriptRoot 'play-1060.ps1') @args1650
