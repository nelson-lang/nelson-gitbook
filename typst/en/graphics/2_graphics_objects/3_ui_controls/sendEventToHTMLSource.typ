#import "../../nelson_help.typ": *

= sendEventToHTMLSource <graphics:2_graphics_objects.3_ui_controls.sendEventToHTMLSource>

Send an event to the page of an HTML UI component.

== Syntax

- #raw("sendEventToHTMLSource(h, eventName)");
- #raw("sendEventToHTMLSource(h, eventName, eventData)");

== Input argument

/ h: a scalar uihtml object.
/ eventName: a nonempty character vector or scalar string: the name of the event.
/ eventData: any value that can be encoded as JSON (default: \[\]).

== Description

#strong[sendEventToHTMLSource(h, eventName, eventData)]; sends a named event from Nelson to the page displayed by the uihtml component #strong[h];.

 In the page, the event is received by a listener registered with #strong[addEventListener(eventName, ...)]; on the object passed to the #strong[setup]; function. The data is available in the #strong[Data]; field of the event received by the listener.

 The function returns at once: the event is queued and delivered when the page is next updated. Events are delivered in the order they were sent.

 #strong[eventData]; travels as JSON, with the same conversions as #strong[jsonencode];.

 #strong[h]; must be a single uihtml object, otherwise the error #strong[Nelson:sendEventToHTMLSource:invalidHandle]; is raised. An event name that is not a nonempty text raises #strong[Nelson:sendEventToHTMLSource:invalidEventName];.

 Like uihtml, this function is available in the WebView and WebAssembly desktops.


== Example

The page shows the value of each 'tick' event.

``````matlab
f = uifigure();
page = ['<html><body><p id="out">waiting</p><script>', ...
  'function setup(h) {', ...
  '  h.addEventListener("tick", function (evt) {', ...
  '    document.getElementById("out").textContent = evt.Data.count;', ...
  '  });', ...
  '}</script></body></html>'];
h = uihtml(f, 'Position', [10 10 300 100], 'HTMLSource', page);
for k = 1:5
  sendEventToHTMLSource(h, 'tick', struct('count', k));
  pause(0.5);
end
``````


== See also

#nlink(<graphics:2_graphics_objects.3_ui_controls.uihtml>)[uihtml];, #nlink(<gui:uifigure>)[uifigure];, #nlink(<json:jsonencode>)[jsonencode];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
