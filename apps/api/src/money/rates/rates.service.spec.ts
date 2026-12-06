import {
  BadRequestException,
  ConflictException,
  NotFoundException,
} from '@nestjs/common';
import { RatesService } from './rates.service';

function setup(currency = 'MAD') {
  const prisma = {
    exchangeRate: {
      findMany: vi.fn().mockResolvedValue([]),
      findUnique: vi.fn().mockResolvedValue(null),
      count: vi.fn().mockResolvedValue(0),
      upsert: vi.fn().mockImplementation(({ create }) =>
        Promise.resolve({
          ...create,
          updatedAt: new Date('2026-12-06T10:00:00Z'),
        }),
      ),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    account: { findMany: vi.fn().mockResolvedValue([]) },
    goal: { findMany: vi.fn().mockResolvedValue([]) },
  };
  const users = { findById: vi.fn().mockResolvedValue({ currency }) };
  return { prisma, service: new RatesService(prisma as never, users as never) };
}

describe('RatesService', () => {
  it('lists rates for the current main currency and the other currencies in use', async () => {
    const { prisma, service } = setup();
    prisma.exchangeRate.findMany.mockResolvedValue([
      {
        currency: 'EUR',
        rate: 10_800_000_000n,
        updatedAt: new Date('2026-12-01T00:00:00Z'),
      },
    ]);
    prisma.account.findMany.mockResolvedValue([
      { currency: 'MAD' },
      { currency: 'EUR' },
      { currency: 'USD' },
    ]);
    prisma.goal.findMany.mockResolvedValue([{ currency: 'USD' }]);
    const res = await service.list('u1');
    expect(res.base).toBe('MAD');
    expect(res.rates).toEqual([
      { currency: 'EUR', rate: '10.8', updatedAt: '2026-12-01T00:00:00.000Z' },
    ]);
    expect(res.used).toEqual(['EUR', 'USD']);
    expect(prisma.exchangeRate.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
      base: 'MAD',
    });
  });

  it('stores the rate scaled, never as a float', async () => {
    const { prisma, service } = setup();
    const res = await service.set('u1', 'EUR', { rate: '10.8' });
    expect(prisma.exchangeRate.upsert.mock.calls[0][0].create).toMatchObject({
      userId: 'u1',
      base: 'MAD',
      currency: 'EUR',
      rate: 10_800_000_000n,
    });
    expect(res.rate).toBe('10.8');
  });

  it('refuses a rate for the main currency itself', async () => {
    const { service } = setup('EUR');
    await expect(
      service.set('u1', 'EUR', { rate: '1' }),
    ).rejects.toBeInstanceOf(BadRequestException);
  });

  it('caps the number of rates but still lets existing ones be updated', async () => {
    const { prisma, service } = setup();
    prisma.exchangeRate.count.mockResolvedValue(50);
    await expect(
      service.set('u1', 'EUR', { rate: '10' }),
    ).rejects.toBeInstanceOf(ConflictException);
    prisma.exchangeRate.findUnique.mockResolvedValue({ id: 'r1' });
    await expect(
      service.set('u1', 'EUR', { rate: '10' }),
    ).resolves.toBeDefined();
  });

  it('removes only the current main currency rate and 404s when there is none', async () => {
    const { prisma, service } = setup();
    await service.remove('u1', 'EUR');
    expect(prisma.exchangeRate.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1', base: 'MAD', currency: 'EUR' },
    });
    prisma.exchangeRate.deleteMany.mockResolvedValue({ count: 0 });
    await expect(service.remove('u1', 'EUR')).rejects.toBeInstanceOf(
      NotFoundException,
    );
  });

  it('builds a converter from the stored rates', async () => {
    const { prisma, service } = setup();
    prisma.exchangeRate.findMany.mockResolvedValue([
      { currency: 'EUR', rate: 10_800_000_000n, updatedAt: new Date() },
    ]);
    const conv = await service.converter('u1');
    expect(conv.convert('100', 'EUR')).toBe('1080');
    expect(conv.convert('100', 'USD')).toBeNull();
  });
});
