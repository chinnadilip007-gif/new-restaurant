param(
  [string]$ServerUrl = "http://192.168.1.100:3000",
  [string]$AppPrefix = "DineFlow"
)

# Builds 5 role-specific Android APKs (Customer, Kitchen, Waiter, Owner, Admin)
# Requires Java JDK 17+ and Android SDK (already at $env:LOCALAPPDATA\Android\Sdk)

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "apks-output" | Out-Null

$roles = @(
  @{ Mode = "customer"; Name = "$AppPrefix Menu";   Id = "com.dineflow.customer"; File = "$AppPrefix-CustomerMenu.apk" },
  @{ Mode = "kitchen";  Name = "$AppPrefix KDS";    Id = "com.dineflow.kitchen";  File = "$AppPrefix-KitchenKDS.apk" },
  @{ Mode = "waiter";   Name = "$AppPrefix Waiter"; Id = "com.dineflow.waiter";   File = "$AppPrefix-WaiterPOS.apk" },
  @{ Mode = "owner";    Name = "$AppPrefix Owner";  Id = "com.dineflow.owner";    File = "$AppPrefix-OwnerProfits.apk" },
  @{ Mode = "admin";    Name = "$AppPrefix Admin";  Id = "com.dineflow.admin";    File = "$AppPrefix-AdminSetup.apk" }
)

npm run build

foreach ($r in $roles) {
  Write-Host "Building $($r.File) pointing to $ServerUrl/?mode=$($r.Mode) ..." -ForegroundColor Cyan
  $capConfig = @{
    appId = $r.Id
    appName = $r.Name
    webDir = "dist"
    server = @{
      url = "$ServerUrl/?mode=$($r.Mode)"
      cleartext = $true
      androidScheme = "http"
    }
  } | ConvertTo-Json -Depth 4
  Set-Content -Path "capacitor.config.json" -Value $capConfig -Encoding UTF8

  npx cap sync android
  Push-Location android
  .\gradlew.bat assembleDebug
  Pop-Location

  Copy-Item "android\app\build\outputs\apk\debug\app-debug.apk" "apks-output\$($r.File)" -Force
  Write-Host "Created apks-output\$($r.File)" -ForegroundColor Green
}

Write-Host "All 5 Android APKs built in apks-output\" -ForegroundColor Green
