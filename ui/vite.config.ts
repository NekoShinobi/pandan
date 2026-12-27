import adapter from "@sveltejs/adapter-static";
import { sveltekit } from "@sveltejs/kit/vite";
import { vitePreprocess } from "@sveltejs/vite-plugin-svelte";
import tailwindcss from "@tailwindcss/vite";
import { createServer } from "node:net";
import { defineConfig } from "vite";

const DEFAULT_UI_PORT = 5174;
// Vite re-evaluates this file when it restarts, while its own server still
// holds the port, so the occupancy probe runs once per process.
const PORT_CHECKED = Symbol.for("pandan.vite.uiPortChecked");

function resolveUiPort(value: string | undefined): number {
  const trimmed = value?.trim() ?? "";
  if (trimmed === "") return DEFAULT_UI_PORT;
  const port = /^\d+$/.test(trimmed) ? Number(trimmed) : Number.NaN;
  if (!Number.isInteger(port) || port < 1 || port > 65535) {
    throw new Error(
      `Invalid UI_PORT "${value}": set a port from 1 to 65535 or unset it to use ${DEFAULT_UI_PORT}.`,
    );
  }
  return port;
}

function listenerOn(port: number, host: string): Promise<boolean> {
  return new Promise((resolve, reject) => {
    const probe = createServer();
    probe.once("error", (error: NodeJS.ErrnoException) => {
      if (error.code === "EADDRINUSE") resolve(true);
      // A host without IPv6 (or IPv4) loopback cannot clash on it.
      else if (error.code === "EADDRNOTAVAIL" || error.code === "EAFNOSUPPORT")
        resolve(false);
      else reject(error);
    });
    probe.listen({ port, host, exclusive: true }, () => {
      probe.close(() => resolve(false));
    });
  });
}

// `localhost` resolves to both 127.0.0.1 and ::1, and Vite binds only one of
// them. Another dev server on the other family would let both start and split
// `localhost:<port>` between two apps, so refuse the port when either loopback
// address already has a listener.
async function assertUiPortFree(port: number): Promise<void> {
  for (const host of ["127.0.0.1", "::1"]) {
    if (await listenerOn(port, host)) {
      throw new Error(
        `UI_PORT ${port} is already in use on ${host}. Stop the other server or set UI_PORT to a free port.`,
      );
    }
  }
}

export default defineConfig(async ({ command, isPreview }) => {
  const port = process.env.PORT ?? "9651";
  const apiTarget = process.env.API_URL ?? `http://localhost:${port}`;
  const uiPort = resolveUiPort(process.env.UI_PORT);
  const state = globalThis as Record<symbol, unknown>;

  if (command === "serve" && !isPreview && !state[PORT_CHECKED]) {
    await assertUiPortFree(uiPort);
    state[PORT_CHECKED] = true;
  }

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
      port: uiPort,
      // Fail instead of moving to the next free port, which would silently
      // open a different URL from the one configured.
      strictPort: true,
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
