#!/usr/bin/env bash
# Installs everything needed to compile the internship reports. Run once:  ./setup.sh
# Works on Ubuntu/Debian (including WSL on Windows), Fedora, Arch and macOS.
set -e
SUDO=""; [ "$(id -u)" -ne 0 ] && [ "$(uname)" != "Darwin" ] && SUDO="sudo"

if [ "$(uname)" = "Darwin" ]; then
    if ! command -v brew >/dev/null; then
        echo "Homebrew is required. Install it from https://brew.sh and run this script again."; exit 1
    fi
    brew install --cask mactex-no-gui
    export PATH="/Library/TeX/texbin:$PATH"
elif command -v apt-get >/dev/null; then
    $SUDO apt-get update
    $SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        texlive-latex-base texlive-latex-recommended texlive-latex-extra \
        texlive-fonts-recommended texlive-pictures texlive-science \
        texlive-bibtex-extra texlive-plain-generic lmodern biber
elif command -v dnf >/dev/null; then
    $SUDO dnf install -y texlive-scheme-full biber
elif command -v pacman >/dev/null; then
    $SUDO pacman -S --needed texlive-meta biber
else
    echo "Unknown system. Install a full TeX Live (with biber) from https://tug.org/texlive/"; exit 1
fi

if command -v code >/dev/null && [ "$(id -u)" -ne 0 ]; then
    code --install-extension James-Yu.latex-workshop || echo "Could not add the VS Code extension (optional)."
fi

echo; missing=0
for t in pdflatex bibtex biber makeindex; do
    if command -v $t >/dev/null; then echo "  ok       $t"; else echo "  MISSING  $t"; missing=1; fi
done
for p in placeins.sty needspace.sty microtype.sty qrcode.sty tcolorbox.sty glossaries.sty biblatex.sty ieee.bbx tikz.sty; do
    if kpsewhich $p >/dev/null; then echo "  ok       $p"; else echo "  MISSING  $p"; missing=1; fi
done
echo
if [ $missing = 0 ]; then echo "All set. Compile with:  ./build.sh"
else echo "Some things are missing (see above). On macOS, open a new terminal and try again."; exit 1; fi
