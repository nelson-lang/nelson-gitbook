# netcdf.open

Ouvre une source de données netCDF.

## 📝 Syntaxe

- ncid = netcdf.open(filename, mode)

## 📥 Argument d'entrée

- ncid - Identifiant numérique d'un fichier ou groupe netCDF ouvert.
- filename - Chemin du fichier netCDF à créer, ouvrir ou modifier.
- mode - Mode numérique construit avec les constantes netCDF lorsque nécessaire.

## 📤 Argument de sortie

- ncid - Identifiant numérique du fichier ou groupe netCDF.

## 📄 Description


netcdf.open expose une opération bas niveau de la bibliothèque netCDF. 

Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.

## 💡 Exemple

Exemple copiable pour netcdf.open.

```matlab
filename = [tempdir(), 'help_netcdf_open.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
netcdf.close(ncid);
ncid = netcdf.open(filename, netcdf.getConstant('NC_NOWRITE'));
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
