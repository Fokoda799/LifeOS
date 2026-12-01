import { Injectable } from '@nestjs/common';
import type {
  CategoryReport,
  CategoryReportQuery,
  MonthlyReport,
  MonthlyReportQuery,
} from '@lifeos/shared';
import { PrismaService } from '../../prisma/prisma.service';
import { addMonths, monthStart, toMonth } from '../budgets/budget-months';
import { breakdown } from '../transactions/summary';
import { toDbDate } from '../transactions/transactions.mapper';
import { monthlyReport, type DayRow } from './report-calc';

@Injectable()
export class ReportsService {
  constructor(private readonly prisma: PrismaService) {}

  /** Income and expenses per month for the `months` months ending at `to`. */
  async monthly(
    userId: string,
    query: MonthlyReportQuery,
    now = new Date(),
  ): Promise<MonthlyReport> {
    const last = query.to ?? toMonth(now);
    const months = Array.from({ length: query.months }, (_, i) =>
      addMonths(last, i - (query.months - 1)),
    );
    const rows = await this.prisma.transaction.groupBy({
      by: ['date', 'currency', 'type'],
      where: {
        userId,
        type: { in: ['income', 'expense'] },
        date: {
          gte: monthStart(months[0]),
          lt: monthStart(addMonths(last, 1)),
        },
      },
      _sum: { amount: true },
    });
    const days: DayRow[] = rows
      .filter((r) => r.type !== 'transfer')
      .map((r) => ({
        date: r.date,
        currency: r.currency,
        type: r.type as DayRow['type'],
        sum: r._sum.amount ?? 0n,
      }));
    return { months: monthlyReport(days, months) };
  }

  /** Income or expenses per category, optionally within a date range. */
  async categories(
    userId: string,
    query: CategoryReportQuery,
  ): Promise<CategoryReport> {
    const rows = await this.prisma.transaction.groupBy({
      by: ['categoryId', 'currency'],
      where: {
        userId,
        type: query.type,
        ...((query.from || query.to) && {
          date: {
            ...(query.from && { gte: toDbDate(query.from) }),
            ...(query.to && { lte: toDbDate(query.to) }),
          },
        }),
      },
      _sum: { amount: true },
    });
    return {
      items: breakdown(
        rows.map((r) => ({
          categoryId: r.categoryId,
          currency: r.currency,
          sum: r._sum.amount ?? 0n,
        })),
      ),
    };
  }
}
