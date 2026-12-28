# SignalConversion


<p align="center">
<img src="SignalConversion.svg" width="72"/>
</p>
Passe-plat qui recopie son entrée vers sa sortie inchangée (point de conversion).

## 📝 Syntaxe

- Type de bloc : SignalConversion

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Passe-plat qui recopie son entrée vers sa sortie inchangée (point de conversion). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Utilitaires | 
| Type | <code>SignalConversion</code> | 
| Libellé | Signal Conversion | 

  

<b>Description</b> 

Un passe-plat qui recopie son entrée vers sa sortie sans la modifier. Il marque un point de conversion de signal explicite dans un diagramme (frontière de copie contigue / spécification de signal) ; la valeur est identique, c'est donc une identité élément par élément. Scalaire ou vecteur. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=25 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=90, y=25 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| *aucun* |  | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | SignalConversion | 
| Famille | Utilitaires | 
| Taille rendue | 90 x 50 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = in, élément par élément. 

<b>Équation ou règle</b> 
$$y = u$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/SignalConversion.cpp`


## 💡 Exemple

L'entrée 5 passe inchangée a 5.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',5)), struct('id','s','type','SignalConversion','inputs',1,'outputs',1,'params',struct()), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','s','fromIndex',0,'toIndex',0), struct('from','s','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[DataTypeConversion](../../nflow_blocks/utility/DataTypeConversion.md), [Reshape](../../nflow_blocks/utility/Reshape.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
