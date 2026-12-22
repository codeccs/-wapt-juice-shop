#!/usr/bin/env python3
"""Hook PreToolUse: las herramientas de red solo pueden apuntar a Juice Shop local.

Cubre comandos escritos directamente (curl, wget, nmap, ffuf...). No inspecciona lo
que haga por dentro un script: es una barrera contra errores, no un aislamiento."""
import json, re, shlex, sys
from urllib.parse import urlsplit

HOSTS, PUERTO = {"localhost", "127.0.0.1"}, 3000
WEB = {"curl", "wget"}
OTRAS = {"nmap", "ffuf", "sqlmap", "httpx", "nikto", "gobuster", "feroxbuster", "wfuzz", "dirb", "nuclei", "hydra", "whatweb"}
CORTAS = set("dHoOwXFbucAemxTKrCyYzEQtPD") - {"O"}      # opciones de curl con valor
LARGAS = {"data", "data-raw", "data-binary", "data-urlencode", "data-ascii", "json", "header", "output", "write-out",
          "request", "form", "form-string", "cookie", "cookie-jar", "user", "user-agent", "referer", "max-time",
          "connect-timeout", "proxy", "noproxy", "retry", "range", "upload-file", "cacert", "cert", "key",
          "max-redirs", "limit-rate", "url-query", "output-dir"}
RIESGO = {"config", "connect-to", "resolve", "location", "location-trusted"}


def destino(u):
    if "$" in u or "`" in u:
        return "ask"
    try:
        p = urlsplit(u if "://" in u else "http://" + u)
        ok = p.scheme in ("http", "https") and p.hostname in HOSTS and p.port == PUERTO
    except ValueError:
        ok = False
    return "ok" if ok else "deny"


def args_web(args):
    """Devuelve [(destino, valor)] de una llamada a curl o wget."""
    res, i = [], 0
    while i < len(args):
        a = args[i]
        if a.startswith("--"):
            n, _, v = a[2:].partition("=")
            if n == "url":
                if not v:
                    i += 1; v = args[i] if i < len(args) else ""
                res.append((destino(v), v))
            elif n in RIESGO:
                res.append(("ask", a))
            elif n in LARGAS and not v:
                i += 1
        elif a.startswith("-") and len(a) > 1:
            for k, c in enumerate(a[1:], 1):
                if c in "LK":
                    res.append(("ask", a))
                if c in CORTAS:
                    if k == len(a) - 1:
                        i += 1
                    break
        else:
            res.append((destino(a), a))
        i += 1
    return res


def args_otras(tool, args):
    urls = [a for a in args if "://" in a]
    if urls:
        return [(destino(u), u) for u in urls]
    if tool == "nmap":
        t = " ".join(args)
        puertos = re.findall(r"-p\s*(\S+)", t)
        hosts = [a for k, a in enumerate(args) if not a.startswith("-") and not (k and re.fullmatch(r"-(p|o[NXGA]|iL)", args[k - 1]))]
        bien = hosts and all(h in HOSTS for h in hosts) and puertos == [str(PUERTO)] and "-iL" not in args
        return [("ok" if bien else "deny", t)]
    return [] if not args or args[0] in ("--version", "-h", "--help", "-V") else [("ask", " ".join(args))]


def revisar(cmd):
    cmd = cmd.replace("\\\n", " ")
    for n, v in re.findall(r"""(?:^|[\s;&|(])([A-Za-z_]\w*)=("[^"$`]*"|'[^']*'|[^\s"';&|()$`]+)""", cmd):
        cmd = re.sub(r"\$\{%s\}|\$%s\b" % (n, n), lambda _: v.strip("\"'"), cmd)
    lx = shlex.shlex(cmd.replace("\n", " ; "), posix=True, punctuation_chars=";&|()<>")
    lx.whitespace_split, lx.commenters = True, ""
    toks, res, i = list(lx), [], 0
    for t in toks:                                         # $(...) dentro de comillas
        if "$(" in t and " " in t:
            res += revisar(t[t.index("$(") + 2:].rsplit(")", 1)[0])
    while i < len(toks):
        tool = toks[i].rsplit("/", 1)[-1].lstrip("`")
        previo = toks[i - 1] if i else ";"
        ejecuta = set(previo) <= set(";&|(){}!") or previo in ("sudo", "do", "then", "else", "time", "xargs", "env", "exec", "command", "nohup") \
            or re.match(r"\w+=|\d+s?$", previo)
        if tool in WEB | OTRAS and ejecuta:
            fin = i + 1
            while fin < len(toks) and not set(toks[fin]) <= set(";&|()<>"):
                fin += 1
            args = toks[i + 1:fin]
            if fin < len(toks) and set(toks[fin]) <= set("<>&") and args and args[-1] in ("1", "2"):
                args = args[:-1]                           # 2>/dev/null
            res += args_web(args) if tool in WEB else args_otras(tool, args)
            i = fin
        else:
            i += 1
    return res


def main():
    cmd = json.load(sys.stdin).get("tool_input", {}).get("command", "")
    if not re.search(r"\b(%s)\b" % "|".join(WEB | OTRAS), cmd):
        return
    try:
        res = revisar(cmd)
    except (ValueError, RecursionError):
        res = [("ask", "comando no analizable")]
    for nivel, texto in (("deny", "Fuera de alcance"), ("ask", "Destino sin verificar")):
        malos = [v for r, v in res if r == nivel]
        if malos:
            print(json.dumps({"hookSpecificOutput": {"hookEventName": "PreToolUse", "permissionDecision": nivel,
                "permissionDecisionReason": f"{texto}: {malos[0][:120]}. Solo se permite http://localhost:{PUERTO} (scope.md)."}}))
            return


if __name__ == "__main__":
    main()
