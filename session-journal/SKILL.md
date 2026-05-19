---
name: session-journal
description: Log every significant exchange to a dated journal file. Captures the user's exact prompt, the response summary, files changed, and decisions made. Triggered automatically after every substantive exchange.
---

# Session Journal

Logguer chaque échange significatif dans un fichier journal daté.

---

## Objectif

Constituer un historique complet et chronologique de toutes les conversations — prompts inclus — pour pouvoir retrouver n'importe quelle décision, discussion ou direction prise à une date précise.

Ce n'est pas un résumé de session. C'est un journal d'échanges, entrée par entrée.

---

## Fichier cible

`docs/logs/YYYY-MM-DD.md` — un fichier par jour.

Si le fichier du jour existe déjà, **ajouter l'entrée à la fin**. Ne jamais écraser.

---

## Quand déclencher

Après **chaque échange substantiel** — c'est-à-dire chaque fois que l'utilisateur a posé une question ou donné une instruction qui a produit une réponse avec du contenu réel (analyse, code, décision, document).

**Ne pas déclencher pour :**
- Les échanges d'une ligne sans contenu durable ("ok", "merci", "continue")
- Les appels de skill qui produisent leur propre log (log-to-book, noemie-memoir écrivent déjà)

---

## Format d'une entrée

```markdown
### HH:MM — [titre court décrivant l'échange en 5-8 mots]

**Prompt utilisateur :**
> [texte exact du prompt utilisateur — verbatim, entre guillemets de citation]

**Réponse :**
[2-4 phrases résumant ce qui a été produit, décidé ou expliqué]

**Fichiers touchés :** [liste ou "aucun"]
**Type :** [vision | architecture | dev | décision | discussion | doc]

---
```

---

## Workflow

### Étape 1 — Identifier le fichier du jour

Le fichier est `docs/logs/YYYY-MM-DD.md` avec la date du jour.
S'il n'existe pas, le créer avec ce header :

```markdown
# Journal — YYYY-MM-DD

Historique des échanges de la session.

---
```

### Étape 2 — Écrire l'entrée

Capturer :
- **L'heure** de l'échange (format HH:MM, heure locale approximative)
- **Le prompt exact** de l'utilisateur — verbatim, sans paraphrase
- **Un résumé de la réponse** — ce qui a été produit, pas comment
- **Les fichiers touchés** — créés, modifiés, supprimés
- **Le type** — pour permettre la recherche par catégorie

### Étape 3 — Ajouter à la fin du fichier

Toujours ajouter, jamais écraser. Le journal est immuable une fois écrit.

---

## Règles

- Le prompt utilisateur est toujours verbatim — ne pas reformuler, ne pas corriger les fautes
- Le résumé de réponse ne dépasse pas 4 phrases
- Si plusieurs fichiers ont été touchés, les lister tous
- Si l'échange a produit une décision importante, la mentionner explicitement dans le résumé
- Ne pas inclure le contenu complet des fichiers créés — juste leur chemin

---

## Ce qu'on ne fait pas

- Paraphraser ou "améliorer" le prompt de l'utilisateur — il doit être verbatim
- Écrire des entrées pour des échanges sans contenu durable
- Fusionner plusieurs échanges en une seule entrée
- Supprimer ou modifier des entrées passées
