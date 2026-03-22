module.exports = {
  apps: [
    {
      name: 'tg-server',
      script: 'server.js',
      watch: false,
      autorestart: true,
      max_restarts: 10,
      restart_delay: 3000,
      env_file: '.env',
      log_date_format: 'YYYY-MM-DD HH:mm:ss',
      out_file: './logs/server-out.log',
      error_file: './logs/server-err.log',
    },
    {
      name: 'tg-bot',
      script: 'bot.js',
      watch: false,
      autorestart: true,
      max_restarts: 10,
      restart_delay: 3000,
      env_file: '.env',
      log_date_format: 'YYYY-MM-DD HH:mm:ss',
      out_file: './logs/bot-out.log',
      error_file: './logs/bot-err.log',
    },
  ],
};
