#import "nelson_help.typ": *

= nelson.io.TarArchive <file_archiver:class_TarArchive>

Archive tar ouverte renvoyée par nelson.io.tar.open.

== Syntaxe

- #raw("t = nelson.io.tar.open(source)");
- #raw("t = nelson.io.tar.open(filename, mode)");

== Argument de sortie

/ t: un objet handle #strong[nelson.io.TarArchive];.

== Description

#strong[nelson.io.TarArchive]; garde une archive tar ouverte entre les appels.

 Propriétés en lecture seule : #strong[Source]; (nom du fichier ou URL, vide pour une archive en mémoire), #strong[Mode]; ("r" ou "w"), #strong[Compression]; ("none", "gzip", "zstd", "xz", "bzip2", "lz4" ou "lzma"), #strong[Level]; et #strong[IsOpen];.

 Méthodes : #strong[entries];, #strong[read];, #strong[readtext];, #strong[write];, #strong[add];, #strong[fopen];, #strong[extract];, #strong[tobytes]; et #strong[close];, avec les mêmes arguments que les fonctions #strong[nelson.io.tar];, sans le premier.

 #strong[t.extract(outputfolder, Name, Value)]; accepte les options #strong[MaxExtractedSize]; (nombre total maximal d'octets écrits) et #strong[MaxCompressionRatio]; (taux maximal entre la taille totale des fichiers et la taille du fichier d'archive), toutes deux à Inf par défaut, comme #strong[untar];. Ces limites et l'espace disque libre de la destination sont contrôlés avant toute écriture.

 Les options 'Compression' et 'Level' de #strong[nelson.io.tar.open]; choisissent la compression d'un écrivain. Les niveaux vont de 0 à 9 pour gzip, xz et lzma, de 1 à 9 pour bzip2 et lz4, de 1 à 22 pour zstd, et -1 donne la valeur par défaut de la méthode. zstd et xz compressent sur plusieurs threads (voir maxNumCompThreads).

 #strong[extract]; restaure les dates et conserve les droits d'exécution (umask appliqué), sauf sous Windows. Sous Linux et macOS, un lien symbolique n'est restauré que si sa cible reste dans le dossier de destination ; les autres liens, les liens physiques et tous les liens sous Windows sont ignorés. Les noms avec '..' et l'écriture à travers un lien symbolique sont refusés.

 #strong[entries]; renvoie une table avec Name, Size, Modified (un datetime), Mode (bits de permission unix en double), IsFolder et IsLink.

 L'affichage de l'objet montre ces propriétés. La suppression de l'objet ferme l'archive ; si une entrée est encore écrite par un identificateur de fichier, l'archive est fermée à la fermeture de cet identificateur.


== Exemple

``````matlab
t = nelson.io.tar.open([], 'w', 'Compression', 'gzip')
t.write('a.txt', 'abc');
t.IsOpen
bytes = t.tobytes();
t.IsOpen
r = nelson.io.tar.open(bytes);
T = r.entries()
r.readtext('a.txt')
r.close();

``````


== Voir aussi

#nlink(<file_archiver:nelson_io_tar>)[nelson.io.tar];, #nlink(<file_archiver:class_ZipArchive>)[nelson.io.ZipArchive];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale, avec les options MaxExtractedSize et MaxCompressionRatio pour extract],
)

// Auteur: Allan CORNET
