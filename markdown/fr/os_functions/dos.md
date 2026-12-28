# dos

Exécuter une commande avec l'interpréteur du système d'exploitation.

## 📝 Syntaxe

- status = dos(command)
- [status, output, duration] = dos(command)

## 📥 Argument d'entrée

- command - chaîne scalaire ou vecteur de caractères : commande à exécuter dans l'interpréteur du système d'exploitation.
- '-echo' - indicateur optionnel qui affiche aussi la sortie de la commande dans la fenêtre de commande.

## 📤 Argument de sortie

- status - code de sortie entier renvoyé par la commande.
- output - texte capture depuis les sorties standard et erreur.
- duration - durée d'exécution en millisecondes.

## 📄 Description


dos exécute une commande via l'interpréteur du système d'exploitation et renvoie le code de sortie. 

Avec des sorties, Nelson peut aussi renvoyer le texte produit par la commande et la durée d'exécution. dos suit le même modèle d'exécution que system.

## Fonction(s) utilisée(s)


    system
  

## 💡 Exemple

Exécuter une commande shell et capturer sa sortie.

```matlab
[status, output] = dos('echo Nelson')
```


## 🔗 Voir aussi

[system](../os_functions/system.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
