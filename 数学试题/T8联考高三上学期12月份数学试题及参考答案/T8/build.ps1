$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot

$jobs = @(
    @{ Wrapper = 'student.tex'; Name = '2027届八省联合（T8）调研考试（数学学生版）' },
    @{ Wrapper = 'teacher.tex'; Name = '2027届八省联合（T8）调研考试（数学教师版）' }
)

foreach ($job in $jobs) {
    Write-Host "==> Compiling $($job.Wrapper) (pass 1)" -ForegroundColor Cyan
    xelatex -interaction=nonstopmode -halt-on-error $job.Wrapper
    if ($LASTEXITCODE -ne 0) { throw "First pass failed for $($job.Wrapper)" }

    Write-Host "==> Compiling $($job.Wrapper) (pass 2)" -ForegroundColor Cyan
    xelatex -interaction=nonstopmode -halt-on-error $job.Wrapper
    if ($LASTEXITCODE -ne 0) { throw "Second pass failed for $($job.Wrapper)" }

    $pdf = [System.IO.Path]::ChangeExtension($job.Wrapper, '.pdf')
    Copy-Item -LiteralPath $pdf -Destination (Join-Path $PSScriptRoot ($job.Name + '.pdf')) -Force
}

Write-Host 'Done. Student and teacher PDFs have been generated.' -ForegroundColor Green
