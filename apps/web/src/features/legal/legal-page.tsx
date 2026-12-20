import { useFormatter, useTranslations } from "next-intl";
import { env } from "@/env";
import type { LegalDoc } from "./types";
import { LEGAL_UPDATED } from "./types";

export function LegalPage({ doc }: { doc: LegalDoc }) {
  const t = useTranslations("Legal");
  const format = useFormatter();
  const email = env.NEXT_PUBLIC_CONTACT_EMAIL;

  return (
    <article className="grid gap-8">
      <header className="grid gap-3">
        <h1 className="text-4xl">{doc.title}</h1>
        <p className="text-sm text-muted-foreground">
          {t("updated", { date: format.dateTime(new Date(LEGAL_UPDATED), { dateStyle: "long" }) })}
        </p>
        <p className="text-lg text-muted-foreground">{doc.intro}</p>
      </header>
      {doc.sections.map((section, index) => (
        <section key={section.heading} className="grid gap-3">
          <h2 className="text-xl">
            {index + 1}. {section.heading}
          </h2>
          {section.body.map((paragraph) => (
            <p key={paragraph} className="leading-relaxed">
              {paragraph}
            </p>
          ))}
          {section.list && (
            <ul className="grid list-disc gap-2 ps-6 leading-relaxed marker:text-primary">
              {section.list.map((item) => (
                <li key={item}>{item}</li>
              ))}
            </ul>
          )}
        </section>
      ))}
      <section className="grid gap-2 rounded-3xl border-2 border-border bg-card p-6">
        <h2 className="text-xl">{t("contactTitle")}</h2>
        {email ? (
          <p>
            {t("contact")}{" "}
            <a className="font-bold text-primary hover:underline" href={`mailto:${email}`}>
              {email}
            </a>
          </p>
        ) : (
          <p>{t("contactMissing")}</p>
        )}
      </section>
    </article>
  );
}
