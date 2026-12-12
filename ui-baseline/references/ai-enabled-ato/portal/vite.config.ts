/// <reference types="vitest/config" />
import path from "node:path";
import { readdir, readFile, stat, utimes, writeFile } from "node:fs/promises";
import { gzipSync } from "node:zlib";
import tailwindcss from "@tailwindcss/vite";
import react from "@vitejs/plugin-react";
import { defineConfig, loadEnv } from "vite";

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, __dirname, "");
  const apiTarget = env.VITE_DEV_API_TARGET ?? "http://127.0.0.1:8000";

  return {
    plugins: [
      react(),
      tailwindcss(),
      {
        name: "ato-pdfjs-module-only",
        apply: "build" as const,
        transform(code: string, id: string) {
          if (!id.endsWith("/pdfjs-dist/build/pdf.mjs")) return;
          // The portal imports the ESM API. The generic build also assigns every
          // export to a legacy global, which retains the unused editor/viewer code.
          const legacyGlobal = /^globalThis\.pdfjsLib = \{[\s\S]*?^\};\r?\n/gm;
          const assignments = [...code.matchAll(legacyGlobal)];
          if (assignments.length !== 1) {
            throw new Error("Review the pinned PDF.js build before removing its global API assignment.");
          }
          return code.replace(legacyGlobal, "");
        },
      },
      {
        name: "ato-precompress-static-assets",
        apply: "build" as const,
        async writeBundle({ dir }) {
          if (!dir) throw new Error("Expected a directory for the ATO portal build.");
          const bundleDirectory = path.resolve(__dirname, dir);
          const entries = await readdir(bundleDirectory, { withFileTypes: true, recursive: true });
          for (const entry of entries) {
            if (!entry.isFile() || !/\.(?:js|mjs|cjs|css|svg)$/.test(entry.name)) continue;
            const file = path.join(entry.parentPath, entry.name);
            const { atime, mtime } = await stat(file);
            await writeFile(`${file}.gz`, gzipSync(await readFile(file), { level: 9 }));
            await utimes(`${file}.gz`, atime, mtime);
          }
        },
      },
    ],
    resolve: {
      alias: {
        "@": path.resolve(__dirname, "./src"),
      },
    },
    test: {
      environment: "jsdom",
      env: { TZ: "UTC" },
      setupFiles: ["./src/test/setup.ts"],
      exclude: ["**/node_modules/**", "**/e2e/**"],
    },
    server: {
      host: "0.0.0.0",
      port: 5174,
      proxy: {
        "/api": {
          target: apiTarget,
          changeOrigin: true,
        },
        "/dev-oidc": {
          target: apiTarget,
          changeOrigin: true,
        },
        "/health": {
          target: apiTarget,
          changeOrigin: true,
        },
      },
    },
    build: {
      manifest: true,
      outDir: "dist",
      emptyOutDir: true,
    },
  };
});
