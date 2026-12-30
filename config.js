// À REMPLIR (Supabase > Project Settings > API). La clé "anon / publishable" est publique ; ne mettez JAMAIS la clé secrète.
window.CFG={url:"",key:"",whatsapp:"17806047924",tiktok:"melaniesokeng"};
window.db=CFG.url&&window.supabase?supabase.createClient(CFG.url,CFG.key):null;
window.esc=s=>String(s??"").replace(/[&<>"']/g,c=>"&#"+c.charCodeAt(0)+";");
