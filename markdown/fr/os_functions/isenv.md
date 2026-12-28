# isenv

Détermine si une variable d'environnement existe.

## 📝 Syntaxe

- tf = isenv(env\_name)

## 📥 Argument d'entrée

- env\_name - chaîne scalaire, vecteur de caractères, tableau de chaînes, tableau de cellules de vecteurs de caractères : nom de la variable d'environnement.

## 📤 Argument de sortie

- tf - logique : true si la variable d'environnement est définie, false sinon.

## 📄 Description


<b>isenv</b> renvoie <b>true</b> si la variable d'environnement <b>env\_name</b> est définie dans l'environnement du processus courant, même si sa valeur est vide. 

Si <b>env\_name</b> est un tableau de chaînes ou un tableau de cellules non scalaire, alors <b>tf</b> a les mêmes dimensions que <b>env\_name</b>.

## 💡 Exemple



```matlab
setenv('MY_ENV_VAR', 'funvalue')
isenv('MY_ENV_VAR')
isenv('A_VARIABLE_THAT_DOES_NOT_EXIST')
isenv(["MY_ENV_VAR", "A_VARIABLE_THAT_DOES_NOT_EXIST"])

```


## 🔗 Voir aussi

[getenv](../os_functions/getenv.md), [setenv](../os_functions/setenv.md), [unsetenv](../os_functions/unsetenv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
