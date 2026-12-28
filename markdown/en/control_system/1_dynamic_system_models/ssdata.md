# ssdata

Access state-space model data.

## 📝 Syntax

- [A, B, C, D] = ssdata(sys)
- [A, B, C, D, Ts] = ssdata(sys)
- [A, B, C, D] = ssdata(sysa, k)

## 📥 Input argument

- sys - LTI model.

## 📤 Output argument

- A - State matrix: Nx-by-Nx matrix.
- B - Input-to-state matrix: Nx-by-Nu matrix.
- C - State-to-output matrix: Ny-by-Nx matrix.
- D - Feedthrough matrix: Ny-by-Nu matrix.
- TS - Sample time: scalar.

## 📄 Description


The function <b>ssdata(sys)</b> retrieves the matrix data <b>A</b>, <b>B</b>, <b>C</b>, <b>D</b> from the state-space model (LTI array) represented by <b>sys</b>. 

If <b>sys</b> is initially in the form of a transfer function or zero-pole-gain model (LTI array), it is automatically converted to the state-space representation before extracting the matrix data. 

<b>ssdata(sysa, k)</b> returns the matrices of the model <b>k</b> of the array <b>sysa</b>.

## 💡 Example



```matlab
sysIn = ss([1 0;0 -2], [-1;0], [2 1], 0, 3.2);
[a, b, c, d, Ts] = ssdata(sysIn)
```


## 🔗 See also

[tf](../../control_system/1_dynamic_system_models/tf.md), [ss](../../control_system/1_dynamic_system_models/ss.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
