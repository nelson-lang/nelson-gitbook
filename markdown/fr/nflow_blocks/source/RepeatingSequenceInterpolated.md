# RepeatingSequenceInterpolated


<p align="center">
<img src="RepeatingSequenceInterpolated.svg" width="72"/>
</p>
Source périodique linéaire par morceaux interpolant une table (TimeValues, OutValues).

## 📝 Syntaxe

- Type de bloc : RepeatingSequenceInterpolated

## 📥 Argument d'entrée

- ports d'entrée - Aucun port d entrée (ce bloc n en a aucun).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Source périodique linéaire par morceaux interpolant une table (TimeValues, OutValues). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Source | 
| Type | <code>RepeatingSequenceInterpolated</code> | 
| Libellé | Repeating Séquence Interpolated | 

  

<b>Description</b> 

Une source périodique linéaire par morceaux sans entrée. La table <code>TimeValues</code>/<code>OutValues</code> définit une période (période = dernier TimeValues) ; la sortie interpole linéairement la table a t ramène dans [0, période) et reboucle. Sans état (fonction pure du temps). 

<b>Ports</b> 

Ce bloc n'a aucun port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>TimeValues</code> | [0 1 2] | 
| <code>OutValues</code> | [0 2 0] | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | RepeatingSequenceInterpolated | 
| Famille | Source | 
| Taille rendue | 80 x 80 | 
| Phases | OUTPUT | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : tm = mod(t, période) ; out = interpolation linéaire de OutValues sur TimeValues en tm. 

<b>Équation ou règle</b> 
$$y(t) = \text{interp}\big(\text{TimeValues}, \text{OutValues}, t \bmod T\big)$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/RepeatingSequenceInterpolated.cpp`


## 💡 Exemple

Une onde triangulaire de période 1 s de [0 0.5 1] -> [0 1 0].

```matlab
d.blocks={ struct('id','r','type','RepeatingSequenceInterpolated','inputs',0,'outputs',1,'params',struct('TimeValues',[0 0.5 1],'OutValues',[0 1 0])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[RepeatingSequenceStair](../../nflow_blocks/source/RepeatingSequenceStair.md), [SignalGenerator](../../nflow_blocks/source/SignalGenerator.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
