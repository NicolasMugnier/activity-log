# activity-log

Journal d'activité. Le dépôt est un Laravel Rust (Inertia, React, TypeScript, Tailwind, Vite) à la racine, sur SQLite.

## Environnement

```sh
devenv shell
```

Le shell fournit Rust, Node, la Laravel CLI officielle, sqlite3 et git. Rien à installer à côté, et aucun secret dans les fichiers devenv.

## Tests

```sh
devenv shell -- cargo test
```

Les tests du squelette tournent sur SQLite. `.env` reste sur la machine. Le modèle versionné est `.env.example`, sans clé et sans identifiant de base.
