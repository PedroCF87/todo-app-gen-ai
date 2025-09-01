// src/app/(main)/layout.tsx
export default function MainLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <div className="min-h-[calc(100vh-80px)] bg-white">
      <div className="p-4 border border-gray-200 rounded-lg shadow-sm bg-white">
        {children}
      </div>
    </div>
  );
}
