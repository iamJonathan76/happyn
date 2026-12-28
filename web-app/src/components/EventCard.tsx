import Link from "next/link";
import { MapPin } from "lucide-react";
import { categoryColor, categoryIcon } from "@/lib/categories";
import {
  cityLine,
  dateBadge,
  formatPrice,
  type HappynEvent,
} from "@/lib/events";

// Carte d'événement reprise de l'app : image + pastille de date, titre, ligne
// de catégorie (icône teintée), lieu, et prix à droite.
export default function EventCard({ e }: { e: HappynEvent }) {
  const Icon = categoryIcon(e.category);
  const color = categoryColor(e.category);
  const badge = dateBadge(e.start_date);
  const where = cityLine(e) || e.location || "";

  return (
    <Link
      href={`/e/${e.id}`}
      className="group block rounded-2xl overflow-hidden bg-[var(--color-surface)] border border-white/10 hover:border-white/25 transition-colors"
    >
      <div className="aspect-[16/10] bg-white/5 relative">
        {e.image_url ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img
            src={e.image_url}
            alt={e.title ?? ""}
            className="w-full h-full object-cover group-hover:scale-[1.02] transition-transform duration-300"
          />
        ) : (
          <div className="w-full h-full brand-gradient opacity-30" />
        )}
        {badge && (
          <div className="absolute top-3 left-3 bg-white text-black rounded-xl px-2.5 py-1.5 text-center leading-none shadow-lg">
            <div className="text-[10px] font-bold tracking-wide text-black/60">
              {badge.month}
            </div>
            <div className="text-lg font-extrabold">{badge.day}</div>
          </div>
        )}
      </div>

      <div className="p-4">
        <h3 className="font-[family-name:var(--font-display)] font-bold text-lg leading-snug line-clamp-1">
          {e.title ?? "Sans titre"}
        </h3>

        <div
          className="mt-1.5 flex items-center gap-1.5 text-sm font-medium"
          style={{ color }}
        >
          <Icon size={15} strokeWidth={2.5} />
          <span>{e.category ?? "Événement"}</span>
        </div>

        <div className="mt-2 flex items-center justify-between gap-3">
          <span className="flex items-center gap-1.5 text-sm text-white/55 line-clamp-1">
            {where && <MapPin size={14} className="shrink-0" />}
            {where}
          </span>
          <span className="shrink-0 font-bold text-sm">
            {formatPrice(e.price)}
          </span>
        </div>
      </div>
    </Link>
  );
}
