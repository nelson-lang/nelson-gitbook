# nelson.ai.attachImage

Attach an image to the AI options for a vision model.

## 📝 Syntax

- options = nelson.ai.attachImage(options, imagePath)

## 📥 Input argument

- options - a struct of AI options, as returned by <b>nelson.ai.options</b>.
- imagePath - a string: the path to an image file on disk.

## 📤 Output argument

- options - the same options with the image appended to its <b>Images</b> field.

## 📄 Description


<b>nelson.ai.attachImage</b> reads an image file, encodes it in base64 and appends it to the <b>Images</b> field of the options, so a vision-capable model receives the image together with the prompt passed to <b>nelson.ai.ask</b>. 

The <b>Images</b> field is a cell array of base64 strings. Calling <b>nelson.ai.attachImage</b> several times attaches several images. 

When the file does not exist or cannot be read, the options are returned unchanged.

## 💡 Example

Attach an image and ask a vision model to describe it.

```matlab

opts = nelson.ai.options('Provider', 'ollama', 'Model', 'llava:latest');
opts = nelson.ai.attachImage(opts, [nelsonroot(), '/resources/fruits.png']);
answer = nelson.ai.ask('Describe this image.', opts)

```


## 🔗 See also

[nelson.ai.ask](../ai/nelson.ai.ask.md), [nelson.ai.options](../ai/nelson.ai.options.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
