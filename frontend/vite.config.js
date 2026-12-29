import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import mkcert from 'vite-plugin-mkcert'

export default defineConfig(({ command }) => ({
    plugins: [
        react(),
        ...(command === 'serve' ? [mkcert()] : [])
    ],
    server: {
        https: true,
        host: true,
        proxy: {
            '/api': {
                target: 'http://localhost:8443',
                changeOrigin: true,
                secure: false
            }
        }
    }
}))