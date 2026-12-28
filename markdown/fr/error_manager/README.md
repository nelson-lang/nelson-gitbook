# Gestion des erreurs


    
Le module Error Manager fournit les mécanismes de gestion des erreurs et des avertissements dans Nelson.

    
Il définit comment les exceptions sont créées, levées et relancées, ainsi que la manière de récupérer les informations diagnostiques après une erreur ou un avertissement.

    
Ce module permet de contrôler l'exécution après un échec, de récupérer des diagnostics et d'afficher des avertissements sans arrêter le programme.

    
Il fournit les primitives communes d'erreurs et d'avertissements utilisées par le code Nelson.

  

## Functions

- [MException.last](MException.last.md) - Renvoie ou efface la dernière MException non interceptée.
- [MException](MException.md) - Informations sur l'exception MException.
- [addCause](addCause.md) - Ajoute une cause a MException.
- [addCorrection](addCorrection.md) - Ajoute une correction a MException.
- [error](error.md) - Lever une erreur.
- [getLastReport](getLastReport.md) - Renvoie le dernier message d'erreur formaté enregistré.
- [getReport](getReport.md) - Obtient le rapport MException.
- [lasterr](lasterr.md) - Retourne ou définit le dernier message d'erreur.
- [lasterror](lasterror.md) - Renvoie le dernier message d'erreur enregistré.
- [lastwarn](lastwarn.md) - Renvoie le dernier message d'avertissement enregistré.
- [nelson.lang.correction.AppendArgumentsCorrection](nelson.lang.correction.AppendArgumentsCorrection.md) - Corrige une erreur en ajoutant des arguments manquants.
- [nelson.lang.correction.ConvertToFunctionNotationCorrection](nelson.lang.correction.ConvertToFunctionNotationCorrection.md) - Corrige une erreur en convertissant vers la notation fonction.
- [nelson.lang.correction.ReplaceIdentifierCorrection](nelson.lang.correction.ReplaceIdentifierCorrection.md) - Corrige une erreur en remplacant un identifiant dans un appel de fonction.
- [rethrow](rethrow.md) - relancer une erreur.
- [throw](throw.md) - lancer une erreur.
- [throwAsCaller](throwAsCaller.md) - Lancer une exception comme si elle se produisait dans la fonction appelante.
- [warning](warning.md) - Afficher un message d'avertissement.

