# Compatibility wrapper. The main build logic is in build_exam.ps1.
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
& (Join-Path $dir 'build_exam.ps1')
