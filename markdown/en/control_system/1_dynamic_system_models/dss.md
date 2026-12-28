# dss

Descriptor state-space model.

## 📝 Syntax

- sys = dss(A, B, C, D, E)
- sys = dss(A, B, C, D, E, Ts)
- sys = dss(..., name, value)

## 📥 Input argument

- A, B, C, D - matrices of the model.
- E - matrix with the same size as A. It can be singular.
- Ts - sample time.
- name, value - properties of the model.

## 📤 Output argument

- sys - a <b>ss</b> model.

## 📄 Description


<b>dss</b> creates the model <b>E dx/dt = A x + B u</b>, <b>y = C x + D u</b>. In discrete time, <b>dx/dt</b> is the next state.

## 💡 Example



```matlab
sys = dss(-1, 2, 3, 0, 5)
pole(sys)
```


## 🔗 See also

[ss](../../control_system/1_dynamic_system_models/ss.md), [isproper](../../control_system/1_dynamic_system_models/isproper.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
