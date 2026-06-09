# Check 04 — VS Code on a compute node

**For lesson:** [04-vscode-compute.md](../lessons/04-vscode-compute.md).
**Time:** 10 min (after first-time setup).

## Run

1. SSH to Hoffman2 in a terminal:
   ```
   ssh hoffman2
   ```
2. Request an interactive compute node:
   ```
   qrsh -l h_data=4G,h_rt=01:00:00
   ```
3. Inside the qrsh, start the VS Code helper:
   ```
   run-vscode-compute
   ```
   Copy the port-forward command it prints (looks like `ssh -N -L 7022:n1234:22 hoffman2`).
4. In a separate **local** terminal, run that exact `ssh -N -L ...` command. Leave it running.
5. In VS Code: `Ctrl/Cmd+Shift+P` → "Remote-SSH: Connect to Host..." → pick `h2compute`. Wait for it to attach.
6. Open VS Code's integrated terminal. Run:
   ```
   hostname
   ```

## Pass when

- The integrated terminal's `hostname` returns an `n*` hostname — the **same one** your `qrsh` session is on, **NOT `login*`**.
- The VS Code title bar shows "SSH: h2compute".

## Fail modes

- **Hostname is `login*`** → you connected VS Code to the `hoffman2` host instead of `h2compute`, OR the port-forward isn't running. Close VS Code, verify the port-forward terminal still shows the active connection, then "Connect to Host..." → `h2compute`.
- **VS Code spins forever on "Setting up SSH host"** → the port-forward terminal probably died (network blip, sleep, etc.). Reopen it and re-attempt.
- **VS Code complains about not finding the IdentityFile** → fix the path in your local `~/.ssh/config`'s `h2compute` block.
- **"Host h2compute: not found"** → first-time setup wasn't done; re-do lesson 04's "Do this (first-time setup)" section.
