# bitshift

Shift bits by a given number of places.

## 📝 Syntax

- r = bitshift(A, k)
- r = bitshift(A, k, assumedtype)

## 📥 Input argument

- A - an integer array, or a double array with nonnegative whole values.
- k - the number of places: positive shifts left, negative shifts right. A double or integer array of whole values.
- assumedtype - an integer class name used to read a double <b>A</b> (default <b>'uint64'</b>).

## 📤 Output argument

- r - <b>A</b> shifted by <b>k</b> bits, of the same class as <b>A</b>.

## 📄 Description


<b>r = bitshift(A, k)</b> shifts the bits of <b>A</b> to the left by <b>k</b> places when <b>k</b> is positive, and to the right when it is negative. 

Bits moved past the width of the integer class are lost. A right shift of a signed integer keeps its sign. 

When <b>A</b> is a double, the shift is done in <b>assumedtype</b> (<b>uint64</b> by default) and the result stays double. 

<b>A</b> and <b>k</b> must have the same size, or one of them must be a scalar. A single <b>k</b> is accepted only with an integer <b>A</b>; single and logical <b>A</b> are not supported.

## 💡 Example



```matlab
bitshift(uint8(1), 0:8)
bitshift(int8(-100), -1)
bitshift(255, 4, 'uint8')
```


## 🔗 See also

[bitand](../operators/bitand.md), [bitcmp](../operators/bitcmp.md), [bitget](../operators/bitget.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
