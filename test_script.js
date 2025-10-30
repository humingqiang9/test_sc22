// Script de teste para verificar o funcionamento do script DOM em ambiente Node.js
// Usaremos jsdom para simular o DOM no Node.js

const fs = require('fs');

// Criar um DOM simulado usando JSDOM
const { JSDOM } = require('jsdom');

// HTML para simular o DOM
const htmlContent = `
<!DOCTYPE html>
<html>
<head>
    <title>Teste</title>
</head>
<body>
    <h1 id="title">Texto Original</h1>
    <p id="content">Este é o conteúdo original da página.</p>
    <button id="changeTextBtn">Alterar Texto</button>
</body>
</html>
`;

// Criar DOM simulado
const dom = new JSDOM(htmlContent, { runScripts: 'dangerously', resources: 'usable' });
global.window = dom.window;
global.document = dom.window.document;
global.Blob = dom.window.Blob;
global.URL = dom.window.URL;

// Carregar e executar nosso script
const scriptModule = require('./script.js');
const { manipulateDOMAndSave } = scriptModule;

// Executar a função de manipulação DOM
console.log('Executando manipulação DOM...');
manipulateDOMAndSave();

// Verificar se o elemento foi alterado
console.log('Texto após alteração:', document.getElementById('title').textContent);