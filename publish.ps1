# Publish the required add-ons to the rolling GitHub release.
#
# Flow: edit an addon's files, bump its version + note + date in
# addons-manifest.json, then run this. It re-zips all three add-ons, fills in
# sha256/size, moves the previously released version into history, uploads
# zips + manifest to the "addons" release, and commits + pushes the repo.

$ErrorActionPreference = 'Stop'
$repo = 'lJazzpahlol/project-tbc-addons'
$tag  = 'addons'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root

# -Encoding UTF8 matters: PS 5.1 reads BOM-less files as ANSI otherwise,
# which mangles em-dashes and any other non-ASCII in the notes.
$manifest = Get-Content "$root\addons-manifest.json" -Raw -Encoding UTF8 | ConvertFrom-Json

# What's currently released — used to build history automatically.
$released = $null
try {
  $released = Invoke-RestMethod "https://github.com/$repo/releases/latest/download/addons-manifest.json"
} catch {
  Write-Host 'note: could not read the released manifest (first publish?) — history left as-is.'
}

New-Item -ItemType Directory -Force "$root\dist" | Out-Null
foreach ($addon in $manifest.addons) {
  $zip = Join-Path "$root\dist" $addon.zip
  if (Test-Path $zip) { Remove-Item $zip -Force -Confirm:$false }
  Compress-Archive -Path (Join-Path $root $addon.folder) -DestinationPath $zip
  $addon.sha256 = (Get-FileHash $zip -Algorithm SHA256).Hash
  $addon.size = (Get-Item $zip).Length

  if ($released) {
    $old = $released.addons | Where-Object { $_.zip -eq $addon.zip } | Select-Object -First 1
    if ($old -and $old.version -ne $addon.version) {
      $entry = [PSCustomObject]@{ version = $old.version; date = $old.date; note = $old.note }
      $addon.history = @($addon.history) + $entry
    } elseif ($old -and $old.sha256 -ne $addon.sha256) {
      Write-Warning ("{0}: files changed but the version is still {1} - bump version/date/note in addons-manifest.json or users will not be offered the update." -f $addon.name, $addon.version)
    }
  }
  Write-Host ("packed {0} v{1} ({2} bytes)" -f $addon.name, $addon.version, $addon.size)
}

$manifest.updated = Get-Date -Format 'yyyy-MM-dd'
[System.IO.File]::WriteAllText("$root\addons-manifest.json",
  (($manifest | ConvertTo-Json -Depth 8) -replace "`r`n", "`n") + "`n")

$assets = @(Get-ChildItem "$root\dist\*.zip" | ForEach-Object { $_.FullName }) + "$root\addons-manifest.json"

# cmd /c so gh's stderr never trips $ErrorActionPreference = 'Stop'.
cmd /c "gh release view $tag --repo $repo >nul 2>&1"
if ($LASTEXITCODE -ne 0) {
  gh release create $tag --repo $repo --title 'Required AddOns (rolling)' `
    --notes 'Rolling release the Project TBC updater site reads. Current versions live in addons-manifest.json.' @assets
} else {
  gh release upload $tag --repo $repo --clobber @assets
}
if ($LASTEXITCODE -ne 0) { throw 'GitHub release upload failed.' }

git add -A
git commit -m 'Publish required add-ons update'
git push
Write-Host 'published — the updater site picks it up on its next check.'
