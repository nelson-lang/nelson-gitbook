# netcdf.setFill

Définit le mode de remplissage netCDF.

## 📝 Syntaxe

- oldMode = netcdf.setFill(ncid, fillmode)

## 📥 Argument d'entrée

- ncid - Identifiant numérique d'un fichier ou groupe netCDF ouvert.
- filename - Chemin du fichier netCDF à créer, ouvrir ou modifier.
- mode - Mode numérique construit avec les constantes netCDF lorsque nécessaire.

## 📤 Argument de sortie

- oldMode - Valeur retournée par la syntaxe indiquée ci-dessus.

## 📄 Description


netcdf.setFill expose une opération bas niveau de la bibliothèque netCDF. 

Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.

## 💡 Exemple

Exemple copiable pour netcdf.setFill.

```matlab
filename = [tempdir(), 'help_netcdf_setFill.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
oldFill = netcdf.setFill(ncid, netcdf.getConstant('NC_NOFILL'));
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
