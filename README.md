# Numerical Computing

A collection of university practical assignments, course notes, MATLAB/ GNU Octave scripts, and numerical-computing resources.

The current material is primarily introductory: MATLAB/Octave syntax, variables, vectors and matrices, mathematical functions, plotting, and basic 2D/3D visualization.

## Repository structure

```text
Numerical-Computing/
├── FUTURE_PROJECTS.md          # Backlog of planned projects
└── University-TPs/
    ├── TP01/
    │   ├── scripts/            # EX1.m to EX5.m
    │   └── resources/          # TP1 handouts and reference PDFs
    ├── TP02/
    │   ├── scripts/            # EX1.m to EX6.m
    │   └── resources/          # TP2 handouts and supporting documents
    └── course-notes/           # GNU Octave course guide (Markdown and PDF)
```

## Requirements

- [GNU Octave](https://octave.org/) is the primary free environment.
- MATLAB can also be used where available.
- Some scripts may require small adjustments between Octave and MATLAB. The `.m` extension is shared, but compatibility is not guaranteed for every function or syntax feature.

## Running a script

1. Open GNU Octave or MATLAB.
2. Set the current working directory to the relevant `scripts/` folder, or add that folder to the path.
3. Run a script by its filename without the extension. For example:

```matlab
EX1
```

Run each exercise from its own TP folder because filenames such as `EX1.m` are reused in different assignments.

## Notes

- Original exercise filenames and source documents have been retained to preserve their relationship to the supplied coursework.
- The supplied scripts have been organized, not comprehensively debugged or rewritten. Check each script in your Octave/MATLAB version before relying on its output.
- Add new practical assignments under `University-TPs/` using the same `TPxx/scripts/` and `TPxx/resources/` pattern.

## Planned development

See [FUTURE_PROJECTS.md](FUTURE_PROJECTS.md) for a suggested progression from numerical-method exercises to complete scientific-computing and engineering-simulation projects.

## To do

- [ ] Add a short README per TP describing each exercise (EX1 to EX5 / EX6)
- [ ] Add output screenshots of the plots for each TP
- [ ] Add TP03 once it is done
- [ ] Add a numerical methods folder: bisection and Newton-Raphson
- [ ] Add numerical integration scripts (trapezoid and Simpson)
- [ ] Add linear system solving scripts (Gauss elimination)
- [ ] Port two scripts to Python (NumPy and Matplotlib) and compare the results
- [ ] Start the first project from [FUTURE_PROJECTS.md](FUTURE_PROJECTS.md) (Function Plotter)
- [ ] Check you may publish the TP PDFs, then decide whether to make the repo public
- [ ] Note in each script whether it was tested in Octave, MATLAB or both
