"""Run with python tests/configuration.py (XeLaTeX must be on PATH)."""
import os
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
ENV = os.environ.copy()
ENV["TEXINPUTS"] = str(ROOT / "style") + os.pathsep + ENV.get("TEXINPUTS", "")


def compile_tex(directory, name, setup, body="OK"):
    source = Path(directory) / (name + ".tex")
    source.write_text(
        "\\documentclass{article}\n\\usepackage{westlakeu}\n"
        + setup + "\n\\begin{document}\n" + body + "\n\\end{document}\n",
        encoding="utf-8",
    )
    return subprocess.run(
        ["xelatex", "-interaction=nonstopmode", "-halt-on-error", source.name],
        cwd=directory, env=ENV, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        text=True, encoding="utf-8", errors="replace",
    )


with tempfile.TemporaryDirectory(prefix="wl-config-") as directory:
    result = compile_tex(directory, "valid", r"""
\typeout{WL-DEFAULT: \wlvalue{style/theme},\wlvalue{poster/columns},\wlvalue{beamer/progress},\wlvalue{info/school}}
\wlsetup{info={name={Alice, Bob},id=123,school=University,department=Engineering,
 email={a@example.org},title=Title,subtitle=Sub,date={\today}},
 style={fontset=overleaf,western=times,cjk=fandol,math=xits,theme=dark,
 anonymize=true,draft=true,print=true,verbose=true,links=black},
 report={type=lab,course=CS101,instructor=Teacher,term=Fall},
 beamer={aspectratio=43,progress=false,sectionpage=false,numbering=false},
 poster={size=a1,orientation=landscape,columns=3},
 letter={style=casual,sender=Alice,recipient=Bob},
 thesis={degree=phd,type=proposal,anonymize=true}}
\wlsetup{info={title=Updated},style={theme=print,links=hidden,verbose=false}}
\typeout{WL-VALUES: \wlvalue{info/name};\wlvalue{info/title};\wlvalue{poster/columns};\wlvalue{style/theme};\wlvalue{thesis/degree}}
\makeatletter\typeout{WL-THEME: \wl@color@theme}\makeatother
""")
    assert result.returncode == 0, result.stdout
    for expected in ("WL-DEFAULT: light,2,true,Westlake University", "WL-VALUES: Alice, Bob;Updated;3;print;phd", "WL-THEME: print"):
        assert expected in result.stdout, (expected, result.stdout)
    failures = {
        "unknown_group": r"\wlsetup{unknown={x=y}}",
        "unknown_key": r"\wlsetup{info={unknown=x}}",
        "choice": r"\wlsetup{style={theme=purple}}",
        "boolean": r"\wlsetup{beamer={progress=yes}}",
        "zero": r"\wlsetup{poster={columns=0}}",
        "noninteger": r"\wlsetup{poster={columns=2.5}}",
    }
    for name, setup in failures.items():
        result = compile_tex(directory, name, setup)
        assert result.returncode != 0, name + " unexpectedly succeeded"
        assert ("! LaTeX Error:" in result.stdout or "! Package westlakeu Error:" in result.stdout), (name, result.stdout)
    print("Configuration defaults, values, theme and invalid inputs passed.")
