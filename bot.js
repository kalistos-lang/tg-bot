require('dotenv').config();
const TelegramBot = require('node-telegram-bot-api');

const BOT_TOKEN = process.env.BOT_TOKEN;
const WEBAPP_URL = process.env.WEBAPP_URL;

if (!BOT_TOKEN) throw new Error('BOT_TOKEN is missing in .env');
if (!WEBAPP_URL) throw new Error('WEBAPP_URL is missing in .env');

const bot = new TelegramBot(BOT_TOKEN, { polling: true });

bot.onText(/\/start/, (msg) => {
  const name = msg.from.first_name || 'there';
  bot.sendMessage(msg.chat.id,
    `👋 Hey ${name}!\n\nTap the button below to sign in with your Telegram account. Your session will be saved securely.`,
    {
      reply_markup: {
        inline_keyboard: [[
          {
            text: '📱 Open Login App',
            web_app: { url: WEBAPP_URL }
          }
        ]]
      }
    }
  );
});

bot.onText(/\/help/, (msg) => {
  bot.sendMessage(msg.chat.id,
    `ℹ️ *Login Bot Help*\n\n` +
    `• /start — Open the login app\n` +
    `• The app will ask for your phone number\n` +
    `• Enter the code sent to your Telegram\n` +
    `• Your session string will be saved on the server`,
    { parse_mode: 'Markdown' }
  );
});

bot.on('polling_error', (err) => {
  console.error('[polling error]', err.message);
});

console.log('🤖 Bot is running...');
