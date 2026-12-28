# dlgenerategateway

Génère une gateway C++

## 📝 Syntaxe

- dlgenerategateway(destinationdir, module\_name, builtin\_table)

## 📥 Argument d'entrée

- destinationdir - a string: destination directory where is generated the gateway file.
- module\_name - a string: module name exposed in Nelson.
- builtin\_table - une cellule de cellules {nom exposé dans Nelson, nombre d'arguments de sortie, nombre d'arguments d'entrée, type de fonction native (optionnel), mode de surcharge (optionnel)}

## 📄 Description


<b>dlgenerategateway</b> génère une gateway C++ utilisée par<b>addmodule</b>. 

Le type de fonction native indique comment la fonction C++ est appelée et ce qu'elle fait de l'espace de travail de son appelant : 

- <b>'CPP\_BUILTIN'</b> (par défaut) : la fonction reçoit uniquement ses entrées. 
- <b>'CPP\_BUILTIN\_WITH\_EVALUATOR'</b> : la fonction reçoit aussi l'évaluateur ; les variables de l'appelant lui sont rendues visibles avant chaque appel. 
- <b>'CPP\_BUILTIN\_WITH\_EVALUATOR\_NO\_CALLER\_WORKSPACE'</b> : la fonction reçoit l'évaluateur mais ne lit ni ne modifie jamais les variables de son appelant (pas d'eval, pas de recherche de variable, pas de nargin ni d'inputname, pas de callback utilisateur), les appels sont donc plus rapides. 
- <b>'CPP\_BUILTIN\_WITH\_EVALUATOR\_CALLER\_WORKSPACE\_ACCESS'</b> : la fonction reçoit l'évaluateur et lit ou modifie les variables de son appelant, comme eval, clear ou load ; elles lui sont rendues visibles avant l'appel et relues après. 

Le mode de surcharge est <b>'NLS\_OVERLOAD\_AUTO\_ON'</b> (par défaut) ou <b>'NLS\_OVERLOAD\_AUTO\_OFF'</b>.

## 💡 Exemple

Génère la passerelle d'un module nommé my_module avec deux fonctions natives

```matlab
dlgenerategateway(tempdir(), 'my_module', {{'cpp_sum', 1, 2}; {'cpp_sub', 2, 3}});
text = fileread([tempdir(), 'Gateway.cpp'])
```


## 🔗 Voir aussi

[addmodule](../modules_manager/addmodule.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | types de fonctions natives 'CPP_BUILTIN_WITH_EVALUATOR_NO_CALLER_WORKSPACE' et 'CPP_BUILTIN_WITH_EVALUATOR_CALLER_WORKSPACE_ACCESS'. |

<!--
## 👤 Auteur

Allan CORNET
-->
