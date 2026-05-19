$mavenDir = "apache-maven-3.9.6"
$jdkDir = "jdk-17.0.2"

if (-not (Test-Path -Path $jdkDir)) {
    Write-Host "Downloading OpenJDK 17..."
    Invoke-WebRequest -Uri "https://download.java.net/java/GA/jdk17.0.2/dfd4a8d0985749f896bed50d7138ee7f/8/GPL/openjdk-17.0.2_windows-x64_bin.zip" -OutFile "jdk.zip"
    Write-Host "Extracting OpenJDK..."
    Expand-Archive -Path "jdk.zip" -DestinationPath "." -Force
    Remove-Item "jdk.zip"
}

if (-not (Test-Path -Path $mavenDir)) {
    Write-Host "Downloading Maven..."
    Invoke-WebRequest -Uri "https://archive.apache.org/dist/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.zip" -OutFile "maven.zip"
    Write-Host "Extracting Maven..."
    Expand-Archive -Path "maven.zip" -DestinationPath "." -Force
    Remove-Item "maven.zip"
}

$env:JAVA_HOME = "$PWD\$jdkDir"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

Write-Host "Java Version:"
& java -version

Write-Host "Starting application with Jetty..."
& ".\$mavenDir\bin\mvn.cmd" clean jetty:run
