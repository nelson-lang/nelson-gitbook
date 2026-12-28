# nelson.io.ZipArchive

Archive ZIP ouverte renvoyée par nelson.io.zip.open.

## 📝 Syntaxe

- z = nelson.io.zip.open(filename, mode)

## 📤 Argument de sortie

- z - un objet handle <b>nelson.io.ZipArchive</b>.

## 📄 Description


<b>nelson.io.ZipArchive</b> garde une archive ZIP ouverte entre les appels. 

Propriétés en lecture seule : <b>Source</b> (nom du fichier, vide pour une archive en mémoire), <b>Mode</b>, <b>Compression</b> et <b>Level</b> (valeurs par défaut des nouvelles entrées), <b>Encryption</b> ("none", ou la méthode qui chiffre les fichiers écrits : "aes256", "aes128" ou "zipcrypto") et <b>IsOpen</b>. Les archives chiffrées en AES-192 peuvent toujours être lues. 

Méthodes : <b>entries</b>, <b>read</b>, <b>readtext</b>, <b>write</b>, <b>add</b>, <b>tobytes</b>, <b>fopen</b> et <b>close</b>, avec les mêmes arguments que les fonctions <b>nelson.io.zip</b>, sans le premier. 

L'affichage de l'objet montre ces propriétés. La suppression de l'objet ferme l'archive.

## 💡 Exemple



```matlab
z = nelson.io.zip.open([], 'w', 'Compression', 'store')
z.write('a.txt', 'abc');
z.IsOpen
bytes = z.tobytes();
z.IsOpen

```


## 🔗 Voir aussi

[nelson.io.zip](../file_archiver/nelson_io_zip.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
| 2.0.0   | propriété Encryption ajoutée |

<!--
## 👤 Auteur

Allan CORNET
-->
