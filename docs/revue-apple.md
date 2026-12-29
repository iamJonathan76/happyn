# Revue Apple — compte démo & notes de revue (Option A)

But : permettre au relecteur d'Apple d'essayer HAPPYN **sans saisir de carte**, en
passant par un **événement gratuit** (flux `issue_tickets`, sans Stripe). Le flux
payant (Stripe, HAPPYN marchand officiel) est expliqué dans les notes ; une vidéo
d'un achat réel est fournie « sur demande ».

---

## 1. À préparer dans l'app (toi)

### a. Le compte démo
- Crée un compte avec un **courriel que tu contrôles** (pour recevoir un code si
  besoin) et un **mot de passe simple mais valide**.
- Note les identifiants — ils vont dans les notes de revue ci-dessous.
- Laisse ce compte **propre** (simple participant), pas organisateur.

### b. L'événement gratuit de démo
Crée-le depuis **ton compte** (ou celui d'Emmanuel), **pas** depuis le compte démo —
ainsi le relecteur vit le parcours participant proprement.
- **Titre** : `DEMO — Soirée HAPPYN (test revue)`
- **Public**, **date future** (ex. dans 2–3 semaines, pour qu'il soit actif)
- **Un type de billet GRATUIT** : prix **0**, stock suffisant (ex. 50)
- Adresse réelle (pour l'affichage carte)
- **Publie-le**

### c. Vérifie
- Connecté avec le **compte démo**, l'événement `DEMO — …` est **découvrable**.
- Inscription → **billet + QR** reçus dans « Mes billets ».

---

## 2. Notes de revue (à coller dans App Store Connect → App Review Information → Notes)

> Rédigées en anglais (le relecteur lit l'anglais). Remplace les crochets.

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
[adresse de contact / modération]
```

---

## 3. Rappels
- **Soumettre ≠ lancer** : garder « Manual release » — l'app approuvée attend le feu
  vert d'Emmanuel.
- Le flux payant doit **fonctionner en live** au moment de la revue (Stripe Connect
  actif) même si le relecteur passe par le gratuit — d'où la levée de
  « Virements suspendus » (vérif d'identité d'Emmanuel) avant de soumettre.
