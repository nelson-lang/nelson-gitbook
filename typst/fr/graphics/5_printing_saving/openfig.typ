#import "../nelson_help.typ": *

= openfig <graphics:5_printing_saving.openfig>

Ouvre un fichier FIG Nelson.

== Syntaxe

- #raw("openfig()");
- #raw("openfig(filename)");
- #raw("openfig(filename, copies)");
- #raw("openfig(filename, visibility)");
- #raw("openfig(filename, copies, visibility)");
- #raw("fig = openfig(...)");

== Argument d'entrée

/ filename: Vecteur de caractères ou chaîne scalaire désignant un fichier Nelson #strong[.fig];. Si le nom n'a pas d'extension, #strong[openfig]; ajoute #strong[.fig];. La valeur par défaut est #strong[Untitled.fig];.
/ copies: #strong['new']; ou #strong['reuse'];. La valeur par défaut est #strong['new'];. Utilisez #strong['reuse']; pour retourner une figure déjà ouverte dont la propriété #strong[FileName]; correspond au fichier demandé.
/ visibility: #strong['visible']; ou #strong['invisible'];. Cette option remplace l'état visible enregistre après restauration ou réutilisation de la figure.

== Argument de sortie

/ fig: Objet graphique figure ouvert ou tableau d'objets graphiques figure. Si le fichier contient plusieurs figures enregistrées, toutes les figures restaurées sont retournées.

== Description

#strong[openfig()]; ouvre #strong[Untitled.fig];.

 #strong[openfig(filename)]; ouvre la ou les figures stockées dans #strong[filename]; et crée de nouveaux objets figure.

 #strong[openfig(filename, 'new')]; crée toujours de nouveaux objets figure. C'est le comportement par défaut.

 #strong[openfig(filename, 'reuse')]; cherche d'abord les figures ouvertes dont la propriété #strong[FileName]; correspond au chemin résolu. Si elles existent, elles sont retournées au lieu de charger une nouvelle copie.

 #strong[openfig(filename, visibility)]; ou #strong[openfig(filename, copies, visibility)]; contrôle si les figures restaurées ou réutilisées sont visibles.

 Chaque figure restaurée reçoit une propriété #strong[FileName]; égale au chemin #strong[.fig]; résolu. Cela permet aux appels suivants avec #strong['reuse']; de la retrouver.

 #strong[Avertissement :]; les fichiers #strong[.fig]; Nelson sont spécifiques a Nelson. Les fichiers qui n'ont pas été générés par Nelson ne sont pas pris en charge.

 Les objets restaurés sont de nouveaux objets graphiques. La plupart des propriétés persistantes enregistrées par #strong[savefig]; sont restaurées, tandis que les valeurs par défaut courantes et l'état d'exécution peuvent encore influencer les figures créées.


== Exemples

Enregistrer une figure, la fermer, puis la rouvrir plus tard.

``````matlab

x = linspace(0, 10);
y = sin(x);
f = figure('Visible', 'off');
plot(x, y);
title('Sine Wave');
xlabel('x ranges from 0 to 10');
ylabel('y = sin(x)');
figfile = [tempname(), '_SineWave.fig'];
savefig(f, figfile);
close(f);
restored = openfig(figfile, 'invisible');
assert(isgraphics(restored, 'figure'));
close(restored);

``````

Ouvrir une figure enregistrée invisible en état visible.

``````matlab

f = figure('Visible', 'off');
plot(1:5);
figfile = [tempname(), '_visible_on_open.fig'];
savefig(f, figfile);
close(f);
restored = openfig(figfile, 'visible');
assert(strcmp(char(get(restored, 'Visible')), 'on'));
close(restored);

``````

Réutiliser une figure déjà ouverte.

``````matlab

f = figure('Visible', 'off');
plot([3 1 4 1 5]);
figfile = [tempname(), '_reuse_example.fig'];
savefig(f, figfile);
close(f);
first = openfig(figfile, 'invisible');
second = openfig(figfile, 'reuse', 'invisible');
assert(isequal(first, second));
close(first);

``````

Ouvrir un fichier contenant plusieurs figures.

``````matlab

figs(1) = figure('Visible', 'off');
plot(1:4);
figs(2) = figure('Visible', 'off');
stairs([4 2 3]);
figfile = [tempname(), '_many_figures.fig'];
savefig(figs, figfile);
close(figs);
restored = openfig(figfile, 'invisible');
assert(isequal(numel(restored), 2));
close(restored);

``````


== Voir aussi

#nlink(<graphics:5_printing_saving.savefig>)[savefig];, #nlink(<graphics:2_graphics_objects.1_object_management.figure>)[figure];, #nlink(<graphics:2_graphics_objects.1_object_management.close>)[close];, #nlink(<hdf5:loadnh5>)[loadnh5];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
