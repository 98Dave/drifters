import Image from "next/image";
import { ArrowUpRight, Menu } from "lucide-react";

export function SiteHeader() {
  return (
    <header className="site-header">
      <a className="brand" href="#top" aria-label="Drifters home">
        <Image src="/drifters-logo.png" alt="Drifters travel logo" width={120} height={80} priority className="brand-logo" />
      </a>
      <nav className="desktop-nav" aria-label="Main navigation">
        <a href="#group-trips">Group trips</a>
        <a href="#thailand">Thailand</a>
        <a href="#why-drifters">Why Drifters</a>
        <a href="#how-it-works">How it works</a>
      </nav>
      <a className="header-cta" href="#contact">Plan your trip <ArrowUpRight size={16} /></a>
      <details className="mobile-nav">
        <summary aria-label="Open navigation menu"><Menu size={24} /></summary>
        <nav aria-label="Mobile navigation">
          <a href="#group-trips">Group trips</a><a href="#thailand">Thailand</a><a href="#why-drifters">Why Drifters</a><a href="#how-it-works">How it works</a><a href="#contact">Plan your trip</a>
        </nav>
      </details>
    </header>
  );
}
