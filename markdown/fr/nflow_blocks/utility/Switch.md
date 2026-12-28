# Switch


<p align="center">
<img src="Switch.svg" width="192"/>
</p>
Transmet la première ou la troisième entrée selon l'entrée de commande (Criteria, Threshold).

## 📝 Syntaxe

- Block type: Switch

## 📥 Argument d'entrée

- input ports - 3 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Transmet la première ou la troisième entrée selon l'entrée de commande (Criteria, Threshold). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs utilitaires | 
| Type | <code>Switch</code> | 
| Libellé | Switch | 

  

<b>Description</b> 

Transmet l'entrée 1 vers la sortie quand l'entrée de commande u2 (entrée 2) satisfait <code>Criteria</code>, sinon transmet l'entrée 3. <code>Criteria</code> compare u2 à <code>Threshold</code>. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Première entrée de données, transmise quand le critère est vérifié. | left | x=0, y=0 | 
| Port\_2 | Entrée de commande u2, testée par Criteria. | left | x=0, y=40 | 
| Port\_3 | Seconde entrée de données, transmise sinon. | left | x=0, y=80 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Criteria</code> | u2 >= Threshold | 
| <code>Threshold</code> | 0 | 

 

<code>Criteria</code> accepte <code>u2 >= Threshold</code> (par défaut), <code>u2 > Threshold</code> et <code>u2 ~= 0</code> ; <code>Threshold</code> est ignoré par <code>u2 ~= 0</code>. 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Criteria</code> 
- <code>Threshold</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Switch | 
| Famille | Blocs utilitaires | 
| Taille graphique | 80 x 80 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. 
- L'entrée 1 est la première entrée de données, l'entrée 2 l'entrée de commande u2, l'entrée 3 la seconde entrée de données. 
- <code>u2 >= Threshold</code> transmet l'entrée 1 quand u2 >= Threshold ; <code>u2 > Threshold</code> transmet l'entrée 1 quand u2 > Threshold ; <code>u2 ~= 0</code> transmet l'entrée 1 quand u2 n'est pas nul. Sinon l'entrée 3 est transmise. 
- Toute autre valeur de <code>Criteria</code> est refusée avant une simulation, avant une génération de code et par NFlow.validate, avec une erreur qui nomme la valeur attendue (voir block\_names). Pour remplacer un ancien critère d'inégalité avec un Threshold non nul, soustrayez d'abord Threshold de l'entrée de commande. 
- Passage par zéro : la surface u2 - Threshold (u2 pour <code>u2 ~= 0</code>) arrête les solveurs à pas variable à l'instant de commutation. 
- Les générations de code C et Rust suivent <code>Criteria</code> et <code>Threshold</code>. 

<b>Équation ou règle</b> 
$$y = \begin{cases} u_1, & c(u_2) \\ u_3, & \mathrm{sinon} \end{cases} \qquad c(u_2) \in \{\, u_2 \ge \mathrm{Threshold},\; u_2 > \mathrm{Threshold},\; u_2 \neq 0 \,\}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/Switch.cpp`



## 🔗 Voir aussi

[CompareToConstant](../../nflow_blocks/logic/CompareToConstant.md), [RelationalOperator](../../nflow_blocks/logic/RelationalOperator.md), [ManualSwitch](../../nflow_blocks/utility/ManualSwitch.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | valeurs de paramètres du standard de fait : Criteria "u2 >= Threshold", "u2 > Threshold" ou "u2 ~= 0" |

<!--
## 👤 Auteur

Allan CORNET
-->
