const http = require('http');
const { Client } = require('pg');

const client = new Client({
    host: process.env.DB_HOST || 'db',
    user: process.env.DB_USER || 'postgres',
    password: process.env.DB_PASSWORD || 'password',
    database: process.env.DB_NAME || 'postgres',
    port: parseInt(process.env.DB_PORT || '5432')
});
const server = http.createServer(async (req, res) => {
    res.statusCode = 200;
    res.setHeader('Content-Type', 'text/plain');

    try {
        await client.connect();
        const result = await client.query('SELECT NOW() as current_time');
        res.end(`Подключеноgeergerg к БД! Текущее время: ${result.rows[0].current_time}`);
    } catch (err) {
        console.error(err);
        res.end('DEPLOYMENT TEST SUCCESSFUw34fewgewgewrgf!');
    } finally {
        await client.end();
    }
});

server.listen(3000, () => {
    console.log('Сервер запущен на http://localhost:3000/');
});