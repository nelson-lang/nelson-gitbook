#import "nelson_help.typ": *

= parallel.gpu.WGSLKernel <gpu_engine:parallel.gpu.WGSLKernel>

Un noyau de calcul écrit en WGSL, exécuté sur des arguments gpuArray.

== Syntaxe

- #raw("k = parallel.gpu.WGSLKernel(source)");
- #raw("k = parallel.gpu.WGSLKernel(source, entryPoint)");
- #raw("k = parallel.gpu.WGSLKernel(filename, entryPoint)");
- #raw("[out1, out2, ...] = feval(k, in1, in2, ...)");
- #raw("setConstantMemory(k, name, value, ...)");

== Argument d'entrée

/ source: le texte WGSL.
/ filename: un nom de fichier terminé par .wgsl qui contient la source.
/ entryPoint: le nom de la fonction de calcul à exécuter ; il peut être omis quand la source n'en a qu'une.
/ in1, in2...: les arguments : gpuArray, ou valeurs numériques de l'hôte envoyées au périphérique.

== Argument de sortie

/ k: un objet parallel.gpu.WGSLKernel.
/ out1, out2...: les arguments que le noyau écrit, dans l'ordre de leurs liaisons.

== Description

#strong[parallel.gpu.WGSLKernel]; compile un noyau écrit en WGSL, le langage de shaders de WebGPU, et l'exécute sur des arguments #strong[gpuArray]; avec #strong[feval];.

 L'argument numéro n est la liaison de stockage n-1 du groupe 0 : #strong[\@group(0) \@binding(0) var\<storage, read\> x : array\<f32\>;];. Chaque tableau contient des valeurs en simple précision ; un scalaire est un tableau d'un élément. Une liaison déclarée #strong[read\_write]; est une sortie : elle part d'une copie de son argument et elle est renvoyée, les arguments ne sont donc jamais modifiés. Un scalaire peut être passé dans un tableau d'un élément, ou comme constante (voir plus bas).

 Propriétés : #strong[EntryPoint];, #strong[NumRHSArguments]; (nombre d'arguments), #strong[MaxNumLHSArguments]; (nombre de sorties), #strong[ArgumentTypes]; (#strong['in single vector']; ou #strong['inout single vector']; pour chaque argument), #strong[MaxThreadsPerBlock]; (limite du périphérique), #strong[Source]; (en lecture seule) ; #strong[ThreadBlockSize]; et #strong[GridSize]; (modifiables).

 #strong[ThreadBlockSize]; est lu dans le #strong[\@workgroup\_size]; littéral du point d'entrée. Quand il change, #strong[feval]; compile la source avec la nouvelle taille ; elle doit rester dans #strong[MaxThreadsPerBlock]; et dans le #strong[MaxThreadBlockSize]; de #strong[gpuDevice];. #strong[GridSize]; est le nombre de groupes de travail \[x y z\] ; vide (par défaut), la grille a un fil pour chaque élément du premier argument.

 Une liaison uniforme du groupe 0 (#strong[\@group(0) \@binding(n) var\<uniform\> name : T;];) est une constante du noyau : #strong[setConstantMemory(k, name, value)]; lui donne sa valeur, utilisée par tous les #strong[feval]; suivants. Les octets de #strong[value]; remplissent l'uniforme dans l'ordre : #strong[single];, #strong[int32]; et #strong[uint32]; tels quels, #strong[double]; converti en #strong[single];, #strong[logical]; en #strong[u32];. #strong[feval]; lève une erreur tant qu'une constante n'a pas de valeur.

 Une source qui ne compile pas lève une erreur qui contient le message du compilateur WGSL, avec la ligne et la colonne.


== Exemple

``````matlab
if canUseGPU()
  source = [ ...
    '@group(0) @binding(0) var<storage, read> x : array<f32>;' newline ...
    '@group(0) @binding(1) var<storage, read_write> y : array<f32>;' newline ...
    '@compute @workgroup_size(64)' newline ...
    'fn twice(@builtin(global_invocation_id) gid : vec3<u32>) {' newline ...
    '  let i = gid.x;' newline ...
    '  if (i < arrayLength(&x)) { y[i] = 2.0 * x[i]; }' newline ...
    '}' newline];
  k = parallel.gpu.WGSLKernel(source, 'twice')
  x = gpuArray(single(1:10));
  y = feval(k, x, zeros(1, 10, 'single'))
end
``````


== Voir aussi

#nlink(<gpu_engine:gpuArray>)[gpuArray];, #nlink(<gpu_engine:gpuDevice>)[gpuDevice];, #nlink(<gpu_engine:gputimeit>)[gputimeit];, #nlink(<gpu_engine:existsOnGPU>)[existsOnGPU];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
