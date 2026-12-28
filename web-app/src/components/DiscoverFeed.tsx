"use client";

import { useMemo, useState } from "react";
import { Search } from "lucide-react";
import EventCard from "./EventCard";
import { categoryColor, categoryIcon } from "@/lib/categories";
import { cityLine, type HappynEvent } from "@/lib/events";

export default function DiscoverFeed({ events }: { events: HappynEvent[] }) {
  const [query, setQuery] = useState("");
  const [cat, setCat] = useState<string | null>(null);

  // Catégories réellement présentes, dans l'ordre d'apparition — comme la
  // rangée de cercles de l'app.
  const categories = useMemo(() => {
    const seen: string[] = [];
    for (const e of events) {
      if (e.category && !seen.includes(e.category)) seen.push(e.category);
    }
    return seen;
  }, [events]);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    return events.filter((e) => {
      if (cat && e.category !== cat) return false;
      if (!q) return true;
      return [e.title, e.category, e.city, e.location, cityLine(e)]
        .filter(Boolean)
        .some((v) => (v as string).toLowerCase().includes(q));
    });
  }, [events, query, cat]);

  return (
    <div>
      {/* Barre de recherche en pilule, façon app. */}
      <div className="flex items-center gap-2.5 rounded-2xl bg-white/[0.06] border border-white/10 px-4 py-3">
        <Search size={18} className="text-white/45 shrink-0" />
        <input
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="Rechercher un événement, un lieu…"
          className="bg-transparent outline-none w-full text-[15px] placeholder:text-white/40"
        />
      </div>

      {/* Catégories en cercles colorés. */}
      {categories.length > 0 && (
        <div className="mt-6 flex gap-4 overflow-x-auto pb-2 -mx-5 px-5 [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
          <CategoryCircle
            label="Tout"
            color="#7C3AED"
            active={cat === null}
            onClick={() => setCat(null)}
          />
          {categories.map((c) => (
            <CategoryCircle
              key={c}
              label={c}
              color={categoryColor(c)}
              iconName={c}
              active={cat === c}
              onClick={() => setCat(cat === c ? null : c)}
            />
          ))}
        </div>
      )}

      <h2 className="mt-8 mb-4 font-[family-name:var(--font-display)] text-xl font-bold">
        {cat ?? "À l'affiche"}
      </h2>

      {filtered.length === 0 ? (
        <p className="text-white/55 py-8">Aucun événement ne correspond.</p>
      ) : (
        <div className="grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
          {filtered.map((e) => (
            <EventCard key={e.id} e={e} />
          ))}
        </div>
      )}
    </div>
  );
}

function CategoryCircle({
  label,
  color,
  iconName,
  active,
  onClick,
}: {
  label: string;
  color: string;
  iconName?: string;
  active: boolean;
  onClick: () => void;
}) {
  const Icon = categoryIcon(iconName ?? label);
  return (
    <button
      onClick={onClick}
      className="flex flex-col items-center gap-2 shrink-0 w-16"
    >
      <span
        className="grid place-items-center w-14 h-14 rounded-full transition-transform active:scale-95"
        style={{
          backgroundColor: active ? color : `${color}26`,
          boxShadow: active ? `0 0 0 2px ${color}` : "none",
        }}
      >
        <Icon size={22} strokeWidth={2.2} style={{ color: active ? "#fff" : color }} />
      </span>
      <span
        className={`text-[11px] text-center leading-tight line-clamp-1 w-full ${
          active ? "text-white" : "text-white/55"
        }`}
      >
        {label}
      </span>
    </button>
  );
}
