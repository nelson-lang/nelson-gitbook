# shrinkfaces

Réduire la taille des faces d'un patch.

## 📝 Syntaxe

- shrinkfaces(p, sf)
- nfv = shrinkfaces(p, sf)
- nfv = shrinkfaces(fv, sf)
- nfv = shrinkfaces(faces, vertices, sf)
- [newFaces, newVertices] = shrinkfaces(...)

## 📥 Argument d'entrée

- p - Handle de patch.
- fv - Structure avec les champs faces et vertices.
- sf - Facteur de réduction non négatif. La valeur par défaut est 0.3.

## 📤 Argument de sortie

- nfv, newFaces, newVertices - Faces et sommets réduits avec des sommets non partagés.

## 📄 Description


<b>shrinkfaces</b> déplace chaque sommet de face vers le centre de sa face et crée des sommets non partagés.


## 🔗 Voir aussi

[isosurface](../../../graphics/1_plots/7_surfaces_volumes_polygons/isosurface.md), [patch](../../../graphics/1_plots/7_surfaces_volumes_polygons/patch.md).