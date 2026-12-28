# between

Return calendar durations between two datetime values.

## 📝 Syntax

- c = between(t1, t2)
- c = between(t1, t2, components)
- c = between(t1, t2, components, 'ArithmeticMethod', method)

## 📥 Input argument

- inputs - Two datetime or date-compatible inputs and an optional component selector such as years, quarters, months, or days.

## 📤 Output argument

- output - A calendarDuration array.

## 📄 Description


Return calendar durations between two datetime values. 

components is one name or a cell of names among 'years', 'quarters', 'months', 'weeks', 'days' and 'time' (default: years, months, days and time). Only those components are used, from the largest to the smallest: each one takes the most whole units that do not go past <b>t2</b>, the rest goes to the next one. So <b>t1 + c</b> is <b>t2</b> when 'time' is asked, except with 'quarters' when some whole months are left over: those months are added then removed again, which can move a month-end day (31 January becomes 29 January in 2024), and the next components start from that day. When the time of day of <b>t2</b> is earlier than the one of <b>t1</b>, the last day is not counted and the time part holds the hours left. 

The Format of the result follows the components: 'ymdt' by default, 'mdt' without years, with 'q' for quarters and 'w' for weeks. The time part of zoned datetimes is the elapsed time. A NaT gives NaN. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion. 

<b>ArithmeticMethod</b> ('default', 'endofmonth' with the 'months' component only, 'endofquarter' with the 'quarters' component only) counts months or quarters with month or quarter ends kept, and is the arithmetic method of the result (see <b>calendarDuration</b>).

## 💡 Examples

Basic usage.

```matlab
c = between(datetime(2024, 1, 15), datetime(2024, 3, 20))
split(c, 'months')
split(c, 'days')
between(datetime(2024, 1, 31, 12, 0, 0), datetime(2024, 4, 1, 6, 0, 0))
between(datetime(2024, 1, 31, 12, 0, 0), datetime(2024, 4, 1, 6, 0, 0), {'weeks', 'days'})

```
Quarters: the months left over are stepped back, so a month-end start day can move.

```matlab
t1 = datetime(2024, 1, 31);
t2 = datetime(2024, 2, 29);
between(t1, t2, 'time')
between(t1, t2, {'quarters', 'time'})
between(t1, datetime(2024, 5, 30), {'quarters', 'months', 'time'})

```


## 🔗 See also

[datetime](../../time/1_create_date_time_arrays/datetime.md), [duration](../../time/2_duration_calendar_duration/duration.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
