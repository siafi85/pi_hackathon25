// server.js
const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

// Serve static files from the "public" folder
app.use(express.static('public'));

// Simple API route
app.get('/api', (req, res) => {
  res.json({ message: 'مرحبا في مشروع المرحلة 9 - Pi Hackathon 25' });
});

// Start server
app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
})
