# From


<p align="center">
<img src="From.svg" width="72"/>
</p>
Lit le signal du bloc Goto de même étiquette.

## 📝 Syntaxe

- Block type: From

## 📄 Description


Lit le signal du bloc Goto de même étiquette. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>From</code> | 
| Libellé | From | 

  

<b>Description</b> 

Le bloc From délivre le signal qui entre dans le bloc Goto de même <code>GotoTag</code>, dans le même niveau de diagramme : une paire Goto/From remplace un fil. 

Un bloc From doit trouver son bloc Goto : sinon la simulation s'arrête sur l'erreur <code>unmatchedFromTag</code>, qui nomme le bloc et l'étiquette. Une entrée de modèle est un bloc [Inport](../../nflow_blocks/source/Inport.md), pas un bloc From sans Goto. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucun port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Côté | 
| --- | --- | --- | 
| Port\_1 | Signal écrit par le bloc Goto de même étiquette. | right | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Signification | 
| --- | --- | --- | 
| <code>GotoTag</code> | A | Étiquette du bloc Goto à lire, dans le même niveau de diagramme. | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | From | 
| Famille | Blocs sources | 
| Phases | OUTPUT | 

 

<b>Algorithmes</b> 

- Bloc OUTPUT. 
- Recopie le signal qui alimente le bloc Goto de même GotoTag (forme, type et complexité compris). 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d'implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/From.cpp`



## 🔗 Voir aussi

[Goto](../../nflow_blocks/sink/Goto.md), [Inport](../../nflow_blocks/source/Inport.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | renommé depuis labelSource (un type du standard de fait) ; son étiquette est GotoTag seulement |

<!--
## 👤 Auteur

Allan CORNET
-->
