import hashlib
import io
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
import zipfile


SCRIPT = Path(__file__).resolve().parents[1] / "scripts/fetch_release_manager.sh"
COMMIT = "a" * 40
PHONE = "BakaSU_v1.0.0_35353-arm64-v8a-release.apk"


class DevelopmentManagerTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.work = Path(tmp.name)
        self.archive = self.work / "upstream.zip"
        apk = io.BytesIO()
        with zipfile.ZipFile(apk, "w") as package:
            package.writestr("AndroidManifest.xml", b"manifest")
        with zipfile.ZipFile(self.archive, "w") as archive:
            archive.writestr(PHONE, apk.getvalue())
            archive.writestr(PHONE.replace("arm64-v8a", "universal"), b"wrong ABI")
        self.apk = apk.getvalue()
        self.tool("gh", r'''
case "$2" in
  */releases\?*) echo '[]' ;;
  */workflows/*) echo 42 ;;
  */runs/42/artifacts\?*)
    printf '{"artifacts":[{"name":"Manager-release","id":11,"digest":"sha256:%s","expired":false,"workflow_run":{"head_sha":"%s"}}]}' "$DIGEST" "$SHA" ;;
  */artifacts/11/zip) [ "$MIRROR" = 0 ] && cat "$ARCHIVE" ;;
  *) exit 2 ;;
esac
''')
        self.tool("curl", r'''
[[ "$*" == *https://nightly.link/Baka-SU/BakaSU/actions/artifacts/11.zip* ]] || exit 1
cp "$ARCHIVE" "${!#}"
''')

    def tool(self, name, script):
        path = self.work / name
        path.write_text("#!/usr/bin/env bash\nset -eu\n" + script)
        path.chmod(0o755)

    def fetch(self, mirror=False, sha=COMMIT, digest=None):
        env = dict(os.environ, PATH=f"{self.work}:{os.environ['PATH']}",
                   ARCHIVE=str(self.archive), SHA=sha, MIRROR=str(int(mirror)),
                   DIGEST=digest or hashlib.sha256(self.archive.read_bytes()).hexdigest())
        return subprocess.run(["bash", SCRIPT, "Baka-SU/BakaSU", COMMIT, "35353", self.work],
                              env=env, text=True, capture_output=True)

    def test_picks_verified_arm64_artifact(self):
        for mirror in (False, True):
            result = self.fetch(mirror=mirror)
            self.assertEqual(result.returncode, 0, result.stderr)
            path = Path(result.stdout.strip())
            self.assertEqual(path.name, PHONE)
            self.assertEqual(path.read_bytes(), self.apk)

    def test_rejects_wrong_commit_or_digest(self):
        for result in (self.fetch(sha="b" * 40), self.fetch(digest="0" * 64),
                       self.fetch(mirror=True, digest="f" * 64)):
            self.assertNotEqual(result.returncode, 0)
            self.assertEqual(result.stdout, "")
        self.assertEqual(list(self.work.rglob("*.apk")), [])
