class PaginatedResult<T> {
  const PaginatedResult({
    required this.items,
    required this.totalCount,
  });

  final List<T> items;
  final int totalCount;
}
