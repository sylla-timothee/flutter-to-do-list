# Réponses — Évaluation Séance 3

## Développement d'applications mobiles — Bachelor 2 Informatique

> **Nom / Prénom :**  Sylla Timothée
> **Date :** 14 avril 2026

---

## Question 1 — StatefulWidget vs StatelessWidget

> Pourquoi l'écran de la todo list est-il un `StatefulWidget` et non un `StatelessWidget` ?  
> Que se passerait-il concrètement si on avait utilisé un `StatelessWidget` à la place ?

_Votre réponse (3 à 5 lignes) :_

L'écran de la todo list est un StatefulWidget car il a besoin de se reconstruire a chaque fois que l'utilisateur modifie quelque chose ou qu'il créer une nouvelle tache pour que tout ce qu'il fait soit afficher dyamiquement. Si j'utilise un stateless widget pour faire une todolist a la place d'un stateful, l'écran ne changera pas quand l'utilisateur modifiera une tâche ou en ajoutera une. 

---

## Question 2 — Le rôle de setState

> Que fait exactement `setState` dans le cycle de vie d'un widget Flutter ?  
> Que se passe-t-il si on modifie la liste de tâches (ajout, suppression, toggle) **sans** appeler `setState` ?

_Votre réponse (3 à 5 lignes) :_

Le setState redessine l'UI quand il est appelé et dans le cas de la todolist c'est lui qui va permettre d'afficher les modifications faites par l'utilisateur.

---

## Question 3 — La pile de navigation

> Expliquez le mécanisme de la pile de navigation Flutter.  
> Quand on navigue vers l'écran Statistiques, puis qu'on revient : que se passe-t-il en mémoire avec les écrans ? L'écran principal est-il reconstruit ?

_Votre réponse (3 à 5 lignes) :_

En gros quand on fait navigator push flutter empile un écran sur une pile et quand on fait pop il retire l'écran et affiche le précédent. Quand on navigue vers l'écran statistique et qu'on appui sur le bouton retour on retire l'écran statistique pour afficher l'écran todolist qui était sous la pile. Et non l'écran n'est pas reconstuit, il était la mais seulement en dessous de l'écran statistique. 

---

## Question 4 — Bug de déclaration

> Un étudiant déclare son `TextEditingController` **à l'intérieur** de la méthode `build()` au lieu de le déclarer comme variable d'instance dans le `State`. Son champ de texte semble se comporter bizarrement.
>
> Expliquez le problème que cela pose et pourquoi.

_Votre réponse (3 à 5 lignes) :_

Le problème est que a chaque fois que le widget est reconstruit une nouvelle instance du TextEditingController est créée du coup quand l'utilisateur tape sur son clavier le texte disparait.

---

## Question 5 — Choix de conception

> Votre application gère les tâches avec une simple `List` en mémoire. Quand l'utilisateur ferme l'application, toutes les tâches disparaissent.
>
> — Nommez une approche ou un package Flutter qui permettrait de persister les données entre deux lancements de l'app.  
> — Sans écrire de code, expliquez où dans l'architecture de l'app vous feriez les modifications.

_Votre réponse (3 à 5 lignes) :_

Il faudrait intégrer une base de donnée. On pourrait utiliser la bibliothèque Shared_Preferences et sauvegarder la liste. Personnellement je ferais un nouveau fichier qui contiendrai les fonctions de sauvegarde, et mon widget appelle mes fonctions quand il se redessine en faisant appel a State.
