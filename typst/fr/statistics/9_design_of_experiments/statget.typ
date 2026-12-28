#import "../nelson_help.typ": *

= statget <statistics:9_design_of_experiments.statget>

Accéder aux valeurs de champs dans les structures d'options statistiques.

== Syntaxe

- #raw("val = statget(options, field)");
- #raw("val = statget(options, field, defaultData)");

== Argument d'entrée

/ options: structure scalaire d'options.
/ field: nom de champ ou début unique d'un nom de champ.
/ defaultData: valeur retournée lorsque le champ trouve est vide.

== Argument de sortie

/ val: valeur du champ, valeur par défaut ou tableau vide lorsque le champ n'est pas trouvé de façon unique.

== Description

#strong[statget]; retourne une valeur depuis une structure d'options. Les noms de champs sont comparés sans tenir compte de la casse et peuvent être abrégés lorsque l'abréviation est unique.


== Fonction(s) utilisée(s)

statset kmeans

== Exemples

Lire une valeur dans une structure d'options.

``````matlab
opts = statset('kmeans');
statget(opts, 'MaxI')
``````

Retourner une valeur par défaut lorsque le champ est vide.

``````matlab
opts = statset();
statget(opts, 'TolX', 1e-6)
``````

