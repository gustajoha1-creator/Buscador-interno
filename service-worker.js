const CACHE_NAME='file-search-shell-v1';
const SHELL_FILES=['./','./index.html','./manifest.webmanifest','./app-icon-192.png','./app-icon-512.png'];

self.addEventListener('install',event=>{
  event.waitUntil(caches.open(CACHE_NAME).then(cache=>cache.addAll(SHELL_FILES)).then(()=>self.skipWaiting()));
});

self.addEventListener('activate',event=>{
  event.waitUntil(
    caches.keys()
      .then(keys=>Promise.all(keys.filter(key=>key.startsWith('file-search-shell-')&&key!==CACHE_NAME).map(key=>caches.delete(key))))
      .then(()=>self.clients.claim())
  );
});

self.addEventListener('fetch',event=>{
  const request=event.request;
  if(request.method!=='GET'||new URL(request.url).origin!==self.location.origin)return;
  if(request.mode==='navigate'){
    event.respondWith(
      fetch(request).then(response=>{
        if(response.ok)caches.open(CACHE_NAME).then(cache=>cache.put('./index.html',response.clone()));
        return response;
      }).catch(()=>caches.match('./index.html'))
    );
    return;
  }
  const url=new URL(request.url);
  if(!url.pathname.endsWith('/manifest.webmanifest')&&!/\/app-icon-(192|512)\.png$/.test(url.pathname))return;
  event.respondWith(caches.match(request).then(cached=>cached||fetch(request)));
});
