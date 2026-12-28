# pagefun

Applique une fonction à chaque page d'entrées gpuArray.

## 📝 Syntaxe

- Y = pagefun(f, A)
- Y = pagefun(f, A, B, ...)
- [Y1, Y2] = pagefun(f, A, ...)

## 📥 Argument d'entrée

- f - un handle de fonction, ou son nom.
- A, B - des tableaux dont les deux premières dimensions sont les pages ; les autres dimensions comptent les pages et peuvent valoir 1 pour répéter une page.

## 📤 Argument de sortie

- Y - les résultats de f, empilés sur la troisième dimension et les suivantes.

## 📄 Description


<b>pagefun</b> applique <b>f</b> à chaque page 2-D de ses entrées. Les fonctions de pages (<b>mtimes</b>, <b>mldivide</b>, <b>mrdivide</b>, <b>inv</b>, <b>transpose</b>, <b>ctranspose</b>) et les fonctions élément par élément (<b>plus</b>, <b>times</b>, <b>abs</b>, <b>exp</b>...) s'exécutent sur toutes les pages à la fois sur le périphérique. Tout autre handle, y compris une fonction anonyme, s'exécute page par page. 

Les pages des solveurs et de <b>inv</b> peuvent avoir jusqu'à 16 lignes (et 16 colonnes du second membre) sur le périphérique ; des pages plus grandes demandent un appel par page.

## 💡 Exemple



```matlab
if canUseGPU()
  A = gpuArray(rand(3, 3, 100, 'single') + 3 * eye(3, 'single'));
  B = gpuArray(rand(3, 2, 100, 'single'));
  X = pagefun(@mldivide, A, B);
  S = pagefun(@(p) sum(p(:)), A);
end
```


## 🔗 Voir aussi

[gpuArray](../gpu_engine/gpuArray.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
