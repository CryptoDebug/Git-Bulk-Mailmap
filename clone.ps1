# ⚙️ Customize these values:
$githubUser = "YourGitHubUsername"                # Your GitHub username
$reposPath  = "C:\Users\YourName\Documents\Repos" # Local folder for cloning

# ⚠️ Don't change that:
Get-ChildItem -Directory $reposPath | ForEach-Object {
    $repo = $_.Name
    $url  = "https://github.com/$githubUser/$repo.git"
    Write-Host ">>> Clean re-clone of $repo"

    Remove-Item -Recurse -Force "$reposPath\$repo"

    git clone $url "$reposPath\$repo"
}
