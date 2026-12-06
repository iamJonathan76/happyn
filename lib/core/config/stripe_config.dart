/// Configuration Stripe côté client.
///
/// ⚠️ Seule la clé PUBLIABLE va ici (`pk_test_...` puis `pk_live_...`).
/// La clé SECRÈTE (`sk_...`) ne doit JAMAIS être dans l'app — elle vit
/// uniquement dans les secrets Supabase (Edge Functions).
class StripeConfig {
  // Clé publishable de PRODUCTION (publique), compte acct_1Tl0WeE9ENAVJxPM.
  // La `sk` (Supabase) et le `whsec` (webhook) DOIVENT venir du MÊME compte,
  // sinon le PaymentIntent créé côté serveur est introuvable côté app.
  static const String publishableKey =
      'pk_live_51Tl0WeE9ENAVJxPMXHSNLrE3bzwwkgTeothFpVlC2RheN8hiuVH2da5A9S4oDjnoQLxNWIGCG46H0GYqXjZTQ607002HW3JHF1';

  static bool get isConfigured =>
      publishableKey.startsWith('pk_') && !publishableKey.contains('REMPLACE');
}
