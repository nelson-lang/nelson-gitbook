# Gestion des flux


    
Le module Stream Manager fournit des outils pour gérer les flux d'entrée et de sortie dans Nelson.

    
Il prend en charge la lecture et l'écriture de données texte et binaires dans des fichiers, la gestion des positions dans les fichiers, la détection de la fin de fichier et la gestion des erreurs de fichier.

    
Le module gère aussi la journalisation de session ainsi que le chargement et la sauvegarde des données de l'espace de travail.

  

## Functions

- [SEEK_CUR](SEEK_CUR.md) - Valeur d'origine pour fseek : à la position courante.
- [SEEK_END](SEEK_END.md) - Valeur d'origine pour fseek : à la fin du fichier.
- [SEEK_SET](SEEK_SET.md) - Valeur d'origine pour fseek : au début du fichier.
- [cprintf](cprintf.md) - Écrit du texte formatte et style vers stdout.
- [diary](diary.md) - Journal d'une session.
- [fclose](fclose.md) - Ferme un fichier ouvert.
- [feof](feof.md) - Teste la fin de fichier.
- [ferror](ferror.md) - Test des erreurs d'E/S lecture/écriture.
- [fgetl](fgetl.md) - Lire une chaîne depuis un fichier sans le caractère de nouvelle ligne.
- [fgets](fgets.md) - Lire une chaîne depuis un fichier, s'arrêtant après un saut de ligne, la fin du fichier ou après n caractères lus.
- [fileread](fileread.md) - Lire le contenu d'un fichier en tant que texte.
- [filewrite](filewrite.md) - Écrire du texte dans un fichier.
- [fopen](fopen.md) - Ouvrir un fichier dans Nelson.
- [fprintf](fprintf.md) - Écrit des données dans un fichier.
- [fread](fread.md) - Lire des données en format binaire depuis le fichier spécifié par le descripteur fid.
- [frewind](frewind.md) - Positionne le flux au début du fichier.
- [fscanf](fscanf.md) - Lit des données depuis un fichier.
- [fseek](fseek.md) - Positionne le pointeur de fichier à un emplacement.
- [fsize](fsize.md) - Retourne la taille d'un fichier ouvert.
- [ftell](ftell.md) - Retourne le décalage de l'octet courant par rapport au début d'un fichier.
- [fwrite](fwrite.md) - Écrire des données en binaire dans le fichier spécifié par le descripteur fid.
- [load](load.md) - Charge des données depuis un fichier .nh5 ou .mat dans l'espace de travail de Nelson.
- [readlines](readlines.md) - Lire les lignes d'un fichier texte en tableau de chaînes.
- [save](save.md) - enregistrer des variables de l'espace de travail dans un fichier .nh5 ou .mat
- [sscanf](sscanf.md) - Lire des données formatées depuis des chaînes.
- [stderr](stderr.md) - Identifiant du flux d'erreur standard.
- [stdin](stdin.md) - Identifiant du flux d'entrée standard.
- [stdout](stdout.md) - Identifiant du flux de sortie standard.
- [textscan](textscan.md) - Lit des données formatées depuis une chaîne ou un fichier.
- [writelines](writelines.md) - Écrire des lignes de texte dans un fichier.

