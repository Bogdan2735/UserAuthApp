$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$tomcatDir = Join-Path $projectRoot ".tools\apache-tomcat-10.1.24"

if (-not (Test-Path $tomcatDir)) {
    Write-Host "Tomcat is not installed in .tools yet."
    exit 0
}

$javaCmd = Get-Command java -ErrorAction Stop
$javaBin = Split-Path -Parent $javaCmd.Source
$env:JAVA_HOME = Split-Path -Parent $javaBin
$env:CATALINA_HOME = $tomcatDir
$env:CATALINA_BASE = $tomcatDir

& "$tomcatDir\bin\catalina.bat" stop
