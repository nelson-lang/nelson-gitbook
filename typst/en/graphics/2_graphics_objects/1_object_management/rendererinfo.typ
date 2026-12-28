#import "../../nelson_help.typ": *

= rendererinfo <graphics:2_graphics_objects.1_object_management.rendererinfo>

Graphics renderer information.

== Syntax

- #raw("info = rendererinfo()");
- #raw("info = rendererinfo(target)");

== Input argument

/ target: graphics objects: axes, charts or figures. An array of n objects returns a 1-by-n structure array.

== Output argument

/ info: a structure: renderer information.

== Description

#strong[info \= rendererinfo()]; returns the renderer that draws the figures of the current session.

 #strong[info \= rendererinfo(target)]; returns the renderer that draws each target object.

 Figure windows of the desktop are drawn with OpenGL. In the web desktop and in the WebAssembly version, figures are drawn by the browser page, with WebGL or with a 2D canvas when WebGL is not available.

 The #strong[info]; structure has these fields:

 

#table(
  columns: 2,
  [Field], [Description], 
  [GraphicsRenderer], [#strong['OpenGL']; or #strong['OpenGL Software']; (figure windows, on the graphics card or on a software rasterizer), #strong['WebGL']; or #strong['WebGL Software']; (browser page), #strong['Canvas']; (browser page without WebGL), #strong['None']; (no renderer: no usable OpenGL 2.0 context, or no browser page reported its renderer yet).], 
  [Vendor], [Manufacturer of the renderer implementation.], 
  [Version], [Version of the renderer implementation.], 
  [RendererDevice], [Device that supports the renderer: the graphics card model with hardware acceleration.], 
  [Details], [Structure with additional details. Empty for the 'Canvas' and 'None' renderers.], 
)
 The #strong[Details]; structure has these fields:

 

#table(
  columns: 2,
  [Field], [Description], 
  [HardwareSupportLevel], [#strong['Full']; (graphics hardware, OpenGL 3.0 or WebGL 2 and later), #strong['Basic']; (graphics hardware, older version), #strong['None']; (software rasterizer).], 
  [SupportsDepthPeelTransparency], [Depth peel transparency support (logical).], 
  [SupportsAlignVertexCenters], [Align vertex centers support (logical).], 
  [SupportsGraphicsSmoothing], [Graphics smoothing (multisampling) support (logical).], 
  [MaxTextureSize], [Maximum texture size, in pixels.], 
  [MaxFrameBufferSize], [Maximum frame buffer size, in pixels.], 
)

== Examples

Renderer of the session

``````matlab
info = rendererinfo()
info.Details
``````

Renderer of several axes

``````matlab
f = figure();
ax1 = subplot(1, 2, 1);
ax2 = subplot(1, 2, 2);
info = rendererinfo([ax1, ax2]);
info(2).GraphicsRenderer
``````


== See also

#nlink(<graphics:2_graphics_objects.1_object_management.figure>)[figure];, #nlink(<graphics:2_graphics_objects.1_object_management.axes>)[axes];, #nlink(<graphics:4_images.getframe>)[getframe];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
