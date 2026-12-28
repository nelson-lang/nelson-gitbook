#import "nelson_help.typ": *

= pagefun <gpu_engine:pagefun>

Applique une fonction à chaque page d'entrées gpuArray.

== Syntaxe

- #raw("Y = pagefun(f, A)");
- #raw("Y = pagefun(f, A, B, ...)");
- #raw("[Y1, Y2] = pagefun(f, A, ...)");

== Argument d'entrée

/ f: un handle de fonction, ou son nom.
/ A, B: des tableaux dont les deux premières dimensions sont les pages ; les autres dimensions comptent les pages et peuvent valoir 1 pour répéter une page.

== Argument de sortie

/ Y: les résultats de f, empilés sur la troisième dimension et les suivantes.

== Description

#strong[pagefun]; applique #strong[f]; à chaque page 2-D de ses entrées. Les fonctions de pages (#strong[mtimes];, #strong[mldivide];, #strong[mrdivide];, #strong[inv];, #strong[transpose];, #strong[ctranspose];) et les fonctions élément par élément (#strong[plus];, #strong[times];, #strong[abs];, #strong[exp];...) s'exécutent sur toutes les pages à la fois sur le périphérique. Tout autre handle, y compris une fonction anonyme, s'exécute page par page.

 Les pages des solveurs et de #strong[inv]; peuvent avoir jusqu'à 16 lignes (et 16 colonnes du second membre) sur le périphérique ; des pages plus grandes demandent un appel par page.


== Exemple

``````matlab
if canUseGPU()
  A = gpuArray(rand(3, 3, 100, 'single') + 3 * eye(3, 'single'));
  B = gpuArray(rand(3, 2, 100, 'single'));
  X = pagefun(@mldivide, A, B);
  S = pagefun(@(p) sum(p(:)), A);
end
``````


== Voir aussi

#nlink(<gpu_engine:gpuArray>)[gpuArray];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
