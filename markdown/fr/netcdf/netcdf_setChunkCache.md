# netcdf.setChunkCache

Définit les réglages par défaut du cache de blocs netCDF.

## 📝 Syntaxe

- netcdf.setChunkCache(size, nelems, preemption)

## 📥 Argument d'entrée

- size - Taille numérique utilisée par l'opération netCDF.
- nelems - Nombre d'éléments du cache netCDF.
- preemption - Valeur de priorité du cache netCDF.

## 📤 Argument de sortie

- none - Cette fonction ne retourne pas de valeur.

## 📄 Description


netcdf.setChunkCache expose une opération bas niveau de la bibliothèque netCDF. 

Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.

## 💡 Exemple

Exemple copiable pour netcdf.setChunkCache.

```matlab
[cacheSize, nelems, preemption] = netcdf.getChunkCache();
netcdf.setChunkCache(cacheSize, nelems, preemption);
[cacheSize2, nelems2, preemption2] = netcdf.getChunkCache()
```


## 🔗 Voir aussi

[netcdf.getChunkCache](../netcdf/netcdf_getChunkCache.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
