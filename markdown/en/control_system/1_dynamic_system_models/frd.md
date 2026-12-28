# frd

Frequency response data model.

## 📝 Syntax

- f = frd(response, frequency)
- f = frd(response, frequency, Ts)
- f = frd(..., propertyName, propertyValue)
- f = frd(sys, frequency)
- f = frd(sys, frequency, frequencyUnit)

## 📥 Input argument

- response - response at each frequency: vector, or array of size outputs-by-inputs-by-frequencies.
- frequency - vector of distinct real frequencies.
- Ts - sample time, 0 (default) for a continuous-time model.
- sys - tf, ss, or zpk model.
- frequencyUnit - 'rad/TimeUnit' (default), 'cycles/TimeUnit', 'rad/s', 'Hz', 'kHz', 'MHz', 'GHz', or 'rpm'.

## 📤 Output argument

- f - frd model.

## 📄 Description


<b>frd</b> creates a model from a response measured at some frequencies, or from the response of another model. 

The properties <b>ResponseData</b>, <b>Frequency</b>, and <b>FrequencyUnit</b> hold the data. The frequencies are sorted. The delays are kept in <b>InputDelay</b>, <b>OutputDelay</b>, and <b>IODelay</b>, and are not included in <b>ResponseData</b>. 

The operators and the functions <b>feedback</b>, <b>append</b>, <b>series</b>, <b>parallel</b>, and <b>inv</b> accept frd models. A tf, ss, or zpk model combined with an frd model is evaluated at its frequencies. Two frd models must have the same frequencies. 

<b>bode</b>, <b>nyquist</b>, <b>sigma</b>, <b>margin</b>, <b>allmargin</b>, and <b>freqresp</b> use the known frequencies. Functions that need poles, zeros, or a time response raise an error.

## 💡 Example



```matlab
w = logspace(-1, 1, 5);
f = frd(tf(1, [1 1]), w)
g = frd([1, 0.5 - 0.5i, 0.1], [1, 2, 3], 'FrequencyUnit', 'Hz')
h = feedback(f, 2);
h.ResponseData
```


## 🔗 See also

[frdata](../../control_system/1_dynamic_system_models/frdata.md), [interp](../../control_system/1_dynamic_system_models/interp.md), [fselect](../../control_system/1_dynamic_system_models/fselect.md), [chgFreqUnit](../../control_system/1_dynamic_system_models/chgFreqUnit.md), [freqresp](../../control_system/3_linear_analysis/freqresp.md), [bode](../../control_system/3_linear_analysis/bode.md), [tf](../../control_system/1_dynamic_system_models/tf.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
