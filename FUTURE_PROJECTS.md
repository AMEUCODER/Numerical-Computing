# Future Projects Roadmap

A project backlog for growing this repository from introductory Octave/MATLAB coursework into a scientific-computing portfolio. These are suggestions, not projects already implemented.

## 1. Foundations — beginner

- [ ] **Function Plotter** — accept a mathematical expression or function handle, plot it over a configurable interval, and label axes clearly.
- [ ] **2D/3D Plot Gallery** — demonstrate `plot`, `subplot`, `plot3`, `mesh`, `surf`, and contour visualizations with documented examples.
- [ ] **Matrix Calculator** — implement and compare common matrix operations, including transpose, determinant, inverse, rank, and matrix norms.
- [ ] **Statistics Explorer** — calculate mean, median, variance, standard deviation, and visualize distributions from sample datasets.
- [ ] **Curve Fitting Tool** — compare linear and polynomial least-squares fits and plot residuals.

## 2. Numerical methods — intermediate

- [ ] **Root-Finding Toolkit** — implement bisection, Newton-Raphson, and secant methods; compare convergence and iteration counts.
- [ ] **Linear Systems Solver** — implement Gaussian elimination and LU decomposition, with pivoting and residual checks.
- [ ] **Numerical Integration Lab** — compare rectangle, trapezoidal, and Simpson's rules against known analytical integrals.
- [ ] **Interpolation Workbench** — implement Lagrange and Newton interpolation and visualize approximation error.
- [ ] **Numerical Differentiation** — compare finite-difference formulas and study how step size affects error.
- [ ] **ODE Solver Comparison** — implement Euler and Runge-Kutta methods and compare their accuracy with reference solutions.

## 3. Scientific computing and simulation — advanced

- [ ] **Projectile Motion Simulator** — model trajectories with configurable initial conditions, gravity, and optional drag.
- [ ] **Mass-Spring-Damper Simulation** — simulate a second-order mechanical system and visualize displacement, velocity, and phase space.
- [ ] **Pendulum Simulation** — compare the small-angle approximation with the nonlinear model.
- [ ] **Heat Diffusion Model** — solve a one-dimensional heat equation numerically and animate the temperature distribution.
- [ ] **Electrical Circuit Analysis** — solve basic DC networks and simulate simple RC/RL transient responses.
- [ ] **Monte Carlo Experiments** — estimate numerical quantities using random sampling and study convergence.

## 4. Data analysis and engineering visualization

- [ ] **CSV Data Analysis Toolkit** — load tabular measurements, clean missing values, calculate descriptive statistics, and export plots.
- [ ] **Sensor Data Analyzer** — analyze time-series data, detect peaks, smooth noisy signals, and compare raw versus processed signals.
- [ ] **Engineering Dashboard** — produce a reusable set of plots for an experiment: time series, scatter plot, histogram, and summary statistics.
- [ ] **3D Surface and Contour Explorer** — visualize scalar fields and compare surface, mesh, and contour representations.

## Suggested implementation standard

For each substantial project:

1. Add a dedicated folder under `projects/` (create it when the first project is started).
2. Include a `README.md` describing the problem, mathematical model, assumptions, method, and how to run it.
3. Keep reusable functions separate from the main script.
4. Include sample input data when licensing permits, or generate reproducible sample data.
5. Add plots or screenshots of expected output.
6. Validate results against an analytical solution, a trusted reference, or a documented test case.
7. State whether the project was tested in GNU Octave, MATLAB, or both.

## Recommended first three projects

1. **Function Plotter** — builds directly on the plotting exercises already in TP1 and TP2.
2. **Root-Finding Toolkit** — introduces numerical algorithms with clear, testable outputs.
3. **Projectile Motion Simulator** — combines mathematical modeling, numerical computation, and engineering visualization.
