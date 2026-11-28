"""Lettura statica della catena di exec.sh sopra la cartella di destinazione.

Non esegue gli script: cerca soltanto THISLEVEL e MASTER_PDF_MD5 negli
antenati e controlla che ciascuno includa il genitore (vedere run.sh).
"""

import re
from dataclasses import dataclass, field
from pathlib import Path

SOURCE_LINE = re.compile(r"^source\s+\$1/exec\.sh\s+\$\(dirname\s+\$1\)\s*$")
THISLEVEL_RE = re.compile(r"^\s*THISLEVEL=(\d+)\s*$", re.MULTILINE)
MD5_RE = re.compile(r"^\s*MASTER_PDF_MD5=([0-9a-f]{32})\s*$", re.MULTILINE)
SHORT_RE = re.compile(r"^\s*SHORT=(\S+)\s*$", re.MULTILINE)


@dataclass
class SpecContext:
    project: Path
    spec_root: Path
    target: Path
    level: int | None = None              # THISLEVEL della destinazione
    md5: str | None = None
    problems: list[str] = field(default_factory=list)

    @property
    def master_pdf(self) -> Path | None:
        return self.project / f"{self.md5}.pdf" if self.md5 else None

    @property
    def relative(self) -> str:
        return self.target.relative_to(self.project).as_posix()


def first_command(text: str) -> str | None:
    for line in text.splitlines():
        stripped = line.strip()
        if stripped and not stripped.startswith("#"):
            return stripped
    return None


def inspect(project: Path, target: Path) -> SpecContext:
    project = project.resolve()
    target = target.resolve()
    spec_root = project / "spec"
    if target == spec_root or spec_root not in target.parents:
        raise ValueError(f"la destinazione deve essere una cartella dentro {spec_root}")
    context = SpecContext(project, spec_root, target)
    parent_level = None
    directory = target.parent
    while True:
        exec_sh = directory / "exec.sh"
        name = directory.relative_to(project).as_posix()
        if not exec_sh.is_file():
            context.problems.append(f"manca {name}/exec.sh")
        else:
            text = exec_sh.read_text(encoding="utf-8")
            if directory != spec_root and not SOURCE_LINE.match(first_command(text) or ""):
                context.problems.append(
                    f"{name}/exec.sh non inizia con «source $1/exec.sh $(dirname $1)»: "
                    "la catena dei livelli si interrompe"
                )
            if parent_level is None and (m := THISLEVEL_RE.search(text)):
                parent_level = int(m[1])
            if context.md5 is None and (m := MD5_RE.search(text)):
                context.md5 = m[1]
        if directory == spec_root:
            break
        directory = directory.parent
    expected = len(target.relative_to(spec_root).parts)
    if parent_level is None:
        context.problems.append("THISLEVEL non trovato negli exec.sh superiori")
        context.level = expected
    else:
        context.level = parent_level + 1
        if context.level != expected:
            context.problems.append(
                f"THISLEVEL atteso {expected} dalla profondità, ma il genitore indica {parent_level}"
            )
    if context.md5 is None:
        context.problems.append("MASTER_PDF_MD5 non trovato negli exec.sh superiori")
    return context


def existing_short(target: Path) -> str | None:
    exec_sh = target / "exec.sh"
    if exec_sh.is_file() and (m := SHORT_RE.search(exec_sh.read_text(encoding="utf-8"))):
        return m[1]
    return None


def render_header(short: str, level: int, source_note: str) -> str:
    return (
        "# the firt line \"source\" conf is always the same:\n"
        "source $1/exec.sh $(dirname $1)\n"
        "\n"
        f"SHORT={short}\n"
        f"THISLEVEL={level}\n"
        f"LEVEL{level}=$SHORT\n"
        "N=1\n"
        "\n"
        f"# {source_note}\n"
        "# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato\n"
        "# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate\n"
        "# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA\n"
        "# e il commento riporta le pagine stampate e fisiche effettive.\n"
    )
