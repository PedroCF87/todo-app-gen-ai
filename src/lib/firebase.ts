// Exporta uma função que retorna o db do Firebase, inicializando apenas no client
export async function getFirebaseDb() {
  if (typeof window === 'undefined') {
    throw new Error('Firebase só pode ser inicializado no client');
  }
  const { initializeApp } = await import('firebase/app');
  const { getFirestore, connectFirestoreEmulator } = await import('firebase/firestore');


  const firebaseConfig = {
    apiKey: process.env.NEXT_PUBLIC_FIREBASE_API_KEY,
    authDomain: process.env.NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN,
    projectId: process.env.NEXT_PUBLIC_FIREBASE_PROJECT_ID,
    storageBucket: process.env.NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET,
    messagingSenderId: process.env.NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID,
    appId: process.env.NEXT_PUBLIC_FIREBASE_APP_ID,
  };

  // No client, process.env is replaced by literals, so check the config object directly
  const missing = Object.entries(firebaseConfig)
    .filter(([_, v]) => !v)
    .map(([k]) => k);
  if (missing.length > 0) {
    console.error('Missing required Firebase config values:', missing);
    throw new Error(`Missing required Firebase config values: ${missing.join(', ')}`);
  }

  const app = initializeApp(firebaseConfig);
  const db = getFirestore(app);

  if (process.env.NODE_ENV === 'development' && !(window as any)._firestoreEmulatorConnected) {
    try {
      connectFirestoreEmulator(db, 'localhost', 8085);
  (window as any)._firestoreEmulatorConnected = true;
      console.log('Connected to Firestore emulator');
    } catch (error) {
      console.log('Firestore emulator not available, using production Firebase');
    }
  }
  return db;
}
