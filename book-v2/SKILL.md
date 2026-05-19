---
name: book-v2
description: Use when significant V2 (refonte agentique) development occurs — architecture decisions, ADRs tranchés, runtime modules livrés, premières apps agentiques, premier domaine étranglé de V1, choix de protocoles (MCP/A2A), LLM Gateway. Écrit dans le Tome 2 — récit prospectif de la construction de la plateforme agentique. Distinct de log-to-book (Tome 1, rétrospectif sur V1).
---

# Book V2 — Tome 2 : La refonte agentique

Écrire dans le **Tome 2** du livre Noemie OS, dédié à la construction de la V2 (plateforme agentique multi-domaine) selon l'approche **strangler fig pattern**.

Le Tome 2 est un récit **prospectif** : il documente une refonte en train de se faire. Le Tome 1 (`docs/book/`) restait rétrospectif (leçons tirées de V1 en production).

---

## Quand déclencher ce skill

- Un **ADR** vient d'être tranché (trajectoire, topologie, protocole inter-app, LLM Gateway, tenant model…)
- Un **module du runtime V2** vient d'être livré (`os-runtime`, `os-types`, AgentManifest, Event Bus, Permission model…)
- Une **première version d'une app agentique** est livrée sur le runtime V2
- Un **domaine V1 vient d'être étranglé** (remplacé par sa version V2 en production)
- Un **choix d'architecture structurant** a été fait avec sa justification (ex : pourquoi FastAPI plutôt que NestJS, pourquoi Redis Streams plutôt que NATS)
- Un **pattern de migration** émerge (comment on a basculé un domaine V1 vers V2 sans interrompre les utilisateurs)
- Une **leçon de plateforme** apparaît : isolation tenant, quotas LLM, observabilité runtime, onboarding d'une app tierce
- Un **chapitre prévu mais encore vide** doit être ouvert pour préparer la prochaine étape

**Ne pas déclencher pour :**
- Un bug ou incident sur V1 → `log-to-book` (Tome 1)
- Un pivot stratégique ou un moment narratif → `noemie-memoir` (récit personnel, pas le livre technique)
- Une session de dev V1 ordinaire → `log-to-book`
- Une question/réponse sans livrable concret

---

## Fichier cible

Répertoire principal : `docs/book-v2/`

**Document compagnon obligatoire** : `docs/REQUIREMENTS_V2.md` — source de vérité des exigences V2, à mettre à jour à chaque ADR tranché (§3 pour les décisions, §4 pour les questions ouvertes, §5 pour les NFR, §7 pour la séquence d'apps).

Convention de nommage : **`NN-sujet.md`** où `NN` est un numéro à deux chiffres qui préserve l'ordre narratif du livre.

Chapitres déjà créés au bootstrap du skill :
- `00-contexte-et-genese.md` — D'où on vient, pourquoi V2, état V1 selon l'audit du 2026-05-03
- `01-strangler-fig-pattern.md` — Théorie Fowler + adaptation Noemie OS, pourquoi pas big-bang

Chapitres à venir (à créer au moment où le sujet est mûr) :
- `02-runtime-minimal.md` — `os-runtime`, `os-types`, premier scaffolding
- `03-llm-gateway.md` — Gateway unifiée, audit, budgets, rate limit
- `04-agent-manifest.md` — Contrat de plateforme, permissions, discovery
- `05-event-bus.md` — Communication inter-app, choix de techno
- `06-multi-tenant-et-isolation.md` — `tenant_id`, RLS Postgres, quotas
- `07-observabilite-runtime.md` — OpenTelemetry, llm_usage_events, métriques business
- `08-premiere-app-agentique.md` — Livraison du premier domaine V2
- `09-strangulation-premier-domaine.md` — Comment on a coupé le domaine V1 correspondant
- `10-onboarding-app-tierce.md` — Démonstration du contrat de plateforme
- `11-decommissionnement-v1.md` — Le dernier domaine, la fin de V1

Cette liste est indicative — on ouvre un chapitre **quand le contenu existe**, pas avant.

---

## Ton et style

Le Tome 2 est :

- À la **troisième personne** technique ou **"nous"** collectif — "le runtime expose…", "nous avons choisi…"
- **Pédagogique** — un lecteur extérieur doit pouvoir suivre une refonte de plateforme agentique
- **Prospectif et constructif** — on documente ce qu'on bâtit, pas ce qu'on a subi
- **Honnête sur les arbitrages** — chaque décision a un *pourquoi* et des *alternatives écartées*
- **Concret** — exemples de code, schémas, manifests, extraits de configuration
- **Référencé** — citer Fowler, Spolsky, articles MCP/A2A, posts de référence quand pertinent

Différence de ton avec le Tome 1 : Tome 1 raconte des cicatrices ("voici ce qui nous est arrivé, ne le refais pas"), Tome 2 raconte une construction ("voici comment on bâtit, voici les choix qu'on assume").

---

## Format d'un chapitre

```markdown
# NN — Titre du chapitre

> *Une phrase d'accroche qui situe le chapitre dans le récit de la refonte.*

---

## Contexte

Pourquoi ce chapitre existe, à quelle étape de la refonte on en est, ce qui le précède.

## Le problème

Ce qu'on cherche à résoudre concrètement. Préférer un exemple tiré du vrai cas Noemie OS.

## Approche retenue

Ce qu'on a décidé de faire et pourquoi. Inclure les alternatives écartées et la raison.

## Mise en œuvre

Comment c'est implémenté. Code, schéma de données, manifest, extrait de config — du concret.

## Pièges rencontrés

Ce qui n'a pas marché du premier coup, ce qu'on a appris en route. Honnête, pas réécrit.

## Leçons pour une autre refonte

1 à 5 principes généralisables pour un lecteur qui referait ce travail ailleurs.

## Pour aller plus loin

Références externes : articles, livres, specs (MCP, A2A, ADR Fowler…).

---
```

Un chapitre court vaut mieux qu'un chapitre creux. Si une section n'a rien à dire, la sauter.

---

## Workflow

### Étape 1 — Identifier la matière à capturer

Poser ces questions :
- Quel **livrable concret** vient d'être produit (ADR, module, app, migration) ?
- Quelle **décision structurante** a été tranchée, et qu'est-ce qu'on aurait pu choisir à la place ?
- Quel **pattern réutilisable** émerge pour qui referait cette refonte ailleurs ?

### Étape 2 — Choisir le chapitre

- Si un chapitre existe déjà sur le sujet → **enrichir** en ajoutant une section ou un sous-chapitre daté
- Si le sujet ouvre une dimension nouvelle → **créer** un nouveau fichier `NN-sujet.md` avec le numéro suivant logique
- Mettre à jour `docs/book-v2/README.md` (table des matières) à chaque nouveau chapitre

### Étape 3 — Écrire

Suivre le format ci-dessus. Privilégier le concret au général. Toujours citer le commit, l'ADR, ou le fichier source quand c'est pertinent (`[fichier](chemin)`).

### Étape 4 — Conclure dans la réponse

Mentionner :
- Quel(s) chapitre(s) ont été créés ou enrichis
- Quel ADR ou commit a déclenché l'écriture
- Le titre exact ajouté (pour que l'utilisateur sache quoi relire)

---

## Règles d'écriture

- **Anonymiser** : pas de noms de clients, pas de secrets, pas d'URLs internes. Ce livre est destiné à être publiable.
- **Citer ses sources** : Fowler pour le strangler, Spolsky pour le rewrite trap, specs MCP/A2A pour les protocoles.
- **Toujours expliquer le pourquoi** avant le comment.
- **Documenter les alternatives écartées** — sans elles, une décision ressemble à un postulat.
- **Marquer les hypothèses comme telles** — "à valider par l'usage", "pari assumé".
- **Mettre à jour le `README.md` du Tome 2** quand on ajoute un chapitre, jamais sans.

---

## Ne pas faire

- Écrire dans `docs/book/` (Tome 1) — confusion garantie entre rétrospectif et prospectif
- Mélanger récit narratif (mémoire) et récit technique (livre) dans le même fichier
- Créer un chapitre vide pour "réserver le numéro" — un chapitre se crée quand il a du contenu
- Réécrire les chapitres passés pour les "améliorer" — préférer ajouter une section *Mise à jour [date]*
- Citer des informations confidentielles (clients, prix, contrats, données personnelles)
- Mélanger ADR et chapitre livre : l'ADR (`docs/decisions/ADR-NNN-*.md`) tranche, le chapitre **raconte** la décision pour un lecteur externe

---

## Relation avec les autres skills

| Skill | Quand | Cible |
|---|---|---|
| `book-v2` (celui-ci) | Livrable ou décision structurante V2 | `docs/book-v2/NN-*.md` |
| `log-to-book` | Bug, incident, leçon V1 | `docs/book/*.md` ou runbooks |
| `noemie-memoir` | Pivot, doute, révélation, milestone | `docs/book/memoire-noemie-os.md` |
| `session-journal` | Tout échange substantiel | `docs/logs/YYYY-MM-DD.md` |
| `linkedin-post` | Feature livrée ou décision marquante | À partager publiquement |

Plusieurs skills peuvent être déclenchés dans la même réponse — ils ne s'excluent pas.
