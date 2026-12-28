# streamline

Afficher des lignes de courant depuis un champ vectoriel.

## 📝 Syntaxe

- streamline(U, V, sx, sy)
- streamline(vertices)
- streamline(X, Y, U, V, sx, sy)
- streamline(X, Y, Z, U, V, W, sx, sy, sz)
- streamline(..., options)
- streamline(parent, ...)
- h = streamline(...)

## 📄 Description


<b>streamline</b> trace des chemins dans des champs vectoriels 2-D ou 3-D depuis les points de départ fournis. 

<b>streamline(vertices)</b> trace des sommets de lignes de courant pre-calculés fournis sous forme de tableau de cellules. Chaque cellule contient un tableau numérique N-by-2 ou N-by-3. 

L'entrée optionnelle <b>options</b> vaut <b>[stepsize]</b> ou <b>[stepsize, maxvert]</b>. <b>stepsize</b> se compte en cellules de grille et vaut 0.1 par défaut. <b>maxvert</b> est le nombre maximal de sommets à produire, point de départ compris, et vaut 500 par défaut.

## 💡 Exemple

Tracer une ligne de courant 2-D.

```matlab
[x, y] = meshgrid(-2:2, -2:2);
streamline(x, y, -y, x, 0, 0);
```
<img src="streamline_1.svg" align="middle"/>


## 🔗 Voir aussi

[stream2](../../../graphics/1_plots/5_vector_fields/stream2.md), [stream3](../../../graphics/1_plots/5_vector_fields/stream3.md), [streamslice](../../../graphics/1_plots/5_vector_fields/streamslice.md), [quiver](../../../graphics/1_plots/5_vector_fields/quiver.md).