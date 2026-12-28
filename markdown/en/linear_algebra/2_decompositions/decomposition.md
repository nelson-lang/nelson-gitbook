# decomposition

Matrix decomposition to solve several linear systems.

## 📝 Syntax

- D = decomposition(A)
- D = decomposition(A, type)
- D = decomposition(A, type, 'upper')
- D = decomposition(A, type, 'lower')
- D = decomposition(..., 'CheckCondition', tf)

## 📥 Input argument

- A - matrix, double or single.
- type - 'auto' (default), 'lu', 'qr', 'chol', 'triangular' or 'diagonal'.
- 'upper' or 'lower' - part of A to use with 'chol' or 'triangular'.
- tf - false to skip the warning on ill-conditioned matrices.

## 📤 Output argument

- D - decomposition object.

## 📄 Description


<b>decomposition</b> factorizes A once. D\\b and b/D then reuse the factors, which is faster than A\\b with many right-hand sides. 

D', -D, D\*c and D/c with a scalar c are supported. <b>isIllConditioned</b> and <b>rcond</b> give the conditioning, and <b>rank</b> the rank of a 'qr' decomposition.

## 💡 Example



```matlab
A = [4 1; 2 3];
D = decomposition(A);
x = D \ [1; 2]
y = D \ [3; 4]
D.Type
```


## 🔗 See also

[lu](../../linear_algebra/2_decompositions/lu.md), [chol](../../linear_algebra/2_decompositions/chol.md), [qr](../../linear_algebra/2_decompositions/qr.md), [linsolve](../../linear_algebra/1_linear_systems/linsolve.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
