# Internship reports: editing and compiling

## 1. Install (once)

Open a terminal in this folder and run:

```bash
./setup.sh
```

It installs LaTeX, biber and the packages these reports use (roughly 1-2 GB on Ubuntu, more on macOS).

- **Ubuntu / Debian / Fedora / Arch:** it will ask for your password.
- **macOS:** install [Homebrew](https://brew.sh) first.
- **Windows:** run `wsl --install` in PowerShell as administrator, restart, open **Ubuntu**, go to this folder and run `./setup.sh` there.

## 2. Compile

```bash
./build.sh                 # all four reports
./build.sh Shridattha      # only one: Shridattha, Vipul, Shreevathsa or Sathvik
```

Each PDF is saved in the report's own folder and in `Final_Reports/`.
If there is a LaTeX error, the error is printed and the old PDF is left untouched.

## 3. Edit

Open the folder in any editor (VS Code works well). Inside `InternshipReport_<Name>/`:

| To change | Edit |
|---|---|
| Name, USN, guide, examiner, title, QR link | `InternshipReport.tex` |
| Chapter 1, Profile of the Organization | `Chapter1/chapter1-Profile.tex` |
| Chapter 2, Activities of the Department | `Chapter2/chapter2-Activity.tex` |
| Chapter 3, Tasks Performed | `Chapter3/chapter3-Task.tex` |
| Chapter 4, Reflections | `Chapter4/chapter4-Reflection.tex` |
| Acknowledgements, summary, certificates | `CoverPages/` |
| References | `AuxFiles/ProjectBib.bib` |
| Abbreviations | `AuxFiles/Glossaries.tex` |
| Images | `Figures/` |

Save, then run `./build.sh <Name>` again. Use `build.sh` rather than your editor's
build button: it also runs the bibliography and abbreviations steps.
