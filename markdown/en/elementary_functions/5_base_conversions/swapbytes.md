# swapbytes

Swap byte ordering.

## 📝 Syntax

- R = swapbytes(M)

## 📥 Input argument

- M - a variable: integer, single or double full matrix, real or complex.

## 📤 Output argument

- R - result of swapbytes: reversed byte order of M.

## 📄 Description


<b>swapbytes</b> Swap byte ordering. 

endian (little - big) converter 

For complex input, the bytes of the real and imaginary parts are reversed separately.

## 💡 Example



```matlab
X = uint16([65535 128; 1 0])
Y = swapbytes(X)
```


## 🔗 See also

[num2bin](../../elementary_functions/5_base_conversions/num2bin.md), [bin2num](../../elementary_functions/5_base_conversions/bin2num.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
