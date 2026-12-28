# RelationalOperator


<p align="center">
<img src="RelationalOperator.svg" width="192"/>
</p>
Compare deux signaux d entrée.

## 📝 Syntaxe

- Block type: RelationalOperator

## 📥 Argument d'entrée

- input ports - 2 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Compare deux signaux d entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs logiques | 
| Type | <code>RelationalOperator</code> | 
| Libellé | Relational | 

  

<b>Description</b> 

Compare deux signaux d'entrée et produit 1 quand <code>u1 Operator u2</code> est vrai, sinon 0. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=30 | 
| Port\_2 | Signal numérique lu par le bloc. | left | x=0, y=50 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=100, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Operator</code> | >= | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Operator</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | RelationalOperator | 
| Famille | Blocs logiques | 
| Taille graphique | 100 x 80 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. L entrée 1 est requise. 
- <code>Operator</code> vaut <code>==</code>, <code>~=</code>, <code><</code>, <code><=</code>, <code>>=</code> et <code>></code> ; <code>~=</code> est l'inégalité. 
- Toute autre valeur est refusée avant une simulation, avant une génération de code et par NFlow.validate, avec une erreur qui nomme la valeur attendue (voir block\_names). 
- L entrée 2 vaut 0 par défaut si elle est déconnectée. 

<b>Équation ou règle</b> 
$$y = \begin{cases} 1, & u_1 \;\mathrm{Operator}\; u_2 \\ 0, & \mathrm{sinon} \end{cases} \qquad \mathrm{Operator} \in \{=\!=,\; \neq,\; <,\; \le,\; \ge,\; >\}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/RelationalOperator.cpp`



## 🔗 Voir aussi

[CompareToConstant](../../nflow_blocks/logic/CompareToConstant.md), [CompareToZero](../../nflow_blocks/logic/CompareToZero.md), [Switch](../../nflow_blocks/utility/Switch.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | valeurs de paramètres du standard de fait : ==, ~=, <, <=, >=, > |

<!--
## 👤 Auteur

Allan CORNET
-->
