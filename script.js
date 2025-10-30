// Script para manipular o DOM e salvar em arquivo com nome aleatório

function generateRandomFileName(extension = 'txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return `${result}.${extension}`;
}

function changeElementText(elementId, newText) {
    const element = document.getElementById(elementId);
    if (element) {
        element.textContent = newText;
        return true;
    }
    console.error(`Element with ID '${elementId}' not found`);
    return false;
}

function saveToFile(content, filename) {
    // Verifica se estamos no navegador com todas as APIs necessárias
    if (typeof window !== 'undefined' && typeof window.Blob !== 'undefined' && typeof window.URL !== 'undefined' && typeof window.URL.createObjectURL === 'function') {
        // Código para navegador
        const blob = new Blob([content], { type: 'text/plain' });
        const url = URL.createObjectURL(blob);
        
        const a = document.createElement('a');
        a.href = url;
        a.download = filename;
        
        document.body.appendChild(a);
        a.click();
        
        // Limpa após o download
        setTimeout(() => {
            document.body.removeChild(a);
            window.URL.revokeObjectURL(url);
        }, 100);
    } else {
        // Código para Node.js (usando fs)
        try {
            const fs = require('fs');
            fs.writeFileSync(filename, content);
            console.log(`Arquivo salvo como: ${filename}`);
        } catch (error) {
            // Se não for possível usar require, tentamos com import dinâmico
            (async () => {
                try {
                    const { writeFileSync } = await import('fs');
                    writeFileSync(filename, content);
                    console.log(`Arquivo salvo como: ${filename}`);
                } catch (importError) {
                    console.error('Não foi possível salvar o arquivo:', importError);
                }
            })();
        }
    }
}

function manipulateDOMAndSave() {
    // Altera o texto de um elemento
    const success = changeElementText('title', 'Texto Alterado!');
    
    if (success) {
        // Obtém o conteúdo do elemento alterado
        const elementContent = document.getElementById('title').textContent;
        
        // Gera um nome de arquivo aleatório
        const randomFileName = generateRandomFileName('txt');
        
        // Salva o conteúdo em um arquivo
        saveToFile(elementContent, randomFileName);
        
        console.log(`Texto alterado para: "${elementContent}"`);
        console.log(`Arquivo salvo com nome: ${randomFileName}`);
    }
}

// Adiciona evento ao botão se existir
document.addEventListener('DOMContentLoaded', function() {
    const button = document.getElementById('changeTextBtn');
    if (button) {
        button.addEventListener('click', manipulateDOMAndSave);
    }
    
    // Torna as funções disponíveis globalmente para uso direto
    window.manipulateDOMAndSave = manipulateDOMAndSave;
    window.changeElementText = changeElementText;
});

// Exporta funções para uso em Node.js
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        generateRandomFileName,
        changeElementText,
        saveToFile,
        manipulateDOMAndSave
    };
}