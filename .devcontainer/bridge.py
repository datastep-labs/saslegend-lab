"""Private, local Codespace bridge. It never submits SAS or handles a SAS password."""
import http.client
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json
import os
from pathlib import Path
import re
import secrets
import shutil
import subprocess
import sys
import tempfile
import threading
import time

BASE = Path(__file__).resolve().parents[1]
HOME = Path.home() / ".saslegend"
STUDIO = Path(os.environ.get("DATASTEP_STUDIO_HOME") or Path.home() / ".datastep-studio")
WORK = BASE / "work"
SPACE = os.getenv("CODESPACE_NAME", "")
PORT = 8766  # A previous release can still be listening on 8765 during an in-place update.
ORIGIN = f"https://{SPACE}-{PORT}.app.github.dev"
TRAINER = "https://saslegend.vercel.app"
START, END = "/* Your program */", "/* Test runner */"
LIMIT = 64000
REGIONS = {"usw2", "usw2-2", "euw1", "apse1", "apse1-2"}
PROFILE_LOCK = threading.Lock()
FILENAME = re.compile(r"Q[0-9]{2,4}-[a-f0-9]{10}\.sas")
VALID_SPACE = re.compile(r"[a-z0-9][a-z0-9-]{0,54}[a-z0-9]")


def guide():
    HOME.mkdir(mode=0o700, exist_ok=True)
    link = ORIGIN + "/" if VALID_SPACE.fullmatch(SPACE) else TRAINER + "/"
    text = (BASE / ".devcontainer/guide.md").read_text().replace("STUDIO_LINK", link)
    dest = BASE / "START-HERE.md"
    if not dest.is_symlink() and (not dest.exists() or dest.read_text() != text):
        dest.write_text(text)
    if os.getenv("VSCODE_IPC_HOOK_CLI"):
        (HOME / "editor.json").write_text(json.dumps({
            "socket": os.environ["VSCODE_IPC_HOOK_CLI"],
            "cli": shutil.which("code"),
        }))


def studio_profile(data):
    """Use Studio's setup handoff, consumed once by its native connection manager."""
    user, region = data.get("user"), data.get("region")
    if set(data) != {"user", "region"}:
        raise ValueError("Only a SAS user ID and home region are accepted.")
    if not isinstance(region, str) or region not in REGIONS:
        raise ValueError("Select the home region from SAS OnDemand.")
    if not isinstance(user, str) or not re.fullmatch(r"[A-Za-z0-9_.+@'-]{1,254}", user.strip()):
        raise ValueError("Check your SAS user ID or email.")
    directory = STUDIO / "setup"
    path = directory / "profile.json"
    with PROFILE_LOCK:
        directory.mkdir(mode=0o700, parents=True, exist_ok=True)
        if path.exists() or path.is_symlink():
            raise ValueError("A profile is waiting. Open a SAS file and run DataStep Studio: Check Setup.")
        # Give each explicit setup its own name. Studio replaces credentials on name conflicts.
        profile = {"name": "SASLegend OnDemand " + secrets.token_hex(3),
                   "profile": {"connectionType": "oda", "region": region, "username": user.strip()}}
        # Studio watches this filename. Never expose a partially written profile.
        with tempfile.NamedTemporaryFile(mode="w", dir=directory, delete=False) as tmp:
            json.dump(profile, tmp)
        try:
            os.link(tmp.name, path)
        finally:
            Path(tmp.name).unlink(missing_ok=True)
        (HOME / "on-demand").touch(mode=0o600)
    return {"status": "waiting"}


def profile_state():
    if (STUDIO / "setup/profile.json").exists():
        return {"status": "waiting"}
    return {"status": "delivered" if (HOME / "on-demand").exists() else "new"}


def template_for(task):
    if not isinstance(task, str) or not re.fullmatch(r"Q[0-9]{2,4}", task):
        raise ValueError("Invalid challenge.")
    path = BASE / "challenges" / (task + ".sas")
    if path.is_symlink() or not path.is_file() or path.stat().st_size > 320000:
        raise ValueError("Unknown challenge.")
    return path


def program_parts(text):
    if text.count(START) != 1 or text.count(END) != 1 or text.index(END) < text.index(START):
        raise ValueError("Keep both program markers and save again.")
    prefix, tail = text.split(START)
    code, suffix = tail.split(END)
    return prefix, code.removeprefix("\n").removesuffix("\n"), suffix


def check_code(code):
    if not isinstance(code, str) or len(code) > LIMIT or "\0" in code:
        raise ValueError("Send a solution of at most 64,000 characters.")
    if START in code or END in code:
        raise ValueError("Keep the program markers outside your draft.")
    return code


def make_program(task, code):
    prefix, _, suffix = program_parts(template_for(task).read_text(encoding="utf-8"))
    return prefix + START + "\n" + check_code(code) + "\n" + END + suffix


def open_editor(path, line):
    env = os.environ.copy()
    cli = shutil.which("code")
    try:
        hint = json.loads((HOME / "editor.json").read_text())
        if Path(hint["socket"]).is_socket():
            env["VSCODE_IPC_HOOK_CLI"] = hint["socket"]
            cli = hint.get("cli") or cli
    except (OSError, KeyError, ValueError):
        pass
    if cli:
        try:
            subprocess.Popen([cli, "--reuse-window", "--goto", f"{path}:{line}"],
                             env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        except OSError:
            pass


def saved_file(task, name):
    if not isinstance(name, str) or not FILENAME.fullmatch(name) or name.split("-")[0] != task:
        raise ValueError("Choose the matching Studio file.")
    path = WORK / name
    if path.is_symlink() or not path.is_file() or path.stat().st_size > 320000:
        raise ValueError("File unavailable. Open a fresh draft from SASLegend.")
    return path


def handle(action, payload):
    if not isinstance(payload, dict):
        raise ValueError("Invalid request.")
    if action == "/profile":
        return studio_profile(payload)
    if action == "/status":
        return profile_state()
    task = payload.get("task")
    if WORK.is_symlink():
        raise ValueError("Use a regular work folder.")
    if action == "/open":
        program = make_program(task, payload.get("code"))
        WORK.mkdir(mode=0o700, exist_ok=True)
        path = WORK / f"{task}-{secrets.token_hex(5)}.sas"
        with path.open("x", encoding="utf-8") as file:
            file.write(program)
        open_editor(path, program.split(START)[0].count("\n") + 2)
        return {"file": path.name}
    if action in ("/resume", "/read"):
        path = saved_file(task, payload.get("file"))
        prefix, code, _ = program_parts(path.read_text(encoding="utf-8"))
        if action == "/resume":
            open_editor(path, prefix.count("\n") + 2)
            return {"file": path.name}
        return {"code": check_code(code)}
    raise ValueError("Unknown action.")


class Bridge(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass

    def reply(self, body, status=200):
        html = isinstance(body, str)
        data = (body if html else json.dumps(body)).encode()
        self.send_response(status)
        self.send_header("Content-Type", ("text/html" if html else "application/json") + "; charset=utf-8")
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("Referrer-Policy", "no-referrer")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Content-Security-Policy", "default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src data:; connect-src 'self'; frame-ancestors 'none'; base-uri 'none'; form-action 'none'")
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        if self.path == "/health":
            return self.reply({"service": "saslegend-studio", "version": 2})
        if self.path.split("?")[0] not in ("/", "/setup", "/draft"):
            return self.reply({}, 404)
        page = (BASE / ".devcontainer/sync.html").read_text()
        self.reply(page.replace("TRAINER_ORIGIN", TRAINER).replace("LAB_NAME", SPACE)
                   .replace("LAB_ORIGIN", ORIGIN).replace("CSRF_TOKEN", self.server.csrf))

    def do_POST(self):
        # Only the app served on the private forwarded port uses this header.
        # Its CSRF token stays at the lab origin for the life of this process.
        if (self.headers.get("Origin") != ORIGIN or
                self.headers.get_content_type() != "application/json" or
                not secrets.compare_digest(self.headers.get("X-Studio-CSRF", "").encode(), self.server.csrf.encode())):
            return self.reply({"error": "Reopen your private Studio window from SASLegend."}, 403)
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if not 0 < size <= 400000:
                raise ValueError("Draft too large.")
            self.reply(handle(self.path, json.loads(self.rfile.read(size))))
        except (ValueError, OSError) as exc:
            self.reply({"error": str(exc) if type(exc) is ValueError else "Could not access the Studio file."}, 400)


def running():
    conn = http.client.HTTPConnection("127.0.0.1", PORT, timeout=1)
    try:
        conn.request("GET", "/health")
        return json.loads(conn.getresponse().read(200)) == {"service": "saslegend-studio", "version": 2}
    except (OSError, ValueError, http.client.HTTPException):
        return False
    finally:
        conn.close()


def attach():
    if not running():
        with (HOME / "bridge.log").open("w") as log:
            proc = subprocess.Popen([sys.executable, __file__, "serve"], stdin=subprocess.DEVNULL,
                                    stdout=log, stderr=log, start_new_session=True)
            for _ in range(50):
                if running():
                    break
                if proc.poll() is not None:
                    break
                time.sleep(0.1)
            if not running():
                sys.exit("Studio could not start. Check ~/.saslegend/bridge.log and port 8766.")
    print("SASLegend is ready. Open Studio setup if it did not appear automatically.")
    print(ORIGIN + "/")
    print("SAS profile setup: " + ORIGIN + "/setup")
    print("First connection? Choose your SAS OnDemand region and user ID, then Connect Now in Studio.")


if __name__ == "__main__":
    guide()
    if sys.argv[1:] in (["serve"], ["attach"]):
        if not VALID_SPACE.fullmatch(SPACE):
            sys.exit("Use your SASLegend Codespace to open Studio.")
        if sys.argv[1] == "attach":
            attach()
        else:
            with ThreadingHTTPServer(("127.0.0.1", PORT), Bridge) as server:
                server.csrf = secrets.token_hex(32)
                server.serve_forever()
