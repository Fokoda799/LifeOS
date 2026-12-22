import { describe, expect, it, vi } from 'vitest';
import { UsersController } from './users.controller';
import { UsersService } from './users.service';

const row = {
  id: 'u1',
  email: 'a@b.co',
  name: 'Abdellah',
  locale: 'en',
  currency: 'MAD',
  onboardingCompletedAt: null as Date | null,
};

function setup() {
  const prisma = { user: { update: vi.fn().mockResolvedValue(row) } };
  const service = new UsersService(prisma as never);
  return { prisma, controller: new UsersController(service, {} as never) };
}

describe('UsersService.toPublic', () => {
  const service = new UsersService({} as never);

  it('reports the tour as not done until a completion date exists', () => {
    expect(service.toPublic(row).onboardingCompleted).toBe(false);
    expect(
      service.toPublic({ ...row, onboardingCompletedAt: undefined })
        .onboardingCompleted,
    ).toBe(false);
    expect(
      service.toPublic({ ...row, onboardingCompletedAt: new Date() })
        .onboardingCompleted,
    ).toBe(true);
  });

  it('never exposes the completion date or a password hash', () => {
    const out = service.toPublic({
      ...row,
      onboardingCompletedAt: new Date(),
      passwordHash: 'secret',
    } as never);
    expect(Object.keys(out).sort()).toEqual(
      [
        'currency',
        'email',
        'id',
        'locale',
        'name',
        'onboardingCompleted',
      ].sort(),
    );
  });
});

describe('PATCH /users/me onboarding flag', () => {
  it('stores the completion time when the tour is finished', async () => {
    const { prisma, controller } = setup();
    await controller.updateMe({ id: 'u1' }, { onboardingCompleted: true });
    const call = prisma.user.update.mock.calls[0][0];
    expect(call.where).toEqual({ id: 'u1' });
    expect(call.data.onboardingCompletedAt).toBeInstanceOf(Date);
    expect(call.data).not.toHaveProperty('onboardingCompleted');
  });

  it('clears it when set to false', async () => {
    const { prisma, controller } = setup();
    await controller.updateMe({ id: 'u1' }, { onboardingCompleted: false });
    expect(
      prisma.user.update.mock.calls[0][0].data.onboardingCompletedAt,
    ).toBeNull();
  });

  it('leaves it alone for ordinary profile edits', async () => {
    const { prisma, controller } = setup();
    await controller.updateMe({ id: 'u1' }, { name: 'New' });
    expect(prisma.user.update.mock.calls[0][0].data).toEqual({ name: 'New' });
  });
});
