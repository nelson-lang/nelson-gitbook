# bitset

Set bit at a specified position.

## 📝 Syntax

- r = bitset(A, pos)
- r = bitset(A, pos, val)
- r = bitset(A, pos, assumedtype)
- r = bitset(A, pos, val, assumedtype)

## 📥 Input argument

- A - an integer array, or a double array with nonnegative whole values.
- pos - the bit position (1 is the least significant bit).
- val - the bit value, <b>0</b> or <b>1</b> (default <b>1</b>).
- assumedtype - an integer class name used to read a double <b>A</b> (default <b>'uint64'</b>).

## 📤 Output argument

- r - <b>A</b> with the bit at <b>pos</b> set to <b>val</b>.

## 📄 Description


<b>r = bitset(A, pos)</b> sets the bit at position <b>pos</b> of <b>A</b> to <b>1</b>. 

<b>r = bitset(A, pos, val)</b> sets that bit to <b>val</b>. 

All non-scalar inputs must have the same size. A nonzero <b>val</b> sets the bit, zero clears it. 

When <b>A</b> is a double, the result is double; single inputs are not supported.

## 💡 Example



```matlab
bitset(uint8(0), 3)
```


## 🔗 See also

[bitget](../operators/bitget.md), [bitand](../operators/bitand.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
