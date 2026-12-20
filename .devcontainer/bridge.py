"""Private Codespaces draft transport. This process never runs learner code."""
import json
import os
from pathlib import Path
import re
import secrets
import shutil
import subprocess
import sys
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

BASE = Path(__file__).resolve().parents[1]
HOME = Path.home() / ".saslegend"
WORK = BASE / "work"
SPACE = os.getenv("CODESPACE_NAME", "")
PORT = 8765
ORIGIN = f"https://{SPACE}-{PORT}.app.github.dev"
TRAINER = "https://saslegend.vercel.app"
START, END = "/* Your program */", "/* Test runner */"
LIMIT = 64000


def prepare():
    HOME.mkdir(mode=0o700, exist_ok=True)
    key = HOME / "pair"
    if not key.exists():
        with key.open("x") as f:
            f.write(secrets.token_hex(24))
    return key.read_text().strip()


def guide(token):
    pair = f"{SPACE}.{token}" if SPACE else "Pairing is available inside GitHub Codespaces."
    text = (BASE / ".devcontainer/guide.md").read_text().replace("PAIR_CODE", pair)
    dest = BASE / "START-HERE.md"
    if not dest.exists() or dest.read_text() != text:
        dest.write_text(text)


def make_program(task, code):
    if not isinstance(task, str) or not re.fullmatch(r"Q[0-9]{2,4}", task):
        raise ValueError("Invalid challenge.")
    template = BASE / "challenges" / (task + ".sas")
    if not template.is_file() or not isinstance(code, str) or len(code) > LIMIT:
        raise ValueError("Unknown challenge or draft too large.")
    if START in code or END in code or "\0" in code:
        raise ValueError("Keep the program markers outside your draft.")
    prefix, tail = template.read_text().split(START)
    return prefix + START + "\n" + code + "\n" + END + tail.split(END)[1]


def open_editor(path, line):
    # No shell commands or filenames from the learner. VS Code is optional.
    cli = shutil.which("code")
    if cli:
        env = os.environ.copy()
        try:
            hint = json.loads((HOME / "editor.json").read_text())
            if Path(hint["socket"]).is_socket():
                env["VSCODE_IPC_HOOK_CLI"] = hint["socket"]
        except (OSError, KeyError, ValueError):
            pass
        try:
            subprocess.Popen([cli, "--reuse-window", "--goto", f"{path}:{line}"],
                             env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        except OSError:
            pass


def handle(action, payload):
    if not isinstance(payload, dict):
        raise ValueError("Invalid request.")
    if action == "/pair":
        return {"ready": True}
    task = payload.get("task")
    if WORK.is_symlink():
        raise ValueError("Use a regular work folder.")
    if action == "/open":
        program = make_program(task, payload.get("code"))
        WORK.mkdir(exist_ok=True)
        name = f"{task}-{secrets.token_hex(5)}.sas"
        path = WORK / name
        with path.open("x", encoding="utf-8") as f:
            f.write(program)
        open_editor(path, program.split(START)[0].count("\n") + 2)
        return {"file": name}
    if action == "/read":
        name = payload.get("file")
        if not isinstance(name, str) or not re.fullmatch(r"Q[0-9]{2,4}-[a-f0-9]{10}\.sas", name) or name.split("-")[0] != task:
            raise ValueError("Choose the matching Studio file.")
        path = WORK / name
        if path.is_symlink() or not path.is_file() or path.stat().st_size > 320000:
            raise ValueError("Can't find this file. Send a new draft.")
        program = path.read_text(encoding="utf-8")
        if program.count(START) != 1 or program.count(END) != 1 or program.index(END) < program.index(START):
            raise ValueError("Keep both program markers and save again.")
        code = program.split(START)[1].split(END)[0].removeprefix("\n").removesuffix("\n")
        if len(code) > LIMIT:
            raise ValueError("The solution exceeds 64,000 characters.")
        return {"code": code}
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
        self.send_header("Content-Security-Policy", "default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; connect-src 'self'; frame-ancestors 'none'; base-uri 'none'")
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        if self.path.split("?")[0] != "/":
            return self.reply({}, 404)
        self.reply((BASE / ".devcontainer/sync.html").read_text().replace("TRAINER_ORIGIN", TRAINER))

    def do_POST(self):
        if (self.headers.get("Origin") != ORIGIN or
                not secrets.compare_digest(self.headers.get("X-Lab-Key", "").encode(), self.server.token.encode())):
            return self.reply({"error":"Check the pairing code in START-HERE.md."}, 403)
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if not 0 < size <= 400000:
                raise ValueError("Draft too large.")
            self.reply(handle(self.path, json.loads(self.rfile.read(size))))
        except (ValueError, OSError) as exc:
            self.reply({"error": str(exc) if type(exc) is ValueError else "Could not read the Studio file."}, 400)


if __name__ == "__main__":
    token = prepare()
    guide(token)
    if os.getenv("VSCODE_IPC_HOOK_CLI"):
        (HOME / "editor.json").write_text(json.dumps({"socket": os.environ["VSCODE_IPC_HOOK_CLI"]}))
    if sys.argv[1:] == ["serve"]:
        if not re.fullmatch(r"[a-z0-9][a-z0-9-]{1,99}", SPACE):
            sys.exit("Use the SASLegend Codespace for draft sync.")
        with ThreadingHTTPServer(("127.0.0.1", PORT), Bridge) as server:
            server.token = token
            server.serve_forever()
