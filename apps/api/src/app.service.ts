import { Injectable, Logger } from '@nestjs/common';
import dns from 'node:dns/promises';

@Injectable()
export class AppService {
  private readonly logger = new Logger(AppService.name);

  async getHello(): Promise<string> {
    try {
      const addresses = await dns.lookup('sandbox.smtp.mailtrap.io', {
        all: true,
      });

      this.logger.log({
        message: 'Mailtrap DNS lookup successful',
        addresses,
      });
    } catch (error) {
      this.logger.error({
        message: 'Mailtrap DNS lookup failed',
        error,
      });
    }
    return 'Hello World!';
  }
}
