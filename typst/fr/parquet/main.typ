#import "nelson_help.typ": *

= Parquet

Le module Parquet fournit le support des fichiers locaux Apache Parquet.

 Il permet de lire et d'écrire des tables orientées colonnes, d'obtenir les métadonnées d'un fichier et de traiter un ou plusieurs fichiers Parquet avec un datastore et des filtres de lignes.

 Les variables de table prises en charge incluent les valeurs logiques, les types entiers, les nombres flottants simple et double précision, le texte, les valeurs datetime, les durées, les tables imbriquées stockées comme colonnes struct, et les cellules homogènes de vecteurs primitifs stockées comme colonnes list.

== Functions

- #nlink(<parquet:class_ParquetDatastore>)[nelson.io.datastore.ParquetDatastore]: Objet datastore pour fichiers Parquet.
- #nlink(<parquet:class_ParquetInfo>)[nelson.io.parquet.ParquetInfo]: Objet de métadonnées retourné par parquetinfo.
- #nlink(<parquet:class_RowFilter>)[nelson.io.RowFilter]: Objet qui stocke une expression de filtre de lignes.
- #nlink(<parquet:parquetDatastore>)[parquetDatastore]: Créer un datastore pour un ou plusieurs fichiers Parquet.
- #nlink(<parquet:parquetinfo>)[parquetinfo]: Retourner les métadonnées d'un fichier Parquet.
- #nlink(<parquet:parquetread>)[parquetread]: Lire des données de table depuis un fichier Parquet.
- #nlink(<parquet:parquetwrite>)[parquetwrite]: Écrire une table dans un fichier Parquet.
- #nlink(<parquet:rowfilter>)[rowfilter]: Créer une expression de filtre de lignes.


#nested[
#pagebreak(weak: true)
#include "class_ParquetDatastore.typ"
#pagebreak(weak: true)
#include "class_ParquetInfo.typ"
#pagebreak(weak: true)
#include "class_RowFilter.typ"
#pagebreak(weak: true)
#include "parquetDatastore.typ"
#pagebreak(weak: true)
#include "parquetinfo.typ"
#pagebreak(weak: true)
#include "parquetread.typ"
#pagebreak(weak: true)
#include "parquetwrite.typ"
#pagebreak(weak: true)
#include "rowfilter.typ"
]
