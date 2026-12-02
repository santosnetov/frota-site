// Necessário para o celular oferecer "Instalar app". Sempre busca a versão nova na internet.
self.addEventListener('install',()=>self.skipWaiting());
self.addEventListener('activate',e=>e.waitUntil(self.clients.claim()));
self.addEventListener('fetch',e=>{if(e.request.mode==='navigate')e.respondWith(fetch(e.request).catch(()=>new Response('<h1 style="font-family:sans-serif">Sem internet</h1><p style="font-family:sans-serif">Conecte-se para usar o sistema da frota.</p>',{headers:{'Content-Type':'text/html; charset=utf-8'}})))});
