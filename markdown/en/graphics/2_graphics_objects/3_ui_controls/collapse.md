# collapse

Collapse the nodes of a tree.

## 📝 Syntax

- collapse(t)
- collapse(t, 'all')

## 📥 Input argument

- t - a tree object (created by uitree) or a tree node object (created by uitreenode).
- 'all' - also collapses every descendant node (case-insensitive, may be abbreviated).

## 📄 Description


<b>collapse(t)</b> collapses the top-level nodes of the tree <b>t</b>. When <b>t</b> is a tree node, only that node is collapsed. 

<b>collapse(t, 'all')</b> collapses <b>t</b> and every node below it, at every level. 

Without 'all', the descendants keep their state: they are shown again as they were when their parent is expanded. 

Calling <b>collapse</b> does not run the <b>NodeCollapsedFcn</b> callback of the tree. 

A first input that is not a tree or a tree node raises the error <b>Nelson:uicomponent:expectedTree</b>.

## 💡 Example



```matlab
f = uifigure();
t = uitree(f, 'Position', [20 20 200 200]);
n1 = uitreenode(t, 'Text', 'Fruits');
n11 = uitreenode(n1, 'Text', 'Apples');
uitreenode(n11, 'Text', 'Gala');
uitreenode(n1, 'Text', 'Banana');
expand(t, 'all');
collapse(n11);
collapse(t, 'all');
```


## 🔗 See also

[expand](../../../graphics/2_graphics_objects/3_ui_controls/expand.md), [uitree](../../../graphics/2_graphics_objects/3_ui_controls/uitree.md), [uitreenode](../../../graphics/2_graphics_objects/3_ui_controls/uitreenode.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
