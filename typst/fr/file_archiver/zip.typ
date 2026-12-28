#import "nelson_help.typ": *

= zip <file_archiver:zip>

Compresser des fichiers dans une archive zip.

== Syntaxe

- #raw("res = zip(zipname, files)");
- #raw("res = zip(zipname, files, rootdir)");

== Argument d'entrée

/ zipname: une chaîne : fichier de destination de l'archive zip. '.zip' est ajouté seulement quand le nom n'a pas d'extension ; toute autre extension (par exemple '.nlx' ou '.fmu') est conservée.
/ files: un vecteur de caractères, un tableau de cellules de vecteurs de caractères, ou un tableau de chaînes : noms des fichiers ou dossiers à compresser.
/ rootdir: un vecteur de caractères ou une chaîne : chemin racine pour les fichiers à compresser. Les noms relatifs de files sont cherchés et stockés relativement à rootdir, avec ou sans '\/' final.

== Argument de sortie

/ res: un tableau de cellules de vecteurs de caractères contenant les noms des fichiers inclus dans l'archive zip.

== Description

#strong[zip]; compresse des fichiers et des répertoires dans une archive zip.

 Les noms peuvent utiliser les jokers '\*' (des caractères quelconques) et '?' (un caractère).

 Un nom absolu est stocké relativement à son dossier parent : 'C:\/data\/a.txt' donne 'a.txt', et le dossier 'C:\/data' donne des entrées 'data\/...'.

 En cas d'erreur, l'archive partielle est supprimée.

 Un dossier ajoute ses fichiers et ses sous-dossiers vides ; seuls les dossiers vides ont leur propre entrée, et ils sont listés sans '\/' final. Un joker qui désigne un dossier ajoute son contenu.

 Chaque entrée conserve la date de modification de son fichier.

 Les fichiers de plus de 4 Go et les archives de plus de 65535 entrées sont écrits au format ZIP64.

 Les fichiers sont compressés l'un après l'autre et écrits dans l'ordre.

 Ctrl+C arrête la compression et supprime l'archive partielle.


== Exemple

``````matlab
folder = [tempdir(), createGUID()];
mkdir(folder);
filewrite([folder, '/a.txt'], 'first file');
filewrite([folder, '/b.txt'], 'second file');
zip([tempdir(), 'test.zip'], folder)

``````


== Voir aussi

#nlink(<file_archiver:unzip>)[unzip];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], ['.zip' ajouté à un nom d'archive sans extension, noms des entrées relatifs à rootdir ou au dossier parent des noms absolus.],
)

// Auteur: Allan CORNET
