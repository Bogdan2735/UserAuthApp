$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$toolsDir = Join-Path $projectRoot ".tools"
$mavenVersion = "3.9.9"
$tomcatVersion = "10.1.24"
$mavenDir = Join-Path $toolsDir "apache-maven-$mavenVersion"
$tomcatDir = Join-Path $toolsDir "apache-tomcat-$tomcatVersion"

New-Item -ItemType Directory -Force -Path $toolsDir | Out-Null

if (-not (Test-Path $mavenDir)) {
    $mavenZip = Join-Path $toolsDir "apache-maven-$mavenVersion-bin.zip"
    Invoke-WebRequest -Uri "https://archive.apache.org/dist/maven/maven-3/$mavenVersion/binaries/apache-maven-$mavenVersion-bin.zip" -OutFile $mavenZip
    Expand-Archive -Path $mavenZip -DestinationPath $toolsDir -Force
}

if (-not (Test-Path $tomcatDir)) {
    $tomcatZip = Join-Path $toolsDir "apache-tomcat-$tomcatVersion-windows-x64.zip"
    Invoke-WebRequest -Uri "https://archive.apache.org/dist/tomcat/tomcat-10/v$tomcatVersion/bin/apache-tomcat-$tomcatVersion-windows-x64.zip" -OutFile $tomcatZip
    Expand-Archive -Path $tomcatZip -DestinationPath $toolsDir -Force
}

$javaCmd = Get-Command java -ErrorAction Stop
$javaBin = Split-Path -Parent $javaCmd.Source
$env:JAVA_HOME = Split-Path -Parent $javaBin
$env:MAVEN_HOME = $mavenDir
$env:Path = "$($mavenDir)\bin;$env:Path"

Push-Location $projectRoot
try {
    mvn clean package
    Copy-Item ".\target\UserAuthApp-1.0-SNAPSHOT.war" "$tomcatDir\webapps\UserAuthApp.war" -Force

    $env:CATALINA_HOME = $tomcatDir
    $env:CATALINA_BASE = $tomcatDir
    & "$tomcatDir\bin\catalina.bat" start | Out-Null

    $status = $null
    for ($i = 0; $i -lt 30; $i++) {
        try {
            $status = (Invoke-WebRequest -Uri "http://localhost:8080/UserAuthApp/login" -UseBasicParsing -TimeoutSec 5).StatusCode
            break
        }
        catch {
            Start-Sleep -Seconds 1
        }
    }

    if (-not $status) {
        throw "Tomcat started, but endpoint /UserAuthApp/login is not reachable after 30 seconds."
    }

    Write-Host "App started. HTTP status: $status"
    Write-Host "Open: http://localhost:8080/UserAuthApp/login"
    Write-Host "Test users: user1/pass1 or user2/pass2"
}
finally {
    Pop-Location
}
