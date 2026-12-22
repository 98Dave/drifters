import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Drifters | Group Trips & Thailand Getaways",
  description: "Find your people, take the scenic route and explore more with Drifters. Discover group trips across India and Thailand holiday packages.",
  icons: { icon: "/drifters-logo.png", apple: "/drifters-logo.png" },
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="en"><body>{children}</body></html>;
}
