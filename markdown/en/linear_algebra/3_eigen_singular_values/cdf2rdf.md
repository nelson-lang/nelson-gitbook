# cdf2rdf

Convert complex diagonal form to real block diagonal form.

## 📝 Syntax

- [Vr, Dr] = cdf2rdf(V, D)

## 📥 Input argument

- V - eigenvector matrix, as returned by <b>eig</b>.
- D - diagonal eigenvalue matrix of a real matrix, as returned by <b>eig</b>.

## 📤 Output argument

- Vr - real matrix of vectors.
- Dr - real block diagonal matrix.

## 📄 Description


<b>[Vr, Dr] = cdf2rdf(V, D)</b> replaces each complex conjugate pair <b>a + bi</b>, <b>a - bi</b> on the diagonal of <b>D</b> by the real block <b>[a b; -b a]</b>. The two matching columns of <b>V</b> become <b>sqrt(2)</b> times the real and imaginary parts of the first one. 

Real eigenvalues and their vectors are kept, and <b>A \* Vr = Vr \* Dr</b> still holds.

## 💡 Example



```matlab
A = [1 2 0; -2 1 0; 0 0 3];
[V, D] = eig(A);
[Vr, Dr] = cdf2rdf(V, D)
norm(A * Vr - Vr * Dr)
```


## 🔗 See also

[eig](../../linear_algebra/3_eigen_singular_values/eig.md), [rsf2csf](../../linear_algebra/3_eigen_singular_values/rsf2csf.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
