require('dotenv').config();

const Pool = require('pg').Pool

const pool = new Pool({
  user: process.env.DB_USER || 'postgres',
  password: process.env.DB_PASSWORD || '',
  host: process.env.DB_HOST || 'localhost',
  database: process.env.DB_NAME || 'sport_app',
  port: process.env.DB_PORT || 5432,
})

pool.connect((err, client, release) => {
  if (err) {
    console.error('Код ошибки:', err.code); 
    console.error('Сообщение:', err.message);
    return;
  }
  console.log('Успешное подключение к БД');
  release();
});

module.exports = pool