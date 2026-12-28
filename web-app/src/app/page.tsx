import DiscoverFeed from "@/components/DiscoverFeed";
import BottomNav from "@/components/BottomNav";
import { fetchPublicEvents, type HappynEvent } from "@/lib/events";

// Rendu à la requête : les événements publics doivent toujours être à jour.
export const instant = false;

export default async function HomePage() {
  let events: HappynEvent[] = [];
  let failed = false;
  try {
    events = await fetchPublicEvents();
  } catch {
    failed = true;
  }

  return (
    <>
      <div className="mx-auto max-w-5xl px-5 pb-28 md:pb-12">
        <section className="pt-8 pb-6">
          <h1 className="font-[family-name:var(--font-display)] text-4xl sm:text-6xl font-extrabold leading-[1.03] max-w-2xl">
            Trouve les tiens.
            <br />
            <span className="brand-accent">Vis l&apos;instant.</span>
          </h1>
          <p className="mt-4 text-white/60 max-w-lg text-lg">
            Des événements publics, des organisateurs et des lieux à retrouver
            depuis n&apos;importe quel appareil.
          </p>
        </section>

        {failed ? (
          <p className="text-white/55 py-8">
            Impossible de charger les événements pour le moment.
          </p>
        ) : (
          <DiscoverFeed events={events} />
        )}
      </div>
      <BottomNav />
    </>
  );
}
