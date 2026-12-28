# xmlElement

XML element object of an xmlDocument.

## 📝 Syntax

- element = xmlElement(text, name)
- name = element.getTagName()
- name = element.getNodeName()
- value = element.getAttribute(attributeName)
- tf = element.hasAttribute(attributeName)
- txt = element.getTextContent()
- nodes = element.getElementsByTagName(tagName)

## 📥 Input argument

- text - a character vector: the XML content of the element, its own tags included.
- name - a string: the element name.
- attributeName - a string: an attribute name.
- tagName - a string: element name to search, or '\*' for all elements.

## 📤 Output argument

- element - an xmlElement object.
- name - a string: the element name.
- value - a character vector: the attribute value, or an empty char when the attribute does not exist.
- tf - a logical: true when the element has the attribute.
- txt - a character vector: all the text of the element and its descendants, joined.
- nodes - an xmlNodeList object: matching descendant elements in document order.

## 📄 Description


<b>xmlElement</b> is the class of the elements returned by <b>getDocumentElement</b>, <b>getElementsByTagName</b> and the <b>item</b> method of an <b>xmlNodeList</b>. 

An element is a read-only copy of a part of the document: its XML text is stored in the hidden property <b>Text</b> and its name in the hidden property <b>Name</b>. The constructor stores both values without checking them. 

Methods: 

- <b>getTagName</b> and <b>getNodeName</b> return the element name. 
- <b>getAttribute</b> returns the value of an attribute of the element. 
- <b>hasAttribute</b> tells if the element has an attribute. 
- <b>getTextContent</b> returns the text of the element, without tags. 
- <b>getElementsByTagName</b> searches the descendants of the element; the element itself is not part of the result. 
- <b>disp</b> and <b>display</b> print '[name: null]'.

## 💡 Example



```matlab
xml_filename = [tempdir(), 'xmlElement_example.xml'];
filewrite(xml_filename, '<catalog><book id="b1"><title>Algebra</title></book></catalog>');
doc = xmlread(xml_filename);
book = doc.getElementsByTagName('book').item(0)
name = book.getTagName()
id = book.getAttribute('id')
has_year = book.hasAttribute('year')
title = book.getElementsByTagName('title').item(0).getTextContent()
delete(xml_filename);
```


## 🔗 See also

[xmlDocument](../xml/xmlDocument.md), [xmlNodeList](../xml/xmlNodeList.md), [xmlread](../xml/xmlread.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
