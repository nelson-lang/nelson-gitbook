# mfilename

Nom du fichier en cours d'exécution.

## 📝 Syntaxe

- name = mfilename()
- name = mfilename('fullpath')
- name = mfilename('fullpathext')

## 📥 Argument d'entrée

- option - chaîne optionnelle : 'fullpath' renvoie le chemin sans extension et 'fullpathext' inclut l'extension.

## 📤 Argument de sortie

- name - chaîne contenant le nom du script ou de la fonction courante. Le résultat est vide lorsqu'aucun fichier n'est en cours d'exécution.

## 📄 Description


mfilename renvoie le nom de la fonction ou du script en cours d'exécution. 

Avec une option, la fonction peut renvoyer une forme qualifiée par le chemin prise en charge par Nelson. 

Le chemin complet utilise le séparateur renvoyé par filesep : '\\' sous Windows et '/' sur les autres plateformes.

## Fonction(s) utilisée(s)


    nfilename
  

## 💡 Exemple

Interroger le nom du fichier courant. Dans la fenêtre de commande, le résultat est vide.

```matlab
name = mfilename()
nameWithPath = mfilename('fullpath')
```


## 🔗 Voir aussi

[nfilename](../core/nfilename.md), [run](../core/run.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
