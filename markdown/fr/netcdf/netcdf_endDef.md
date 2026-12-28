# netcdf.endDef

Termine le mode définition d'un fichier netCDF.

## 📝 Syntaxe

- netcdf.endDef(ncid)

## 📥 Argument d'entrée

- ncid - Identifiant numérique d'un fichier ou groupe netCDF ouvert.
- filename - Chemin du fichier netCDF à créer, ouvrir ou modifier.
- mode - Mode numérique construit avec les constantes netCDF lorsque nécessaire.

## 📤 Argument de sortie

- none - Cette fonction ne retourne pas de valeur.

## 📄 Description


netcdf.endDef expose une opération bas niveau de la bibliothèque netCDF. 

Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.

## 💡 Exemple

Exemple copiable pour netcdf.endDef.

```matlab
filename = [tempdir(), 'help_netcdf_endDef.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
netcdf.defDim(ncid, 'x', 3);
netcdf.endDef(ncid);
netcdf.close(ncid);
```


## 🔗 Voir aussi

[netcdf.create](../netcdf/netcdf_create.md), [netcdf.open](../netcdf/netcdf_open.md), [netcdf.close](../netcdf/netcdf_close.md), [netcdf.getConstant](../netcdf/netcdf_getConstant.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
