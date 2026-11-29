# Numerical Computing

A collection of university practical assignments, course notes, MATLAB/ GNU Octave scripts, and numerical-computing resources.

The current material is primarily introductory: MATLAB/Octave syntax, variables, vectors and matrices, mathematical functions, plotting, and basic 2D/3D visualization.

## Repository structure

```text
numerical-computing/
├── assignments/
│   ├── TP01/
│   │   ├── scripts/       # Exercise scripts for practical work 1
│   │   └── resources/     # TP1 handouts and reference PDFs
│   └── TP02/
│       ├── scripts/       # Exercise scripts for practical work 2
│       └── resources/     # TP2 handouts and supporting documents
├── course-notes/          # Structured GNU Octave course notes
├── experiments/           # Scratch work and standalone experiments
├── references/            # General course/reference material
└── visualization/         # Plotting references and visual examples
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
- `experiments/test01.m` is kept separate from the submitted TP exercises because it appears to be exploratory work.
- The supplied scripts have been organized, not comprehensively debugged or rewritten. Check each script in your Octave/MATLAB version before relying on its output.
- Add new practical assignments under `assignments/` using the same `TPxx/scripts/` and `TPxx/resources/` pattern.

## Planned development

See [FUTURE_PROJECTS.md](FUTURE_PROJECTS.md) for a suggested progression from numerical-method exercises to complete scientific-computing and engineering-simulation projects.
