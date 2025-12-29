const express = require('express');
const http = require('http');
const { Server } = require('socket.io');

const app = express();
const server = http.createServer(app);
const io = new Server(server, {
  cors: { origin: "*" }  // Allow all origins for demo
});

io.on('connection', (socket) => {
  console.log('A user connected:', socket.id);

  // Listen for 'chat_message' from client
  socket.on('chat_message', (msg) => {
    console.log('Message:', msg);
    // Broadcast to ALL clients (including sender)
    io.emit('chat_message', { id: socket.id, text: msg });
  });

  socket.on('disconnect', () => {
    console.log('User disconnected:', socket.id);
  });
});

const PORT = 3000;
server.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
