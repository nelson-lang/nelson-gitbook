# nelson.ai.acp.permissionMode

Lit ou définit le mode de permission d'accès aux fichiers de l'assistant.

## 📝 Syntaxe

- mode = nelson.ai.acp.permissionMode()
- mode = nelson.ai.acp.permissionMode(newMode)

## 📥 Argument d'entrée

- newMode - une chaîne de caractères : <b>always\_ask</b>, <b>auto</b> ou <b>full</b>. Une valeur non reconnue est ignorée.

## 📤 Argument de sortie

- mode - une chaîne de caractères : le mode de permission effectif après l'appel.

## 📄 Description


<b>nelson.ai.acp.permissionMode</b> lit ou modifie la manière dont les demandes d'accès aux fichiers de l'assistant sont approuvées. Appelée sans argument, elle retourne le mode courant ; appelée avec un mode, elle le définit et retourne la valeur effective. 

Les modes sont : 

<b>always\_ask</b> : demander à chaque requête. C'est la valeur par défaut et la plus sûre. 

<b>auto</b> : autoriser automatiquement les requêtes sûres (lecture, liste, recherche) et ne demander que pour les requêtes risquées (écriture, édition, exécution, réseau). 

<b>full</b> : ne jamais demander, tout autoriser. 

Le mode s'applique à toute la session et est mémorisé entre les redémarrages dans le répertoire des préférences, de sorte qu'il est défini une fois plutôt qu'à chaque session. Le sélecteur de permission du pane de l'assistant lit et écrit cette valeur.

## 💡 Exemples

Lire le mode de permission courant.

```matlab

mode = nelson.ai.acp.permissionMode()

```
Autoriser automatiquement les requêtes sûres et ne demander que pour les risquées.

```matlab

nelson.ai.acp.permissionMode('auto')

```


## 🔗 Voir aussi

[nelson.ai.agent](../ai/nelson.ai.agent.md), [nelson.ai.skills](../ai/nelson.ai.skills.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
