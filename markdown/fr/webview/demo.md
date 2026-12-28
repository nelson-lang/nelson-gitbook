# demo

Parcourir les exemples des modules Nelson et des toolboxes externes charges.

## 📝 Syntaxe

- demo()

## 📄 Description


<b>demo</b> ouvre la galerie d'exemples. Un nouvel appel actualise le catalogue et remet au premier plan la fenêtre existante. 

La galerie liste les exemples de chaque module charge, les modèles et scripts NFlow (un modèle NFlow s'ouvre dans l'éditeur de schémas-blocs) et les exemples des toolboxes externes. Exécuter un exemple laisse la galerie ouverte : plusieurs démonstrations peuvent être enchaînées. 

Sur le bureau, la galerie est une fenêtre séparée. Dans le bureau web, <b>demo</b> l'affiche comme un panneau <b>Exemples</b> ancre à cote de la fenêtre de commande (Aide > Exemples ouvre le même panneau) : une seule fenêtre de navigateur suffit. NFlow affiche la même galerie dans son volet Fichier > Exemples. 

Un module charge apparaît lorsque son manifeste <b>examples/index.json</b> est validé. Chaque entrée fournit un chemin relatif vers un script <b>.m</b>, un titre et une description ; les étiquettes et prérequis facultatifs servent au filtrage et a la préparation. 

<b>title</b> et <b>description</b> acceptent soit une chaîne, soit un objet contenant des chaînes non vides <b>en\_US</b> et/ou <b>fr\_FR</b>. Si la langue courante manque, l'autre langue prise en charge sert de repli. 

| Prérequis | Signification | 
| --- | --- | 
| gui | Bureau graphique ou backend graphique. | 
| network | Accès réseau a la ressource utilisée par le script. | 
| credentials | Données d'authentification fournies par l'utilisateur. | 
| compiler | Compilateur de code natif configuré. | 
| mpi | Environnement d'exécution et lanceur MPI. | 
| windows | Système d'exploitation Windows. | 
| python | Installation Python compatible. | 
| julia | Installation Julia compatible. | 
| audio-input | Périphérique d'entrée audio disponible. | 
| audio-output | Périphérique de sortie audio disponible. | 
| external-application | Application ou service local extérieur a Nelson. | 



## 💡 Exemple

Ouvrir ou actualiser la galerie d'exemples.

```matlab
demo()
```


## 🔗 Voir aussi

[web](../webview/web.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
