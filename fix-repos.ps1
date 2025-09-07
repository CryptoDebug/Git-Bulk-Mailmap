# ⚙️ Customize these values:
$mailmapPath = "C:\Users\YourName\Documents\Repos\mailmap.txt" # Path to mailmap file
$reposPath   = "C:\Users\YourName\Documents\Repos"              # Path to repositories
$githubUser  = "YourGitHubUsername"                             # Your GitHub username

# ⚠️ Don't change that:
Get-ChildItem -Directory $reposPath | ForEach-Object {
    Set-Location $_.FullName
    Write-Host "`n>>> Processing repository $($_.Name)"

    $url = (git remote get-url origin 2>$null)
    if ($url) {
        git remote remove origin
    } else {
        $url = "https://github.com/$githubUser/$($_.Name).git"
    }

    $packDir = "$pwd\.git\objects\pack"
    if (-not (Test-Path $packDir)) {
        New-Item -ItemType Directory -Path $packDir -Force | Out-Null
    }

    python -m git_filter_repo --mailmap $mailmapPath --force

    git remote add origin $url
    git push --force --all
    git push --force --tags
}
