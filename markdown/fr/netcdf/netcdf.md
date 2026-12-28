# netcdf

Interface bas niveau du paquet NetCDF.

## 📝 Syntaxe

- netcdf.method(...)
- netcdf.getConstant(name)

## 📥 Argument d'entrée

- method - nom d'une opération NetCDF bas niveau statique.
- name - nom de constante accepté par getConstant.

## 📤 Argument de sortie

- varargout - sorties renvoyées par l'opération bas niveau sélectionnée.

## 📄 Description


netcdf est une classe qui regroupe les opérations NetCDF bas niveau sous forme de méthodes statiques. 

Utilisez les fonctions haut niveau ncinfo, ncread, ncwrite et fonctions associées lorsque cela convient a la tâche.

## Fonction(s) utilisée(s)


    NetCDF C library
  

## 💡 Exemple

Interroger la version de la bibliothèque NetCDF liée.

```matlab
versionText = netcdf.inqLibVers()
```


## 🔗 Voir aussi

[ncinfo](../netcdf/ncinfo.md), [ncread](../netcdf/ncread.md), [ncwrite](../netcdf/ncwrite.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
