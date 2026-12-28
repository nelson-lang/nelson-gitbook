# Inport


<p align="center">
<img src="Inport.svg" width="72"/>
</p>
Port d'entrée d'un modèle ou d'un sous-système.

## 📝 Syntaxe

- Block type: Inport

## 📄 Description


Port d'entrée d'un modèle ou d'un sous-système. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>Inport</code> | 
| Libellé | In | 

  

<b>Description</b> 

Les blocs Inport d'un niveau de diagramme sont ses entrées. Dans un sous-système, chaque Inport est un port d'entrée du bloc SubSystem, dans l'ordre du paramètre <code>Port</code> ; au niveau du modèle, ce sont les entrées du modèle : le vecteur d'entrée u de [linmod](../../nflow_engine/linmod.md), les entrées du code généré et d'un FMU exporté. 

Les numéros de port d'un niveau sont des entiers à partir de 1, chacun utilisé une fois : sinon la simulation s'arrête sur <code>duplicatePortNumber</code> ou <code>invalidPortNumber</code>, qui nomment les blocs. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucun port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Côté | 
| --- | --- | --- | 
| Port\_1 | Valeur du port d'entrée du niveau. | right | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Signification | 
| --- | --- | --- | 
| <code>Port</code> | 1 | Numéro du port (1..N) : fixe l'ordre des entrées du niveau. Un nouvel Inport prend le numéro suivant ; en supprimer un renumérote les autres. | 
| <code>name</code> |  | Nom du port (code généré, linmod, ports d'un sous-système) ; l'identifiant du bloc s'il est vide. | 
| <code>PortDimensions</code> | -1 | Dimensions du signal ; -1 les hérite. | 
| <code>OutDataTypeStr</code> | Inherit: auto | Type de données du signal (double, single, int8..uint64, boolean, ou Inherit: auto). | 
| <code>SampleTime</code> | -1 | Période d'échantillonnage ; -1 l'hérite. | 
| <code>Unit</code> | inherit | Unité physique du signal. | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Inport | 
| Famille | Blocs sources | 
| Phases | OUTPUT | 

 

<b>Algorithmes</b> 

- Bloc OUTPUT : sa sortie porte le signal qui entre dans le port d'entrée correspondant du bloc SubSystem (0 au niveau du modèle, sauf si linmod ou l'appelant le fixe). 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d'implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/From.cpp`



## 🔗 Voir aussi

[Outport](../../nflow_blocks/sink/Outport.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md), [From](../../nflow_blocks/source/From.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | nouveau bloc : le port d'entrée d'un niveau de diagramme |

<!--
## 👤 Auteur

Allan CORNET
-->
