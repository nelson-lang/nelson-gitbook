# CompareToConstant


<p align="center">
<img src="CompareToConstant.svg" width="192"/>
</p>
Compare une entrée à une constante.

## 📝 Syntaxe

- Block type: CompareToConstant

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Compare une entrée à une constante. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs logiques | 
| Type | <code>CompareToConstant</code> | 
| Libellé | Compare Const | 

  

<b>Description</b> 

Compare le signal d'entrée à la constante <code>const</code> et produit 1 quand <code>u relop const</code> est vrai, sinon 0. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=100, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>relop</code> | >= | 
| <code>const</code> | 0 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>relop</code> 
- <code>const</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | CompareToConstant | 
| Famille | Blocs logiques | 
| Taille graphique | 100 x 80 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. Le premier port d entrée est requis. 
- <code>relop</code> vaut <code>==</code>, <code>~=</code>, <code><</code>, <code><=</code>, <code>>=</code> et <code>></code> ; <code>~=</code> est l'inégalité. 
- Toute autre valeur est refusée avant une simulation, avant une génération de code et par NFlow.validate, avec une erreur qui nomme la valeur attendue (voir block\_names). 
- <code>const</code> est résolu numériquement. 

<b>Équation ou règle</b> 
$$y = \begin{cases} 1, & u \;\mathrm{relop}\; \mathrm{const} \\ 0, & \mathrm{sinon} \end{cases} \qquad \mathrm{relop} \in \{=\!=,\; \neq,\; <,\; \le,\; \ge,\; >\}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/CompareToConstant.cpp`



## 🔗 Voir aussi

[CompareToZero](../../nflow_blocks/logic/CompareToZero.md), [RelationalOperator](../../nflow_blocks/logic/RelationalOperator.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | valeurs de paramètres du standard de fait : ==, ~=, <, <=, >=, > |

<!--
## 👤 Auteur

Allan CORNET
-->
