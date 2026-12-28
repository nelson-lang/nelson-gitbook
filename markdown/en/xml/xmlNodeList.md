# xmlNodeList

List of XML elements returned by getElementsByTagName.

## 📝 Syntax

- nodes = xmlNodeList(elements)
- n = nodes.getLength()
- element = nodes.item(index)

## 📥 Input argument

- elements - a cell array of xmlElement objects.
- index - a scalar integer: zero-based position of the element in the list.

## 📤 Output argument

- nodes - an xmlNodeList object.
- n - a double: number of elements in the list.
- element - an xmlElement object, or [] when index is out of range.

## 📄 Description


<b>xmlNodeList</b> is the class of the object returned by the <b>getElementsByTagName</b> method of <b>xmlDocument</b> and <b>xmlElement</b>. The elements are kept in the hidden property <b>Nodes</b>, in document order. 

Methods: 

- <b>getLength</b> returns the number of elements. 
- <b>item</b> returns the element at a zero-based position: <b>item(0)</b> is the first element. A negative, non-integer or too large index returns [] instead of raising an error. 
- <b>disp</b> and <b>display</b> print 'xmlNodeList with n nodes'.

## 💡 Example



```matlab
xml_filename = [tempdir(), 'xmlNodeList_example.xml'];
filewrite(xml_filename, '<list><item>one</item><item>two</item><item>three</item></list>');
doc = xmlread(xml_filename);
nodes = doc.getElementsByTagName('item')
for k = 0:nodes.getLength() - 1
  disp(nodes.item(k).getTextContent());
end
isempty(nodes.item(3))
delete(xml_filename);
```


## 🔗 See also

[xmlDocument](../xml/xmlDocument.md), [xmlElement](../xml/xmlElement.md), [xmlread](../xml/xmlread.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
