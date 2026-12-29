import { createClient } from "@supabase/supabase-js";
import { SUPABASE_ANON_KEY, SUPABASE_URL } from "./config";

// Client ANONYME, sans session. Il ne lit que ce que la RLS ouvre à `anon` :
// les événements publics et publiés, et leurs types de billets. C'est tout ce
// dont les pages publiques (découverte, fiche d'événement) ont besoin.
//
// L'auth utilisateur (session, cookies) viendra dans un module séparé le jour
// où on branchera la connexion ; les pages publiques n'en dépendent pas.
export function anonClient() {
  return createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
    auth: { persistSession: false },
  });
}
