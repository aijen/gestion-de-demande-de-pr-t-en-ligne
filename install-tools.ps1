$ErrorActionPreference = "Stop"
Write-Host "Creating Maven directory at C:\maven..."
$mavenDir = "C:\maven"
if (-not (Test-Path $mavenDir)) {
    New-Item -ItemType Directory -Path $mavenDir | Out-Null
}

Write-Host "Downloading Apache Maven 3.9.6..."
$url = "https://archive.apache.org/dist/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.zip"
$zipPath = "$mavenDir\apache-maven.zip"
Invoke-WebRequest -Uri $url -OutFile $zipPath

Write-Host "Extracting Maven..."
Expand-Archive -Path $zipPath -DestinationPath $mavenDir -Force

$mavenHome = "$mavenDir\apache-maven-3.9.6"
Write-Host "Maven extracted to $mavenHome"

Write-Host "Configuring Environment Variables (MAVEN_HOME, M2_HOME)..."
[Environment]::SetEnvironmentVariable("MAVEN_HOME", $mavenHome, "User")
[Environment]::SetEnvironmentVariable("M2_HOME", $mavenHome, "User")

Write-Host "Adding Maven to PATH variable..."
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
$mavenBin = "$mavenHome\bin"

if ($userPath -notlike "*$mavenBin*") {
    $newPath = $userPath
    if (-not $newPath.EndsWith(";")) {
        $newPath += ";"
    }
    $newPath += $mavenBin
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "Maven added to PATH."
} else {
    Write-Host "Maven is already in PATH."
}

Write-Host "Cleaning up zip file..."
Remove-Item $zipPath

Write-Host "============================"
Write-Host " Installing Kubernetes Tools "
Write-Host "============================"

$k8sDir = "C:\k8s"
if (-not (Test-Path $k8sDir)) {
    New-Item -ItemType Directory -Path $k8sDir | Out-Null
}

Write-Host "Downloading kubectl..."
$kubectlUrl = "https://dl.k8s.io/release/v1.30.0/bin/windows/amd64/kubectl.exe"
Invoke-WebRequest -Uri $kubectlUrl -OutFile "$k8sDir\kubectl.exe"

Write-Host "Downloading minikube..."
$minikubeUrl = "https://storage.googleapis.com/minikube/releases/latest/minikube-windows-amd64.exe"
Invoke-WebRequest -Uri $minikubeUrl -OutFile "$k8sDir\minikube.exe"

Write-Host "Adding Kubernetes Tools to PATH variable..."
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($userPath -notlike "*$k8sDir*") {
    $newPath = $userPath
    if (-not $newPath.EndsWith(";")) {
        $newPath += ";"
    }
    $newPath += $k8sDir
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "Kubernetes tools added to PATH."
} else {
    Write-Host "Kubernetes tools are already in PATH."
}

Write-Host "Maven and Kubernetes tools installation completed successfully!"
