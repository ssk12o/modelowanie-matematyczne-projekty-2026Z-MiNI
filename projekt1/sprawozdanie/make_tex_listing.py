import sys
from pathlib import Path


def read_text_safe(path: Path) -> str:
    for enc in ("utf-8-sig", "utf-8", "cp1250", "latin-1"):
        try:
            return path.read_text(encoding=enc)
        except UnicodeDecodeError:
            continue
    return path.read_text(encoding="utf-8", errors="replace")


def generate_latex_listing(folder_path: str, output_file: str = "output.txt") -> None:
    folder = Path(folder_path).expanduser().resolve()
    if not folder.is_dir():
        raise FileNotFoundError(f"Podany katalog nie istnieje: {folder}")

    m_files = sorted(
        (p for p in folder.iterdir() if p.is_file() and p.suffix.lower() == ".m"),
        key=lambda p: p.name.lower(),
    )

    if not m_files:
        print(f"Nie znaleziono żadnych plików .m w katalogu: {folder}")
        return

    lines = [
        r"\section{Listing opracowanego oprogramowania}",
        "",
    ]

    for m_file in m_files:
        safe_name = m_file.name.replace("_", r"\_")
        content = read_text_safe(m_file).rstrip()

        lines.append(rf"\subsection*{{\texttt{{{safe_name}}}}}")
        lines.append(r"\begin{lstlisting}[style=matlabstyle]")
        lines.append(content)
        lines.append(r"\end{lstlisting}")
        lines.append("")

    out_path = Path(output_file).resolve()
    out_path.write_text("\n".join(lines), encoding="utf-8")
    print(f"Gotowe! Zapisano {len(m_files)} plików .m do: {out_path}")


if __name__ == "__main__":
    if len(sys.argv) > 1:
        katalog = sys.argv[1]
    else:
        katalog = (
            input("Podaj ścieżkę do katalogu z plikami .m: ")
            .strip()
            .strip('"')
            .strip("'")
        )

    generate_latex_listing(katalog)
