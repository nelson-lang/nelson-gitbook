# tar

Archiver des fichiers dans un fichier tar.

## 📝 Syntaxe

- entrynames = tar(tarfilename, files)
- entrynames = tar(tarfilename, files, rootfolder)

## 📥 Argument d'entrée

- tarfilename - une chaîne : fichier d'archive tar de destination. '.tar' est ajouté si le nom n'a pas d'extension.
- files - un vecteur de caractères, un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : noms des fichiers ou dossiers à archiver. Les jokers '\*' et '?' sont acceptés.
- rootfolder - un vecteur de caractères ou une chaîne : dossier où sont cherchés les noms relatifs de files, et à partir duquel les noms des entrées sont construits (par défaut : dossier courant).

## 📤 Argument de sortie

- entrynames - un tableau de cellules de vecteurs de caractères : noms triés des entrées écrites dans l'archive.

## 📄 Description


<b>tar</b> archive des fichiers et des dossiers dans un fichier tar. Un dossier est ajouté avec tout son contenu. 

La compression suit l'extension du nom de l'archive : '.tar.gz' ou '.tgz' donne gzip, '.tar.zst' ou '.tzst' donne Zstandard, '.tar.xz' ou '.txz' donne xz, '.tar.bz2', '.tbz2' ou '.tbz' donne bzip2, '.tar.lz4' donne lz4, '.tar.lzma' ou '.tlz' donne lzma. Tout autre nom donne un fichier tar simple. 

zstd et xz compressent sur plusieurs threads (voir maxNumCompThreads). La sortie gzip n'a pas de date dans son en-tête : les mêmes fichiers donnent la même archive. 

Les archives sont écrites au format ustar, avec des en-têtes pax pour les noms longs ou non ASCII et pour les fichiers de plus de 8 Gio. 

Ctrl+C arrête la compression et supprime l'archive partielle.

## 💡 Exemple



```matlab
folder = tempname();
mkdir(folder);
filewrite(fullfile(folder, 'a.txt'), 'first file');
filewrite(fullfile(folder, 'b.txt'), 'second file');
tarfilename = fullfile(folder, 'texts.tgz');
entrynames = tar(tarfilename, '*.txt', folder)
filenames = untar(tarfilename, fullfile(folder, 'out'))
rmdir(folder, 's');

```


## 🔗 Voir aussi

[untar](../file_archiver/untar.md), [nelson.io.tar](../file_archiver/nelson_io_tar.md), [gzip](../file_archiver/gzip.md), [zip](../file_archiver/zip.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
