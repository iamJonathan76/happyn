import type { Metadata } from "next";
import { notFound } from "next/navigation";
import {
  cityLine,
  fetchEvent,
  fetchTicketTypes,
  formatDate,
  formatPrice,
} from "@/lib/events";

// Rendu à la requête (événement toujours à jour). Les balises Open Graph de
// generateMetadata sont produites côté serveur dans tous les cas.
export const instant = false;

// Métadonnées par événement : c'est ce qui donne un bel aperçu quand on partage
// le lien (Open Graph) et ce que les moteurs indexent. C'est tout l'intérêt du
// rendu serveur — le moteur de croissance du web.
export async function generateMetadata({
  params,
}: PageProps<"/e/[id]">): Promise<Metadata> {
  const { id } = await params;
  const e = await fetchEvent(id).catch(() => null);
  if (!e) return { title: "Événement introuvable — HAPPYN" };

  const title = `${e.title ?? "Événement"} — HAPPYN`;
  const description =
    e.description?.slice(0, 160) ??
    [cityLine(e), formatDate(e.start_date)].filter(Boolean).join(" · ");

  return {
    title,
    description,
    openGraph: {
      title: e.title ?? "Événement HAPPYN",
      description,
      images: e.image_url ? [{ url: e.image_url }] : undefined,
      type: "website",
    },
    twitter: {
      card: e.image_url ? "summary_large_image" : "summary",
      title: e.title ?? "Événement HAPPYN",
      description,
    },
  };
}

export default async function EventPage({ params }: PageProps<"/e/[id]">) {
  const { id } = await params;

  const e = await fetchEvent(id).catch(() => null);
  if (!e) notFound();

  const tickets = await fetchTicketTypes(id).catch(() => []);

  return (
    <article className="mx-auto max-w-3xl px-5 py-8">
      <div className="rounded-3xl overflow-hidden border border-white/10 bg-[var(--color-surface)]">
        <div className="aspect-[16/9] bg-white/5">
          {e.image_url ? (
            // eslint-disable-next-line @next/next/no-img-element
            <img
              src={e.image_url}
              alt={e.title ?? ""}
              className="w-full h-full object-cover"
            />
          ) : (
            <div className="w-full h-full brand-gradient opacity-30" />
          )}
        </div>
      </div>

      <p className="mt-6 text-sm uppercase tracking-wide text-[var(--color-lavender)]">
        {e.category ?? "Événement"}
      </p>
      <h1 className="mt-1 font-[family-name:var(--font-display)] text-3xl sm:text-4xl font-extrabold leading-tight">
        {e.title ?? "Sans titre"}
      </h1>

      <div className="mt-4 space-y-1 text-white/70">
        {formatDate(e.start_date) && <p>📅 {formatDate(e.start_date)}</p>}
        {(e.location || cityLine(e)) && (
          <p>📍 {[e.location, cityLine(e)].filter(Boolean).join(" — ")}</p>
        )}
        {e.min_age ? <p>🔞 {e.min_age} ans et plus</p> : null}
      </div>

      {e.description && (
        <p className="mt-6 whitespace-pre-wrap leading-relaxed text-white/80">
          {e.description}
        </p>
      )}

      <section className="mt-10">
        <h2 className="font-[family-name:var(--font-display)] text-xl font-bold mb-4">
          Billets
        </h2>

        {tickets.length === 0 ? (
          <p className="text-white/55">
            Aucun billet en vente pour cet événement.
          </p>
        ) : (
          <ul className="space-y-3">
            {tickets.map((t) => {
              const soldOut =
                t.quantity_total != null &&
                t.quantity_sold != null &&
                t.quantity_sold >= t.quantity_total;
              return (
                <li
                  key={t.id}
                  className="flex items-center justify-between gap-4 rounded-2xl border border-white/10 bg-[var(--color-surface)] px-5 py-4"
                >
                  <div>
                    <p className="font-semibold">{t.name ?? "Billet"}</p>
                    {t.perks && (
                      <p className="text-sm text-white/55">{t.perks}</p>
                    )}
                  </div>
                  <div className="text-right shrink-0">
                    <p className="font-bold">{formatPrice(t.price)}</p>
                    {soldOut && (
                      <p className="text-xs text-[var(--color-accent)]">Complet</p>
                    )}
                  </div>
                </li>
              );
            })}
          </ul>
        )}

        {/* Le checkout arrive à l'étape suivante (après le passage de Stripe en
            production) : choix du billet → create-payment-intent → Stripe
            Payment Element. Pour l'instant, la fiche est en lecture seule. */}
        <button
          disabled
          className="mt-6 w-full rounded-2xl brand-gradient py-4 font-semibold opacity-50 cursor-not-allowed"
        >
          Réservation bientôt disponible
        </button>
      </section>
    </article>
  );
}
