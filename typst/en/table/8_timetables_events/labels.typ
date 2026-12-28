#import "../nelson_help.typ": *

= labels <table:8_timetables_events.labels>

Timetable row subscript by row time values.

== Syntax

- #raw("S = labels(lbls)");

== Input argument

/ lbls: datetime, duration, double or single array: row time values to select.

== Output argument

/ S: timetable row subscript.

== Description

#strong[labels]; tells row time values from row positions when a timetable has numeric row times: #strong[TT(labels(3), :)]; selects the rows whose row time is 3, while #strong[TT(3, :)]; is the third row. Every row at a label value is selected, label by label. In an assignment, a label that is not a row time adds a row. Datetime and duration labels select like datetime and duration subscripts.


== Example

Rows by value or by position.

``````matlab
TT = timetable([37.3; 39.1; 42.3], 'RowTimes', [1; 3; 236], 'VariableNames', {'Temp'})
TT(labels(3), :)
TT(3, :)

``````


== See also

#nlink(<table:1_create_convert_tables.timetable>)[timetable];, #nlink(<table:8_timetables_events.withtol>)[withtol];, #nlink(<table:8_timetables_events.timerange>)[timerange];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
