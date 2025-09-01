export default function Loading() {
  return (
    <div className="animate-pulse space-y-4" role="status" aria-label="Loading dashboard">
      <div className="h-8 bg-gray-200 rounded w-1/2"></div>
      
      {/* Add Todo Form Skeleton */}
      <div className="flex gap-2">
        <div className="flex-grow h-10 bg-gray-200 rounded"></div>
        <div className="w-20 h-10 bg-gray-200 rounded"></div>
      </div>
      
      {/* Todo Items Skeleton */}
      <div className="space-y-2 mt-6">
        {[...Array(3)].map((_, i) => (
          <div key={i} className="flex items-center justify-between p-3 bg-gray-100 rounded-md">
            <div className="flex items-center gap-3 flex-grow">
              <div className="w-5 h-5 bg-gray-200 rounded"></div>
              <div className="h-4 bg-gray-200 rounded flex-grow max-w-xs"></div>
            </div>
            <div className="w-4 h-4 bg-gray-200 rounded"></div>
          </div>
        ))}
      </div>
      
      <span className="sr-only">Loading dashboard content...</span>
    </div>
  );
}
