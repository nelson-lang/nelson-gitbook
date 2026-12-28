# comment


<p align="center">
<img src="comment.svg" width="72"/>
</p>
Ajoute un texte d annotation non exécute au diagramme.

## 📝 Syntaxe

- Block type: comment

## 📄 Description


Ajoute un texte d annotation non exécute au diagramme. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs utilitaires | 
| Type | <code>comment</code> | 
| Libellé | Comment | 

  

<b>Description</b> 

Ajoute un texte d annotation non exécute au diagramme. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>CommentText</code> |  | 
| <code>ShowBorder</code> | true | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>CommentText</code> 
- <code>ShowBorder</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | comment | 
| Famille | Blocs utilitaires | 
| Taille graphique | 220 x 120 | 
| Phases | none | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Aucun handler numérique natif et aucun port de signal. 
- Utilisé par l éditeur et le rendu pour le texte de commentaire et l affichage de bordure. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

Runtime: registre de famille, chemin UI ou codegen; aucun fichier runtime natif dédie trouvé.


## 🔗 Voir aussi

[SubSystem](../../nflow_blocks/utility/SubSystem.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
