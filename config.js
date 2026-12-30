// VOS RÉGLAGES : changez seulement le texte entre guillemets, puis remettez le fichier en ligne.
window.CFG={
 // Base de données (Supabase > Project Settings > API). Clé anon/publishable uniquement, jamais la clé secrète.
 url:"",
 key:"",
 whatsapp:"17806047924",   // chiffres seuls, avec l'indicatif du pays
 tiktok:"melaniesokeng",   // sans le @
 titreFr:"L’élégance qui vous couronne",
 titreEn:"Elegance that crowns you",
 accrocheFr:"Perruques choisies avec soin, commandées en quelques gestes.",
 accrocheEn:"Carefully chosen wigs, ordered in a few taps.",
 paiements:["MTN Mobile Money","Orange Money","Interac e-Transfer","Visa / Mastercard","PayPal","Apple Pay"],
 couleurPrincipale:"#0f3d33", // boutons (mode clair)
 couleurDoree:"#86642c"       // nom et mentions (mode clair)
};
window.db=CFG.url&&window.supabase?supabase.createClient(CFG.url,CFG.key):null;
window.esc=s=>String(s??"").replace(/[&<>"']/g,c=>"&#"+c.charCodeAt(0)+";");
const st=document.createElement("style");
st.textContent=`@media(prefers-color-scheme:light){:root{--p:${CFG.couleurPrincipale};--gold:${CFG.couleurDoree}}}`;
document.head.appendChild(st);
