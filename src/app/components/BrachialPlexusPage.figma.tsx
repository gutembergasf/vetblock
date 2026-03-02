/**
 * VetBlock - Code Connect: BrachialPlexusPage
 *
 * Este arquivo vincula o componente React ao frame correspondente no Figma Dev Mode.
 * Esta é a tela mais complexa: exibe vídeo, sonoanatomia (2 views) e anatomia
 * do bloqueio do Plexo Braquial com navegação lateral e legendas coloridas.
 *
 * Como obter o NODE_ID correto:
 *   1. Abra o arquivo Figma "VetBlock Dev Mode"
 *   2. Clique no frame "Plexo Braquial" (tela com tabs laterais)
 *   3. Clique com botão direito → "Copy link to selection"
 *   4. O link terá o formato: ...?node-id=XXXX-XXXX
 *   5. Substitua PLACEHOLDER abaixo pelo node-id encontrado
 *
 * Tabs disponíveis: Video | Sonoanatomia 1 | Sonoanatomia 2 | Anatomia
 */

import figma from "@figma/code-connect";
import BrachialPlexusPage from "./BrachialPlexusPage";

// Frame principal - Plexo Braquial (tab Video, estado padrão)
figma.connect(
  BrachialPlexusPage,
  // Substitua PLACEHOLDER pelo node-id do frame Plexo Braquial no Figma
  // Exemplo: "https://www.figma.com/design/6zacciavAex3RMhGhfC9rS/VetBlock-Dev-Mode?node-id=1-4"
  "https://www.figma.com/design/VETBLOCK_FILE_KEY/VetBlock-Dev-Mode?node-id=PLACEHOLDER",
  {
    props: {
      // activeTab pode ser: "video" | "sono1" | "sono2" | "anatomy"
      activeTab: figma.enum("Tab", {
        Video: "video",
        "Sonoanatomia 1": "sono1",
        "Sonoanatomia 2": "sono2",
        Anatomia: "anatomy",
      }),
    },
    example: ({ activeTab }) => <BrachialPlexusPage />,
  }
);
