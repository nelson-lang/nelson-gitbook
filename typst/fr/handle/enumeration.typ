#import "nelson_help.typ": *

= enumeration <handle:enumeration>

Renvoie les membres d'une classe d'énumération classdef.

== Syntaxe

- #raw("c = enumeration(obj)");
- #raw("c = enumeration(className)");

== Argument d'entrée

/ obj: un objet d'énumération classdef
/ className: un nom de classe d'énumération sous forme de chaîne

== Argument de sortie

/ c: un tableau (cell) de chaînes

== Description

#strong[enumeration]; renvoie les membres publics déclarés par une classe d'énumération classdef.

 Les membres d'énumération peuvent être lus avec #strong[ClassName.MemberName];.

 Les membres d'énumération peuvent passer des arguments au constructeur ; les propriétés stockées initialisées par le constructeur sont copiées dans la valeur du membre.


== Exemples

Lister les membres d'une énumération.

``````matlab
d = [tempdir(), 'nelson_help_enumeration/'];
mkdir(d);
filewrite([d, '/NelsonHelpColor.m'], ["classdef NelsonHelpColor"; "  enumeration"; "    Red"; "    Blue"; "  end"; "end"]);
addpath(d);
members = enumeration('NelsonHelpColor')
``````

Utiliser des arguments de constructeur dans les membres d'énumération.

``````matlab
d = [tempdir(), 'nelson_help_enumeration_ctor/'];
if ~isdir(d)
  mkdir(d);
end
filewrite([d, '/NelsonHelpLevel.m'], ["classdef NelsonHelpLevel"; "  properties"; "    Code = 0"; "  end"; "  methods"; "    function obj = NelsonHelpLevel(code)"; "      if nargin > 0"; "        obj.Code = code;"; "      end"; "    end"; "  end"; "  enumeration"; "    Low(1)"; "    High(2)"; "  end"; "end"]);
addpath(d);
high = eval('NelsonHelpLevel.High');
high.Code
``````


== Voir aussi

#nlink(<handle:metaclass>)[metaclass];, #nlink(<interpreter:classdef>)[classdef];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [support des enumerations classdef ajouté],
)

// Auteur: Allan CORNET
