import { BadRequestException } from '@nestjs/common';
import * as argon2 from 'argon2';
import { describe, expect, it, vi } from 'vitest';
import { AccountService } from './account.service';
import { ToolDataRegistry } from './tools/tool-data';
import { UsersController } from './users.controller';

async function setup() {
  const passwordHash = await argon2.hash('correct horse');
  const user = {
    id: 'u1',
    email: 'a@b.co',
    name: 'Abdellah',
    locale: 'en',
    currency: 'MAD',
    createdAt: new Date('2026-01-02T03:04:05Z'),
    passwordHash,
  };
  const prisma = {
    user: {
      findUniqueOrThrow: vi.fn().mockResolvedValue(user),
      delete: vi.fn().mockResolvedValue(user),
    },
    verificationCode: { deleteMany: vi.fn().mockResolvedValue({ count: 1 }) },
  };
  const order: string[] = [];
  const registry = new ToolDataRegistry();
  registry.register({
    toolId: 'money',
    export: vi.fn().mockResolvedValue({ accounts: [{ id: 'a1' }] }),
    purge: vi.fn().mockImplementation(async () => void order.push('money')),
  });
  // A tool that has nothing to export must not break the file.
  registry.register({
    toolId: 'tasks',
    purge: vi.fn().mockImplementation(async () => void order.push('tasks')),
  });
  prisma.user.delete.mockImplementation(async () => void order.push('user'));
  return {
    prisma,
    registry,
    order,
    service: new AccountService(prisma as never, registry),
  };
}

describe('AccountService.export', () => {
  it('returns the profile and one entry per tool that can export, never the password hash', async () => {
    const { service } = await setup();
    const out = await service.export('u1');
    expect(out.formatVersion).toBe(1);
    expect(out.user).toEqual({
      id: 'u1',
      email: 'a@b.co',
      name: 'Abdellah',
      locale: 'en',
      currency: 'MAD',
      createdAt: '2026-01-02T03:04:05.000Z',
    });
    expect(out.tools).toEqual({ money: { accounts: [{ id: 'a1' }] } });
    expect(JSON.stringify(out)).not.toContain('argon2');
  });
});

describe('AccountService.delete', () => {
  it('rejects a wrong password and deletes nothing', async () => {
    const { service, prisma, order } = await setup();
    await expect(service.delete('u1', 'nope')).rejects.toBeInstanceOf(
      BadRequestException,
    );
    expect(order).toEqual([]);
    expect(prisma.user.delete).not.toHaveBeenCalled();
  });

  it('erases every tool first, then the user and their pending codes', async () => {
    const { service, prisma, order } = await setup();
    await service.delete('u1', 'correct horse');
    expect(order).toEqual(['money', 'tasks', 'user']);
    expect(prisma.verificationCode.deleteMany).toHaveBeenCalledWith({
      where: { email: 'a@b.co' },
    });
    expect(prisma.user.delete).toHaveBeenCalledWith({ where: { id: 'u1' } });
  });

  it('keeps the user when a tool fails, so the request can be retried', async () => {
    const { service, prisma, registry } = await setup();
    vi.mocked(registry.get('money')!.purge).mockRejectedValue(new Error('db'));
    await expect(service.delete('u1', 'correct horse')).rejects.toThrow('db');
    expect(prisma.user.delete).not.toHaveBeenCalled();
  });
});

describe('DELETE /users/me', () => {
  it('signs the browser out by clearing both cookies', async () => {
    const { service } = await setup();
    const res = { clearCookie: vi.fn() };
    const controller = new UsersController({} as never, service);
    await controller.deleteMe(
      { id: 'u1' },
      { password: 'correct horse' },
      res as never,
    );
    expect(res.clearCookie).toHaveBeenCalledWith('access_token', { path: '/' });
    expect(res.clearCookie).toHaveBeenCalledWith('refresh_token', {
      path: '/api/v1/auth',
    });
  });
});
