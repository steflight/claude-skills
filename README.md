# Claude Code Skills

Collection de skills custom pour [Claude Code](https://docs.anthropic.com/en/docs/claude-code).

Chaque skill est un dossier contenant un fichier `SKILL.md` qui définit le comportement, le déclencheur et le workflow.

## Skills incluses

| Skill | Description | Output |
|---|---|---|
| **log-to-book** | Route les découvertes (bugs, incidents, patterns) vers des runbooks ou des chapitres de livre | `docs/book/*.md`, `docs/INCIDENTS_PRODUCTION.md` |
| **linkedin-post** | Génère 3 variantes de posts LinkedIn à partir du travail de la session | `docs/linkedin-drafts.md` |
| **session-journal** | Journal chronologique de chaque échange significatif | `docs/logs/YYYY-MM-DD.md` |
| **noemie-memoir** | Captures les moments humains du projet (pivots, doutes, révélations) | `docs/book/memoire-noemie-os.md` |
| **book-v2** | Documente la construction d'une V2 (refonte agentique, strangler fig) | `docs/book-v2/NN-*.md` |

## Installation

### Prérequis

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) installé sur la machine cible

### Option 1 — Script automatique

```bash
./install.sh
```

Le script crée des symlinks de chaque skill vers `~/.claude/skills/`. Les skills deviennent disponibles globalement dans toutes les sessions Claude Code.

### Option 2 — Installation manuelle

```bash
# Cloner le repo
git clone <url-du-repo> ~/claude-skills

# Créer le dossier skills s'il n'existe pas
mkdir -p ~/.claude/skills

# Créer un symlink par skill
ln -s "$(pwd)/log-to-book" ~/.claude/skills/log-to-book
ln -s "$(pwd)/linkedin-post" ~/.claude/skills/linkedin-post
ln -s "$(pwd)/session-journal" ~/.claude/skills/session-journal
ln -s "$(pwd)/noemie-memoir" ~/.claude/skills/noemie-memoir
ln -s "$(pwd)/book-v2" ~/.claude/skills/book-v2
```

### Option 3 — Installer une seule skill

```bash
# Exemple : installer uniquement log-to-book
mkdir -p ~/.claude/skills
ln -s "$(pwd)/log-to-book" ~/.claude/skills/log-to-book
```

### Vérification

Après installation, lancer Claude Code et taper `/` — les skills installées apparaissent dans la liste des commandes disponibles.

```
/log-to-book
/linkedin-post
/session-journal
/noemie-memoir
/book-v2
```

## Désinstallation

```bash
./install.sh --uninstall
```

Ou manuellement :

```bash
rm ~/.claude/skills/log-to-book
rm ~/.claude/skills/linkedin-post
# etc.
```

## Personnalisation

Chaque skill est un fichier `SKILL.md` avec :

- **Frontmatter YAML** (`name`, `description`) — utilisé par Claude Code pour le déclenchement et l'affichage
- **Corps Markdown** — les instructions, le workflow, les templates et les règles

Pour adapter une skill à ton projet :

1. Modifier les chemins de fichiers cibles (ex: `docs/book/*.md` → ton chemin)
2. Adapter les templates aux conventions de ton équipe
3. Ajuster les règles de déclenchement dans la section "Quand utiliser"

## Structure

```
claude-skills/
├── README.md
├── install.sh
├── log-to-book/
│   └── SKILL.md
├── linkedin-post/
│   └── SKILL.md
├── session-journal/
│   └── SKILL.md
├── noemie-memoir/
│   └── SKILL.md
└── book-v2/
    └── SKILL.md
```

## Licence

MIT
