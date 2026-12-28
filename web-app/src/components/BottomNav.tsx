"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { Compass, Home, Plus, Ticket, User } from "lucide-react";

// Barre d'onglets de l'app, visible seulement sur navigateur de téléphone
// (md:hidden). Home et Discover fonctionnent ; le +, Tickets et Profile
// s'activeront avec l'auth et le checkout — pour l'instant ils sont présents
// mais en sourdine, pour le look sans promettre une action qui n'existe pas.
export default function BottomNav() {
  const path = usePathname();
  const onHome = path === "/";

  return (
    <nav className="md:hidden fixed bottom-0 inset-x-0 z-40 border-t border-white/10 bg-[rgba(8,8,15,0.92)] backdrop-blur">
      <div className="mx-auto max-w-md grid grid-cols-5 items-end px-2 py-2">
        <Tab href="/" icon={Home} label="Accueil" active={onHome} />
        <Tab href="/" icon={Compass} label="Découvrir" active={!onHome} />

        <div className="flex justify-center">
          <span
            aria-disabled
            className="-mt-6 grid place-items-center w-14 h-14 rounded-full brand-gradient shadow-lg shadow-fuchsia-900/40 opacity-90"
          >
            <Plus size={26} strokeWidth={2.5} />
          </span>
        </div>

        <Soon icon={Ticket} label="Billets" />
        <Soon icon={User} label="Profil" />
      </div>
    </nav>
  );
}

function Tab({
  href,
  icon: Icon,
  label,
  active,
}: {
  href: string;
  icon: typeof Home;
  label: string;
  active: boolean;
}) {
  return (
    <Link
      href={href}
      className={`flex flex-col items-center gap-1 py-1 text-[11px] ${
        active ? "text-white" : "text-white/45"
      }`}
    >
      <Icon size={22} strokeWidth={active ? 2.5 : 2} />
      {label}
    </Link>
  );
}

function Soon({ icon: Icon, label }: { icon: typeof Home; label: string }) {
  return (
    <span className="flex flex-col items-center gap-1 py-1 text-[11px] text-white/30">
      <Icon size={22} strokeWidth={2} />
      {label}
    </span>
  );
}
