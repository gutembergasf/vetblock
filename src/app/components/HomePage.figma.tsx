/**
 * VetBlock - Code Connect: HomePage
 *
 * Este arquivo vincula o componente React ao frame correspondente no Figma Dev Mode.
 *
 * Como obter o NODE_ID correto:
 *   1. Abra o arquivo Figma "VetBlock Dev Mode"
 *   2. Clique no frame "Home" (tela inicial com as regiões do corpo)
 *   3. Clique com botão direito → "Copy link to selection"
 *   4. O link terá o formato: ...?node-id=XXXX-XXXX
 *   5. Substitua PLACEHOLDER abaixo pelo node-id encontrado
 */

import figma from "@figma/code-connect";
import HomePage from "./HomePage";

figma.connect(
  HomePage,
  // Substitua PLACEHOLDER pelo node-id do frame Home no Figma
  // Exemplo: "https://www.figma.com/design/6zacciavAex3RMhGhfC9rS/VetBlock-Dev-Mode?node-id=1-2"
  "https://www.figma.com/design/VETBLOCK_FILE_KEY/VetBlock-Dev-Mode?node-id=PLACEHOLDER",
  {
    example: () => <HomePage />,
  }
);
