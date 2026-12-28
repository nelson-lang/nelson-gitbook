#import "nelson_help.typ": *

= nelson.ai.attachImage <ai:nelson.ai.attachImage>

Attach an image to the AI options for a vision model.

== Syntax

- #raw("options = nelson.ai.attachImage(options, imagePath)");

== Input argument

/ options: a struct of AI options, as returned by #strong[nelson.ai.options];.
/ imagePath: a string: the path to an image file on disk.

== Output argument

/ options: the same options with the image appended to its #strong[Images]; field.

== Description

#strong[nelson.ai.attachImage]; reads an image file, encodes it in base64 and appends it to the #strong[Images]; field of the options, so a vision-capable model receives the image together with the prompt passed to #strong[nelson.ai.ask];.

 The #strong[Images]; field is a cell array of base64 strings. Calling #strong[nelson.ai.attachImage]; several times attaches several images.

 When the file does not exist or cannot be read, the options are returned unchanged.


== Example

Attach an image and ask a vision model to describe it.

``````matlab

opts = nelson.ai.options('Provider', 'ollama', 'Model', 'llava:latest');
opts = nelson.ai.attachImage(opts, [nelsonroot(), '/resources/fruits.png']);
answer = nelson.ai.ask('Describe this image.', opts)

``````


== See also

#nlink(<ai:nelson.ai.ask>)[nelson.ai.ask];, #nlink(<ai:nelson.ai.options>)[nelson.ai.options];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)
