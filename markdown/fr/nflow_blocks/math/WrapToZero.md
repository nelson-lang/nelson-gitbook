# WrapToZero


<p align="center">
<img src="WrapToZero.svg" width="72"/>
</p>
Sort 0 quand l entrée atteint Threshold, sinon la transmet telle quelle.

## 📝 Syntaxe

- Type de bloc : WrapToZero

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Sort 0 quand l entrée atteint Threshold, sinon la transmet telle quelle. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Opérations mathématiques | 
| Type | <code>WrapToZero</code> | 
| Libellé | Wrap To Zero | 

  

<b>Description</b> 

Sort 0 quand l'entrée atteint ou dépasse <code>Threshold</code>, sinon transmet l'entrée inchangée (Wrap To Zéro). Retour algébrique pur, élément par élément. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Threshold</code> | 255 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | WrapToZero | 
| Famille | Opérations mathématiques | 
| Taille rendue | 80 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = (u >= Threshold) ? 0 : u. 

<b>Équation ou règle</b> 
$$y = \begin{cases} 0 & u \ge \text{Threshold} \\ u & \text{otherwise} \end{cases}$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/WrapToZero.cpp`


## 💡 Exemple

Avec Threshold = 5 : l'entrée 7 est ramenée a 0, l'entrée 3 passe.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',7)), struct('id','g','type','WrapToZero','inputs',1,'outputs',1,'params',struct('Threshold',5)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','g','fromIndex',0,'toIndex',0), struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[Saturate](../../nflow_blocks/nonlinear/Saturate.md), [DeadZone](../../nflow_blocks/nonlinear/DeadZone.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
