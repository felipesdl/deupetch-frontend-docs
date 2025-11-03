import type { ReactNode } from "react";
import { Redirect } from "@docusaurus/router";

export default function Home(): ReactNode {
  // Redireciona automaticamente para a página Quick Start
  return <Redirect to="/readme" />;
}
