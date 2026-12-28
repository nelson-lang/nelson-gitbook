# constraint


<p align="center">
<img src="constraint.svg" width="72"/>
</p>
État algébrique (différentiel-algébrique) résolu par le solveur DAE.

## 📝 Syntaxe

- Type de bloc : constraint

## 📥 Argument d'entrée

- ports d'entrée - 1 port d entrée : le résidu de contrainte g.

## 📤 Argument de sortie

- ports de sortie - 1 port de sortie : l état algébrique z.

## 📄 Description


État algébrique (différentiel-algébrique) résolu par le solveur DAE. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs continus | 
| Type | <code>constraint</code> | 
| Étiquette | Constraint | 

  

<b>Description</b> 

Le bloc Constraint introduit un état <b>algebrique</b> <b>z</b> (sa sortie). Il n a pas de dérivée propre ; le solveur DAE ajusté <b>z</b> pour annuler le signal d entrée <b>g</b>. Cablez le diagramme pour que l entrée calcule le résidu de contrainte <b>g(z, x) = 0</b> (typiquement en utilisant la sortie z du bloc), et le solveur maintient le système sur cette variété. 

Ce bloc n a de sens que sous le solveur différentiel-algébrique : mettez le <code>solver</code> du modèle a <code>dae</code>. Sous un autre solveur, ou en code C / Rust génère, il est rejeté avec un message clair (pas de lowering explicite pour un système différentiel-algébrique). 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Le résidu de contrainte g, annulé par le solveur. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | L état algébrique z déterminé par le solveur. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>InitialCondition</code> | 0 | 

 

La condition initiale n est qu une estimation de départ pour z ; le solveur la raffine vers une valeur cohérente avec IDACalcIC. 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | constraint | 
| Famille | Blocs continus | 
| Taille rendue | 80 x 80 | 
| Phases | INIT, OUTPUT, DERIVATIVE | 
| État interne ou historique | un état algébrique (masse-0) | 
| Type de données du signal | valeurs numériques double | 

 

<b>Équation ou règle</b> 
$$0 = g(z, x),\qquad y = z$$
 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/constraint.cpp`



## 🔗 Voir aussi

[Integrator](../../nflow_blocks/continuous/Integrator.md), [StateSpace](../../nflow_blocks/continuous/StateSpace.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
