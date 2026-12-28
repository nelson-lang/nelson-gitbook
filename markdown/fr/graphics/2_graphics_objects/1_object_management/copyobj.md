# copyobj

Copie des objets graphiques et leurs enfants.

## 📝 Syntaxe

- c = copyobj(h)
- c = copyobj(h, parent)

## 📥 Argument d'entrée

- h - un objet graphique ou un tableau d'objets graphiques à copier.
- parent - un objet graphique scalaire : le parent des copies.

## 📤 Argument de sortie

- c - un tableau d'objets graphiques de même taille que h : les nouveaux objets.

## 📄 Description


<b>c = copyobj(h, parent)</b> crée un nouvel objet graphique pour chaque élément de <b>h</b>, lui donne les valeurs de propriétés de l'original et le rattache à <b>parent</b>. Les enfants sont copiés eux aussi : copier des axes copie également leurs lignes, surfaces, textes, etc. 

<b>c = copyobj(h)</b> rattache chaque copie au parent de son original. 

Les copies sont indépendantes : modifier une propriété d'une copie ne modifie pas l'original. 

Les propriétés de mode comme <b>XLimMode</b> ou <b>XTickMode</b> gardent leur valeur 'auto' ou 'manual' sur la copie : des axes copiés avec des limites automatiques continuent de les ajuster aux données qu'ils reçoivent ensuite. 

Copier une figure crée toujours une nouvelle figure de premier niveau, quel que soit <b>parent</b> ; la nouvelle figure devient la figure courante. 

Lorsque plusieurs objets sont copiés dans un parent qui empile ses enfants (comme des axes), les copies apparaissent dans <b>c</b> dans le même ordre que dans <b>h</b>. 

L'objet racine ne peut pas être copié (erreur <b>Nelson:copyobj:cannotCopyRoot</b>). Une entrée qui n'est pas un objet graphique lève une erreur.

## 💡 Exemple

Copie d'une ligne dans les axes d'une autre figure.

```matlab
f1 = figure('Visible', 'off');
ax1 = axes(f1);
l = plot(ax1, 1:10, (1:10).^2, 'r');
f2 = figure('Visible', 'off');
ax2 = axes(f2);
c = copyobj(l, ax2);
isequal(c.Parent, ax2)
isequal(c.YData, l.YData)
c.Color = [0 0 1];
l.Color
```


## 🔗 Voir aussi

[findobj](../../../graphics/2_graphics_objects/1_object_management/findobj.md), [allchild](../../../graphics/2_graphics_objects/1_object_management/allchild.md), [gobjects](../../../graphics/2_graphics_objects/1_object_management/gobjects.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
