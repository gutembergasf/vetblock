#!/bin/bash
# =============================================================================
# VetBlock - Setup Figma Code Connect
# =============================================================================
# Este script instala as dependências e publica o Code Connect no Figma.
#
# PRÉ-REQUISITO: Antes de executar, preencha os node-ids nos arquivos:
#   - src/app/components/HomePage.figma.tsx
#   - src/app/components/ThoraxPage.figma.tsx
#   - src/app/components/BrachialPlexusPage.figma.tsx
#
# Como obter os node-ids:
#   1. Abra seu arquivo Figma "VetBlock Dev Mode"
#   2. Clique em cada frame (Home, Tórax, Plexo Braquial)
#   3. Botão direito → "Copy link to selection"
#   4. Copie o valor de "node-id=XXXX-XXXX" da URL
#   5. Substitua "PLACEHOLDER" e "VETBLOCK_FILE_KEY" nos arquivos .figma.tsx
#
# Uso:
#   bash setup-code-connect.sh
# =============================================================================

set -e

# IMPORTANTE: Defina seu token do Figma como variável de ambiente antes de executar:
#   export FIGMA_ACCESS_TOKEN="seu_token_aqui"
# Ou crie um arquivo .env com: FIGMA_ACCESS_TOKEN=seu_token_aqui
FIGMA_TOKEN="${FIGMA_ACCESS_TOKEN:-}"
if [ -z "$FIGMA_TOKEN" ]; then
  echo "❌ ERRO: Variável FIGMA_ACCESS_TOKEN não definida."
  echo "   Execute: export FIGMA_ACCESS_TOKEN='seu_token_figma'"
  exit 1
fi
PROJECT_DIR="/Users/ivanildevasconcelos/Documents/VetBlock"

echo "============================================"
echo "  VetBlock - Figma Code Connect Setup"
echo "============================================"
echo ""

# Verificar se Node.js está instalado
if ! command -v node &> /dev/null; then
  echo "Node.js não encontrado. Tentando instalar via Homebrew..."
  if ! command -v brew &> /dev/null; then
    echo "Homebrew não encontrado. Instalando Homebrew primeiro..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    # Adicionar homebrew ao PATH
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
  echo "Instalando Node.js..."
  brew install node
fi

NODE_VERSION=$(node --version)
NPM_VERSION=$(npm --version)
echo "Node.js: $NODE_VERSION"
echo "npm:     $NPM_VERSION"
echo ""

# Verificar se os placeholders ainda existem
echo "Verificando arquivos Code Connect..."
PLACEHOLDER_COUNT=$(grep -r "PLACEHOLDER" "$PROJECT_DIR/src" --include="*.figma.tsx" | wc -l | tr -d ' ')

if [ "$PLACEHOLDER_COUNT" -gt "0" ]; then
  echo ""
  echo "⚠️  ATENÇÃO: $PLACEHOLDER_COUNT arquivo(s) ainda com PLACEHOLDER."
  echo ""
  echo "Você precisa obter os node-ids no Figma antes de publicar:"
  echo ""
  echo "  1. Abra: https://www.figma.com/design/VETBLOCK_FILE_KEY/VetBlock-Dev-Mode"
  echo "  2. Clique em cada frame → botão direito → 'Copy link to selection'"
  echo "  3. Edite os arquivos .figma.tsx e substitua PLACEHOLDER e VETBLOCK_FILE_KEY"
  echo ""
  read -p "Deseja continuar mesmo assim? (s/N): " CONFIRM
  if [[ "$CONFIRM" != "s" && "$CONFIRM" != "S" ]]; then
    echo "Setup cancelado. Atualize os node-ids e execute novamente."
    exit 1
  fi
fi

# Instalar dependências
echo ""
echo "Instalando dependências (npm install)..."
cd "$PROJECT_DIR"
npm install

echo ""
echo "Dependências instaladas com sucesso!"
echo ""

# Publicar Code Connect
echo "Publicando Code Connect no Figma..."
echo ""
FIGMA_ACCESS_TOKEN="$FIGMA_TOKEN" npm run figma:publish

echo ""
echo "============================================"
echo "  Code Connect publicado com sucesso!"
echo "============================================"
echo ""
echo "Para ver o resultado:"
echo "  1. Abra o arquivo Figma 'VetBlock Dev Mode'"
echo "  2. Entre no Dev Mode (tecla D ou botão no canto superior direito)"
echo "  3. Clique em qualquer frame vinculado"
echo "  4. O código React aparecerá no painel lateral!"
echo ""
