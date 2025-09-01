#!/bin/bash

# Todo App Firebase Setup Script
# This script helps you configure Firebase for your Todo application

echo "🔥 Todo App Firebase Configuration"
echo "=================================="
echo ""

# Check if Firebase CLI is installed
if ! command -v firebase &> /dev/null; then
    echo "❌ Firebase CLI not found. Installing..."
    npm install -g firebase-tools
else
    echo "✅ Firebase CLI found"
fi

echo ""
echo "📋 Next steps to complete the setup:"
echo ""
echo "1. Create a Firebase project:"
echo "   • Go to https://console.firebase.google.com/"
echo "   • Click 'Create a project'"
echo "   • Name it (e.g., 'my-todo-app')"
echo "   • Enable Google Analytics (optional)"
echo ""

echo "2. Initialize Firebase in this project:"
echo "   firebase login"
echo "   firebase init"
echo "   • Select 'Firestore' and 'Hosting'"
echo "   • Choose your project"
echo "   • Accept default settings"
echo ""

echo "3. Get your Firebase configuration:"
echo "   • Go to Project Settings (gear icon)"
echo "   • Scroll to 'Your apps' section"
echo "   • Click 'Web app' (</>) icon"
echo "   • Register your app"
echo "   • Copy the config values"
echo ""

echo "4. Create your .env.local file:"
echo "   cp .env.example .env.local"
echo "   # Then edit .env.local with your Firebase config values"
echo ""

echo "5. Deploy Firestore rules:"
echo "   firebase deploy --only firestore:rules"
echo ""

echo "6. Test the application:"
echo "   npm run dev"
echo ""

echo "🔒 Security features implemented:"
echo "• ✅ Content Security Policy (CSP)"
echo "• ✅ Security headers (HSTS, X-Frame-Options, etc.)"
echo "• ✅ Input validation and sanitization"
echo "• ✅ Firestore security rules"
echo "• ✅ Rate limiting (client-side)"
echo "• ✅ Error boundaries"
echo "• ✅ XSS prevention"
echo ""

echo "🚀 Ready to deploy!"
