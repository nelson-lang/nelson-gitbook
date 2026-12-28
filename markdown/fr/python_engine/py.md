# py

Proxy d'espace de noms Python.

## 📝 Syntaxe

- p = py()
- p.module.function(...)

## 📤 Argument de sortie

- p - objet proxy d'espace de noms Python.
- pyValue - objet Python renvoyé par la fonction appelée.

## 📄 Description


py renvoie un objet proxy utilisé pour accéder aux fonctions intégrées et aux modules Python depuis Nelson. 

Utilisez l'accès par attribut sur l'objet renvoyé pour importer des modules ou appeler des fonctions Python.

## Fonction(s) utilisée(s)


    pyenv
  

## 💡 Exemple

Appeler une fonction intégrée Python via le proxy d'espace de noms.

```matlab
p = py();
pyValue = p.int(42)
```


## 🔗 Voir aussi

[pyenv](../python_engine/pyenv.md), [pyrun](../python_engine/pyrun.md), [pyrunfile](../python_engine/pyrunfile.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
