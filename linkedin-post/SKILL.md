---
name: linkedin-post
description: Use when a feature has been delivered, a complex bug resolved, or an architecture decision made. Generates 3 ready-to-post LinkedIn variants (Storytelling, Insight, Question) based on the current session's work.
---

# LinkedIn Post Suggester

Analyse ce qui vient d'être fait dans la session et suggère 3 publications LinkedIn prêtes à poster.

## Déclencheur

Utiliser quand :
- Une feature a été livrée
- Un bug complexe a été résolu
- Une décision d'architecture a été prise
- Un apprentissage technique notable a eu lieu

---

## Profil auteur

L'auteur est **architecte solution et lead technique** qui travaille sur une **mission client**.

Ce que ça implique pour le ton :
- Les détails internes (nom du client, stack exacte, données métier) ne peuvent pas être partagés
- L'expérience racontée est réelle — ce n'est pas un tuto, c'est ce qui s'est passé
- Le lecteur idéal est un pair technique (lead, archi, CTO) ou quelqu'un qui démarre dans ce rôle
- L'auteur n'enseigne pas — il partage ce qu'il a vécu, ce qui l'a surpris, ce qui a changé sa façon de voir
- La relation avec l'équipe, les itérations, les remises en question comptent autant que la solution technique

---

## Processus

### 1. Analyser le contexte

Lire la session en cours et identifier :
- Le problème central (technique ou organisationnel)
- Ce qui était inattendu ou contre-intuitif dans la solution
- L'impact concret pour le client ou l'équipe
- La leçon : ce que l'auteur aurait aimé savoir avant
- Y a-t-il un pattern généraliste qui mérite un projet side open-source ?

### 2. Générer 3 variantes de posts

**Ton A — Retour terrain** : raconter ce qui s'est passé de façon honnête, y compris ce qui n'a pas fonctionné au départ. Pas de triomphe — une expérience partagée. Finir par une question ouverte ou une réflexion, pas par une conclusion tranchée.

**Ton B — Angle relationnel** : mettre en avant l'aspect collaboration, itération, ou ce qu'un échange (avec l'équipe, un collègue, un outil) a changé dans la façon d'aborder le problème. La technique est le contexte, pas le sujet principal.

**Ton C — Annonce side project** : extraire le pattern généraliste du problème rencontré, annoncer qu'un projet side open-source sera publié pour partager ce qui peut l'être. Ton : "on a résolu ça en mission, on va en faire quelque chose de public". Mentionner que les détails client restent confidentiels mais que le pattern sera partagé.

### 3. Sauvegarder dans le fichier de brouillons

**Toujours** écrire les posts dans `docs/linkedin-drafts.md` avant de les afficher.

Format du fichier — ajouter en tête (les plus récents en premier) :

```
## [YYYY-MM-DD] Titre court du sujet traité

### Retour terrain
[corps]
#hashtags

### Angle relationnel
[corps]
#hashtags

### Side project
[corps]
#hashtags

---
```

Si le fichier n'existe pas, le créer avec ce header :
```
# LinkedIn Drafts

Brouillons générés automatiquement. Relire ici, poster quand disponible.

---
```

### 4. Confirmer à l'utilisateur

Après avoir écrit le fichier, afficher uniquement :
- Le chemin du fichier mis à jour
- Le titre du sujet capturé
- Le nombre de posts enregistrés

**Ne pas afficher les posts dans le chat** — l'utilisateur les lira dans le fichier quand il sera disponible.

---

## Règles de style

- Écrire à la première personne, ton naturel — pas journalistique, pas corporate
- Commencer par une phrase qui donne envie de lire la suite, pas par une conclusion
- Jamais de "voici X leçons que j'ai apprises" — remplacer par "je me suis retrouvé dans cette situation..."
- Pas de listes à puces en début de post
- Maximum 3 hashtags pertinents, à la fin
- Éviter : "super apprentissage", "incroyable aventure", "j'espère que ça vous aide", "n'hésitez pas à commenter"
- Être concret : nommer les technos, les erreurs réelles, les chiffres si disponibles
- Quand les détails client sont confidentiels : dire "dans le cadre d'une mission" ou "sur un projet actuel" — ne pas inventer de détails
- Langue : adapter à la langue de la session (français si session en français)
- Longueur idéale : 150 à 250 mots par post

## Ce que ce skill ne fait pas

- Il ne poste pas sur LinkedIn (pas d'API)
- Il ne génère pas d'images ou de visuels
- Il ne planifie pas les publications
- Il n'affiche pas les posts dans le chat (ils sont dans `docs/linkedin-drafts.md`)
