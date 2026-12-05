# 🐙 GitHub OSINT – cURL & jq Cheatsheet

A practical reference for investigating GitHub profiles, repositories, social connections, activity, and commit history using the GitHub REST API.

**Base API:** https://api.github.com

**Example GitHub account:** DouglasFreshHabian

---

## 👤 1. User Profile Enumeration

Retrieve publicly available information about a GitHub user.

**Full profile:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq
```

**Extract specific fields:**
```bash
# Username
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq -r '.login'

# Account creation date
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq -r '.created_at'

# Display name
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq -r '.name'

# Email address
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq -r '.email'

# Location
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq -r '.location'

# Company
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq -r '.company'

# Public repositories
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq '.public_repos'

# Followers
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq '.followers'

# Following
curl -s "https://api.github.com/users/DouglasFreshHabian" | jq '.following'
```

---

## 📂 2. Repository Enumeration

Retrieve repositories associated with a GitHub account.

**List repositories:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/repos" | jq
```

**Extract repository names:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/repos" | jq -r '.[].name'
```

**Extract repository URLs:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/repos" | jq -r '.[].html_url'
```

**Extract repository names and descriptions:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/repos" |
jq -r '.[] | "\(.name)\t\(.description)"' |
column -t
```

**Extract repository names, languages, and URLs:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/repos" |
jq -r '.[] | "\(.name)\t\(.language)\t\(.html_url)"' |
column -t
```

---

## 🤝 3. Social Connections Mapping

Investigate followers and accounts followed by the target.

### 👥 Followers

**Retrieve follower information:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/followers" | jq
```

**Extract follower usernames:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/followers" | jq -r '.[].login'
```

**Extract follower profile URLs:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/followers" | jq -r '.[].html_url'
```

**Extract usernames, IDs, and profile URLs:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/followers" |
jq -r '.[] | "\(.login)\t\(.id)\t\(.html_url)"' |
column -t
```

### 🔗 Following

**Retrieve accounts followed:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/following" | jq
```

**Extract usernames:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/following" | jq -r '.[].login'
```

**Extract profile URLs:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/following" | jq -r '.[].html_url'
```

---

## 📅 4. Activity Timeline

Investigate publicly available GitHub activity.

**Retrieve recent events:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/events" | jq
```

**Extract event types and timestamps:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/events" |
jq -r '.[] | "\(.type)\t\(.created_at)"' |
column -t
```

**Extract repository names associated with events:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/events" |
jq -r '.[] | .repo.name // empty' |
sort -u
```

---

## 📝 5. Gists Investigation

Investigate publicly available GitHub Gists.

**Retrieve Gists:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/gists" | jq
```

**Extract Gist URLs:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/gists" | jq -r '.[].html_url'
```

**Extract Gist descriptions:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/gists" | jq -r '.[].description'
```

---

## 🔍 6. Repository Commit Investigation

Commit history can contain valuable metadata, including author names and email addresses.

**Retrieve repository commits:**
```bash
curl -s "https://api.github.com/repos/DouglasFreshHabian/OsintDroid/commits" | jq
```

**Extract commit authors and emails:**
```bash
curl -s "https://api.github.com/repos/DouglasFreshHabian/OsintDroid/commits" |
jq -r '.[] | "\(.commit.author.name)\t\(.commit.author.email)"' |
column -t
```

**Extract commit dates:**
```bash
curl -s "https://api.github.com/repos/DouglasFreshHabian/OsintDroid/commits" |
jq -r '.[] | "\(.commit.author.date)\t\(.commit.author.name)"' |
column -t
```

**Extract commit messages:**
```bash
curl -s "https://api.github.com/repos/DouglasFreshHabian/OsintDroid/commits" |
jq -r '.[].commit.message'
```

**Extract commit SHAs:**
```bash
curl -s "https://api.github.com/repos/DouglasFreshHabian/OsintDroid/commits" |
jq -r '.[].sha'
```

---

## 📑 7. Pagination

GitHub API endpoints return limited results by default.

Request up to 100 results per page:

```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/followers?per_page=100" | jq
```

Retrieve additional pages:

```bash
curl -s "https://api.github.com/users/DouglasFreshHabian/followers?per_page=100&page=2" | jq
```

The same pagination parameters can be used with repositories, following, Gists, and commits.

---

## 🛠️ 8. Useful cURL Options

| Option | Description |
|---|---|
| `-s` | Silent mode |
| `-i` | Include HTTP response headers |
| `-I` | Retrieve response headers only |
| `-L` | Follow redirects |
| `-H` | Specify HTTP headers |
| `-o` | Save response to a file |
| `-w` | Display response information |
| `-X` | Specify HTTP request method |

**Check HTTP status code:**
```bash
curl -s -o /dev/null -w "%{http_code}\n" \
"https://api.github.com/users/DouglasFreshHabian"
```

**Inspect API response headers:**
```bash
curl -s -I "https://api.github.com/users/DouglasFreshHabian"
```

**Save API response to JSON:**
```bash
curl -s "https://api.github.com/users/DouglasFreshHabian" -o user.json
```

**Check API rate limits:**
```bash
curl -s "https://api.github.com/rate_limit" | jq
```

---

## 🔐 9. GitHub API Authentication

Some endpoints and higher API rate limits require authentication.

Create a Personal Access Token through GitHub Settings.

**Set an environment variable:**
```bash
export GITHUB_TOKEN="YOUR_TOKEN_HERE"
```

**Make authenticated requests:**
```bash
curl -s \
-H "Authorization: Bearer $GITHUB_TOKEN" \
-H "Accept: application/vnd.github+json" \
"https://api.github.com/users/DouglasFreshHabian" | jq
```

**Check authenticated API rate limits:**
```bash
curl -s \
-H "Authorization: Bearer $GITHUB_TOKEN" \
"https://api.github.com/rate_limit" | jq
```

⚠️ **Security note:** Never publish your token, commit it to a repository, or expose it in screenshots or livestream terminal recordings.

---

## 🧭 10. Quick Reference: GitHub OSINT Endpoints

| Endpoint | Information |
|---|---|
| `/users/DouglasFreshHabian` | User profile |
| `/users/DouglasFreshHabian/repos` | Public repositories |
| `/users/DouglasFreshHabian/followers` | Followers |
| `/users/DouglasFreshHabian/following` | Following |
| `/users/DouglasFreshHabian/events` | Public activity |
| `/users/DouglasFreshHabian/gists` | Public Gists |
| `/repos/DouglasFreshHabian/[repo]` | Repository information |
| `/repos/DouglasFreshHabian/[repo]/commits` | Commit history |
| `/rate_limit` | API rate limits |

---

## ⚠️ Important OSINT Considerations

- GitHub API responses are limited by pagination.
- Public profile fields such as email and location may be empty.
- Commit author metadata can contain email addresses that differ from the account's public profile email.
- GitHub may use privacy-protected `noreply` email addresses.
- Public SSH keys are not private authentication credentials.
- API results represent publicly accessible information, not verified personal identities.
- Respect API rate limits and investigate only information you are authorized to access.

**🐧 Fresh Forensics | Linux • Cybersecurity • OSINT • Digital Forensics**
