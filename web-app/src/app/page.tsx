import Link from "next/link";
import {
  cityLine,
  fetchPublicEvents,
  formatDate,
  formatPrice,
  type HappynEvent,
} from "@/lib/events";

// Rendu à la requête : les événements publics doivent toujours être à jour.
// On pourra mettre en cache (`'use cache'` + cacheLife) quand le trafic le
// justifiera ; le HTML reste rendu côté serveur dans les deux cas.
export const instant = false;

function EventCard({ e }: { e: HappynEvent }) {
  return (
    <Link
      href={`/e/${e.id}`}
      className="group rounded-2xl overflow-hidden bg-[var(--color-surface)] border border-white/10 hover:border-white/25 transition-colors"
    >
      <div className="aspect-[3/2] bg-white/5 relative">
        {e.image_url ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img
            src={e.image_url}
            alt={e.title ?? ""}
            className="w-full h-full object-cover group-hover:scale-[1.02] transition-transform"
          />
        ) : (
          <div className="w-full h-full brand-gradient opacity-30" />
        )}
        <span className="absolute top-3 right-3 text-xs font-semibold px-2.5 py-1 rounded-full bg-black/55 backdrop-blur">
          {formatPrice(e.price)}
        </span>
      </div>
      <div className="p-4">
        <p className="text-xs uppercase tracking-wide text-[var(--color-lavender)]">
          {e.category ?? "Événement"}
        </p>
        <h3 className="mt-1 font-[family-name:var(--font-display)] font-bold text-lg leading-snug line-clamp-2">
          {e.title ?? "Sans titre"}
        </h3>
        <p className="mt-2 text-sm text-white/55 line-clamp-1">
          {formatDate(e.start_date)}
        </p>
        {cityLine(e) && (
          <p className="text-sm text-white/45 line-clamp-1">{cityLine(e)}</p>
        )}
      </div>
    </Link>
  );
}

export default async function HomePage() {
  let events: HappynEvent[] = [];
  let failed = false;
  try {
    events = await fetchPublicEvents();
  } catch {
    failed = true;
  }

  return (
    <div className="mx-auto max-w-5xl px-5">
      <section className="py-14 sm:py-20">
        <h1 className="font-[family-name:var(--font-display)] text-4xl sm:text-6xl font-extrabold leading-[1.05] max-w-3xl">
          Plus que des événements.{" "}
          <span className="brand-text">Une vraie communauté.</span>
        </h1>
        <p className="mt-5 text-lg text-white/60 max-w-xl">
          Découvre ce qui se passe près de toi, réserve ton billet en quelques
          secondes, et retrouve tes proches sur place.
        </p>
      </section>

      <section className="pb-10">
        <h2 className="font-[family-name:var(--font-display)] text-xl font-bold mb-5">
          À l&apos;affiche
        </h2>

        {failed ? (
          <p className="text-white/55">
            Impossible de charger les événements pour le moment.
          </p>
        ) : events.length === 0 ? (
          <p className="text-white/55">Aucun événement public pour l&apos;instant.</p>
        ) : (
          <div className="grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
            {events.map((e) => (
              <EventCard key={e.id} e={e} />
            ))}
          </div>
        )}
      </section>
    </div>
  );
}
