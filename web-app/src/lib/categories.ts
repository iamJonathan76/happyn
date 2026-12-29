import {
  Briefcase,
  Cake,
  Church,
  Cpu,
  Drama,
  Gamepad2,
  GraduationCap,
  Martini,
  MoreHorizontal,
  Music,
  Palette,
  PartyPopper,
  Tent,
  Trophy,
  UtensilsCrossed,
  Users,
  type LucideIcon,
} from "lucide-react";

// Reprend exactement le mapping de l'app (lib/core/categories/category_visuals.dart
// et lib/core/theme/app_colors.dart) pour que le web parle le même langage visuel.
const ICONS: Record<string, LucideIcon> = {
  Music,
  Concerts: Music,
  Concert: Music,
  Party: Martini,
  Parties: Martini,
  Festival: Tent,
  Festivals: Tent,
  Networking: Users,
  Art: Palette,
  Arts: Palette,
  Sports: Trophy,
  "Food & Drink": UtensilsCrossed,
  Food: UtensilsCrossed,
  Faith: Church,
  Church: Church,
  Birthdays: Cake,
  Birthday: Cake,
  "Student Life": GraduationCap,
  Tech: Cpu,
  Technology: Cpu,
  Gaming: Gamepad2,
  Comedy: Drama,
  Business: Briefcase,
  Community: Users,
  Other: MoreHorizontal,
};

const COLORS: Record<string, string> = {
  Music: "#EC4899",
  Concerts: "#EC4899",
  Concert: "#EC4899",
  Party: "#F472B6",
  Parties: "#F472B6",
  Festival: "#F97316",
  Festivals: "#F97316",
  Networking: "#10B981",
  Art: "#A78BFA",
  Arts: "#A78BFA",
  Sports: "#F97316",
  "Food & Drink": "#FBBF24",
  Food: "#FBBF24",
  Faith: "#34D399",
  Church: "#34D399",
  Birthdays: "#F472B6",
  Birthday: "#F472B6",
  "Student Life": "#60A5FA",
  Tech: "#60A5FA",
  Technology: "#60A5FA",
  Gaming: "#818CF8",
  Comedy: "#FB923C",
  Business: "#818CF8",
  Community: "#34D399",
  Other: "#9CA3AF",
};

export function categoryIcon(name: string | null | undefined): LucideIcon {
  return (name && ICONS[name]) || PartyPopper;
}

export function categoryColor(name: string | null | undefined): string {
  return (name && COLORS[name]) || "#A78BFA";
}
