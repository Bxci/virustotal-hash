# VT-Hash — VirusTotal Hash Checker

A small Bash script that hashes a local file and checks it against VirusTotal, so you can see how many antivirus engines flag it without uploading the file itself.

## What it does

- Asks for a file path and your VirusTotal API key
- Computes the file's SHA256 and MD5 hashes
- Queries the VirusTotal API (v3) for the hash
- Prints the detection count (malicious / total engines) and the names of the engines that flagged it
- Reports clearly if the hash is unknown to VirusTotal

A write-up PDF (`VT-PDF.pdf`) is included in the repo.

## How to run

```bash
chmod +x virustotalapi.sh
./virustotalapi.sh
```

You will be prompted for the full path to the file and your VirusTotal API key.

## Requirements

- Linux with Bash, `curl`, and `jq`
- A free VirusTotal API key (from your VirusTotal account)

## Notes

Written while learning how malware triage works: hash first, check reputation, and only then decide whether a file deserves deeper analysis.
