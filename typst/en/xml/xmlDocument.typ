#import "nelson_help.typ": *

= xmlDocument <xml:xmlDocument>

XML document object returned by xmlread.

== Syntax

- #raw("doc = xmlDocument(text)");
- #raw("root = doc.getDocumentElement()");
- #raw("nodes = doc.getElementsByTagName(tagName)");
- #raw("txt = doc.getTextContent()");

== Input argument

/ text: a character vector: the XML content of the document.
/ tagName: a string: element name to search, or '\*' for all elements.

== Output argument

/ doc: an xmlDocument object.
/ root: an xmlElement object: the root element, or \[\] when the document has none.
/ nodes: an xmlNodeList object: matching elements in document order.
/ txt: a character vector: all the text of the root element and its descendants, joined.

== Description

#strong[xmlDocument]; is the class of the object returned by #strong[xmlread];. It can be passed to #strong[xmlwrite]; and #strong[xslt];, and it gives a small read-only access to the content in the style of a DOM document.

 The object keeps the XML content as text in its hidden property #strong[Text];. The constructor stores #strong[text]; without checking it: a content that is not well-formed XML raises an error only when a method is called.

 Methods:

 

- #strong[getDocumentElement]; returns the root element as an #strong[xmlElement];.
- #strong[getElementsByTagName]; returns an #strong[xmlNodeList]; of all the elements with the given name, the root element included.
- #strong[getTextContent]; returns the text of the whole document, without tags. As #strong[xmlread]; stores the document indented, this text can hold the line breaks and spaces found between elements.
- #strong[disp]; and #strong[display]; print '\[\#document: null\]'. The elements returned are copies of the content: they do not change the document, and the document cannot be modified through them.


== Example

``````matlab
xml_filename = [tempdir(), 'xmlDocument_example.xml'];
filewrite(xml_filename, '<catalog><book id="b1">Algebra</book><book id="b2">Geometry</book></catalog>');
doc = xmlread(xml_filename)
root = doc.getDocumentElement()
books = doc.getElementsByTagName('book')
txt = doc.getTextContent()
delete(xml_filename);
``````


== See also

#nlink(<xml:xmlElement>)[xmlElement];, #nlink(<xml:xmlNodeList>)[xmlNodeList];, #nlink(<xml:xmlread>)[xmlread];, #nlink(<xml:xmlwrite>)[xmlwrite];, #nlink(<xml:xslt>)[xslt];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
