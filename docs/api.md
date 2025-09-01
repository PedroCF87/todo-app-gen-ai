# API & Integration Documentation

## Firestore Data Model

### Collection: `todos`
- **Fields:**
  - `id` (string, auto-generated)
  - `text` (string, required, 1-280 chars, sanitized)
  - `completed` (boolean, default: false)
  - `createdAt` (timestamp, server-generated)
  - `updatedAt` (timestamp, server-generated)

#### Example Document
```json
{
  "id": "abc123",
  "text": "Buy groceries",
  "completed": false,
  "createdAt": "2025-08-31T12:00:00Z",
  "updatedAt": "2025-08-31T12:00:00Z"
}
```

### Firestore Security Rules (Excerpt)
```js
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2025, 9, 29);
    }
  }
}
```

## Real-time Synchronization
- Uses Firestore `onSnapshot` for live updates.
- All writes are validated and sanitized client-side before submission.
- Example usage:
```ts
onSnapshot(query(collection(db, 'todos'), orderBy('createdAt', 'desc')), (snapshot) => {
  // handle real-time updates
});
```

## Error Handling & Response Format
- All API errors return a standardized object:
```json
{
  "error": true,
  "message": "Todo text cannot be empty"
}
```
- Error boundaries in UI provide user-friendly feedback.

## Rate Limiting & Abuse Prevention
- Max 10 todos/minute per user (client-enforced, can be extended server-side).
- Input validation: 1-280 chars, sanitized with DOMPurify.
- Deletion protection: Only owner can delete their todos (if auth enabled).
