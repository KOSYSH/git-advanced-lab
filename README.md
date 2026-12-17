# DevOps — Lab 3 · Git avancé

[Énoncé MLIAEdu](https://mliaedu.toubkalit.com/student/courses/16/labs/419) · [Exercice final](https://github.com/KOSYSH/my-git-lab)

## 1 à 3 — Initialiser le dépôt et créer les branches principales

`git init --initial-branch=main` crée la branche principale. Le premier commit ajoute ce README, puis `git switch -c develop` crée la branche d’intégration. `git branch -vv` permet de vérifier les références et leur suivi distant après publication.

## 4 à 6 — Développer et intégrer la première fonctionnalité

`git switch -c feature-A` et `git switch -c feature-B` partent du même commit de `develop`. Chaque branche ajoute indépendamment sa version exécutable de `greetA.sh`. La commande `git merge --no-ff feature-A` crée le premier commit de fusion sur `develop`.

## 7 et 8 — Déclencher et résoudre le conflit

![Conflit sur greetA.sh reproduit dans le terminal intégré de VS Code](captures/01-conflit.png)

`git merge feature-B` rencontre un conflit `add/add`. `git status --short` affiche `AA`, et `cat greetA.sh` montre les marqueurs de conflit. La résolution retient une salutation combinée, puis `git add greetA.sh` et `git commit` terminent la fusion. La capture rejoue l’étape à partir du commit d’origine dans une copie temporaire.

## 9 — Valider avec Bash

![Exécution des deux scripts et historique des fusions dans VS Code](captures/02-validation.png)

`./greetA.sh` et `./test_greet.sh` affichent chacun `Bonjour depuis feature A et B!`. Le premier script appelle la fonction lorsqu’il est exécuté directement. Le second la charge avec `source` et vérifie sa sortie. Le graphe conserve les deux fonctionnalités et les commits de fusion.

## 10 et 11 — Publier, relire et fusionner

`git push -u origin main develop feature-A feature-B` publie les quatre branches. La [pull request](https://github.com/KOSYSH/git-advanced-lab/pull/1) compare `develop` à `main`. La différence a été relue sur le compte auteur. La simulation ne comporte pas d’approbation indépendante.

![Pull request develop vers main fusionnée dans GitHub](captures/03-pull-request.png)

Le statut **Merged** confirme l’intégration de `develop` dans `main` par un commit de fusion. Les branches du laboratoire restent consultables.

## 12 — Exercice final

Le dépôt [my-git-lab](https://github.com/KOSYSH/my-git-lab) reprend le workflow sur `hello.sh`. Les commandes et la [pull request de l’exercice](https://github.com/KOSYSH/my-git-lab/pull/1) y sont documentées.
