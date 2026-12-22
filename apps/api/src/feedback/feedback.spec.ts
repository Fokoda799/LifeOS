import { describe, expect, it, vi } from 'vitest';
import { createFeedbackSchema } from '@lifeos/shared';
import { FeedbackController } from './feedback.controller';
import { FeedbackService } from './feedback.service';

function setup() {
  const prisma = {
    feedback: { create: vi.fn().mockResolvedValue({ id: 'f1' }) },
  };
  const controller = new FeedbackController(
    new FeedbackService(prisma as never),
  );
  return { prisma, controller };
}

describe('POST /feedback', () => {
  it('stores the message for the signed-in user only', async () => {
    const { prisma, controller } = setup();
    const out = await controller.create(
      { id: 'u1' },
      {
        category: 'bug',
        message: 'The budget page is empty',
        page: '/en/money/budgets',
      },
      { headers: { 'user-agent': 'Mozilla/5.0' } } as never,
    );
    expect(out).toEqual({ id: 'f1' });
    expect(prisma.feedback.create).toHaveBeenCalledWith({
      data: {
        userId: 'u1',
        category: 'bug',
        message: 'The budget page is empty',
        page: '/en/money/budgets',
        userAgent: 'Mozilla/5.0',
      },
      select: { id: true },
    });
  });

  it('caps the stored browser string', async () => {
    const { prisma, controller } = setup();
    await controller.create(
      { id: 'u1' },
      { category: 'idea', message: 'Dark mode please' },
      { headers: { 'user-agent': 'x'.repeat(1000) } } as never,
    );
    expect(prisma.feedback.create.mock.calls[0][0].data.userAgent).toHaveLength(
      300,
    );
  });
});

describe('createFeedbackSchema', () => {
  it('trims, and rejects empty, tiny, huge or unknown-category messages', () => {
    expect(
      createFeedbackSchema.parse({
        category: 'idea',
        message: '  hello there  ',
      }).message,
    ).toBe('hello there');
    expect(
      createFeedbackSchema.safeParse({ category: 'idea', message: '   ' })
        .success,
    ).toBe(false);
    expect(
      createFeedbackSchema.safeParse({ category: 'idea', message: 'hey' })
        .success,
    ).toBe(false);
    expect(
      createFeedbackSchema.safeParse({
        category: 'idea',
        message: 'a'.repeat(2001),
      }).success,
    ).toBe(false);
    expect(
      createFeedbackSchema.safeParse({
        category: 'spam',
        message: 'hello there',
      }).success,
    ).toBe(false);
  });
});
