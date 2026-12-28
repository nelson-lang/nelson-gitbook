# mpower

Matrix power, ^ operator

## 📝 Syntax

- C = mpower(A, B)
- C = A ^ B

## 📥 Input argument

- A - a variable
- B - a variable

## 📤 Output argument

- C - result of A^B

## 📄 Description


<b>C = mpower(A, B)</b> performs matrix power operation: A^B 

Sparse floating-point square matrices are supported for integer scalar exponents. Double, single, complex double, and complex single sparse matrices keep sparse storage when possible. 

For non-integer scalar exponents, Nelson uses a dense matrix-function fallback when the sparse input class supports it. 

For a dense square <b>A</b> and a non-integer scalar <b>p</b>, <b>A^p</b> is computed from the eigen decomposition of <b>A</b>: V\*D^p/V, or V\*D^p\*V' when <b>A</b> is Hermitian. When <b>A</b> is defective (its eigenvectors are singular to working precision), a Schur method (Schur-Padé) is used instead, so <b>[2 1; 0 2]^0.5</b> is exact. In that case a real <b>A</b> without negative real eigenvalues gives a real result. 

For a scalar <b>a</b> and a square matrix <b>B</b>, <b>a^B</b> is computed from the eigen decomposition of <b>B</b>.

## 💡 Examples



```matlab
mpower(3, 4)
3^4
```


```matlab
A = sparse(single([1 2; 3 4]));
R = A ^ 2
full(R)
```


## 🔗 See also

[power](../operators/power.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | expanded sparse single and complex single matrix power support |
| 2.0.0   | Schur method for non-integer powers of defective matrices |

<!--
## 👤 Author

Allan CORNET
-->
