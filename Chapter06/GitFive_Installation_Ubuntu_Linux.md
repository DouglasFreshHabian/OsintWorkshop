# 🐙 Installing GitFive on Ubuntu Linux

This walkthrough covers installing GitFive on Ubuntu Linux using Python 3.13 and an isolated virtual environment.

GitFive is a GitHub OSINT tool that can help investigate usernames, email addresses, account history, repository activity, and other publicly available information.

## ⚙️ 1. Check Your Python Version

First, check the version of Python installed on Ubuntu:

```bash
python3 --version
```

On Ubuntu 26.04, the default Python version is 3.14.

GitFive's Levenshtein dependency can encounter a build problem under Python 3.14. To avoid that issue, we'll use Python 3.13 in a separate virtual environment.

**Important:** We are not replacing Ubuntu's system Python.

## 📦 2. Install uv

We'll use `uv` to manage Python environments and obtain Python 3.13.

Install uv:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Verify the installation:

```bash
which uv
uv --version
```

If your shell cannot find `uv` immediately, reload your shell configuration or open a new terminal.

## 🐍 3. Create a Python 3.13 Environment

Create a dedicated virtual environment for GitFive:

```bash
uv venv --python 3.13 gitfiveEnvironment
```

This allows uv to obtain a compatible Python 3.13 interpreter if one isn't already available.

Activate the environment.

For **Fish shell**:

```fish
source gitfiveEnvironment/bin/activate.fish
```

For **Bash**:

```bash
source gitfiveEnvironment/bin/activate
```

Verify Python:

```bash
python --version
```

Upgrade the Python packaging tools:

```bash
python -m pip install --upgrade pip setuptools wheel
```

## 🧬 4. Install the Levenshtein Dependency

This is the important workaround discovered during installation.

GitFive requires:

```text
levenshtein >= 0.26.0, < 0.27.0
```

Install version 0.26.1 using its prebuilt binary wheel:

```bash
pip install --only-binary=:all: "levenshtein==0.26.1"
```

Verify the installation:

```bash
python -c "import Levenshtein; print(Levenshtein.__version__)"
```

Expected output:

```text
0.26.1
```

Using the prebuilt wheel avoids the source-build metadata error encountered with Python 3.14.

## 📥 5. Clone the GitFive Repository

Clone the official repository:

```bash
git clone https://github.com/mxrch/GitFive.git
```

Enter the project directory:

```bash
cd GitFive
```

Make sure you're in the directory containing `pyproject.toml`:

```bash
ls
```

You should see files such as:

```text
gitfive/
main.py
pyproject.toml
requirements.txt
poetry.lock
```

## 🔧 6. Install GitFive

Install GitFive from the cloned repository:

```bash
pip install .
```

This installs GitFive and its required Python dependencies into the active virtual environment.

The successful installation should report something similar to:

```text
Successfully built gitfive
Successfully installed gitfive-1.1.10
```

## ✅ 7. Verify the Installation

Check where the executable was installed:

```bash
which gitfive
```

Expected output will resemble:

```text
/home/username/gitfiveEnvironment/bin/gitfive
```

Check the installed version and available commands:

```bash
gitfive --help
```

The successful installation displayed:

```text
GitFive 1.1.10 (Five Eyes Edition)

usage: gitfive [-h] {login,user,email,emails,light} ...

positional arguments:
  {login,user,email,emails,light}
    login               Let GitFive authenticate to GitHub.
    user                Track down a GitHub user by its username.
    email               Track down a GitHub user by its email address.
    emails              Find GitHub usernames of a given list of email addresses.
    light               Quickly find emails addresses from a GitHub username.
```

## 🔐 8. Authenticate with GitHub

Before using GitFive, authenticate with GitHub:

```bash
gitfive login
```

Follow the prompts to complete authentication.

The developer recommends using a secondary GitHub account for this process.

## 🔎 9. Explore the Available Commands

View the help information for the individual commands:

```bash
gitfive user --help
gitfive email --help
gitfive emails --help
gitfive light --help
```

These commands provide different ways to investigate GitHub accounts and associated information.

## 🔄 10. Using GitFive Later

Whenever you open a new terminal, activate the virtual environment before running GitFive.

For Fish:

```fish
source ~/gitfiveEnvironment/bin/activate.fish
```

For Bash:

```bash
source ~/gitfiveEnvironment/bin/activate
```

Then launch GitFive:

```bash
gitfive --help
```

When finished, leave the virtual environment:

```bash
deactivate
```

## 🛠️ Troubleshooting

**Problem: Python 3.13 is not found**

If you are using uv, create the environment with:

```bash
uv venv --python 3.13 gitfiveEnvironment
```

**Problem: Levenshtein fails during installation**

Make sure the Python 3.13 environment is activated, then run:

```bash
pip install --only-binary=:all: "levenshtein==0.26.1"
```

**Problem: pip install . says the directory is not installable**

Make sure you are inside the cloned GitFive repository:

```bash
cd ~/GitFive
```

Then run:

```bash
pip install .
```

**Problem: gitfive command not found**

Make sure the virtual environment is activated:

```bash
source ~/gitfiveEnvironment/bin/activate
```

For Fish:

```fish
source ~/gitfiveEnvironment/bin/activate.fish
```

Then verify:

```bash
which gitfive
```

## 🎯 Installation Complete!

GitFive is now installed on Ubuntu Linux inside an isolated Python 3.13 environment.

You can use it to investigate GitHub usernames, discover accounts associated with email addresses, examine repository activity, and explore publicly available information for OSINT investigations.

**Official Repository:** https://github.com/mxrch/GitFive
