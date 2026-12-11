# 🐉 Challenge 1: Cracking a Password-Protected RAR5 Archive

## 🎯 Objective

In this first challenge, we are going to demonstrate a basic dictionary attack against a password-protected RAR5 archive using Hashcat and the RockYou password list.

We will create an encrypted archive, extract its password hash, and use Hashcat to recover the password.

This challenge introduces the fundamentals of password cracking before moving into more advanced OSINT-based techniques in the next challenges.

---

## 🛠️ 1. Install the Required Tools

On Kali Linux, install the necessary packages:

```bash
apt update
apt install rar unrar john hashcat
```

We need:

- **RAR:** Create the password-protected archive.
- **John the Ripper:** Provides `rar2john` for extracting the archive hash.
- **Hashcat:** Perform the dictionary attack.
- **RockYou:** Supplies password candidates.

Make sure the RockYou wordlist is available:

```bash
ls -lh /usr/share/wordlists/rockyou.txt
```

If it is compressed, extract it:

```bash
gzip -dk /usr/share/wordlists/rockyou.txt.gz
```

---

## 📁 2. Create the Challenge Files

Create a directory and add a sample evidence file:

```bash
mkdir challenge1-files
echo "Welcome to Fresh Forensics!" > challenge1-files/evidence.txt
```

Check the contents:

```bash
ls -l challenge1-files/
cat challenge1-files/evidence.txt
```

---

## 🔐 3. Create the Password-Protected RAR5 Archive

Create the archive using:

```bash
rar a -ma5 -p Challenge1.rar challenge1-files/
```

When prompted, enter your challenge password twice.

The `-ma5` option explicitly selects the RAR5 archive format.

Our archive now contains an encrypted copy of the evidence directory.

---

## 🔎 4. Extract the Password Hash

Hashcat cannot directly crack the archive. First, we need to extract the password-verification information.

Use `rar2john`:

```bash
rar2john Challenge1.rar > Challenge1.hash
```

Inspect the extracted hash:

```bash
cat Challenge1.hash
```

The output contains the archive filename followed by the RAR5 hash.

Remove the filename prefix so Hashcat receives only the hash:

```bash
sed 's/^[^:]*://' Challenge1.hash > Challenge1-clean.hash
```

Verify the cleaned hash:

```bash
head -c 20 Challenge1-clean.hash
```

The output should begin with:

```text
$rar5$16$
```

---

## 📚 5. Prepare a Smaller RockYou Wordlist

The original RockYou dictionary contains millions of password candidates. Testing the entire list can take too long for a live demonstration.

Instead, create a smaller wordlist containing the first 10,000 entries:

```bash
head -n 10000 /usr/share/wordlists/rockyou.txt > Challenge1-wordlist.txt
```

Make sure our challenge password is included:

```bash
grep -Fxq 'Fresh' Challenge1-wordlist.txt || echo 'Fresh' >> Challenge1-wordlist.txt
```

Check the wordlist:

```bash
wc -l Challenge1-wordlist.txt
grep -n -Fx 'Fresh' Challenge1-wordlist.txt
```

This gives us a smaller dictionary while preserving the same basic dictionary-attack technique.

---

## ⚡ 6. Run Hashcat

Now we can launch the dictionary attack.

```bash
hashcat -m 13000 -a 0 Challenge1-clean.hash Challenge1-wordlist.txt
```

Here's what the options mean:

- `-m 13000` identifies the RAR5 hash format.
- `-a 0` selects dictionary attack mode.
- `Challenge1-clean.hash` contains our extracted password hash.
- `Challenge1-wordlist.txt` contains the password candidates.

Hashcat will begin testing the dictionary against the extracted hash.

Once the password is recovered, display the result:

```bash
hashcat -m 13000 Challenge1-clean.hash --show
```

---

## 📂 7. Extract the Archive

Now that we have recovered the password, extract the archive:

```bash
unrar x Challenge1.rar
```

Enter the recovered password when prompted.

Verify that the evidence file was extracted:

```bash
cat challenge1-files/evidence.txt
```

---

## 🧠 8. What We Learned

In this challenge, we demonstrated the fundamentals of password cracking:

- Creating a password-protected RAR5 archive.
- Extracting password hashes with `rar2john`.
- Identifying the correct Hashcat mode.
- Preparing a dictionary from RockYou.
- Performing a dictionary attack.
- Recovering a password and accessing encrypted files.

The important takeaway is that password strength matters. A password appearing in a commonly used password dictionary can be recovered through a relatively straightforward dictionary attack.

Our next challenge will introduce CUPP and OSINT-informed password profiling, allowing us to build a more targeted password dictionary.

---

# 🔒 INSTRUCTOR PREPARATION — SPOILERS

**Challenge password: `Fresh`**

Create the archive with:

```bash
rar a -ma5 -p Challenge1.rar challenge1-files/
```

Enter `Fresh` when prompted, then confirm it.

Verify that the password is in the original RockYou dictionary:

```bash
grep -Fx 'Fresh' /usr/share/wordlists/rockyou.txt
```

The smaller challenge wordlist is generated with:

```bash
head -n 10000 /usr/share/wordlists/rockyou.txt > Challenge1-wordlist.txt
```

Ensure the password is included:

```bash
grep -Fxq 'Fresh' Challenge1-wordlist.txt || echo 'Fresh' >> Challenge1-wordlist.txt
```

**Final cracking command:**

```bash
hashcat -m 13000 -a 0 Challenge1-clean.hash Challenge1-wordlist.txt
```

**Expected recovered password:**

```text
Fresh
```
