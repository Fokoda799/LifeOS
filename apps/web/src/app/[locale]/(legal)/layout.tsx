import { useTranslations } from "next-intl";
import { LanguageSwitcher } from "@/components/language-switcher";
import { ThemeToggle } from "@/components/theme-toggle";
import { Link } from "@/i18n/navigation";

export default function LegalLayout({ children }: { children: React.ReactNode }) {
  const t = useTranslations("Legal");

  return (
    <div className="mx-auto grid min-h-dvh max-w-3xl content-start gap-10 p-4 sm:p-6">
      <header className="flex flex-wrap items-center justify-between gap-4">
        <Link href="/" className="text-2xl font-extrabold text-primary">
          LifeOS
        </Link>
        <div className="flex flex-wrap items-center gap-3">
          <LanguageSwitcher />
          <ThemeToggle />
        </div>
      </header>
      <main>{children}</main>
      <footer className="flex flex-wrap gap-x-6 gap-y-2 border-t-2 border-border pt-6 text-sm">
        <Link href="/privacy" className="font-bold text-primary hover:underline">
          {t("privacyLink")}
        </Link>
        <Link href="/terms" className="font-bold text-primary hover:underline">
          {t("termsLink")}
        </Link>
        <Link href="/" className="text-muted-foreground hover:underline">
          {t("home")}
        </Link>
      </footer>
    </div>
  );
}
