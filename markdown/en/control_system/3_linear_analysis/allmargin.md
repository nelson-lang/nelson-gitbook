# allmargin

Gain, phase, and delay margins.

## 📝 Syntax

- S = allmargin(L)
- S = allmargin(mag, phase, w)
- S = allmargin(mag, phase, w, Ts)

## 📥 Input argument

- L - open-loop model.
- mag, phase, w - gain (absolute value), phase in degrees, and frequencies of the open-loop response.
- Ts - sample time.

## 📤 Output argument

- S - structure with all the margins.

## 📄 Description


<b>S</b> has the fields <b>GainMargin</b>, <b>GMFrequency</b>, <b>PhaseMargin</b>, <b>PMFrequency</b>, <b>DelayMargin</b>, <b>DMFrequency</b>, and <b>Stable</b>. <b>Stable</b> is 1 when the loop closed with a unit negative feedback is stable, 0 when it is not, and <b>NaN</b> when it is not known. 

Gain margins are absolute values, phase margins are in degrees, and delay margins are in the time unit of the model, or in samples in discrete time.

## 💡 Example



```matlab
S = allmargin(tf(4, [1 3 3 1]))
```


## 🔗 See also

[margin](../../control_system/3_linear_analysis/margin.md), [bode](../../control_system/3_linear_analysis/bode.md), [isstable](../../signal_processing/4_digital_filters/isstable.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
