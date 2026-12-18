#!/usr/bin/env bash
# Compiles the reports.
#   ./build.sh               all reports
#   ./build.sh Vipul         just one (Shridattha, Vipul, Shreevathsa or Sathvik)
# The PDF is saved in the report's folder and copied to Final_Reports/.
# If a report has an error, its existing PDF is left as it was.
ROOT="$(cd "$(dirname "$0")" && pwd)"
[ -d /Library/TeX/texbin ] && export PATH="/Library/TeX/texbin:$PATH"
if [ $# -eq 0 ]; then
    set --
    for d in "$ROOT"/InternshipReport_*/; do d="${d%/}"; set -- "$@" "${d##*InternshipReport_}"; done
fi
failed=0
for name in "$@"; do
    src="$ROOT/InternshipReport_$name"
    if [ ! -f "$src/InternshipReport.tex" ]; then echo "$name: no folder called InternshipReport_$name"; failed=1; continue; fi
    printf '%-12s compiling... ' "$name"
    tmp="$(mktemp -d)"
    cp -R "$src/." "$tmp/"
    ( cd "$tmp"
      f=InternshipReport
      rm -f $f.{pdf,aux,bbl,bcf,blg,glo,gls,glg,ist,toc,lof,lot,out,run.xml,log}
      tex() { pdflatex -interaction=nonstopmode $f.tex >/dev/null 2>&1; }
      gloss() { [ -f $f.glo ] && makeindex -q -s $f.ist -t $f.glg -o $f.gls $f.glo >/dev/null 2>&1; }
      tex
      if grep -qE '^[^%]*backend=bibtex' $f.tex; then bibtex $f >/dev/null 2>&1
      else biber $f >biber.out 2>&1 || { echo "biber failed:"; tail -5 biber.out; exit 1; }; fi
      gloss; tex; gloss; tex; tex; tex
      if [ ! -f $f.pdf ] || grep -qE '^!' $f.log; then
          echo "FAILED"; grep -A4 -m3 -E '^!' $f.log 2>/dev/null; exit 1
      fi )
    if [ $? -eq 0 ]; then
        cp "$tmp/InternshipReport.pdf" "$src/InternshipReport.pdf"
        mkdir -p "$ROOT/Final_Reports"
        cp "$tmp/InternshipReport.pdf" "$ROOT/Final_Reports/InternshipReport_$name.pdf"
        echo "done  ->  Final_Reports/InternshipReport_$name.pdf"
    else failed=1; fi
    rm -rf "$tmp"
done
exit $failed
