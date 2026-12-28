#import "nelson_help.typ": *

= gpuDeviceTable <gpu_engine:gpuDeviceTable>

Describe the GPU devices in a table.

== Syntax

- #raw("t = gpuDeviceTable()");

== Output argument

/ t: a table with one row per device: Index, Name, Vendor, Backend, MaxBufferSize, DeviceAvailable and DeviceSelected.

== Description

#strong[gpuDeviceTable()]; lists the GPU device in use. Nelson drives one device at a time: the table has one row.


== Example

``````matlab
if canUseGPU()
  t = gpuDeviceTable()
end
``````


== See also

#nlink(<gpu_engine:gpuDevice>)[gpuDevice];, #nlink(<gpu_engine:gpuDeviceCount>)[gpuDeviceCount];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
