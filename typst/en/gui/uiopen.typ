#import "nelson_help.typ": *

= uiopen <gui:uiopen>

Loads a file selected from a dialog box.

== Syntax

- #raw("uiopen");
- #raw("uiopen(filter)");
- #raw("uiopen(filter, option)");

== Input argument

/ filter: File filter passed to the file picker.

== Description

uiopen asks for a file and loads it into the caller workspace using the existing load behavior.

 An #strong[.m]; file opens in the editor. An #strong[.nflow]; model, or a file whose extension has a model importer registered with #strong[NFlow.registerImporter]; (for example an #strong[.ssp]; archive), opens in the nflow editor through #strong[open\_system];. Other model file formats (#strong[.slx];, #strong[.mdl];) without an importer are refused with an error.


== Examples

Preview a file open dialog layout.

``````matlab
f = dialog('Name', 'Open file', 'WindowStyle', 'normal', 'Position', [100 100 420 250]);
uicontrol(f, 'Style', 'edit', 'String', pwd(), 'Position', [28 186 350 24]);
uicontrol(f, 'Style', 'listbox', 'String', {'data.nh5', 'session.mat', 'figure.fig'}, 'Value', 1, 'Position', [28 70 350 105]);
uicontrol(f, 'Style', 'pushbutton', 'String', 'Open', 'Position', [220 28 70 24]);
uicontrol(f, 'Style', 'pushbutton', 'String', 'Cancel', 'Position', [304 28 70 24]);
``````


#align(center)[#image("uiopen_example.svg")]
Open a data file using the default picker.

``````matlab
uiopen()
``````


== See also

#nlink(<gui:uisave>)[uisave];, #nlink(<gui:uigetfile>)[uigetfile];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [Updated dialog API help.],
  [2.0.0], [.nflow models and the files of registered model importers open through open\_system.],
)

// Author: Allan CORNET
