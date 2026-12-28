# netcdf.inqFormat

Détermine le format d'un fichier netCDF.

## 📝 Syntaxe

- format = netcdf.inqFormat(ncid)

## 📥 Argument d'entrée

- ncid - Identifiant numérique d'un fichier ou groupe netCDF ouvert.
- filename - Chemin du fichier netCDF à créer, ouvrir ou modifier.
- mode - Mode numérique construit avec les constantes netCDF lorsque nécessaire.

## 📤 Argument de sortie

- format - Constante numérique de format netCDF.

## 📄 Description


netcdf.inqFormat expose une opération bas niveau de la bibliothèque netCDF. 

Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.

## 💡 Exemple

Exemple copiable pour netcdf.inqFormat.

```matlab
filename = [tempdir(), 'help_netcdf_inqFormat.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
netcdf.close(ncid);
ncid = netcdf.open(filename, netcdf.getConstant('NC_NOWRITE'));
format = netcdf.inqFormat(ncid);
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
