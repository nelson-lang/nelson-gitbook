# sendEventToHTMLSource

Send an event to the page of an HTML UI component.

## 📝 Syntax

- sendEventToHTMLSource(h, eventName)
- sendEventToHTMLSource(h, eventName, eventData)

## 📥 Input argument

- h - a scalar uihtml object.
- eventName - a nonempty character vector or scalar string: the name of the event.
- eventData - any value that can be encoded as JSON (default: []).

## 📄 Description


<b>sendEventToHTMLSource(h, eventName, eventData)</b> sends a named event from Nelson to the page displayed by the uihtml component <b>h</b>. 

In the page, the event is received by a listener registered with <b>addEventListener(eventName, ...)</b> on the object passed to the <b>setup</b> function. The data is available in the <b>Data</b> field of the event received by the listener. 

The function returns at once: the event is queued and delivered when the page is next updated. Events are delivered in the order they were sent. 

<b>eventData</b> travels as JSON, with the same conversions as <b>jsonencode</b>. 

<b>h</b> must be a single uihtml object, otherwise the error <b>Nelson:sendEventToHTMLSource:invalidHandle</b> is raised. An event name that is not a nonempty text raises <b>Nelson:sendEventToHTMLSource:invalidEventName</b>. 

Like uihtml, this function is available in the WebView and WebAssembly desktops.

## 💡 Example

The page shows the value of each 'tick' event.

```matlab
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
```


## 🔗 See also

[uihtml](../../../graphics/2_graphics_objects/3_ui_controls/uihtml.md), [uifigure](../../../gui/uifigure.md), [jsonencode](../../../json/jsonencode.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
