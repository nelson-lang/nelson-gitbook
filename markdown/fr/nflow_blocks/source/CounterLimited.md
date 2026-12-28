# CounterLimited


<p align="center">
<img src="CounterLimited.svg" width="72"/>
</p>
Compteur incremental qui revient à 0 dès qu il atteint UpperLimit.

## 📝 Syntaxe

- Type de bloc : CounterLimited

## 📥 Argument d'entrée

- ports d'entrée - Aucun port d entrée (ce bloc n en a aucun).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Compteur incremental qui revient à 0 dès qu il atteint UpperLimit. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Source | 
| Type | <code>CounterLimited</code> | 
| Libellé | Counter Limited | 

  

<b>Description</b> 

Un compteur incremental sans entrée qui se replie a un plafond configurable. Démarre a 0 et s'incrémente de 1 à chaque pas ; une fois <code>UpperLimit</code> atteint, il revient à 0 au pas suivant, donc la sortie balaie 0, 1, ..., UpperLimit, 0, ... 

<b>Ports</b> 

Ce bloc n'a aucun port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>UpperLimit</code> | 7 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | CounterLimited | 
| Famille | Source | 
| Taille rendue | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| État interne ou historique | oui | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : out = count. UPDATE : count = (count >= UpperLimit) ? 0 : count + 1. 

<b>Équation ou règle</b> 
$$y_k = k \bmod (\text{UpperLimit}+1)$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/CounterLimited.cpp`


## 💡 Exemple

Un compteur limite à 3 parcourt 0,1,2,3,0,1,...

```matlab
d.blocks={ struct('id','c','type','CounterLimited','inputs',0,'outputs',1,'params',struct('UpperLimit',3)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[CounterFree-Running](../../nflow_blocks/source/CounterFree-Running.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
