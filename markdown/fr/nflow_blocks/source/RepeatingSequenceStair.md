# RepeatingSequenceStair


<p align="center">
<img src="RepeatingSequenceStair.svg" width="72"/>
</p>
Escalier périodique : une entrée de OutValues par échantillon, en boucle.

## 📝 Syntaxe

- Type de bloc : RepeatingSequenceStair

## 📥 Argument d'entrée

- ports d'entrée - Aucun port d entrée (ce bloc n en a aucun).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Escalier périodique : une entrée de OutValues par échantillon, en boucle. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Source | 
| Type | <code>RepeatingSequenceStair</code> | 
| Libellé | Repeating Séquence Stair | 

  

<b>Description</b> 

Une source en escalier périodique sans entrée. Émet une valeur du vecteur <code>OutValues</code> par échantillon, chacune maintenue un pas, et reboucle depuis le début une fois la fin atteinte. Un vecteur vide sort 0 ; une seule valeur agit comme une constante. 

<b>Ports</b> 

Ce bloc n'a aucun port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>OutValues</code> | [0 1 2 3 2 1] | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | RepeatingSequenceStair | 
| Famille | Source | 
| Taille rendue | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| État interne ou historique | oui | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : out = OutValues[index]. UPDATE : index = (index + 1) mod N. 

<b>Équation ou règle</b> 
$$y_k = \text{OutValues}[k \bmod N]$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/RepeatingSequenceStair.cpp`


## 💡 Exemple

Répéter la séquence 10, 20, 30.

```matlab
d.blocks={ struct('id','r','type','RepeatingSequenceStair','inputs',0,'outputs',1,'params',struct('OutValues',[10 20 30])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[RepeatingSequenceInterpolated](../../nflow_blocks/source/RepeatingSequenceInterpolated.md), [CounterLimited](../../nflow_blocks/source/CounterLimited.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
