'use client';
import Link from 'next/link';
import Image from 'next/image';
import {useState} from 'react';
import {Menu, X, ArrowUpRight} from 'lucide-react';
const links=[['Home','/'],['About','/about'],['Services','/services'],['Projects','/projects'],['Insights','/blog'],['Contact','/contact']];
export default function Header(){const [open,setOpen]=useState(false);return <><div className="topbar"><div className="container"><span>LAGOS, NIGERIA · ENGINEERING POWER. DESIGNING COMFORT.</span><span>WhatsApp: 07018671363 &nbsp; | &nbsp; isralinkinc@gmail.com</span></div></div><header className="nav"><div className="container navinner"><Link href="/" onClick={()=>setOpen(false)}><Image className="brand" src="/isralink-logo.svg" alt="ISRALINK" width={520} height={120} priority/></Link><nav className={`navlinks ${open?'open':''}`}>{links.map(([label,url])=><Link key={url} href={url} onClick={()=>setOpen(false)}>{label}</Link>)}<Link href="/login" onClick={()=>setOpen(false)}>Customer portal</Link></nav><div className="navactions"><Link className="btn btn-primary" href="/quote">Get a quote <ArrowUpRight size={15}/></Link><button className="menu-toggle" aria-label="Toggle navigation" onClick={()=>setOpen(!open)}>{open?<X/>:<Menu/>}</button></div></div></header></>}
