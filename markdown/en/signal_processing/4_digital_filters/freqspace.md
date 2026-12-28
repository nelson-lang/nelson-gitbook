# freqspace

Frequency spacing for frequency responses.

## 📝 Syntax

- f = freqspace(n)
- f = freqspace(n, 'whole')
- [f1, f2] = freqspace(n)
- [f1, f2] = freqspace([m n])
- [x, y] = freqspace(..., 'meshgrid')

## 📥 Input argument

- n - number of points: a positive scalar, or <b>[m n]</b> for a 2-D response.
- 'whole' - returns <b>n</b> points around the whole unit circle.
- 'meshgrid' - returns 2-D grids instead of vectors.

## 📤 Output argument

- f - normalized frequencies, 1 being the Nyquist frequency.
- f1, f2 - frequency vectors (or grids) along columns and rows.

## 📄 Description


<b>f = freqspace(n)</b> returns <b>(0:floor(n/2)) \* 2/n</b>, and <b>f = freqspace(n, 'whole')</b> returns <b>(0:n-1) \* 2/n</b>. 

<b>[f1, f2] = freqspace(n)</b> returns centered frequencies <b>((0:n-1) - floor(n/2)) \* 2/n</b> for a 2-D response. With <b>[m n]</b>, <b>f1</b> has <b>n</b> points and <b>f2</b> has <b>m</b> points.

## 💡 Example



```matlab
freqspace(8)
[f1, f2] = freqspace([3 4])
```


## 🔗 See also

[freqz](../../signal_processing/4_digital_filters/freqz.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
