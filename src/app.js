const http = require('http');
const port = process.env.PORT;

if (!port) {
    throw new Error('PORT variable not set!');
}

const createdAt = new Date();

const server = http.createServer((req, res) => {
    res.statusCode = 200;
    res.setHeader('Content-Type', 'text/plain');
    res.end(`Hello Worldhhh, started at ${createdAt.toISOString()}`);
});

server.listen(port, () => {
    console.log(`Server runninghhhhhhhhh at http://localhost:${port}/`);
});