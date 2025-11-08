# GitHub Repository Strategy for Flutter App

## 📋 Table of Contents
1. [Repository Setup](#repository-setup)
2. [Initial Push Strategy](#initial-push-strategy)
3. [Daily Workflow - Pull Strategy](#daily-workflow---pull-strategy)
4. [Daily Workflow - Push Strategy](#daily-workflow---push-strategy)
5. [Branch Management](#branch-management)
6. [Commit Message Guidelines](#commit-message-guidelines)
7. [Best Practices](#best-practices)

---

## 🚀 Repository Setup

### Step 1: Create GitHub Repository
1. Go to [GitHub.com](https://github.com) and sign in
2. Click the **"+"** icon in the top right corner
3. Select **"New repository"**
4. Fill in the details:
   - **Repository name**: `supplementary-task-flutter-app`
   - **Description**: "Flutter app displaying messages from JSON file with dynamic list view"
   - **Visibility**: Choose Public or Private
   - **DO NOT** initialize with README, .gitignore, or license (we already have these)
5. Click **"Create repository"**

### Step 2: Connect Local Repository to GitHub
```bash
# Add the remote repository (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/supplementary-task-flutter-app.git

# Or if using SSH:
git remote add origin git@github.com:YOUR_USERNAME/supplementary-task-flutter-app.git

# Verify the remote was added
git remote -v
```

### Step 3: Initial Push
```bash
# Stage all files
git add .

# Create initial commit
git commit -m "Initial commit: Flutter app with JSON message list"

# Push to main branch
git branch -M main
git push -u origin main
```

---

## 📥 Daily Workflow - Pull Strategy

### Before Starting Work (ALWAYS DO THIS FIRST)
```bash
# 1. Check current status
git status

# 2. Fetch latest changes from remote
git fetch origin

# 3. Pull latest changes (if working on main branch)
git pull origin main

# OR if working on a feature branch:
git pull origin main  # Update main first
git checkout your-feature-branch
git merge main  # Merge latest changes into your branch
```

### Pull Strategy Options

#### Option 1: Simple Pull (Recommended for beginners)
```bash
git pull origin main
```
- **Use when**: You haven't made any local changes
- **What it does**: Fetches and merges in one command

#### Option 2: Pull with Rebase (Cleaner history)
```bash
git pull --rebase origin main
```
- **Use when**: You want a linear commit history
- **What it does**: Applies your local commits on top of remote changes

#### Option 3: Fetch + Merge (More control)
```bash
git fetch origin
git merge origin/main
```
- **Use when**: You want to review changes before merging
- **What it does**: Separates fetching from merging

### Handling Merge Conflicts
If conflicts occur during pull:
```bash
# 1. Git will show which files have conflicts
git status

# 2. Open conflicted files and resolve manually
# Look for markers: <<<<<<< HEAD, =======, >>>>>>>

# 3. After resolving, stage the files
git add <resolved-file>

# 4. Complete the merge
git commit -m "Merge: Resolved conflicts with remote"
```

---

## 📤 Daily Workflow - Push Strategy

### Before Pushing (ALWAYS DO THIS FIRST)
```bash
# 1. Pull latest changes to avoid conflicts
git pull origin main

# 2. Check what you're about to push
git status
git log origin/main..HEAD  # See commits not yet pushed

# 3. Run tests (if applicable)
flutter test

# 4. Check for linting errors
flutter analyze
```

### Push Workflow

#### Step 1: Stage Your Changes
```bash
# Check what files were modified
git status

# Stage specific files
git add lib/main.dart
git add assets/messages.json

# OR stage all changes
git add .
```

#### Step 2: Commit Your Changes
```bash
# Create a descriptive commit message
git commit -m "Add feature: Implement message filtering"
```

#### Step 3: Push to Remote
```bash
# Push to main branch
git push origin main

# OR push to feature branch
git push origin your-feature-branch

# First time pushing a new branch?
git push -u origin your-feature-branch
```

### Push Strategy Options

#### Option 1: Direct Push to Main (Simple projects)
```bash
git push origin main
```
- **Use when**: Working solo or on small projects
- **Risk**: Can overwrite remote changes if not careful

#### Option 2: Push to Feature Branch (Recommended)
```bash
# Create and switch to feature branch
git checkout -b feature/new-feature

# Make changes, commit
git add .
git commit -m "Add new feature"

# Push feature branch
git push -u origin feature/new-feature

# Create Pull Request on GitHub, then merge
```
- **Use when**: Working with others or on larger projects
- **Benefit**: Code review before merging to main

---

## 🌿 Branch Management

### Branch Naming Conventions
- `main` or `master`: Production-ready code
- `develop`: Development branch
- `feature/feature-name`: New features
- `bugfix/bug-name`: Bug fixes
- `hotfix/issue-name`: Urgent production fixes

### Common Branch Commands
```bash
# Create and switch to new branch
git checkout -b feature/new-feature

# Switch branches
git checkout main

# List all branches
git branch -a

# Delete local branch
git branch -d feature/old-feature

# Delete remote branch
git push origin --delete feature/old-feature
```

---

## 💬 Commit Message Guidelines

### Format
```
<type>: <subject>

<body (optional)>

<footer (optional)>
```

### Types
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting)
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance tasks

### Examples
```bash
git commit -m "feat: Add search functionality to message list"
git commit -m "fix: Resolve JSON parsing error for empty messages"
git commit -m "docs: Update README with setup instructions"
git commit -m "refactor: Improve message loading performance"
```

---

## ✅ Best Practices

### 1. Commit Frequently
- Commit small, logical changes
- Don't wait until the end of the day
- Each commit should represent a complete, working change

### 2. Always Pull Before Push
```bash
git pull origin main
git push origin main
```

### 3. Write Clear Commit Messages
- Use present tense: "Add feature" not "Added feature"
- Be specific: "Fix message timestamp display" not "Fix bug"
- Keep subject line under 50 characters

### 4. Review Before Committing
```bash
# See what will be committed
git diff --staged

# See all changes
git diff
```

### 5. Keep Repository Clean
- Don't commit build files (`/build/` is in .gitignore)
- Don't commit IDE files (`.idea/` is in .gitignore)
- Don't commit sensitive data (API keys, passwords)

### 6. Use .gitignore
- Already configured for Flutter projects
- Includes: build/, .dart_tool/, .idea/, etc.

### 7. Regular Backups
```bash
# Push regularly to backup your work
git push origin main
```

---

## 🔄 Complete Workflow Example

### Starting a New Feature
```bash
# 1. Update local main branch
git checkout main
git pull origin main

# 2. Create feature branch
git checkout -b feature/message-filtering

# 3. Make changes, test
# ... edit files ...

# 4. Stage and commit
git add .
git commit -m "feat: Add message filtering by sender name"

# 5. Push feature branch
git push -u origin feature/message-filtering

# 6. Create Pull Request on GitHub
# 7. After review, merge PR on GitHub
# 8. Update local main
git checkout main
git pull origin main
```

### Daily Work Session
```bash
# Morning: Start fresh
git checkout main
git pull origin main

# Work on feature
git checkout feature/your-feature
# ... make changes ...

# Commit frequently
git add .
git commit -m "feat: Implement search input field"

# Push to backup
git push origin feature/your-feature

# End of day: Ensure everything is pushed
git push origin feature/your-feature
```

---

## 🆘 Troubleshooting

### "Your branch is behind 'origin/main'"
```bash
git pull origin main
```

### "Failed to push some refs"
```bash
# Someone else pushed changes
git pull origin main
# Resolve conflicts if any
git push origin main
```

### "Merge conflict"
```bash
# See conflicted files
git status

# Resolve conflicts in files
# Then:
git add <resolved-files>
git commit -m "Merge: Resolved conflicts"
```

### Undo Last Commit (Not Pushed)
```bash
git reset --soft HEAD~1  # Keep changes staged
git reset HEAD~1         # Keep changes unstaged
git reset --hard HEAD~1   # Discard changes (CAREFUL!)
```

### Undo Last Commit (Already Pushed)
```bash
# Create a new commit that reverses changes
git revert HEAD
git push origin main
```

---

## 📊 Repository Status Check

### Quick Health Check
```bash
# Check status
git status

# See recent commits
git log --oneline -10

# See what's different from remote
git fetch origin
git log HEAD..origin/main

# See uncommitted changes
git diff
```

---

## 🎯 Summary Checklist

### Before Starting Work
- [ ] `git pull origin main`
- [ ] `git status` (check current state)

### During Work
- [ ] Make small, logical commits
- [ ] Write clear commit messages
- [ ] Test before committing

### Before Pushing
- [ ] `git pull origin main` (update local)
- [ ] `flutter analyze` (check for errors)
- [ ] `git status` (review changes)
- [ ] `git log origin/main..HEAD` (review commits)

### After Pushing
- [ ] Verify on GitHub that push was successful
- [ ] Check if CI/CD passed (if configured)

---

## 📝 Notes

- **Never force push to main**: `git push --force` can overwrite others' work
- **Always pull before push**: Prevents conflicts and lost work
- **Use branches for features**: Keeps main branch stable
- **Commit often**: Small commits are easier to review and revert
- **Write good messages**: Future you will thank present you

---

**Last Updated**: $(date)
**Repository**: supplementary-task-flutter-app
**Main Branch**: main

