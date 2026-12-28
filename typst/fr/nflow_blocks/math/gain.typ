#import "../nelson_help.typ": *

= Gain <nflow_blocks:math.Gain>


#block-icon(image("Gain.svg"))

Multiplie l entrée par un gain scalaire ou vectoriel, élément par élément.

== Syntaxe

- #raw("Block type: Gain");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Multiplie l entrée par un gain scalaire ou vectoriel, élément par élément.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs mathématiques], 
  [Type], [#raw("Gain");], 
  [Libellé], [Gain], 
)
  #strong[Description];

 Multiplie l entrée par un gain constant, élément par élément : #raw("y = K.*u");, la multiplication élément par élément par défaut du standard de fait.

 Le gain est un scalaire ou un vecteur : un nombre, une liste comme #raw("[1 -1]");, un texte d expression comme #raw("\"[1 -1]\""); ou #raw("\"2*K\"");, ou une variable contenant un tableau. L expansion scalaire s applique des deux côtés :

 

- un gain scalaire multiplie chaque élément de l entrée ; la sortie a la forme de l entrée ;
- un gain vectoriel appliqué à une entrée scalaire donne une sortie vectorielle avec un élément par élément du gain (#raw("u = 2");, #raw("K = [1 -1]"); donne #raw("[2 -2]");) ;
- un gain vectoriel et une entrée vectorielle de même largeur sont multipliés élément par élément (#raw("u = [2 3]");, #raw("K = [1 -1]"); donne #raw("[2 -3]");). Toute autre combinaison est une erreur signalée avant le début de la simulation, qui nomme le bloc et les deux tailles : un gain vectoriel dont la longueur diffère de la largeur de l entrée (#raw("u = [2 3]");, #raw("K = [1 -1 4]");), un gain vectoriel appliqué à une entrée matricielle, ou un gain matriciel.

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
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=100, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Gain");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Gain"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Gain], 
  [Famille], [Blocs mathématiques], 
  [Taille graphique], [100 x 80], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique.
- Si l entrée 1 est déconnectée, la sortie mémorisée est émise ; sinon chaque élément de l entrée est multiplié par l élément correspondant du gain, un scalaire d un côté ou de l autre étant étendu.
- La largeur de sortie est la plus grande entre la largeur de l entrée et la longueur du gain ; elle est fixée avant l exécution. #strong[Équation ou règle];

 #latex("y_i = K_i\\,u_i"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 Dans le code généré, un gain vectoriel devient une multiplication scalaire par élément. Un texte de gain portant sur une variable tableau (#raw("\"N\"");, #raw("\"2*N\"");) est lu comme dans la simulation. Une incohérence de largeur est refusée, de même qu un texte de gain qui ne se résout pas, en nommant le bloc et le paramètre.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Gain.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Bias>)[Bias];, #nlink(<nflow_blocks:math.Product>)[Product];, #nlink(<nflow_blocks:math.Sum>)[Sum];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [gain vectoriel : K.\*u élément par élément avec expansion scalaire des deux côtés ; une incohérence de largeur ou un gain matriciel est une erreur (seul le premier élément était lu auparavant)],
)

// Auteur: Allan CORNET
