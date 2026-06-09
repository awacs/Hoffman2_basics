# Lesson 01 — SSH from a terminal

**Goal:** Connect to Hoffman2 from a terminal using SSH key authentication.
**Prereqs:** Lesson 00.
**Time:** 30 min.

## Why it matters

SSH is your only way in. Doing it with a key (not a password) means you can script around it later, you're not retyping a password every connect, and the VS Code workflow in lesson 04 requires a key anyway. The terminal is the canonical interface — every other tool (VS Code Remote SSH, rsync, scp, port-forwarding) is layered on top of an SSH connection. If the editor is broken or you're debugging a stuck job from your phone, the terminal is what you have.

## Background

- **Login hostname:** `hoffman2.idre.ucla.edu`. There are multiple login nodes behind that name; you may land on different ones across sessions (e.g. `login1`, `login3`).
- **Username:** your UCLA logon (the same one used for BOL/MyUCLA).
- Replace `<your-h2-username>` in every example below with your actual username.

## Do this

1. **Generate an SSH keypair** on your laptop if you don't already have one:
   ```
   ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519
   ```
   Accept the default location. Setting a passphrase is recommended.

2. **Copy your public key to Hoffman2:**
   ```
   ssh-copy-id <your-h2-username>@hoffman2.idre.ucla.edu
   ```
   It will prompt for your password once. On Windows: use OpenSSH (built into modern Win10/11) from PowerShell.

3. **Connect:**
   ```
   ssh <your-h2-username>@hoffman2.idre.ucla.edu
   ```
   You should land on a `login*` node — note the hostname in your prompt; that's a login node. No password prompt this time if step 2 worked.

4. **Sanity-check at the prompt:**
   ```
   hostname
   pwd
   whoami
   ```

5. **Disconnect:**
   ```
   exit
   ```

6. **Add a local SSH alias** so you can just type `ssh hoffman2`. Edit `~/.ssh/config` on your **laptop**:
   ```
   Host hoffman2
       Hostname hoffman2.idre.ucla.edu
       User <your-h2-username>
       IdentityFile ~/.ssh/id_ed25519
   ```
   Now `ssh hoffman2` connects directly. Every later lesson assumes this alias exists.

## Proficiency check

[checks/01-ssh.md](../checks/01-ssh.md).

## Go deeper

- `man ssh`, `man ssh_config`.
- VS Code Remote SSH lives in lesson 04 — and only after lessons 02 and 03, because the Hoffman2-correct workflow requires a `qrsh` session as a prerequisite.
- File transfer (`scp`, `rsync`) is lesson 11.
