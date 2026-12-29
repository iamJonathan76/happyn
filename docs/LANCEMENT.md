# HAPPYN — État et ce qui reste

État au 2026-11-13 — 103 migrations, 13 fonctions Edge. **Le code n'est plus le
goulot d'étranglement.** Ce qui reste se répartit en trois familles très
inégales : des **décisions** (rapides, mais elles bloquent le reste), de la
**configuration** (mécanique), et ce qui n'est **pas encore écrit**.

Ce qui manque encore et **n'est pas du peaufinage**, vérifié dans le dépôt le
2026-11-13 :

- ~~**Sign in with Apple**~~ — **fait et testé sur iPhone le 2026-10-30.**
  `sign_in_with_apple` (natif, nonce → `signInWithIdToken`), bouton branché,
  capacité *Sign in with Apple* sur l'App ID et fournisseur Apple activé dans
  Supabase (bundle `com.happyn.happyn` dans *Authorized Client IDs* ; le secret
  OAuth ne sert qu'au flux web, pas au natif iOS). Règle 4.8 levée.
- ~~**Les statistiques de l'organisateur**~~ — **fait** (migration
  `20261029000000_organizer_dashboard`, RPC `organizer_dashboard`). Écran
  `organizer_dashboard_screen.dart`, atteignable depuis Réglages et les
  notifications : revenu net, billets vendus, entrées, taux de présence,
  prochain versement, classement par événement, filtres semaine/mois/tout.
  Hors périmètre encore : vues/impressions et entonnoir de conversion (aucune
  collecte de ces signaux).
- **Les rappels avant événement** — **fonction écrite le 2026-11-12**
  (`20261112000000_event_reminders`, `private.send_event_reminders()` : une
  notification `event_reminder` par détenteur d'un billet valide, ≈ 24 h avant,
  une seule fois par événement, sans courriel). **Reste à planifier le cron
  horaire** : la migration ne le fait pas — même situation que les notes
  d'événement (§ 5). Tant que le `cron.schedule` n'est pas posé côté Supabase,
  rien ne part.

---

## Parcours d’entrée — refonte du 2026-12-05

Accueil, trois fiches d’onboarding et inscription e-mail reprennent la maquette
validée : collage sport / musique / rencontres autour d’un café, logo HAPPYN
original, fond sombre, actions violettes et libellés de champs permanents.
Apple / Google / e-mail, barrière d’âge et acceptation des documents légaux
conservent leur fonctionnement. Images de démonstration et polices embarquées
avec leurs licences pour afficher le parcours sans téléchargement de médias.

Vérifié : `flutter analyze` sans anomalie ; 12 tests de parcours FR/EN,
formats 320×568, 390×844 et 1032×1376, texte normal et agrandi à 160 %,
défilement avec clavier ; rendu de l’accueil lancé et inspecté sur simulateur
iPhone 17. Les tests traversent les trois fiches, le choix d’authentification
et le formulaire e-mail. Aucun compte réel créé pour cette vérification.
Reste à confirmer sur téléphone physique et à inclure dans un prochain build
TestFlight / App Store. Aucun envoi de build ni push git dans cette intervention.

---

## Versements et revenus — refonte du 2026-12-08

Les deux pages reprennent la maquette validée : état bancaire compact, aide
et historique en feuilles, revenus et réservations lisibles, vignettes par
événement, badge Gratuit et explication des réservations sans revenu.
Les trois périodes existantes restent disponibles et le tableau démarre sur Tout.

Correction d’affichage partagée : `OrganizerEventStat.hasPayout` exige un net
strictement positif provenant du registre. Proposer un tarif payant, sans
argent disponible, ne suffit plus à afficher une retenue. Le bloc prochain
versement exclut aussi les versements déjà payés. L’argent reste suivi si les
tarifs de l’événement ont changé après une vente. Les contrôles de retenue,
le registre serveur, les commissions et les règles de remboursement ne changent
pas ; aucune migration ni opération Stripe n’est requise pour cette correction.
L’historique conserve les versements payés, échoués, annulés et sans solde.

Vérifié : analyse Flutter sans anomalie, 17 tests ciblés (FR/EN, 320×568,
390×844, 1032×1376, texte agrandi, vrais fonds retenus, absence de ventes,
remboursement total et historique), deux pages lancées et inspectées dans le
simulateur iPhone 17 avec des données locales de démonstration. Captures dans
`design/finance-2026-12-08/`. La suite complète donne 70 succès et un échec
préexistant : `test/age_test.dart` attend encore 14 ans alors que
`kMinAccountAge` vaut 18 depuis la décision du 2026-10-09 ; ces deux fichiers
sont inchangés dans cette intervention. Reste à vérifier sur téléphone physique et à
retester l’ouverture du vrai portail bancaire (l’erreur Stripe signalée
séparément n’a pas été reproduite avec un compte réel). Aucun push, déploiement
ou envoi de build dans cette intervention.

---

## 0. Stratégie de lancement — app complète, validée par Apple, lancée à la main (décidé le 2026-11-16)

*(Remplace l'idée « gratuit d'abord » du 2026-11-15, abandonnée : le drapeau
`paid_events_enabled` et son garde-fou ont été retirés le 2026-11-16.)*

Décision d'Emmanuel : on code l'app **complète, paiement inclus** — pas de
« bientôt » dans l'app, qu'Apple recale comme fonction en placeholder — on la
fait **valider par Apple**, et comme on lance nous-mêmes **à la main**, l'app
approuvée peut **attendre** (« manual release ») pendant qu'on étudie le reste.

**Tout se fait au nom d'Emmanuel pour l'instant** (personne physique, § 2.4). La
société et le transfert s'étudient en parallèle, sans bloquer la validation.

Ce que ça implique concrètement :

- **Pas d'IAP Apple.** Les billets d'événement sont un service du monde réel :
  Apple n'exige pas son paiement in-app, Stripe est permis (comme Eventbrite,
  Dice). Pas de commission Apple de 30 %. *(À reconfirmer dans les guidelines au
  moment de soumettre.)*
- **Le paiement doit MARCHER pour la revue.** Il faut donc Stripe Connect
  fonctionnel (§ 4) **avant** de soumettre, et un **chemin de test pour le
  relecteur** (événement de démo + code promo/gratuit, ou instructions), car il
  ne saisit pas de vraie carte.
- **Soumettre ≠ lancer.** « Manual release » garde l'app approuvée jusqu'à ton
  feu vert. L'exposition de marchand ne devient réelle qu'au **lancement** (vraies
  ventes) — d'où le fait qu'on peut valider maintenant et **incorporer avant de
  lancer pour de vrai**.

**Note de décision** (page web + PDF, 2026-11-15) : risques en nom propre, « qui
paie en cas de litige », ce qu'une société change — à relire avec un
avocat/comptable.

**Travailler pendant que c'est live.** Le code de l'app est isolé par build ; la
base est partagée. Une fois de vrais utilisateurs installés : migrations
**additives** seulement, et **toujours** le banc `tests/rls/run.sh` avant la
prod. Une migration ne devient live que lorsqu'on l'applique soi-même dans
l'éditeur SQL ; les fichiers et git n'y touchent pas.

---

## 1. Fait, et vérifié de bout en bout

| | |
|---|---|
| Découverte, billetterie, QR signé rotatif, scanner | ✅ |
| Transfert de billet — aux gens qu'on suit, âge et blocage vérifiés ; payé puis transféré = non remboursable | ✅ code (2026-10-07) |
| Événements privés, code d'invitation, portée des photos | ✅ |
| Partie sociale : publications, fil, profils, suivi, « Qui y va » | ✅ |
| Commentaires — fermables par l'auteur, signalables, filtrés par les blocages en base | ✅ code (2026-10-07) |
| Feuille d'envoi (dans HAPPYN et vers les autres apps) et transfert aux gens qu'on suit | ✅ en prod |
| Âge (14 / 18), FR-EN dans l'app | ✅ |
| Suppression de compte — v2 : ne fait perdre ni argent ni preuves | ✅ code, en prod (2026-10-06) |
| Page publique de suppression, exigée par Google Play | ✅ code, `web/delete-account.html` |
| Annulation et versement ne peuvent plus se croiser | ✅ en prod (2026-10-06) |
| Modération complète + alerte courriel — Apple 1.2 | ✅ testée |
| Domaine, SMTP, adresse de contact | ✅ |
| Réinitialisation du mot de passe | ✅ testée |
| Compteur de ventes pour l'organisateur | ✅ |
| Annulation de billet + remboursement | ✅ code |
| Adresses structurées, coordonnées, adresse privée protégée | ✅ |
| « Near You » — GPS, ville, trois états | ✅ |
| **Notifications poussées (Android)** | ✅ testées |
| Notifs versement à l'organisateur (retenu / versé) | ✅ code + banc RLS |
| Notifs poussées sur iOS (APNs + Firebase) | ✅ testées sur iPhone (2026-10-30) |
| Registre des paiements (`payments`) — répond à « il a payé, pas de billet » | ✅ code |
| Stripe Connect : inscription, versements, contestations | ✅ code, § 4 |
| Tableau de bord organisateur — revenu net, vendus, entrées, taux de présence, prochain versement, classement par événement, semaine/mois/tout | ✅ code (2026-10-29) |

---

## 2. Décisions en attente

### 2.1 Le taux de commission — décidé : 5 %

**5 %**, confirmé le 2026-09-29. `public.platform_fee_bps()` vaut déjà 500 : il
n'y a rien à changer. (Le commentaire « placeholder » dans
`20260927000000_stripe_connect.sql` est désormais périmé ; la migration est
appliquée, on ne la réécrit pas.)

Le taux est **figé sur chaque événement à sa création**. Le changer plus tard
ne touchera que les événements créés ensuite.

**Pas de frais de service à l'acheteur.** Le prix affiché est le prix payé.
Ajouter des frais à la dernière étape du paiement est précisément ce que la loi
ontarienne sur la protection du consommateur regarde de travers, et ce serait en
contradiction avec le reste du produit.

#### Le prix se saisit en NET, pas en brut

L'organisateur dit ce qu'il veut **toucher** ; l'app calcule ce que l'acheteur
paiera :

    prix affiché = (net + 0,30) / (1 − 0,029 − commission)

20 $ voulus donnent 22,05 $ affichés (arrondi au cent **supérieur** : on ne
rend jamais moins que demandé). Les deux champs se suivent dans les deux sens,
et des pastilles d'arrondi (0,25 / 0,50 / 1 / 5 $) permettent d'éviter un
« 22,05 $ » disgracieux — l'organisateur voit aussitôt ce que l'arrondi lui
rapporte.

Le calcul vit dans `lib/core/payments/pricing.dart`, couvert par
`test/pricing_test.dart`, et reproduit `event_ledger` : *brut − frais Stripe −
commission*. Le taux est **lu en base** (`platformFeeBpsProvider`) et non
recopié : deux définitions finiraient par diverger.

**C'est une estimation, et l'interface le dit** (« Tu reçois environ »). Une
carte étrangère coûte ~3,5 % à Stripe au lieu de 2,9 % : le montant exact
n'existe qu'après la vente, et c'est celui de l'écran Versements.

Reste ouvert : **qui absorbe les frais Stripe d'un billet remboursé** (Stripe ne
les rend pas). Faible enjeu tant que les annulations sont rares, mais à trancher
une fois.

### 2.2 Le moment du versement — décidé et implémenté

**Fin de l'événement + 3 jours**, dans `public.payout_delay_days()`.

La fenêtre d'annulation se ferme avant le début de l'événement
(`events.cancellation_hours`), donc au moment du versement plus aucun
remboursement ne peut être demandé depuis l'app. Les contestations bancaires
restent possibles 120 jours : elles sont traitées à part (§ 4), en neutralisant
le paiement contesté au lieu d'attendre.

### 2.2 bis Remboursements — décidé le 2026-10-08 : frais de service à la charge de l'acheteur qui annule

*Remplace la décision du 2026-10-02 (remboursement intégral des deux côtés,
HAPPYN absorbant les frais Stripe).*

| Qui annule | L'acheteur récupère | Les frais Stripe (2,9 % + 0,30 $) |
|---|---|---|
| **L'acheteur**, avant le délai de l'organisateur | Le prix **moins les frais de service** (0,88 $ sur 20 $) | Payés par l'acheteur — retenus sur son remboursement |
| **L'organisateur** (événement annulé) | **100 %** | À la charge de l'organisateur (voir « l'asymétrie », plus bas) |
| Erreur de paiement (double, sans billet) | **100 %** | HAPPYN |

Les frais retenus valent **exactement** ce que Stripe garde : ni HAPPYN ni
l'organisateur n'y gagnent. Les organisateurs sont les partenaires qui font
vivre la plateforme ; une annulation d'acheteur ne doit rien leur coûter.

L'objection du 2026-10-02 — une retenue déclencherait des contestations à
15 $ — est traitée par l'affichage : les frais sont annoncés **au-dessus du
bouton de paiement**, rappelés sur le billet et dans la confirmation
d'annulation. Une retenue annoncée se défend devant une banque ; une retenue
surprise, non.

**Implémenté le 2026-10-08** : formule unique en base
(`cancellation_fee_terms()` / `cancellation_fee_cents()`), lue par l'app pour
l'affichage ; `cancel-ticket` rembourse le prix moins les frais et les note sur
le paiement (`payments.retained_fee_cents`) ; `event_ledger` n'applique pas la
commission sur ces frais. Migration `20261008030000_cancellation_fee`, appliquée
et vérifiée en production, 5 tests dans `tests/rls/`. Fonction Edge déployée.
**Reste à confirmer sur téléphone** (affichage avant achat, montant dans la
confirmation d'annulation).

**[AVOCAT]** : une retenue égale au coût du prestataire de paiement, annoncée
avant l'achat, est-elle acceptable pour un acheteur québécois ?

### 2.2 ter Contestations bancaires — en attente de décision

Une contestation coûte ~15 $ de frais Stripe, et le prix du billet est repris
par la banque. Aujourd'hui, le prix est retiré du versement de l'organisateur
et les 15 $ sont prélevés sur le solde de HAPPYN, sans que ce soit écrit nulle
part.

Recommandation (2026-10-08) : HAPPYN paie les 15 $ ; le prix du billet est perdu
par l'organisateur seulement si l'événement n'a pas eu lieu ; un billet scanné
est défendu avec la preuve du scan. Reste à trancher : la carte volée (le voleur
a eu sa place).

#### L'asymétrie qui compte

Les deux cas n'ont pas la même forme de risque :

- **L'acheteur annule** : minoritaire au sein d'un événement. Les billets
  gardés du même événement couvrent la perte (1,00 $ de commission contre
  0,88 $ de frais perdus).
- **L'organisateur annule** : 100 % des billets remboursés, donc aucune
  commission sur cet événement. Rien ne le couvre à l'intérieur. Ce sont les
  AUTRES événements qui paient — 200 billets annulés coûtent 176 $, soit la
  marge de 3 520 $ de ventes réussies ailleurs.

Aujourd'hui le versement est borné à zéro (`greatest(..., 0)`) : le solde
négatif est effacé, pas reporté. **C'est donc HAPPYN qui absorbe**, et qui ne
récupère jamais.

#### L'événement a-t-il eu lieu ? — décidé le 2026-10-08, à construire avant d'ouvrir à des tiers

Aujourd'hui, un versement part parce que le temps a passé : rien ne vérifie
que l'événement a eu lieu. C'est la fraude type des billetteries (faux
événement, billets vendus, organisateur disparu) — et HAPPYN étant le
marchand, ce sont ses fonds qui remboursent les contestations bancaires.

Décisions :

- **Retenue portée à 5 jours** après la fin (au lieu de 3) :
  `payout_delay_days()`, plus les textes qui disent « 3 jours » (écran des
  versements, politiques légales).
- **Le scan comme preuve** : billets payants vendus et **0 % scannés** →
  versement « en vérification », jamais automatique.
- **La voix des acheteurs** : le lendemain de la fin, notification aux
  détenteurs « Comment s'est passé … ? » → « C'était bien » / « L'événement
  n'a pas eu lieu ». Un seul « n'a pas eu lieu » suspend le versement. Une
  contestation bancaire aussi.
- **Nouvel organisateur sous surveillance** : ses **2 premiers** événements
  payants passent toujours par la file de modération (résumé : vendus,
  scannés, retours, Moments, contestations ; actions « Verser » /
  « Rembourser les acheteurs »). Automatique à partir du 3e, sauf signal.

Pas bloquant pour le test interne (un seul organisateur : nous).

#### La dette organisateur — à construire avant d'ouvrir à des tiers

La réponse à ce cas est de reporter le solde négatif sur les **prochains**
versements de l'organisateur : la plateforme avance, puis récupère. C'est ce
que font Eventbrite et Stripe.

Déclencheur : **avant d'accepter des organisateurs tiers**, pas avant le
lancement — tant que tu es seul organisateur, personne d'autre ne peut te
faire perdre d'argent en annulant.

Deux faiblesses connues du modèle, à traiter en même temps :

- l'organisateur qui ne revient jamais : dette irrécupérable. Parade —
  interdire de publier un événement payant tant qu'une dette existe ;
- l'organisateur découragé : il faut annoncer le coût **dans le dialogue
  d'annulation**, à côté de « 200 billets, 4 000 $ à rembourser ».

En attendant, la vraie protection est de **choisir à la main** qui a le droit
de vendre.

### 2.3 Le plancher d'annulation — décidé le 2026-11-15 : option A

L'organisateur pouvait choisir `0` (aucune annulation), sans que **rien ne le
signale à l'acheteur**.

- **A (RETENUE)** — retirer `0` : minimum 24 h garanti par HAPPYN
- **B** — garder `0` mais l'afficher clairement à l'achat

Reste à faire (🤖, non encore codé) : retirer l'option « aucune annulation » de
l'écran de création, et le garde-fou en base pour qu'un `0` soit refusé
(min 24 h). Les textes qui mentionnent « aucune annulation » suivent.

### 2.4 L'entité juridique — décidé le 2026-11-15 : personne physique pour démarrer

Sans entreprise, les conditions lient **personnellement** Emmanuel, et il porte
la responsabilité des événements d'autrui vendus sur la plateforme. Stripe
Connect l'exigera probablement. C'est aussi ce qui ouvrirait `happyn.ca`.

**Décision.** HAPPYN se lance **au nom d'Emmanuel** (personne physique). C'est
tenable parce que le lancement est **gratuit** (§ 0) : pas de marchand, pas de
taxe, pas de contestation tant qu'aucun argent ne circule. Le transfert vers une
**société (+ D-U-N-S)** est prévu **plus tard**, et doit avoir lieu **avant le
Palier 2** (l'ouverture du payant à des organisateurs tiers).

**Ce dans quoi il s'engage — le transfert a ses contraintes**, documentées le
2026-11-15 pour qu'il décide en connaissance de cause :

- **App (Apple)** : procédure officielle de *transfert d'app* vers le compte de
  la société (on ne convertit pas un compte particulier en organisation) ;
  certificats et clé APNs à refaire côté receveur.
- **Argent (Stripe)** : on ne change pas l'entité d'un compte individuel en
  société — en pratique **nouveau compte** au nom de la société, puis migration.
  Avec Connect, migrer une plateforme **vivante** est le point délicat : d'où
  l'intérêt d'incorporer **tant qu'il y a peu de paiements et peu
  d'organisateurs**.
- **Juridique / données** : la base ne bouge pas, mais le **marchand officiel**
  change → CGU, politique et nom affiché à mettre à jour, utilisateurs à
  informer. Volet pour l'avocat du Palier 1.c / § 3.4.

**La leçon** : plus on attend pour incorporer, plus le transfert coûte cher
(plus de paiements, d'organisateurs, d'historique Connect à migrer). Le bon
moment = **juste avant d'ouvrir le payant à des tiers**.

Une **note de décision** (page web + PDF, 2026-11-15) résume ce plan, les
risques en nom propre, « qui paie en cas de litige » (contestation : l'argent est
repris au marchand ; sans société = Emmanuel directement, avec société = la
société, biens personnels en principe à l'abri, sauf taxes de vente impayées,
garantie personnelle ou fraude), et sert à préparer la discussion avec un
avocat/comptable. **Ce n'est pas un avis juridique.**

### 2.5 Les onze `[À DÉCIDER]` du recueil légal

Voir `docs/LEGAL-DRAFT.md`. Les plus urgents : la taxe de vente (qui perçoit et
remet), et le remboursement automatique ou non d'un événement annulé.

---

### 2.6 HAPPYN réservé aux 18 ans et plus — décidé le 2026-10-09

Avant : un compte dès 14 ans, 18 ans pour organiser. Désormais **18 ans pour
tout compte**, l'âge de la majorité en Ontario et au Québec — comme Eventbrite
au Canada. Raisons : la messagerie privée entre mineurs et adultes inconnus,
les soirées et l'alcool parmi « tous les événements », un achat de mineur
annulable après coup, et une clause « le parent autorise » que rien ne
vérifiait. Aucun compte de moins de 18 ans n'existait : le changement ne
coûtait rien. Pour un événement familial, un parent achète le billet.

Ce qui est imposé **par la base**, et plus seulement par l'app
(`20261009020000_adults_only`, 13 tests) :

- `min_account_age()` = 18 ; un profil avec une date plus récente est refusé,
  y compris à l'inscription par l'API (la date saisie arrive maintenant dans
  le profil dès la création) ;
- la date de naissance est **figée** une fois donnée (correction possible
  seulement par le serveur, sur demande au support) ;
- créer un événement exige 18 ans ; l'âge minimum d'un événement (18+, 21+ ;
  14+ et 16+ supprimés) est revérifié à l'émission d'un billet gratuit et
  avant le paiement d'un billet payant ; sans date connue, pas de billet.

Textes : conditions et confidentialité en **Version 1.1**
(`20261009030000_legal_documents_adults`), ré-acceptées par chacun.

## 3. Avant de donner l'app à qui que ce soit

### 3.1 Le DSN Sentry — fait le 2026-10-08

Branché et vérifié : une erreur de test envoyée depuis l'app (bouton réservé au
mode débogage, dans les réglages) est arrivée dans Sentry. Le DSN vit dans
`dart_defines.json`, ignoré par git, et passe par
`--dart-define-from-file=dart_defines.json` — voir `docs/BASCULE-MACHINE.md`.
Aucune donnée personnelle, aucune capture d'écran ; 20 % des sessions mesurées
pour les performances.

### 3.1 bis L'écran de consentement Google bloque tout le monde sauf toi

Symptôme observé : la connexion Google marche sur le téléphone du développeur,
pas sur celui d'un ami. Ce n'est pas un bug de l'app.

Tant que l'écran de consentement OAuth est en statut **« Test »**, Google
n'autorise QUE les comptes inscrits dans la liste des testeurs — 100 au maximum,
ajoutés un par un à la main. Tout autre compte reçoit un refus de Google avant
même d'atteindre l'app.

**C'est un bloqueur de lancement, pas un détail** : publier l'app dans cet état
signifie que personne ne peut se connecter avec Google.

Le correctif est le passage en **« Production »** dans Google Cloud Console →
API et services → Écran de consentement OAuth. Bonne nouvelle : l'app ne demande
que les portées `email` et `profile` (voir `login_screen.dart`), qui ne sont pas
sensibles — le passage en production n'exige donc pas l'examen de vérification
de Google, qui prend des semaines.

Dans l'intervalle, ajouter un compte à la liste des testeurs prend trente
secondes et prend effet immédiatement.

### 3.2 Le contrôle du nonce sur la connexion Google — rétabli le 2026-10-08

`google_sign_in` 7.2 permet enfin de passer un nonce : l'app en génère un,
donne son empreinte SHA-256 à Google et la valeur brute à Supabase
(`lib/core/auth/google_auth.dart`). « Skip Nonce Check » est **décoché** dans
Supabase, et la connexion Google a été vérifiée sur appareil ensuite. Un jeton
Google qui fuirait ne peut plus être rejoué pour ouvrir une session.

### 3.2 bis Le consentement aux conditions — enregistré depuis le 2026-10-09

Avant toute autre étape (date de naissance comprise), un compte qui n'a pas
accepté la version en vigueur des **conditions d'utilisation**, de la
**politique de confidentialité** et des **règles de la communauté** voit un
écran dédié, sur le modèle de Google (depuis le 2026-10-09) : le résumé « En
bref » de chaque document, tiré du document lui-même et dans la langue de
l'app, avec un lien vers le texte complet ; puis, tout en bas et atteignable
seulement en faisant défiler, une phrase qui nomme ce qu'on accepte (versions
comprises), une case à cocher, et le bouton « J'accepte », grisé tant que la
case ne l'est pas. Refuser = se déconnecter.

Corrigé le 2026-10-09 (`20261009060000`) : accepter une MISE À JOUR échouait
en boucle — le serveur exigeait aussi les documents déjà acceptés et
inchangés, que l'écran n'envoie pas. Seuls les documents en attente sont
désormais exigés ; un test reproduit le cas.

L'acceptation est écrite **par le serveur** (`accept_legal_documents`), avec
son heure, et seulement pour les versions que l'écran a affichées — l'app ne
peut plus écrire dans `user_legal_acceptances`. Si une version change entre
l'affichage et le clic, le serveur refuse et l'écran se recharge.

**Publier une nouvelle version** : changer `version` dans `legal_documents`.
Au lancement suivant, chaque compte se voit re-présenter le document, marqué
« Mis à jour ». Ce qui reste manuel : prévenir **30 jours avant** un changement
important, comme les conditions le promettent.

Les comptes existants (testeurs) passent par l'écran au prochain lancement.

### 3.3 Les textes légaux — Version 1.0 publiée le 2026-10-09

Les 13 documents du recueil v2 (`docs/legal/RECUEIL-v2.md`, vérifié contre le
code) sont en production sous le numéro **« Version 1.0 »** : c'est la première
version que verront de vrais utilisateurs. Source : la migration
`20261009010000_legal_documents_v1.sql`. Deux nouveaux documents :
`content-moderation` et `account-deletion`.

Ce qui a été retiré du recueil pour publier : les notes de travail, et les
promesses que l'app ne tient pas encore (connexion Apple, purges automatiques
à durée fixe, préservation des contenus illégaux, date de versement précise).
Les durées non automatisées sont écrites « aussi longtemps que nécessaire ».

**Une seule source, deux copies générées.** La base fait foi ; la copie de
secours du site ET celle de l'app (`assets/legal/legal-fallback.json`) sortent
toutes deux de `node web/tools/sync-legal-fallback.mjs`. Les 254 lignes écrites
à la main dans `legal_content.dart`, qui avaient divergé, sont supprimées.

**Publier une nouvelle version** : modifier le texte et `version` en base,
relancer le script, committer les deux JSON. Chaque compte ré-accepte au
lancement suivant les documents marqués `requires_acceptance`.

**En français depuis le 2026-10-09** (`20261009040000_legal_translations`,
`20261009050000_legal_documents_fr`). Les traductions vivent dans
`legal_document_translations`, pas dans `legal_documents` : le site en ligne
lit toutes les lignes de cette table sans regarder la langue et ne peut pas
être redéployé avant le 20 octobre — deux lignes par document l'auraient fait
tout afficher en double. **Règle : une traduction ne s'affiche que si elle
porte la version de l'original** ; sinon l'anglais. Publier une nouvelle
version anglaise sans sa traduction ne montre donc jamais un français
périmé. L'acceptation note la langue lue. Le site affiche le français dès son
redéploiement (code prêt, testé en local).

Le script de synchronisation écrit désormais aussi `legal-translations.json`
(site et app).

**Toujours pas relus par un avocat, ni en anglais ni en français** — voir 3.4.

### 3.4 La relecture légale et la version française

Les textes en ligne (§ 3.3), en anglais et en français, n'ont pas été relus
par un avocat. Il reste à les **faire relire** — les deux langues — par un
avocat admis en Ontario et à l'aise avec le droit québécois ; les `[AVOCAT]`
du recueil v2 disent par où commencer.

Les magasins d'applications exigent une politique de confidentialité
accessible : c'est aussi un prérequis de publication, pas seulement une
précaution.

---

## 4. Stripe Connect — écrit, reste à activer

Le code est en place : `stripe_connect.sql`, les fonctions `connect-onboard`,
`connect-refresh`, `run-payouts`, et l'écran **Réglages → Outils organisateur →
Versements**.

### Le montage retenu, et ce qu'il implique

« **Separate charges and transfers** » : HAPPYN encaisse la totalité, puis vire à
l'organisateur 7 jours après l'événement (`payout_delay_days()`, porté de 3 à 7
le 2026-10-17). Les deux autres montages Stripe
envoient l'argent à l'achat, ce qui rendrait un remboursement dépendant du solde
d'un compte qu'on ne contrôle pas.

**La contrepartie est juridique, pas technique** : HAPPYN est le marchand
officiel. C'est HAPPYN qui apparaît sur le relevé bancaire de l'acheteur, qui
porte les contestations de carte, et qui est redevable des taxes de vente. À
rapprocher de la décision 2.4 sur l'entité juridique — tant que l'entité est une
personne physique, c'est une responsabilité personnelle.

### Ce qui reste à faire, dans l'ordre

1. **Activer Connect** dans le tableau de bord Stripe (profil de plateforme). En
   attendant l'incorporation, l'inscription se fait comme particulier /
   entreprise individuelle.
2. **Appliquer la migration** `20260927000000_stripe_connect.sql`.
3. **Poser les secrets** des fonctions Edge :
   - `PAYOUT_HOOK_SECRET` — à générer, long et aléatoire. C'est lui seul qui
     protège la fonction qui déplace l'argent.
   - `CONNECT_RETURN_URL` / `CONNECT_REFRESH_URL` — optionnels, deux pages web
     qui renvoient vers l'app. Par défaut `happynevents.com/connect-return.html`
     et `connect-refresh.html` : **ces pages doivent exister**, sinon
     l'organisateur tombe sur une 404 en sortant du formulaire.
4. **Déployer** `connect-onboard`, `connect-refresh` (avec JWT), `run-payouts`
   (`--no-verify-jwt`), et **redéployer** `create-payment-intent` et
   `stripe-webhook`.
5. **Ajouter les événements au webhook Stripe** : `charge.refunded`,
   `charge.dispute.created`, `charge.dispute.closed`, `charge.updated` en plus de
   `payment_intent.succeeded`. Sans les trois premiers, un remboursement ne serait
   pas déduit du versement — donc versé deux fois. Sans `charge.updated`, les
   frais Stripe réels (disponibles seulement quand la `balance_transaction` est
   prête, souvent après le premier webhook) ne sont jamais rattrapés : HAPPYN les
   absorbe sur chaque vente au lieu de les retenir. Le code les gère déjà
   (`stripe-webhook`, branche `charge.updated`), il ne manque QUE l'abonnement.
6. ~~**Planifier `run-payouts`**~~ — **fait le 2026-10-16.** `pg_cron` appelle
   la tâche `happyn-payouts` chaque jour à 9 h 17 UTC via
   `private.run_payouts_tick()`, qui lit l'URL et le secret dans
   `private.settings` au lieu de les porter en clair dans la définition du cron.
   Voir § 8 pour la commande de surveillance. La forme ci-dessous est conservée
   pour mémoire — **ne jamais committer une version contenant le vrai secret** :

   ```sql
   -- pg_cron + pg_net doivent etre actives (Database > Extensions).
   select cron.schedule(
     'happyn-payouts', '17 9 * * *',
     $$select net.http_post(
         url     := 'https://<projet>.supabase.co/functions/v1/run-payouts',
         headers := '{"x-happyn-secret":"<PAYOUT_HOOK_SECRET>"}'::jsonb
       )$$);
   ```

   En attendant, la fonction s'appelle à la main — elle est idempotente, un
   appel de plus ne verse rien deux fois.

   **L'organisateur est prévenu de ses versements** (migration
   `20261031000000`). La retenue : `alert_payout_holds()`, appelée au début de
   chaque tick, insère — en même temps que l'alerte admin et avec la même
   déduplication (une fois par événement) — une notification `payout_held` pour
   l'organisateur, dans sa langue, qui dit pourquoi (aucun scan / premier
   événement) sans le langage de modération. Le versé : un déclencheur sur
   `event_payouts` insère une `payout_paid` quand le statut passe à `paid`, avec
   le montant net. Les deux empruntent le webhook `notifications → send-push`
   déjà en place : poussées sur Android aujourd'hui, sur iOS une fois le § 3
   (APNs + `GoogleService-Info.plist`) fait. Dans l'app, les deux ouvrent
   « Mes revenus ».
7. **Passer Stripe en mode production** (toujours en mode test aujourd'hui).

### Effet immédiat sur les ventes

`create-payment-intent` **refuse désormais de vendre un billet payant** si
l'organisateur n'a pas de compte Connect actif (`organizer_not_payable`). C'est
délibéré : encaisser sans pouvoir reverser crée une dette. Conséquence pratique —
**il faut faire son propre parcours d'inscription avant de tester une vente
payante**, y compris sur ses propres événements de test.

### Ce qui reste hors périmètre

- **Reprise d'un virement échoué** : la ligne passe en `failed` avec son motif
  (`balance_insufficient` étant le cas courant) et se reprend à la main. Un
  réessai automatique sur un versement demande d'être certain de ne pas doubler.
- **Réponse aux contestations** : le paiement est neutralisé automatiquement et
  journalisé en erreur, mais répondre à la banque se fait dans le tableau de bord
  Stripe, dans le délai imparti.

---

## 5. Publier

| | Coût |
|---|---|
| Google Play Console | 25 $ US, une fois |
| Apple Developer Program | 99 $ US/an |

**iOS est doublement bloqué** : le compte Apple, et macOS pour compiler. Les
notifications poussées iOS en dépendent aussi (APNs).

**Ordre conseillé :** Google Play en **test interne** d'abord. Pas de Mac, 25 $,
et l'app arrive sur de vrais téléphones sans passer par la validation publique.

### Notes d'événement — prêtes, demande pas encore activée (2026-10-17)

Serveur, écran de notation, moyenne publique (dès 5 notes) et retours de
l'organisateur sont en place ; textes légaux publiés (confidentialité 1.3,
communauté 1.1). **Reste à activer la demande « Comment était… ? »**, une fois
la version de l'app qui contient l'écran de notation installée chez les
testeurs — sinon la notification mène à une page sans rien à noter :

```sql
select cron.schedule('happyn-rating-requests', '23 * * * *',
                     'select private.send_rating_requests()');
```

### Moments vidéo — en cours (plan arrêté le 2026-10-26)

Au départ, la demande était de **partager un moment en vidéo**, comme les
photos. Ce que Demba avait livré (`feature/video-posts`, fusionné) était autre
chose : l'**organisateur** joignait une vidéo à **son** événement, à la
création.

**Retiré de la création le 2026-11-13.** Un clip est un *moment*, pas un champ
du formulaire d'événement : il se rattache à un événement quand on veut, même
après coup, via « Partager un moment » — qui a déjà son sélecteur d'événement
(`attachableEventsProvider`) et écrit dans le même bucket `event-videos`.
L'imposer à la création alourdissait un écran déjà long pour un geste qui n'a
pas à être fait maintenant. Tout le chemin vidéo de `create_event_screen` est
parti (sélecteur, upload, création du post) sans rien perdre. Reste donc à
construire le **vrai moment vidéo** dans le composeur ci-dessous : c'est
désormais le seul chemin pour une vidéo.

**Refonte visuelle de « Créer un événement », le 2026-11-13** (vérifiée sur
simulateur). Chaque section (Détails, Billetterie, Médias, Réglages) reçoit un
titre gras + un filet ; les libellés de champ passent en petites majuscules,
mais *localement* (le widget partagé `AppLabel` garde la casse normale
ailleurs) ; toutes les pilules sélectionnées sont en violet plein — l'âge, le
délai d'annulation, les options de photos — fini le contour teinté ; la
visibilité devient deux pilules Public/Privé qui déplient les sous-réglages
privés dessous (aucune logique perdue) ; le récap de billetterie se teinte en
vert quand le net est viable. Trois coquilles corrigées au passage : la tuile
de fin disait « End » en dur, l'aide sous l'âge était restée en anglais, et
« 7 jours » s'affichait « 168 h avant ».

**Décisions prises (maquette validée) :**

- Un moment est une **photo OU une vidéo**, pas les deux.
- **Vidéo ≤ 60 s** (décidé le 2026-10-26, plan B retenu le même jour). Vidéo
  ≤ 60 s : compressée à 720p (avec le son) et postée. Vidéo plus longue :
  **refusée**, on demande de la raccourcir dans la galerie (60 s max) — c'est là
  que l'utilisateur choisit ses 60 s, avec l'éditeur qu'il connaît déjà.
  - *Pourquoi pas de découpage dans l'app :* la coupe de `video_compress` ne
    fonctionne qu'en **supprimant l'audio** (son `getComposition` renvoie la
    vidéo entière dès qu'on garde le son, et `exporter.timeRange` n'est posé que
    sans audio). Comme on veut le son, on ne peut pas s'y fier. Constaté et
    vérifié sur simulateur le 2026-10-26.
  - L'image de couverture est tirée par le même outil natif (`getFileThumbnail`),
    sans ffmpeg.
- **Qui peut poster une vidéo : au moins un billet valide** (ou l'organisateur).
  C'est déjà la règle des photos — acheter un billet crée une présence
  « going », et `can_attach_event` la lit sans exiger de scan. On élargit donc
  la policy d'upload du bucket `event-videos` de « organisateur seulement »
  (Demba) à `can_attach_event`, dossier au nom de l'uploadeur. **Nouveau test
  de sécurité à écrire** avant livraison.
- **Affichage dans le fil : vidéo bornée, muette, qui tourne** — une seule joue
  à la fois (celle qui est au centre de l'écran). Pas d'étiquette « en
  lecture » : inutile.
- **Bouton haut-parleur** sur la vidéo = son ici même ; **tap sur la vidéo** =
  plein écran avec le son. Une fois le son activé, **les vidéos suivantes se
  lancent aussi avec le son** (préférence gardée pour la session).
- **Garde-fous « taille raisonnable »** : plafond de résolution (720p) et de
  poids à l'upload ; image de couverture tirée de la vidéo pour la vignette.

**Ordre d'implémentation (un écran à la fois, testé au téléphone avant le
suivant) :**

1. Composeur de moments (`create_post_screen`) : choix photo/vidéo + rogneur.
2. Policy du bucket élargie à `can_attach_event` + test `tests/rls`.
3. Affichage dans le fil : vignette bornée, lecture muette de la carte visible,
   bouton haut-parleur.
4. Écran plein écran au tap, son activé.

### Maintenance et version minimale — en place le 2026-10-16

Réglages → Modération → **Maintenance et version** (administrateurs seulement).

- **Maintenance** : bloque l'app pour tout le monde sauf les admins, avec un
  message facultatif en français et en anglais. Les apps ouvertes basculent
  en direct (temps réel), pas besoin de les relancer.
- **Version minimale** : une app plus ancienne affiche « Mets à jour HAPPYN ».
  Le bouton vers le store n'apparaît qu'une fois `kAppStoreUrl` /
  `kPlayStoreUrl` remplis dans `lib/core/config/store_config.dart` — **à faire
  dès qu'App Store Connect donne l'identifiant de l'app.**
- En dépannage, sans l'app : `update public.app_status set maintenance = false;`
  dans l'éditeur SQL de Supabase.
- **Limite** : ça bloque l'app, pas l'API. Pour une vraie coupure, mettre le
  projet Supabase en pause.

---

## 6. Dette technique connue

### Stripe Accounts v1 — compatibilité activée, migration v2 à prévoir

Le 2026-09-29, la création de compte connecté a été refusée :

> Stripe no longer recommends Accounts v1 for new Connect integrations.
> Create connected accounts with POST /v2/core/accounts instead.

Stripe a changé de modèle de comptes entre l'écriture de `connect-onboard` et
sa première exécution réelle. Débloqué en activant **Accounts v1 support** dans
le tableau de bord (un scénario de compatibilité que Stripe supporte
explicitement) :
`dashboard.stripe.com/settings/developers/api-policies/feat_accounts_v1_support`

**À faire un jour** : porter `connect-onboard` sur `POST /v2/core/accounts` et
le parcours d'inscription associé. Ce n'est pas urgent — l'interrupteur tient —
mais une compatibilité finit toujours par être retirée.

Au passage, la clé d'idempotence était purement dérivée de l'utilisateur. Stripe
mémorise la réponse d'une clé pendant 24 h, **échecs compris** : le premier refus
était donc rejoué à chaque nouvelle tentative, même après correction de la cause.
La date fait maintenant partie de la clé.



- **Buckets de stockage publics** → URLs signées
- **Limitation de débit** sur `unlock_private_event`
- **`path_provider_foundation` figé en 2.4.1** (surcharge dans `pubspec.yaml`) —
  à retirer quand la chaîne amont sera réparée, un paquet figé ne reçoit plus
  les correctifs de sécurité
- **Aucun test sur les policies** — les trois failles de ce projet étaient
  toutes dans des policies, et les 17 tests ne couvrent que de la logique pure
- ~~**Test avec grande police système** jamais fait~~ — fait sur iPhone, et il
  révélait cinq casses : barre d'onglets aux libellés collés (« TicketsProfile »),
  catégories tronquées à deux lettres sur l'accueil, statistiques du profil
  soudées (« FollowersFollowing »), et les titres de Découvrir et Créer un
  événement débordant hors de l'écran. Corrigé. Reste à reprendre le même
  passage sur les écrans non couverts par ces captures : détail d'événement,
  billets, achat
- **Trois clés de traduction orphelines** (`venueHint`, `cityHint`,
  `errEnterLocation`) — plus `analytics` et `attendeeManagement`, restes des
  entrées « bientôt » retirées des Réglages
- **Frais Stripe indisponibles au moment du webhook** : si la
  `balance_transaction` n'est pas encore lisible, le registre garde `null` et le
  calcul compte 0 — HAPPYN absorbe alors ces frais. Rare, mais l'écart est
  silencieux : à surveiller dans les journaux (`frais indisponibles`)
- **`accountState` est dupliqué** dans `connect-onboard` et `connect-refresh`,
  faute de CLI Supabase sur le poste (un import `_shared/` casserait le
  déploiement depuis le tableau de bord). Si l'une change, changer l'autre
- **Aperçu sur carte** à la création d'événement — demande un fournisseur de
  tuiles, donc un coût récurrent

---

## 7. Reporté volontairement

- **Recommandation** — `docs/RECOMMANDATION.md`. Signal pour y revenir : quand
  un utilisateur ne peut plus voir tout ce qui l'intéresse en une page.
- **Admin web** — `docs/LOCALISATION.md` § 8. Signal : ~100 signalements.
- **Modération à l'échelle** — regroupement par cible, seuil de retrait
  automatique, attribution entre modérateurs.
- **Journalisation comportementale** — après le texte légal, jamais avant.
- **Demandes de message** — aujourd'hui, quiconque te suit peut t'écrire,
  ce qui garde l'organisateur joignable par son public. Au-delà de quelques
  centaines d'abonnés, sa messagerie devient ingérable et ouverte au
  harcèlement : les messages de gens qu'il ne suit pas devront arriver dans un
  dossier à part, sans notification. HAPPYN n'est pas une app de chat — ne pas
  aller plus loin que ça. Signal : un organisateur qui s'en plaint.
- **Notifications qui suivent la langue après coup** — aujourd'hui une
  notification est écrite une fois, dans la langue du profil à l'envoi
  (`translate_notification`, migration 20261006010000). Changer de langue ne
  traduit pas les anciennes. Version complète : stocker le type et ses valeurs,
  reconstruire la phrase dans l'app. La bulle push, elle, ne changera jamais.
  Signal : une personne qui demande à relire une ancienne notification dans sa
  langue.

---

## 8. Décisions en attente de ta réponse

Regroupées ici parce qu'elles traversent les sessions : ce sont les seules
choses qu'un nouveau contexte ne peut pas deviner.

- **Le taux de commission** — `platform_fee_bps()` est à 500 (5 %), un
  placeholder. Figé par événement à sa création, donc le changer ne corrige pas
  les événements déjà publiés. Voir § 2.1.
- **Les versements sont planifiés depuis le 2026-10-16.** `pg_cron` est
  installé ; la tâche `happyn-payouts` appelle `run-payouts` chaque jour à
  9 h 17 UTC via `private.run_payouts_tick()`. Elle ne fait **rien** tant que
  `private.settings` n'a pas `payout_hook_url` et `payout_hook_secret` — à
  poser une fois, sans jamais afficher le secret (commande dans l'historique
  de la session du 2026-10-16). Versement surveillé à la main, dans l'éditeur
  SQL : `select private.run_payouts_tick();` puis
  `select status_code, content from net._http_response order by id desc limit 1;`
- **L'historique des migrations côté Supabase est vide.** Les migrations ont
  toujours été appliquées à la main (éditeur SQL, `db query`), jamais par
  `db push` : la CLI croit donc qu'aucune n'est passée. **Ne jamais lancer
  `supabase db push`** — il rejouerait les 57. Proposé, pas fait :
  `supabase migration repair --status applied` sur chacune, qui ne touche que
  la table de suivi. Vérifié le 2026-10-06 : la base de production contient
  bien tout, jusqu'à `20261006000000` incluse, et les 12 fonctions Edge
  déployées sont identiques au dépôt.
- **Les fichiers l10n générés** — ils sont versionnés et Flutter les réécrit à
  chaque `flutter pub get`, ce qui bloque un `git pull` sur deux. Soit on cesse
  de les versionner (recommandé), soit on garde l'habitude du
  `git checkout --`. Décision d'équipe, Soumare est concerné.
- **Le passage de l'écran de consentement Google en production** — § 3.1 bis.
  Tant qu'il est en « Test », personne d'autre que les comptes listés ne peut se
  connecter.

### L'état du poste de développement

Un Mac dédié au projet depuis le 2026-10-06, donc plus de fenêtre iOS qui se
referme. Depuis : Flutter 3.47.6 et CocoaPods 1.17.0, `flutter build ios
--release --no-codesign` vert.

**Swift Package Manager est interdit dans `pubspec.yaml`**, pas dans la config
d'une machine : le premier build sur ce Mac l'avait réactivé, avec le retour
assuré de `GoogleUtilities` en double (voir le commit `8b126f1`). CocoaPods
1.17 plante sans `LANG=en_US.UTF-8` dans le terminal. Postgres 17 est installé
(`brew install postgresql@17`) pour exécuter une migration sur une base
jetable avant de l'appliquer ; Docker, lui, n'y est pas. Et Firebase cesse de
publier sur CocoaPods après octobre 2026 : passer en SPM complet le jour où
`flutter_secure_storage` le supportera. Les versions connues pour donner un build vert : macOS 26, Xcode 27,
Flutter 3.44.1, Dart 3.12.1, CocoaPods 1.16.2, Firebase iOS 12.18.0, 41 pods.

Deux contournements à ne pas redécouvrir : `IPHONEOS_DEPLOYMENT_TARGET` doit
valoir **15.0** partout (Xcode 27 refuse 13.0, Firebase 12 exige 15), et
`flutter run` échoue sur `Failed to codesign Flutter.framework` à cause de
l'attribut étendu `com.apple.provenance` de macOS 26 — bogue Flutter ouvert.
Lancer depuis **Xcode** puis `flutter attach` ; Xcode tolère l'échec,
`flutter run` le traite comme fatal.

Ce qui n'est PAS dans le dépôt et ne descend pas avec un clone :
`android/app/google-services.json` (console Firebase),
`ios/GoogleService-Info.plist` (créé le 2026-10-30, mais ignoré par git comme
son équivalent Android : sur une machine neuve, le redéposer dans `ios/` et
vérifier qu'il est coché pour la cible Runner — *Target Membership* —, sinon
il n'est pas embarqué et `Firebase.initializeApp()` se bloque sans notif), le
DSN Sentry passé en `--dart-define`, et l'empreinte SHA-1 du `debug.keystore`,
propre à chaque machine : une machine neuve casse la connexion Google sur
Android tant que sa nouvelle empreinte n'est pas déclarée dans Google Cloud.

Deux pièges rencontrés le 2026-10-30, sur cette machine :
- **`pod install` plante** avec `Unicode Normalization not appropriate for
  ASCII-8BIT` (Ruby 4.x) — forcer la locale : `LANG=en_US.UTF-8
  LC_ALL=en_US.UTF-8 pod install`.
- **Changer d'équipe de signature** (passage à `LJG44FBA8C`, le compte payant
  d'Emmanuel) fait rejeter l'install par iOS si une ancienne app signée d'une
  autre équipe est présente : la supprimer du téléphone d'abord. Le push et
  *Sign in with Apple* n'existent que sur ce compte payant, pas sur un compte
  Apple gratuit.

Et ne jamais mettre le dépôt dans un dossier synchronisé (Bureau, iCloud, Google
Drive) : c'est ce qui avait corrompu `.git` avec 332 doublons « 2 ».

---

## Le chemin le plus court vers de vrais utilisateurs

Mis à jour le 2026-10-09. **Changement d'ordre : iOS d'abord** — le compte
Apple Developer est pris le 2026-10-10, Google Play passe après.

### 1. TestFlight (iOS)

Le compte (99 $ US/an) :

- **Particulier** : ouvert en un ou deux jours, l'app est publiée sous TON
  nom. **Organisation** : sous le nom de l'entreprise, mais exige une
  entreprise enregistrée et un numéro D-U-N-S (gratuit, une à deux semaines).
  Lié à la question de l'entité juridique (§ 2.4) : on peut commencer en
  particulier et transférer l'app plus tard, mais le transfert a ses
  contraintes — à trancher avant de payer.

Une fois le compte actif, dans cet ordre :

1. **Xcode → Signing** : choisir l'équipe payante (aujourd'hui
   `X74NY7UZ5P`, signature automatique, `com.happyn.happyn`).
2. **Capacités** dans Xcode : *Push Notifications* et *Sign in with Apple*.
   Elles créent le fichier `Runner.entitlements`, qui n'existe pas encore.
3. **Notifications iOS** : créer une clé APNs (.p8) dans le portail Apple,
   l'ajouter au projet Firebase ; télécharger `GoogleService-Info.plist`
   dans `ios/Runner/` (jamais créé — d'où l'absence de notifications sur
   iPhone).
4. **App Store Connect** : créer l'app (nom, `com.happyn.happyn`, langue
   principale), remplir la fiche de confidentialité (« étiquettes
   nutritionnelles ») d'après la politique de confidentialité publiée.
5. **Archive** : `flutter build ipa --dart-define-from-file=dart_defines.json`,
   puis envoi par Xcode ou Transporter. Symboles Sentry à téléverser.
6. **TestFlight interne** (jusqu'à 100 membres de l'équipe) : pas de revue
   Apple, disponible dès le traitement du build.

**Avant TestFlight externe et l'App Store** (ceux-là passent la revue) :

- ~~**Connexion Apple** fonctionnelle~~ — **fait le 2026-10-30** (natif iOS,
  testé sur iPhone). Pour le flux **web** (Android/navigateur) il faudra en
  plus un *Services ID* + un secret OAuth Apple, renouvelé tous les 6 mois ;
  inutile tant qu'on reste natif iOS.
- **Écran de consentement Google en « Production »** (§ 3.1 bis), sinon
  personne d'autre que les testeurs listés ne se connecte avec Google.
- Phrases de permission (`Info.plist`) en anglais seulement : ajouter un
  `fr.lproj/InfoPlist.strings`. Celle de la localisation a été corrigée le
  2026-10-09 : elle disait la position jamais envoyée, alors qu'elle l'est à
  chaque recherche « Autour de moi » (sans être enregistrée).

### 2. Google Play, test interne

Clé de signature et empreinte SHA-1 de publication, `google-services.json`,
Play Console (25 $), bundle avec `--dart-define-from-file`, symboles Sentry.

### 3. Les versements

`pg_cron` est en place depuis le 2026-10-16 et la retenue est à **7 jours**
(`payout_delay_days()`). Reste : **un premier versement réel surveillé à la
main**, les vérifications du § 2.2, et la décision du § 2.2 ter. Avant le
premier événement payant d'un tiers.

### 4. Relecture légale des deux langues — § 3.4.

Ensuite : **activer** le cron des rappels avant événement (la fonction
`send_event_reminders()` existe, le `cron.schedule` reste à poser), et le suivi
de lecture des messages. Les statistiques de l'organisateur, elles, sont
**faites** (tableau de bord, § 1) — ce qui manque n'est plus que les
vues/impressions, qui demandent une collecte qu'on n'a pas.
