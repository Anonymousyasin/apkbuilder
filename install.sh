#!/data/data/com.termux/files/usr/bin/env python3
"""Termux one-line installer for apkbuilder."""
import os
import subprocess
import sys

RUN = subprocess.run


def main():
    print("[*] Installing packages (gh, git, python)...")
    RUN(["pkg", "update", "-y"])
    RUN(["pkg", "install", "-y", "gh", "git", "python"])

    print("[*] Fetching apkbuilder...")
    url = "https://raw.githubusercontent.com/Anonymousyasin/apkbuilder/main/apkbuilder"
    dest = os.path.expanduser("~/../usr/bin/apkbuilder")
    if not os.path.exists(os.environ.get("PREFIX", "/data/data/com.termux/files/usr")):
        dest = os.path.expanduser("~/.local/bin/apkbuilder")
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        print("[!] Not inside Termux — installing to ~/.local/bin instead.")
    RUN(["curl", "-fsSL", url, "-o", dest], check=True)
    os.chmod(dest, 0o755)

    print(f"[+] Installed to {dest}")
    if not RUN(["sh", "-c", "command -v gh >/dev/null && gh auth status"],
               capture_output=True).returncode == 0:
        print("[!] Next step: run 'gh auth login' to connect your GitHub account.")
    print("[!] If APKs should go to Downloads, run: termux-setup-storage")
    print("[✓] Done! Launch with:  apkbuilder")


if __name__ == "__main__":
    main()
