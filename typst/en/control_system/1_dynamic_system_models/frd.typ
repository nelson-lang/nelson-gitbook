#import "../nelson_help.typ": *

= frd <control_system:1_dynamic_system_models.frd>

Frequency response data model.

== Syntax

- #raw("f = frd(response, frequency)");
- #raw("f = frd(response, frequency, Ts)");
- #raw("f = frd(..., propertyName, propertyValue)");
- #raw("f = frd(sys, frequency)");
- #raw("f = frd(sys, frequency, frequencyUnit)");

== Input argument

/ response: response at each frequency: vector, or array of size outputs-by-inputs-by-frequencies.
/ frequency: vector of distinct real frequencies.
/ Ts: sample time, 0 (default) for a continuous-time model.
/ sys: tf, ss, or zpk model.
/ frequencyUnit: 'rad\/TimeUnit' (default), 'cycles\/TimeUnit', 'rad\/s', 'Hz', 'kHz', 'MHz', 'GHz', or 'rpm'.

== Output argument

/ f: frd model.

== Description

#strong[frd]; creates a model from a response measured at some frequencies, or from the response of another model.

 The properties #strong[ResponseData];, #strong[Frequency];, and #strong[FrequencyUnit]; hold the data. The frequencies are sorted. The delays are kept in #strong[InputDelay];, #strong[OutputDelay];, and #strong[IODelay];, and are not included in #strong[ResponseData];.

 The operators and the functions #strong[feedback];, #strong[append];, #strong[series];, #strong[parallel];, and #strong[inv]; accept frd models. A tf, ss, or zpk model combined with an frd model is evaluated at its frequencies. Two frd models must have the same frequencies.

 #strong[bode];, #strong[nyquist];, #strong[sigma];, #strong[margin];, #strong[allmargin];, and #strong[freqresp]; use the known frequencies. Functions that need poles, zeros, or a time response raise an error.


== Example

``````matlab
w = logspace(-1, 1, 5);
f = frd(tf(1, [1 1]), w)
g = frd([1, 0.5 - 0.5i, 0.1], [1, 2, 3], 'FrequencyUnit', 'Hz')
h = feedback(f, 2);
h.ResponseData
``````


== See also

#nlink(<control_system:1_dynamic_system_models.frdata>)[frdata];, #nlink(<control_system:1_dynamic_system_models.interp>)[interp];, #nlink(<control_system:1_dynamic_system_models.fselect>)[fselect];, #nlink(<control_system:1_dynamic_system_models.chgFreqUnit>)[chgFreqUnit];, #nlink(<control_system:3_linear_analysis.freqresp>)[freqresp];, #nlink(<control_system:3_linear_analysis.bode>)[bode];, #nlink(<control_system:1_dynamic_system_models.tf>)[tf];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
