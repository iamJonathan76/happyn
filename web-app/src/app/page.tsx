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
          <h1 className="font-[family-name:var(--font-display)] text-3xl sm:text-5xl font-extrabold leading-[1.05] max-w-2xl">
            Découvre des événements{" "}
            <span className="brand-text">près de toi.</span>
          </h1>
          <p className="mt-3 text-white/60 max-w-lg">
            Réserve ton billet en quelques secondes et retrouve tes proches sur
            place.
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
