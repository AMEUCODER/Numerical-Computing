# GNU Octave: Complete Course Guide (ISET, 1st Year IT)

A full reference for the Octave part of the first-year IT module: from the very first command to plots, functions, linear algebra, polynomials and numerical methods. Every section has short, runnable examples.

> Octave is largely compatible with MATLAB. Almost everything here works in both.

---

## Table of Contents

1. [Introduction and Installation](#1-introduction-and-installation)
2. [The Environment and Basic Commands](#2-the-environment-and-basic-commands)
3. [Variables and Data Types](#3-variables-and-data-types)
4. [Operators](#4-operators)
5. [Vectors and Matrices](#5-vectors-and-matrices)
6. [Matrix Operations and Linear Algebra](#6-matrix-operations-and-linear-algebra)
7. [Built-in Mathematical Functions](#7-built-in-mathematical-functions)
8. [Strings](#8-strings)
9. [Input and Output](#9-input-and-output)
10. [Control Structures](#10-control-structures)
11. [Scripts and Functions](#11-scripts-and-functions)
12. [Cell Arrays and Structures](#12-cell-arrays-and-structures)
13. [2D and 3D Plotting](#13-2d-and-3d-plotting)
14. [Polynomials](#14-polynomials)
15. [Numerical Methods](#15-numerical-methods)
16. [Files: Saving and Loading Data](#16-files-saving-and-loading-data)
17. [Error Handling and Debugging](#17-error-handling-and-debugging)
18. [Practice Exercises](#18-practice-exercises)
19. [Cheat Sheet](#19-cheat-sheet)
20. [Common Mistakes](#20-common-mistakes)

---

## 1. Introduction and Installation

**GNU Octave** is a free, open-source, high-level language for numerical computation. It is used for:

- Matrix calculations and linear algebra
- Solving equations and numerical analysis
- Data analysis and visualization
- Prototyping algorithms

### Installation

| System  | How                                                        |
|---------|------------------------------------------------------------|
| Windows | Download the installer from <https://octave.org/download>  |
| Linux   | `sudo apt install octave` (Debian/Ubuntu)                  |
| macOS   | `brew install octave`                                      |
| Online  | Octave Online (<https://octave-online.net>), no install    |

### Ways to run code

- **Interactive**: type commands in the Command Window and press Enter.
- **Script file**: write commands in a `.m` file, then run it by typing its name.
- **Terminal**: `octave myscript.m`

### Comments

```octave
% This is a comment (MATLAB style)
# This is also a comment (Octave style)
x = 5;   % inline comment
```

Block comments:

```octave
%{
This is a
multi-line comment
%}
```

---

## 2. The Environment and Basic Commands

| Command        | Purpose                                      |
|----------------|----------------------------------------------|
| `help sin`     | Show help for a function                     |
| `doc sin`      | Open full documentation                      |
| `lookfor word` | Search help text for a keyword               |
| `clc`          | Clear the Command Window                     |
| `clear`        | Delete all variables                         |
| `clear x y`    | Delete only `x` and `y`                      |
| `close all`    | Close all figure windows                     |
| `who`          | List variables                               |
| `whos`         | List variables with size and type            |
| `pwd`          | Show current directory                       |
| `cd folder`    | Change directory                             |
| `ls` / `dir`   | List files                                   |
| `exist('x')`   | Check whether `x` exists                     |
| `quit` / `exit`| Leave Octave                                 |

### Semicolon and display

```octave
a = 5        % prints: a = 5
b = 7;       % semicolon hides the output
```

### Output format

```octave
pi                % 3.1416
format long
pi                % 3.141592653589793
format short      % back to default
```

### Useful shortcuts

- Up/Down arrows: browse command history
- `Ctrl + C`: interrupt a running program
- `...` at the end of a line: continue the command on the next line

```octave
total = 1 + 2 + 3 + ...
        4 + 5;
```

---

## 3. Variables and Data Types

### Creating variables

No declaration is needed. The type is chosen automatically.

```octave
x = 10;
name = 'Ahmed';
y = 3.14;
z = 2 + 3i;
```

**Naming rules:** letters, digits and underscores; must start with a letter; case-sensitive (`A` and `a` differ). Avoid names of built-in functions (`sum`, `max`, `pi`, `i`...).

### Predefined constants

| Constant       | Meaning                      |
|----------------|------------------------------|
| `pi`           | 3.14159...                   |
| `e`            | Euler's number 2.71828...    |
| `i`, `j`, `1i` | Imaginary unit               |
| `Inf`          | Infinity                     |
| `NaN`          | Not a Number (e.g. `0/0`)    |
| `eps`          | Machine precision            |
| `ans`          | Result of the last unassigned expression |
| `true`, `false`| Logical values (1 and 0)     |

### Main data types

| Type       | Example                     | Notes                         |
|------------|-----------------------------|-------------------------------|
| `double`   | `x = 3.5`                   | Default numeric type          |
| `single`   | `single(3.5)`               | 32-bit float                  |
| `int8`, `int16`, `int32`, `int64` | `int8(100)` | Signed integers     |
| `uint8`, ... | `uint8(200)`              | Unsigned integers             |
| `logical`  | `true`, `5 > 3`             | Boolean                       |
| `char`     | `'hello'`                   | Character array (string)      |
| `cell`     | `{1, 'a', [1 2 3]}`         | Mixed-type container          |
| `struct`   | `s.name = 'Ali'`            | Named fields                  |
| function handle | `@sin`                 | Reference to a function       |

### Checking and converting types

```octave
class(5)              % double
class('a')            % char
class(true)           % logical
isnumeric(5)          % 1
ischar('abc')         % 1
islogical(true)       % 1
double('A')           % 65 (ASCII code)
char(66)              % B
int8(200)             % 127 (saturates at the maximum)
```

---

## 4. Operators

### Arithmetic

| Operator | Meaning        | Example        |
|----------|----------------|----------------|
| `+`      | Addition       | `3 + 2` gives 5 |
| `-`      | Subtraction    | `3 - 2` gives 1 |
| `*`      | Multiplication (matrix product for matrices) | `3 * 2` |
| `/`      | Division       | `6 / 3` gives 2 |
| `^`      | Power (matrix power for matrices) | `2 ^ 3` gives 8 |
| `\`      | Left division (solves linear systems) | `A \ b` |

### Element-wise operators (with a dot)

Used to operate on each element separately.

| Operator | Meaning                  |
|----------|--------------------------|
| `.*`     | Element-wise multiplication |
| `./`     | Element-wise division    |
| `.^`     | Element-wise power       |

```octave
a = [1 2 3];
b = [4 5 6];
a .* b     % [4 10 18]
a ./ b     % [0.25 0.4 0.5]
a .^ 2     % [1 4 9]
a * b      % ERROR (dimensions do not match for matrix product)
a * b'     % 32 (dot product)
```

### Relational (return logical values)

| Operator | Meaning            |
|----------|--------------------|
| `==`     | Equal              |
| `~=` or `!=` | Not equal      |
| `<`, `>` | Less, greater      |
| `<=`, `>=` | Less or equal, greater or equal |

### Logical

| Operator      | Meaning                        |
|---------------|--------------------------------|
| `&`           | Element-wise AND               |
| `\|`          | Element-wise OR                |
| `~` or `!`    | NOT                            |
| `&&`          | Short-circuit AND (scalars)    |
| `\|\|`        | Short-circuit OR (scalars)     |
| `xor(a,b)`    | Exclusive OR                   |

```octave
(5 > 3) && (2 > 1)     % 1
x = [1 5 8 2];
x > 3                  % [0 1 1 0]
any(x > 7)             % 1 (at least one true)
all(x > 0)             % 1 (all true)
```

### Operator precedence (highest to lowest)

1. Parentheses `()`
2. Transpose `'`, power `^`, `.^`
3. Unary plus/minus, NOT `~`
4. `*`, `/`, `\`, `.*`, `./`
5. `+`, `-`
6. Colon `:`
7. Relational `<`, `>`, `==`, ...
8. `&`
9. `|`
10. `&&`
11. `||`

### Increment shortcuts (Octave only)

```octave
x = 5;
x += 2;    % x = x + 2
x -= 1;
x *= 3;
x /= 2;
x++;       % x = x + 1
```

---

## 5. Vectors and Matrices

In Octave, everything is a matrix. A scalar is a 1x1 matrix.

### Creating vectors

```octave
row = [1 2 3 4]          % row vector (1x4); commas also work: [1, 2, 3, 4]
col = [1; 2; 3; 4]       % column vector (4x1)
```

### The colon operator and linspace

```octave
1:5            % [1 2 3 4 5]
0:2:10         % [0 2 4 6 8 10]     start:step:stop
10:-3:0        % [10 7 4 1]
linspace(0, 1, 5)   % 5 evenly spaced points: [0 0.25 0.5 0.75 1]
logspace(0, 2, 3)   % [1 10 100]
```

### Creating matrices

```octave
A = [1 2 3; 4 5 6; 7 8 9]     % 3x3 matrix, semicolon separates rows
```

### Special matrices

| Function         | Result                                  |
|------------------|-----------------------------------------|
| `zeros(m,n)`     | m x n matrix of zeros                   |
| `ones(m,n)`      | m x n matrix of ones                    |
| `eye(n)`         | n x n identity matrix                   |
| `rand(m,n)`      | Uniform random numbers in (0,1)         |
| `randn(m,n)`     | Normally distributed random numbers     |
| `randi(10,m,n)`  | Random integers from 1 to 10            |
| `diag([1 2 3])`  | Diagonal matrix                         |
| `magic(n)`       | Magic square                            |
| `repmat(A,m,n)`  | Repeat matrix A m x n times             |

### Size functions

```octave
A = [1 2 3; 4 5 6];
size(A)        % [2 3]
size(A, 1)     % 2 (rows)
size(A, 2)     % 3 (columns)
length(A)      % 3 (largest dimension)
numel(A)       % 6 (number of elements)
rows(A)        % 2
columns(A)     % 3
isempty([])    % 1
```

### Indexing (starts at 1, not 0)

```octave
v = [10 20 30 40 50];
v(1)         % 10
v(end)       % 50 (last element)
v(2:4)       % [20 30 40]
v([1 5])     % [10 50]
v(end:-1:1)  % reversed: [50 40 30 20 10]

A = [1 2 3; 4 5 6; 7 8 9];
A(2,3)       % 6 (row 2, column 3)
A(2,:)       % entire 2nd row: [4 5 6]
A(:,1)       % entire 1st column: [1;4;7]
A(1:2,2:3)   % submatrix [2 3; 5 6]
A(:)         % all elements as one column
A(end,end)   % 9
```

### Modifying matrices

```octave
v(2) = 99;              % change one element
A(2,:) = [0 0 0];       % replace a row
A(:,2) = [];            % delete 2nd column
v(v > 50) = 0;          % logical indexing: set all elements > 50 to zero
v(end+1) = 7;           % append an element
```

### Concatenation

```octave
a = [1 2 3];
b = [4 5 6];
[a b]       % horizontal: [1 2 3 4 5 6]
[a; b]      % vertical:   [1 2 3; 4 5 6]
horzcat(a,b)
vertcat(a,b)
```

### Reshaping and rearranging

```octave
reshape(1:6, 2, 3)   % [1 3 5; 2 4 6]
A'                   % transpose
fliplr(v)            % flip left-right
flipud(A)            % flip up-down
sort(v)              % ascending
sort(v, 'descend')   % descending
circshift(v, 1)      % circular shift
```

### Finding elements

```octave
v = [3 8 1 8 5];
find(v == 8)        % [2 4] (indices)
find(v > 2, 1)      % first index where v > 2
[m, idx] = max(v)   % m = 8, idx = 2
[m, idx] = min(v)   % m = 1, idx = 3
```

---

## 6. Matrix Operations and Linear Algebra

```octave
A = [2 1; 1 3];
B = [1 2; 3 4];
```

| Operation                | Command               |
|--------------------------|-----------------------|
| Addition / subtraction   | `A + B`, `A - B`      |
| Matrix product           | `A * B`               |
| Element-wise product     | `A .* B`              |
| Transpose                | `A'` or `transpose(A)`|
| Determinant              | `det(A)`              |
| Inverse                  | `inv(A)`              |
| Rank                     | `rank(A)`             |
| Trace                    | `trace(A)`            |
| Matrix power             | `A^2`                 |
| Norm                     | `norm(A)`, `norm(v)`  |
| Eigenvalues              | `eig(A)`              |
| Eigenvectors and values  | `[V, D] = eig(A)`     |
| Triangular parts         | `triu(A)`, `tril(A)`  |
| LU decomposition         | `[L, U, P] = lu(A)`   |
| QR decomposition         | `[Q, R] = qr(A)`      |
| Cholesky                 | `chol(A)`             |
| Dot product              | `dot(u, v)`           |
| Cross product (3D)       | `cross(u, v)`         |
| Condition number         | `cond(A)`             |

A matrix is invertible only if `det(A) ~= 0`.

### Solving linear systems: Ax = b

Example:

```
2x +  y = 5
 x + 3y = 10
```

```octave
A = [2 1; 1 3];
b = [5; 10];

x = A \ b            % recommended: solves directly
x = inv(A) * b       % works but less accurate and slower
```

Check the result:

```octave
A * x - b            % should be close to zero
```

The size of `A` must match `b`. If `A` is singular (`det(A) = 0`), the system has no unique solution and Octave prints a warning.

---

## 7. Built-in Mathematical Functions

Most functions apply element-wise to vectors and matrices.

### Basic

| Function          | Meaning                              |
|-------------------|--------------------------------------|
| `abs(x)`          | Absolute value                       |
| `sqrt(x)`         | Square root                          |
| `exp(x)`          | e to the power x                     |
| `log(x)`          | Natural logarithm                    |
| `log10(x)`, `log2(x)` | Base 10 and base 2 logarithms    |
| `power(a,b)`      | a^b                                  |
| `sign(x)`         | -1, 0 or 1                           |
| `factorial(n)`    | n!                                   |
| `nchoosek(n,k)`   | Binomial coefficient                 |
| `gamma(x)`        | Gamma function                       |

### Trigonometric (angles in radians)

```octave
sin(pi/2)      % 1
cos(0)         % 1
tan(pi/4)      % 1
asin(1)        % pi/2
acos(0)
atan(1)
atan2(y, x)
sinh(x), cosh(x), tanh(x)

sind(90)       % degrees version: 1
cosd(60)
deg2rad(180)   % pi
rad2deg(pi)    % 180
```

### Rounding and remainders

| Function     | Behaviour                        | `x = 2.7` | `x = -2.7` |
|--------------|----------------------------------|-----------|------------|
| `round(x)`   | Nearest integer                  | 3         | -3         |
| `floor(x)`   | Toward minus infinity            | 2         | -3         |
| `ceil(x)`    | Toward plus infinity             | 3         | -2         |
| `fix(x)`     | Toward zero                      | 2         | -2         |

```octave
mod(10, 3)     % 1   (result has the sign of the divisor)
rem(10, 3)     % 1   (result has the sign of the dividend)
mod(-7, 3)     % 2
rem(-7, 3)     % -1
gcd(12, 18)    % 6
lcm(4, 6)      % 12
isprime(7)     % 1
primes(20)     % [2 3 5 7 11 13 17 19]
factor(60)     % [2 2 3 5]
```

### Complex numbers

```octave
z = 3 + 4i;
real(z)    % 3
imag(z)    % 4
abs(z)     % 5
angle(z)   % 0.9273
conj(z)    % 3 - 4i
```

### Statistics and aggregation

For a matrix, these work column by column by default. Add a dimension argument to change that.

| Function        | Meaning                     |
|-----------------|-----------------------------|
| `sum(v)`        | Sum                         |
| `prod(v)`       | Product                     |
| `cumsum(v)`     | Cumulative sum              |
| `cumprod(v)`    | Cumulative product          |
| `mean(v)`       | Average                     |
| `median(v)`     | Median                      |
| `mode(v)`       | Most frequent value         |
| `std(v)`        | Standard deviation          |
| `var(v)`        | Variance                    |
| `max(v)`, `min(v)` | Maximum and minimum      |
| `range(v)`      | max - min                   |
| `diff(v)`       | Differences between consecutive elements |
| `unique(v)`     | Sorted unique values        |

```octave
A = [1 2; 3 4];
sum(A)         % [4 6]    (per column)
sum(A, 2)      % [3; 7]   (per row)
sum(A(:))      % 10       (all elements)
max(A, [], 2)  % max of each row
```

### Random numbers

```octave
rand()            % one number in (0,1)
rand(3)           % 3x3 matrix
randi([1 6], 1, 10)  % 10 dice rolls
randperm(5)       % random permutation of 1..5
rand('seed', 42)  % reproducible results
```

---

## 8. Strings

Strings are character arrays. Both `'single'` and `"double"` quotes work in Octave.

```octave
s = 'Hello';
t = "World";
length(s)         % 5
s(1)              % 'H'
s(end:-1:1)       % 'olleH' (reverse)
```

| Function              | Purpose                           |
|-----------------------|-----------------------------------|
| `[s ' ' t]`           | Concatenate                       |
| `strcat(s, t)`        | Concatenate (removes trailing spaces of char args) |
| `upper(s)`, `lower(s)`| Change case                       |
| `strtrim(s)`          | Remove leading/trailing spaces    |
| `strrep(s, 'l', 'L')` | Replace substring                 |
| `strfind(s, 'll')`    | Find substring positions          |
| `strcmp(a, b)`        | Compare (case-sensitive)          |
| `strcmpi(a, b)`       | Compare (case-insensitive)        |
| `strsplit(s, ',')`    | Split into a cell array           |
| `strjoin(c, '-')`     | Join a cell array                 |
| `num2str(3.14)`       | Number to string                  |
| `str2num('42')`       | String to number                  |
| `str2double('3.5')`   | String to number (safer)          |
| `int2str(3.7)`        | Rounded integer as string         |
| `sprintf(fmt, ...)`   | Formatted string                  |
| `regexprep(s, pat, rep)` | Regex replace                  |
| `fliplr(s)`           | Reverse                           |
| `isspace(s)`, `isalpha(s)`, `isdigit(s)` | Character tests |

```octave
name = 'Sami';
age = 19;
msg = ['My name is ' name ' and I am ' num2str(age)]
```

Never compare strings with `==` unless they have equal length; use `strcmp`.

---

## 9. Input and Output

### Displaying

```octave
disp('Hello')             % prints text
disp(42)
x = 3.14159;
disp(['x = ', num2str(x)])
printf('x = %f\n', x)     % C-style formatting
fprintf('x = %.2f\n', x)  % x = 3.14
```

### Format specifiers

| Specifier | Meaning                     |
|-----------|-----------------------------|
| `%d`      | Integer                     |
| `%f`      | Floating point              |
| `%.3f`    | 3 decimal places            |
| `%e`      | Scientific notation         |
| `%g`      | Shorter of `%f` or `%e`     |
| `%s`      | String                      |
| `%c`      | Single character            |
| `%5d`     | Integer in a field of width 5 |
| `\n`      | New line                    |
| `\t`      | Tab                         |
| `%%`      | A literal percent sign      |

```octave
fprintf('%s is %d years old\n', 'Sami', 19);
fprintf('%d ', [1 2 3]); fprintf('\n');     % 1 2 3
```

### Reading user input

```octave
n = input('Enter a number: ');          % numeric input
name = input('Your name: ', 's');       % text input
pause                                   % wait for a key
pause(2)                                % wait 2 seconds
```

---

## 10. Control Structures

### if / elseif / else

```octave
x = 15;
if x > 20
    disp('Big');
elseif x > 10
    disp('Medium');
else
    disp('Small');
end
```

`end` can be replaced by `endif`, `endfor`, `endwhile`, etc. in Octave.

### switch

```octave
day = 3;
switch day
    case 1
        disp('Monday');
    case {6, 7}
        disp('Weekend');
    case 3
        disp('Wednesday');
    otherwise
        disp('Other day');
end
```

For strings, use `switch lower(cmd)` with `case 'start'`.

### for loop

```octave
for i = 1:5
    fprintf('i = %d\n', i);
end

for k = 10:-2:0          % custom step
    disp(k);
end

for v = [3 7 9]          % loop over vector elements
    disp(v);
end
```

Looping over the columns of a matrix:

```octave
A = [1 2 3; 4 5 6];
for col = A
    disp(col');
end
```

### while loop

```octave
n = 1;
while n < 100
    n = n * 2;
end
disp(n)      % 128
```

### do ... until (Octave only)

```octave
i = 0;
do
    i++;
until i >= 5
```

### break and continue

```octave
for i = 1:10
    if mod(i, 2) == 0
        continue;       % skip even numbers
    end
    if i > 7
        break;          % stop the loop
    end
    disp(i);
end
```

### Classic examples

**Factorial:**

```octave
n = 5; f = 1;
for k = 1:n
    f = f * k;
end
disp(f)      % 120
```

**Prime test:**

```octave
n = 29; prime = true;
for d = 2:floor(sqrt(n))
    if mod(n, d) == 0
        prime = false; break;
    end
end
disp(prime)
```

**Fibonacci:**

```octave
F = zeros(1, 10); F(1) = 1; F(2) = 1;
for k = 3:10
    F(k) = F(k-1) + F(k-2);
end
disp(F)
```

### Vectorization tip

Loops are slower than vectorized code.

```octave
% Slow
s = 0;
for i = 1:1000
    s = s + i^2;
end

% Fast
s = sum((1:1000).^2);
```

---

## 11. Scripts and Functions

### Script files

A script is a `.m` file containing commands. It shares the workspace with the Command Window.

`myscript.m`:

```octave
clear; clc;
x = linspace(0, 2*pi, 100);
plot(x, sin(x));
```

Run it by typing `myscript` (the file must be in the current directory or on the path).

### Function files

A function goes in its own file, and **the file name must match the function name**.

`carre.m`:

```octave
function y = carre(x)
    y = x .^ 2;
end
```

Call it: `carre(4)` returns 16.

### Multiple inputs and outputs

`stats.m`:

```octave
function [moy, ecart] = stats(v)
    moy = mean(v);
    ecart = std(v);
end
```

```octave
[m, s] = stats([2 4 6 8]);
```

### Useful function features

```octave
function r = puissance(x, n)
    if nargin < 2        % number of input arguments
        n = 2;           % default value
    end
    r = x ^ n;
end
```

| Item          | Meaning                                 |
|---------------|-----------------------------------------|
| `nargin`      | Number of inputs actually passed        |
| `nargout`     | Number of outputs requested             |
| `return`      | Exit the function early                 |
| `error('msg')`| Stop with an error message              |
| `exist('f')`  | Test whether a function or variable exists |

Variables inside a function are **local**: they do not exist outside it.

### Functions inside a script file (Octave)

In Octave you may define functions in a script file if the script starts with `1;` before the definitions:

```octave
1;
function y = double_it(x)
    y = 2 * x;
end
disp(double_it(5))
```

### Anonymous functions and function handles

```octave
f = @(x) x.^2 + 3*x - 1;
f(2)                       % 9
g = @(x, y) x + y;
g(3, 4)                    % 7

h = @sin;                  % handle to an existing function
h(pi/2)                    % 1
```

Passing functions as arguments:

```octave
quad(@(x) x.^2, 0, 3)      % integral of x^2 from 0 to 3 = 9
```

### arrayfun and cellfun

```octave
arrayfun(@(x) x^2, [1 2 3])                   % [1 4 9]
cellfun(@length, {'ab', 'cde', 'f'})          % [2 3 1]
cellfun(@upper, {'ab','cd'}, 'UniformOutput', false)
```

### Recursion

```octave
function r = fact(n)
    if n <= 1
        r = 1;
    else
        r = n * fact(n - 1);
    end
end
```

---

## 12. Cell Arrays and Structures

### Cell arrays (containers of mixed types)

```octave
c = {1, 'hello', [1 2 3]};
c{2}          % 'hello'  (curly braces: get the content)
c(2)          % {'hello'} (parentheses: get a sub-cell)
c{3}(2)       % 2
c{end+1} = 99;
numel(c)      % 4
```

### Structures

```octave
student.name = 'Amel';
student.age = 19;
student.grades = [14 16 12];

student.name
mean(student.grades)

student.city = 'Sfax';                 % add a field
fieldnames(student)                    % list fields
isfield(student, 'age')                % 1
student = rmfield(student, 'city');    % remove a field
```

Array of structures:

```octave
s(1).name = 'Ali';  s(1).mark = 15;
s(2).name = 'Sara'; s(2).mark = 17;
for k = 1:numel(s)
    printf('%s: %d\n', s(k).name, s(k).mark);
end
```

---

## 13. 2D and 3D Plotting

### Basic 2D plot

```octave
x = linspace(0, 2*pi, 200);
y = sin(x);
plot(x, y);
xlabel('x');
ylabel('sin(x)');
title('Sine wave');
grid on;
```

### Line styles, markers, colors

Format string: `[color][marker][line]`, e.g. `'r--'`, `'bo-'`, `'g*'`.

| Color | Code | | Marker | Code | | Line   | Code |
|-------|------|-|--------|------|-|--------|------|
| Red   | `r`  | | Circle | `o`  | | Solid  | `-`  |
| Green | `g`  | | Star   | `*`  | | Dashed | `--` |
| Blue  | `b`  | | Plus   | `+`  | | Dotted | `:`  |
| Black | `k`  | | Square | `s`  | | Dash-dot | `-.` |
| Cyan  | `c`  | | Triangle | `^`| | |     |
| Magenta | `m`| | Point  | `.`  | | |      |

```octave
plot(x, y, 'r--', 'LineWidth', 2);
```

### Multiple curves

```octave
plot(x, sin(x), 'b', x, cos(x), 'r');
legend('sin', 'cos');

% or with hold on
plot(x, sin(x), 'b');
hold on;
plot(x, cos(x), 'r');
hold off;
legend('sin', 'cos', 'Location', 'best');
```

### Axes control

```octave
axis([0 2*pi -1.5 1.5]);   % [xmin xmax ymin ymax]
axis equal;
axis tight;
xlim([0 5]); ylim([-1 1]);
```

### Several plots in one window: subplot

```octave
subplot(2, 1, 1);      % 2 rows, 1 column, first plot
plot(x, sin(x)); title('sin');
subplot(2, 1, 2);
plot(x, cos(x)); title('cos');
```

### Multiple figures

```octave
figure(1); plot(x, sin(x));
figure(2); plot(x, cos(x));
close all;
```

### Other 2D plot types

| Command                | Plot                         |
|------------------------|------------------------------|
| `bar(x, y)`            | Bar chart                    |
| `barh(x, y)`           | Horizontal bars              |
| `hist(data, bins)`     | Histogram                    |
| `pie([30 20 50])`      | Pie chart                    |
| `scatter(x, y)`        | Scatter plot                 |
| `stairs(x, y)`         | Staircase                    |
| `stem(x, y)`           | Discrete sequence            |
| `polar(theta, r)`      | Polar plot                   |
| `loglog`, `semilogx`, `semilogy` | Log scales         |
| `errorbar(x, y, e)`    | Error bars                   |
| `fplot(@(x) x.^2, [-2 2])` | Plot a function directly |
| `text(x, y, 'label')`  | Add text at a point          |

### 3D plots

```octave
% Curve in 3D
t = linspace(0, 10*pi, 500);
plot3(cos(t), sin(t), t);
grid on;

% Surface z = x^2 + y^2
[X, Y] = meshgrid(-3:0.2:3, -3:0.2:3);
Z = X.^2 + Y.^2;
mesh(X, Y, Z);       % wireframe
surf(X, Y, Z);       % filled surface
contour(X, Y, Z);    % level curves
colorbar;
```

### Saving a figure

```octave
print -dpng figure.png
saveas(gcf, 'figure.png');
print('-dpdf', 'figure.pdf');
```

### Useful figure commands

| Command        | Meaning                    |
|----------------|----------------------------|
| `figure`       | New figure window          |
| `clf`          | Clear current figure       |
| `close all`    | Close all figures          |
| `hold on/off`  | Keep/replace existing plot |
| `grid on/off`  | Show/hide grid             |
| `gcf`, `gca`   | Current figure/axes handle |

---

## 14. Polynomials

A polynomial is stored as a vector of coefficients, **highest power first**.

`p(x) = 2x^3 - 3x + 5` is written `p = [2 0 -3 5]`.

| Function            | Purpose                               |
|---------------------|---------------------------------------|
| `polyval(p, x)`     | Evaluate p at x                       |
| `roots(p)`          | Roots of the polynomial               |
| `poly(r)`           | Polynomial from its roots             |
| `conv(p, q)`        | Multiply two polynomials              |
| `[q, r] = deconv(p, d)` | Divide (quotient q, remainder r)  |
| `polyder(p)`        | Derivative                            |
| `polyint(p)`        | Integral (constant = 0)               |
| `polyfit(x, y, n)`  | Fit a degree-n polynomial to data     |
| `polyout(p, 'x')`   | Print the polynomial nicely           |

```octave
p = [1 -3 2];              % x^2 - 3x + 2
roots(p)                   % [2; 1]
polyval(p, 3)              % 2
q = [1 1];                 % x + 1
conv(p, q)                 % [1 -2 -1 2]
polyder(p)                 % [2 -3]
polyint(p)                 % [0.3333 -1.5 2 0]
```

### Curve fitting

```octave
x = 1:6;
y = [2.1 3.9 6.2 7.8 10.1 12.0];
c = polyfit(x, y, 1);           % straight line y = c(1)*x + c(2)
xf = linspace(1, 6, 100);
plot(x, y, 'o', xf, polyval(c, xf), '-');
```

---

## 15. Numerical Methods

### Interpolation

```octave
x = [1 2 3 4];
y = [1 4 9 16];
interp1(x, y, 2.5)                  % linear: 6.5
interp1(x, y, 2.5, 'spline')        % spline: 6.25
interp1(x, y, 2.5, 'cubic')
```

### Numerical integration

```octave
x = linspace(0, pi, 100);
trapz(x, sin(x))                    % trapezoid rule: about 2

quad(@(x) sin(x), 0, pi)            % adaptive quadrature: 2
integral(@(x) x.^2, 0, 3)           % 9
quadgk(@(x) exp(-x.^2), -Inf, Inf)  % sqrt(pi)
```

### Root finding (one variable)

```octave
f = @(x) x.^3 - 2*x - 5;
fzero(f, 2)          % root near 2 (2.0946)
fzero(f, [2 3])      % root in the interval [2,3]
```

### Systems of nonlinear equations

```octave
F = @(v) [v(1)^2 + v(2)^2 - 4; v(1) - v(2)];
[sol, fval, info] = fsolve(F, [1; 1])
```

### Minimization

```octave
f = @(x) (x - 3).^2 + 2;
[xmin, fmin] = fminsearch(f, 0)     % multi-variable, derivative-free
[xmin, fmin] = fminbnd(f, 0, 10)    % single-variable on an interval
```

### Differential equations

Solve `dy/dt = -2y`, `y(0) = 1`:

```octave
f = @(t, y) -2*y;
[t, y] = ode45(f, [0 5], 1);
plot(t, y);
```

For a system (e.g. a spring: `x'' = -x`):

```octave
f = @(t, u) [u(2); -u(1)];       % u(1) = x, u(2) = x'
[t, u] = ode45(f, [0 10], [1; 0]);
plot(t, u(:,1));
```

### Derivatives (numerical)

```octave
x = linspace(0, 2*pi, 100);
y = sin(x);
dy = diff(y) ./ diff(x);      % approximates cos(x)
```

### Algorithms written by hand (often asked in exams)

**Bisection method:**

```octave
function r = bisection(f, a, b, tol)
    if f(a) * f(b) > 0
        error('No sign change on [a,b]');
    end
    while (b - a) / 2 > tol
        c = (a + b) / 2;
        if f(c) == 0
            break;
        elseif f(a) * f(c) < 0
            b = c;
        else
            a = c;
        end
    end
    r = (a + b) / 2;
end
```

Usage: `bisection(@(x) x^2 - 2, 0, 2, 1e-6)` returns about 1.4142.

**Newton's method:**

```octave
function x = newton(f, df, x0, tol, maxit)
    x = x0;
    for k = 1:maxit
        dx = f(x) / df(x);
        x = x - dx;
        if abs(dx) < tol
            return;
        end
    end
end
```

**Trapezoid rule:**

```octave
function I = my_trapz(f, a, b, n)
    x = linspace(a, b, n + 1);
    y = f(x);
    h = (b - a) / n;
    I = h * (sum(y) - (y(1) + y(end)) / 2);
end
```

**Gaussian elimination** (no pivoting, for teaching):

```octave
function x = gauss(A, b)
    n = length(b);
    for k = 1:n-1
        for i = k+1:n
            m = A(i,k) / A(k,k);
            A(i,:) = A(i,:) - m * A(k,:);
            b(i) = b(i) - m * b(k);
        end
    end
    x = zeros(n, 1);
    for i = n:-1:1
        x(i) = (b(i) - A(i,i+1:n) * x(i+1:n)) / A(i,i);
    end
end
```

### Symbolic math (optional package)

Octave itself is numeric. For symbolic work, install the Symbolic package (needs Python and SymPy):

```octave
pkg install -forge symbolic
pkg load symbolic
syms x
diff(x^3)              % 3*x^2
int(x^2, x)            % x^3/3
solve(x^2 - 4 == 0, x)
```

---

## 16. Files: Saving and Loading Data

### Workspace variables

```octave
save mydata.mat x y A       % save selected variables
save -text data.txt A       % save as readable text
load mydata.mat             % restore variables
load data.txt               % load a numeric text file into a variable
```

### Numeric data in text/CSV files

```octave
M = [1 2 3; 4 5 6];
dlmwrite('m.csv', M, ',');
N = dlmread('m.csv', ',');
csvwrite('m2.csv', M);
X = csvread('m2.csv');
```

### Reading and writing text with fopen

```octave
fid = fopen('notes.txt', 'w');       % 'w' write, 'a' append, 'r' read
fprintf(fid, 'Line %d\n', 1);
fprintf(fid, 'Line %d\n', 2);
fclose(fid);

fid = fopen('notes.txt', 'r');
while true
    line = fgetl(fid);               % read one line
    if ~ischar(line)                 % end of file returns -1
        break;
    end
    disp(line);
end
fclose(fid);
```

| Function          | Purpose                        |
|-------------------|--------------------------------|
| `fopen`, `fclose` | Open/close a file              |
| `fgetl`, `fgets`  | Read a line (without/with newline) |
| `fscanf`          | Read formatted data            |
| `fprintf`         | Write formatted data           |
| `textscan`        | Read formatted text            |
| `exist('f.txt','file')` | Test if a file exists    |
| `delete f.txt`    | Delete a file                  |

### Images (basic)

```octave
pkg load image
img = imread('photo.png');
imshow(img);
gray = rgb2gray(img);
imwrite(gray, 'gray.png');
```

---

## 17. Error Handling and Debugging

### Raising errors and warnings

```octave
if x < 0
    error('x must be non-negative');
end
warning('Value is large');
```

### try / catch

```octave
try
    A = [1 2 3] * [4 5 6];
catch err
    disp(['Error caught: ' err.message]);
end
```

### Input validation

```octave
if ~isnumeric(x) || ~isscalar(x)
    error('x must be a numeric scalar');
end
```

### Debugging tips

- Remove the semicolon to see intermediate values.
- Use `size(A)`, `class(x)` and `whos` to check what a variable really is.
- `keyboard` pauses execution and opens the prompt inside your script (`dbcont` to continue).
- Breakpoints: `dbstop myfunction 5` (stops at line 5); `dbstep` to advance; `dbquit` to leave.
- Read the error message: Octave gives the line and function name.

### Timing code

```octave
tic;
s = sum((1:1e6).^2);
toc
```

---

## 18. Practice Exercises

1. Create a vector of the even numbers from 2 to 20, then compute its sum and mean.
2. Build a 4x4 matrix of random integers, extract its diagonal, and compute its determinant.
3. Solve the system `x + 2y + z = 4`, `2x - y + 3z = 7`, `x + y - z = 0` using `A\b`.
4. Write a script that asks for a number and prints whether it is prime.
5. Write a function `moyenne_ponderee(notes, coefs)` returning the weighted average.
6. Plot `y = x^2` and `y = x^3` on the same graph for `x` from -2 to 2, with legend, title and grid.
7. Find the roots of `x^3 - 6x^2 + 11x - 6`.
8. Fit a degree-2 polynomial to the points `(0,1), (1,2.9), (2,9.1), (3,19.2)` and plot it with the data.
9. Compute the integral of `exp(-x^2)` from 0 to 1 using `quad` and `trapz`, and compare.
10. Write a loop that generates the first 15 Fibonacci numbers and stores them in a vector.
11. Count how many elements of a random 100-element vector are greater than 0.5, without a loop.
12. Solve `dy/dt = -0.5*y + sin(t)`, `y(0) = 0`, on `[0, 20]` and plot the result.

### Solutions (selected)

```octave
% 1
v = 2:2:20; sum(v), mean(v)

% 3
A = [1 2 1; 2 -1 3; 1 1 -1]; b = [4; 7; 0];
x = A \ b

% 7
roots([1 -6 11 -6])      % 3, 2, 1

% 11
sum(rand(1,100) > 0.5)
```

---

## 19. Cheat Sheet

```octave
% --- Basics ---
clc; clear; close all;
x = 5;  y = [1 2 3];  A = [1 2; 3 4];

% --- Creation ---
1:5   linspace(0,1,10)   zeros(3)   ones(2,3)   eye(4)   rand(3)

% --- Indexing ---
A(2,3)   A(:,1)   A(1,:)   A(end,end)   v(v>2)

% --- Operations ---
A*B   A.*B   A'   inv(A)   det(A)   A\b   A.^2

% --- Functions ---
sum  prod  mean  median  std  max  min  sort  find  abs  sqrt  round  mod

% --- Control ---
if cond ... elseif ... else ... end
for i = 1:n ... end
while cond ... end
switch x, case 1 ... otherwise ... end

% --- Functions ---
function [out1, out2] = name(in1, in2) ... end
f = @(x) x.^2;

% --- Plot ---
plot(x,y,'r--'); hold on; xlabel(''); ylabel(''); title(''); legend(''); grid on;
subplot(2,1,1); surf(X,Y,Z); print -dpng fig.png

% --- Polynomials ---
polyval  roots  conv  deconv  polyder  polyint  polyfit

% --- Numerical ---
interp1  trapz  quad  integral  fzero  fsolve  fminsearch  ode45
```

---

## 20. Common Mistakes

| Mistake | Fix |
|---------|-----|
| Using `*` instead of `.*` on vectors | Use `.*`, `./`, `.^` for element-wise operations |
| Starting indices at 0 | Octave indexes from **1** |
| Overwriting built-ins (`sum = 3`, `i = 5`) | Use other names; fix with `clear sum` |
| Comparing strings with `==` | Use `strcmp` |
| Forgetting `hold on` | Later plots erase earlier ones |
| Function file name differs from function name | They must be identical |
| Angles in degrees for `sin`, `cos` | Use radians, or `sind`, `cosd` |
| `inv(A)*b` for solving systems | Prefer `A\b` |
| Forgetting `;` in loops | Floods the screen; end lines with `;` |
| Mismatched dimensions | Check with `size()` before operating |
| Using `=` instead of `==` in conditions | `=` assigns, `==` compares |
| `1/0` surprises | Gives `Inf`, not an error; `0/0` gives `NaN` |
| Floating-point equality `0.1+0.2 == 0.3` | Compare with a tolerance: `abs(a-b) < 1e-10` |

---

## Useful Resources

- Official manual: <https://docs.octave.org>
- Octave wiki: <https://wiki.octave.org>
- Octave Forge packages: <https://octave.sourceforge.io>
- In-app help: `help function_name`, `doc function_name`

---

*Tip: type each example yourself instead of only reading it. Experiment, change values, and read the error messages.*
