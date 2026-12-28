# unix

Exécuter des commandes avec l'interpréteur du système d'exploitation.

## 📝 Syntaxe

- status = unix(command)
- [status, output, duration] = unix(command)
- [status, outputs, duration] = unix(commands)

## 📥 Argument d'entrée

- command - chaîne scalaire ou vecteur de caractères : commande à exécuter dans l'interpréteur du système d'exploitation.
- commands - tableau de chaînes ou cellule de vecteurs de caractères exécutés comme plusieurs commandes.
- timeouts - scalaire ou vecteur de durées maximales en secondes.

## 📤 Argument de sortie

- status - code de sortie entier renvoyé par la commande.
- output - texte capture depuis la sortie de la commande.
- duration - durée d'exécution en millisecondes.

## 📄 Description


unix exécute une commande ou une collection de commandes via l'interpréteur du système d'exploitation et renvoie les codes de sortie. 

Avec des sorties, Nelson peut aussi renvoyer les textes produits et les durées d'exécution. unix suit le même modèle d'exécution que system.

## Fonction(s) utilisée(s)


    system
  

## 💡 Exemple

Exécuter une commande shell et capturer sa sortie.

```matlab
[status, output] = unix('echo Nelson')
```


## 🔗 Voir aussi

[system](../os_functions/system.md), [dos](../os_functions/dos.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
