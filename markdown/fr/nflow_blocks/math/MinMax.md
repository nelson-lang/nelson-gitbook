# MinMax


<p align="center">
<img src="MinMax.svg" width="192"/>
</p>
Minimum ou maximum des entrées, ou des éléments d'une entrée.

## 📝 Syntaxe

- Type de bloc : MinMax

## 📥 Argument d'entrée

- ports d'entrée - Inputs port(s) d entrée (1 par défaut).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Minimum ou maximum des entrées, ou des éléments d'une entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs mathématiques | 
| Type | <code>MinMax</code> | 
| Libellé | MinMax | 

  

<b>Description</b> 

<code>Function</code> choisit <code>min</code> ou <code>max</code>. <code>Inputs</code> donne le nombre de ports d'entrée. Avec une seule entrée, le bloc donne le minimum ou le maximum des éléments de cette entrée (un scalaire). Avec deux entrées ou plus, il travaille élément par élément, avec expansion des scalaires : chaque élément de sortie est le minimum ou le maximum des éléments correspondants des entrées. 

Les signaux entiers, int64 et uint64 compris, sont comparés exactement. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 ... Port\_N | Signaux numériques lus par le bloc (N = Inputs). | gauche | répartis régulièrement | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Minimum ou maximum. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Function</code> | min | 
| <code>Inputs</code> | 1 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | MinMax | 
| Famille | Blocs mathématiques | 
| Taille rendue | 80 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | double, single et types entiers | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : une entrée, réduit ses éléments par min ou max ; plusieurs entrées, les combine élément par élément. 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/MinMax.cpp`


## 💡 Exemple

Maximum de deux constantes, et minimum des éléments d'un vecteur.

```matlab
d.blocks={ struct('id','a','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2)), struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',-3)), struct('id','m','type','MinMax','inputs',2,'outputs',1,'params',struct('Function','max','Inputs','2')), struct('id','v','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[4 -1 7])), struct('id','r','type','MinMax','inputs',1,'outputs',1,'params',struct('Function','min','Inputs','1')), struct('id','w1','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y_max','SaveFormat','Array')), struct('id','w2','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y_min','SaveFormat','Array')) };
d.connections={ struct('from','a','to','m','fromIndex',0,'toIndex',0), struct('from','b','to','m','fromIndex',0,'toIndex',1), struct('from','v','to','r','fromIndex',0,'toIndex',0), struct('from','m','to','w1','fromIndex',0,'toIndex',0), struct('from','r','to','w2','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[Sum](../../nflow_blocks/math/Sum.md), [Product](../../nflow_blocks/math/Product.md), [Saturate](../../nflow_blocks/nonlinear/Saturate.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | remplace les anciens blocs minimum et maximum (voir block_names) ; paramètres Function et Inputs, réduction sur les éléments d'une entrée |

<!--
## 👤 Auteur

Allan CORNET
-->
