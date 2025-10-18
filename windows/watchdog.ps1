while (1)
{
    Write-Host Waiting for update
    $out = ssh m2 "while [ ! -f .wd-update ]; do sleep 1; done; cat .wd-update 2>&1"
    if ($out -ne $null -and -not $out.contains('No such file or directory')) {
        $voice = New-Object -ComObject Sapi.spvoice
        $voice.rate = 0
        $voice.speak($out)
        Write-Host Waiting to clear
        ssh m2 "while [ -f .wd-update ]; do sleep 1; done"
        continue
    }
    Start-Sleep 1
}
