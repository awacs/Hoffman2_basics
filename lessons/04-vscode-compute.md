# Lesson 04 — VS Code Remote SSH on a compute node

**Goal:** Run VS Code Remote SSH against a Hoffman2 **compute** node, never the login node.
**Prereqs:** Lessons 01 (terminal SSH) and 03 (`qrsh`). Do not attempt this lesson without `qrsh` already working.
**Time:** ~45 min the first time (one-off setup), ~30 seconds every working session after.

## Why it matters

VS Code Remote SSH is a genuinely good way to edit, navigate, and debug code on the cluster — provided you point it at the right node. The default workflow ("Remote-SSH: Connect to Host..." → `hoffman2`) points it at the **login node**, where the VS Code server process, file watchers, language servers, and extensions all consume login-node CPU and RAM. That violates [Hard rule 1](../CLUSTER_ONBOARDING.md#hard-rules-hoffman2-specific-non-negotiable) and is exactly the silent compute-on-login-node failure mode IDRE will flag your account for.

The Hoffman2 fix is to attach VS Code to a compute node you already have via `qrsh`, by SSH-port-forwarding through the login node. The cluster provides two helper scripts that do all the bookkeeping: `run-vscode-compute-ssh-setup` (one-time) and `run-vscode-compute` (each session).

> See [Hard rule 1](../CLUSTER_ONBOARDING.md#hard-rules-hoffman2-specific-non-negotiable).

## Background

- **`run-vscode-compute-ssh-setup`** — run once on Hoffman2. Walks you through creating a dedicated SSH key (conventional name `~/.ssh/id_rsa_pc2h2`) and tells you what to add to your **local** `~/.ssh/config`.
- **`run-vscode-compute`** — run inside a `qrsh` session each working session. Tells you the exact local port-forward command to run.
- You need the **Remote - SSH** extension from Microsoft installed in VS Code locally (search the Extensions panel).

## Do this (first-time setup)

You'll do this exactly once.

1. SSH to Hoffman2 in a terminal (`ssh hoffman2`), then run:
   ```
   run-vscode-compute-ssh-setup
   ```
   Follow its on-screen instructions. Create the SSH key when prompted (passphrase recommended). The conventional key name is `~/.ssh/id_rsa_pc2h2` — kept separate from your default key so its purpose is obvious.

2. On your **local** machine, open `~/.ssh/config` and add these two hosts. Easiest in VS Code: `Ctrl/Cmd+Shift+P` → "Remote-SSH: Open SSH Configuration File" → pick the user-level one.

   ```
   Host h2compute
       Hostname 127.0.0.1
       User <your-h2-username>
       Port 7022
       IdentityFile ~/.ssh/id_rsa_pc2h2
       ForwardX11Trusted yes
       ForwardX11 yes

   Host hoffman2
       Hostname hoffman2.idre.ucla.edu
       User <your-h2-username>
       IdentityFile ~/.ssh/id_rsa_pc2h2
       ForwardX11Trusted yes
       ForwardX11 yes
   ```

   If you skipped the key step in (1), drop the `IdentityFile` line from both blocks — you'll be password-prompted instead. The keyless route works but is annoying for daily use.

   Note: this `hoffman2` block reuses the alias from lesson 01. If you already added one there pointing to a different key, decide which one you want and unify them — having two `Host hoffman2` blocks in the same config causes confusing failures.

## Do this (every working session)

1. SSH into Hoffman2 in a terminal:
   ```
   ssh hoffman2
   ```

2. Request an interactive compute node:
   ```
   qrsh -l h_data=4G,h_rt=04:00:00
   ```
   Tune `h_data` and `h_rt` to your needs — lesson 05 covers resource flags. Wait for the prompt to land on an `n*` hostname.

3. **Inside the qrsh session**, run:
   ```
   run-vscode-compute
   ```
   It prints instructions, including a port-forward command for your local machine that looks like:
   ```
   ssh -N -L 7022:<h2-node>:22 hoffman2
   ```
   where `<h2-node>` is the compute node you're currently on (e.g. `n1234`).

4. **In a new terminal on your local machine**, run that exact port-forward command. Leave it running — `-N` means it doesn't open a remote shell, just maintains the tunnel.

5. **In VS Code:** `Ctrl/Cmd+Shift+P` → "Remote-SSH: Connect to Host..." → pick `h2compute`. After a few seconds, VS Code is attached to your compute node.

6. **Verify you're on the right node.** In VS Code's integrated terminal:
   ```
   hostname
   ```
   It should start with `n` (compute node), matching the one your `qrsh` session is on — NOT `login`.

7. When done: close the VS Code window, `exit` the `qrsh` session, then Ctrl-C the local port-forward terminal. Releasing the `qrsh` session promptly is good citizenship — you're holding a slot the scheduler could give to someone else.

## Proficiency check

[checks/04-vscode-compute.md](../checks/04-vscode-compute.md).

## Go deeper

- The `qrsh` resource request in step 2 is just an interactive job — same flags as `qsub`. See lesson 05.
- If VS Code feels like it's slowing you down (slow startup, file-watcher complaints in huge data dirs), drop back to terminal + nano/vim for that session. The Remote-SSH overhead isn't always worth it.
- Don't try to run real *compute* (samtools across a 10GB VCF) inside the VS Code integrated terminal of a tiny `h_data=4G` `qrsh` session — it'll OOM. Either bump the qrsh resources, or submit it as a batch job (which is what lesson 08 says you should be doing by then anyway).
