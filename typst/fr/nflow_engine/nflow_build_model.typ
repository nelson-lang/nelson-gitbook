#import "nelson_help.typ": *

= nflow\_build\_model <nflow_engine:nflow_build_model>

Construire un modèle nflow avec l'API scriptée, pas à pas.

== Syntaxe

- #raw("Guide : new_system, add_block, add_line, set_param, sim, save_system.");

== Description

Ce guide apprend à construire un modèle nflow complet depuis la ligne de commande Nelson, sans l'éditeur. Nous partons du plus petit modèle qui s'exécute, expliquons chaque ligne, puis le faisons grandir vers un modèle de signaux réaliste et un circuit physique (acausal). Si vous découvrez nflow, lisez de haut en bas ; s'il ne vous faut qu'un rappel, passez aux exemples.

 #strong[Le modèle mental];

 Un modèle nflow est un ensemble de #strong[blocs]; (des boîtes qui produisent ou transforment des valeurs) reliés par des #strong[fils];. On en construit un toujours avec les mêmes cinq gestes :

 

+ #strong[Créer]; le modèle avec #strong[new\_system];.
+ #strong[Ajouter]; chaque bloc avec #strong[add\_block];.
+ #strong[Câbler]; les blocs entre eux avec #strong[add\_line];.
+ #strong[Configurer]; l'exécution (durée, pas, solveur) avec #strong[set\_param];.
+ #strong[Exécuter ou enregistrer]; avec #strong[sim];, #strong[save\_system];, et ranger le schéma avec #strong[nflow\_layout];. Il existe deux familles de modèles. Un modèle #strong[causal]; (de signaux) s'écoule dans un sens : une valeur quitte un port de sortie, parcourt un fil et arrive à un port d'entrée, comme les cases d'un organigramme. Un modèle #strong[physique]; (acausal) décrit au contraire de vrais composants (résistances, masses, corps thermiques) dont les #strong[broches]; sont reliées en nœuds, sans sens d'écoulement fixe. Nous construisons d'abord un modèle causal, puis un modèle physique.

 #strong[Étape 1 : le plus petit modèle qui s'exécute];

 Avant tout exemple réaliste, voici tout le déroulement en quatre lignes : une valeur constante affichée sur un oscilloscope. Lisez les commentaires, puis exécutez.

 Ligne par ligne : #strong[new\_system]; ouvre un modèle vide nommé #raw("'first'");. Chaque #strong[add\_block]; prend un #strong[chemin de bibliothèque]; (#raw("'nflow/<library>/<type>'");, qui indique à nflow le type de bloc à créer) et une #strong[destination]; (#raw("'first/Name'");, où #strong[Name]; est le nom par lequel vous désignerez ce bloc). Les paires nom\/valeur facultatives règlent les paramètres : #raw("'Value', 1"); fixe la constante à 1. #strong[add\_line]; trace le fil : #raw("'C/1'"); est le port de sortie 1 du bloc #strong[C];, #raw("'Scope/1'"); le port d'entrée 1 du bloc #strong[Scope];. #strong[set\_param]; indique la durée d'exécution. #strong[bdclose]; jette le modèle en mémoire à la fin, afin que l'exemple ne laisse rien derrière lui.

 #strong[Étape 2 : un modèle de signaux réaliste];

 La même recette, maintenant avec trois blocs qui calculent vraiment quelque chose : une source sinusoïdale, un gain qui multiplie par 2 et un oscilloscope. Les idées nouvelles : un bloc peut transformer son entrée (le gain), et l'on peut enchaîner plusieurs fils. Nous disposons aussi le schéma et l'enregistrons dans un fichier, puis l'exécutons depuis ce fichier.

 Deux pratiques à garder. Nous appelons #strong[nflow\_layout]; pour que les blocs placés automatiquement s'étalent en un schéma lisible de gauche à droite au lieu d'être empilés. Et nous écrivons le fichier dans #strong[tempdir]; (un dossier temporaire), jamais dans votre projet, pour que l'exemple soit autonome.

 #strong[Câblage : ports numérotés ou broches nommées];

 Une extrémité de #strong[add\_line]; s'écrit #raw("'Block/port'");. Ce qui suit la barre oblique décide du type de connexion que vous créez, et c'est la règle la plus importante à comprendre :

 

- Un #strong[numéro];, comme #raw("'Src/1'");, désigne un #strong[port de signal]; : le port de sortie 1 côté source, le port d'entrée 1 côté cible. La numérotation est #strong[indexée à partir de 1]; (le premier port est 1, pas 0). Les fils de signaux ont un sens : la valeur va de la sortie vers l'entrée.
- Un #strong[nom];, comme #raw("'R1/p'"); ou #raw("'M1/flange'");, désigne une #strong[broche physique]; d'un bloc acausal. Les jonctions physiques n'ont pas de sens ; elles relient deux broches en un seul nœud. Les deux extrémités d'un même #strong[add\_line]; doivent être de #strong[même type];. Joindre #raw("'A/1'"); (un numéro) à #raw("'B/p'"); (un nom) est une erreur, car un fil de signal et une jonction physique sont deux choses différentes.

 #strong[Étape 3 : un modèle physique (acausal) : RLC série];

 Les modèles physiques ont l'air différents car on câble de vrais composants, pas des signaux. Quelques points expliquent leur fonctionnement :

 

- Une broche porte deux grandeurs à la fois : une variable #strong[d'effort]; (tension, température, position) et une variable #strong[de flux]; (courant, flux de chaleur, force). Quand vous joignez des broches, nflow équilibre les deux en ce point. C'est ce que veut dire #strong[acausal]; : vous énoncez ce qui est connecté, et le solveur détermine les sens.
- Joindre deux broches crée un #strong[nœud];. Pour relier trois broches ou plus au même nœud (une seule jonction électrique, articulation mécanique ou point thermique), enchaînez des appels à #strong[add\_line]; qui #strong[partagent une broche]; : ils fusionnent en un seul nœud. Dans l'exemple, les deux appels sur #raw("'C1/p'"); placent #strong[L1.n];, #strong[C1.p]; et #strong[VS.p]; sur un même nœud.
- Un circuit électrique a besoin d'une #strong[Ground]; (masse) sur chaque nœud de référence, sinon les équations n'ont pas de solution unique. Nous ajoutons deux masses et câblons leurs broches #raw("'p'");.
- Un #strong[capteur]; est un pont entre les deux mondes : il possède des broches physiques (câblées avec un #strong[add\_line]; nommé) #strong[et]; une sortie de signal numérotée (câblée vers l'oscilloscope avec un #strong[add\_line]; numéroté). Ainsi #raw("'VS/p'"); et #raw("'VS/n'"); rejoignent le circuit, tandis que #raw("'VS/1'"); transporte la tension mesurée sous forme de signal.
- Tout modèle physique utilise le solveur #strong['dae']; : #raw("set_param(model, 'Solver', 'dae')");. L'exemple ci-dessous construit un circuit RLC série : une source de tension constante alimente une résistance, une inductance et un condensateur en série jusqu'à la masse, un capteur de tension relevant la tension du condensateur sur un oscilloscope.

 #strong[Choisir le solveur et le pas];

 Réglez l'exécution avec #strong[set\_param]; : #strong[StopTime]; (combien de secondes), #strong[SampleTime]; (le pas de base) et #strong[Solver];. Les modèles causaux utilisent #strong['discrete']; (le moteur à pas fixe par défaut), #strong['ode4']; (Runge-Kutta à pas fixe, plus précis) ou #strong['ode45']; (pas adaptatif). Les modèles physiques nécessitent #strong['dae'];. Voir #strong[nflow\_solvers]; pour la liste complète et les tolérances.

 #strong[Erreurs fréquentes];

 

- Mélanger un port numéroté et une broche nommée dans un même #strong[add\_line]; : choisissez un seul type pour les deux extrémités.
- Oublier une #strong[Ground]; sur un nœud de référence physique : le solveur signale un système singulier.
- Laisser le solveur par défaut pour un modèle physique : mettez #strong['dae'];.
- Croire qu'une entrée de signal peut rester libre : chaque port d'entrée dont un bloc a besoin doit être câblé.
- Confondre l'API et le fichier : #strong[add\_line]; utilise des numéros de ports #strong[indexés à partir de 1];, alors que le fichier #strong[.nflow]; enregistré stocke des index #strong[indexés à partir de 0]; (voir #strong[nflow\_model\_format];).
== Exemples

Étape 1 : le plus petit modèle qui s'exécute, une constante affichée sur un oscilloscope.

``````matlab
new_system('first');                              % create an empty model
add_block('nflow/source/Constant', 'first/C', 'Value', 1);  % a block named C
add_block('nflow/sink/Scope', 'first/Scope');     % a scope named Scope
add_line('first', 'C/1', 'Scope/1');              % wire C output 1 -> Scope input 1
set_param('first', 'StopTime', 5);                % run for 5 seconds
bdclose('first');                                 % discard the in-memory model
``````

Étape 2 : un modèle de signaux (sine -\> gain -\> scope) ; disposer, enregistrer dans tempdir, puis simuler depuis le fichier.

``````matlab
new_system('sig');
add_block('nflow/source/Sin', 'sig/Src');
add_block('nflow/math/Gain', 'sig/K', 'Gain', 2);
add_block('nflow/sink/Scope', 'sig/Scope');
add_line('sig', 'Src/1', 'K/1');      % numbered: signal port 1 -> 1
add_line('sig', 'K/1', 'Scope/1');
set_param('sig', 'StopTime', 10, 'SampleTime', 0.01, 'Solver', 'discrete');
nflow_layout('sig');
f = [tempdir(), 'sig.nflow'];
save_system('sig', f);
bdclose('sig');
out = sim(f, 'StopTime', 10);
``````

Étape 3 : un RLC série physique ; broches nommées jointes avec add\_line, les broches partagées fusionnent en un nœud, solveur 'dae'.

``````matlab
new_system('rlc');
add_block('nflow/acausal_electrical/ConstantVoltage', 'rlc/V1', 'V', 1);
add_block('nflow/acausal_electrical/Resistor', 'rlc/R1', 'R', 1);
add_block('nflow/acausal_electrical/Inductor', 'rlc/L1', 'L', 1, 'i0', 0);
add_block('nflow/acausal_electrical/Capacitor', 'rlc/C1', 'C', 1, 'v0', 0);
add_block('nflow/acausal_electrical/VoltageSensor', 'rlc/VS');
add_block('nflow/acausal_electrical/Ground', 'rlc/G1');
add_block('nflow/acausal_electrical/Ground', 'rlc/G2');
add_block('nflow/sink/Scope', 'rlc/Scope');
add_line('rlc', 'V1/p', 'R1/p');      % named pins: physical joints
add_line('rlc', 'R1/n', 'L1/p');
add_line('rlc', 'L1/n', 'C1/p');      % node L1.n-C1.p ...
add_line('rlc', 'C1/p', 'VS/p');      % ... VS.p merges into it
add_line('rlc', 'G1/p', 'V1/n');
add_line('rlc', 'C1/n', 'VS/n');      % node C1.n-VS.n ...
add_line('rlc', 'G2/p', 'C1/n');      % ... G2.p merges into it
add_line('rlc', 'VS/1', 'Scope/1');   % numbered: sensor signal output
set_param('rlc', 'StopTime', 10, 'SampleTime', 0.05, 'Solver', 'dae');
nflow_layout('rlc');
f = [tempdir(), 'rlc.nflow'];
save_system('rlc', f);
bdclose('rlc');
out = sim(f, 'StopTime', 10);
``````


== Voir aussi

#nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:sim>)[sim];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:nflow_layout>)[nflow\_layout];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
