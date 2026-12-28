# setDelayModel

Create a model with internal delays.

## 📝 Syntax

- sys = setDelayModel(H, tau)
- sys = setDelayModel(A, B1, B2, C1, C2, D11, D12, D21, D22, tau)

## 📥 Input argument

- H - model without delays. Its last inputs and outputs are connected through the delays.
- tau - vector of internal delays.
- A, ..., D22 - matrices of the model without delays.

## 📤 Output argument

- sys - a <b>ss</b> model.

## 📄 Description


<b>setDelayModel</b> is the inverse of <b>getDelayModel</b>.

## 💡 Example



```matlab
H = ss(-1, [1 1], [1; -1], zeros(2));
sys = setDelayModel(H, 0.5);
sys.InternalDelay
```


## 🔗 See also

[getDelayModel](../../control_system/2_model_conversion_interconnection/getDelayModel.md), [hasInternalDelay](../../control_system/1_dynamic_system_models/hasInternalDelay.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
