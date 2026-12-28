# xmlNodeList

Liste d'éléments XML retournée par getElementsByTagName.

## 📝 Syntaxe

- nodes = xmlNodeList(elements)
- n = nodes.getLength()
- element = nodes.item(index)

## 📥 Argument d'entrée

- elements - un tableau de cellules d'objets xmlElement.
- index - un entier scalaire : position de l'élément dans la liste, en partant de zéro.

## 📤 Argument de sortie

- nodes - un objet xmlNodeList.
- n - un double : nombre d'éléments de la liste.
- element - un objet xmlElement, ou [] lorsque index est hors limites.

## 📄 Description


<b>xmlNodeList</b> est la classe de l'objet retourné par la méthode <b>getElementsByTagName</b> de <b>xmlDocument</b> et de <b>xmlElement</b>. Les éléments sont conservés dans la propriété cachée <b>Nodes</b>, dans l'ordre du document. 

Méthodes : 

- <b>getLength</b> retourne le nombre d'éléments. 
- <b>item</b> retourne l'élément situé à une position comptée à partir de zéro : <b>item(0)</b> est le premier élément. Un index négatif, non entier ou trop grand retourne [] au lieu de provoquer une erreur. 
- <b>disp</b> et <b>display</b> affichent 'xmlNodeList with n nodes'.

## 💡 Exemple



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


## 🔗 Voir aussi

[xmlDocument](../xml/xmlDocument.md), [xmlElement](../xml/xmlElement.md), [xmlread](../xml/xmlread.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
