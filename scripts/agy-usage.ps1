$raw = agy -p /usage --output-format json --print-timeout 20s 2>$null
if (-not $raw) {
    Write-Host "Failed to fetch Antigravity usage." -ForegroundColor Red
    exit 1
}

$json = $raw | ConvertFrom-Json
$groups = $json.command.data.groups
if (-not $groups) {
    Write-Host "Unexpected response:`n$($json.response)" -ForegroundColor Yellow
    exit 1
}

foreach ($g in $groups) {
    Write-Host "`n$($g.name)" -ForegroundColor Cyan
    foreach ($b in $g.buckets) {
        $pct = [math]::Round($b.remaining_fraction * 100, 1)
        if (-not $b.reset_time -or $b.reset_time -like "1970-*") {
            $reset = "Not started"
        } else {
            $dt = ([datetime]::Parse($b.reset_time)).ToLocalTime()
            $reset = "Resets $($dt.ToString('ddd MMM d, h:mm tt'))"
        }
        Write-Host ("  {0,-28} {1,5}% left   ({2})" -f $b.name, $pct, $reset)
    }
}
Write-Host ""
