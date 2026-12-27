import { describe, expect, it, vi } from 'vitest';
import { renderTaskDigest } from './task-digest-mail';
import { TaskRemindersService } from './task-reminders.service';

const now = new Date('2026-12-26T07:00:00.000Z');

function setup(tasks: { title: string; dueDate: Date }[]) {
  const prisma = {
    taskSettings: {
      findMany: vi
        .fn()
        .mockResolvedValueOnce([{ userId: 'u1' }, { userId: 'u2' }])
        .mockResolvedValue([]),
      update: vi.fn().mockResolvedValue({}),
    },
    user: {
      findMany: vi.fn().mockResolvedValue([
        { id: 'u1', email: 'a@b.co', locale: 'fr' },
        { id: 'u2', email: 'c@d.co', locale: 'xx' },
      ]),
    },
    task: {
      findMany: vi.fn().mockResolvedValueOnce(tasks).mockResolvedValueOnce([]),
    },
  };
  const mail = { send: vi.fn() };
  const config = { get: vi.fn().mockReturnValue('https://app.test') };
  const service = new TaskRemindersService(
    prisma as never,
    mail as never,
    config as never,
  );
  return { prisma, mail, service };
}

describe('TaskRemindersService', () => {
  it('emails only users with something due, once per day', async () => {
    const { prisma, mail, service } = setup([
      { title: 'Pay rent', dueDate: new Date('2026-12-25T00:00:00.000Z') },
    ]);
    await expect(service.sendDigests(now)).resolves.toBe(1);
    expect(mail.send).toHaveBeenCalledTimes(1);
    const sent = mail.send.mock.calls[0][0];
    expect(sent.to).toBe('a@b.co');
    expect(sent.text).toContain('Pay rent');
    expect(sent.text).toContain('https://app.test/fr/tasks/today');
    expect(prisma.taskSettings.update).toHaveBeenCalledTimes(1);
    expect(prisma.taskSettings.update.mock.calls[0][0].where).toEqual({
      userId: 'u1',
    });
  });

  it('keeps going when one user fails', async () => {
    const { prisma, mail, service } = setup([
      { title: 'A', dueDate: new Date('2026-12-26T00:00:00.000Z') },
    ]);
    prisma.task.findMany.mockReset();
    prisma.task.findMany
      .mockRejectedValueOnce(new Error('boom'))
      .mockResolvedValueOnce([
        { title: 'B', dueDate: new Date('2026-12-26T00:00:00.000Z') },
      ]);
    await expect(service.sendDigests(now)).resolves.toBe(1);
    expect(mail.send.mock.calls[0][0].to).toBe('c@d.co');
  });
});

describe('renderTaskDigest', () => {
  it('escapes titles, marks overdue ones and notes when there are more', () => {
    const out = renderTaskDigest({
      locale: 'en',
      webOrigin: 'https://app.test',
      today: '2026-12-26',
      tasks: [
        { title: '<b>x</b>', dueDate: '2026-12-25' },
        { title: 'Today one', dueDate: '2026-12-26' },
      ],
      more: true,
    });
    expect(out.html).not.toContain('<b>x</b>');
    expect(out.html).toContain('&lt;b&gt;');
    expect(out.text).toContain('(overdue)');
    expect(out.subject).toBe('3 tasks need you today');
  });
});
