# Sobe a API da Baozi Store.
# Usa o Java 17+ e o Maven do computador; se não encontrar, baixa versões portáteis
# para a pasta .tools (não instala nada no Windows).
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
Set-Location $PSScriptRoot
$tools = Join-Path $PSScriptRoot '.tools'
New-Item -ItemType Directory -Force -Path $tools | Out-Null

function Get-JavaMajor([string]$javaExe) {
    $ErrorActionPreference = 'Continue'
    try {
        $out = (& $javaExe -version 2>&1 | ForEach-Object { "$_" }) -join "`n"
        if ($out -match 'version "(\d+)(\.(\d+))?') {
            $major = [int]$Matches[1]
            if ($major -eq 1) { $major = [int]$Matches[3] }   # formato antigo: 1.8 = Java 8
            return $major
        }
    } catch { }
    return 0
}

# ---------- Java 17+ ----------
$javaOk = $false
if ($env:JAVA_HOME -and (Test-Path "$env:JAVA_HOME\bin\java.exe")) {
    if ((Get-JavaMajor "$env:JAVA_HOME\bin\java.exe") -ge 17) { $javaOk = $true }
}
if (-not $javaOk) {
    $cmd = Get-Command java -ErrorAction SilentlyContinue
    if ($cmd -and (Get-JavaMajor $cmd.Source) -ge 17) {
        $env:JAVA_HOME = Split-Path (Split-Path $cmd.Source)
        $javaOk = $true
    }
}
if (-not $javaOk) {
    $jdk = Get-ChildItem $tools -Directory -Filter 'jdk-*' -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $jdk) {
        Write-Host 'Java 17+ nao encontrado. Baixando JDK 21 portatil (Eclipse Temurin)... (pode levar alguns minutos)'
        $zip = Join-Path $tools 'jdk.zip'
        Invoke-WebRequest -Uri 'https://api.adoptium.net/v3/binary/latest/21/ga/windows/x64/jdk/hotspot/normal/eclipse' -OutFile $zip
        Expand-Archive -Force $zip $tools
        Remove-Item $zip
        $jdk = Get-ChildItem $tools -Directory -Filter 'jdk-*' | Select-Object -First 1
    }
    $env:JAVA_HOME = $jdk.FullName
}
$env:Path = "$env:JAVA_HOME\bin;$env:Path"
Write-Host "Usando Java em: $env:JAVA_HOME"

# ---------- Maven ----------
$mvnCmd = Get-Command mvn -ErrorAction SilentlyContinue
if ($mvnCmd) {
    $mvn = $mvnCmd.Source
} else {
    $ver = '3.9.9'
    $mvnHome = Join-Path $tools "apache-maven-$ver"
    if (-not (Test-Path "$mvnHome\bin\mvn.cmd")) {
        Write-Host "Maven nao encontrado. Baixando Maven $ver portatil..."
        $zip = Join-Path $tools 'maven.zip'
        Invoke-WebRequest -Uri "https://archive.apache.org/dist/maven/maven-3/$ver/binaries/apache-maven-$ver-bin.zip" -OutFile $zip
        Expand-Archive -Force $zip $tools
        Remove-Item $zip
    }
    $mvn = "$mvnHome\bin\mvn.cmd"
}
Write-Host "Usando Maven em: $mvn"
Write-Host ''
Write-Host 'Subindo a API em http://localhost:8080 ... (para parar: Ctrl+C)'
& $mvn spring-boot:run
