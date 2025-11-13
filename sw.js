const CACHE_NAME = "quiz-master-v1";
const ASSETS = [
  "./",
  "./index.html",
  "./manifest.webmanifest",
  "./icon-192.png",
  "https://cdn.tailwindcss.com"
];

// Install event - cache assets
self.addEventListener("install", (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => {
      return cache.addAll(ASSETS).catch((error) => {
        console.error("Failed to cache assets:", error);
        // Cache essential assets only if full caching fails
        return cache.addAll([
          "./",
          "./index.html",
          "./manifest.webmanifest"
        ]);
      });
    })
  );
  self.skipWaiting();
});

// Activate event - clean up old caches
self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches
      .keys()
      .then((keys) =>
        Promise.all(
          keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k))
        )
      )
  );
  self.clients.claim();
});

// Fetch event - serve from cache, fallback to network
self.addEventListener("fetch", (event) => {
  const req = event.request;
  
  // Skip non-GET requests
  if (req.method !== 'GET') {
    return;
  }
  
  event.respondWith(
    caches.match(req).then(
      (cached) => {
        if (cached) {
          return cached;
        }
        
        return fetch(req)
          .then((res) => {
            // Only cache successful responses
            if (res.status === 200) {
              const copy = res.clone();
              caches.open(CACHE_NAME).then((cache) => cache.put(req, copy));
            }
            return res;
          })
          .catch(() => {
            // If network fails and we don't have cached version, 
            // return the main page for navigation requests
            if (req.mode === 'navigate') {
              return caches.match('./index.html');
            }
          });
      }
    )
  );
});
