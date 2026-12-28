# rehash

Réinitialise le cache des répertoires du chemin de recherche de Nelson.

## 📝 Syntaxe

- rehash
- rehash path
- rehash(option)

## 📥 Argument d'entrée

- option - un vecteur de caractères ou une chaîne scalaire : 'path', 'toolbox', 'pathreset', 'toolboxreset' ou 'toolboxcache'. Chaque option réanalyse le chemin et recharge les fichiers modifiés.

## 📄 Description


<b>rehash()</b> réinitialise le cache des répertoires du chemin de recherche de Nelson. 

Les fichiers de fonction, de script, privés et de classe modifiés sur le disque (date d'écriture ou taille) depuis leur chargement sont rechargés à leur prochain appel. 

Cela se produit à chaque commande exécutée depuis l'invite, pour les fichiers des dossiers ajoutés par <b>addpath</b>, du dossier courant et du chemin utilisateur. 

Vous devriez utiliser <b>rehash()</b> uniquement lorsque vous exécutez un fichier .m qui met à jour un autre fichier .m et l'appelle avant de revenir à l'invite.

## 💡 Exemple



```matlab
rehash()
```


## 🔗 Voir aussi

[addpath](../functions_manager/addpath.md), [path](../functions_manager/path.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | les fichiers modifiés sont rechargés depuis l'invite et par rehash ; argument option ajouté. |

<!--
## 👤 Auteur

Allan CORNET
-->
