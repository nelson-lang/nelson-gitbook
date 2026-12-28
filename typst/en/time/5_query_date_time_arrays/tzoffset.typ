#import "../nelson_help.typ": *

= tzoffset <time:5_query_date_time_arrays.tzoffset>

Return UTC offsets for timezone-aware datetime values.

== Syntax

- #raw("d = tzoffset(t)");
- #raw("[d, dst] = tzoffset(t)");

== Input argument

/ t: A datetime array whose TimeZone property is empty, a fixed offset, local, or a supported timezone name.

== Output argument

/ d: A duration array containing offsets from UTC, with Format 'hh:mm'.
/ dst: A duration array containing the daylight saving time shift included in d, with Format 'hh:mm'.

== Description

Return UTC offsets for timezone-aware datetime values.

 Named timezone offsets are read from the embedded timezone data. Fixed offsets such as +02:30 are parsed directly.

 Elements that are NaT, or datetime arrays without time zone, give NaN offsets.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Example

Basic usage.

``````matlab
tzoffset(datetime(2024, 7, 1, 'TimeZone', 'Europe/Paris'))
tzoffset(datetime(2024, 1, 1, 'TimeZone', '+02:30'))
[d, dst] = tzoffset(datetime(2024, [1 7], 1, 'TimeZone', 'America/New_York'))

``````


== See also

#nlink(<time:1_create_date_time_arrays.datetime>)[datetime];, #nlink(<time:2_duration_calendar_duration.duration>)[duration];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
