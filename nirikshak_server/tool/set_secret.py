#!/usr/bin/env python3
"""Safely store an API key in config/passwords.yaml (development section).

Usage: python3 tool/set_secret.py xaiApiKey
The key is typed at a hidden prompt; it is never printed or logged.
"""
import getpass, re, sys

name = sys.argv[1] if len(sys.argv) > 1 else sys.exit("usage: set_secret.py <keyName>")
path = "config/passwords.yaml"
key = getpass.getpass(f"{name}: ").strip()
if not key:
    sys.exit("empty key, nothing changed")
text = open(path).read()
line = f"  {name}: '{key}'"
pat = re.compile(rf"(?m)^[ \t]*{re.escape(name)}:.*$")
if pat.search(text):
    text = pat.sub(lambda m: line, text, count=1)
else:
    text, n = re.subn(r"(?m)^development:[ \t]*\r?\n", lambda m: m.group(0) + line + "\n", text, count=1)
    if not n:
        sys.exit("'development:' section not found in passwords.yaml")
open(path, "w").write(text)
print(f"saved {name}: length {len(key)}, starts with '{key[:4]}'")
