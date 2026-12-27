import adapter from "@sveltejs/adapter-static";
import { sveltekit } from "@sveltejs/kit/vite";
import { vitePreprocess } from "@sveltejs/vite-plugin-svelte";
import tailwindcss from "@tailwindcss/vite";
import { defineConfig } from "vite";

export default defineConfig(() => {
  const port = process.env.PORT ?? "9651";
  const apiTarget = process.env.API_URL ?? `http://localhost:${port}`;

  return {
    plugins: [
      tailwindcss(),
      sveltekit({
        preprocess: vitePreprocess(),
        // The Rust server renders `200.html` for every client-side route.
        adapter: adapter({ fallback: "200.html" }),
      }),
    ],
    build: {
      rolldownOptions: {
        output: {
          codeSplitting: {
            // Lazy pages otherwise generate a request per shared Lucide icon.
            groups: [
              {
                name: "shared-icons",
                test: /node_modules\/lucide-svelte\//,
                minShareCount: 2,
              },
            ],
          },
        },
      },
    },
    // `ogl` is reached only through `await import("ogl")` in the WebGL
    // backdrops, so Vite's cold-start scanner never sees it. Without this it is
    // discovered once the page is already running, which re-optimizes the
    // dependency graph, invalidates every module URL the browser has loaded,
    // and forces a full reload mid-boot.
    optimizeDeps: {
      include: ["ogl"],
    },
    server: {
      watch: {
        usePolling: process.env.VITE_USE_POLLING === "true",
        interval: 250,
        ignored: [
          "**/build/**",
          "**/.svelte-kit/output/**",
          "**/.svelte-kit/generated/**",
        ],
      },
      proxy: {
        "/api": {
          target: apiTarget,
        },
      },
    },
  };
});
