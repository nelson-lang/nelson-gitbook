#import "../nelson_help.typ": *

= Relay <nflow_blocks:nonlinear.Relay>


#block-icon(image("Relay.svg"))

Relais : bascule à deux seuils avec mémoire (OnSwitchValue, OffSwitchValue, OnOutputValue, OffOutputValue).

== Syntaxe

- #raw("Type de bloc : Relay");

== Argument d'entrée

/ ports d'entrée: 1 port d'entrée déclaré.

== Argument de sortie

/ ports de sortie: 1 port de sortie déclaré.

== Description

Relais : une bascule à mémoire avec deux seuils (hystérésis).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Nonlinear], 
  [Type], [#raw("Relay");], 
  [Libellé], [Relay], 
)
  #strong[Description];

 La sortie est mémorisée : elle bascule à #raw("OnOutputValue"); quand l'entrée u est supérieure ou égale à #raw("OnSwitchValue");, à #raw("OffOutputValue"); quand u est inférieure ou égale à #raw("OffSwitchValue");, et conserve sa valeur précédente entre les deux. Elle démarre à l'arrêt (#raw("OffOutputValue");). Ce comportement à deux seuils est le relais classique avec hystérésis. Avec état (sortie mémorisée).

 #strong[Ports];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Côté], [Position], ),
  [Port\_1], [Entrée de commande comparée aux seuils.], [gauche], [x\=0, y\=40], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Côté], [Position], ),
  [Port\_1], [Sortie relais mémorisée (OnOutputValue ou OffOutputValue).], [droite], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("OnSwitchValue");], [eps], 
  [#raw("OffSwitchValue");], [eps], 
  [#raw("OnOutputValue");], [1], 
  [#raw("OffOutputValue");], [0], 
)
 Les paramètres sont des expressions (#raw("eps"); est résolu). #raw("OnSwitchValue"); doit être supérieur ou égal à #raw("OffSwitchValue");, sinon le bloc est refusé avec une erreur. Les anciens noms de paramètres sont refusés avec une erreur qui nomme le nouveau (voir block\_names).

 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Relay], 
  [Famille], [Nonlinear], 
  [Taille de rendu], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [État interne ou historique], [oui (sortie mémorisée)], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT : démarre à l'arrêt, à OffOutputValue.
- OUTPUT : émet la valeur mémorisée.
- UPDATE : bascule à OnOutputValue quand u \>\= OnSwitchValue, à OffOutputValue quand u \<\= OffSwitchValue, sinon conservé. #strong[Équation ou règle];

 #latex("y \\leftarrow \\begin{cases} \\mathrm{OnOutputValue} & u \\ge \\mathrm{OnSwitchValue} \\\\ \\mathrm{OffOutputValue} & u \\le \\mathrm{OffSwitchValue} \\\\ y & \\text{sinon} \\end{cases}"); #strong[Capacités étendues];

 Génération de code : supportée pour C et Rust.

 #strong[Sources d'implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/Relay.cpp", title: "Runtime")


== Exemple

Relais piloté par un sinus franchissant les deux seuils.

``````matlab
d.format='nflow-3';
d.blocks={ struct('id','s','type','Sin','inputs',0,'outputs',1,'params',struct('Amplitude',2,'Frequency',2*pi)), struct('id','r','type','Relay','inputs',1,'outputs',1,'params',struct('OnSwitchValue',1,'OffSwitchValue',-1,'OnOutputValue',1,'OffOutputValue',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','s','to','r','fromIndex',0,'toIndex',0), struct('from','r','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.02; d.duration=2.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];, #nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [paramètres OnSwitchValue, OffSwitchValue, OnOutputValue et OffOutputValue du standard de fait],
)

// Auteur: Allan CORNET
