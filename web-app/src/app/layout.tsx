import type { Metadata } from "next";
import { Inter, Poppins } from "next/font/google";
import Link from "next/link";
import "./globals.css";

// Évalué une fois au chargement du module (pas pendant le rendu) : Next 16 en
// mode cacheComponents refuse un `new Date()` lu pendant le prérendu.
const YEAR = new Date().getFullYear();

const inter = Inter({ variable: "--font-inter", subsets: ["latin"] });
const poppins = Poppins({
  variable: "--font-poppins",
  weight: ["600", "700", "800"],
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "HAPPYN — Trouve les tiens. Vis l'instant.",
  description:
    "Des événements publics, des organisateurs et des lieux à retrouver depuis n'importe quel appareil. Réserve ton billet et retrouve les tiens sur HAPPYN.",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="fr" className={`${inter.variable} ${poppins.variable} h-full`}>
      <body className="min-h-full flex flex-col antialiased">
        <header className="border-b border-white/10">
          <div className="mx-auto max-w-5xl px-5 py-4 flex items-center justify-between">
            <Link
              href="/"
              className="font-[family-name:var(--font-display)] text-xl font-extrabold tracking-tight"
            >
              HAPPY<span className="brand-accent">N</span>
            </Link>
            <span className="text-sm text-white/50">Bientôt sur iPhone et Android</span>
          </div>
        </header>
        <main className="flex-1">{children}</main>
        {/* Sur mobile, la barre d'onglets tient le bas : on cache le pied. */}
        <footer className="hidden md:block border-t border-white/10 mt-16">
          <div className="mx-auto max-w-5xl px-5 py-8 text-sm text-white/45">
            © {YEAR} HAPPYN
          </div>
        </footer>
      </body>
    </html>
  );
}
