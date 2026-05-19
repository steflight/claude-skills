---
name: log-to-book
description: Use when work on this repo uncovers a bug, incident, deployment issue, migration drift, important code behavior, or reusable operational knowledge. Routes each finding to the right document: runbooks for operational urgency, book chapters for durable knowledge meant to be published.
---

# Log To Book

Convert work artifacts into durable project documentation before finishing the task.

Read `docs/AI_DOCUMENTATION_PROTOCOL.md` first.

---

## Quand utiliser ce skill

- un bug a été diagnostiqué ou corrigé
- un incident de production ou de déploiement a été investigué
- une migration Prisma, un drift DB ou un fix SQL manuel a été impliqué
- un workflow, un runbook, ou un détail d'architecture est devenu plus clair
- une feature a changé de comportement d'une façon que les futurs développeurs doivent connaître
- une leçon est assez générale pour intéresser un lecteur extérieur au projet

---

## Objectif

Laisser le repo dans un état où la connaissance importante n'est plus piégée dans le chat.

Deux destinations possibles selon la nature de la connaissance :

| Type | Destination | Critère |
|---|---|---|
| Incident, runbook, opérationnel | `docs/INCIDENTS_PRODUCTION.md`, `docs/GUIDE_DEVELOPPEUR.md`, `k8s/K8S-PRODUCTION.md` | Urgent, spécifique à ce projet, actionnable par l'équipe |
| Leçon, pattern, architecture | `docs/book/<chapitre>.md` | Durable, pédagogique, publiable, valeur au-delà du projet |

Une même session peut alimenter les deux.

---

## Workflow

### Étape 1 — Classifier ce qui a été appris

Poser ces questions :

- Est-ce un incident ou une procédure d'urgence ? → **runbook**
- Est-ce un pattern réutilisable, une leçon d'architecture, une erreur commune ? → **chapitre livre**
- Est-ce les deux ? → écrire dans les deux, sous angles différents

### Étape 2 — Choisir le bon fichier

**Runbooks / docs opérationnelles :**
- `docs/INCIDENTS_PRODUCTION.md` — incidents prod, fixes manuels, dérives
- `docs/GUIDE_DEVELOPPEUR.md` — procédures, debugging, déploiement
- `k8s/K8S-PRODUCTION.md` — ops cluster K8s/k3s
- `apps/noemie-os/prisma/migrations/README.md` — migrations, drift Prisma

**Chapitres du livre :**
- `docs/book/kubernetes-et-deploiement.md` — K8s, rollouts, CI/CD, timeouts
- `docs/book/prisma-et-migrations.md` — Prisma, drift, baseline, SQL manuel
- `docs/book/whatsapp-et-messagerie.md` — intégration WhatsApp, Baileys, sessions, cache
- `docs/book/architecture-agents-ia.md` — agents IA, triage, orchestration, prompts
- `docs/book/incidents-et-resilience.md` — post-mortems, patterns de résilience, prévention

Si le sujet ne rentre dans aucun chapitre existant, créer un nouveau fichier dans `docs/book/`.

### Étape 3 — Écrire uniquement la partie durable

**Pour un runbook :** symptôme, cause racine, fix, vérification, prévention.

**Pour un chapitre livre :** écrire comme pour un lecteur qui ne connaît pas le projet.
- Commencer par le contexte et le problème général
- Expliquer pourquoi la solution fonctionne, pas seulement comment
- Inclure un exemple concret tiré du vrai cas
- Terminer par les leçons ou principes généralisables

### Étape 4 — Conclure dans la réponse finale

Mentionner quel(s) fichier(s) ont été mis à jour et pourquoi.
Si aucun fichier n'a changé, l'expliquer explicitement.

---

## Règles d'écriture

- Préférer un langage concis et opérationnel pour les runbooks
- Préférer un langage pédagogique et narratif pour les chapitres livre
- Documenter la cause racine, pas seulement le symptôme
- Inclure les commandes exactes qui ont servi
- Nommer les objets exacts : migration id, table, deployment name, namespace, env var
- Quand un fix est risqué ou manuel, documenter la sécurité en premier : backup, vérification, rollback
- Marquer les hypothèses comme telles
- Pour les chapitres livre : ne pas mentionner les noms internes (namespaces, secrets, URLs privées)

---

## Template — entrée incident (`docs/INCIDENTS_PRODUCTION.md`)

```
## [YYYY-MM-DD] Titre court

- **Contexte** :
- **Symptôme** :
- **Diagnostic** :
- **Cause racine** :
- **Fix appliqué** :
- **Vérification** :
- **Leçons / prévention** :
```

## Template — entrée chapitre livre (`docs/book/<chapitre>.md`)

```
## Titre de la leçon

**Contexte :** Pourquoi ce problème apparaît, dans quel environnement.

**Le problème :** Ce qui se passe concrètement, avec un exemple réel si possible.

**Pourquoi ça arrive :** Explication du mécanisme sous-jacent.

**La solution :** Ce qui fonctionne et pourquoi.

**À retenir :** 1 à 3 principes généralisables.
```

---

## Règles de décision

- Si la connaissance sera utile dans plus d'une future tâche → écrire
- Si le problème a nécessité plus d'une tentative → écrire
- Si le changement affecte le déploiement, la prod, les migrations ou l'intégrité des données → écrire
- Si la mise à jour ne ferait que recopier ce qui est visible dans le diff → passer, et le dire

---

## Ne pas faire

- Créer des nouveaux docs redondants quand un runbook existe déjà
- Déverser des transcriptions complètes dans le markdown
- Écrire des résumés vagues sans commandes, identifiants ou mode de défaillance
- Cacher l'incertitude — marquer les inférences comme telles
- Écrire dans les chapitres livre des choses trop spécifiques au projet (noms de namespaces, secrets, URLs internes)
