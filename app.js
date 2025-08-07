const express = require('express');
const sqlite3 = require('sqlite3').verbose();
const cors = require('cors');
const bodyParser = require('body-parser');

const app = express();
app.use(cors());
app.use(bodyParser.json());

const db = new sqlite3.Database('cristiano_tech_world.db');

// Endpoint para salvar contato
app.post('/api/contato', (req, res) => {
  const { nome, email, mensagem } = req.body;
  const query = 'INSERT INTO contatos (nome, email, mensagem) VALUES (?, ?, ?)';
  db.run(query, [nome, email, mensagem], function (err) {
    if (err) {
      res.status(500).send({ error: 'Erro ao salvar' });
    } else {
      res.send({ success: true, id: this.lastID });
    }
  });
});

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Servidor rodando em http://localhost:${PORT}`);
});
