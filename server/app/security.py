# Purpose: Scrambles (hashes) passwords, so plain text is never stored.
import hashlib
import secrets

N, R, P = 2**14, 8, 5


def hash_password(password: str) -> str:
    salt = secrets.token_bytes(16)
    digest = hashlib.scrypt(password.encode(), salt=salt, n=N, r=R, p=P, maxmem=2**26)
    return f"scrypt${N}${R}${P}${salt.hex()}${digest.hex()}"
