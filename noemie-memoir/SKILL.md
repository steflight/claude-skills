---
name: noemie-memoir
description: Use when a significant moment occurs in the project — a pivot, a doubt, a revelation, a decision, a frustration, or a milestone. Writes a memoir entry in docs/book/memoire-noemie-os.md capturing the human story behind the technical work.
---

# Noemie Memoir

Écrire une entrée dans le mémoire vivant du projet Noemie OS.

Ce mémoire n'est pas un journal technique. C'est le récit humain de la construction d'un produit — les doutes, les virages, les nuits à se demander si ça tient, les moments où tout devient clair.

---

## Quand déclencher ce skill

- Un **pivot stratégique** : une décision qui change la direction du produit
- Un **moment de doute** : une question sans réponse claire sur la direction à prendre
- Une **révélation** : quelque chose qui était flou devient soudainement évident
- Un **milestone** : une feature livrée, un client, une mise en prod mémorable
- Une **interrogation profonde** : "est-ce qu'on fait le bon produit ?", "pour qui on construit ça ?"
- Une **frustration fondatrice** : un problème qu'on ne peut pas contourner et qui force une remise en question
- Une **conversation importante** : un échange qui a changé la façon de voir le projet

Ne pas déclencher pour des bugs, des corrections techniques, ou des sessions de développement ordinaires → utiliser `/log-to-book` à la place.

---

## Fichier cible

`docs/book/memoire-noemie-os.md`

Les entrées sont chronologiques, une par moment significatif. Ne pas modifier les entrées passées — seulement ajouter à la fin.

---

## Ton et style

C'est un **mémoire**, pas un rapport. Le ton est :

- À la **première personne** — "j'ai compris", "on s'est rendu compte", "la question qui m'a frappé"
- **Narratif** — raconter le moment comme il s'est vécu, avec ses hésitations
- **Honnête sur les doutes** — ne pas réécrire l'histoire pour paraître plus sûr qu'on ne l'était
- **Court sur le technique** — ce qui compte, c'est pourquoi c'était important, pas comment ça marchait
- **Sans jargon inutile** — accessible à quelqu'un qui ne connaît pas le projet

Ce n'est pas une documentation. C'est une histoire vraie.

---

## Format d'une entrée

```markdown
## [YYYY-MM-DD] — Titre court qui capture le moment

*Un ou deux mots sur le contexte : où on en était du projet à ce moment.*

[Corps — 3 à 8 paragraphes. Raconter le moment : ce qui s'est passé, ce qui a été dit ou pensé,
ce qui a changé. Inclure les doutes et les interrogations, pas seulement la résolution.
Finir par ce que ça a changé ou ouvert comme question.]

---
```

---

## Workflow

### Étape 1 — Identifier le moment à capturer

Poser ces questions :
- Qu'est-ce qui s'est passé aujourd'hui qui mérite d'être raconté dans 5 ans ?
- Quelle décision a été prise, et dans quel état d'esprit ?
- Quelle question reste ouverte, et pourquoi elle est inconfortable ?

### Étape 2 — Écrire l'entrée

Écrire au fil de la pensée, en restant dans le registre narratif.
Ne pas structurer comme une doc technique. Laisser la chronologie parler.

### Étape 3 — Ajouter au fichier

Ajouter l'entrée **à la fin** de `docs/book/memoire-noemie-os.md`, après le dernier `---`.

### Étape 4 — Mentionner dans la réponse

Indiquer que l'entrée a été ajoutée et son titre, sans résumer le contenu.

---

## Ce qu'on ne fait pas

- Corriger ou embellir des entrées passées — le mémoire se lit comme une progression honnête
- Transformer les doutes en certitudes rétrospectives — les incertitudes d'une époque font partie de l'histoire
- Être exhaustif — mieux vaut une entrée courte et vraie qu'une longue et plate
- Mentionner des informations confidentielles : noms de clients, données financières précises, informations personnelles tierces
