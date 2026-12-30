# Build the student and teacher PDFs from the single exam-zh source.
# This file is intentionally ASCII-only so Windows PowerShell 5.1 can parse it.
$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch { }

$dir = $PSScriptRoot
if (-not $dir) {
    $dir = Split-Path -Parent $MyInvocation.MyCommand.Path
}
Set-Location -LiteralPath $dir

$tex = Get-ChildItem -LiteralPath $dir -Filter '*.tex' |
    Where-Object { -not $_.Name.StartsWith('.') } |
    Select-Object -First 1

if (-not $tex) {
    throw 'No .tex file was found in the script folder.'
}

$xelatexCommand = Get-Command xelatex -ErrorAction SilentlyContinue
if (-not $xelatexCommand) {
    $candidates = @(
        'C:\texlive\2026\bin\windows\xelatex.exe',
        'C:\texlive\2025\bin\windows\xelatex.exe',
        'C:\texlive\2024\bin\windows\xelatex.exe'
    )
    $found = $candidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
    if (-not $found) {
        throw 'xelatex was not found. Please install TeX Live or add xelatex to PATH.'
    }
    $env:Path = (Split-Path -Parent $found) + ';' + $env:Path
}

function Invoke-XeLaTeX {
    param(
        [Parameter(Mandatory = $true)]
        [string]$JobName
    )

    Write-Host "==> Compiling $JobName ..."
    & xelatex -interaction=nonstopmode -halt-on-error "-jobname=$JobName" "$($tex.FullName)"
    $exitCode = $LASTEXITCODE

    if ($exitCode -ne 0) {
        throw "XeLaTeX failed for $JobName with exit code $exitCode. Check $JobName.log."
    }
}

$jobs = @('math_exam_student', 'math_exam_teacher')

foreach ($job in $jobs) {
    # Two passes resolve page references and the footer page count.
    Invoke-XeLaTeX -JobName $job
    Invoke-XeLaTeX -JobName $job
}

$baseName = [System.IO.Path]::GetFileNameWithoutExtension($tex.Name)
$lastUnderscore = $baseName.LastIndexOf('_')
if ($lastUnderscore -ge 0) {
    $prefix = $baseName.Substring(0, $lastUnderscore)
} else {
    $prefix = $baseName
}

# Chinese suffixes are built from code points to keep this script ASCII-only.
$studentSuffix = -join ([char]0x5B66, [char]0x751F, [char]0x7248)
$teacherSuffix = -join ([char]0x6559, [char]0x5E08, [char]0x7248)
$studentPdfName = "$prefix`_$studentSuffix.pdf"
$teacherPdfName = "$prefix`_$teacherSuffix.pdf"

Copy-Item -LiteralPath (Join-Path $dir 'math_exam_student.pdf') `
          -Destination (Join-Path $dir $studentPdfName) -Force
Copy-Item -LiteralPath (Join-Path $dir 'math_exam_teacher.pdf') `
          -Destination (Join-Path $dir $teacherPdfName) -Force

# Remove job-name intermediate files.
foreach ($job in $jobs) {
    foreach ($ext in @('aux', 'log', 'out', 'toc', 'fls', 'fdb_latexmk', 'synctex.gz', 'pdf')) {
        $path = Join-Path $dir "$job.$ext"
        if (Test-Path -LiteralPath $path) {
            Remove-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
        }
    }
}

# Remove intermediate files from direct compilation of the Chinese-named source.
foreach ($ext in @('aux', 'log', 'out', 'toc', 'fls', 'fdb_latexmk', 'synctex.gz')) {
    $path = Join-Path $dir "$baseName.$ext"
    if (Test-Path -LiteralPath $path) {
        Remove-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
    }
}

Write-Host ''
Write-Host 'Build completed successfully:'
Write-Host "  $studentPdfName"
Write-Host "  $teacherPdfName"
