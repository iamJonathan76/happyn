-- Retrait du garde-fou « événements payants ouverts » resté en PRODUCTION.
--
-- Contexte : le drapeau `paid_events_enabled` (phase « gratuit d'abord ») a bien
-- été appliqué à la production pendant cette phase. Le 2026-11-16, la stratégie
-- est passée au plein-payant (LANCEMENT § 0) et le commit de retrait a SUPPRIMÉ
-- le fichier de migration du dépôt « en supposant qu'il n'avait jamais touché la
-- production ». Cette supposition était fausse : le garde-fou vivait toujours en
-- base et refusait toute création de tarif payant
-- (`raise exception 'paid_events_disabled'`), alors que le code et la stratégie
-- veulent le payant ouvert. D'où cet écart base ↔ code, invisible au banc RLS
-- (le snapshot `schema.sql` ne contient pas ces objets).
--
-- Cette migration RÉCONCILIE la prod avec le dépôt : elle retire le trigger, les
-- trois fonctions et la colonne, dans l'ordre des dépendances. Tout est
-- `IF EXISTS` : rejouée sur une base déjà propre (ou neuve), elle ne fait rien.
--
-- Effet : les tarifs payants (price > 0) redeviennent créables. Les lignes
-- existantes ne sont pas touchées (le garde-fou ne visait que les écritures).

-- 1. Le trigger d'abord : il dépend de guard_paid_events().
drop trigger if exists ticket_types_guard_paid on public.ticket_types;

-- 2. La fonction de garde.
drop function if exists public.guard_paid_events();

-- 3. La porte d'écriture admin dédiée au drapeau.
drop function if exists public.admin_set_paid_events(boolean);

-- 4. La lecture du drapeau (plus personne ne l'appelle : provider Dart retiré).
drop function if exists public.paid_events_enabled();

-- 5. La colonne elle-même, pour que `app_status` corresponde au dépôt.
alter table public.app_status drop column if exists paid_events_enabled;
