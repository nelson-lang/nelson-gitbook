#import "nelson_help.typ": *

= writelines <stream_manager:writelines>

Écrire des lignes de texte dans un fichier.

== Syntaxe

- #raw("writelines(lines, filename)");
- #raw("writelines(lines, filename, Name, Value)");

== Argument d'entrée

/ lines: un vecteur de caractères, un tableau de chaînes ou un tableau de cellules de vecteurs de caractères : lignes à écrire. Les tableaux sont écrits par colonne. Une chaîne manquante est écrite comme une ligne vide.
/ filename: un vecteur de caractères ou une chaîne scalaire : nom du fichier à écrire.
/ LineEnding: un vecteur de caractères ou une chaîne scalaire non vide : texte écrit entre les lignes. Défaut : '\\r\\n' sous Windows, '\\n' sur les autres plateformes. Les séquences d'échappement \\n, \\r, \\t, \\b, \\f, \\v et \\\\ sont interprétées.
/ Encoding: un vecteur de caractères ou une chaîne scalaire : encodage du fichier. Défaut : 'UTF-8', écrit sans marque d'ordre des octets. Un caractère que l'encodage ne peut pas représenter est écrit avec le caractère de substitution (0x1A).
/ WriteMode: 'overwrite' (défaut) ou 'append' : remplacer le contenu du fichier ou ajouter les lignes à la fin du fichier.
/ TrailingLineEndingRule: 'auto' (défaut), 'always' ou 'never' : écriture ou non d'une fin de ligne après la dernière ligne.

== Description

#strong[writelines(lines, filename)]; écrit les éléments de #strong[lines]; dans le fichier #strong[filename];, un par ligne. Le texte est écrit tel quel : les fins de ligne contenues dans un élément ne sont pas converties et les séquences d'échappement ne sont pas interprétées.

 Avec 'auto', une fin de ligne est ajoutée après la dernière ligne si celle-ci n'est pas vide et ne se termine pas déjà par #strong[LineEnding];. Un dernier élément vide termine déjà le texte : aucune fin de ligne n'est ajoutée après lui, sauf s'il est le seul élément. Sans aucune ligne, 'auto' et 'always' écrivent une seule fin de ligne et 'never' n'écrit rien.

 Avec #strong[WriteMode]; à 'append', un fichier absent est créé. Si le fichier n'est pas vide et ne se termine pas par #strong[LineEnding];, une fin de ligne est d'abord écrite pour que les nouvelles lignes commencent sur une nouvelle ligne.

 Les noms et les valeurs des options ne tiennent pas compte de la casse et peuvent être abrégés si le préfixe est unique.


== Exemple

Écrire des lignes puis les relire.

``````matlab
filename = [tempdir(), 'example_writelines.txt'];
writelines(["Paris"; "Berlin"; "Rome"], filename);
S = readlines(filename)
writelines("Madrid", filename, 'WriteMode', 'append');
S = readlines(filename, 'EmptyLineRule', 'skip')
writelines({'a', 'b', 'c'}, filename, 'LineEnding', ';', 'TrailingLineEndingRule', 'never');
txt = fileread(filename)
``````


== Voir aussi

#nlink(<stream_manager:readlines>)[readlines];, #nlink(<stream_manager:filewrite>)[filewrite];, #nlink(<stream_manager:fprintf>)[fprintf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
