import Link from "next/link";
export function Header(){return <header className="nav"><Link className="brand" href="/">Apply<span>Flow</span></Link><nav className="navlinks"><Link href="/#features">Features</Link><Link href="/auth/login">Sign in</Link><Link className="button primary" href="/auth/signup">Get started</Link></nav></header>}
