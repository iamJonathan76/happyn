# Soumettre HAPPYN à l'App Store — guide pas à pas (build 5, v1.0.0)

Tout est prêt à copier-coller. Suis dans l'ordre. Les limites de caractères
d'Apple sont entre parenthèses. Langue principale : français ; anglais fourni
pour la localisation.

---

## AVANT de cliquer « Soumettre » — 2 vérifications

1. **Compte de revue** : connecte-toi avec le compte démo et vérifie que tu peux
   **t'inscrire à un événement GRATUIT** et recevoir le billet + QR dans
   « Mes billets ». C'est ce parcours que le relecteur suivra (pas de carte).
2. **Un événement payant créé pour de vrai, une fois** : seule preuve que le
   garde-fou `paid_events` a bien été retiré en prod. Si l'erreur
   `paid_events_disabled` revient → colle la migration dans le SQL Editor du
   dashboard Supabase.

---

## ÉTAPE 1 — Informations sur l'app
*App Store Connect → ton app → « Informations sur l'app »*

- **Nom** : `Happyn`
- **Sous-titre** : `Événements près de toi`
- **Catégorie principale** : Loisirs *(Entertainment)*
- **Catégorie secondaire** : Réseaux sociaux *(Social Networking)*
- **Droits d'auteur** : `2026 HAPPYN`
- **URL d'assistance** : `https://happynevents.com`
- **URL marketing** (optionnelle) : `https://happynevents.com`
- **URL politique de confidentialité** : `https://happynevents.com/legal.html`

---

## ÉTAPE 2 — Version 1.0.0, contenu FRANÇAIS
*Onglet « Distribution » / « App Store » → version 1.0.0*

### Texte promotionnel (170) — modifiable sans nouvelle revue
```
Découvre les événements autour de toi, prends ta place en quelques secondes et retrouve ton billet avec un QR code sécurisé. Crée et partage tes propres soirées.
```

### Description (4000)
```
HAPPYN, c'est la sortie qui commence dans ta poche.

Découvre les événements près de toi — soirées, concerts, rencontres communautaires, tech, food, sport — et prends ta place en quelques secondes. Billet gratuit ou payant, tu reçois immédiatement un QR code sécurisé qui change dans le temps : impossible à copier, scanné à l'entrée en un geste.

DÉCOUVRIR
• Les événements autour de toi, triés par catégorie et par date.
• Une recherche rapide par nom, artiste ou lieu.
• Vois qui y va avant de t'y rendre.

RÉSERVER
• Billets gratuits ou payants, selon l'événement.
• Paiement sécurisé, billet disponible aussitôt dans « Mes billets ».
• QR code rotatif signé pour l'entrée — ta place, à toi seule.

CRÉER & ORGANISER
• Crée ton événement en quelques minutes.
• Définis tes types de billets, gratuits ou payants.
• Scanne les billets à l'entrée directement depuis l'app.

VIVRE LE MOMENT
• Partage tes moments, suis les gens qui comptent.
• Reste au courant de ce qui se passe autour de toi.

HAPPYN est pensé pour les vraies rencontres, dans la vraie vie. On s'occupe de la billetterie et de l'organisation ; toi, tu profites de la soirée.

Des questions ? Écris-nous à contact@happynevents.com.
```

### Mots-clés (100)
```
événement,sortie,soirée,concert,billet,billetterie,QR,local,communauté,rencontre,ticket,agenda,festival
```

### Nouveautés de cette version (4000)
```
Première version de HAPPYN. Découvre les événements près de toi, prends ta place, crée tes propres soirées et retrouve tes billets avec un QR code sécurisé.
```

---

## ÉTAPE 3 — Localisation ANGLAISE
*Ajouter la langue « English (U.S.) » et coller :*

### Subtitle (30)
```
Events happening near you
```

### Promotional text (170)
```
Discover events around you, grab your spot in seconds, and keep your ticket as a secure rotating QR code. Create and share your own events too.
```

### Description (4000)
```
HAPPYN is the night out that starts in your pocket.

Discover events near you — parties, concerts, community meetups, tech, food, sports — and grab your spot in seconds. Free or paid, you instantly get a secure QR code that rotates over time: impossible to copy, scanned at the door in one tap.

DISCOVER
• Events around you, sorted by category and date.
• Quick search by name, artist or venue.
• See who's going before you head out.

BOOK
• Free or paid tickets, depending on the event.
• Secure payment, ticket available right away in "My tickets".
• Signed rotating QR code for entry — your spot, yours alone.

CREATE & HOST
• Create your event in minutes.
• Set up free or paid ticket types.
• Scan tickets at the door straight from the app.

LIVE THE MOMENT
• Share your moments, follow the people who matter.
• Stay in the loop on what's happening around you.

HAPPYN is built for real-life meetups. We handle ticketing and hosting; you enjoy the night.

Questions? Email us at contact@happynevents.com.
```

### Keywords (100)
```
event,events,night out,concert,ticket,ticketing,QR,local,community,meetup,party,festival,nearby
```

### What's New (4000)
```
First release of HAPPYN. Discover events near you, grab your spot, host your own, and keep your tickets as a secure QR code.
```

---

## ÉTAPE 4 — Captures d'écran
- Taille requise : **6,9"** (1320 × 2868). Celles encadrées faites via `compose.swift` conviennent.
- Jeu recommandé : Discover / fiche événement / billet QR / **messagerie (envoi de billet à un ami)** / création d'événement.
- Les mêmes captures peuvent servir pour FR et EN (pas de texte à traduire dessus).

---

## ÉTAPE 5 — Build
- Section **Build** → « + » → choisis le **build 5** (1.0.0).
- S'il est encore « En cours de traitement », attends ~5–30 min puis reviens.

---

## ÉTAPE 6 — Classification par âge
Réponds au questionnaire honnêtement : contenu généré par les utilisateurs
(posts), fonctions sociales, localisation. **Pas** de jeu d'argent, **pas** de
contenu pour adultes. Résultat attendu : **12+** ou **17+** selon les réponses.

---

## ÉTAPE 7 — Confidentialité de l'app (App Privacy)
Déclare ce que l'app collecte réellement :
- **Identité / compte** : e-mail (authentification).
- **Localisation** : approximative, pour « près de toi » (optionnelle).
- **Contenu utilisateur** : posts, photos partagées.
- **Identifiants** : id utilisateur Supabase.
- **Paiements** : traités par **Stripe** (HAPPYN marchand) — les données de carte
  ne transitent pas par nos serveurs.

Cohérence à vérifier avec `https://happynevents.com/legal.html`.

---

## ÉTAPE 8 — Informations pour la revue (App Review Information)

**Coordonnées de contact** : ton nom + téléphone + `contact@happynevents.com`

**Notes** (en anglais, remplace les crochets) :
```
DEMO ACCOUNT
Email: [courriel du compte démo]
Password: [mot de passe du compte démo]

ABOUT HAPPYN
HAPPYN is a local event discovery, ticketing and social app. Users discover
events, register for free or paid tickets, receive a rotating signed QR code for
entry, and interact socially (posts, following, "who's going").

HOW TO TEST (no payment required)
1. Sign in with the demo account above, or use "Sign in with Apple".
2. On the discovery screen, open the event titled "DEMO — Soirée HAPPYN (test revue)",
   a free event we created for review.
3. Tap to register / get the ticket. It is issued immediately (free event, no payment).
4. Open "My tickets" to see the ticket and its rotating QR code.

ABOUT PAID EVENTS
Paid event tickets are a real-world service (admission to in-person events),
processed via Stripe with HAPPYN as merchant of record. As these are goods and
services used outside the app, they are not offered through in-app purchase. The
full experience can be validated with the free demo event above. A short video of
a real paid purchase is available on request.

PERMISSIONS
- Location: used to show events near the user ("Near You"). Optional.
- Camera: used by organizers to scan ticket QR codes at the door. Optional.

AGE
The app has an age gate (14+ for general use; 18+ required for certain purchases).

CONTACT
contact@happynevents.com
```

> **Prépare le compte démo + l'événement gratuit AVANT** (voir `docs/revue-apple.md`).
> L'événement de démo doit être **public**, **daté dans le futur**, avec **un
> billet GRATUIT** (prix 0, stock ~50), créé depuis **ton** compte (pas le démo).

---

## ÉTAPE 9 — Prix & disponibilité
- **Prix** : Gratuit (le téléchargement de l'app ; la billetterie se paie à l'intérieur via Stripe).
- **Disponibilité** : pays voulus (au minimum Canada).

---

## ÉTAPE 10 — Diffusion & soumission
- **Diffusion** : choisis **« Diffuser manuellement »** — l'app approuvée attend
  TON feu vert avant d'être publique.
- Clique **« Ajouter pour la revue »** → **« Soumettre »**.
- Délai Apple review : généralement 24–48 h.

---

## Rappels
- Le flux payant doit **fonctionner en live** au moment de la revue (Stripe
  Connect actif) même si le relecteur passe par le gratuit — « Virements
  suspendus » déjà levé.
- **Soumettre ≠ publier** : avec « Diffuser manuellement », rien n'est public
  tant que tu n'as pas cliqué « Publier » après l'approbation.
