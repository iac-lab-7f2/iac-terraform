param([string]$Mappe = "modules/network")

$ErrorActionPreference = "Stop"

$steg = [ordered]@{
  "fmt"      = { terraform fmt -check -diff -recursive }
  "init"     = { terraform init -backend=false -input=false > $null }
  "validate" = { terraform validate }
  "tflint"   = {
    tflint --init > $null
    if ($LASTEXITCODE -ne 0) { return }
    tflint
  }
  "checkov"  = { checkov -d . }
  "test"     = { terraform test }
}

Push-Location (Join-Path $PSScriptRoot $Mappe)
try {
  foreach ($navn in $steg.Keys) {
    Write-Host "`n== $navn ==" -ForegroundColor Cyan
    & $steg[$navn]

    if ($LASTEXITCODE -ne 0) {
      Write-Host "`n? Stoppet på $navn" -ForegroundColor Red
      exit 1
    }
  }
  Write-Host "`nV Alle sjekkene er grønne" -ForegroundColor Green
}
finally {
  Pop-Location
}
