#!/bin/bash
# Script para inspecionar o arquivo Figma existente
# Uso: FIGMA_TOKEN="seu_token_aqui" bash figma-inspect.sh

FILE_KEY="6zacciavAex3RMhGhfC9rS"

if [ -z "$FIGMA_TOKEN" ]; then
  echo "Erro: defina a variável FIGMA_TOKEN"
  echo "Exemplo: FIGMA_TOKEN='figd_xxxxx' bash figma-inspect.sh"
  exit 1
fi

echo "=== Buscando estrutura do arquivo Figma: $FILE_KEY ==="
echo ""

# Busca informações básicas do arquivo
curl -s -H "X-Figma-Token: $FIGMA_TOKEN" \
  "https://api.figma.com/v1/files/$FILE_KEY?depth=2" \
  | python3 -c "
import json, sys
data = json.load(sys.stdin)

if 'err' in data:
    print('Erro:', data['err'])
    sys.exit(1)

doc = data.get('document', {})
print('Nome do arquivo:', data.get('name'))
print('Última modificação:', data.get('lastModified'))
print('')
print('=== PÁGINAS ===')
for page in doc.get('children', []):
    print(f'  Página: {page[\"name\"]} (id: {page[\"id\"]})')
    for frame in page.get('children', [])[:10]:
        print(f'    Frame: {frame[\"name\"]} (id: {frame[\"id\"]}, tipo: {frame[\"type\"]})')

print('')
print('=== COMPONENTES PRINCIPAIS ===')
components = data.get('components', {})
for key, comp in list(components.items())[:20]:
    print(f'  {comp.get(\"name\")} (id: {key})')

print('')
print(f'Total de componentes: {len(components)}')
"
