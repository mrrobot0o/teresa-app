require('dotenv').config();
const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const morgan = require('morgan');
const { WebSocketServer } = require('ws');
const http = require('http');
const jwt = require('jsonwebtoken');
const { v4: uuidv4 } = require('uuid');

const app = express();
const server = http.createServer(app);
const wss = new WebSocketServer({ server });

// Middleware
app.use(helmet());
app.use(cors());
app.use(morgan('combined'));
app.use(express.json());

// In-memory storage (replace with database in production)
const devices = new Map();
const pendingCommands = new Map();
const connectedDevices = new Map();

// JWT Secret
const JWT_SECRET = process.env.JWT_SECRET || 'teresa-secret-key-change-in-production';
const API_KEYS = new Set([process.env.API_KEY || 'teresa-api-key-default']);

// Authentication middleware
const authenticate = (req, res, next) => {
  const authHeader = req.headers.authorization;
  
  if (!authHeader) {
    return res.status(401).json({ error: 'No authorization header' });
  }

  const token = authHeader.replace('Bearer ', '');
  
  // Check if it's an API key
  if (API_KEYS.has(token)) {
    req.isAuthenticated = true;
    return next();
  }

  // Check if it's a JWT
  try {
    const decoded = jwt.verify(token, JWT_SECRET);
    req.user = decoded;
    req.isAuthenticated = true;
    next();
  } catch (err) {
    return res.status(401).json({ error: 'Invalid token' });
  }
};

// WebSocket connection handling
wss.on('connection', (ws, req) => {
  const deviceId = uuidv4();
  console.log(`Device connected: ${deviceId}`);
  
  ws.deviceId = deviceId;
  connectedDevices.set(deviceId, ws);
  
  ws.on('message', (data) => {
    try {
      const message = JSON.parse(data);
      handleDeviceMessage(deviceId, message, ws);
    } catch (err) {
      console.error('Failed to parse message:', err);
    }
  });
  
  ws.on('close', () => {
    console.log(`Device disconnected: ${deviceId}`);
    connectedDevices.delete(deviceId);
    devices.delete(deviceId);
  });
  
  // Send device ID to client
  ws.send(JSON.stringify({ type: 'connected', deviceId }));
});

function handleDeviceMessage(deviceId, message, ws) {
  switch (message.type) {
    case 'register':
      devices.set(deviceId, {
        id: deviceId,
        ...message.data,
        lastSeen: new Date(),
      });
      break;
      
    case 'command_result':
      // Forward result to pending command
      const pending = pendingCommands.get(message.commandId);
      if (pending) {
        pending.resolve(message.result);
        pendingCommands.delete(message.commandId);
      }
      break;
      
    case 'sms':
    case 'location':
    case 'notification':
      // Store and forward events
      console.log(`Event from ${deviceId}:`, message.type);
      break;
  }
}

// API Routes

// Health check
app.get('/health', (req, res) => {
  res.json({ status: 'ok', timestamp: new Date() });
});

// List connected devices
app.get('/api/devices', authenticate, (req, res) => {
  const deviceList = Array.from(devices.values());
  res.json(deviceList);
});

// Get device info
app.get('/api/device/:deviceId', authenticate, (req, res) => {
  const device = devices.get(req.params.deviceId);
  if (!device) {
    return res.status(404).json({ error: 'Device not found' });
  }
  res.json(device);
});

// Send command to device
app.post('/api/command', authenticate, async (req, res) => {
  const { deviceId, command, params } = req.body;
  
  const ws = connectedDevices.get(deviceId);
  if (!ws) {
    return res.status(404).json({ error: 'Device not connected' });
  }

  const commandId = uuidv4();
  
  // Create promise for command result
  const commandPromise = new Promise((resolve, reject) => {
    pendingCommands.set(commandId, { resolve, reject });
    
    // Timeout after 30 seconds
    setTimeout(() => {
      if (pendingCommands.has(commandId)) {
        pendingCommands.delete(commandId);
        reject(new Error('Command timeout'));
      }
    }, 30000);
  });

  // Send command to device
  ws.send(JSON.stringify({
    type: 'command',
    commandId,
    command,
    params,
  }));

  try {
    const result = await commandPromise;
    res.json({ success: true, result });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// SMS endpoints
app.get('/api/sms/:deviceId', authenticate, async (req, res) => {
  const { deviceId } = req.params;
  const { limit = 50 } = req.query;
  
  const ws = connectedDevices.get(deviceId);
  if (!ws) {
    return res.status(404).json({ error: 'Device not connected' });
  }

  const commandId = uuidv4();
  
  const commandPromise = new Promise((resolve, reject) => {
    pendingCommands.set(commandId, { resolve, reject });
    setTimeout(() => {
      if (pendingCommands.has(commandId)) {
        pendingCommands.delete(commandId);
        reject(new Error('Timeout'));
      }
    }, 30000);
  });

  ws.send(JSON.stringify({
    type: 'command',
    commandId,
    command: 'get_sms',
    params: { limit: parseInt(limit) },
  }));

  try {
    const result = await commandPromise;
    res.json(result);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/sms/send', authenticate, async (req, res) => {
  const { deviceId, phone, message } = req.body;
  
  const ws = connectedDevices.get(deviceId);
  if (!ws) {
    return res.status(404).json({ error: 'Device not connected' });
  }

  const commandId = uuidv4();
  
  const commandPromise = new Promise((resolve, reject) => {
    pendingCommands.set(commandId, { resolve, reject });
    setTimeout(() => {
      if (pendingCommands.has(commandId)) {
        pendingCommands.delete(commandId);
        reject(new Error('Timeout'));
      }
    }, 30000);
  });

  ws.send(JSON.stringify({
    type: 'command',
    commandId,
    command: 'send_sms',
    params: { phone, message },
  }));

  try {
    const result = await commandPromise;
    res.json({ success: true, ...result });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Location endpoint
app.get('/api/location/:deviceId', authenticate, async (req, res) => {
  const { deviceId } = req.params;
  
  const ws = connectedDevices.get(deviceId);
  if (!ws) {
    return res.status(404).json({ error: 'Device not connected' });
  }

  const commandId = uuidv4();
  
  const commandPromise = new Promise((resolve, reject) => {
    pendingCommands.set(commandId, { resolve, reject });
    setTimeout(() => {
      if (pendingCommands.has(commandId)) {
        pendingCommands.delete(commandId);
        reject(new Error('Timeout'));
      }
    }, 30000);
  });

  ws.send(JSON.stringify({
    type: 'command',
    commandId,
    command: 'get_location',
    params: {},
  }));

  try {
    const result = await commandPromise;
    res.json(result);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Camera endpoint
app.post('/api/camera/capture', authenticate, async (req, res) => {
  const { deviceId, camera = 'back' } = req.body;
  
  const ws = connectedDevices.get(deviceId);
  if (!ws) {
    return res.status(404).json({ error: 'Device not connected' });
  }

  const commandId = uuidv4();
  
  const commandPromise = new Promise((resolve, reject) => {
    pendingCommands.set(commandId, { resolve, reject });
    setTimeout(() => {
      if (pendingCommands.has(commandId)) {
        pendingCommands.delete(commandId);
        reject(new Error('Timeout'));
      }
    }, 60000); // 1 minute timeout for camera
  });

  ws.send(JSON.stringify({
    type: 'command',
    commandId,
    command: 'capture_photo',
    params: { camera },
  }));

  try {
    const result = await commandPromise;
    res.json({ success: true, ...result });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Apps endpoint
app.get('/api/apps/:deviceId', authenticate, async (req, res) => {
  const { deviceId } = req.params;
  
  const ws = connectedDevices.get(deviceId);
  if (!ws) {
    return res.status(404).json({ error: 'Device not connected' });
  }

  const commandId = uuidv4();
  
  const commandPromise = new Promise((resolve, reject) => {
    pendingCommands.set(commandId, { resolve, reject });
    setTimeout(() => {
      if (pendingCommands.has(commandId)) {
        pendingCommands.delete(commandId);
        reject(new Error('Timeout'));
      }
    }, 30000);
  });

  ws.send(JSON.stringify({
    type: 'command',
    commandId,
    command: 'get_apps',
    params: {},
  }));

  try {
    const result = await commandPromise;
    res.json(result);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Open app endpoint
app.post('/api/apps/open', authenticate, async (req, res) => {
  const { deviceId, packageName } = req.body;
  
  const ws = connectedDevices.get(deviceId);
  if (!ws) {
    return res.status(404).json({ error: 'Device not connected' });
  }

  const commandId = uuidv4();
  
  const commandPromise = new Promise((resolve, reject) => {
    pendingCommands.set(commandId, { resolve, reject });
    setTimeout(() => {
      if (pendingCommands.has(commandId)) {
        pendingCommands.delete(commandId);
        reject(new Error('Timeout'));
      }
    }, 10000);
  });

  ws.send(JSON.stringify({
    type: 'command',
    commandId,
    command: 'open_app',
    params: { packageName },
  }));

  try {
    const result = await commandPromise;
    res.json({ success: true, ...result });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Notifications endpoint
app.get('/api/notifications/:deviceId', authenticate, async (req, res) => {
  const { deviceId } = req.params;
  
  const ws = connectedDevices.get(deviceId);
  if (!ws) {
    return res.status(404).json({ error: 'Device not connected' });
  }

  const commandId = uuidv4();
  
  const commandPromise = new Promise((resolve, reject) => {
    pendingCommands.set(commandId, { resolve, reject });
    setTimeout(() => {
      if (pendingCommands.has(commandId)) {
        pendingCommands.delete(commandId);
        reject(new Error('Timeout'));
      }
    }, 30000);
  });

  ws.send(JSON.stringify({
    type: 'command',
    commandId,
    command: 'get_notifications',
    params: {},
  }));

  try {
    const result = await commandPromise;
    res.json(result);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Generate API key (for admin)
app.post('/api/keys/generate', authenticate, (req, res) => {
  const newKey = `teresa_${uuidv4().replace(/-/g, '')}`;
  API_KEYS.add(newKey);
  res.json({ apiKey: newKey });
});

// Start server
const PORT = process.env.PORT || 3000;
server.listen(PORT, () => {
  console.log(`🐆 Teresa API Server running on port ${PORT}`);
  console.log(`WebSocket server ready for device connections`);
});

module.exports = { app, server };
