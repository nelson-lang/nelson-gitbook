#import "nelson_help.typ": *

= xmlElement <xml:xmlElement>

XML element object of an xmlDocument.

== Syntax

- #raw("element = xmlElement(text, name)");
- #raw("name = element.getTagName()");
- #raw("name = element.getNodeName()");
- #raw("value = element.getAttribute(attributeName)");
- #raw("tf = element.hasAttribute(attributeName)");
- #raw("txt = element.getTextContent()");
- #raw("nodes = element.getElementsByTagName(tagName)");

== Input argument

/ text: a character vector: the XML content of the element, its own tags included.
/ name: a string: the element name.
/ attributeName: a string: an attribute name.
/ tagName: a string: element name to search, or '\*' for all elements.

== Output argument

/ element: an xmlElement object.
/ name: a string: the element name.
/ value: a character vector: the attribute value, or an empty char when the attribute does not exist.
/ tf: a logical: true when the element has the attribute.
/ txt: a character vector: all the text of the element and its descendants, joined.
/ nodes: an xmlNodeList object: matching descendant elements in document order.

== Description

#strong[xmlElement]; is the class of the elements returned by #strong[getDocumentElement];, #strong[getElementsByTagName]; and the #strong[item]; method of an #strong[xmlNodeList];.

 An element is a read-only copy of a part of the document: its XML text is stored in the hidden property #strong[Text]; and its name in the hidden property #strong[Name];. The constructor stores both values without checking them.

 Methods:

 

- #strong[getTagName]; and #strong[getNodeName]; return the element name.
- #strong[getAttribute]; returns the value of an attribute of the element.
- #strong[hasAttribute]; tells if the element has an attribute.
- #strong[getTextContent]; returns the text of the element, without tags.
- #strong[getElementsByTagName]; searches the descendants of the element; the element itself is not part of the result.
- #strong[disp]; and #strong[display]; print '\[name: null\]'.
== Example

``````matlab
xml_filename = [tempdir(), 'xmlElement_example.xml'];
filewrite(xml_filename, '<catalog><book id="b1"><title>Algebra</title></book></catalog>');
doc = xmlread(xml_filename);
book = doc.getElementsByTagName('book').item(0)
name = book.getTagName()
id = book.getAttribute('id')
has_year = book.hasAttribute('year')
title = book.getElementsByTagName('title').item(0).getTextContent()
delete(xml_filename);
``````


== See also

#nlink(<xml:xmlDocument>)[xmlDocument];, #nlink(<xml:xmlNodeList>)[xmlNodeList];, #nlink(<xml:xmlread>)[xmlread];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
