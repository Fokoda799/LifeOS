import type { MailLocale } from '../mail/templates';

const T = {
  en: {
    subject: (n: number) =>
      n === 1 ? '1 task needs you today' : `${n} tasks need you today`,
    intro: 'Here is what is due today or overdue:',
    overdue: 'overdue',
    more: 'and more in the app',
    button: 'Open my tasks',
    off: 'You can turn these emails off in Tasks > Today.',
  },
  fr: {
    subject: (n: number) =>
      n === 1
        ? '1 tâche à faire aujourd’hui'
        : `${n} tâches à faire aujourd’hui`,
    intro: 'Voici ce qui est à faire aujourd’hui ou en retard :',
    overdue: 'en retard',
    more: 'et d’autres dans l’application',
    button: 'Ouvrir mes tâches',
    off: 'Vous pouvez désactiver ces e-mails dans Tâches > Aujourd’hui.',
  },
  ar: {
    subject: (n: number) =>
      n === 1 ? 'لديك مهمة واحدة اليوم' : `لديك ${n} مهام اليوم`,
    intro: 'هذه المهام المستحقة اليوم أو المتأخرة:',
    overdue: 'متأخرة',
    more: 'والمزيد داخل التطبيق',
    button: 'فتح مهامي',
    off: 'يمكنك إيقاف هذه الرسائل من المهام > اليوم.',
  },
} as const;

const esc = (s: string) =>
  s
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');

export const DIGEST_MAX_TASKS = 20;

/** The morning email: tasks due today or overdue (`more` = there were more than we list). */
export function renderTaskDigest(args: {
  locale: MailLocale;
  webOrigin: string;
  today: string;
  tasks: { title: string; dueDate: string }[];
  more: boolean;
}) {
  const { locale, webOrigin, today, tasks, more } = args;
  const t = T[locale];
  const url = `${webOrigin}/${locale}/tasks/today`;
  const dir = locale === 'ar' ? 'rtl' : 'ltr';
  const line = (x: { title: string; dueDate: string }) =>
    x.dueDate < today ? `${x.title} (${t.overdue})` : x.title;

  const text = [
    t.intro,
    '',
    ...tasks.map((x) => `- ${line(x)}`),
    more ? `- ${t.more}` : '',
    '',
    url,
    '',
    t.off,
  ]
    .filter((l, i, a) => l !== '' || a[i - 1] !== '')
    .join('\n');

  const html = `<div dir="${dir}" style="font-family:Arial,sans-serif;max-width:480px;margin:0 auto;padding:24px;color:#1f2937">
  <h1 style="font-size:24px;color:#7c3aed;margin:0 0 16px">LifeOS</h1>
  <p style="font-size:16px;line-height:1.5">${esc(t.intro)}</p>
  <ul style="font-size:16px;line-height:1.6;padding-inline-start:20px">${tasks
    .map(
      (x) =>
        `<li><bdi>${esc(x.title)}</bdi>${x.dueDate < today ? ` <span style="color:#dc2626">(${esc(t.overdue)})</span>` : ''}</li>`,
    )
    .join('')}${more ? `<li>${esc(t.more)}</li>` : ''}</ul>
  <p style="margin:24px 0"><a href="${esc(url)}" style="background:#7c3aed;color:#ffffff;text-decoration:none;font-weight:700;padding:12px 24px;border-radius:12px;display:inline-block">${esc(t.button)}</a></p>
  <p style="font-size:14px;color:#5b6776">${esc(t.off)}</p>
</div>`;

  return { subject: t.subject(tasks.length + (more ? 1 : 0)), text, html };
}
