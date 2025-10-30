#!/bin/bash

echo "Demonstração de acesso à memória em assembly x86 e salvamento em arquivo com nome aleatório"
echo "========================================================================================="

# Executar o programa assembly várias vezes para mostrar que ele gera nomes diferentes
for i in {1..3}; do
    echo "Execução $i:"
    ./mem_access
    sleep 1
done

echo ""
echo "Arquivos criados:"
ls -la /tmp/data_*

echo ""
echo "Conteúdo de cada arquivo:"
for file in /tmp/data_*; do
    if [ -f "$file" ]; then
        echo "Arquivo: $file"
        cat "$file"
        echo "---"
    fi
done

echo ""
echo "Limpeza dos arquivos temporários..."
rm /tmp/data_* 2>/dev/null
echo "Feito!"