import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'
import { devAiSearchPlugin } from './scripts/dev-ai-search-plugin'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react(), tailwindcss(), devAiSearchPlugin()],
})
