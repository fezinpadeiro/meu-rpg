<!DOCTYPE html>
<html lang="pt-br">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>RPG System</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #111;
      color: #eee;
      margin: 0;
      padding: 20px;
    }
    h1, h2 {
      text-align: center;
      letter-spacing: 2px;
    }
    .section {
      background: rgba(255,255,255,0.05);
      padding: 20px;
      margin: 20px 0;
      border-radius: 12px;
      box-shadow: 0 0 10px rgba(0,0,0,0.4);
    }
    label {
      display: block;
      margin-top: 10px;
      font-weight: bold;
    }
    input, select, textarea {
      width: 100%;
      padding: 8px;
      margin-top: 5px;
      border-radius: 6px;
      border: none;
    }
  </style>
</head>
<body>
  <h1>Sistema de RPG - Ficha Online</h1>

  <div class="section" id="atributos">
    <h2>Atributos</h2>
    <label>Força</label>
    <input type="number" id="forca" />
    <label>Destreza</label>
    <input type="number" id="destreza" />
    <label>Constituição</label>
    <input type="number" id="constituicao" />
    <label>Inteligência</label>
    <input type="number" id="inteligencia" />
    <label>Sabedoria</label>
    <input type="number" id="sabedoria" />
    <label>Carisma</label>
    <input type="number" id="carisma" />
  </div>

  <div class="section" id="pericias">
    <h2>Perícias</h2>
    <textarea rows="6" placeholder="Liste suas perícias aqui..."></textarea>
  </div>

  <div class="section" id="poderes">
    <h2>Poderes / Técnicas</h2>
    <textarea rows="6" placeholder="Adicione as técnicas do personagem..."></textarea>
  </div>

  <div class="section" id="dados">
    <h2>Rolagem de Dados</h2>
    <label>Escolha o dado:</label>
    <select id="dado">
      <option value="4">D4</option>
      <option value="6">D6</option>
      <option value="8">D8</option>
      <option value="10">D10</option>
      <option value="12">D12</option>
      <option value="20">D20</option>
      <option value="100">D100</option>
    </select>
    <button onclick="rolar()">Rolar</button>
    <p id="resultado"></p>
  </div>

  <script>
    function rolar() {
      const faces = parseInt(document.getElementById('dado').value);
      const resultado = Math.floor(Math.random() * faces) + 1;
      document.getElementById('resultado').innerText = `Resultado: ${resultado}`;
    }
  </script>
</body>
</html>
