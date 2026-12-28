# echo

Contrôle l'écho lors de l'exécution des scripts.

## 📝 Syntaxe

- state = echo()
- echo()
- echo('on')
- echo('off')

## 📥 Argument d'entrée

- 'on' - activer le mode écho (par défaut)
- 'off' - désactiver le mode écho

## 📤 Argument de sortie

- state - une chaîne : 'on' ou 'off'

## 📄 Description


<b>echo('off')</b> désactive le mode écho. 

Sans arguments d'entrée ou de sortie, la commande <b>echo</b> bascule l'état d'écho courant.

## 💡 Exemple

an example

```matlab
R = echo
echo('on')
A = 1+1
echo('off')
A = A+1
echo(R)
A
```


## 🔗 Voir aussi

[disp](../display_format/disp.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
