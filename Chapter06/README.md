# 🐙 Chapter: GitHub OSINT

GitHub is more than a code-hosting platform. Public profiles,
repositories, commit history, and developer activity can provide useful
leads during an OSINT investigation.

This chapter explores practical techniques for collecting and analyzing
publicly available GitHub information using command-line tools, scripts,
and web-based resources.

## 🔎 Topics Covered

-   👤 Enumerating GitHub profiles, repositories, followers, and
    following
-   🧾 Reviewing commit history and publicly exposed author metadata
-   🐚 Using the GitHub REST API with `curl` and filtering JSON with
    `jq`
-   🔗 Pivoting between usernames, repositories, and related public
    information
-   🔐 Understanding API authentication, pagination, and rate limits
-   🕵️ Identifying accidentally exposed secrets in repositories

## 🧰 Tools and Resources

-   **[GitHub](https://github.com/)** --- Public developer profiles,
    repositories, and project activity.
-   **[GitHub REST API](https://docs.github.com/en/rest)** --- Query
    GitHub data programmatically.
-   **[GitFive](https://github.com/)** --- GitHub-focused OSINT for
    exploring usernames, identities, email associations, and repository
    information. Check the project documentation for current
    installation and API-token requirements.
-   **[Gitleaks](https://github.com/gitleaks/gitleaks)** --- Scan
    repositories and Git history for potentially exposed secrets, such
    as API keys and credentials.
-   **[jq](https://jqlang.org/)** --- Parse and filter JSON returned by
    API requests.
-   **[cURL](https://curl.se/)** --- Make requests to GitHub's API
    directly from the terminal.

## 🧪 Practical Exercises

1.  👤 Enumerate a public GitHub profile and its repositories.
2.  🤝 Retrieve follower and following lists, then examine public
    profile information.
3.  🧾 Inspect repository commits for author names, email metadata,
    dates, and messages.
4.  🔍 Use GitFive to conduct a deeper GitHub identity investigation.
5.  🔐 Run Gitleaks against a repository you own or are authorized to
    assess.

## ⚠️ Important Notes

Public information can provide investigative leads, but a matching
username or email does not prove that two accounts belong to the same
person. Commit metadata may contain privacy-protected `noreply`
addresses. Gitleaks findings should be validated carefully, and any
exposed credentials should be handled responsibly. Protect API tokens,
respect GitHub rate limits, and only investigate accounts and
repositories within your authorization.

------------------------------------------------------------------------

🐧 **Fresh Forensics \| OSINT • Linux • Cybersecurity • Digital
Forensics**
