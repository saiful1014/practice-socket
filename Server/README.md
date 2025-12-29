# 🖥️ Socket.IO Chat Server

A lightweight Node.js server using Express and Socket.IO for real-time bidirectional communication.

## 🚀 Features

- ✅ Real-time WebSocket communication
- ✅ Broadcast messages to all connected clients
- ✅ Connection/disconnection event handling
- ✅ CORS enabled for cross-origin requests
- ✅ Simple and lightweight

## 📦 Dependencies

```json
{
  "express": "^4.18.2",
  "socket.io": "^4.6.1"
}
```

## 🛠️ Installation

```bash
npm install
```

## 🚀 Running the Server

### Development Mode
```bash
npm start
```

### Using Node Directly
```bash
node server.js
```

Server will start on `http://localhost:3000`

## 📡 API Events

### Client → Server

#### `chat_message`
Send a message to all connected clients.

**Payload:** `string` (message text)

**Example:**
```javascript
socket.emit('chat_message', 'Hello, World!');
```

### Server → Client

#### `chat_message`
Receive a message from another client.

**Payload:** 
```javascript
{
  text: string,    // Message content
  id: string       // Sender's socket ID
}
```

**Example:**
```javascript
socket.on('chat_message', (data) => {
  console.log(`${data.id}: ${data.text}`);
});
```

## 🔧 Configuration

### Port
Edit `server.js` to change the port:

```javascript
const PORT = process.env.PORT || 3000;
server.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
```

### CORS
CORS is enabled by default. To restrict origins:

```javascript
const io = new Server(server, {
  cors: {
    origin: "http://your-domain.com",
    methods: ["GET", "POST"]
  }
});
```

## 📊 Server Events

The server logs the following events:

- **User connected:** When a client connects
  ```
  A user connected: <socket_id>
  ```

- **Message received:** When a message is sent
  ```
  Message: <message_text>
  ```

- **User disconnected:** When a client disconnects
  ```
  User disconnected: <socket_id>
  ```

## 🧪 Testing

### Using Browser Console
```javascript
const socket = io('http://localhost:3000');

socket.on('connect', () => {
  console.log('Connected!');
});

socket.emit('chat_message', 'Test message');

socket.on('chat_message', (data) => {
  console.log('Received:', data);
});
```

### Using cURL (HTTP endpoint)
```bash
curl http://localhost:3000
```

## 📁 File Structure

```
Server/
├── server.js       # Main server file
├── package.json    # Dependencies and scripts
└── node_modules/   # Installed packages
```

## 🔒 Security Considerations

For production deployment:

1. **Environment Variables:** Use `.env` for sensitive data
   ```javascript
   require('dotenv').config();
   const PORT = process.env.PORT || 3000;
   ```

2. **Rate Limiting:** Prevent spam/abuse
   ```bash
   npm install express-rate-limit
   ```

3. **Authentication:** Add user authentication
   ```javascript
   io.use((socket, next) => {
     const token = socket.handshake.auth.token;
     // Verify token
     next();
   });
   ```

4. **HTTPS:** Use SSL/TLS in production

## 🚀 Deployment

### Heroku
```bash
# Add Procfile
echo "web: node server.js" > Procfile

# Deploy
git push heroku main
```

### Railway
```bash
railway up
```

### Docker
```dockerfile
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
EXPOSE 3000
CMD ["node", "server.js"]
```

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Find process using port 3000
lsof -i :3000

# Kill the process
kill -9 <PID>
```

### Connection Refused
- Ensure server is running
- Check firewall settings
- Verify correct port number

### CORS Errors
- Enable CORS in server configuration
- Check allowed origins

## 📚 Learn More

- [Socket.IO Documentation](https://socket.io/docs/v4/)
- [Express.js Guide](https://expressjs.com/)
- [Node.js Documentation](https://nodejs.org/docs/)

## 🔄 Message Flow

```
Client A → socket.emit('chat_message', text)
              ↓
         Server receives
              ↓
    io.emit('chat_message', {text, id})
              ↓
         All Clients ← Receive message
```

## 📝 Example Usage

```javascript
// Server broadcasts to all clients
io.on('connection', (socket) => {
  // Listen for messages
  socket.on('chat_message', (message) => {
    // Broadcast to everyone
    io.emit('chat_message', {
      text: message,
      id: socket.id
    });
  });
});
```

---

**Built with Node.js and Socket.IO 🚀**
