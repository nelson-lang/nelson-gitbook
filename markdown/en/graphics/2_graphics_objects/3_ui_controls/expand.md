# expand

Expand the nodes of a tree.

## 📝 Syntax

- expand(t)
- expand(t, 'all')

## 📥 Input argument

- t - a tree object (created by uitree) or a tree node object (created by uitreenode).
- 'all' - also expands every descendant node (case-insensitive, may be abbreviated).

## 📄 Description


<b>expand(t)</b> expands the top-level nodes of the tree <b>t</b>. When <b>t</b> is a tree node, only that node is expanded. 

<b>expand(t, 'all')</b> expands <b>t</b> and every node below it, at every level. 

Nodes are collapsed when they are created. Expanding a node does not change the state of its descendants: a child collapsed earlier stays collapsed. 

Calling <b>expand</b> does not run the <b>NodeExpandedFcn</b> callback of the tree. 

A first input that is not a tree or a tree node raises the error <b>Nelson:uicomponent:expectedTree</b>.

## 💡 Example



```matlab
f = uifigure();
t = uitree(f, 'Position', [20 20 200 200]);
n1 = uitreenode(t, 'Text', 'Fruits');
n11 = uitreenode(n1, 'Text', 'Apples');
uitreenode(n11, 'Text', 'Gala');
n2 = uitreenode(t, 'Text', 'Vegetables');
uitreenode(n2, 'Text', 'Carrot');
expand(t);
expand(n1, 'all');
```


## 🔗 See also

[collapse](../../../graphics/2_graphics_objects/3_ui_controls/collapse.md), [uitree](../../../graphics/2_graphics_objects/3_ui_controls/uitree.md), [uitreenode](../../../graphics/2_graphics_objects/3_ui_controls/uitreenode.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
