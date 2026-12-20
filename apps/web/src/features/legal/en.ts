import type { LegalContent, LegalParams } from "./types";

export const en = ({ graceDays, backupDays }: LegalParams): LegalContent => ({
  privacy: {
    title: "Privacy Policy",
    intro:
      "LifeOS helps you manage your money and, soon, your tasks and training. This page explains what we store about you, why, who helps us run the service, and how you stay in control.",
    sections: [
      {
        heading: "Who runs LifeOS",
        body: [
          "LifeOS is an independent project run by an individual developer based in Morocco. You can reach the person responsible with the contact address at the bottom of this page.",
        ],
      },
      {
        heading: "What we store",
        body: ["We only store what the app needs to work:"],
        list: [
          "Your account: email address, optional name, language, default currency, and your password as a one-way hash (we can never read it).",
          "What you enter in the tools: for example accounts, categories, transactions, budgets, goals, recurring payments and exchange rates you set.",
          "Security records: the sign-in sessions of your devices, with the IP address and browser name of each, so we can protect your account and let you be signed out.",
          "Technical logs: request logs with a random request id, and error reports if error tracking is switched on. We remove personal details such as emails and passwords from error reports before they leave our servers.",
        ],
      },
      {
        heading: "Why we use it",
        body: [
          "To run the service you asked for, keep it secure, send you the verification codes you request, and find and fix bugs. We do not sell your data, we do not show ads, and we do not build profiles about you.",
        ],
      },
      {
        heading: "Cookies",
        body: [
          "We only use cookies that are needed for the app to work: the cookies that keep you signed in (they cannot be read by scripts on the page), and your language and theme choices. There are no advertising or tracking cookies.",
        ],
      },
      {
        heading: "Who else handles your data",
        body: ["Some companies process data for us, only to provide their part of the service:"],
        list: [
          "Vercel, which hosts the website and the API.",
          "Neon, which hosts the database.",
          "An email delivery provider, which sends you verification codes.",
          "Sentry, only if error tracking is enabled, which receives scrubbed error reports.",
        ],
      },
      {
        heading: "Where it is stored",
        body: [
          "These providers may run servers outside your country. We choose reputable providers and do not share your data with anyone else, unless the law requires it.",
        ],
      },
      {
        heading: "How long we keep it",
        body: [
          "We keep your data while your account exists. When you delete a tool's data, it is erased after a grace period of " +
            graceDays +
            " days, so you can change your mind. When you delete your account, your profile and everything in every tool are erased immediately.",
          "Our automatic database backups are encrypted and expire after " +
            backupDays +
            " days, so a deleted account can still exist inside an old backup for up to that long. Backups are only used to recover from a disaster.",
        ],
      },
      {
        heading: "Your rights",
        body: ["You can, at any time and for free:"],
        list: [
          "Download a copy of your data: Settings > Account > Download my data.",
          "Correct your details: Settings > Profile.",
          "Delete a tool's data or your whole account: Settings.",
          "Ask us a question, object to how we use your data, or complain: use the contact address below. If you are not satisfied, you may also contact your local data protection authority.",
        ],
      },
      {
        heading: "Security",
        body: [
          "Connections use HTTPS, passwords are hashed, sessions can be revoked, and backups are encrypted. No service is perfectly secure, so please use a strong, unique password.",
        ],
      },
      {
        heading: "Children",
        body: [
          "LifeOS is not meant for children under 16, and we do not knowingly collect their data.",
        ],
      },
      {
        heading: "Changes",
        body: [
          "If we change this policy in a way that matters, we will update the date on this page and, for big changes, tell you in the app.",
        ],
      },
    ],
  },
  terms: {
    title: "Terms of Use",
    intro:
      "By creating an account or using LifeOS you agree to these terms. If you do not agree, please do not use the service.",
    sections: [
      {
        heading: "Your account",
        body: [
          "Give a real email address you can access, and keep your password safe. You are responsible for what happens under your account. Tell us quickly if you think someone else has access to it.",
        ],
      },
      {
        heading: "Acceptable use",
        body: ["Please do not:"],
        list: [
          "break the law or use LifeOS to harm others;",
          "try to access other people's data, or probe, attack or overload the service;",
          "bypass limits such as rate limits, or automate sign-ups;",
          "upload malicious files.",
        ],
      },
      {
        heading: "Your data",
        body: [
          "Your data belongs to you. You give us permission to store and process it only to run LifeOS for you. You can download it or delete it at any time from Settings.",
        ],
      },
      {
        heading: "Not financial advice",
        body: [
          "LifeOS is a tracking tool. Totals, reports and exchange rates are for information, can contain mistakes, and are not financial, tax or legal advice. Check important figures yourself.",
        ],
      },
      {
        heading: "Availability and changes",
        body: [
          "LifeOS is under active development. We may change, add or remove features, and the service may be unavailable from time to time. We make backups, but we cannot promise that data is never lost, so download your data from time to time.",
        ],
      },
      {
        heading: "Ending your use",
        body: [
          "You can delete your account at any time. We may suspend or close accounts that break these terms or put the service or other users at risk.",
        ],
      },
      {
        heading: "Responsibility",
        body: [
          "LifeOS is provided as is, as far as the law allows. We are not responsible for losses that come from using it, such as decisions you take based on its figures. Nothing here limits rights or liability that the law does not allow us to limit.",
        ],
      },
      {
        heading: "Governing law",
        body: [
          "These terms are governed by the laws of Morocco, without limiting any consumer rights you have where you live.",
        ],
      },
      {
        heading: "Changes to these terms",
        body: [
          "We may update these terms. The date on this page shows the latest version. If you keep using LifeOS after a change, you accept the new terms.",
        ],
      },
    ],
  },
});
