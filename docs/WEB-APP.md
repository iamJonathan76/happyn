# HAPPYN sur le web — découverte et billetterie

Rédigé le 2026-12-27. Ce document propose de transformer `web/` — aujourd'hui
une **vitrine** — en une vraie surface de **découverte et d'achat de billets**,
pour aller live **sans attendre la validation Apple**, et garder le mobile comme
complément. Il ne remplace rien : `LANCEMENT.md` reste la source de vérité sur
l'état du projet. Il s'y rattache partout où une étape web dépend d'une décision
déjà prise là-bas.

Tout ce qui suit a été **vérifié dans le dépôt le 2026-12-27**, sauf mention
contraire explicite.

---

## 0. Pourquoi ce pivot

Le produit est prêt côté code ; c'est la **validation App Store** qui fait
attendre les utilisateurs. Or le web n'a pas de portier : on pousse, on est
live. C'est le playbook des grands de la billetterie (Shotgun, Dice, Luma,
Eventbrite) — **la découverte et l'achat vivent d'abord sur le web**, l'app
s'installe *après*, quand on est devenu client. Personne ne télécharge une app
pour acheter un billet à un événement découvert via un lien ; il clique, il
voit, il paie.

Le pivot est réaliste pour **une seule raison, et elle est décisive** : le dos
est déjà construit et éprouvé. Un front web n'est **qu'une couche de vue**
par-dessus un backend qui tourne. Le dur — paiements, registre, RLS, auth — est
fait.

---

## 1. Ce qui est déjà construit (et réutilisé tel quel)

**Backend (Supabase, projet `jvjvuozvlzqqmcjanvnh`)** : 105 migrations, 13
fonctions Edge en production. Découverte, billetterie, **QR signé rotatif**
(`mint-qr`), scanner, transferts de billets, Stripe Connect, remboursements,
tableau de bord organisateur, social, légal, modération. Rien de tout cela n'est
à refaire pour le web.

**Le fait qui porte tout le reste — vérifié** : la policy `events readable`
(`20261008010000_access_rule_fixes.sql`) autorise **`anon`** à lire tout
événement **public et publié** ; idem `ticket_types` (`event_is_readable()`,
`20260814020000`). Donc :

- un **visiteur sans compte** peut parcourir la découverte et ouvrir une fiche
  d'événement, avec la seule clé **publique** (anon) ;
- chaque événement devient un **lien partageable et indexable** — le moteur de
  croissance du web (un lien sur Instagram amène directement à l'achat).

**Web actuel** : `web/` est **statique** (HTML/CSS/JS + REST Supabase, déployable
Vercel/Netlify, aucun build). Il contient la landing, les pages légales (lues
depuis la base via anon), le reset de mot de passe, les pages de retour Stripe
Connect et la suppression de compte. `web/SPEC.md` §1 le cadre explicitement :
*« ce n'est pas une version web de l'application »*. **Le patron web → backend
existe donc déjà** : `web/assets/js/config.js` tape l'API REST de Supabase avec
la clé publishable.

---

## 2. Périmètre du MVP web — « découverte + billet »

Tout réutilise le backend. Le travail = **la couche de vue**.

| Écran web | Réutilise (existant) | Nouveau travail | Poids |
|---|---|---|---|
| Découverte (liste, recherche, filtres, « autour de moi » via géoloc navigateur) | lecture anon de `events` | front | moyen |
| **Fiche d'événement publique** (partageable, SEO) | lecture anon `events` + `ticket_types` | front + **rendu serveur** | moyen |
| Connexion / inscription (e-mail + Google) | Supabase Auth | front | moyen |
| Checkout (choix billet → `create-payment-intent` → Stripe Payment Element → confirmation) | fonction Edge + Stripe.js | front | moyen — **plus simple qu'en mobile** |
| Mes billets + **page billet (QR rotatif)** | `mint-qr` | front | léger |
| Annuler un billet | `cancel-ticket` | front | léger |

**La friction de la porte est réglée** : la page billet web rend le **même QR
rotatif signé** que l'app (`mint-qr` existe). Apple/Google Wallet = bonus plus
tard, pas un prérequis.

### Reste mobile pour le MVP (ne pas porter maintenant)

Création d'événement, **scanner à l'entrée** (la porte a de toute façon un
téléphone ; l'organisateur utilise l'app), fil social / moments / DM, tableau de
bord organisateur et versements. Le web **vend des billets** ; le reste suit.
Les organisateurs sont peu nombreux et déjà sur l'app — pas besoin de leur
donner le web d'abord.

---

## 3. Ce que le pivot n'évite PAS

Le web ne saute **aucune** de ces étapes — ce sont les mêmes prérequis que le
lancement de l'app. À ne pas prendre pour des raccourcis.

1. **Stripe en production + Connect pleinement activé** (secrets des fonctions
   Edge, événements du webhook) — `LANCEMENT.md` §4. Le checkout web en dépend
   exactement comme l'app. Stripe est encore en **mode test** aujourd'hui.
2. **Écran de consentement Google → « Production »** (`LANCEMENT.md` §3.1 bis) :
   tant qu'il est en « Test », le login Google **web** ne marche que pour les
   comptes testeurs listés — bloqueur de lancement, pas un détail.
3. **Relecture légale des deux langues** (`LANCEMENT.md` §3.4) : risque
   identique à l'app, pas spécifique au web.

### Le seul vrai nouveau bloqueur qu'ajoute le web

- **Le domaine** n'est toujours pas acheté (`web/SPEC.md` §7 ; les adresses de
  contact et les URLs de retour Stripe pointent déjà vers `happynevents.com`).
  Un web qui **est** le produit rend l'achat du domaine urgent : c'est l'adresse
  que les gens partageront.

### Contourné pour démarrer

- **Connexion Apple sur le web** exige un *Services ID* + un secret OAuth Apple
  renouvelé tous les 6 mois (`LANCEMENT.md` §1, note « flux web »). On **lance le
  web avec e-mail + Google d'abord**, Apple web plus tard. Inutile de bloquer
  dessus.

---

## 4. La décision de stack (à trancher)

Le `web/` actuel est **statique pur**. Pour l'auth + le checkout, `supabase-js`
+ `Stripe.js` suffisent **sans build**. **Mais** les fiches d'événement doivent
être **partageables et bien indexées** (le moteur de croissance) → elles ont
besoin de **rendu serveur** (métadonnées Open Graph correctes par événement,
contenu visible par les robots). C'est le point qui tranche le choix.

Options, de la plus légère à la plus structurée :

- **Statique + SPA** (rester sur l'existant, ajouter supabase-js/Stripe.js).
  Le moins de travail, zéro build — mais **pas de rendu serveur** : les fiches
  d'événement partagées n'auraient ni bel aperçu de lien ni indexation. Rejeté
  pour les pages publiques, acceptable pour les écrans privés (mes billets).
- **Astro.** Rendu serveur des pages publiques, JS minimal ailleurs, très proche
  de l'esprit « statique + îlots » déjà en place. Build léger.
- **Next.js.** Rendu serveur complet, écosystème le plus fourni (c'est ce que
  `web/SPEC.md` recommandait déjà). Plus lourd, mais le plus balisé pour
  auth + paiement + SEO.

**Décidé le 2026-12-27 : Next.js.** Rendu serveur complet pour les fiches
d'événement (Open Graph + indexation), l'écosystème le plus fourni pour
auth + paiement + SEO, et le plus familier si le front est repris par Demba ou
Soumare. Le dossier `web/` statique actuel (landing, légal, reset, retours
Stripe, suppression de compte) reste tel quel ou sera intégré progressivement —
il n'y a aucune urgence à le réécrire puisqu'il remplit déjà son rôle de
vitrine et débloque la publication des stores.

---

## 5. Ordre de construction proposé

Un écran à la fois, chacun vérifié avant le suivant (même discipline que l'app) :

1. Fiche d'événement publique (rendu serveur, partageable) — valeur immédiate,
   même sans login : un lien d'event qui s'ouvre et s'achète.
2. Découverte (liste + recherche + « autour de moi »).
3. Auth web (e-mail + Google).
4. Checkout (Stripe Payment Element) — **après** le passage de Stripe en prod.
5. Mes billets + page QR + annulation.

---

## 6. Ce qui n'est PAS encore vérifié

- Le comportement exact de la recherche/filtres côté REST (quelles colonnes,
  quels index) — à regarder dans les providers Dart (`lib/core/events`) au
  moment de construire la découverte.
- Les portées lisibles par `anon` au-delà de `events`/`ticket_types` (ex.
  profils d'organisateur, adresses publiques) — à confirmer policy par policy
  avant d'afficher quoi que ce soit de nouveau.
- Que `create-payment-intent` et `mint-qr` fonctionnent avec un **JWT web**
  (session Supabase navigateur) sans adaptation — très probable, mais à tester.
