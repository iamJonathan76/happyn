// =============================================================================
// Configuration publique du web-app HAPPYN.
// =============================================================================
// Mêmes valeurs PUBLIQUES que web/assets/js/config.js : l'URL du projet et la
// clé « publishable » (anon), conçue pour être exposée au client. Tout le reste
// (service role, secrets Stripe, HMAC) reste dans les secrets Supabase et ne
// doit JAMAIS apparaître ici.
//
// On lit d'abord les variables d'environnement (pour qu'un déploiement puisse
// les surcharger sans toucher au code), avec repli sur les valeurs publiques
// déjà présentes dans le dépôt côté vitrine.

export const SUPABASE_URL =
  process.env.NEXT_PUBLIC_SUPABASE_URL ??
  "https://jvjvuozvlzqqmcjanvnh.supabase.co";

export const SUPABASE_ANON_KEY =
  process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY ??
  "sb_publishable_wkRU0rXDmrPaDyhP2b5Mdw_rkbXBrmO";

export const SITE_NAME = "HAPPYN";
