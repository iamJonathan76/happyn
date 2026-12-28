import { anonClient } from "./supabase";

// Colonnes réelles de la table `events` (vérifiées contre le code Dart le
// 2026-12-28). `price` est en DOLLARS, pas en cents, à ce niveau — l'app fait
// `price * 100` pour les calculs en cents. On l'affiche donc tel quel.
export type HappynEvent = {
  id: string;
  title: string | null;
  description: string | null;
  category: string | null;
  city: string | null;
  province: string | null;
  location: string | null;
  start_date: string | null;
  end_date: string | null;
  min_age: number | null;
  price: number | null;
  image_url: string | null;
  status: string | null;
  visibility: string | null;
  created_by: string | null;
};

export type TicketType = {
  id: string;
  event_id: string;
  name: string | null;
  price: number | null; // dollars
  perks: string | null;
  quantity_total: number | null;
  quantity_sold: number | null;
  max_per_order: number | null;
};

// La RLS n'ouvre à `anon` que les événements publics ET publiés : inutile de
// filtrer ici, la base s'en charge. On trie du plus récemment créé au plus
// ancien, comme le fil de l'app.
export async function fetchPublicEvents(): Promise<HappynEvent[]> {
  const { data, error } = await anonClient()
    .from("events")
    .select("*")
    .order("created_at", { ascending: false });
  if (error) throw error;
  return (data ?? []) as HappynEvent[];
}

export async function fetchEvent(id: string): Promise<HappynEvent | null> {
  const { data, error } = await anonClient()
    .from("events")
    .select("*")
    .eq("id", id)
    .maybeSingle();
  if (error) throw error;
  return (data as HappynEvent) ?? null;
}

export async function fetchTicketTypes(eventId: string): Promise<TicketType[]> {
  const { data, error } = await anonClient()
    .from("ticket_types")
    .select("*")
    .eq("event_id", eventId)
    .order("price", { ascending: true });
  if (error) throw error;
  return (data ?? []) as TicketType[];
}

// ── Affichage ────────────────────────────────────────────────────────────────

export function formatPrice(price: number | null): string {
  if (price == null || price <= 0) return "Gratuit";
  return new Intl.NumberFormat("fr-CA", {
    style: "currency",
    currency: "CAD",
  }).format(price);
}

export function formatDate(iso: string | null): string {
  if (!iso) return "";
  const d = new Date(iso);
  if (Number.isNaN(d.getTime())) return "";
  return new Intl.DateTimeFormat("fr-CA", {
    weekday: "long",
    day: "numeric",
    month: "long",
    hour: "2-digit",
    minute: "2-digit",
  }).format(d);
}

export function cityLine(e: HappynEvent): string {
  return [e.city, e.province].filter(Boolean).join(", ");
}
