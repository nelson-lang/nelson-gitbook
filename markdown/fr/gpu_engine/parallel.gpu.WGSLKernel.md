# parallel.gpu.WGSLKernel

Un noyau de calcul écrit en WGSL, exécuté sur des arguments gpuArray.

## 📝 Syntaxe

- k = parallel.gpu.WGSLKernel(source)
- k = parallel.gpu.WGSLKernel(source, entryPoint)
- k = parallel.gpu.WGSLKernel(filename, entryPoint)
- [out1, out2, ...] = feval(k, in1, in2, ...)
- setConstantMemory(k, name, value, ...)

## 📥 Argument d'entrée

- source - le texte WGSL.
- filename - un nom de fichier terminé par .wgsl qui contient la source.
- entryPoint - le nom de la fonction de calcul à exécuter ; il peut être omis quand la source n'en a qu'une.
- in1, in2... - les arguments : gpuArray, ou valeurs numériques de l'hôte envoyées au périphérique.

## 📤 Argument de sortie

- k - un objet parallel.gpu.WGSLKernel.
- out1, out2... - les arguments que le noyau écrit, dans l'ordre de leurs liaisons.

## 📄 Description


<b>parallel.gpu.WGSLKernel</b> compile un noyau écrit en WGSL, le langage de shaders de WebGPU, et l'exécute sur des arguments <b>gpuArray</b> avec <b>feval</b>. 

L'argument numéro n est la liaison de stockage n-1 du groupe 0 : <b>@group(0) @binding(0) var<storage, read> x : array<f32>;</b>. Chaque tableau contient des valeurs en simple précision ; un scalaire est un tableau d'un élément. Une liaison déclarée <b>read\_write</b> est une sortie : elle part d'une copie de son argument et elle est renvoyée, les arguments ne sont donc jamais modifiés. Un scalaire peut être passé dans un tableau d'un élément, ou comme constante (voir plus bas). 

Propriétés : <b>EntryPoint</b>, <b>NumRHSArguments</b> (nombre d'arguments), <b>MaxNumLHSArguments</b> (nombre de sorties), <b>ArgumentTypes</b> (<b>'in single vector'</b> ou <b>'inout single vector'</b> pour chaque argument), <b>MaxThreadsPerBlock</b> (limite du périphérique), <b>Source</b> (en lecture seule) ; <b>ThreadBlockSize</b> et <b>GridSize</b> (modifiables). 

<b>ThreadBlockSize</b> est lu dans le <b>@workgroup\_size</b> littéral du point d'entrée. Quand il change, <b>feval</b> compile la source avec la nouvelle taille ; elle doit rester dans <b>MaxThreadsPerBlock</b> et dans le <b>MaxThreadBlockSize</b> de <b>gpuDevice</b>. <b>GridSize</b> est le nombre de groupes de travail [x y z] ; vide (par défaut), la grille a un fil pour chaque élément du premier argument. 

Une liaison uniforme du groupe 0 (<b>@group(0) @binding(n) var<uniform> name : T;</b>) est une constante du noyau : <b>setConstantMemory(k, name, value)</b> lui donne sa valeur, utilisée par tous les <b>feval</b> suivants. Les octets de <b>value</b> remplissent l'uniforme dans l'ordre : <b>single</b>, <b>int32</b> et <b>uint32</b> tels quels, <b>double</b> converti en <b>single</b>, <b>logical</b> en <b>u32</b>. <b>feval</b> lève une erreur tant qu'une constante n'a pas de valeur. 

Une source qui ne compile pas lève une erreur qui contient le message du compilateur WGSL, avec la ligne et la colonne.

## 💡 Exemple



```matlab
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
```


## 🔗 Voir aussi

[gpuArray](../gpu_engine/gpuArray.md), [gpuDevice](../gpu_engine/gpuDevice.md), [gputimeit](../gpu_engine/gputimeit.md), [existsOnGPU](../gpu_engine/existsOnGPU.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
