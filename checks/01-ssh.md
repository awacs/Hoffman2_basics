# Check 01 — SSH

**For lesson:** [01-ssh.md](../lessons/01-ssh.md).
**Time:** 5 min.

## Run

From your laptop, in a fresh terminal (no existing session to Hoffman2):

```
ssh hoffman2 hostname
```

## Pass when

The command returns a hostname starting with `login` (e.g. `login3`) and does NOT prompt for a password.

## Fail modes

- **Password prompt** → `ssh-copy-id` from lesson 01 step 2 didn't work. Re-run it; verify `~/.ssh/authorized_keys` on Hoffman2 contains your public key.
- **"Permission denied (publickey)"** → key isn't where ssh expects it, or wrong key. Run `ssh -v hoffman2 hostname` and read which keys it tries.
- **"Connection timed out"** → network issue. You're not on a network that can reach UCLA, or UCLA's firewall is blocking. Try Bruin OnLine VPN.
- **"Could not resolve hostname"** → your `~/.ssh/config` alias `hoffman2` doesn't exist. Re-do lesson 01 step 6, or fall back to the full hostname: `ssh <your-h2-username>@hoffman2.idre.ucla.edu hostname`.
