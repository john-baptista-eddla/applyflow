import "./globals.css";
import type { Metadata } from "next";
export const metadata: Metadata={title:"ApplyFlow | Job Application Tracker",description:"Organize your job search with clarity."};
export default function RootLayout({children}:{children:React.ReactNode}){return <html lang="en"><body>{children}</body></html>}
