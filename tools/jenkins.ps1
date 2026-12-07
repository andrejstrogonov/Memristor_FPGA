# Хелпер управления Jenkins-пайплайном через REST API (без чтения сырых логов).
# Секреты — только из переменных окружения (не коммитить!):
#   $env:JENKINS_URL  (по умолчанию http://localhost:8081)
#   $env:JENKINS_USER / $env:JENKINS_TOKEN
param(
    [Parameter(Mandatory)][ValidateSet("status","ensure","build","wait","console")][string]$Action,
    [string]$Job = "memristor-fpga",
    [int]$BuildNumber = 0,
    [int]$TimeoutSec = 600,
    [switch]$Flow
)
$ErrorActionPreference = "Stop"
$base = if ($env:JENKINS_URL) { $env:JENKINS_URL } else { "http://localhost:8081" }
$pair = "$($env:JENKINS_USER):$($env:JENKINS_TOKEN)"
$b64  = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes($pair))
$auth = @{ Authorization = "Basic $b64" }

function Get-CrumbSession {
    # crumb привязан к JSESSIONID: заголовок и cookie должны быть из одной сессии
    $sess = $null
    try {
        $c = Invoke-RestMethod "$base/crumbIssuer/api/json" -Headers $auth -AllowUnencryptedAuthentication -SessionVariable sess
        return @{ headers = ($auth + @{ $c.crumbRequestField = $c.crumb }); session = $sess }
    } catch {
        return @{ headers = $auth; session = $null }
    }
}

switch ($Action) {
    "status" {
        $n = if ($BuildNumber) { $BuildNumber } else { "lastBuild" }
        $b = Invoke-RestMethod "$base/job/$Job/$n/api/json" -Headers $auth -AllowUnencryptedAuthentication
        "build=$($b.number) building=$($b.building) result=$($b.result) duration=$([math]::Round($b.duration/1000))s"
        try {
            $wf = Invoke-RestMethod "$base/job/$Job/$n/wfapi/describe" -Headers $auth -AllowUnencryptedAuthentication
            $wf.stages | ForEach-Object { "  stage {0,-28} {1,-8} {2:N1}s" -f $_.name, $_.status, ($_.durationMillis/1000) }
        } catch { "  (wfapi недоступен: установлен pipeline-stage-view?)" }
    }
    "ensure" {
        $xml = Get-Content "$PSScriptRoot/../jenkins/job-config.xml" -Raw
        $cs = Get-CrumbSession
        try {
            Invoke-RestMethod "$base/job/$Job/config.xml" -Method Post -Headers $cs.headers -WebSession $cs.session -ContentType "application/xml" -Body $xml -AllowUnencryptedAuthentication | Out-Null
            "job $Job updated"
        } catch {
            Invoke-RestMethod "$base/createItem?name=$Job" -Method Post -Headers $cs.headers -WebSession $cs.session -ContentType "application/xml" -Body $xml -AllowUnencryptedAuthentication | Out-Null
            "job $Job created"
        }
    }
    "build" {
        $cs = Get-CrumbSession
        if ($Flow) {
            Invoke-RestMethod "$base/job/$Job/buildWithParameters?RUN_FLOW=true" -Method Post -Headers $cs.headers -WebSession $cs.session -AllowUnencryptedAuthentication | Out-Null
            "flow build queued for $Job (RUN_FLOW=true)"
        } else {
            Invoke-RestMethod "$base/job/$Job/build" -Method Post -Headers $cs.headers -WebSession $cs.session -AllowUnencryptedAuthentication | Out-Null
            "build queued for $Job"
        }
    }
    "wait" {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        while ($sw.Elapsed.TotalSeconds -lt $TimeoutSec) {
            try {
                $b = Invoke-RestMethod "$base/job/$Job/lastBuild/api/json?tree=number,building,result,duration" -Headers $auth -AllowUnencryptedAuthentication
                if (-not $b.building -and $b.result) {
                    "build=$($b.number) result=$($b.result) duration=$([math]::Round($b.duration/1000))s"
                    exit $(if ($b.result -eq "SUCCESS") { 0 } else { 1 })
                }
            } catch { Start-Sleep -Seconds 5; continue }
            Start-Sleep -Seconds 10
        }
        "still building after ${TimeoutSec}s"; exit 2
    }
    "console" {
        $n = if ($BuildNumber) { $BuildNumber } else { "lastBuild" }
        (Invoke-RestMethod "$base/job/$Job/$n/consoleText" -Headers $auth -AllowUnencryptedAuthentication) -split "`n" | Select-Object -Last 40
    }
}
