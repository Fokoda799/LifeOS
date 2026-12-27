import { describe, expect, it, vi } from 'vitest';
import { TaskSettingsService } from './task-settings.service';

describe('TaskSettingsService', () => {
  it('defaults to no email and saves the choice', async () => {
    const prisma = {
      taskSettings: {
        findUnique: vi.fn().mockResolvedValue(null),
        upsert: vi.fn().mockResolvedValue({ emailReminders: true }),
        deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
      },
    };
    const service = new TaskSettingsService(prisma as never);
    await expect(service.get('u1')).resolves.toEqual({ emailReminders: false });
    await expect(
      service.update('u1', { emailReminders: true }),
    ).resolves.toEqual({ emailReminders: true });
    expect(prisma.taskSettings.upsert.mock.calls[0][0].where).toEqual({
      userId: 'u1',
    });
    await service.removeAllForUser('u1');
    expect(prisma.taskSettings.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
    });
  });
});
