import { Env } from 'dframework';

export default {
  default: Env.value('MAIL_MAILER', 'log'),
  mailers: {
    log: {
      transport: 'log'
    },
    smtp: {
      transport: 'smtp',
      host: Env.value('MAIL_HOST', '127.0.0.1'),
      port: Env.value('MAIL_PORT', 587),
      encryption: Env.value('MAIL_ENCRYPTION', 'tls'),
      username: Env.value('MAIL_USERNAME'),
      password: Env.value('MAIL_PASSWORD')
    },
    ses: {
      transport: 'ses',
      region: Env.value('AWS_DEFAULT_REGION', 'us-east-1'),
      key: Env.value('AWS_ACCESS_KEY_ID'),
      secret: Env.value('AWS_SECRET_ACCESS_KEY'),
      endpoint: Env.value('MAIL_ENDPOINT')
    },
    webhook: {
      transport: 'webhook',
      url: Env.value('MAIL_WEBHOOK_URL')
    }
  },
  from: {
    address: Env.value('MAIL_FROM_ADDRESS', 'hello@example.com'),
    name: Env.value('MAIL_FROM_NAME', 'dframework')
  }
};
