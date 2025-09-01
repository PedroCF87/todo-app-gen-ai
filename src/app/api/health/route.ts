import { NextResponse } from 'next/server';

export async function GET() {
  // Health check logic: can be expanded to check DB, etc.
  return NextResponse.json({ status: 'ok' });
}
