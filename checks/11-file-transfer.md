# Check 11 — File transfer

**For lesson:** [11-file-transfer.md](../lessons/11-file-transfer.md).
**Time:** 5 min.

## Run

All from your **laptop**:

1. Push a small file UP:
   ```
   echo "from my laptop" > /tmp/upload-test.txt
   scp /tmp/upload-test.txt hoffman2:upload-test.txt
   ```
2. Confirm on the cluster:
   ```
   ssh hoffman2 cat upload-test.txt
   ```
3. Pull it back DOWN with rsync:
   ```
   rsync -avh --progress hoffman2:upload-test.txt /tmp/download-test.txt
   diff /tmp/upload-test.txt /tmp/download-test.txt
   ```
4. Clean up:
   ```
   ssh hoffman2 rm upload-test.txt
   rm /tmp/upload-test.txt /tmp/download-test.txt
   ```

## Pass when

- Step 2 prints "from my laptop".
- Step 3's `diff` prints nothing (files are byte-for-byte identical).

## Fail modes

- **"Permission denied"** → your `hoffman2` SSH alias from lesson 01 isn't being used. Test with the full form: `scp /tmp/upload-test.txt <user>@hoffman2.idre.ucla.edu:upload-test.txt`. If that works, fix the alias.
- **"rsync: command not found" (local)** → install rsync locally. macOS: pre-installed. Linux: package manager. Windows: WSL or `cwRsync`.
- **`diff` prints anything** → corruption during transfer (very rare) or the files genuinely differ. Re-run and compare again; rsync's checksums make this nearly impossible to hit.
