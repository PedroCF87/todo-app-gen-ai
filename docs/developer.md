# Developer Experience Documentation

## Local Development Environment
- Recommended: VS Code + Prettier, ESLint, Tailwind CSS IntelliSense
- Use Firebase Emulator for local Firestore
- Start with:
  - `npm install`
  - `npm run dev`

## Testing & Coverage
- Run tests: `npm test`
- Coverage: Aim for 90%+
- Use Jest and Testing Library
- Example test:
```ts
import { render, screen } from '@testing-library/react';
import TodoItem from '../TodoItem';

test('renders todo text', () => {
  render(<TodoItem text="Buy milk" completed={false} />);
  expect(screen.getByText('Buy milk')).toBeInTheDocument();
});
```

## Code Style & ADRs
- ESLint + Prettier enforced
- Follow existing folder structure and naming conventions
- Document major decisions in `/docs/adr/`

## Troubleshooting
- Common: Firebase config missing, Firestore emulator not running
- Solution: Check `.env`, run `firebase emulators:start`, verify config
