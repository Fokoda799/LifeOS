import {
  BadRequestException,
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  MAX_RATES_PER_USER,
  makeConverter,
  rateToScaled,
  scaledToRate,
  type Converter,
  type RatesResponse,
  type SetRateInput,
  type ExchangeRate,
} from '@lifeos/shared';
import { PrismaService } from '../../prisma/prisma.service';
import { UsersService } from '../../users/users.service';

@Injectable()
export class RatesService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly users: UsersService,
  ) {}

  /** The user's main currency: every rate converts into it. */
  async baseCurrency(userId: string): Promise<string> {
    return (await this.users.findById(userId))?.currency ?? 'MAD';
  }

  async list(userId: string): Promise<RatesResponse> {
    const base = await this.baseCurrency(userId);
    const [rows, accounts, goals] = await Promise.all([
      this.rows(userId, base),
      this.prisma.account.findMany({
        where: { userId },
        distinct: ['currency'],
        select: { currency: true },
      }),
      this.prisma.goal.findMany({
        where: { userId },
        distinct: ['currency'],
        select: { currency: true },
      }),
    ]);
    const used = [
      ...new Set(
        [...accounts, ...goals]
          .map((r: { currency: string }) => r.currency)
          .filter((c) => c !== base),
      ),
    ].sort();
    return { base, rates: rows.map(toDto), used };
  }

  async set(
    userId: string,
    currency: string,
    input: SetRateInput,
  ): Promise<ExchangeRate> {
    const base = await this.baseCurrency(userId);
    if (currency === base) {
      throw new BadRequestException(
        'Your main currency always has a rate of 1',
      );
    }
    const where = { userId_base_currency: { userId, base, currency } };
    const existing = await this.prisma.exchangeRate.findUnique({ where });
    if (!existing) {
      const count = await this.prisma.exchangeRate.count({ where: { userId } });
      if (count >= MAX_RATES_PER_USER) {
        throw new ConflictException('You have reached the exchange rate limit');
      }
    }
    const rate = rateToScaled(input.rate);
    const row = await this.prisma.exchangeRate.upsert({
      where,
      update: { rate },
      create: { userId, base, currency, rate },
    });
    return toDto(row);
  }

  async remove(userId: string, currency: string): Promise<void> {
    const base = await this.baseCurrency(userId);
    const { count } = await this.prisma.exchangeRate.deleteMany({
      where: { userId, base, currency },
    });
    if (count === 0) throw new NotFoundException('Exchange rate not found');
  }

  /** For server-side totals (budgets). Currencies without a rate can't be converted. */
  async converter(userId: string): Promise<Converter> {
    const base = await this.baseCurrency(userId);
    const rows = await this.rows(userId, base);
    return makeConverter(base, rows.map(toDto));
  }

  /** Used by the data-deletion job. */
  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.exchangeRate.deleteMany({ where: { userId } });
  }

  private rows(userId: string, base: string) {
    return this.prisma.exchangeRate.findMany({
      where: { userId, base },
      orderBy: { currency: 'asc' },
    }) as Promise<RateRow[]>;
  }
}

type RateRow = { currency: string; rate: bigint; updatedAt: Date };

function toDto(row: RateRow): ExchangeRate {
  return {
    currency: row.currency,
    rate: scaledToRate(row.rate),
    updatedAt: row.updatedAt.toISOString(),
  };
}
