export const fallback = {
  name: 'Rishi Raj Jaiswal', headline: 'Building things for the web.',
  intro: 'I’m Rishi, a developer who enjoys turning ideas into thoughtful digital experiences. Here’s a little corner of the internet for the things I’ve been making.',
  about: 'I like working across the stack, exploring new tools, and making interfaces that feel as good as they work. From interactive experiences to practical applications, I’m always curious about what’s next.',
  github_url: 'https://github.com/rishiraj103',
  projects: [
    { title: 'LEGO-LAN', description: 'A futuristic fragrance experience inspired by the modular philosophy of LEGO.', tags: 'TypeScript · Interactive', url: 'https://github.com/rishiraj103/LEGO-LAN', featured: true },
    { title: 'GitHub Wrapped', description: 'A personal recap of your GitHub year, inspired by Spotify Wrapped.', tags: 'React · GraphQL', url: 'https://github.com/rishiraj103/Github-wrapped', featured: true },
    { title: 'RAG Intelligence', description: 'A document assistant for grounded, source-backed answers from PDFs.', tags: 'FastAPI · React · AI', url: 'https://github.com/rishiraj103/RAG-Intelligence', featured: true },
    { title: 'Fintrack Pro', description: 'A personal finance dashboard for expenses and analytics.', tags: 'React · Finance', url: 'https://github.com/rishiraj103/fintrack-pro', featured: true },
  ]
};
export async function getContent() {
  const base = process.env.API_URL || 'http://127.0.0.1:8000';
  try {
    const res = await fetch(`${base}/api/home/`, { cache: 'no-store', signal: AbortSignal.timeout(2500) });
    if (!res.ok) throw new Error('API unavailable');
    const data = await res.json();
    return data && data.name && Array.isArray(data.projects) ? data : fallback;
  } catch { return fallback; }
}
