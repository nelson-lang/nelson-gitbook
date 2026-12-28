# getDelayModel

Separate the internal delays of a model.

## 📝 Syntax

- [H, tau] = getDelayModel(sys)
- [A, B1, B2, C1, C2, D11, D12, D21, D22, E, tau] = getDelayModel(sys)

## 📥 Input argument

- sys - a <b>ss</b> model.

## 📤 Output argument

- H - model without delays, with one more input and output for each internal delay.
- tau - vector of internal delays.
- A, ..., E - matrices of the model without delays.

## 📄 Description


<b>sys</b> is <b>H</b> with its last outputs connected to its last inputs through the delays <b>tau</b>.

## 💡 Example



```matlab
sys = feedback(ss(-1, 1, 1, 0, 'InputDelay', 0.5), 1);
[H, tau] = getDelayModel(sys);
size(H)
tau
```


## 🔗 See also

[setDelayModel](../../control_system/2_model_conversion_interconnection/setDelayModel.md), [hasInternalDelay](../../control_system/1_dynamic_system_models/hasInternalDelay.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
