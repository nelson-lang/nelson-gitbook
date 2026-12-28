# xmlDocument

XML document object returned by xmlread.

## 📝 Syntax

- doc = xmlDocument(text)
- root = doc.getDocumentElement()
- nodes = doc.getElementsByTagName(tagName)
- txt = doc.getTextContent()

## 📥 Input argument

- text - a character vector: the XML content of the document.
- tagName - a string: element name to search, or '\*' for all elements.

## 📤 Output argument

- doc - an xmlDocument object.
- root - an xmlElement object: the root element, or [] when the document has none.
- nodes - an xmlNodeList object: matching elements in document order.
- txt - a character vector: all the text of the root element and its descendants, joined.

## 📄 Description


<b>xmlDocument</b> is the class of the object returned by <b>xmlread</b>. It can be passed to <b>xmlwrite</b> and <b>xslt</b>, and it gives a small read-only access to the content in the style of a DOM document. 

The object keeps the XML content as text in its hidden property <b>Text</b>. The constructor stores <b>text</b> without checking it: a content that is not well-formed XML raises an error only when a method is called. 

Methods: 

- <b>getDocumentElement</b> returns the root element as an <b>xmlElement</b>. 
- <b>getElementsByTagName</b> returns an <b>xmlNodeList</b> of all the elements with the given name, the root element included. 
- <b>getTextContent</b> returns the text of the whole document, without tags. As <b>xmlread</b> stores the document indented, this text can hold the line breaks and spaces found between elements. 
- <b>disp</b> and <b>display</b> print '[#document: null]'. 

The elements returned are copies of the content: they do not change the document, and the document cannot be modified through them.

## 💡 Example



```matlab
xml_filename = [tempdir(), 'xmlDocument_example.xml'];
filewrite(xml_filename, '<catalog><book id="b1">Algebra</book><book id="b2">Geometry</book></catalog>');
doc = xmlread(xml_filename)
root = doc.getDocumentElement()
books = doc.getElementsByTagName('book')
txt = doc.getTextContent()
delete(xml_filename);
```


## 🔗 See also

[xmlElement](../xml/xmlElement.md), [xmlNodeList](../xml/xmlNodeList.md), [xmlread](../xml/xmlread.md), [xmlwrite](../xml/xmlwrite.md), [xslt](../xml/xslt.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
