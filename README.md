
# Next.js To-Do App (Production-Ready)

This is a secure, scalable, and production-grade to-do list application built with Next.js 15, TypeScript, Firebase Firestore, and deployed on Google Cloud with Cloudflare Tunnel and CI/CD.

## Documentation

- [API & Integration](docs/api.md)
- [Infrastructure & Deployment](docs/infra.md)
- [Architecture & System](docs/architecture.md)
- [Developer Experience](docs/developer.md)

## Quick Start

1. Clone the repository and install dependencies:
   ```bash
   git clone <repository-url>
   cd todo-app
   npm install
   ```
2. Configure Firebase and environment variables (see [docs/infra.md](docs/infra.md))
3. Start the local development server:
   ```bash
   npm run dev
   ```
4. For full setup, deployment, and troubleshooting, see the [documentation index](docs/README.md).
firebase init
# Select: Firestore, Hosting
```

### 3. Environment Configuration
```bash
# Copy the example environment file
cp .env.example .env.local

# Edit with your Firebase credentials
nano .env.local
```

**Required Environment Variables:**
```env
NEXT_PUBLIC_FIREBASE_API_KEY=your_api_key_here
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=your_project_id.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=your_project_id
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=your_project_id.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=your_sender_id
NEXT_PUBLIC_FIREBASE_APP_ID=your_app_id
```

## 🧑‍💻 Development vs. Production: Firebase Emulator and Real Firebase

### When to Use the Firebase Emulator?

- **Local Development:**
   - Use the [Firebase Emulator Suite](https://firebase.google.com/docs/emulator-suite) to simulate Firestore, Auth, Functions, etc. on your machine.
   - Benefits: safe development, no costs, no risk to real data, fast testing.
   - Highly recommended for all development and testing before deploying to production.

- **Production:**
   - When deploying your project to a VM, Vercel, or any production environment, configure it to use the real Firebase services.
   - Never use the emulator in production.

### Switching Between Emulator and Production

In your code, use environment variables to decide when to connect to the emulator:

```ts
if (process.env.NEXT_PUBLIC_USE_FIREBASE_EMULATOR === 'true') {
   // Connect to the emulator
} else {
   // Use real Firebase
}
```

In `.env.local` for development:
```
NEXT_PUBLIC_USE_FIREBASE_EMULATOR=true
```
In production, remove or set this variable to `false`.

---

## 🧩 Installing and Running the Firebase Emulator

### 1. Install the Firebase CLI (if not already installed)
```bash
npm install -g firebase-tools
```

### 2. Install Java (required for the emulator)
```bash
# Ubuntu/Debian
sudo apt update && sudo apt install default-jre -y
# Check installation
java -version
```

### 3. Start the Firestore Emulator
```bash
firebase emulators:start --only firestore
```

Your local app will connect to the emulator if configured as above.

### 4. Deploy Security Rules
```bash
# Update firebase.json with your project ID
# Deploy Firestore security rules
firebase deploy --only firestore:rules
firebase deploy --only firestore:indexes
```

### 5. Run the Application
```bash
# Development mode
npm run dev

# Production build
npm run build
npm start

# Deploy to Firebase Hosting
firebase deploy --only hosting
```

## 🔧 Configuration Details

### Firebase Credentials Setup

1. **Create Firebase Project**:
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Click "Create a project"
   - Enable Firestore Database

2. **Get Configuration**:
   - Go to Project Settings → General → Your apps
   - Click Web app icon (</>) 
   - Copy the configuration values

3. **Configure Environment**:
   - Create `.env.local` from `.env.example`
   - Fill in your Firebase configuration values

### Security Rules Explanation

The Firestore security rules (`firestore.rules`) implement:

```javascript
// Public read access
allow read: if true;

// Controlled creation with validation
allow create: if validateTodoCreate(request.resource.data);

// Limited updates (only 'completed' field)
allow update: if validateTodoUpdate(request.resource.data, resource.data);

// Deletion disabled (prevents spam)
allow delete: if false;
```

**Validation includes:**
- Text must be 1-280 characters
- Required fields: text, completed, createdAt, updatedAt
- Server timestamps for audit trail
- Boolean validation for completed status

## 🏗️ Architecture & Future Scalability

### Current Implementation: Client-Side Firebase

This application currently uses **client-side Firebase SDK** with the following architecture:

```typescript
// Client-side approach (current)
const firebaseConfig = {
  apiKey: process.env.NEXT_PUBLIC_FIREBASE_API_KEY,    // ✅ Public - safe to expose
  authDomain: process.env.NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN,
  projectId: process.env.NEXT_PUBLIC_FIREBASE_PROJECT_ID,
  // ... other public config
};
```

**Benefits of Current Approach:**
- ✅ **Rapid Development**: Quick to implement and iterate
- ✅ **Real-time Updates**: Automatic synchronization across clients
- ✅ **Reduced Server Costs**: No server-side processing needed
- ✅ **Built-in Security**: Firestore Security Rules protect data access
- ✅ **Scalable**: Firebase handles infrastructure automatically

**Trade-offs:**
- ⚠️ **Client Dependencies**: Logic runs in the browser
- ⚠️ **Limited Business Logic**: Complex operations harder to implement
- ⚠️ **Public Configuration**: Firebase config is visible (but secure)

### Future Enhancement: Server-Side Architecture

When the startup begins to gain traction and requires more sophisticated features, consider migrating to a **hybrid or server-side architecture**:

```typescript
// Future server-side approach
// pages/api/todos/route.ts
import { getFirestore } from 'firebase-admin/firestore';

export async function POST(request: Request) {
  // Server-side validation
  // Business logic
  // Advanced security checks
  // Integration with other services
}
```

**Migration Benefits:**
- 🚀 **Advanced Business Logic**: Complex operations on the server
- 🔒 **Enhanced Security**: Sensitive operations server-side only
- 🔌 **Third-party Integrations**: APIs, payment processing, etc.
- 📊 **Analytics & Monitoring**: Server-side tracking and metrics
- 🎯 **Performance Optimization**: Caching, data aggregation

**Recommended Migration Timeline:**
1. **MVP Stage** (Current): Client-side for rapid development
2. **Growth Stage**: Add API routes for complex features
3. **Scale Stage**: Full server-side with microservices

**Migration Strategy:**
```bash
# Phase 1: Add server-side APIs gradually
npm install firebase-admin

# Phase 2: Move critical operations server-side
# - User authentication
# - Payment processing  
# - Complex business logic

# Phase 3: Optimize for scale
# - Caching layers
# - Database optimization
# - Microservices architecture
```

This approach allows for **continuous evolution** without breaking existing functionality, ensuring smooth transition as business needs grow.

## 🧪 Testing

```bash
# Run unit tests
npm test

# Run tests in watch mode
npm run test:watch

# Run Firebase emulators
firebase emulators:start --only firestore
```

## 📁 Project Structure

```
src/
├── app/                    # Next.js App Router
│   ├── (main)/
│   │   └── dashboard/      # Main todo interface
│   ├── about/              # About page
│   └── layout.tsx          # Root layout
├── components/
│   ├── client/             # Client-side components
│   │   ├── AddTodoForm.tsx # Todo creation form
│   │   └── TodoItem.tsx    # Individual todo item
│   └── server/             # Server components
├── lib/
│   ├── firebase.ts         # Firebase configuration
│   └── todoService.ts      # Firestore operations
├── store/
│   └── todoStore.ts        # Zustand state management
└── types/
    └── index.ts            # TypeScript definitions
```

## 🚀 Deployment

### Firebase Hosting
```bash
npm run build
firebase deploy --only hosting
```

### Vercel
```bash
npm install -g vercel
vercel
```

### Other Platforms
The app is a standard Next.js application and can be deployed to any platform supporting Node.js.

## 🔍 Security Audit Report

### Critical Security Measures Implemented

1. **XSS Prevention**:
   - Content Security Policy (CSP)
   - Input sanitization with DOMPurify
   - React's built-in XSS protection

2. **Data Integrity**:
   - Firestore security rules
   - Schema validation
   - Audit timestamps

3. **Rate Limiting**:
   - Client-side todo creation limits
   - Maximum 100 todos per session
   - 10 todos per minute rate limit

4. **Error Handling**:
   - Error boundaries for graceful failures
   - User-friendly error messages
   - Offline functionality fallback

### Security Headers Implemented

```javascript
// Configured in next.config.mjs
'Content-Security-Policy': 'default-src "self"; script-src "self" ...'
'Strict-Transport-Security': 'max-age=63072000; includeSubDomains'
'X-Frame-Options': 'DENY'
'X-Content-Type-Options': 'nosniff'
'Referrer-Policy': 'origin-when-cross-origin'
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes
4. Run tests: `npm test`
5. Commit changes: `git commit -m 'Add feature'`
6. Push to branch: `git push origin feature-name`
7. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Troubleshooting

### Common Issues

**Firebase Connection Issues:**
```bash
# Check if environment variables are set
echo $NEXT_PUBLIC_FIREBASE_PROJECT_ID

# Test Firestore emulator
firebase emulators:start --only firestore
```

**Build Errors:**
```bash
# Clear Next.js cache
rm -rf .next
npm run build
```

**Security Rule Errors:**
```bash
# Validate rules syntax
firebase firestore:rules:get

# Test rules with emulator
firebase emulators:start --only firestore
```

For more detailed troubleshooting, check the [Firebase documentation](https://firebase.google.com/docs) or open an issue.

## 🔗 Additional Resources

- [Next.js Documentation](https://nextjs.org/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Firestore Security Rules](https://firebase.google.com/docs/firestore/security/rules-structure)
- [Web Security Best Practices](https://web.dev/security/)

---

**Built with ❤️ using Next.js, Firebase, and modern web security practices.**
