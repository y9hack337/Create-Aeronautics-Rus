Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$buildDir = Join-Path $root 'build'
$classesDir = Join-Path $buildDir 'classes'
$resourcesDir = Join-Path $buildDir 'resources'
$distDir = Join-Path $root 'dist'
$depsDir = Join-Path $root '.deps'
$mainJavaDir = Join-Path $root 'src\main\java'
$stubsJavaDir = Join-Path $root 'src\stubs'
$mainResourcesDir = Join-Path $root 'src\main\resources'
$mixinJar = Join-Path $depsDir 'sponge-mixin-0.16.5+mixin.0.8.7.jar'
$mixinUrl = 'https://maven.fabricmc.net/net/fabricmc/sponge-mixin/0.16.5%2Bmixin.0.8.7/sponge-mixin-0.16.5%2Bmixin.0.8.7.jar'
$jarOut = Join-Path $distDir 'create-aeronautics-bundled-russian-translation-1.21.1-1.0.2.jar'

function Assert-UnderRoot([string]$Path) {
	$rootPath = [System.IO.Path]::GetFullPath($root)
	$targetPath = [System.IO.Path]::GetFullPath($Path)
	if (-not $targetPath.StartsWith($rootPath, [System.StringComparison]::OrdinalIgnoreCase)) {
		throw "Refusing to operate outside repository root: $targetPath"
	}
}

foreach ($dir in @($buildDir, $distDir)) {
	Assert-UnderRoot $dir
	if (Test-Path $dir) {
		Remove-Item -Recurse -Force $dir
	}
}

New-Item -ItemType Directory -Force -Path $classesDir, $resourcesDir, $distDir, $depsDir | Out-Null

if (-not (Test-Path $mixinJar)) {
	Write-Host "Downloading sponge-mixin..."
	Invoke-WebRequest -Uri $mixinUrl -OutFile $mixinJar
}

Copy-Item -Recurse -Force (Join-Path $mainResourcesDir '*') $resourcesDir

$sources = @(
	Get-ChildItem -Path $mainJavaDir -Recurse -Filter '*.java' | Select-Object -ExpandProperty FullName
	Get-ChildItem -Path $stubsJavaDir -Recurse -Filter '*.java' | Select-Object -ExpandProperty FullName
)

javac --release 21 -encoding UTF-8 -cp $mixinJar -d $classesDir $sources
if ($LASTEXITCODE -ne 0) {
	throw 'javac failed'
}

Remove-Item -Recurse -Force (Join-Path $classesDir 'net') -ErrorAction SilentlyContinue

jar --create --file $jarOut -C $classesDir . -C $resourcesDir .
if ($LASTEXITCODE -ne 0) {
	throw 'jar packaging failed'
}

Write-Host "Built: $jarOut"
