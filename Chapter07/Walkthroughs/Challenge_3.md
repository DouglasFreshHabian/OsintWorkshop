# 🐉 Challenge 3: OSINT-Informed Password Cracking with CeWL and Hashcat

## 🎯 Challenge Objective

This is our third and most difficult password recovery challenge. We're going to use information gathered from a website to build a custom password list and attempt to recover the password protecting an encrypted PDF document.

Rather than relying on a massive dictionary like RockYou, we'll use CeWL to collect words from a target website and Hashcat to generate more realistic password candidates.

Our goal is to demonstrate how publicly available information can help us build a targeted password list.

---

## 🔎 Part 1: Crawl the Website with CeWL

CeWL is a custom wordlist generator that crawls websites and extracts words that could be useful when building a target-specific password list.

For this demonstration, we're going to crawl the Fresh Forensics website.

Run:

```bash
cewl -d 2 -m 5 -w fresh-words.txt https://freshforensics.tech
```

### Command breakdown

- `-d 2` sets the maximum crawling depth to 2.
- `-m 5` specifies a minimum word length of five characters.
- `-w fresh-words.txt` saves the extracted words to a file.
- `https://freshforensics.tech` is our target website.

Examine the results:

```bash
cat fresh-words.txt
```

Our initial output:

```text
Fresh
Forensics
readiness
Consultation
consultation
guide
organizing
scoped
digital
evidence
request
```

### 💡 What Did We Find?

The website contains two particularly interesting words:

- Fresh
- Forensics

These are directly associated with the target organization.

CeWL extracts individual words rather than automatically combining phrases into complete password candidates.

We now have a starting point for building a more targeted wordlist.

---

## 🧪 Part 2: Create a Rule That Appends 2026!

Our first attempt is to take every word extracted by CeWL and append a year and special character.

Create a Hashcat rule file:

```bash
echo '$2$0$2$6$!' > append-year.rule
```

Each `$` tells Hashcat to append the character immediately following it.

For example:

```text
Fresh       → Fresh2026!
Forensics   → Forensics2026!
readiness   → readiness2026!
```

Generate the candidates:

```bash
hashcat --stdout fresh-words.txt -r append-year.rule > year-words.txt
```

Examine the generated wordlist:

```bash
cat year-words.txt
```

### ❌ Why Didn't This Solve Our Challenge?

The rule works, but it only appends characters to the words that already exist.

Our target password contains two words combined together:

`FreshForensics2026!`

Since CeWL extracted Fresh and Forensics separately, appending the year to each individual word won't generate the complete password.

We need another step!

---

## 🔗 Part 3: Generate Word Combinations

Hashcat supports a combinator attack that joins words from two separate wordlists.

We'll use our CeWL output as both input files.

First, combine the words:

```bash
hashcat --stdout -a 1 fresh-words.txt fresh-words.txt > base-combinations.txt
```

This generates combinations such as:

```text
FreshFresh
FreshForensics
Freshreadiness
FreshConsultation
ForensicsFresh
ForensicsForensics
Forensicsreadiness
```

Now we have combinations of the words gathered from the website.

### 🔧 Apply Our Rule to the Combinations

Next, apply our existing rule to the combined words:

```bash
hashcat --stdout base-combinations.txt -r append-year.rule > combined-words.txt
```

This produces candidates such as:

```text
FreshFresh2026!
FreshForensics2026!
Freshreadiness2026!
FreshConsultation2026!
ForensicsFresh2026!
ForensicsForensics2026!
```

Our intended password is now included in the generated candidate list.

### 🔍 Verify the Password Candidate

Search the wordlist for the exact password:

```bash
grep -Fx 'FreshForensics2026!' combined-words.txt
```

Check how many candidates we generated:

```bash
wc -l combined-words.txt
```

We now have a custom wordlist built from information gathered from the target website.

---

## 🔐 Part 4: Recover the PDF Password with Hashcat

For this challenge, we have an encrypted PDF and its extracted password verification data.

The extracted hash is saved as:

`Challenge3.hash`

We also identified the correct Hashcat mode:

```text
10700 - PDF 1.7 Level 8 (Acrobat 10 - 11)
```

Now we can run our dictionary attack:

```bash
hashcat -m 10700 -a 0 Challenge3.hash combined-words.txt
```

### Command breakdown

- `-m 10700` selects the PDF encryption mode.
- `-a 0` selects a straight dictionary attack.
- `Challenge3.hash` contains the extracted PDF hash.
- `combined-words.txt` contains our generated password candidates.

Hashcat should eventually recover the password.

To display the recovered password again:

```bash
hashcat -m 10700 Challenge3.hash --show
```

### 🏆 Challenge Complete!

We've successfully recovered the password using information collected from the target website.

The important takeaway is that we didn't need to start with millions of passwords. We used a relatively small amount of target-specific information to generate candidates that reflected a realistic password pattern.

The encryption wasn't broken. We recovered the password because our candidate-generation process included the correct password.

---

## 📚 Part 5: What Did We Demonstrate?

This challenge demonstrates how information gathered from a publicly accessible website can be used to build a targeted password list.

We used three tools and techniques:

**🕷️ CeWL**

Crawled a website and extracted vocabulary associated with the target.

**🔗 Hashcat Combinator Attack**

Combined individual words into larger password candidates.

**⚙️ Hashcat Rules**

Appended a year and special character to the generated combinations.

### Key Takeaway

Passwords based on company names, familiar words, dates, and predictable character combinations can be vulnerable to targeted password guessing.

Understanding how attackers build these wordlists helps organizations recognize and reduce predictable password patterns.

---

# ⚠️ Instructor Preparation — Spoiler Alert!

The following section explains how the encrypted PDF was created. Keep this section hidden until after the password recovery demonstration.

## 🛠️ Create the Encrypted PDF

We started with the original PDF:

`Kali-Linux-Revealed-2021-edition.pdf`

We used qpdf to create an encrypted copy:

```bash
qpdf --encrypt 'FreshForensics2026!' 'ownerpassword' 256 -- Kali-Linux-Revealed-2021-edition.pdf Challenge3.pdf
```

### Command breakdown

- `--encrypt` enables PDF encryption.
- `'FreshForensics2026!'` is the user password required to open the PDF.
- `'ownerpassword'` is the owner password.
- `256` specifies 256-bit encryption.
- `--` marks the end of the qpdf options.
- `Kali-Linux-Revealed-2021-edition.pdf` is the original document.
- `Challenge3.pdf` is the encrypted output.

We can inspect the encryption settings with:

```bash
qpdf --show-encryption Challenge3.pdf
```

Without supplying the password, qpdf may report that an incorrect password was supplied while still displaying some encryption metadata.

To inspect the document using the known user password:

```bash
qpdf --password='FreshForensics2026!' --show-encryption Challenge3.pdf
```

We can also verify the document:

```bash
qpdf --password='FreshForensics2026!' --check Challenge3.pdf
```

## 🔬 Extract the PDF Hash

We used John the Ripper's PDF extraction utility to extract the password verification data:

```bash
pdf2john Challenge3.pdf > Hash.txt
```

The output includes the filename as a prefix. We need to remove that prefix before passing the hash to Hashcat:

```bash
sed 's/^[^:]*://' Hash.txt > Challenge3.hash
```

Verify the extracted hash:

```bash
cat Challenge3.hash
```

## 🔍 Identify the Correct Hashcat Mode

We initially investigated PDF mode 10600, but our PDF uses a different encryption revision.

Check the available example hash for mode 10700:

```bash
hashcat --example-hashes -m 10700
```

Our extracted hash begins with:

```text
$pdf$5*6*256*
```

This corresponds to PDF 1.7 Level 8 (Acrobat 10–11), which uses Hashcat mode 10700.
