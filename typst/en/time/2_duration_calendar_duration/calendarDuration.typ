#import "../nelson_help.typ": *

= calendarDuration <time:2_duration_calendar_duration.calendarDuration>

Create calendar durations with month, day, and time components.

== Syntax

- #raw("c = calendarDuration(y, mo, d)");
- #raw("c = calendarDuration(y, mo, d, h, mi, s)");
- #raw("c = calendarDuration(x)");
- #raw("c = calendarDuration(..., 'Format', fmt)");
- #raw("c = calendarDuration(..., 'ArithmeticMethod', method)");

== Input argument

/ inputs: Calendar years, months, days, and optional time components, or numeric arrays.
/ fmt: Display format: character vector or string scalar built from the letters 'yqmwdt' in that order (default 'ymdt').

== Output argument

/ output: A calendarDuration array storing months, days, seconds, and a display format.

== Description

Create calendar durations with month, day, and time components.

 Calendar durations preserve calendar semantics when added to datetimes. Month-based arithmetic clamps dates to month ends when needed.

 The #strong[Format]; property selects the displayed units: 'y' years, 'q' quarters, 'm' months, 'w' weeks, 'd' days, 't' time. It must contain 'm', 'd' and 't'; a format without them is completed with a warning (for example 'ymd' becomes 'ymdt'). The default is 'ymdt', #strong[calweeks]; returns 'ymwdt' and #strong[calquarters]; returns 'qmdt'.

 Concatenation and addition of calendar durations use every unit found in the operand formats.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

 #strong[ArithmeticMethod]; (set at creation, read-only) tells how months are added to a datetime: 'default' keeps the day of the month (clamped to the month end), 'endofmonth' keeps a month end at the month end and 'endofquarter' keeps a quarter end at the quarter end (30-Sep-2000 + 1 month gives 31-Oct-2000 with 'endofmonth'). Those two methods need whole months (multiples of 3 for 'endofquarter') without days or time, set the format to 'mdt' or 'qmdt' and are named in the display header. Operations keep the method of their operands when they share it, else use 'default'.


== Examples

Basic usage.

``````matlab
c = calendarDuration(0, 1, 3)
t = datetime(2024, 1, 31) + c

``````

Display format.

``````matlab
c = calendarDuration(1, 5, 10, 'Format', 'yqmwdt')
c.Format
c.Format = 'mdt'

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
