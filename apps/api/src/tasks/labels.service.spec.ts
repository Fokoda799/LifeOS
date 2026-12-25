import { ConflictException, NotFoundException } from '@nestjs/common';
import { MAX_LABELS_PER_USER } from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { LabelsService } from './labels.service';

const created = new Date('2026-12-01T00:00:00.000Z');
const label = (over: Record<string, unknown> = {}) => ({
  id: 'l1',
  name: 'urgent',
  color: 'red',
  createdAt: created,
  ...over,
});

function setup() {
  const prisma = {
    taskLabel: {
      findMany: vi.fn().mockResolvedValue([label()]),
      findFirst: vi.fn().mockResolvedValue(label()),
      count: vi.fn().mockResolvedValue(0),
      create: vi
        .fn()
        .mockImplementation(({ data }) => Promise.resolve(label(data))),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
  };
  return { prisma, service: new LabelsService(prisma as never) };
}

describe('LabelsService', () => {
  it('lists only the user’s labels, by name', async () => {
    const { prisma, service } = setup();
    expect(await service.list('u1')).toEqual([
      {
        id: 'l1',
        name: 'urgent',
        color: 'red',
        createdAt: '2026-12-01T00:00:00.000Z',
      },
    ]);
    expect(prisma.taskLabel.findMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
      orderBy: { name: 'asc' },
    });
  });

  it('creates with the default color and enforces the limit', async () => {
    const { prisma, service } = setup();
    expect((await service.create('u1', { name: 'home' })).color).toBe('slate');
    prisma.taskLabel.count.mockResolvedValue(MAX_LABELS_PER_USER);
    await expect(service.create('u1', { name: 'more' })).rejects.toBeInstanceOf(
      ConflictException,
    );
  });

  it('renames and deletes only their own, and 404s otherwise', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 'l1', { name: 'later' });
    expect(prisma.taskLabel.updateMany.mock.calls[0][0].where).toEqual({
      id: 'l1',
      userId: 'u1',
    });
    await service.remove('u1', 'l1');
    expect(prisma.taskLabel.deleteMany).toHaveBeenCalledWith({
      where: { id: 'l1', userId: 'u1' },
    });
    prisma.taskLabel.findFirst.mockResolvedValue(null);
    await expect(
      service.update('u1', 'x', { name: 'n' }),
    ).rejects.toBeInstanceOf(NotFoundException);
    await expect(service.remove('u1', 'x')).rejects.toBeInstanceOf(
      NotFoundException,
    );
  });
});
