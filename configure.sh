#!/bin/bash

# Configurar docusaurus.config.ts
cat > docusaurus.config.ts << 'DOCCONFIG'
import {themes as prismThemes} from 'prism-react-renderer';
import type {Config} from '@docusaurus/types';
import type * as Preset from '@docusaurus/preset-classic';

const config: Config = {
  title: 'DeuPetch FrontEnd - Análise Técnica',
  tagline: 'Documentação completa da análise do sistema FrontEnd',
  favicon: 'img/favicon.ico',

  future: {
    v4: true,
  },

  url: 'https://deupetch.github.io',
  baseUrl: '/frontend-docs/',

  organizationName: 'deupetch',
  projectName: 'frontend-docs',

  onBrokenLinks: 'warn',
  onBrokenMarkdownLinks: 'warn',

  i18n: {
    defaultLocale: 'pt-BR',
    locales: ['pt-BR'],
  },

  presets: [
    [
      'classic',
      {
        docs: {
          sidebarPath: './sidebars.ts',
          routeBasePath: '/',
          editUrl: 'https://github.com/deupetch/frontend-docs/tree/main/',
        },
        blog: false,
        theme: {
          customCss: './src/css/custom.css',
        },
      } satisfies Preset.Options,
    ],
  ],

  themeConfig: {
    image: 'img/docusaurus-social-card.jpg',
    navbar: {
      title: 'DeuPetch FrontEnd',
      logo: {
        alt: 'DeuPetch Logo',
        src: 'img/logo.png',
      },
      items: [
        {
          type: 'docSidebar',
          sidebarId: 'tutorialSidebar',
          position: 'left',
          label: 'Análise',
        },
        {
          href: 'https://github.com/deupetch/FrontEnd',
          label: 'GitHub',
          position: 'right',
        },
      ],
    },
    footer: {
      style: 'dark',
      links: [
        {
          title: 'Documentação',
          items: [
            {
              label: 'Quick Start',
              to: '/00-quick-start',
            },
            {
              label: 'Sumário Executivo',
              to: '/01-sumario-executivo',
            },
            {
              label: 'Problemas',
              to: '/10-problemas',
            },
          ],
        },
        {
          title: 'Implementação',
          items: [
            {
              label: 'Mapa de Rotas',
              to: '/06-mapa-rotas',
            },
            {
              label: 'Plano de Ação',
              to: '/12-plano-acao',
            },
          ],
        },
        {
          title: 'Mais',
          items: [
            {
              label: 'GitHub',
              href: 'https://github.com/deupetch/FrontEnd',
            },
          ],
        },
      ],
      copyright: `Copyright © ${new Date().getFullYear()} DeuPetch. Documentação gerada com Docusaurus.`,
    },
    prism: {
      theme: prismThemes.github,
      darkTheme: prismThemes.dracula,
    },
  } satisfies Preset.ThemeConfig,
};

export default config;
DOCCONFIG

# Configurar sidebars.ts
cat > sidebars.ts << 'SIDEBAR'
import type {SidebarsConfig} from '@docusaurus/plugin-content-docs';

const sidebars: SidebarsConfig = {
  tutorialSidebar: [
    'README',
    {
      type: 'category',
      label: '🚀 Início',
      items: [
        '00-quick-start',
        '01-sumario-executivo',
      ],
    },
    {
      type: 'category',
      label: '📊 Análise Técnica',
      items: [
        '06-mapa-rotas',
      ],
    },
    {
      type: 'category',
      label: '🚨 Problemas e Soluções',
      items: [
        '10-problemas',
        '12-plano-acao',
      ],
    },
  ],
};

export default sidebars;
SIDEBAR

echo "✅ Configuração concluída!"
