import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import path from 'path'

export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
    },
  },
  build: {
    // Raise the warning limit slightly — after splitting it's fine
    chunkSizeWarningLimit: 600,
    rollupOptions: {
      output: {
        // Code-split vendor libraries for better caching
        manualChunks: {
          'react-vendor': ['react', 'react-dom', 'react-router-dom'],
          'motion':       ['framer-motion'],
          'supabase':     ['@supabase/supabase-js'],
          'ui':           ['lucide-react', 'react-hot-toast', 'react-helmet-async'],
        },
      },
    },
  },
})
