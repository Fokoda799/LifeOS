import { defineConfig } from 'vitest/config';

export default defineConfig({
  // Resolves the path aliases declared in tsconfig.json, including the ones
  // added by `nest g library`. Requires Vite 8, which ships this option.
  resolve: { tsconfigPaths: true },
  test: {
    globals: true,
    root: './',
    include: ['**/*.spec.ts'],
    coverage: {
      provider: 'v8',
      // Money logic: services, calculations, mappers and backup sections. Controllers and the
      // module only wire HTTP and DI, so they are left out.
      include: ['src/money/**/*.ts'],
      exclude: ['**/*.spec.ts', '**/*.controller.ts', '**/*.module.ts'],
      thresholds: { statements: 90, lines: 90, functions: 90, branches: 85 },
    },
  },
});
