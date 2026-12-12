# 🔐 Challenge 2: OSINT-Informed Password Cracking with CUPP

## 🎯 Challenge Objective

In this challenge, we're moving beyond a traditional dictionary attack. Instead of throwing a massive password list at an archive, we're going to use information about a fictional target to generate a more focused wordlist.

We'll use **CUPP (Common User Passwords Profiler)** to build a custom password list, extract the password hash from a protected 7-Zip archive, and use Hashcat to recover the password.

The archive contains several pictures, but its contents and filenames are protected by encryption.

Our goal is to recover the password and access the archive.

---

## 🧰 1. Install CUPP

CUPP is a password profiling tool that generates potential passwords based on information about a person.

On Kali Linux, install it:

```bash
apt install cupp
```

Launch the interactive mode:

```bash
cupp -i
```

CUPP will ask for information about the fictional target.

For this demonstration, use a fictional profile and provide information such as:

- First name
- Last name
- Nickname
- Birthdate
- Partner or family names
- Pet names
- Company or organization
- Other potentially relevant information

You can also provide additional information when prompted.

The idea is to demonstrate how personal information can influence password choices.

## 📝 2. Generate the Custom Wordlist

After entering the profile information, CUPP generates a custom wordlist.

For this challenge, we'll use:

```text
douglas.txt
```

Take a look at the generated list:

```bash
head douglas.txt
```

Count the number of candidate passwords:

```bash
wc -l douglas.txt
```

Compare this with a large general-purpose dictionary such as RockYou.

The advantage of a targeted wordlist is that it can contain fewer candidates while focusing on passwords that may be more relevant to the target.

Remember, a targeted wordlist is only as useful as the information used to create it.

---

## 📦 3. Examine the Protected Archive

Our target is a password-protected 7-Zip archive:

```text
Challenge2.7z
```

Try listing its contents:

```bash
7z l Challenge2.7z
```

Because the archive uses header encryption, 7-Zip will request the password before displaying the filenames and directory structure.

This is an important distinction: the archive doesn't simply encrypt the files. Its headers are encrypted too.

We need to extract the password hash so that Hashcat can attempt to recover the password.

---

## 🔎 4. Install 7z2hashcat

We'll use the 7z2hashcat project to extract the information Hashcat needs.

Clone the repository:

```bash
git clone https://github.com/philsmd/7z2hashcat.git
```

Enter the directory:

```bash
cd 7z2hashcat
```

Install the required Perl dependencies:

```bash
apt install perl libcompress-raw-lzma-perl
```

The repository contains the Perl script:

```text
7z2hashcat.pl
```

Run it against the archive:

```bash
perl 7z2hashcat.pl ../Challenge2.7z > ../Challenge2.hash
```

This extracts the information needed by Hashcat and saves it to:

```text
Challenge2.hash
```

Return to the parent directory:

```bash
cd ..
```

Verify that the hash file was created:

```bash
ls -lh Challenge2.hash
```

---

## ⚡ 5. Crack the Archive with Hashcat

Now that we have the hash and our custom wordlist, we can launch the attack.

7-Zip uses Hashcat mode **11600**.

Run:

```bash
hashcat -m 11600 -a 0 Challenge2.hash douglas.txt
```

Let's break down the command:

- `-m 11600` identifies the 7-Zip hash format.
- `-a 0` selects a dictionary attack.
- `Challenge2.hash` contains the extracted hash.
- `douglas.txt` is our CUPP-generated wordlist.

Hashcat will test each candidate against the extracted hash.

If the password is recovered, Hashcat will display it in the results.

To display previously recovered passwords again:

```bash
hashcat -m 11600 Challenge2.hash --show
```

---

## 🖼️ 6. Extract the Pictures

Once the password has been recovered, extract the archive:

```bash
7z x Challenge2.7z
```

Enter the recovered password when prompted.

You should now have access to the pictures stored inside the archive.

---

## 🧠 7. What Did We Learn?

This challenge demonstrates how OSINT and password profiling can improve password-cracking attempts.

We covered:

- Using personal information to generate targeted password candidates.
- Creating custom wordlists with CUPP.
- Extracting 7-Zip password hashes with 7z2hashcat.
- Understanding Hashcat mode 11600.
- Performing a dictionary attack against an encrypted archive.
- Understanding the purpose of 7-Zip header encryption.

The key takeaway is that password security isn't just about password length. Predictable patterns, personal information, and reused passwords can make accounts and encrypted files easier to compromise.

In our next challenge, we'll take a different approach to building a wordlist by collecting vocabulary from a website and transforming those words into password candidates.

---

# 🚨 Instructor Preparation — Spoiler Alert

**Do not display this section until the challenge is complete.**

## 🔑 8. Create the Challenge Archive

First, create a directory for the pictures:

```bash
mkdir challenge2-files
```

Place a few pictures inside it.

Now create the encrypted archive:

```bash
7z a -t7z -mhe=on -p Challenge2.7z challenge2-files/
```

Because `-p` is specified without a password immediately following it, 7-Zip will interactively prompt you to enter and verify the password.

Enter this password at both prompts:

```text
FreshHabian
```

The options mean:

- `a` adds files to an archive.
- `-t7z` specifies the 7-Zip archive format.
- `-mhe=on` enables header encryption.
- `-p` enables password protection and prompts for the password.
- `Challenge2.7z` is the resulting archive.
- `challenge2-files/` is the directory being archived.

The archive uses AES-256 encryption, and header encryption prevents filenames and directory information from being displayed without the password.

## 🔍 9. Verify the Archive

Try listing the archive:

```bash
7z l Challenge2.7z
```

It should request the password before displaying the contents.

## 🧪 10. Verify the CUPP Wordlist

Before the livestream, make sure the generated wordlist contains the intended password candidate.

For instructor testing, you can check:

```bash
grep -Fx 'FreshHabian' douglas.txt
```

If there is no match, adjust the fictional target profile or prepare the wordlist accordingly.

## ⚙️ 11. Test the Complete Challenge

Before going live, test the entire process:

1. Generate the CUPP wordlist.
2. Create the encrypted 7-Zip archive.
3. Extract the hash using 7z2hashcat.
4. Run Hashcat with mode 11600.
5. Confirm that the password is recovered.
6. Extract the pictures.
