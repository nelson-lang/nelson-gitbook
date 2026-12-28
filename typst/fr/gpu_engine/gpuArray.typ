#import "nelson_help.typ": *

= gpuArray <gpu_engine:gpuArray>

Copie un tableau vers le périphérique GPU.

== Syntaxe

- #raw("G = gpuArray(A)");

== Argument d'entrée

/ A: un tableau numérique réel, logique, complexe ou entier de petite taille.

== Argument de sortie

/ G: un gpuArray stocké sur le périphérique.

== Description

#strong[G \= gpuArray(A)]; copie le tableau #strong[A]; vers le GPU et renvoie un objet #strong[gpuArray];. Les opérations sur #strong[G]; s'exécutent sur le périphérique ; utilisez #strong[gather]; pour ramener le résultat vers l'hôte.

 Le périphérique stocke les données en simple précision : une entrée #strong[double]; est convertie en #strong[single];, avec un avertissement (#strong[Nelson:gpuArray:doubleToSingle];, une fois par session) quand ses valeurs ne sont pas exactes en simple précision ; #strong[warning('off', 'Nelson:gpuArray:doubleToSingle')]; le coupe. Les sommes, #strong[var];, #strong[std];, #strong[cumsum]; et #strong[A\\b]; gardent leurs chiffres en simple précision : #strong[var]; et #strong[std]; utilisent les écarts à la moyenne, #strong[cumsum]; porte un terme d'erreur courant et #strong[A\\b]; raffine sa solution avec un résidu calculé en précision étendue. Les entrées réelles, #strong[logical];, complexes et creuses sont prises en charge.

 Une matrice creuse reste creuse sur le périphérique, stockée par lignes compressées en simple précision (#strong[issparse(G)]; est vrai ; #strong[gather]; rend la matrice creuse de l'hôte). Sur le périphérique : #strong[S \* X]; et #strong[X \* S]; avec #strong[X]; pleine, #strong[transpose]; et #strong[ctranspose];, #strong[full];, #strong[sparse(G)]; pour un gpuArray plein, #strong[nnz];, #strong[nonzeros];, #strong[find];, #strong[sum];, #strong[norm(S, 1)];, #strong[norm(S, inf)];, #strong[norm(S, 'fro')];, #strong[diag];, #strong[spfun];, les produits et quotients par un scalaire et les fonctions élément par élément qui gardent les zéros (#strong[abs];, #strong[sqrt];, #strong[round];, #strong[sin];...). Entre deux matrices creuses, sur le périphérique aussi : #strong[+];, #strong[-];, #strong[.\*];, #strong[max];, #strong[min];, #strong[S \* S]; (donc #strong[S^k];), #strong[kron];, la concaténation (#strong[\[S, T\]];, #strong[\[S; T\]];, #strong[cat]; ; un opérande plein est d'abord rendu creux), #strong[isequal];. Également sur le périphérique : #strong[S(i, j)]; avec des indices quelconques (deux-points, scalaires, vecteurs d'indices, masques logiques), #strong[tril];, #strong[triu];, #strong[reshape];, #strong[spones];, #strong[max(S, \[\], dim)];, #strong[min];, #strong[bounds];, #strong[trace];, #strong[isdiag];, #strong[istril];, #strong[istriu];, #strong[isbanded];, #strong[issymmetric];, #strong[ishermitian];, et #strong[sparse(i, j, v, m, n)]; à partir de vecteurs gpuArray (les entrées répétées sont additionnées). Une fonction élément par élément qui ne garde pas les zéros (#strong[cos];, #strong[exp];, #strong[S + 1];...) travaille sur la forme pleine : #strong[S + c]; et #strong[S - c]; donnent un résultat plein, les autres un résultat creux. #strong[pcg];, #strong[bicgstab];, #strong[cgs];, #strong[bicg];, #strong[qmr];, #strong[gmres];, #strong[minres]; #strong[lsqr]; et #strong[lsmr]; font leurs itérations sur le périphérique (une fonction est appelée avec #strong['notransp']; ou #strong['transp']; là où le solveur de l'hôte le fait), avec un préconditionneur diagonal appliqué sur place ; #strong[normest]; s'y exécute aussi. #strong[speye];, #strong[sprand];, #strong[sprandn]; et #strong[sprandsym]; acceptent #strong['like', G];. #strong[A \\ b]; creux, #strong[svds];, l'affectation et les fonctions restantes s'exécutent sur l'hôte et le résultat revient sur le périphérique ; un avertissement (#strong[Nelson:gpuArray:sparseOnHost];) le signale une fois par fonction.

 Une entrée réelle donne un résultat réel, afin de ne lire aucune valeur du périphérique : #strong[sqrt(G)];, #strong[log(G)];, #strong[asin(G)]; ou #strong[G.^y]; renvoient #strong[NaN]; pour un élément hors du domaine réel. Appelez la fonction sur #strong[complex(G)]; pour obtenir le résultat complexe.

 Les petites classes entières #strong[int8];, #strong[uint8];, #strong[int16]; et #strong[uint16]; sont préservées : leurs valeurs sont exactes en simple précision, l'arithmétique sature à l'intervalle de la classe et #strong[gather]; renvoie la classe d'origine.

 #strong[int32]; et #strong[uint32]; sont également préservées (stockées sous forme de bits entiers 32 bits bruts) : l'aller-retour, les opérations saturantes #strong[+];, #strong[-];, #strong[.\*];, #strong[.\/];, #strong[.\\];, le moins unaire, #strong[abs];, #strong[max];\/#strong[min]; (élément par élément et réductions), #strong[sum];, #strong[prod];, #strong[mean];, #strong[cumsum];, #strong[cumprod];, #strong[sort];, #strong[find];, la puissance entière (#strong[.^]; avec un exposant non négatif), les opérateurs relationnels et les opérations de remise en forme \/ d'indexation sont pris en charge. Les opérations sans signification entière (les fonctions mathématiques transcendantes élément par élément) déclenchent une erreur claire. Les classes entières 64 bits ne sont pas prises en charge.

 Les opérateurs élément par élément et les fonctions à deux entrées (#strong[+];, #strong[-];, #strong[.\*];, #strong[.\/];, #strong[.^];, opérateurs relationnels et logiques, #strong[max];, #strong[min];, #strong[atan2];, #strong[hypot];, #strong[mod];, #strong[rem];, fonctions bit à bit) appliquent l'expansion implicite : une dimension de longueur 1 est répétée pour correspondre à l'autre opérande, par exemple #strong[G - mean(G)]; ou une colonne plus une ligne.

 Les opérations élément par élément ne sont pas exécutées une à une : une chaîne comme #strong[sum(G .\* H + 1)]; est enregistrée puis compilée en un seul noyau quand sa valeur est nécessaire (affichage, #strong[gather];, indexation, ou fonction qui a besoin des données en mémoire). Les réductions et les fonctions à plusieurs sorties qui lisent les mêmes entrées partagent aussi un noyau. Les résultats sont ceux des opérations séparées.

 Pour une matrice carrée d'ordre 256 ou plus, #strong[A \\ b];, #strong[b \/ A];, #strong[linsolve];, #strong[lu]; et #strong[inv]; s'exécutent là où ils sont les plus rapides sur cet ordinateur : sur le périphérique, ou sur l'hôte en double précision (simple pour #strong[lu];), le résultat revenant sur le périphérique. Le choix est mesuré une fois par périphérique et gardé dans le cache disque (voir #strong[gpuDevice];).

 #strong[single];, #strong[double];, #strong[logical];, #strong[int8];, #strong[uint8];, #strong[int16];, #strong[uint16];, #strong[int32];, #strong[uint32]; et #strong[cast]; convertissent un gpuArray sur le périphérique : les valeurs sont arrondies à l'entier le plus proche (les moitiés en s'éloignant de zéro), saturées à l'intervalle de la classe, et #strong[NaN]; devient 0. #strong[double]; renvoie un gpuArray en simple précision, car le périphérique n'a pas de stockage double. Convertir des valeurs #strong[NaN]; ou complexes en #strong[logical];, des valeurs complexes en classe entière, ou toute valeur en classe entière 64 bits déclenche une erreur.

 #strong[arrayfun]; sur un gpuArray compile la fonction en un seul noyau. Une fonction anonyme dont le corps est une expression est prise en charge, ainsi qu'une fonction du chemin donnée par son handle ou son nom : ses variables scalaires locales, #strong[if];\/#strong[elseif];\/#strong[else];, #strong[while];, #strong[for]; sur un intervalle #strong[a:b]; ou #strong[a:s:b];, #strong[break];, #strong[continue];, #strong[return];, plusieurs sorties, les constantes #strong[pi];, #strong[eps];, #strong[Inf];, #strong[NaN];, et #strong[rand];\/#strong[randn]; avec un flux propre à chaque élément. Une construction que le noyau ne sait pas exécuter (indexation, #strong[switch];, appel d'une autre fonction...) est une erreur qui la nomme. #strong[pagefun]; applique une fonction à chaque page ; #strong[parallel.gpu.WGSLKernel]; exécute un noyau écrit en WGSL.

 Les constructeurs acceptent un nom de classe avant #strong['gpuArray']; (#strong[zeros(3, 'single', 'gpuArray')];) et existent en formes statiques : #strong[gpuArray.zeros];, #strong[ones];, #strong[eye];, #strong[rand];, #strong[randn];, #strong[randi];, #strong[randperm];, #strong[nan];, #strong[inf];, #strong[true];, #strong[false];, #strong[linspace];, #strong[logspace]; et #strong[colon];. #strong[gpurng]; contrôle le flux aléatoire, #strong[existsOnGPU]; teste une valeur et #strong[gpuDeviceTable]; liste le périphérique.

 Un GPU compatible est requis (voir #strong[canUseGPU];).

 Un tableau du périphérique peut aussi être créé directement avec #strong[zeros(sz, 'gpuArray')]; \/ #strong[ones(sz, 'gpuArray')];, ou avec la forme #strong['like']; #strong[zeros(sz, 'like', G)]; où #strong[G]; est un gpuArray.


== Exemple

``````matlab
A = single(rand(1000));
G = gpuArray(A);
R = gather(G .* G + sqrt(G));
class(G)
``````


== Voir aussi

#nlink(<gpu_engine:gather>)[gather];, #nlink(<gpu_engine:isgpuarray>)[isgpuarray];, #nlink(<gpu_engine:canUseGPU>)[canUseGPU];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
