/** @type {import('next').NextConfig} */

const cspHeader = `
    default-src 'self';
    script-src 'self' 'unsafe-eval' 'unsafe-inline' https://www.gstatic.com https://*.firebaseapp.com https://*.googleapis.com;
    style-src 'self' 'unsafe-inline' https://fonts.googleapis.com;
    img-src 'self' blob: data: https:;
    font-src 'self' https://fonts.gstatic.com;
    connect-src 'self' http://localhost:8085 https://*.firebaseapp.com https://*.googleapis.com https://*.firestore.googleapis.com wss://*.firestore.googleapis.com;
    object-src 'none';
    base-uri 'self';
    form-action 'self';
    frame-ancestors 'none';
    block-all-mixed-content;
    upgrade-insecure-requests;
`

const nextConfig = {
    async headers() {
        return [
            {
                source: '/(.*)',
                headers: [
                    {
                        key: 'Content-Security-Policy',
                        value: "default-src 'self' https://your-domain.example.com https://*.firebaseio.com https://*.firebaseapp.com https://*.googleapis.com https://static.cloudflareinsights.com; script-src 'self' https://static.cloudflareinsights.com 'unsafe-eval' 'unsafe-inline' https://*.firebaseio.com https://*.firebaseapp.com https://*.googleapis.com; connect-src 'self' https://your-domain.example.com https://*.firebaseio.com https://*.firebaseapp.com https://*.googleapis.com  https://static.cloudflareinsights.com; img-src *; style-src 'self' 'unsafe-inline';"
                    },
                    {
                        key: 'X-Content-Type-Options',
                        value: 'nosniff',
                    },
                    {
                        key: 'X-Frame-Options',
                        value: 'DENY',
                    },
                    {
                        key: 'X-XSS-Protection',
                        value: '1; mode=block',
                    },
                    {
                        key: 'Referrer-Policy',
                        value: 'origin-when-cross-origin',
                    },
                    {
                        key: 'Strict-Transport-Security',
                        value: 'max-age=63072000; includeSubDomains; preload',
                    },
                    {
                        key: 'Permissions-Policy',
                        value: 'camera=(), microphone=(), geolocation=()',
                    },
                ],
            },
        ]
    },
};

export default nextConfig;
