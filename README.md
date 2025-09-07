# Git Bulk Mailmap

This project allows you to **rewrite the Git history of multiple repositories** to unify author/committer identities (e.g., fixing a wrong email used in commits).

It uses [`git-filter-repo`](https://github.com/newren/git-filter-repo) and PowerShell scripts for automation.

---

## ⚙️ Requirements

1. **Windows 10/11 with PowerShell**  
   (tested with PowerShell 5+, works with PowerShell Core too)

2. **Git installed**  
   👉 [Download Git](https://git-scm.com/downloads)

3. **Python 3.8+ installed**  
   👉 [Download Python](https://www.python.org/downloads/)

4. **Install `git-filter-repo`**  
   ```bash
   pip install git-filter-repo
   ```

---

## 📂 Project Structure

```
📦 Git-Bulk-Mailmap
 ┣ 📜 clone.ps1       # Script to clean-clone all your GitHub repositories
 ┣ 📜 fix-repos.ps1   # Script to rewrite commit history with git-filter-repo
 ┣ 📜 mailmap.txt     # Email/name correction rules
 ┣ 📜 README.md       # Documentation
 ┣ 📂 Repo 1
 ┣ 📂 Repo 2
 ┗ 📂 Repo ...
```

---

## 📝 Configuration

### 1. Edit `mailmap.txt`

This file defines how emails/names should be rewritten.

**Example:**
```
NewName <newmail@example.com> <oldmail@example.com>
```

👉 Here, all commits authored with `oldmail@example.com` will be rewritten as `NewName <newmail@example.com>`.

### 2. Edit `clone.ps1`

```powershell
# Your GitHub username
$githubUser = "YourGitHubUsername"
# Local folder to clone repositories into
$reposPath  = "C:\Users\YourName\Documents\Repos"
```

### 3. Edit `fix-repos.ps1`

```powershell
# Path to your mailmap file
$mailmapPath = "C:\Users\YourName\Documents\Repos\mailmap.txt"
# Local folder containing the cloned repositories
$reposPath  = "C:\Users\YourName\Documents\Repos"
# Your GitHub username
$githubUser = "YourGitHubUsername"
```

---

## 🚀 Usage

### Step 1 – Manual clone of repositories

First, manually clone all the repositories you want to fix into your target folder:

```bash
git clone https://github.com/YourUsername/repo1.git
git clone https://github.com/YourUsername/repo2.git
git clone https://github.com/YourUsername/repo3.git
# ... etc
```

### Step 2 – Clean re-clone

Once you have all repositories, run the clean clone script to ensure fresh copies:

```powershell
Set-ExecutionPolicy RemoteSigned -Scope Process
.\clone.ps1
```

💡 **Note:** Windows Defender may block PowerShell scripts — make sure to allow their execution.

### Step 3 – Rewrite repository history

Finally, run the fix script to rewrite the commit history:

```powershell
.\fix-repos.ps1
```

This will:
1. Apply the corrections defined in `mailmap.txt`
2. Rewrite the history of each repository
3. Force-push the new history back to GitHub

---

## ⚠️ Warning

**This operation rewrites Git history.**

It is strongly recommended to back up your repositories before proceeding.