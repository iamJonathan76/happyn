import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, CalendarDays, MapPin } from "lucide-react";
import { categoryColor, categoryIcon } from "@/lib/categories";
import {
  cityLine,
  dateTimeLine,
  fetchEvent,
  fetchTicketTypes,
  formatPrice,
  timeOnly,
  type TicketType,
} from "@/lib/events";

// Rendu à la requête (événement toujours à jour). Les balises Open Graph de
// generateMetadata sont produites côté serveur dans tous les cas.
export const instant = false;

export async function generateMetadata({
  params,
}: PageProps<"/e/[id]">): Promise<Metadata> {
  const { id } = await params;
  const e = await fetchEvent(id).catch(() => null);
  if (!e) return { title: "Événement introuvable — HAPPYN" };

  const title = `${e.title ?? "Événement"} — HAPPYN`;
  const description =
    e.description?.slice(0, 160) ??
    [cityLine(e), dateTimeLine(e.start_date)].filter(Boolean).join(" · ");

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

function minPrice(tickets: TicketType[]): number | null {
  const prices = tickets
    .map((t) => t.price)
    .filter((p): p is number => p != null && p > 0);
  if (prices.length === 0) return 0; // gratuit
  return Math.min(...prices);
}

export default async function EventPage({ params }: PageProps<"/e/[id]">) {
  const { id } = await params;

  const e = await fetchEvent(id).catch(() => null);
  if (!e) notFound();

  const tickets = await fetchTicketTypes(id).catch(() => []);
  const Icon = categoryIcon(e.category);
  const color = categoryColor(e.category);
  const where = [e.location, cityLine(e)].filter(Boolean);
  const mapsQuery = encodeURIComponent(
    [e.location, e.city, e.province].filter(Boolean).join(", "),
  );
  const from = minPrice(tickets);

  return (
    <div className="pb-28">
      {/* Hero plein cadre + bouton retour. */}
      <div className="relative w-full aspect-[16/10] sm:aspect-[21/9] bg-white/5">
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
        <div className="absolute inset-0 bg-gradient-to-t from-[var(--color-bg)] via-transparent to-transparent" />
        <Link
          href="/"
          aria-label="Retour"
          className="absolute top-4 left-4 grid place-items-center w-10 h-10 rounded-full bg-black/45 backdrop-blur hover:bg-black/65 transition-colors"
        >
          <ArrowLeft size={20} />
        </Link>
      </div>

      <article className="mx-auto max-w-2xl px-5 -mt-6 relative">
        <span
          className="inline-flex items-center gap-1.5 text-sm font-semibold px-3 py-1.5 rounded-full border"
          style={{ color, borderColor: `${color}66`, backgroundColor: `${color}1a` }}
        >
          <Icon size={15} strokeWidth={2.5} />
          {e.category ?? "Événement"}
        </span>

        <h1 className="mt-3 font-[family-name:var(--font-display)] text-3xl sm:text-4xl font-extrabold leading-tight">
          {e.title ?? "Sans titre"}
        </h1>

        {/* Carte d'infos : date + lieu, avec tuiles-icônes, façon app. */}
        <div className="mt-5 rounded-2xl border border-white/10 bg-[var(--color-surface)] divide-y divide-white/10">
          {dateTimeLine(e.start_date) && (
            <div className="flex items-center gap-3 p-4">
              <span className="grid place-items-center w-10 h-10 rounded-xl bg-[var(--color-primary)]/20 text-[var(--color-lavender)] shrink-0">
                <CalendarDays size={20} />
              </span>
              <div>
                <p className="font-semibold">{dateTimeLine(e.start_date)}</p>
                {timeOnly(e.end_date) && (
                  <p className="text-sm text-white/55">
                    jusqu&apos;à {timeOnly(e.end_date)}
                  </p>
                )}
              </div>
            </div>
          )}

          {where.length > 0 && (
            <div className="flex items-center gap-3 p-4">
              <span className="grid place-items-center w-10 h-10 rounded-xl bg-[var(--color-primary)]/20 text-[var(--color-lavender)] shrink-0">
                <MapPin size={20} />
              </span>
              <div className="min-w-0 flex-1">
                <p className="font-semibold truncate">{where[0]}</p>
                {where[1] && (
                  <p className="text-sm text-white/55 truncate">{where[1]}</p>
                )}
              </div>
              <a
                href={`https://www.google.com/maps/search/?api=1&query=${mapsQuery}`}
                target="_blank"
                rel="noopener noreferrer"
                className="shrink-0 text-sm font-semibold px-3.5 py-1.5 rounded-full border border-[var(--color-lavender)]/50 text-[var(--color-lavender)] hover:bg-white/5"
              >
                Itinéraire
              </a>
            </div>
          )}
        </div>

        {e.min_age ? (
          <p className="mt-4 text-sm text-white/55">🔞 {e.min_age} ans et plus</p>
        ) : null}

        {e.description && (
          <section className="mt-8">
            <h2 className="font-[family-name:var(--font-display)] text-xl font-bold mb-3">
              À propos de l&apos;événement
            </h2>
            <p className="whitespace-pre-wrap leading-relaxed text-white/80">
              {e.description}
            </p>
          </section>
        )}

        {tickets.length > 0 && (
          <section className="mt-8">
            <h2 className="font-[family-name:var(--font-display)] text-xl font-bold mb-4">
              Billets
            </h2>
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
                        <p className="text-xs text-[var(--color-accent)]">
                          Complet
                        </p>
                      )}
                    </div>
                  </li>
                );
              })}
            </ul>
          </section>
        )}
      </article>

      {/* Barre d'action collante, façon app. Le checkout arrive après le passage
          de Stripe en production. */}
      <div className="fixed bottom-0 inset-x-0 z-40 border-t border-white/10 bg-[rgba(8,8,15,0.92)] backdrop-blur">
        <div className="mx-auto max-w-2xl px-5 py-3 flex items-center gap-4">
          <div className="shrink-0">
            <p className="text-xs text-white/50">À partir de</p>
            <p className="font-[family-name:var(--font-display)] font-bold text-lg">
              {formatPrice(from)}
            </p>
          </div>
          <button
            disabled
            className="flex-1 rounded-2xl brand-gradient py-3.5 font-semibold opacity-55 cursor-not-allowed"
          >
            Réservation bientôt disponible
          </button>
        </div>
      </div>
    </div>
  );
}
