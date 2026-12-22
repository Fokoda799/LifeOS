export type LegalSection = {
  heading: string;
  /** Paragraphs. */
  body: string[];
  /** Optional bullet list shown after the paragraphs. */
  list?: string[];
};

export type LegalDoc = {
  title: string;
  intro: string;
  sections: LegalSection[];
};

export type LegalContent = { privacy: LegalDoc; terms: LegalDoc };

/** Bump when either document changes in a way users should notice. */
export const LEGAL_UPDATED = "2026-12-20";

/** Shown inside the texts; keep in step with the API (tool-data purge grace period, backup retention). */
export type LegalParams = { graceDays: number; backupDays: number };
