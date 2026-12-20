import { Injectable, Logger } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { createTransport, type Transporter } from 'nodemailer';
import type { Env } from '../config/env';

export type Mail = {
  to: string;
  subject: string;
  text: string;
  html: string;
};

@Injectable()
export class MailService {
  private readonly logger = new Logger(MailService.name);
  private readonly transporter: Transporter;
  private readonly from: string;

  constructor(config: ConfigService<Env, true>) {
    const host = config.get('MAIL_HOST', { infer: true });
    const port = config.get('MAIL_PORT', { infer: true });
    const user = config.get('MAIL_USER', { infer: true });
    const pass = config.get('MAIL_PASS', { infer: true });

    this.from = config.get('MAIL_FROM', { infer: true });

    if (!host || !port || !user || !pass || !this.from) {
      throw new Error('Incomplete SMTP configuration');
    }

    this.transporter = createTransport({
      host,
      port,
      secure: port === 465,
      auth: { user, pass },
      connectionTimeout: 10_000,
      greetingTimeout: 10_000,
      socketTimeout: 20_000,
    });
  }

  async verifyConnection(): Promise<void> {
    try {
      await this.transporter.verify();
      this.logger.log('SMTP connection and authentication successful');
    } catch (error) {
      this.logger.error('SMTP verification failed', error);
      throw error;
    }
  }

  send(mail: Mail): void {
    void this.transporter
      .sendMail({ ...mail, from: this.from })
      .catch((error: unknown) => {
        this.logger.error(
          `Sending mail failed: ${
            error instanceof Error ? error.message : String(error)
          }`,
        );
      });
  }
}
