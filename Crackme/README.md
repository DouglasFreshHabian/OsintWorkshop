# 🎄🔐 Fresh Forensics: Holiday Hashcat Challenge 🎁🐧

### Crack Passwords. Solve Challenges. Win Prizes!

Welcome to the **Fresh Forensics Holiday Hacker Challenge!**

This holiday season, we're trading snowballs for wordlists, wrapping paper for encrypted files, and holiday cheer for a little friendly password-cracking competition! 🎅💻

Join us for a hands-on Linux cybersecurity workshop where we'll create encrypted artifacts, extract password hashes, investigate different encryption formats, and put Hashcat to work recovering passwords.

But there's a twist...

🏆 **We're giving away prizes!**

Cybersecurity books, Mullvad VPN time, ALFA wireless hardware, and other surprises are up for grabs. Bring your curiosity, sharpen your analytical skills, and get ready to put your knowledge to the test.

---

## 🎯 The Holiday Challenges

We'll work through four password-recovery challenges, building each artifact ourselves before attempting to recover its password.

### 🎁 Challenge 1: Microsoft Office Documents

Can you recover the password protecting a Microsoft Office document?

We'll:

- Create a password-protected LibreOffice document.
- Extract the document's password hash using `office2john.py`.
- Identify the appropriate Hashcat mode.
- Build a custom wordlist.
- Use Hashcat to recover the password.
- Verify the recovered password by opening the document.

**Tools:** LibreOffice, John the Ripper utilities, Hashcat.

### 🔒 Challenge 2: LUKS Encrypted Volumes

Your next present is wrapped in encryption!

We'll:

- Create a file-backed LUKS encrypted volume.
- Examine the LUKS header and encryption parameters.
- Extract the information required for password auditing.
- Identify the appropriate Hashcat mode.
- Run a dictionary attack.
- Verify the recovered passphrase by opening the encrypted volume.

**Tools:** `cryptsetup`, Hashcat, LUKS extraction utilities.

### 🔑 Challenge 3: PGP/GPG Secrets

Encrypted messages and protected secrets are part of everyday digital security. Let's see what happens when a weak passphrase protects them.

We'll:

- Create a GPG encrypted file.
- Examine the encryption configuration.
- Extract the password-verification data.
- Identify the appropriate Hashcat mode.
- Attempt password recovery.
- Decrypt the original file using the recovered passphrase.

**Tools:** GPG, Hashcat, GPG extraction utilities.

### 📡 Challenge 4: PCAP and Wireless Password Recovery

For the final challenge, we're taking things into the wireless world!

We'll:

- Configure an authorized wireless test network.
- Capture a normal WPA/WPA2 client connection.
- Examine the resulting PCAPNG file.
- Extract usable authentication data with `hcxpcapngtool`.
- Convert the capture into Hashcat's 22000 format.
- Attempt password recovery using Hashcat.
- Verify the recovered wireless passphrase.

**Tools:** `hcxdumptool`, `hcxtools`, `hcxpcapngtool`, Hashcat, and a compatible wireless adapter.

---

## 🧰 Tools of the Trade

Our workshop will explore several Linux security and forensic utilities:

| Tool | Purpose |
|---|---|
| 🐉 Hashcat | GPU-accelerated password recovery |
| 🔎 John the Ripper | Password auditing and hash extraction utilities |
| 📄 LibreOffice | Creating password-protected documents |
| 🔐 GPG | File encryption and PGP demonstrations |
| 💽 cryptsetup | Creating and managing LUKS volumes |
| 📡 hcxdumptool | Wireless authentication capture in an authorized lab |
| 🧪 hcxtools | Wireless capture conversion and analysis |
| 🐧 Linux | The foundation for our entire workshop |

---

## ⚡ Password Recovery Techniques

Throughout the challenges, we'll explore:

- 📚 Dictionary attacks
- 🔢 Brute-force and mask attacks
- 🔀 Combinator attacks
- 🧠 Custom wordlist generation
- 🛠️ Hashcat rules
- 🚀 GPU acceleration
- 📊 Hashcat benchmarking
- 🔍 Hash identification and extraction
- 🔐 Encryption formats and password verification

We'll also discuss why some passwords are recovered quickly while others can require enormous computational resources.

---

## 🏆 Holiday Prizes

Knowledge deserves rewards!

Participants will have opportunities to win prizes during the event.

🎁 **Potential prizes include:**

- 📚 Cybersecurity and hacking books
- 🛡️ Mullvad VPN subscription time
- 📡 ALFA Network wireless hardware
- 🎄 Additional holiday surprises!

Keep an eye on the livestream for challenge instructions, eligibility requirements, and prize announcements.

**May your wordlists be long, your GPUs stay cool, and your passwords be recoverable!**

---

## 🧪 Lab Preparation

Create a dedicated working directory:

```bash
mkdir -p ~/hashcat-livestream/{office,luks,pgp,pcap,wordlists}
```

Create a small demonstration wordlist:

```bash
cat > ~/hashcat-livestream/wordlists/live-demo.txt <<'EOF'
password
Fresh
FreshForensics
FreshForensics2026!
Linux
Linux2026!
Forensics
Forensics2026!
Mullvad2026!
EOF
```

Check your Hashcat installation:

```bash
hashcat --version
hashcat -I
```

Check available modes:

```bash
hashcat -hh | grep -Ei 'office|luks|gpg|wpa'
```

Make sure the required extraction utilities are installed and test each challenge before the livestream.

---

## ⚠️ Important Notes

This workshop is intended for educational purposes, authorized security testing, and password auditing.

- Only test files and encrypted volumes you own or have permission to examine.
- Only capture wireless traffic on networks you own or are authorized to assess.
- Use dedicated test accounts, files, and devices.
- Never use recovered credentials to access systems without authorization.
- Password recovery is not guaranteed. Results depend on password strength, encryption parameters, available resources, and the attack strategy.

The demonstration passwords are intentionally weak so participants can observe the recovery process.

---

## 🐧 About Fresh Forensics

Fresh Forensics is dedicated to Linux, cybersecurity, digital forensics, OSINT, reverse engineering, and practical security education.

We believe in learning by doing, questioning assumptions, documenting evidence, and developing the persistence required to solve difficult technical problems.

Cybersecurity isn't about pretending to know everything. It's about having the determination to keep learning, investigating, and improving.

**Stay curious. Stay persistent. Never stop learning.**

---

# 🎄 LET THE HOLIDAY HACKING GAMES BEGIN! 🔐

**Happy Holidays, and may the best hacker win!** 🎁🏆
