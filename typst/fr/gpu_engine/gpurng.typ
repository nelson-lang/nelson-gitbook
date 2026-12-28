#import "nelson_help.typ": *

= gpurng <gpu_engine:gpurng>

Contrôle les nombres aléatoires tirés sur le GPU.

== Syntaxe

- #raw("gpurng(seed)");
- #raw("gpurng('default')");
- #raw("gpurng('shuffle')");
- #raw("gpurng(settings)");
- #raw("settings = gpurng");
- #raw("previous = gpurng(seed)");

== Argument d'entrée

/ seed: un entier positif ou nul inférieur à 2^32.
/ settings: une structure rendue par gpurng : ses champs Seed et State restaurent le flux.

== Argument de sortie

/ settings: une structure avec les champs Type ('CounterHash'), Seed et State.

== Description

#strong[rand]; et #strong[randn]; appelés avec #strong['gpuArray']; tirent leurs nombres d'un générateur à compteur : la valeur d'un élément ne dépend que de la graine, du numéro d'appel et de la position de l'élément, jamais de la taille du tableau ni du partage du travail entre les fils.

 #strong[gpurng(seed)]; démarre le flux d'une graine ; la même graine donne les mêmes nombres. #strong[gpurng('default')]; équivaut à #strong[gpurng(0)];, le flux dont le module part. #strong[gpurng('shuffle')]; prend la graine dans l'horloge. #strong[settings \= gpurng]; sauvegarde le flux et #strong[gpurng(settings)]; le restaure.

 Le flux n'est pas celui du #strong[rand]; de l'hôte : les nombres diffèrent de ceux de l'hôte pour une même graine.


== Exemple

``````matlab
if canUseGPU()
  gpurng(7);
  a = gather(rand(3, 1, 'gpuArray'));
  gpurng(7);
  b = gather(rand(3, 1, 'gpuArray'));
  isequal(a, b)
end
``````


== Voir aussi

#nlink(<gpu_engine:gpuArray>)[gpuArray];, #nlink(<gpu_engine:gpuDevice>)[gpuDevice];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
