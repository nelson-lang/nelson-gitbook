# isregular

Test whether datetime values are regularly spaced.

## 📝 Syntax

- tf = isregular(t)
- tf = isregular(t, unit)

## 📥 Input argument

- inputs - A datetime array and optional unit selector such as years, quarters, months, weeks, or days.

## 📤 Output argument

- output - A logical scalar.

## 📄 Description


Test whether datetime values are regularly spaced. 

Without a unit, regularity is tested on serial date differences. With a calendar unit, the function compares unit indices. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion. 

The unit may also be 'endofmonth' (every date at a month end, a constant number of months apart) or 'endofquarter' (every date at a quarter end, a constant number of quarters apart).

## 💡 Example

Basic usage.

```matlab
isregular(datetime(2024,1,1):days(1):datetime(2024,1,3))
isregular([datetime(2024,1,1), datetime(2024,2,1), datetime(2024,3,1)], 'months')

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
