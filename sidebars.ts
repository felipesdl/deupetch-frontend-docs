import type { SidebarsConfig } from "@docusaurus/plugin-content-docs";

const sidebars: SidebarsConfig = {
  // Documentação consolidada e organizada do sistema FrontEnd
  tutorialSidebar: [
    "README",
    {
      type: "category",
      label: "📊 Visão Geral",
      collapsed: false,
      items: ["01-visao-geral"],
    },
    {
      type: "category",
      label: "🏗️ Arquitetura",
      collapsed: true,
      items: ["02-arquitetura-rotas", "03-componentes-ui"],
    },
    {
      type: "category",
      label: "🚨 Problemas e Planos",
      collapsed: true,
      items: ["04-problemas-solucoes", "05-planos-migracao"],
    },
  ],
};

export default sidebars;
