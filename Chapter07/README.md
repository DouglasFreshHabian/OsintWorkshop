# 🔐 OSINT Chapter: Password Profiling and Hashcat

This chapter explores how information gathered during an OSINT
investigation can be used to build targeted password wordlists and
evaluate password security. Through four hands-on challenges, we move
from a general dictionary attack to increasingly targeted
wordlist-generation techniques, then use Hashcat to test the resulting
candidates against different password-protected files.

The exercises are designed for a controlled lab using files and accounts
created specifically for this workshop.

## 🎯 Learning Objectives

-   Understand the difference between general and targeted dictionary
    attacks.
-   Generate password candidates using publicly available or
    deliberately supplied target information.
-   Extract password hashes from common protected file formats.
-   Select the appropriate Hashcat hash mode.
-   Use rules, combinator attacks, and custom wordlists to test password
    candidates.
-   Understand how predictable password patterns can weaken otherwise
    complex passwords.

## 🧰 Tools Used

-   **Hashcat** --- password recovery and candidate testing.
-   **John the Ripper** --- hash extraction utilities, including
    `rar2john`, `pdf2john`, and `keepass2john`.
-   **RockYou** --- a commonly used example password dictionary.
-   **CUPP** --- creates targeted wordlists from supplied profile
    information.
-   **CeWL** --- gathers words from a website to create a custom
    vocabulary list.
-   **Mentalist** --- generates wordlists through configurable
    transformations and combinations.
-   **7-Zip / RAR** --- creates password-protected archive files.
-   **qpdf** --- creates and inspects encrypted PDF files.
-   **KeePassXC** --- creates and manages a password-protected KeePass
    database.

## 🧪 The Four Challenges

### 1. 📖 General Dictionary Attack: RAR5

Start with a conventional dictionary attack against a password-protected
RAR5 archive.

**What we do:** - Prepare a RAR5 archive containing lab evidence. - Use
`rar2john` to extract the archive hash. - Prepare a smaller test
dictionary from RockYou. - Use Hashcat in dictionary mode to test the
candidates. - Display the recovered password and extract the archive.

**Key concepts:** dictionary attacks, RAR5 hash extraction, Hashcat mode
`13000`, and candidate-list preparation.

### 2. 🕵️ Targeted Wordlist: CUPP and 7-Zip

Move from a general password dictionary to a wordlist built around
supplied profile information.

**What we do:** - Use CUPP in interactive mode to create a
target-specific wordlist. - Create a 7-Zip archive with encrypted
headers. - Use `7z2hashcat` to extract a Hashcat-compatible hash. - Test
the CUPP wordlist with Hashcat. - Open the archive after recovering its
password.

**Key concepts:** OSINT-informed password profiling, 7-Zip header
encryption, custom wordlists, and Hashcat mode `11600`.

### 3. 🌐 Website Vocabulary: CeWL, Combinator and Rules

Use words collected from a website as the foundation for a more
structured candidate list.

**What we do:** - Run CeWL against a lab website to collect
vocabulary. - Combine words from the resulting list using Hashcat's
combinator attack. - Apply a custom rule to append a predictable year
and special-character pattern. - Save the transformed candidates to a
new wordlist. - Extract the encrypted PDF hash and test the candidates
with Hashcat.

**Key concepts:** website-based vocabulary collection, combinator
attacks, Hashcat rules, PDF hash extraction, and Hashcat mode `10700`.

### 4. 🔥 Bonus Challenge: Mentalist and KeePassXC

The final challenge uses Mentalist to build a targeted wordlist for a
KeePassXC database.

**What we do:** - Build the latest John the Ripper from source so its
`keepass2john` utility can process the KDBX 4 database. - Install
Mentalist in a Python virtual environment. - Create a wordlist using a
base word and transformation nodes. - Apply capitalization, year
appending, and selected special-character transformations. - Extract the
KeePassXC database hash with `keepass2john`. - Use Hashcat to test the
generated wordlist against the database hash. - Verify the recovered
password by opening the database in KeePassXC.

**Key concepts:** KDBX 4, Argon2id, targeted wordlist generation,
password transformations, and Hashcat mode `34300`.

## 🧭 Challenge Progression

  Challenge   Technique                                Protected file              Main wordlist source
  ----------- ---------------------------------------- --------------------------- ----------------------
  1           General dictionary attack                RAR5 archive                RockYou
  2           Targeted profiling                       7-Zip archive               CUPP
  3           Website vocabulary + combinator + rule   Encrypted PDF               CeWL
  4           Targeted transformations                 KeePassXC KDBX 4 database   Mentalist

## 📁 Lab Files

The repository may contain the challenge archives, encrypted PDF,
KeePassXC database, extracted hash files, and generated wordlists used
in the demonstrations.

Keep the challenge assets clearly separated from generated output. For
example:

``` text
.
├── README.md
├── challenge1/
│   ├── Challenge1.rar
│   └── evidence/
├── challenge2/
│   └── Challenge2.7z
├── challenge3/
│   └── Challenge3.pdf
├── bonus/
│   └── Passwords.kdbx
└── wordlists/
    ├── Challenge1-wordlist.txt
    ├── douglas.txt
    ├── fresh-words.txt
    ├── combined-words.txt
    └── bonus-wordlist.txt
```

This is an example organization. Adjust the filenames and directories to
match the actual files included with the chapter.

## ⚠️ Important Notes

-   These exercises are intended for password-recovery demonstrations
    using lab files that you created or are explicitly authorized to
    test.
-   Do not upload real password databases, personal archives, private
    documents, recovered credentials, or sensitive wordlists to a public
    repository.
-   Review every file before committing it to GitHub. A KeePassXC
    database can contain sensitive information even when it is included
    as a demonstration artifact.
-   Hash extraction tools and Hashcat modes can vary with file format
    and version. Confirm that the extracted hash is accepted by your
    installed Hashcat version.
-   A wordlist only tests the candidates it contains. If a password is
    not represented by a generated candidate, a dictionary attack will
    not find it.
-   Use a dedicated lab password for each challenge and avoid reusing
    personal passwords.

## 🐧 Fresh Forensics

**Linux • OSINT • Cybersecurity • Digital Forensics**

These challenges demonstrate how OSINT-derived information can become
useful input for password auditing. The goal is to understand the
techniques, recognize predictable password construction patterns, and
improve password security through better choices and unique credentials.
