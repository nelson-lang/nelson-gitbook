#import "../nelson_help.typ": *

= RateLimiter <nflow_blocks:nonlinear.RateLimiter>


#block-icon(image("RateLimiter.svg"))

Limite les vitesses de montée et de descente du signal.

== Syntaxe

- #raw("Block type: RateLimiter");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Limite les vitesses de montée et de descente du signal.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs non linéaires], 
  [Type], [#raw("RateLimiter");], 
  [Libellé], [Rate Lim.], 
)
  #strong[Description];

 Limite les vitesses de montée et de descente du signal.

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
  [#raw("RisingSlewLimit");], [1], 
  [#raw("FallingSlewLimit");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("RisingSlewLimit");
- #raw("FallingSlewLimit"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [RateLimiter], 
  [Famille], [Blocs non linéaires], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT met la sortie mémorisée a 0.
- OUTPUT émet la valeur mémorisée. UPDATE borne l entrée entre previous - FallingSlewLimit\*dt et previous + RisingSlewLimit\*dt.
- RisingSlewLimit et FallingSlewLimit sont contraints a des valeurs positives ou nulles. #strong[Équation ou règle];

 #latex("y = \\operatorname{clamp}(u,\\,y_{prev} - FallingSlewLimit\\,dt,\\,y_{prev} + RisingSlewLimit\\,dt)"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/RateLimiter.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];, #nlink(<nflow_blocks:nonlinear.Quantizer>)[Quantizer];, #nlink(<nflow_blocks:continuous.TransportDelay>)[TransportDelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
