# nelson.io.TarArchive

Archive tar ouverte renvoyée par nelson.io.tar.open.

## 📝 Syntaxe

- t = nelson.io.tar.open(source)
- t = nelson.io.tar.open(filename, mode)

## 📤 Argument de sortie

- t - un objet handle <b>nelson.io.TarArchive</b>.

## 📄 Description


<b>nelson.io.TarArchive</b> garde une archive tar ouverte entre les appels. 

Propriétés en lecture seule : <b>Source</b> (nom du fichier ou URL, vide pour une archive en mémoire), <b>Mode</b> ("r" ou "w"), <b>Compression</b> ("none", "gzip", "zstd", "xz", "bzip2", "lz4" ou "lzma"), <b>Level</b> et <b>IsOpen</b>. 

Méthodes : <b>entries</b>, <b>read</b>, <b>readtext</b>, <b>write</b>, <b>add</b>, <b>fopen</b>, <b>extract</b>, <b>tobytes</b> et <b>close</b>, avec les mêmes arguments que les fonctions <b>nelson.io.tar</b>, sans le premier. 

<b>t.extract(outputfolder, Name, Value)</b> accepte les options <b>MaxExtractedSize</b> (nombre total maximal d'octets écrits) et <b>MaxCompressionRatio</b> (taux maximal entre la taille totale des fichiers et la taille du fichier d'archive), toutes deux à Inf par défaut, comme <b>untar</b>. Ces limites et l'espace disque libre de la destination sont contrôlés avant toute écriture. 

Les options 'Compression' et 'Level' de <b>nelson.io.tar.open</b> choisissent la compression d'un écrivain. Les niveaux vont de 0 à 9 pour gzip, xz et lzma, de 1 à 9 pour bzip2 et lz4, de 1 à 22 pour zstd, et -1 donne la valeur par défaut de la méthode. zstd et xz compressent sur plusieurs threads (voir maxNumCompThreads). 

<b>extract</b> restaure les dates et conserve les droits d'exécution (umask appliqué), sauf sous Windows. Sous Linux et macOS, un lien symbolique n'est restauré que si sa cible reste dans le dossier de destination ; les autres liens, les liens physiques et tous les liens sous Windows sont ignorés. Les noms avec '..' et l'écriture à travers un lien symbolique sont refusés. 

<b>entries</b> renvoie une table avec Name, Size, Modified (un datetime), Mode (bits de permission unix en double), IsFolder et IsLink. 

L'affichage de l'objet montre ces propriétés. La suppression de l'objet ferme l'archive ; si une entrée est encore écrite par un identificateur de fichier, l'archive est fermée à la fermeture de cet identificateur.

## 💡 Exemple



```matlab
t = nelson.io.tar.open([], 'w', 'Compression', 'gzip')
t.write('a.txt', 'abc');
t.IsOpen
bytes = t.tobytes();
t.IsOpen
r = nelson.io.tar.open(bytes);
T = r.entries()
r.readtext('a.txt')
r.close();

```


## 🔗 Voir aussi

[nelson.io.tar](../file_archiver/nelson_io_tar.md), [nelson.io.ZipArchive](../file_archiver/class_ZipArchive.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale, avec les options MaxExtractedSize et MaxCompressionRatio pour extract |

<!--
## 👤 Auteur

Allan CORNET
-->
