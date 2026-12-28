#import "../nelson_help.typ": *

= UnitConversion <nflow_blocks:math.UnitConversion>


#block-icon(image("UnitConversion.svg"))

Convertit un signal d'une unité dans une autre.

== Syntaxe

- #raw("Block type: UnitConversion");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Convertit un signal d'une unité dans une autre.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs mathématiques], 
  [Type], [#raw("UnitConversion");], 
  [Libellé], [Unit Conversion], 
)
  #strong[Description];

 Donne l'entrée, exprimée en #strong[InputUnit];, en #strong[OutputUnit];. Chaque unité est ramenée à un facteur et un décalage par rapport aux unités de base SI (kg, m, s, A, K, mol, cd) et au radian ; les deux unités doivent avoir les mêmes dimensions.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=40], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("InputUnit");], [m], 
  [#raw("OutputUnit");], [mm], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("InputUnit");
- #raw("OutputUnit"); #strong[Unités];

 Une unité est un produit de facteurs séparés par #strong[.]; ou #strong[\*]; ; les facteurs placés après #strong[\/]; sont au dénominateur, et un exposant entier suit un facteur (#raw("m/s2");, #raw("kg.m2/s2");, #raw("s^-1");, #raw("km/h");). Un facteur est un symbole, éventuellement précédé d'un préfixe SI (Y Z E P T G M k h da d c m u n p f a z y).

 Symboles : #raw("1");, #raw("%");, #raw("g");, #raw("t");, #raw("lb");, #raw("m");, #raw("in");, #raw("ft");, #raw("mi");, #raw("s");, #raw("min");, #raw("h");, #raw("d");, #raw("A");, #raw("K");, #raw("degC");, #raw("degF");, #raw("degR");, #raw("mol");, #raw("cd");, #raw("rad");, #raw("sr");, #raw("deg");, #raw("rev");, #raw("rpm");, #raw("Hz");, #raw("N");, #raw("lbf");, #raw("Pa");, #raw("bar");, #raw("atm");, #raw("psi");, #raw("J");, #raw("Wh");, #raw("eV");, #raw("W");, #raw("C");, #raw("V");, #raw("F");, #raw("Ohm");, #raw("S");, #raw("Wb");, #raw("T");, #raw("H");, #raw("l");, #raw("L");.

 Les décalages de #raw("degC"); et #raw("degF"); s'appliquent à une température absolue écrite seule ; dans une unité composée (#raw("degC/s");) l'unité est un écart et n'a pas de décalage. Des unités incompatibles ou inconnues arrêtent la simulation à l'initialisation.

 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [UnitConversion], 
  [Famille], [Blocs mathématiques], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT résout les deux unités et arrête la simulation si une unité est inconnue ou si les unités sont incompatibles.
- Bloc algébrique, élément par élément. Le premier port d'entrée est requis.
- NFlow.ssp.import insère ce bloc pour les conversions d'unités des connexions SSP ; NFlow.ssp.export le réécrit comme conversion d'unité de la connexion. #strong[Équation ou règle];

 #latex("y = \\frac{f_{in}}{f_{out}} u + \\frac{o_{in} - o_{out}}{f_{out}}"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/UnitConversion.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Gain>)[Gain];, #nlink(<nflow_blocks:math.Bias>)[Bias];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.1.0], [initial version],
)

// Auteur: Allan CORNET
