# expand

Déplie les nœuds d'un arbre.

## 📝 Syntaxe

- expand(t)
- expand(t, 'all')

## 📥 Argument d'entrée

- t - un objet arbre (créé par uitree) ou un objet nœud d'arbre (créé par uitreenode).
- 'all' - déplie aussi tous les nœuds descendants (insensible à la casse, peut être abrégé).

## 📄 Description


<b>expand(t)</b> déplie les nœuds de premier niveau de l'arbre <b>t</b>. Lorsque <b>t</b> est un nœud, seul ce nœud est déplié. 

<b>expand(t, 'all')</b> déplie <b>t</b> et tous les nœuds situés en dessous, à tous les niveaux. 

Les nœuds sont repliés à leur création. Déplier un nœud ne change pas l'état de ses descendants : un enfant replié auparavant reste replié. 

L'appel à <b>expand</b> n'exécute pas le callback <b>NodeExpandedFcn</b> de l'arbre. 

Une première entrée qui n'est ni un arbre ni un nœud lève l'erreur <b>Nelson:uicomponent:expectedTree</b>.

## 💡 Exemple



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


## 🔗 Voir aussi

[collapse](../../../graphics/2_graphics_objects/3_ui_controls/collapse.md), [uitree](../../../graphics/2_graphics_objects/3_ui_controls/uitree.md), [uitreenode](../../../graphics/2_graphics_objects/3_ui_controls/uitreenode.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
