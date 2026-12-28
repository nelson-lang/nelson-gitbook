# Parquet


    
Le module Parquet fournit le support des fichiers locaux Apache Parquet.

    
Il permet de lire et d'écrire des tables orientées colonnes, d'obtenir les métadonnées d'un fichier et de traiter un ou plusieurs fichiers Parquet avec un datastore et des filtres de lignes.

    
Les variables de table prises en charge incluent les valeurs logiques, les types entiers, les nombres flottants simple et double précision, le texte, les valeurs datetime, les durées, les tables imbriquées stockées comme colonnes struct, et les cellules homogènes de vecteurs primitifs stockées comme colonnes list.

  

## Functions

- [nelson.io.datastore.ParquetDatastore](class_ParquetDatastore.md) - Objet datastore pour fichiers Parquet.
- [nelson.io.parquet.ParquetInfo](class_ParquetInfo.md) - Objet de métadonnées retourné par parquetinfo.
- [nelson.io.RowFilter](class_RowFilter.md) - Objet qui stocke une expression de filtre de lignes.
- [parquetDatastore](parquetDatastore.md) - Créer un datastore pour un ou plusieurs fichiers Parquet.
- [parquetinfo](parquetinfo.md) - Retourner les métadonnées d'un fichier Parquet.
- [parquetread](parquetread.md) - Lire des données de table depuis un fichier Parquet.
- [parquetwrite](parquetwrite.md) - Écrire une table dans un fichier Parquet.
- [rowfilter](rowfilter.md) - Créer une expression de filtre de lignes.

