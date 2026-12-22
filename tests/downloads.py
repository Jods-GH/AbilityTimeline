"""Newest releases of the tools the tests use, kept in work/tools."""

import hashlib
import http.client
import shutil
import tarfile
import urllib.request
import zipfile
from pathlib import Path

from simulator import WORK, CannotRun

TOOLS = WORK / "tools"
FAILURES = (OSError, http.client.HTTPException)
WOWLUA_LS = "https://github.com/TradeSkillMaster/wowlua-ls/releases/latest/download"
WOWLUA_LS_FILE = "wowlua_ls-x86_64-unknown-linux-gnu"


def fetch(url: str) -> bytes:
    try:
        with urllib.request.urlopen(url, timeout=60) as response:
            return response.read()
    except FAILURES as error:
        raise CannotRun(f"{url} can't be downloaded: {error}") from None


def wowlua_ls() -> Path:
    checksums = dict(reversed(line.split()) for line in fetch(f"{WOWLUA_LS}/checksums.txt").decode().splitlines() if line)
    expected = checksums.get(WOWLUA_LS_FILE) or checksums.get("*" + WOWLUA_LS_FILE)
    file = TOOLS / WOWLUA_LS_FILE
    if not file.is_file() or hashlib.sha256(file.read_bytes()).hexdigest() != expected:
        content = fetch(f"{WOWLUA_LS}/{WOWLUA_LS_FILE}")
        if hashlib.sha256(content).hexdigest() != expected:
            raise CannotRun(f"{WOWLUA_LS_FILE} doesn't match its published checksum.")
        TOOLS.mkdir(parents=True, exist_ok=True)
        file.write_bytes(content)
    return file


def release_files(repo: str, asset: str) -> Path:
    """Unpacks the asset of the newest release, {tag} in its name is the release's tag. Returns the folder."""
    latest = f"https://github.com/{repo}/releases/latest"
    try:
        with urllib.request.urlopen(latest, timeout=60) as response:
            tag = response.url.rsplit("/", 1)[1]
    except FAILURES as error:
        raise CannotRun(f"{latest} can't be opened: {error}") from None
    name = asset.replace("{tag}", tag)
    folder = TOOLS / name.removesuffix(".zip").removesuffix(".tar.gz")
    if not folder.is_dir():
        content = fetch(f"https://github.com/{repo}/releases/download/{tag}/{name}")
        TOOLS.mkdir(parents=True, exist_ok=True)
        archive = TOOLS / name
        archive.write_bytes(content)
        partial = TOOLS / f"{folder.name}.partial"
        shutil.rmtree(partial, ignore_errors=True)
        try:
            if name.endswith(".zip"):
                with zipfile.ZipFile(archive) as unpacked:
                    unpacked.extractall(partial)
            else:
                with tarfile.open(archive) as unpacked:
                    unpacked.extractall(partial, filter="data")
        except (zipfile.BadZipFile, tarfile.TarError, EOFError) as error:
            raise CannotRun(f"{name} can't be unpacked: {error}") from None
        archive.unlink()
        partial.rename(folder)
    print(folder.name)
    return folder
