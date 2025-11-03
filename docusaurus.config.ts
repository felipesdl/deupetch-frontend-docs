import { themes as prismThemes } from "prism-react-renderer";
import type { Config } from "@docusaurus/types";
import type * as Preset from "@docusaurus/preset-classic";

const config: Config = {
  title: "DeuPetch FrontEnd",
  tagline: "Análise Técnica Completa do Sistema",
  favicon: "img/logo.png",

  future: {
    v4: true,
  },

  url: "https://deupetch.github.io",
  baseUrl: "/",

  organizationName: "deupetch",
  projectName: "frontend-docs",

  onBrokenLinks: "warn",
  onBrokenMarkdownLinks: "warn",

  i18n: {
    defaultLocale: "pt-BR",
    locales: ["pt-BR"],
  },

  presets: [
    [
      "classic",
      {
        docs: {
          sidebarPath: "./sidebars.ts",
          routeBasePath: "/",
          editUrl: "https://github.com/deupetch/frontend-docs/tree/main/",
        },
        blog: false,
        theme: {
          customCss: "./src/css/custom.css",
        },
      } satisfies Preset.Options,
    ],
  ],

  themeConfig: {
    image: "img/docusaurus-social-card.jpg",
    navbar: {
      title: "DeuPetch", // Adiciona o título de volta
      logo: {
        alt: "DeuPetch Logo",
        src: "img/deupetch-logo.svg",
      },
      items: [
        {
          to: "/readme",
          label: "🏠 Início",
          position: "left",
        },
        {
          to: "/visao-geral",
          label: "📊 Visão Geral",
          position: "left",
        },
        {
          to: "/arquitetura-rotas",
          label: "🗺️ Arquitetura",
          position: "left",
        },
        {
          to: "/problemas-solucoes",
          label: "🚨 Problemas",
          position: "left",
        },
        {
          to: "/planos-migracao",
          label: "📋 Planos",
          position: "left",
        },
        {
          href: "https://github.com/deupetch/FrontEnd",
          label: "GitHub",
          position: "right",
        },
      ],
    },
    footer: {
      style: "dark",
      links: [
        {
          title: "🚀 Início",
          items: [
            {
              label: "Início",
              to: "/readme",
            },
            {
              label: "Visão Geral",
              to: "/visao-geral",
            },
          ],
        },
        {
          title: "📊 Arquitetura",
          items: [
            {
              label: "Arquitetura e Rotas",
              to: "/arquitetura-rotas",
            },
            {
              label: "Componentes e UI",
              to: "/componentes-ui",
            },
          ],
        },
        {
          title: "🔧 Ação",
          items: [
            {
              label: "Problemas e Soluções",
              to: "/problemas-solucoes",
            },
            {
              label: "Planos de Migração",
              to: "/planos-migracao",
            },
            {
              label: "GitHub Repository",
              href: "https://github.com/deupetch/FrontEnd",
            },
          ],
        },
      ],
      copyright: `Copyright © ${new Date().getFullYear()} DeuPetch. Análise técnica gerada com ❤️`,
    },
    prism: {
      theme: prismThemes.github,
      darkTheme: prismThemes.dracula,
      additionalLanguages: ["bash", "typescript", "javascript", "jsx", "tsx"],
    },
    colorMode: {
      defaultMode: "light",
      disableSwitch: false,
      respectPrefersColorScheme: true,
    },
  } satisfies Preset.ThemeConfig,
};

export default config;
