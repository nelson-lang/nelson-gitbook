#import "nelson_help.typ": *

= xmlNodeList <xml:xmlNodeList>

List of XML elements returned by getElementsByTagName.

== Syntax

- #raw("nodes = xmlNodeList(elements)");
- #raw("n = nodes.getLength()");
- #raw("element = nodes.item(index)");

== Input argument

/ elements: a cell array of xmlElement objects.
/ index: a scalar integer: zero-based position of the element in the list.

== Output argument

/ nodes: an xmlNodeList object.
/ n: a double: number of elements in the list.
/ element: an xmlElement object, or \[\] when index is out of range.

== Description

#strong[xmlNodeList]; is the class of the object returned by the #strong[getElementsByTagName]; method of #strong[xmlDocument]; and #strong[xmlElement];. The elements are kept in the hidden property #strong[Nodes];, in document order.

 Methods:

 

- #strong[getLength]; returns the number of elements.
- #strong[item]; returns the element at a zero-based position: #strong[item(0)]; is the first element. A negative, non-integer or too large index returns \[\] instead of raising an error.
- #strong[disp]; and #strong[display]; print 'xmlNodeList with n nodes'.
== Example

``````matlab
xml_filename = [tempdir(), 'xmlNodeList_example.xml'];
filewrite(xml_filename, '<list><item>one</item><item>two</item><item>three</item></list>');
doc = xmlread(xml_filename);
nodes = doc.getElementsByTagName('item')
for k = 0:nodes.getLength() - 1
  disp(nodes.item(k).getTextContent());
end
isempty(nodes.item(3))
delete(xml_filename);
``````


== See also

#nlink(<xml:xmlDocument>)[xmlDocument];, #nlink(<xml:xmlElement>)[xmlElement];, #nlink(<xml:xmlread>)[xmlread];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
