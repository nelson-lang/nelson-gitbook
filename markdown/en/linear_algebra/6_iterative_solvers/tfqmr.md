# tfqmr

Transpose-free quasi-minimal residual method.

## 📝 Syntax

- x = tfqmr(A, b)
- x = tfqmr(A, b, tol, maxit, M1, M2, x0)
- [x, flag, relres, iter, resvec] = tfqmr(...)

## 📥 Input argument

- A - a square matrix (full or sparse) or a function handle returning <b>A\*x</b>.
- b - right-hand side column vector.
- tol - relative residual tolerance. Default: 1e-6.
- maxit - maximum number of iterations. Default: <b>min(n, 20)</b>.
- M1, M2 - preconditioners (matrices or function handles returning <b>M\\x</b>); the system is preconditioned on the right by <b>M = M1\*M2</b>.
- x0 - initial guess. Default: zeros.

## 📤 Output argument

- x - the solution, or the iterate with the smallest residual when the method did not converge.
- flag - 0: converged, 1: <b>maxit</b> reached, 4: breakdown.
- relres - relative residual <b>norm(b - A\*x) / norm(b)</b>.
- iter - iteration number of <b>x</b>.
- resvec - residual norm at every half iteration, starting with <b>norm(b - A\*x0)</b>.

## 📄 Description


<b>x = tfqmr(A, b)</b> solves the square system <b>A\*x = b</b> with the transpose-free quasi-minimal residual method. It needs only products with <b>A</b>, never with its transpose. 

Each iteration has two half steps; the true residual is checked at every half step and stored in <b>resvec</b>. Inputs may be gpuArray values.

## 💡 Example



```matlab
n = 20;
e = ones(n, 1);
A = spdiags([-e, 2.5 * e, -0.5 * e], -1:1, n, n);
b = (1:n).';
[x, flag, relres, iter] = tfqmr(A, b, 1e-8, 30)
```


## 🔗 See also

[qmr](../../linear_algebra/6_iterative_solvers/qmr.md), [bicgstab](../../linear_algebra/6_iterative_solvers/bicgstab.md), [gmres](../../linear_algebra/6_iterative_solvers/gmres.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
