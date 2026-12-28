# compass

Afficher des flèches depuis l'origine sur une grille polaire.

## 📝 Syntaxe

- compass(Z)
- compass(U, V)
- compass(..., LineSpec)
- compass(..., nomPropriete, valeurPropriete)
- compass(parent, ...)
- h = compass(...)

## 📄 Description


<b>compass</b> trace des flèches partant de l'origine vers les points cartésiens définis par les composantes fournies, sur une grille polaire. 

Avec une seule entrée complexe <b>Z</b>, les parties réelles sont les composantes horizontales et les parties imaginaires les composantes verticales; cela équivaut à <b>compass(real(Z), imag(Z))</b>. 

Avec deux entrées réelles <b>U</b> et <b>V</b>, chaque couple (U, V) est un point cartésien et la flèche va de l'origine vers ce point. Lorsque <b>U</b> et <b>V</b> sont des matrices, une flèche est tracée pour chaque élément. 

Chaque vecteur est tracé comme un objet <b>Line</b> compose d'une hampe partant de l'origine et d'une pointe de flèche a deux segments, sur une grille polaire de référence. <b>h = compass(...)</b> retourne un vecteur colonne d'objets <b>Line</b>, un par vecteur.

## 💡 Exemples

Afficher des flèches depuis des valeurs complexes.

```matlab
Z = [1 + 2i, 2 - 1i, -1 + 1i];
compass(Z);
```
<img src="compass_1.svg" align="middle"/>
Utiliser des composantes cartésiennes avec un style et des propriétés de ligne.

```matlab
U = [1 3 2];
V = [2 1 -1];
h = compass(U, V, '-r');
set(h, 'LineWidth', 1.5);
```
<img src="compass_2.svg" align="middle"/>


## 🔗 Voir aussi

[compassplot](../../../graphics/1_plots/5_vector_fields/compassplot.md), [feather](../../../graphics/1_plots/5_vector_fields/feather.md), [quiver](../../../graphics/1_plots/5_vector_fields/quiver.md).