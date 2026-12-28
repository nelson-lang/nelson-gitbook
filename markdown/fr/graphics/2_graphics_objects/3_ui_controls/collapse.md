# collapse

Replie les nœuds d'un arbre.

## 📝 Syntaxe

- collapse(t)
- collapse(t, 'all')

## 📥 Argument d'entrée

- t - un objet arbre (créé par uitree) ou un objet nœud d'arbre (créé par uitreenode).
- 'all' - replie aussi tous les nœuds descendants (insensible à la casse, peut être abrégé).

## 📄 Description


<b>collapse(t)</b> replie les nœuds de premier niveau de l'arbre <b>t</b>. Lorsque <b>t</b> est un nœud, seul ce nœud est replié. 

<b>collapse(t, 'all')</b> replie <b>t</b> et tous les nœuds situés en dessous, à tous les niveaux. 

Sans 'all', les descendants gardent leur état : ils réapparaissent tels quels lorsque leur parent est déplié. 

L'appel à <b>collapse</b> n'exécute pas le callback <b>NodeCollapsedFcn</b> de l'arbre. 

Une première entrée qui n'est ni un arbre ni un nœud lève l'erreur <b>Nelson:uicomponent:expectedTree</b>.

## 💡 Exemple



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


## 🔗 Voir aussi

[expand](../../../graphics/2_graphics_objects/3_ui_controls/expand.md), [uitree](../../../graphics/2_graphics_objects/3_ui_controls/uitree.md), [uitreenode](../../../graphics/2_graphics_objects/3_ui_controls/uitreenode.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
