$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url32        = 'https://filedn.eu/l6hrQdIONMfS36XFW6FwzhS/xmlblueprint-archive-22.2026.08.17.exe'
$checksum32   = 'c6648d1d56f1375828b56d0b55d4d9ddba57800eb9f27fcdab6103ebf8755a2e'
$url64        = ''
$checksum64   = 'c6648d1d56f1375828b56d0b55d4d9ddba57800eb9f27fcdab6103ebf8755a2e'
$installerArgs = $env:ChocolateyPackageParameters

$packageArgs = @{
    packageName   = $env:ChocolateyPackageName
    unzipLocation = $toolsDir
    fileType      = 'EXE'
    url           = $url32
    softwareName  = 'XMLBlueprint*'
    checksum      = $checksum32
    checksumType  = 'sha256'
    silentArgs    = "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- $installerArgs"
    validExitCodes = @(0)
}

if ($url64) {
    $packageArgs['url64bit'] = $url64
    $packageArgs['checksum64'] = $checksum64
} elseif (-not $checksum32) {
    $packageArgs['checksum'] = $checksum64
}

Install-ChocolateyPackage @packageArgs
