# sprandsym

Random sparse symmetric matrix.

## 📝 Syntax

- R = sprandsym(S)
- R = sprandsym(n, density)
- R = sprandsym(n, density, rc)
- R = sprandsym(n, density, rc, kind)

## 📥 Input argument

- n - size of the matrix.
- density - approximate fraction of nonzero values, in [0, 1].
- S - a square matrix whose lower triangle gives the sparsity pattern.
- rc - reciprocal condition number in (0, 1], or a vector of n positive eigenvalues.
- kind - <b>1</b> (default) or <b>2</b>.

## 📤 Output argument

- R - a sparse symmetric matrix.

## 📄 Description


<b>R = sprandsym(S)</b> returns a symmetric matrix with the pattern of the lower triangle of <b>S</b> (mirrored) and normally distributed values. 

<b>R = sprandsym(n, density)</b> returns an n-by-n symmetric matrix with about <b>density \* n^2</b> normally distributed nonzero values. 

<b>R = sprandsym(n, density, rc)</b> returns a positive definite matrix with reciprocal condition number <b>rc</b>: eigenvalues are spaced geometrically between <b>rc</b> and 1 and mixed with random plane rotations until the density is reached.

## 💡 Example



```matlab
R = sprandsym(6, 0.3);
issymmetric(R)
R = sprandsym(10, 0.2, 1e-2);
cond(full(R))
```


## 🔗 See also

[sprandn](../sparse/sprandn.md), [sprand](../sparse/sprand.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
