# convn

N-D convolution.

## 📝 Syntax

- C = convn(A, B)
- C = convn(A, B, shape)

## 📥 Input argument

- A - a numeric, char or logical N-D array.
- B - a numeric, char or logical N-D array.
- shape - <b>'full'</b> (default), <b>'same'</b> or <b>'valid'</b>.

## 📤 Output argument

- C - the convolution: double, or single when an input is single.

## 📄 Description


<b>C = convn(A, B)</b> returns the N-D convolution of <b>A</b> and <b>B</b>, of size <b>size(A) + size(B) - 1</b>. 

<b>'same'</b> keeps the central part of the size of <b>A</b>. <b>'valid'</b> keeps only the values computed without zero padding, of size <b>max(size(A) - size(B) + 1, 0)</b>. 

Integer, char and logical inputs are computed in double. Two inputs with at most two dimensions use <b>conv2</b>.

## 💡 Example



```matlab
A = reshape(1:8, 2, 2, 2);
C = convn(A, ones(2, 2, 2))
S = convn(A, ones(2, 1, 2), 'same')
```


## 🔗 See also

[conv2](../data_analysis/conv2.md), [conv](../data_analysis/conv.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
