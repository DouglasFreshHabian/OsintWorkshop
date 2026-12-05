# 🐙 GitFive Installation Walkthrough – Kali Linux

## 📋 Requirements

- Kali Linux
- Python 3.13
- Git
- uv (Python package and environment manager)
- Internet connection
- GitHub Personal Access Token

---

## 1. 📦 Install uv

We'll use Astral's `uv` to manage Python environments.

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Verify the installation:

```bash
which uv
```

Expected output:

```text
/home/kali/.local/bin/uv
```

## 2. 🐍 Create a Python 3.13 Environment

Create a virtual environment using Python 3.13:

```bash
uv venv --python 3.13
```

Activate it:

```bash
source .venv/bin/activate
```

Verify the Python interpreter:

```bash
which python3.13
```

Expected:

```text
/home/kali/.venv/bin/python3.13
```

## 3. 📥 Clone GitFive

Clone the GitFive repository:

```bash
git clone https://github.com/mxrch/gitfive
```

Enter the directory:

```bash
cd gitfive
```

## 4. 🔧 Install Python Dependencies

Initially, pip was unavailable inside the virtual environment.

Install the required Kali packages:

```bash
sudo apt install python3-pip python3-venv -y
```

Install the Python 3.13 virtual environment support:

```bash
sudo apt install python3.13-venv
```

Install pip into the active Python 3.13 environment:

```bash
python3.13 -m ensurepip --upgrade
```

This provides pip for creating and managing the GitFive environment.

## 5. 🛠️ Create the GitFive Virtual Environment

Create a dedicated environment inside the GitFive directory:

```bash
python3.13 -m venv gitfiveEnvironment
```

Activate it:

```bash
source gitfiveEnvironment/bin/activate
```

Your terminal prompt should now show:

```text
(gitfiveEnvironment)
```

Upgrade pip:

```bash
python -m pip install --upgrade pip
```

## 6. 📚 Install GitFive

From inside the GitFive repository, execute:

```bash
pip install .
```

This installs GitFive and its required dependencies.

One important dependency is Levenshtein:

```text
levenshtein==0.26.1
```

Using Python 3.13 allows pip to download the compatible precompiled wheel instead of attempting the problematic source build encountered with Python 3.14.

Wait for the installation to finish.

## 7. ✅ Verify the Installation

Find the GitFive executable:

```bash
which gitfive
```

Expected:

```text
/home/kali/gitfive/gitfiveEnvironment/bin/gitfive
```

Check the installed package:

```bash
pip show gitfive
```

Check Levenshtein:

```bash
python -c "import Levenshtein; print(Levenshtein.__version__)"
```

Expected:

```text
0.26.1
```

## 8. 🔑 Configure GitHub Authentication

GitFive requires GitHub authentication for its investigations.

Create a GitHub Personal Access Token:

https://github.com/settings/personal-access-tokens

Follow the project's authentication instructions and configure your token.

Never expose your token in screenshots, terminal recordings, or public repositories.

## 9. 🚀 Launch GitFive

Make sure your virtual environment is activated:

```bash
cd ~/gitfive
source gitfiveEnvironment/bin/activate
```

Launch GitFive:

```bash
gitfive
```

You can now begin exploring its available commands and performing GitHub OSINT investigations.

---

## 🧠 Troubleshooting Notes

### Python 3.14 Levenshtein Installation Error

If you encounter:

```text
ConfigurationError: Extra keys present in "project":
'Changelog', 'Documentation', 'Homepage', 'Issues', 'Repository'
```

The problem is related to the Levenshtein source package's build metadata.

Use Python 3.13 instead.

### pip Not Found

If you encounter:

```text
No module named pip
```

Install Python 3.13 virtual environment support:

```bash
sudo apt install python3.13-venv
```

Then run:

```bash
python3.13 -m ensurepip --upgrade
```

Create a fresh virtual environment afterward.

---

🐧 **Fresh Forensics | Linux • Cybersecurity • OSINT • Digital Forensics**
