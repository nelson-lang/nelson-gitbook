# argv

Arguments de la ligne de commande de Nelson.

## 📝 Syntaxe

- args = argv()
- args = argv('user')

## 📥 Argument d'entrée

- 'user' - renvoie seulement les arguments situés après le séparateur de ligne de commande <b>--</b>.

## 📤 Argument de sortie

- args - un tableau de cellules contenant des chaînes de caractères.

## 📄 Description


<b>argv()</b> renvoie un tableau de cellules contenant les arguments complets de la ligne de commande Nelson. 

Le premier élément du tableau contient le chemin de l'exécutable lancé. 

<b>argv('user')</b> renvoie uniquement les arguments places après <b>--</b>. Le séparateur lui-même n'est pas retourné. 

Si la ligne de commande ne contient pas <b>--</b>, <b>argv('user')</b> renvoie un tableau de cellules vide. 

Quand un test est exécuté par <b>test\_run</b>, <b>argv('user')</b> peut contenir des arguments utilisateur fournis par le gestionnaire de tests, par exemple des options de contrôle du démarrage placées après <b>--</b>. 

Les guillemets utilisés pour grouper des arguments sont traités par le système d'exploitation ou le shell avant le démarrage de Nelson. Nelson conserve les arguments tels qu'ils sont reçus.

## 💡 Exemples



```matlab
argv()
```


```matlab
argv('user')
```


```matlab
nelson-cli -e "disp(argv('user')); quit" -- "a b" "c d"
```


## 🔗 Voir aussi

[executable](../engine/executable.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
